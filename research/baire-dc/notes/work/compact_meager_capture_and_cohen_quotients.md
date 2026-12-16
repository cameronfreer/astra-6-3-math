# Compact meager capture and Cohen quotients

19 October 2026. Author derivation only. No separate review
or formal verification. The consistency repair remains open.

A semantic compact-cover property is equivalent to goodness
of every Cohen quotient after adjoining one independent Cohen
real. The cover is an old meager F_sigma set. It need not be
one old closed nowhere-dense set, which is the stronger input
used in the present sweet-successor proof.

The new property survives arbitrary named countably dense
successors. It applies to the already proved mixed Hechler
algebra even though local sweet capture for that whole
algebra remains unproved.

## 1. The two properties

Work in a ZFC ground model M. All algebras are complete ccc
Boolean algebras in M; products below mean the completion
of the forcing product. Let C denote standard single-Cohen
forcing. Write K_C(B) for

    every specified complete Cohen subalgebra E of B
    forces B/E Knaster.

For an M-old matrix of closed subsets of Cantor space

    F=(F_(alpha,beta):alpha<beta<omega_1),

let G_x be the graph with edge alpha,beta exactly when
x belongs to F_(alpha,beta). Call the matrix admissible
when M satisfies

    C forces G_c has no uncountable clique.            (1)

Closed sets always have their full coded interpretations.
For a B-name K for a compact set, let d_K be the Boolean
value in B of

    there is an uncountable T subset omega_1 with
    K subset F_(alpha,beta) for all distinct
    alpha,beta in T.                                  (2)

Define MC(B), compact meager capture, to mean that for
every admissible matrix and every such K, there is an
M-old meager F_sigma code Z such that

    B forces d_K implies K subset Z.                 (3)

In (3), d_K means that this Boolean condition belongs
to the generic filter. The same old Z covers the whole
d_K-region, not only one cone. The empty K is harmless.

**Theorem.**

    MC(B) if and only if K_C(B times C).               (4)

Moreover, if MC(B) and B forces Q countably forcing-
dense, then

    MC(RO(B*Q)).                                     (5)

No reference Cohen factor in B is assumed. The fresh
factor in B times C prevents vacuity of the hypothesis
on the right of (4).

## 2. Local Cohen values cannot acquire a clique

Put D=B times C and assume K_C(D). The fresh Cohen
factor is a reference complete Cohen subalgebra of D.
The retained cone lemma therefore gives K_C(D|p)
for every positive p in D.

If p forces a real x Cohen over M, its bit values
give a complete homomorphism from the ground Cohen
completion to D|p. Its kernel is a principal ideal,
so its image E is a nonzero Cohen cone, hence is
itself a Cohen algebra. It need not be the original
full-support embedding. K_C(D|p) applies to E.

For every admissible matrix, G_x has no uncountable
clique in M[x]. The quotient (D|p)/E is Knaster and
cannot add a clique to this fixed graph. Thus

    no positive D-condition can force both
    x Cohen over M and G_x has an uncountable clique. (6)

The same conclusion holds in every complete subalgebra
of D. A proposed counterexample there would remain
one after its further ccc quotient into D. Genericity
over M, Borel membership, and an already existing
uncountable clique persist in that further extension.

Every B-name Q for a countably dense nonzero forcing
can be completely embedded into the Cohen algebra
in the B-extension. Indeed its completion has at
most countably many atoms and an atomless residual
part. Embed the atoms on a countable Boolean
partition in the Cohen algebra, and, when present,
embed the countably dense atomless part on a
remaining Cohen cone. The purely atomic and trivial
cases are included. The forcing maximum principle
chooses a name for this embedding. Consequently

    RO(B*Q) completely embeds into D over B.           (7)

Thus (6) also applies after any such successor Q.

## 3. Removing old small pieces from a compact set

Assume K_C(B times C). Work in N=M[G_B] where (2)
holds. Let I_old be the set of all M-codes for closed
nowhere-dense subsets of Cantor space, interpreted
in N. For a compact L define

    Delta(L)=L minus union {[s] : there is Z in I_old
                         with L intersect [s] subset Z}.

The cylinders in this union are open, so Delta(L)
is compact. Iterate from L_0=K, taking intersections
at limit stages. This decreasing sequence stabilizes
at some countable ordinal rho in N.

To verify the last assertion, each strict successor
decrease permits a basic cylinder meeting L_alpha
but disjoint from L_(alpha+1). That cylinder cannot
witness any later strict decrease. If the sequence
failed to stabilize before omega_1, these witnesses
would be uncountably many distinct members of a
countable basis. Once equality occurs it persists.

Suppose L_rho is nonempty. Force over N with its
countable cylinder order

    Q_L={s in 2^{<omega}: [s] intersects L_rho},

ordered by extension. Its generic branch x lies in
L_rho. For each old closed nowhere-dense Z and
each surviving cylinder [s], stability implies
that L_rho intersect [s] is not contained in Z.
Closedness of Z then gives a longer surviving
cylinder disjoint from Z. Thus Q_L forces x to
avoid every member of I_old.

Every M-old meager Borel set has an M-old countable
closed nowhere-dense cover. Therefore x is Cohen
over M. But x belongs to K, whose common uncountable
clique from (2) is preserved by this countable
forcing. This contradicts (6)--(7). When needed,
localize to a positive B-condition forcing that
the stable remainder is nonempty, and make the
Q_L-name trivial off that condition.

It follows that L_rho is empty. At each of the
countably many preceding stages, choose an old
closed nowhere-dense witness for each qualifying
basic cylinder. There are only countably many
such choices in N. The successive differences
are covered by these witnesses, and their union
covers K. Limit stages remove no point which was
not already removed at an earlier successor.

Hence, on the d_K-region, K is covered by a
countable sequence of old closed nowhere-dense
codes, with that sequence initially chosen in N.

## 4. Obtaining one ground-model code

Choose a B-name for the countable sequence of old
codes just obtained, using an empty cover off d_K.
The ccc gives an M-countable set of possible codes
covering its range: each entry is decided on a
countable maximal antichain. The union of this
M-countable family is a single M-old meager
F_sigma set Z satisfying (3).

This also ensures that the conclusion refers to
full interpretations in further extensions. For
fixed compact and F_sigma codes, the assertion
K subset Z is absolute to further forcing. Its
failure is existence of a point in a coded Borel
set K minus Z; nonemptiness of such a set is
absolute, using a countable tree and its
well-founded rank in the empty case.

We have proved

    K_C(B times C) implies MC(B).                     (8)

The derivative proof gives a structural certificate
for each covered K as well: its iterated removal
of relatively open old-small pieces empties at
a countable stage. No uniform bound on those
countable ranks is asserted.

## 5. Preservation by a countably dense successor

Assume MC(B) and let B force Q countably dense.
Replace Q by a named dense presentation on a
subset of omega. Let K be a B*Q-name for a compact
set and F an admissible ground matrix.

Work in N=M[G_B]. For each q in Q define a compact
set H_q by its tree of possible meeting patterns:

    s is in its tree if some q'<=q forces
    K intersects [s].

Include all restrictions of such s. If no such
pattern exists let H_q be empty. This is the
closed hull of all possible points of K below q.
It has two properties in N:

    q forces K subset H_q;
    if q forces K subset F_(alpha,beta), then
    H_q subset F_(alpha,beta).                         (9)

For the second assertion, a cylinder around a
point outside the closed edge would witness an
impossible meeting pattern. The first follows
directly by testing finite prefixes of a point
of K. Empty and isolated-point cases are allowed.

Suppose q_0 forces a common uncountable clique
T for K. Below any q<=q_0, choose membership
witnesses for uncountably many possible distinct
indices in T. Since Q is countable, some single
q'<=q forces uncountably many fixed indices from
N into T. By (9), that indexed set is a common
uncountable clique for H_(q') already in N.

The countably many H_q are B-names, using the
presentation of Q on omega. Apply MC(B) to each.
Choose in M corresponding meager F_sigma sets
Z_q which cover H_q whenever it has a common
uncountable clique. Combine them into one M-old
meager F_sigma set Z. The q' from the previous
paragraph are dense below q_0 and force K subset
H_(q') subset Z. Hence q_0 forces K subset Z.

This proves (3) on every condition forcing (2),
and therefore proves (5). The covers are chosen
from the B-names before interpreting the Q-generic.
No new uncountable clique is reflected through
an arbitrary quotient; countability of Q supplies
one condition witnessing an old uncountable set.

## 6. Recovering the quotient property

**Lemma.** MC(A) implies K_C(A) for any complete
ccc algebra A.

Suppose E=<c> is a specified full-support Cohen
subalgebra whose quotient fails Knaster. The
retained pair-matrix lemma supplies old regular
open edges R_(alpha,beta), a Cohen cylinder tau,
and a positive A-condition v such that Cohen
forcing sees no uncountable clique on tau but
v forces an uncountable clique at c.

Set F_(alpha,beta)=closure(R_(alpha,beta))
intersect [tau]. A Cohen generic avoids the
boundary of every old regular open edge, so
this closed matrix is admissible. Outside tau
there are no edges. The condition v still
forces a clique at c for the closed matrix.

Apply MC(A) to the singleton compact K={c}.
It puts c into one old meager F_sigma set below
v, contradicting its Cohen genericity over M.
This proves the lemma.

Now MC(B) implies MC(B times C) by Section 5.
The lemma gives K_C(B times C). Together with
(8), this proves (4).

For an algebra satisfying B isomorphic to B times C,
the characterization simplifies to

    K_C(B) if and only if MC(B).                      (10)

The isomorphism need not preserve a designated
subalgebra. Equation (10) concerns the absolute
properties in M. Relative versions require the
same argument inside the specified base extension.

Also MC(B) implies that B itself is Knaster. By (4),
the fresh Cohen factor forces its quotient, the
fixed old B, Knaster. If B had an old uncountable
family without an uncountable linked subfamily,
its compatibility graph would have no old
uncountable clique. Cohen forcing is Knaster and
cannot add such a clique. This contradicts the
forced Knasterness of B. Thus (4) is not a vacuous
criterion for an algebra with no Cohen factors.

## 7. Application and the remaining stronger requirement

The actual algebra B=RO(P_omega1*H_full) absorbs an
independent Cohen factor by the exact terminal
half-digit splitting. Its reviewed mixed quotient
theorem gives K_C(B). Therefore MC(B) holds, without
CH and without assuming local sweet capture for B.
It continues to hold after any named countably
dense successor by Section 5.

The same deduction applies whenever the earlier
successor theorem has established K_C(I*H_full):
the full terminal Hechler step supplies absorption.

The compact-support sweet-successor proof needs
more. For each relevant compact support it obtains
one old closed nowhere-dense cover, chosen from
an old countable catalog. MC supplies an old
countable union of closed nowhere-dense sets.
A compact subset of such a union need not be
contained in finitely many of the closed sets.
Thus compactness alone does not give the required
upgrade, and the existing domination proof cannot
be cited unchanged with MC as its hypothesis.

There is a direct example of the cover distinction
without the common-clique hypothesis. Take Baire
Cohen c over M, disjoint cylinders U_n=[0^n1], and
in M enumerate a countable dense subset of each
U_n as (x_(n,k):k<omega). Then

    K_c={0^omega} union {x_(n,c(n)):n<omega}

is compact and lies in one fixed M-old countable,
hence meager F_sigma, set. Nevertheless K_c lies
in no M-old closed nowhere-dense set. For any
such Z and any finite c-condition, choose n
beyond its stem. Some x_(n,k) lies in U_n minus
Z, and assigning c(n)=k forces K_c not contained
in Z. These conditions are dense. This proves
the assertion for every old Z by Cohen genericity.

This example is not a counterexample to closed
common-clique extraction: Cohen forcing is sweet,
so this K_c cannot have a common uncountable
clique for an admissible old matrix. It shows
why the upgrade cannot use compactness and the
old meager cover alone. It must also use the
graph or the structure of the actual forcing.

The new equivalence identifies a possible invariant
without chosen sweet cores. To use it for the full
repair one still needs preservation through the
required full-Hechler and Cohen-amalgamation steps,
and its relative form over capturing parameter
bases. Neither preservation assertion is proved
here. The result does not establish L_top(B) or
complete the consistency argument.

## Frozen proof inputs

* `countably_dense_successors_of_mixed_quotient_algebra.md`,
  cone lemma with a reference Cohen factor:
  `02A7E59534D55DE631731D092405234027F4C61EB97522562426842F88854363`.
* `coded_pair_graph_bp_obstruction.md`, pair-matrix extraction
  and Knaster preservation of absence of a clique:
  `59EC7CE0D5166E1905F65C76BBA1C8DEFA72701E771B83CB46ED72A8F54B1692`.
* `sweet_base_borel_reader_knaster_transfer.md`, actual mixed theorem:
  `BCD45E4CCC602D9374F7C7CEE1367AEFAF4813671632B3B50D9498EF0DC64460`.
* `topological_sweet_common_clique_closed_cover.md`, the stronger
  closed-cover statement used for comparison:
  `033859ACB2F12F1404993F51E62A2CB973857195162F30CBEA18C2589542613A`.
* `compact_support_capture_for_sweet_successors.md`, the existing
  successor argument and its cover requirement:
  `E806C15C51BACDCDF59AD46D5E41A994151DC197E81A5A8BC36B2E285B8E33EB`.
