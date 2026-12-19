# Proof locations and Lean coverage

The [claim ledger](CLAIMS.md) and [source record](SOURCES.md) identify the dependencies. Page links locate statements in the [PDF](../manuscript/laver-consequences.pdf). The source links identify the same statements in [TeX](../manuscript/laver-consequences.tex). Lean links point to the closest checked result. The last column states where the paper goes further. The two [bridge modules](../bridge/README.md) use a separate pinned build.

The TeX SHA-256 is `aaa8c422045f303f2d5b80615c643a63a4b93b4f7423ba5272f10adb7b5c97bc`.

## Main applications

The [assumptions table](../manuscript/laver-consequences.pdf#page=4) distinguishes the two parts of B. All three applications have paper proofs. The existing Lean results cover some of their ingredients.

| Theorem and TeX | PDF statement | PDF proof | Argument and scope |
| --- | --- | --- | --- |
| [A](../manuscript/laver-consequences.tex#L82) · TREE and finite sums and products | [1](../manuscript/laver-consequences.pdf#page=1) | [17](../manuscript/laver-consequences.pdf#page=17)–[18](../manuscript/laver-consequences.pdf#page=18) | [§5.1](../manuscript/laver-consequences.tex#L1249) uses S and H5, adding LT for the threshold form. The separate [cutoff](../manuscript/laver-consequences.tex#L1316) uses S, LT and H1–H4. C33–C34. |
| [B](../manuscript/laver-consequences.tex#L98)(1) · Two-color interval | [1](../manuscript/laver-consequences.pdf#page=1) | [22](../manuscript/laver-consequences.pdf#page=22)–[24](../manuscript/laver-consequences.pdf#page=24) | The [finite proof](../manuscript/laver-consequences.tex#L1677) bounds the polynomial progression and forces a pair with prescribed divisibility and gap. No coloring or Laver input. C37–C38. |
| [B](../manuscript/laver-consequences.tex#L98)(2) · Comparison at period 32 | [1](../manuscript/laver-consequences.pdf#page=1) | [24](../manuscript/laver-consequences.pdf#page=24)–[26](../manuscript/laver-consequences.pdf#page=26) | The [tableau](../manuscript/laver-consequences.tex#L1799) and [proof-length audit](../manuscript/laver-consequences.tex#L1903) use the calculus of §3.1. Apply 1 with R, H1 at the initial scale and a first hit. The [game at 5](../bridge/Concrete.lean#L64) still requires the local interpretation. C39–C42. |
| [C](../manuscript/laver-consequences.tex#L1482) · Iteration | [20](../manuscript/laver-consequences.pdf#page=20) | [20](../manuscript/laver-consequences.pdf#page=20) | The [three requests](../manuscript/laver-consequences.tex#L1498) per iteration use the assumptions of 16 and two proof charges. No numerical bound for those charges. C35. |

## Results 1–22

| No. | Subject | Page | TeX line | Lean | Scope and inputs |
| ---: | --- | ---: | ---: | --- | --- |
| 1 | Adaptive witnesses | [3](../manuscript/laver-consequences.pdf#page=3) | [197](../manuscript/laver-consequences.tex#L197) | [`q_adaptive`](../bridge/Concrete.lean#L45) | Local interpretation and initialization for the request list, square entries for larger scales, first hit. See C24–C26. |
| 2 | Individual witnesses | [3](../manuscript/laver-consequences.pdf#page=3) | [220](../manuscript/laver-consequences.tex#L220) | Paper | Specialize 1 with no tests. Search and choice of index are on paper. |
| 3 | Lines | [5](../manuscript/laver-consequences.pdf#page=5) | [383](../manuscript/laver-consequences.tex#L383) | [`Step`](../lean/Consequences/Rows.lean#L35) | A line is a path of these steps. A zero-length path needs its endpoint hypotheses supplied separately. |
| 4 | Four-point amplification | [6](../manuscript/laver-consequences.pdf#page=6) | [400](../manuscript/laver-consequences.tex#L400) | [`four`](../lean/Consequences/Rows.lean#L101) | Uses the path lemmas in Basic. The prefix is retained. |
| 5 | Successive scales | [6](../manuscript/laver-consequences.pdf#page=6) | [423](../manuscript/laver-consequences.tex#L423) | [`scaled_line`](../lean/Consequences/Scaling.lean#L163) | Translation is proved in Tables. The remaining input is one nonzero product for each required scale. |
| 6 | Long line | [7](../manuscript/laver-consequences.pdf#page=7) | [482](../manuscript/laver-consequences.tex#L482) | [`proposition6`](../lean/Consequences/Scaling.lean#L207) | The concrete orbit and low configuration come from Tables.q_inputs. |
| 7 | Column edges | [7](../manuscript/laver-consequences.pdf#page=7) | [504](../manuscript/laver-consequences.tex#L504) | [`Edge`](../lean/Consequences/Columns.lean#L15) | Position i in Lean corresponds to position i+1 of the paper. |
| 8 | Insertion | [7](../manuscript/laver-consequences.pdf#page=7) | [517](../manuscript/laver-consequences.tex#L517) | [`insertion`](../lean/Consequences/Insertion.lean#L346) | Headroom supplies the step hypothesis. Projection and Concrete take the edge to order q(k) − 1. |
| 9 | Changing realizations | [10](../manuscript/laver-consequences.pdf#page=10) | [744](../manuscript/laver-consequences.tex#L744) | [`adjoin`](../lean/Consequences/Game.lean#L102) | Also instantiate and answer. The local rules in Interpretation are inputs. |
| 10 | Length lower bound | [11](../manuscript/laver-consequences.pdf#page=11) | [814](../manuscript/laver-consequences.tex#L814) | Paper | Full-hierarchy soundness, bounded table coding and the contradiction from 1 are paper arguments. |
| 11 | Conditional requests | [11](../manuscript/laver-consequences.pdf#page=11) | [842](../manuscript/laver-consequences.tex#L842) | [`adaptive`](../lean/Consequences/Conditional.lean#L239) | Local includes sign selection and simulation with premises. Computability by finite search is on paper. |
| 12 | Common interval | [12](../manuscript/laver-consequences.pdf#page=12) | [893](../manuscript/laver-consequences.tex#L893) | [`q_interval`](../bridge/Concrete.lean#L74) | The schedule, least costs and successor request are supplied. Envelope derives costs from soundness and Schedule verifies the numerical budget. |
| 13 | Standard trial certificate | [13](../manuscript/laver-consequences.pdf#page=13) | [982](../manuscript/laver-consequences.tex#L982) | Paper | Uses H2 and H4. The model and standard-length argument are on paper. |
| 14 | Common range | [15](../manuscript/laver-consequences.pdf#page=15) | [1111](../manuscript/laver-consequences.tex#L1111) | Paper | Uses 13, H1 and H3. Scaling verifies the line construction only. The trial and synchronization are on paper. |
| 15 | One reply table | [16](../manuscript/laver-consequences.pdf#page=16) | [1206](../manuscript/laver-consequences.tex#L1206) | Paper | Uses 13–14, totality of q and a bounded checker. Coding and computation records are on paper. |
| 16 | Coloring cutoff | [19](../manuscript/laver-consequences.pdf#page=19) | [1391](../manuscript/laver-consequences.tex#L1391) | [`of_win`](../lean/Consequences/Concordance.lean#L78) | The one-request deduction from a winning game is checked. PA provability, translation, proof search and the threshold index are on paper. |
| 17 | Coloring by period | [20](../manuscript/laver-consequences.pdf#page=20) | [1519](../manuscript/laver-consequences.tex#L1519) | [`period_color`](../bridge/Concrete.lean#L106) | The ordinary theorem and a specialized H5 estimate suffice. The alternative period_color_of_phi uses ordinary existence and the finite-order interpretation for Φ instead of H5. |
| 18 | Arrow majorant | [21](../manuscript/laver-consequences.pdf#page=21) | [1555](../manuscript/laver-consequences.tex#L1555) | Paper | The constructor coding, charge and two requests are on paper. Only the subsequent floor application uses A. |
| 19 | Cone reflection | [27](../manuscript/laver-consequences.pdf#page=27) | [2023](../manuscript/laver-consequences.tex#L2023) | [`reflect_pad`](../lean/Consequences/Graph.lean#L148) | Proved directly by branch sets, with padding. |
| 20 | Optimal uniform gaps | [27](../manuscript/laver-consequences.pdf#page=27) | [2038](../manuscript/laver-consequences.tex#L2038) | [`theorem20`](../lean/Consequences/Obstructions.lean#L112) | Requires RS. The labelled version uses equal sizes for comparable obstructions. The exact enumeration algorithm is on paper. |
| 21 | Consecutive orders | [28](../manuscript/laver-consequences.pdf#page=28) | [2089](../manuscript/laver-consequences.tex#L2089) | [`corollary21`](../lean/Consequences/Runs.lean#L173) | Requires RS. Covers both inequalities including the exponential block construction. |
| 22 | Joint interval bound | [28](../manuscript/laver-consequences.pdf#page=28) | [2140](../manuscript/laver-consequences.tex#L2140) | [`simultaneous`](../lean/Consequences/Diagonal.lean#L46) | Requires RS, totality of q, reflected lists with eventual tests, and the specialized output estimate. Concordance proves the tree tests equivalent. Optional S and F are separate. |

## Additional arguments

* Pages 18–19 give the same-interval reduction in [Hindman](../lean/Consequences/Hindman.lean). The [period conversion](../bridge/Concrete.lean) identifies the first hit for each positive exponent.
* Page 22 applies the external bit bound to the floor of the tower. Page 26 gives the halting reduction. Pages 29–30 derive the subtle-cardinal application and the return to table orders. These arguments are on paper.
* The [proof guide](../lean/README.md) explains how the local modules compose. The [reproduction record](RELEASE.md) covers the axiom checks and identifies the exact inputs.
