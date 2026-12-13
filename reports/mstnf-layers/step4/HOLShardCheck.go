// Cross-check the whole HOL graph against the indexed HOL proof records,
// original two-checker join, regenerated Dedukti bodies and GSH1 store frames.
package main

import (
	"bufio"
	"bytes"
	"crypto/sha256"
	"encoding/binary"
	"encoding/csv"
	"encoding/hex"
	"flag"
	"fmt"
	"hash"
	"io"
	"log"
	"maps"
	"math/bits"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"slices"
	"sort"
	"strconv"
	"strings"
)

const joinHash = "2c881ed98357fe5cee8829bb47811b8de92ac7676f92257ebd6d9cda90d65c4d"
const theoremNamesHash = "8fb870880ac34d71431f77d52c166ccbbc7fa479d15eb5e3e202f7d550f0385b"
const masterReceiptHash = "7e5d25686e1cd35d7168e1c723d3ba906b14a691eebb0189ef9deeeeb77c040c"
const proofIndexHash = "4e02161911f10813d9297e4da4655acea90b5d9a5ddd8e2645a4249b20cc3d55"

type q = [32]byte

type inputError struct{ error }

func require(ok bool, format string, args ...any) {
	if !ok {
		panic(inputError{fmt.Errorf(format, args...)})
	}
}
func checked(err error) {
	if err != nil {
		panic(inputError{err})
	}
}
func file(path string) []byte {
	b, err := os.ReadFile(path)
	checked(err)
	return b
}
func digest(b []byte) q { return sha256.Sum256(b) }

func pinned(b []byte, hexQ, label string) {
	require(fmt.Sprintf("%x", digest(b)) == hexQ, "digest mismatch for %s", label)
}

func receiptRows(path string) []map[string]string {
	b := file(path)
	pinned(b, masterReceiptHash, path)
	r := csv.NewReader(bytes.NewReader(b))
	r.Comma = '\t'
	t, err := r.ReadAll()
	checked(err)
	require(len(t) == 129, "part receipt extent")
	out := make([]map[string]string, 129)
	for _, row := range t[1:] {
		m := map[string]string{}
		for i, k := range t[0] {
			m[k] = row[i]
		}
		p := number(m["part_id"])
		require(p >= 1 && p <= 128 && out[p] == nil && m["conleche_verdict"] == "accept" && m["l4l_verdict"] == "accept" && m["shape_refused"] == "0" && m["lower_refused"] == "0", "bad part receipt %d", p)
		out[p] = m
	}
	return out
}

type cursor []byte

func (c *cursor) take(n int) []byte {
	require(n >= 0 && n <= len(*c), "truncated binary input reading %d of %d", n, len(*c))
	out := (*c)[:n:n]
	*c = (*c)[n:]
	return out
}
func (c *cursor) u16() int      { return int(binary.BigEndian.Uint16(c.take(2))) }
func (c *cursor) u32() int      { return int(binary.BigEndian.Uint32(c.take(4))) }
func (c *cursor) short() string { return string(c.take(c.u16())) }
func (c *cursor) addr() q       { return q(c.take(32)) }

type lines struct {
	f *os.File
	s *bufio.Scanner
}

func openLines(path string, h hash.Hash) lines {
	f, err := os.Open(path)
	checked(err)
	var r io.Reader = f
	if h != nil {
		r = io.TeeReader(f, h)
	}
	s := bufio.NewScanner(r)
	s.Buffer(make([]byte, 65536), 64<<20)
	return lines{f, s}
}
func (t lines) row() string {
	require(t.s.Scan(), "missing row in %s (%v)", t.f.Name(), t.s.Err())
	return t.s.Text()
}
func (t lines) end() {
	require(!t.s.Scan(), "extra row in %s", t.f.Name())
	checked(t.s.Err())
}
func number(s string) int {
	n, err := strconv.Atoi(s)
	require(err == nil && n >= 0 && strconv.Itoa(n) == s, "invalid number %q", s)
	return n
}

// rows contain raw fixed-width key || value. Repeated identical rows are
// harmless. Different values under one key would make the map ambiguous.
func gmap(rows []string, kw, vw int) q {
	slices.Sort(rows)
	rows = slices.Compact(rows)
	for i, row := range rows {
		require(len(row) == kw+vw && (i == 0 || rows[i-1][:kw] != row[:kw]), "conflicting map row")
	}
	var build func([]string) q
	build = func(rs []string) q {
		if len(rs) == 0 {
			return digest([]byte{2, byte(kw), byte(vw)})
		}
		if len(rs) <= 64 {
			b := binary.BigEndian.AppendUint32([]byte{0, byte(kw), byte(vw)}, uint32(len(rs)))
			for _, r := range rs {
				b = append(b, r...)
			}
			return digest(b)
		}
		lo, hi := rs[0], rs[len(rs)-1]
		j := 0
		for lo[j] == hi[j] {
			j++
		}
		bit := 8*j + bits.LeadingZeros8(lo[j]^hi[j])
		mask := byte(128 >> (bit % 8))
		mid := sort.Search(len(rs), func(k int) bool { return rs[k][j]&mask != 0 })
		b := binary.BigEndian.AppendUint16([]byte{1}, uint16(bit))
		b = binary.BigEndian.AppendUint64(b, uint64(len(rs)))
		b = append(b, lo[:j]...)
		if bit%8 != 0 {
			b = append(b, lo[j]&byte(0xff<<(8-bit%8)))
		}
		left, right := build(rs[:mid]), build(rs[mid:])
		b = append(b, left[:]...)
		return digest(append(b, right[:]...))
	}
	return build(rows)
}

type sourceIndex struct {
	data   []byte
	offset []uint32
}

func readSource(path string) sourceIndex {
	data := file(path)
	pinned(data, proofIndexHash, path)
	c := cursor(data)
	require(string(c.take(4)) == "HDP2", "invalid source index magic")
	n := c.u32()
	require(n == 8449914, "source index count %d", n)
	s := sourceIndex{data, make([]uint32, n)}
	for id := range n {
		s.offset[id] = uint32(len(data) - len(c))
		h := c.take(3)
		require(h[0] <= 1 && h[1]&127 <= 26 && h[2] <= 3, "invalid source record %d", id)
		for range int(h[2]) {
			dep := c.u32()
			require(dep < id && (h[0] == 0 || s.data[s.offset[dep]] != 0), "invalid source dependency %d -> %d", id, dep)
		}
	}
	require(len(c) == 0, "trailing source index bytes")
	return s
}
func (s sourceIndex) used(id int) bool { return s.data[s.offset[id]] == 1 }
func (s sourceIndex) raw(id int) (byte, []int) {
	c := cursor(s.data[s.offset[id]:])
	h := c.take(3)
	deps := make([]int, int(h[2]))
	for i := range deps {
		deps[i] = c.u32()
	}
	return h[1], deps
}

// hol2dk prints Pdeduct's two implications in the opposite order, discharges
// Pdeft using its signature axiom, and inlines an empty Pinst/Pinstt.
func (s sourceIndex) printed(id int) []int {
	for {
		rule, deps := s.raw(id)
		switch rule {
		case 7:
			slices.Reverse(deps)
		case 12:
			return nil
		case 128 + 8, 128 + 9:
			id = deps[0]
			continue
		}
		return deps
	}
}

// A printed subproof is always the application "(lem<id> ...)" or "(lem<id>)".
// The index supplies its ordered arguments independently.
func bodyRefs(body string) []int {
	var refs []int
	for {
		i := strings.Index(body, "(lem")
		if i < 0 {
			return refs
		}
		body = body[i+4:]
		j := 0
		for j < len(body) && body[j] >= '0' && body[j] <= '9' {
			j++
		}
		if j > 0 && j < len(body) && (body[j] == ')' || body[j] == ' ') {
			refs = append(refs, number(body[:j]))
		}
	}
}

// Foundational names are present literally in the printed body. The pinned
// corpus also permits verification that none are hidden inside an abbreviation.
func seedToken(s string) bool {
	return strings.HasPrefix(s, "axiom_") || strings.HasSuffix(s, "_def") || strings.HasSuffix(s, "_def|}")
}
func premiseKeys(body string, ids []int, heads []q, usedSeeds map[q]bool) []q {
	out := make([]q, 0, len(ids))
	if !strings.Contains(body, "axiom_") && !strings.Contains(body, "_def") {
		for _, id := range ids {
			out = append(out, heads[id])
		}
		return out
	}
	for len(body) > 0 {
		var word string
		if strings.HasPrefix(body, "{|") {
			j := strings.Index(body, "|}")
			require(j >= 0, "unterminated Dedukti escaped identifier")
			word, body = body[:j+2], body[j+2:]
		} else {
			j := strings.IndexAny(body, " .():\t\r\n")
			if j == 0 {
				body = body[1:]
				continue
			}
			if j < 0 {
				j = len(body)
			}
			word, body = body[:j], body[j:]
		}
		if seedToken(word) {
			k := digest([]byte("seed\t" + word))
			out = append(out, k)
			usedSeeds[k] = true
		} else if strings.HasPrefix(word, "lem") {
			raw := word[3:]
			if n, err := strconv.Atoi(raw); err == nil && n >= 0 && n < len(heads) && strconv.Itoa(n) == raw {
				out = append(out, heads[n])
			}
		}
	}
	return out
}

type corpus struct {
	source                                             sourceIndex
	join                                               lines
	joinQ                                              hash.Hash
	names                                              map[int]string
	heads                                              []q
	nodeID                                             map[q]uint32
	rules                                              []occurrence
	targets                                            []uint32
	seeds                                              map[q]bool
	selection, byHead                                  []string
	shards                                             hash.Hash
	next, named, premises, dkRefs, sourceRefs, changed int
	insertPrems                                        [2]q
	lastMembers                                        []string
	lastRevision                                       []byte
}

type occurrence struct {
	head, end uint32
}

// Number first appearances independently of the SQLite row identifiers.
func (g *corpus) node(k q) uint32 {
	if id := g.nodeID[k]; id != 0 {
		return id
	}
	id := uint32(len(g.nodeID) + 1)
	g.nodeID[k] = id
	return id
}

// Kleene iteration on occurrence order. A later proof can establish an earlier
// rule's premise, so an entire pass without change certifies the fixed point.
func (g *corpus) leastModel(seeds map[q]bool) ([]string, int) {
	active := make([]bool, len(g.nodeID)+1)
	for k := range seeds {
		active[g.nodeID[k]] = true
	}
	for pass := 1; ; pass++ {
		changed := false
		var start uint32
		for _, r := range g.rules {
			prems := g.targets[start:r.end]
			start = r.end
			if active[r.head] {
				continue
			}
			ok := true
			for _, id := range prems {
				if !active[id] {
					ok = false
					break
				}
			}
			if ok {
				active[r.head], changed = true, true
			}
		}
		if !changed {
			rows := make([]string, 0, len(g.nodeID))
			for k, id := range g.nodeID {
				if active[id] {
					rows = append(rows, string(k[:]))
				}
			}
			return rows, pass
		}
	}
}

func view(selection q, seeds map[q]bool) (q, q) {
	keys := make([]string, 0, len(seeds))
	for k := range seeds {
		keys = append(keys, string(k[:]))
	}
	slices.Sort(keys)
	frame := binary.BigEndian.AppendUint32([]byte("policy/1\x00\x00"), uint32(len(keys)))
	for _, k := range keys {
		frame = append(frame, k...)
	}
	checkers := []q{
		digest([]byte("checker:con-leche:c8f4c508b64873d1fe65e916c3d3e38c0baa21c7b6e5bbbd2157113c5179fec7")),
		digest([]byte("checker:lean4lean:dbcc0a59f49936f2055f6a61115a5df1217b38da56eba64fb2d29c8f7bd29a52")),
	}
	slices.SortFunc(checkers, func(a, b q) int { return bytes.Compare(a[:], b[:]) })
	frame = binary.BigEndian.AppendUint32(frame, uint32(len(checkers)))
	for _, k := range checkers {
		frame = append(frame, k[:]...)
	}
	policy := digest(frame)
	frame = []byte("view/1\x00")
	for _, k := range []q{selection, policy, digest([]byte("semantics:boolean_least_fixpoint/1")), digest([]byte("context:hol_pointed:prefix=prefix-ordered:axioms=propext,Quot.sound"))} {
		frame = append(frame, k[:]...)
	}
	return policy, digest(frame)
}

func namedRecords(s sourceIndex, namesPath string) map[int]string {
	names := file(namesPath)
	require(fmt.Sprintf("%x", digest(names)) == theoremNamesHash, "wrong named theorem table")
	byID := map[int]string{}
	for _, row := range strings.Split(strings.TrimSuffix(string(names), "\n"), "\n") {
		raw, name, ok := strings.Cut(row, "\t")
		id := number(raw)
		require(ok && name != "" && byID[id] == "" && id < len(s.offset) && s.used(id), "invalid name at %s", raw)
		byID[id] = name
	}
	return byID
}

func readCorpus(index, namesPath, joinPath string) *corpus {
	s := readSource(index)
	byID := namedRecords(s, namesPath)
	h := sha256.New()
	join := openLines(joinPath, h)
	require(join.row() == "record_id\tpart\tstatement_q\tselection\tshape\tlower\tchecker\tdischarged_edges", "wrong join header")
	return &corpus{source: s, join: join, joinQ: h, names: byID, heads: make([]q, len(s.offset)), nodeID: map[q]uint32{}, seeds: map[q]bool{}, shards: sha256.New()}
}

func (g *corpus) checkPart(p int, dir string, idsPath string, receipt map[string]string) {
	tag := fmt.Sprintf("%03d", p)
	prefix := fmt.Sprintf("dedukti_hol_full_part_%d", p)
	for _, a := range [][2]string{{"_type_abbrevs.dk", "dk_type_abb_q"}, {"_term_abbrevs.dk", "dk_term_abb_q"}} {
		b := file(filepath.Join(dir, prefix+a[0]))
		pinned(b, receipt[a[1]], prefix+a[0])
		require(!bytes.Contains(b, []byte("axiom_")) && !bytes.Contains(b, []byte("_def")), "seed-bearing abbreviation in %s%s", prefix, a[0])
	}
	buf := file(filepath.Join(dir, "part"+tag+".gshard"))
	c := cursor(buf)
	require(string(c.take(4)) == "GSH1" && c.u32() == p, "wrong shard id %d", p)
	c.take(16) // Four observed durations are outside the repeatable content.
	hashPart := sha256.New()
	hashPart.Write(buf[:8])
	hashPart.Write(c)
	g.shards.Write(hashPart.Sum(nil))
	unit := c.addr()
	revision := c.take(c.u32())
	roots := c.take(96)
	recipe := digest([]byte("hol2dk part <p> <lo> <hi> dedukti_hol_full.dk"))
	profile := digest([]byte("obs:hol_statement_cut/1"))
	expected := append([]byte("urev/1\x00"), roots...)
	expected = append(expected, recipe[:]...)
	expected = append(expected, profile[:]...)
	require(bytes.Equal(revision, expected) && digest(revision) == unit, "unit revision, part %d", p)
	slot := digest([]byte("hol_light/part_" + tag))
	g.selection = append(g.selection, string(slot[:])+string(unit[:]))

	seedSet := map[q]bool{}
	observedSeeds := map[q]bool{}
	for n := c.u32(); n > 0; n-- {
		sym := c.short()
		k := digest([]byte("seed\t" + sym))
		require(!seedSet[k], "duplicate seed in part %d", p)
		seedSet[k] = true
		g.seeds[k] = true
		g.node(k)
	}
	named := make(map[string]q)
	var ifaceRows, nameRows []string
	for n := c.u32(); n > 0; n-- {
		name, head := c.short(), c.addr()
		_, present := named[name]
		require(!present, "duplicate name %s in part %d", name, p)
		named[name] = head
		k := digest([]byte(name))
		ifaceRows = append(ifaceRows, string(head[:])+string(head[:]))
		nameRows = append(nameRows, string(k[:])+string(head[:]))
	}
	idsHash, dkHash := sha256.New(), sha256.New()
	ids := openLines(idsPath, idsHash)
	defer ids.f.Close()
	dk := openLines(filepath.Join(dir, prefix+".dk"), dkHash)
	defer dk.f.Close()
	n := c.u32()
	members := make([]string, 0, n)
	for pos := range n {
		for g.next < len(g.heads) && !g.source.used(g.next) {
			g.next++
		}
		id := number(ids.row())
		require(id == g.next && id < len(g.heads), "used-record extent, source %d and receipt %d", g.next, id)
		g.next++
		head, witness, edge := c.addr(), c.addr(), c.addr()
		if p == 1 {
			switch pos {
			case 0:
				g.insertPrems[0] = head
			case 5:
				g.insertPrems[1] = head
			}
		}
		fields := strings.Split(g.join.row(), "\t")
		require(len(fields) == 8 && number(fields[0]) == id && number(fields[1]) == p &&
			fields[2] == hex.EncodeToString(head[:]) && fields[4] == "ok" && fields[5] == "emitted" && fields[6] == "accept", "joined verdict, part %d id %d", p, id)
		left, body, ok := strings.Cut(dk.row(), " := ")
		require(ok && strings.HasPrefix(left, "thm lem"+strconv.Itoa(id)+" :") && strings.HasSuffix(body, "."), "Dedukti declaration at %d", id)
		printed, expected := bodyRefs(body), g.source.printed(id)
		require(slices.Equal(printed, expected), "HOL–Dedukti dependencies at %d: got %v expected %v", id, printed, expected)
		_, raw := g.source.raw(id)
		if !slices.Equal(raw, printed) {
			g.changed++
		}
		g.sourceRefs += len(raw)
		g.dkRefs += len(printed)
		arity := c.u16()
		g.premises += arity
		prems := c.take(32 * arity)
		keys := premiseKeys(body, printed, g.heads, observedSeeds)
		require(len(keys) == arity, "ordered premise count at %d", id)
		for j := 0; j < len(prems); j += 32 {
			v := q(prems[j : j+32])
			prev := g.nodeID[v]
			require(prev != 0, "unestablished premise at %d, ordinal %d", id, j/32)
			require(keys[j/32] == v, "ordered premise at %d, ordinal %d", id, j/32)
			g.targets = append(g.targets, prev)
		}
		frame := append([]byte("edge/1\x00"), head[:]...)
		frame = binary.BigEndian.AppendUint32(frame, uint32(arity))
		frame = append(frame, prems...)
		require(digest(append(frame, witness[:]...)) == edge, "edge digest at %d", id)
		g.heads[id] = head
		g.rules = append(g.rules, occurrence{g.node(head), uint32(len(g.targets))})
		members = append(members, string(edge[:]))
		g.byHead = append(g.byHead, string(head[:8])+string(edge[:]))
		if name, ok := g.names[id]; ok {
			h, found := named[name]
			require(found && h == head, "named head mismatch at %d (%s)", id, name)
			delete(named, name)
			g.named++
		}
	}
	require(len(c) == 0 && len(named) == 0, "trailing shard content, part %d", p)
	ids.end()
	for dk.s.Scan() {
		require(strings.TrimSpace(dk.s.Text()) == "", "extra Dedukti declaration, part %d", p)
	}
	checked(dk.s.Err())
	require(fmt.Sprintf("%x", idsHash.Sum(nil)) == receipt["ids_q"] && fmt.Sprintf("%x", dkHash.Sum(nil)) == receipt["dk_part_q"], "source digest, part %d", p)
	require(n == number(receipt["used_records"]) && maps.Equal(seedSet, observedSeeds), "seed or occurrence extent in part %d", p)
	if p == 128 {
		slices.Sort(members)
		members = slices.Compact(members)
		g.lastMembers = members
		g.lastRevision = bytes.Clone(revision)
	}
	member, iface, names := gmap(members, 32, 0), gmap(ifaceRows, 32, 32), gmap(nameRows, 32, 32)
	require(q(roots[:32]) == member && q(roots[32:64]) == iface && q(roots[64:]) == names, "unit map roots, part %d", p)
	fmt.Printf("PART\t%d\t%d\t%x\t%x\n", p, n, unit, hashPart.Sum(nil))
}

// Rebuild all three committed map roots of the incumbent's live insertion.
// The fresh head occurs in no previous rule and both premises have a
// source-order derivation. Its insertion adds precisely one truth.
func (g *corpus) checkInsertion(state, byHead []string) {
	head := digest([]byte("stmt:whole128_live_insert_probe"))
	witness := digest([]byte("wit:whole128_live_insert_probe"))
	require(g.nodeID[head] == 0 && g.nodeID[g.insertPrems[0]] != 0 && g.nodeID[g.insertPrems[1]] != 0, "point insertion preconditions")
	frame := append([]byte("edge/1\x00"), head[:]...)
	frame = binary.BigEndian.AppendUint32(frame, 2)
	for _, premise := range g.insertPrems {
		frame = append(frame, premise[:]...)
	}
	edge := digest(append(frame, witness[:]...))
	member := gmap(append(g.lastMembers, string(edge[:])), 32, 0)
	revision := bytes.Clone(g.lastRevision)
	copy(revision[len("urev/1\x00"):], member[:])
	unit := digest(revision)
	slot := digest([]byte("hol_light/part_128"))
	selection := slices.Clone(g.selection)
	found := false
	for i, row := range selection {
		if row[:32] == string(slot[:]) {
			require(!found && q([]byte(row[32:])) == digest(g.lastRevision), "insert selection")
			selection[i], found = string(slot[:])+string(unit[:]), true
		}
	}
	require(found, "missing insert slot")
	sel := gmap(selection, 32, 32)
	policy, v := view(sel, g.seeds)
	bh := gmap(append(byHead, string(head[:8])+string(edge[:])), 40, 0)
	st := gmap(append(state, string(head[:])), 32, 0)
	fmt.Printf("HOL_INSERT edge=%x selection=%x by_head=%x state=%x policy=%x view=%x\n", edge, sel, bh, st, policy, v)
}

// Compare a fresh DFS with a walk cut at the accumulated inventory using
// original HOL proof-record IDs. Types, definitions and proof terms are
// supplied separately by the kernel exporter.
func walkProofs(index, namesPath, sample, dir string) {
	s := readSource(index)
	names := namedRecords(s, namesPath)
	var requests []int
	seen := make(map[int]bool)
	for _, line := range strings.Split(strings.TrimSuffix(string(file(sample)), "\n"), "\n") {
		field, name, ok := strings.Cut(line, "\t")
		id := number(field)
		require(ok && name != "" && names[id] == name && !seen[id], "invalid named proof request %q", line)
		seen[id] = true
		requests = append(requests, id)
	}
	checked(os.MkdirAll(dir, 0755))
	for _, mode := range []string{"raw", "printed"} {
		var arcs []uint32
		offset := make([]uint32, len(s.offset)+1)
		for id := range s.offset {
			if s.used(id) {
				var deps []int
				if mode == "raw" {
					_, deps = s.raw(id)
				} else {
					deps = s.printed(id)
				}
				for _, dep := range deps {
					arcs = append(arcs, uint32(dep))
				}
			}
			offset[id+1] = uint32(len(arcs))
		}
		fresh := make([]int, len(s.offset))
		have := make([]bool, len(s.offset))
		var logRows strings.Builder
		union, visits := 0, 0
		var stack []uint32
		for j, root := range requests {
			size, missing := 0, 0
			stack = append(stack, uint32(root))
			for len(stack) > 0 {
				id := stack[len(stack)-1]
				stack = stack[:len(stack)-1]
				if fresh[id] == j+1 {
					continue
				}
				fresh[id] = j + 1
				size++
				if !have[id] {
					missing++
				}
				stack = append(stack, arcs[offset[id]:offset[id+1]]...)
			}
			added := 0
			stack = append(stack, uint32(root))
			for len(stack) > 0 {
				id := stack[len(stack)-1]
				stack = stack[:len(stack)-1]
				if have[id] {
					continue
				}
				require(fresh[id] == j+1, "extra advancing proof %d for %d", id, root)
				have[id] = true
				added++
				stack = append(stack, arcs[offset[id]:offset[id+1]]...)
			}
			require(added == missing, "missing advancing proof for %d", root)
			union += added
			visits += size
			fmt.Fprintf(&logRows, "%d\t%s\t%d\t%d\t%d\n", root, names[root], size, added, union)
		}
		checked(os.WriteFile(filepath.Join(dir, mode+"-walk.tsv"), []byte(logRows.String()), 0644))
		f, err := os.Create(filepath.Join(dir, mode+"-ids.txt"))
		checked(err)
		wr := bufio.NewWriter(f)
		for id, ok := range have {
			if ok {
				_, err := fmt.Fprintln(wr, id)
				checked(err)
			}
		}
		checked(wr.Flush())
		checked(f.Close())
		fmt.Printf("HOL_PROOF_WALK mode=%s requests=%d visits=%d union=%d\n", mode, len(requests), visits, union)
	}
}

// Match independent predictions to the incumbent's receipts and to all
// persisted views, including the original view restored by point withdrawal.
func compareStore(checkLog, storeLog, database string) {
	read := func(path, prefix string) map[string]map[string]string {
		rows := make(map[string]map[string]string)
		for _, line := range strings.Split(string(file(path)), "\n") {
			fields := strings.Fields(line)
			if len(fields) == 0 || !strings.HasPrefix(fields[0], prefix) {
				continue
			}
			m := make(map[string]string)
			for _, field := range fields[1:] {
				k, v, ok := strings.Cut(field, "=")
				require(ok && v != "" && m[k] == "", "bad report field: %s", field)
				m[k] = v
			}
			require(rows[fields[0]] == nil, "duplicate report: %s", fields[0])
			rows[fields[0]] = m
		}
		return rows
	}
	checks, actual := read(checkLog, "HOL_"), read(storeLog, "WHOLE128_")
	all, base, insert, withdraw := checks["HOL_CHECK"], checks["HOL_ROOTS"], checks["HOL_INSERT"], checks["HOL_WITHDRAW"]
	counts, restored := actual["WHOLE128_STORE_OK"], actual["WHOLE128_WITHDRAW_POINT_OK"]
	dropped := actual["WHOLE128_WITHDRAW_SEED_OK"]
	require(all["parts"] == "128" && actual["WHOLE128_INSERT_1_OK"]["equal_fresh"] == "true" &&
		restored["equal_fresh"] == "true" && restored["dropped"] == "1" &&
		dropped["equal_fresh"] == "true" && dropped["seed"] == "axiom_6", "incomplete whole-library history")
	match := func(got, want, label string) {
		require(want != "" && got == want, "%s: got %q expected %q", label, got, want)
	}
	for k, field := range map[string]string{"records": "occ_records", "edges": "distinct_edges", "seeds": "seed_nodes", "established": "established_total", "names": "name_rows"} {
		match(counts[field], all[k], field)
	}
	match(dropped["dropped"], withdraw["dropped"], "withdrawn count")
	match(dropped["surviving_est"], withdraw["surviving"], "surviving count")
	for k, field := range map[string]string{"view": "view_key", "state": "state_root", "by_head": "by_head_root", "selection": "sel_root"} {
		match(actual["WHOLE128_ROOTS"][field], base[k], field)
	}
	query := func(sql string) string {
		out, err := exec.Command("sqlite3", "-batch", "-bail", "-readonly", "-separator", "\t", database, sql).CombinedOutput()
		require(err == nil, "read stored graph: %v %s", err, out)
		return strings.TrimSpace(string(out))
	}
	sem := fmt.Sprintf("%x", digest([]byte("semantics:boolean_least_fixpoint/1")))
	ctx := fmt.Sprintf("%x", digest([]byte("context:hol_pointed:prefix=prefix-ordered:axioms=propext,Quot.sound")))
	var expected []string
	for _, r := range []map[string]string{base, insert, withdraw} {
		selection, byHead := r["selection"], r["by_head"]
		if r["view"] == withdraw["view"] {
			selection, byHead = base["selection"], base["by_head"]
		}
		fields := []string{r["view"], selection, r["policy"], sem, ctx, byHead, r["state"]}
		for _, field := range fields {
			_, err := hex.DecodeString(field)
			require(len(field) == 64 && err == nil, "invalid predicted view field: %q", field)
		}
		expected = append(expected, strings.Join(fields, "\t"))
	}
	slices.Sort(expected)
	match(query("SELECT lower(hex(key)),lower(hex(selection)),lower(hex(policy)),lower(hex(semantics)),lower(hex(context)),lower(hex(by_head)),lower(hex(state)) FROM view ORDER BY key"),
		strings.Join(expected, "\n"), "stored views")
	edge, err := hex.DecodeString(insert["edge"])
	require(err == nil && len(edge) == 32, "invalid insertion edge")
	match(query(fmt.Sprintf("SELECT count(*) FROM edge WHERE q=x'%x' AND n=2", edge)), "1", "inserted edge")
	for _, row := range []struct {
		table, field string
		added        int
	}{{"occ", "occ_records", 1}, {"edge", "distinct_edges", 1}, {"prem", "prem_rows", 2}, {"verdict", "verdict_rows", 2}, {"owner", "owner_rows", 1}, {"name", "name_rows", 0}} {
		n, err := strconv.Atoi(counts[row.field])
		checked(err)
		match(query("SELECT count(*) FROM "+row.table), strconv.Itoa(n+row.added), row.table)
	}
	fmt.Printf("HOL_STORE_MATCH views=3 fields_per_view=7 tables=6 records=%s edges=%s dropped=%s\n", all["records"], all["edges"], withdraw["dropped"])
}

var abbrevToken = regexp.MustCompile(`\b(?:type|term)[0-9]+_[0-9]+\b`)

// Merge the selected verifier output against the entire historical ledger. The
// partition field is local to a translation. The statement, selection, shape
// verdict and lowering result must agree at the same original proof ID.
func compareProofs(roots, selected, ledger string) {
	wanted := make(map[int]bool)
	input := openLines(roots, nil)
	defer input.f.Close()
	for input.s.Scan() {
		id := number(input.s.Text())
		_, duplicate := wanted[id]
		require(!duplicate, "duplicate requested root %d", id)
		wanted[id] = false
	}
	checked(input.s.Err())
	require(len(wanted) > 0, "empty requested roots")
	fresh := openLines(selected, nil)
	defer fresh.f.Close()
	require(fresh.row() == "record_id\tpart\tstatement_q\tselection\tshape\tlower\tdecl_name\tcut_rank", "selected verdict header")
	sum := sha256.New()
	old := openLines(ledger, sum)
	defer old.f.Close()
	require(old.row() == "record_id\tpart\tstatement_q\tselection\tshape\tlower\tchecker\tdischarged_edges", "original verdict header")
	last, count := -1, 0
	for fresh.s.Scan() {
		s := strings.Split(fresh.s.Text(), "\t")
		require(len(s) == 8, "selected verdict extent")
		id := number(s[0])
		require(id > last && s[4] == "ok" && s[5] == "emitted" && s[6] == "Polyproof.HolPointed.dk_lem"+s[0] && s[7] == "0", "unordered, cut or refused selected verdict %d", id)
		for {
			require(old.s.Scan(), "selected proof %d absent from ledger", id)
			row := old.s.Bytes()
			i := bytes.IndexByte(row, '\t')
			require(i > 0, "invalid original proof row")
			n := number(string(row[:i]))
			if n < id {
				continue
			}
			r := strings.Split(string(row), "\t")
			require(n == id && len(r) == 8 && r[6] == "accept" && slices.Equal(r[2:6], s[2:6]), "original proof verdict differs at %d", id)
			break
		}
		if _, ok := wanted[id]; ok {
			wanted[id] = true
		}
		last = id
		count++
	}
	checked(fresh.s.Err())
	// Drain even if the last selected proof occurs early in the ledger. The
	// scanner may have already hashed a buffered suffix through its TeeReader.
	for old.s.Scan() {
	}
	checked(old.s.Err())
	require(fmt.Sprintf("%x", sum.Sum(nil)) == joinHash, "original proof ledger digest")
	for id, present := range wanted {
		require(present, "requested proof %d missing from selection", id)
	}
	fmt.Printf("HOL_SELECTED_VERDICTS requested=%d checked=%d cuts=0\n", len(wanted), count)
}

// HOL type definitions use original theorems as nonemptiness witnesses.
// Include their printed proof closure as candidates. The lowering entry point
// selects only the definitions and witnesses used by the requested roots.
func withTypeWitnesses(ids []int, index, catalogue string) []int {
	s := readSource(index)
	b := file(catalogue)
	pinned(b, "446bf779db8cb2b432f375c7e8908d2f0bf099f362928343597d63a80904a6a3", catalogue)
	keep := make([]bool, len(s.offset))
	for _, id := range ids {
		keep[id] = true
	}
	pending := bodyRefs(string(b))
	for len(pending) != 0 {
		id := pending[len(pending)-1]
		pending = pending[:len(pending)-1]
		require(id < len(keep) && s.used(id), "invalid type-definition proof %d", id)
		if !keep[id] {
			keep[id] = true
			pending = append(pending, s.printed(id)...)
		}
	}
	ids = ids[:0]
	for id, needed := range keep {
		if needed {
			ids = append(ids, id)
		}
	}
	return ids
}

// Keep the exact theorem lines and their transitive local abbreviations.
// Every input file is pinned by the two-checker ledger. An external lemma
// reference must have been copied from an earlier part or line.
func writeProofFiles(idsPath, index, catalogue, batch, partsDir, output string) {
	receipts := receiptRows(filepath.Join(batch, "parts-128-verdicts.tsv"))
	copied := make([]bool, number(receipts[128]["hi"])+1)
	input := openLines(idsPath, nil)
	var ids []int
	for input.s.Scan() {
		id := number(input.s.Text())
		require(id < len(copied) && (len(ids) == 0 || ids[len(ids)-1] < id), "out-of-range or unordered proof ID %d", id)
		ids = append(ids, id)
	}
	checked(input.s.Err())
	checked(input.f.Close())
	require(len(ids) > 0, "empty proof selection")
	requested := len(ids)
	ids = withTypeWitnesses(ids, index, catalogue)
	_, err := os.Stat(output)
	require(os.IsNotExist(err), "output directory must be new: %s", output)
	stage, err := os.MkdirTemp(filepath.Dir(output), ".selected-")
	checked(err)
	defer os.RemoveAll(stage)
	rows, abbreviations, written, partCount := 0, 0, 0, 0
	hashes := sha256.New()
	for p := 1; p <= 128 && rows < len(ids); p++ {
		r := receipts[p]
		hi := number(r["hi"])
		if ids[rows] > hi {
			continue
		}
		tag := fmt.Sprintf("%03d", p)
		prefix := filepath.Join(partsDir, tag, "dedukti_hol_full_part_"+strconv.Itoa(p))
		load := func(suffix, field string) string {
			b := file(prefix + suffix)
			pinned(b, r[field], prefix+suffix)
			return string(b)
		}
		needed := make(map[string]bool)
		var pending []string
		collect := func(s string) {
			for _, name := range abbrevToken.FindAllString(s, -1) {
				if !needed[name] {
					needed[name] = true
					pending = append(pending, name)
				}
			}
		}
		var proofs strings.Builder
		for line := range strings.Lines(load(".dk", "dk_part_q")) {
			if rows == len(ids) || ids[rows] > hi {
				break
			}
			name, _, ok := strings.Cut(line, " :")
			raw, theorem := strings.CutPrefix(name, "thm lem")
			require(ok && theorem, "malformed theorem in part %d", p)
			id := number(raw)
			require(id <= ids[rows], "missing proof %d", ids[rows])
			if id != ids[rows] {
				continue
			}
			_, body, ok := strings.Cut(line, " := ")
			require(ok, "missing proof body at %d", id)
			for _, dep := range bodyRefs(body) {
				require(dep < id && copied[dep], "open proof selection: %d requires %d", id, dep)
			}
			copied[id] = true
			collect(line)
			proofs.WriteString(line)
			rows++
		}
		if rows < len(ids) {
			require(ids[rows] > hi, "missing proof %d in part %d", ids[rows], p)
		}
		type definition struct{ name, line string }
		var ordered []definition
		defs := make(map[string]string)
		for _, src := range [][2]string{{"_type_abbrevs.dk", "dk_type_abb_q"}, {"_term_abbrevs.dk", "dk_term_abb_q"}} {
			for line := range strings.Lines(load(src[0], src[1])) {
				if line == "\n" || strings.HasPrefix(line, "(;") {
					continue
				}
				left, body, ok := strings.Cut(line, " := ")
				name, def := strings.CutPrefix(left, "def ")
				require(ok && def && abbrevToken.FindString(name) == name && name != "" && defs[name] == "", "invalid abbreviation in part %d: %s", p, left)
				defs[name] = body
				ordered = append(ordered, definition{name, line})
			}
		}
		for i := 0; i < len(pending); i++ {
			name := pending[i]
			body, ok := defs[name]
			require(ok, "missing abbreviation %s in part %d", name, p)
			collect(body)
		}
		var part strings.Builder
		for _, d := range ordered {
			if needed[d.name] {
				part.WriteString(d.line)
			}
		}
		part.WriteString(proofs.String())
		b := []byte(part.String())
		checked(os.WriteFile(filepath.Join(stage, "part"+tag+".dk"), b, 0644))
		abbreviations += len(needed)
		written += len(b)
		partCount++
		fmt.Fprintf(hashes, "%s\t%x\n", tag, digest(b))
	}
	require(rows == len(ids), "missing proof IDs after the final part")
	checked(os.Rename(stage, output))
	fmt.Printf("HOL_PROOF_FILES parts=%d proof_records=%d support_records=%d abbreviations=%d bytes=%d manifest_sha256=%x\n", partCount, requested, rows-requested, abbreviations, written, hashes.Sum(nil))
}

func main() {
	log.SetFlags(0)
	// Unwind the staged output directory before reporting an invalid input.
	defer func() {
		if failure := recover(); failure != nil {
			if e, ok := failure.(inputError); ok {
				log.Fatal(e.error)
			}
			panic(failure)
		}
	}()
	parts := flag.Int("parts", 128, "prefix of the 128 parts to check")
	proofWalk := flag.String("proof-walk", "", "sample of named proof roots")
	proofFiles := flag.String("proof-files", "", "ascending printed proof IDs to keep in cut-free Dedukti input")
	verdicts := flag.String("compare-proofs", "", "compare a cut-free selected proof ledger with the original")
	storeDB := flag.String("compare-store", "", "compare the incumbent's SQLite store with independent predictions")
	flag.Parse()
	if *verdicts != "" {
		require(flag.NArg() == 2 && *proofWalk == "" && *proofFiles == "" && *storeDB == "", "usage: HOLShardCheck -compare-proofs VERDICTS ROOTS JOINED-LEDGER")
		compareProofs(flag.Arg(0), *verdicts, flag.Arg(1))
		return
	}
	if *proofFiles != "" {
		require(flag.NArg() == 5 && *proofWalk == "" && *storeDB == "", "usage: HOLShardCheck -proof-files IDS INDEX TYPE-CATALOGUE BATCH-DIR PARTS-DIR NEW-OUTPUT-DIR")
		writeProofFiles(*proofFiles, flag.Arg(0), flag.Arg(1), flag.Arg(2), flag.Arg(3), flag.Arg(4))
		return
	}
	if *storeDB != "" {
		require(flag.NArg() == 2 && *proofWalk == "", "usage: HOLShardCheck -compare-store DATABASE CHECK-LOG STORE-LOG")
		compareStore(flag.Arg(0), flag.Arg(1), *storeDB)
		return
	}
	if *proofWalk != "" {
		require(flag.NArg() == 3, "usage: HOLShardCheck -proof-walk SAMPLE INDEX NAMES.tsv OUTPUT-DIR")
		walkProofs(flag.Arg(0), flag.Arg(1), *proofWalk, flag.Arg(2))
		return
	}
	require(flag.NArg() == 4 && *parts >= 1 && *parts <= 128, "usage: HOLShardCheck [-parts N] INDEX NAMES.tsv BATCH-DIR PARTS-DIR")
	g := readCorpus(flag.Arg(0), flag.Arg(1), filepath.Join(flag.Arg(2), "join-all-128.tsv"))
	receipts := receiptRows(filepath.Join(flag.Arg(2), "parts-128-verdicts.tsv"))
	defer g.join.f.Close()
	for p := 1; p <= *parts; p++ {
		tag := fmt.Sprintf("%03d", p)
		g.checkPart(p, filepath.Join(flag.Arg(3), tag), filepath.Join(flag.Arg(2), "pass_a", "p"+tag+"-ids.txt"), receipts[p])
	}
	if *parts == 128 {
		for g.next < len(g.heads) && !g.source.used(g.next) {
			g.next++
		}
		g.join.end()
		require(g.next == len(g.heads) && g.named == len(g.names) && fmt.Sprintf("%x", g.joinQ.Sum(nil)) == joinHash, "global used, named or joined extent")
	}
	state, passes := g.leastModel(g.seeds)
	require(len(state) == len(g.nodeID), "fresh closure disagrees with source-order derivations")
	records := len(g.byHead)
	slices.Sort(g.byHead)
	uniqueEdges := slices.Compact(g.byHead)
	byHead := gmap(uniqueEdges, 40, 0)
	edges := len(uniqueEdges)
	sel, st := gmap(g.selection, 32, 32), gmap(state, 32, 0)
	fmt.Printf("HOL_CHECK parts=%d records=%d edges=%d established=%d seeds=%d names=%d raw_arcs=%d printed_arcs=%d translated_records=%d premises=%d shards_sha256=%x\n",
		*parts, records, edges, len(state), len(g.seeds), g.named, g.sourceRefs, g.dkRefs, g.changed, g.premises, g.shards.Sum(nil))
	policy, baseView := view(sel, g.seeds)
	fmt.Printf("HOL_ROOTS selection=%x by_head=%x state=%x policy=%x view=%x passes=%d\n", sel, byHead, st, policy, baseView, passes)
	ax := digest([]byte("seed\taxiom_6"))
	if g.seeds[ax] {
		seeds := maps.Clone(g.seeds)
		delete(seeds, ax)
		residual, rounds := g.leastModel(seeds)
		reducedPolicy, reducedView := view(sel, seeds)
		fmt.Printf("HOL_WITHDRAW seed=axiom_6 surviving=%d dropped=%d state=%x policy=%x view=%x passes=%d\n", len(residual), len(state)-len(residual), gmap(residual, 32, 0), reducedPolicy, reducedView, rounds)
	}
	if *parts == 128 {
		g.checkInsertion(state, uniqueEdges)
	}
}
