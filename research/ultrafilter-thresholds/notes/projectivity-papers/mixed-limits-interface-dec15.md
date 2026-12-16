# Static transfer and the interface at a limit

This note uses the notation and proofs of
[mixed specialization](mixed-specialization-dec14.md) and
[ordinal profiles](mixed-ordinal-profiles-dec14.md). The purpose
is to reduce the remaining third-rank lower bound for a matrix
of the form $\exists x\,\forall y,z$ to an explicit compatibility
problem at countable limits. The compatibility argument is
separate. No unconditional consistency assertion about the
strengthened static predicate is made in this note.

## 1. A sufficient static predicate

Work in $\mathrm{ZF}+\mathrm{DC}$. Retain the predicate of the
two preceding notes, the notation $\nu=\omega_1$, $\kappa=\nu^+$,
$R=2^\omega$, $D_i=\bigcup_{k<i}R_k$ and the interpretation of
$H_\kappa$ by reals. Here a nice subset of a set closed under
the operations means a choice of one truth value on each
eventual-equality class, with opposite values on complementary
classes. The $R_k$ are increasing, closed under both operations,
and their union is $R$.

Require, in the interpreted structure, the following additional
tables in the single predicate $C$ on reals.

1. For $m<\nu$ there is a set $U_m\in H_\kappa$ of allowable
   parameters.
2. For $k<\nu$ and $a\subseteq R_k$ there are ordinal indices
   $m=m(k,a)\le l=l(k,a)<\nu$ with $k\le l$.
   There is an indexed partial function
   $$
          E(k,m,\zeta,u)\subseteq R_k,\qquad
               \zeta<\kappa,\quad u\in U_m .
   $$
   Require that $a$ be in its range at $k,m(k,a)$.
3. For each countable nonzero limit $\delta<\nu$, and each
   sequence $\vec a=(a_k:k<\delta)$ with $a_k\subseteq R_k$,
   require a specified nice subset of $D_\delta$ if
   $$
      (\forall k<\delta)\ l(k,a_k)<\delta,\qquad
               \sup_{k<\delta}m(k,a_k)=\delta .                 \tag{1}
   $$

All indexed graphs are required to respect equality of their
diagram arguments. The codes of ordinals below $\nu$ are the
fixed first constructible codes. The table in item 3 can just
specify a truth value at each real of $D_\delta$. The conditions
are projective. In particular $R_k$ has size at most $\nu$, by
the earlier list marker, and $D_\delta$ also does, by countable
choice. Every displayed sequence belongs to $H_\kappa$ by the
same reasoning. The test $a\subseteq R_k$ uses membership of
reals in the old level predicate. We make no assertion that the
entire table $E$ belongs to $H_\kappa$.

**Proposition 1.** The strengthened condition on $C$ together
with absence of a nice subset of $R$ implies
$\neg\mathsf U_3$.

**Proof.** Fix $X\subseteq R$ and put $a_k=X\cap R_k$. If
$m(k,a_k)$ is unbounded in $\nu$, there are arbitrarily large
$\delta<\nu$ satisfying (1). Indeed $\nu$ is regular by dependent
choice. Starting above any prescribed countable ordinal, close
successively under the first index at which the $m$-value
exceeds the current bound, and under all $l$-values at earlier
indices. Take the supremum after $\omega$ steps. For each real
$x$ use the first such $\delta$ with $x\in D_\delta$ and the
specified value of item 3 there. This gives a nice set on $R$,
since eventual equality and complement preserve membership in
each $D_\delta$. It follows that for each $X$ there is a bound
$b<\nu$ on all $m(k,a_k)$.

For fixed $b$, the disjoint union of the $U_m$ for $m\le b$
admits an injection into $\nu$, by countable choice. We need
a uniform way of separating pieces indexed by $b$, and no
uniform choice of these injections is needed. For the moment
fix one such injection $j$. For each $k$ store $m=m(k,a_k)$,
the least $\zeta<\kappa$ for which $E(k,m,\zeta,u)=a_k$ for
some $u$, and the set of indices under $j$ of **all** such $u$.
The records give an injection of the $b$-bounded class into
$\kappa^\nu\times\mathcal P(\nu)$, using standard ordinal
pairing. From a record take any one of the indicated parameters
at a given $k$ to recover the uniquely specified trace, then
take the union of the traces. By the ordinal-profile proof the
target is a wellordered union of wellorderable sets of size at
most $\nu$.

To rule out a free ultrafilter on $\mathcal P(\mathcal P(R))$
it is important to keep the choices of $j$ local. Given such
an ultrafilter, form its pointwise limit $X_*\subseteq
\mathcal P(R)$ by the membership tests at each subset of $R$.
Off the singleton $\{X_*\}$ take the first $b$ for which
the symmetric difference meets the $b$-bounded class.
Push forward to this ordinal index. All ultrafilters on
ordinals are principal by absence of nice choice and
$\omega_1^L=\omega_1$, as in the preceding notes. Fix that
one $b$, choose $j$ there, and repeat with the first piece of
the target cover witnessing a disagreement and then the first
member in one wellordering of the resulting piece. A fixed
coordinate disagrees with $X_*$ on an ultrafilter-large set,
contrary to the definition of $X_*$. This proves the claim.
$\square$

One may also obtain a single wellordered cover of
$\mathcal P(R)$, provided the witnesses $j$ are grouped into
wellorderable pieces. Each $j$ belongs to $H_\kappa$, so all
possible ones are covered by the images of the $R_i$ under
diagram decoding. For fixed $b,i$ choose a wellordering of
$R_i$, then use the first witness in that ordering for this
individual pair. To produce a choice-free wellordered cover,
take instead the **union** of the inverse images of the fixed
target piece over all such witnesses in that image. It is
wellorderable since it is a partial image of the product of
$R_i$ and the target piece, without choosing any wellordering
simultaneously over $b,i$.

## 2. The choice iterations and the two kinds of columns

As in the preceding notes start over $L$ and take
$M_i=L[G_{P_i}]$, $W_i=M_i[G_{S_i}]$, $R_i=R^{W_i}$.
At main row $i$ use the countably closed product $C_i\times
J_i$ before the finite-support Cohen product. In each of the
$\nu$ columns $c$ of $C_i$ keep the listed-subset and ordinal
collapses of the ordinal-profile proof. Increase the regular
ground cardinal $\chi_i$ above the size of the prefix
$P_i*S_i$ and any additional set of labels at the prefix
specified below. The auxiliary $S_{i+1}$ extends $S_i$ by
the finite-condition specialization of the earlier treelike
orders as there, now with repetitions.

Precisely, for each $c<\nu$ take $\nu$ copies indexed by
$d<\nu$ of the specializing order for the **same** list
$e_i^c$, using finite support on the pairs $(c,d)$.
Use one independent Cohen real $g_{i,c,d}$ at each such
pair. A marker in its eventual-equality or complementary
class reports the list and ordinal collapse at $c$ and
the specializing colors in copy $(c,d)$. The proof that
every tree has no uncountable branch is unchanged. The
finite product argument uses the disjoint forest with
its repeated components. Thus the proofs of ccc,
the pure reading lemma, the transfer of the list marker,
and ordinal capture apply as before. The list codes of
specialization records now use the ordinal pairing of
$c,d$ for the column position.

In the extension by $P_i*S_i$, the old countably closed
two-factor forcing at row $i$ is the one in $M_i$, and
it adds no countable sequence of old objects over $W_i$.
This follows by commuting the fixed ccc order $S_i$ with
the closed order, using countable antichains as in the
specialization proof. Write
$$
              B_i=W_i[G_{C_i},G_{J_i}].
$$
Over $B_i$ the new part of $W_{i+1}$ is a finite-support
product of independent copies, one for each $(c,d)$,
consisting of the Cohen real and its specializing factor.
All of the actual trees are now fixed in $B_i$. The
product is ccc. For $i=0$ use the trivial specializing
factor as before.

## 3. Motions and invariant templates

At each row the permutation of the $c$-indices must be
specified before $C_i$, using only the preceding main
history. In this convention $J_i$ can be taken before
$C_i$: the product is dense in the iteration with the
fixed old $C_i$, which remains countably closed since
$J_i$ adds no countable sequences of old objects.
All closed entries may be taken as names in this
two-coordinate presentation. Passing to the dense
product presentation simultaneously at countably many
rows is unnecessary. The transport of each $C_i$-value
is by renaming earlier syntactic specialization records,
including invalid ones. The $J_i$ action is given below.
The permutation of the copies $(c,d)$ must respect the
specified permutation of $c$. It may be chosen piecewise
on a finite partition of the **current** Cohen product
space into clopen cylinders, by matching these cylinders
bijectively with a partition on the target side.
On each piece allow a permutation of the copies and
finite or cofinite bit changes, mapping the source
cylinder onto the target cylinder. The specialization
positions are relabeled by that same evaluated permutation.
The clopen partition and piece data may be names from
the earlier main history. For definiteness permit
dependence on the closed row values as well if they are
already determined before the current Cohen product and
only the copy permutation and bit changes are chosen.

These are isomorphisms of forcing presentations, allowing
Boolean representatives of names. To check this at a
limit, an ordinary main condition has only finitely many
nonempty Cohen rows. At each such row the transported
Cohen requirement is a name for a finite union of
cylinders, and hence can be replaced, on a dense set,
by one actual finite cylinder inside that union.
The argument deciding the last unresolved odd row and
working backwards terminates. Empty odd rows stay empty.
Closed names at every row are transported using **earlier**
history only. In particular they never require a decision
about that row's own Cohen bits. The same recursive
translation applies to the inverse map. The recursion
preserves order and compatibility, by testing each name
over the corresponding prefix. Equivalently use as a
dense-equivalent iterand the nonempty clopen sets of
the Cohen product, ordered by inclusion. The action is
then an isomorphism on names even before making the
finite decisions. The corresponding action on the
auxiliary forcing is an isomorphism after the main
generic is fixed. In such a generic every earlier
record relabeling is a bijection of the syntactic
domain, exactly as in the unreplicated construction.
Legality and list evaluation are preserved recursively.

Require that the family of motions at every bounded
prefix include the identity and be closed under
composition, inverse, extension by the identity on
labels at later rows, restriction to a shorter prefix
and the following pasting operation. A prescribed
tail motion after $m$ may be used on a main $P_m$-event
on which its prefix is the identity, using the identity
motion elsewhere. This gives a motion fixing all rows
below $m$. The motions just described have these
closure properties. They can be taken as sets at
each fixed cut, by using bounded-rank representatives
of names or Boolean-value tables of choices. Only
the main history is used to select the relabelings.
A set of possible bit masks and permutations is fixed
in each indicated intermediate model.

For $a\subseteq R_k$ in the final $L(R,C)$ let $l(k,a)$
be the first $l\ge k$ with $a\in W_l$. This exists
because a real codes a diagram for $a$ and its decoded
ordinal relations occur at bounded stages. At every
$l\ge k$ take in the ground a fixed set of names for
subsets of $R_k$ over $P_l*S_l$ with enough representatives
for all Boolean values. For example use the canonical
nice names for reals at $k$, and specify the member
Boolean value for each such name. Every other name
forced to give a subset of $R_k$ has an equivalent
name of this form. Take $m(k,a)$ least $m\le l(k,a)$
for which, at **some** cut $l\ge l(k,a)$ below $\nu$,
$a$ is the evaluation of a name $\tau$ invariant, up to
forced equality, under all motions of this prefix fixing
all rows below $m$. Such a name exists for $m=l(k,a)$
at the cut $l(k,a)$ itself. The restricted value
$m_\delta(k,a)$ uses only cuts through $\delta$. Thus
$
       m(k,a)\le m_\delta(k,a)\le l(k,a)
                    \quad(l(k,a)\le\delta).
$
This distinction lets us compute the domains for the
assignments at $\delta$ within the existing prefix,
without anticipating any later motion.

Index these ground names with their cuts and invariance
bounds by ordinals below $\kappa=\sup_i\chi_i$,
increasing $\chi_l$ in advance over the required set
sizes. Alternatively give the level $l$ and a local
ordinal index, and pair below the infinite initial
ordinal $\kappa$. There is no dependence on the
choice of $\chi_l$ in forming names or motions
through the cut $l$. The arguments $k,m$ in
the graph notation stand for ordinal indices below
$\nu$.

For the low parameter set $U_m$ take the orbit of
the main generic filter $G_{P_m}$ under the motions
of this prefix. This orbit belongs to $W_m$ and is
wellorderable there. Its transitive closure has
size at most $\nu$ in the final inner model by the
later collapse and coding, since the prefix, its
presentations, and its orbit coding have ground
size below a later $\chi_j$. For an invariant
$\tau$ of index $\zeta$ put into the graph of
$E(k,m,\zeta,\cdot)$ all pairs
$$
                  \big((\pi\dot G_{P_m})[G],
                         (\pi\tau)[G]\big)
$$
for motions $\pi$ of the prefix through $l$.
This graph is invariant under all motions, by composition.
It contains the required values by the identity motion.

Here is why the graph is single-valued. If two first
coordinates agree, apply the inverse of one motion
to reduce to the event that the other motion fixes
the main generic at $m$. This is a $P_m$-event. On
it all the actual Cohen copies through that prefix
are fixed. Distinct copies have distinct classes
modulo eventual equality and complement, by density.
Thus on that event the evaluated copy permutations
and masks are the identity. Their outer column
permutations are then the identity too. In particular
the induced relabeling of $S_m$ is trivial. Paste
the prescribed tail on this event and the identity
elsewhere to obtain a motion fixing all rows below
$m$. The pasted motion has the same effect on
$\tau$ there, and by invariance fixes it. This
proves the assertion.

The functions $l,m$ are themselves invariant.
The classes $W_j$ are unchanged under the prescribed
motions, and the family of names invariant off $m$
is carried onto itself since the subgroup fixing
the prefix is normal. All graphs above can be
recorded by the diagram interpretation, taking all
representatives of their arguments. This uses the
original list part of $C$ first, so no self-reference
is involved. In particular the sets in $U_m$ may
be recorded as ordinal subsets via the fixed
presentation of $P_m$. No selected indexed prefix
generic is entered in $C$.

## 4. Assignment domains and delayed tuples

At the limit $\delta$ consider addition of the following
assignment domains to the old $J_\delta$. A sequence
$(a_k:k<\delta)$ of subsets of $R_k$ is *eligible there*
if it lies in $W_\delta$, every $l(k,a_k)<\delta$,
and the restricted costs $m_\delta(k,a_k)$ are
cofinal in $\delta$. Its assigned value is a nice
subset of $D_\delta$. All of these objects are in
$W_\delta$ and the term construction is in $M_\delta$,
using the old $S_\delta$. Use countable partial maps,
ordered by extension. Eligible sequences cannot
belong to any $W_i$ with $i<\delta$: the components
would all belong there, and restriction to that cut
(or to the prescribed $k$ for a component) needs
some care when $k>i$. We address this last issue next.

If a sequence $(a_k:k<\delta)$ lies in $W_i$ and
$k>i$, then $a_k\subseteq R_i$ by transitivity, hence
an old name for a subset of $R_i$ gives a name at
cut $k$ invariant off $i$. For $k\le i$ use a name
already at $i$. More formally, to force the subset
condition on all generics intersect the original name
with the canonical invariant name $R_k$, without
changing its actual value. This gives one common bound
$i$ for all the restricted costs, as required.

Also consider a sequence with the same requirements
$l(k,a_k)<\delta$ but first occurring at a later cut
$j>\delta$. Call this a delayed sequence of length
$\delta$ and birth $j$. It is enough to handle all
such sequences, regardless of their costs. At a limit
$j$ assign these sequences, together with new reals
as before and the eligible sequences at $j$, values
by the same term forcing, tagging the different kinds
of arguments. Use nice subsets of $D_j$ and restrict
to $D_\delta$ when reading the table for a delayed
sequence. At a successor $j=i+1$ use the following
single assignment rule simultaneously for new reals
and all delayed sequences.

For either such object $y$, set
$$
 \mathcal F_y=\{s\in[\nu\times\nu]^{\le\omega}\cap M_i:
             y\in B_i[(g_{i,c,d},S_{i,c,d}):(c,d)\in s]\}.
                                                               \tag{2}
$$
Here $S_{i,c,d}$ in brackets denotes the actual
specialization generic at that copy. The family is
nonempty. For reals use the countable antichains of
the finite-support ccc product over $B_i$. For a
delayed sequence each member is in $W_i$, so use
countable antichains deciding each of countably many
values in the fixed old set of possible members.
The countable supports in $B_i$ are covered by
countable sets from $M_i$, by no new countable
ordinal sequences over $W_i$ and ccc of $S_i$.
No empty set is in (2), since $B_i$ adds neither
reals nor countable tuples of old objects over
$W_i$. Intersections of two members remain in (2)
by independence of the product over $B_i$. In
particular a common family from two supports meeting
only in one point is principal at that point.

The first factor of $J_j$ assigns nice subsets of
$R_i$ to nonprincipal families by the old term rule.
The other assigns at each pair $(c,d)$ a name for
a nice subset of $R_i$ from the old $S_i$ names
in $M_i$. Use this for principal families, keeping
one fixed name in advance at the exceptional pair
in the complement argument. A single assigned
value can serve all objects with the same family.
These rules commute with the motions of Section 3:
in a particular generic, the evaluated permutation
and masks at a row belong to $B_i$ even when the
selected piece was determined by the fresh Cohen
reals. Thus each subextension on $s$ corresponds
exactly to the subextension on the relabeled $s$.
For the definition using $M_i$ in (2) take the
permutations and masks in the preceding main
history, or, if they use the closed product, in
$M_i[G_{C_i},G_{J_i}]$. A countable set of pairs
in this last model already belongs to $M_i$.
All assignments are hence carried to the stipulated
assignments. At a limit the restricted costs and
membership in the earlier stages are invariant
by Section 3.

The desired table in item 3 of Section 1 is read
from the first stage of occurrence. Early occurrence
strictly below $\delta$ contradicts (1) by the
argument above. Occurrence at $\delta$ and (1)
imply the restricted-cost test since all restricted
costs remain below $\delta$. Later occurrence is
covered by the rule for delayed sequences. The
entire sequence in question is an $H_\kappa$ object
of the intended inner model. Thus it has a diagram
and occurs at some bounded prefix. One can form
the predicate in the outer model first by taking
all diagram representatives that actually decode
over the list data, since evaluation only uses
bounded prefixes. In the resulting $L(R,C)$
surjectivity of the list and the full interpretation
of $H_\kappa$ follow from the original predicate
once the no-nice argument has succeeded. In
particular it is not necessary that the names
of these tables anticipate arbitrary outer
$\nu$-sequences of real sets.

## 5. Disjoint readings in the replicated product

We justify the counterpart of Section 6 of the
specialization proof for delayed sequences. For each
$\delta<j$ and $k<\delta$ use fixed ground
representative names at cuts $l<\delta$ for the
possible old values $a_k$. After choosing the
cut and one ordinal index into this set of names,
the value is determined by the restricted generic
at that cut. Every needed witness has such indices.
Choose names for the indices on the cone on which
a place in the assignment term is actual and
use defaults elsewhere.

In $M_j$ use countable $S_j$-antichains deciding
these indices, presence and length, for countably
many places in the term. Pure-read the resulting
countable lists of finite records and ordinal
indices by the main reading lemma. A countable
ground set of positions covers the odd positions
of the main decisions and every possible
specialization record on the lists. The same
argument works for new reals with their individual
bits, and for any mixture of the two kinds,
using countable repetitions and taking unions
of terms. A candidate representing a nonprincipal
family carries one selected witness $y$ of that
family.

At a successor $j=i+1$ the recorded copy positions
at $i$ belong to the support family (2). In fact
the prior $W_i$ and all the closed data are in
$B_i$, and the remaining tests are just the
indicated finite records at those positions.
All the values selected by ordinal indices for
delayed sequences are available from $W_i$.
The installed main instructions ensure the main
decisions take effect whenever the appropriate
odd bits and earlier prefixes hold. Thus disjoint
recorded copy positions suffice to preclude equal
families. A single common copy permits only the
principal exception. The conclusion does not
require disjointness of the collapse columns $c$.

At a limit cut $j$, take two delayed sequences with
the same length $\delta<j$, on disjoint recorded
positions above some bound $m<j$. Suppose a common
extension forces equality of these two actual
sequences of birth $j$. Choose a cut
$n\ge\max(m,\delta)$ below $j$ past all finite
odd and specialization records of the common
condition. In the corresponding prefix generic
$W_n$, the tail below that condition cannot decide
the whole sequence since this would put it in
$W_n$. Some component therefore has two possible
distinct values in $W_n$. On the first side take
the main and auxiliary readings deciding one index
for the first value, on the second side those for
the second value. The two indices are evaluated
in the fixed prefix, where their values are
distinct. The prefix records of both readings
belong to the fixed prefix generic, so admit
a common lower bound there forcing the inequality
of those values. Above $n$ combine the disjoint
odd tails, using the even entries of the common
condition and its installed instructions. The
two auxiliary records are then forced legal and
their disjoint tails combine as before. This
contradicts equality.

These assertions also hold after moving one
reading, provided its recorded **actual** copy
positions are disjoint in every relevant common
extension, with one qualification. The transformed
test for membership in a finite odd record may
use additional Cohen bits determining the clopen
piece. The supports of those tests must be included
when asserting disjointness, unless the relevant
piece was fixed in the earlier prefix. More
generally, for the limit argument just given,
it is enough that the two chosen finite tails
can be realized simultaneously above the fixed
prefix. A motion which is a fixed disjoint
permutation on all the recorded positions at
those later rows has this property. At a single
successor the subextension argument still applies
when the copy permutation is piecewise: with the
piece fixed at its actual value, inversion on
that piece recovers the relevant old odd data
from the transformed copy positions, using only
the chosen ground piece as a parameter. At
limits one must check this extra qualification
in the particular motion construction.

## 6. A uniform limit test

There is a useful way to avoid that last qualification
entirely. Let $\delta$ be a countable nonzero limit.
Use the following induction hypothesis on the prefix
**before** adding $J_\delta$.

* For each $m<\delta$ the residual forcing after
  $W_m[G_{J_m}]$ in $W_\delta$ is weakly homogeneous
  by motions fixing all rows below $m$, with $J_m$
  retained as a fixed term filter.

For this hypothesis it is enough that every pair
of ground conditions whose restrictions to the
specified common prefix are in the prefix generic
can be moved compatible below some condition in
that generic, allowing any prior strengthening
of the common prefix. The quotient by that prefix
can be used literally. The order $J_m$ in $M_m$
is independent of the remaining closed factor and
of $S_m$, and all further factors are taken by
the ordinary iteration-name factorization. Motions
fixing rows below $m$ act as the identity on the
terms of $J_m$ since that order uses only the
older parameters.

Under this hypothesis **none** of the three kinds
of labels used at $J_\delta$ can be the value of
a name invariant under all motions fixing an
earlier prefix.

* A fresh real would be a subset of $\omega$ in
  $W_m[G_{J_m}]$, by the usual decision of each
  bit by weak homogeneity. This extension adds
  no reals over $W_m$.
* A delayed tuple of length $\epsilon<\delta$ would
  be a countable sequence of objects of $W_n$ in
  $W_n[G_{J_n}]$, where $n\ge\max(m,\epsilon)$
  and $n<\delta$. Work in that quotient, deciding
  first whether the value is such a tuple, then
  its value at each position by testing each
  possible old value. All possible entries belong
  to a fixed set of $W_n$. The same argument
  applies to names that are only incidentally
  such tuples. This gives a countable sequence
  in $W_n$, a contradiction.
* For an eligible tuple at $\delta$, an invariant
  name yields in $W_\delta$ an invariant name
  for each of its components. Just evaluate at
  the component index, using a default empty set
  off the correct domain and intersecting with
  $R_k$. The restricted costs are then at most
  $m$, contradicting cofinality.

In every case the actual labels can be given
readings by bounded observations. For reals these
are bits. For either sort of tuple they are the
ordinal indices of representative names at cuts
strictly below $\delta$. As in Section 5 each
of the observations uses countable predense
lists of main conditions with installed even
instructions, supplying auxiliary finite records.
Upon two actual observations indicating distinct
old values, the inequality of those values can
be confirmed strictly below $\delta$. Once the
finite odd and auxiliary records of the selected
observations and the relevant earlier prefixes
are retained, further changes of the motion past
that bound do not change the observations in
common extensions of the two parent conditions.
Indeed all the corresponding even instructions
are still carried on their own side. Apply this
also to presence or absence of the argument on
its countable domain list. This last argument
requires the actual moving condition to be
retained through every extension, or replaced
by a stronger one under the revised motion.

Thus the same limit argument for separating
noninvariant labels, if proved, can be applied
to all three sorts. In particular no independent
assumption of disjoint supports at limits is needed
in that approach.

## 7. Freezing the auxiliary prefix

Here is a local predensity fact used when turning
discrepancy witnesses into countably many choices.
Fix a main prefix $Q$ and an auxiliary prefix $S$
forced ccc there, with $S$ given by the ordinary
finite syntactic records. One may take
$Q=P_\beta*(C_\beta\times J_\beta)$ and
$S=S_\beta$ or $S_{\beta+1}$, since neither uses
the fresh Cohen product of row $\beta$. Suppose
$r$ is a normalized joint condition in $Q$, and
$D$ is a dense set below $(r,1)$ in $Q*S$ of
possible prefix records $(u,t)$ together with
certified longer witnesses. All data, including
certificates, may be indexed by a ground set.

**Lemma 2.** After purely strengthening $r$ the
projections of a countable ground list of these
witnesses are predense below the strengthened
condition. One may in addition install the
usual main instructions for the witness prefixes.

**Proof.** In the $Q$-extension containing $r$,
the conditions $t$ occurring in $D$ with
$u\in G_Q$ form a dense subset of $S$. Indeed
for a name for a particular legal $t'$ the
density of $D$ supplies a pair with second
member below $t'$, below a dense set of main
strengthenings. Take a maximal antichain of
these $t$'s and one corresponding pair and
certificate for each. By ccc the list is
countable. Use dummy entries if needed. Name
the list in $Q$. Pure-read its ordinal indices,
with the main decisions strengthened so that
when a nonempty pair is selected its first
coordinate belongs to the main generic.
The countable list of all possibilities works,
by the chosen antichain. $\square$

If obtaining a new certificate requires using
earlier commitments on the tail, one can first
work over the actual $Q$-generic with the joint
prefix fixed. At each stage choose a new $t$
incompatible with all earlier certified records,
refine it to a certified $t'$, and retain the
commitment for later stages. Provided commitments
have lower bounds at countable limits in this
model and each new choice remains possible, the
process terminates countably by ccc of $S$.
The resulting list of ground alternatives is
again handled by main reading in $Q$. This
argument needs ccc precisely in the **actual**
$Q$-extension. Replacing the entire earlier
mixed forcing by the product of its closed
term forcings with Cohen conditions could
change that extension and would require a
separate preservation proof.

A useful implementation of the local choice
is to use one fresh copy's Cohen real at
$\beta$, outside the countably many odd
positions of the candidate certificates,
to select a natural number. Use any countable
clopen antichain of finite stems with dense
union. The choice controls only motions of
later rows. Over a protected prefix including
$Q$ and $S$, the real is independent and any
specified alternative remains possible.
Syntactic legality of a longer specialization
record is ensured by its main witness. The
union with an earlier record which strengthens
its prefix is legal by induction over the
finitely many new positions: the preceding
record strengthens the corresponding witness
prefix at each position. This observation
applies when the new Cohen bits at that row
are otherwise free. A full limit argument
must arrange this freedom by advancing past
all fixed finite records of a potential
common extension before asking for the next
choice.

## 8. Exact remaining dependency

Sections 1–4 give the static statement and its
verification in the proposed model conditional
on the no-nice argument. At successors, disjoint
copies with a single possible principal exception
are sufficient. At countable limits the additional
proof needed is a simultaneous compatibility
construction for the noninvariant labels of
Section 6, taking account of all later closed
conditions already prescribed on the two sides.
It must yield both weak homogeneity of the next
prefix and the version with one fixed earlier
Cohen copy and a cofinite complement mask,
as used to rule out a nice set. Section 7 addresses
the auxiliary prefix alone. It does not assume
the conclusion of the simultaneous construction.
