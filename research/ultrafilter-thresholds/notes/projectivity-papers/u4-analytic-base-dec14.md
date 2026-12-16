# Real parameters in the high array

We use the constructions of
[PB](u4-power-base-dec14.md) and
[PC](power-base-choice-dec14.md), including the strengthened
tree lemma in PC.1. The next step is in
[the lifting argument](u4-analytic-lift-dec14.md).
This note supplies the model and the forcing test needed there.

**Proposition.** Starting with $V=L(R)$, one can form a symmetric
inner model $W$ of a set-forcing extension with the following
properties.

1. $V\subseteq W$, and $W$ has the same reals and sets of reals
   as $V$.
2. $W$ has an amorphous subset of $\mathcal P^3(R)$ and satisfies
   $V=L(\mathcal P(\lambda))$ with $\lambda$ the successor of an
   uncountable regular cardinal.
3. With parameters coded by sets of ordinals, two families of
   blocks $\mathcal C_L,\mathcal C_J$ are $\infty$-Borel in $W$.
   They generate $W$ over $V[a,d]$. Each real occurs in a block
   of $\mathcal C_J$ together with its entire truth vector in
   one ground enumeration of the ordinal-definable sets of reals.
4. The truth of formulas in $W$ evaluated on finite tuples of
   blocks can be checked by ground forcing relations on supported
   conditions, with only the visible bits of those conditions
   tested against the tuple, as detailed in §3.

If $V$ satisfies the projective sentence $\Psi$ of the manuscript,
then $W$ also satisfies $\Psi$ and every wellorderable family of
countable sets in $W$ has wellorderable union.

## 1. The two sorts of blocks

Keep the notation of PB.1–4. In $V$ enumerate all ordinal-definable
subsets of $R=2^\omega$ as $(Z_\eta)_{\eta<\delta}$ using least
ordinal definition codes and rank-segment satisfaction. The sets
need not belong to $\mathrm{HOD}$. Write $L_J=\omega\sqcup\delta$
for the tagged set of bit positions. For a real $r$ write
$A(r)\in 2^{L_J}$ for the vector whose first part is $r$ and
whose second part has bit $\eta$ equal to $1$ iff $r\in Z_\eta$.
Both the enumeration and the map $A$ are in $V$. Choose
$\rho$ in PB.2 greater also than $\delta$.

At the tree construction of PB.3 replace the indexing sets by
$$
       I=(\theta\times D_0)\sqcup\omega,\qquad
       E_*=(\theta\times2)\sqcup(L_J\times 2).
$$
All sums here are tagged disjoint unions. These sets are in $K_0$
and have cardinality below $\rho$ there. Take the strengthened
tree construction of PC.1 on these sets. It uses only the size
bounds, the disjointness of the primary orbits and the guessing
sequence of PB.2. Use the full product of all the trees, including
entries later omitted. All absence and branch conclusions of
PB.4 and PC.1 apply in the outer model
$$
   \mathcal U=V[a,d,J,q_*,G]
             =K_0[(b_u)_{u\in I}][(v_{u,e})_{u\in I,e\in E_*}][t,G].
$$
In contrast to PB.5 we will use the collapse $J$ in constructing
the aggregate, and then prove that the resulting inner model
has no new reals. Over $V[a,d]$ the three actual orders form the
product
$$
          \mathbb J\times P\times Q,\qquad
          \mathbb J=\operatorname{Fn}(\omega,R^V,{<}\omega).
$$
This follows from PB.2 by interchanging the fixed orders with the
collapse at each step. We identify the collapse generic with its
union and write $r_n=J(n)$. Each real of $V$ occurs as some $r_n$
by density.

At the low slots $(i,h)\in\theta\times D_0$ use exactly PC.2,
with labels from the first summand of $E_*$. Thus
$y_{(i,h)}=g_i\oplus h$ and the selected array there is
$$
          s_{(i,h)}(\xi)
             =v_{(i,h),(\xi,y_{(i,h)}(\xi))},\quad \xi<\theta .
$$
The aggregate $\mathcal C_L$ consists of the blocks from PC.2.
Each block has a first coordinate $y=g_i\oplus h_0$ and, for
each $h\in D_0$, a primary and a selected array at the argument
$y\oplus h$. They use joint ground bounded shifts of the primaries
and joint full node-index corrections as in PC.2(A). In this
formula and throughout, full index vectors range over **all** of
$E_*$ before restricting to the selected labels.

At slot $n$ in the second summand of $I$ use the selected array
$$
               s_n(\xi)=v_{n,(\xi,A(r_n)(\xi))},\quad \xi\in L_J ,
$$
with labels from the second summand of $E_*$. Put into
$\mathcal C_J$ all triples
$$
                (A(r_n),b,w)
$$
such that $b\in b_n\oplus D$, and for some $\beta<\lambda$
and $\vec\eta,\vec\zeta\in({}^{E_*}\rho)^{K_0}$,
$$
 w_\xi=s_n(\xi)\oplus
    \big(t_{e,\beta,\eta_e}[b]\oplus
                       t_{e,\beta,\zeta_e}[b]\big)^{\mathrm{pad}},
                \qquad e=(\xi,A(r_n)(\xi)).
 \tag{1}
$$
Padding is by zeros to $\lambda$. This is the one-primary version
of PC.2(A). Use the canonical blocks
$$
 L_i=\big(g_i,(b_{(i,h)})_{h\in D_0},(s_{(i,h)})_{h\in D_0}\big),
 \qquad B_n=(A(r_n),b_n,s_n).
$$
Define
$$
            W=L(R^V,a,d,\mathcal C_L,\mathcal C_J)^{\mathcal U}.
$$
Here and below construction over a tuple uses its transitive
base. In particular $W$ contains $V=L(R^V)$ and $V[a,d]$.
Every individual parameter from the base has a description by
ground data and finitely many $L_i,B_n$. Indeed the primary
translations, reindexings and full correction indices for each
block are ground data. All coordinates and entries are reached
by evaluating those data on the relevant canonical block.

The group used in PC.3 acts here as well. In addition allow
finite permutations of $\omega$ in $\mathbb J$, acting by the
same permutation on the second summand of $I$. The first
summand is acted on by PB.4(2). The relabelings lift to $Q$,
followed by the primary and tree corrections PB.4(3) in either
sort. The transformations preserve both aggregates. In the
second sort $r_n$ moves with its primary position, so its entire
vector $A(r_n)$ moves with it. The changes of the selected
branches are restrictions of full ground lists of corrections.
The compression of their compositions into (1) is the same
argument as in PC.2. The first sort is exactly the calculation
there. All these statements concern forced equalities of names.

## 2. Removing the collapse from the reals

Let $x\in W$ be a subset of $R^V$, or a subset of $\omega$.
More generally the following argument works for a subset of
any fixed set in $V$.
Fix a description for $x$ over the relative hierarchy, using
the aggregates, ground parameters in $V[a,d]$, finite sets of
indices $S\subseteq\theta$, $T\subseteq\omega$, and the blocks
$L_i$ and $B_n$ at those indices. Use a formula giving a unique
value at a fixed set level. Both its existence and a given bit
of its value can be expressed in the forcing language over
$V[a,d]$ with the aggregate and individual block names.

We claim $x\in V[a,d,q_*,G]$. In that model the actual values
$J\restriction T$ are available, since they form a finite list
of ground reals. For any tested input $z$ in the ground domain,
look at the decisions by product conditions satisfying

* the $P\times Q$ part belongs to the actual generic,
* the $\mathbb J$ part extends $J\restriction T$.

The decisions assert existence and uniqueness of the output
and a sign for membership of $z$. There is at least one by the
truth lemma applied in the full product, and we may restrict
to the dense high presentation from PB.4.

Two such decisions cannot be opposite. Strengthen their
$P\times Q$ parts to one common dense condition. Move the
finitely many other positions of the first collapse condition
off the domain of the second by a finite permutation fixing $T$.
The collapse conditions are now compatible. At the moved high
slots correct the transformed high condition to be compatible
with the original common one, by PB.4(3). No correction is needed
on the low slots or at $T$. The two conditions are compatible
and the defining parameters are fixed, a contradiction.

Separation by this ground forcing test proves the claim. PB.2
shows that $V[a,d,q_*,G]$ has the same reals and subsets of $R^V$
as $V$. It follows that $R^W=R^V$ and
$\mathcal P(R)^W=\mathcal P(R)^V$. We do not assert that the
whole of $W$ omits the use of collapse positions in its
construction.

Consider $W'=L(\mathcal P(\lambda))^W$. It now contains $R^V$
as the set of all reals and hence contains $V$. The codes for
$a,d$ give $V[a,d]\subseteq W'$. The entire ground table data
from PB and PC are consequently available in both models.

The absence calculation from PB.5 holds for both sorts. If
$r=(u,e)$ is a tree coordinate not selected at its slot, delete
that one branch from $\mathcal U$ as in PB.4. The resulting
model contains $J,G$ and the fixed grounds as well as all chosen
arrays. Both aggregates can be formed there by the very same
formulas, from fundamental arrays and ground indices alone.
Thus $W$ is included in the deleted model. For low blocks
the three tests of PC.2 recognize exactly $\mathcal C_L$.
At the first selected bit a witnessing primary must be in the
orbit of a slot of the correct sort, since every label of that
sort is omitted at every slot of the other sort. The argument
at later bits and the joint index comparisons are unchanged.

For the second sort a triple $(A,b,w)$ is recognized by these
tests, which do not refer to the ground map $r\mapsto A(r)$.

1. $A\in2^{L_J}$ and $b$ is $C$-generic over $K_0$.
2. For every $\xi\in L_J$, $w_\xi$ is a branch through
   $T_{(\xi,A(\xi))}^b$.
3. At every $\beta<\lambda$ the selected indices of the nodes
   of $w$ through level $\beta$ admit a simultaneous extension
   to a vector in $({}^{E_*}\rho)^{K_0}$. In detail, some such
   $\vec\eta$ satisfies
   $w_\xi\restriction\beta=t_{e,\beta,\eta_e}[b]$ for all
   $\xi$ and $e=(\xi,A(\xi))$.

The first two tests give $b\in b_n\oplus D$ for a unique $n$,
and $A=A(r_n)$ by absence of all unselected branches.
The strengthened branch lemma and a common bound for all
discrepancies then give (1) using test 3, as in PC.2. Conversely
each block satisfies these tests by tree distributivity and
primary closure before restriction to the selected labels.

Both families of blocks have individual codes as subsets of
$\lambda$. The tests in both sorts are $\infty$-Borel with
ordinal-set codes in $W'$. Indeed genericity uses the
wellorderable ground list of dense sets, and a node bit is
computed using the ground tables of conditions deciding it.
At true generic arguments this computes exactly the bit.
All remaining checks use bit comparisons, unions and intersections
over ground wellordered sets such as the sets of full index
vectors, the ordinals and the fixed ground translations.
The preimages of these predicates on arbitrary codes are
formed by the same Boolean operations, with shape tests for
the relevant arrays. A single ordinal recoding suffices for
the ground tables and their wellorderings in $K_0$.
All individual blocks in $W$ lie in $W'$ by coding. Thus the
aggregates themselves belong to $W'$, proving $W'=W$.

The amorphousness proof of PB.6 is unchanged. For a fixed
description permute two fresh low indices and correct the
corresponding low and high conditions. This fixes all the
displayed parameters, including the second-sort blocks. Hence
the classes of low columns modulo bounded ground shifts give
the same amorphous witness to $\mathsf U_4$. The cardinal and
Kinna–Wagner conclusions of PB.6 also apply.

## 3. The finite-block forcing test

Use the product order over $V[a,d]$ above. Let $S\subseteq\theta$
and $T\subseteq\omega$ be finite. A tuple of blocks at these
positions is called admissible if the first-sort blocks belong
to $\mathcal C_L$ with pairwise distinct low classes, and the
second-sort blocks belong to $\mathcal C_J$ with pairwise
distinct primary $D$-orbits. In the second sort repeated first
coordinates $A(r)$ are allowed. Distinct low classes are tested
by unbounded symmetric difference of the first coordinates.
These requirements are again $\infty$-Borel by the preceding
paragraphs.

In the dense high presentation a restriction to $(S,T)$ keeps
the following data.

* The collapse condition at $T$. We require its domain to be
  all of $T$, by first strengthening.
* The low bits at $S$.
* The high primary strings and the common-level tree requirements
  at the slots $(S\times D_0)\sqcup T$. At these slots keep the
  full list of tree entries, including omitted labels. Use empty
  primary strings and tree roots elsewhere.

Call conditions of this form supported. They are actual product
conditions. The visible tests for an admissible tuple are the
following.

* The collapse component agrees with the reals in the displayed
  second-sort blocks, read from the $\omega$ part of their first
  coordinates. The low bits agree with the first coordinates
  of the first-sort blocks.
* At each retained high slot its primary string is extended
  by the corresponding displayed primary. At every selected
  label the displayed branch extends the prescribed node
  evaluated at that primary. The selected labels are read from
  the first coordinate $y$ and $h\in D_0$ via $y\oplus h$ in
  the first sort, and from $A$ in the second.

The visible tests involve only ordinal-indexed Boolean operations
on bits. In particular they impose no test on an unavailable
branch of an omitted label.

**Forcing test.** Let $\Phi$ be a formula interpreted in $W$,
with the fixed bases, parameters in $V[a,d]$ and the displayed
tuple as arguments. It holds on an admissible tuple iff there
is a supported condition passing its visible tests and forcing
$\Phi$ on the canonical block names at $(S,T)$. Use the product
forcing relation for the formula relativized to the inner model.

**Proof.** First suppose the tuple is the actual canonical one.
If $\Phi$ holds, take a condition $p$ in the generic forcing
it and strengthen there to the dense presentation with all of
$T$ in the collapse domain. Its restriction $p_0$ is supported
and passes the visible tests. We check that $p_0$ itself forces
the assertion. If $q\le p_0$ forced the opposite, strengthen $q$
to the dense high presentation with level at least that of $p$.
Move the other finitely many collapse positions of $p$ off the
domain of $q$, fixing $T$. Outside $S$ translate the incoming
low bits of $p$ to agree with $q$ on overlaps. The translation
array is computed in $K$ from $p_P,q_P\in P\in K$, is supported
on an $H$-small set and has bounded entries in $D_0$, as in
PC.3. On the resulting unconstrained high slots correct the
incoming primary and tree requirements against $q$ by the
same calculation. This fixes every canonical block at $(S,T)$
and makes the image of $p$ compatible with $q$, a contradiction.

Every admissible tuple is the canonical tuple of a transformed
generic with the same $W$. In the low sort move the finitely many
specified classes to $S$ and translate their representatives.
In the other sort move the finitely many specified primary
orbits to $T$, by a finite permutation of the collapse positions.
In either case apply the prescribed primary shifts and full lists
of tree corrections from PC.2(A) or (1). All these instructions
are ground instructions, since they consist of finitely many
ground lists. They act on their respective single primary
arguments. This changes precisely the displayed data as required
and preserves both aggregates. Thus the forward implication
holds for any admissible tuple.

Conversely start with a supported condition $p_0$ passing the
tests and a transformed generic realizing the displayed tuple.
The low, collapse and primary requirements of $p_0$ are satisfied
there. At the fixed height $\beta$ of $p_0$ the *full* list of
actual tree nodes at the retained slots, before selecting labels,
has a joint index vector in $K_0$. Indeed the transformation
was by ground instructions. The original full generic prior
to restriction belongs to the high extension by the primary
and tree generics alone. The list has length below $\rho$, so
tree distributivity followed by primary closure gives the
ground vector. For every retained slot correct all its tree
entries by the padded differences at height $\beta$ between
the nodes having these indices and the assigned nodes of $p_0$.
Both lists of indices are ground objects. They determine legal
single-argument correction names, and on the actual primaries
the changes at every displayed label are zero by the visible
tests. Consequently this new transformation preserves the
displayed tuple and both aggregates and makes the resulting
generic contain $p_0$. For the last assertion, compatibility
with every condition in the generic follows from agreement
on the given bits and from having all the designated nodes
on the actual branches. The dense set of extensions or
incompatibles for the fixed condition then gives membership.
The forced assertion follows in this same $W$. $\square$

For coding applications, after specifying $(S,T)$, all parts of
a supported condition except the finitely many collapse values
come from a wellorderable set in $V[a,d]$. Indeed $P,Q$ and
the displayed dense tables have ground wellorderings from $K_0$.
The collapse values are a finite list of reals supplied by the
tuple. For formulas containing a further real argument it is
joined with that finite list. Over an ordinal-bounded collection
of term data one therefore uses one ground relation on an ordinal
times $R$. This is the input for the lifting argument.

## 4. Countable sets in the case of $\Psi$

The common-support proof of PC.3–5 has a direct two-sort
version. For clarity, the support is now a pair of finite
sets $(S,T)$. To move the extra supports of a listing away
from themselves while preserving compatibility with a given
stronger condition, use the fresh low indices of PC.3 and
fresh natural numbers outside the two finite collapse domains.
Move the corresponding high slots with them and correct the
high conditions as before. In the compatibility fact of PC.3
use the two prescribed movements and the common movement of
the second listing on both sorts. At the remaining collapse
positions in the domain of the original condition send all
unconstrained positions to fresh indices off the new condition's
domain and off both prescribed images, agreeing on the second
listing's extra support. There are only finitely many such
positions. The additional choices at the high slots follow
the same common target correction as PC.3. This gives (C)
of PC.4 in the two-sort product.

In the internal singleton definition of PC.4 allow arbitrary
admissible additional blocks subject to the visible tests of
§3, holding the original support fixed. The transformations
realizing any such tuple can act identically on the original
support. When correcting hidden labels there, no change on
that support is necessary since the original condition belonged
to the actual generic. The proof of PC.4 therefore gives
one finite tuple of both sorts as a common parameter for all
members of the union of any wellorderable family of wellorderable
sets. For countable sections PC.5 applies verbatim. This proves
the last assertion of the proposition.

In fact the transfer of choice and union wellorderability in
[§§5–6 of the alternative common-support proof](u4-power-choice-dec14.md)
continues to hold without assuming $\Psi$. Write
$V'=V[a,d,q_*,G]$. Here $W$ need not be a submodel of $V'$.
Section 2 does give $x\in V'$ for every $x\in W$ which is a
subset of any fixed ground set. This suffices for all the uses
of inclusion in those transfer arguments. A choice function on
an old family is a subset of the old product of the index set and
the union. A wellordering of the old union is a subset of its
old square. For upward transfer the second-coordinate relation
after common-support reduction is a subset of
$\tau\times\mathcal P(R)^V$. These objects therefore belong to
the extension by the wellorderable forcing, where exactly the
ground covering and forced-value arguments of that proof apply.
The actual choice or wellordering used in $W$ is obtained from
the ground tables and the given family in $W$.
