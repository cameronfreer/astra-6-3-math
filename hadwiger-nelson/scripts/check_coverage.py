"""Check article and note coverage. Run from this release with Python 3.11+."""
from pathlib import Path
from collections import Counter
from hashlib import sha256
import json
import re

ROOT = Path(__file__).resolve().parents[1]
V = ROOT / "verification"
H = ROOT / "research/history"


def require(value, message):
    if not value:
        raise ValueError(message)


def read(f):
    return f.read_text(encoding="utf8")


def digest(f):
    return sha256(f.read_bytes()).hexdigest()


def names(folder, pattern):
    return {f.relative_to(ROOT).as_posix() for f in (ROOT / folder).rglob(pattern)
            if f.is_file() and not f.is_symlink()}


def once(recorded, actual):
    require(len(recorded) == len(set(recorded)), "duplicate")
    require(set(recorded) == actual, "uncovered or absent")


def article_rows():
    section = read(V / "papers.md").split("## Articles\n", 1)[1].split("\n## ", 1)[0]
    return [s for s in section.splitlines() if s.startswith("| [")]


def note_rows():
    section = read(V / "origins.md").split("## Source register\n", 1)[1].split("\n## ", 1)[0]
    return [s for s in section.splitlines() if s.startswith("| [")]


def links(s):
    return re.findall(r"\]\(([^)#]+)(?:#[^)]*)?\)", s)


def check_ledger(path):
    require(re.fullmatch(r"[a-z0-9-]+\.md", path) and (V / path).is_file()
            and read(V / path).strip(), "application record " + path)


def rows(article, note):
    listed = []
    pages = 0
    for s in article:
        fields = s[1:-1].split("|")
        require(len(fields) == 4 and fields[0].strip().startswith("["), "article row")
        pdf, tex, *ledgers = links(s)
        require(pdf.startswith("../releases/") and pdf.endswith(".pdf")
                and tex == pdf[:-4] + ".tex", "article pair")
        require(ledgers, "no ledger")
        for q in ledgers:
            check_ledger(q)
        count = int(fields[2])
        require(count > 0, "page count")
        pages += count
        listed.extend((pdf[3:], tex[3:]))
    actual = names("releases", "*.tex") | names("releases", "*.pdf")
    once(listed, actual)
    for p in listed:
        f = ROOT / p
        if p.endswith(".tex"):
            t = read(f)
            require(r"\title" in t and r"\begin{document}" in t
                    and r"\end{document}" in t, "missing paper " + p)
        else:
            b = f.read_bytes()
            require(b.startswith(b"%PDF-") and b.rstrip().endswith(b"%%EOF"), "invalid PDF")
    recorded = []
    for s in note:
        source, *rest = links(s)
        require(source.startswith("../research/"), "note path")
        recorded.append(source[3:])
        n = 0
        for q in rest:
            if q.startswith("../") and q.endswith(".pdf"):
                require(q[3:] in actual, "article missing")
                n += 1
            else:
                check_ledger(q)
        require(n > 0 and len(rest) == 2*n, "note applications")
    all_notes = {p for p in names("research", "*.md") if not p.startswith("research/history/")}
    once(recorded, all_notes)
    return actual, all_notes, pages


def reject(reason, call):
    try:
        call()
    except ValueError as error:
        if str(error) == reason:
            return
        raise
    raise ValueError("accepted altered input")


article = article_rows()
note = note_rows()
actual, notes, pages = rows(article, note)
reject("duplicate", lambda: once(["a", "a"], {"a"}))
reject("uncovered or absent", lambda: once(["a"], {"a", "b"}))
reject("article pair", lambda: rows([article[0].replace(".tex)", ".texX)")], note))
reject("no ledger", lambda: rows(["|".join(article[0].split("|")[:4]) + "| |"], note))
print(len(article), "articles,", pages, "pages,", len(note), "research documents.")
print("Rejected duplicate, unrecorded file, mismatched source and missing ledger.")

editions = json.loads(read(V / "edition-records.json"))
volumes = editions["articles"]
earlier = names("earlier", "*.tex") | names("earlier", "*.pdf")
once(list(volumes), actual | earlier)
once(list(editions["current_notes"]), notes)
for path, item in (volumes | editions["current_notes"]).items():
    require(digest(ROOT / path) == item["public"], "file digest " + path)
    require(re.fullmatch("[0-9a-f]{64}", item["source"]), "source digest")
for s in article:
    require(int(s.split("|")[3]) == volumes[links(s)[0][3:]]["pages"], "page count")
for path in actual:
    require(editions["source_editions"]["v1.22.0"][path] == volumes[path]["source"],
            "source edition")
for path in earlier:
    base = next(q for q in actual if Path(q).name == Path(path).name)
    require(editions["source_editions"]["v1.21.0"][base] == volumes[path]["source"],
            "prior edition")
index = json.loads(read(H / "index.json"))
catalogue = read(H / "catalogue.md")
identifiers = re.findall(r"^### (N\d+)$", catalogue, re.M)
once(identifiers, {x["id"] for x in index})
once([x["id"] for x in index], set(identifiers))
bodies = {}
for x in index:
    f = (H / x["body"]).resolve()
    require(f.is_relative_to(ROOT) and f.relative_to(ROOT).parts[0]
            in ("research", "verification", "scripts", "releases"), "note location")
    require(len(f.read_bytes()) == x["bytes"] and digest(f) == x["sha256"], x["id"])
    require("### " + x["id"] + "\n\n[" + x["file"] + "](" + x["body"] + ")" in catalogue,
            "catalogue")
    if x.get("edits"):
        require(re.fullmatch("[0-9a-f]{64}", x["source_sha256"]), "provenance")
    bodies.setdefault(x["sha256"], f)
    require(bodies[x["sha256"]] == f, "duplicated body")
once([f.relative_to(ROOT).as_posix() for f in bodies.values() if f.is_relative_to(H)],
     names("research/history", "*.txt"))
require((len(article), pages, len(earlier), len(notes), len(index), len(bodies))
        == (41, 975, 24, 48, 328, 324), "scope")
print(len(earlier)//2, "earlier articles,", len(index), "entries,", len(bodies), "texts,",
      sum(bool(x.get("edits")) for x in index), "edited entries.")
