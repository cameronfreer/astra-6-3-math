# The lower bound for higher finite types

This note treats finite $d\ge2$. Use
$D_k=V_{\omega+k}$, so $D_0$ is canonically equipotent with
the natural numbers, $D_1$ with the reals, and
$D_{k+1}=\mathcal P(D_k)$. Write $\mathsf U_n$ for the
existence of a nonprincipal ultrafilter on $D_n$.
Quantifier complexity $\Pi^{d+1}_2$ means a universal block
of predicates on $D_d$, an existential block of predicates
on $D_d$, and a matrix quantified only through type $d$.
The dual convention gives $\Sigma^{d+1}_2$.

**Theorem.** For every fixed finite $d\ge2$ there is a
$\Sigma^{d+1}_2$ sentence $\Psi_d$ such that
$$
  \mathrm{ZF}\vdash\Psi_d\ \longrightarrow\ \neg\mathsf U_{d+2},
  \qquad
  \mathrm{Con}(\mathrm{ZF})\ \Longrightarrow\
  \mathrm{Con}(\mathrm{ZF}+\mathrm{DC}+\Psi_d).
$$
Thus, relative to consistency, the least $n$ such that
adjoining $\mathsf U_n$ is $\Pi^{d+1}_2$-conservative is
$d+3$, over either $\mathrm{ZF}$ or $\mathrm{ZF}+\mathrm{DC}$.
The upper bounds used here are proved respectively in
[the finite construction](u4-structural-dec14.md), §6, and
[the dependent-choice construction](u4-dc-fixed-dec14.md), §7.

The separation uses the ordinal enumeration idea of the
[first-type transfer](dc-u3-lower-dec14.md). At higher types
the ground can be built with independent products. In
particular there is no iteration of real coding forcings
in the proof below.

## 1. The sentence

Write $Y=D_{d-1}$ and $U=D_d=\mathcal P(Y)$. The sorts admit
fixed uniform injections of finite tuples into a single
element of the same sort, with definable decoding. At type
zero use finite-set codes, and at a successor encode
a finite sequence of subsets using disjoint integer tags
on the preceding sort and a length marker. We use these
codings also for relations of fixed finite arity.

A positive ordinal is called small here if it is the order
type of a wellordering of a subset of a specified wellordered
set $\Lambda\subseteq Y$. In the sentence require this set
to be uncountable and its ordering to have initial ordinal
type $\lambda$. Thus the small ordinals, together with zero,
are exactly the ordinals below $\kappa=\lambda^+$. The
notation for these ordinals in the following requirements is
interpreted by codes. An index below $\lambda$ is represented
by its position in $\Lambda$. A code for an ordinal below
$\kappa$ is a wellordering of a subset of $\Lambda$,
including the empty domain for zero. The codes are elements
of $U$. A function witnessing isomorphism of codes is a
relation on $\Lambda$ and so is itself coded in $U$.
Wellfoundedness can be tested on all subsets of the domain
in $U$, without any inference from absence of descending
integer sequences. Initiality of $\lambda$ can be tested by
excluding a bijection with any proper initial segment.

The existential block supplies $\Lambda$, its ordering, a
family $(U_i:i<\lambda)$ of subsets of $U$, and a relation
defining sets $F(y,i,j,\zeta)\subseteq U$ for $y\in U$,
$i,j<\lambda$ and $\zeta<\kappa$. Require invariance of $F$
under isomorphic ordinal codes. All these are predicates on
finite powers of $U$, with lower objects included by tags.
Require the following.

1. $\omega_1^L=\omega_1$, and there is no nice choice set.
   The latter means no predicate on reals invariant under
   finite changes which contains precisely one of each pair
   of bitwise complements.
2. The $U_i$ cover $U$, and each is the range of a sequence
   of length $\lambda$ or is empty.
3. For every $B\subseteq U$ there is $y\in U$ such that
   for every $i<\lambda$ there are $j<\lambda,\zeta<\kappa$
   with
   $$
                  B\cap U_i=F(y,i,j,\zeta).
                 \tag{1}
   $$

These are $\Sigma^{d+1}_2$ requirements. For clause 1 use
the real-code test from [the lower-rank note](dc-u2-lower-dec14.md),
§1, that every real wellordering code is isomorphic to a
constructible one. Membership of a real in $L$ is tested
using real codes of countable wellfounded constructible
levels. The assertion about nice sets is already quantified
through type $2$. In clause 2 an enumeration of a family
of subsets of $Y$ is one subset of $\Lambda\times Y$, hence
has a code in $U$. In clause 3 only $B$ uses the outer
universal block. The existential choices on the right are
all coded through type $d$. This specifies $\Psi_d$.

## 2. The transfer in arbitrary models of ZF

The first requirement excludes a free ultrafilter on
$\omega$, since such an ultrafilter itself would be a nice
choice set. Every ultrafilter is therefore countably
complete. Otherwise on a positive set the least failed
member of a sequence of measure-one sets pushes it to a
free ultrafilter on $\omega$.

It follows using $\omega_1^L=\omega_1$ that every ultrafilter
on an ordinal is principal. We recall the argument to specify
the use of choice. Given a free ultrafilter on an ordinal
$\delta$, restrict to the constructible subsets of $\delta$
and code this trace by a set of ordinals $S$ using the
constructible order. In $L[S]$ the trace is an ultrafilter on
that algebra and every countable sequence of trace members
has nonempty intersection by ambient countable completeness.
The ultrapower of $L$ by this trace using constructible
functions is elementary by constructible witness selection.
It is set-like, since representatives of predecessors of
$[f]$ may be taken with values in
$\bigcup\operatorname{ran}(f)\cup\{\varnothing\}$, changing
the function outside the set witnessing membership. A
descending sequence would give, by choice in $L[S]$ and
countable completeness, a descending sequence at one
coordinate. Its transitive collapse is $L$, since it
satisfies constructibility and has unbounded ordinals. The
induced embedding is nontrivial because the identity class
is an ordinal unequal to any constant class. By Kunen
$0^\#$ exists in $L[S]$, contradicting
$\omega_1^{L[S]}=\omega_1^L$. For the standard results on
$0^\#$ and the covering theorem used below, see Jech,
[*Set Theory*, Chapter 18](https://fa.ewi.tudelft.nl/~hart/onderwijs/set_theory/Jech/18-large_cardinals_and_L.pdf),
Corollary 18.3 and Theorems 18.20 and 18.30.

We show that the functions from $\lambda$ to $\kappa$
form a wellordered union of wellorderable sets, meaning that
the indexing set is wellordered and each piece has some
wellordering. A simultaneous choice of those wellorderings
is not needed. For $f:\lambda\to\kappa$ use the choice model
$L[f]$ with $f$ coded by ordinals. The cardinal $\lambda$
remains an uncountable cardinal there, and $0^\#$ is absent
by the same $\omega_1$ calculation. Apply Jensen covering to
$\lambda\cup\operatorname{ran}(f)$, of size $\lambda$ in
$L[f]$. Intersecting the cover with $\kappa$ gives a
constructible $C\subseteq\kappa$ containing the range and
of size at most $\lambda$ in $L[f]$. In particular its
order type is below $\kappa$ in the ambient universe.

For fixed $C$ a single subset of $\lambda$ can record a
wellordering of a subset of $\lambda$ of type
$\operatorname{ot}(C)$ and a sequence of $\lambda$ many
positions in that ordering. Decode by the unique order
isomorphism onto $C$ to obtain a function $f$ with range
there. Any such $f$ has a code. Moreover $\mathcal P(\lambda)$
injects into $U$ using $\Lambda\subseteq Y$. It is therefore
covered by $\lambda$ many wellorderable pieces by clause 2.
Use as function pieces the images of the valid codes in
each such piece for each $C$ in the constructible order of
$\mathcal P(\kappa)^L$. All these images are individually
wellorderable. This proves the claim.

For each $B$ choose a possible $y$ in (1) just for this
argument. Take for each $i$ the least code of a pair
$(j,\zeta)$ witnessing (1), using a fixed injection
$\lambda\times\kappa\hookrightarrow\kappa$. The resulting
function from $\lambda$ to $\kappa$, together with $y$,
determines $B$ since the $U_i$ cover $U$. Use all products
of a piece of $U$ with one of the function pieces, and take
the images of the valid pairs by this decoding. We have
proved that $\mathcal P(U)$ too is a wellordered union of
wellorderable sets. This avoids choosing a real or an element
of $U$ simultaneously for each $B$. In particular we have
not bounded the order types of wellordered subsets of $U$
by $\lambda$. Such a bound would require care if $\kappa$
is singular.

Finally consider an ultrafilter on $\mathcal P(\mathcal P(U))$.
Define $Z\subseteq\mathcal P(U)$ by the coordinates having
measure-one membership tests. If $\{Z\}$ is not large, on
its complement take the first piece of $\mathcal P(U)$
meeting the symmetric difference with $Z$. Pushing forward
to the ordinal index shows that a single piece works almost
everywhere. Inside it choose one wellordering and push
forward by the least differing coordinate. Again the result
must be principal, contrary to the definition of $Z$.
This proves $\neg\mathsf U_{d+2}$ in $\mathrm{ZF}+\Psi_d$.

## 3. Two independent forcings

For consistency start in $L$ and set
$$
          \nu=\omega_1^L,\qquad
          \lambda=\aleph_{d-1}^L .
$$
Here $\lambda\ge\nu$ is regular uncountable. Use the Cohen
order $P=\operatorname{Fn}_{<\omega}(\nu\times\omega,2)$
and an independent product $Q$ of length $\lambda$ with
supports of size less than $\lambda$. Define its initial
products $Q_i$ recursively in $L$. At $i<\lambda$, choose
$$
       \delta_i=\bigl(2^{\max(\lambda,|Q_i|)}\bigr)^L,
       \qquad
       S_i=\operatorname{Fn}_{<\lambda}(\lambda,\delta_i)^L.
$$
Use $S_i$ as the $i$th factor. All partial-function orders
are ordered by extension. Take a product generic $(G,H)$
for $P\times Q$ and write $H_i$ for the high generic through
the factors strictly below $i$. Let $T=L[H,G]$ be the full
choice universe. Subscripts on $H$ here refer to product
restrictions.

The high order is $<\lambda$-closed in $L$ by unions.
It preserves all cardinal computations through $\lambda$
and adds no shorter ordinal sequences. The Cohen order
is unchanged and is ccc by the finite $\Delta$-system
argument, so these cardinal agreements hold also in $T$.
Every real of $T$ has a countable nice $P$-name in $L[H]$,
which is in $L$ by closure. In particular the real sort
of $T$ is the real sort of $L[G]$.

For each $i<\lambda$ the family
$\mathcal P(\lambda)^{L[H_i]}$ has an enumeration of length
$\lambda$ in $L[H_{i+1}]$. Indeed names for those subsets
can be presented as subsets of $\lambda\times Q_i$ in $L$
by recording the conditions forcing membership at each
coordinate. There are at most $\delta_i$ such names in $L$.
The factor $S_i$ gives a surjection from $\lambda$ onto
$\delta_i$ by the dense sets for each required value. The
same enumeration bound holds for all subsets, taken in
$L[H_i]$, of any fixed constructible set of size at most
$\lambda$ in $L$.

We use homogeneity only for the actual ground products.
After fixing $H_i$, the suffix of $Q$ is the ground
product on the remaining coordinates. Given two conditions,
at each coordinate move the first partial function's
domain off the second by a permutation of $\lambda$ in
$L$. All these permutations can be selected in $L$ using
the two actual ground conditions. They give a product
automorphism fixing the initial segment, carrying the first
condition to one compatible with the second. Its restriction
to each initial product is again an automorphism in $L$.
In particular it preserves each model $L[H_j]$ as a class,
since the transformed initial generic and the original
one recover each other by ground automorphisms. This is
a statement about the whole chain of models, despite not
fixing their indexed generics pointwise.

## 4. Sets of names and the inner model

Let $\Gamma$ be the group in $L$ of binary translations by
arbitrary constructible subsets of $\nu\times\omega$ on
the Cohen order. Let $\Gamma_\alpha$ consist of those
translations zero below column $\alpha$, for $\alpha<\nu$.
Use the usual recursive action on names. We describe small
collections of names explicitly, to avoid any reliance on
a general iteration theorem for symmetric extensions.

* Let $\mathcal N_0$ consist of check names for $V_\omega$.
* Let $\mathcal N_1$ consist of all constructible nice
  $P$-names for subsets of $V_\omega$, with a countable
  antichain for the positive decision at each coordinate.
  Each such name is fixed by some $\Gamma_\alpha$ because
  it uses only countably many columns. By CH in $L$,
  $|\mathcal N_1|^L\le\nu$.
* For $1\le j<d-1$ put
  $$
    \mathcal N_{j+1}=
    \{\sigma\subseteq\mathcal N_j\times P:\sigma\in L,\
        \exists\alpha<\nu\ \forall\pi\in\Gamma_\alpha\
                                      \pi\sigma=\sigma\}.
  $$
  The displayed subsets are used as ordinary forcing names.

These collections are closed under $\Gamma$, since the
group is abelian. By GCH in $L$ and induction,
$|\mathcal N_j|^L\le\aleph_j^L$ for $j\le d-1$.
Each contains check names for $D_j^L$. Let
$$
            Y_j=\{\sigma[G]:\sigma\in\mathcal N_j\},
            \qquad \mathcal N=\mathcal N_{d-1},\quad
            Y=Y_{d-1}.
$$
At this point $Y$ is specified by the displayed names.
We will prove below that it is exactly $D_{d-1}$ in
the intended inner model. We do not assume it is all
of $D_{d-1}$ in the full choice extension.

For each $i<\lambda$ and $\alpha<\nu$ form in $L[H_i]$
the set
$$
 \mathcal A_{i,\alpha}=
   \{\tau\subseteq\mathcal N\times P:
                  \forall\pi\in\Gamma_\alpha\ \pi\tau=\tau\}.
$$
The group in this definition is always the fixed ground
group, even when the intermediate model has other flips.
Set
$$
 \begin{split}
    U_{i,\alpha}&=\{\tau[G]:\tau\in\mathcal A_{i,\alpha}\},\\
    Z&=(U_{i,\alpha}:i<\lambda,\ \alpha<\nu),\\
    M&=L((Y_j:j\le d-1),Z)^T .
 \end{split}
                 \tag{2}
$$
The families $U_{i,\alpha}$ increase in both indices and
consist of subsets of $Y$. Their definitions retain the
whole collections, not any enumeration by names.

We record the invariance facts needed to compute the types
of $M$. First, in $L[H]$ use the canonical $P$-names for
the sets in (2), obtained by collecting each displayed
family of names with the top condition. Every $\Gamma$
translation preserves the aggregate names since it permutes
each named family of component names. Second, in the
high product forcing these canonical $P$-names are fixed
up to forced equality by the high automorphisms of §3.
Indeed each $\mathcal A_{i,\alpha}$ is defined from fixed
objects by taking all the indicated subsets in the model
$L[H_i]$. The automorphisms preserve this model as a class
and consequently preserve the collection. This holds
simultaneously at all $i,\alpha$.

Every individual parameter used to define an object of $M$
over a set level of (2) is reducible to these aggregate
parameters, ordinals and finitely many individual component
values. Precisely, an element of a transitive closure of
the displayed lists is an indexed set or a constituent of
one, allowing the finite pairing data used in the lists.
The components of a subset of $Y$ are elements of $Y$,
and the lower levels use the $\mathcal N_j$. Indexed sets
are specified from the whole lists and their ordinal
indices. Thus the finitely many remaining component
parameters have $P$-names in some common $L[H_i]$,
each fixed by $\Gamma_\alpha$ for one common $\alpha<\nu$.
In the high forcing use names for those $P$-names from that
initial product. This last choice is possible because the
individual names, as elements of $L[H_i]$, are values
of $Q_i$-names. There is no choice here of uniformly
supported representatives for all the members of $Z$.

## 5. Computing the power sets

First $Y_0=V_\omega$ and $Y_1$ consists of all subsets of
$V_\omega$ in $T$ by the nice-name and closure calculations.
All these sets and their members belong to $M$. For each
$1\le j<d-1$ we claim
$$
                        \mathcal P(Y_j)^M=Y_{j+1}.
                 \tag{3}
$$
The right side consists of subsets of $Y_j$ and is in $M$.
For the other direction, take $b\subseteq Y_j$ in $M$ and
a set-level description as at the end of §4. In $L[H]$
form the following name:
$$
   \tau_b=\{(\sigma,p)\in\mathcal N_j\times P:
       p\Vdash_P\text{ the description has a unique output
       contained in }Y_j\text{ and this output contains }\sigma\}.
                 \tag{4}
$$
All the specified parameters and $Y_j$ in the forcing
statement are read by their $P$-names. The assertion about
the output is first order using the given relative level
and its satisfaction relation. It need only hold in the
actual generic. The truth lemma gives $\tau_b[G]=b$.
The name is literally fixed by $\Gamma_\alpha$ for the
common support just found, by invariance of the forcing
relation. Since $|\mathcal N_j\times P|^L<\lambda$, high
closure puts this name in $L$. Thus it belongs to
$\mathcal N_{j+1}$, proving (3). Induction gives
$Y=D_{d-1}^M$ also when $d=2$, in which case (3) has
no instances.

Next we claim
$$
              U:=\mathcal P(Y)^M
                     =\bigcup_{i<\lambda,\ \alpha<\nu}
                                             U_{i,\alpha}.
                 \tag{5}
$$
One inclusion follows from the definition of $M$. For
$b\subseteq Y$ in $M$ use (4) with $\mathcal N$ in place
of $\mathcal N_j$ and $Y$ in place of $Y_j$. Again this is
a subset of $\mathcal N\times P$ in $L[H]$ literally fixed
by some $\Gamma_\alpha$. The size of this domain can now
be $\lambda$. Instead of closure, fix $i$ as in §4 for
its finite parameter names. In the suffix forcing over
$L[H_i]$ the definition of the name in (4) is invariant
under all the coordinate permutations used in §3. The
aggregate $P$-names are preserved by the second invariance
fact of §4, the individual $P$-names are now ground objects,
and each tested pair is constructible. Thus opposite
suffix decisions on membership of any one pair would be
made compatible by such an automorphism. The top condition
decides every pair, so the set (4) belongs to $L[H_i]$ by
the forcing relation there. It belongs to
$\mathcal A_{i,\alpha}$, proving (5).

Each individual family $U_{i,\alpha}$ has an enumeration
of length $\lambda$ **in $M$**. To see this, by §3 choose
in $L[H_{i+1}]$ an enumeration $(\tau_\xi:\xi<\lambda)$
of $\mathcal A_{i,\alpha}$, allowing repetitions. The latter
is nonempty and consists of subsets of the fixed constructible
set $\mathcal N\times P$ of size at most $\lambda$ in $L$.
Fix a constructible injection $j_*:\lambda\to D_{d-1}^L$,
using GCH in $L$. Its range lies in $Y$ by the check names.
Take the fixed pairing injection $\langle\ ,\ \rangle_Y$
of $Y^2$ into $Y$ supplied by the type coding of §1.
It is computed from the lower sorts and the recursive
tagging rules. These lower sorts are available already
in $L[G]$ as the sets $Y_j$. The same pairing works there
on these arguments by absoluteness of the explicit coding.

In $L[H_{i+1},G]$ the diagram
$$
       e=\{\langle j_*(\xi),y\rangle_Y:
                       \xi<\lambda,\ y\in\tau_\xi[G]\}
$$
has a $\Gamma_\alpha$-fixed $P$-name among the subsets of
$\mathcal N\times P$ in $L[H_{i+1}]$. Indeed repeat the
membership construction (4) with the displayed formula
for $e$, using that the list of names has each entry fixed
by $\Gamma_\alpha$ and the pairing is uniform. The whole
list of names is a ground list for this Cohen forcing,
so the resulting sequence name is fixed as well. It
follows that $e\in U_{i+1,\alpha}\subseteq M$. Reading
the rows of $e$ in $M$ recovers exactly the enumerated
subsets of $Y$ and hence a surjection onto $U_{i,\alpha}$.
Only one such diagram at a time has been put into $M$.

## 6. Dependent choice and the nice set obstruction

In $T$ every countable sequence of ordinals belongs to $M$.
In fact over $L[H]$ countable maximal antichains in the
Cohen order provide a countable cover of the values of the
sequence. A listing of that cover by ordinals belongs to
$L$ by high closure. The remaining sequence of integer
indices is coded by a real in $M$. This proves the claim.

By (5), every sequence in $T$ of countably many elements of
$U$ lies in one $U_{i,\alpha}$ pointwise. Indeed in the
choice model take indices for its entries and bound both
lists of indices using regularity of $\lambda,\nu$.
Monotonicity then gives the assertion. Choose a single
enumeration of $U_{i,\alpha}$ in $M$ as just proved. The
sequence of least indices in this enumeration belongs to
$M$ by the ordinal-sequence claim. Therefore the original
sequence itself belongs to $M$.

Every sequence in $T$ of countably many objects of $M$
can be recovered in $M$ in the same way. Choose the
finite relative definitions of §4 in $T$. The individual
parameters are ordinals, elements of $U$, constituents of
the fixed tuples and the aggregates. In fact every $Y_j$
is in $U$, and every member of each $U_{i,\alpha}$ is
in $U$. The syntax, ordinal indices and individual
parameters can consequently be gathered into countably
many ordinals and elements of $U$, with the coding of
the finite lists. Both sequences belong to $M$ by the
preceding paragraphs. The satisfaction computations in
the relative levels then recover the original sequence.
It follows that $M^\omega\subseteq M$ in $T$, so $M$
satisfies dependent choice. We also have
$\omega_1^M=\omega_1^L$ by the bounding models.

If a nice choice set belonged to $M$, use a description as
in §4 supported below some $\alpha<\nu$ in the Cohen forcing
over $L[H]$. Fix $i\ge\alpha$. Take a condition forcing that
the description defines a unique nice set and deciding
membership of the $i$th Cohen real in it. The constructible
translation of column $i$ on a tail beyond that condition's
finitely assigned positions lies in $\Gamma_\alpha$. It
fixes the condition and the parameters of the description,
and sends that real to its bitwise complement modulo a
finite change. The forced answer contradicts niceness.
Hence clause 1 of §1 holds in $M$.

## 7. The ordinal tables in the witnessing model

Work in $M$. Use $\Lambda=j_*[\lambda]\subseteq Y$ with
order transported from $\lambda$ and a fixed constructible
enumeration of $\lambda\times\nu$ to relabel (5) as a cover
$(U_i:i<\lambda)$. Clause 2 holds by §5. Code this cover
and the constructible indexing by a single predicate $A_0$
on $U$, using the finite tags of §1. Then
$$
                              M=L(U,A_0).
$$
Indeed the cover and the fixed constructible relabeling
recover $Z$, and all $Y_j$ belong individually to $U$.
The reverse inclusion follows from $U,A_0\in M$. In
particular every $B\subseteq U$ in $M$ is definable there
from $U,A_0$, ordinal data and a single $y\in U$. The
assertion follows by finite relative definitions, transitivity
of $U$, and the finite tuple coding.

For each $i<\lambda$ there is a uniform definable surjection
$$
                          D_i:U\to\mathcal P(U_i).
$$
Use a code in $U$ for a pair consisting of an enumeration
of $U_i$ of length $\lambda$ and a set of positions in
$\Lambda$. Decode the corresponding subfamily by taking
the image at those positions. Use the empty set as default.
Every required subfamily occurs, by a single enumeration
from clause 2 and its corresponding subset of positions.
This uses no simultaneous choice of enumerations.

Consequently
$$
               X_{i,j}=D_i[U_j]\qquad(j<\lambda)
$$
cover $\mathcal P(U_i)$ by individually wellorderable sets
of size at most $\lambda$, uniformly definable from the
fixed parameters and ordinal indices. For each $y\in U$
order the members of
$$
                    X_{i,j}\cap\mathrm{OD}_{U,A_0,y}
$$
by their least ordinal definition codes, using the usual
set-like order of such codes. The order type is below
$\kappa=\lambda^+$ since each individual piece has size
at most $\lambda$. Use $F(y,i,j,\zeta)$ for the member
at position $\zeta$ in this order with the empty set as
default. These tables constitute one relation in $M$.
One can take as definition codes the data for definitions
over set levels with unique outputs. The codes are then
tested by ordinary satisfaction for set structures and
the least-code map is definable. The table depends only
on the order type of each ordinal code. Crucially the
ordinal enumeration is **separate for each $j$**. We have
not assumed that combining $\lambda$ such enumerations
gives an order of type below the possibly singular
$\lambda^+$.

Now let $B\subseteq U$ in $M$ and choose a parameter $y$
as above. Each $B\cap U_i$ is definable from exactly
$U,A_0,y$ and ordinals. It lies in some $X_{i,j}$ and
hence occurs in the corresponding table. This is (1).
The tables and the cover are fixed before quantifying
over $B$, and $M$ itself was formed before defining
these tables. There is no assumption that adjoining
a new predicate preserves a prior universal assertion.

We have proved $M\models\mathrm{ZF}+\mathrm{DC}+\Psi_d$.
The argument is a set-forcing and inner-model construction
over the constructible universe. All calculations use the
forcing theorem and relative definitions and can be applied
to finite derivations. No transitive-model assumption is
needed. Together with §2 and the two upper bounds, this
proves the theorem.
