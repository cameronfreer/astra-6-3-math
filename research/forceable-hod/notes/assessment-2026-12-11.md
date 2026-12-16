# Can a self-HOD forcing extension always be matched by a self-HOD ground?

11 December 2026

**Assessment.** We have a local example of the phenomenon a negative construction needs, and a way to recognize a positive answer without bounding the entire forcing. The original ZFC implication remains unresolved in this work. The largest gap is control of arbitrary intermediate grounds in a construction with no bedrock. The example below has a bedrock.

The question, in its consistency formulation, is [Hamkins and Yao, Question 20](https://arxiv.org/html/2611.19573v1#S13). Call \(D\) self-HOD if \(D=\mathrm{HOD}^D\). For infinite cardinals \(\nu\), write \(K_\nu\) for HOD after collapsing \(\nu\) to be countable, and \(f(\nu)\) for the least size in \(K_\nu\) of a forcing giving the actual \(V\) over \(K_\nu\).

## The main new example

In a set extension \(V\) of \(L\), there is a singular strong limit \(\theta\) of countable cofinality with the following properties.

| Model | Internal HOD | Size of forcing back to \(V\) |
|---|---|---|
| \(K_\nu\) for every infinite cardinal \(\nu<\theta\) | \(K_\nu\) | \(f(\nu)\le\nu\), with supremum \(\theta\) |
| \(K_\theta=\bigcap_{\nu<\theta}K_\nu=L[H]\) | \(L\subsetneq L[H]\) | \((\theta^+)^{L[H]}=(\theta^+)^L\) |
| \(L\) | \(L\) | \((\theta^+)^L\) |

The size in the last row follows from the full product upper bound and factoring through \(L[H]\) for the lower bound. Here \(V\) itself is self-HOD. If \(N=V[g]\) is the collapse extension at \(\theta\), then \(\mathrm{HOD}^N=L[H]\) and \(\mathrm{HOD}^{L[H]}=L\). In particular, failure of self-HOD at a canonical limit is compatible with a self-HOD ground on either side of the limit model in the grounds of \(N\).

The full product of free Souslin trees adds a sequence of unique branches. Its image \(H\) under the quotient ignoring finitely many coordinates survives in the intersection of the tails. A diagonal argument shows that even after the collapse all full-product generics over \(L\) in that extension have the same reduced trace. This makes \(H\) OD there. Inside \(L[H]\), a construction using Jensen square gives isomorphic dense suborders below any two conditions of the reduced product. Thus \(H\) is not OD there. Changing it to a different conjugate changes the remaining forcing so that no two nonzero cones have isomorphic Boolean completions, even after appending the collapse.

See the [tree construction and identification of the limit](collapse-ground-limit-density-2026-12-11.md) and [cone isomorphisms and incompatibility of the remaining forcings](reduced-tree-product-homogeneity-2026-12-11.md). The free tree input is the proof of [Brodsky and Rinot, Corollary 1.11](https://doi.org/10.1017/fms.2016.34).

## Best positive strategy

Use the actual forcing that returns from a ground to \(V\). By [Hamkins and Yao, Theorem 7](https://arxiv.org/html/2611.19573v1), take \(V=\mathrm{HOD}_p\) with \(p\subseteq\mu\). Put \(\nu=(2^{|\mu|})^V\). Below a sufficiently deep ground, for **every** ordinal presentation \(R\) of \(V\) over \(D\), one has \(D=\mathrm{HOD}_R^D\). In particular, one OD presentation suffices, of any size. The proof compresses the name for \(p\) by comparing all candidate names forced to define themselves by the same formula. This is the [presentation lemma](presentation-parameter-and-rigidity-2026-12-11.md).

In Boolean terms, take \(E\subseteq\mathrm{HOD}^D\) a ground and factor \(V/E\) through \(D=E[H]\). A rigid cone of the initial algebra met by \(H\) is equivalent to self-HOD in \(D\). One can always iterate the operation of taking the fixed algebra to reach a rigid algebra over a fixed base. What can fail along this iteration is the inclusion of that base in the endpoint's internal HOD. For \(E=K_\theta\), a remaining forcing of size at most \(\theta\) in the endpoint would suffice for the inclusion.

I would focus on the **full automorphism groups at successive stages of actual HOD descent**. Determine whether one can choose a base and an initial factor so the base remains in the endpoint's HOD, or recognize an OD presentation of the remaining forcing directly. The example rules out an argument using only closure under the earlier sizes at an arbitrary singular limit. It does not model a strict HOD descent at the earlier stages, where all the \(K_\nu\) are already self-HOD.

See [rigid initial factors and limit bounds](rigid-initial-factor-2026-12-11.md) and [simultaneous restrictions on which symmetries can extend](simultaneous-liftable-symmetries-2026-12-11.md).

## Best negative strategy

Use a dependency on a reduced generic of the kind realized by \(H\). A forcing above it can select its particular value by the existence of a lift, even though the lower model admits many indistinguishable choices. The first test is to arrange this across **two successive dependent cuts** with no self-HOD intermediate ground in the intended interval. In the present example the full product already gives a self-HOD intermediate ground of the collapse extension. Repeating independent copies leaves that defect.

Ultimately a construction must keep a single set parameter defining the top universe, provide grounds arbitrarily far down, and exclude self-HOD in every intermediate ground, including those that mix the chosen coordinates. A sufficient test is to take cofinally many \(\theta\) and rule out met rigid cones of every initial factor over \(K_\theta\) whose remaining forcing to \(V\) has density at most \(\theta\) on the actual branch.

Hiding all dependence in a support ideal has a specific obstruction. At a singular strong limit with the stated rank agreement, a binary projection with arbitrary legal fresh labels recovers the ideal in HOD. Under Dodd–Jensen covering one can even obtain the needed agreement at the singular cardinal from agreement below it. These results leave room for nontrivial dependencies on the entire reduced generic. See the [support theorem and its hypotheses](coordinated-class-forcing-2026-12-11.md) and [covering at singular cuts](covering-at-singular-cuts-2026-12-11.md).

**Priority.** The most informative next test is the two-cut construction. A success would make the negative strategy more credible. A theorem forcing a self-HOD intermediate model whenever such lifts are combined would be concrete evidence for the positive strategy. Neither result follows from the one-cut example.
