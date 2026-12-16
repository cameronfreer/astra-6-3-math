# Primitive Recursive Schanuel

This paper starts from a question about rounding. If $t_0=1$ and $t_{j+1}=(3/2)^{t_j}$, can an algorithm determine the parity of $\lfloor t_n\rfloor$ in primitive recursive time? A fast-converging interval approximation alone leaves open how much precision a near-integer will require.

The main result gives a uniform precision bound on the complex exponential graph. Near a bounded point, one displacement on the graph makes **all** sufficiently small polynomial values of bounded arithmetic size vanish at once. For the tower, the graph equations isolate the point. This turns that displacement result into a separation bound and proves termination with a bound of $2\uparrow^{10}(n+3)$ bit operations for the **whole floor**. The algorithm uses only integers and never evaluates the time bound.

- Read the [paper](manuscript/exponential-graph.pdf) or [standalone TeX source](manuscript/exponential-graph.tex). The opening section states the finite and exact forms of Schanuel. The corollary on the tower of three halves includes the algorithm and cost analysis.
- See [targets, conventions and limitations](PROJECT.md), the [claim ledger](verification/CLAIMS.md), [page and line guide](verification/PROOF-MAP.md), the [source inventory](verification/SOURCES.md) and the [findings](verification/FINDINGS.md).
- Follow the [research handoff](RESEARCH.md) for the working arguments, counterexamples, source history and unresolved research directions. The early drafts have superseded claims and hypotheses.
- Use [reproduction instructions](verification/COMPUTATIONS.md) for the examples, manuscript, proof-source checks and historical versions. The [release record](verification/RELEASE.md) specifies the scope of review.

## Try the rounding algorithm

From this directory, with Node.js 24, run

```sh
node examples/tower.cjs 13
node examples/verify.cjs examples/examples.json
node examples/series.cjs examples/examples.json
node scripts/check.mjs
```

At height $13$ the floor is $1499263005586576$, even. The certificate checker replays the brackets for heights $0$ through $13$ by integer inequalities. A second implementation uses the logarithm series and binary splitting of the exponential, with separate directed bounds on every recorded step. The command-line example is limited to this range. The exported function `floorTower(n)` accepts a nonnegative BigInt. Its practical limits are far below the mathematical bound. Already at height $14$ the floor has more than $7\cdot10^{14}$ binary digits, since $\log_2(3/2)>1/2$.

## What has been checked

Version 1.0.0 records **Protocol_A tracked author verification**. The proof uses published results and specific linked Lean arguments from OpenAI's mathematics repository. The quantitative arguments in this paper are in ordinary mathematical prose. No independent human review or formalization of this manuscript is claimed. The [source checks](verification/COMPUTATIONS.md) distinguish the underlying proof development, its external verification and the checks performed for this release.
