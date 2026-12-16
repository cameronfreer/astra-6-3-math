# Frostman measures for selected Hechler antichains

6 November 2026. Author derivation, with an author check to follow.
This supplies a random evaluation of a selected Hechler diagram.
It does not make that evaluation generic for all ground Hechler
antichains.

Use ordinary Hechler conditions p=(s,f) with unrestricted finite
stems. Write

    Body(p)={x in omega^omega:s subset x and
                         x(n)>=f(n) for n>=|s|}.

These are closed sets. Membership in all such bodies defines a
filter on the ground Hechler poset. A maximal antichain is met when
the real belongs to the body of one of its members.

The Baire metric is rho(x,y)=2^(-first difference). Thus [v] has
diameter 2^(-|v|).

## 1. A finite allocation lemma

**Lemma 1.** Fix p=(s,f), a dense open subset D of H below p, a
positive rational C, and a rational mass m with

    0<m<C*2^(-|s|).

There are finitely many conditions p_i=(t_i,f_i) in D, with their
stems pairwise incomparable, and positive rational masses m_i
summing to m, such that for every v extending s,

    sum{m_i:v subset t_i}<C*2^(-|v|).                  (1)

The left side is zero when no selected stem extends v.

To prove this, let T consist of stems of conditions in D below p,
and assign each node v extending s the capacity

    a(v)=C*2^(-|v|).

For a finite set of terminals from T, the maximum mass that can
flow from v to those terminals, without exceeding any node's
capacity, is given by the finite-tree recursion: a terminal has
capacity a(v), and a nonterminal has capacity the minimum of a(v)
and the sum of its children's capacities. Comparable terminals
may be replaced by the shorter one.

Let c(v) be the supremum of these finite-terminal flow values
over all finite subsets of T extending v. If v is in T then
c(v)=a(v). Otherwise finite approximation to a sum gives

    c(v)=min(a(v),sum_k c(v concatenated with k)).      (2)

Suppose c(s)<a(s). Starting strictly below s, stop at the first
node v on each branch for which c(v)=a(v). Let F be the set of
these first stopped nodes. Every terminal t in T extends a node
in F. At every unstopped node, (2) says that its capacity value
equals the sum of its children's values. Therefore

    sum_{v in F} a(v)<=c(s)<infinity.                 (3)

This inequality follows first for any finite stopped antichain,
by expanding the recursion, and then for the countable union.
In particular F contains only finitely many nodes of each length.

Choose a bound h>=f with

    h(n)>v(n) whenever v in F and |v|=n+1.

All nodes in F properly extend s, so these inequalities concern
coordinates at or beyond |s|. The condition (s,h) has no extension
with a stem in T: such a stem would extend some v in F and violate
h at v's last coordinate. This contradicts density of D below p.
Consequently c(s)=a(s).

Choose finitely many terminals with maximum flow strictly greater
than m. A finite rational flow exists since all capacities are
rational. Scale it down to total mass m, remove zero-mass terminals,
and take the positive terminal masses. The scaling makes every
capacity inequality strict, giving (1). Choose a D-condition with
each of the selected stems. This proves the lemma.

## 2. A sigma-centered forcing of finite measures

Fix an initial condition p_0=(s_0,f_0), and take

    C=2^(|s_0|+1).

A finite measure condition consists of a finite nonempty family

    ((p_i,m_i):i<r),

where p_i=(s_i,f_i)<=p_0, the stems s_i are pairwise incomparable,
the m_i are positive rationals summing to 1, and for every finite v

    sum{m_i:v subset s_i}<C*2^(-|v|).                  (4)

Only prefixes of the finitely many stems need to be checked.
The initial family ((p_0,1)) satisfies (4).

A stronger condition replaces each old leaf by finitely many
stronger Hechler conditions and splits its mass exactly among
those descendants. It must again satisfy (4). Conditions with
the same finite stems and masses have a common extension: keep
the stems and masses, and take the pointwise maximum of the
corresponding bounds. There are countably many such finite types.
This forcing is therefore sigma-centered.

For any dense open D below p_0, the requirement that every leaf
belong to D is dense, by applying Lemma 1 separately to the old
leaves. Masses at prefixes above those leaves are unchanged.
For each n the requirement that every stem have length at least n
is dense by the same lemma.

## 3. A compact positive-dimensional set of partial generics

**Theorem 2.** Assume MA_(omega_1)(sigma-centered). Given a family
A of at most omega_1 maximal H-antichains and p_0 in H, there are
a nonempty compact K subset Body(p_0) and a Borel probability
measure mu supported on K such that

    mu([v])<=C*2^(-|v|) for every v,                  (5)

and every x in the full interpretation of K meets every antichain
in A. In particular mu gives measure zero to every set of
Hausdorff dimension zero.

For each antichain take the dense set of conditions extending
one of its members. Apply the forcing axiom to the finite measure
forcing, with the dense requirements of Section 2. Let G be the
resulting filter. Choose a descending sequence u_n from G whose
leaf stems all have length at least n. This is possible by
directedness and the mesh requirements.

The finite fronts of u_n form a finitely branching inverse
system. Their masses are consistent. They define a compact set

    K=intersection_n union{[s]:s is a leaf stem of u_n}

and a probability measure mu on K. The stem lengths tend to
infinity, so every Baire coordinate is bounded on K. All leaves
have positive mass and have descendants at every later front.
Thus K is nonempty and the measure is supported on K. For a fixed
v choose n large enough that every leaf stem has length at least
|v|. Its cylinder mass is the sum in (4), proving (5).

It remains to check requirements represented by elements of G
outside the chosen descending sequence. Fix u in G. Let F_u be
the finite union of Body(p) over its leaves. It is closed.
For every n, a common refinement of u and u_n preserves the
positive mass of each u_n leaf. Consequently every cylinder of
that front meets F_u. For x in K, choose the cylinder containing
x at each successive front. Its length tends to infinity, so
closedness gives x in F_u.

If u meets the requirement for an antichain A, each of its leaves
extends a member of A. Hence F_u is contained in the union of
the bodies of those finitely many members. This proves the
antichain assertion. It also proves full-interpretation coverage:
the relevant inclusions are inclusions between compact and closed
codes and remain valid in outer models.

Finally (5) makes every countable cylinder cover bound the outer
mu-measure by C times its total one-dimensional cost. Every
dimension-zero set has such covers of arbitrarily small cost.
Thus it is mu-null. In particular mu is nonatomic.

## 4. Preserve selected positive conditions as well

**Corollary 3.** Under the same axiom, let A be as above and let
P be a family of at most omega_1 positive Hechler conditions.
There is a nonatomic Borel probability measure nu on Baire space
such that:

1. nu-almost every point meets every antichain in A, with each
   individual requirement holding on a fixed full-measure Borel set;
2. nu(Body(p))>0 for every p in P;
3. every dimension-zero set is nu-null.

The measure is a countable mixture of measures from Theorem 2.

Indeed, the axiom implies b>omega_1. Choose one g eventually
dominating all bounds of conditions in P. Partition P according
to its stem, a cutoff N after which its bound is at most g, and
the finite bound below N. There are countably many classes.
Each nonempty class has a common stronger Hechler condition r_j,
using the common stem and the maximum of g and the common finite
bound. Apply Theorem 2 below each r_j, for the same family A,
and combine the resulting measures with positive weights summing
to 1. Include an arbitrary initial condition if P is empty.

Each component's compact support meets all selected antichains.
The component indexed by a class is supported in Body(p) for
every p in that class. Countable mixtures preserve nullity of
dimension-zero sets. This proves all three assertions.

The resulting random real is not asserted to be Hechler generic
over the ground model. Its law is coded in that model and is
supported on a countable union of old compact sets. Its purpose
is to preserve a chosen small diagram while avoiding every old
dimension-zero analytic set.
