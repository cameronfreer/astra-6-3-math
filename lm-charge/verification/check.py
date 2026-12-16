"""Check the release files, reference syntax and optional clean PDF rebuild."""

import argparse
from collections import Counter
import hashlib
from pathlib import Path
import posixpath
import re
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
STEM = "charge-and-lebesgue-measurability"
TEX = "manuscript/" + STEM + ".tex"
PDF = "manuscript/" + STEM + ".pdf"
MANIFEST = "SHA256SUMS"
FILES = {
    "README.md", "PROJECT.md", TEX, PDF,
    "verification/CLAIMS.md", "verification/SOURCES.md",
    "verification/FOUNDATIONS.md", "verification/FINDINGS.md",
    "verification/RELEASE.md", "verification/check.py",
}


class CheckError(Exception):
    """A release-specific consistency check failed."""


def require(ok, message):
    if not ok:
        raise CheckError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def check_manifest(content, items):
    seen = set()
    for line in content.splitlines():
        m = re.fullmatch(r"([0-9a-f]{64})  ([A-Za-z0-9_./-]+)", line)
        require(m, "invalid manifest line")
        digest, name = m.groups()
        require(name in FILES, "unexpected path in manifest: " + name)
        require(name not in seen, "duplicate path in manifest: " + name)
        seen.add(name)
        require(sha(items[name]) == digest, "checksum mismatch: " + name)
    require(seen == FILES, "incomplete manifest")


def unique(values, what):
    duplicates = sorted(k for k, n in Counter(values).items() if n > 1)
    require(not duplicates, f"duplicate {what}: {duplicates}")


def check_tex(source):
    # These patterns cover the syntax used by this self-contained manuscript.
    body = "\n".join(line for line in source.splitlines()
                     if not line.lstrip().startswith("%"))
    labels = re.findall(r"\\label\{([^{}]+)\}", body)
    refs = re.findall(r"\\(?:eq)?ref\{([^{}]+)\}", body)
    bib = re.findall(r"\\bibitem\{([^{}]+)\}", body)
    cites = re.findall(r"\\cite(?:\[[^\]]*\])?\{([^{}]+)\}", body)
    unique(labels, "label")
    unique(bib, "bibliography key")
    missing = sorted(set(refs) - set(labels))
    require(not missing, f"undefined reference: {missing}")
    require(set(bib) == set(cites), "citations and bibliography disagree")
    counts = len(labels), len(refs), len(bib), len(cites)
    require(counts == (71, 167, 8, 12), f"unexpected reference counts: {counts}")
    line_labels = {"line", "lineprob", "cells", "uniformcell", "windows",
                   "windowint", "localca", "conditioning", "fibers",
                   "linefubini", "lineexchange", "bothorders", "reversecell"}
    require(set(labels[-13:]) == line_labels, "unexpected section 11 labels")
    require(r"\date{Version 1.1.0," in body, "wrong manuscript version")
    require(r"\end{document}" in body, "missing end of document")
    return counts


def check_links(items):
    for name, data in items.items():
        if not name.endswith(".md"):
            continue
        for link in re.findall(r"\[[^\]\n]*\]\(([^)\n]+)\)", data.decode("utf-8")):
            if link.startswith("https://") or link.startswith("#"):
                continue
            path = posixpath.normpath(posixpath.join(
                posixpath.dirname(name), link.split("#", 1)[0]))
            require(path in FILES | {MANIFEST}, f"unresolved link in {name}: {link}")
            if path == TEX and "#" in link:
                match = re.fullmatch(r"L([1-9]\d*)", link.split("#", 1)[1])
                require(match, f"bad TeX line link in {name}")
                source = items[TEX].decode("utf-8").splitlines()
                line = int(match.group(1))
                require(line <= len(source) and r"\label{line}" in source[line - 1],
                        f"wrong section 11 link in {name}")


def check_ledger(items):
    release = items["verification/RELEASE.md"].decode("utf-8")
    for name in (TEX, PDF, "verification/check.py"):
        require(sha(items[name]) in release, "missing release digest: " + name)
    require("lm-charge-v1.1.0" in release, "wrong release tag")
    findings = items["verification/FINDINGS.md"].decode("utf-8")
    history = {line.split("|")[1].strip(): line for line in findings.splitlines()
               if line.startswith("| J")}
    require("J2" in history and
            "a4dba98603bd478a881a8f46f2dfd17f100f99340ed12896ecae7bbf01625ea8" in history["J2"],
            "wrong historical J2 digest")
    require("J5" in history and sha(items[TEX]) in history["J5"],
            "wrong J5 digest")
    for name, pattern, expected in (
        ("CLAIMS", r"^\*\*([A-EG]\d\d) ·", {
            f"{c}{i:02d}" for c, n in zip("ABCDEG", (10, 5, 12, 5, 5, 6))
            for i in range(1, n + 1)}),
        ("SOURCES", r"^## (CF-\d\d)\.", {f"CF-{i:02d}" for i in range(1, 13)}),
        ("FOUNDATIONS", r"^## (F\d\d)\.", {f"F{i:02d}" for i in range(1, 12)}),
        ("FINDINGS", r"^\*\*(I\d\d) ·", {f"I{i:02d}" for i in range(1, 34)}),
    ):
        text = items[f"verification/{name}.md"].decode("utf-8")
        keys = re.findall(pattern, text, flags=re.MULTILINE)
        unique(keys, name + " ID")
        require(set(keys) == expected, "unexpected IDs in " + name)


def negative_tests(content, items, source):
    def rejects(label, expected, func, *args):
        try:
            func(*args)
        except CheckError as exc:
            require(expected in str(exc), f"unexpected failure in {label}: {exc}")
            return
        raise CheckError("invalid input passed: " + label)

    changed = dict(items)
    changed[TEX] += b"\n% altered\n"
    rejects("altered TeX", "checksum mismatch", check_manifest, content, changed)
    doubled = content.rstrip() + "\n" + content.splitlines()[0] + "\n"
    rejects("repeated file", "duplicate path", check_manifest, doubled, items)
    bad = source.replace(r"\ref{main}", r"\ref{missing}", 1)
    rejects("missing label", "undefined reference", check_tex, bad)
    bad = source.replace(r"\cite{Larson}", r"\cite{missing}", 1)
    rejects("bad citation", "bibliography disagree", check_tex, bad)
    changed = dict(items)
    name = "verification/CLAIMS.md"
    changed[name] = items[name].replace(b"**G06 ", b"**G05 ", 1)
    rejects("repeated claim", "duplicate CLAIMS ID", check_ledger, changed)
    changed = dict(items)
    name = "verification/FINDINGS.md"
    changed[name] = items[name].replace(sha(items[TEX]).encode(), b"0" * 64)
    rejects("stale review digest", "wrong J5 digest", check_ledger, changed)


def rebuild(items):
    with tempfile.TemporaryDirectory(prefix="lm-charge-") as tmp:
        here = Path(tmp)
        (here / (STEM + ".tex")).write_bytes(items[TEX])
        cmd = ["pdflatex", "-no-shell-escape", "-halt-on-error",
               "-file-line-error", "-interaction=nonstopmode", STEM + ".tex"]
        for run in range(1, 4):
            p = subprocess.run(cmd, cwd=here, stdout=subprocess.PIPE,
                               stderr=subprocess.STDOUT, timeout=180)
            if p.returncode:
                raise CheckError(f"TeX run {run} failed\n" +
                                 p.stdout.decode("utf-8", errors="replace")[-2000:])
        log = (here / (STEM + ".log")).read_text(encoding="utf-8", errors="replace")
        problems = [line for line in log.splitlines()
                    if re.search(r"Warning|Underfull|Overfull|LaTeX Error|Missing character", line)]
        require(not problems, "final TeX diagnostics: " + "\n".join(problems))
        require(re.search(r"\(28 pages,", log), "expected a 28-page build")
        pdf = (here / (STEM + ".pdf")).read_bytes()
        require(pdf == items[PDF], "PDF byte mismatch, rebuild SHA-256 " + sha(pdf))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rebuild", action="store_true",
                        help="require a clean three-pass pdfLaTeX build and identical PDF")
    args = parser.parse_args()
    found = {p.relative_to(ROOT).as_posix() for p in ROOT.rglob("*")
             if p.is_file() and "__pycache__" not in p.parts}
    require(found == FILES | {MANIFEST},
            f"file set differs: {sorted(found ^ (FILES | {MANIFEST}))}")
    content = (ROOT / MANIFEST).read_text(encoding="ascii")
    items = {name: (ROOT / name).read_bytes() for name in sorted(FILES)}
    check_manifest(content, items)
    print(f"SHA256SUMS OK for {len(FILES)} files")
    source = items[TEX].decode("utf-8")
    nl, nr, nb, nc = check_tex(source)
    print(f"TeX OK for {nl} labels, {nr} references, {nb} bibliography keys, {nc} citations")
    check_links(items)
    check_ledger(items)
    print("Local links, ledger IDs and release digests OK")
    negative_tests(content, items, source)
    print("Six in-memory negative tests OK")
    if args.rebuild:
        rebuild(items)
        print("Clean 28-page pdfLaTeX build OK, PDF bytes identical")


if __name__ == "__main__":
    try:
        main()
    except (CheckError, OSError, subprocess.TimeoutExpired) as e:
        sys.exit(str(e))
