"""Check the research supplement's bytes and tag coverage, not its mathematics."""
import argparse
import csv
import hashlib
from pathlib import Path
import re
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
MANIFEST = HERE / "SHA256SUMS"
VERSION = re.compile(r"[a-z0-9-]+-v[0-9]+\.[0-9]+\.[0-9]+")


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def git(*args):
    return subprocess.check_output(["git", "-C", str(ROOT), *args], text=True).strip()


def manifest():
    # Enumerating the tree first keeps manifest input inside the checkout.
    paths = {"README.md": ROOT / "README.md"}
    for path in HERE.rglob("*"):
        require(not path.is_symlink(), f"Unexpected symbolic link {path}")
        if path.is_file() and path != MANIFEST and "__pycache__" not in path.parts:
            paths[path.relative_to(ROOT).as_posix()] = path
    pending = paths.copy()
    for line in MANIFEST.read_text(encoding="utf-8").splitlines():
        expected, sep, name = line.partition("  ")
        require(sep and name in pending, f"Missing, repeated or invalid file {name}")
        current = hashlib.sha256(pending.pop(name).read_bytes()).hexdigest()
        require(current == expected, f"SHA-256 mismatch for {name}")
    require(not pending, f"Files outside inventory {sorted(pending)}")
    return paths


def check(check_git):
    files = manifest()
    tags = set()
    projects = set()
    index = files["README.md"].read_text(encoding="utf-8")
    with (HERE / "RELEASES.tsv").open(encoding="utf-8", newline="") as table:
        rows = csv.reader(table, delimiter="\t")
        require(next(rows) == ["project", "tag", "commit", "guide"], "Bad heading")
        for project, tag, commit, guide in rows:
            require(re.fullmatch("[a-z0-9-]+", project), f"Bad project {project}")
            require(VERSION.fullmatch(tag) and tag not in tags, f"Bad tag {tag}")
            require(re.fullmatch("[0-9a-f]{40}", commit), f"Bad commit for {tag}")
            require(guide == f"research/{project}/RESEARCH.md" and guide in files,
                    f"Missing guide for {tag}")
            require(f"]({guide})" in index and f"/tree/{tag}/{project})" in index,
                    f"Missing index link for {tag}")
            require(files[guide].stat().st_size > 0, f"Empty guide for {project}")
            if check_git:
                oid = git("rev-parse", "--verify", "refs/tags/" + tag + "^{commit}")
                require(oid == commit, f"Moved tag {tag}")
                require(git("ls-tree", "-d", "--name-only", commit, "--", project) == project,
                        f"Missing {project} at {tag}")
            projects.add(project)
            tags.add(tag)
    folders = {folder.name for folder in HERE.iterdir()
               if folder.is_dir() and folder.name != "__pycache__"}
    require(projects and projects == folders, f"Unknown or missing projects {projects ^ folders}")
    if check_git:
        present = {t for t in git("tag", "--list").splitlines() if VERSION.fullmatch(t)}
        require(tags == present, f"Tags outside the table {tags ^ present}")
    print(f"Verified {len(files)} digests, {len(projects)} guides and {len(tags)} release rows.")
    if check_git:
        print("All local version tags match their recorded commits and project directories.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--tags", action="store_true",
                        help="also check version tags in a Git clone with tags fetched")
    check(parser.parse_args().tags)
