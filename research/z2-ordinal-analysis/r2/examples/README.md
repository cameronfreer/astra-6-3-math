# Historical calculations

[Source table](../SOURCES.tsv) · [50 earlier Python experiments](python/README.md) · [Release computation guide](../../../../z2-ordinal-analysis/verification/COMPUTATIONS.md)

## Replay of the archived examples

These are supplementary finite experiments, separate from the verification of the published claims. In this revision, 18 invocations with Node.js 24.24.0 exited successfully. Use a clean copy of the directory tree and start in `research/z2-ordinal-analysis/r2`. In a POSIX shell the following run the seven old checks, the two checks from H0 and nine matrix examples, including two earlier variants. The H0 extraction goes into a fresh temporary directory.

```sh
set -e
for f in early/arai-2311.12459v4-audit/check-*.mjs
do
  node "$f"
done
work=$(mktemp -d)
python3 -m zipfile -e revisions/H0.zip "$work"
node "$work/check-combinatorial-order.mjs"
node "$work/check-relative-consistency-boards.mjs"
for f in examples/matrix/*.mjs examples/matrix/variants/*.mjs
do
  node "$f"
done
```

Both copies checked 1,230 two-digit terms and the residual board test reported 315 bits. The original [H0 comparator](h0/combinatorial-order.mjs) differs from [the one in the working directory](../early/arai-2311.12459v4-audit/combinatorial-order.mjs). The other three H0 JavaScript files have the same bytes in that directory. The [matrix programs](matrix) use the names of their historical sibling modules. They include examples of malformed certificates and of nonadjacent copying.

The following commands were also run in this revision using Python 3.12 and Lean 4.33.0.

```sh
python3 -B examples/finite_record_order.py '[1, []]' '[2, []]'
python3 -B examples/python/difference_game_checks.py
python3 -B examples/python/bm4_binary_replay_check.py --width 4
lean examples/Z2TotalClocks.lean
```

The [finite-record comparator](finite_record_order.py) returned −1. The game check reported 4,368 payoff profiles, 26,208 strategies and 676 binary trees. The two-colour check reported 394 tests and 1,490 comparisons on 84 raw and 45 target words with the optional external pair translation disabled. The [clock lemmas](Z2TotalClocks.lean) elaborated without diagnostics. They assume the relevant embedding in the [early function argument](../../notes/v1.0.0/studies/z2-provably-total-functions.tex). No fresh execution of every historical Python program or kernel replay of every draft is claimed.
