# A mixed iteration for the leading-existential binary problem

All models in this note satisfy dependent choice. Write
$R=2^\omega$, $\nu=\omega_1$ and $\mathsf U_n$ for the existence
of a free ultrafilter on $V_{\omega+n}$.

## 1. The remaining prefix

Consider the language
$$
 \forall A\subseteq R\ \exists B\subseteq R\
             \exists x\in R\ \forall y,z\in R\
                           \theta(A,B,x,y,z),                 \tag{1}
$$
where $\theta$ is arithmetic and predicate queries are at the
displayed variables. The argument also allows a nonempty block
in place of $x$, and primitive predicate equality if desired.
Its conservativity threshold over $\mathrm{ZF}+\mathrm{DC}$ is
either $3$ or $4$. A $\mathsf U_3$ result in either direction
would decide it. See [the two-variable table](binary-polarity-dec14.md)
for the surrounding fragments.

Here is the lower bound $3$. Use as a static projective
condition $P(C)$ the first two requirements of
[the $\mathsf U_2$ separation](dc-u2-lower-dec14.md).
Require $\omega_1^L=\nu$ and a cover of $R$ by sets
$R_i$ for $i<\nu$, with each $R_i\subseteq L[u]$ for some
individual real $u$. With a nice set meaning a set of reals
invariant under finite changes and choosing exactly one of
each complementary pair, the assertion
$$
               \forall C\subseteq R\quad
               [\neg P(C)\ \lor\ \exists B\ B\text{ nice}]
                                                            \tag{2}
$$
is a consequence of $\mathsf U_2$ and fails in a model of
$\mathrm{ZF}+\mathrm{DC}$. Indeed without a nice set there is
no free ultrafilter on $\omega$, so every ultrafilter is
countably complete, hence principal on $\nu$ by the
constructible injection $\nu\to R$. An ultrafilter on
$\mathcal P(R)$ must agree with its pointwise limit on
each $R_i$ almost everywhere, since $R_i$ separately has
size at most $\nu$. Taking the least failing $i$ gives
agreement almost everywhere on all of $R$.

To put (2) into (1), allow $A$ to code $C$ and a proposed
truth table certifying $P(C)$. One value of a tag on $x$
requires a false root or a wrong clause. This is an
$\exists x\forall y$ test with arithmetic matrix by
[the local truth-table argument](binary-equality-dec14.md).
The other tag requires the binary test of niceness on $y,z$.
For a true $P(C)$ the actual truth table exists, so the
translation is equivalent in both directions. This works
for **any** static projective condition $P(C)$.
The upper bound $4$ follows from the general third-order
upper bound. Over bare $\mathrm{ZF}$ even the shorter prefix
$\exists x\forall y$ has threshold $4$.

In the rest of this note we strengthen the static condition
that can be used in (2). The new clauses force **every
wellorderable family of reals to be bounded in the cover**
whenever a nice set is absent. The model will also have
$\mathcal P(\nu)$ a surjective image of $R$. This last
property in the constructed model is separate from the
projective transfer statement.

## 2. The static strengthening

Use increasing pieces $R_i$ exhausting $R$, with $i<\nu$.
Let $b(y)$ be the first $i$ with $y\in R_i$ and let
$D_i=\bigcup_{j<i}R_j$. Require closure of every $R_i$
under complements and finite changes. Add to $C$ a relation
$T(y,r)$ such that for every $y$ the section at $y$,
restricted to $D_{b(y)}$, is nice there. For $b(y)=0$
nothing is required. These are static projective tests
using real codes of countable ordinals and the usual tagging.

If $X$ is a wellorderable set of reals unbounded in the
pieces, fix a wellordering of $X$. For each $r$ take the
first $y\in X$ with $b(y)>b(r)$ and use $T(y,r)$.
Modification or complementation of $r$ does not change
$b(r)$, so this gives a nice set. In particular, in the
absence of a nice set every subset of $\nu$ has all its
countable initial segments coded by members of some one
$R_i$, using the first constructible codes for countable
ordinals.

## 3. The forcing

We give a relative consistency proof over $L$.
All occurrences of $\nu$ in the definition refer to
$\omega_1^L$. The verification below proves preservation,
without assuming it in the recursion.

Use an iteration of length $\nu$. Let $W_i$ denote the full
choice model before row $i$, so $W_0=L$. For the construction
write $R_i=R^{W_i}$. A row consists of the following parts.

* A countably closed assignment order $T_i$ in $W_i$,
  described below, trivial for $i=0$.
* Independently of $T_i$, in $W_i$ take the order $C_i$
  of countable partial functions from $\nu\times\nu$ into
  $\mathcal P(\nu)^{W_i}$, ordered by extension. Its
  column $c$ yields a list $h_{i,c}$ of length $\nu$
  covering that power set. Code the membership table by
  $S_{i,c}\subseteq\nu$ using constructible pairing.
* A finite-support product $Q_i$ with one factor for each
  $c<\nu$, depending only on the corresponding column
  of $C_i$. A factor is the product of Cohen forcing for
  $g_{i,c}\in2^\omega$ and almost disjoint coding of
  $S_{i,c}$ by $z_{i,c}\in2^\omega$. Fix an almost disjoint
  family $(a_\xi:\xi<\nu)$ of infinite subsets of $\omega$
  in $L$, for example the finite prefixes of the first
  constructible codes of countable ordinals. A coding
  condition has a finite binary stem $t$ and finite
  $F\subseteq\nu$. Extension enlarges $F$, lengthens $t$,
  and puts no new ones on $\bigcup_{\xi\in F\cap S_{i,c}}a_\xi$.
  Inactive restraints are permitted. By density,
  $\xi\in S_{i,c}$ iff $z_{i,c}\cap a_\xi$ is finite.

The first two parts together are the even component of a
row, the third is the odd component. Allow countable support
on even components and **finite** support on odd components
across the iteration. Use names total at each prefix, with
the trivial value as default when necessary. Prefixes are
complete, since later names can be retained when strengthening
a prefix.

We now specify $T_i$.

For $i=k+1$, use the actual column subextensions
$$
        W_k[c:c\in s]\qquad(s\in[\nu]^{\le\omega}\cap W_k)
$$
adjoining the collapse and odd parts on columns in $s$ at
row $k$, excluding $T_k$. These subextensions are well
defined by the direct product splitting of that row
across any ground partition of the columns. For a real
$y\in R_{k+1}\setminus R_k$ let
$$
          \mathcal S_y=
          \{s\in[\nu]^{\le\omega}\cap W_k:
                              y\in W_k[c:c\in s]\}.         \tag{3}
$$
This definition is a set computation in $W_{k+1}$ with
the preceding forcing data. For example evaluate all nice
names for reals from the appropriate subforcing. It is
nonempty. The even part adds no countable sequences of
ordinals and the odd product is ccc by finite supports and
the same-stem test. Thus a nice name for the real in the
odd product consists of a countable list of finite
conditions and signs from $W_k$. Evaluation involves only
the specified countably many columns. The family (3)
is closed under finite intersections, since the intersection
of two column subextensions is the subextension on their
common columns. For reals this follows at once by factoring
out the common columns and using that, over a product of
two independent forcings, two names on opposite factors
forced equal must agree with a ground real. The empty set
is not in (3). In particular if $\{c\}\in\mathcal S_y$
then (3) is exactly the principal family of supports
containing $c$.

The conditions in $T_{k+1}$ are countable partial functions
on the set of all families (3) with values in the set of
nice subsets of $R_k$ belonging to $W_k$. This last set
is nonempty by choice in $W_k$. The generic total function
assigns its value at $\mathcal S_y$ to $y$.

For nonzero limit $i$ use countable partial functions on
$R_i\setminus D_i$ with values nice subsets of $D_i$
in $W_i$. Assign the value at $y$ itself. Both assignment
orders are ordered by extension and countably closed.

Thus in the full extension the assigned relation at each
$y$ is nice over $D_{b(y)}$. We use the same letter $T$
for the resulting relation and not the sequence of hidden
column presentations.

## 4. Conditions which read real names

We give details of a pure extension argument. A condition
is normalized if all odd entries are fixed finite data.
These conditions are dense. Decide the last undecided odd
entry in the prefix before it, strengthen there, and replace
the entry by the determined finite datum. Any remaining
undecided odd entry is strictly earlier, and there is no
infinite decreasing sequence of ordinals.

Call a strengthening pure if it keeps the odd entries
literally unchanged. Countably long pure descents have
pure lower bounds with even entries the unions below the
corresponding lower prefixes, and trivial values outside
these prefixes.

**Reading lemma.** Given a normalized $p$ and a dense
set of normalized conditions below it, there is a pure
strengthening $p^*$ and a countable predense list $(d_n)$
from the dense set below $p^*$. Furthermore, for each $d_n$
and even coordinate $e$, the condition $p^*$ carries
the following instruction at $e$. Whenever its own
prefix is in the generic and the prefix of $d_n$ is
also in it, its even entry extends $d_n(e)$.

Here “predense list below $p^*$” means that every extension
of $p^*$ is compatible with some member of the list. The
listed conditions need not extend $p^*$.

**Proof.** At step $\alpha$ take a pure strengthening
$p_\alpha$ of $p$, taking pure bounds at countable limits.
Stop when the earlier list is predense below $p_\alpha$.
Otherwise take $d_\alpha\le p_\alpha$ in the dense set
incompatible with every earlier listed condition.
Install each even entry of $d_\alpha$ conditionally
on its preceding prefix lying in the generic, and keep
the $p_\alpha$-entry as default. This is a pure strengthening
as claimed. Later pure steps preserve the instruction.

If the recursion ran for $\nu$ steps, apply the finite
$\Delta$-system lemma to the sets of odd column positions
$(i,c)$ in the list. Thin to equal Cohen and coding stems
on their common finite root. For $\alpha<\beta$ in the
thinned set, build an extension of $d_\alpha,d_\beta$
recursively using $d_\beta$'s even entries. At every
even stage the prefix already built extends the
$d_\alpha$-prefix, so the installed instruction applies.
At odd positions take unions of restraints at equal stems
and keep the unique entry elsewhere. This contradicts
incompatibility. $\square$

The reading lemma applies to every prefix. Applied successively
to the values of a name for an $\omega$-sequence of ordinals,
it gives a single pure extension and countably many ground
possibilities for each entry. Hence $\nu$ is preserved, and
every real in the final extension occurs in a bounded prefix.
For the latter, the countably many listed bit decisions use
only boundedly many coordinates and their truth is determined
by the corresponding prefix generic. These bounds work
below a dense set of conditions.

For a real name over a prefix of length $\lambda$, call a
condition reading the name if it carries these instructions
for predense lists deciding all its bits. The odd support
of a reading is the countable union of the odd column
positions on those lists. All readings used below belong
to $L$.

## 5. Two disjoint readings

Suppose $p,q$ read names for reals $u,v$ over a prefix
of length $\lambda$ and force that their reals first occur
there. Assume $m<\lambda$ and that the odd supports of
the readings are disjoint on rows $\ge m$. Then no
condition below both can force $u=v$.

At $\lambda=k+1$, over $W_k$ the value $u$ belongs
to the extension on the row-$k$ columns in the reading.
Indeed for each listed decision $d$ one checks membership
of $d\restriction k$ in the prefix generic and membership
of the last odd finite data in the indicated column filters.
Whenever these checks pass the even entry is automatic
by its installed instruction. The membership test in
the last odd product uses just the corresponding coordinates
and their own collapse columns. Thus (3) contains this
ground set of columns. The same holds for $v$, proving
the claim by the intersection calculation. In this
argument we also have the stronger conclusion that
$\mathcal S_u\ne\mathcal S_v$.

Suppose $\lambda$ is limit and $r\le p,q$ forces equality.
Choose $m\le k<\lambda$ past every odd position of $r$.
Work over a generic prefix through $k$ containing
$r\restriction k$. The remaining forcing below $r$
cannot decide all bits of $u$, since that would put
it in $W_k$. At some bit use opposite possibilities
for $u$ and $v$, using their forced equality. Take
respective listed conditions $d,d'$ deciding that bit
oppositely and compatible with these possibilities.
In particular both $d\restriction k$ and
$d'\restriction k$ are in the prefix generic. Take a
common extension there with $r\restriction k$.

Extend this condition through $\lambda$ by taking $r$'s
even entries and the unions of the two listed odd parts
at rows $\ge k$. These odd parts are disjoint by hypothesis
and $r$ has no odd entry there. At each even coordinate
the common prefix ensures both installed instructions
apply. This gives a common extension of $r,d,d'$, a
contradiction. The use of installed instructions is
essential. Disjoint column names by themselves need
not be independent at a countable limit.

## 6. Amalgamating the assignments

Use permutations of the columns of any row, acting together
on the collapse columns and the odd product. Also allow a fixed
ground bit mask on a Cohen real. These actions extend through
the iteration. Indeed every old model at a cut, as a class,
is unchanged after the corresponding change of generic.
A row permutation transports (3) by the same permutation
of indices, and a Cohen mask leaves each column subextension
unchanged. Use the induced bijection on the domains of the
next assignment order, transporting the value at the same
real argument. More precisely, as (3) is recomputed over
the moved presentation of the same old extension, the family
for each **fixed** $y$ has its indices relabeled, so transport
the old value along that relabeling. At a limit assignment
the domain consists of the reals themselves. All further
orders have the same definitions after this identification.
Applying the maps recursively to names gives the corresponding
isomorphisms on the iteration, modulo forced equality. They
preserve the names of $R$, of each earlier real sort, and
of the resulting relation $T$ up to forced equality.
The maps preserve the reading instructions and send the
odd supports of readings to their permuted supports.

Here are details on simultaneously accounting for all the
assignment domains of one condition $p$. They apply also
to just the rows $j>i$ for a specified starting cut $i$.
For an entry of $T_j$ in $p$, work first in the prefix of
length $j$. Name an enumeration of its countable domain
with dummy places allowed. For each actual place take a
name for a real of birth $j$ giving that domain element.
For a limit this real is the domain element, and for a
successor use (3). All choices of names here are made in
the constructible ground using the forcing theorem.

For each place, conditions in that prefix deciding it
empty or supplying a reading of the named real, forced
to have birth $j$, are dense below the prefix of $p$.
Apply the reading lemma to this dense set. The result
is a pure strengthening of the prefix and a countable
predense list of possible readings for this place,
including possible empty decisions. Record all their
odd supports. A pure change of a prefix can be used in
the whole iteration simply by retaining the later names.

Process all places of all relevant entries of $p$ by
countably many pure changes and take a pure bound. Repeat
this operation through $\omega$ rounds, each round handling
all entries in the current condition. Take the final
lower bound $p^*$ by the unions described in Section 4.
Thus every domain element of each relevant entry of
$p^*$ occurs at a finite round and has a reading in its
recorded list whenever that entry is evaluated under
the strengthened prefix. The union of all the recorded
odd supports is a countable ground set of positions.

Suppose two conditions have a common prefix through $T_i$,
including all rows strictly before $i$ and the assignment
part of row $i$. They may be normalized with a common such
prefix after strengthening, by alternately retaining the
stronger common prefix when normalizing the two tails.
Prepare the entries of $T_j$ for $j>i$ on both sides.
At each pure step on either side copy any pure strengthening
of the common prefix to the other side. At countable limits
use the same union on that prefix. This retains its equality.
Record also all column domains of the collapse and odd
positions of the final conditions on the rows $\ge i$.
For the collapse positions the domains may be names. They
are countable sets of pairs of ordinals, so the reading
lemma at each preceding prefix also bounds them by ground
countable sets after pure strengthening. Do this in each
of the same rounds, recording all bounds. At the final
union all positions are therefore accounted for.

Permute the columns of the second condition on the rows
$\ge i$ to make all these countable sets disjoint from
the corresponding first sets, row by row. Such permutations
exist in $L$. The moved condition and the first one have a
common extension. Check this recursively. At each $T_j$
with $j>i$ the two assignment domains are disjoint.
Otherwise in a prefix generic containing both prefixes
there are two actual readings from the recorded lists with
equal domain elements. For a limit $j$ this contradicts
Section 5 for the two reals of birth $j$. For a successor
$j$ this contradicts the stronger support-family
assertion there. The two assignments can thus be united.
The collapse and odd entries are on disjoint columns and
can also be united. As usual the union names use the
trivial value outside the required prefix.

We will need one variation. For a **single** prepared
condition and its image under a permutation, allow one
exceptional column $c$ on the first row $i$. Keep its index
fixed and flip a cofinite mask on $g_{i,c}$ outside the
finitely decided Cohen bits. Require in advance that the
$T_{i+1}$-entry contain the principal support family at
$c$ with a fixed $W_i$-value. This is possible by strengthening
before the preparation. The family exists by $g_{i,c}$
itself, and one may strengthen to decide the value by a
particular name from the prefix of length $i$, even if
some value was already assigned.

No conflict results in the collapse or odd parts of the
exceptional column. The earlier prefix is fixed, and only
the indicated Cohen bits move there. At $T_{i+1}$ a
common support family would contain two supports with
intersection at most $\{c\}$, so by (3) it has to be the
principal family at $c$. Its prescribed value is the same.
At $T_j$ for $j>i+1$, use Section 5 with the cut $m=i+1$.
Hence all later assignment domains are disjoint as before.
This proves the variation.

## 7. The inner model

Let $C$ code the real levels and $T$ and put
$$
                         M=L(R,C).
$$
Every real in the full extension occurs at a bounded prefix,
so the levels of $C$ exhaust $R$. Each $R_i$ is contained in
$L[z_{i,c}]$ for any one coding column of row $i$. The
real $z_{i,c}$ decodes the old power-set list by the
constructible almost disjoint family, and in particular
that list includes each old real viewed as a subset of
$\nu$. Thus $C$ satisfies the strengthened static condition.
The model has dependent choice: for a serial relation take
successive real witnesses in the full choice extension,
using at each step the least ordinal description admitting
a real input for a successor. The real coding the sequence
of inputs belongs to $M$, which can recompute the least
descriptions and recover the sequence. This uses the usual
finite relative definitions in $L(R,C)$.

If there were a nice set in $M$, a definition over a
relative set level would use $R,C$, ordinals and one
real parameter. Fix a name for this parameter in a bounded
prefix and a condition forcing the defining assertion.
Choose $i$ beyond these bounds. For any column $c$ at $i$
strengthen to decide membership of $g_{i,c}$ in the
defined set. Apply the exceptional-column variation of
Section 6. Its compatible image gives the same answer for
a real complementary to $g_{i,c}$ modulo finite changes.
All defining parameters are fixed, contradicting niceness.

There is also a surjection $R\to\mathcal P(\nu)$ in $M$.
In fact let $U\subseteq\nu$ belong to $M$, and represent
it by a relative definition with real input in $W_i$.
Using a default for unsuccessful definitions makes this
a total name for a subset of $\nu$. Section 6 shows
that the name is determined over the prefix through
$T_i$. Two opposite decisions compatible on that prefix
could be moved to compatible decisions by permutations
fixing the defining parameters. Thus $U$ belongs to the
extension through that prefix, hence to $W_{i+1}$. The
subset $U$ occurs on a list coded by a real at row $i+1$.
The fixed decoding of such reals, together with the
constructible codes of indices $<\nu$, gives the
surjection in $M$.

## 8. What this construction leaves open

The static statement alone proves boundedness of
wellorderable **real** families when there is no nice set.
A transfer asserting that every subset of $\nu$ is
represented in an arbitrary universe with the same $C$
requires additional work. For example specialization of
the unlisted old approximations would suffice for that
part. The other outstanding demand for a rank-three lower
bound is control of arbitrary sequences of traces
$B\cap R_i$ for $B\subseteq R$. At a successor step such a
trace can depend on uncountably many columns. The
countable-support calculation (3) was proved for reals
only. In particular this note does not assert the
rank-three exclusion from its static predicate.
