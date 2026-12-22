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
chain Squares Codes & codes=$!
build Edges & edges=$!
chain Bounds Subsets
join "$sets"
chain Interpretation Axioms
join "$lists" "$model" "$edges" "$codes"
build Motion & motion=$!
build Lists
join "$motion"
build OneMotion
lean -DwarningAsError=true Audit.lean > "$temp/audit" || { cat "$temp/audit"; exit 1; }
diff -u axioms.txt "$temp/audit"
echo "Lean modules and axiom reports OK"
if [ -n "${MATHLIB_PATH:-}" ]; then
    export LEAN_PATH="$temp:$MATHLIB_PATH"
    build Ordinals & ordinals=$!
    build Isometry & isometry=$!
    build Compactness
    join "$ordinals"
    build Existence & existence=$!
    build Simplex
    join "$existence"
    build EdgeExistence & edgelists=$!
    build MotionExistence
    join "$isometry"
    chain Motions MotionLists
    join "$edgelists"
    lean -DwarningAsError=true AuditMathlib.lean > "$temp/audit-mathlib" || { cat "$temp/audit-mathlib"; exit 1; }
    diff -u axioms-mathlib.txt "$temp/audit-mathlib"
    echo "Mathlib modules OK"
else
    echo "Ordinals, Compactness, Existence, Simplex, EdgeExistence, Isometry, MotionExistence, Motions and MotionLists SKIPPED (MATHLIB_PATH is not set)"
fi
