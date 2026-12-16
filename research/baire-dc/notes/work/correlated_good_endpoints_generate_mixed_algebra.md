# Two good Cohen endpoints can generate the whole mixed quotient

2 November 2026. New author derivation. No independent review or formal
verification. This is an obstruction to a proposed reduction method,
not a non-Knaster counterexample.

## 1. A correlated pair

Use the hypotheses of
[the preterminal-homeomorphism theorem](preterminal_homeomorphisms_of_fresh_endpoints.md).
Assume in addition that the completion of R is completely generated
by the bits of a binary R-name y, which is forced new over W. Put

    B=RO(R*H_d^full),  A=RO(H^W),
    c_0=tau_y(d),
    c_1=tau_y(d) XOR y,
    F_i=<A,c_i>_B  for i=0,1.

**Theorem 1.** Each F_i/A is a single-Cohen complete factor, and each
F_i forces B/F_i to have precaliber omega_1. Nevertheless

    <F_0,F_1>_B=B.                                        (1)

The relative Cohen property follows from Lemma 1 of the cited note.
The two precaliber conclusions are Theorem 2 and Corollary 3 there.
They apply respectively to the identity homeomorphism and translation
by the preterminal real y.

To prove (1), observe that

    y=c_0 XOR c_1.

The complete algebra on the left of (1) therefore contains every bit
of y, hence the embedded preterminal algebra RO(R). It also contains
A and thus every bit of d. These generate B: after the R-generic is
known, membership in the full Hechler generic is recovered by testing
the finite stem and the tail inequalities against d. Equivalently,
the Boolean value of a normalized condition (p,s,dot f) is obtained
from p, the values of dot f, and the bits of d using complete Boolean
operations. Thus every such condition belongs to the left side.

The conclusion concerns the complete join. It does not say that
(c_0,c_1) is jointly Cohen over A. That assertion can fail, as the
following actual mixed example shows.

## 2. No common Cohen upper factor in the Cohen--Hechler example

Work in a ZFC model W with cov(meager)>omega_1. Take R to be ordinary
countable Cohen forcing, with binary generic y. The poset Split(R)
is countable, so the category hypothesis supplies its cone forcing
axiom for omega_1 dense sets. Hence Theorem 1 applies to

    B=RO(Cohen_y*H_d^full),  A=RO(H^W).

In W[d], write Q=B/G_A and C_i=F_i/G_A. Then:

1. Each C_i is a single-Cohen complete subalgebra of Q.
2. Each C_i forces Q/C_i to have precaliber omega_1.
3. The complete join of C_0 and C_1 is Q.
4. Q is nowhere sigma-centered.

The last assertion is the previously proved old-Hechler quotient
obstruction, valid over every ZFC ground, from
[Centering obstructions for the old Hechler quotient](old_hechler_quotient_centering_obstructions.md),
Theorem 2. The category hypothesis is needed here for the positive
quotient conclusions, not for that obstruction.

It follows that no complete sigma-centered subalgebra of Q can contain
both C_0 and C_1. Such a subalgebra would contain their complete join,
which is all of Q. In particular there is no common single-Cohen
upper factor. The pair is not jointly Cohen, since a finite product
of Cohen forcings has a countable dense presentation and would make
its completely generated algebra sigma-centered.

Each raw endpoint may live on a proper regular-open Cohen support.
Its generated factor is still isomorphic to the single-Cohen algebra.
Normalizing each raw endpoint by an A-coded isomorphism does not
alter either generated factor or the join calculation.

## 3. Relevance to the unrestricted endpoint problem

Even in this Cohen--Hechler example, two endpoints with positive full
quotient theorems need not fit inside one larger Cohen factor. Thus
one cannot extend the theorem to arbitrary endpoints merely by
enclosing all controlled outputs in a common Cohen algebra and
factoring through it.

When a binary y generates R, every relative Cohen factor of B/A lies
inside the join of this particular correlated pair, because the join
is all of B/A. This gives a precise reformulation, but no new positive
inference for the other factors: their position inside the join is
not controlled by the two separate Knaster conclusions.

The example also does not refute the possibility that every relative
Cohen quotient of this Q is Knaster. Q being nowhere sigma-centered
does not imply that Q, or any of its Cohen quotients, fails Knaster.
The unrestricted theorem or an actual counterexample remains needed
for the full repair.
