"""Build the new graph and induction checks using only the release and Lean core.

Start in an empty output directory. Compile and replay ActiveLetters before any
source calculus, comparison to BM4 or proof reduction has been compiled.
Then build the other checks and run the inventory and kernel replay.
"""
from __future__ import annotations

import argparse
import csv
from hashlib import sha256
import os
from pathlib import Path
import re
import runpy
import shutil
import subprocess
import sys

HERE = Path(__file__).resolve().parent
DRIVER = HERE.parent / "replay.py"
RP = runpy.run_path(str(DRIVER))
PIVOT = RP["PIVOT"]
PIN = "31ca1c254a4bac90c969e8684f2cd74bd6773612914011ae96ec6ea1e322340b"
GRAPH = {
    "PivotGraph", "PivotTrees", "PivotForest", "PivotRows", "PivotGeometry",
    "PivotPatterns", "PivotClosure", "PivotDepth", "PivotCopies", "PivotSelection",
    "PivotNative", "PivotRoute", "PivotRepresent",
}


def need(ok, reason):
    if not ok:
        raise ValueError(reason)


EARLY = {"Permissions", "Networks", "FreeGraphs", "NetworkTermination", "ActiveLetters"}


def inputs(graphs_only=False):
    manifest = RP["EVIDENCE"] / "Pivot-modules.tsv"
    raw = manifest.read_bytes().replace(b"\r\n", b"\n")
    need(sha256(raw).hexdigest() == PIN, "Pivot module inventory has changed")
    rows = csv.DictReader(raw.decode().splitlines(), delimiter="\t")
    records = {r["module"]: r for r in rows}
    files = RP["modules"]("Induction")
    seen = set()
    stages = []
    loading = set()

    def include(name):
        if name in ("Init", "Lean.Elab.Command") or name in seen:
            return
        need(name not in loading, f"Cyclic import involving {name}")
        loading.add(name)
        if name in files:
            p = files[name]
        else:
            need(name in records, f"Unknown import {name}")
            p = PIVOT / (name + ".lean")
            need(records[name]["sha256_lf"] == RP["UP"]["digest"](p), f"Changed source {p.name}")
        src = p.read_text(encoding="utf-8")
        for dep in re.findall(r"^import ([\w.]+)$", src, re.M):
            include(dep)
        loading.remove(name)
        seen.add(name)
        stages.append((name, p))

    include("ActiveLetters")
    need(seen == GRAPH | EARLY, "Unexpected graph dependencies")
    if graphs_only:
        return records, stages
    for name in files:
        include(name)
    need(len(seen - files.keys()) == 59, "Unexpected import closure")
    return records, stages


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--lean", type=Path, required=True, help="Lean 4.33.0 compiler binary")
    ap.add_argument("--build", type=Path, required=True, help="New or empty directory")
    ap.add_argument("--compare", action="store_true", help="Compare with released reports")
    ap.add_argument("--graphs-only", action="store_true", help="Stop after the isolated graph proof")
    args = ap.parse_args()
    need(not (args.graphs_only and args.compare), "Full build needed with --compare")
    lean, build = args.lean.resolve(), args.build.resolve()
    build.mkdir(parents=True, exist_ok=True)
    need(not any(build.iterdir()), "Use an empty directory")
    env = dict(os.environ, LEAN_NUM_THREADS="1", LEAN_PATH=str(build))
    version = subprocess.check_output([str(lean), "--version"], cwd=build, env=env).decode()
    need(RP["VERSIONS"]["Induction"] in version, "Lean version mismatch")
    print(version.strip(), flush=True)
    records, stages = inputs(args.graphs_only)
    # The first stage uses copies of just these 18 sources in the empty
    # build. It needs no matrix file, proof syntax or generated object.
    isolated = build / "isolated"
    isolated.mkdir()
    for i, (name, p) in enumerate(stages, 1):
        if name in GRAPH | EARLY:
            q = isolated / p.name
            shutil.copyfile(p, q)
            need(q.read_bytes() == p.read_bytes(), "Graph input copy mismatch")
            p = q
        cmd = [str(lean), "-j1", "--root=" + str(p.parent), "-DwarningAsError=true",
               "-o", name + ".olean", str(p)]
        proc = subprocess.run(cmd, cwd=build, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        log = build / (name + ".log")
        log.write_bytes(proc.stdout)
        need(not proc.returncode, f"Lean failed for {name}. Inspect {log}")
        data = proc.stdout.replace(b"\r\n", b"\n")
        RP["CORE"]["audit"](p.parent, name, data)
        if name in records:
            need(sha256(data).hexdigest() == records[name]["log_sha256_lf"], f"Changed log for {name}")
        print(f"{i:02} {name} checked", flush=True)
        if name == "ActiveLetters":
            cmd = [str(lean.with_name("leanchecker" + lean.suffix)), "--fresh", name]
            check = subprocess.run(cmd, cwd=build, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            (build / "check-ActiveLetters.txt").write_bytes(check.stdout)
            need(not check.returncode and not check.stdout, "Isolated graph replay failed")
            lines = ["command leanchecker --fresh ActiveLetters", "Lean revision " + RP["VERSIONS"]["Induction"]]
            for item in sorted(isolated.glob("*.lean"), key=lambda p: p.name.casefold()):
                lines.append(RP["UP"]["digest"](item) + "  " + item.name)
            lines.extend(["exit 0", "combined output SHA-256 " + sha256(check.stdout).hexdigest()])
            report = "\n".join(lines) + "\n"
            (build / "Induction-isolated.txt").write_text(report, encoding="utf-8", newline="\n")
            if args.compare:
                old = RP["EVIDENCE"] / "Induction-isolated.txt"
                need(report == old.read_text(encoding="utf-8"),
                     "Changed isolated transcript")
            print("Isolated graph replay OK. 13 graph inputs and 5 new files.", flush=True)
            if args.graphs_only:
                return
    cmd = [sys.executable, "-B", str(DRIVER), "Induction", "--build", str(build), "--lean", str(lean)]
    if args.compare:
        cmd.append("--compare")
    subprocess.run(cmd, check=True)


if __name__ == "__main__":
    main()
