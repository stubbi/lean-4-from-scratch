#!/usr/bin/env python3
"""Run every Lean file listed in .github/expected-messages.json with `lake env lean` and compare its errors and
warnings, by line, with the ones recorded there (from the Lean playground, when the files were generated).

A solution or a tactic sheet has no errors and no warnings. An assignment may have some on purpose: a file to repair,
tests that fail until you write the functions, sorries to fill in; its "why" says which. Information messages
(#eval, #check, exact? suggestions) are not compared.
Usage: python3 .github/scripts/check_files.py [FILE ...]   (default: every listed file)
"""
import json, os, re, subprocess, sys
from concurrent.futures import ThreadPoolExecutor

EXPECTED = json.load(open(os.path.join(os.path.dirname(__file__), "..", "expected-messages.json"), encoding="utf-8"))["files"]
MESSAGE = re.compile(r"^(?P<file>.+?\.lean):(?P<line>\d+):(?P<col>\d+): (?P<sev>error|warning)\b")
WORKERS = int(os.environ.get("WORKERS", "2"))   # each `import Mathlib` takes a few GB of memory


def run(path):
    try:
        p = subprocess.run(["lake", "env", "lean", path], capture_output=True, text=True, timeout=1800)
        out = p.stdout + p.stderr
    except subprocess.TimeoutExpired:
        return path, None, "timed out after 30 minutes"
    got = sorted([m["sev"], int(m["line"])] for m in map(MESSAGE.match, out.splitlines())
                 if m and os.path.normpath(m["file"]).endswith(os.path.normpath(path)))
    # Lean exits with 1 when the file has an error; any other failure (lake, a missing toolchain) has no error line
    if p.returncode != 0 and not any(sev == "error" for sev, _ in got):
        return path, None, f"`lake env lean` failed (exit {p.returncode}) without an error in the file:\n{out}"
    return path, got, out


def main():
    paths = sys.argv[1:] or sorted(EXPECTED)
    bad = 0
    with ThreadPoolExecutor(WORKERS) as pool:
        for path, got, out in pool.map(run, paths):
            want = sorted(list(x) for x in EXPECTED[path]["messages"])
            if got == want:
                print(f"ok    {path}" + (f"  ({len(want)} expected: {EXPECTED[path]['why']})" if want else ""))
                continue
            bad += 1
            print(f"FAIL  {path}")
            if got is None:
                print(f"::error file={path}::{out}")
                continue
            for sev, line in sorted(map(tuple, got)):
                if [sev, line] not in want: print(f"::error file={path},line={line}::unexpected {sev} (not in expected-messages.json)")
            for sev, line in sorted(map(tuple, want)):
                if [sev, line] not in got: print(f"::error file={path},line={line}::expected {sev} is missing")
            print("\n".join("      " + l for l in out.strip().splitlines()[:40]))
    print(f"\n{len(paths) - bad} of {len(paths)} files as expected")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
