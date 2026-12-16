# Strong caliber separates the Cohen and Hechler preextension cases

2 November 2026. Author derivation and author check only. No independent
review or formal verification. This proves a limitation of the strong
caliber method. It does not refute Knaster for the mixed quotient, and
the full consistency repair remains open.

For one Hechler preextension, every mixed quotient over the specified
old terminal Hechler factor and a relative Cohen real is nowhere of
strong caliber, provided the original ground has b>omega_1. This holds
even under MA_(omega_1)(sigma-centered). The quotient before the extra
Cohen factor can nevertheless satisfy the retained forcing axiom,
precaliber omega_1, weak caliber, and ccc of every finite power.

Thus upgrading those properties to strong caliber cannot extend the
recent positive proof from countable Cohen preextensions to a Hechler
preextension. Some of the mixed quotients in this example are already
known to have precaliber, so the distinction is essential.

## 1. Strong caliber and two-step iterations

Write SC(P) for indexed caliber (omega_1,omega_1): each sequence of
omega_1 positive conditions has an uncountable subfamily with one
common positive lower bound. Repetitions are allowed. SC implies ccc
and passes to the Boolean completion and to positive cones.

**Lemma 1.** If SC(P) and P forces SC(Q), then SC(P*Q).

Take an indexed family (p_alpha,q_dot_alpha) of positive iteration
conditions. SC(P) gives an uncountable ground set I and p>0 below
every p_alpha for alpha in I. Below p, all the q_dot_alpha are positive.
Choose names q_dot and J_dot such that p forces J_dot to be an
uncountable subset of I and q_dot a positive lower bound for the
q_dot_alpha with alpha in J_dot.

Uncountably many alpha in I have some r_alpha<=p forcing alpha into
J_dot. Otherwise p would force J_dot to be contained in a ground
countable set. Apply SC(P) to these r_alpha. There are an uncountable
ground set K and one r>0 below every r_alpha for alpha in K. Then
(r,q_dot) is below all the original conditions indexed by K.

The second application of SC(P) matters: J_dot can be new, and its
uncountability alone does not give a ground uncountable subset under
one condition.

## 2. A factor law and its cone version

Let A be a complete subalgebra of a complete Boolean algebra B.
For ccc algebras,

    SC(B) iff SC(A) and A forces SC(B/G_A).                (1)

For the forward direction, SC passes to complete subalgebras by upper
projection. The quotient conclusion is the retained
[arbitrary-complete-quotient lemma](caliber_through_arbitrary_complete_quotients.md).
For completeness, its argument decides each quotient condition below
an A-condition a_alpha by an old representative b_alpha, applies SC(B)
to a_alpha meet b_alpha, and projects their common positive lower
bound to A. That one projection forces the whole selected uncountable
family and its common quotient bound to survive.

For the reverse direction use the usual forcing equivalence between
B and A*(B/G_A), then Lemma 1.

Say B is nowhere SC if no positive cone of B has SC.

**Corollary 2.** If SC(A) and B is nowhere SC, then A forces B/G_A
to be nowhere SC.

If not, decide below a positive a in A an old representative b such
that a forces [b]>0 and the cone below [b] to have SC. Refining b
within a proposed SC cone is legitimate because SC passes to cones.
We have a<=pi_A(b). Put b'=a meet b, so pi_A(b')=a.

The map x maps to x meet b', for x in A below a, embeds A below a
completely into B below b'. It is injective because every nonzero
x<=pi_A(b') meets b'. Its quotient is the stated cone below [b].
Both factors have SC, so (1) makes the positive cone B below b' have
SC, a contradiction.

This argument uses the specified embedding and the actual quotient.
It does not replace either by an abstract forcing with the same
generic extension.

## 3. Full Hechler forcing on every cone

In any ZFC model M, full ordinary Hechler forcing has SC exactly when
b^M>omega_1. If b^M=omega_1, it is nowhere SC.

When b>omega_1, thin an indexed family to one common finite stem.
Its bounds have an eventual upper bound g. Thin again to one cutoff
N and one finite restriction of the bounds below N. Enlarging g on
that finite set gives a pointwise bound for the whole uncountable
subfamily, hence a common Hechler condition.

For the converse, choose an increasing modulo finite, unbounded
sequence (f_alpha:alpha<omega_1). Every uncountable subsequence is
unbounded. Below any Hechler condition p=(s,f), take

    p_alpha=(s,max(f,f_alpha)).                           (2)

Suppose a positive Boolean value were below uncountably many of
these conditions, and refine it by an actual condition (t,g).
For n>=|t|, the inequality g(n)>=f_alpha(n) must hold for every
selected alpha. Otherwise extend t legally through n with value
g(n) at n. That extension is incompatible with p_alpha, contrary
to the claimed Boolean lower bound. Hence g eventually bounds
the unbounded subsequence, a contradiction.

This proves failure in every basic cone. A positive Boolean cone
contains a basic cone, so the completion is nowhere SC as well.
The argument is valid for separative Boolean order; it does not
mistake inessential bound values below the stem for tail constraints.

One full ordinary Hechler step forces b=omega_1. The external input
is Brendle--Judah--Shelah,
[Theorem 2.1 and the ordinary-Hechler discussion preceding it](https://arxiv.org/pdf/math/9211202v1).
For an old almost-disjoint family of size omega_1, their associated
family of functions cannot have an eventual upper bound: that bound
plus one would be eventually different from every member, contrary
to the theorem. This gives an unbounded family of size omega_1.

## 4. The two-Hechler algebra is nowhere SC

Let

    B=RO(H_a^W * H_d^(W[a])).

Here the second forcing is full Hechler forcing computed after a.
After the first step, b=omega_1. Section 3 says that every positive
cone of the second forcing fails SC.

It follows that B itself is nowhere SC. To check the cone issue,
suppose B below b had SC. Localize its first-factor embedding by
multiplication with b, using the projection pi_(H_a)(b). The forward
part of (1) would make the corresponding nonzero cone of the full
second Hechler forcing have SC. That contradicts Section 3.

This conclusion needs no assumption on b in the original ground.

## 5. Every mixed endpoint in this example

Now assume b^W>omega_1. Let

    A=RO(H_d^W) <=_c B

be the specified old terminal factor, keeping the same terminal real
d. Let c be any relative Cohen endpoint and set

    F=<A,c>_complete.

Thus F/A is Cohen forcing. Positive support intervals are allowed;
they also have a countable dense set.

Section 3 gives SC(A). Cohen forcing has a countable dense set, so
has SC in every model. Lemma 1 gives SC(F). Since B is nowhere SC,
Corollary 2 proves

    A forces B/G_A is nowhere SC;
    F forces B/G_F is nowhere SC.                         (3)

The second assertion quantifies over arbitrary actual relative Cohen
endpoints. It imposes no fresh-reader assumption. It is a failure of
SC, not a failure of precaliber or Knaster.

More generally, the same proof works for any ccc preforcing R such
that R forces b=omega_1, with B=RO(R*H_full), provided the original
ground has b>omega_1. Section 4 uses only the forced value of b and
the full second iterand; the old-terminal factor still has SC.

## 6. The stronger available hypotheses do not remove the obstruction

Suppose W satisfies MA_(omega_1)(sigma-centered), and retain the
two-Hechler example. In the A-extension put Q=B/G_A. Then Q has all
the following properties:

* coneFA_(omega_1)(Q), by the
  [old-Hechler forcing-axiom transfer](forcing_axiom_transfer_through_old_hechler.md),
  since H_a is sigma-centered;
* precaliber omega_1 and preservation of every old unbounded family
  of size omega_1, by the same theorem;
* indexed caliber (omega_1,omega), since the two-step Hechler algebra
  is sweet by the retained countable-stage sweetness theorem and this
  caliber passes through complete quotients;
* ccc of every finite power, by the
  [old-terminal finite-power theorem](terminal_finite_power_proof.md);
* omega_1-approximation, using ccc of the square and Lemma 1 of the
  [retained approximation argument](mixed_cohen_approximation_and_tree_obstruction.md);
* failure of SC on every positive cone, by (3).

Thus the forcing axiom and weak caliber do not jointly imply SC,
even with precaliber, ccc finite powers, and approximation. This example does not
settle whether they imply Knaster after removing an internal Cohen
factor. The original Q is already precaliber. These assertions about
Q are not automatically transferred to its further Cohen quotients.

There are also mixed endpoints in this example for which precaliber
is known after the Cohen factor is removed. Split(H_a) is
sigma-centered: fix the finite height and every leaf stem; any finite
family with those data has a common extension by taking the maximum
of the bounds at each leaf. There are countably many such data.
Consequently the ground axiom supplies coneFA_(omega_1)(Split(H_a)).

Let x be a binary code for the first Hechler real a, and let
c=tau_x(d) be the fresh-branch endpoint from the
[branching-evaluation theorem](branching_forcing_criterion_for_fresh_endpoints.md).
That theorem gives precaliber omega_1 for B/<A,c>. Equation (3)
simultaneously says this quotient is nowhere SC. Hence the failure
proved here cannot be interpreted as a counterexample to Knaster.

## 7. The wide Cohen positive case also distinguishes the properties

Assume the same ground axiom and let I be uncountable. Put

    B_I=RO(C_I*H_full).

C_I is nowhere SC. Below any finite condition, the singleton
assignments on uncountably many unused coordinates have no common
positive Boolean bound on an uncountable subfamily. Any proposed
bound contains a finite condition, which can be extended to negate
one unused assignment. Localizing this complete first factor shows
that B_I is nowhere SC too.

Every countably completely generated complete F<=B_I is captured
in some B_J with J countable. Under the ground axiom, B_J has SC,
as proved in the
[Cohen-preextension theorem](all_mixed_cohen_preextensions_under_sigma_centered_ma.md).
Hence F has SC. Corollary 2 and that theorem together give

    F forces B_I/G_F has precaliber omega_1
        and is nowhere SC.                               (4)

This applies in particular to the arbitrary mixed Cohen factors of
that theorem. The uncountable case was proved by composing a strong
small-core quotient with a precaliber tail. It cannot be strengthened
to say that the whole quotient has SC.

## 8. What this changes in the repair strategy

The countable Cohen-preextension argument used SC for its entire
capturing core. For a full Hechler preextension, both the whole
two-step algebra and every mixed quotient in (3) fail SC on all
positive cones. The same proof cannot be transferred by upgrading
the restricted forcing axiom and weak caliber to SC.

The remaining local task is still a Knaster or precaliber argument
for arbitrary endpoints, or an actual bad endpoint. The present
theorem rules out a stronger sufficient condition; it does not
decide that task or repair the final regularity construction.
