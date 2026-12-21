#!/usr/bin/env bash
# Build every module in a temporary directory and compare the axiom reports.
# Set MATHLIB_PATH to a LEAN_PATH for a built Mathlib to include Ordinals.lean.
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
chain Cycle Model & model=$!
chain Bounds Subsets
join "$sets"
chain Interpretation Axioms
join "$lists" "$model"
lean -DwarningAsError=true Audit.lean > "$temp/audit"
diff -u axioms.txt "$temp/audit"
echo "Lean modules and axiom reports OK"
if [ -n "${MATHLIB_PATH:-}" ]; then
    export LEAN_PATH="$temp:$MATHLIB_PATH"
    build Ordinals
    lean -DwarningAsError=true AuditOrdinals.lean > "$temp/audit-ordinals"
    diff -u axioms-ordinals.txt "$temp/audit-ordinals"
    echo "Ordinal model OK"
else
    echo "Ordinals.lean SKIPPED (MATHLIB_PATH is not set)"
fi
