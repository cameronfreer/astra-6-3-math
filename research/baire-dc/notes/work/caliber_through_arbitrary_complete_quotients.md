# Caliber through arbitrary complete quotients

2 November 2026. Author derivation and author check only. No independent
review or formal verification. This strengthens a retained quotient
observation but does not prove the mixed Cohen-factor Knaster property.

## 1. The quotient lemma

Work in ZFC. Let mu be either omega or omega_1. Say that a poset has
indexed caliber (omega_1,mu) if every family (p_alpha:alpha<omega_1)
of positive conditions has a set J of indices of size mu and one
positive condition below every p_alpha with alpha in J. Repetitions
are allowed. This is a common lower bound, not finite compatibility.

**Lemma.** Suppose B is a complete Boolean algebra with indexed caliber
(omega_1,mu), and A is any complete subalgebra of B. Then A forces that
the completion of B/G_A has indexed caliber (omega_1,mu).

Both algebras are ccc, so their forcing preserves omega_1. Write pi_A
for the least A-element above a B-element. An old positive b survives
in B/G_A exactly when pi_A(b) belongs to G_A. Surviving old B-elements
are dense in the quotient completion.

Let a_0>0 force that (q_dot_alpha:alpha<omega_1) is a family of positive
elements of the quotient completion. For every alpha, use that density
and decide a ground representative to choose a_alpha in A and b_alpha
in B such that

    0 < a_alpha <= a_0,
    a_alpha forces b_alpha survives and [b_alpha] <= q_dot_alpha.

Survival gives a_alpha <= pi_A(b_alpha). Consequently

    c_alpha = a_alpha meet b_alpha > 0,
    pi_A(c_alpha) = a_alpha meet pi_A(b_alpha) = a_alpha.

Apply caliber in B to (c_alpha:alpha<omega_1). Obtain J in the ground
model of size mu and 0<b_*<=c_alpha for all alpha in J. Put
a_*=pi_A(b_*). Then 0<a_*<=a_alpha<=a_0 for all alpha in J. The single
condition a_* forces that b_* survives and that

    [b_*] <= [b_alpha] <= q_dot_alpha   for every alpha in J.

J still has size mu in the A-extension. Thus a_* forces the required
common bound. The argument works below every a_0, which proves the
lemma. In particular, no countable density assumption on A is needed.

This proof does not transfer to Knaster: pairwise bounds would have
different A-projections, with no single projection ensuring that all
of them survive in one quotient extension.

## 2. Consequences for the retained sweet quotients

[The finite Cohen-family note](finite_cohen_families_and_uncountable_factor_obstruction.md),
Section 2, proves that a topologically sweet presentation gives indexed
caliber (omega_1,omega), including in its Boolean completion. Hence
every complete quotient of such a completion has this caliber in the
factor extension. This strengthens that note's conclusion that these
quotients add no C_{omega_1}-generic.

More explicitly, in the factor extension every uncountable subset of
omega_1 added by the quotient contains an infinite subset from the
factor extension. Choose uncountably many distinct possible members
and conditions forcing their membership, then apply the quotient's
caliber. A C_{omega_1}-generic subset cannot have this property, since
each infinite old set has a dense requirement excluding one of its
members.

For example, this applies to B=RO(C*H_full), and to every specified
complete F<=B, including F=<H_old,c> whenever that is the actual
relative Cohen factor under study. It imposes a necessary condition
on a counterexample in this local presentation. It does not assert
that arbitrary wide ambient algebras have a sweet presentation, or
that a fixed old poset retains this caliber in every later ccc model.

With mu=omega_1 the lemma also removes the countable-density restriction
in Section 7 of
[the caliber-tail obstruction](caliber_tails_preserve_luzin_obstruction.md).
The stronger common-uncountable-bound property used there remains
distinct from the caliber (omega_1,omega) furnished by sweetness.

## 3. Why this does not settle Knaster

If a normal Suslin tree T exists, its tree forcing has indexed caliber
(omega_1,omega), but is not Knaster.

First, its forcing adds no countable sequences of ordinals. For each
of countably many coordinates of a name, choose a maximal antichain
deciding that coordinate. These antichains are countable. A node above
a common bound on their heights extends a member of every antichain
and decides the whole sequence. Such nodes are dense by normality.

More generally, any ccc complete Boolean algebra adding no countable
sequences of ordinals has indexed caliber (omega_1,omega). Given an
indexed positive family (b_alpha), let

    v_xi = join {b_alpha:xi<=alpha<omega_1}.

The decreasing positive tail joins stabilize at a positive v. Indeed,
uncountably many strict drops would give an uncountable antichain of
positive differences. Below v, the generic contains b_alpha for
unboundedly many alpha. Take the name for the first omega such indices.
Some condition 0<b<=v decides this sequence as a ground sequence of
distinct indices. It is below each of the corresponding b_alpha.

Apply this observation to RO(T). On the other hand, compatible nodes
of a tree are comparable. An uncountable linked subset of T would be
an uncountable chain, contrary to T being Suslin. This is a conditional
counterexample to the abstract implication from this caliber to
Knaster, not a counterexample inside the mixed Hechler construction.

The finite specialization forcing P(T) from
[the local preservation counterexample](local_sweet_preservation_counterexample.md)
fails caliber (omega_1,omega). Consider the singleton conditions
{(t,0)} for distinct t in T. If a positive Boolean value bounded
infinitely many of them, refine it by a finite specializing condition p.
Choose one of those t outside dom(p), and a nonzero color absent from
the finite range of p. Extending p with that color at t is valid and
contradicts the claimed bound. Thus that particular specialization
example cannot itself be a complete quotient of a sweet completion.

## 4. Author check and scope

The proof handles new quotient families by deciding old dense
representatives separately; it does not assume the entire family is
old. Meeting each representative with its deciding A-condition is
essential. The positive projection of the one resulting common bound
forces all required decisions at once. No reflection of an uncountable
linked family through arbitrary ccc forcing is used.

The tree example supplies only a limit on the abstract implication.
It does not satisfy every additional preservation property known for
the actual mixed quotient. The specialization exclusion removes one
candidate pattern, not all patterns of non-Knaster behavior.

The arbitrary relative Cohen endpoint problem remains open here. This
lemma supplies no auxiliary Cohen-generic evaluations and no missing
uncountable linked family.

Frozen local inputs checked by SHA-256:

    finite_cohen_families_and_uncountable_factor_obstruction.md
    46CBD34FEB9C0759ED4032E071D1BF81B78A18BF41F253FAD9B474E4B44B49BA
    caliber_tails_preserve_luzin_obstruction.md
    74A7E45631F45CC26C0F7BEFB1A8B93DE4F0AF498A77F056438B178BAFF8DCD2
    local_sweet_preservation_counterexample.md
    96E52DC07397D39470F392CE41CA43E75AED0BB9A55870F0B79191D785A04B1E
