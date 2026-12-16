# Two restrictions on tree counterexamples

7 November 2026. Author derivation only. No independent review or formal
verification. These results constrain counterexamples; they do not prove
the arbitrary relative mixed Knaster theorem or the full consistency
repair.

The first result excludes Cohen-then-Suslin-tree branch forcing from a
weak-caliber algebra over a ground satisfying MA_omega1. More generally,
if the derived ground trees are special, a tree-shaped obstruction in
a Cohen quotient requires a strongly unbounded family of color profiles.
The second result applies directly to arbitrary actual mixed factors:
a new branch witnessing failure cannot already be a full branch in the
preterminal extension.

## 1. Derived trees and color profiles

Work in a ZFC model W. Let Q be a complete Boolean algebra with indexed
caliber (omega_1,omega), and let C<=_c Q have a countable dense subset.
Let c_0>0 belong to C, and let (q_alpha:alpha<omega_1) satisfy

    c_0<=pi_C(q_alpha) for every alpha.                         (1)

Suppose c_0 forces that dot T is a tree of height omega_1 with no
uncountable chain. Let dot t_alpha be C-names for nodes at distinct
increasing heights, forced so by c_0. Suppose further that

    c_0 meet pi_C(q_alpha meet q_beta)
       <= ||dot t_alpha and dot t_beta are comparable||_C      (2)

for distinct alpha,beta. Enumerate a countable dense subset of C below
c_0 as (p_n:n<omega).

For each n define a strict order on omega_1 by

    alpha <_n beta iff
       p_n forces dot t_alpha <_(dot T) dot t_beta.             (3)

**Lemma 1.** Each (omega_1,<_n) is a tree of height at most omega_1
with no uncountable chain. Its levels need not be countable.

Transitivity follows from the forced tree order. If alpha and beta
are both <_n gamma, the forced tree order makes their nodes comparable.
Their fixed distinct heights determine the direction, so alpha and
beta are comparable under <_n. Every predecessor set is well ordered:
<_n agrees with the ordinal ordering on comparable indices. Its
order type is countable because all predecessors of beta are below
beta. Finally, an uncountable ground <_n-chain would be forced by p_n
to be an uncountable chain in dot T, since C preserves omega_1. QED.

Assume now that these particular ground trees are special. Choose

    k_n:omega_1->omega

injective on every <_n-chain. Define the color profile of alpha by

    g_alpha(n)=k_n(alpha).                                     (4)

**Theorem 2.** Under (1), (2), and this specialization hypothesis,
the indexed family (g_alpha:alpha<omega_1) is strongly unbounded:

    for every h in (omega^omega)^W,
    {alpha:g_alpha<=*h} is countable.                          (5)

Suppose instead that this set is uncountable. Thin it so that a single
cutoff N works for eventual domination and all profiles have the same
finite prefix below N. There is then a function h_* pointwise above
all profiles on an uncountable set J.

By (1), every x_alpha=c_0 meet q_alpha is positive. Apply weak caliber
to (x_alpha:alpha in J), obtaining an infinite I subset J and a common
positive bound b<=x_alpha for all alpha in I. Choose n with

    p_n<=pi_C(b).

For distinct alpha,beta in I, monotonicity of projection and (2) give

    p_n<=||dot t_alpha and dot t_beta are comparable||_C.

The heights determine their direction. Hence I is a <_n-chain. The
values k_n(alpha), alpha in I, must be pairwise distinct, but all are
at most h_*(n). This is impossible for an infinite I. QED.

The result uses one common Q-bound for infinitely many indices. It
does not replace projection of a meet by a meet of projections.

## 2. Consequences under ground preparation

If b^W>omega_1, an indexed family as in (5) cannot exist. Therefore
under b^W>omega_1 and the specialization hypothesis, no matrix (2)
is possible.

Both hypotheses hold in a ground satisfying MA_omega1. The tree
specialization input applies to trees of size omega_1 with no
uncountable chains, including trees with uncountable levels and
non-normal trees. It is the Baumgartner-Malitz-Reinhardt theorem on
tree-like orders. The finite partial specializing-function forcing
is ccc, and the omega_1 requirements to color all nodes give the
MA_omega1 version. See
[Baumgartner, Malitz and Reinhardt, Embedding Trees in the Rationals](https://pmc.ncbi.nlm.nih.gov/articles/PMC283422/),
Theorems 3 and 4, and
[Switzer, The Special Tree Number](https://arxiv.org/pdf/2203.04186),
Theorem 2.2 and the specializing forcing described in Section 3.
Trees of countable height are special directly by their height function.

**Corollary 3.** Suppose W satisfies MA_omega1, Q has indexed caliber
(omega_1,omega), and C<=_c Q has a countable dense subset. In W[G_C],
Q/G_C cannot add a cofinal branch to an Aronszajn tree of W[G_C].

For a contradiction, localize to a C-condition forcing that a positive
quotient condition adds such a branch. Choose a positive old Q-element
representing a refinement of that quotient condition. For each
alpha<omega_1 choose a positive Q-condition q_alpha below this element
which decides the
branch node at level alpha as an old quotient-model node, represented
by a C-name dot t_alpha. A C-name for a node can be totalized outside
its supporting Boolean value.

Choose a member of the fixed countable dense set below pi_C(q_alpha)
for each alpha, and
thin to one common value c_0 on an uncountable set. The selected
heights are still distinct and increasing after reindexing. Wherever
q_alpha survives it forces the selected node to lie on the branch.
Thus c_0 forces all selected node names valid, and (2) holds. Theorem 2
and b^W>omega_1 give a contradiction. QED.

In particular, if C forces dot T to be a normal Suslin tree, then

    RO(C*dot T) fails indexed caliber (omega_1,omega) in W.     (6)

Its quotient by C adds a branch to dot T, contrary to Corollary 3 if
it had that caliber. Consequently this familiar construction cannot
serve as a counterexample having both the full preparation in W and
weak caliber, even when its total algebra is Knaster or sigma-centered.
This conclusion does not require Q itself to be topologically sweet.

The proof supplies an explicit type of weak-caliber witness in this
case. Thin the node conditions to an uncountable family whose profiles
are pointwise bounded by h. A positive lower bound with p_n below its
projection could lie below at most h(n)+1 of those conditions. Thus
every positive condition is below only finitely many members of that
family.

## 3. The boundary at the terminal Hechler model

For the actual relative problem,

    B=RO(H_x^M*H_d^full), A=RO(H_d^M), F=<A,c>,
    W=M[d], Q=B/G_A, C=F/G_A.

The retained results give weak caliber and a cone forcing axiom for
Q under preparation in M. They do not give MA_omega1 in W. In fact,
one ordinary Hechler step makes b^W=omega_1, by
[Brendle, Judah and Shelah, Combinatorial properties of Hechler forcing,
Section 2](https://arxiv.org/pdf/math/9211202).
Therefore Corollary 3 cannot simply be applied in W.

Theorem 2 still supplies a necessary condition. If all derived trees
(3) for a proposed relative tree obstruction are special in W, then
their chosen color profiles must be strongly unbounded in W.

Under b^M>omega_1, those profiles cannot all be original M-reals.
An omega_1-family of M-reals in the ccc extension W is covered by an
M-set of M-reals of size at most omega_1: take countable deciding
antichains for an enumeration and collect the possible old values.
That set has an eventual bound in M, contradicting (5).

Thus this approach leaves two possibilities for a tree obstruction:
some derived tree is nonspecial in W, or the color profiles give a
strongly unbounded family genuinely introduced by the terminal
extension. The argument excludes neither possibility in general.
It does not prove that every non-Knaster quotient yields a tree
obstruction in the first place.

## 4. Preterminal branches in an arbitrary actual mixed factor

There is a separate restriction which does apply directly to every
actual relative Cohen factor, without MA.

Let R be a ground forcing such that R times R is ccc, let
N=M[G_R], and let d be full Hechler over N. Let c in N[d] be Cohen
over M[d], and put U=M[d,c]. The retained intersection theorem gives

    N intersect U=M.                                          (7)

This is equality of all sets, not just reals.

**Theorem 4.** Let T in U be a tree of height omega_1 on an ordinal
carrier mu. If b in N is a downward-closed cofinal branch through T
in N[d], then b belongs to M, and hence to U.

Fix any M-countable a subset mu. In U the heights of a intersect T
are bounded below omega_1. Choose a node t in b above them. Since
t is an ordinal in the carrier, it belongs to U. Downward closure
and cofinality of the branch give

    b intersect a={s in a intersect T:s<=_T t}.

The right side is a U-set; the left side is an N-set. By (7),
b intersect a belongs to M for every such a.

The extension M subset N has the omega_1-approximation property because
R times R is ccc. Hence b belongs to M, as required. QED.

The approximation input is
[Unger, Fragility and Indestructibility II, Lemma 1.6](https://www.math.toronto.edu/sunger/Indestructible2.pdf).
For completeness, its omega_1 argument is short. If a condition forced
a new ordinal subset X with all old countable restrictions old, build
omega_1 pairs (r_alpha^0,r_alpha^1). First strengthen to decide X on
all previously chosen coordinates, then split membership at one new
coordinate. For beta<alpha, the later pair agrees on the coordinate
where the earlier pair disagrees. Thus at least one coordinate of
the two pairs is incompatible. These pairs form an uncountable
antichain in R times R, a contradiction.

The requirement that b itself lie in N is essential to this argument.
A branch in N[d] may depend on the terminal real. The theorem does
not establish branch preservation for the whole quotient B/F. It
also concerns full downward-closed branches, not arbitrary cofinal
subsets of a branch. Such a subset can be new even on an old branch.

For the prepared two-Hechler problem, R is the first Hechler forcing,
whose square is ccc. Under a fixed ordinal presentation of a tree in
the arbitrary mixed factor, a full new branch cannot already belong
to the preterminal model.

## 5. Status and dependencies

The general implication from the available cone forcing axiom and
weak caliber to Knaster of the additional Cohen quotient is still
unproved. Corollary 3 rules out one proposed abstract counterexample
under full ground preparation. Theorem 4 rules out one form of actual
relative tree counterexample. Neither result supplies the missing
uncountable common Cohen certificate.

The retained proof pins used here are:

- `caliber_through_arbitrary_complete_quotients.md`:
  `1E3F28580490BDE3B866C9D90EF3762500CF3B9B46A72216FF5A659E51CA5795`.
- `infinite_cohen_certificates_and_first_difference_obstruction.md`:
  `E7ACC5724731C139A9DFE4817AD3EF0927590C6693D77991A39324645DDEC773`.
- `forcing_axiom_transfer_through_old_hechler.md`:
  `F291FEF8D8A69642591B8F6F594C39F8156C686A22CEC512A3205B76DC8A6B42`.
- `one_step_nonrecovery_by_cohen_absorption.md`:
  `442691BC19187B77FB24C4D1484754B5DCB7E5E2FF7FFCE6771ABF5302B48DA2`.
- `mixed_cohen_approximation_and_tree_obstruction.md`:
  `FB14015BE8B775C7A0028EF7C4F5558C06F0EE5C56416ACDAB611D3D1A11A841`.

The last retained note concerns an absolute single-Cohen factor of
the original ground. Its branch-preservation theorem is not silently
reinterpreted as a theorem about F=<A,c>. Only its stated approximation
lemma is reused in Section 4.
