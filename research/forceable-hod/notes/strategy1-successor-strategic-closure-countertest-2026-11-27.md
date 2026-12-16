# Successor strategic closure does not by itself identify the limit algebra

Date: 2026-11-27. Strategy 1. The application to the particular algebra A_infinity remains open.

## 1. The tempting source statement

Golshani and Mohammadpour, Cardinal collapsing and product forcing, arXiv:1506.02129v3, Lemma 3.2, p.4, states a collapse characterization using less-than-kappa-plus strategic closure, cardinality theta, theta^kappa=theta, and collapse of theta onto kappa-plus. Its citation is Jech 1978, without a theorem number. At theta=kappa-plus the cardinal-collapse clause is vacuous. We cannot use that literal boundary formulation to infer that the present A_infinity is Cohen.

An atomic poset already shows that extra hypotheses are required. The following test also rules out repairing that boundary formulation merely by atomlessness, uniform antichains, or the presence of a complete Cohen subalgebra.

## 2. A full-game atomless countertest

Work in a model of PFA with GCH above omega. Such models can be obtained by the usual closed-forcing preservation of PFA. Fix an uncountable cardinal kappa and put theta=kappa-plus. The cardinal kappa may be singular. Let S be the initial-segment forcing for an unrestricted square(theta) coherent sequence, without the order-type bound of square_kappa.

The following facts are explicitly proved in Caicedo, Larson, Sargsyan, Schindler, Steel, and Zeman, Square principles in Pmax extensions, Remark 1.3, pp.2-3:

* S forces that its coherent sequence has no thread.
* The iteration of S followed by its threading forcing has a theta-closed dense set.
* PFA implies failure of square(theta), and theta-closed forcing preserves PFA.

Thus S has a complete projection from a theta-closed forcing. Lifting a play through that projection gives a winning strategy in the FULL theta-length game in which II moves first at limits. Under GCH above omega, S has size theta: bounded sequences have length and constituent sizes at most kappa, so their total number is at most theta times 2^kappa=theta. It is separative and atomless.

S is not equivalent to Add(theta,1). The former forces square(theta), while the latter is theta-closed and preserves PFA and therefore its negation. This countertest concerns a successor cardinal, including successors of singulars, and a single full-length strategy; it does not exploit the weaker assertion that separate strategies exist for all shorter games.

## 3. Uniform antichains and a Cohen subalgebra do not repair the inference

Let C=Add(theta,1). The product S times C has size theta and the same full weak theta-strategy. It contains RO(C) completely. It still forces square(theta).

For the last assertion, S adds no sequences of length less than theta. Hence its extension has exactly the old C conditions, and C is still theta-closed there. A theta-closed forcing cannot add a thread through an old threadless coherent theta-sequence: recursively choose decreasing conditions deciding longer and longer initial segments of a putative thread. At each stage below theta use closure; the union of the decided segments would be a thread already in the old model. Thus C preserves the threadlessness of the sequence added by S.

If an explicit failure of weak homogeneity is desired, take the lottery sum of S times C and C. Its two summands force opposite square(theta) answers. Both are atomless, have full weak theta-strategies, and contain a complete Cohen algebra. The diagonal Cohen embedding into the lottery sum is complete. Every cone has an antichain of size theta.

The uniform-antichain assertion can also be proved directly for any atomless algebra with a full weak theta-strategy: follow the strategy for theta stages, at successive moves split off one positive side into an antichain and continue the run on the other. All discarded sides are pairwise disjoint.

These examples are not constructed over L. They refute the general abstract shortcut, not the possibility that the specific L-defined algebra A_infinity has additional structure making it Cohen or weakly homogeneous.

## 4. The corrected source boundary

Friedman and Levine, Patterns of stationary reflection, Definition 5, p.3, define weak strategic closure with II choosing at limits and strong strategic closure with I choosing at limits. Their Fact 51, p.18, explicitly uses STRONG strategic closure in the absorption theorem and in its collapse-characterization explanation.

The current block-lifting argument for A_infinity supplies only weak strategic closure. At a limit in the strong game, the opponent can choose a positive portion of the Boolean meet which is incompatible with the projection of the particular lower bound selected in the lifted forcing. The old proof supplies no lift through that portion. Establishing an appropriate strong strategy, or a separate dense closed presentation, remains a substantive obligation.

Ishiu and Yoshinobu, Directive trees and games on posets, Lemma 2.2 and Theorem 3.3, preserve the weak/strong distinction: square prolongs the weak game, and a strong starting game is needed in their strong-game prolongation. Their post-Corollary-3.2 remark cites Gray's separation of the two games. We have not checked the size or L-status of that example and use it for no additional claim.

## Sources

* Golshani-Mohammadpour: https://arxiv.org/pdf/1506.02129
* Caicedo et al.: https://paulblarson.github.io/AIM-Pmax-revised.pdf
* Friedman-Levine: https://home.mathematik.uni-freiburg.de/maxwell/patterns-of-stationary-reflection-revised-newaffiliation.pdf
* Ishiu-Yoshinobu: https://doi.org/10.1090/S0002-9939-01-06235-9

No conclusion that A_infinity is Cohen, weakly homogeneous, self-HOD, or nonself-HOD is claimed here.
