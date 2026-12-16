# Local sweet capture through Cohen amalgamation towers

18 October 2026. Author derivation and checks only. No separate
review or formal verification.

The local sweet-capture properties used in the mixed quotient
argument are preserved by arbitrary canonical Cohen-amalgamation
towers. Combining this with compact support capture gives a
larger successor theorem. The terminal forcing may itself have
local classical sweet capture with Knaster remainders; it need
not be classically sweet as a whole.

This covers arbitrary relative Cohen homogeneity constructions
after a full Hechler block over a fixed initial model. Every
absolute Cohen factor of the resulting total algebra is good,
including factors that are not Cohen over that initial model.
It does not prove preservation of local capture under a new full
Hechler step or permit arbitrary changes of the initial base.

## 1. The two capture properties

Work in M satisfying ZFC. For a complete ccc algebra B, define
L_top(B) to mean that every countable X subset B is contained in
a complete S subset B such that S has a topologically sweet
dense presentation and S forces B/S Knaster.

Define L_cl(B) by requiring a classically sweet dense presentation
instead. Classical sweetness implies topological sweetness, so
L_cl(B) implies L_top(B). A globally sweet algebra has the
corresponding local property by taking S=B.

Either property implies that every specified complete single-Cohen
C subset B forces B/C Knaster. Capture countable complete
generators of C in S. The specified Cohen quotient of S has a
topologically sweet presentation and is Knaster. Append the
forced Knaster quotient B/S. This uses the actual C embedding,
not just the existence of some Cohen factor in B.

The completion transfer and Cohen-quotient input are checked in
`audit_countable_hechler_sweetness.md`, SHA-256
`3726C97C3E429373B8A77C080B677BF1DE1E270E114F6DE20AEABD1B3ECCD990`.
The primary quotient theorem is
[Roslanowski and Shelah, How much sweetness is there in the universe?, Theorem 3.7](https://shelah.logic.at/files/95398/856.pdf).

## 2. The canonical tower theorem

Fix one of L_top or L_cl, denoted L. Suppose B_0 and all attachment
algebras A_alpha satisfy L. Construct a tower by

    B_(alpha+1) = B_alpha *_C_alpha A_alpha,

where each edge C_alpha is a specified complete single-Cohen
algebra embedded into both displayed sides. At limits take the
completion of the canonical finite-support direct limit. Edge
embeddings into B_alpha may involve arbitrarily many earlier
vertices; they need not land in one original vertex.

Then every B_lambda satisfies L. In addition, every earlier
B_beta forces the tail B_gamma/B_beta Knaster. There is no
restriction on the set-sized ordinal length of the tower.

### Establish the ambient chain conditions first

Section 1 gives C_alpha forces A_alpha/C_alpha Knaster. Over a
B_alpha-generic extension, the successor quotient is that fixed
new-side quotient, further interpreted after the old-side ccc
extension. A fixed Knaster poset remains Knaster after ccc forcing.
Thus this is a finite-support iteration of forced Knaster
quotients. Induction proves ccc and the asserted Knaster tails.
This does not assume local capture at intermediate tower stages.

Use the canonical finite normal forms for this tower. At a
successor, refine a pair by first restricting its old coordinate
to the new coordinate's Cohen projection, and then refine the
old coordinate to a finite normal form. Limit density follows
from finite supports. Every normal form therefore uses finitely
many original vertex conditions.

### Select all the countable dependencies before choosing cores

Fix countable X subset B_lambda. Represent each x in X as the
join of a countable antichain of finite normal forms. Retain
every vertex used in these forms.

For each retained attachment alpha, choose countable complete
generators of its old-side C_alpha. Represent those generators
by countable antichains of earlier finite normal forms and retain
their vertices and components. Repeat this operation countably
many times. All dependencies of an attachment are strictly
earlier, and the resulting retained set J is countable.

In each retained A_alpha collect its required normal-form
components and generators of its new-side edge. Collect the
required B_0 components as well. All these collections are
countable. Choose their capturing sweet subalgebras T_alpha
subset A_alpha and S_0 subset B_0 using L. Their vertex quotients
are Knaster.

These cores are chosen once, after the dependency selection.
There is no passage to an arbitrary increasing union of unrelated
cores. Containing complete generators ensures that each entire
edge algebra is retained, with exactly the original embedding.

### Build the countable sweet core

At a skipped attachment leave the core unchanged. At a retained
attachment put

    S_(alpha+1) = S_alpha *_C_alpha T_alpha.

The dependency selection ensures that the old-side C_alpha is
already complete in S_alpha. The following elementary identity
applies whenever C is complete in S subset B and T subset A:

    S *_C T is complete in B *_C A,
    (B *_C A)/(S *_C T) = (B/S) times (A/T).             (1)

The factors on the right are fixed quotients in their respective
vertex-core extensions, interpreted in the combined core model.
They are not recomputed vertex algebras.

Here is the reduction check. For an admitted pair (b,a), its
reduction is (pi_S(b),pi_T(a)). Projection to C commutes with
these projections. If s<=pi_S(b), then pi_S(s meet b)=s;
the analogous equality holds on the other side. Consequently
every admitted core strengthening of the reduction is compatible
with (b,a). Once the core generics are fixed, all the common-edge
information is already fixed, and the two remaining choices are
independent. This proves (1) and correctness of the old-core,
new-core, old-ambient, new-ambient square.

At each genuine core attachment choose a sweetness model
extending the preceding one. This is supplied for both types
of sweetness by
[Roslanowski and Shelah, Sweet and sour, Theorem 4.1.5](https://shelah.logic.at/files/95909/672.pdf).
There are only countably many genuine core changes.

For topological models, take the union of the coherent bases at
a countable limit. The old stages are open and their topologies
are unchanged. A converging sequence is eventually in a stage
containing its limit; enlarge that stage to include the target
strengthening and a basis neighborhood of it. The sweetness
axiom there proves the axiom in the union.

For classical models, use the coherent equivalence relations.
A class containing an old condition acquires no new members in
an extending model, so the sequence and extension axioms reduce
to a preceding stage. This is also
[Shelah, Can you take Solovay's inaccessible away?, Claim 7.10](https://shelah.logic.at/files/95333/176.pdf).
The union presentation is dense in its completion. The final
core S therefore has the required type of sweet presentation.

### Check completeness and the Knaster remainder at limits

Correctness of the squares gives, for b in an earlier ambient
stage B_beta,

    pi_(S_final)(b) = pi_(S_beta)(b),                    (2)

with the right side carried along the core embeddings. The
successor assertion follows from (1); skipped stages are
immediate. The limit assertion follows from density of finite
normal forms. In particular S embeds completely in B_lambda
and contains X.

The remainder is Knaster throughout the countably many genuine
core changes. At a retained successor use (1). Each fixed
Knaster vertex quotient remains Knaster in the ccc combined
core extension, so their product is Knaster. Between retained
stages the core is constant, and the already established
ambient Knaster tail can be appended.

At a limit of retained stages take countably many cofinal
checkpoints. In the final core extension, each earlier fixed
checkpoint quotient is still Knaster, since its extra core
extension is ccc. Equation (2) gives a dense countable union
of these quotients in the limit quotient. An uncountable
family has uncountably many chosen refinements in one such
quotient, and hence an uncountable compatible subfamily.

Above the supremum of the retained stages, append the remaining
ambient Knaster tail. If the retained set has a last member,
no countable-limit argument is needed there. Thus S forces
B_lambda/S Knaster, proving L(B_lambda).

Only countable unions of Knaster pieces are used in this
argument. All uncountable omitted intervals are handled by
genuine finite-support iteration tails. These are the same
canonical projection and limit calculations as Section 7 of
`../outputs/cohen_amalgam_quotients_2026-10-17.md`, SHA-256
`CB3B783AA25D2F7B147509331F9EDA38085DD7AE77E2D6F768A809A7EC8CEDEE`.
The present core is actually sweet; no comparison forcing is
needed.

## 3. The terminal hypothesis can be local

Suppose I satisfies L_top and I forces L_cl(Q). Then every
specified complete single-Cohen C in B=RO(I*Q) forces B/C Knaster.

Work in the I-extension. The Boolean values of the bits of the
actual C-name form a countable subset of RO(Q). Choose a complete
T subset RO(Q) containing these values, with a classically sweet
dense presentation and a forced Knaster quotient Q/T. Use the
forcing maximum principle to choose an I-name for this T and
its sweetness witnesses.

Put B'=RO(I*T). This is a specified complete subalgebra of B.
It contains the original C, since it contains all its complete
generators. The compact-support successor theorem gives

    C forces B'/C Knaster.

Its exact source is `compact_support_capture_for_sweet_successors.md`,
SHA-256
`E806C15C51BACDCDF59AD46D5E41A994151DC197E81A5A8BC36B2E285B8E33EB`.
Meanwhile B' forces B/B' Knaster by the choice of T. Composing
these quotients proves the assertion.

The choice of T is made in the actual full I-extension. It need
not descend to a smaller initial model. The compact-support
theorem was stated for arbitrary I-names for classically sweet
forcings, so it applies to this chosen name. No persistence of
T or its classes under recomputation is used.

## 4. Applications to the repair construction

For I=RO(P_omega1), L_cl(I) holds by countable full-Hechler prefix
capture and Knaster tails. Thus both local properties hold.

One application is to perform any canonical Cohen-amalgamation
tower with locally sweet vertices first, starting from I. The
result still satisfies L_top. Appending a countable full-Hechler
block then has every specified absolute Cohen quotient Knaster
by the compact-support theorem.

A different application keeps I fixed. In its extension start
with a countable full-Hechler block, or any classically sweet
forcing, and perform an arbitrary-length canonical Cohen
amalgamation tower whose attachment vertices satisfy L_cl.
Section 2 proves L_cl for the resulting tail Q. Section 3 now
shows that every absolute Cohen C in I*Q has a Knaster quotient.
This includes C that mixes initial and terminal information and
is not Cohen over I.

In particular, one may carry out the retained coset-tree
homogeneity construction on the tail. At each round all its
relative Cohen endpoints are good by Section 1. Copies of the
previous tail satisfy L_cl, so the tower theorem applies again.
At limits it applies to the whole canonical tower using the
already established local property of its attachment vertices.

Under the usual continuum size bounds, omega_1 rounds process
every relative Cohen isomorphism over I in the final algebra:
each map has a countable code and appears at a bounded round.
The construction extends the existing tail action and has a
Knaster remainder. This is the specified Cohen-endpoint use of
`good_quotient_homogeneous_completion.md`, SHA-256
`CB48A813D382BBB1912057BD025E988F40148F66F71F50353A0D2EDE053B90C0`.
All maps in this saturation fix I. No additional full Hechler
steps are inserted during these rounds.

Starting the tail with two full Hechler steps supplies the
retained persistent cover of all meager Borel interpretations
from the I-model. That cover persists through the homogeneity
tower. Thus full relative Cohen homogeneity, category coverage
over I, and good absolute Cohen factors hold together in this
larger class of actual constructions.

For the canonical initial prefixes A_beta=RO(P_beta), beta<omega_1,
the same argument applies inside the A_beta-extension. Its
remaining initial iteration has order type omega_1 and the
terminal Q is still forced locally classically sweet. Every
relative Cohen endpoint over A_beta is therefore good. For
beta=omega_1, Section 1 applies directly to Q.

## 5. The remaining preservation problem

This theorem enlarges the permitted tail from a countable sweet
construction to arbitrary canonical Cohen-amalgamation towers.
It does not prove L_top(I*Q) or L_cl(I*Q). Therefore one cannot
replace I by this whole larger algebra and repeat the argument
without another preservation theorem.

Likewise, an arbitrary absolute Cohen amalgamation of two such
two-step algebras need not fix their initial bases. Section 2
requires local capture for its full vertices, whereas Section 3
proves only their Cohen quotient property. Those conclusions
cannot be substituted for each other.

The independent-initial-model amalgam from the nondomination
note has a topologically sweet fixed remainder. No local
classical sweet-capture property for that remainder has been
proved here. The present argument does not upgrade its
subsequence fusion to whole-sequence fusion.

The final HOD argument needs parameter bases capturing arbitrary
omega_1-sequences of ordinals, including ones added during the
homogeneity construction. Homogeneity and category coverage
over the fixed I alone do not meet that requirement. The full
consistency repair remains open.
