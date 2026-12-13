// Independent graph-store edit reader. All database reads share a read-only
// transaction. The only hand-entered edit data are the registered slot schedule,
// original p12 policy, policy withdrawals and the named checker-only probe.
package main

import (
	"bufio"
	"bytes"
	"crypto/sha256"
	"encoding/binary"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"sort"
	"strings"
)

type values map[string]bool
type rowMap map[string]string

func ensure(ok bool, message string) {
	if !ok {
		panic(message)
	}
}
func check(err error) {
	if err != nil {
		panic(err)
	}
}
func hx(b []byte) string     { return hex.EncodeToString(b) }
func raw(q string) []byte    { b, err := hex.DecodeString(q); check(err); return b }
func digest(b []byte) string { h := sha256.Sum256(b); return hx(h[:]) }
func named(s string) string  { return digest([]byte(s)) }
func u32(n int) []byte       { return binary.BigEndian.AppendUint32(nil, uint32(n)) }
func u64(n int) []byte       { return binary.BigEndian.AppendUint64(nil, uint64(n)) }
func magic(s string) []byte  { return []byte(s + "\x00") }
func addQs(b []byte, qs ...string) []byte {
	for _, q := range qs {
		ensure(len(q) == 64, "digest width")
		b = append(b, raw(q)...)
	}
	return b
}
func keys[T any](m map[string]T) []string {
	a := make([]string, 0, len(m))
	for k := range m {
		a = append(a, k)
	}
	sort.Strings(a)
	return a
}
func writeJSON(p string, v any) []byte {
	b, err := json.Marshal(v)
	check(err)
	b = append(b, '\n')
	check(os.WriteFile(p, b, 0644))
	return b
}
func qlist(b []byte, qs []string) []byte { return addQs(append(b, u32(len(qs))...), qs...) }

type event struct{ q, parent, revision string }
type view struct{ key, sel, by, policy, sem, context, state string }
type evidence struct {
	edge, checker, request, context string
	out                             byte
}
type source struct {
	Witness    string `json:"witness"`
	Occurrence int    `json:"occurrence"`
	Edge       string `json:"edgeQ"`
}
type rule struct {
	Source source   `json:"source"`
	Pre    []string `json:"premises"`
	Head   string   `json:"head"`
}
type input struct {
	Seeds []string `json:"seeds"`
	Rules []rule   `json:"rules"`
	Names []string `json:"names"`
}
type mark struct {
	Source *source  `json:"source"`
	Rank   int      `json:"rank"`
	Pre    []string `json:"premises"`
	Head   string   `json:"head"`
}
type manifest struct {
	View       string   `json:"view"`
	By         string   `json:"byHead"`
	Tip        string   `json:"tip"`
	Cut        string   `json:"verdictCut"`
	Registry   string   `json:"registry"`
	Profile    string   `json:"profile"`
	Seeds      []string `json:"seeds"`
	Trusted    []string `json:"trusted"`
	Registered []string `json:"registered"`
	All        bool     `json:"allCheckers"`
}
type assignment struct {
	Event     string `json:"event"`
	Slot      string `json:"slot"`
	Selection string `json:"selection"`
}
type grant struct {
	Revision string `json:"revision"`
	Edge     string `json:"edge"`
	Request  string `json:"request"`
}
type history struct {
	Assignments []assignment `json:"assignments"`
	Grants      []grant      `json:"grants"`
}
type db struct {
	pages, units, requests map[string][]byte
	edges                  map[string]rule
	verdicts               map[string][]evidence
	views                  []view
	children               map[string]event
	receiptPairs           []string
}

func readDB(path string) *db {
	d := &db{pages: map[string][]byte{}, units: map[string][]byte{}, requests: map[string][]byte{},
		edges: map[string]rule{}, verdicts: map[string][]evidence{}, children: map[string]event{}}
	query := `BEGIN;
SELECT 'p',hex(h),hex(bytes) FROM gnode;
SELECT 'o',kind,hex(q),hex(bytes) FROM object WHERE kind IN(6,8,10);
SELECT 'r',hex(e.q),hex(v.q),hex(o.bytes) FROM verdict v LEFT JOIN edge e ON e.eid=v.edge
LEFT JOIN object o ON o.kind=11 AND o.q=v.q ORDER BY e.q,v.q;
SELECT 'a',hex(q),hex(parent),hex(target),writer,op FROM event;
SELECT 'v',hex(key),hex(selection),hex(by_head),hex(policy),hex(semantics),hex(context),hex(state) FROM view;
COMMIT;`
	cmd := exec.Command("sqlite3", "-batch", "-bail", "-readonly", path, query)
	stream, err := cmd.StdoutPipe()
	check(err)
	cmd.Stderr = os.Stderr
	check(cmd.Start())
	sc := bufio.NewScanner(stream)
	sc.Buffer(make([]byte, 65536), 16<<20)
	for sc.Scan() {
		f := strings.Split(strings.ToLower(sc.Text()), "|")
		switch f[0] {
		case "p":
			b := raw(f[2])
			ensure(digest(b) == f[1], "page hash")
			d.pages[f[1]] = b
		case "o":
			q, b := f[2], raw(f[3])
			ensure(digest(b) == q, "object hash")
			switch f[1] {
			case "6":
				d.requests[q] = b
			case "8":
				ensure(len(b) == 167 && bytes.HasPrefix(b, magic("urev/1")), "unit frame")
				d.units[q] = b
			case "10":
				ensure(len(b) >= 75 && bytes.HasPrefix(b, magic("edge/1")), "edge magic")
				n := int(binary.BigEndian.Uint32(b[39:43]))
				ensure(len(b) == 75+32*n, "edge length")
				ps := make([]string, n)
				for i := range ps {
					ps[i] = hx(b[43+32*i : 75+32*i])
				}
				d.edges[q] = rule{source{hx(b[len(b)-32:]), 0, q}, ps, hx(b[7:39])}
			}
		case "r":
			b := raw(f[3])
			ensure(len(b) == 139 && digest(b) == f[2] && bytes.HasPrefix(b, magic("verdict/1")), "verdict frame")
			v := evidence{hx(b[10:42]), hx(b[42:74]), hx(b[74:106]), hx(b[106:138]), b[138]}
			ensure(v.edge == f[1], "receipt subject")
			d.verdicts[v.edge] = append(d.verdicts[v.edge], v)
			d.receiptPairs = append(d.receiptPairs, f[1]+f[2])
		case "a":
			ensure(f[4] == "1" && f[5] == "1", "fixture writer")
			pre := f[2]
			if pre == "" {
				pre = strings.Repeat("00", 32)
			}
			b := addQs(append(magic("event/1"), u32(1)...), pre)
			b = addQs(append(b, 1), f[3])
			ensure(digest(b) == f[1], "event frame")
			_, exists := d.children[f[2]]
			ensure(!exists, "unregistered competing event")
			d.children[f[2]] = event{f[1], f[2], f[3]}
		case "v":
			ensure(digest(addQs(magic("view/1"), f[2], f[4], f[5], f[6])) == f[1], "view frame")
			d.views = append(d.views, view{f[1], f[2], f[3], f[4], f[5], f[6], f[7]})
		default:
			panic("capture row")
		}
	}
	check(sc.Err())
	check(cmd.Wait())
	return d
}

func (d *db) walk(q string, kw, vw int, out rowMap) {
	b := d.pages[q]
	ensure(len(b) >= 3, "missing map page")
	switch b[0] {
	case 2:
		ensure(len(b) == 3 && int(b[1]) == kw && int(b[2]) == vw, "empty map")
	case 0:
		ensure(len(b) >= 7 && int(b[1]) == kw && int(b[2]) == vw, "leaf shape")
		n := int(binary.BigEndian.Uint32(b[3:7]))
		ensure(n >= 1 && n <= 64 && len(b) == 7+n*(kw+vw), "leaf count")
		for i := 7; i < len(b); i += kw + vw {
			k := hx(b[i : i+kw])
			_, seen := out[k]
			ensure(!seen, "duplicate map key")
			out[k] = hx(b[i+kw : i+kw+vw])
		}
	case 1:
		ensure(len(b) >= 75, "branch shape")
		d.walk(hx(b[len(b)-64:len(b)-32]), kw, vw, out)
		d.walk(hx(b[len(b)-32:]), kw, vw, out)
	default:
		panic("map tag")
	}
}
func (d *db) entries(q string, kw, vw int) rowMap {
	out := rowMap{}
	d.walk(q, kw, vw, out)
	return out
}

// Rebuild the canonical Patricia map from fresh sorted columns. This is also used
// for all seven stored state roots and for each intermediate slot update.
func mapRoot(rows rowMap, kw, vw int) string {
	var build func([]string) string
	build = func(ks []string) string {
		if len(ks) == 0 {
			return digest([]byte{2, byte(kw), byte(vw)})
		}
		if len(ks) <= 64 {
			b := append([]byte{0, byte(kw), byte(vw)}, u32(len(ks))...)
			for _, k := range ks {
				ensure(len(k) == 2*kw && len(rows[k]) == 2*vw, "map widths")
				b = append(b, raw(k)...)
				b = append(b, raw(rows[k])...)
			}
			return digest(b)
		}
		lo, hi := raw(ks[0]), raw(ks[len(ks)-1])
		bit := 0
		for (lo[bit/8]^hi[bit/8])&(0x80>>uint(bit%8)) == 0 {
			bit++
		}
		split := sort.Search(len(ks), func(i int) bool { return raw(ks[i])[bit/8]&(0x80>>uint(bit%8)) != 0 })
		b := binary.BigEndian.AppendUint16([]byte{1}, uint16(bit))
		b = append(b, u64(len(ks))...)
		prefix := append([]byte{}, lo[:(bit+7)/8]...)
		if bit%8 != 0 {
			prefix[len(prefix)-1] &= byte(0xff << (8 - bit%8))
		}
		return digest(addQs(append(b, prefix...), build(ks[:split]), build(ks[split:])))
	}
	return build(keys(rows))
}

func profile(h history) string {
	b := append(magic("mstnf/dk-slot-updates/1"), u64(len(h.Assignments))...)
	for _, a := range h.Assignments {
		b = addQs(b, a.Event, a.Slot, a.Selection)
	}
	b = append(b, u64(len(h.Grants))...)
	for _, g := range h.Grants {
		b = addQs(b, g.Revision, g.Edge, g.Request)
	}
	return digest(b)
}
func rank(i input) []mark {
	// Simultaneous rounds. The ordered first witness for a newly derived head
	// is retained. Nothing newly derived can supply a premise in the same round.
	out := []mark{}
	seen := values{}
	for _, q := range i.Seeds {
		seen[q] = true
		out = append(out, mark{nil, 0, []string{}, q})
	}
	for stage := 1; ; stage++ {
		next := map[string]mark{}
		for _, r := range i.Rules {
			if seen[r.Head] {
				continue
			}
			if _, ok := next[r.Head]; ok {
				continue
			}
			all := true
			for _, p := range r.Pre {
				if !seen[p] {
					all = false
					break
				}
			}
			if all {
				s := r.Source
				next[r.Head] = mark{&s, stage, r.Pre, r.Head}
			}
		}
		if len(next) == 0 {
			break
		}
		for _, q := range keys(next) {
			seen[q] = true
			out = append(out, next[q])
		}
	}
	return out
}

func produce(d *db, base manifest, label, dir string, schedule []string) {
	h := history{[]assignment{}, []grant{}}
	sl := rowMap{}
	tip := ""
	historical := map[string]values{}
	for _, slot := range schedule {
		e, ok := d.children[tip]
		ensure(ok, "absent scheduled assertion")
		tip = e.q
		key := named("hol_light/" + slot)
		sl[key] = e.revision
		root := mapRoot(sl, 32, 32)
		ensure(len(d.pages[root]) > 0, "missing intermediate selection "+label)
		h.Assignments = append(h.Assignments, assignment{tip, key, root})
		if _, ok := historical[e.revision]; !ok {
			f := d.units[e.revision]
			ensure(len(f) == 167, "missing revision")
			m := values{}
			for q := range d.entries(hx(f[7:39]), 32, 0) {
				m[q] = true
			}
			historical[e.revision] = m
		}
	}
	sel := mapRoot(sl, 32, 32)
	cat := values{}
	names := values{}
	selectedHeads := rowMap{}
	for _, rev := range sl {
		for q := range historical[rev] {
			cat[q] = true
		}
	}
	by := rowMap{}
	for q := range cat {
		r := d.edges[q]
		ensure(r.Head != "", "missing catalog edge")
		by[r.Head[:16]+q] = ""
		names[r.Head] = true
		for _, p := range r.Pre {
			names[p] = true
		}
	}
	byRoot := mapRoot(by, 40, 0)
	m := base
	ensure(!m.All, "registered edit policy requires any trusted checker")
	m.Seeds = []string{}
	for _, s := range base.Seeds {
		if label == "e-before" && !names[s] {
			continue
		}
		if label == "f-after" && s == named("seed\taxiom_6") {
			continue
		}
		m.Seeds = append(m.Seeds, s)
		names[s] = true
	}
	if label == "g-after" {
		conleche := named("checker:con-leche:c8f4c508b64873d1fe65e916c3d3e38c0baa21c7b6e5bbbd2157113c5179fec7")
		lean4lean := named("checker:lean4lean:dbcc0a59f49936f2055f6a61115a5df1217b38da56eba64fb2d29c8f7bd29a52")
		ensure(len(m.Trusted) == 2 && ((m.Trusted[0] == conleche && m.Trusted[1] == lean4lean) ||
			(m.Trusted[0] == lean4lean && m.Trusted[1] == conleche)), "original two checkers")
		m.Trusted = []string{conleche}
	}
	if strings.HasPrefix(label, "g-") {
		req := named("req:l4l_only")
		edge := digest(addQs(append(addQs(magic("edge/1"), named("stmt:l4l_only_probe")), u32(0)...), named("wit:l4l_only_probe")))
		rev := sl[named("hol_light/l4l_only_unit")]
		ensure(historical[rev][edge] && string(d.requests[req]) == "req:l4l_only", "checker probe")
		h.Grants = append(h.Grants, grant{rev, edge, req})
	}
	trusted := values{}
	for _, q := range m.Trusted {
		trusted[q] = true
	}
	pol := digest(qlist(qlist(append(magic("policy/1"), 0), m.Seeds), m.Trusted))
	var v view
	for _, row := range d.views {
		if row.sel == sel && row.policy == pol && row.by == byRoot {
			ensure(v.key == "", "ambiguous view")
			v = row
		}
	}
	ensure(v.key != "", fmt.Sprintf("no view for %s: selection=%s policy=%s by=%s seeds=%d", label, sel, pol, byRoot, len(m.Seeds)))
	receiptFrame := append(magic("mstnf/dk-verdict-cut/1"), u64(len(d.receiptPairs))...)
	for _, pair := range d.receiptPairs {
		receiptFrame = append(receiptFrame, raw(pair)...)
	}
	m.Cut = digest(receiptFrame)
	m.By = byRoot
	m.View = v.key
	m.Tip = tip
	m.Profile = profile(h)
	ensure(digest(qlist(magic("mstnf/dk-checker-registry/1"), m.Registered)) == m.Registry, "registry")
	pin := digest(addQs(magic("mstnf/dk-request/1"), m.View, m.By, m.Tip, m.Cut, m.Registry, m.Profile))
	i := input{m.Seeds, []rule{}, keys(names)}
	reused := 0
	explicit := 0
	canonical := map[string]string{}
	active := values{}
	for _, rev := range sl {
		active[rev] = true
	}
	for rev := range historical {
		canonical[named("request:"+rev)] = rev
	}
	for q := range cat {
		seen := values{}
		for _, ev := range d.verdicts[q] {
			rev, ok := canonical[ev.request]
			if ok {
				ensure(string(d.requests[ev.request]) == "request:"+rev && historical[rev][q], "standard request ownership")
				if !active[rev] {
					reused++
				}
			} else {
				found := false
				for _, g := range h.Grants {
					if g.Edge == q && g.Request == ev.request && historical[g.Revision][q] {
						found = true
					}
				}
				ensure(found, "unbound explicit request")
				explicit++
			}
			if ev.context == v.context && ev.out == 1 && trusted[ev.checker] {
				seen[ev.checker] = true
			}
		}
		if len(seen) > 0 && (!m.All || len(seen) == len(trusted)) {
			i.Rules = append(i.Rules, d.edges[q])
		}
	}
	sort.Slice(i.Rules, func(a, b int) bool {
		x, y := i.Rules[a], i.Rules[b]
		if x.Head != y.Head {
			return x.Head < y.Head
		}
		return x.Source.Edge < y.Source.Edge
	})
	rows := rank(i)
	for _, r := range rows {
		selectedHeads[r.Head] = ""
	}
	ensure(mapRoot(selectedHeads, 32, 0) == v.state, "computed state root")
	stored := d.entries(v.state, 32, 0)
	ensure(len(stored) == len(selectedHeads), "state cardinality")
	for q := range selectedHeads {
		_, ok := stored[q]
		ensure(ok, "missing stored head")
	}
	sub := filepath.Join(dir, label)
	check(os.MkdirAll(sub, 0755))
	writeJSON(filepath.Join(sub, "manifest.json"), m)
	writeJSON(filepath.Join(sub, "history.json"), h)
	wire, err := json.Marshal(i)
	check(err)
	payload := digest(append(wire, '\n'))
	context := map[string]string{"request": pin, "view": v.key, "selection": v.sel, "byHead": byRoot, "tip": tip, "verdictCut": m.Cut, "policy": v.policy, "registry": m.Registry, "context": v.context, "semantics": v.sem, "profile": m.Profile}
	writeJSON(filepath.Join(sub, "target.json"), map[string]any{"context": context, "projection": named("mstnf/dk-portable-ranked/1"), "payload": payload})
	b := writeJSON(filepath.Join(sub, "reference.json"), rows)
	check(os.WriteFile(filepath.Join(sub, "pin"), []byte(pin+"\n"), 0644))
	check(os.WriteFile(filepath.Join(sub, "state"), []byte(v.state+"\n"), 0644))
	fmt.Printf("%s\t%s\t%s\t%s\t%d\t%d\t%d\t%d\t%d\t%d\t%s\t%s\n", label, pin, v.key, v.state, len(h.Assignments), len(cat), len(i.Rules), len(rows), reused, explicit, payload, digest(b))
}

func main() {
	if len(os.Args) != 4 {
		panic("EditReference STORE-DIRECTORY P12-REQUEST.json OUTPUT-DIRECTORY")
	}
	dir, baseFile, out := os.Args[1], os.Args[2], os.Args[3]
	b, err := os.ReadFile(baseFile)
	check(err)
	var base manifest
	check(json.Unmarshal(b, &base))
	const p1 = "part_001"
	const p2 = "part_002"
	const cyc = "cycle_probe"
	const probe = "l4l_only_unit"
	cases := []struct {
		file   string
		labels []string
		paths  [][]string
	}{
		{"p12-base", []string{"e-before", "e-after"}, [][]string{{p1}, {p1, p2}}},
		{"edit-a", []string{"a"}, [][]string{{p1, p2, p1}}},
		{"edit-b", []string{"b"}, [][]string{{p1, p2, p1, p2}}},
		{"edit-c", []string{"c"}, [][]string{{p1, p2, p1}}},
		{"edit-d", []string{"d"}, [][]string{{p1, p2, p1, p2}}},
		{"edit-fg-controls", []string{"f-before", "f-after", "g-before", "g-after"}, [][]string{{p1, p2, cyc}, {p1, p2, cyc}, {p1, p2, cyc, probe}, {p1, p2, cyc, probe}}},
	}
	for _, c := range cases {
		d := readDB(filepath.Join(dir, c.file+".sqlite"))
		for j, label := range c.labels {
			produce(d, base, label, out, c.paths[j])
		}
	}
}
