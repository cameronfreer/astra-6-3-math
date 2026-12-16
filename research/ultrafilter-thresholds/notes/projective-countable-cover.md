# No projectively specified countable cover of the reals

**Theorem (ZF, for each projective formula).** Let $p$ be a real and
let $\varphi(n,x,p)$ be a formula of second-order arithmetic, with
arbitrary finite quantifier complexity. The sections
$$
A_n=\{x\in 2^\omega:\varphi(n,x,p)\}
$$
cannot all be countable and exhaust $2^\omega$. In particular the
answer is negative both lightface and boldface. A single real can
encode any given sequence of real parameters.

Here a projective definition is a formula with quantification over
natural numbers and reals. The distinction between codes and uncoded
closures in the absence of choice matters. Write $R=2^\omega$, and
allow finite sets among the countable sets.

## A. What follows from an ordinal-definable cover

Suppose for now only that the sequence $(A_n)_{n<\omega}$ is
$\mathrm{OD}_p$ in $V$, that every $A_n$ is countable in $V$, and
that $\bigcup_n A_n=R$. Put
$$
\kappa=\omega_1^V,\qquad H=\mathrm{HOD}^V_p,\qquad
H_z=\mathrm{HOD}^V_{p,z}\quad(z\in R).
$$
These inner models satisfy ZFC. No assertion that $A_n$ belongs to
$H$ is needed.

**Smallness.** The ordinal $\kappa$ is a cardinal of cofinality
$\omega$ in $H$ and every $H_z$. Indeed, for each $n$ the supremum of
$|w|+1$ for wellorder codes $w\in A_n$ is less than $\kappa$. To
bound it, enumerate just this section and take the wellordered sum
of the coded orders, each with one extra point. The sum has a
countable domain. The sequence of suprema is $\mathrm{OD}_p$ and
cofinal in $\kappa$, which remains a cardinal downwards.

For every $z$,
$$
(2^{\aleph_0})^{H_z}<\kappa. \tag{1}
$$
Take an $H_z$-bijection $e:\tau\to R^{H_z}$ where $\tau$ is its
continuum cardinal. The entire sequence
$B_n=\{\xi<\tau:e(\xi)\in A_n\}$ belongs to $H_z$, since it is
$\mathrm{OD}_{p,z}$ and coded by ordinals. Each $B_n$ has absolute
order type below $\kappa$ by countability in $V$. Thus $H_z$ sees
$\tau\le\kappa$. Equality contradicts König's theorem there, since
$\operatorname{cf}(\kappa)=\omega$. This proves (1), also for $H$.

There is also a shorter route to (1) from an arbitrary countable
cover, with no definability hypothesis, using
[Elliot Glazer's diagonal argument](https://mathoverflow.net/a/497870).
Replace each $A_n$ by the reals Turing reducible to a member of
$\bigcup_{i\le n}A_i$. These increasing sets $X_n$ are still
countable, by finite choice and the enumeration of Turing programs.
If $(r_\xi:\xi<\kappa)$ were injective, put
$\xi_n=\min\{\xi:r_\xi\notin X_n\}$ and join the resulting sequence
$(r_{\xi_n})_n$ into a single real $r$. Then $r$ belongs to none
of the $X_n$. This contradiction gives (1) for every inner model
of choice with all ordinals.

Consequently $\kappa$ is strong limit in $H$. For $\xi<\kappa$ take
one real $z$ coding a wellorder of type $\xi$. In $H_z$, the subsets
of $\xi$ in $H$ inject into the reals by pullback along that code.
An $H$-enumeration and (1) therefore put
$|\mathcal P(\xi)|^H<\kappa$, since $\kappa$ is a cardinal in $H_z$.

**Small genericity.** Every real of $V$ belongs to an extension
$H[G]\subseteq V$ by a poset in $H$ of $H$-size less than $\kappa$.
Here is the Vopěnka argument including the size bound. For nonempty
$A=A_n$ enumerate the $\mathrm{OD}_p$ subsets of $A$ by the canonical
order of least ordinal definition codes, without repetitions. Use
ordinal indices $\xi<\rho$ as codes and write $C_\xi$ for the
corresponding subsets in $V$. The order of inclusion on the indices,
the empty index, and the sequence of indices for
$\{u\in A:u(k)=1\}$ are all in $H$, by ordinal definability from
$p$. For clarity, ordinal definition codes can always use satisfaction
in set-sized rank segments.

Take one real $z$ coding a surjection $a:\omega\to A$. The injection
$$
\xi\longmapsto \{i<\omega:a(i)\in C_\xi\}
$$
belongs to $H_z$ by its definition in $V$ from $p,z$ and ordinals.
Therefore $\rho<\kappa$ by (1). Delete the empty index and use
inclusion as forcing. For any $x\in A$ the indices with $x\in C_\xi$
form an $H$-generic filter. Indeed the union decoded from a dense
set in $H$ covers $A$, since any nonempty remainder would itself be
an $\mathrm{OD}_p$ condition. The filter recovers $x$ bit by bit.
This works for each $x$ separately.

## B. Extending small generic extensions inside V

Call $W=H[G]\subseteq V$ a world if $G\in V$ is $H$-generic for some
$P\in H$ of $H$-size less than $\kappa$. Include $H$ itself. In any
world, $\kappa$ is still a strong limit cardinal. Cardinality follows
from $\kappa=\omega_1^V$. For $\xi<\kappa$ the subsets of $\xi$ in $W$
are evaluated from names coded by subsets of $P\times\xi$ in $H$,
using the forcing relation for membership at each ordinal. The
number of codes is less than $\kappa$ in $H$.

We use two properties.

1. If $Q\in W$ has $W$-size less than $\kappa$, every condition of
   $Q$ lies in a $W$-generic filter $J$ belonging to $V$, and $W[J]$
   is again a world. Both $Q$ and the family of dense subsets of $Q$
   in $W$ have wellorderings of length less than $\kappa$ in $W$.
   They are therefore countable in $V$. For these two sets fix
   enumerations and recursively take the first available extension
   meeting each successive dense set. This invokes no choice
   principle in $V$. To check size for the two-step iteration,
   recode $Q$ in $W$ on a fixed ordinal $\gamma<\kappa$ and restrict
   $P$ below a member of $G$ forcing this presentation. Conditions
   deciding the second entry form a dense set of $H$-size at most
   $|P|^H\cdot|\gamma|^H<\kappa$. Fixing $\gamma$ before counting
   avoids a regularity assumption on $\kappa$.

2. For every world $W$ and every $y\in R$ there is a world $W'$
   containing $y$ which is itself an extension of $W$ by a forcing
   of $W$-size less than $\kappa$. In $V$ a single real can code
   $y$ and $G$ together. Use a fixed $H$-enumeration of $P$ of
   length $\gamma<\kappa$ and code a wellorder of type $\gamma$
   together with the indices of $G$. Part A gives $W'=H[K]$
   containing this real and hence $H[G]$ and $y$. The intermediate
   model theorem gives the asserted quotient forcing. In detail,
   the complete Boolean algebra $B$ of the forcing for $K$ has
   $H$-size below $\kappa$ by strong limit. For a name for $G$
   take the complete subalgebra generated by the Boolean values
   of the statements $u\in\dot G$ for $u\in P$. Its induced
   extension is $H[G]$. The induced filter is recovered from $G$
   by recursion on generation under complements and joins in $H$,
   since a generic filter containing such a join meets a summand.
   The quotient has a presentation of size at most $|B|^H$.

## C. Projective truth

For each fixed formula $\psi$ of second-order arithmetic define
a set-theoretic formula $\psi^\star(\kappa,\ldots)$ recursively.
Leave arithmetic, Boolean operations and number quantification
unchanged. Replace $\exists y\in R\,\theta(y,\vec x)$ by
$$
\exists Q\ \exists q\in Q\
\bigl[\, Q\text{ a forcing poset},\ |Q|<\kappa,\quad
 q\Vdash_Q \exists y\in 2^\omega\
 \theta^\star(\check\kappa,y,\check{\vec x})\,\bigr].
$$
Use negation for universal real quantifiers. Throughout, $\kappa$
is a fixed ordinal parameter. The real quantifier following the
forcing sign ranges over the extension's reals.

For each world $W$ and each tuple of parameters in $W$,
$$
V\models\psi(\vec x)
\quad\Longleftrightarrow\quad
W\models\psi^\star(\kappa,\vec x). \tag{2}
$$
Induct on the fixed formula. An actual witness belongs to a further
world as in B.2, so the induction hypothesis and the forcing truth
lemma give the right-hand assertion. In the reverse direction B.1
realizes the indicated condition inside $V$ and the induction
hypothesis applies to the resulting world. Arithmetic is absolute.

## D. The contradiction

Suppose the projective sections of the theorem give the cover. They
satisfy the hypothesis of A. If $x\in A_n\setminus H$, use A to put
$x=\dot x[G]$ in a world $H[G]$ for some small $P\in H$. By (2) and
the truth lemma, some $q\in G$ forces over $H$ both
$$
\dot x\in 2^\omega\setminus \check{R^H},
\qquad
\varphi^\star(\check\kappa,\check n,\dot x,\check p).
$$
Take one real coding an enumeration of $A_n$ and a world $H[K]$
containing it. By B.1 take $G'\in V$ generic for $P$ over $H[K]$
through $q$. This is in particular $H$-generic. Applying (2) to
$H[G']$ now gives $\dot x[G']\in A_n$. Every member of $A_n$ is in
$H[K]$ by the enumeration. Thus
$$
\dot x[G']\in R^{H[G']}\cap R^{H[K]}=R^H.
$$
The equality follows from mutual genericity over $H$. If a product
condition forces a real from each factor to coincide, the condition
on either side decides every bit, since two opposite decisions on
one side would contradict any fixed decision on the other.
This contradicts the first assertion forced by $q$.

Hence every $A_n$ lies inside $R^H$, while (1) makes $R^H$ countable
in $V$. Cantor's theorem gives the contradiction. The argument uses
neither dependent choice nor countable choice in $V$. It prevents
the proposed coding construction regardless of the heights of the
markers used.

## E. Scope of definitions

The proof through D is a direct argument for each fixed projective
formula. Uniformly supplied real parameters, including a sequence
of them, can be joined into $p$. Merely allowing each section some
real parameter with no sequence of parameters is different. Every
countable subset of $R$ separately has an $F_\sigma$ code from an
enumeration. Thus an ordinary Feferman–Lévy cover meets that weaker
requirement. Moreover if Borel means membership in the least
$\sigma$-algebra containing the open sets, with no requirement of a
code, then under such a cover every subset of $\omega\times R$
belongs to that $\sigma$-algebra. Intersect a given set with each
$\{m\}\times A_n$ and use the resulting specified sequence of
countable sets. Individual codes need not assemble into a code
for the union.

## F. Uniform theorem for constructibility over the reals

**Theorem (ZF).** For every set of ordinals $S$, no sequence
belonging to $L(S,R)$ covers $R$ by sets countable in $V$.
In particular $L(S,R)$ itself cannot satisfy that $R$ is a countable
union of countable sets.

The following argument replaces the formula-by-formula induction of
C by a single set recursion. In particular, it works for definitions
of unbounded syntactic complexity. No absorption theorem for a Lévy
collapse is required.

Suppose such a sequence exists. Its graph as a subset
$A\subseteq\omega\times R$ is in $L(S,R)$. Use the constructible
hierarchy $D_0=\operatorname{tc}(\{S,R\})$ (including both $S,R$),
$D_{\alpha+1}=\operatorname{Def}(D_\alpha)$ and unions at limits.
A term at level $0$ is a constant from
$C=\operatorname{tc}(\{S\})$, a symbol for $R$, or a slot for
one real. At successor levels admit terms specifying a formula
and finitely many previous terms as parameters for a definable
subset of the previous level. Retain all earlier terms. Every
earlier element is itself a definable subset of the previous
level by transitivity. At limits take the union of the terms.
These are finite trees with ordinal, ground constant and formula
labels, and finitely many real slots. Indeed the construction is
finitary apart from the unions, which introduce no new terms.
By induction they present every element of every level.

Choose a term for $A$ and join its finitely many real parameters
into one real $p$. Its remaining data are ordinal definable from
$S$ and ordinals. Thus the sequence of sections is
$\mathrm{OD}_{S,p}$ in $V$. Run A and B with
$H=\mathrm{HOD}^V_{S,p}$ and $H_z=\mathrm{HOD}^V_{S,p,z}$.
All the same arguments apply, since $S$ is a set of ordinals.
The term shapes, leaving the real slots open, for any fixed
level form the same set in $H$ as in $V$. This is just the
recursion on finite syntax and ordinal stages with constants
from $C\subseteq H$.

### F.1. Boolean evaluation over all small algebras

Work in $H$. Use the set of all nontrivial complete Boolean
algebras $B$ presented on ordinals less than $\kappa$. Every
small forcing can use such a completion by strong limit, and
every $B$-name for a real has a bit presentation in $B^\omega$.
We will assign values in all these algebras simultaneously.
The meaning of a value $b$ at $B$, for names $\vec t\in (B^\omega)^k$,
is that for every $H$-generic $G\subseteq B$ in $V$, the intended
assertion in $V$ at the actual reals $\vec t[G]$ holds exactly when
$b\in G$.

Complement and joins in $H$ give negation and disjunction over
ground index sets in $H$, since an $H$-generic filter containing
a join meets one summand. For existential quantification over
one real apply the following rule to the already assigned child
values $c_D$:
$$
b_B(\vec t)=
\bigvee_{D,i,u}
\pi_i\bigl(c_D(i\vec t,u)\bigr),\qquad
\pi_i(c)=\bigwedge\{a\in B:c\le i(a)\}. \tag{3}
$$
Here $D$ runs through the same set of algebras, $u\in D^\omega$,
and $i:B\to D$ runs through unital complete Boolean homomorphisms
in $H$, allowing kernels. Apply $i$ to each bit of each name.
This is a set operation in $H$.

To verify (3), take $G$ as above. If a witness $y$ exists in $V$,
part B gives a world $H[K]$ containing $G,y$. Represent its
forcing by a small complete algebra $D$ and choose names for
$G,y$. Restrict below a member of $K$ forcing that the first name
is a $B$-generic filter over the ground and the second is a real.
Genericity here means meeting the ground set of all maximal
antichains of $B$, a set parameter in $H$. Recode the restricted
algebra on a small ordinal. Then
$i(a)=\|\check a\in\dot G\|_D$ is a unital complete homomorphism,
by the maximal antichain property. It need not be injective.
We have $i^{-1}(K)=G$. For the bit name $u$ of $y$, the child
value $c=c_D(i\vec t,u)$ belongs to $K$. Since
$c\le i(\pi_i(c))$, the indicated summand is in $G$.

Conversely, if $b_B(\vec t)\in G$, choose a summand belonging to
$G$. The following explicit quotient lifts $G$ through $c$.
In $H[G]$ use the inherited order on
$$
Q=\{d\in D:\pi_i(d)\in G\}.
$$
It has size below $\kappa$ and contains $c$. By B.1 take a
generic filter through $c$ in $V$, and let $K$ be its upward
closure in $D$. This is $H$-generic for $D$. Indeed $\pi_i$
preserves all ground joins as a left adjoint. For any maximal
antichain of $D$ in $H$ and any $d\in Q$ write $d$ as the join
of its intersections with the antichain. Some such intersection
still has projection in $G$. Moreover $i^{-1}(K)=G$, since a
condition below $i(a)$ has projection below $a$ and $K$ decides
each $i(a)$. Thus the child assertion at $u[K]$ holds in $V$.
This proves the rule in both directions.

### F.2. The term recursion

For any fixed ordinal bound $\nu$, in $H$ compute Boolean values
for equality and membership of terms and for satisfaction of
formulas over the levels $D_\alpha$, $\alpha\le\nu$. This
description refers to the formal levels. The actual sets
$D_\alpha^V$ need not be in $H$.

At level zero the bit tests suffice. Two reals are compared bit
by bit, and a real belongs to another only by being a natural
number whose corresponding bit is set. The constant $R$ contains
all reals and is distinct from them. Tests on members of $C$ use
the actual ground constants. For example a real belongs to
$o\in C$ if it equals some ground real in $o$, using a ground
join. No $o\in C$ contains or equals $R$, since $C$ is transitive
and $R$ has reals outside $H$ by (1) and Cantor's theorem.

Once atomic tests at a level are available, compute formula
values by finite syntactic recursion. Quantifying over a member
of that level is a join over the ground set of term shapes and
then a finite string of quantifications (3) over the real slots.
Negation handles universal quantifiers.

At a successor stage view each term $t$ as given by a predicate
$\theta_t(v)$ on the previous level, using $v\in t$ with the
old parameter when $t$ is retained. Equality of $s,t$ is
equivalence of their two predicates at every member of the
previous level. Once this equality test has been defined,
$s\in t$ means that some previous-level $v$ satisfies both
$\theta_t(v)$ and $s=v$, the latter using the new equality test.
At a limit, use the already assigned atomic tests at a level
containing both terms. This is a wellfounded set recursion.
For each of its steps correctness for all generics in $V$ follows
by induction from the join rule and (3). The induction in $V$
uses only satisfaction for set structures and the computed tables.

Apply this to the assertion $(n,x)\in A$, using a level large
enough for the chosen term and the usual ordered pair operations.
The bit names for the real slots coding $p$ can be constant.
If $x\notin H$ belongs to the section $A_n$, put $x=t[G]$
for a bit name over one of the small algebras $B$. Its Boolean
value for $(n,x)\in A$ belongs to $G$, as does the ordinary
forcing value of $t\notin\check{R^H}$. Their meet can be used as
$q$ in D. Every generic in $V$ through $q$ again gives a member
of the same section outside $H$. The mutually generic argument
in D is unchanged and yields the contradiction.

### F.3. Consequences

* For a fixed real parameter $p$, even separate projective
  definitions of the sections, with no common level bound, are
  impossible. For each $n$ take the least formula index defining
  its section with $p$, using satisfaction for $(\omega,R)$.
  The sequence of indices is one real, hence is in $L(R)$.
  That inner model computes the same satisfaction relation for
  the same structure and recovers the entire cover, contradicting
  F. This also works when an actual sequence of real parameters
  is provided, by joining them into $p$.
* More generally the relation of a cover cannot have a single
  $\infty$-Borel code. A wellfounded Boolean code on ordinal
  labels is coded by a set of ordinals $S$, and evaluation
  on any real is absolute to $L(S,R)$. The same observation
  applies to a presentation by a fixed formula over $L[S,x]$.
  No simultaneous coding is inferred from separate arbitrary
  codes for the sections.
* Countability of a particular nonempty subset of $R$ in an
  inner model with all reals is absolute, since a single real
  can code its enumeration. The missing object in a model of
  the form $L(S,R)$ is the sequence of sections itself.

### F.4. A regularity consequence of an OD cover

Suppose $V$ has *some* cover as in A, allowing an additional fixed
set of ordinals $S$ as a parameter. For any set of ordinals $T$,
every $Y\subseteq R$ belonging to $L(T,R)$ then has the perfect set
property. Include $S,T$, the cover parameter and the finite real
tuple for the term defining $Y$ when forming $H$. If $Y\subseteq H$
then $Y$ is countable by (1). Otherwise the proof of F.2 gives a
small algebra, a bit name $t$ and a condition $q$ such that every
generic in $V$ through $q$ reads a new member of $Y$. Below every
extension of $q$ some bit has two possible values, since a condition
deciding them all gives a ground real. Enumerate the algebra and
its ground dense sets in $V$ as in B.1. Recursively split each node
of a binary tree of conditions by opposite bit decisions, meet
the next dense set and decide the first $n$ bits at stage $n$.
Use the enumerations to make all choices. Each branch generates
a generic. Distinct branches give distinct reals, and the map is
continuous. This yields a perfect subset of $Y$.

Likewise for a single relation in $L(T,R)$ on an ordinal times $R$,
all its countable sections together have countable union in $V$.
Use the same $H$ for every section, since ordinal arguments are
ground constants. For each countable section the perfect alternative
is impossible. Their union is a subset of $R^H$.

For context, Truss's [*Models of set theory containing many perfect
sets*](https://doi.org/10.1016/0003-4843(74)90015-1) is the source
of the classical singular-collapse example. See also
[Karagila's account](https://karagila.org/2015/cofinality-and-the-axiom-of-choice/)
and [the MathOverflow discussion of the Feferman–Lévy inner
model](https://mathoverflow.net/a/492581). A–F are arguments for
arbitrary $V$ and make no use of an identification with a particular
collapse extension. The projective-cover proposal also occurs in
[Schweber's 2019 question](https://math.stackexchange.com/questions/3491349/projective-conservativity-of-choice).
Excluding a cover of *all* reals does not by itself make every
countable union of countable projectively defined sets countable.

# Appendix. High forcing and the separation from ordinal definability

The independent tree lemmas below record the high part of a
proposed construction. They do not give a model with a projective
cover. The obstruction in A–D is independent of these lemmas.

## 1. A uniformly homogeneous family of Suslin trees indexed by Cohen sets

Work over $L$. Let $\kappa$ be an uncountable regular cardinal,
$\lambda=\kappa^+$, and let $C=2^{<\kappa}$ in the extension
order. Write $D$ for the group of elements of $2^\kappa$ in
$L$ with bounded support. Thus $|C|=|D|=\kappa$ and
$\kappa^{<\kappa}=\kappa$. We use the same letter $\oplus$
for binary addition of functions and its induced action on
forcing names. All unmentioned choices in the construction
can be made by taking least witnesses in the canonical order
of $L$. As the bit index use $E=\omega\times 2$.

**Theorem.** There is one system of $C$-names
$(\dot T_e:e\in E)$ in $L$ with the following properties.

1. For $b$ Cohen over $L$ by $C$, the interpretation
   $T^b_e=\dot T_e[b]$ in $L[b]$ is a normal binary splitting
   tree of height $\lambda$, with levels of size at most
   $\kappa$. It is closed under increasing unions of length
   $<\kappa$ and every node extends to every higher level.
   Each level is closed under ternary XOR. The difference of
   any two nodes on a common level, padded with zeros above
   that level, acts by XOR as a tree automorphism.
2. $T^{b\oplus d}_e=T^b_e$ for every $d\in D$. This is
   equality of actual trees, not just forcing equivalence.
3. If $P\in L$ is a forcing of size at most $\kappa$ closed
   under descending sequences of length $<\kappa$, then
   in $L[G]$ for $G$ generic by $P$ the following holds.
   For any list $(b_i,e_i)_{i<\iota}$ of length
   $0<\iota<\kappa$, where the $b_i$ are $C$-generic over
   $L$ and the pairs $([b_i]_D,e_i)$ are distinct, the
   full product of the $T^{b_i}_{e_i}$ has the
   $\lambda$-chain condition. The product adds no new
   sequences of ordinals of length $<\lambda$.
   In particular every one of the indicated trees is
   $\lambda$-Suslin in this extension.

Here and below a product can be restricted to tuples on a
common level, since these are dense by normality and
regularity. This last level product is itself a tree.
The distinctness requirement is essential, since the
square of a normal binary splitting tree has a large
antichain from pairs with variable first difference.

### 1.1. Inductive construction

We force with $C$ in describing the levels. At every level
$\beta$ built so far keep a list
$(t_{e,\beta,\eta}:\eta<\kappa)$ enumerating the level,
allowing repetitions. These are interpretations of fixed
$C$-names. The **set** enumerated is invariant under $D$.
The enumeration need not be invariant.

Start at the empty node. At successors allow both immediate
successors of every node. At nonzero limits of cofinality
$<\kappa$ take all branches through the levels constructed
so far. Their number is at most $\kappa^{<\kappa}=\kappa$,
by looking at a cofinal list of levels. Normality follows
by recursion along a cofinal list and the earlier closure
at shorter limits. The earlier claims about affine levels
and automorphisms persist under these operations.

At a limit $\alpha<\lambda$ of cofinality $\kappa$, choose
for each $e$ a single $C$-name $h_e$ for a cofinal branch
through the earlier levels. The simultaneous construction of
these names is in 1.3. Write $G_e^b(\alpha)$ for the group
of finite XOR sums of padded differences of pairs of nodes
of $T_e^b$ on the same level below $\alpha$. Paddings here
are to length $\alpha$. Use the following level at $\alpha$:
\[
 \left\{a\oplus\bigoplus_{d\in F}h_e[b\oplus d]:
           a\in G_e^b(\alpha),\
           F\in[D]^{<\omega},\ |F|\text{ odd}\right\}.              \tag{1}
\]
Each displayed branch is a branch of the earlier tree
by the invariance, affine closure and automorphism induction.
There are at most $\kappa$ choices. The level is invariant
because shifts translate $F$, and the earlier trees are
invariant. Every earlier node extends to this level by
translating the branch $h_e[b]$ by the difference of that
node and its corresponding initial segment. The level is
closed under ternary XOR and the earlier group. New differences
at level $\alpha$ act on that level by ternary closure, and
on each earlier level by the same property of that level.
They continue to act on all subsequent levels by induction.

The operations just given make the $<\kappa$-closure true
in $L[b]$. In the extensions $L[G]$ of clause 3 the trees
are still $<\kappa$-closed, since no new sequences of
ordinals of length $<\kappa$ are added by $P$. For a list
of nodes of a fixed $T_e^b$ one can use their level and index
codes from $L[b]$ to verify this last assertion.

### 1.2. What is guessed

Use the usual [Jensen diamond in $L$, Theorem 2.19](https://duepublico2.uni-due.de/servlets/MCRFileNodeServlet/duepublico_derivate_00013081/Dissertation.pdf#page=21)
for $S^\lambda_\kappa$. Recode $P$ on a subset of $\kappa$.
A name for an element of $2^\kappa$ can be taken to be a
relation on $\kappa\times P$ specifying the conditions forcing
each bit to be one. The whole data of $P$, a condition $p_*$
and the list of names $\dot b_i$ and indices $e_i$ in clause 3
fit into a subset of $\kappa$. We only need to consider
conditions $p_*$ forcing the required genericities and
inequivalences. Genericity over $L$ here is a set condition
over the fixed ground dense sets of $C$.

For a $P$-name $\dot A$ for a maximal antichain of the
common-level product below $p_*$, code its membership by
\[
  (\beta,\vec\eta,p)\in R\quad\Longleftrightarrow\quad
  p\le p_*,\qquad
  p\Vdash \big(t_{e_i,\beta,\eta_i}[\dot b_i]\big)_{i<\iota}
                          \in\dot A,\qquad
  \vec\eta\in\kappa^\iota.                                        \tag{2}
\]
On the right, $t[\dot b_i]$ means evaluation of the
underlying $C$-name. All index lists at a fixed level in
the $P$-extension are old by closure. Code the data and
$R$ by a subset of $\lambda$, using a fixed coding whose
restrictions at club many $\alpha<\lambda$ code exactly
the data and the part of $R$ with $\beta<\alpha$.
For example take a bijective coding on the disjoint union
of a $\kappa$-sized data sort and $\lambda\times\kappa$,
and take closure points for both directions. The last
$\kappa$ in the product accommodates all possible remaining
entries of a tuple of (2).

At $\alpha$ a valid guess is required to give the stated
data and to yield a name for a maximal antichain $A_{<\alpha}$
of the earlier product below $p_*$. Decode (2) by including
the indicated tuple whenever $p$ is in the generic filter.
Validity can be tested from the earlier names alone.
For an actual maximal antichain there is a club of levels
where the restriction is maximal below the level. For
each earlier $\beta$, each old index tuple and condition
below $p_*$, take a strengthening and a height at which
it forces a compatible member of the antichain to occur.
The supremum of the successors of these heights over
the $\kappa$ many choices is below $\lambda$. Take closure
points of the resulting function of $\beta$. Thus diamond
guesses every required case at a valid stage. For invalid
guesses we only need cofinal branch names.

### 1.3. Sealing the guessed antichain

For the duration of stage $\alpha$, build each $h_e$ by a
$\kappa$-step increasing chain of $C$-names for nodes of
the earlier tree. At any one step use a fixed common
height $l<\alpha$ for the current names $u_e$. At limits
of fewer than $\kappa$ steps take unions. Make the heights
strictly increasing and cofinal in $\alpha$, by normal
extensions as necessary. The instructions below assign
only bounded additional requirements at any one step.

For a valid guess, list the following requests:

* a condition $p\le p_*$;
* for each $i<\iota$, an odd finite set $F_i\subseteq D$,
  and a finite formal sum $a_i$ of padded differences of
  earlier node names for the tree at $(\dot b_i,e_i)$.
  Use earlier levels and enumeration indices as arguments
  in those names.

There are only $\kappa$ requests. At one such step increase
$l$ first if needed to cover all levels in the $a_i$.
The provisional tuple has entries
\[
 w_i=(a_i\restriction l)\oplus
             \bigoplus_{d\in F_i}u_{e_i}[\dot b_i\oplus d].
\]
It is forced to lie at level $l$ of the product.
Strengthen $p$ so that **for each fixed $e$**, the
shifted Cohen arguments
\[
       \dot b_i\oplus d\quad(e_i=e,\ d\in F_i)
\]
are forced to lie in pairwise disjoint basic cylinders.
Indeed within a factor the shifts are distinct and across
factors of the same $e$ the original arguments are
inequivalent modulo $D$. There are fewer than $\kappa$ many
arguments. In the extension their first differences have
a common bound below $\kappa$, and the corresponding list
of prefixes is a ground object by the closure of $P$.
This also shows why the $\kappa$ possible shifts in (1)
do not require separating $\kappa$ many arguments in one
request.

Use maximality of $A_{<\alpha}$ to strengthen again and
find a fixed height $l'\in[l,\alpha)$ and a name for a tuple
$(w'_i)$ at that height extending $(w_i)$ and lying above
a member of $A_{<\alpha}$. In this sentence 'above' is in
tree order, so the tuple extends the antichain member. One
can use compatibility of two tuples and take their longer
one. Take $l'$ still higher if needed for the cofinality
requirement.

For each $i$ choose one $d_i^*\in F_i$. In the ambient
$P$-extension extend the other terms
$u_{e_i}[b_i\oplus d]$ arbitrarily in their trees to nodes
$v_{i,d}$ at height $l'$. For the distinguished term set
\[
        v_{i,d_i^*}
          = w'_i\oplus(a_i\restriction l')
                        \oplus\!\!\bigoplus_{d\in F_i\setminus
                                                   \{d_i^*\}}\!\!v_{i,d}.
                                                                    \tag{3}
\]
This extends the old term and belongs to the right tree
by affine closure and invariance. Although (3) is computed
in the larger extension, it is a **node** of
$T_{e_i}^{b_i\oplus d_i^*}$, hence individually belongs
to $L[b_i\oplus d_i^*]$. Every $v_{i,d}$ has an enumeration
index at $l'$ in its own shifted presentation. Strengthen
once more to $p'\le p$ fixing the whole list of these
indices. This is possible by the same $<\kappa$-closure.

Now define the next **single** name for each $e$ over $C$.
On an argument $c$ in the assigned cylinder for $(i,d)$
use the node of the prescribed index at $l'$ interpreted
at $c$, provided it extends $u_e[c]$. Outside the cylinders
or if the extension check fails use the first enumerated
extension of $u_e[c]$ at $l'$. This is an unconditional
extension as a $C$-name. Below $p'$ all the intended switches
work and the tuple at $l'$ is exactly $(w'_i)$.
Further extensions preserve this success. No term ever has
to read the other Cohen generics to perform the switch.

After all $\kappa$ steps take the union names for the $h_e$.
For each formal tuple in (1) the conditions forcing it to
extend an earlier antichain member are dense below $p_*$.
The formal descriptions exhaust the whole level product
in the extension, since there are $<\kappa$ indices in
each such list and $P$ adds no new lists of that length.
Thus every guessed antichain as in 1.2 is bounded below
its sealing level. This proves the chain condition.

For distributivity, take fewer than $\lambda$ many maximal
antichains in the common-level product. All their nodes
together are bounded in height by the chain condition
and regularity of $\lambda$ in $L[G]$. Every tuple sufficiently
high extends a member of each antichain. This decides
simultaneously all entries of the corresponding name for
a short sequence of ordinals. Finally each normal binary
splitting tree with the chain condition has no cofinal
branch, since the immediate off-branch alternatives would
form an antichain of length $\lambda$. This finishes the
proof of the theorem.

### 1.4. Uniformity at countable heights in a later model

The system may be defined canonically in $L$ from $\kappa$.
Here are details relevant if it is to be recognized by
quantification over real codes after $\lambda$ has become
countable. Use codes in $H_{\lambda^+}^L$ for all of the
construction. A name in the recursion for a node of length
$\beta<\lambda$ is represented simply by the Boolean
truth values of its bits in the completion of $C$. Equivalently
use the set of pairs of bits' indices and conditions forcing
a one. The levels are lists of these names. Checking the
earlier product, the named antichain, and normal extensions
in 1.2 and 1.3 uses only such codes and ordinary bounded
forcing calculations. In particular, $C$-genericity of
a proposed $P$-name is checked against the ground dense
subsets of $C$, all of which are available there. All clubs
and subsets required to check the diamond sequence are
also there, individually. Neither a set of all subsets
of $\lambda$ nor a satisfaction predicate for $L$ is needed.
GCH and condensation in $L$ identify $H_{\lambda^+}^L$
with $L_{\lambda^+}$.

More explicitly, use as the local instructions 'choose the
$L$-least code satisfying the indicated bounded checks',
with the diamond check quantifying over the individual
subsets of $\lambda$. At limits choose the canonical names
for the branch levels by taking the least surjective list
of hereditarily small node codes for the forced level.
The bounded checks include closure at limits of cofinality
$<\kappa$; all names for a sequence of that length of earlier
nodes can be coded by fewer than $\kappa$ lists of Boolean
values of size at most $\kappa$ each. Lists of length
$\kappa$ used in a sealing step likewise have hereditary
size at most $\kappa$. Thus the same instructions are
correct in $L_{\lambda^+}$ and in larger correct constructible
levels, since the relevant powersets and all possible
smaller witnesses in the $L$ order are available. This
gives a fixed first-order verification on a countable
coded constructible level when $L_{\lambda^+}$ is countable.
It is separate from verifying that a claimed level is
high enough.

## 2. Full high products and selected intermediate models

Here the primary indices can be countably many even at
a single $\kappa$. This is useful when earlier reals have
just been made countable by a smaller forcing. Continue
over $L$ with the notation of §1.

### 2.1. One full block

Fix an index set $I$ of size strictly below $\kappa$, in
$L$. For example use $I=\omega$. Force first with the
full product $P=C^I$ and write $(b_i:i\in I)$ for the
Cohen generics. This forcing has size $\kappa$, is
$<\kappa$-closed and makes the $b_i$ pairwise inequivalent
modulo bounded changes. For the latter, one can force a
fresh disagreement above each prescribed bound.
In $L[\vec b]$ force with the full product
\[
               R=\prod_{(i,e)\in I\times E} T_e^{b_i}
\]
and write $v_{i,e}$ for its branches. Let $Q=P*\dot R$.
We can use arbitrary subsets of $I\times E$ in $L[\vec b]$
as factors. In the application the first forcing $R$ uses
**all** coordinates. A later selection using new reals
is made by taking an intermediate model.

The two-step forcing is $<\kappa$-closed on its usual
name presentation. Indeed the first forcing forces each
factor still $<\kappa$-closed by 1.1 and hence the same
for their full product. It preserves $\kappa$ and $\lambda$.
The second step adds no new subsets of $\kappa$ by clause 3.
There is a dense presentation of $Q$ of size $\lambda$.
Pass to common-level tuples, then strengthen the first
condition to decide the level and the $<\kappa$-long
tuple of ground enumeration indices. This last operation
uses closure of $P$ and $\kappa^{<\kappa}=\kappa$ in $L$.
The resulting second-step names are evaluations of the
single-coordinate names of §1. The standard closed
presentation may also be kept when applying closure
arguments. Size estimates then refer to density.

### 2.2. Exactness, including non-coordinate Cohen sets

Write $N=L[\vec b]$. If $b\in N$ is any $C$-generic
over $L$ and $e\in E$, the product of the indicated
trees for $J\subseteq I\times E$ in $N$ adds a branch
through $T_e^b$ exactly if
\[
                    \exists i\quad (i,e)\in J,\quad
                                  b\oplus b_i\in D.               \tag{4}
\]
Indeed if (4) holds, the equality of trees in §1 suffices.
Otherwise the product with one further coordinate
$T_e^b$ has the $\lambda$-chain condition, by the same
theorem, now applied to the possibly non-coordinate
generic $b$. As a consequence the initial product forces
$T_e^b$ still to have that chain condition. A forced
antichain of length $\lambda$ would give an antichain
of that length in the two-step forcing, equivalent to
the product. A cofinal branch would yield precisely such
an antichain by taking the immediate off-branch alternatives.
This proves (4). It is important that this proves
nonexistence of *any* cofinal branch, not just failure
of genericity for one proposed branch. It also applies
when $J$ is empty.

Moreover the same test accounts for every $b$ that can
be Cohen over $L$ in the product extension, because the
secondary forcing adds no subsets of $\kappa$. This
reason for using fewer than $\kappa$ simultaneous labels
is independent of the sealing calculation itself.

### 2.3. Homogeneity preserving the individual degrees

For any two conditions in $Q$ there is an automorphism
of the forcing, or of its separative completion, sending
the first to a condition compatible with the second. It
can be chosen to act on generic objects in the form
\[
  b'_i=b_i\oplus d_i,\qquad
  v'_{i,e}=v_{i,e}\oplus a_{i,e}(b'_i),                           \tag{5}
\]
where $d_i\in D$ and the $a_{i,e}$ are $C$-names over $L$
for padded differences of two nodes at the same level in
the indicated tree. The list of instructions is in $L$.
In particular
\[
             L[b'_i,v'_{i,e}]=L[b_i,v_{i,e}]                     \tag{6}
\]
for each single channel, and the same conclusion holds for
any ground-specified list of channels. In (6) no other
primary or secondary generic is used to make the change.

To see this, first refine both conditions to the dense
presentation in 2.1. Use a ground tuple of bounded
translations to make the two primary conditions compatible.
By clause 2 of §1 the second-step forcing is unchanged
as an actual poset when the arguments are translated.
Thus the translations lift, leaving the secondary branches
as actual binary sequences unchanged. The translated node
in each coordinate is now a single-coordinate name at
the translated argument, obtained by first undoing the
bounded translation when evaluating the old name.
Compare this node with the corresponding node from the
second condition. Use their restrictions at the shorter
of the two heights to form the padded difference.
It is a function of this one primary argument and the
ground instructions. By clause 1 of §1, XOR by that
difference is a forced automorphism of the tree making
the two nodes compatible. The product of these automorphisms
lifts to the two-step iteration while fixing the first
step. For clarity, if one works modulo forcing equivalence
of names, apply the forced automorphism to a name for a
second-step condition and its forced inverse to invert it.
For the primary translation use the induced translation
of names. This gives the asserted automorphism after
passing to the separative completion.

Every ground permutation of $I$ also lifts, by relabeling
the corresponding coordinates in both steps. One can
first apply such a permutation, then do the above
compatibility adjustment. In a ground full-support product
over many different heights the same argument works
coordinatewise with the **same** requested permutation of
the primary labels at every height. The data for (5) are
then one ground list, so (6) holds for the *whole sequence*
of high objects for an individual channel. This observation
is about those high objects. It does not automatically
give the same invariance for a subsequent real coding
forcing.

### 2.4. A selection not in the ground model

Let $U=N[(v_{i,e})_{i,e}]$ be the full extension. For
$r=(i,e)$ write $U^{-r}=N[(v_s)_{s\ne r}]$. Let $W$
be a further extension in which there are transitive
models $W^{-r}\supseteq U^{-r}$ such that

* every $C$-generic $b$ over $L$ in $W$ already belongs
  to $N$;
* for every $r=(i,e)$, $T_e^{b_i}$ has no cofinal branch
  in $W^{-r}$;
* in $W$ the trees $T_e^b$ for $b\in N$ Cohen over $L$
  whose pairs $([b]_D,e)$ are not represented in the
  full product still have no cofinal branch.

Take any $F\subseteq I\times E$ in $W$, possibly new.
Suppose $F\in W^{-r}$ whenever $r\notin F$.
Then the submodel
\[
            L[\vec b,F,(v_r)_{r\in F}]
\]
has exactly the positive answers (4) with $J=F$. Indeed
it is contained in $W^{-r}$ separately for every
$r\notin F$. Distinct primary classes imply that each
omitted pair can be checked by removing just that one
coordinate. The same upper bound on positive answers
holds for any submodel contained in all the indicated
$W^{-r}$. It needs only the appropriate actual branches
to obtain the matching lower bound.

These hypotheses hold, for example, after any independent
ground forcing $B$ of size $<\kappa$: take
$W=U[H]$ and $W^{-r}=U^{-r}[H]$, where $H$ is
$B$-generic. We use the elementary fact that if an ordinal
$\rho$ has cofinality greater than the size of a forcing,
the forcing cannot add a new subset of $\rho$ all of whose
proper initial segments are old. Indeed, in the extension
for every $\xi<\rho$ some condition in the generic decides
the initial segment at $\xi$ as a ground object. One
condition works at unboundedly many $\xi$, since the
forcing preserves cofinalities above its size. The union
of what it decides is in the ground. Apply this to all
new candidates for $C$-generic $b$ over $L$, whose every
proper initial segment lies in $L$, and to putative new
branches through old trees at $\lambda$. Then use 2.2
in the corresponding full or single-deletion model.

In particular when $F=\{(i,(k,x_i(k))): i,k<\omega\}$
for an enumeration $(x_i)$ appearing in the independent
small extension, the reals read by
\[
       \exists b\text{ Cohen over }L\
       \forall k<\omega\quad
       T_{(k,x(k))}^{b}\text{ has a cofinal branch}               \tag{7}
\]
are exactly the listed reals in the indicated selected
model. As soon as one bit is witnessed, $[b]_D$ equals
a unique $[b_i]_D$, so (7) does not permit changing the
primary label between different digits. This solves the
mixing issue within one high block. Using later real
coding must preserve the negative conclusions at arbitrarily
high blocks. In particular the small-forcing clause above
does not by itself apply to an arbitrary forcing of size
larger than $\kappa$.

## 3. Sharpness for ordinal definability and the infinity hierarchy

**Relative consistency theorem.** Starting in $L$, the preceding
high forcing gives a model of ZF with a parameter-free first-order
definition of a countable partition of $R$ into countable sets.
The membership relation and its complement on $\omega\times R$
are both projections of $\infty$-Borel relations with constructible
codes. Thus the partition is $\Delta^\infty_1$ in the model.
It has no single $\infty$-Borel code by F.3. The model may also
be taken to satisfy $V=L(\mathcal P(\lambda))$ for a fixed ordinal
$\lambda$.

The positive statement is about projection over subsets of a
large ordinal. The projective impossibility theorem uses projection
over reals. This distinction lets us stop at the level of the high
trees, with no reshaping or real coding of their branches.

### 3.1. Forcing and the family of permitted parameters

Use the notation of the appendix from now on, so $\kappa$ denotes
the high regular cardinal, not the $\omega_1$ of A–F. In $L$ set
$$
\delta=\aleph_\omega,\qquad \kappa=\delta^+,\qquad\lambda=\kappa^+.
$$
Use §2.1 with $I=\omega\times\omega$ and relabel $E$ by
$\omega\times\omega\times 2$ via a fixed bijection. Write
$b_{n,i}$ and $v_{n,i,e}$ for the resulting high objects.

Independently define a finite-support product $P$ of collapses
by recursion in $L$. Given $P_{<n}$ let
$$
\mathcal N_n=\mathcal P(P_{<n}\times\omega)^L,\qquad
P_n=\operatorname{Fn}(\omega,\mathcal N_n,{<}\omega).
$$
Its generic $h_n$ is a surjection from $\omega$ onto $\mathcal N_n$.
For $\sigma\in\mathcal N_n$ read
$$
r_\sigma(h_{<n})=\{k:\exists t\in G_{<n}\ ((t,k)\in \sigma)\},
$$
where $G_{<n}$ is the filter induced by $h_{<n}$. These names
include a name for every real of the corresponding extension.
By GCH, $|P_n|^L=\aleph_{n+1}^L$ and $|P|^L=\delta<\kappa$.

Work in the full ZFC extension
$$
U=L[\vec b,\vec v,h]
$$
by $Q\times P$, where $Q$ is the full high block. Put
$$
R_n=R\cap L[h_{<n}],\qquad R_\infty=\bigcup_n R_n,\qquad
x_{n,i}=r_{h_n(i)}(h_{<n}).
$$
For each $n$ the list $(x_{n,i})_{i<\omega}$ enumerates $R_n$
with repetitions. A real coding this particular list already
belongs to $R_{n+1}$. For $x\in R_\infty$ put
$m(x)=\min\{n:x\in R_n\}$. For $x=x_{n,i}$ put
$$
u_{n,i}(k)=v_{n,i,(m(x),k,x(k))}.
$$
Call exactly these high branch coordinates selected.

Let $\mathcal W$ be the set of tuples $(n,m,x,b,w)$ for which
there exists $i$ satisfying all the following conditions.

* $x=x_{n,i}$ and $m=m(x)$.
* $b=b_{n,i}\oplus d$ for some $d\in D$.
* $w=(w_k:k<\omega)$ and $w_k$ is a cofinal branch of
  $T^b_{(m,k,x(k))}$ for each $k$.
* $w\oplus u_{n,i}\in L[b,x]$, with componentwise XOR.

The index $i$ is omitted from the tuple. Every selected tuple
itself is permitted, by taking $b=b_{n,i}$ and $w=u_{n,i}$.
Closure under the indicated changes will preserve the aggregate
under automorphisms. Restricting changes of the entire sequence
to $L[b,x]$ ensures they cannot record unrelated reals of $U$.

Let $X$ be the transitive closure of $\{R_\infty,\mathcal W\}$,
including both objects. Set $M$ equal to the class of sets in
$U$ hereditarily definable over $U$ from ordinals and finitely
many individual members of $X$. This is the usual relative HOD
model of ZF. Here $X$ itself is definable from the two displayed
parameters, so the defining class and its relativization for the
ZF axioms use allowed parameters. Transitivity of $X$ puts every
member of $X$ in $M$.

### 3.2. No new reals in M beyond the finite collapse stages

For $l<\omega$ split both forcings at row $l$. The high forcing
factors into a product of its two blocks. To verify the factoring,
use the dense presentations of §2.1. Each second-step tuple can
be put on a common level with a fixed ground tuple of indices.
This gives single-coordinate names for every node. Each of the
two groups then uses only the primary forcing of its own group,
and comparisons of such names are computed on that factor alone.
Conversely two such conditions can be extended to a shared level
and fixed index lists on the two sides. Thus the dense orders on
the two descriptions agree.

Write $U_{<l}$ for the extension by both head factors. Its reals
are precisely $R_l$. Force first with the high head, which is
$<\kappa$-closed in $L$. It adds no subsets of
$P_{<l}\times\omega$. Consequently all the names for reals
needed in the lower head forcing already occur in $\mathcal N_l$.

We verify weak homogeneity of the joint tail over $U_{<l}$,
preserving $R_\infty$ and $\mathcal W$ setwise. Given two tail
conditions, first use automorphisms of the low product. Start
with the identity on $P_{<l}$. At row $n\ge l$, the already
specified automorphism $\pi_{<n}$ induces the permutation
$\sigma\mapsto(\pi_{<n}\times\mathrm{id})[\sigma]$ of
$\mathcal N_n$. Apply it to the values of the condition at
row $n$ and permute their positions by a finite permutation
$\rho_n$ of $\omega$ so that the changed domain is disjoint
from the second condition's domain. The recursion gives one
automorphism in $L$. The permutations $\rho_n$ may be chosen
trivial except at finitely many rows. Under this change $R_n$
is preserved for all $n$, and the new $x_{n,\rho_n(i)}$ is
exactly the old $x_{n,i}$. The permutation of name values
cancels the change in the earlier generic filter.

On the high tail first permute the primary labels by
$(n,i)\mapsto(n,\rho_n(i))$. Apply §2.3 to adjust the resulting
condition to compatibility with the second high condition.
The Cohen changes are bounded. For one fixed label, the change
of its entire family of branches is a tuple of functions of
the one Cohen argument with a list of instructions in $L$.
For the selected subtuple the difference thus belongs to
$L[b_{n,i},x_{n,i}]$. This model is unchanged by the bounded
Cohen translation. The tree at every shifted argument is equal
to the old tree. Therefore membership in $\mathcal W$ is
preserved in both directions. The automorphism fixes the head
and has made the two tail conditions compatible. This reasoning
uses ground automorphisms on ground tail conditions, so it
remains valid after the head extension.

Every member of $X$, other than the two aggregate parameters,
belongs to some $U_{<l}$. For a tuple in $\mathcal W$ this
follows from the last clause defining it, taking $l>n$.
For any finite list a common such $l$ suffices. A real definable
in $U$ from those parameters, the two aggregates and ordinals
then belongs to $U_{<l}$. For every bit, opposite decisions
on the tail would contradict the compatibility just proved.
The forcing relation in $U_{<l}$ thus computes the real there.
This proves
$$
                       R^M=R_\infty. \tag{8}
$$
In particular every $R_n$ has an enumeration in $M$ because
the real coding it belongs to $R_{n+1}$.

### 3.3. No omitted branches in M

For an omitted coordinate $r=((n,i),e)$ use the extension
$U^{-r}$ with all primary generics, all secondary generics
except $r$, and the same low generic $h$. It contains
$R_\infty$ and $\mathcal W$ as sets. Indeed the selection
is determined by $h$ and hence available there. Each selected
tuple uses only retained branches. All allowed changes from
$L[b,x]$ are available there, and the tree tests for these
tuples are absolute. Thus $X\subseteq U^{-r}$.

The remaining forcing from $U^{-r}$ to $U$ is the single tree
$T_e^{b_{n,i}}$. This follows from the full product of the
secondary coordinates over $L[\vec b]$ and the independent
ground forcing $P$. The remaining tree is a ground poset of
$U^{-r}$ and weakly homogeneous there, by padded differences
of initial segments. Therefore every set of ordinals in $M$
belongs to $U^{-r}$, since each allowed parameter belongs
to $U^{-r}$ and opposite decisions of any ordinal membership
would be incompatible with homogeneity. In particular no
branch through the omitted tree belongs to $M$, by §§2.2–2.4.
This holds separately for every omitted coordinate.

Every $b$ in $U$ that is $C$-generic over $L$ belongs to
$L[\vec b]$, and branches at unrepresented pairs
$([b]_D,e)$ are absent even in $U$, by §§2.2 and 2.4.
The smallness of the whole low product, of size $\delta<\kappa$,
is used here.

### 3.4. Reading the partition

In $M$ define $\Psi(m,x)$ by
$$
\exists b\in 2^\kappa\ \exists w\in (2^\lambda)^\omega\
\left[b\text{ is }C\text{-generic over }L\ \land\
\forall k<\omega\ \ w_k\text{ is a cofinal branch of }
T_{(m,k,x(k))}^{b}\right].
$$
For $x\in R_\infty$ and $m=m(x)$ the whole witnessing tuple
is present by §3.1. Conversely if $\Psi(m,x)$ holds, the first
bit test and §3.3 imply $b=b_{n,i}\oplus d$ for a unique
primary index $(n,i)$ and some $d\in D$. The tree at this
argument is the actual coordinate tree for every $k$. Every
tested coordinate must be selected by §3.3. Hence
$m=m(x_{n,i})$ and $x(k)=x_{n,i}(k)$ for all $k$.
In particular $m=m(x)$. This proves
$$
          M\models\Psi(m,x)\quad\Longleftrightarrow\quad
          x\in R_m\setminus\bigcup_{j<m}R_j.
$$
These sections are countable by (8) and exhaust $R^M$. Every
section is nonempty. For $m>0$ a new real in $R_m$ can be
obtained by partitioning $\mathcal N_{m-1}$ into two nonempty
ground pieces and reading which piece contains each successive
generic value. For $m=0$ use a constructible real.

All ingredients can be fixed without parameters by the
canonical construction in $L$ and its indicated cardinals.
Equivalently for the complexity calculation, fix as constructible
parameters the list of all dense sets of $C$ in $L$ and the
node bit names of §1. Checking that $b$ meets each listed dense
set is an ordinal-indexed Boolean combination of cylinder tests.
For every $\beta<\lambda$ compare $w_k\restriction\beta$ to
one of the enumerated nodes at level $\beta$ by its bit name
evaluated at $b$. This again uses only ordinal-indexed Boolean
combinations of cylinder tests. The simultaneous pair $(b,w)$
can be coded by a single subset of $\lambda$ using a fixed
constructible pairing. This supplies an $\infty$-Borel code
for the matrix and an $\infty$-analytic definition for $\Psi$.
On the given domain the complement is equivalent in $M$ to
$\exists m'\ne m\ \Psi(m',x)$, another such projection.
The same argument gives both sides $\Sigma_1$ definitions over
$M$ from the fixed constructible data. The complementarity
assertion is internal to the constructed model. It need not
persist in a further outer model.

Finally take $N=L(\mathcal P(\lambda))^M$. This inner model
has the same subsets of $\lambda$, hence the same reals,
the same individual enumerations and the same simultaneous
witness codes. All constructible data and the bounded tests
agree. The partition and its two definitions therefore persist
in $N$, which itself satisfies $V=L(\mathcal P(\lambda))$.
This proves the claimed separation.
