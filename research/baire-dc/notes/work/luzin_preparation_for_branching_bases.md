# A nonmeagerness preparation for the branching bases

2 November 2026. New author derivation. No independent review or formal
verification. This supplies the hypothesis of the meager-covering
criterion while retaining the established branching forcing axiom
and local sweet capture.

All products have finite support and all posets called fixed keep their
original conditions and order in later models.

## 1. A forcing axiom preserves small nonmeager sets

**Lemma 1.** If coneFA_omega1(R) holds in W, then forcing with R
preserves nonmeagerness of every W-nonmeager set X of size at most
omega_1.

Suppose a condition p forces X covered by closed nowhere dense sets
[T_n], n<omega, with T_n binary trees. Work on the cone below p. For
each x in X choose a name n_x forced to witness x in [T_(n_x)].
For each n and each finite binary string s, choose names for a
longer t extending s and an integer l>|t| such that no member of
T_n at level l extends t. This is a finite certificate that [t]
misses [T_n], available because [T_n] is forced nowhere dense.

Apply the forcing axiom to the coordinate-deciding dense sets for
all tree bits, all these hole certificates, and all the integers n_x.
There are at most omega_1 such requirements. Let H be the resulting
filter in W and evaluate the data along H.

The evaluated trees are closed nowhere dense. A violation of one
of their finite hole certificates would be witnessed by finitely
many selected values, all forced together by one condition of H,
contradicting the forced certificate.

For each x and each k, combine the decision of n_x with that of the
tree bit for x restricted to k. The forced membership of x requires
that bit to be present. Hence every x belongs to its evaluated
[T_(n_x)]. This produces a meager cover of X in W, a contradiction.

No genericity of H is asserted. Its directedness and the selected
decisions suffice because each required membership or hole check
uses only finitely many of those decisions.

## 2. Adding Cohen coordinates alongside the branching reservoir

In a ZFC model V, let Q be a fixed poset with ccc finite powers, and
put P=Split(Q). Let |L|>omega_1 and let C_(omega_1) be the product
adding omega_1 independent Cohen reals. Define

    W=V[G_(P^L times C_(omega_1))].                        (1)

**Theorem 2.** For each ground index set K, with R the fixed Q^K,
the model W satisfies all of the following:

1. R has ccc finite powers.
2. coneFA_omega1(Split(R)) holds, and hence coneFA_omega1(R) holds.
3. W has a Luzin set X of size omega_1.
4. R forces the set of W-reals to remain nonmeager.

For the first two assertions, commute the independent Cohen forcing
to the beginning. Cohen forcing is Knaster, so it preserves ccc of
every fixed finite power of P. Apply
[the wide-repetition theorem](wide_repetition_and_hechler_successor_cores.md)
in this Cohen extension. Use the established equivalence
Split(Q^K)=Split(Q)^K up to forcing equivalence. Also Q is a complete
factor of P by evaluation on a fixed branch, so all required mixed
products remain ccc. These are precisely the fixed-product arguments
in [the branching quotient note](branching_forcing_criterion_for_fresh_endpoints.md).

To pass the forcing axiom from Split(R) to R, start with root(r)
and, for each dense set D below r, require all leaves to belong to D.
Evaluation along a fixed branch sends the resulting filter to an
R-filter containing r and meeting all the specified dense sets.

For assertion 3, instead put the Cohen product last in (1), and let
X be its omega_1 coordinate Cohen reals. A meager Borel code in the
extension uses only countably many Cohen coordinates. Every other
coordinate real is Cohen over the model containing that code and
avoids its full interpretation. The code therefore meets X in at
most countably many points. The coordinate reals are distinct, so
X is a Luzin set of size omega_1.

Lemma 1 and assertion 2 preserve nonmeagerness of X after R. Since
X is a subset of the W-reals, assertion 4 follows.

**Corollary 3.** In the configuration of Theorem 2, force with R
and then full Hechler, obtaining N=W[G_R] and d over N. Every
meager Borel set coded in N is contained, with its full interpretation,
in a meager Borel set coded in W[d]. Consequently every arbitrary
relative Cohen endpoint over W[d] is Cohen over N.

Apply [the meager-covering theorem](meager_covering_for_relative_cohen_endpoints.md),
Theorem 1 and Corollary 2. There is no assumed fresh-branch form for
the endpoint in this corollary.

## 3. Local sweet capture survives this preparation

**Lemma 4.** If a complete ccc algebra I has local classical sweet
capture with Knaster remainders, then so does I times C_J, for any
Cohen coordinate set J.

Represent a countable family of Boolean elements by countable
antichains of finite product conditions. The I-components form a
countable set and the Cohen conditions use a countable J_0 subset J.
Capture the I-components in a complete sweet S with I/S Knaster.
Then S times C_(J_0) is a complete sweet subalgebra capturing the
given family. It is sweet by the finite sweet-amalgamation theorem
over the trivial algebra, since C_(J_0) has a countable sweet
presentation. The trivial Cohen case causes no change.

The remainder is the product of the fixed I/S and the remaining
Cohen coordinates. The former stays Knaster after the captured
Cohen forcing, and the latter is Knaster. Their product is Knaster.
This proves the lemma.

For the actual shared-Hechler vertex, work first in V=M[h] with

    Q=RO(Cohen*H_full)/RO(H^M),  P=Split(Q).

One may retain any desired original Q-coordinate core and then add
the wide P-reservoir and the omega_1 independent Cohen coordinates.
All finite powers needed by Theorem 2 remain ccc after the retained
core, by the complete-factor argument already checked for the
branching enlargement.

In the original M, the total algebra with the Q and P vertices has
local classical sweet capture with good remainders by
[Sweetness of branching amalgams](sweetness_of_branching_amalgams.md).
Lemma 4 preserves that property on adjoining the Cohen coordinates.
Thus the extra nonmeagerness preparation is compatible with the
existing sweet-core argument and the full controlled-endpoint
quotient theorem.

## 4. Scope

The Cohen coordinates are an explicit additional preparation. The
argument does not claim that every earlier version of the base
already contained the needed small nonmeager witness.

The result gives a genericity constraint on all relative Cohen
endpoints and retains the positive quotient theorems for the
controlled ones. It does not prove that arbitrary relative endpoints
have Knaster quotients or that the required relative homogeneity
survives the subsequent construction.
