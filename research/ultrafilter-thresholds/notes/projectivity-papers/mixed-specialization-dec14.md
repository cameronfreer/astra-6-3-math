# Specialization outside the mixed iteration

This note extends [the mixed iteration](mixed-real-fusion-dec14.md).
Its purpose is to make capture of $\mathcal P(\omega_1)$ a
**transferable** consequence of a static predicate and the
failure of nice choice. All consistency assertions below are
relative to $\mathrm{ZF}$, using forcing over $L$.

## 1. The assertion

Write $\nu=\omega_1$ and $R=2^\omega$. There is a static
projective condition $P(C)$ on one predicate $C\subseteq R$
with the following properties.

* $P(C)$ and absence of a nice set are jointly consistent
  with $\mathrm{ZF}+\mathrm{DC}$.
* In any model of $\mathrm{ZF}+\mathrm{DC}$ with $P(C)$
  and no nice set, $\omega_1^L=\nu$, the reals are an
  increasing union of $\nu$ individually wellorderable
  levels of size $\le\nu$, and every wellorderable family
  of reals lies in one such level. There is a
  **uniformly decoded** surjection $R\to\mathcal P(\nu)$.

We use niceness in the sense of invariance under finite
changes and opposite values on complementary reals. As
in the prior note, the assertion
$\forall C[\neg P(C)\lor\exists B\ B\text{ nice}]$
has a presentation with prefix
$\forall A\exists B\exists x\forall y,z$ and arithmetic
matrix in the unary membership language. The stronger
transfer here does not yet exclude a free ultrafilter
on $\mathcal P(\mathcal P(R))$.

In $C$ specify $\omega_1^L=\nu$ in the standard projective
way, using the first constructible real codes of countable
ordinals. Require increasing levels $R_i$ for $i<\nu$
exhausting $R$ and closed under complements and finite changes.
Write $D_i=\bigcup_{j<i}R_j$ and $b(x)$ for the first level
of $x$. Require a table $T(y,r)$ nice on $D_{b(y)}$ at each $y$.
As in Section 2 of the prior note this gives boundedness of
all wellorderable real families in the absence of a nice set.

Require furthermore that for each $i<\nu$ some real $w$
index the following data in $C$.

1. A list $(e_{i,w}(\xi):\xi<\nu)$ of subsets of $\nu$
   including all reals in $R_i$, viewed as subsets of
   $\omega\subseteq\nu$.
2. A natural-valued coloring, injective on chains, of the tree
   $$
    \left\{t\in 2^{<\nu}:
      \operatorname{code}(t)\in R_i,\ 
      (\forall \xi<\operatorname{lh}(t))\
                    t\not\subseteq e_{i,w}(\xi)\right\}.       \tag{1}
   $$

The list is given by a membership table, and $\operatorname{code}$
uses the first constructible wellorder code for the length
together with the bits on its field. These are fixed tests
on reals, with no test of actual surjectivity onto the power
set. Use tags to combine the tables. Read a list value for every
triple $(i,w,\xi)$, using default $\varnothing$ where necessary.
This gives a total map on reals by coding the inputs.

To verify the transfer, take $a\subseteq\nu$. The canonical
codes of its countable initial segments lie in one $R_i$.
Choose $w$ for this $i$. If $a$ is absent from the list,
take the club of closure points of the function taking
$\xi$ to one plus the first disagreement between $a$ and
$e_{i,w}(\xi)$. The corresponding initial segments of $a$
form an uncountable chain in (1), which is impossible.
Thus the map is onto. The individual cardinal bound on
$R_i$ follows from the same list without using niceness.

## 2. A preservation lemma

Let $M$ be a choice model, $S\in M$ a ccc poset and $\dot X$
an $S$-name for a set of reals. Suppose that in $M[S]$ there
is no continuous injection
$$
                         R^M\longrightarrow X               \tag{2}
$$
given by a continuous injection on the whole Cantor space.
Let $E\in M$ be countably closed. Then in the product
extension by $E\times S$ every subset of $\nu=\omega_1^M$
with all countable initial segments coded in $X$ belongs
to $M[S]$.

**Proof.** The poset $E$ preserves the ccc of $S$, since a
purported uncountable antichain could be decided point by point
on a descent of length $\omega_1$, taking lower bounds at every
countable limit. Moreover $E$ adds no countable sequences of
old objects. Consequently in $M[E]$ every $S$-name for a
countable binary sequence is equivalent to a name in $M$,
by countable antichains. This statement also holds below
any given $s\in S$, by using a default elsewhere.

Suppose $e_*\in E$ forces that $s_*\in S$ forces a new
subset $\dot b$ of $\nu$ of the given kind. The excluded
old subsets are the interpretations of a set of $S$-names
in $M$, for example the nice names for subsets of $\nu$.

Given $e_0,e_1\le e_*$ and $s\le s_*$, there are
$e'_j\le e_j$, an $s'\le s$ and an ordinal $\xi<\nu$
such that $e'_0,e'_1$ force opposite $s'$-decisions
about $\xi\in\dot b$. Otherwise for each $\xi$ consider
the conditions $t\le s$ for which some extension of
$e_0$ forces that $t$ decides this coordinate, with its
specified decision. These conditions are dense, and the
decisions are consistent. Indeed for any two compatible
ones an extension of $e_1$ and a common further $S$-condition
can decide that coordinate, and an opposite answer is
forbidden. The same comparison shows that below $e_1$
the coordinate must be given by this ground $S$-name below
$s$. Doing this for all coordinates gives an old $S$-name
for $\dot b$ below $(e_1,s)$, a contradiction.

Repeat this splitting calculation on a descending pair
of $E$-conditions, each time using an $s$ incompatible
with the earlier $s'$s if possible. Countable closure
and ccc terminate the recursion after countably many steps.
The resulting pair of conditions forces incompatible
prefixes below the **whole** $s_*$ in the following
precise sense. Increase the prefix length to a countable
ordinal above all chosen coordinates. Strengthen each
condition to specify an old $S$-name for this prefix.
The two names are forced by $s_*$ to disagree, by the
maximal antichain just constructed.

Apply this operation at every split of a binary tree in
$M$, increasing the common prefix lengths at each finite
level and prescribing the corresponding old $S$-names.
At the supremum $\delta<\nu$ of the lengths, the union of
the prefixes along a path defines a continuous injection
of Cantor space into the codes for subsets of $\delta$
in $M[S]$ below $s_*$. The prefix consistencies and
incompatibilities are forced by $s_*$, since old
$S$-names for countable sequences are being compared.
For each path in $M$ a lower bound in $E$ forces that
its union is the prefix of $\dot b$ at $\delta$. Its
code therefore belongs to $X$ already in $M[S]$.
Here membership of old $S$-names in an old $S$-name is
absolute for the product, by evaluating in the same
$S$-generic. This contradicts (2). $\square$

One may follow $E$ by an independent Cohen product with
finite conditions. Commute $S$ before the Cohen factor.
A Knaster poset adds no new branch through a ground tree
of height $\omega_1$, irrespective of its level sizes.
For completeness, suppose a condition forces a new branch
and use the square of the forcing below that condition. The two generic branches from a name for
a new branch differ densely in the square, by independence.
Below each diagonal condition $(p,p)$ take a pair of
extensions forcing an incompatibility at some height.
If the square is ccc, a countable maximal antichain of
such pairs gives a uniform bound on this height below
the starting square. A single condition deciding the
branch at that bound gives a diagonal contradiction.
The square of the Cohen product is ccc. Thus the same
branch conclusion holds in the enlarged extension.

## 3. The main iteration and the auxiliary posets

Use a mixed iteration $P$ as in Section 3 of the prior
note, with even parts countably closed, countable support
on even parts and finite support on odd parts. Here the
odd parts consist of **just Cohen reals** $g_{i,c}$ for
$c<\nu$, using finite partial binary functions.
All unmixed and mixed extensions used to define the
posets in this note are choice models. Write
$$
        M_i=L[G_{P_i}],\qquad W_i=M_i[G_{S_i}],
                       \qquad R_i=R^{W_i}.
$$
$S_i$ will be a finite-support iteration of ccc posets
computed in $M_i$ and coherent on prefixes. The full
outer forcing is $P_\nu*S_\nu$. The $W_i$ are its
specified intermediate extensions. $S_0$ is trivial.

In $M_i$ form the even part of row $i$ as a product
$C_i\times J_i$.

* $C_i$ is the countably closed collapse from the prior
  note, with columns $h_{i,c}:\nu\to\mathcal P(\nu)^{M_i}$.
  There is no almost disjoint coding here.
* $J_i$ is the countably closed assignment order specified
  in Section 5 below. It is not used to define the
  specialization at this same row.

We use a dense presentation of $S_i$ by finite literal
records. A position is a row $j<i$ and column $c<\nu$.
At that position the data are a finite map of ordinals
below $\nu$ to integers. There is a fixed ground coding
of all syntactically possible finite records by ordinals
below $\nu$, with the usual fixed pairing for finite
tuples. Legality is recursive. At a position the preceding
part must force that the displayed finite map is legal
in the indicated factor. The order is extension of the
literal records. This is a dense presentation by deciding
the last undecided finite entry and working toward earlier
positions as in the prior note.

Thus every subset of $\nu$ in $W_i$ is the evaluation of
an $S_i$-name coded by a subset of $\nu$ in $M_i$. Use a
table of pairs of an ordinal and a syntactic record,
interpreting the ordinal positively whenever an
indicated legal condition belongs to the generic.
For arbitrary tables ignore illegal records. Such names
suffice by taking all possible positive decisions.
Evaluate $h_{i,c}(\xi)$ as just such a table over $G_{S_i}$,
and call the result $e^c_i(\xi)$. This list covers
$\mathcal P(\nu)^{W_i}$. Neither the list nor the
specialization order defined from it uses the new
$g_{i,c}$'s.

For $i\ge1$ define the row of $S_{i+1}$ after $S_i$
to be the finite-support product, over $c<\nu$, of the
finite-condition specializing orders for the trees
$$
   \{t\in 2^{<\nu}:\operatorname{code}(t)\in R_{i-1},
       \ (\forall\xi<\operatorname{lh}(t))\
                              t\not\subseteq e^c_i(\xi)\}.
                                                               \tag{3}
$$
Represent a node by the first position in the list giving
its real code. Such a position exists since the list
covers the older model's subsets of $\nu$. Conditions
assign integers to finitely many nodes with comparable
distinct nodes receiving different values. At $i=0$ take
the row trivial. This recursive definition of the posets
uses the fixed $S_i$-names for $R_{i-1}$ and for earlier
stage objects, not the collection of all current reals
when a model is enlarged. At limits use the union of the
finite records from bounded stages.

## 4. Chain condition and lag

The following details justify the recursion in Section 3.
The pure reading lemma of the prior note applies to every
$P$-prefix as soon as the even components up to that point
are countably closed. Thus each prefix preserves $\nu$.
For any cut $i$ the tail of $P$ projects from the product
of a countably closed order in $M_i$ and the Cohen order
on the tail positions.

Here are details of that projection. Work in $M_i$ and
use the mixed-support tail. Recomputing its conditions
gives the same forcing up to a dense presentation as the
quotient by the prefix. Indeed a tail name can first be
restricted to a bounded support and have the finitely
many odd data fixed by strengthening in the prefix.
Every bounded initial interval of $\nu$ is countable
already in the ground. Translate each remaining row name
through the two-step prefix factorization, using the
ordinary recursive composition of forcing names, with
trivial entries outside the selected prefix cone. At limits
make these translations in the ground on the entire
bounded interval, using countable support on even names.
Conversely all ground conditions give such tail conditions.
This is the usual quotient proof, with the two support
bounds kept separately.

For each even coordinate use its term forcing, the set of
names forced legal by the top of its preceding tail,
ordered by forced extension. One can use Boolean-valued
representatives of bounded rank, or equivalence classes
of such names. The countable-support product of these
term forcings is countably closed by the forcing theorem,
since each coordinate is forced countably closed. Pair
this product with finite Cohen conditions. Interpret
the terms at their coordinates. A stronger mixed
condition can be lifted by making each of its even names
conditional on its own earlier prefix belonging to the
generic, keeping the original term elsewhere. These
conditional terms globally extend the old terms and the
Cohen part is simply strengthened. This proves the
projection. It is valid for every existing prefix.

We verify by induction on $j$ that $S_j$ is ccc in every
$M_\gamma$ already constructed with $\gamma\ge j$.
At a limit the finite-support ccc theorem applies to
the same posets at all earlier stages. At a successor
$j=i+1$, $i\ge1$, let $M=M_i$ and $S=S_i$ in Section 2.
The reals $X=R_{i-1}$ in $W_i$ are from the earlier stage.
The Cohen family added at the end of the main row $i-1$
is independent of $S_i$. Indeed $S_i$ is computed using
the collapse columns before that Cohen family, and requires
no new Cohen-dependent data. Therefore (2) fails to exist.
A real coding such an injection in $W_i$ would use only
countably many of these fresh Cohen columns, by the ccc
of the product. Choose another fresh column $g$. It is
a real in $M_i$, and its proposed image belongs to the
model before this column was added. The injection has
a Borel inverse on its image there, so $g$ would also
belong to that model. Equivalently recover its bits by the
disjoint compact images of the two successor cones.

By the projection and Section 2 every subset of $\nu$ in
$M_\gamma[G_{S_i}]$ whose countable initial segments have
codes in $R_{i-1}$ belongs to $W_i$. Indeed $S_i$ is the
same ground poset in this application, so use its generic
also in the product projecting onto the tail. The fixed
list $e_i^c$ covers all these old subsets. Consequently
(3) has no uncountable chain, since its union would be
one of the listed branches, impossible above the listing
index. In this inference the code of any shorter prefix
of a node lies in $R_{i-1}$, using the common constructible
codes of countable ordinals. The finite specializing
product is ccc by the branchless-tree specializing lemma
applied to the disjoint forest of the trees (3), exactly
as in [the finite-row proof](anonymous-paper/anonymous-rows.tex).
For its elementary combinatorial proof see [the specialization lemma](anonymous-paper/anonymous-tail.tex). This proves
the successor step. Whenever a new $P$-prefix is built,
the same induction verifies all $S_j$ through that prefix.
There is no use of ccc at an unconstructed stage.

## 5. The assignment terms

We give the details of $J_i$. Use the actual real sort in
$W_i=M_i[G_{S_i}]$ to specify an $S_i$-name for a countably
closed assignment order. Work in $M_i$ with its term forcing.
This is countably closed in $M_i$, and after adjoining the
$S_i$-generic the interpreted terms give a generic for the
specified order over $W_i$. Indeed any name for a dense set
of assignments can be met by a stronger term, using the
forcing theorem. Equivalently the product of the term
forcing with $S_i$ projects to the two-step iteration.

For nonzero limit $i$ use the order of countable partial
assignments to $y\in R_i\setminus D_i$ of a nice subset of
$D_i$ in $W_i$. For $i=0$ take the trivial order.

For $i=k+1$ there are two parts. To define the support
families, work over $W_k$. The main even product
$C_k\times J_k$ is computed in $M_k$, and it adds no
countable sequences of ordinals over $W_k$ by the
countably closed/ccc argument of Section 2. Over $W_k$
the new columns are independent across each partition
of $\nu$ in $M_k$. Indeed the $C_k$-forcing splits over
such a partition, and then both the Cohen reals and
the specializing product split with it. Each tree in
that product uses just its own new collapse column and
the old $G_{S_k}$. The independent $J_k$ has no part
in those trees.

For $y\in R_i\setminus R_k$ define
$$
          \mathcal S_y=\{s\in[\nu]^{\le\omega}\cap M_k:
                               y\in W_k[c:c\in s]\},        \tag{4}
$$
using all three column data, namely the collapse, Cohen
and specialization parts. This is nonempty: the last
finite-support products are ccc, so countably many
columns suffice for a real name. The even part adds
no countable ordinal sequences over $W_k$, and a countable
set of columns of $W_k$ is covered by an $M_k$-countable
set by ccc. To be precise about evaluation, a nice name
uses countably many finite syntactic conditions for the
odd and specializing products, a list of ordinal records
already in $W_k$. Their validity and evaluation on the
indicated columns require only those columns and the old
model. The family is closed under finite intersections
and excludes the empty set, by the independent column
factorization. It is principal at $c$ precisely when it
contains $\{c\}$.

The first part of $J_i$ is the term forcing described
above, using in $W_i$ countable partial functions on
the **nonprincipal** families in (4) with values nice
subsets of $R_k$ in $W_k$. The second part, independent
of this one, is ordinary countable partial functions
in $M_i$ on $c<\nu$ with values in the old set of
$S_k$-names in $M_k$ for nice subsets of $R_k$. Use
all names of the fixed form recording pairs of names for
reals and conditions making positive decisions, with
the real names taken to be nice, and require the top
to force niceness. These represent every old nice set,
using a default nice set outside the cone on which a
name is known to work. Interpret that chosen name by
$G_{S_k}$ for the value at the principal family at $c$.
Thus the value at a particular principal family can be
fixed by a single name from $M_k$ before any dependence
on later specialization generics. This separate provision
will be used at the exceptional column.

Each of the partial assignment orders is ordered by
extension. For a term forcing with dependent domains use
Boolean names of bounded rank modulo forced equality.
Countable lower bounds are given by terms for the unions.
The resulting $T$-relation depends on actual real arguments.
At a successor row its value for $y$ is the assignment
at (4), with the separate convention for a principal
family.

## 6. Reading in the presence of the auxiliary posets

Here are the changes in the disjoint-reading argument.
Work at a prefix of length $j$ of the main forcing,
below a fixed normalized $p$. Suppose a term assigns
a countable list of reals in $W_j$, with dummy places
allowed. In $M_j$ take, for each place, nice $S_j$-names
for its presence and for both possible values of each
bit. These are countable lists of finite records, since
$S_j$ is ccc. Name these lists in the main forcing.
Using the reading lemma successively at every position
of these lists, take one pure strengthening of $p$
with installed predense lists deciding all their
entries. Each actual entry is a ground syntactic record
for a legal $S_j$-condition whose sign is the indicated
one. Its occurrence on the list is forced by the
corresponding main decision.

Record the odd supports of all these main decisions and
the column positions appearing in all the possible
specializing records. This is a countable ground set
of positions. The construction applies to the earlier
$T_j$-terms naming countably many assignment domains,
using one fresh real at each actual place as a witness
of that domain in (4).

Suppose two such lists have disjoint recorded columns
on rows $\ge m$, where $m<j$, and both main readings
are in the generic. Two actual entries of birth $j$
cannot give the same domain element.

For $j=k+1$ the real of any actual entry belongs to the
column subextension at row $k$ using the recorded positions.
Indeed the choices of main decisions in each predense
list are known from the preceding main generic and
the Cohen bits at these positions, by the installed
instructions. The resulting $S_j$ records are evaluated
using the old $G_{S_k}$ and the indicated specialization
columns, with their collapse data. Consequently these
recorded row-$k$ supports belong to (4), and disjointness
prohibits a common family. If there is just one common
column $c$, only the principal family at $c$ can agree.

For limit $j$ suppose a common condition $(r,s)$ in
$P_j*S_j$ forces the two entries actual, fresh and equal.
Normalize $r$ and take $s$ a fixed finite record by
strengthening. Choose $m\le k<j$ past all its odd and
specializing positions. Work over the common generic
prefix $W_k$ containing the restricted condition.
The rest below $(r,s)$ cannot decide every bit of the
real. Take opposite possibilities at one bit and,
on the respective sides, main decisions $d,d'$ specifying
legal specializing records $t,t'$ in the two lists
which realize those bit decisions. Their respective
prefixes through $k$ belong to the current prefix
generic, so have a common lower bound there together
with the prefix of $(r,s)$.

As in the prior note, take $r$'s even entries on the tail
and unite the disjoint Cohen positions of $d,d'$.
The installed instructions ensure that this extends
$r,d,d'$ on the main side. Each of $s,t,t'$ is therefore
forced legal. Unite the two disjoint specializing tails of
$t,t'$ above the common lower prefix already containing
$s$. The union is legal: at each new position the
previous records strengthen the relevant record prefix
and there is no overlap of assignments there. This gives
the contradiction.

The prefix quotient used here can also be seen directly.
$S_k$ is a fixed ground poset for the main tail after
$P_k$, so one may commute it before that tail and
then take the remaining finite-support iteration.
Thus $P_k*S_k$ is a complete prefix for this argument.

## 7. Motions

Use arbitrary ground permutations of the $\nu$ columns
at each row and a ground mask on any one Cohen column.
On a specializing syntactic record permute its column
indices and leave its ordinal node indices and colors
unchanged. On a collapse column $h_{i,c}$ permute its
outer column to match, and transport each of its values
by the permutation of ordinal codes for the earlier
specializing records. This is an actual permutation of
the underlying syntactic coding domain, including invalid
records. Use an onto coding of all syntactic records,
or keep unused codes fixed. It preserves the evaluation
of every table at the corresponding generic. It follows
inductively that the tree at a corresponding position,
its node indexing, and all legality tests are unchanged.
In particular, a ground permutation of indices in
earlier rows can be handled without demanding that
the table names themselves be fixed.

The support families (4) at fixed real arguments are
transported by the permutation of row-$k$ indices.
Transport the assignment terms by these domain maps
and the isomorphisms of the earlier $S_j$. On the
principal part use the same relabeling of actual
$S_k$-names. The earlier and later extensions at
each cut are unchanged as classes under the motion.
These facts verify the recursion on the main forcing
as well as the induced isomorphisms of the auxiliary
posets. They preserve the odd support positions of
readings up to their prescribed permutation.

The static predicate $C$ contains the levels and
resulting assignment relation $T$. At argument
$(i,w)$ put the list $e_{i+1}^c$ and its coloring
from the corresponding specialization factor if
$w$ is a finite modification of $g_{i+1,c}$ or its
complement. Distinct Cohen columns have disjoint such
classes by density, and all other arguments use empty
tables. The specified lists and colors then verify
Section 1. This predicate, including the actual
coloring data, is invariant under the motions.

We spell out the compatibility calculation for a
fresh Cohen column $c$ in row $i$. Start with a
normalized condition $(p,s)$ of $P_\nu*S_\nu$, using
a literal $s$. Extend in advance so that the principal
part of $J_{i+1}$ has a value at $c$ given by a
particular $S_i$-name from $M_i$. More precisely, this
name is itself given by a fixed $P_i$-name, after
strengthening, since the candidate is known to belong
to the fixed earlier set. Prepare all entries of $J_j$
with $j>i$ by Section 6. Bound the countable domains
of the ordinary principal and collapse parts by countable
ground sets, using the main reading lemma as well.
Repeat through $\omega$ rounds with pure changes and
take the union. For term entries use terms for the
unions of the earlier assignments. Every actual
domain element is thus accounted for in the recorded
lists from some round. Add the finitely many positions
of $s$ and the main Cohen positions to the recorded
supports.

Permute the positions on rows $\ge i$ so the recorded
sets are disjoint from their images except at $(i,c)$.
Fix that column and flip its Cohen real at every
bit beyond its finite stem. Earlier rows are fixed.
The main conditions can be amalgamated recursively.
At $J_{i+1}$ any intersection of the ordinary principal
assignments can occur only at $c$, where the name was
fixed in advance. Any intersection of the two term
domains would be witnessed in some $S_{i+1}$-generic
by two actual entries. By Section 6 their common family
would have to be principal, excluded in the terms.
At $J_j$ for $j>i+1$ apply the same section starting
at $m=i+1$. Thus the term assignment domains are forced
disjoint, so the term for their union is a common
extension. The ordinary principal domains at those
rows are disjoint too. The collapses at row $i$ agree
at $c$ because the earlier action is trivial, and
are otherwise disjoint above the fixed prefix.
The finite Cohen conditions agree on all overlap.
This gives a common main extension.

The two literal specializing records are now each
forced legal and are disjoint above the fixed prefix
except for equal entries at $(i,c)$. Their union is
a common extension by the same prefix test as in
Section 6.

## 8. Conclusion

Every real of the full extension belongs to some $W_i$.
Its nice $S_\nu$-name is a countable list of ground
finite records in $M_\nu$. This list is coded by a real
using the common constructible countable ordinal codes.
By the main reading lemma that real occurs at a bounded
stage, which may be increased to cover the positions of
all the records. Evaluation then takes place in the
corresponding $W_i$.

Pass to $L(R,C)$, which has dependent choice by exactly
the real-parameter argument in the prior note. All the
static tests are absolute there, using the common real
sort. If a nice set existed it would be definable over
a relative level from $R,C$, ordinals and one real
in some bounded prefix. Choose a condition forcing
this assertion and take $i$ beyond its support and the
prefix for the parameter. Strengthen to decide the
answer on a column $g_{i,c}$. The compatible motion
from Section 7 fixes all the defining data and gives
the same answer on the complement modulo finite, a
contradiction. This proves the assertion of Section 1.

The remaining issue for the leading-existential problem
is to control arbitrary $\nu$-sequences of subsets of
the individual levels. Such traces are now coded in
the interpreted $H_{\nu^+}$ in every model satisfying
the static predicate and no nice choice. Their coding
reals need not admit simultaneous choices.
