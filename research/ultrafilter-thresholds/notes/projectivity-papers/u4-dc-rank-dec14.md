# Rank preservation with dependent choice and one projection

This note gives the dependent-choice version of the coding construction.
It uses the tree lemma of
[the power-set note](u4-power-base-dec14.md), the extra branch
property in [the choice supplement](u4-power-choice-dec14.md),
and the idea of recording all ground ordinal-definable tests from
[the projection argument](u4-analytic-lift-dec14.md).
The [finite-support version](u4-structural-dec14.md) concerns
grounds without dependent choice. The present construction uses
countable supports and does not add an amorphous set.

Write $\mathsf{An}$ for the statement that every
$Y\subseteq\mathcal P(\gamma)$, for any ordinal $\gamma$, is the
projection of an $\infty$-Borel test on
$\mathcal P(\gamma)\times\mathcal P(\tau)$ for some ordinal $\tau$.
An $\infty$-Borel test is a wellfounded Boolean expression on a
wellorderable set of nodes whose leaves are coordinate tests.

**Theorem.** Suppose $V\models\mathrm{ZF}+\mathrm{DC}$,
$X$ is a nonempty transitive set, $A\subseteq X^{<\omega}$, and
$V=L(X,A)$. For every ordinal $\xi$ there is an inner model $W$
of a set-forcing extension such that
$$
 \begin{gathered}
     V\subseteq W,\qquad V_\xi^W=V_\xi^V,\qquad
     \mathcal P(V_\xi^V)^W=\mathcal P(V_\xi^V)^V,\\
     W\models\mathrm{ZF}+\mathrm{DC}+\mathsf{An}
                  +\exists\lambda\ V=L(\mathcal P(\lambda)).
 \end{gathered}
$$
Here $\lambda$ may be the successor of an uncountable regular
cardinal $\rho$. In $W$ there is a set of subsets of $\rho$
which is not $\infty$-Borel. A family of sets of subsets of
$\rho$ has no linear order and carries a free countably complete
ultrafilter. In particular $W$ has $\mathrm{KWP}_2$ and
$\mathrm{KWP}_1^*$ but not $\mathrm{KWP}_1$.

A consequence, proved in §8, is structural $\Pi_2$ conservativity
over $\mathrm{ZF}+\mathrm{DC}$ of the displayed theory with these
additional conclusions. The high-rank ultrafilter in this result
is not required to live on any prescribed low rank.

## 1. Collapse and comparison

Put $\nu=\omega_1^V$. It is regular by dependent choice. Force
over $V$ with
$$
             \mathbb J=\operatorname{Fn}_{<\nu}(\nu,X)
$$
and let $J:\nu\to X$ be the generic union. The conditions are
partial functions with countable domain, ordered by extension.
A countable descending chain has a lower bound by union.
Dependent choice in the ground gives a descending sequence of
conditions deciding all entries of any given name for an
$\omega$-sequence of members of a fixed old set, starting below
any condition forcing this assertion. Thus $J$ adds no such
sequences. In particular $\nu=\omega_1^{V[J]}$, and every
restriction of $J$ to an old countable set of indices belongs to
$V$. Reindexing by permutations of $\nu$ gives weak homogeneity.
For each $x\in X$ the set of positions carrying $x$ is unbounded
in $\nu$ by density.

The comparison model $M=V[J]$ has the form $L[z]$ for a subset
$z$ of $\nu$. Code on $\nu$ the equality and membership relations
between the values of $J$, and membership of the corresponding
finite tuples in $A$. The quotient of the equality relation with
the membership relation is wellfounded and extensional, with
transitive collapse $X$. The quotient map recovers $J$ and the
remaining tags recover $A$. Thus $L[z]$ contains $V$ and the
collapse generic. In particular $M$ satisfies choice.

Let $K=\mathrm{HOD}^M$. Weak homogeneity gives $K\subseteq V$.
Indeed the ordinal codes of the wellordered transitive closures
of its members are ordinal-definable in the collapse extension,
hence belong to $V$ by the ground forcing relation. The class $K$
in $V$ is uniformly determined by the collapse and its forcing
relation. As in §1 of the power-set note, $M=K[t]$ for a set
forcing $T\in K$. Use the nonempty ordinal-definable subsets of
$\mathcal P(\nu)^M$, coded by their least ordinal definitions
and ordered by inclusion. The indices of sets containing $z$
are generic over $K$, since an uncovered remainder for a dense
set in $K$ would give another nonempty condition. The filter
recovers $z$ via its individual bit tests. This argument uses an
ordinal-set code for the collapse, with no assertion that $z$
is a real.

For each $0<\beta<\nu$ enumerate in $V$ all $\mathrm{OD}_{X,A}$
subsets of $X^\beta$ by their least ordinal definition codes.
The fixed parameters are $X,A$ as entire objects. No individual
elements of $X$ are permitted as further parameters in these
definitions. Use a common ordinal bound $\delta$ for the lengths,
padding by empty sets, and write the lists as
$(Z_{\beta,\zeta}:\zeta<\delta)$. These lists need not be in
$K$. For $u\in X^\beta$ let $L_\beta(u)$ be the bit vector
recording the following.

* Each truth $u\in Z_{\beta,\zeta}$ for $\zeta<\delta$.
* The equality and membership relations on the entries of $u$.
* For each finite list of positions, with repetitions allowed,
  membership of the corresponding tuple in $A$.

The list of positions may be empty. All bit index sets $D_\beta$
are fixed disjointly tagged ordinal sets in $K$ using $\beta,\delta$,
with $\beta$ included in the tags. The notation $L_\beta(u)$ here
denotes a vector and does not denote a constructible level.

Let
$$
       I=\bigcup_{0<\beta<\nu}
                  \{s\in K:s:\beta\hookrightarrow\nu\}.
$$
The domain of each such $s$ is an actual ordinal $\beta$. The
cardinal $\nu$ remains regular in $K$, but it may exceed
$\omega_1^K$. No enumeration of a countable set in $V$ by a
countable set of $K$ is being assumed.

Choose an uncountable regular cardinal $\rho$ in $K$ strictly
above $\nu,\delta$, the $K$-sizes of $T,I$, and an ordinal
enumerating the old set $V_\xi^V$ in the choice model $M$.
Apply the two preparations of §2 of the power-set note over the
successive comparison models. They add $a,d$ and give
$$
           K_0=K[a,d],\quad \rho^{<\rho}=\rho,\quad
           \lambda=\rho^+,\quad
           \diamondsuit(S^\lambda_\rho)
                      \quad\text{in }K_0 .
$$
These steps add no sequences in $K$ of ordinals of length below
$\rho$. In particular $I$ and its subtuple maps are the same as
computed in $K_0$.

We record the exact preservation argument, which will also be
used at the final high step. Suppose $\widehat V[J]=\widehat K[t]$
with $\widehat K\subseteq\widehat V$, initially $V,K$. For one
fixed poset $S\in\widehat K$ which is $<\rho$-closed there, force
over this common outer model with $S$, obtaining $s_*$. Then
$$
         \widehat V[s_*][J]=\widehat K[s_*][t],
$$
with the two old generics still generic over the respective new
grounds by product factorization. Only actual fixed posets
are interchanged at each step.

The step adds no ordinal sequences of length below $\rho$ over
$\widehat K[t]$. In fact first force with $S$ over $\widehat K$.
For a $T$-name of an ordinal sequence of length $\mu<\rho$,
below a condition forcing the assertion record an array on
$\mu\times T$, assigning the ordinal decided by a condition
at an index, or a default flag if no ordinal is decided. This
is coded by fewer than $\rho$ ordinals and hence already belongs
to $\widehat K$. The array and $t$ read exactly the specified
sequence. This also proves preservation of $\rho$ as a regular
cardinal on the outer side. Since $V_\xi^V$ has a fixed enumeration
of length below $\rho$ in $M$, no new subsets of that ground set
occur in this outer step. The same applies to $\omega$-sequences
of members of any fixed set of $M$, by using a wellordering
of that set there.

On the side omitting $J$, a subset of $V_\xi^V$ in
$\widehat V[s_*]$ therefore lies in $\widehat V[J]$. The
intersection calculation for a product over $\widehat V$ puts
it in $\widehat V$. If a product condition forces two component
names for subsets of a fixed ground set to agree, either part
decides every membership, since opposite decisions would be
compatible with one fixed decision by the other part.
This uses no choice on the $\widehat V$ side. Iterate this
argument for the finite number of high steps, with the same
$\rho$ and the same comparison generic $t$.

## 2. The high coordinates

In $K_0$ let $C=2^{<\rho}$ and let $D$ be the group of bounded
binary translations on $\rho$ in $K_0$. Use the full primary
product $C^\nu$ with columns $(b_i:i<\nu)$. For $0<\beta<\nu$
fix a bijection $j_\beta:\beta\times\rho\to\rho$ in $K_0$,
using $j_1(0,\gamma)=\gamma$. For $s\in I$ of length $\beta$
write
$$
         c_s(j_\beta(k,\gamma))=b_{s(k)}(\gamma).
$$
Every $c_s$ is $C$-generic over $K_0$. Project to the specified
$\beta$ columns and use the dense equivalence of the full product
with binary functions of domain size below $\rho$ on
$\beta\times\rho$. On either side one can extend to a common
bound since $\beta<\rho$ and $\rho$ is regular. Distinct lists
$s,t$ of the same length give inequivalent arguments modulo $D$.
At a position where they differ the two primary columns disagree
unboundedly. The image of $\rho$ many positions under the
bijection has size $\rho$, hence is unbounded. For a fixed $s$
a joint ground vector of bounded shifts on the specified columns
induces a single bounded ground shift of $c_s$. This follows by
the same size bound.

Use the tree construction of the power-set note, §3, with primary
forcing $C^\nu$ and label set
$$
               E_*=\bigcup_{0<\beta<\nu} (D_\beta\times 2).
$$
The labels for different lengths are **disjoint**. The tree
product uses exactly the coordinates
$$
          (s,e),\qquad s\in I,\quad e\in D_{\operatorname{dom}s}
                                                   \times 2.
$$
Here $\operatorname{dom}s$ denotes the ordinal length. There are
fewer than $\rho$ such coordinates in $K_0$. At coordinate $(s,e)$
the tree is $T_e^{c_s}$. The same-length observation ensures that
all pairs $([c_s]_D,e)$ are distinct. Write $v_{s,e}$ for the
branches of the full product, and $Q$ for the primary forcing
followed by this product. Use the strengthened tree construction
of §1 of the choice supplement so that any cofinal branch through
a used tree agrees with the designated added branch above a
bounded height.

We check explicitly why the cited constructions apply to this list.
The primary forcing has size $\rho$, is $<\rho$-closed, and supplies
a ground name for each indicated argument. The chain-condition
calculation there covers arbitrary lists of generics with distinct
pairs of orbit and label. In the stronger sealing calculation one
uses the fixed list of actual pairs. For a request, all the finitely
shifted arguments at a common label can be separated by disjoint
cylinders after strengthening the primary condition, except for
identical occurrences of the same variable. Distinctness just
proved suffices for this. The assigned nodes are switched at a
single argument, with their joint index list fixed by primary
closure. No independence between *different interleavings* was
used in that construction. The extra even-sum test or the
equivalent two-odd-sums test for a second branch therefore works
on precisely this product.

Use $Q$ as the last $<\rho$-closed step of §1, and denote its
generic by $q_*$. The closure holds in $K_0$ since the primary
forcing adds no sequences of fewer than $\rho$ node indices.
Put
$$
 \begin{aligned}
       V_p&=V[a,d],\qquad V'=V_p[q_*],\\
       N&=K_0[(b_i:i<\nu)],\\
       \mathcal U&=V_p[J,q_*]=N[(v_{s,e})_{s,e}][t].
 \end{aligned}
$$
In particular $\mathbb J\times Q$ is the forcing over $V_p$,
with both factors taken as actual sets. Since the high steps
over $M$ add no countable sequences and the original collapse
adds no countable sequences of ground elements, the following
facts hold.

* $\mathcal U$ is a choice model with $\omega_1^\mathcal U=\nu$.
  Every countable sequence of members of any fixed ground set
  of $V$ in $\mathcal U$ belongs to $V$.
* The cardinals $\rho,\lambda$ remain regular in $\mathcal U$.
  In the high choice calculation the tree product has the
  $\lambda$-chain condition and is distributive for sequences
  of length below $\lambda$, and $t$ is generic for a forcing
  of size below $\rho$.
* $\mathcal P(V_\xi^V)^{V'}=\mathcal P(V_\xi^V)^V$.

We also use precisely the absence calculation of §4 of the
power-set note. Every $C$-generic over $K_0$ in $\mathcal U$
is already in $N$. Its proper initial segments are ground objects,
so small forcing at $\rho$ followed backwards by tree distributivity
gives this assertion. If $([c]_D,e)$ is not a represented pair,
$T_e^c$ has no branch in $\mathcal U$. Adding this one tree to
the product preserves the $\lambda$-chain condition, which precludes
such a branch by binary splitting. Small forcing at $\lambda$
cannot add a branch with all initial segments in the old tree.
Likewise for a represented pair, deleting that one tree coordinate
and retaining the other branches and $t$ leaves its tree without
a cofinal branch. The same small-forcing observation preserves
the uniqueness up to bounded changes in the full extension.

## 3. Blocks containing all internal subtuples

For $s\in I$ of length $\beta$ set
$$
          H_s=L_\beta(J\circ s),\qquad
          w_{s,\zeta}=v_{s,(\zeta,H_s(\zeta))}
                                        \quad(\zeta\in D_\beta).
$$
The sequence $J\circ s$ belongs to $V$ since $\beta$ is countable
there and $J$ adds no such sequences. Thus the truth data from §1
apply. At each bit only the indicated branch is selected.

Let $I_\beta$ be the elements of $I$ with range contained in
$\beta$. This includes the identity of $\beta$. A canonical block
on $s$ consists of the following data:
$$
        B_s=\bigl((b_{s(i)})_{i<\beta},\
            (H_{s\circ k},(w_{s\circ k,\zeta})_{\zeta\in D_{\operatorname{dom}k}})
                                             _{k\in I_\beta}\bigr).
        \tag{1}
$$
Use tags to record the length. For $S\subseteq\nu$ belonging to
$K$ and of size below $\nu$ in $K$, a block on a ground enumeration
of $S$ contains all the tree slots whose index lists have range
in $S$. Indeed the inverse image of any such list under the
enumeration belongs to $K$. We most often use
$B_{\mathrm{id}_\beta}$, abbreviated $B[\beta]$.

Define $\mathscr B$ to consist of (1) and the following variants
for every $s$. Translate its primary tuple by a joint vector from
$(D^\beta)^{K_0}$. For each $k\in I_\beta$ write $c'_k$ for the
interleaving on the subtuple $k$ of the resulting primaries.
Leave all $H$-fields unchanged. At a common $\sigma<\lambda$ choose
two lists of indices in $\rho$ from $K_0$, each indexed by
**all** $(k,e)$ for $k\in I_\beta$ and
$e\in D_{\operatorname{dom}k}\times 2$. At coordinate $(k,e)$
form the padded difference
$$
  h_{k,e}=\bigl(t_{e,\sigma,l_{k,e}}[c'_k]\oplus
                    t_{e,\sigma,l'_{k,e}}[c'_k]\bigr)^{\mathrm{pad}},
               \tag{2}
$$
where $t_{e,\sigma,l}$ is the ground enumeration of the tree level.
Translate each displayed branch by (2) at its selected label.
All these instructions are in $K_0$. The full lists are taken
before selecting labels. Closure under these changes follows
by moving to a common higher level and taking differences there.
More explicitly, on the whole list of high branch nodes at any
level, the index vector is already in $K_0$ by tree distributivity
and primary closure. This remains true at shifted primary
presentations. Every list of corrections is a list of padded
differences on this full array. Finite compositions are still
bounded in height and represented by full lists in $K_0$, by
ternary closure. The selector $J$ is used only to restrict
such lists to their displayed labels.

Define
$$
                     W=L(X,A,a,d,\mathscr B)^\mathcal U .
$$
All these parameters are sets in the outer model, and $W$
contains $V_p$ since it contains $V=L(X,A)$ and the two
preparation generics. Each block has a code as a subset of
$\lambda$ via tables of size at most $\lambda$ in $K_0$.
No indexed list of all blocks is used as a base parameter.

The permitted motions of $\mathbb J\times Q$ are as follows.

1. A permutation $\pi$ of $\nu$ from $K$ moves the collapse
   positions and the primary columns together, sending every
   slot $s$ to $\pi\circ s$. Thus the argument and its whole
   truth vector move with the slot.
2. Ground bounded primary translations, in a joint vector
   in $K_0$, induce bounded shifts of all the interleavings.
   They lift since shifted arguments give identical trees.
3. At each slot one may apply a padded difference of two
   nodes at the same level, given by names at the single
   interleaved argument of the target slot, with the whole
   instruction list in $K_0$.

These are automorphisms on the usual presentation modulo forcing
equivalence of names. The actual ground order and its transformations
belong to $V_p$. The aggregate $\mathscr B$ is invariant, since
the induced changes on each block have the form just described,
including for a permutation moving all of its indices. In
particular a requirement that the motions be trivial throughout
$[0,\beta)$ fixes $B[\beta]$ if the tree translations are zero
at every slot entirely inside this initial segment. At a slot
using at least one index outside the segment a tree translation
can be corrected independently even when the slot also uses
some indices inside the segment.

For the compatibility calculation, a dense presentation of $Q$
has primary strings and, at a common height, ground indices for
all tree entries, each read at the applicable interleaving.
This follows by normality and primary closure as in §4 of the
power-set note. To make a moved condition compatible with a
target, extend the target to this presentation if necessary,
at least as high as the moved one. On the free primary indices
correct the overlap bits by bounded translations. On the free
tree slots use the padded difference of the incoming node
name and the restriction of the target node name at the shorter
height. The incoming node is read by undoing the primary shift
at that interleaving. Thus both names use just the same target
argument. All corrections are ground lists. Fixed indices or
slots can be left untouched whenever the two requirements
there already agree or have a common extension imposed by
the target. In particular the calculation does not require
independence of overlapping subtuples.

## 4. Rank preservation and countable closure

We first give a support calculation. Consider a formula in $W$ with
parameters from $V_p$, the aggregate, and $B[\beta]$ for some
$0<\beta<\nu$, interpreted in the full product forcing language.
Every individual block or entry of its transitive closure has
a description using such parameters for some $\beta$. Indeed
the range of the corresponding $s\in I$ is bounded below $\nu$,
the subtuple is present in (1) at a sufficiently large initial
segment, and the correcting instructions are ground data.
Every object of $W$ has such a description by a formula defining
a unique output, because the relative hierarchy uses just
finitely many base parameters at a time.

Take a dense condition $p$ forcing the formula, strengthening so
the domain of $p_{\mathbb J}$ includes all of $\beta$. Restrict
by retaining just

* $J$-assignments and primary strings at indices below $\beta$,
* the full tree requirements at slots $s\in I$ with
  $\operatorname{ran}(s)\subseteq\beta$.

Use empty strings and tree roots elsewhere. Denote the resulting
condition by $p_\beta$. It is a genuine condition since retained
slots use only retained primary indices. It still forces the
formula. Otherwise take $q\le p_\beta$ forcing the opposite,
strengthened to the dense presentation at sufficient height.
The domains of both collapse conditions are bounded in $\nu$.
Using a permutation in $K$, fix $\beta$ pointwise and move the
other collapse positions of $p$ off those of $q$. For instance
swap an interval above $\beta$ containing all the positions
to be moved with an equally long fresh interval beyond both
domains. All bounds are ordinals below $\nu$, and $\nu$ is a
regular cardinal in $K$. This use of a whole interval avoids
requiring the collapse domains to be in $K$. Now correct the
other primary strings and the tree slots not wholly inside
$\beta$ by the preceding compatibility argument. The named
parameters remain fixed, giving the contradiction.

Let $Y$ be any fixed set of $V$ and let $x\subseteq Y$ belong
to $W$. Use such a description of $x$ with fixed $\beta$. The
actual $J\restriction\beta$ belongs to $V$. For every $y\in Y$,
membership in $x$ is equivalent to the existence of a restricted
condition which forces that the description is defined, unique
and includes $y$, with collapse part $J\restriction\beta$ and
high part in the actual high generic $q_*$. The forward direction
uses the truth lemma and the restriction calculation. For the
reverse direction the condition belongs to the product generic,
since $J$ contains the indicated ground restriction. The forcing
table for this fixed formula and the possible ground inputs is
a set in $V_p$. Hence $x\in V_p[q_*]=V'$. Taking $Y=V_\xi^V$
and applying §2 proves that $\mathcal P(V_\xi^V)$ is unchanged.
By rank induction $V_\xi$ itself is unchanged as well.

In the choice universe $\mathcal U$ we have
$$
                            W^\omega\subseteq W.
               \tag{3}
$$
To prove this, take a sequence of objects in $W$ in that universe.
Use choice there to give each term a finite description in the
relative hierarchy, from ordinals, elements of $X$, elements of
finite tuples over $X$, and individual block data. The aggregate
parameters $X,A,a,d,\mathscr B$ are fixed. Each block used has
an index list in $I$ and a choice of correction instructions
as in §3. All used index lists together have range bounded by
some $\beta<\nu$, since each is countable in $\mathcal U$,
and $\nu=\omega_1^\mathcal U$. Increase $\beta$ to be positive.

The sequence of all index lists belongs to $V$, as $I\in V$
and the outer model adds no countable sequences of members of
old sets. The same holds of all ordinal, finite syntax and $X$
parameters. The correction data range over a fixed set in $K_0$
with a wellordering there. Code the sequence of corrections by
its sequence of ordinal indices. This sequence belongs to $V$,
and the wellordering is available in $W$. Thus all the
instructions can be assembled in $W$. From $B[\beta]$ in $W$
recover the actual subblocks at the indicated index lists and
then their required translates. This works even if the sequence
of index lists is not in $K$ since each list separately belongs
to $K$ and is included in the one block. Interpreting the
descriptions by the indicated set-level satisfaction relations
in $W$ recovers the original sequence, proving (3). A serial
relation in $W$ has a dependent sequence in $\mathcal U$,
and (3) puts that sequence in $W$. Consequently $W\models
\mathrm{DC}$.

## 5. Intrinsic recognition and the power-set base

For any unused label at a slot delete that single tree branch
from the outer product, keeping all primary columns, the other
branches and $t$. The resulting model still contains $M=K[t]$,
hence the old parameters and $J$. It contains every selected
array jointly, and (1) and (2) use only these and ground tables.
Thus it computes the same $\mathscr B$ and contains $W$.
By the absence calculation in §2 there is no branch in $W$
through the omitted tree.

Here are tests on a proposed block of length $\beta$, using only
ordinal-indexed Boolean operations. Check the array shape of
(1), writing its primary tuple as $(b'_i:i<\beta)$ and computing
$c'_k$ on each internal subtuple $k\in I_\beta$.

1. The primary tuple is $C^\beta$-generic over $K_0$.
2. For each $k\in I_\beta$ and bit position of its length, the
   displayed branch goes through the tree at $c'_k$ with the
   corresponding label and the proposed truth bit.
3. At every height $\sigma<\lambda$ there is one full list of
   node indices in $K_0$ for all $(k,e)$ in §3 such that at the
   displayed labels the branch restrictions are the indicated
   nodes at the corresponding arguments.

The test treats the truth fields as supplied binary vectors. It
does not refer to $X,A$ or the lists $Z_{\beta,\zeta}$.
Every block in $\mathscr B$ passes. The primary and branch
requirements follow from genericity and the translations. For
the last test, first take the actual nodes at height $\sigma$
on the entire array before applying the selectors, using shifted
presentations and the full corrections if necessary. The list
of their indices belongs to $K_0$ by tree distributivity and
primary closure. Restriction to the displayed labels suffices.

Conversely, let a candidate pass in $W$. Interleave its full
primary tuple. This is $C$-generic by the first test. At the
identity subtuple of $\beta$, any one of the branch requirements
forces this primary to be equivalent modulo $D$ to $c_s$ for a
used slot $s$ of length exactly $\beta$, by the absence lemma
and the length tags. There is a unique such $s$ by the
same-length separation. Deinterleaving a ground bounded
difference gives a joint vector of bounded shifts in $K_0$.
In particular the list of actual primary indices is an injection
$s$ **in $K$**. Knowing only that its individual entries are
ordinals below $\nu$ would not suffice for the subsequent
permutation argument.

For each $k\in I_\beta$ the interleaving $c'_k$ is therefore
equivalent to $c_{s\circ k}$. No wrong truth bit is possible,
since it would require a branch at an omitted label. Each
displayed branch agrees with the designated branch above some
bounded height by §2. All discrepancies are bounded by a common
$\sigma<\lambda$ since the number of displayed entries is below
$\rho$ and $\lambda$ is regular in $\mathcal U$. The third test
at this height and the full index list for the true array at
the shifted arguments supply exactly the two ground lists in
(2). This proves that the candidate belongs to $\mathscr B$.

For clarity, the tests use tables of hereditary size at most
$\lambda$ in $K_0$. The sets $I,I_\beta,D_\beta$ have size
below $\rho$ there, $C^\beta$ has size $\rho$, and its ground
family of dense subsets has size at most $2^\rho=\lambda$ by
diamond. The sets of full lists of node indices have size at
most $\rho$ by $\rho^{<\rho}=\rho$. Use the node-bit forcing
tables indexed by labels, levels, indices, bit positions and
$C$-conditions. These have size at most $\lambda$. Ground
objects in these tables can all be coded using ordinals
below $\lambda$, including the chosen interleavings. A ground
system of wellorderings and codes for the tables is thus in
$W$ and itself has a code by a subset of $\lambda$. For
genericity intersect over the indicated dense sets the tests
of extending a condition in the dense set. For node membership
use the bit tables and prefix tests on the proposed argument.
Full index lists are taken from the specified ground lists.
These are precisely wellordered Boolean operations on bits.
Consequently membership in $\mathscr B$ has one $\infty$-Borel
code, uniform also in the length $\beta$.

Put $W'=L(\mathcal P(\lambda))^W$. We have not yet assumed
$K_0\subseteq W'$. Instead, the preceding ordinal codes put all
the required tables in $W'$ by collapse of wellfounded extensional
relations on ordinals at most $\lambda$, coded using the
absolute ordinal pairing. Every individual block belongs to
$W'$ by its own code, and the tests on the same candidates are
absolute by their ground tables. It follows by Separation that
$\mathscr B\in W'$.

We recover $X,A$ within $W'$. Take as preliminary domain the
bounded-difference classes of the primaries occurring at length
one. These are precisely the classes of the actual $b_i$. Two
distinct classes occur in that order in a length-two block,
since the corresponding two-index injection belongs to $K$.
Declare them equivalent according to the equality bit of such
a block, and use its membership bit for the membership relation.
Declare each class equivalent to itself and not a member of
itself. These definitions agree across all witnessing blocks by
the recognition proof. In $\mathcal U$ they are exactly equality
and membership of the corresponding $J(i)$ values. Hence the
quotient is wellfounded and extensional and its transitive collapse
is exactly $X$, since $J$ is onto and $X$ is transitive. Collapse
in $W'$ gives that same set. For a tuple of finitely many quotient
elements, take a block containing the necessary distinct primaries
and read its tuple tag, allowing repetition of positions.
The empty tuple tag is read on any nonempty block. The resulting
relation is $A$ by the same argument. These are existence tests
on individual finite tuples, requiring no simultaneous selection.
Thus $X,A\in W'$.

Since $a,d$ also have codes by subsets of $\lambda$, we have
$W=W'$. In particular $W\models V=L(\mathcal P(\lambda))$.
We have $K_0\subseteq W\subseteq\mathcal U$, so regularity and
the successor calculation at $\rho,\lambda$ are correct in $W$.
The bijections of $K_0$ for ordinals between the two cardinals
supply the downward part of this statement.

## 6. One projection

### 6.1. Evaluation on a single block

For an arbitrary block of length $\beta$ the entries of its
primary tuple specify classes modulo bounded shifts. The quotient
in §5 determines from these classes a function $u:\beta\to X$.
In the outer presentation of this block on $s$, this is exactly
$J\circ s$. We call $u$ its value tuple for this proof. The
Boolean test will use its truth fields directly, without having
to code the transitive elements of $X$ by ordinals.

Consider a formula evaluated in $W$ on a block of length $\beta$,
with the aggregate parameters, $X,A$ and ground data from $V_p$.
In the product forcing language over $V_p$ use the canonical
block $B[\beta]$. A restricted condition from §4 consists of
a collapse assignment $u:\beta\to X$ and high data $p$ at all
primary indices and all internal tree slots of $\beta$. Its
visible test on the proposed block requires that the primary
strings extend to the proposed primaries and the nodes at the
displayed labels lie along the proposed branches. The full
tree conditions on the other labels are **not** read from
the proposed block.

**Evaluation claim.** The formula holds of the proposed block
if and only if there is such a restricted condition, with its
value tuple $u$ as collapse assignment, passing the visible
test and forcing the formula on the canonical block.

For the canonical block the forward implication follows from
the restriction argument in §4. Every actual candidate is a
canonical block in a transformed generic with the same $W$.
Indeed its index list $s$ is in $K$ by §5. Extend the prescribed
movement of $\operatorname{ran}(s)$ onto $\beta$ to a permutation
of $\nu$ in $K$, possible because both complements have size
$\nu$ there. Apply the primary shifts and the full list (2)
on internal slots, leaving all other corrections trivial.
The resulting collapse assignment on $\beta$ is precisely
$u$. This proves the forward implication in general.

Conversely first realize the candidate by such a transformation.
The proposed restricted condition now agrees with the actual
collapse values and the relevant primary bits. At its common
tree height the full array of actual nodes inside $\beta$, before
selecting labels, has a joint index vector in $K_0$. The
transformation used ground instructions, so this follows from
the same distributivity and closure argument as before. Correct
all internal tree entries by the padded differences of these
nodes and the assigned nodes, using the two full ground lists.
At all displayed labels the corrections vanish on the actual
arguments by the visible test. Thus the displayed block is
unchanged. The restricted condition now belongs to the generic.
For the tree part the reason is that a ground tuple of nodes on
the corresponding generic branches is compatible with every
condition in the generic. For a product of trees, the coordinatewise
longer nodes give the common extension in the primary model.
Meet the dense set of extensions or incompatibles for the given
tuple there. The analogous test by bits applies at the collapsed
and primary coordinates. This proves the evaluation claim.

### 6.2. Ground tests on variable tuples

Use the old set
$$
                  \mathcal X=\bigcup_{0<\beta<\nu} X^\beta.
$$
It is unchanged in $V_p$ by §2. Suppose $D'\subseteq
\chi\times\mathcal X$ belongs to $V_p$, for any ordinal $\chi$.
We give a uniform Boolean test for this relation on displayed
blocks of all sufficiently large lengths with some fixed anchor
primaries.

First reduce $D'$ backwards through the two preparation steps.
For each step use a wellordering of the forcing in the preceding
model. Replace the relation by the single relation recording,
at its ordinal input, the index of a condition and a tuple
$u\in\mathcal X$, whether the condition forces membership at
the old input and $u$. The truth lemma recovers the relation
by taking unions over indices of conditions in the actual
generic filter. Those ordinal sets are in $W$ since $V_p\subseteq W$.
After the two reductions we have one relation
$$
                         D''\subseteq\chi'\times\mathcal X
$$
in $V$, for a wellorderable recoding of the enlarged index domain.
This is a reduction using only the preparations. The order
$\mathbb J$, which need not be wellorderable in $V$, does not
appear as a Boolean index set.

Write $(i,u)\in D''$ in $V=L(X,A)$ as
$\varphi(i,u,x_1,\ldots,x_m)$ with the fixed bases $X,A$,
ordinals and finitely many $x_j\in X$. This is possible since
members of the transitive base of $A$ reduce to finite tuples
over $X$, together with $A$ itself. Choose distinct
$\epsilon_1,\ldots,\epsilon_m<\nu$ carrying $J(\epsilon_j)=x_j$.
There are only finitely many choices and each value occurs
unboundedly. Take the actual primary $b_{\epsilon_j}$ as a fixed
parameter for each. On proposed blocks of length $\beta$ above
all these positions require the corresponding primary to agree
with $b_{\epsilon_j}$ modulo a bounded difference. Then the
value tuple $u$ has $u(\epsilon_j)=x_j$ by §5.

For every such $\beta$ and every $i<\chi'$ the predicate
$$
              \varphi\bigl(i,u,u(\epsilon_1),\ldots,
                                     u(\epsilon_m)\bigr)
                         \quad (u\in X^\beta)
$$
defines a set from $X,A$ and ordinals alone. Hence it is
$Z_{\beta,f(\beta,i)}$ for a least index $f(\beta,i)<\delta$.
The table $f$ is in $V$ and has an ordinal code. It follows
that the bit of the truth field at the **identity subtuple**
with this index gives the required answer to $D''(i,u)$.
Taking the indicated wellordered unions recovers all $D'$
tests. No actual $x_j$ is used as a leaf of a Boolean code.
The same finitely many fixed primary parameters serve for
every ordinal request and every sufficiently long block.
In particular the argument neither chooses an enumeration of
$X$ in $W$ nor assumes an injection of $X$ into a power set
of an ordinal in the ground.

### 6.3. Applying the table to arbitrary sets of sets of ordinals

Let $Y\subseteq\mathcal P(\gamma)$ in $W$. Fix a description
of $Y$ from the bases, ground data and $B[\beta_0]$ for one
$0<\beta_0<\nu$. On a longer proposed block require its
restriction to all subtuples inside $\beta_0$ to equal this
fixed block. This is a coordinate test using one ordinal
code. Include the primary tuple in the restriction. The
description of $Y$ can therefore be read on the longer block.

Every $x\in Y$ has a description on $B[\beta]$ for sufficiently
large $\beta<\nu$ with no additional variable parameters except
ordinal-coded instructions. In detail, a definition over a set
level of the relative hierarchy uses finitely many ordinal and
base parameters. A member of $X$ is recovered by the quotient
map at a chosen position of the block, since $J$ is onto.
Tuples from $A$ use the corresponding finite list of positions.
Entries of individual blocks use ground subtuple maps and
ground correction instructions from §3. The description
of an output is then one formula using satisfaction on the
specified set level, with uniqueness required. The quotient
map on primaries just described can be formed in $W$ before
evaluating this formula by the construction of §5. We are
evaluating a fixed first-order operation on syntax and set
levels, and not a truth predicate for $W$.

Take a wellorderable bound on the templates for all $x\in Y$.
For precision, first bound the ordinal data of the set-level
definitions using Replacement on the least such data for each
$x$, allowing arbitrary individual base parameters for that
minimum. The ordinal data use a set-like canonical order.
All ways of specifying finitely many of the individual parameters
by positions, subtuple maps, corrections, component tags and
ordinals range over ground wellorderable sets. Thus we may
take a single set of shapes in $V_p$, using the ordinal bound
just obtained and all these ground instructions. Include all
lengths $\beta\ge\beta_0$ below $\nu$, and permit the same
shape to be read on any longer block by leaving unused positions
alone. This last provision is important since the extra anchor
positions of §6.2 have not yet been chosen.

For each shape $e$, length $\beta$, restricted high condition
$p$ and tag $\iota\in\{*\}\sqcup\gamma$, form in $V_p$ the
following test on $u\in X^\beta$. Does the restricted condition
with collapse assignment $u$ and high part $p$ force the
corresponding assertion on $B[\beta]$?
$$
\begin{aligned}
 * &: \quad \text{the output of $e$ exists uniquely, belongs
       to the given $Y$ and is a subset of $\gamma$},\\
 \eta<\gamma &: \quad\text{the output exists uniquely and
                                  contains $\eta$}.
\end{aligned}
$$
Here the assertion about $Y$ uses its fixed **description**,
with the earlier block read by restriction. The remaining
non-ordinal ground parameters of that description are fixed
in the forcing language. The set of shapes and high conditions
is wellorderable in $V_p$, including all the hidden tree entries.
This gives one relation $D'$ of §6.2. The entire nonwellorderable
input of this table is just $u$. Use that section to replace
the tests by Boolean operations on the displayed data, imposing
the additional bounded anchor requirements there.

For each index $\iota$ take the wellordered union over $p$
of the conjunction of its visible test with the Boolean answer
just obtained. Write $F_\iota$ for the result for this shape and
length. The evaluation claim shows that these are precisely
the indicated assertions in $W$ on the proposed block. Use as
witness one coded block and take the union over the shapes and
lengths of the test that it is an intrinsic block satisfying the
stated parameter requirements and
$$
               F_*\ \land\
               \bigwedge_{\eta<\gamma}
                      (\eta\in x\longleftrightarrow F_\eta).
                 \tag{4}
$$
Every part of this test uses only ordinal-indexed Boolean operations
on bits. All request tables are joint tables, so the syntax of the
whole test is wellorderable by tagging copies with their ordinal
positions. The complements in (4) apply to tests of the supplied
block, not to projections.

If $x\in Y$, take a description on a sufficiently long actual
block. Increase the length to cover the finitely many additional
anchor positions. The same template is available there and the
actual block passes (4). Conversely any passing block gives a
genuine output in $Y$ equal to $x$, by (4) and the evaluation
claim. This proves $\mathsf{An}$ in $W$.

## 7. Choice principles and failure of the Boolean level

Write $B$ for the set of primary presentations at length one,
and $\mathscr A$ for its set of bounded-difference classes.
In the outer enumeration these are
$$
                B=\bigcup_{i<\nu}(b_i\oplus D),\qquad
                \mathscr A=\{b_i\oplus D:i<\nu\}.
$$
Both sets are in $W$. The collapse map in §5 yields a surjection
from $\mathscr A$ onto $X$ with value $J(i)$ on $b_i\oplus D$.
For fixed $x\in X$ let $F_x$ be its fiber. It is uncountable
even in $\mathcal U$, since the index set for $x$ is unbounded in
$\nu$ and distinct indices give distinct classes.

Let $Y\subseteq F_x$ in $W$ and choose a description with
support $\beta$ as in §4. For $i,j\ge\beta$ with
$J(i)=J(j)=x$, the two classes must have the same membership
in $Y$. If not, take a condition in the actual generic forcing
the opposite answers and both collapse assignments. Transpose
$i,j$ in the forcing, using the same permutation of all the
index lists. The collapse parts agree. Correct the high parts
on the free coordinates by §3, making the moved condition
compatible with the original one. These corrections fix the
classes of the translated primaries and the whole supporting
block. This contradicts the forced answers. The same argument
applied to an asserted strict linear order interchanges the two
arguments of a strict comparison. Thus $F_x$ cannot be linearly
ordered in $W$.

The family of classes from indices below $\beta$ is countable
in $W$ by the primary tuple of $B[\beta]$. It follows that every
subset of $F_x$ in $W$ is countable or cocountable. The
cocountable filter is therefore a free countably complete
ultrafilter in $W$, using countable choice for countable unions.
It may equally be pushed forward to
$\mathcal P(\mathcal P(\rho))$. Every $\mathcal P(\alpha)$ for
an ordinal $\alpha$ has the linear order of first difference,
so $\mathrm{KWP}_1$ fails.

For comparison, $V=L(\mathcal P(\lambda))$ implies that every
nonempty set is a surjective image of $\eta\times\mathcal P(\lambda)$
for some ordinal $\eta$. Indeed the ordinal parameters for
set-level definitions have a common bound for a given set,
and a finite tuple of subsets of $\lambda$ can be coded by
one such subset, with its length recorded. Use any fixed
member for invalid inputs. Coding an ordinal index as a singleton
on a disjoint segment gives a surjection from some
$\mathcal P(\alpha)$. Taking inverse images of singletons gives
an injection into $\mathcal P(\mathcal P(\alpha))$. This proves
$\mathrm{SVC}(\mathcal P(\lambda))$, $\mathrm{KWP}_1^*$ and
$\mathrm{KWP}_2$.

We show that $B$ is not $\infty$-Borel in $W$. Suppose there
were such a code. Recode the syntax, leaf coordinates and labels
by a bounded set of ordinals $c$ in $W$. Fix a support $\beta$
for $c$ as in §4. Over $V_p[J]$ keep exactly the high generic
on the first $\beta$ primaries and all slots with index list
entirely in $\beta$. Call the resulting model $\mathcal U_\beta$.
Then
$$
             c\in\mathcal U_\beta,\qquad
             b_i\text{ is }C\text{-generic over }\mathcal U_\beta
                                      \quad(i\ge\beta).
             \tag{5}
$$
Here $C$ is always the fixed order in $K_0$.

To justify (5), first factor the forcing in $K_0$. Split off
the first $\beta$ primaries and write $Q_\beta$ for their
iteration with the product of the indicated internal tree slots.
This tree product, computed in the full primary extension, is
already the product computed over the first $\beta$ primaries.
Indeed each of its trees uses just those primaries. Every tuple
of nodes is given by the list of heights and node indices.
There are fewer than $\rho$ entries, so these lists are ground
lists by closure. Thus the full order projects to
$Q_\beta\times C^{\nu\setminus\beta}$. On the dense presentation
of §3 simply keep the primary strings and the internal nodes.
The density and projection properties persist over $V_p[J]$
for these fixed orders. Explicitly, if the projection of a dense
condition is strengthened, take the stronger primary and internal
requirements and keep the external nodes from the original
condition. This is an extension, since the same primary names
are used on the external slots. Extend again to the dense
presentation. All these statements about conditions and extensions
hold already for the actual sets in $K_0$. Hence the two projected
filters are mutually generic over $V_p[J]$. This proves the
genericity assertion in (5). The bit test by restricted conditions
in §4 uses only $J\restriction\beta$, the forcing table in
$V_p$ and the $Q_\beta$-generic. Indeed a requirement with
no other coordinates is met exactly when it belongs to that
projection. This proves the assertion about $c$.

Fix $i\ge\beta$. The column $b_i$ belongs to $B$, whereas for
every $\eta<\rho$ the translate $b_i\oplus[\eta,\rho)$ does
not. It differs unboundedly from $b_i$, and from every other
column by density of disagreements on the independent primary
coordinates even after this specified translation. All these
inputs belong to $W$. Evaluation of a wellfounded Boolean code
is absolute by recursion on its syntax. Consequently the stated
answers to $c$ already hold in $\mathcal U_\beta[b_i]$.
The code is wellfounded there and in $\mathcal U_\beta$ since
it is wellfounded in $\mathcal U$. By (5) some condition of $C$
forces the affirmative answer on the generic and negative
answers on every such tail translate. Take $\eta$ at least
the length of that condition. Flipping all bits from $\eta$
onwards is an automorphism of this one primary forcing fixing
the condition and the code. It interchanges the two inputs,
a contradiction. We have used no such unbounded flip on the
full tree iteration.

## 8. Arbitrary grounds and structural conservativity

Let $V$ now be any model of $\mathrm{ZF}+\mathrm{DC}$. Given
$\xi$, put $\zeta=\xi+\omega_1^V$, $X=V_\zeta^V$ and $M_0=L(X)$.
The cofinality of $\zeta$ in $V$ is uncountable. Every sequence in
$V$ of countably many finite tuples of elements of $X$ itself
belongs to $X$, since the ranks of its entries are bounded below
$\zeta$. In particular $M_0$ contains all such sequences. This
observation is needed because a sequence of arbitrary ordinals
of $V$ need not belong to $M_0$.

We verify dependent choice in $M_0$. For a serial relation in
$M_0$, fix an initial point. At any current point, within
$M_0$ take the least ordinal data for a definition yielding a
unique permissible successor for some finite tuple from $X$.
These data include a level of the relative hierarchy, syntax,
the number of positions and ordinal parameters. They are
ordered by the same set-like wellordering throughout. Every
possible successor has such a definition on some tuple, since
$X$ is transitive. Requiring a tuple to work for the least
data gives a serial choice procedure in $V$, by referring to
$L(X)$ and its set-level satisfaction relations. Apply
dependent choice in $V$ to the finite histories of this
procedure and retain the resulting sequence of tuples.
It belongs to $M_0$ by the preceding paragraph. From this
sequence and the initial point, $M_0$ reconstructs all the
points by recursion, recomputing the unique least ordinal data
at every step. This gives the required dependent sequence.

Apply the theorem over $M_0$, with empty extra predicate.
Its $W$ has the same $V_\xi$ and all subsets of $V_\xi$ as
the original $V$ because these sets and subsets were already
in $M_0$. For this assertion $W$ need contain only $M_0$,
and need not contain the original $V$.

In particular suppose a full second-order sentence on a
set-sized structure has a counterexample in a model of
$\mathrm{ZF}+\mathrm{DC}$. Choose $\xi$ high enough for the
structure, its signature and the finite powers of its domain
appearing in the sentence. In the resulting $W$ all the
relevant relations and functions, including the full
second-order ranges, are unchanged. Induction on syntax
preserves the truth of the sentence at this structure.
Equivalently, the theory in the theorem, including the
additional assertions in §7, is conservative for universal
assertions of this form over $\mathrm{ZF}+\mathrm{DC}$.
This is the structural $\Pi_2$ consequence. The argument is
a relative interpretation using the forcing theorem and
relativization to definable inner models. It does not require
a transitive-model hypothesis.

## 9. Longer dependent choice

One may replace $\mathrm{DC}$ throughout by
$\mathrm{DC}_\mu$ for any fixed infinite wellordered cardinal
$\mu$. Use the following form. Whenever $S$ is a nonempty set
and an assignment gives a nonempty subset of $S$ for every
history in $S^{<\mu}$, there is an $f:\mu\to S$ taking its
value at each ordinal in the assigned set for the earlier
history. In this formulation no regularity assumption on
$\mu$ is needed. The improved conclusion in (3) is
$$
                         W^\mu\subseteq W
                         \quad\text{in }\mathcal U.
$$
Every subset of the fiber $F_x$ has size at most $\mu$ or
complement of size at most $\mu$ in $W$. Its free ultrafilter
is closed under intersections of at most $\mu$ members.

Here are the changes to the proof.

1. Use $\nu=\mu^+$ in the original ground. The history
   principle implies choice for $\mu$-indexed families, by
   making the assigned set depend only on the length of the
   history. Thus $\nu$ is regular. Otherwise a cofinal list
   of at most $\mu$ ordinals of size at most $\mu$ could be
   enumerated by $\mu$ many maps on $\mu$, yielding
   $|\nu|\le\mu$. The order $\mathbb J$ now has conditions
   of size at most $\mu$. At any stage below $\mu$ in a
   descending decision procedure, take the union of the
   earlier conditions and choose an extension deciding the
   next entry. The union is a condition by choice for
   $\mu$-indexed families. Apply $\mathrm{DC}_\mu$ to this
   procedure, assigning arbitrary outputs to invalid histories.
   The final union is again a condition. This proves that no
   $\mu$-sequence of old elements is added. It follows that
   $\mu$ stays a cardinal, $\nu$ remains its successor and
   each $J\restriction\beta$ for $\beta<\nu$ is old. Indeed
   each such $\beta$ already has size at most $\mu$.
2. The comparison with $K$ and all high steps use just
   $\nu<\rho$ and the regularity of $\nu$. Use precisely the
   lists of length $\beta<\nu$ in $K$, as in §2. They and the
   products, full index tables and interleavings have the same
   required bounds by the choice of $\rho$. The old-set
   calculation in §1 applies to all sequences of length $\mu$.
   In particular the templates of §6.2 have the same old
   domain. All permutation arguments move bounded intervals
   below $\nu$ and use no countability of the intervals.
3. For (3), the union of the supports of $\mu$ many descriptions
   is bounded in $\nu$ in $\mathcal U$. All $\mu$-sequences
   of old instructions are old, and the correction tables
   are still wellordered in $K_0$. The recovery from a single
   block in §4 now gives the displayed $\mu$-closure.
   This also covers shorter sequences by padding. In
   $\mathcal U$ a history-dependent assignment in $W$
   therefore applies to all histories encountered when
   successively choosing its values. The resulting sequence
   lies in $W$, proving $\mathrm{DC}_\mu$ there. The proof in
   §7 applies with size at most $\mu$ in place of countability,
   using choice for $\mu$-indexed families to bound unions.
4. In §8 take $\zeta=\xi+\nu$, increasing $\xi$ first if needed
   to put $\mu$ and all its relevant cardinal comparisons in
   the preserved rank. Every sequence of length at most $\mu$
   of finite tuples from $X$ lies in $X$. In $V$ run the
   history-dependent procedure on tuples, recomputing inside
   $M_0$ the point history from the tuple history at each
   stage. Even at a limit stage that tuple history is in $X$,
   so the internal recursion exists. At a valid history the
   assignment in $M_0$ gives a permissible next point and
   hence at least one tuple for its least admissible data.
   Complete the procedure arbitrarily on invalid histories.
   The full sequence of chosen tuples lies in $X$, and the
   same recursion in $M_0$ recovers a solution of length
   $\mu$. Thus the general ground reduction and structural
   conservativity hold with this choice principle as well.

The construction realizes each prescribed length separately.
In fact $W$ fails $\mathrm{DC}_{\mu^+}$. Every earlier history
of distinct points of $F_x$ admits a fresh point. A solution
of length $\mu^+$ would be an injection of $\mu^+$ into
$F_x$. Splitting its domain into two sets of size $\mu^+$
would give two disjoint subsets of $F_x$ each too large to
have size at most $\mu$, contradicting the fiber dichotomy.
Thus the attained dependent-choice bound is exact in this
particular model.
