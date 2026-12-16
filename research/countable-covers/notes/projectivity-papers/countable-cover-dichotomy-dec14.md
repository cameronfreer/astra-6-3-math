# Ordinal definability and quotients under a countable cover

This note supplements [the countable-cover argument](../projective-countable-cover.md).
It concerns a different regime from the anonymous-row model, in which
$\omega_1^L=\omega_1$ and $\omega_1$ injects into the reals.

Let $R=2^\omega$. Assume ZF and suppose that the reals are covered
by a sequence $A$ of countable sets. The cover may be arbitrary.
Whenever used as a parameter, $A$ is a **single fixed set**, with
no individual members of its transitive closure supplied as parameters.

**Theorem.** Let $T$ be any set of ordinals and $M=L(T,R)$. Let
$(X_\xi:\xi<\tau)\in M$ be a family of arbitrary sets indexed by an
ordinal. Choose a real $p$ containing the finitely many real parameters
in a construction term for the family over $T,R$. For each $\xi$,
one of the following conclusions holds.

1. Every element of $X_\xi$ is $\mathrm{OD}_{A,T,p}$ in the ambient
   universe.
2. In $M$ there is an injection $R\to X_\xi$. It can be obtained by
   evaluating one fixed construction term on a continuous injection
   of $R$ into the real parameters of that term.

Thus the union, over all $\xi$ for which the second conclusion fails,
is wellorderable in the ambient universe. In particular the union of
all ambiently countable sections is wellorderable there. If the
sections consist of reals that union is countable. For arbitrary
objects the wellordering is an ambient conclusion. Section 4 gives an
internal conclusion after enlarging the set of ordinals used as base.

## 1. The small forcing calculation

Set $\gamma=\omega_1$ and $H=\mathrm{HOD}^V_{A,T,p}$. Put $H_z=
\mathrm{HOD}^V_{A,T,p,z}$ for a real $z$. These are inner models
of ZFC. For example one orders definitions from ordinals and the fixed
parameters by their least rank, formula and ordinal codes. One uses
the usual rank-segment definition of ordinal definability, above the
ranks of all fixed parameters. Hereditary membership in this definable
class gives an inner model by the ordinary HOD argument. In particular
Separation and Replacement for the relativized formulas have outputs
definable from the same fixed parameters and the definitions of the
input objects, and their elements are already hereditarily definable.
The parameter $A$ need not belong to the inner model. Both $T$ and $p$
do belong to it.

The following facts use the arguments of §§A–B of the countable-cover
note with this fixed parameter.

* There is no injection of $\gamma$ into $R$. Indeed enlarge the
  finite initial unions of the cover by closing under Turing
  reducibility. If such an injection existed, choose its first
  value outside each of the resulting countable sets. The real
  joining those choices cannot lie in any of the enlarged sets.
  Consequently the continuum in $H_z$ is below $\gamma$. Pulling
  subsets of $\alpha<\gamma$ in $H$ back to integers via one
  real coding $\alpha$ shows that $\gamma$ is strong limit in $H$.
* For a nonempty section $A_n$ of the cover, use the indices for its
  nonempty $\mathrm{OD}_{A,T,p}$ subsets, ordered by inclusion.
  In $H_z$, with $z$ coding an enumeration of $A_n$, these indices
  inject into the reals by the membership traces on the enumeration.
  So this forcing in $H$ has size below $\gamma$. Each $a\in A_n$
  defines a generic filter over $H$ by membership, since any
  omitted part of $A_n$ for a ground dense set would itself be a
  condition. The ordinal-indexed order, and the indices testing
  the individual bits, are hereditarily definable from the fixed
  parameters even when their decoded subsets are not. The filter
  recovers $a$. Thus every real belongs to a
  small generic extension $H[G]\subseteq V$.
* Here and below small means of size less than $\gamma$ in the
  relevant choice model. Small generic extensions of $H$ keep
  $\gamma$ strong limit by counting names. In such an extension
  the family of its dense subsets of any one small forcing has a
  wellordering of length below $\gamma$. Therefore a generic
  through any given condition exists in $V$ by two enumerations,
  one of the forcing and the other of its dense sets. Successive
  small forcings still have a small presentation, by fixing an
  ordinal size bound for the second one on a cone and deciding
  the indices of its entries.
* Any finitely many small generic filters in $V$ over $H$ are
  together in some small generic extension of $H$ inside $V$.
  Code them by one real using their ground ordinal presentations
  and codes of the relevant countable ordinals, then apply the
  preceding genericity argument. In particular there is a further
  generic over a common model of any two filters.

We also use the uniform Boolean evaluation of §F of that argument.
For a fixed construction term over $T,R$ evaluated at the real names
of a small forcing in $H$, the truth of equality and membership of
such terms in $M$ is given, on every generic in $V$, by a Boolean
value in the completion of that forcing in $H$. The same applies
to the product of two copies. To recall why quantification over
all reals is allowed, compute the values simultaneously for all
small complete Boolean algebras $B$ presented on ordinals. A
real name is a sequence of Boolean values. In the evaluation of
an existential real quantifier take the join, over small algebras
$D$, complete unital homomorphisms $i:B\to D$ and real names $u$
in $D$, of the projections of the corresponding child values,
with prior names lifted by $i$. The projection sends $d$ to
$\bigwedge\{b:d\le i(b)\}$. The forward implication uses a common
small generic extension containing the initial generic and a
witness. Restrict to a condition forcing the initial filter to
meet all ground maximal antichains. The Boolean values of membership
in that filter give the homomorphism, possibly with a kernel.
For the reverse implication a generic containing a projection
lifts through the corresponding $d$ by the quotient forcing on the
elements with projections in that generic. This quotient is small.
Quantification over a level of $L(T,R)$ is now a ground join over
the finite term shapes followed by real quantification in the slots.
The induction for membership and equality is on the levels of the
construction. This uses set-sized recursions up to the fixed heights
of the terms under consideration, even though $R$ itself need not
belong to $H$.

## 2. A product argument for equality of labels

Fix $\xi$ and let $a\in X_\xi$ fail to be
$\mathrm{OD}_{A,T,p}$. Write $a=F(x)$ for a construction term over
$T,R$ with ordinal data and one real slot. Multiple real inputs can
be joined into that slot. Write $x=t[G]$ for a real name $t$ over
a small complete Boolean algebra $B\in H$ and an $H$-generic $G$
in $V$. The preceding Boolean calculation gives $b\in G$ such
that $F(t[K])\in X_\xi$ for every $H$-generic $K$ in $V$ through
$b$. On the product let $e$ be the Boolean value of
$$
                 F(t[K_0])=F(t[K_1]).
$$
This is an assertion about the values in $M$ even when those values
are not elements of the two forcing extensions. The Boolean value
belongs to the ground completion of the product.

Call $q\le b$ constant if $(q,q)\le e$. For any two generics $K_0,K_1$
in $V$ through a constant $q$, the two values are equal. Indeed take
a small extension of $H$ containing both filters, then a third
generic $J$ through $q$ over that extension. Each $K_i$ is mutually
generic with $J$ over $H$. Both values therefore equal $F(t[J])$.

No such $q$ is in $G$. Otherwise $a$ is uniquely defined in $V$ by
the construction term evaluated on any $H$-generic through $q$.
All the additional parameters $B,t,q$ belong to $H$ and so are
ordinal definable over $A,T,p$. This would contradict our choice
of $a$. The constant conditions form a ground set because $e$ is
a ground Boolean value. Genericity now supplies $r\in G$ below
$b$ having no constant extension. For each $s\le r$ there are
$s_0,s_1\le s$ with $(s_0,s_1)\le\neg e$, by density of the product
in its completion.

Enumerate in $V$ the conditions and all the ground dense open sets
of the forcing and of its square. Inside the cone at $r$ build a
binary tree of decreasing conditions. Split each node by a pair as
in the preceding paragraph. At level $n$ refine the finitely many
conditions so that each decides the first $n$ bits of $t$ and meets
the first $n$ ground dense open sets. Refine further so that every
ordered pair of distinct nodes at that level meets the first $n$
ground dense open sets of the square. Each requirement asks for
an extension of one condition or of one pair. Openness preserves
the requirements already met. The fixed enumerations make all
choices deterministic.

Each branch $y\in R$ now gives an $H$-generic $K_y$ through $b$.
Distinct branches give mutually generic filters. At their first
split their labels are forced unequal, so
$$
             y\longmapsto F(t[K_y])
$$
is an injection into $X_\xi$. The map $y\mapsto t[K_y]$ is continuous
by the bit decisions and injective by the inequality of the labels.
It has a real code in $V$, hence in $M$. Evaluation of $F$ is carried
out entirely in $M$, by ordinary satisfaction over the set levels
in the term. Thus the displayed injection itself belongs to $M$.
This proves the dichotomy.

For indices with no such injection all elements are
$\mathrm{OD}_{A,T,p}$ with the same parameters. Order them by
least ordinal definition codes. For sections of reals the elements
belong to $R\cap H$, a countable set in $V$ by the first bullet.
This proves the stated uniform conclusions.

## 3. The obstruction to a projective countable cover

In particular an alleged projectively specified countable cover by
countable sets, with any fixed real parameter, belongs to $L(R)$.
The theorem with $T=\varnothing$ would make the union countable,
which contradicts Cantor's theorem. The same conclusion holds for
a cover in any $L(T,R)$. More generally, in a universe admitting any
countable cover at all, every subset of $R$ in any $L(T,R)$ is
countable or contains a perfect subset. For the perfect set conclusion
use the splitting argument of §2 directly on a real name for a
member outside $H$ and the identity term $F$.

For the anonymous-row construction this explains the boundary.
With rows of size $\omega_1$, a public set of labels need not be
enumerated by a real, so the small-forcing bound obtained from one
enumeration in the second bullet need not hold. If one tried to
replace the row sizes by $\omega$ and make a projective countable
cover of the reals, that bound would hold for every real. The product
argument would then rule out the proposed cover, regardless of how
the labels are hidden.

For arbitrary objects the conclusion of wellorderability cannot in
general be changed to countability. When $\omega_1^V=\aleph_\omega^L$
as in the model in §3 of the appendix to the countable-cover argument,
the sequence $(\aleph_n^L:n<\omega)$ belongs to $L(R)$ and its entries
are individually countable in $V$. Their union is $\omega_1^V$.

## 4. An internal form after enlarging the base

**Theorem.** Under the same assumption of an arbitrary countable
cover, given $T\subseteq\mathrm{Ord}$ there is $S\subseteq\gamma$
such that $M'=L(S,T,R)$ satisfies

* $\operatorname{cf}(\omega_1)=\omega$,
* for every $X$, either $X$ is wellorderable or $R$ injects into $X$,
* the union of every ordinal-indexed family of countable sets is
  wellorderable.

The two sets of ordinals can of course be combined into one base.

**Proof.** First put $H=\mathrm{HOD}^V_{A,T}$, omitting the real $p$.
All the small extension facts above apply. Also $\gamma$ has cofinality
$\omega$ in $H$. For each $n$ take the supremum of $|w|+1$ over
the wellorder codes in $A_n$. It is below $\gamma$, since an
enumeration of this one section gives a countable ordinal sum of
the individual wellorders augmented by one point each. The resulting
cofinal sequence is definable from the fixed parameter $A$ and
consists of ordinals.

In $H$ the set $H_\gamma^H$ has cardinality exactly $\gamma$.
The lower bound is by ordinals. For the upper bound all its elements
are represented by diagrams on smaller ordinals, and for each such
ordinal there are fewer than $\gamma$ diagrams by strong limit.
The calculation is in a choice model even when $\gamma$ is singular.
Choose in $H$ a bijective enumeration of $H_\gamma^H$ by $\gamma$.
Use $S\subseteq\gamma$ in $H$ to code the membership relation of
this enumeration and the cofinal sequence, using ordinal pairing.
The transitive collapse in $M'$ recovers the same indexed set.
The model $M'$ has the same reals and hence the same first
uncountable ordinal $\gamma$, which is singular by the code.

Fix an ordinal-indexed family in $M'$, including as a special case
a singleton family consisting of any $X\in M'$. Fix its finite term
parameters and join the real parameters into a real $p$. Choose one
world $W=H[G]\subseteq V$ containing $p$, with $G$ generic on a
ground ordinal presentation of size below $\gamma$. Every real of
$V$ belongs to some small extension of $W$ in $V$. Indeed code $G$
and the desired real together, take a small $H$-extension containing
the code, and factor over $H[G]$ by the intermediate model theorem.
The Boolean completion of the original small forcing has size below
$\gamma$ in $H$ by strong limit, so its quotient has the required
size as well. All other facts about small extensions used in §§1–2
hold with $W$ as ground. In particular finitely many filters over
$W$ are jointly included in a further small world by coding them
together with $G$.

The following uniform definability is essential. Every subset $u$ of
an ordinal $\alpha<\gamma$ in $W$ is definable in $M'$ from $G,S$
and ordinals. Take in $H$ the Boolean membership decisions for a
name for $u$, or simply the set of pairs $(\eta,q)$ with
$\eta<\alpha$ and $q$ forcing membership. This is an element of
$H_\gamma^H$ because the original forcing has an ordinal presentation
of size below $\gamma$. It is therefore recovered by its ordinal
index in $S$, and evaluating with $G$ gives $u$. The filter $G$
itself belongs to $M'$ since it is a subset of a countable ordinal
in $V$, and its code can be given by one real. By ordinal diagrams
the same uniform definability holds for every member of $H_\gamma^W$.

Run the argument of §2 using $W$ as ground and $L(S,T,R)$ as the
term hierarchy. Both $S,T$ belong to $W$. In the absence of an
injection of $R$ into the section in $M'$, each element is the
constant value of a term on generics through a fixed cone. Indeed
otherwise the splitting construction gives an injection in $M'$.
Give the small forcing an ordinal presentation, so the presentation,
the dense subsets in $W$ taken together, the bit name and the cone
condition belong to $H_\gamma^W$, by strong limit in $W$. All
these data are therefore definable in $M'$ from $G,S$ and ordinals.
The generics over $W$ on this ordinal presentation are precisely
the filters meeting those specified dense sets. Each such filter
in $V$ belongs to $M'$ because it is a subset of a countable ordinal.
There is a generic through the cone, and the term has the same
value on every one of them. This is an internal definition of the
element from $S,T,G,p$ and ordinals. The same fixed parameters
work simultaneously across all sections of the given family.

Use in $M'$ the least ordinal definition codes from these fixed
parameters. This gives the asserted internal wellordering of each
set admitting no injection from $R$. It gives one wellordering of
the whole union for a family of such sets, in particular for an
ordinal-indexed family of countable sets. $\square$

## 5. Simultaneous regularity with real codes

**Proposition.** Suppose $R$ is a countable union of countable sets
in $V$. For any set of ordinals $T$ let $M=L(T,R)$, and in $M$ let
$(Y_\xi:\xi<\tau)$ be an ordinal-indexed family of subsets of $R$.
There exist real codes for a meager $F_\sigma$ set $E$, a null
$G_\delta$ set $N$, a sequence of open sets $(O_j:j<\omega)$ and a
sequence of Borel sets $(B_j:j<\omega)$ such that for every $\xi$
there are $j,k<\omega$ with
$$
             Y_\xi\triangle O_j\subseteq E,\qquad
             Y_\xi\triangle B_k\subseteq N .
$$
These data, and the maps taking $\xi$ to the least successful
indices, exist in $M$. Thus the Baire property and Lebesgue
measurability here have actual real-coded witnesses.

**Proof.** Use $H=\mathrm{HOD}^V_{A,T,p}$ from §1 with one real
parameter $p$ sufficient for a term defining the family. Both
the Cohen and random algebras in $H$ are small, since they have
presentations using real codes. All the real codes in $H$ taken
together form a countable set in $V$. Fix a single enumeration.

For Cohen forcing let $E$ be the union of the complements of
all open dense subsets of Cantor space coded in $H$. It is a
real-coded meager $F_\sigma$ set. Each $x\notin E$ generates a
Cohen generic over $H$. For fixed $\xi$ take the Boolean value
in §1 of membership of the canonical generic real in $Y_\xi$.
Use its regular open representative from $H$. On these generics
the representative gives precisely membership in $Y_\xi$.
List all the open sets coded in $H$ to obtain $(O_j)$.

For random forcing list the Borel codes from $H$ for $H$-null
sets. In $H$ choose for every such code and every positive rational
$\epsilon$ an open superset of measure below $\epsilon$. These
inclusions remain valid in $V$. Indeed nonemptiness of a Borel
difference is witnessed by a real and a countable membership
calculation on the wellfounded codes. It is analytic in these
codes, hence absolute by the ranking argument on the search tree.
The measure bounds on the open sets can be checked by finite
clopen approximations. For the $j$th null code and at step $n$
take the given open superset for $\epsilon=2^{-n-j-2}$.
Take the union over $j$ and then the intersection over $n$.
This gives one coded null $G_\delta$ set $N$ containing every
set read from an $H$-null code. If codes are repeated this
calculation is unchanged.

In $H$ choose one Borel code for each element of the measure
algebra. For $x\notin N$, membership in the represented sets
defines an ultrafilter because failures of Boolean identities
are covered by $H$-null codes. This filter meets every ground
maximal antichain. Such an antichain is countable in $H$ and
the complement of the union of its representatives has an
$H$-null code. Hence the filter is generic over $H$ and its
canonical real is $x$, by the clopen bit tests. The Boolean
value from §1 of membership in $Y_\xi$ therefore gives a Borel
representative correct off $N$. List all Borel codes from $H$
to obtain $(B_j)$.

All the lists and the two exceptional sets have real codes
in $V$. To see this for the chosen witnesses in the null
calculation, the choices were made jointly inside $H$ before
the countable enumeration in $V$. Thus only a single real
recording the resulting countably many digits is needed.
All these codes belong to $M$, which has exactly the same
reals. The two inclusions are absolute there. Taking the least
successful index in each list gives the uniform maps in $M$.
$\square$

## 6. Arbitrarily long families

The arguments of §§1–3 and §5 also work if $\omega_1$ does not
inject into $R$ and $A$ is an arbitrary ordinal-indexed family of
countable sets covering $R$. The no-injection hypothesis now
replaces the first diagonal argument. The section containing a
given real is still definable over $A$ using just its ordinal
index. Vopěnka's argument and the subsequent calculations use the
size of the individual section, with no bound on the length of the
family. The proof of §4 likewise works apart from its cofinality
assertion, which used the countable length.

**Corollary (ZF).** If $\omega_1$ does not inject into $R$, no
ordinal-indexed family in any $L(T,R)$ covers $R$ by countable
sets. More generally if $(X_\xi:\xi<\tau)\in L(T,R)$ has countable
sections, then even in the ambient universe its union cannot map
onto $R$.

Indeed an alleged surjection in the ambient universe sends this
family to an ordinal-indexed countable-section cover $A$ in that
universe. Apply the preceding version of the dichotomy to the
original family. Since no individual section admits an injection
of $R$, the original union has an ambient wellordering. Its
surjective image $R$ would then be wellorderable, contrary to
the hypothesis and Cantor's theorem.
