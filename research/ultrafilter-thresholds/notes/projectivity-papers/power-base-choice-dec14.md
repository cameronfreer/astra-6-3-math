# A power-set base with a common support for countable sets

This note adds to [the power-set-base construction](u4-power-base-dec14.md),
using the notation and basic lemmas there. Section numbers of that
note are prefixed by PB. Here $\Psi$ is the projective sentence from
[the stronger manuscript](anonymous-sigma4-paper/main.tex).

**Claim.** Relative to consistency of $\mathrm{ZF}$ it is consistent
that all the following hold together.

* $\Psi$, in particular $\neg\mathsf U_3$.
* $\mathsf U_4$ witnessed by an amorphous subset of $\mathcal P^3(R)$.
* $V=L(\mathcal P(\lambda))$ for the successor $\lambda$ of an
  uncountable regular cardinal.
* Every wellorderable family of countable sets has wellorderable
  union.

The construction also gives the SVC and Kinna–Wagner assertions
of PB.6. For the last clause we start from the model of $\Psi$ in
the manuscript. The stronger tree and common-support calculations
below apply to any starting $V=L(R)$. The appeal to $\Psi$ occurs
only when handling the real parameters at the end.

The point of the change to PB is that all the selected data, including
the *aggregate* of triples, will be recognizable just from subsets
of $\lambda$. This permits a common-support argument in the actual
power-set-base model.

## 1. A strengthened tree lemma

Keep PB.1–3 and the notation $K_0,C,D,I,E_*,\rho,\lambda$ there.
For a $C^I$-generic array $(b_u)_{u\in I}$, the product of the
trees $T_e^{b_u}$ at $(u,e)\in I\times E_*$ adds canonical branches
$v_{u,e}$. In addition to all conclusions of the PB.3 tree lemma
we may arrange the following.

**Branch lemma.** In the extension by $C^I$ and this full tree
product, every cofinal branch through $T_e^{b_u}$ agrees with
$v_{u,e}$ above some height below $\lambda$.

**Proof.** Use a further type of diamond guess. Use the same coding
as for maximal antichains, tagging a record to indicate its type.
Here we need just the actual column arguments, in the fixed list
of all slots $l=(u,e)$. We guess a $C^I$-condition $p_*$, a slot
$l_0$, a common-level product condition $a$ given by node indices,
and a name for a branch through the tree at $l_0$, forced below $a$
to differ unboundedly from the canonical branch at $l_0$. The
assertion about $a$ and the name is forced below $p_*$. Tree
conditions are extended upwards in height.

More precisely, in the $C^I$-extension use for the name the
relations saying that a given common-level product condition below
$a$ forces a specified value for bit $\xi$. Encode their $C^I$-names
by the conditions forcing the corresponding positive facts.
Include height, tuple indices, bit index and bit value, with the
fixed data tagged separately. These relations are sets of records
on finitely many $\lambda$ indices and $\rho$-sized data, since
the slots number less than $\rho$. Coding and restriction commute
on a club, by closure under coding and decoding. At a guess at
$\alpha$ use just records with heights and bit indices below
$\alpha$. Require that below $p_*$ in the earlier product through
heights $<\alpha$ the following checks succeed.

1. The condition $a$ is present. Below $a$ the consistent bit
   decisions at each $\xi<\alpha$ are dense. In particular no two
   compatible conditions decide opposite signs.
2. For every condition below $a$ and every $\gamma<\alpha$ there
   is an extension at some height $<\alpha$ deciding a bit
   $\xi\ge\gamma$ opposite to the canonical slot at that bit,
   with the extension's height greater than $\xi$.

These checks suffice even without verifying that the guess is a
branch name. For a true name there is a club of valid restriction
heights. Indeed for each height, tuple of indices, bound or bit
and $p\le p_*$, strengthen $p$ either to dispose of an inapplicable
request or to give a witnessing extension and decision. The
indices and heights can be decided by strengthening. For all inputs
with ordinal indices at most a given $\beta<\lambda$ there are at
most $\rho$ choices to make. Closure under the resulting bounds
gives the club. This is also enough for guesses with $a$ nontrivial.

At such a valid stage run the same $\rho$-step construction of the
branch names $h_e$ as in PB.3. Add to each request consisting of a
condition $p\le p_*$ and a formal presentation of the candidate
product tuple at $\alpha$ a formal candidate for the value of the
guessed branch at $\alpha$. This is an extra odd finite set
$F'\subseteq D$ and a finite sum $v'$ of earlier padded differences,
at the argument and label of $l_0$. As in PB.3 first advance past
the levels of all the differences, above the height of $a$, and
arrange disjoint cylinders for the finitely or $<\rho$ many shifted
arguments with the same label. Repeated occurrences of an identical
shifted argument with that label use the very same cylinder and
variable. Distinctness of the actual columns modulo $D$ ensures
disjointness across different slots with a common label.

Strengthen $p$ to decide whether the provisional product tuple
extends $a$. If not, the request has succeeded already. Otherwise
write $F_{l_0}$ for the shift set at the specified product slot.

* If $F'=F_{l_0}$, the candidate branch and the canonical product
  coordinate coincide above all the fixed padded differences.
  Use check 2 to extend the product tuple so that the name is
  decided opposite to the canonical coordinate at some bit there.
  Realize the extended tuple by the construction of PB.3.
* If $F'\ne F_{l_0}$, their two incidence vectors are distinct
  and both nonzero, hence independent over $\mathbb F_2$. Choose
  a bit strictly above the provisional height and use check 1 to
  extend the product tuple to decide that bit of the name. Take a
  common higher level below $\alpha$ past the bit. Extend the
  provisional extra candidate to that level with opposite value,
  using normality and splitting. The product tuple at $l_0$ and
  the extra candidate can be prescribed simultaneously. Indeed
  first extend every shift variable arbitrarily. The two errors
  from the desired values are differences of nodes in a single
  affine level, zero on the earlier height. Select two variables
  with invertible $2$-by-$2$ coefficient matrix and correct them
  by the corresponding linear combinations of the errors.
  The difference group of the affine level acts on that level,
  so both corrections are legal and preserve the earlier values.
  At other slots the single-variable correction of PB.3 suffices.

In both cases strengthen the primary condition to decide all the
node indices for the corrections, and use the cylinder rule of
PB.3 to make them into single-argument names. The success persists
under further extensions. For each formal tuple and candidate this
makes success dense below $p_*$. All actual presentations at
$\alpha$ are covered, since the tuples of indices are ground
objects by $<\rho$-closure. For a correct guess, every product
tuple at height $\alpha$ extending $a$ therefore forces that the
branch's restriction is different from every node on the target
level. This contradicts the assumed name. Diamond catches each
possible counterexample, proving the lemma. $\square$

In the notation of PB.4 the conclusion holds also in
$\mathcal U=N[(v_{u,e})_{u,e}][t,G]$. Every initial segment of a
branch is a ground node, so small forcing at $\lambda$ adds no
such branch. The conclusions about absent coordinates are unchanged.

## 2. Recovering the full aggregate

For $b$ and $e$ write $t_{e,\beta,\eta}[b]$ for the fixed level
enumeration of PB.3. In PB.5 replace (4) by an aggregate of
**entire blocks**. For $y=g_i\oplus h_0$ with $h_0\in D_0$,
put $u_h=(i,h_0\oplus h)$ for $h\in D_0$. So $y_{u_h}=y\oplus h$.
Include a block
$$
               \big(y,(b_h^*)_{h\in D_0},
                         (w_{h,\xi})_{h\in D_0,\ \xi<\theta}\big)
$$
under the following conditions. First $b_h^*=b_{u_h}\oplus d_h$
for a joint vector $\vec d\in({}^{D_0}D)^{K_0}$. Second, for
some $\beta<\lambda$ and two full index vectors
$\vec\eta,\vec\zeta\in({}^{D_0\times E_*}\rho)^{K_0}$ put
$$
 \begin{split}
    d^*_{h,e}&=\big(t_{e,\beta,\eta_{h,e}}[b_h^*]\oplus
                  t_{e,\beta,\zeta_{h,e}}[b_h^*]\big)^{\mathrm{pad}},\\
    w_{h,\xi}&=s_{u_h}(\xi)\oplus d^*_{h,(\xi,(y\oplus h)(\xi))}.
 \end{split}
    \tag{A}
$$
Padding is by zeros to $\lambda$. Denote this version of the
aggregate by $\mathcal C$. Such lists of corrections are closed
under composition on a block of arguments. To verify this, take a
common upper level, extend one node of each difference to that
level and translate it by the padded difference. The sum is
again a difference at the common level by affine closure.
The joint index lists in $N$ are already in $K_0$ since $C^I$ adds
no sequences of ordinals of length $<\rho$. Changing the primary
arguments by the allowed shifts does not change the collection
of lists, by the same argument and equality of the trees. In
particular the aggregate is invariant under (2)–(3) of PB.4.
The correction lists in those transformations have the form (A)
after passing to a common level and taking the joint indices.
There are $|D_0\times E_*|<\rho$ entries and $\lambda$ is regular.
Under a low movement $h_0$ changes to $h_0\oplus\epsilon_i$,
so every $u_h$ moves to the slot prescribed by the same fixed
representative $y$ and the same $h$.

The argument for the deleted model in PB.5 still applies. All
selected arrays at all slots are present there. Its data determine
(A) directly from the fixed ground tables. The replacement of
the aggregate leaves the amorphousness argument of PB.6 valid:
each individual block and each element of its transitive closure
use just one low index and its slots, with extra ground parameters.
Each block has a single subset-of-$\lambda$ code since
$|D_0\times E_*|<\rho$ in $K_0$. Even before recovering the whole
aggregate, PB.5's decoding lemma continues to identify $B$ in both
$$
           W_*=L(R,a,d,\mathcal C),\qquad
           W=L(\mathcal P(\lambda))^{W_*}.
$$
In fact $W_*=W$. Inside $W$ recover $\mathcal C$ by the following
test on triples of subsets or coded arrays of subsets of $\lambda$.

1. For each $h\in D_0$ require all the conditions of (6) of PB.5
   at $y\oplus h$, with $b_h^*,(w_{h,\xi})_{\xi<\theta}$ as
   witnesses.
2. For each $\alpha<\rho$ require
   $(b_h^*\restriction\alpha)_{h\in D_0}\in K_0$.
3. For every $\beta<\lambda$ require a vector
   $\vec\zeta\in({}^{D_0\times E_*}\rho)^{K_0}$ such that for every
   $h\in D_0,\xi<\theta$, putting $e=(\xi,(y\oplus h)(\xi))$,
   one has
   $w_{h,\xi}\restriction\beta=t_{e,\beta,\zeta_{h,e}}[b_h^*]$.

The ground tables and vector set are available in $W$ by PB.5.
Every block in $\mathcal C$ passes. Indeed joint primary prefixes
are ground objects by closure. The actual full list of branch
nodes through any one level, re-indexed at the shifted arguments,
has a joint index vector in $K_0$. This follows
from distributivity of the tree product over $N$ and $<\rho$-closure
of $C^I$ over $K_0$. Applying a full correction (A) preserves this
property. The whole list is used before taking the restriction to
the selected labels. In particular the low generic $y$ need not
belong to the high model.

Conversely PB.5 and the absence lemma identify the slots $u_h$
and give $y=g_i\oplus h_0$ and $b_h^*\in b_{u_h}\oplus D$.
The joint primary shifts have a common bound $\alpha<\rho$ by
regularity in $\mathcal U$. Test 2 at this bound and the
corresponding property of the actual primary prefixes yield the
joint vector of shifts in $K_0$. For each selected label the
branch lemma gives agreement with the actual branch above a bounded
height. Take $\beta<\lambda$ above all those bounds by regularity
in $\mathcal U$. At this one level combine the vector in test 3
with the vector for the actual full list of nodes. Their padded
difference realizes (A). This proves the test exact. Each block
has a code in $\mathcal P(\lambda)$
and is in $W$, so Separation gives the aggregate there. This proves
the equality of the two inner models.

## 3. Compatibility with additional fixed columns

We spell out the support calculation since a high condition in PB
has **full support**. Call a low index $i$ fixed if the low column
and all the high slots $(i,h)$, $h\in D_0$, are acted on trivially.
Equivalently we prescribe the identity on these coordinates
in (2)–(3). An allowed transformation is an automorphism of the
actual product $P\times Q$ in $V[a,d]$. In addition to the finite
movements of PB.4, allow translations on an $H$-small collection
of low columns when the translation array is in $K\subseteq H$,
has bounded entries in $D_0$, and has total support of $H$-size
below $\theta$. These preserve $P$, induce permutations of $I$
in $K_0$ as in (2), and preserve all the arguments of PB.4 and
§2. All permutations of the low indices used below are finite.

Use the dense high presentation of PB.4 with a common level
and fixed enumeration indices, separately at each slot. For a
condition $r$ in that presentation let $r_B$ be its restriction
to a finite set $B$ of low columns. Keep the low bits there,
the primary conditions at all slots there, and the common-level
tree conditions at those slots. Put empty primary conditions and
tree roots elsewhere. Since the names at each slot read only its
own argument, this is a valid restriction.

Here is the compatibility fact. Suppose $B=s\cup t$ and $t'$
is finite and disjoint from $B$. Let $\pi$ be any allowed
transformation fixing $s$. If $q\le r_B,\pi r_B$, there are
allowed $e,e'$ such that

* $e$ acts identically on $B$ and $e'$ acts as $\pi$ on $B$,
* $e,e'$ have exactly the same action on $s\cup t'$,
* $q,er,e'r$ have a common extension.

In the first two conditions the prescribed action is on source
columns and their slots, including the transformations of the
data on those slots. Strengthen $q$ first to the dense high
presentation with level at least that of $r$. Map $t'$ by both
permutations to the same fresh indices outside $B\cup\pi[B]$,
and extend the prescribed finite injections to finite permutations.
At each target low coordinate outside the prescribed images of
$B$ for that transformation, translate the incoming bits of $r$
to match the corresponding bits of $q$ where present and to zero
elsewhere on their domain. This gives compatible assignments also
when both transformations have unconstrained incoming bits at
one coordinate. All prescribed bits are already in $q$. The
extra translations are computed from $r_P,q_P\in P\in K$ and the
finite permutation data. They are in $K$ and their total support
is $H$-small by the size of $r_P$. The two choices coincide on
$t'$.

Do the same for the primary high strings at unconstrained slots,
using bounded differences on overlaps with the target string of
$q$ and zeros as *target bits* elsewhere on the incoming domain.
For each unconstrained tree entry correct the incoming node to
the restriction of the target node of $q$ at the height of $r$.
Use the padded difference of these two names at the single target
argument as in PB.4. This computation is on $K_0$ data, and the
two choices again agree exactly for the common movement of $t'$.
The prescribed slots were already compatible by the hypothesis
on $q$. The assigned primary strings can all be united, and the
tree requirements are then extended by those of $q$. This proves
the compatibility fact.

We also use the following simpler consequence. If $q\le p$ and
$t$ is a finite set disjoint from a finite $s$, a transformation
fixing $s$ and moving $t$ off $s\cup t$ can make its image of
$p$ compatible with $q$. Swap $t$ with fresh indices off the
low support of $q$ and off $s\cup t$. The low conditions are
compatible already. Correct the moved high slots against $q$
as above, leaving all others alone. Here $p$ is taken in the
dense presentation and one may first strengthen $q$ accordingly.

## 4. Common support

Work in $W=W_*$ and consider a family $(X_\xi:\xi<\tau)$ of
wellorderable sets. Each description over the relative hierarchy
uses ordinal data, the fixed bases, parameters of $V[a,d]$ and
finitely many actual column values
$$
       \big(g_i,(b_{(i,h)})_{h\in D_0},
                       (s_{(i,h)})_{h\in D_0}\big) .
       \tag{B}
$$
Indeed each such actual block lies in $\mathcal C$ by taking
$h_0=0$ and the zero corrections. An arbitrary individual block
in the transitive base and its entries have such a description
by reindexing via $h_0$, (A) and a ground primary translation list.
An entire block is one parameter over one low index. A description
can be expressed by satisfaction for a fixed set level and a
unique output. The fixed bases are invariant and applying an
automorphism to such a description just applies it to the
displayed column names.

Fix a finite support $s$ for the whole family. Fix one nonempty
section and a description of a listing of it by an ordinal, with
extra support $t$ disjoint from $s$. Some condition $p$ in the
generic on the dense presentation forces the listing assertion.
By the last paragraph of §3 the conditions below $p$ also extending
some transformed $p$ with $t$ moved off $s\cup t$ are dense below
$p$. Thus there is a second listing in the same universe with
additional finite support $t'$ disjoint from $s\cup t$.

Given $x$ in the section, its positions in the two listings give
descriptions $u,v$ with supports $s\cup t$ and $s\cup t'$.
Let $r$ in the generic, in the dense presentation, force that
these descriptions have equal and uniquely defined values. Put
$B=s\cup t$. For every allowed transformation $\pi$ fixing $s$,
$$
            q\le r_B,\pi r_B\quad\Longrightarrow\quad
                      q\Vdash u=\pi u .
            \tag{C}
$$
This includes existence and uniqueness. For any stronger
condition apply §3 to obtain compatible images $er,e'r$.
On a common extension one has
$$
                  u=eu=ev=e'v=e'u=\pi u .
$$
The middle equality holds because the transformations agree on
$s\cup t'$. Density proves (C).

To eliminate $t$ from the definition **inside $W$**, let the
blocks (B) for $i\in t$ vary over $\mathcal C$. Require their
first coordinates to lie in pairwise distinct low classes outside
the classes at $s$. Impose the following tests from $r_B$.

* At each $i\in t$ the proposed $g_i$ satisfies the assigned low
  bits.
* At every slot $(i,h)$ over $t$ the proposed primary value
  extends its assigned string. For each $\xi<\theta$ the proposed
  branch at $\xi$ extends the assigned node, evaluated at that
  proposed primary argument and at the label
  $(\xi,(g_i\oplus h)(\xi))$.

The actual tuple qualifies. We verify that any qualifying tuple
is the displayed data of a transformed generic which contains $r_B$,
with the transformation fixing $s$. First move the finitely many
source indices of its low representatives into the slots $t$ by
a finite permutation and apply the corresponding ground low
translations. The required primaries are the transported
primaries up to joint ground shifts by the definition of
$\mathcal C$. The required selected branches are obtained by
joint full lists of corrections (A). These are legal as names
at the single target arguments, and there are only finitely
many prescribed blocks.

It remains to meet the **unselected** tree conditions. After the
changes just described the actual full lists of branch nodes at
the common height of $r$, indexed in the shifted presentations,
have a joint vector of ordinal indices in $K_0$. The lists here
are taken before restriction to the low labels. They use only
the high generic and ground instructions. Tree distributivity and
primary closure apply since $|I\times E_*|<\rho$. At every slot
over $t$ apply one further full list of corrections, the padded
differences of those nodes and the assigned nodes of $r_B$. These
are names at the single target primary arguments, given by the
two ground index vectors. At each of these slots all its selected
entries of this additional correction are zero on the actual
argument by the branch tests above. Thus the displayed values
are unchanged, and all the omitted requirements are now met.
Nothing was changed at $s$.

The resulting generic contains $r_B$. For the primary and low
orders this is immediate from agreement on the specified bits
and the dense set deciding compatibility with a fixed condition.
For the tree order use the same dense set in the primary extension.
All coordinate nodes along the corresponding branches are
compatible, with their coordinatewise longer nodes giving a
common extension. Writing the transformation just used as
$\pi^{-1}$, the original generic contains both $r_B$ and
$\pi r_B$, and the transformed description is the evaluation
of $\pi u$ in the original generic. Formula (C) proves that its
value is $x$.

This is a singleton definition from the bases, ground data and
the fixed finite tuple of blocks at $s$. The same tuple works
for every member of the entire union. This is why the blocks
in §2 use all $h\in D_0$ together. Keeping only individual slots
would leave the possibility of varying the slot parameters
across an unbounded family of objects even when the low index
set was fixed.

## 5. The countable-set consequence

Now take the initial $V=L(R)$ to be the anonymous-row model of
$\Psi$. The model $W$ retains $\Psi$ by PB.2 and projectivity.
Every parameter from $V[a,d]$ in §4 admits a description in
$W$ from $R,a,d$, ordinals and a single real. In fact a ground
name for it is in $V=L(R)$, and $a,d$ recover their respective
filters. With just the common tuple at $s$ and the fixed bases
as extra parameters, the least-code argument of
[§6 of the cardinal note](anonymous-cardinals-dec14.md) gives
an injection in $W$ of the union into
$\tau'\times\mathcal P(R)$ for some ordinal $\tau'$. Use a
rank-segment definition, take the least ordinal code that works
for some real, and attach the nonempty set of reals for which
that code defines the given object uniquely.

If the $X_\xi$ are countable, their second-coordinate images
form a wellorderable family of countable sets of subsets of
$R$. By §§5–6 of the cardinal note their union is wellorderable
in $W$. Taking the product with $\tau'$ proves the required
wellorderability of the original union. The remaining conclusions
follow from PB.6 as checked in §2. $\square$

