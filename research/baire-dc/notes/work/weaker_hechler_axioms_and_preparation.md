# Weaker Hechler forcing axioms and a preparation preserving a tower

2 November 2026. Author derivation and author check only. No independent
review or formal verification. The arbitrary mixed Cohen-factor problem
and the full repair of Shelah's result remain open.

The hypothesis b>omega_1 together with FA_C from the preceding mixed
quotient theorem is strictly weaker, in consistency, than the full
sigma-centered axiom at omega_1. It can hold with p=t=omega_1, including
at cofinally many full stages of one finite-support ccc iteration.

It also supplies the forcing axioms for finite-support powers of full
ordinary Hechler forcing and for their finite splitting systems. Thus
the retained fresh-branch mixed quotient theorem applies to these
preforcings in a preparation which keeps p small. The arbitrary-endpoint
theorem is still missing for these preforcings.

Write FA_C=MA_(omega_1)(Fn(omega_1,2,<omega)). Write coneFA(P) for the
forcing axiom for at most omega_1 dense open subsets of every cone of P.
All models satisfy ZFC. Stronger conditions are smaller.

## 1. A countable collection of Hechler conditions for selected antichains

Use ordinary Hechler forcing H with unrestricted stems (s,f). For a
function g in omega^omega let G_g be the countable set of functions

    g_t(n)=max(g(n),t(n)) if n<|t|, and g_t(n)=g(n) otherwise,
    where t ranges over omega^{<omega}.

Put H_g={(s,h):s in omega^{<omega}, h in G_g}, with the inherited order.
G_g is closed under finite maxima and is pointwise cofinal among
functions f with f<=*g. The poset H_g is countable and atomless.

Suppose b>omega_1 and (A_xi:xi<omega_1) are maximal antichains in H.
Include the bound of a prescribed initial condition p. All the bounds
in these antichains and in p form a family of size at most omega_1,
since H is ccc. Choose g eventually above all of them.

For each xi the downward closure of A_xi meets H_g densely. Indeed,
given q in H_g, maximality supplies a in A_xi compatible with q in H.
Their stems are comparable, and the longer stem respects the other
condition's bound at the necessary new positions. Choose h in G_g
pointwise above both bounds. Pairing that longer stem with h gives a
common extension in H_g below q and a.

There is also p' in H_g below p, by keeping p's stem and increasing
its bound to a member of G_g. Restricting to H_g below p' gives the
same density conclusion. No claim that H_g is a regular suborder of
the whole H is used or needed. Only the selected antichains are handled.

## 2. Exact axioms for H and its splitting systems

**Theorem 1.** The following are equivalent:

    (a) b>omega_1 and cov(M)>omega_1;
    (b) coneFA(H);
    (c) coneFA(Split(H)).

Split(P) has conditions u:2^n -> P. A stronger condition can have larger
height, and each new leaf extends its ancestor's condition. This is
the exact definition in
[the retained branching theorem](branching_forcing_criterion_for_fresh_endpoints.md).

For (a) implies (b), refine each of the given dense sets by a countable
maximal antichain and apply Section 1. The resulting dense requirements
on the countable cone of H_g have a common filter because
cov(M)>omega_1 is the forcing axiom at omega_1 for countable forcings.
Its upward closure in H solves the original requirements.

The proof of (a) implies (c) is the same with finitely many leaf bounds.
Split(H) is sigma-centered: fix the height and all leaf stems, then
take pointwise maxima of the bounds at corresponding leaves. Its
maximal antichains are countable. Bound all their leaf functions,
together with the starting condition's leaf functions, by one g
eventually. The countable poset Split(H_g) meets the downward closure
of every selected antichain densely.

To check this density, let u in Split(H_g) be compatible in Split(H)
with an antichain member v. Raise both heights by repetition to their
maximum. At each resulting leaf, compatibility gives comparable stems
with the required finite inequalities. Use the longer stem and increase
both bounds to a member of G_g. These finitely many common extensions
form a condition in Split(H_g) below u and v. A starting cone is handled
by the same finite increase of its bounds. Apply the countable forcing
axiom as before.

For (c) implies (b), evaluation on one fixed branch is a projection
from Split(H) onto H. Pull back the prescribed dense sets and work
below the height-zero condition carrying the desired H-condition.
The projected filter solves the instance in H.

For (b) implies (a), given an omega_1-family of functions, use the
dense requirements that the Hechler bound be pointwise above each
function, together with arbitrarily long stems. The union of stems
of a filter meeting them is a total real eventually above every
function. Thus b>omega_1. The parity map (s,f) -> s mod 2 is a
projection onto Cohen forcing: extend the stem with any prescribed
finite parity pattern, choosing entries above the old bound. Pulling
back Cohen dense requirements gives cov(M)>omega_1. This proves all
three equivalences.

The equivalence also says coneFA(Split(H)) is exactly add(M)>omega_1,
using add(M)=min(b,cov(M)). It does not imply p>omega_1.

## 3. Powers of H

All powers in this section use finite support.

**Theorem 2.** Let K be a nonempty ground set.

- If K is countable, coneFA(H^K) and coneFA(Split(H^K)) are each
  equivalent to b,cov(M)>omega_1.
- If K is uncountable, they are each equivalent to b>omega_1 and FA_C.

Here is the sufficiency proof, including the case of arbitrarily large K.
The powers H^K and Split(H)^K are ccc, by the finite-support Delta-system
argument and sigma-centeredness of their individual factors. Choose
countable maximal antichains refining the given omega_1 dense sets.
All their supports, together with the initial condition, use a set
L subset K of size at most omega_1. Restriction to L retains maximality
of these antichains. Their component bounds form a family of size at
most omega_1, so choose one g eventually above all of them.

For H^K use the poset H_g^L. For Split(H)^K use Split(H_g)^L. The
coordinatewise argument of Sections 1 and 2 shows that each selected
antichain's downward closure meets this smaller poset densely, also
below a refinement of the prescribed starting condition. This uses
only finitely many coordinates in each compatibility calculation.

Each individual factor of the smaller product is countable atomless
forcing, hence equivalent to Cohen forcing. When L is countable the
finite-support product is itself countable. When |L|<=omega_1 it is
equivalent to Cohen forcing on at most omega_1 coordinates. Apply the
corresponding forcing axiom. Taking upward closure in the original
poset yields the required filter.

The retained equivalence

    Split(H^K) equivalent to Split(H)^K

identifies the splitting-system formulation with this argument. It
preserves cones and forcing axioms.

For necessity, one coordinate gives H and its parity factor, so the
two inequalities in Theorem 1 follow. If K is uncountable, coordinate
parities give a projection from H^K onto C_(K times omega), and hence
onto C_(omega_1). Thus its forcing axiom implies FA_C. Fixed-branch
evaluation gives the same conclusion from Split(H^K). This proves
Theorem 2.

## 4. Cohen factors at limits of finite-support iterations

The next lemma explains how FA_C can reappear at a limit even when
successor forcings destroy it.

**Lemma 3.** Suppose (P_beta,Q_dot_beta:beta<delta) is a finite-support
iteration and, in every P_beta-extension, Q_dot_beta has a specified
complete Cohen factor. For every alpha<=beta<=delta there is a complete
embedding

    P_alpha times C_([alpha,beta) times omega) <=_c P_beta,       (5)

retaining P_alpha and using the specified later Cohen reals. The
embeddings are coherent as beta increases.

At a successor beta+1, Q_dot_beta factors as Cohen forcing followed
by its quotient. Therefore P_beta times C is a complete subforcing
of P_(beta+1). Composing with the already constructed product embedding
proves (5) at that successor, for every alpha<=beta.

Here is an explicit limit check. Induct simultaneously for all alpha.
Let beta be a limit and let A be a maximal antichain of
E_beta=P_alpha times C_([alpha,beta) times omega). Given p in P_beta,
choose gamma with alpha<=gamma<beta and p in P_gamma. Restrictions of
members of A to E_gamma form a predense family in E_gamma. Its complete
embedding into P_gamma therefore gives a=(r,s) in A such that p is
compatible with (r,s restricted to coordinates below gamma). Choose
a common extension p' in P_gamma.

The finite support of s is bounded by some eta<beta with eta>=gamma.
The inductive embedding

    P_gamma times C_([gamma,eta) times omega) <=_c P_eta

makes p' together with the remaining part of s a positive condition
below both p and a. Thus A remains predense in P_beta. Incompatibility
and the order are already preserved at stages containing the finite
supports. This proves completeness at the limit. This argument uses
the fresh Cohen factor over the entire preceding P_beta-extension,
not just pairwise genericity of the coordinate reals.

**Corollary 4.** If the iteration is ccc and cf(delta)>omega_1, its
final extension satisfies FA_C.

A nice name for an omega_1-family of countable maximal antichains of
C_(omega_1) uses at most omega_1 many conditions with finite supports.
These supports are bounded below some alpha<delta. The whole family
therefore belongs to V[G_alpha]. Choose omega_1 later stages below
delta. By Lemma 3 their specified Cohen coordinates supply a
C_(omega_1)-generic filter over V[G_alpha] in a later extension. That
filter meets the named family and remains a witness in the final model.

Maximality of an antichain of the fixed C_(omega_1) is absolute here:
the finite conditions and their compatibility relation do not change.
Refining dense sets by maximal antichains proves the stated axiom.

The same proof permits stages with no specified Cohen factor. Use the
trivial factor at those stages and keep only the designated Cohen
coordinates in (5). Thus Corollary 4 also holds when Cohen-factor
stages are merely cofinal and other iterands are arbitrary ccc forcings.
There are still omega_1 designated stages after every bounded prefix.
In particular, cofinally many full ordinary Hechler steps suffice.
This gives FA_C at the end of such a ccc construction without requiring
FA_C to survive any individual Hechler successor.

## 5. A preparation with p small

For this preparation alone use the increasing-Hechler forcing D from
Definition 5.6 of Fischer and Schilhan,
[Definable towers and coherent systems](https://www.logic.univie.ac.at/~vfischer/towers_and_splitting.pdf).
Their Theorem 5.12 proves preservation of every maximal tower, and
Lemma 5.14 supplies preservation at finite-support limits. The proof
of their Theorem 6.4 explicitly applies these results to long iterations
of D. These are the external preservation inputs used here.

D adds a dominating real and has the required full-support Cohen
factor. Its parity projection has the same lifting proof as for H:
extend an increasing stem with the prescribed parities, choosing
successive entries above the finitely many relevant bounds and above
the previous entry. We do not need to identify D with the ordinary H
used in Sections 1 to 3 or in the old/full terminal quotient theorems.

Start in L and fix a maximal tower T of length omega_1, available by CH.
Let lambda=omega_2 and perform a finite-support iteration of full D of
length lambda. In its final model W,

    p=t=omega_1 < b=cov(M)=add(M)=c=omega_2,
    FA_C holds.                                                (6)

The tower survives by the cited one-step and limit preservation results,
so t=omega_1 and p=omega_1. The inequality p<=t and the usual countable
pseudointersection construction suffice; no use of the theorem p=t
is needed for this calculation.

Every omega_1-family of functions is captured in an earlier full stage,
by countable names and cf(lambda)>omega_1. A later D-real dominates
all those functions. Hence b>=omega_2. Corollary 4 gives FA_C, so
cov(M)>omega_1. Under the initial GCH, the iteration has a dense
presentation of size omega_2 and at most (omega_2)^omega=omega_2 nice
real names. It adds omega_2 distinct reals, so c=omega_2. This gives
the other equalities in (6).

For cofinally many full stages with this same weak hypothesis, take
instead an iteration of ordinal length lambda times lambda. Each
stage delta_xi=lambda times (xi+1), for xi<lambda, has cofinality
lambda and satisfies the same calculation. These stages are cofinal
in the full iteration. Its size remains lambda and the original tower
remains maximal at every stage, including the final one.

In particular none of those models satisfies MA_(omega_1)(sigma-centered).
The sigma-centered forcing of finite initial pieces of a proposed
pseudointersection, with finitely many tower constraints, has omega_1
dense requirements which would produce a pseudointersection to T.
Maximality of T prevents such a filter. Thus (4) of the preceding note
is genuinely consistent with failure of that stronger axiom.

This distinguishes the weaker preparation from the strategy excluded by
[cofinal restoration of the sigma-centered axiom](cofinal_sigma_centered_ma_obstruction.md).
It does not by itself give projective regularity or an all-BP inner model.

## 6. What this supplies for the mixed-factor repair

Apply the preceding note's
[arbitrary Cohen-preextension theorem](cohen_preserves_bounding_above_meager_additivity.md)
inside W from (6). For every I and every countably completely generated
complete factor F of RO(C_I*H_full), F forces the quotient to have
precaliber omega_1. This includes every specified relative Cohen
endpoint over H^W. The new preparation supplies its hypothesis without
p>omega_1.

The preparation is placed before these specified terminal algebras are
formed. This is not a claim that subsequent forcing can repair a bad
quotient over an already fixed endpoint.

Theorems 1 and 2 also give coneFA(Split(H^K)) for every K in W.
Consequently the retained
[branching theorem](branching_forcing_criterion_for_fresh_endpoints.md)
applies to R=H^K and every fresh-branch endpoint c=tau_x(d), where x is
an R-name forced new over W and d is the full ordinary terminal Hechler
real. Its specified factor F=<H^W,c> forces RO(R*H_full)/F to have
precaliber omega_1. This covers R=H as a special case.

Moreover coneFA(R) transfers to the old-terminal quotient by the
[retained forcing-axiom transfer theorem](forcing_axiom_transfer_through_old_hechler.md).
Thus the positive old-terminal and fresh-branch conclusions coexist in
the weaker preparation, including for arbitrarily large powers H^K.

These conclusions do not extend the fresh-reader theorem to an arbitrary
endpoint name. The parameter base in the original wide construction
also contains quotient vertices that need not be powers of H. Neither
their required axioms nor their arbitrary mixed quotients follow from
the present results. The global construction still needs that local
closure argument, its iteration and limit control, and the category
coverage required by the inner-model reduction.

The next unresolved issue is therefore narrower than whether a full
sigma-centered axiom can be maintained: it is whether the weaker
preparation supports a uniform compatibility proof for arbitrary
mixed endpoints in the non-Cohen preextensions actually required.
