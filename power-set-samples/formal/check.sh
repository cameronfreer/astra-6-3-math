#!/usr/bin/env bash
# Build every module in a temporary directory and compare the axiom reports.
# Set MATHLIB_PATH to a LEAN_PATH for a built Mathlib to include
# the modules that need it.
set -euo pipefail
cd "$(dirname "$0")"
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT
export LEAN_PATH="$temp"
build() { lean -DwarningAsError=true -o "$temp/$1.olean" "$1.lean"; }
chain() { for mod in "$@"; do build "$mod"; done; }
join() { for pid in "$@"; do wait "$pid"; done; }
# Independent branches of the import graph run together.
build SetTheory & sets=$!
chain Tables Sections TwoSteps Chains Definable
chain Rules FiniteLists & lists=$!
chain Classes Strong
chain Clauses Cycle Model & model=$!
build Edges & edges=$!
chain Bounds Subsets
join "$sets"
chain Interpretation Axioms
join "$lists" "$model" "$edges"
build Lists
lean -DwarningAsError=true Audit.lean > "$temp/audit"
diff -u axioms.txt "$temp/audit"
echo "Lean modules and axiom reports OK"
if [ -n "${MATHLIB_PATH:-}" ]; then
    export LEAN_PATH="$temp:$MATHLIB_PATH"
    build Ordinals & ordinals=$!
    build Compactness
    join "$ordinals"
    build Existence & existence=$!
    build Simplex
    join "$existence"
    build EdgeExistence
    lean -DwarningAsError=true AuditMathlib.lean > "$temp/audit-mathlib"
    diff -u axioms-mathlib.txt "$temp/audit-mathlib"
    echo "Mathlib modules OK"
else
    echo "Ordinals, Compactness, Existence, Simplex and EdgeExistence SKIPPED (MATHLIB_PATH is not set)"
fi
