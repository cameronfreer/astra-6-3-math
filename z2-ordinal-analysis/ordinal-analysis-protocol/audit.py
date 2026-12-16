"""Check the completeness and claimed scope of an Ordinal Analysis Protocol run.
No mathematical truth, proof, link target or software environment is checked.
"""
from __future__ import annotations

import argparse
from collections import Counter
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ALL = set(range(1, 23))
PROFILES = {
    "ordinal": {1, 2, 3, 4},
    "reduction": {1, 2, 5, 6},
    "gentzen": {1, 2, 5, 6, 8},
    "evidence": {1, 2, 5, 6, 8, 9, 10},
    "structural": set(range(1, 17)) - {9, 10},
    "full": ALL,
}
STATES = {"PASS", "OPEN", "CONDITIONAL", "FAIL"}
HANDOFF = {"CHECKED", "PENDING", "MISSING"}
LINK = re.compile(r"\[[^\]\n]+\]\((?:https?://[^\s)/]+/[^\s)]+|[a-zA-Z0-9_./-]+\.[a-zA-Z0-9]+)(?:#[^\s)]+)?\)")
ROW = re.compile(r"^\* \*\*([^*\n]+)\*\* (.+)$", re.MULTILINE)
HEADER = re.compile(r"^#{2,3} .+$", re.MULTILINE)


def split_sections(contents: str) -> list[tuple[str, str]]:
    matches = list(HEADER.finditer(contents))
    return [(h[0], contents[h.end():matches[i+1].start() if i+1 < len(matches) else None])
            for i, h in enumerate(matches)]


def inspect_run(body: str) -> tuple[dict[int, str], list[str]]:
    template = split_sections((HERE / "RUN.md").read_text(encoding="utf-8"))
    actual = split_sections(body)
    expected = [name for name, _ in template]
    ids = [f"OA{i:02d}" for i in sorted(ALL)]
    scope = ["Project", "Protocol", "Claims sought", "Language", "Ordinal convention", "Bases",
             "Notation", "Challenges", "Hard inference", "Prior warrant", "Controls"]
    report = ["Strongest claim", "Missing implication", "Consistency verdict",
              "Verification boundary", "Release evidence", "Handoff status",
              "Research handoff", "Research material", "Coverage and gaps"]
    tests = ["Status", "Statement", "Evidence", "Probe"]
    fields = [[k for k, _ in ROW.findall(s)] for _, s in template]
    if (fields != [scope, [], *([tests] * len(ids)), report]
            or len(expected) != len(ids) + 3 or expected[:2] != ["## Scope", "## Tests"]
            or expected[-1] != "## Report" or any(not name.startswith(f"### {i} · ")
            for i, name in zip(ids, expected[2:-1]))):
        return {}, ["Damaged template. Restore RUN.md from the protocol."]
    if [name for name, _ in actual] != expected:
        return {}, ["Missing, duplicated, reordered or altered headings. Compare with RUN.md."]
    errors, states = [], {}
    for k, ((name, blank), (_, raw)) in enumerate(zip(template, actual)):
        wanted, fields = ROW.findall(blank), ROW.findall(raw)
        if [f[0] for f in fields] != [f[0] for f in wanted]:
            errors.append(f"{name} has missing, duplicate or reordered fields.")
            continue
        for (label, prompt), (_, value) in zip(wanted, fields):
            value = value.strip()
            if not value or (prompt.startswith("[") and prompt == value):
                errors.append(f"{name} needs {label}.")
        if k - 1 in ALL:
            status = dict(fields)["Status"].strip()
            if status not in STATES:
                errors.append(f"{name} has unknown status {status!r}.")
            else:
                states[k - 1] = status
        if name == "## Report":
            entries = dict(fields)
            status = entries["Handoff status"].strip()
            if status not in HANDOFF:
                errors.append(f"Unknown handoff status {status!r}.")
            if status == "CHECKED":
                for key in ("Research handoff", "Research material"):
                    if not LINK.search(entries[key]):
                        errors.append(f"CHECKED requires a Markdown link in {key}.")
    return states, errors


def handoff_status(body: str) -> str:
    """Read the reported status after inspect_run has accepted the form."""
    return dict(ROW.findall(split_sections(body)[-1][1]))["Handoff status"].strip()


def missing(states: dict[int, str], profile: str) -> list[str]:
    return [f"OA{i:02d}" for i in sorted(PROFILES[profile]) if states.get(i) != "PASS"]


def selftest() -> None:
    def require(ok: bool, what: str) -> None:
        if not ok:
            raise ValueError(what)

    form = (HERE / "RUN.md").read_text(encoding="utf-8")
    require(bool(inspect_run(form)[1]), "Accepted blank prompts")
    fixture = {"Status": "PASS", "Handoff status": "CHECKED",
               "Research handoff": "[guide](RESEARCH.md)",
               "Research material": "[source](notes/argument.tex) in SHA256SUMS"}
    dummy = ROW.sub(lambda m: f"* **{m[1]}** " +
                    fixture.get(m[1], "synthetic input"), form)
    states, errors = inspect_run(dummy)
    require(not errors and not missing(states, "full"), "Full fixture failed")
    descriptions = (HERE / "TESTS.md").read_text(encoding="utf-8")
    titles = lambda s: [h for h, _ in split_sections(s) if h.startswith("### OA")]
    require(titles(form) == titles(descriptions), "Test titles disagree with the run sheet")
    for i in sorted(ALL):
        for state in sorted(STATES - {"PASS"}):
            changed = {**states, i: state}
            for profile, tests in PROFILES.items():
                expect = [f"OA{i:02d}"] if i in tests else []
                require(missing(changed, profile) == expect, f"Wrong gate at {i} {profile}")
    for bad in [dummy.replace("### OA04", "### OA03", 1),
                dummy.replace("**Status** PASS", "**Status** POSSIBLE", 1),
                dummy.replace("* **Evidence** synthetic input", "", 1),
                dummy.replace("## Report", "## Other", 1),
                dummy.replace("* **Probe**", "* **Probe** duplicate\n* **Probe**", 1),
                dummy.replace("**Handoff status** CHECKED", "**Handoff status** PASS"),
                dummy.replace("[guide](RESEARCH.md)", "available on request"),
                dummy.replace("[source](notes/argument.tex)", "summary only"),
                dummy.replace("* **Coverage and gaps** synthetic input", ""),
                dummy.replace("**Coverage and gaps** synthetic input", "**Coverage and gaps**  ")]:
        require(bool(inspect_run(bad)[1]), "Accepted damaged record")
    require(missing({**states, 10: "OPEN"}, "evidence") == ["OA10"], "Missing warrant")
    require(not missing({**states, 10: "OPEN"}, "gentzen"), "Conflated warrant with reduction")
    with TemporaryDirectory() as tmp:
        sheet = Path(tmp) / "trial.md"

        def invoke(code: int, action: str, *flags: str):
            result = subprocess.run([sys.executable, "-B", str(HERE / "audit.py"),
                                     action, str(sheet), *flags], capture_output=True)
            require(result.returncode == code, f"Unexpected exit from {action} {flags}")

        invoke(0, "init")
        require(sheet.read_bytes() == (HERE / "RUN.md").read_bytes(), "Wrong template")
        invoke(2, "check")
        sheet.write_text(dummy, encoding="utf-8")
        invoke(1, "init")
        require(sheet.read_text(encoding="utf-8") == dummy, "Overwrote a record")
        invoke(0, "check", "--require", "full")
        invoke(0, "check", "--require", "full", "--release")
        for status in ("PENDING", "MISSING"):
            sheet.write_text(dummy.replace("CHECKED", status), encoding="utf-8")
            invoke(0, "check", "--require", "full")
            invoke(1, "check", "--require", "full", "--release")
        cut = dummy.index("### OA10")
        partial = dummy[:cut] + dummy[cut:].replace("**Status** PASS", "**Status** OPEN", 1)
        sheet.write_text(partial, encoding="utf-8-sig")
        invoke(0, "check")
        invoke(0, "check", "--require", "gentzen")
        invoke(1, "check", "--require", "evidence")
        invoke(1, "check", "--require", "full")
        invoke(1, "check", "--require", "full", "--release")
    print("Fourteen command-line checks OK, including a missing or pending handoff.")
    print("Record checks OK. Blank form and ten damaged forms rejected.")
    print("All 22 single-test downgrades checked with three statuses and six profiles.")
    print("A synthetic all-PASS record is accepted. This is not a proof check.")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="action", required=True)
    commands.add_parser("init", help="Copy a blank Markdown run sheet").add_argument("file", type=Path)
    check = commands.add_parser("check", help="Read a completed run sheet")
    check.add_argument("file", type=Path)
    check.add_argument("--require", choices=tuple(PROFILES))
    check.add_argument("--release", action="store_true",
                       help="Also require a handoff reported as CHECKED")
    commands.add_parser("selftest", help="Exercise positive and negative fixtures")
    args = parser.parse_args()
    if args.action == "init":
        with args.file.open("xb") as target:
            target.write((HERE / "RUN.md").read_bytes())
        print(f"Wrote {args.file}. Fill the prompts before checking it.")
        return 0
    if args.action == "selftest":
        selftest()
        return 0
    body = args.file.read_text(encoding="utf-8-sig")
    states, errors = inspect_run(body)
    if errors:
        print(f"{len(errors)} errors. First 10 follow.", file=sys.stderr)
        for line in errors[:10]:
            print(line, file=sys.stderr)
        return 2
    print("Record complete. Author statuses only. No proof or evidence was validated.")
    status = handoff_status(body)
    print("Reported handoff", status)
    print(", ".join(f"{name} {n}" for name, n in sorted(Counter(states.values()).items())))
    for profile in PROFILES:
        gap = missing(states, profile)
        print(profile, "missing " + ", ".join(gap) if gap else "listed as covered")
    if args.release and status != "CHECKED":
        print("Release check needs a CHECKED handoff.", file=sys.stderr)
        return 1
    return int(bool(args.require and missing(states, args.require)))


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (OSError, ValueError) as exc:
        sys.exit(f"Could not check the run. {exc}")
