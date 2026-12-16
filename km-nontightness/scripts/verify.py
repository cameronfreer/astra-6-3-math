"""Check the tracked release payload, manuscript references and file links."""
import argparse
import hashlib
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = "SHA256SUMS"
PAPER = "km-nontightness"
PAYLOAD = {
    ".gitattributes", ".gitignore", "README.md", "PROJECT.md",
    "scripts/build.py", "scripts/verify.py",
    "verification/CLAIMS.md", "verification/SOURCES.md",
    "verification/FOUNDATIONS.md", "verification/FINDINGS.md", "verification/RELEASE.md",
} | {f"manuscript/{PAPER}.{ext}" for ext in ("tex", "pdf")}


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def check_document(path, data=None):
    if data is None:
        data = path.read_bytes()
    if path.suffix == ".pdf":
        require(data.startswith(b"%PDF-") and data.rstrip().endswith(b"%%EOF"),
                f"Bad PDF envelope in {path.name}")
        return
    text = data.decode("utf-8")
    if path.suffix == ".tex":
        labels = re.findall(r"\\label\{([^}]+)\}", text)
        refs = set(re.findall(r"\\(?:eq)?ref\{([^}]+)\}", text))
        bib = set(re.findall(r"\\bibitem(?:\[[^\]]*\])?\{([^}]+)\}", text))
        cites = {s.strip() for group in re.findall(
            r"\\cite(?:\[[^\]]*\])?\{([^}]+)\}", text) for s in group.split(",")}
        require(len(set(labels)) == len(labels), f"Duplicate label in {path.name}")
        require(not refs.difference(labels), f"Unresolved labels in {path.name}")
        require(len(labels) == 47 and len(refs) == 47, "Unexpected label inventory")
        require(cites == bib and len(bib) == 9, f"Citation inventory mismatch in {path.name}")
        print(f"{path.name}: {len(labels)} labels, {len(refs)} referenced, "
              f"{len(cites)} cited works")
    if path.suffix == ".md":
        series = {"CLAIMS.md": ("K", 51), "SOURCES.md": ("S", 9),
                  "FOUNDATIONS.md": ("B", 12), "FINDINGS.md": ("F", 21)}
        if path.name in series:
            prefix, n = series[path.name]
            ids = re.findall(r"^(?:\| |### )(" + prefix + r"\d\d) ·", text, re.MULTILINE)
            require(ids == [f"{prefix}{i:02d}" for i in range(1, n + 1)],
                    f"Ledger ID mismatch in {path.name}")
        for url in re.findall(r"\]\(([^)\s]+)\)", text):
            if url.startswith(("https://", "http://", "#")):
                continue
            item = (path.parent / url.split("#")[0]).resolve().relative_to(ROOT)
            require(item.as_posix() in PAYLOAD | {MANIFEST},
                    f"Unlisted local link in {path.name}: {url}")


def check_hashes(expected, actual):
    require(expected == actual, "Release SHA-256 manifest mismatch.")


def expect_rejection(label, prefix, test, *args):
    try:
        test(*args)
    except SystemExit as exc:
        require(str(exc).startswith(prefix), f"{label}: unexpected failure: {exc}")
        print("Rejected:", label)
    else:
        raise SystemExit(f"Invalid fixture passed: {label}")


def negative_tests(raw):
    # All mutations are in memory. These test file checks, not mathematical claims.
    tex = ROOT / "manuscript" / (PAPER + ".tex")
    data = tex.read_bytes()
    for label, prefix, suffix in (
        ("duplicate label", "Duplicate label", rb"\label{thm:main}"),
        ("missing reference", "Unresolved labels", rb"\ref{absent}"),
        ("missing work", "Citation inventory mismatch", rb"\cite{absent}"),
    ):
        expect_rejection(label, prefix, check_document, tex, data + suffix)
    pdf = tex.with_suffix(".pdf")
    expect_rejection("truncated PDF", "Bad PDF envelope", check_document,
                     pdf, pdf.read_bytes()[:60])
    md = ROOT / "README.md"
    expect_rejection("broken link", "Unlisted local link", check_document,
                     md, md.read_bytes() + b"[absent](missing.md)")
    ledger = ROOT / "verification" / "CLAIMS.md"
    expect_rejection("absent K01", "Ledger ID mismatch", check_document,
                     ledger, ledger.read_bytes().replace(b"| K01 ", b"| K00 "))
    altered = raw.replace(hashlib.sha256(data).hexdigest().encode("ascii"),
                          hashlib.sha256(data + b"x").hexdigest().encode("ascii"))
    expect_rejection("altered file digest", "Release SHA-256", check_hashes, raw, altered)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write-manifest", action="store_true",
                    help="maintainers only: explicitly refresh SHA256SUMS")
    ap.add_argument("--self-test", action="store_true",
                    help="also check the rejection of invalid fixtures in memory")
    args = ap.parse_args()
    lines = []
    for name in sorted(PAYLOAD):
        path = ROOT / name
        require(path.is_file() and not path.is_symlink(), f"Missing release file: {name}")
        require(path.resolve().is_relative_to(ROOT), f"Outside release: {name}")
        lines.append(hashlib.sha256(path.read_bytes()).hexdigest() + "  " + name + "\n")
    raw = "".join(lines).encode("ascii")
    if args.write_manifest:
        (ROOT / MANIFEST).write_bytes(raw)
    check_hashes((ROOT / MANIFEST).read_bytes(), raw)
    print(f"SHA-256 verified for {len(lines)} files.")
    if (ROOT.parent / ".git").exists() or (ROOT / ".git").exists():
        tracked = set(subprocess.check_output(
            ["git", "ls-files", "-z", "--", "."], cwd=ROOT).decode().strip("\0").split("\0"))
        require(tracked == PAYLOAD | {MANIFEST}, "The Git inventory differs from the release.")
        print("All tracked project files accounted for.")
    for name in sorted(PAYLOAD):
        check_document(ROOT / name)
    if args.self_test:
        negative_tests(raw)


if __name__ == "__main__":
    main()
