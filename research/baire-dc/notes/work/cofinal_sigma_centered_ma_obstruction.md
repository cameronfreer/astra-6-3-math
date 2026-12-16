# Cofinal restoration of the forcing axiom obstructs the repair over L

2 November 2026. Author derivation and author check only. No independent
review or formal verification. The actual mixed Knaster question and the
repair of Shelah's consistency result remain open. Earlier notes are
unchanged.

The positive theorem for arbitrary mixed endpoints after a Cohen
preextension assumes MA_(omega_1)(sigma-centered). One proposed way to
use it throughout the repair is to restore that axiom repeatedly. For a
finite-support ccc iteration of cofinality greater than omega_1, cofinal
restoration makes the axiom hold in the final extension. Over L, this
prevents even projective Baire regularity in that extension. A same-real
inner model satisfying the intended all-sets Baire property is therefore
impossible by this route.

The obstruction concerns cofinal restoration of this full class axiom.
It does not concern the more restricted forcing axioms for fixed
quotient posets used in the existing preparation.

## 1. A small-poset reduction

Work in ZFC. Write FA for MA_(omega_1)(sigma-centered), meaning that
every family of at most omega_1 dense subsets of a sigma-centered poset
has a directed set meeting them.

Suppose P is sigma-centered, P is the union of centered sets C_n, and
(D_i:i<omega_1) are dense subsets of P. There is a subposet P_0 of size
at most omega_1 such that each D_i intersect P_0 is dense in P_0 and
each C_n intersect P_0 is centered in P_0 itself.

Start with any condition. At each of countably many rounds add a chosen
D_i-extension of each condition already present, for every i. Also add
a chosen common lower bound for every finite subset of each C_n already
present. Each round adds at most omega_1 conditions. The union P_0 has
the required properties, since every finite family occurs at one round.

There is no assertion that P_0 is a regular suborder of P. That is
unnecessary: a directed set in P_0 is directed in P, and its upward
closure in P is a filter meeting the original dense sets.

Enumerate P_0 by an ordinal mu<=omega_1. Its order, its centered cover,
and the sequence (D_i intersect P_0) can all be encoded by a subset of
omega_1, using a fixed coding of finite products of omega_1. In a model
containing this code and the same omega_1, density and centeredness are
absolute. Their witnesses belong to the fixed ordinal domain mu.
The original conditions of P may have arbitrary rank. Only this
ordinal presentation needs to belong to the smaller model.

## 2. Cofinal restoration implies the final axiom

Let (P_alpha,Q_alpha:alpha<delta) be a finite-support iteration of ccc
posets, with cf(delta)>omega_1. Let G be P_delta-generic, and suppose

    V[G_alpha] satisfies FA

for unboundedly many alpha<delta. Then V[G] satisfies FA.

To prove this, take any instance of FA in V[G]. Apply Section 1 and
let z subset omega_1 encode the resulting small instance. A nice
P_delta-name for z uses at most omega_1 countable antichains. The union
of the finite supports of all conditions in these antichains has size
at most omega_1, hence is bounded in delta. Thus z belongs to some
V[G_beta]. Choose alpha>=beta for which V[G_alpha] satisfies FA.

The ordinal presentation is still sigma-centered there, and its dense
sets are still dense. Applying FA in V[G_alpha] gives the required
directed set. It remains directed in V[G] and, after transporting it
through the enumeration of P_0, solves the original instance.

This proof does not require the intervening iterands to preserve FA.
It requires ccc, finite support, cf(delta)>omega_1, and cofinally many
full initial extensions satisfying FA. It makes no claim when
cf(delta)<=omega_1, or when only selected submodels satisfy the axiom.

## 3. The exact external obstruction

The external input is Ihoda--Shelah,
[Martin's axioms, measurability and equiconsistency results](https://shelah.logic.at/files/95389/319.pdf),
Theorem 3.17 and Fact 3.14, printed pages 87--88. Their argument yields

    FA + omega_1^(L[r])=omega_1
        implies a Sigma^1_3(r) set without BP.              (1)

The fixed-cardinal formulation in (1) is an author audit of their
argument, not its printed statement. In Claim 3.19, X is the set of
reals of L[r], which has size omega_1 under the displayed equality.
The forcing application has one dense requirement for each x in X
and countably many additional requirements for a given function.
The remaining Borel-coding step needs each subset of X to be relatively
Borel. Section 4 supplies that from FA, again with at most omega_1
dense sets. Thus the proof needs no forcing axiom for larger families.

This use is separate from their Theorem 3.1 about full MA and Mahlo
consistency strength. In particular, (1) is not inferred by silently
identifying MA_(omega_1) with full MA at an arbitrary continuum.

## 4. The Borel-coding step at omega_1

Here is a direct check of the auxiliary fact used above. Assume FA,
let X subset 2^omega have size at most omega_1, and fix Y subset X.
There is a G_delta set U with U intersect X=Y.

A condition specifies finitely supported sequences (U_n,F_n), where
each U_n is a finite union of basic clopen sets, each F_n is a finite
subset of X minus Y, and U_n intersect F_n is empty. Unspecified
coordinates are empty. A stronger condition enlarges U_n and F_n
while retaining this disjointness.

There are only countably many finite sequences (U_n). Conditions with
the same such sequence form a centered set: union their finite
forbidden sets. The forcing is therefore sigma-centered.

For every y in Y and n<omega, require y to belong to U_n. This is
dense because a sufficiently small basic neighborhood of y avoids the
finite F_n. For each x in X minus Y, require x to belong to some F_n.
This is dense by using a fresh coordinate. These are at most omega_1
dense requirements. A directed set meeting them gives open sets V_n
by taking the union of the U_n coordinates along that directed set.
Directedness ensures that every point committed to F_n stays outside
V_n. Consequently

    X intersect intersection_(n<omega) V_n = Y.

In particular any countable partition of X has a Borel partition of
the ambient space with the same traces, after successively removing
the earlier pieces and assigning the remainder. This supplies a Borel
equivalence relation realizing any prescribed countable partition of
X. No assumption on the size of the entire continuum was used.

## 5. Why passing to the intended inner model cannot avoid this

Let W satisfy ZFC, and let N be a transitive inner model of ZF+DC with
the same reals as W. If N satisfies that every set of reals has BP,
then every projective set in W has BP in W.

Indeed, projective formulas with real parameters quantify only over
integers and reals. Their interpretations agree in N and W. The set
they define exists in N by Separation. Its Baire-property witness in
N consists of an open set and a countable sequence of closed nowhere
dense sets covering the symmetric difference. These have a real code.
The code and all its real interpretations are the same in W, so it
is also a witness there. DC supplies the usual coded form of a meager
cover in N.

This applies to the intended HOD formed with all omega_1-sequences of
ordinals as parameters. The retained
[inner-model reduction](good_cohen_definability_reduction.md)
shows that this model has the ambient reals, the same omega_1, and
DC_(omega_1). Therefore a projective counterexample in the ambient
model cannot be hidden by passing to this inner model.

## 6. Consequence for the proposed iteration

Suppose the ground V has a real r with

    omega_1^(L[r])=omega_1^V.

This includes V=L, with no real parameter needed. Any ccc extension
preserves this equality: it preserves omega_1, and L[r] has the same
ordinals and the same constructible hierarchy as before.

If a finite-support ccc repair of cofinality greater than omega_1
restores FA at unboundedly many full stages, Section 2 makes FA true
at the end. Equation (1) then gives a projective non-BP set there.
Section 5 excludes the intended same-real inner model with all sets
of reals having BP.

Thus cofinal restoration cannot supply a ccc repair over L. This is
an obstruction to a proposed construction from the original ground
strength, not a refutation of Shelah's target consistency statement.
It also does not exclude a bounded use of FA followed by forcing
that destroys it, or a different iteration outside Section 2's
hypotheses. Such alternatives still need their own quotient and
regularity arguments.

## 7. Effect on the mixed-factor strategy

The
[positive arbitrary-endpoint theorem for Cohen preextensions](all_mixed_cohen_preextensions_under_sigma_centered_ma.md)
remains valid with its stated stronger ground hypothesis. The present
obstruction explains why repeatedly reinstating that hypothesis is
not enough to repair the global construction over L.

The actual prepared quotient posets and their restricted forcing
axioms remain the relevant local question. The current Luzin
preparation has b=omega_1, so it already prevents a direct application
of FA. The new obstruction also rules out one proposed replacement
for that preparation. It supplies neither a bad mixed endpoint nor
the missing Knaster theorem for all actual endpoints.

The
[one-step non-recovery theorem](one_step_nonrecovery_by_cohen_absorption.md)
still restricts possible bad endpoints: they cannot recover a new
preterminal set. That restriction does not imply joint independence
or Knaster for their quotients.
