# A countably complete ultrafilter at the fourth rank

This note combines the low forcing in [the finite construction](u4-structural-dec14.md)
with the simultaneous support blocks of [the dependent-choice construction](u4-dc-rank-dec14.md),
abbreviated **DR**. We use the affine tree lemma of
[the power-set construction](u4-power-base-dec14.md), §§2–4, and
the bounded-branch strengthening of [the choice supplement](u4-power-choice-dec14.md),
§1. The point of adding a separate low product to DR is to put the
ultrafilter at a fixed finite rank.

## Statement

Let $\nu$ be an uncountable regular cardinal. Use
$\mathrm{DC}_{<\nu}$ for dependent choice for histories of each
ordinal length below $\nu$, as in DR §9. Work in
$$
 V=L(U,A)\models\mathrm{ZF}+\mathrm{DC}_{<\nu},\qquad
 U\text{ transitive},\quad \omega\subseteq U,\quad
 X=U^{<\omega},\quad A\subseteq X.
$$
Suppose that for every infinite $\mu<\nu$ there are surjections
from $X$ onto $\mu$ and onto $X^{\le\mu}$. Here $\mu$ may be
an arbitrary ordinal, and $X^{\le\mu}$ is the union of the
spaces of histories through length $\mu$. The maps need not
be given uniformly.

**Theorem.** In a set-forcing extension there is an inner model
$W\supseteq V$ satisfying
$$
 \begin{gathered}
     \mathcal P(X)^W=\mathcal P(X)^V,\\
     W\models \mathrm{ZF}+\mathrm{DC}_{<\nu}
                 +\neg\mathrm{DC}_\nu+\mathsf{An}
                  +\exists\lambda\ V=L(\mathcal P(\lambda)).
 \end{gathered}
$$
Here $\mathsf{An}$ says that every set of sets of ordinals is
$\infty$-analytic. In $W$ some such set is not $\infty$-Borel.
The ordinal $\lambda$ may be the successor of an uncountable
regular cardinal. In $W$ there is an $F\subseteq\mathcal P^3(X)$
which cannot be linearly ordered and which has the following
property. It has size greater than every ordinal below $\nu$ in
the sense that it does not inject into any of them, while each
subset of $F$ or its complement injects into some such ordinal.
In particular the filter of sets with small complement is a
free $\nu$-complete ultrafilter on $F$ and pushes forward to one
on $\mathcal P^3(X)$. Completeness refers to intersections
indexed by ordinals below $\nu$.

For $U=V_{\omega+1}\simeq\mathbb R$ and $\nu=\omega_1$ this
gives $\mathsf U_4$ with a countably complete witness, together
with dependent choice. The resulting theory is conservative for
the indicated $\Pi^2_2$ formulas over $\mathrm{ZF}+\mathrm{DC}$,
as explained in §7. This assertion does not address optimality
over the stronger base with dependent choice.

## 1. Low preservation

Put
$$
 H=\mathrm{HOD}^{V}_{U,A},\quad
 \theta=\ell(X),\quad
 P=\operatorname{Fn}_{<\theta}(\nu\times\theta,2)^H,\quad
 D_0=\{h\in H:h\subseteq\theta\text{ is bounded}\}.
$$
In $H$ only the fixed parameters $U,A$ and ordinals are allowed.
The Lindenbaum number $\ell(X)$ is the first positive ordinal
which is not a surjective image of $X$. In particular $\nu\le\theta$.
Section 1 of the finite construction gives regularity of $\theta$
in $V$, hence in $H$, and an injection
$\theta\hookrightarrow\mathcal P(X)$ in $V$. Briefly, for each
positive $\alpha<\theta$ choose least ordinal data for a
surjection realized with some tuple in $X$. Varying that tuple
and the input gives uniform surjections $X\to\alpha$, using
$X\twoheadrightarrow X^2$. This rules out a shorter cofinal list.
Coding their prewellorderings yields the injection.

For $G$ generic by $P$, no subset of $X$ and no function from
$X$ into any fixed ground set is added. The covering argument
of the finite construction uses just closure of the order in
$H$ and works for the present $\nu$ columns. For clarity, the
family of dense open sets for decisions of values, below a
condition forcing that the name is such a function, is definable
from $U,A$, ordinals and one tuple in $X$. This uses only the
definition of the family itself, even if the range is not in
$H$. Vary the defining tuple, using the full cone at failures.
Repeatedly take the first stronger condition in the canonical
$H$-order meeting some still uncovered demand and mark all
demands it meets. At limits below $\theta$ use the first
lower bound in $H$. The recursive sequences of conditions
belong to $H$ by their definitions and hereditary membership,
since the varied family is defined without an individual tuple.
If this lasted for $\theta$ steps first coverage would map
$X^2$ onto $\theta$. Hence a whole assignment of ground
values can be decided on a stronger cone, proving the claim.
Use constant padding when there are no demands. It follows
also that the extension adds no sequences of old elements of
length below $\nu$, by taking pullbacks along old surjections.

We record why $V[G]\models\mathrm{DC}_{<\nu}$. Fix a choice
problem of length $\mu<\nu$ there. In $V$ a name for the set
of possible choices has a set of immediate subnames. That
set, if nonempty, is covered by a ground map $\eta\times X$
for an ordinal $\eta$, by finite relative definitions in
$L(U,A)$ and a common bound on the ordinal data. In $V[G]$
evaluate these names, ignoring invalid outputs. At each valid
history use the least ordinal index for which some tuple
produces a permitted next value. The histories of tuples
realizing these least indices form a tree on $X$, extending
every valid history of length less than $\mu$ and closed at
limits through $\mu$. Every history of length at most $\mu$
is old. By the assumed coding of histories and preservation
of subsets of $X$, the whole tree is old. Its extension and
limit properties for old histories therefore hold in $V$.
Use dependent choice there on this tree, with a default at
invalid histories. The resulting branch and the evaluated
names reconstruct a solution in $V[G]$. This proof does not
appeal to preservation of dependent choice by distributivity
alone.

The collapse
$$
              \mathbb J=\operatorname{Fn}_{<\nu}(\nu,U)
$$
is the same actual forcing in $V$ and $V[G]$. Indeed its small
functions can be listed by sequences of ground elements of
length below $\nu$, no such sequences are added and $\nu$
is still regular. Force with the product, writing $J:\nu\to U$
for the collapse union. Over either ground the collapse adds
no sequences of ground elements of length below $\nu$. Use
the decision recursion of DR §§1,9 for each length, taking
unions of the successive partial functions. Choice for the
corresponding shorter families and regularity of $\nu$ bound
their domains. In particular
$$
   V[J,G]\text{ adds no sequences of members of fixed sets of }V
                              \text{ of length below }\nu.
           \tag{1}
$$
Every $u\in U$ occurs unboundedly often in $J$.

## 2. Comparison models and high coordinates

Use an ordinal code $E\in H$ for the following data as computed
in $H$. Include $P$, $D_0$, the sets of permutations of $\nu$,
joint vectors in $D_0^\nu$, the injections $\beta\hookrightarrow\nu$
and joint vectors in $D_0^\beta$ for $\beta<\nu$. Also include all
the low prefix tables
$$
       \mathcal D_{\beta,\alpha}
          =\bigl((2^\alpha)^\beta\bigr)^H
                   \quad(\beta<\nu,\ \alpha<\theta).
$$
These data have a single wellfounded ordinal diagram since
$H$ satisfies choice. Let
$$
             M=V[J],\qquad K=\mathrm{HOD}_E^M.
$$
As in DR §1, $M=L[z]$ for $z\subseteq\nu$ coding the collapsed
diagram of $U,A,J$. Homogeneity gives $K\subseteq H$ since
$\mathbb J$ is definable in $V$ from $U,A$ and ordinals
and $E\in H$. The coded low data belong to $K$ by collapse.
The ordinal-set Vopěnka forcing gives $M=K[t]$ for an order
$T\in K$ as in DR §1. In particular $V[J,G]=K[t,G]$ with
the indicated product of actual orders $T\times P$.

Prepare the truth tables $Z_{\beta,\zeta}$, $D_\beta$ and
$L_\beta$ of DR §1 with $U$ in the role of its transitive
set $X$. Thus the inputs of length $0<\beta<\nu$ are members
of $U^\beta$. Use the same disjoint length tags. The collapse
index lists are
$$
           I_J=\bigcup_{0<\beta<\nu}
                      \operatorname{Inj}^K(\beta,\nu).
$$
These belong to $K$. By the low diagram and $K\subseteq H$
the two models in fact agree on these injection sets.

Choose $\rho$ regular uncountable in $K$, above $\theta,\nu$,
the truth-table length bound, the size of $I_J$, the sizes of
$P,T$, and all the coded low data, including their transitive
closures, in $K$. Use the two preparations $a,d$ of DR §1.
Write $K_0=K[a,d]$, $V_p=V[a,d]$, $\lambda=\rho^+$ as computed
in $K_0$. In $K_0$ take the primary forcing
$$
      C^{I},\qquad C=2^{<\rho},\qquad
      I=(\nu\times D_0)\sqcup\nu.
$$
Write $b_{i,h}$ and $b_j$ for the respective primary columns,
and $D$ for the ground bounded shifts on $\rho$. The two
tree systems are as follows.

* At each low slot $(i,h)\in\nu\times D_0$ the argument is
  $b_{i,h}$ and the labels are $(\xi,m)\in\theta\times 2$.
* At each $s\in I_J$ of length $\beta$ the argument $c_s$ is
  the interleaving of $(b_{s(j)}:j<\beta)$ as in DR §2. The
  labels are $D_\beta\times2$, tagged disjointly from the
  first sort.

Use the full tree product on exactly these slots and labels,
writing $v$ for the family of branches and $Q$ for the
resulting iteration of the primary and tree orders. This
mixed list satisfies the tree lemma. For a fixed label the
arguments in different slots are distinct modulo $D$ and
every argument is $C$-generic. There are fewer than $\rho$
slots and labels. The low columns use precisely the original
list construction, and the remaining interleavings use the
verification in DR §2. Different sorts use disjoint labels,
so there are no additional equalities to handle in the
sealing proof. We have the branch uniqueness up to bounded
change, the absence of branches at unrepresented pairs, and
absence at a deleted slot with its label, as in DR §2. The
small forcing at the end of that calculation is now $T\times P$.

Take the high generic $q_*$ and use the notation
$$
  V'=V_p[q_*,G],\qquad
  \mathcal U=V_p[J,q_*,G]=K_0[(b_i)_{i\in I}][v][t,G].
$$
Here $(b_i)_{i\in I}$ denotes the full primary array with
the disjoint tags understood. Over $V_p$ the three actual
orders $\mathbb J,P,Q$ are in product. To see exactly what
is preserved, apply the comparison in DR §1 to the two
preparations and $Q$, with $T\times P$ in place of $T$ on
the choice side. Thus $\mathcal U$ adds no ordinal sequences
of length below $\rho$ over $V[J,G]$. In particular (1) holds
also with $\mathcal U$ on the left, by wellordering the
relevant sets in $V[J,G]$. The cardinal $\nu$ is still regular,
and no sequence of length below $\nu$ is cofinal in $\theta$,
even if the cardinals of $V$ above $\nu$ change. The ground
$X$ has an enumeration of length $\nu$ in $V[J,G]$ from $J$,
so each step preserves subsets of $X$ there. On the side
omitting $J$, use the product intersection at each step over
the preceding uncollapsed model with $G$ adjoined. All high
orders are actual fixed posets at the corresponding step.
Consequently
$$
                \mathcal P(X)^{V'}=\mathcal P(X)^V.
                    \tag{2}
$$

## 3. The two families of blocks

Use $\mathscr B$ of DR §3 on the $J$ slots, with its canonical
initial blocks $B[\beta]$. The entire definition including the
allowed translations of all internal subtuples is unchanged.

For the low side let $g_i$ be column $i$ of $G$. For
$0<\beta<\nu$, take $s\in\operatorname{Inj}^H(\beta,\nu)$ and
$\vec h\in(D_0^\beta)^H$. Set
$$
    y_j=g_{s(j)}\oplus h_j,\qquad
    u(j,h)=(s(j),h_j\oplus h)
                    \quad (j<\beta,\ h\in D_0).
$$
The low representatives at the latter slots are $y_j\oplus h$.
Use the following canonical data:
$$
 \left(
   (y_j)_{j<\beta},
   (b_{u(j,h)})_{j,h},
   \bigl(v_{u(j,h),(\xi,(y_j\oplus h)(\xi))}\bigr)_{j,h,\xi}
 \right).
                 \tag{3}
$$
The subscripts are positions in the array. The original $s,\vec h$
are not included as labels. Permit a joint shift of the high
primary array by a member of $(D^{\beta\times D_0})^{K_0}$.
Permit also a joint correction of the branches by the rule
of DR §3, formula (2) there. Namely take two full $K_0$ lists
of node indices at a common height, with indices
$(j,h,\xi,m)$ including both possible $m$. Evaluate the two nodes
at each newly presented primary for the given label, take the
padded difference, and translate the branches by the resulting
list restricted to the selected labels. The low tuple $y$ is
unchanged. Let $\mathscr L$ consist of all such blocks. Write
$L[\beta]$ for the initial block with $s=\mathrm{id}_\beta$,
$\vec h=0$ and no high corrections.

The aggregate of low blocks is invariant under the following
actions in addition to independent motions of the $J$ system.
Allow $\pi\in\operatorname{Sym}(\nu)^H$ and
$\vec\epsilon\in(D_0^\nu)^H$ acting by
$$
    g'_{\pi i}=g_i\oplus\epsilon_i,\qquad
    (i,h)\longmapsto(\pi i,h\oplus\epsilon_i)
                   \quad\text{on the high slots}.
           \tag{4}
$$
The second map belongs to $K_0$ by the low diagram $E$. It
preserves the selected labels under this transport. Indeed
$g'_{\pi i}\oplus(h\oplus\epsilon_i)=g_i\oplus h$. The lists
used in (3) are carried to permitted lists by replacing $s$
with $\pi\circ s$ and $h_j$ with $h_j\oplus\epsilon_{s(j)}$.
Allow also independent joint high shifts and tree translations
with full instructions in $K_0$, as in DR §3. The closure
of corrections under composition follows there by passing
to a common higher level and recording whole index arrays.
One must use all entries before selection, since $G$ need not
belong to the primary and tree extension of $K_0$.

Define
$$
                   W=L(U,A,a,d,\mathscr B,\mathscr L)^\mathcal U.
                   \tag{5}
$$
It contains $V_p$ and all the coded tables and corrections.
Each individual block has an ordinal code by a subset of
$\lambda$. If a tree coordinate is omitted by the selection
rules, deleting it and retaining all other coordinates, $t$
and $G$ leaves a model containing (5). In fact it has the
whole selected data and all correction instructions defining
both aggregates. The representations use only the indicated
selected branches. By absence there is no branch in $W$
through the deleted tree.

## 4. Supports, preservation and dependent choice

Every individual parameter in the relative construction
has a description from the fixed bases, ground parameters in
$V_p$, $B[\beta]$ and $L[\beta]$ for some $0<\beta<\nu$.
For the $J$ family this is DR §4. For the low family, the
range of $s$ is bounded below $\nu$ by its regularity.
The initial low block on a sufficiently long segment contains
all slots $(s(j),h)$ needed for (3). Reindex the $h$-positions
using $\vec h$, then apply the ground instructions. Parameters
in the transitive closures need only the corresponding component
positions. A description works on all longer segments by
restriction.

For a formula with such parameters, restrict a forcing condition
as in DR §4. Use the dense presentation with ground primary
strings and full node-index data at a common level. Strengthen
so that $J$ is assigned on $\beta$. Keep the following.

* The $J$-assignments on $\beta$, second-sort primary strings
  on $\beta$, and tree requirements on every $s\in I_J$ with
  range in $\beta$.
* The low condition on $\beta\times\theta$, the first-sort
  primary requirements on $\beta\times D_0$, and all tree
  labels above the latter slots.

Elsewhere use empty requirements. This is a legitimate
restriction. It forces the same formula as the original
condition. Indeed, given an opposing extension, make the
unrestricted $J$ part compatible by a permutation in $K$ off
$\beta$ followed by corrections, as in DR §4. On the low
side fix $\beta$ and translate the disagreements of the
two $P$-conditions on the overlap outside $\beta$. This is
one legitimate $\vec\epsilon$ in $H$. Its graph is computed
from the two low conditions in $H$, and all sections are
bounded because each condition has size below $\theta$
there. Apply (4). For all the free high coordinates of both
sorts correct primary disagreements on the overlap. At the
free tree coordinates make the transported node compatible
with the target at the shorter height by their padded
difference. As in DR §3 both nodes are names in the single
target argument, undoing the primary shift where required.
The list of instructions belongs to $K_0$ since the low
relabeling belongs to $K_0$ and the underlying high conditions
are in $K_0$. No fixed slot is changed. The moved parameters
are unchanged, which is incompatible with the opposing decisions.

For any subset of a fixed old set in $W$, test membership by
all these restricted conditions forcing membership under a
fixed description, as in DR §4. Use the actual low and high
generics and the ground tuple $J\restriction\beta$. This puts
the subset in $V'$. Equation (2) gives exactly the asserted
preservation of subsets of $X$.

Moreover,
$$
                      W^{<\nu}\subseteq W
                         \qquad\text{in }\mathcal U.
                   \tag{6}
$$
Indeed choose descriptions for fewer than $\nu$ entries in
the choice model $\mathcal U$. Regularity bounds all the
initial segments by a single $\beta<\nu$. For the low blocks
each $s$ and each $\vec h$ belongs to a fixed old set in $H$.
The sequence of all of them is old by (1) with $\mathcal U$.
The same holds of the $J$ index lists, all ordinal codes and
all individual $U$ parameters. The correcting instructions
range over a wellordered set in $K_0$. Their sequence of
indices is old as well. Consequently the two actual initial
blocks and data already in $W$ reconstruct the whole sequence,
using set-level satisfaction for the individual definitions.
This proves (6), including when the sequence of low lists is
not itself in $H$. Any dependent-choice assignment of length
below $\nu$ in $W$ now has a solution in $\mathcal U$, since
each history in that recursion lies in $W$. Its solution lies
in $W$ by (6).

## 5. Recognition of the low block

The tests for $\mathscr B$ remain those in DR §5. We give
the exact tests for a proposed low block with array
$(y_j,b'_{j,h},w'_{j,h,\xi})$ of length $0<\beta<\nu$.

1. The $y_j$ are subsets of $\theta$, pairwise inequivalent
   by $D_0$. For every $\alpha<\theta$ require
   $(y_j\restriction\alpha:j<\beta)\in\mathcal D_{\beta,\alpha}$.
2. For each $j,h$, require $b'_{j,h}$ to be $C$-generic over
   $K_0$, and $w'_{j,h,\xi}$ to be a branch through the tree
   at that argument with label $(\xi,(y_j\oplus h)(\xi))$,
   for each $\xi<\theta$.
3. For each $\alpha<\rho$ the joint array of primary prefixes
   through length $\alpha$ must belong to $K_0$.
4. At every height below $\lambda$ a full list of node indices
   in $K_0$ for all $(j,h,\xi,m)$ must give the displayed
   branch prefixes at the selected labels in the proposed
   presentations.

Every actual block passes. For the low prefix test use the
density of assigning all bits on the relevant
$s[\beta]\times\alpha$ in $H$. Each such rectangle has size
below $\theta$ there. The joint high tests follow by the
primary closure and tree distributivity used in DR §5.

Conversely the second test and absence show that at each
$j,h$ the high presentation belongs to an actual low slot
modulo $D$. The first-sort labels occur only at those slots.
An incorrect value of even one bit of its low representative
would require a branch at an omitted tree. Hence
$y_j\oplus h$ is precisely that representative. The low
columns are pairwise inequivalent modulo $D_0$ by density.
Using $h=0$ and the first test gives an injective list
$s:\beta\to\nu$ and $h_j\in D_0$ such that
$y_j=g_{s(j)}\oplus h_j$. For other $h$ the unique slot must
then be $u(j,h)$ of (3).

The following step is necessary. Neither the list $s$ nor the
whole vector of $h_j$ has yet been shown to belong to $H$.
By (1) in $\mathcal U$ there are bounds $\gamma<\nu$ on the
range of $s$ and $\alpha<\theta$ on all the shifts. Choose
$\alpha'>\alpha$ below $\theta$ so that the columns with
$i<\gamma$ are pairwise distinct on $[\alpha,\alpha')$.
Indeed in $H$ one can extend any condition by assigning
distinguishing strings above both $\alpha$ and all its
previous heights to all those columns. The rectangle has
size below $\theta$ since $\gamma<\nu\le\theta$. This
establishes the required density and hence existence of
$\alpha'$. The actual matrix
$(g_i\restriction\alpha':i<\gamma)$ belongs to $H$ by the
same rectangle density. The proposed matrix of length
$\alpha'$ belongs to $H$ by test 1. Comparing rows on the
distinguishing interval inside $H$ recovers exactly $s$.
Taking their differences below $\alpha$ now recovers the
joint vector $\vec h$ in $H$. This argument also covers
$\theta=\nu$.

By the low diagrams these lists are in $K_0$, so the actual
high arrays can be reindexed by them there. The high primary
differences are individually in $D$. A common bound below
$\rho$ exists by regularity in $\mathcal U$ and the number
of slots. At that bound test 3 and the actual ground prefix
matrix give a joint shift in $K_0$. Finally all the displayed
branches agree eventually with the actual branches by the
bounded-branch lemma. Take a common bound below $\lambda$.
Test 4 and the actual full index vector at that bound in the
shifted presentations provide exactly the two lists for the
allowed correction. This proves membership in $\mathscr L$.

All tests are $\infty$-Borel on ordinal codes. Indeed the
extra low tests quantify only over fixed ordinals and the
ground tables in $E$. The remaining coding tables of DR §5
have hereditary size at most $\lambda$ in $K_0$, and this
remains true after adding the current slots and tests by
the choice of $\rho$. Their ordinal codes therefore put them
in $W'=L(\mathcal P(\lambda))^W$. As in DR §5 each candidate
block belongs to $W'$ by its code, and both tests are absolute
there. Both aggregates lie in $W'$. Use $\mathscr B$ to
recover $U,A$ by the quotient and collapse in DR §5. The
preparations have ordinal codes in $W'$ too, so (5) implies
$W'=W$. The regularity and successor calculations at
$\rho,\lambda$ follow from the corresponding calculations
in $K_0$ and $\mathcal U$.

## 6. The projection and the free ultrafilter

We specify the changes required in DR §6. On proposed blocks
of the two sorts of one common length $\beta$, a restricted
condition uses exactly the positions in §4. Require that its
low bits agree with the proposed $y_j$, its primary strings
extend to the proposed primary values in each sort, and its
tree nodes on all selected labels lie along the proposed
branches. The collapse assignment is the value tuple of the
second-sort block in the sense of DR §6.1.

For a formula over (5), with fixed ground parameters and the
two blocks, truth is equivalent to the existence of a restricted
condition with this collapse assignment passing the indicated
tests and forcing the formula on the canonical initial blocks.
For the forward implication on the actual initial blocks use
the restriction calculation of §4. Every other pair is realizable
as initial blocks by transformations of the generic. For the
low part, §5 gives a joint $H$-injection and $H$-shift list.
Extend the movement of these indices onto $\beta$ to a
permutation in $H$, using that both complements have size
$\nu$. Extend the shift list by zero elsewhere and apply (4).
The initial low tuple and the reindexed slots now correspond
to the proposed list. The joint $K_0$ shifts and correction
tables realizing the rest of that block give the required
high transformations. The second-sort action of DR §6.1
operates independently. The aggregates stay fixed, proving
the forward implication. For the converse use the full
index lists of the actual nodes on both sorts at the common
height of the restricted condition. Translate to the prescribed
nodes by their full padded differences, as in DR §6.1. All
these corrections vanish on the selected entries. Thus the
same blocks are displayed while the transformed generic meets
the required condition, proving the equivalence.

Fix $Y\subseteq\mathcal P(\gamma)$ in $W$ and a description
from two initial blocks of one length $\beta_0$. On a longer
pair insist on these fixed subblocks by bit equality. For
possible outputs $x\in Y$ take the ordinal templates of
DR §6.3, adding the following instructions. A low parameter
block is read by a ground list $s,\vec h$ on positions of the
longer low block, reindexing all its $D_0$-slots, and applying
the specified full ground correction data. These instructions
are wellorderable in $V_p$ by $E$ and the high tables.
Individual members of $U$ are supplied by positions in the
second-sort block. Bound the set-level definitions and include
the same shapes on every greater length as in DR §6.3.
All members have actual presentations by §4.

Apply the preceding forcing equivalence to the assertion of
unique defined output in $Y$ contained in $\gamma$, and to
each of the separate assertions of membership of an
$\eta<\gamma$ in that output. In $V_p$ the joint forcing table,
apart from the variable collapse assignment, has an ordinal
index set. Indeed the restricted low conditions are from
$P\in K_0$ and every other new instruction is from the
wellordered tables just described. Thus the table is a
relation on
$$
             \chi\times\bigcup_{0<\beta<\nu}U^\beta
$$
for an ordinal $\chi$. The tuple spaces are old by (1)
and the high comparison. The reduction of DR §6.2 applies
literally, using only the two preparations before returning
to $V=L(U,A)$. The reduction supplies finitely many fixed
primary anchors in the second sort. On pairs of sufficient
length require those anchors modulo $D$ at their specified
positions. Read every ground answer using the whole-tuple
truth field in that sort. Taking the wellordered union over
restricted conditions of the conjunction of the visible
tests and that answer now gives the Boolean tests for all the
assertions. Require the membership assertion for the output
and agreement of its bits with $x$, as in DR (4). This is
one $\infty$-Borel test with a pair of coded blocks as its
single ordinal-set witness. It has a witness exactly for
$x\in Y$, by the forcing equivalence and the availability of
arbitrarily long actual presentations. This proves $\mathsf{An}$.

Let
$$
      B_0=\bigcup_{i<\nu}(g_i\oplus D_0),\qquad
      F_0=\{g_i\oplus D_0:i<\nu\}.
$$
Both are in $W$ using length-one low blocks. If $B_0$ had
an $\infty$-Borel code, take its ordinal code with a
description supported on $\beta$ as in §4. The bit test
by restricted conditions puts that code in
$$
                   V_p[J,q_*,G\restriction\beta],
$$
where the last filter keeps just the first $\beta$ low
columns. The actual old order $P$ factors over the partition
at $\beta$ by restriction and union in $H$. Thus the remaining
columns are generic over the displayed model. For any
$i\ge\beta$, the code accepts $g_i$ and rejects all
$g_i\oplus[\eta,\theta)$ for $\eta<\theta$, by independence
of the other columns and boundedness of $D_0$. The inputs
belong to $W$ and evaluations are absolute by recursion.
A single condition in the remaining low factor therefore
forces all these answers. Choose $\eta$ beyond its assigned
heights at $i$. An unbounded flip there from $\eta$ onwards
is an automorphism of that low factor fixing the condition
and code and interchanging the two inputs. This contradiction
proves failure of the Boolean level. The unbounded flip is
used only on the factored low forcing.

For $Y\subseteq F_0$ in $W$ fix a description supported on
$\beta$. All classes with indices $i\ge\beta$ have the same
membership. Otherwise take a dense condition deciding opposite
answers on two such indices. Transpose those indices, correct
the low overlap by bounded shifts in $H$, and make all the
free high slots compatible as in §4. This fixes the parameters
and interchanges the designated classes, a contradiction.
The same transposition of two arguments prevents a strict
linear order on $F_0$. The classes inside $\beta$ are
enumerated by the tuple in $L[\beta]$, while the whole
family has size $\nu$ even in the choice model $\mathcal U$.
Consequently every subset or its complement has size below
$\nu$ in $W$. The filter of sets with small complement is an
ultrafilter, free and $\nu$-complete by regularity and choice
for the shorter families in $W$. An injection of $\nu$ into
$F_0$ would give two disjoint subfamilies of size $\nu$.
But each shorter injective history extends by another point,
so $\mathrm{DC}_\nu$ fails.

Use the injection $\theta\hookrightarrow\mathcal P(X)$ from
§1. Its direct-image maps at two further levels give an
injection $\mathcal P(\mathcal P(\theta))\hookrightarrow
\mathcal P^3(X)$. Take $F$ to be the image of $F_0$. The
ultrafilter transports along this injection and along the
inclusion of $F$ in $\mathcal P^3(X)$. The failure of linear
order gives $\neg\mathrm{KWP}_1$, and the power-set base gives
$\mathrm{SVC}(\mathcal P(\lambda))$, $\mathrm{KWP}_1^*$ and
$\mathrm{KWP}_2$ as in DR §7. This completes the theorem.

## 7. Fixed types

The details of the ground coding and an independent proof
of low preservation and prefix identification are in
[the low-column note](u4-dc-prefix-dec14.md). We give the
consequences here, with the type conventions explicit.

The history axiom for an infinite cardinal $\mu$ gives the
same axiom at all lengths of cardinality at most $\mu$.
For lengths below $\mu$ use padding. Inductively at a
successor append a point, and at a limit $\alpha$ take a
continuous cofinal decomposition into intervals with endpoints
below $\alpha$. The number of intervals is at most $\mu$.
By induction, after any legal earlier history there exists
a solution on the next interval. Apply dependent choice at
the length of the decomposition to choose the successive
interval histories. Their concatenation is the required
solution. Thus cardinal lengths or ordinal lengths give
the same $\mathrm{DC}_{<\nu}$ here.

Let $d\ge1$ be finite and put $Y=V_{\omega+d-1}$,
$U=\mathcal P(Y)$. Write $\nu=\ell(Y)$ and assume
$\mathrm{ZF}+\mathrm{DC}_{<\nu}$. Then $\nu$ is regular
by the cofinal list argument of the low-column note.
Alternatively, for a fixed infinite cardinal $\mu$ which
is a surjective image of $Y$, assume $\mathrm{DC}_\mu$ and
use $\nu=\mu^+$. Here regularity follows by choice for
$\mu$-indexed families and the two formulations of the
history axiom agree as just proved. In either case every
positive $\alpha<\nu$ is a surjective image of $Y$.

With any specified predicate $A\subseteq U^{<\omega}$ first
pass to $L(U,A)$. The ordinals in question have the same
definitions there. A map of $Y$ onto $\alpha$ yields a
prewellordering whose code is in $U$, since $Y$ admits
uniform coding of finite tuples. Its quotient gives such a
map in the inner model. Conversely the inner maps are
actual maps. In the successor case all relations on $\mu$
are also coded in $U$ by pullback along a fixed map, giving
the same successor cardinal. In the final $W$ these ordinal
computations still agree, because $Y,U$ and the relations on
$Y$ are unchanged.

Every history of length $\alpha<\nu$ of finite tuples from
$U$ is coded by a single member of $U$. Use a fixed
surjection $Y\to\alpha$ for positive $\alpha$ and pull
back the membership diagram to $Y^2$, with tags for the
finite tuple code and the domain. The same map permits all
shorter lengths by a domain marker. Therefore those histories
belong to the inner model, the hypotheses about $X$ hold,
and $\mathrm{DC}_{<\nu}$ transfers to $L(U,A)$ by the
least-data recursion of DR §8 at each length. This last
transfer uses the original choice axiom on histories of
tuples, not an internal choice of the required surjections
as $\alpha$ varies.

A counterexample to a sentence
$$
                  \forall A\ \exists B\ \varphi(A,B)
$$
with $A,B$ of type $d+1$ and the matrix quantified only
through type $d$, where type zero is the integers, can be
coded as the fixed predicate $A$ above. Finite blocks of
variables can be combined by disjoint tags. Nonexistence
of a witness $B$ persists in $L(U,A)$ since the lower
sorts are unchanged. It persists in $W$ since the theorem
preserves all subsets of $X$, hence of $U$, in that inner
model. Because $X$ and $U$ are equipotent, the theorem gives
a free $\nu$-complete ultrafilter on $V_{\omega+d+3}$,
supported on a family as in the statement. This proves
$\Pi^{d+1}_2$ conservativity in the stated convention with
the additional conclusions of the theorem and §6.

At $d=1$, $\nu=\omega_1$ and the base is
$\mathrm{ZF}+\mathrm{DC}$. Thus one can require a countably
complete free ultrafilter on $V_{\omega+4}$, failure of
$\mathrm{DC}_{\omega_1}$, the indicated low family, the
power-set base and the analytic and choice conclusions, with
$\Pi^2_2$ conservativity and therefore projective
conservativity over this base. This conclusion does not
follow from the finite-support construction, whose amorphous
witness itself contradicts dependent choice.
