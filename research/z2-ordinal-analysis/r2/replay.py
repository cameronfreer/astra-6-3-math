"""Recover and verify the Z2 H0-H21 ledger using local files only (Python 3.10+)."""
import argparse
import csv
import hashlib
import re
from pathlib import Path
from zipfile import ZipFile


HERE = Path(__file__).resolve().parent
PROJECT = HERE.parent
ROOT = PROJECT.parent.parent
NOTES = PROJECT / "notes"
REVS = HERE / "revisions"
Z2 = ROOT / "z2-ordinal-analysis"


def require(ok, problem):
    if not ok:
        raise ValueError(problem)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def table(path):
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def ledger(path):
    entries = re.findall(r"^\| (H\d+) \| [^\n]*? `([0-9a-f]{64})` \|",
                         path.read_text(encoding="utf-8"), re.M)
    result = dict(entries)
    require(len(entries) == 22 and set(result) == {f"H{i}" for i in range(22)},
            f"Expected the 22 historical checkpoints in {path.name}")
    return result


def verify_archive():
    rows = table(HERE / "SOURCES.tsv")
    found = set()
    comments = 0
    for row in rows:
        p = HERE / row["path"]
        require(p not in found and p.is_file() and HERE in p.resolve().parents,
                f"Duplicate, absent or unsafe path {p.name}")
        found.add(p)
        actual = digest(p.read_bytes())
        require(actual == row["stored_sha256"], f"Changed {p.name}")
        require(re.fullmatch("[0-9a-f]{64}", row["input_sha256"]), "Bad origin hash")
        if row["form"] == "original":
            require(actual == row["input_sha256"], f"Original differs for {p.name}")
        if row["form"] == "comment-extract":
            index = p.with_suffix(".tsv")
            found.add(index)
            lines = p.read_text(encoding="utf-8").splitlines()
            offset = 0
            for entry in table(index):
                a, b = int(entry["first_line"]), int(entry["last_line"])
                header = entry["module"] + "  L" + str(a) + ("" if a == b else f"–{b}")
                require(0 < a <= b and offset < len(lines) and lines[offset] == header,
                        f"Bad comment location in {p.name}")
                require(re.fullmatch("[0-9a-f]{64}", entry["module_sha256"]),
                        f"Bad module hash in {index.name}")
                offset += 2 + b - a
                require(offset <= len(lines) and (offset == len(lines) or not lines[offset]),
                        f"Bad comment length in {p.name}")
                offset += 1
                comments += 1
            require(offset == len(lines) + 1, f"Incomplete comment index in {index.name}")
    payload = {p for p in HERE.rglob("*") if p.is_file() and p != HERE / "COVERAGE.tsv"
               and p.name not in {"README.md", "SOURCES.tsv", "replay.py",
                                  "SPACES.tsv", "SHA256SUMS"} and "__pycache__" not in p.parts}
    require(found == payload, "Unindexed or spurious source")
    return len(rows), comments


def patch(data, diff, base, goal):
    """Read zero-context unified differences, checking both positions and counts."""
    src = data.splitlines(keepends=True)
    lines = diff.splitlines(keepends=True)
    headers = [b"--- " + base.encode() + b"\n", b"+++ " + goal.encode() + b"\n"]
    require(lines[:2] == headers and len(lines) > 2, f"Bad file names for {goal}")
    result = []
    index, i = 0, 2
    while i < len(lines):
        m = re.fullmatch(rb"@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@\n", lines[i])
        require(m, f"Malformed hunk in {goal}")
        a, b, c, d = map(int, m.groups(default=b"1"))
        i += 1
        left = a - int(b > 0)
        right = c - int(d > 0)
        require(index <= left <= len(src), f"Bad input position for {goal}")
        result.extend(src[index:left])
        index = left
        require(len(result) == right, f"Bad output position for {goal}")
        while i < len(lines) and not lines[i].startswith(b"@@ "):
            sign, text = lines[i][:1], lines[i][1:]
            require(sign in (b"-", b"+", b" "), f"Bad operation for {goal}")
            if sign in (b"-", b" "):
                require(index < len(src) and src[index] == text, f"Mismatched line in {goal}")
                index += 1
            if sign in (b"+", b" "):
                result.append(text)
            i += 1
        require(index - left == b and len(result) - right == d,
                f"Wrong hunk counts for {goal}")
    return b"".join(result + src[index:])


def recover():
    expected = ledger(PROJECT / "RESEARCH.md")
    require(ledger(Z2 / "verification" / "FINDINGS.md") == expected,
            "Handoff and findings ledgers disagree")
    out = {}

    def keep(k, data):
        require(k not in out and digest(data) == expected[k], f"Wrong digest for {k}")
        out[k] = data

    keep("H0", (REVS / "H0.zip").read_bytes())
    with ZipFile(REVS / "H0.zip") as ar:
        require(len(ar.namelist()) == 8 and ar.testzip() is None, "H0 archive error")
        for name in ar.namelist():
            if name.endswith(".md"):
                p = NOTES / "v1.0.0" / "early" / Path(name).with_suffix(".txt")
                original = ar.read(name).decode("utf-8-sig").splitlines()
                normalized = "\n".join(line.rstrip() for line in original).rstrip() + "\n"
                require(normalized.encode() == p.read_bytes(), f"H0 text mismatch for {name}")
            else:
                p = HERE / "examples" / "h0" / name
                if not p.exists():
                    p = HERE / "early" / "arai-2311.12459v4-audit" / name
                require(ar.read(name) == p.read_bytes(), f"H0 example mismatch for {name}")

    titles = {1: "ordinal-analysis-z2", 2: "ordinal-analysis-z2-uniform",
              3: "ordinal-analysis-z2-revised", 4: "z2-ordinal-analysis",
              5: "Z2-ordinal-analysis-85p", 6: "Z2-ordinal-analysis-90p",
              16: "Z2-quantifier-free-induction"}
    for number, title in titles.items():
        k = f"H{number}"
        folder = "v1.1.0" if number == 16 else "v1.0.0"
        data = (NOTES / folder / "studies" / (title + ".tex")).read_bytes()
        lines = data.split(b"\n")
        for entry in table(REVS / "SPACES.tsv"):
            if entry["revision"] == k:
                lines[int(entry["line"]) - 1] += b" " * int(entry["trailing_ASCII_spaces"])
        keep(k, b"\n".join(lines))

    keep("H21", (Z2 / "manuscript" / "Z2.tex").read_bytes())
    for i, j in ((21, 20), (20, 19), (19, 18), (18, 17), (17, 15)):
        keep(f"H{j}", patch(out[f"H{i}"], (REVS / f"H{j}.diff").read_bytes(),
                            f"H{i}.tex", f"H{j}.tex"))
    for i in range(8, 0, -1):
        delta = NOTES / "v1.0.0" / "checkpoints" / f"a{i}.diff"
        keep(f"H{i+6}", patch(out[f"H{i+7}"], delta.read_bytes(),
                              f"z2-checkpoint-a{i+1}.tex", f"z2-checkpoint-a{i}.tex"))
    require(set(out) == set(expected), "Omitted checkpoint")
    return out


def check_coverage(results):
    """Check the public side of the comparison to the preservation inventory."""
    rows = table(HERE / "COVERAGE.tsv")
    require(len(rows) == len({row["item"] for row in rows}) == 309, "Bad inventory size")
    total = 0
    for row in rows:
        ref = row["public_target"]
        mode = row["comparison"]
        if mode == "checkpoint":
            data = results[ref]
        else:
            p = PROJECT / ref
            require(PROJECT in p.resolve().parents and p.is_file(), f"Bad target {ref}")
            text = p.read_text(encoding="utf-8-sig")
            if mode == "passages":
                parts = text.strip().split("\n\n")
                ids = list(map(int, row["passages"].split(",")))
                require(ids == sorted(set(ids)) and 1 <= ids[0] <= ids[-1] <= len(parts),
                        f"Bad passage positions for {ref}")
                total += len(ids)
                text = "\n\n".join(parts[i-1].rstrip() for i in ids)
            else:
                require(mode == "normalized", f"Unknown comparison for {ref}")
            data = ("\n".join(line.rstrip() for line in text.rstrip().split("\n")) + "\n").encode()
        require(digest(data) == row["compared_sha256"], f"Coverage mismatch at {ref}")
    require(total == 135, "Older passage count changed")
    print(f"Matched {len(rows)} inventory items including {total} prior passages.")


def negative():
    data = b"one\ntwo\n"
    delta = b"--- a\n+++ b\n@@ -2 +2 @@\n-two\n+three\n"
    require(patch(data, delta, "a", "b") == b"one\nthree\n", "Bad positive control")
    for before, after in [(b"-two", b"-bad"), (b"-2 ", b"-2,2 "), (b"+2 ", b"+1 "),
                          (b"--- a", b"--- x"), (b"+three", b"!three")]:
        try:
            patch(data, delta.replace(before, after), "a", "b")
        except ValueError:
            continue
        raise ValueError(f"Accepted corruption {after!r}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, help="write checked files to a new directory")
    args = parser.parse_args()
    count, comments = verify_archive()
    negative()
    results = recover()
    check_coverage(results)
    if args.out:
        args.out.mkdir(parents=True, exist_ok=False)
        for key, blob in results.items():
            (args.out / (key + (".zip" if key == "H0" else ".tex"))).write_bytes(blob)
    print(f"Verified {count} indexed files, {comments} comment locations, "
          f"five patch rejection tests and "
          f"{len(results)} checkpoint SHA-256 digests (H0-H21).")


if __name__ == "__main__":
    main()
