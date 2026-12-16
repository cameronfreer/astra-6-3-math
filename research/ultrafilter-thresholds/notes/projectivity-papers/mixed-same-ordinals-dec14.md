# The same ordinal subsets at opposite third-rank answers

Use the main and auxiliary iterations of
[mixed-specialization](mixed-specialization-dec14.md), including
the additional ordinal collapses in [mixed-ordinal-profiles](mixed-ordinal-profiles-dec14.md).
The outer choice model is denoted by $W=W_\nu$, its reals by $R$,
and the inner model $L(R,C)$ by $M$. As before $\nu=\omega_1^L$
and $C$ is the full invariant static predicate.
Write $\mathsf U_j$ for existence of a free ultrafilter on
$V_{\omega+j}$.

**Theorem.** Relative to $\mathrm{ZF}$ there are nested models
$M\subset N$ of $\mathrm{ZF}+\mathrm{DC}$ with the same ordinals,
the same sets of ordinals, the same reals $R$, and the same
predicate $C$ satisfying all static tests of the preceding
notes. Both have no nice set and neither admits $\mathsf U_2$.
However
$$
                      M\models\neg\mathsf U_3,\qquad
                      N\models\mathsf U_3.
$$
In $N$ the witness can be taken to be the cocountable
ultrafilter on an uncountable set $F$ every subset of which
is countable or cocountable. The models even agree that for
**every** ordinal $\alpha$ there is no free ultrafilter on
$\mathcal P(\mathcal P(\alpha))$.

On the other hand no extension of this $M$ by a wellorderable
forcing adding no reals, nor any intermediate model of
$\mathrm{ZF}$ containing $M$, admits $\mathsf U_3$.
Consequently the static predicate established thus far
cannot decide the remaining leading-existential problem in
either direction by itself.

## 1. Preliminary facts

Every countable sequence of ordinals of $W$ has its range in
an $L$-countable set. This follows from the main reading lemma
followed by ccc for $S_\nu$. Hence it is coded by a real and
one constructible parameter and belongs to $M$. In particular
the countable sequence of any given ordinal description
parameters in $W$ belongs to $M$.

For every $i<\nu$, $W_i\subseteq M$. Indeed $W_i=L[z_i]$
for the bounded ordinal set recovered by the additional
collapse and the subsequent lists in the ordinal-profiles
note. Every bounded sequence of actual indexed Cohen columns
at rows $<i$ is therefore available in $M$ for that individual
$i$. It is not being assumed that these indexed presentations
are available simultaneously over all $i$.

Both the lack of a nice set and the increasing cover by
individually wellorderable real levels suffice for
$\neg\mathsf U_2$ in the present situation. There is no free
ultrafilter on $\omega$, so all ultrafilters are countably
complete. Every ultrafilter on $\nu$ is principal by the
constructible injection into the reals and the countably
many bit tests. Apply first the index of a level of
disagreement with a pointwise limit, then one wellordering
of that fixed level, as in Section 1 of
[mixed-real-fusion](mixed-real-fusion-dec14.md).
We also use that $\omega_1^L=\omega_1$ precludes a
countably complete free ultrafilter on **any** ordinal,
as detailed in [the cardinal argument](anonymous-cardinals-dec14.md).

In $M=L(R,C)$ the entire power set of $R$ is a wellordered
union of wellorderable pieces. Indeed take ordinal descriptions
over relative set levels with the fixed bases $R,C$ and one
real input. A single ordinal bound on the descriptions
suffices by Replacement applied to the first possible
description for each subset of $R$. For each description
and each $i<\nu$, take its outputs on $R_i$ that are subsets
of $R$. This piece is wellorderable by a wellordering of
that individual $R_i$. The same two successive ordinal
pushforwards exclude $\mathsf U_3$ in $M$.

## 2. The additional predicates

For each $i<\nu$ fix in $L$ a coloring
$$
              d_i:\nu\to (2^i)^L
$$
onto the constructible bit patterns on $i$, with every
fiber of size $\nu$ in $L$. This is possible by CH
there. Choose the sequence of colorings in $L$. The
colors are external labels of the column indices and
are not introduced as part of $C$.

For $j<\nu$ let $B_j\subset R$ be the union of the
$E_0$-and-complement classes of all Cohen markers
$g_{i,c}$ with $j<i<\nu$ and $d_i(c)(j)=1$. Distinct
columns at any two positions give disjoint such
classes. The real $g_{i,c}$ first occurs at level
$i+1$, by independence of the new Cohen product from
the earlier model. Thus $B_j\triangle B_k$ for
$j\ne k$ is not confined to any one real level.
On the other hand, for every $m$ the bounded portion
$B_j\cap R_m$ is in $W_m$, hence in $M$, from the
actual indexed markers on rows $<m$ and the
constructible labels.

In $W$ form
$$
 \begin{split}
 I&=\{a\in M:a\subseteq R_m\text{ for some }m<\nu\},\\
 F_j&=\{B_j\triangle a:a\in I\},\qquad
 F=\{F_j:j<\nu\},\\
 \mathscr T&=(\bigcup F)^\omega\quad\text{as computed in }W,\\
 N&=L(R,C,F,\mathscr T).
 \end{split}
$$
The $F_j$ are pairwise distinct, and $F$ is uncountable
even in $W$. The whole class modulo bounded changes is
essential. A tail swap of two colors need not interchange
their chosen representatives on early rows.

The inner model $N$ is closed under countable sequences
from $W$. To see this, each of its elements has a finite
description over a relative set level from ordinal data,
the four fixed bases, a real, and countably many elements
of $\bigcup F$. A parameter $F_j$ can be recovered as the
unique member of $F$ containing any one of its representatives.
Parameters from $\mathscr T$ are already countable lists.
For a sequence in $W$ choose descriptions by choice
there. The ordinal data are in $M$ by Section 1 and the
real parameters can be joined into one real. Flattening
the lists of representatives produces a single member
of $\mathscr T$. Recompute the descriptions in $N$.
This proves dependent choice.

We will use a second form of an individual description.
Write its specified representatives as
$B_{j_n}\triangle a_n$. The sequence of indices is
bounded and real-coded. The $a_n$ belong to $M$, so
their sequence belongs to $M$ by the same closure
argument with real and ordinal parameters only.
In particular one may use a single additional real
and ordinal data to describe the entire sequence of
corrections in $M$. This justifies fixing all these
parameters by fixing the real inputs in a bounded
prefix.

## 3. Motions preserving the colors

The compatibility preparation of Section 7 of
[mixed-specialization](mixed-specialization-dec14.md)
records countably many positions in each row. Given a
prescribed bijection of the constructible patterns at a
row, one can permute the columns carrying their patterns
by that bijection while moving the recorded positions
off any prescribed countable set. Indeed each fiber has
size $\nu$, and the injections chosen on the countable
exceptions extend to bijections between the remaining
fibers. All instructions can be taken in $L$. One may
also keep one exceptional column fixed if the required
pattern motion fixes its pattern, and send all other
recorded positions off the prescribed set. The masks
on the Cohen bits preserve the marker classes used
to define $B_j$.

First, there is no nice set in $N$. Given a putative
definition as above, take a prefix containing the real
inputs and a starting condition forcing the defining
assertion. At a later row $i$ strengthen to decide
the answer on $g_{i,c}$ and prepare the condition
for the exceptional-column motion. Use the identity
on patterns at every row. Then every $B_j$ is fixed
as a set, as are $F,\mathscr T$ and all defining
parameters. The compatible motion complementary on
$g_{i,c}$ modulo finite contradicts niceness.

Next take any $X\subseteq F$ in $N$. In its individual
description fix the countable set of indices appearing
among the representatives. These indices, and the
row bounds of all fixed real inputs, lie below some
$\delta<\nu$. We claim that any two indices $j,k$
outside $\delta$ give the same answer. Otherwise take
a condition forcing those opposite answers for the
given definition. Enlarge a row cutoff above
$\delta,j,k$ and the whole support of the condition.
Every condition has bounded support since $\nu$ is
regular, using finite support on the auxiliary iteration.
On all rows beyond that cutoff use the bit transposition
$(j,k)$ on the patterns, and leave the earlier rows
unchanged. This is a ground instruction. It fixes the
condition and every defining parameter. It interchanges
$F_j,F_k$: the omitted initial discrepancies between
$B_j$ and $B_k$ are bounded corrections belonging to
$M$ by Section 2. It preserves the entire set $F$,
and consequently the full set of tuples $\mathscr T$.
This contradicts the forced opposite answers.

The at most countably many exceptional $F_j$ form a
countable family already in $N$, by its closure under
countable sequences. Hence all subsets of $F$ in $N$
are countable or cocountable. Cocountable subsets give
a countably complete free ultrafilter by dependent choice.
Since each element of $F$ is a subset of $\mathcal P(R)$
this gives $\mathsf U_3$.

## 4. Agreement on all ordinal sets

Let $a\in N$ be a subset of an ordinal. Take a description
as in Section 2, choosing an initial segment large enough
for all real inputs, the particular bounded family of
$B_j$ parameters, and a condition asserting correctness
of the definition. We show that the value belongs to a
bounded prefix.

To be precise, enlarge the cut to $i$ and include
$P_i$, $S_i$ and the assignment part $J_i$ in the
initial forcing. This is a complete prefix by commuting
the fixed earlier $S_i$ with the main tail. Do not
include the independent collapse and odd columns of
row $i$. Two conditions compatible on the prefix
cannot force opposite decisions on a given ordinal.
Here are the details of the two-condition version of
the preparation. Take a common stronger prefix and
normalize the tails to finite literal Cohen and
specialization data. Whenever deciding such data
strengthens the common prefix, use that same strengthening
on the other side. In the main preparation alternate
pure strengthenings of the two conditions for all
assignment terms after $i$, bounding the collapse and
ordinary assignment domains as in the cited proof.
Copy each change to the common prefix to the other
side and take the same pure unions there. The common
specializing prefix can be retained since strengthening
the main part preserves its legality.

On every row $\ge i$ use pattern-preserving permutations
sending the second side's recorded columns off the
first side's recorded columns. No exceptional column
is needed. The main and auxiliary amalgamation is
exactly that in Section 7 of the specialization note.
For $J_{i+1}$ the disjointness of the recorded rows at
$i$ excludes even a common principal family. All other
assignments are handled by the two-reading lemma.
This motion fixes each $B_j$ separately, the four
bases and the prescribed inputs. Thus the two purported
decisions are compatible, a contradiction.

By the forcing theorem the value of $a$ is determined by
the indicated prefix generic. Equivalently, collect all
prefixes of conditions forcing positive membership and
evaluate this name in the prefix. Density and the
preceding compatibility argument give exactly the right
bits below the starting cone. The prefix extension lies
in $W_{i+1}\subseteq M$, proving agreement on all sets
of ordinals. In particular $M,N$ have the same $\nu$
and $\kappa$, and satisfy the same static tests by the
common real sort. The ordinal-profiles result applies
to both models.

## 5. The obstruction for wellorderable forcing

Let $P\in M$ be wellorderable and suppose $M[G]$ adds
no reals. The old levels and static condition remain
correct. There is no nice set in $M[G]$: this is the
binary decision lemma of [the binary fragment](finite-thresholds/binary.tex).
Explicitly a name forced nice on a cone gives a ground
assignment by using for each real the first condition
on that cone deciding its bit. If two answers violate
a binary constraint, each condition already forces
the opposite answer at the other argument, contradicting
the minimality of one of them. A wellorderable forcing
over dependent choice need not be assumed to preserve
dependent choice in this argument. The ordinal $\nu$
is unchanged since there are no new reals, and its
regularity follows from the common constructible codes.
The transfer argument of Section 1 of the specialization
note thus gives $\mathcal P(\nu)^{M[G]}=\mathcal P(\nu)^M$.

In fact there are no new ordinal sequences of length $\nu$.
For such a sequence $f$, apply Jensen covering in $L[f]$
to $\nu\cup\operatorname{ran}(f)$ as in
[the ordinal-profiles note](mixed-ordinal-profiles-dec14.md).
The constructible cover $D$ has a wellorder presentation
on a subset of $\nu$ and $f$ is given by its index map
into that presentation. Both are coded by one subset
of $\nu$, hence old. The collapse and the constructible
increasing enumeration of $D$ recover $f$ in $M$.

For $B\subseteq R$ in $M[G]$ each $B\cap R_i$ is old,
since $R_i$ individually has an old injection into $\nu$.
Choose a forcing name for $B$. For each $i$ take the
first condition $q_i\in G$ deciding that its restriction
to $R_i$ equals some particular ground value. The
truth lemma gives such a condition. The sequence of
conditions is old, by the wellordering of $P$ and the
preceding paragraph. In the ground the decisions of
these conditions reconstruct the union $B$. This
argument does not choose wellorderings of the $R_i$
simultaneously.

Consequently $\mathcal P(R)$ is unchanged in the whole
extension and every intermediate model containing $M$.
The old wellordered cover of $\mathcal P(R)$ by
individually wellorderable pieces from Section 1 is
still a cover. No nice set exists, and there is no free
ultrafilter on ordinals by the same countably complete
argument. The two ordinal pushforwards therefore exclude
$\mathsf U_3$ throughout.

## 6. Further distinctions

Each $B_j$ is outside $M$. If there were an individual
definition there, choose a row $i>j$ above its parameters
and a condition forcing the asserted equality. Interchange
the two values of bit $j$ of each pattern at row $i$,
keeping earlier rows fixed. This preserves the condition
and the defining data and changes the membership of
the actual marker classes at row $i$, a contradiction.
Thus $N$ has new sets of reals despite agreement on all
ordinal sets. In particular no $B_j$ is internally
$\infty$-projective in $N$: any such definition would
be absolute to $M$ by the common ordinal subsets and
the common admissible ordinal codes.

The two models supply a test case for any proposed
general argument about the prefix
$\forall A\exists B\exists x\forall y,z$ over dependent
choice. The wellorderable-forcing method fails, while
the present static hypotheses and the single binary
obstruction to a nice set do not suffice for separation.

## 7. Exact Kinna–Wagner ranks

For each ordinal $\alpha$ repeat the last paragraph of
Section 1 for $\mathcal P(\alpha)$ in place of
$\mathcal P(R)$. It gives in $M$ a wellordered cover by
wellorderable sets. The same cover is still a cover in
$N$ by Section 4. The two successive ordinal pushforwards
therefore exclude a free ultrafilter on
$\mathcal P(\mathcal P(\alpha))$ in **both** models.
In particular $F$ does not inject into any such set in $N$.

Write $\mathrm{KWP}_n$ for injection into some
$\mathcal P^n(\alpha)$ and $\mathrm{KWP}_n^*$ for being
a surjective image of such a set, with the usual empty-set
convention. The least ranks are

| model | surjective | injective |
|---|---:|---:|
| $M$ | 1 | 2 |
| $N$ | 2 | 3 |

Indeed the descriptions in $M$ use ordinary ordinal data
and one real. For all members of any given set bound the
ordinal templates by taking the first admitting some real
input. The input and template together are coded by a subset
of an ordinal. This gives $\mathrm{KWP}_1^*$, hence
$\mathrm{KWP}_2$ by taking fibers of the surjection.
An injection of $R/E_0$ into any ordinal power set would
give a linear order by the first difference. Taking the
earlier of each complementary pair would give a nice set.
Thus $\mathrm{KWP}_1$ fails, as does choice.

In $N$ the countable tuple of representatives in Section 2
is coded by a single subset of $R$ by tagging. Real inputs
and bounded ordinal data can be included in a subset of
an ordinal power set. This gives $\mathrm{KWP}_2^*$, hence
$\mathrm{KWP}_3$. The obstruction from $F$ excludes
$\mathrm{KWP}_2$ and therefore $\mathrm{KWP}_1^*$.
