#!/usr/bin/env bash
# Build every module in a temporary directory and compare the axiom reports.
set -euo pipefail
cd "$(dirname "$0")"
temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT
export LEAN_PATH="$temp"
for mod in Tables Sections TwoSteps Chains Definable Rules FiniteLists; do
    lean -DwarningAsError=true -o "$temp/$mod.olean" "$mod.lean"
done
lean -DwarningAsError=true Audit.lean > "$temp/audit"
diff -u axioms.txt "$temp/audit"
echo "Lean modules and axiom reports OK"
