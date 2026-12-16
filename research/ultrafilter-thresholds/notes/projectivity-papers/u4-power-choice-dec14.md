# Retaining choice for countable sets in the power-set construction

This supplements [the power-set construction](u4-power-base-dec14.md).
All letters from that note are retained. We strengthen its tree lemma
and change its selected data. The forcing types, comparison with the
outer collapse, absence lemma and rank of the resulting ultrafilter
are unchanged.

**Theorem.** If $\mathrm{ZF}$ is consistent, so is
$$
   \mathrm{ZF}+\Psi+\mathsf U_4+
      \exists\lambda\ V=L(\mathcal P(\lambda))+
        \mathrm{AC}_{\mathrm{WO}}(\text{countable}),
$$
where $\Psi$ is the lower-bound sentence of the ultrafilter manuscript.
One can require that every wellorderable family of countable sets
have wellorderable union and that an amorphous set witness
$\mathsf U_4$. Here the choice principle applies to all nonempty
countable sets and wellorderable indexing sets in the final universe.

The relative consistency assertion uses $V^*=L(R)$ from the
lower-bound construction as the starting model. The argument about
supports below applies over arbitrary $V=L(R)$ and does not invoke
$\Psi$ until the last step. In particular the strengthening is not
a claim that every real structure admits this choice principle.

## 1. Uniqueness of high branches up to bounded differences

At a level $\beta$ of $T_e^b$ write
$$
            \Delta T_{e,\beta}^b
                =\{u\oplus v:u,v\in T_{e,\beta}^b\}.
$$
Ternary closure makes this an additive subgroup of $2^\beta$.
It contains each function with finite support, by binary
splitting and padded translations.

**Strengthened tree lemma.** Clause 3 of the tree lemma can be
supplemented by the following conclusion about the actual full
product of tree coordinates $(u,e)\in I\times E_*$. In
$N[(v_{u,e})_{u,e}]$, if $w$ is any cofinal branch of $T_e^{b_u}$,
then $w\oplus v_{u,e}$ is bounded in $\lambda$. This remains true
after the small forcing $T\times P$.

**Proof.** Use an additional kind of diamond guess, distinguished
by a tag in the fixed data. The antichain guesses from §3 of the
power-set construction are still all guessed stationarily often,
and the structure of each level remains exactly (1) there.

We prevent any name in the full product extension from giving
a function $d^*\in 2^\lambda$ of unbounded support such that
$$
               d^*\restriction\beta\in\Delta T_{e,\beta}^{b_u}
                         \qquad(\beta<\lambda)
               \tag{7}
$$
for one specified actual coordinate $(u,e)$. Use the dense
presentation by primary conditions and common-level tuples of
indices. Below a fixed such condition $r_*$ record, for each
$\gamma<\lambda$, the conditions forcing bit $0$ and those forcing
bit $1$ of $d^*$ there. A condition on the dense presentation is
coded by its primary part, one level $\beta$, and a ground tuple
of node indices of length below $\rho$. Thus the entire decision
relation is coded by a subset of $\lambda$, using closure points
of the coding and decoding as in the antichain argument. At a
guessed stage $\alpha$ read the part with $\gamma,\beta<\alpha$.
The condition $r_*$ is taken with its level below $\alpha$.

We only need two local properties of this relation. Below $r_*$
and restricted to conditions of heights below $\alpha$, for each
$\gamma<\alpha$ the indicated decisions of that bit are dense.
Also, for every $\eta<\alpha$, it is dense that some bit in
$[\eta,\alpha)$ be decided to be $1$. For a genuine name as above
both properties hold at a club of restriction stages. For each
bound on heights and bit requests there are only $\rho$ many
conditions and requests below the bound. Choose stronger
conditions witnessing the densities and close under the supremum
of the successors of their heights and bit positions. The
properties of a guessed table can be checked from the earlier
levels alone, using the actual order on the dense presentation.
If they fail we ignore the guess. For a genuine guess we only use
decisions recorded in this table, so we need not evaluate a name
for a branch through the as-yet unfinished tree.

At such a stage $\alpha$ of cofinality $\rho$, construct the
single-argument names $h_e$ in (1) by the same $\rho$-step
recursion as before. For each primary condition below the primary
part of $r_*$ schedule every formal tuple for the product level
$\alpha$ and every formal candidate for the value of (7) there.
There are at most $\rho$ requests. In the product tuple each
coordinate uses a finite padded sum and an **odd** finite set
of shifts. At the specified coordinate the proposed difference
has the form
$$
              v\oplus\bigoplus_{\ell\in F}h_e[b_u\oplus\ell],
                \qquad |F|\text{ even},
               \tag{8}
$$
where $v$ is a finite sum of earlier padded differences. This form
exhausts the difference level by cancellation in (1).

At the scheduled step advance the common height $\eta<\alpha$
past all earlier levels used by the formal data and the height
of $r_*$. Separate, as in the original sealing proof, all the shifted
arguments used with the same label, including those in (8).
Repetitions between (8) and the specified coordinate of the tuple
are kept as one argument. Distinct primary columns are inequivalent
modulo bounded changes. Strengthen the primary condition to decide
the indices of the provisional tuple at $\eta$ and whether it
extends the tree part of $r_*$. The latter comparison may also
be decided by strengthening the primary condition, since the
height is already sufficient. If incompatible, no requirement
remains for this request.

Otherwise the provisional tuple together with the primary condition
is a dense-presentation condition below $r_*$. If $F$ is empty,
use the second local density to extend the tuple and primary
condition to one forcing a bit $1$ at some $\gamma\ge\eta$ below
$\alpha$. The proposed value (8) is zero there. In the other
case use the first local density to decide the bit at
$\gamma=\eta$. In both cases advance the common extension height
$\eta'$ further so $\gamma<\eta'<\alpha$. Use the original
distinguished-term construction to realize this extension of the
product tuple. For any argument used only in (8), first choose
an arbitrary extension in its tree to $\eta'$.

If $F$ is nonempty, let $A$ be the odd set of shifts at the
specified product coordinate. The indicator vectors of $A,F$
are independent over $\mathbb F_2$, since one has odd size and
the other is nonempty of even size. Thus one can flip the bit
at $\gamma$ on a selection of the extended nodes so as to preserve
the sum over $A$ and change the sum over $F$. Explicitly, if
$F\setminus A$ is nonempty, flip one such term. Otherwise flip
one term in $F$ and one in $A\setminus F$. The single-bit flip
is a tree automorphism by binary splitting and padded differences.
It preserves all earlier commitments because $\gamma\ge\eta$.
Make this change if needed to give (8) the opposite bit from
the recorded decision. No other product coordinate is affected,
by separation of the shifted arguments for that label.

Finally fix the indices of all prescribed extensions by a stronger
primary condition and switch the single-argument names on the
separating cylinders, with the unconditional first-extension
fallback of the original proof. This realizes the exact desired
tuple, so the recorded forcing decision is retained. The
disagreement with (8) is permanent.

For each formal tuple and candidate this gives dense primary
conditions forcing either incompatibility with $r_*$ or a
disagreement witnessed by a recorded decision below that tuple.
Any eventual generic through $r_*$ has a tuple at height $\alpha$.
Both its finite descriptions across the coordinates and those
of its proposed difference node are ground lists by primary
closure, since the tuple has fewer than $\rho$ entries. The
corresponding requirement therefore rules out (7) for the genuine
name. This proves the desired assertion by taking the difference
of any branch with the added branch. The small forcing cannot add
a branch, by the initial-segment observation at $\lambda$.
$\square$

## 2. A representative for the entire row

Use $i<\theta$ for a low column, and use $h\in D_0$ within that
row. Write the actual row as
$$
   R_i=\bigl(g_i,\ (b_{i,h}:h\in D_0),\
              (s_{i,h}(\xi):h\in D_0,\ \xi<\theta)\bigr),
$$
where the selected branches are as in §5 of the power-set note.
We include **all** representatives of the low class in one row,
but show only the selected labels at each representative.
The entire row can be coded by one subset of $\lambda$, using
a ground enumeration of $D_0$ of length below $\rho$.

Here is an intrinsic test for a candidate row
$r=(y,(b_h)_h,(w_{h,\xi})_{h,\xi})$. Require:

1. $y\in2^\theta$ and the tuple $(b_h)_h$ is $C^{D_0}$-generic
   over $K_0$.
2. $w_{h,\xi}$ is a cofinal branch of
   $T_{(\xi,(y\oplus h)(\xi))}^{b_h}$ for all $h,\xi$.
3. At each height $\beta<\lambda$ there is a table
   $(k_{h,e}:h\in D_0,e\in E_*)$ in $K_0$ of indices below $\rho$
   such that
   $$
           w_{h,\xi}\restriction\beta
                =t_{e,\beta,k_{h,e}}[b_h],
              \qquad e=(\xi,(y\oplus h)(\xi)).
              \tag{9}
   $$
   The index table is for *all* labels. The equality is required
   only on the selected labels.

Every actual row passes this test. For (9) take the full matrix
of indices of the actual branches restricted to $\beta$,
including unused labels. This is a list of length below $\rho$
in $N[(v_{u,e})_{u,e}]$ and belongs to $K_0$ by primary closure
and secondary distributivity. Choosing indices only after reading
the selector $y$ would not justify this inference.

Let $\mathscr G$ be the group generated by the transformations
(2)–(3) of the power-set note, including their versions restricted
to specified rows, all with instructions in $K_0$. Ground
permutations of the low columns of finite support and arbitrary
bounded translations at finitely many low columns suffice. In the
high part we allow primary bounded translations and secondary
padded differences as there. Interpret an image of a row name by
applying the transformation to the generics, or equivalently by
the inverse action on names. Let $\mathscr F$ be the set of actual
rows and all these images, evaluated in $V'$. Put
$$
                     W_*=L(R,a,d,\mathscr F)^{V'},
                       \qquad W=L(\mathcal P(\lambda))^{W_*}.
$$
This replaces (4) of the power-set note.

Each transformed row passes the intrinsic test. The transformation
reindexes $h$ by a ground translation, acts by ground shifts on
the primaries, and applies individual tree translations to the
full array of branches. The full array after transformation still
belongs to $N[(v_{u,e})_{u,e}]$. Thus the same argument gives (9).
The aggregate $\mathscr F$ is invariant up to forced equality.
Moreover, a transformed row depends only on one actual row and
ground parameters. In the formulas (2)–(3) the low translation
reindexes $h$ precisely so that the same branch labels are
selected. Each correction is evaluated using the applicable
primary. This also holds for finite compositions of such
transformations.

It follows that $W_*\subseteq\mathcal U^{-r'}$ for every omitted
coordinate $r'$. Indeed in that model all the actual selected rows
are available, and every transform is computed there by the same
ground instructions. The omitted branch is unnecessary for forming
the aggregate. Consequently the absence argument of the power-set
note applies to every candidate row in $W_*$.

**Orbit lemma.** In $W_*$ the rows passing the intrinsic test are
exactly $\mathscr F$. With the low column of origin prescribed,
each such row is obtained by the permitted changes within that one
row. Consequently $W=W_*$.

**Proof.** Fix a candidate row. For each $h$, use the absence lemma
and the omitted-coordinate argument on its array at $h$. It follows
that $y\oplus h=g_i\oplus h'$ for a unique pair $(i,h')$ and that
$b_h$ is a bounded ground translate of $b_{i,h'}$. Taking $h=0$
first gives $y=g_i\oplus h_0$, so at every $h$ we must have the
same $i$ and $h'=h_0\oplus h$. Thus the low translation and its
reindexing of high slots are of the prescribed form.

The entire tuple of primary shifts is in $K_0$. To see this, bound
their supports by one ordinal below $\rho$, using regularity of
$\rho$ in $\mathcal U$ and $|D_0|<\rho$. The two primary tuples,
actual and candidate, are generic for the full product over
$K_0$ and their truncations to that bound belong to $K_0$.
This last fact follows by meeting the dense set of conditions
giving all those bits. The reindexing is in $K_0$ too, so taking
the tuple of differences proves the assertion. Apply the low
and primary changes already found.

Each candidate branch is now a bounded change of the corresponding
actual branch by §1. Choose one height $\beta<\lambda$ bounding
all those changes, by regularity of $\lambda$. At this level use
one full index table for the actual branches in the new presentation,
and one from (9) for the candidate. The first exists by the
full-array argument just given, and both tables lie in $K_0$.
For every slot and every label take as translation name the
padded difference of the two nodes of the indicated indices
at the single primary argument. All instructions are in $K_0$.
They yield the required change on each selected branch, since
the branch changes are confined below $\beta$. Thus the transformed
row equals the candidate. All changes used only that low row.

As in the power-set note $K_0\subseteq W$, and every individual
row in $\mathscr F$ is in $W$ via its code. The intrinsic test
uses ground sets, including the set of ground dense subsets of
$C^{D_0}$ and the set of full index tables, and is absolute for
the same rows. In $W$, Separation on codes of rows therefore gives
the entire set $\mathscr F$. This puts $W_*$ inside $W$, as
required. $\square$

In particular $B$ is the set of first components of members of
$\mathscr F$ in $W$. The proof of amorphousness in §6 of the
power-set note applies verbatim with $\mathscr F$ as aggregate.
Every individual parameter in the transitive base now uses at
most a finite number of actual rows and ground instructions.
The other conclusions of that note also persist.

## 3. Removing extra finite supports

For clarity we give the needed facts for conditions and rows.
The ground for $P\times Q$ is $V[a,d]$. A dense condition has a
low part and, in each high slot, a primary string and a tuple of
level indices at a common height. All these high indices are
ground data in $K_0$. A restriction to a ground set of low rows
means deleting the other low and high requirements. Over a finite
partition into ground sets of low rows, this presentation factors
as the product of the corresponding presentations, up to dense
equivalence. Indeed the primary orders factor, and the dense tree
requirements on each side are single-argument names using that
side's primaries only. Comparisons on that side are already decided
by the corresponding primary suborder. Conversely, bring finitely
many side conditions to a common height, strengthening their
primary parts to decide the required indices. This gives a condition
of the full presentation. These claims are statements about the
actual ground order in $K_0$ and the dense presentations supplied
there.

We use the following consequences.

* If a condition forces a statement invariant under transformations
  fixing a finite set $S$ of rows pointwise and acting trivially on
  all their data, its restriction to $S$ already forces that statement.
  Otherwise strengthen the opposing condition and adjust the original
  one on the complement of $S$ to compatibility. For the low part,
  if translations at only finitely many indices are permitted,
  overlaps outside $S$ need not be finite. For this reduction we
  enlarge the group to allow translations on a ground set of
  $H$-size below $\theta$, with the entire instruction list in $K$.
  Such translations are available for low conflicts because the
  conflict list is defined from the two low conditions in $K$,
  by taking the bitwise differences on their common domain.
  The list lies in $K$ and extends by zero. Each single-column
  difference is in $D_0$. The induced permutation of the high
  slots lies in $K_0$. High compatibility on the complement of
  $S$ is then exactly the computation in §4 of the power-set note,
  using the shorter common height when the two heights differ.
  The enlargement fixes $\mathscr F$ since it acts separately on
  each actual row by the allowed changes. It fixes any descriptions
  using only rows in $S$.
* For a finite list of prescribed row moves, one can similarly make
  the requirements on the target rows compatible with any given
  condition by additional translations there. If a low row is
  moved to a fresh index it is still necessary to correct high
  requirements, since the high part has full support. The preceding
  compatibility computation permits exactly these corrections.
* The selected portion of a dense condition on a displayed row
  consists of its low bits, primary strings and the requirement that
  its nodes at the specified height agree with the indicated
  initial segments of the selected branches. This is a test on an
  intrinsic row and ground data. On the actual row the test holds
  whenever the condition is in the generic.

We make explicit a converse needed for this last fact. Suppose
a transformation of a dense row condition has its low and primary
parts in the generic and its tree requirements agree with the
actual branches on **all selected labels**. One can further
transform this condition so it belongs to the generic, without
changing the actual value of the transported representative row.
Indeed take the common height of the requirements. At this height
the full matrix of nodes on the actual branches has a ground
index table. The transported nodes have single-primary names,
obtained by the prescribed shifts and corrections. On each label
use their padded difference from the corresponding actual node
given by the table. These translations have instructions in $K_0$.
They vanish on the selected labels at the actual arguments, and
so do not change the representative row there. They put the
condition onto the actual branches on **all** labels. It now
belongs to the generic. For the primary strings this is the
ordinary criterion by bits, and for the product of trees a ground
tuple of nodes on the generic branches is in the filter. In fact
a tuple is incompatible with a given tuple only if there is a
conflict in a coordinate. The generic meets the dense set of
extensions of the given tuple or conditions incompatible with it.
The same statement for transported nodes follows by evaluating
the names at the primary generic. This argument chooses a ground
table of **actual full** nodes, rather than a new list of which
labels to correct.

By the orbit lemma, the converse can be applied simultaneously
to a finite list of candidate rows whose first components belong
to pairwise distinct low classes. Transport the source rows to
the underlying target rows by a finite permutation, with the
rowwise changes given by that lemma. The selected-portion test on
the candidate is precisely agreement of the transported requirements
with the actual selected data. This holds because the action
transports the primary arguments and all branch values together,
and the reindexing (2) preserves the labels used. Then correct the
unseen requirements as in the preceding paragraph. Rows already
fixed pointwise can be left unchanged.

**Common-support lemma.** Let $(X_\xi:\xi<\tau)$ in $W$ be a
family of individually wellorderable sets. There is a finite
set $S$ of low indices such that every member of $\bigcup_\xi X_\xi$
is definable in $W$ from the common bases, the actual rows at $S$,
ordinals and parameters in $V[a,d]$.

**Proof.** Use $W=L(R,a,d,\mathscr F)$. Every definition from
finitely many parameters in the transitive base can be written
using finitely many actual rows, since the transformations forming
a member of $\mathscr F$ use only ground instructions and a single
actual row. The description of the family therefore uses some
finite set $S$ of rows. We use definitions via satisfaction at
set levels and identify their values when unique.

For a nonempty $X_\xi$ take an ordinal-indexed listing with
additional support $T_0$ disjoint from $S$. Take a condition in
the generic forcing the given description to list that member
of the family. Restrict the condition to $S\cup T_0$ by the first
fact above. Densely below it there is a transformed copy of the
condition in the generic, fixing $S$ and sending $T_0$ to a
disjoint finite set $T_1$ off $S\cup T_0$. Indeed below any
stronger condition choose fresh rows and make the copy compatible
there by the second fact. The family is unchanged, so there are
two actual listings with disjoint additional supports.

For $x\in X_\xi$ take entries in each of the two listings, giving
descriptions $u,v$ of the same object on $S\cup T_0$ and
$S\cup T_1$ respectively. Fix a dense condition $r$ in the generic
forcing equality, including existence and uniqueness of the two
outputs. Restrict it to $S\cup T_0\cup T_1$, as allowed above.
Write $r_0$ for its restriction to $S\cup T_0$.

For every transformation $\pi$ fixing $S$ with no changes there,
$$
           q\le r_0,\pi r_0\quad\Longrightarrow\quad
                              q\Vdash u=\pi u .
           \tag{10}
$$
To see this, move $T_1$ off $S\cup T_0\cup\pi[T_0]$ and use the
same movements and corrections on $T_1$ in two transformations
$e,e'$. On $S\cup T_0$ they act respectively as the identity
and as $\pi$. The prescribed moves extend to permutations and
the indicated rowwise changes, and the copied requirements on
the new rows can be made compatible with $q$ by common corrections.
Thus $q,er,e'r$ have a common extension forcing
$$
                         u=eu=ev=e'v=e'u=\pi u .
$$
This works below every strengthening of $q$, proving (10).

Inside $W$ now let the additional rows $T_0$ of the first
description vary over intrinsic rows outside the classes at $S$
and with pairwise distinct classes of first components. Require
the selected portion of $r_0$ on these inputs and the fixed rows.
This is a test in $W$ using only ground data and the fixed rows.
The actual tuple qualifies. For any qualifying tuple, apply the
converse established above to move the description to that tuple
and put the transported $r_0$ into the actual generic. The final
correction leaves the evaluated representative rows unchanged.
By (10) the description therefore has value $x$ for this tuple too.
Taking the unique output over all qualifying tuples gives the
required definition using only $S$. $\square$

## 4. Applying the countable-set theorem

Start with the model $V^*=L(R)$ from the lower-bound construction.
Its reals satisfy $\Psi$. Both the strengthened tree construction
and the new selection use the same closure and small-forcing
comparison as the power-set note. Therefore $W$ has the same
reals and satisfies $\Psi$.

Given in $W$ any wellorderable family of countable sets, index
it by an ordinal and apply the common-support lemma. The ground
parameters from $V[a,d]$ in that lemma can be replaced by ordinals,
one real and the fixed parameters $a,d,R$. Indeed each such
parameter is an evaluation of a name built over $V=L(R)$ using
the two preparation generics. Each ground name, and any name for
an intervening poset needed to interpret it, can be specified by
ordinals and a real in $L(R)$. A finite list of these reals can
be joined into one.

Consequently, fixing the common parameters including the finite
tuple of rows, we may inject the union of the family into
$\alpha\times\mathcal P(R)$ for some ordinal $\alpha$. For each
point take the least ordinal definition code that gives the point
for some real input, using satisfaction in set levels, and record
also the set of all such real inputs for that code. This procedure
is uniform in $W$ and uses no simultaneous choices. The resulting
ordinal codes are bounded on the given set.

For each member of the original family the set of second coordinates
in its image is a countable set of subsets of $R$. By
[§6 of the cardinal note](anonymous-cardinals-dec14.md), applied
in $W$ using $\Psi$, the union of these second-coordinate sets
is wellorderable. Indeed $\mathcal P(R)$ is contained in $L(R)$
by §5 of that note. The product of this union with $\alpha$ is
wellorderable, which finishes the proof.

The countability assumption in this last step is essential. By
§7 of the cardinal note, the very same model has a uniformly
$\Delta^1_3$ sequence of wellorderable sets of reals of cardinality
$\omega_1$ with no infinite partial selection of nonempty countable
subsets. The construction also preserves the conclusions about
the two Kinna–Wagner levels in the power-set note.

## 5. Exact transfer of wellorderability of the unions

Write $\mathsf C$ for the assertion that the union of every
wellorderable family of countable sets is wellorderable. In general
we distinguish this formulation from the existence of one choice
function. In fact the construction above, with an arbitrary initial
$V=L(R)$, gives
$$
                          W\models\mathsf C
                    \quad\Longleftrightarrow\quad
                          V\models\mathsf C .
$$
This statement concerns the indicated initial model. It does not
presume that $\mathsf C$ descends to $L(R)$ from an arbitrary
larger universe.

First, if $V_1\subseteq V_2$ is an extension by a wellorderable
forcing, and $X\in V_1$, every wellorderable $Y\subseteq X$ in
$V_2$ is contained in a set $Y'\subseteq X$ wellorderable in $V_1$.
Take a name for a surjection onto $Y$ from an ordinal and a condition
forcing its range to lie in $X$. In $V_1$ use all values in $X$
forced at an index by any stronger condition. Each condition-index
pair forces at most one such value, giving a wellorderable ground
set of possible values. The empty set needs no argument. This
property composes through finitely many steps, with the same
original $X$ at each step.

Apply this to $V\subseteq V'=V[a,d,q_*,G]$. Each forcing is an
actual wellorderable set of the corresponding auxiliary choice
ground included in the model at that step. We do not use the
auxiliary collapse for this assertion. By the power-set note
$V'$ has no new subsets of $R$. Every countable subset of
$\mathcal P(R)$ in $W$ therefore belongs to $V$ and is countable
there. For a nonempty such set take one enumeration in $W$ and
code the sequence of subsets of $R$ by a subset of $\omega\times R$.

If $V\models\mathsf C$, take a wellorderable family in $W$ of
countable subsets of $\mathcal P(R)$. By the ground covering fact
its members belong to one ground wellorderable family of objects
in $([\mathcal P(R)]^{\le\omega})^V$. The union of that family
is wellorderable in $V$ and hence in $W$. The injection argument
of §4 using the common-support lemma now gives $\mathsf C$ in
$W$ for arbitrary countable sets.

Conversely if $W\models\mathsf C$, take a ground wellorderable
family of countable sets with union $X$. In $W$, hence in $V'$,
the ground set $X$ is wellorderable. Apply the ground covering
fact with $Y=X$ to get a wellordering already in $V$. This proves
the equivalence.

## 6. Choice itself and larger wellorderable fibers

The same method transfers choice itself, without identifying it
with the union statement. For a class $\mathcal B$ of wellorderable
sets consider either of the following principles.

* Every ordinal-indexed family of nonempty members of $\mathcal B$
  has a choice function.
* Every ordinal-indexed family of members of $\mathcal B$ has
  wellorderable union.

Both principles have the same truth value in $V=L(R)$ and $W$ for
each of the following choices of $\mathcal B$.

1. The sets admitting an injection into a specified infinite ordinal
   $\eta<\theta$ (including $\eta=\omega$).
2. The sets admitting an injection into some ordinal below $\theta$,
   where this ordinal may vary across the family.
3. All wellorderable sets, without a size bound.

Here $\theta=\Theta^V=\Theta^W$, since the reals and their power set
are unchanged. Indeed the possible wellordered quotient types of
prewellorderings of $R$ are unchanged.

For downward transfer of the choice assertion, suppose an extension
by one wellorderable forcing has a choice function for an old
family of nonempty sets. Take a name and a condition forcing that
it is such a function. At each index take the first stronger
condition in a fixed ground wellordering deciding the value as
an old element of the corresponding set. Its value gives a ground
choice function. Descend through the finite steps in turn. The
downward transfer of union wellorderability is in §5.

For upward transfer, the common-support lemma and §4 give an
injection of the union into $\alpha\times\mathcal P(R)$ for an
ordinal $\alpha$. Write $Y_\xi$ for the set of second coordinates
at index $\xi$. Each $Y_\xi$ is wellorderable and has the given
size bound when a bound is present. A choice in $Y_\xi$ gives a
choice in the original set by taking the least possible first
coordinate and inverting the injection. A wellordering of the
union of the $Y_\xi$ gives one of the original union as well.

In cases 1 and 2 every individual $Y_\xi$ belongs to $V$ with
the same size bound. For a nonempty one, take a surjection from
some nonzero $\gamma<\theta$ respecting the bound. Precompose
with one ground surjection $R\to\gamma$. The resulting map into
$\mathcal P(R)$ is coded by a subset of $R^2$, hence belongs to
$V$. The given enumeration by $\gamma$ can be recovered there
because the ground surjection is onto. The covering fact in §5
now puts the range of $(Y_\xi)$ in a wellorderable ground family
of sets obeying the relevant bound. Apply the desired principle
to that ground family, removing empty sets when necessary.

In case 3 we need not assume each $Y_\xi$ itself is old. We first
note that the finite forcing extension $V'$ used above admits
a presentation, on a cone through the actual generics, by a
wellorderable forcing $D$ in $V$. For two steps, take a ground
name for a bijection of an ordinal $\delta$ onto the actual second
order in the intermediate extension. A condition in the first
generic forces the assertion about this name and this fixed ordinal.
Restrict below that condition. Pairs of a first condition with
one of the $\delta$ indices for the second entry are dense in the
two-step iteration, by strengthening to decide such an index.
The ordering of pairs is given by the forcing relation. This is
a wellorderable presentation, since the first order already is.
Induct on the finitely many steps. This argument uses an individual
name for the actual wellordering at each step, without any uniform
choice across possible generics.

Take a $D$-name for $(Y_\xi:\xi<\tau)$ and a condition $p_*$ in
the generic forcing each entry to be a wellorderable subset of
$\mathcal P(R)^V$. For $p\le p_*$ form in $V$
$$
 Y_{\xi,p}=\{x\in\mathcal P(R)^V:
                          p\Vdash\check x\in\dot Y_\xi\}.
$$
Each $Y_{\xi,p}$ is wellorderable in $V$. Indeed $p$ forces that
it is contained in a wellorderable set. The argument with forced
values in §5 applied below $p$ gives a ground wellordering.
The family of these ground sets is wellorderably indexed. Their
union contains $\bigcup_\xi Y_\xi$ by the truth lemma. The ground
union principle thus suffices for the corresponding principle in
$W$.

For choice, let $y_{\xi,p}$ be a simultaneous ground choice from
the nonempty $Y_{\xi,p}$. In $W$ take the first $p\le p_*$ in
a fixed ground wellordering for which $y_{\xi,p}$ is defined
and belongs to the actual $Y_\xi$. Such a $p$ exists whenever
$Y_\xi$ is nonempty, since some condition in the generic forces
membership of one of its elements and all ground-section members
at that condition are actual members. This search in $W$ uses
only the ground choice table and the actual family. It does not
use the generic filter as a parameter. This proves case 3.

For example, starting with $V=L$ gives a model with an amorphous
set, a power-set base, and wellorderable union for *all*
wellorderable families of wellorderable sets. In the $\Psi$ example
the conclusion is sharp in the other direction, already failing
at $\omega_1$ as described at the end of §4.
