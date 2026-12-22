# One more sample for Power Set

Research draft 0.1.0 · 21 December 2026

[Main paper](papers/One_more.pdf) · [TeX](papers/One_more.tex) · [Lean proof of Lemma 2](formal/TwoSteps.lean) · [Claim inventory](verification/CLAIMS.md)

Take a finite list of nested samples of ordered labels, with a row of earlier labels attached to each label. Three tests on consecutive samples are imposed for every standard length. The papers show that the arithmetic strength of the resulting scheme over PA depends on the last sample used by the projection test. **Stopping at the third sample gives the arithmetic of ZFC without Power Set. Using the fourth gives the arithmetic of ZFC.**

The step from three to four samples rests on a bound for common witnesses ([Lemma 2](papers/One_more.pdf)). If available relations $R(z,a)$ and $S(z,b)$ have a common solution $z$, with $a,b$ in the $j$th sample and $j\ge 3$, then they have one in sample $j+2$, however late the original solution occurred.

**Lean proves this lemma** and one direction of the threshold in terms of models. If lists of unbounded length pass the tests, there is a [model of ZFC without Power Set](formal/Compactness.lean), and a [model of ZFC](formal/Compactness.lean) when the projection uses the fourth sample. The proof forms an infinite chain of samples and interprets set theory in it.

**The diameter-edge condition is treated in the same way.** Lean states it with points in Euclidean space, the two prescribed lengths and orthogonal projection, and proves the [corresponding implications](formal/Simplex.lean) and the [existence of lists](formal/EdgeExistence.lean).

**One repeated cost suffices.** For the rule with squares in place of products, Lean proves the [same implications](formal/MotionExistence.lean) and that lists exist. This is the matrix form of [One label and one motion](papers/One_motion_threshold.pdf). Lean also proves that for a simplex in dimension $3N+2$ it is [equivalent](formal/Motions.lean) to the condition on shortest broken paths under isometries of order three, and that [lists satisfying the Euclidean rule](formal/MotionLists.lean) exist.

**Lean also proves the lower bounds on arithmetic for the rule with three tests.** Take any model of PA in which every unbounded definable class contains passing lists of each standard length. It satisfies [every arithmetic theorem of ZFC](formal/ArithmeticStrength.lean) when the projection uses the fourth sample, and every one of ZFC without Power Set when it stops at the third. The natural numbers of the interpreted universe are matched with a cut in an ultrapower of the given model. The scheme [holds in the standard model](formal/ArithmeticStandard.lean).

**With the fourth sample the comparison is exact.** The natural numbers of [every model of ZFC](formal/UpperBound.lean), standard or not, satisfy the scheme. So an arithmetic sentence is true in all models of PA with the scheme if and only if it is true at the natural numbers of all models of ZFC. This concerns the rule as stated in Lean, which leaves the number of upper labels free. In the papers it equals the number of lower ones.

The upper bound without Power Set is a paper proof, and strictness is not formalized. Lean does check that [passing lists exist](formal/Existence.lean) at every length and for every delay, with sizes in any unbounded set, but that proof uses more than ZFC. Since Lean's logic already proves that ZFC has a model, the content of the theorems giving models of set theory is the construction from the lists. The theorems on arithmetic have no such shortcut, because they concern arbitrary models of PA and of ZFC.

| Paper | Contribution |
| --- | --- |
| [One more sample for Power Set](papers/One_more.pdf) | The two-stage bound and the threshold for ZFC |
| [One label and omitted pairs](papers/One_label.pdf) | Pair codes, Replacement and the comparison of arithmetic |
| [The exact strength of one label without delay](papers/Unary_threshold.pdf) | The matching upper bound without Power Set |
| [One label and one motion](papers/One_motion_threshold.pdf) | The same threshold for a single repeated cost |
| [Diameter edges, lifted faces and the arithmetic of set theory](papers/Diameter_faces.pdf) | One geometric extension condition in place of three tests |
| [How many samples does a diameter edge need?](papers/Sampled_faces.pdf) | The thresholds for sampled projections |

Four earlier papers cited in these arguments are in the same [folder](papers).

[Scope](PROJECT.md) · [Lean guide](formal/README.md) · [Findings](verification/FINDINGS.md) · [Reproduction](verification/RELEASE.md)
