# The ordinary type-two ultrafilter threshold at full real history length

This note concerns type $d=2$. Put $R=2^\omega$, $U=\mathcal P(R)$,
$D_k=V_{\omega+k}$, and let $\mathsf U_k$ assert that $D_k$
carries a nonprincipal ultrafilter. We identify $D_1,D_2$ with
$R,U$ by the fixed coding of hereditarily finite sets. Write
$h(X)$ for the Hartogs number and $\ell(X)$ for the least positive
ordinal not surjected by $X$. Histories in $\mathrm{DC}_{<\ell(R)}$
may have any length below $\ell(R)$.

**Theorem.** Relative to $\mathrm{Con}(\mathrm{ZF})$, the least
$n$ for which adjoining $\mathsf U_n$ to
$\mathrm{ZF}+\mathrm{DC}_{<\ell(R)}$ is $\Pi^3_2$-conservative
is $5$.

The upper bound is [the fixed-type theorem](u4-dc-fixed-dec14.md),
§7. For the lower bound we give a $\Sigma^3_2$ sentence consistent
with the indicated base that excludes $\mathsf U_4$. The witnessing
model has $h(R)=\ell(R)=\omega_2$ and has no free ultrafilter on
any surjective image of $R$.

We call an ordinal-indexed cover by sets each empty or a surjective
image of $R$ a cover by real images. No simultaneous enumeration
of the individual pieces is assumed. Requiring instead a cover
of $R$ by wellorderable pieces would be too strong. Indeed, under
$\mathrm{DC}_{<\ell(R)}$ the order type of the indices actually
used by taking the first piece of each real is below $\ell(R)$,
so one could choose wellorderings of those pieces simultaneously.

## 1. The transfer

Put $\mu=\omega_1$, $\lambda=\mu^+$ and $\kappa=\lambda^+$.
We use five hypotheses.

1. $\omega_1^L=\omega_1$.
2. No quotient $R/E$ by an equivalence relation on $R$ has a
   free ultrafilter.
3. $U=\bigcup_{i<\lambda}U_i$. Each $U_i$ has a cover by
   $\lambda$ real images. More precisely a fixed relation gives
   sets $W(z,\xi)\subseteq U$, $z\in U$, $\xi<\lambda$.
   For every $i$ some $z$ satisfies
   $U_i=\bigcup_{\xi<\lambda}W(z,\xi)$ and each $W(z,\xi)$ is
   empty or an image of $R$.
4. There is a specified surjection $D:U\to\mathcal P(\lambda)$.
5. A table $F(y,i,\zeta)\subseteq U$ for $y\in U$, $i<\lambda$,
   $\zeta<\kappa$ satisfies
   $$
        \forall B\subseteq U\ \exists y\in U\ \forall i<\lambda\
        \exists\zeta<\kappa\qquad B\cap U_i=F(y,i,\zeta).
                  \tag{1}
   $$

**Important convention on (3).** The witnesses $z$ can equivalently
be given by a family of nonempty sets of possible witnesses, as
long as every admissible list is tested for correctness. An
indexing of $U$ by real images for all $i,\xi$ simultaneously
is not needed in the argument. We verify the relevant two-step
use below.

### Syntax

These assertions can be written as one sentence $\exists A\subseteq
U\ \forall B\subseteq U\ \varphi(A,B)$, where $\varphi$ quantifies
only through type two. Finite tuples of reals or of elements of
$U$ are combined by tags, as in [the common criterion](finite-thresholds/real-case.tex).
The first requirement is expressed by isomorphism of each real
wellorder code to a constructible one. A fixed presentation of
$\mu$ is given by the first constructible codes of countable
ordinals. Denote their set by $\Lambda\subseteq R$. A wellorder
on a subset of $\Lambda$ codes an ordinal below $\lambda$ and
can be given by an element of $U$. Isomorphism, wellfoundedness
and all finitary relations on $\Lambda$ are tested through type two.
Each surjection from $R$ to a subset of $U$ is itself coded by
a membership diagram on $R^2$, hence through type two.

For (2) code $E$ by one member of $U$. A free ultrafilter on
$R/E$ is exactly an ultrafilter on the Boolean algebra of
$E$-saturated subsets of $R$ containing no individual equivalence
class. Such an ultrafilter is a predicate on $U$. All its tests,
including the Boolean operations and the singleton tests on the
quotient, use only quantifiers through type two.

The map in (4) is coded by a membership relation with ordinal
arguments presented as above. Surjectivity is tested universally
against predicates on the valid ordinal codes invariant under
isomorphism. Include also a map from $U$ onto pairs consisting
of a subset of $\lambda$ and a binary relation on $\lambda$.
It exists given (4) by constructible pairing and has the same
universal test. This provides codes through type two for ordinals
below $\kappa$, by wellorders on parts of $\lambda$. Isomorphisms
and arbitrary subsets used in the wellfoundedness tests are
available by the same decoder. Require invariance of all tables
under isomorphic presentations. Thus (3) requires no further
type-three quantification, and in (5) only the variable $B$
requires the outer universal quantifier.

### Consequence

Assume these requirements. Clause (2) implies that no real image
has a free ultrafilter, by taking the kernel equivalence relation
of a surjection. In particular every ultrafilter is countably
complete. Otherwise on a positive set of failures the first failed
measure-one requirement would give a free pushforward to $\omega$.
By clause 1 and the ordinal argument of the common criterion, every
ultrafilter on any ordinal is principal. Explicitly, restricting a
countably complete free ultrafilter to the constructible subsets
of its carrier and coding the trace by a set of ordinals $S$ gives
in $L[S]$ a nontrivial wellfounded ultrapower embedding $L\to L$.
This implies $0^\#$, contrary to $\omega_1^{L[S]}=\omega_1^L$.
The set-likeness and countable intersection details are in
the ordinal lemma of the common criterion. For the facts about
$0^\#$ and covering used here and below, see Jech,
[*Set Theory*, third millennium edition](https://doi.org/10.1007/3-540-44761-X),
Corollary 18.3 and Theorems 18.20 and 18.30.

Any ultrafilter on $U$ first concentrates on one $U_i$ by
pushing to the first index, then on one $W(z,\xi)$ by fixing a
single witness $z$ at that $i$. Thus it is principal. The
same holds for ultrafilters on $\mathcal P(\lambda)$ by the
real-image argument applied to the pieces $D[W(z,\xi)]$.
No lifting of ultrafilters along arbitrary surjections is used.

For $f:\lambda\to\kappa$, Jensen covering in $L[f]$ as in the
common criterion gives a constructible $C\subseteq\kappa$ of
order type below $\kappa$ containing its range. For each such
$C$, functions into $C$ are decoded from subsets of $\lambda$
by coding one presentation of $C$ on part of $\lambda$ and all
the indices of the function. The resulting partial surjections
will be denoted by $e_C$. The possible $C$ are wellordered by
the order of $L$.

For each $B\subseteq U$ take a witness $y$ of (1) and for each
$i$ its least possible $\zeta$. Thus $B$ is recovered by union
of the indicated table entries from $y$ and some
$f\in\kappa^\lambda$. It follows that it is the output of
a partial map $p_C:U\times U\to\mathcal P(U)$ applied to
$(y,u)$ with $e_C(D(u))=f$. The map for each $C$ simply takes
the union. The images cover $\mathcal P(U)$.

Suppose an ultrafilter on $\mathcal P(\mathcal P(U))$ is free.
Let $B_*$ consist of the $b\subseteq U$ with measure-one
membership test. Almost every input $Z$ differs from $B_*$.
Push forward by the first $C$ for which $Z\triangle B_*$ meets
the image of $p_C$. This concentrates on one $C$. Next push
forward by the first pair $(i,j)$ for which the difference meets
$p_C[U_i\times U_j]$. Fix this pair on a measure-one set.
Choose witnesses $z_i,z_j$ to clause (3) for just these
two indices. A further pushforward gives a fixed pair of
indices $(\xi,\eta)$ for which
$$
       S=p_C[W(z_i,\xi)\times W(z_j,\eta)]
$$
meets the difference almost everywhere. Defaults off the
relevant large sets are harmless in these arguments.
This nonempty $S$ is a surjective image of $R$, by coding
pairs of reals and using a fixed output as default for invalid
arguments. Fix such a surjection $e:R\to S$. The preimage
$e^{-1}[Z\triangle B_*]$ is a member of $U$ and is nonempty
almost everywhere. Its pushforward is principal, so almost
everywhere the preimage is one fixed nonempty set. Any one
point of that set gives a fixed point of $S$ belonging almost
everywhere to the difference, a contradiction. This proves
$\neg\mathsf U_4$.

## 2. The outer extension

Start in $L$ with $\mu=\omega_1^L$ and $\lambda=\omega_2^L$.
Use the mixed-support forcing of [the complete variant](dc-u4-omega1-high-dec14.md),
§§2–4. Denote the high extension by $L_*=L[H]$, and its prefix
before row $i$ by $L_i=L[H_i]$. We recall exactly the properties
needed.

* $\mu,\lambda$ remain regular cardinals. The high forcing
  adds no countable ordinal sequences, and each $\mu$-sequence
  of ordinals in $L_*$ lies in a bounded prefix $L_i$.
* Each subset of $\lambda$ in $L_i$ is uniformly recoverable
  from a subset of $\mu$ in $L_{i+1}$. The decoder uses a
  fixed constructible almost-disjoint family on $\mu$ of length
  $\lambda$ and an ordinal index below $\lambda$ coded by a
  wellorder on part of $\mu$. In particular any set of
  constructible size at most $\lambda$ has its $L_i$-power
  set enumerated in length $\lambda$ in $L_{i+1}$.
* Every high motion used there preserves all the prefix extensions
  as classes. Opposite decisions about invariant statements from
  parameters in $L_i$ have incompatible projections to the prefix
  $H_i$. Thus a subset of a fixed $L_i$ set defined in $L_*$
  by such invariant statements belongs to $L_i$.

In $L_*$ put $I=\lambda$ and use the two orders
$$
 P=\operatorname{Fn}_{<\omega}(I\times\omega,2),\qquad
 Q=\operatorname{Fn}_{<\mu}(\lambda\times I,\mu).
$$
The orders belong to $L$ with the same conditions by high
closure. Write $\mathbb S=Q\times P$ and take a generic
$(c,g)$, with $c_t(i)=c(t,i)$, $g_i(n)=g(i,n)$. Use $G$
for the filter and $W=L_*[G]$. The product has size $\lambda$
in $L$ since $\lambda^\omega=\lambda$ there. In $L_*$ it
is $\lambda$-cc by the countable $\Delta$-system lemma under
$\mu^\omega=\mu$ and thinning on the root. The same holds in
each prefix $L_i$. The order $Q$ is countably closed and adds
no reals. The order $P$ is ccc after forcing with $Q$ and all
its nice real names there can be taken in $L$ by the two
no-new-countable-sequences arguments. Hence the reals of $W$
are exactly the reals of $L[g]$. The cardinals $\mu,\lambda$
are preserved. Each ground restriction of $c$ to a countable
set of arguments is in $L$.

Use the following group $\Gamma$ of automorphisms of $\mathbb S$.
All instructions are in $L$.

* Move the $I$-labels of both products by a permutation $\rho$
  of $I$ with countable support, and translate the Cohen
  reals at countably many labels by arbitrary constructible
  binary masks.
* On countably many rows $t$, permute the $\mu$ possible colors
  by permutations with countable support. At countably many
  individual cells one may substitute any other countably
  supported color permutations. Use the identity elsewhere.

These prescriptions are closed under products and inverses.
Use the convention that the action on names sends
$g_i$ to $g_{\rho i}\oplus e_i$ and $c_t(i)$ to a permutation
of $c_t(\rho i)$, with the corresponding inverse action on
specified output values in conditions. Every permutation of
colors allowed above can be used in either direction.

For $K\subseteq I$ and $J\subseteq\lambda$ in $L$ of size
at most $\mu$ let $\Gamma(K,J)$ consist of the motions with
$\rho$ fixing $K$ pointwise, zero masks on $K$, and identity
color permutations at every cell of every row in $J$.
This last restriction still permits the reindexing by $\rho$.
A name is supported by $(K,J)$ if this subgroup fixes the
name. For an individual supported name we can enlarge $K,J$
to initial segments below $\lambda$. The subgroups generate
a normal filter: finite unions suffice for intersections,
and conjugation adds only countably many exceptional rows
or labels besides the reindexed supports. Work temporarily
with the full symmetric extension $N$ over $L_*$ given by
the hereditarily supported names. In particular $N$ contains
$L_*$ and all reals of $W$. Equivalently the subsets of the
reals that belong to $N$ are given by supported membership
names as described next. The only use of this auxiliary model
is to permit enumerations in the proof excluding quotient
ultrafilters.

## 3. Low names and their orbits

Let $\mathcal N$ consist of all nice $P$-names for reals in $L$,
viewed as $\mathbb S$-names. This collection has constructible
size $\lambda$, is closed under $\Gamma$ and evaluates to all
reals. Put $B_0=\mathcal N\times\mathbb S$ in this section
only. It is a fixed constructible set of size $\lambda$.
Every subset of $B_0$ is used as an ordinary membership name
for a set of reals. For each $i<\lambda$ let
$$
 \mathcal A_i=\{\tau\in\mathcal P(B_0)^{L_i}:
                      \tau\text{ is supported by some }(K,J)\},
        \qquad U_i=\{\tau[G]:\tau\in\mathcal A_i\}.
$$
Use $U=\mathcal P(R)^N$.

**Lemma 1.** $U=\bigcup_{i<\lambda}U_i$. In fact
$\mathcal P(\mu)^N=\mathcal P(\mu)^W$.

**Proof.** A hereditarily supported name $\dot b$ for a subset
of $R$ gives a literally supported canonical name
$$
    \tau_b=\{(\sigma,p)\in B_0:p\Vdash \sigma\in\dot b\}
$$
with the same value in the intended generic. Let $(K,J)$ be
a support, enlarged to bounded initial segments. It suffices
to record the membership decisions for conditions with the
$Q$-part restricted to $J\times I$. Indeed if $p$ forces
membership and some strengthening of the indicated restriction
forces nonmembership, modify $p$ at the shared cells outside
$J$ by countably many individual color permutations to make
it compatible with that strengthening. These modifications
fix both $\sigma$ and $\dot b$. This is impossible. Thus
the restriction already forces membership.

Modulo permutations of $I$ of countable support fixing $K$,
the pairs $(\sigma,p)$ so restricted have at most $\mu$ types
in $L$. To see this, send the countably many labels they use
outside $K$ into one fixed countably infinite set outside $K$.
One can extend the resulting map to a permutation with countable
support, using a spare countable set if needed. The countably
many remaining entries, stems, colors and row indices are
coded from sets of size at most $\mu$. Use $\mu^\omega=\mu$
in $L$. These motions preserve $\dot b$, so the name is
reconstructed from a subset of $\mu$ in $L_*$. By the high
bounded-occurrence property this subset already lies in some
$L_i$. The reconstruction uses only the indicated constructible
parameters and yields $\tau_b\in\mathcal A_i$. The converse
inclusion in the formula for $U$ follows from hereditary support.

For a subset of $\mu$ in $W$ use a nice $\mathbb S$-name in
$L_*$ with at most $\mu$ conditions per entry by the
$\lambda$-chain condition. All the labels and row indices of
these conditions lie in bounded initial segments $K,J$, by
regularity of $\lambda$. The name is fixed by $\Gamma(K,J)$,
giving the final assertion. $\square$

**Lemma 2.** If $\tau\in\mathcal A_i$, the evaluated orbit
$$
                    O_\tau=\{(\gamma\tau)[G]:\gamma\in\Gamma\}
$$
is a surjective image of $R$ by a map whose membership diagram,
as a subset of $R^2$, belongs to $U$ after pairing.

**Proof.** Fix an initial-segment support $(K,J)$ and fixed
constructible codes of their points by ordinals below $\mu$.
A motion acts on $\tau$ only through the following data.

* For labels $i\in K$ it gives an image $\rho i$ and a mask
  $e_i$. Only countably many entries differ from the identity.
* For $t\in J$ it gives a countably supported permutation of
  $\mu$ and countably many individual exceptions, listed by
  **output** index in $I$. Only countably many rows are changed.

If two motions have the same data their quotient fixes $\tau$.
For the colors this follows by writing the action on a name
as
$$
        c_t(i)\longmapsto \delta_{t,\rho i}(c_t(\rho i)).
$$
The function $j\mapsto\delta_{t,j}$ is constant outside the
listed exceptions. Equality of the two functions for each
$t\in J$ leaves only a permutation of labels on those rows
after taking the quotient. On $K$ the equality of the images
and masks gives pointwise fixation without translations.

Code these instructions by a real in the extension as follows.
List the changed source labels in $K$, the changed rows in $J$,
and the color permutations and exceptional permutations by
countable lists of ordinals below $\mu$ using the fixed codes.
Such lists from $L$ have real codes in $L$. In place of the
image and mask of each changed source label $i$ use the real
$g_{\rho i}\oplus e_i$. In place of the output label $j$ of a
color exception use any member of
$$
                      Y_j=\{g_j\oplus e:e\in R^L\}.
$$
The $Y_j$ are pairwise disjoint: the difference of two distinct
Cohen columns is not constructible. Permit all constructible
listings of the data, with all constructible lists of auxiliary
masks. Invalid codes can be left outside the domain initially.

This code determines the value of $(\gamma\tau)[G]$ uniquely.
Indeed equal real entries at changed source positions imply the
same labels and then the same masks. Equal entries at exceptional
positions imply the same labels. Thus the two instructions have
the same relevant data. The code need not supply the actual
ordinal label associated to a given Cohen real by a definable
inverse inside $N$.

The graph of this partial decoding has a name fixed by
$\Gamma(K,J)$. Form it by putting in all pairs of a code name
and the corresponding value name for all the ground instructions
just listed. For a motion $\sigma$ in this stabilizer, left
composition sends the code for $\gamma$ to a permitted code
for $\sigma\gamma$. The changed source labels in $K$ remain
the same, since $\sigma$ fixes $K$ with zero masks. Their real
entries transform exactly as required. All color instructions
for $J$ stay the same except for reindexing the output labels
of the exceptions. Their representatives are translated to
permitted representatives of the new labels. Applying the
inverse proves equality of the graphs. These are hereditarily
supported names, since individual values and code names have
supports. Thus the graph belongs to $N$. Fill undefined inputs
with $\tau[G]$. The resulting map $R\to O_\tau$ is coded by its
membership diagram on $R^2$, which belongs to $N$ and so has
a code in $U$. $\square$

## 4. Exclusion of free ultrafilters on real images in the full low model

In $N$ there is no nice choice set. A name for one has some
support $(K,J)$. Decide membership of a Cohen column $g_i$
for $i\notin K$, and flip all bits above the finitely many bits
mentioned there by the deciding condition. This fixes the condition
and the proposed set and sends the real to its complement modulo
finite. The forcing argument uses the ordinary statements about
subsets of the real sort, which is full in $N$.
Consequently every ultrafilter in $N$ is countably complete.
The ordinal argument in §1 therefore shows every ultrafilter in
$N$ is complete for arbitrary wellordered intersections. Indeed a
failed intersection would map a positive set to the least failed
index and give a free ultrafilter on an ordinal.

**Lemma 3.** In $N$ no quotient $R/E$ has a free ultrafilter.

**Proof.** Otherwise fix names for $E$ and an ultrafilter $\mathcal F$
on its classes with a common support $(K,J)$ made of bounded
initial segments. The name of $\mathcal F$ can be taken as a
name for a set of $E$-saturated subsets of $R$, by using preimages.
We reason inside $N$ and use ordinary forcing to compare fixed
formulas involving these names when indicated below.

Present a real $r$ using any countable constructible list of distinct
indices $(i_n:n<\omega)$ and any constructible list of masks $e_n$
such that $r\in L[z]$ for
$$
                  z=(g_{i_n}\oplus e_n:n<\omega).
$$
All reals have such presentations by the nice-name calculation.
The set of these possible tuples $z$ is a subset of the reals
under pairing and has a name fixed by all of $\Gamma$. Each
entry determines the marker $Y_{i_n}$, since $Y_{i_n}$ is its
orbit under constructible translations. Consequently the following
test uses only objects of $N$. For a class $a\in R/E$ let
$\mathcal S_a$ consist of the residual supports of presentations
of members of $a$, deleting labels in $K$. More precisely use
the sets of markers
$$
                   \{Y_{i_n}:n<\omega,\ i_n\notin K\},
$$
where the excluded family $\{Y_i:i\in K\}$ belongs to $N$
by support. The actual labels in $I$ will be used outside $N$
when proving the properties of these presentations.

We first show that all classes $a$ having two disjoint residual
supports lie in a single wellorderable family in $N$. Here the
two supports may be identical if they are both empty. A real
in a given presentation has a constructible $P$-name on the
listed labels by projecting the Cohen generic to these labels
and using the forcing theorem in the subextension. An empty
residual support already gives a $\Gamma(K,J)$-invariant name
for the class. In the remaining case two such
members of $a$ yield names $\sigma,\tau$ of their $E$-classes,
fixed respectively by $\Gamma(K\cup S,J)$ and
$\Gamma(K\cup T,J)$ for disjoint countable $S,T$ outside $K$.
Use the membership names on $B_0$ with an empty default if
necessary. Both names are invariant under all changes of colors
outside $J$, and a condition $p\in G$ forces their equality.
As in Lemma 1, discard all $Q$ requirements at rows outside
$J$ from $p$.

We give the amalgamation detail. Let $A$ be the countable union
of $S,T$ and the labels outside $K$ mentioned in $p$. For a
motion $\rho\in\Gamma(K,J)$ with $\rho[A]\cap A=\varnothing$
(the notation denotes label images), every common extension
of $p,\rho p$ forces $\sigma=\rho\sigma$. Given such an
extension $q$, choose two motions $e,e'$ fixing $K$ with
zero masks there. On $S$ let $e$ be the identity and $e'$
agree with $\rho$ including its masks. On $A\setminus S$
let both motions take the same fresh values off the supports
of $q$, $A$, $\rho[A]$ and $K$, with zero masks. They may
have identity color actions. These countable prescriptions
extend to permitted motions in $L$ since all the label data
and the low conditions involved belong to $L$. The conditions
$q,ep,e'p$ have a common extension, using that only rows $J$
occur in $p$. This extension forces
$$
            \sigma=e\sigma=e\tau=e'\tau=e'\sigma=\rho\sigma .
$$
Here the middle equality uses disjointness of $S,T$. For an
arbitrary $\rho$ take, besides $p,\rho p$, a third copy on
fresh labels off any given common extension. Apply the
disjoint-image case twice to deduce the same equality.
Hence the names $\rho\sigma$ on the cones $\rho p$ agree
on overlaps for all $\rho\in\Gamma(K,J)$. Their amalgam,
with empty default, has a name invariant under $\Gamma(K,J)$
and gives $a$ on the actual generic.

All invariant names obtained this way can be written as subsets
of $B_0$ by taking forced membership as in Lemma 1. In $L_*$
wellorder the set of all such invariant membership names.
The sequence of their evaluations belongs to $N$, since every
member name is fixed by the same subgroup. Its range is
wellorderable in $N$ using first indices. This proves the
claim about the classes with disjoint residual presentations.
A free $\mathcal F$ cannot concentrate there, by the ordinal
argument. Thus for $\mathcal F$-almost every class $a$, the
family $\mathcal S_a$ is pairwise intersecting and contains
no empty set.

Fix $t\notin J$. Use the coloring $Y_i\mapsto c_t(i)$, which
belongs to $N$ by support on row $t$. Take for each class $a$
the set $T_a$ of all color ranges of members of $\mathcal S_a$.
Each such range belongs to $C=([\mu]^{\le\omega})^L$ by the
constructible indexing of each presentation and the closure
calculation for $Q$. Thus $T_a$ is a subset of a fixed
wellorderable set. By wellordered completeness there is a
single $T\subseteq C$ such that $T_a=T$ almost everywhere:
take the individual membership decisions and intersect them.
This $T$ is nonempty, excludes the empty range and is pairwise
intersecting, since this holds for the corresponding $\mathcal S_a$.

We claim that $T$ is invariant under every countably supported
permutation $\pi$ of $\mu$ in $L$. Fix $b\in C$ and suppose
$b\in T$ but $\pi[b]\notin T$. These are two membership tests
in $\mathcal F$ on the saturated real sets given by
$b\in T_{[r]_E}$ and $\pi[b]\in T_{[r]_E}$ respectively.
These tests are absolute in $W$. They involve the fixed names,
the same real sort, the fixed set of tuple presentations, the
excluded marker family, and constructibility relative to a real.
Take a condition $p\in G$ forcing both answers. Move all
its labels outside $K$ to fresh labels outside $K$ by a
countable permutation, fixing $K$. At the same time act on row
$t$ so as to transform its color names by $\pi$, with the sole
exceptions that the cells of $p$ in that row at labels in $K$
are left unchanged. There are only countably many exceptions,
and the resulting motion belongs to $\Gamma(K,J)$. The moved
condition is compatible with $p$: all original labels are either
fixed in $K$ without conflicting changes or moved to fresh labels.
The motion fixes $E,\mathcal F$, the excluded family and the whole
set of permitted presentations. The membership test for $b$
is carried to that for $\pi[b]$ by using the inverse color action
on names if needed. No exception contributes to a residual color
range. This contradicts the two decisions and proves the claim.

Finally choose $b\in T$. A constructible countably supported
permutation can move this countable set off itself in $\mu$.
Both $b$ and its disjoint image would belong to $T$, a
contradiction. $\square$

## 5. The inner model retaining the required predicates

The final model will be smaller than $N$. In particular it need
not contain the whole high generic. We include enough invariant
data to access the orbits in Lemma 2.

Use a fixed constructible injection $\mu\to R^L$ to represent
subsets of $\mu$ in $U$. Each ordinal below $\lambda$ has a first
constructible code by a wellorder on part of $\mu$. Fix also
constructible enumerations of $B_0$ and of $\lambda\times B_0$
by $\lambda$. For $z\subseteq\mu$ in $L_*$ use the high decoder
of §2 to present a $\lambda$-list $(\tau_\xi:\xi<\lambda)$
of subsets of $B_0$, via a subset of $\lambda$ coding their
membership table. If every $\tau_\xi$ is supported define
$$
            W(z,\xi)=\{(\gamma\tau_\xi)[G]:\gamma\in\Gamma\}.
$$
Use empty defaults when the parameter is outside this coded
domain or the test fails. Each valid $\tau_\xi$ is a supported
name over $L_*$, so its value belongs to $U$ by Lemma 1.
Include the full relation $(z,\xi,b)\mapsto b\in W(z,\xi)$,
using the indicated subset codes and arbitrary equivalent
presentations of ordinal arguments, and also
$(i,b)\mapsto b\in U_i$, in a predicate $A_0\subseteq U$.

These aggregate relations have names fixed by $\Gamma$.
Indeed the names of the families $U_i$ collect the name families
$\mathcal A_i$ with the top condition. The latter are closed under
$\Gamma$ by normality and because all motions belong to $L$.
Each orbit list uses whole orbits. Its parameter $z$ ranges only
over the high subsets of $\mu$, each represented on constructible
reals. This is a fixed ground collection for the low forcing.
Ordinal codes can first be taken to be the fixed constructible
ones, with all equivalent codes treated by isomorphism. All
individual constituents are hereditarily supported. Thus
$A_0\in N$.

The high names of these canonical low names are fixed up to
forced equality by the high motions. In fact each $L_i$ and
$L_*$ is preserved as a class. The sets $\mathcal A_i$, the
collection of high arguments, the decoder calculations on all
of them and the constructible low group are consequently the
same. This uses no particular enumeration chosen from the high
generic.

Let
$$
                        M=L(U,A_0)\subseteq N .
$$
The models have the same real sort and the same subsets of
the reals. In particular every ultrafilter in $M$ on a quotient
$R/E$ is still one in $N$: every subset of the quotient in $N$
has an $E$-saturated preimage in $U$, and that preimage determines
it already in $M$. Thus Lemma 3 implies clause 2 in $M$.
The ordinal equalities through $\lambda$ hold by the bounding
choice models.

For each $i$, enumerate $\mathcal A_i$ in $L_{i+1}$ by a list
of length $\lambda$, repeating entries if necessary. This is
possible by the high collapse since $B_0$ has constructible
size $\lambda$. Code the whole list by a subset of $\lambda$
in $L_{i+1}$ and hence by a subset $z$ of $\mu$ in $L_{i+2}$.
The parameter is in $M$ by Lemma 1. As the list ranges over
$\mathcal A_i$ and this family is closed under the low group,
$$
                    U_i=\bigcup_{\xi<\lambda}W(z,\xi).
$$
By Lemma 2 each orbit has a surjection from $R$ with membership
diagram in $U$, hence in $M$. This proves clause 3.

### Histories and the two real cardinal bounds

Every subset of $\mu$ in $W$ belongs to $M$ by Lemma 1 and
the constructible injection of $\mu$ into the reals.
Every $\mu$-sequence of ordinals below $\lambda$ in $W$ has
bounded range by regularity and is thus coded by a subset of
$\mu$ using one constructible injection of its bound into $\mu$.
Such sequences therefore belong to $M$.

**Lemma 4.** In $W$, every $\mu$-sequence of members of $U$
belongs to $M$.

**Proof.** The pieces $U_i$ increase with $i$. In $W$ take a bound $i$
for the piece indices of the given entries, using regularity of
$\lambda$. Fix a list
$(\tau_\xi:\xi<\lambda)$ of $\mathcal A_i$ in $L_{i+1}$ as
above. In $W$ choose indices for the entries in this evaluated
list. Their range is bounded by some $\delta<\lambda$.
All the names with indices below $\delta$ are simultaneously
fixed by some $\Gamma(K,J)$: in $L_*$ bound the at most $\mu$
many individual initial-segment supports by regularity of
$\lambda$. The evaluated restricted list thus belongs to $N$,
since its name is hereditarily supported by $(K,J)$.
The list, of length $\delta$, is a sequence of subsets of
$R$, and there is a fixed constructible injection $\delta\to R$
via $\mu$. Its membership diagram is coded by one subset of
$R$ in $N$, hence belongs to $U$ and is available in $M$.
The chosen index sequence belongs to $M$ by the ordinal
calculation. This recovers the original sequence. $\square$

Every $\mu$-sequence of ordinals of arbitrary size in $W$ also
belongs to $M$. Indeed for such a sequence $v$, Jensen covering in $L[v]$
gives a constructible cover of $\mu\cup\operatorname{ran}(v)$
of $L[v]$-size $\mu$, as in §1. Here
$\omega_1^L=\omega_1^W$ and $\lambda=\mu^+$ in both universes.
The order type of the cover is below $\lambda$. Thus $v$ is
recovered from a sequence of indices below $\lambda$ and the
constructible cover.

Each object of $L(U,A_0)$ has a definition over a set level
using the two fixed bases, ordinal data and a single member
of $U$. Thus $M^{<\lambda}\subseteq M$ in $W$ by the last
two paragraphs: choose descriptions in $W$, recover their
ordinal and $U$ data in $M$, and evaluate by the common
set-level satisfaction tests. Lengths of cardinality at most
$\mu$ are equivalent for this closure by constructible
enumerations. Therefore $M\models\mathrm{DC}_{<\lambda}$.

We verify $\ell(R)=\lambda$ in $M$. Every ordinal below
$\lambda$ injects into $R^L$ by the constructible cardinal
computations. Let $f:R\to\mathrm{Ord}$ belong to $N$, and
take a name with support $(K,J)$. For each constructible
nice real name $\sigma$ and condition $p$ deciding a value
of $f(\sigma)$, discard the cells of $p$ outside rows $J$
as in Lemma 1. Use the forcing statement that the name is
a function and the indicated argument has the given value,
so the decision has only one possible answer at a condition.
The number of types of the remaining pairs $(\sigma,p)$
modulo countable label permutations fixing $K$ is at most
$\mu$ as in Lemma 1. Each type gives at most one answer by
invariance of the name of $f$. This bounds the range in $W$
by $\mu$, ruling out a surjection onto $\lambda$ in $N$ or
$M$. It follows that $\ell(R)=\lambda$. The same equality
holds for $h(R)$ since every injection of an infinite ordinal
into $R$ yields a surjection in reverse. In particular $M$
has the required dependent choice.

## 6. Bounded name tables and the remaining clauses

The following observation serves twice. Suppose $y\in U$ has
a supported name $\tau\in\mathcal A_j$. Given a set
$X\in L_j$ and a fixed formula, form over $L_*$ a table
$$
       \{(x,p)\in X\times\mathbb S:
              p\Vdash_{\mathbb S}\varphi(\check x,\tau,
                                  \dot U,\dot A_0,\vec\gamma)\}.
                 \tag{2}
$$
Here $\vec\gamma$ denotes fixed ordinal data and the aggregate
names are as in §5. This entire table belongs to $L_j$.
Indeed its definition for each pair uses the low forcing
relation in the full high extension. The only names appearing
there are the indicated high-prefix parameters and the invariant
aggregate names. The constructible low forcing is unchanged.
The high motions fixing $H_j$ therefore preserve the assertion,
so opposite decisions have incompatible high-prefix projections.
The positive decision projections give the required name over
that prefix by §2. The same argument applies to a list of
ground low names as the $x$-indices, reading those names in
the forcing statement instead of using check names. The list
must itself belong to $L_j$.

### The surjection onto the power set of $\lambda$

Let $b\subseteq\lambda$ belong to $M$. Give it a relative
set-level description with parameter $y$ as above and take
(2) for the membership statements, with the usual uniqueness
test on the output. If $\Gamma(K,J)$ fixes $\tau$, then for
a positive decision $p$ the restriction
$$
       p_0=(p_Q\restriction(J\times K),
                 p_P\restriction(K\times\omega))
                 \tag{3}
$$
already forces that decision. To see this, any opposite
decision compatible on these restrictions can first be
made compatible on all $P$ coordinates and on all rows of
$J$ by a countable permutation moving the labels outside
$K$ to fresh labels. Remaining conflicts in the colors
outside $J$ are corrected by countably many individual
color permutations. These motions fix all parameters, so
opposite decisions of that form are impossible.

Take $K,J$ to be initial segments below $\lambda$, fixed
by ordinal indices. The restricted order in (3) has size
at most $\mu$ in $L$ by $\mu^\omega=\mu$. Its generic and
the two initial segment indices are coded by one subset
of $\mu$ available in $M$. Indeed each restricted generic
can be read from the corresponding bits of $c,g$, and all
subsets of $\mu$ in $W$ are in $M$. The restricted table
of positive decisions in (2) has a code by a subset of
$\lambda$ in $L_j$, using the fixed constructible enumerations
of the low forcing. It has a further code by a subset of
$\mu$ in $L_{j+1}$ by the high decoder. These data together
form one member of $U$. Evaluating the restricted table on
the indicated generic gives $b$, by (3) and the truth lemma.
All decoding instructions are uniform, with empty default
on malformed inputs. In particular one need not test any
statement of genericity when defining the map. Thus $M$
has the required surjection $D:U\to\mathcal P(\lambda)$.

### The length of the trace orders

Work in $M$. For $y\in U$ and $i<\lambda$ wellorder all
subsets of $U_i$ definable from $U,A_0,y$ and ordinals over
relative set levels by their least descriptions. This is a
uniform set-like least-description test as in the common
criterion. Let $\chi$ be the order type. We claim
$$
                            \chi<\kappa^M .
                 \tag{4}
$$
This bound uses the individual high prefixes. A cardinal
bound in the full choice extension alone would not suffice.

Choose $j\ge i+1$ with a supported $L_j$-name for $y$.
Apply (2) with indices $(\beta,\sigma)$, $\beta<\chi$,
$\sigma\in\mathcal A_i$, to the statement that the
$\beta$-th set in the indicated order exists and contains
the value of $\sigma$. The set $\mathcal A_i$ belongs to
$L_j$. The order and its entries are defined by a single
formula relativized to $M=L(U,A_0)$. Its syntax does not
require a truth predicate for the universe, since the
descriptions use satisfaction for set levels. Thus this
whole membership table belongs to $L_j$.

Different $\beta$ give different sections of that table
on $\mathcal A_i\times\mathbb S$. Indeed distinct traces
differ at some point of $U_i$, which has a name in
$\mathcal A_i$. The corresponding membership decisions
in the actual generic then distinguish the two sections.
This last statement of inequality of sections is absolute
for the table in $L_j$. We have obtained in $L_j$ an
injection
$$
          \chi\longrightarrow
                \mathcal P(\mathcal A_i\times\mathbb S)^{L_j}.
$$
In $L_j$ the underlying set has size at most $\lambda$,
since $j\ge i+1$. This power set can be enumerated by
$\lambda$ in $L_{j+1}$, using an enumeration of the
underlying set fixed in $L_j$ and the high collapse of
$\mathcal P(\lambda)^{L_j}$. Consequently
$\chi<(\lambda^+)^{L_{j+1}}$.

Every wellorder of part of $\lambda$ in $L_{j+1}$ belongs
to $M$: its relation and domain are encoded by a subset
of $\lambda$ in $L_{j+1}$, hence by a subset of $\mu$ in
$L_{j+2}$, with the fixed constructible decoding. In
particular every ordinal below $(\lambda^+)^{L_{j+1}}$
has an injection into $\lambda$ in $M$. This proves (4).

Use the entry at position $\zeta$ in each indicated order,
with empty default, as $F(y,i,\zeta)$. If $B\subseteq U$
belongs to $M$, take its description from the bases, ordinals
and one $y\in U$. Each $B\cap U_i$ is definable from the
same parameters and $i$, since $A_0$ includes the cover.
This proves (1), and hence clause 5.

All parts of the type-three sentence now hold in $M$,
which satisfies $\mathrm{ZF}+\mathrm{DC}_{<\ell(R)}$.
The proof took place by set forcing over $L$ and passage
to the indicated inner models. Thus the consistency
assertion requires no transitive-model hypothesis. Together
with the upper bound this proves the theorem. $\square$
