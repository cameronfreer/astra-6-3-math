# Definability on good Cohen reals and the remaining category condition

18 October 2026. Author-complete; submitted for independent review.

This note proves a conditional reduction independently of the retracted
construction in Judah and Shelah, *Baire property and axiom of choice*,
Section 2, https://shelah.logic.at/files/94693/446.pdf. Its Definitions
2.3 and Theorems 2.4--2.5 identify the historical target. They are not
inputs to the proofs below.

The result separates homogeneity of good endpoints from coverage by
good real names. Full-prefix category covers remove a size restriction
on the parameter bases in this reduction. They do not prove the
remaining coverage assertion.

## Setup

Work in a ground model V of ZFC. Let D be a complete ccc algebra and
A a specified complete subalgebra. Fix Q to be either Knaster or
sigma-centered. An endpoint E is good if E is complete in D and

    E forces D/G_E has Q.

Assume the following homogeneity over A.

    Every complete isomorphism fixing A between good E_0,E_1
    with A forces E_i/A is Cohen extends to an automorphism of D. (H)

All endpoints and maps in (H) are ground-model objects. It suffices to
require the extension property for the particular endpoints used below.
There is no assertion that every relative Cohen endpoint is good.

A full-support Cohen name over A is a D-name c for a binary real whose
specified joint algebra E_c=<A,c> is the complete copy of A*Cohen
induced by its bits. Thus its Boolean values give the usual Cohen
embedding, with no nonzero Cohen condition killed over any positive
A-condition. Let N_A be the set of such names for which E_c is good.
Use canonical nice names, so this is a set. In a D-extension define

    R_A = {c^G : c belongs to N_A}.

Suppose N_A is nonempty. Let r be an A-name for any set, and let phi
be a formula with parameters r and a fixed finite tuple of ordinals.
The application will take r to be an omega_1-sequence of ordinals.

## Adding one Boolean value preserves the relevant hypotheses

Let E be a complete subalgebra of D and b an element of D. Put
E[b]=<E,b>, the smallest complete subalgebra containing them, and write
p=pi_E(b), q=pi_E(not b). There is an explicit complete isomorphism

    E[b] = (E restricted to p) x (E restricted to q),             (1)

under which (u,v) represents (u meet b) join (v meet not b). The map
u -> u meet b on E restricted to p is injective. Indeed, a positive
u<=p cannot be disjoint from b by the definition of projection.
It preserves all joins. The corresponding assertion holds on the
other branch. Formula (1) follows because its range is a complete
subalgebra containing E and b.

If A forces E/A is Cohen, it also forces E[b]/A is Cohen. In the
A-extension, (1) is the finite Boolean extension of the Cohen algebra
E/A by b. Each nonzero branch is a cone of that Cohen algebra. It
therefore has a countable dense subset and is atomless. The finite
product of the nonzero branches is again a countably dense atomless
complete algebra, hence a Cohen algebra. Zero branches can be omitted.
This argument takes the quotient in the A-extension; it does not
identify an old completion with a new completion under arbitrary joins.

If E is good, then E[b] is good. In the E-extension, E[b]/E is an
atomic algebra with at most two atoms, represented by b and not b
when they are nonzero. Forcing with it merely chooses one of these
atoms and adds no sets. The remaining quotient D/E[b] is the
corresponding cone of D/E. A cone of a Knaster or sigma-centered
forcing has the same property. Exact quotient factorization gives
the stated forcing assertion over E[b].

In particular, when E is countably generated over A, so is E[b].
Thus the designated-prefix version of the retained homogeneity
construction covers this operation even when A itself is large.

## The Boolean truth value belongs to the good endpoint

**Lemma 1.** Under (H), if c is in N_A, then

    b_c = ||phi(c,r)||_D belongs to E_c.                         (2)

Let E=E_c, b=b_c, p=pi_E(b), q=pi_E(not b), and e=p meet q.
Suppose e is positive. In the two-branch representation (1), interchange
the branches on e and act identically off e. This gives an automorphism
f of E[b] fixing E pointwise. Explicitly it sends b to

    (b meet not e) join (not b meet e).

This differs from b. Both b meet e and not b meet e are positive,
because their E-projections equal e. The preceding section makes
E[b] a good relative Cohen endpoint over A. Apply (H) to this internal
automorphism of E[b]. Its extension sigma to D fixes the names c and
r and all ordinal parameters, since it fixes E pointwise. Invariance
of Boolean truth under automorphisms gives sigma(b)=b, contradicting
the displayed value of f(b).

Consequently p meet q=0. Since p join q=1 and b<=p, not b<=q, it
follows that b=p belongs to E. This proves (2). The swap was confined
to the overlap e; no assumption that b and its complement both have
full E-projection was made.

## One open set works for every good full-support name

**Theorem 2.** Under (H), there is an A-name U for an open subset of
2^omega such that

    D forces: for every x in R_A,
              phi(x,r) if and only if x belongs to U.           (3)

Choose a reference c_* in N_A. By Lemma 1, b_*=||phi(c_*,r)|| lies
in E_*=<A,c_*>. Under the specified identification E_*=A*Cohen,
this element is represented by an A-name for a Cohen Boolean value.
Use its regular open representative U in the A-extension.

For any c in N_A there is a specified complete isomorphism
E_* -> E_c fixing A and sending every bit of c_* to the corresponding
bit of c. Full support is the reason this is an isomorphism of the
whole relative Cohen algebras. By (H) it extends to an automorphism
of D. It transports b_* to b_c. Thus the A-name for the Cohen Boolean
value representing b_c is the same U. A Cohen generic evaluates that
Boolean value precisely by membership in U. Its avoidance of the
boundary follows from Cohen genericity over the A-extension. This
proves (3) for each name and hence for the set of all their values.

No assertion about reals outside R_A follows from (3).

## The exact sufficient coverage condition

In a D-extension let M=V[G_A]. Let Gen_A be the set of reals Cohen
over M. Equivalently, its complement is the union of the full
interpretations of all meager Borel codes in M. The use of full
interpretations includes points added after M.

Assume D forces both of the following.

1. A meager Borel set W_A covers 2^omega minus Gen_A.
2. A meager Borel set Z_A covers Gen_A minus R_A.                 (C)

The second condition can be replaced by the stronger assertion that
every M-Cohen real has a representation in N_A. It can also be
replaced by any direct proof that 2^omega minus R_A is meager. We do
not claim either strengthening from the current construction.

**Corollary 3.** Under (H), a reference name, and (C), the set

    X = {x in 2^omega : phi(x,r)}

has the Baire property in the D-extension. In fact

    X symmetric-difference U is contained in W_A union Z_A.

This follows immediately from Theorem 2 and the two covers. The
argument uses homogeneity only for good endpoints. It does not need
an extension theorem for bad endpoints if their real values can be
confined to the one exceptional meager set in (C).

The condition concerns representations of actual reals, not just a
list of bad names. A real may have several names. A bad presentation
alone does not put that real outside R_A; conversely, knowing that
many good names exist does not establish a cover for the complement.

Our definition of R_A deliberately asks for global full-support
representations. We have not silently replaced names that are Cohen
only below a condition by such representations. A future proof of
(C) using local names must supply the required representation or
prove an appropriate local version of Theorem 2. The condition (C),
as stated, is a precise sufficient hypothesis without that additional
localization lemma.

## Designated full prefixes suffice for this conditional reduction

Suppose D is built along a regular length lambda>omega_1 as in the
retained good-quotient completion, with its designated-prefix variant
and interleaved full Hechler steps. Each name for an omega_1-sequence
of ordinals belongs to some earlier full prefix A=B_beta. That A may
have size continuum and need not be omega_1-generated.

The designated-prefix variant supplies (H) for this A. Its countable
relative generators include the endpoints E[b] used in Lemma 1.
The later two-Hechler construction supplies W_A covering all old
meager Borel interpretations. It covers the full prefix model, not
only a smaller model V[r].

A good reference name is available as well. Take parity of the full
Hechler real added immediately over A. In the A-extension, a Hechler
condition (s,f) has exactly the Cohen projection [parity(s)]. Any
finite parity extension can be realized by choosing its new digits
large enough for f. For finitely many surviving conditions with the
same stem, taking the maximum of their bounds gives a common condition
with the same projection. Thus the quotient by parity is
sigma-centered. Its endpoint is good for either choice of Q, and
remains good through the subsequent Q-tail.

Therefore all parts of this reduction except the additional coverage
of Gen_A minus R_A are supplied by that construction. If (C)(2) is
proved for a suitable capturing full prefix for every parameter name,
Corollary 3 gives the required Baire properties. Small parameter bases
are not a logical requirement of this conditional argument.

This changes the earlier scope assessment in
`weaker_repair_invariant.md`, which retained the historical small-base
restriction. Small bases can still matter for a proposed construction
or for proving goodness. They are unnecessary in the reduction once
one has the stronger full-prefix category cover and the corresponding
designated-base homogeneity.

The retained covers prove only (C)(1). A real outside W_A is Cohen
over M, but no retained theorem says that every such real has a good
full-support representation in D. Total Knasterness or total
sigma-centeredness of D/A does not establish this quotient assertion.
Thus this note supplies no final Baire-property conclusion from the
existing good-endpoint construction alone.

## From the Baire properties to the inner model

For completeness, the remaining inner-model implication has a direct
proof. Let W satisfy ZFC, put kappa=omega_1^W, and let S be the class
of all functions kappa -> Ord in W. Define H=HOD(S) using finitely
many members of S and ordinal parameters in ordinal definitions.

The class of sets ordinal definable from S is definable. One uses
definitions over rank segments V_theta and their satisfaction
relations, together with an ordinal bound theta, as in the usual
definition of OD. Reflection identifies this with the intended
ordinal-definability class. H is transitive and contains all ordinals.
Relativizing formulas to its definable class proves Separation and
Replacement; the resulting sets are definable from the original
parameters, and all their members are hereditary members. For an
X in H, the ambient set {Y subset X : Y in H} is similarly definable
and hereditary, giving its power set in H. Pairing, Union, Infinity,
Extensionality, and Foundation follow in the same way. Hence H
satisfies ZF. This argument does not assert Choice in H.

Moreover H is closed under W-sequences of length kappa of its members.
For each entry choose in W a code for a definition over some V_theta,
its finite ordinal parameters, and its finitely many S-parameters.
Choice in W permits these simultaneous choices. All the codes and
parameters can be combined into one function kappa -> Ord, using a
fixed ordinal-definable bijection kappa x kappa -> kappa and finite
tags. Include the rank bounds in this code. The whole sequence is
then definable from that single S-parameter. Rank-segment satisfaction
allows uniform decoding; no truth predicate for W is being used.
Its entries are hereditary members of H, so the sequence itself is
in H. Shorter sequences follow by padding when needed.

Every real is in H because it can be coded by a member of S. Thus H
and W have the same reals and the same omega_1. Given an instance of
dependent choice of length omega_1 in H, ambient Choice constructs a
witness sequence with entries in H. The closure just proved puts that
sequence in H. This proves DC_{omega_1}, including the usual version
where a next choice may depend on the preceding sequence.

Finally suppose every set of reals ordinal definable from S in W has
the Baire property in W. A set of reals in H is such a set. An open
set and a sequence of closed nowhere-dense sets witnessing its Baire
property have a real code, hence belong to H. H and W have the same
reals, and these Borel interpretations and their explicit meagerness
witnesses agree. The witness therefore proves the Baire property
inside H. Consequently

    H satisfies ZF + DC_{omega_1} + every set of reals has BP.

Finite lists of S-parameters in a definition can be combined into one.
Accordingly, Corollary 3 for every captured S-parameter supplies the
hypothesis of this inner-model implication, conditional on the still
unproved coverage condition (C)(2).

## Retained inputs and precise status

The Boolean lemmas, conditional definability reduction, and inner-model
argument above are proved in this note. The application to the current
construction uses these frozen inputs.

* `good_quotient_homogeneous_completion.md`:
  `CB48A813D382BBB1912057BD025E988F40148F66F71F50353A0D2EDE053B90C0`.
* `cohen_then_domination_meager_cover.md`:
  `1F3269C6945EACDC0071CE1BEC8F70DBBA2F8260A07139297E120A207E17FD54`.

The remaining task is to prove comeager coverage by good relative
Cohen representations over suitable capturing bases, or to find a
different homogeneity argument controlling the uncovered real values.
Neither the unrestricted actual mixed quotient property nor the full
repair follows from this note.
