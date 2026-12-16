# Separating label names by a permutation

The following lemmas concern a **single** action on a forcing
in a choice ground. They are intended for the unresolved label
problem in [the mixed extension](mixed-specialization-dec14.md).
They do not justify treating the entire mixed iteration as an
independent product.

## 1. Permutation topology

Let $\rho$ be regular uncountable, let $G=\operatorname{Sym}(\rho)$
act by automorphisms on a poset $P$ of size at most $\rho$, and
use the usual recursive action on names. A support for a condition
or a name is a set whose pointwise stabilizer fixes that object.
For names we allow fixation up to forced equality. A small set
has size less than $\rho$. Suppose that

1. each condition has a small support,
2. $\dot X$ is invariant and there is a set of small-supported
   names forced to cover the members of $\dot X$.

In the second requirement it suffices that below any condition
forcing membership in $\dot X$, one may strengthen to force
equality to one of these names. Use the topology on $G$ whose
basic sets $[s]$ are extensions of a small partial bijection
$s$ between subsets of $\rho$.

Say that a name $\tau$ for a subset of $\dot X$ is wild below
$p$ if no extension of $p$ forces it equal to a name with a
small support.

**Proposition 1.** Suppose $p$ forces that $\tau$ is a subset
of $\dot X$ and $\tau$ is wild below $p$. Let $\sigma$ be a
second name forced below $q$ to be a subset of $\dot X$.
There is an intersection of at most $\rho$ dense open subsets
of $G$ such that for every $\pi$ in the intersection
$$
                  p,\pi q\Vdash\tau\ne\pi\sigma .
$$
The notation means that every common extension forces the
inequality. The permutations may be chosen to work for up to
$\rho$ such quadruples simultaneously, inside any prescribed
nonempty basic set. This conclusion does not require
$(\rho^{<\rho})=\rho$.

**Proof.** For each $r\in P$ prohibit $r\le p,\pi q$ with
$r\Vdash\tau=\pi\sigma$. We show that the permitted set
contains a dense open set. Start with $[s]$ and fix some
$\pi_0$ extending $s$. By adding the restriction of $\pi_0$
to a support of $q$ we may assume $\pi q=\pi_0 q$ on this
basic set. If $r$ fails to extend both conditions we are done.

It is impossible that $r\Vdash\tau=\pi\sigma$ for every
permutation in this basic set. In fact then, writing $s$ also
for the enlarged partial bijection, every $\gamma$ fixing
$\operatorname{ran}(s)$ pointwise and fixing a chosen small
support of $r$ pointwise satisfies
$$
             r\Vdash\gamma\tau=\gamma\pi_0\sigma=\tau .
$$
Mix the name $\tau$ on the cone below $r$ with the empty name
off that cone. Explicitly replace each pair $(\eta,u)$ in
$\tau$ by all pairs $(\eta,v)$ with $v\le u,r$. This name
equals $\tau$ below $r$ and is forced empty off the Boolean
value of $r$. The displayed invariance gives it a small
support up to forced equality. This contradicts wildness.

We can therefore take $\pi_1\in[s]$ and $v\le r$ forcing
$\tau\ne\pi_1\sigma$. Strengthen $v$ to exhibit a
small-supported name $\eta$ witnessing the difference and
to decide the two opposite membership bits. Enlarge $s$
along $\pi_1$ so its range includes supports of this $v$
and $\eta$. For any $\pi$ in the smaller basic set,
$\pi\pi_1^{-1}$ fixes $v$ and $\eta$. Applying this
permutation to the membership decision for $\pi_1\sigma$
shows that the same $v$ witnesses inequality with $\pi\sigma$.
The decision concerning $\tau$ was fixed throughout. This
proves the dense-open assertion.

There are at most $\rho$ conditions. To meet $\rho$ many
dense open requirements, successively extend the basic
partial bijection to lie inside them, interleaving the
requirements that each ordinal appear in both domain and
range. At each proper limit the union is small by regularity.
The final union is a permutation. The same calculation works
for $\rho$ many quadruples. $\square$

**Observation.** If supports are required to have size at
most countable, the argument applies with $\rho=\omega_1$
when the forcing has size at most $\omega_1$. In particular
it works for countable products in the sense of countable
supports on $\omega_1$ coordinates, with factors of size at
most $\omega_1$ under CH, when $\dot X$ is the real sort and
each real name locally has a small support. The latter
assertion requires a separate verification. For example it
follows from the countable chain condition and countable
supports for individual conditions, by using countable
antichains deciding bits.

## 2. Locally supported names

Take the case that $P$ is a symmetric product over $\rho$
with supports of size less than $\rho$. Let two names
$\sigma,\tau$ have disjoint small supports. If
$r\Vdash\sigma=\tau$, then $r$ forces their common value
to have an invariant name. Here is the argument, included
to allow for supports larger than countable.

Take $K$ containing both supports and the support of $r$,
of size below $\rho$. For $\pi$ carrying $K$ off itself,
below any common extension of $r,\pi r$ insert two further
copies of $r$. On the support of $\sigma$ use respectively
the original and the $\pi$-positions. On the other points
of $K$ use the same fresh positions for both copies.
These injections extend to permutations since all omitted
domains and ranges have size $\rho$. The copies are
compatible with each other and the given extension.
Since the two translated $\tau$-names agree, this forces
$\sigma=\pi\sigma$. By density it holds below $r,\pi r$.
For an arbitrary $\pi$ insert one further fresh copy of
$r$ and use this conclusion twice. Consequently the
translated names on the cones of the translated $r$'s
agree on every overlap. Take their union, each restricted
to its cone as in Proposition 1. It is invariant and
equals $\sigma$ below $r$.

Thus in a product, given at most $<\rho$ names on cones,
each forced there to have no invariant representative,
a single permutation separates them from their images,
provided each is either wild or has a fixed small support.
First prescribe the action carrying the union of the
explicit small supports off itself. Then apply Proposition 1
to wild names on either side, taking inverse images of
dense open sets under inversion as necessary. Equality
of two remaining small-supported names would yield an
invariant representative on some smaller cone.

## 3. Scope of the application

Over one fixed preceding full model, the terminal independent
column calculation is of this kind if the poset and the
support bound are matched. In particular one can contemplate
a regular cardinal $\rho$ sufficiently large compared with
the preceding row, using $\rho$ columns and treating every
support of size $<\rho$ as small. The upper bound on the
whole forcing size and the support assumption on the
membership witnesses must both be checked in that model.

In contrast, in a dependent iteration a higher closed
condition may assign an entire earlier name as a collapse
value. Even when its own domain is countable, that value
can depend on arbitrary earlier columns. The condition does
not then have the support required by Proposition 1 for
the joint action of the earlier rows. A permutation that
fixes its domain need not fix its assigned values. The
proof above cannot be applied directly to such an iteration.
