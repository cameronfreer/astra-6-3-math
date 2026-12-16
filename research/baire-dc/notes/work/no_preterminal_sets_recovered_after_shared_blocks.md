# No preterminal sets are recovered after shared Hechler blocks

2 November 2026. Author derivation only; no independent review or formal
verification. This strengthens the retained non-recovery theorem from
reals to all sets. No forcing axiom is needed. It does not prove the
mixed Knaster quotient theorem.

## 1. No-real Knaster factors are atomic

Work over a ZFC model M with Boolean completions, or dense
presentations of them.

**Lemma 1.** A Knaster complete Boolean algebra S which adds no
reals is atomic.

For a ccc forcing, adding no reals implies countable
distributivity. Indeed, every name for a countable sequence of
ordinals has, coordinate by coordinate, only countably many
possible values. Their union is a countable ground set of
ordinals. A fixed ground enumeration codes the sequence by a
real. Thus no new real means no new countable ordinal sequence,
the distributivity assertion being used here.

Suppose S had a positive atomless cone. In that cone recursively
construct maximal antichains A_alpha, alpha<omega_1, as follows.
Start with its top. At a successor, split every member into two
nonzero parts. At a countable limit, countable distributivity
supplies a common refining maximal antichain for all preceding
levels. Every level is countable by ccc. Each node has a unique
ancestor on every earlier level.

Choose one node a_alpha from each level. These are distinct
Boolean values. Knasterness gives an uncountable pairwise
compatible subfamily. In a tree of refining antichains, two
nodes on different levels are compatible exactly when the
later one lies below the earlier. Thus this subfamily extends
to a cofinal branch through the refining antichains.

For each successor along the branch, choose the nonzero sibling
of its chosen successor. These siblings, one at each level,
are pairwise disjoint: later siblings lie under the earlier
chosen successor, and hence are disjoint from the earlier
sibling. This is an uncountable antichain in S, a contradiction.
There is therefore no atomless cone, so S is atomic.

An atomic forcing adds no sets: a generic filter chooses one
of its ground atoms. If a cone is forced to add no reals, the
same argument makes that cone atomic.

## 2. Every proper Knaster intermediate extension adds a real

**Corollary 2.** If N is a Knaster forcing extension of M, every
intermediate set-forcing extension K with

    M subset K subset N

which has no new reals is equal to M.

By the intermediate model theorem, K is obtained from a complete
factor S of the original Knaster algebra. Complete factors
inherit Knasterness: apply the property to their positive
elements in the larger algebra and project compatibility
witnesses back. If this particular generic extension has no
new reals, the truth lemma gives a condition in its generic
filter forcing that all reals belong to the ground set
(2^omega)^M. Lemma 1 makes that cone atomic, so the extension
is just M.

This does not claim that the original forcing is distributive.
It says that a proper intermediate extension must contain a
new real.

## 3. The full intersection theorem

Let R be ccc and N=M[G_R]. Over N add a full Hechler block
d_0,...,d_(m-1), with finite m>=2, and put

    M_m=M[d_0,...,d_(m-1)],
    N_m=N[d_0,...,d_(m-1)].

The old/full embeddings retain these coordinates. Let c in N_m
be Cohen over M_m. Then

    N intersect M_m[c] = M.                               (1)

More generally replace M_m[c] by any intermediate extension L
of M_m inside N_m obtained through a sigma-centered complete
subalgebra of the quotient producing N_m, where this subalgebra
and its sigma-centered cover belong to M_m. Then N intersect L=M.

To prove this, use
[the retained real non-recovery theorem](cohen_endpoints_do_not_recover_preterminal_reals.md):

    N intersect L intersect 2^omega = M intersect 2^omega. (2)

The extension L over M is Knaster. The old finite Hechler
iteration is a finite iteration of sigma-centered forcings,
and its final Cohen or sigma-centered intermediate extension
is Knaster as well. This gives the Knaster presentation of L;
no chain condition stronger than ccc is assumed of R.

First suppose z is a set of ordinals in N intersect L. The
intermediate model M[z] is a complete-factor extension of M
inside L. It is also contained in N: the intermediate generic
filter is reconstructed from z and its ground Boolean name,
and all ground-name evaluations then belong to N. Every real
of M[z] is in the intersection in (2), and hence is old.
Corollary 2 therefore gives M[z]=M, so z belongs to M.

Finally, if the intersection contained any new set, choose one
of least rank, x. Both N and L are transitive. Every member of
x is in their intersection and has smaller rank, hence is in
M. Thus x is a subset of a ground rank segment V_alpha^M.
Using a ground well-order of that set, code x by a set of
ordinals z. The code belongs to both N and L, and is new over
M exactly when x is. This contradicts the preceding paragraph.
Equation (1) follows.

The use of the intermediate model theorem is confined to M[z],
which is a set-forcing intermediate model. No assertion that
the whole intersection N intersect L satisfies ZFC is needed.

## 4. The algebraic intersection can still be atomic

In forcing notation put

    B=RO(R*P_m^full),   A=RO(P_m^M),   F=<A,c>,

for a specified endpoint forced Cohen over A. The common
complete algebra

    S=RO(R) intersect F

is atomic. Its generic extension lies in both models of (1),
so it adds no new sets. Equivalently, S is a Knaster factor
of F and Lemma 1 rules out a nontrivial atomless part. There
are at most countably many atoms because S is ccc.

Atomic does not mean that S has just two elements. A raw
endpoint can share an old-valued integer or a finite bit with
the preterminal generic. Choosing such an atomic value adds
no set to M. Consequently (1) does not justify a trivial
Boolean intersection or a free-product identification.

## 5. One step for a Cohen preextension

If R is Cohen forcing on any set of coordinates, the same full
intersection conclusion holds after just one shared Hechler
step. Every R-name for a real is supported on countably many
coordinates. Its generated intermediate algebra is therefore
a complete subalgebra of a countably dense Cohen algebra.
Projection of a countable dense set gives a countable dense
set in that intermediate algebra. On any cone where the real
is new it is atomless, and hence is itself a Cohen algebra.

The one-step case of the retained real non-recovery argument
therefore applies to every new preterminal real. The extension
M[d,c] is still Knaster over M, so the same passage from reals
to all sets proves

    M[G_R] intersect M[d,c] = M.

This one-step argument uses the Cohen presentation of R; no
unrestricted one-step assertion for arbitrary ccc R is made.

## 6. Consequence for the mixed-factor search

A counterexample after two shared steps cannot recover any
new preterminal set inside the old block plus the Cohen
endpoint. This also excludes recovery of a preterminal tree
or other ordinal-coded object, even when the proposed
construction does not explicitly recover a preterminal real.
For a Cohen preextension the exclusion already applies after
one step. No forcing axiom is used in either conclusion.

The conclusion still leaves dependence without recovery. An
atomic intersection of complete factors need not give a regular
product square, and model intersection (1) is not mutual
genericity. Neither the Knaster property of the remaining
quotient nor the final category coverage follows from it.
