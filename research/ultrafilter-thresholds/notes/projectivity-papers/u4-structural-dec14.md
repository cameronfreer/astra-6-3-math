# The tuple construction and its conservation range

This proof uses the following four earlier notes.

* [PB](u4-power-base-dec14.md) supplies the comparison grounds,
  high trees, absence lemma and affine corrections.
* [PC](power-base-choice-dec14.md) supplies the bounded-branch
  lemma, simultaneous node tables and the low blocks.
* [AB](u4-analytic-base-dec14.md) supplies the argument removing
  a collapse from the protected sets, and the forcing test.
* [AL](u4-analytic-lift-dec14.md) supplies the ordinal truth tables,
  projection argument and separation by an unused low column.

The change from AB is to put a tree slot at **every finite tuple**
of distinct collapse positions. This allows the elements of an
arbitrary transitive set to be recovered from their mutual
membership diagram, with no assumption that each such element
can be coded by an ordinal sequence in the original universe.

### Statement

Let $U$ be a transitive set containing $\omega$ as a subset, let
$X=U^{<\omega}$, and let $A\subseteq X$. Suppose
$V_0=L(U,A)$. There is an inner model $W$ of a set-forcing
extension of $V_0$ such that

1. $V_0\subseteq W$ and $\mathcal P(X)^W=\mathcal P(X)^{V_0}$.
2. In $W$ there is an amorphous subset of $\mathcal P^3(X)$.
   In particular its cofinite ultrafilter pushes to a free
   ultrafilter on $\mathcal P^3(X)$.
3. In $W$ one has $V=L(\mathcal P(\lambda))$ for $\lambda$ the
   successor of an uncountable regular cardinal, as well as
   $\mathrm{SVC}(\mathcal P(\lambda))$, $\mathrm{KWP}_1^*$,
   $\mathrm{KWP}_2$ and $\neg\mathrm{KWP}_1$.
4. Every set of sets of ordinals is $\infty$-analytic in $W$,
   and some set of sets of ordinals is not $\infty$-Borel there.

All quantification in the last three assertions is internal to
$W$. The ordinal $\lambda$ and the domain of the free ultrafilter
can depend on the protected set. Section 6 gives the structural
and finite-type consequences separately.

## 1. The small ground and the protected sets

Each element of $V_0$ is definable there from $U,A$, ordinals
and one finite tuple of elements of $U$. Indeed each base
parameter away from the fixed sets is an element of $U$, a finite
tuple of such elements or a constituent of one. Use the usual
finite definitions over the relative hierarchy. Conversely
rank-segment satisfaction can be used for the codes of any
ordinal definitions with those fixed parameters. In
$H=\mathrm{HOD}_{U,A}^{V_0}$ take $U,A$ as two fixed parameters,
without granting arbitrary parameters from their transitive
closures. Thus $H$ is a choice model, by the usual hereditary
ordinal-definition construction. The two parameters need not
themselves be in $H$.

Use length tags in $\omega\subseteq U$ to code ordered pairs of
finite tuples as finite tuples. Consequently $X$ maps onto $X^2$.
Let $\theta$ be the least positive ordinal not the surjective
image of $X$. For each $0<\alpha<\theta$ use the first ordinal
definition code which for some tuple defines a surjection from
$X$ onto $\alpha$. Vary that tuple as one input, take the
argument of the map as the other, and use zero as a default at
incorrect inputs. This gives a uniform family of surjections
$X\to\alpha$. A shorter cofinal sequence in $\theta$ would,
by using two inputs, give a surjection onto $\theta$. This also
rules out a last predecessor, or one can use $X\times 2$
directly in that case. Hence $\theta$ is regular in $V_0$ and
in $H$. The associated prewellorderings, with a separate code
for zero, give
$$
                      \theta\hookrightarrow\mathcal P(X).
$$

Use $P=\operatorname{Add}(\theta,\theta)^H$ and $D_0$ as in PB.1.
The forcing $P$ adds no subsets of $X$ over $V_0$. The dense
sets on a cone deciding membership of each $x\in X$ are given
by one definition from $U,A$, ordinals and a finite tuple
parameter. Vary that parameter over $X$, substituting the full
cone at failed definitions. Cover the pairs of arguments in
$X^2$ by taking each time the first extension in the $H$-order
meeting a still uncovered demand, and marking all demands it
meets. At limits below $\theta$ take the first lower bound in
$H$. The recursive initial segments belong to $H$, since they are
definable from $U,A$, ordinals and parameters in $H$, and all
entries are in $H$. First coverage would otherwise give a
surjection $X^2\to\theta$. Thus a condition deciding every bit
exists below any starting condition. This is the argument of
PB.1 with $X$ as the parameter space.

Use $\mathbb J=\operatorname{Fn}(\omega,U,{<}\omega)$ and write
$J$ for its generic union. Each $u\in U$ occurs infinitely often
in $J$ by density. In $M=V_0[J]$ a single real $z$ codes the
equality and membership relations on $\omega$ read from $J$,
and the predicate
$$
   (n_0,\ldots,n_{k-1})\longmapsto
               1_A\bigl(J(n_0),\ldots,J(n_{k-1})\bigr).
$$
Collapsing the extensional quotient recovers $U$ and $J$ by
transitivity of $U$, and then recovers $A$. Thus $M=L[z]$.
Choose $E\in H$ as in PB.1 to code $P,D_0$ and their presentation,
and let $K=\mathrm{HOD}^M_E$. Weak homogeneity of $\mathbb J$
by finite permutations and the ordinal codes of hereditary
definitions give $K\subseteq H$ exactly as in PB.1. This includes
the ability to compute $K$ from $V_0,E$ by the forcing definition.
By the Vopěnka argument there $M=K[t]$ for a set forcing
$T\in K$. The use of $\mathbb J$ to obtain this presentation is
distinct from later coding by unordered families of blocks.

Enumerate in $V_0$, by least definition codes, the
$\mathrm{OD}_{U,A}$ subsets of $X$ as $(Z_\eta:\eta<\delta)$.
Write
$$
             a(\vec u)(\eta)=1_{Z_\eta}(\vec u)
                        \quad(\vec u\in X,\ \eta<\delta).
$$
The letter $a$ without arguments below denotes the first
preparation generic of PB.2. The tuple truth vector is always
written with its argument. The enumeration includes $A$ and
the two subsets of $X$ coding equality and membership for tuples
of length two. Choose the regular $\rho$ of PB.2 in $K$ larger
also than $\delta$, in addition to its earlier size bounds.
Perform the same preparations $a,d$ at $\rho,\lambda=\rho^+$
and put $K_0=K[a,d]$, $V_p=V_0[a,d]$.

The comparison of PB.2 works for subsets of $X$ since the
collapse enumerates $U$ and hence $X$. At each high step the
order from the auxiliary choice model is $<\rho$-closed there.
The small forcing $T\times P$ cannot make its high generic add
reals over the comparison model, by the bit-name argument of
PB.2. Thus it cannot add subsets of the enumerated ground $X$
in that comparison. Intersecting the mutually generic collapse
and high extensions over the uncollapsed model with the low
generic adjoined gives the same assertion without the collapse.
In particular with the last high order of §2, which also meets
these conditions, we have
$$
       \mathcal P(X)^{V'}=\mathcal P(X)^{V_0},
       \qquad V'=V_0[a,d,q_*,G].
       \tag{1}
$$
Here $G$ is $P$-generic, and $q_*$ denotes the last high generic.

## 2. Primary arguments for tuples

Use PB's $C=2^{<\rho}$, $D$ the ground group of bounded shifts,
and put
$$
 \begin{split}
 I&=(\theta\times D_0)\sqcup\omega,\\
 I'&=(\theta\times D_0)\sqcup
         \{s:s\text{ is a nonempty injective finite tuple in }\omega\},\\
 E_*&=(\theta\times2)\sqcup
            ((\omega\setminus\{0\})\times\delta\times2).
 \end{split}
$$
These are disjoint tagged sums in $K_0$, of size below $\rho$.
Use $I$ for primary coordinates and $I'$ for tree slots.
Take the full primary product $C^I$ as in PB.3, with generic
arguments $b_i$. For a tree slot from the first summand the
argument is just the corresponding primary. For
$s=(n_0,\ldots,n_{k-1})$ in the second summand use the argument
$$
                b_s(k\cdot\xi+j)=b_{n_j}(\xi)
                            \quad(\xi<\rho,\ j<k),
                \tag{2}
$$
where ordinal multiplication is on the indicated side.

Each $b_s$ is $C$-generic over $K_0$. On a fixed tuple of
positions the common-length primary prefixes correspond to
the dense set of interleaved prefixes of length $k\cdot\xi$.
Distinct slots have arguments inequivalent modulo $D$. For
two different injective tuples the periodic sequences of
positions on the natural-number part differ somewhere, since
the first repetition determines the length. The same difference
is available above every infinite limit height $\zeta<\rho$,
using $k\cdot\zeta=\zeta$. Choose such a height above all
relevant assigned bits and force opposite values at that
position in the two interleavings, which use distinct primary
indices there. This gives unbounded disagreement by density.
The comparison to a primary of the first summand, or of two
distinct primaries there, is immediate by independence.
Reindexing the natural numbers permutes these tree slots.
Applying bounded primary shifts changes each interleaving by a
ground bounded shift, since every tuple is finite.

Use the PB.3 tree construction and PC.1 on this list of
arguments. In PB.3 clause 3 the list is explicitly allowed
to consist of arbitrary primary names with the required
genericity and inequivalence of pairs. In the extra PC.1
diamond guesses use the fixed list of names (2) together with
the first summand. To see that no independence assumption
has slipped in, the step prescribing the corrected single-
argument names uses only the following facts. Below a primary
condition the fewer than $\rho$ shifted arguments with the
same label can be separated by disjoint ground prefixes,
apart from repetitions of the very same slot and shift.
The level nodes used to extend a tuple are nodes of the
corresponding single-argument trees, so have indices in
those presentations. The simultaneous list of such indices
can be decided by strengthening the primary condition, by
closure. On the resulting disjoint cylinders assign the
desired node with that index whenever it extends the earlier
commitment, using the usual guaranteed extension otherwise.
The affine correction at a repeated argument in PC.1 is at
one slot only. None of these steps requires independently
changing the different arguments.

Thus the full product of the trees at $I'\times E_*$ has
the chain condition and distributivity of PB.3 and the
bounded-branch conclusion of PC.1. Write $v_{u,e}$ for its
branches. The entire two-step order $Q$ has the $<\rho$-closed
presentation from PB.4. The small-forcing comparison and
absence arguments of that section hold as before, including
for deletion of one branch coordinate. In particular in
$$
   \mathcal U=V_0[a,d,J,q_*,G]
      =K_0[(b_i)_{i\in I}][(v_{u,e})_{u\in I',e\in E_*}][t,G]
$$
every branch at an actual tree slot differs from the canonical
one by a bounded change. Any cofinal branch at a $C$-generic
argument forces its orbit and label to be represented in
the list. Over $V_p$ the actual product order is
$\mathbb J\times P\times Q$.

## 3. The selected blocks and the ground diagram

Keep the full low blocks $\mathcal C_L$ of PC.2 and AB.1 with
the first sort of labels. At every tuple slot $s$ choose the
array
$$
                w^0_{s,\eta}
                =v_{s,(|s|,\eta,a(J\circ s)(\eta))},\qquad \eta<\delta ,
                \tag{3}
$$
using the second sort of labels. Here $J\circ s$ is the finite
tuple in the order of $s$. The length tag ensures that a
singleton marker cannot be mistaken for a longer interleaving.
All labels at other lengths are omitted at $s$.
For a finite set $F\subseteq\omega$
let $B_F$ be the block of the following data.

* The primaries at $F$, in increasing order of their indices.
* For every nonempty ordered tuple $s$ of distinct positions
  in $F$, the vector $a(J\circ s)$ and the selected array (3).

The block records positions relative to the increasing order
of $F$, and does not include the actual natural-number indices
in $F$. Allow the empty block. Include in $\mathcal C_J$ every
such block, with the following permitted changes. Reorder its
positions in any way, carrying along all their ordered subtuples.
Translate each primary by a ground bounded shift. At each tuple
slot translate its selected array by the restriction of a full
list of padded node differences as in AB (1), at the corresponding
interleaved primary argument. In detail the list has one common
height and two ground vectors in $({}^{E_*}\rho)^{K_0}$ giving
indices at that height. Full vectors include the labels which
will be omitted. There are only finitely many slots in any
one such block, so all these instructions together are ground data.

Define
$$
            W=L(U,A,a,d,\mathcal C_L,\mathcal C_J)^{\mathcal U}.
            \tag{4}
$$
The family of aggregate-preserving transformations from AB.1
acts here with the following modification. A finite permutation
of collapse positions permutes every tuple slot accordingly.
A primary shift induces the forced change (2) at each slot, and
each tree correction is evaluated at the corresponding single
argument. The latter corrections can be prescribed independently
at different slots, as ground lists of names. The identity of
the trees under the induced shifts, and the closure of the
correction lists under composition from PC.2, show invariance
of $\mathcal C_J$. The changes preserve the entire ordered
subtuple data because the collapse values move with their
positions. The low transformations of PC.3 act just as before.

An object in (4) is described using the fixed bases, ground
parameters in $V_p$, finitely many low blocks, and one $B_F$.
To combine several tuple blocks use the block of the union of
their finite sets of indices and restrict to their subtuples.
Following the changes defining each particular block requires
only the ground data just described. Individual parameters from
$U$ or $A$ are ground parameters at this stage.

For a subset of a fixed ground set in $W$, use the proof of AB.2.
The finite tuple $J\restriction F$ belongs to $V_0$. If two
opposing decisions have compatible high and low requirements
and agree on that tuple, first take a common dense high and
low strengthening. Move the remaining finitely many collapse
positions of the first decision off the domain of the second.
The moved high tree slots now include mixed tuples. At every
moved slot correct the incoming node requirements to agree at
the common height with the target node requirements, using
PB.4(3) on the transported single interleaving. The transported
and target arguments at this slot are the same after reindexing
the primaries and undoing any induced primary shift. The list
of all these instructions belongs to $K_0$, just as in PB.4.
There are fewer than $\rho$ slots. No slot wholly in $F$ needs
adjustment. The displayed data and the aggregates are fixed,
so the two decisions cannot be opposite. As in AB.2 this
defines the subset already in $V'$. By (1), $W$ has precisely
the subsets of $X$ in $V_0$. The amorphousness argument for the
first sort is unchanged and gives an amorphous subset of
$\mathcal P^3(X)$ by the injection in §1.

Every unselected tree coordinate can be deleted while retaining
all of (4) in the deleted model. The formulas defining both
aggregates use only the selected arrays and ground translations.
Consequently the intrinsic tests in PC.2 and AB.2 apply as
follows. For a proposed tuple block of a given finite length,
require primaries in distinct $D$-orbits and, for each ordered
nonempty tuple of distinct positions, the three tests of AB.2 at
its interleaving, with a value field of length $\delta$ and
tree labels carrying the given subtuple length.
Thus the argument must be $C$-generic over $K_0$, the proposed
branches must pass the tree tests selected by the value field,
and all the selected indices at each level must be extendible
to a ground full index vector. At length one the argument is
the primary itself. Each singleton test identifies an actual
position $n$ up to its primary orbit. Indeed by absence, the
first bit identifies a second-sort slot of length one, because
all length-one labels are omitted at longer slots.

Each remaining tuple argument is now a bounded ground translate
of the interleaving of those actual positions in the displayed
order. Absence gives the correct truth bits at every label,
and the branch lemma with a common bound on the differences
gives the required full correction at each slot, exactly as in
AB.2. These conditions are necessary as well by primary closure
and tree distributivity applied to the full vectors. Thus the
intrinsic test recognizes precisely $\mathcal C_J$ inside $W$.
It is $\infty$-Borel by the same list of bit tests as in AL.2,
since (2) only rearranges bits.

Put $W'=L(\mathcal P(\lambda))^W$. At this stage we cannot yet
use $V_0\subseteq W'$. Instead note that all the fixed data
needed for the intrinsic tests have hereditary size at most
$\lambda$ in $K_0$. This includes the tagged indices, $D_0$,
the ground primary order and translations, the dense subsets
of $C$ taken together, the tables of node bits and the joint
index vectors for the two block types. In $K_0$ one has
$\rho^{<\rho}=\rho$ and $2^\rho=\lambda$ by PB.2–3. Code the
transitive closures of these data by wellfounded diagrams on
subsets of $\lambda$, using the absolute ordinal pairing ordering
pairs by maximum and then lexicographically. These individual
codes lie in $\mathcal P(\lambda)^W$, since $K_0\subseteq V_p
\subseteq W$. Their collapses put the data in $W'$.
Each individual block has a subset-of-$\lambda$ code as well.
The intrinsic tests on those codes are absolute, so the two
aggregates belong to $W'$.

In $W'$ use as a domain the $D$-orbits occurring in singleton
blocks. To compare two distinct orbits, take a block on two
positions with these as its ordered primary orbits. Read from
its value field at the ordered pair the fixed bits for equality
and membership of the two represented elements of $U$. At two
identical orbits declare equality true and membership false.
This is well-defined. In $\mathcal U$ the orbits correspond
bijectively to actual positions $n$, every ordered pair of
distinct positions has a block and the resulting relations
are precisely equality and membership of $J(n)$. Thus the
extensional quotient is wellfounded and collapses to $U$.
The computation in $W'$ gives this same collapse. In particular
$U\in W'$, and a singleton primary in a displayed block
specifies an element of $U$ by this fixed definition. For any
nonempty finite tuple of elements of $U$, take a block which
represents it, allowing equal elements at different positions.
Such a block exists since $J$ repeats each element infinitely
often. The bit for $A$ at that tuple tells whether it belongs
to $A$. Membership of the empty tuple is one fixed bit.
By Separation $A\in W'$. Hence $V_0\subseteq W'$.
The codes for $a,d$ belong to $W'$ as well, proving $W=W'$
by (4). The conclusions about $\lambda$, SVC and Kinna–Wagner
now follow exactly as in PB.6.

## 4. Truth at a finite tuple

Fix a finite set $S$ of low indices and a finite set $F$ of
collapse positions. The visible data consist of low blocks
$(L_i)_{i\in S}$ and the single whole block $B_F$. An admissible
input has low blocks in distinct classes and a legal tuple
block of length $|F|$, with its positions identified with $F$
in increasing order. If a designated smaller tuple has to be
held fixed, its subblock includes all the assigned ordered
subtuple slots on its domain. Agreement of data with such a
fixed subblock is just bitwise agreement.

The supported conditions consist of the following data.

* The part of the collapse condition on $F$, with all of $F$
  in its domain.
* The low part on $S$.
* The primary requirements on $(S\times D_0)\sqcup F$.
* The high tree requirements, at one common level, on
  $S\times D_0$ and on every nonempty ordered tuple of
  distinct entries of $F$, with all labels retained at these
  slots. Other entries have the tree root.

The underlying primary argument of each displayed tree slot
is a function of the retained primaries alone. Hence this is
a valid restriction of a dense condition. The visible bit tests
on the last three items are those of AB.3, using interleaving
when required. The values of the first item are the elements of
$U$ represented by the displayed positions, read using §3.
This last reading is for stating the semantic equivalence now.
We will not use the Mostowski collapse as an $\infty$-Borel
test.

**Forcing test.** A formula about the model (4), using the fixed
bases, parameters of $V_p$ and the displayed tuple, holds on
an admissible input iff there is a supported condition passing
the visible tests with the prescribed collapse values and
forcing that formula on the canonical names. Use the forcing
relation over $V_p$ of the product with $\mathbb J$.

To check this, take first the actual input. A condition forcing
the formula can be strengthened in the generic to the dense
presentation and then restricted to its displayed support.
The restriction itself suffices. Against an alleged stronger
opposing condition move the remaining finitely many collapse
positions away from its domain, translate unprotected low bits
on their overlaps, and align the unprotected primary strings.
Then at all unconstrained tree slots align the incoming node
requirements with the target ones, as in AB.3. This includes
mixed tuples meeting both $F$ and its complement. For such a
tuple the transported argument is the target interleaving
up to a fixed ground shift computed by (2). The PB.4 correction
therefore uses a name evaluated at that one interleaving and
changes only its tree entry. No displayed tuple slot is changed.
This proves the restriction assertion.

Every admissible input is realized by a transformed generic.
The first sort uses AB.3. In the second sort take the finite
source positions identified by the primary orbits to the
positions in $F$, with the prescribed order. Apply the ground
primary shifts. At the finitely many tuple slots on $F$ apply
the full ground correction lists given by the intrinsic test.
These instructions are simultaneously legal, and preserve both
aggregates. For a supported condition passing the visible tests,
the same final correction as in AB.3 suffices to realize its
hidden requirements. At its common height take the full lists
of actual node indices before selection. These are in $K_0$ by
tree distributivity and primary closure. Correct by the padded
differences from the prescribed indices. The changes are zero
on every displayed branch at the actual arguments, so the input
is unchanged while the transformed generic now contains the
condition. This proves both directions of the forcing test.

## 5. Projection and the unused column

Let $Y\subseteq\mathcal P(\gamma)$ belong to $W$. Fix a term for
$Y$ with supports $S_0,F_0$. Use larger finite supports $S,F$
to present potential members, including the fixed input data
for $Y$. Any further parameter of $V_p$ can be obtained from
$a,d$ by evaluating a ground name described in $L(U,A)$ from
ordinals, $U,A$ and a finite tuple of elements of $U$. Use
additional positions of $F$ to provide that tuple. The term
can recover the represented elements by the collapse of §3
inside $W$. A parameter block or an element of its transitive
closure can be supplied from a subblock, reordering and applying
the prescribed ground instructions. These instructions have
wellorderable codes. In particular, once a term shape is fixed
there are no variable inputs outside the displayed blocks.
The decoding operations themselves can be used in defining
the term by set-level satisfaction. Only their forcing truth
tables will matter for the Boolean expression.

As in AL.3 choose a wellorderable set of ordinal term shapes
covering every $x\in Y$ by taking the first possible shape for
each $x$ and bounding the codes. Take all shapes below an
ordinal bound so this set of shapes belongs to $V_p$. Use a
uniform partial evaluation test via satisfaction with syntax
as data. For each shape $e$ use the two kinds of formulas
of AL.3: the assertion that the output is defined, is a
subset of $\gamma$ and belongs to the value of the term for
$Y$, and the separate assertions of membership of $\eta$
in the output for $\eta<\gamma$.

In $V_p$ take the forcing relation of §4 for these formulas.
The shape, formula index and supported condition **apart from
its collapse values** have a wellorderable index set. In
particular all the other entries are from the wellordered
presentations in $K_0$. Use the tuple $\vec u\in X$ of
collapse values in the increasing order of $F$ as the one
further argument. Use a default negative answer at wrong
lengths. This gives a single relation $D'\subseteq\beta\times X$
in $V_p$ for some ordinal $\beta$.

We explain how to supply all answers to this relation for one
such input without choosing or coding the elements of $U$
individually. For a relation in $V_0$ use its definition from
$U,A$, ordinals and one fixed tuple $\vec c\in X$. We can
assume $|\vec c|>0$ by adding an unused entry. At every ordinal
index $i$ the predicate on the concatenation
$\vec c\,^\frown\vec u$, with the first $|\vec c|$ positions
treated as variables, is a fixed $\mathrm{OD}_{U,A}$ subset
of $X$, hence some $Z_{f(i)}$. As in AL.1 the function $f$
is given jointly by ordinal data. For the relation $D'$ in
$V_p$ apply this reduction after going backwards through the
two wellorderable preparations, using all conditions forcing
membership as in AL.1. Read the answers forwards by ordinal
unions over the actual preparation filters. These are coded
by ordinals in $W$. Therefore all requests for $D'$ on
$\vec u$ are jointly $\infty$-Borel in the one supplied
vector $a(\vec c\,^\frown\vec u)$.

Here is the precise implementation in case the positions for
the two tuples overlap. Fix once and for all distinct actual
positions realizing $\vec c$ and store their primary arguments
as constants in the Boolean code. For a candidate block on
$F$, take the list of these fixed primaries followed by the
displayed primaries. Identify repetitions **modulo $D$** and
list the distinct orbits by first occurrence. The equality
pattern has finitely many possibilities at each shape. Test
it by the Boolean comparisons with ground shifts. Supply one
further legal tuple block with this many positions, in the
indicated order of orbits, and require its orbits to agree
with that list. Such a block always exists by taking the
actual underlying positions in the specified order. The
positions in this extra block need not have the same corrected
branches as the displayed block. Only their orbits matter.

For each possible repetition pattern use the predicate on the
shorter tuple obtained by first repeating positions according
to that pattern, then evaluating the preceding predicate on
the concatenation. This too is an $\mathrm{OD}_{U,A}$ subset
of $X$. Equivalently include the finite repetition maps in
the ordinal index of the truth table at the ground step.
The value field on the ordered whole tuple of this one extra
block therefore supplies all the required answers, including
when distinct actual positions have equal $J$-values. No
test for equality of arbitrary elements of $U$ is needed.
The nonempty fixed tuple ensures there is always a whole-tuple
slot in this additional block.

For each shape and each formula index take the union over
supported condition indices of the conjunction of the visible
bit tests with the truth-table answer. The collapse values
have been supplied semantically by the block and are checked
through the extra marker as just explained. By §4 these
Boolean tests give exactly the truth of the assertions in
$W$. Require the output to belong to $Y$ as above and check
it bit by bit against the input $x\subseteq\gamma$. Take the
union over all shapes with their admissibility and marker
tests, retaining the fixed subblocks for $Y$. This is the
same Boolean matrix as AL.4, with the supplied vector and
the finite repetition test in place of a joined real.
All variable data are coded by one subset of an ordinal,
using finitely many tagged low blocks and the two tuple
blocks. The block shapes, full index vectors, ground tables,
term codes and truth-vector indices are jointly wellorderable
in their respective code presentations. Thus this is one
$\infty$-Borel expression.

A member of $Y$ has an actual presentation and the single
additional marker just constructed. Conversely a passing
presentation has a defined output in $Y$ with precisely the
bits of the tested input. This proves $\infty$-analyticity.

Finally let $B=\{g_i\oplus h:i<\theta,\ h\in D_0\}$. The
proof of AL.5 applies using the supported forcing test of §4.
In detail, if an ordinal code in $W$ evaluated this set by
Boolean operations, give the code a finite-support description.
For each bit of the code include just the supported product
conditions forcing its truth in a name for the code. The
restriction assertion of §4 proves that this name evaluates
to the given code in the actual generic. It is fixed by the
automorphism of $P$ alone flipping one fresh low column on
an ordinal tail. The code accepts the actual fresh column
and rejects all its tail flips by unbounded disagreement
with every other low column. These evaluations are absolute
in the outer model by the rank function on the Boolean code.
Take one condition forcing all those evaluations and choose
a tail above its low-column domain. The flip fixes that
condition and the name and exchanges the two evaluations,
a contradiction. No preservation of the aggregates under
this last flip is needed.

## 6. Conservation conclusions and the role of the rank

Let $\mathcal T$ consist of $\mathrm{ZF}$, the assertion that
an amorphous set exists, and all of clauses 3–4 of the statement
above. The definition of $\mathcal T$ does not bound the rank
of the amorphous set.

**Arbitrary protected ranks.** Given a starting universe $V$
and ordinal $\alpha$, first pass to $V_0=L(U)$ for a transitive
$U=V_\beta^V$ containing $\omega$ as a subset, with $\beta$
larger than $\alpha$. Apply the construction with $A=\varnothing$.
It gives a model of $\mathcal T$ with the same $V_\alpha$ as
the original universe. Indeed $V_0$ already contains every
member of $U$. In passing from $V_0$ to $W$ no subsets of
$U$ are added, by (1), §3 and the singleton tuple map.
Induction on rank gives the stated agreement. In fact it
gives agreement through $V_\beta$.

Consequently $\mathcal T$ is conservative over $\mathrm{ZF}$
for structural $\Pi_2$ assertions in the sense that a fixed
full second-order sentence holds in every set-sized structure.
For a counterexample preserve a rank containing the structure,
its finite powers and the sets of all relations on those
powers. Satisfaction of the fixed sentence then agrees.
The same argument preserves any fixed finite type expansion
of a specified set-sized structure, taking a sufficiently
large rank first. It does not require the counterexample's
domain to inject into a power set of an ordinal.

**Fixed finite types.** Write $D_0^{\rm ty}=\omega$ and
$D_{j+1}^{\rm ty}=\mathcal P(D_j^{\rm ty})$. Here the index of
the real sort is one. For any fixed integer $d\ge0$ use
$U=V_{\omega+d}$, canonically equipotent with $D_d^{\rm ty}$.
Both $U$ and $U^{<\omega}$ are equipotent. For $d=0$ this is
the finite-set coding of $V_\omega$. At each successor use
disjoint tags on the preceding domain to code a finite sequence
of subsets by one subset, also marking the length. This proves
the assertion inductively without choice. Thus clause 2 above
gives an amorphous subset of $V_{\omega+d+3}$ and in particular
$\mathsf U_{d+3}$, the existence of a free ultrafilter on that
specified rank.

For a sentence with a universal block of variables of type
$d+1$, followed by an existential block of that type, followed
by a matrix with variables quantified only up to type $d$,
suppose the sentence fails in an original universe $V$.
Code a counterexample to the universal block by one predicate
$A\subseteq U^{<\omega}$ using disjoint tags. Take
$V_0=L(U,A)$. It has exactly the original sorts up through
type $d$ and contains the given counterexample. Since the
matrix is absolute, there is **no** witness to the existential
block in $V_0$. In passing to $W$ all the subsets of $U$ in
$V_0$ are preserved exactly. Thus the same failure holds in
$W$, which satisfies $\mathcal T+\mathsf U_{d+3}$, with an
amorphous witness at this rank. In particular:

* At $d=1$ the fixed $\mathsf U_4$ theory just obtained is
  conservative for $\forall A\subseteq R\,\exists B\subseteq R\,
  \varphi(A,B)$, with quantifiers in $\varphi$ over numbers
  and reals only. This is the $\Pi^2_2$ assertion in the above
  convention. It includes all projective sentences.
* At $d=2$ the corresponding $\mathsf U_5$ theory is conservative
  for $\Pi^3_2$ in that convention and hence for the entire
  language through third-order arithmetic.

The reason for the extra existential block is the initial
passage to the smaller model $L(U,A)$, where failure of
existence with a lower-type matrix persists. The construction
need not preserve all subsets of the top type from the
original universe before this passage. No sharpness assertion
about the number of alternating blocks follows from this proof.

**Why the fixed-rank assertion cannot be retained in the
structural result.** The assertion $\mathsf U_n$ at any
specified finite rank is itself expressible as a structural
$\Pi_2$ assertion. One can require full second-order induction
for a copy of the natural numbers and finitely many successive
extensional full power-set sorts. Use the absolute coding of
$V_\omega$ by $\omega$. Full second-order quantification
ensures that at every successor each subset of the previous
sort is represented. These conditions are categorical up to
isomorphism for the finite list of sorts. A second-order
predicate on the sort representing $\mathcal P(V_{\omega+n})$
can express that it is a free ultrafilter on $V_{\omega+n}$.
Take the universal structural assertion with the categorical
conditions as antecedent. The required structures exist in
$\mathrm{ZF}$. For the failure of the free-ultrafilter
assertion in a model of $\mathrm{ZF}$, see the $V^*=L(R)$
example of [the cardinal note, §10](anonymous-cardinals-dec14.md),
relative to consistency of $\mathrm{ZF}$. Therefore retaining
the fixed $\mathsf U_4$ would genuinely prevent structural
conservativity, even though it is compatible with the stated
finite-type conservativity.

All relative-conservativity uses are by set forcing and inner
relativization. Applied to a putative finite derivation one
uses the corresponding finitely many instances of the relevant
axiom schemes. A transitive-model assumption is unnecessary.
