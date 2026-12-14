"""Check a standalone ED-IM SAT artifact. Python 3.11+ and Lean 4.34.1."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def run(*args, reject=None, silent=False):
    print("+", *args, flush=True)
    proc = subprocess.run(args, cwd=ROOT, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, timeout=900)
    out = proc.stdout.decode("utf-8", "replace")
    if not silent or proc.returncode:
        print(out, end="", flush=True)
    if reject is not None:
        require(proc.returncode != 0 and reject in out, "Unexpected Comparator result")
    else:
        require(proc.returncode == 0, f"Command failed {args}")
    return proc.stdout


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--hashes", action="store_true", help="check artifact files only")
    mode.add_argument("--full", action="store_true", help="also run Comparator and mutations")
    args = parser.parse_args()
    for line in (ROOT / "SHA256SUMS").read_text().splitlines():
        digest, name = line.split("  ", 1)
        target = ROOT / name
        require(target.resolve().is_relative_to(ROOT) and target.is_file()
                and hashlib.sha256(target.read_bytes()).hexdigest() == digest,
                f"Missing or changed file {name}")
    print("Source hashes match.", flush=True)
    if args.hashes:
        return
    plan = json.loads((ROOT / "evidence/plan.json").read_text())
    run(sys.executable, "report/reproduce.py")
    run("lake", "build", "--wfail", "Bridge")
    run("lake", "env", "lean", "-DwarningAsError=true", "Examples.lean")
    dimacs = run("lake", "env", "lean", "-DwarningAsError=true", "--run",
                 "Client.lean", silent=True)
    require(dimacs == (ROOT / "input.cnf").read_bytes(), "Lean and DIMACS differ")
    axioms = run("lake", "env", "lean", "-DwarningAsError=true", "Check.lean")
    require(axioms == (ROOT / "evidence/axioms.txt").read_bytes(), "Axiom report changed")
    for module in plan["replayed"]:
        run("lake", "env", "leanchecker", "--verbose", module)
    print("Core verification passed.")
    if args.full:
        for name, expected in plan["accepted"].items():
            config = json.loads((ROOT / (name + ".json")).read_text())
            require(config["theorem_names"] == expected, "Comparator contract drift")
            output = run("lake", "env", "comparator", name + ".json")
            require(b"Your solution is okay!" in output, "Missing Comparator verdict")
        for name, reason in plan["rejected"].items():
            run("lake", "env", "comparator", name + ".json", reject=reason)
        print("Both contracts passed and both mismatches were rejected as expected.")


if __name__ == "__main__":
    main()
