"""Typeset the standalone paper offline in a fresh directory using pdfLaTeX."""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import os
from pathlib import Path
import platform
import re
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
BASE = "complex-structures"
PAPER = ROOT / "manuscript" / (BASE + ".tex")
SHIPPED = PAPER.with_suffix(".pdf")


def build(output: Path | None, check: bool, log: Path | None) -> None:
    engine = shutil.which("pdflatex")
    if not engine:
        raise SystemExit("pdflatex is missing")
    env = dict(os.environ, TZ="UTC", SOURCE_DATE_EPOCH=str(
        int(datetime(2026, 12, 15, tzinfo=timezone.utc).timestamp())))
    ver = subprocess.run([engine, "--version"], env=env, check=True,
                         stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    version = ver.stdout.decode("utf-8", errors="replace")
    print("Python", platform.python_version())
    print(version.splitlines()[0])
    command = [engine]
    if "miktex" in version.lower():
        command.append("--disable-installer")
    command += ["-no-shell-escape", "-halt-on-error", "-file-line-error",
                "-interaction=nonstopmode", PAPER.name]
    with tempfile.TemporaryDirectory(prefix="complex-atlas-") as tmp:
        work = Path(tmp)
        shutil.copyfile(PAPER, work / PAPER.name)
        previous = None
        for step in range(1, 6):
            completed = subprocess.run(command, env=env, cwd=work,
                                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            logfile = work / (BASE + ".log")
            if log and logfile.exists():
                shutil.copyfile(logfile, log)
            if completed.returncode:
                raise SystemExit(completed.stdout.decode("utf-8", errors="replace")[-2200:])
            data = logfile.read_text(encoding="utf-8", errors="replace")
            state = tuple((work / (BASE + ext)).read_bytes() for ext in (".aux", ".out"))
            if state == previous and not re.search(
                    r"Rerun to|Rerun LaTeX|Label\(s\) may have changed", data):
                break
            previous = state
        else:
            raise SystemExit("References did not stabilize within five runs")
        issues = [s for s in data.splitlines() if re.search(
            r"^!|[Oo]verfull \\[hv]box|Missing character|undefined references|"
            r"(?:LaTeX|Package \S+) Warning:", s)]
        if issues:
            raise SystemExit("\n".join(issues))
        pdf = (work / SHIPPED.name).read_bytes()
        if not pdf.startswith(b"%PDF-") or not pdf.rstrip().endswith(b"%%EOF"):
            raise SystemExit("PDF is missing its header or end marker")
        print("Stable after", step, "passes")
        print("SHA256", hashlib.sha256(pdf).hexdigest())
        if check:
            if pdf != SHIPPED.read_bytes():
                raise SystemExit("PDF differs from the release. Check engine, fonts and package versions.")
            print("PDF matches the release byte for byte")
        if output is not None:
            output.write_bytes(pdf)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--check", action="store_true", help="compare with the shipped PDF")
    group.add_argument("--output", type=Path, help="write to a specified PDF file")
    parser.add_argument("--log", type=Path, help="keep the last pass log outside the build directory")
    args = parser.parse_args()
    build(None if args.check else args.output or Path("complex-structures.pdf"),
          args.check, args.log)
