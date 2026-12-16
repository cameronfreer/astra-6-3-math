# A coded pair graph obstructs the OD-detection repair

18 October 2026. Author-complete; submitted for independent review.

A nongood Cohen endpoint supplies a graph-coded set of reals which
avoids every good Cohen value, yet becomes nonmeager under the
retained independent-copy construction. Fresh good Cohen tests then
show that this set has no Baire property. Its defining parameter is
one omega_1-sequence of ordinals, in arbitrary cardinal arithmetic.
The relative version works over a whole parameter prefix, regardless
of that prefix's size: only the evaluated graph matrix is coded.

This is a conditional obstruction. No bad actual mixed Cohen
endpoint is constructed here. The conclusion is that the proposed
OD-detection weakening cannot bypass such an endpoint in a
construction satisfying the explicit copying and fresh-test
hypotheses below.

## Knaster forcing cannot add an uncountable clique

**Lemma 1.** Let P be Knaster and let G be a graph on omega_1 in
the ground model. If G has no uncountable clique, P forces that
G still has no uncountable clique.

Suppose p forces that I is an uncountable clique. Uncountably many
ground vertices alpha are possible members below p; otherwise p
would force I contained in one countable ground set. For each of
uncountably many such alpha choose p_alpha<=p forcing alpha in I.
Knaster gives an uncountable ground set H for which the chosen
conditions are pairwise compatible. For alpha,beta in H, a common
extension forces both vertices into I, so their edge belongs to
the old graph. Hence H is an old uncountable clique, a contradiction.

Repetitions among p_alpha do not cause a problem. Either one
condition repeats uncountably often, or an uncountable set of
distinct conditions can be thinned by Knaster.

## Extracting one coded graph from a bad Cohen quotient

Work first in a ground model M of ZFC. Let B be complete ccc and
let C=<c> be a specified full-support Cohen subalgebra. Suppose
C does not force B/C Knaster. Then there are a finite Cohen
condition tau and a ground omega_1-sequence (q_alpha:alpha<omega_1)
of positive B-conditions such that

    tau forces every q_alpha survives in B/C, and the indexed
    family has no uncountable pairwise compatible subfamily.   (1)

This is the countable-Cohen extraction lemma: start with a Cohen
name for an injective bad family in the surviving ground dense
presentation of B/C. For each index choose a Cohen condition
deciding its ground B-representative. A single deciding condition
occurs on uncountably many indices. It forces all those distinct
representatives into the bad family. Reindex this ground set by
omega_1. The retained source proves this extraction for arbitrary
quotient names, including the reduction to the ground dense
presentation.

Replace q_alpha by q_alpha meet [tau]_c. These are still positive
and satisfy (1), and now

    q_alpha <= [tau]_c,    pi_C(q_alpha)=[tau]_c.             (2)

For distinct alpha,beta set

    R_(alpha,beta)=pi_C(q_alpha meet q_beta),                (3)

and represent (3) by its old regular-open subset of Cantor space
under the specified Cohen identification. For any binary real z
let G_z be the graph on omega_1 whose distinct vertices alpha,beta
are adjacent exactly when z belongs to this regular-open set.

For a Cohen real z, membership in the old regular-open set is
equivalent to the corresponding Boolean value belonging to its
Cohen generic filter. Exact quotient compatibility therefore
turns (1) into

    Cohen forces: if z in [tau], then G_z has no uncountable
    clique in M[z].                                       (4)

Code tau and the matrix of regular-open sets (3) by one function
r:omega_1->Ord. Each open set is coded by a subset of the
countable set of finite binary strings. There are omega_1 squared
many entries, and omega_1 times omega_1 times omega has cardinality
omega_1. A fixed ordinal coding arranges these bits into one
omega_1-sequence. No bound on |B|, CH, or coding of M is needed.

In any later universe preserving omega_1 define

    X_r={z in [tau] : G_z has an uncountable clique}.         (5)

This is first-order definable from r. In particular it does not
refer to the source or final generic filters, to the ground
model, or to the collection of good names.

## A positive source condition puts c into X_r

Define in B

    w_xi=join_{alpha>=xi} q_alpha, xi<omega_1.

These are decreasing and all positive. By ccc they eventually
stabilize: otherwise recursively choosing strict decreases would
produce omega_1 many pairwise disjoint positive differences.
Let v>0 be their eventual constant value. By (2), v<=[tau]_c.

For every xi, v lies below the join of the q_alpha with
alpha>=xi. A B-generic filter containing v therefore contains
some such q_alpha. Hence v forces

    I={alpha:q_alpha belongs to the B-generic filter}

unbounded in omega_1. It is uncountable, since B is ccc. If
alpha,beta belong to I, their meet belongs to the filter, so its
C-projection (3) belongs to the Cohen filter. Thus I is a clique
in G_c. We have proved

    v forces c belongs to X_r.                              (6)

The clique in (6) is added by the source quotient; (4) says it
was absent after the Cohen factor alone. This argument does not
require a nowhere-Knaster cone or a maximal-local-good-region
construction.

## All good Cohen values avoid X_r

Let D be any complete ccc forcing over M. A full-support Cohen
D-name d is called good here if C_d forces D/C_d Knaster.
Write R(D) for the set of values of these ground names in a
D-extension.

For every such d,

    D forces d not in X_r.                                  (7)

Indeed if d is outside [tau], this follows from the definition.
Otherwise (4), applied to this specified Cohen generic, says
that G_d has no uncountable clique in M[d]. Its edge relation is
already fixed there: membership of d in each old open code is
absolute to further extensions. The remaining forcing D/C_d is
Knaster and cannot add a clique by Lemma 1. This proves (7) and

    D forces X_r intersect R(D) is empty.                   (8)

Sigma-centered good quotients also satisfy this conclusion,
because they are Knaster. The source failure in this theorem
is failure of Knaster, not merely failure of sigma-centeredness.

## From independent copies to an OD non-BP set

Assume D has an increasing system (D_alpha:alpha<lambda) of
complete subalgebras, where lambda is regular and uncountable,
with these properties over the same original ground M.

1. Every condition and every name for a real are captured in a
   bounded D_alpha. This includes open codes and explicit meager
   F_sigma cover codes.
2. For every alpha and p>0 in D_alpha, there is a later complete
   copy of the source B such that its copied v is compatible
   with p and its copied c is Cohen over the whole
   D_alpha-extension. The copy transports (6) with the same
   ground graph code r.
3. Above every D_alpha there is a good full-support Cohen name
   z which is Cohen over the whole D_alpha-extension.

Canonical independent whole-stage copies over the trivial base
supply condition 2. Fresh full-Hechler parity steps supply
condition 3 when the capturing whole stage itself is Knaster
and the subsequent final tail is Knaster. For example, this
holds when the starting algebra is Knaster and all retained
tails are Knaster. It is not inferred for an arbitrary ccc
starting algebra. The theorem requires these facts for the
whole final forcing over M; a preliminary forcing cannot
simply be ignored when verifying them.

Conditions 1--2 imply that D forces X_r nonmeager. Given a
proposed meager cover Z and a positive condition p, capture p
and the cover code in D_alpha. The later copied c is Cohen
over that whole stage, so avoids Z. Its copied v forces
membership in X_r by (6), and is compatible with p. Thus below
every p there is an extension forcing a point of X_r outside
the proposed cover. No meager Borel set covers X_r.

Conditions 1 and 3 imply

    R(D) meets U minus Z for every final nonempty open U
    and every final meager set Z.                           (9)

Capture U and a meager Borel cover of Z in D_alpha, and use
the later good Cohen z. Its finite bit flips all generate the
same good factor, and all are Cohen over that whole stage.
They all avoid the cover. Their countable orbit is dense in
Cantor space, so one of them belongs to U. These are values
of globally full-support good names, as required in (9).

If X_r had BP, its nonmeagerness would give a nonempty open U
and a meager Z with U minus Z contained in X_r. This contradicts
(8)--(9). We have therefore proved:

**Theorem 2.** Under conditions 1--3, a bad source Cohen quotient
produces a set X_r without BP, ordinal definable from one
omega_1-sequence of ordinals. No cardinal arithmetic or
ground-definability assumption is required.

## Whole-prefix relative form

Let A be a specified complete parameter algebra and let B be
an earlier complete algebra containing A. Suppose
E=<A,c>=A*Cohen is not Knaster-good in B. Work in the
A-extension M_A. The quotient B/G_A is a complete forcing
after completion, with its specified Cohen factor generated
by c. On a positive A-condition, some Cohen condition forces
failure of Knaster for its quotient. Perform the preceding
extraction internally in M_A.

By the forcing maximum principle, choose A-names for the
sequence of source conditions, tau, its matrix r, and the
positive source quotient value from (6). Restrict to a positive
A-condition if needed. Choose a positive old B-representative
b below that named quotient value, and strengthen to a positive
A-condition a_1 deciding b and forcing that b survives and
lies below that value. All prior assertions are required to
hold below a_1. Replace the representative by v=b meet a_1.
Since a_1<=pi_A(b), now pi_A(v)=a_1. Put a=a_1; every assertion
below is restricted to precisely this a-cone. In particular

    v forces c belongs to X_r,                              (10)

and the Cohen extension over M_A has no clique in the
evaluated graph on [tau] before its further quotient is forced.

The evaluated r belongs to M_A and is one omega_1-sequence
of ordinals in the final universe. This remains true when A
is very large. We code the evaluated matrix, not G_A, all of
A, or a description of M_A. The definition (5) consequently
makes sense from this one allowed parameter without defining
the intermediate model.

Let R_A(D) denote values of all good full-support relative
Cohen names over A. For any such d, in M_A[d] the evaluated
graph G_d has no uncountable clique on [tau]. Its remaining
forcing D/<A,d> is Knaster. Lemma 1 again gives, on the
chosen a-cone,

    X_r intersect R_A(D) is empty.                          (11)

Use relative versions of conditions 1--3: capturing stages
contain A; the copies fix A, their copied c is Cohen over
the capturing whole stage, and their copied v is compatible
with every old-side p<=a; the fresh test z is a good relative
Cohen name over A and is Cohen over the whole capturing
stage. Copies fixing A preserve the evaluated matrix r.

The proof of nonmeagerness now works below every p<=a.
The finite-bit-flip proof of (9) uses good relative names
and is unchanged. Hence

    a forces X_r has no Baire property.                    (12)

In the retained designated-prefix construction, independent
whole-stage copies over A provide the required compatibility:
the copied v has A-projection a. The copied c is Cohen over
the old whole stage by the fixed-base product presentation.
Fresh full-Hechler parities provide the relative good tests
when the old and final tails over A are Knaster. The
fresh-parity-edge variant of the replication source also
supplies such copies under its stated independence hypotheses.

Thus the relative obstruction has no smallness condition on
A and no requirement that G_A be an allowed coded parameter.

## Consequence for OD detection and HOD(S)

The proposed weakening of full good-value coverage was:
every nonmeager OD set with allowed parameters meets the
good-value set. The set (5) violates this directly under the
stated hypotheses. It is nonmeager, OD from the single
evaluated matrix r, and disjoint from all good values by
(8) or (11). The argument does not assume that R_A(D) itself
is OD or that its definition can omit the final generic.

Let S be the class of all omega_1-sequences of ordinals in
the final universe. The set X_r belongs to HOD(S): it is OD
from r, and all its elements are reals, which themselves
belong to HOD(S). OD(r) alone would not imply HOD(r); the
inclusion of all reals through S is essential here. The
inner and outer models have the same reals and Borel codes,
so a BP witness inside HOD(S) would also be one outside.
The absolute theorem therefore forces failure of universal
BP in HOD(S), and the relative theorem forces it below the
positive a-condition.

This does not assert the existence of a bad mixed Cohen
quotient in the actual Hechler algebra. It proves a sharper
conditional necessity: in the retained replication and
fresh-test setting, finding such a nongood endpoint cannot
be neutralized by restricting the target to OD(S) sets or
by replacing coverage with definable-set detection. A
repair avoiding universal goodness must change an explicit
structural hypothesis or control the bad readers by a
different mechanism.

## Exact retained inputs

* `initial_cohen_terminal_borel_permutation_knaster_transfer.md`,
  countable-Cohen ground-family extraction:
  `A81C10A462CF2202D9AF8D712328F17D6F15B378A3FEEA2D0D54E7EB6F9DD21C`.
* `good_real_coverage_replication_obstruction.md`, independent
  whole-stage copies and the fresh-parity relative variant:
  `8C9A202BB28EA088BA52AA33F88FDA110B0C0F51B25F5FCDA2A10B9FF365865C`.
* `good_cohen_definability_reduction.md`, good endpoint and
  HOD(S) conventions:
  `34797A0FE24B5F8FD3BD2884F0FF22FC048FB5924A29BA44E7C8ABA05B2AA312`.

The graph preservation, tail-join stabilization, matrix coding,
and OD non-BP argument are proved above. This note supersedes
the source-size and ground-definability restrictions of the
separate generic-filter-realization approach for Knaster failure.
