"""Check this release's bytes, local references and document identifiers."""
from __future__ import annotations

import argparse
import hashlib
from pathlib import Path
import posixpath
import re

ROOT = Path(__file__).resolve().parents[1]
BASE = "manuscript/complex-structures"
TEX, PDF = BASE + ".tex", BASE + ".pdf"
DOCS = ("CLAIMS", "COMPUTATIONS", "FINDINGS", "FOUNDATIONS", "RELEASE", "SOURCES")
FILES = tuple(sorted(("PROJECT.md", "README.md", TEX, PDF, "scripts/build.py",
                      "scripts/verify.py", *(f"verification/{name}.md" for name in DOCS))))
TITLE = "Counting complex structures on a fixed manifold"


def need(test: bool, msg: str) -> None:
    if not test:
        raise ValueError(msg)


def digest(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def manifest(contents: dict[str, bytes]) -> bytes:
    return "".join(f"{digest(contents[name])}  {name}\n" for name in FILES).encode("ascii")


def audit(contents: dict[str, bytes], recorded: bytes) -> None:
    need(set(contents) == set(FILES), "file list mismatch")
    need(manifest(contents) == recorded, "manifest mismatch")
    tex = contents[TEX].decode("utf-8")
    pdf = contents[PDF]
    need(r"\title{" + TITLE + "}" in tex, "title mismatch")
    need(not re.search(r"\\(?:author|address|email|thanks)\b", tex), "byline command")
    need("pdfauthor={}" in tex, "missing empty metadata declaration")
    need(pdf.startswith(b"%PDF-") and pdf.rstrip().endswith(b"%%EOF"), "PDF envelope")
    need(re.findall(rb"/Author\b\s*(\(\))", pdf) == [b"()"]
         and pdf.count(b"/Author") == 1, "PDF author field")
    labels = re.findall(r"\\label\{([^}]+)\}", tex)
    need(len(labels) == len(set(labels)), "duplicate TeX label")
    references = set(re.findall(r"\\(?:eq)?ref\{([^}]+)\}", tex))
    need(references <= set(labels), "unknown TeX reference")
    need({"main", "ch", "open", "germ", "test", "discrete", "category", "polish",
          "borel", "hk", "tubes"} <= set(labels), "missing proof location")
    cites = set(re.findall(r"\\cite(?:\[[^\]]*\])?\{([^}]+)\}", tex))
    entries = re.findall(r"\\bibitem\{([^}]+)\}", tex)
    need(set(entries) == cites == {"H", "HK", "KKR", "L", "S"}
         and len(entries) == len(cites), "citation mismatch")
    for name in FILES:
        if not name.endswith(".md"):
            continue
        doc = contents[name].decode("utf-8")
        for link in re.findall(r"\]\(([^)]+)\)", doc):
            if link.startswith("https://"):
                continue
            part = link.split("#", 1)[0]
            dest = posixpath.normpath(posixpath.join(posixpath.dirname(name), part))
            need(dest in (*FILES, "SHA256SUMS"), f"bad link in {name} to {dest}")
    for doc, prefix, size in [("CLAIMS", "C", 21), ("SOURCES", "S", 5),
                              ("FOUNDATIONS", "F", 9)]:
        text = contents[f"verification/{doc}.md"].decode("utf-8")
        for i in range(1, size + 1):
            marker = ("| " if doc == "CLAIMS" else "## ") + f"{prefix}{i:02d} "
            need(text.count("\n" + marker) == 1, f"bad inventory entry {marker}")
    release = contents["verification/RELEASE.md"].decode("utf-8")
    for item in (digest(contents[TEX]), digest(pdf), "complex-structures-v1.0.0",
                 "Protocol_A tracked author verification"):
        need(item in release, "release record mismatch")


def negative_tests(contents: dict[str, bytes], recorded: bytes) -> None:
    def reject(change: dict[str, bytes], expected: str, rehash: bool = True) -> None:
        candidate = contents | change
        try:
            audit(candidate, manifest(candidate) if rehash else recorded)
        except ValueError as exc:
            need(str(exc).startswith(expected), f"unexpected rejection: {exc}")
            return
        raise ValueError(f"accepted damaged test case: {expected}")

    reject({TEX: contents[TEX] + b"\n"}, "manifest mismatch", False)
    reject({TEX: contents[TEX] + b"\\author{Test}\n"}, "byline command")
    reject({PDF: contents[PDF].replace(b"/Author()", b"/Author(Test)")}, "PDF author field")
    reject({TEX: contents[TEX] + b"\\ref{absent}\n"}, "unknown TeX reference")
    reject({TEX: contents[TEX] + b"\\cite{absent}\n"}, "citation mismatch")
    reject({"README.md": contents["README.md"] + b"\n[Test](no-such-file)\n"}, "bad link")
    k = "verification/CLAIMS.md"
    reject({k: contents[k].replace(b"| C01 ", b"| Z01 ")}, "bad inventory entry")
    print("Rejected 7 deliberately damaged inputs in memory")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--self-test", action="store_true")
    args = parser.parse_args()
    for name in (*FILES, "SHA256SUMS"):
        f = ROOT / name
        need(f.is_file() and not f.is_symlink() and f.resolve() == f, f"bad file: {name}")
    contents = {name: (ROOT / name).read_bytes() for name in FILES}
    recorded = (ROOT / "SHA256SUMS").read_bytes()
    audit(contents, recorded)
    print(f"Verified {len(FILES)} hashes, local references and document identifiers")
    if args.self_test:
        negative_tests(contents, recorded)
    print("These checks concern the artifacts only.")


if __name__ == "__main__":
    main()
