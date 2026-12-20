# Companion papers and audit boundaries

The letters A, T and F refer respectively to [Indecomposable generators](../manuscript/laver-atoms.pdf), [Dyadic twins](../manuscript/laver-twins.pdf) and [Column fifteen](../manuscript/laver-fifteen.pdf). The [supplied notes, scripts and transcript](../research/fifteen/) are preserved separately. These are proposed proofs under author review.

## What comes from hzyhhzy

The critical index $2^{2048}$ and the associated row-11 computation are due to [hzyhhzy](https://github.com/hzyhhzy/laver-table-results/tree/d736642700645d84b608f9cf264a91f80889d543/exact-values/j11-gamma3). Read the [proof](https://github.com/hzyhhzy/laver-table-results/blob/d736642700645d84b608f9cf264a91f80889d543/exact-values/j11-gamma3/proof.md) alongside A §3 and F §§5–8. A uses the crossing and growth arguments of Appendices A, B and E. F adapts the diagonal and carry analysis, including Appendix D. F §1 records the earlier Drápal announcement. No priority claim is made for the index or diagonal.

The upstream theorem [finite_table_reading_of_I3](https://github.com/hzyhhzy/laver-table-results/blob/d736642700645d84b608f9cf264a91f80889d543/exact-values/j11-gamma3/lean/RankSteelEndpoint.lean) takes I3 as an explicit hypothesis. Its input cannot be discarded on the strength of an axiom report. The proposed contribution in F is a route using finite tables alone. In particular our existing adaptation of the shifted comparison for G6 does **not** discharge all hypotheses in the upstream endpoint proof. No copy of that formalization is included.

## How to check the arguments

| Claims | Inputs and audit |
| --- | --- |
| A1–5, G20–21 | A row label is one less than its generator. The scan maximizes the valuation over all positive covering rows, not the numerical row name. An earlier witness of maximal label must contain the preceding entry. The scan and run implication are [checked in Lean](../formal/Intervals.lean). The density theorem additionally uses Hu's insertion formula. |
| T1–11 | Check the descent to the least witness, the special last digit in the repeated rows and the guards on interpolation. The two small scales use the supplied script. The alternative check compares two algorithms at 256. It does not exhaust the whole table. |
| T12–16, G22 | The count of runs follows from interpolation and crossing. A pair starting at even $w>0$ would send arguments 1 and 2 to $w,w+1$, contradicting T3 at $w$. This part does not use the numerical twin verification. |
| A6–20 | The shifted estimate excludes digit $2^{256}-2$. The eight exceptional rows are obtained by narrowing the list and tracking their products. The scan may admit a new atom even if that label itself does not grow. The separate atom script tests the classification directly at levels 2 through 16. |
| F1–4, F6–9 | The one-point criterion includes an endpoint test. The geometric data alone are weaker. At cap $2^{64}$ the shorter column-15 route uses the two square comparisons and the valuation-256 endpoint. The longer diagonal computation has a separate dependency on the transitions in §§7–8. |
| F16–20, G23 | At level $T=2^{2048}$ the truncated equality $J_g(256)=T$ gives only a lower bound. F19 needs the same equality at $T+1$. [G23 in Lean](../formal/NextBit.lean) takes that single equality as input for the cutoff and both rows of image sizes. F20 further distinguishes the two lifts of $g$. Generator 12 uses row 11. It is a different calculation from the fourth drop for row $g=2^{256}-3$. |
| F21–25 | For the three proposed sets, count the row-$P$ box symbolically. The other two sets have 240 and 252 members, intersection 2, overlaps 12 and 2 with the box, and triple intersection 1. This gives $2^{32}-65536+477$ growth levels. The localization for all labels stops at the strict bound $2^{64}$. |

The [small independent checks](extra.py) use direct row recursion to test the greedy scan, the earlier crossing and the sizes under iteration through level 10. The example with $p=2$ crosses at level 5. The numerical scripts check selected inputs and consequences of the digit formulas. They do not construct $A_T$ or establish the induction at arbitrary caps. The main outstanding checks are A6 with shifts, F18 with arbitrary high bits, F19 at the midpoint, F20's backward transport of products and the localization in F §10.

## Bibliographic limits

The supplied T note cites a longer geometry manuscript whose section and theorem numbers do not match the geometry paper here. The edited version includes the ordinary digit calculation with its proof and omits the aside on entropy. The cited working note on returns was unavailable. Its provenance is recorded for the question and crossing argument. T3 gives the crossing proof explicitly. Independent checks of the source editions and all proof dependencies remain open.
