# Arbitrary-base sweet amalgamation and relative approximation

7 November 2026. Source-based deduction and author check only. This note
corrects the recent description of the relative approximation problem.
It does not prove the arbitrary mixed Knaster property or repair the
full consistency construction.

The published amalgamation theorem applies over arbitrary specified
complete bases. Consequently every complete quotient of a topologically
sweet algebra has ccc finite powers and the omega_1-approximation
property. This applies directly to every mixed factor of the two-Hechler
algebra. For the long pure-Hechler algebra, countable-envelope capture
and the old-terminal theorem give approximation over every countably
completely generated factor, including arbitrary relative mixed factors.

The finite-power deduction is already used in the project's October 17
bounded full-parity residual note. The contribution here is to apply its
actual generality to the current relative problem and remove a needless
open subproblem. No novelty claim is made for the general deduction.

## 1. The published input and its scope

Roslanowski and Shelah, *Sweet & sour and other flavours of ccc forcing
notions*, Theorem 4.1.5(2), printed page 641, gives topological sweetness
of the canonical amalgam of two topologically sweet forcings over
specified complete embeddings of a common forcing. It does not require
the common forcing to be Cohen or countably dense. Part (1) gives the
corresponding classical sweetness assertion.

Definition 4.1.1, printed page 640, identifies this amalgam with forcing
over the common base followed by the product of the two quotients.
These are the specified quotients in the base extension. They are not
full recomputations over some larger model.

Source: [Roslanowski--Shelah, Theorem 4.1.5 and Definition 4.1.1](https://shelah.logic.at/files/95909/672.pdf).

This input is different from the theorem that a Cohen quotient of a
topologically sweet forcing is itself topologically sweet. The latter
has a countable-base hypothesis; the amalgamation theorem does not.
We use the former only through the ccc of the resulting total amalgam.

## 2. All finite powers of an arbitrary complete quotient

Let B be a complete Boolean algebra with a topologically sweet dense
presentation, and let F be any specified complete subalgebra of B.
Write Q for the F-name for B/G_F, using a dense quotient presentation.

**Theorem 1.** For every positive integer n,

    F forces Q^n is ccc.                                  (1)

There is no restriction on the density or number of generators of F.

Proof. Let D_n be the canonical amalgam of n copies of B over this
same F, with its specified embedding on every side. Start with D_1=B.
If D_n has a topologically sweet presentation, amalgamate that
presentation and a presentation of B over their complete copies of F.
Theorem 4.1.5(2) makes D_(n+1) topologically sweet. The common F remains
complete at each step. Induction gives a topologically sweet, hence
ccc, D_n for each n.

The common-base factorization is

    D_n equivalent to F * Q^n.                           (2)

For n=2 this is exactly the canonical amalgam identity. Associating
the repeated amalgams over the unchanged base proves the general
case: after F all n quotient coordinates are independent, and all
of them are interpreted using the same F-generic filter.

Since F is ccc and the total forcing in (2) is ccc, F forces its tail
Q^n ccc. Otherwise a positive F-condition forcing an uncountable
antichain in Q^n would give an uncountable antichain in (2). This proves
(1). QED.

The same proof permits finitely many different topologically sweet
algebras B_i with specified complete embeddings of the same F. It gives
ccc of the product of their quotients in the F-extension. The proof
does not concern different correlated base generics: the common base
and its generic are identical in all coordinates.

**Corollary 2.** F forces that B/G_F has omega_1-approximation, including
on every positive quotient cone.

Apply Theorem 1 with n=2, then
[Unger, *Fragility and Indestructibility II*, Lemma 1.6](https://www.math.toronto.edu/sunger/Indestructible2.pdf),
with kappa=omega_1, inside the F-extension. That lemma requires only
the kappa-chain condition of the square. It has no closure hypothesis.
The square of a positive cone is a suborder of the full square, so the
same argument covers cones.

For clarity, omega_1-approximation for W subset W[H] means: if X is a
subset of an ordinal in W[H] and X intersect a belongs to W for every
W-countable set a of ordinals, then X belongs to W.

## 3. The actual two-Hechler mixed factor

In a ZFC ground M put

    B = RO(H_x^M * H_d^(M[x])),
    A = RO(H_d^M) <=_c B,
    F = <A,c>_complete,

where c is any actual relative Cohen generator over M[d]. The second
Hechler forcing is full, and A is the specified old-terminal copy
retaining d.

Ordinary Hechler forcing is classically sweet. Proposition 4.1.6(1)
of the same Roslanowski--Shelah paper preserves classical sweetness
when appending full Hechler forcing. Thus B is classically sweet and
in particular has a topologically sweet presentation. Alternatively,
the retained countable-Hechler audit supplies the latter directly.

**Corollary 3.** For this arbitrary relative F,

    F forces (B/G_F)^n ccc for every finite n >= 1,
    F forces B/G_F has omega_1-approximation.             (3)

These conclusions require no MA, CH, or bounding-number hypothesis.
They hold for every complete F<=B, not just factors of the displayed
relative Cohen form.

Thus a counterexample to Knaster in the prepared two-Hechler case must
already have ccc finite powers and approximation. Neither property
implies Knaster. The existing unprepared examples demonstrate why
this deduction alone cannot supply that implication.

## 4. Countable envelopes in the long pure-Hechler algebra

Now work in a ZFC ground V and let

    B_long = RO(P_omega1 * H_d^full),
    A_delta = RO(P_delta),
    T_delta = RO(P_delta * H_d^(V[G_(A_delta)]))

for countable delta, where P is the finite-support iteration of full
ordinary Hechler forcing. Retain the specified complete embeddings
T_delta<=B_long with the same terminal real d.

**Lemma 4.** Every countably completely generated F<=B_long is
contained completely in some T_delta with delta countable.

Proof. It is enough to capture countably many Boolean generators.
Each generator has a countable antichain representation by normalized
iteration conditions (p,s,f_dot), since B_long is ccc. For every f_dot
take countable antichains deciding its values. The p's and all the
conditions in these deciding antichains have finite support in
omega_1. The union of these supports over the countably many generators
and all their representations is countable. Choose countable delta
strictly above it.

Every displayed first condition then belongs to P_delta, and each
f_dot is equivalent to a P_delta-name: its deciding antichains lie
in that complete initial subforcing and remain maximal there. Hence
every normalized condition in the representations belongs to the
specified T_delta. Completeness of T_delta puts the represented
generators, and their complete generated subalgebra F, in T_delta.
Completeness of F<=T_delta follows from both inclusions in B_long
being complete. QED.

In particular, the old terminal A=RO(H_d^V) is completely generated
by the digit values of d. Adjoining the digit values of any real c
still gives countably many complete generators. Lemma 4 therefore
applies to F=<A,c> without any restriction on the reader for c.

The retained countable-Hechler audit proves topological sweetness of
T_delta for every countable delta, including limit delta. Theorem 1
and Corollary 2 consequently apply to T_delta/F. No Cohen-quotient
theorem is needed at this step.

## 5. Approximation for the whole long relative quotient

**Theorem 5.** Every countably completely generated F<=B_long forces
B_long/G_F to have omega_1-approximation, on every positive cone.

Proof. Capture F in T_delta as above. In V[G_F] use the exact
factorization

    B_long/G_F = (T_delta/G_F) * (B_long/G_(T_delta)).     (4)

The first factor has ccc square by Theorem 1. Therefore it has
approximation and, being ccc, countable covering.

For the second factor work first in M=V[G_(A_delta)]. The remaining
preterminal forcing R=P_omega1/G_(A_delta) is a finite-support
iteration of forced sigma-centered forcings. It is Knaster, so R^2
is ccc. The specified algebras over A_delta are

    T_delta/G_(A_delta) = RO(H^M),
    B_long/G_(A_delta) = RO(R * H^full).

The retained old-terminal finite-power theorem, with n=2, therefore
proves in V[G_(T_delta)] that

    (B_long/G_(T_delta))^2 is ccc.                       (5)

Unger gives approximation for this second factor.

Here is the composition check. Put U=V[G_F], W=V[G_(T_delta)],
and Z=V[G_(B_long)]. Suppose X subset mu in Z has all its U-countable
traces in U. Given a W-countable a subset mu, countable covering for
U subset W gives a U-countable b containing a. Then

    X intersect a = (X intersect b) intersect a

belongs to W. Approximation for W subset Z puts X in W; approximation
for U subset W puts X in U. This proves approximation for (4).
All forcings used are ccc and preserve omega_1. Localizing the final
generic to a positive quotient cone preserves the conclusion. QED.

This proof establishes approximation of the composite, not ccc of
its square. The product of two copies of (4) has different correlated
core generics and requires a separate argument. The unrestricted
long mixed finite-power question is not settled here.

## 6. Consequences for counterexamples and the repair

In either (3) or Theorem 5 let U be the factor extension and Q the
remaining quotient. The following consequences concern trees and
families in U, so they include objects new over the original ground.

1. Q adds no new full cofinal branch through an U-tree of height
   omega_1, even if its levels are uncountable. For a countable set
   of nodes, choose a branch node above all their heights. The trace
   of the downward-closed branch is the trace of that old node's
   predecessor chain, hence is in U. Approximation finishes.
2. There is no proper intermediate forcing extension between U and
   U[H] with the same reals as U. A new ordinal subset in such an
   intermediate model would have old countable traces, each coded
   by an old real, contradicting approximation.
3. In particular, no positive quotient cone contains a complete
   Suslin-tree algebra from U. Such a subalgebra would add a new
   cofinal branch and give a proper no-real intermediate extension.
4. A family q_alpha in Q with nodes t_alpha at unbounded heights in
   an U-Aronszajn tree cannot satisfy

       compatibility(q_alpha,q_beta) implies
       comparability(t_alpha,t_beta).

   Otherwise a positive Q-condition forces unboundedly many of the
   q_alpha into the generic filter. If no such condition existed,
   ccc would give one ground bound on all selected heights, contrary
   to positivity of q_alpha above that bound. The selected nodes
   form a cofinal chain, contradicting item 1.

These facts close the tree-branch route for the actual relative
problem. They do not rule out all branch-free failures of Knaster.
The separate weak-caliber obstruction still rules out the particular
finite-specialization example already studied in the project.

For the two-Hechler arena, every finite canonical tree of sweet
vertex algebras over specified complete edge algebras is sweet:
attach leaves and apply Theorem 4.1.5 at each attachment. Thus finite
amalgamation at that arena is available without first proving its
relative quotients Knaster. Extending this argument to the long
algebras requires the unresolved control of their remainders; local
sweet capture by itself does not supply it.

## 7. Correction to recent status, and limits

Section 6 of `ccc_approximation_and_prepared_cohen_quotients.md` and
its author check correctly explain why their *prepared-ground*
criterion cannot be applied in M[d], where b=omega_1. They then leave
actual relative approximation as a search target. That status is
superseded: Corollary 3 proves it directly, and Theorem 5 treats the
countably generated factors of the long arena.

Likewise, the preterminal-only branch exclusion in
`tree_counterexamples_caliber_and_preterminal_branches.md` remains a
valid statement, but it is not the strongest exclusion available for
the actual pure-Hechler quotients. The present argument excludes a
new branch in the entire final quotient extension.

The frozen files are left unchanged. Their general weak-caliber and
ccc approximation equivalence results are not retracted. The new
bounded-comparison argument also remains a conditional reduction;
its nonregular map does not acquire regularity from (3).

The remaining central targets are Knaster for arbitrary prepared
relative mixed factors, the required long mixed amalgamation and
iteration control, and the final homogeneity/category construction.
None is asserted proved in this note.

## 8. Checked local inputs

- `audit_countable_hechler_sweetness.md`:
  `3726C97C3E429373B8A77C080B677BF1DE1E270E114F6DE20AEABD1B3ECCD990`.
- `terminal_finite_power_proof.md`:
  `ABF9D4AD05379A3BDBF95D2639DAB625AAC5E739BCD74A007621604C6625A0FC`.
- `audit_terminal_finite_power_proof.md`:
  `C919008481FB84E0E993700194639D871880C34E8EB023EC5DF168B91AFA6257`.
- `bounded_full_parity_residual_finite_powers.md`:
  `D3E123942DF251451BECA6542CE9873C8BF05BDF2EE9E35FEA0DFEB5DEF5232A`.
- `audit_bounded_full_parity_residual_finite_powers.md`:
  `05A8A631A0F783DF7BE8BA37FA8F2E7D6898621AC3D6D6A2697E8AC64B4BBFB4`.
- `ccc_approximation_and_prepared_cohen_quotients.md`:
  `B694DAECDD7A24377DF4CA732DFC7C7FBE5D5ACBA4CA695ED350B0F030E14FD5`.
- `tree_counterexamples_caliber_and_preterminal_branches.md`:
  `2AF8BA9BAD3A80399C255755E5D568AAD6DCB863E55EEA7FB05DC400073C1298`.

The first three are retained independent session checks or their
checked source. This new synthesis has only the author's review;
it has not received an independent audit or formal verification.
