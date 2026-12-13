// Recreate one HOL Light source part and its incumbent graph shard from the
// published, two-checker batch receipts. Keep the source for object delivery.
package main

import (
	"bytes"
	"crypto/sha256"
	"encoding/csv"
	"encoding/hex"
	"fmt"
	"io"
	"log"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
)

const masterHash = "7e5d25686e1cd35d7168e1c723d3ba906b14a691eebb0189ef9deeeeb77c040c"
const namesHash = "8fb870880ac34d71431f77d52c166ccbbc7fa479d15eb5e3e202f7d550f0385b"

func checkFile(path, expected string) error {
	f, err := os.Open(path)
	if err != nil {
		return err
	}
	defer f.Close()
	h := sha256.New()
	if _, err = io.Copy(h, f); err != nil {
		return err
	}
	if got := hex.EncodeToString(h.Sum(nil)); got != expected {
		return fmt.Errorf("digest mismatch %s: got %s, expected %s", path, got, expected)
	}
	return nil
}

func receipt(batch, part string) (map[string]string, error) {
	data, err := os.ReadFile(filepath.Join(batch, "parts-128-verdicts.tsv"))
	if err != nil {
		return nil, err
	}
	if fmt.Sprintf("%x", sha256.Sum256(data)) != masterHash {
		return nil, fmt.Errorf("batch master digest mismatch")
	}
	t := csv.NewReader(bytes.NewReader(data))
	t.Comma = '\t'
	table, err := t.ReadAll()
	if err != nil {
		return nil, err
	}
	for _, fields := range table[1:] {
		r := make(map[string]string, len(fields))
		for j, key := range table[0] {
			r[key] = fields[j]
		}
		if r["part_id"] != part {
			continue
		}
		if r["conleche_verdict"] != "accept" || r["l4l_verdict"] != "accept" ||
			r["shape_refused"] != "0" || r["lower_refused"] != "0" {
			return nil, fmt.Errorf("part %s lacks both acceptances", part)
		}
		return r, nil
	}
	return nil, fmt.Errorf("no part %q in master", part)
}

func runIn(dir, bin string, args ...string) error {
	c := exec.Command(bin, args...)
	c.Dir, c.Stdout, c.Stderr = dir, os.Stdout, os.Stderr
	return c.Run()
}

func replay(part int, hol, batch, extractor, out string) error {
	id := strconv.Itoa(part)
	tag := fmt.Sprintf("%03d", part)
	r, err := receipt(batch, id)
	if err != nil {
		return err
	}
	names := filepath.Join(hol, "part-001-probe", "names.tsv")
	verdicts := filepath.Join(batch, "verdicts", "part"+tag+"-verdicts.tsv")
	premises := filepath.Join(batch, "premises", "part"+tag+"-premises.tsv")
	for _, f := range [][2]string{
		{names, namesHash}, {verdicts, r["verdicts_q"]},
		{filepath.Join(batch, "used", "part"+tag+"-used.tsv"), r["used_q"]},
		{filepath.Join(batch, "pass_a", "p"+tag+"-ids.txt"), r["ids_q"]},
	} {
		if err := checkFile(f[0], f[1]); err != nil {
			return err
		}
	}
	if r["premises_q"] == "none" {
		header, err := os.ReadFile(premises)
		if err != nil {
			return err
		}
		if part != 1 || string(header) != "record_id\tstatement_q\tselection\tcanon_dag\n" {
			return fmt.Errorf("unexpected premises for %s", tag)
		}
	} else if err := checkFile(premises, r["premises_q"]); err != nil {
		return err
	}

	if err := os.MkdirAll(out, 0755); err != nil {
		return err
	}
	dir, err := os.MkdirTemp(out, ".part"+tag+"-")
	if err != nil {
		return err
	}
	defer os.RemoveAll(dir)
	base := "dedukti_hol_full"
	for _, input := range [][2]string{{"dg", "partition-plan"}, {"pos", "index"}, {"prf", "index"}, {"sig", "signature"}, {"use", "index"}} {
		name := base + "." + input[0]
		if err := os.Symlink(filepath.Join(hol, input[1], name), filepath.Join(dir, name)); err != nil {
			return err
		}
	}
	if err := runIn(dir, filepath.Join(hol, "exporter", "hol2dk"), "part", id, r["lo"], r["hi"], base+".dk"); err != nil {
		return err
	}
	prefix := base + "_part_" + id
	src, ty, tm := prefix+".dk", prefix+"_type_abbrevs.dk", prefix+"_term_abbrevs.dk"
	for _, f := range [][2]string{{src, "dk_part_q"}, {ty, "dk_type_abb_q"}, {tm, "dk_term_abb_q"}} {
		if err := checkFile(filepath.Join(dir, f[0]), r[f[1]]); err != nil {
			return err
		}
	}
	shard := "part" + tag + ".gshard"
	if err := runIn(dir, extractor, "extract-shard", id, hol, ty, tm, src, premises, verdicts, names, shard); err != nil {
		return err
	}
	if err := os.Rename(dir, filepath.Join(out, tag)); err != nil {
		return err
	}
	fmt.Printf("PART_OK\t%s\t%s\n", tag, r["used_records"])
	return nil
}

func main() {
	log.SetFlags(0)
	if len(os.Args) != 6 {
		log.Fatal("usage: HOLPartReplay PART HOL-DIR BATCH-DIR EXTRACTOR OUTPUT-DIR")
	}
	p, err := strconv.Atoi(os.Args[1])
	if err != nil || p < 1 || p > 128 {
		log.Fatal("expected a part number in 1..128")
	}
	args := make([]string, 4)
	for j, path := range os.Args[2:] {
		if strings.TrimSpace(path) == "" {
			log.Fatal("empty path")
		}
		args[j], err = filepath.Abs(path)
		if err != nil {
			log.Fatal(err)
		}
	}
	if err := replay(p, args[0], args[1], args[2], args[3]); err != nil {
		log.Fatal(err)
	}
}
