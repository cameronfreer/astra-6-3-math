# Complete ultrafilters at the maximal history length

This note supplements [the common trace criterion](finite-thresholds/real-case.tex)
and [the upper bound with dependent choice](u4-dc-fixed-dec14.md).
Write $D_j=V_{\omega+j}$, $Y=D_{d-1}$ and $U=D_d=\mathcal P(Y)$.
For any nonempty set $X$, let $\ell(X)$ be the least positive
ordinal onto which $X$ does not surject. The history version of
$\mathrm{DC}_{<\ell(Y)}$ is used.

**Theorem.** Assuming consistency of $\mathrm{ZF}$, for each
finite $d\ge2$ the least $n$ such that existence of a **countably
complete** free ultrafilter on $D_n$ is $\Pi^{d+1}_2$-conservative
over $\mathrm{ZF}+\mathrm{DC}_{<\ell(Y)}$ is $d+3$. The same lower
bound holds with the further demand of $\ell(Y)$-completeness.
The upper bound in the cited proof already gives that completeness.

For ordinary free ultrafilters the distinction is essential.
If $d\ge3$ the same base proves that $X=D_{d-2}$ is wellorderable.
Indeed $Y=\mathcal P(X)$ surjects onto the Hartogs number $h(X)$
by taking the order types of wellorderings of subsets of $X$,
using finite tuple coding in $X$. Hence $h(X)<\ell(Y)$. If $X$
were not wellorderable, every injective history of length below
$h(X)$ could be extended. Dependent choice at $h(X)$ would then
give an injection $h(X)\to X$, a contradiction. In particular the
reals are wellorderable in this case, and the wellordering gives
a free ultrafilter on $\omega$ by the usual recursion extending
the cofinite filter and deciding each subset of $\omega$ in turn.

## 1. The lower-bound sentence

Use the abstract hypotheses (T1), (T2), (T3), (T5) of the common
criterion, omitting (T4). We describe another $\Sigma^{d+1}_2$
presentation. Require a wellordering of $Y$ of infinite initial
ordinal type $\mu$ and take
$$
                    \lambda=\mu^+,\qquad \kappa=\lambda^+ .
$$
Indices below $\mu$ are positions in $Y$, and ordinals below
$\lambda$ are presented by wellorderings of subsets of $Y$.
These orders and their isomorphism tests are coded in $U$.

A fixed predicate supplies a map $D:U\to\mathcal P(\lambda)$.
Require surjectivity by testing every predicate on valid ordinal
codes that is invariant under isomorphism. Supply also a decoder
onto pairs consisting of a subset of $\lambda$ and a binary relation
on $\lambda$, with the corresponding universal test. This exists
whenever $D$ does by ordinal pairing. It permits presentations
of all ordinals below $\kappa$ by wellorderings of subsets of
$\lambda$. Isomorphisms of presentations and arbitrary subsets
needed in the wellfoundedness test are themselves available by
the decoder, using only quantifiers over $U$ and lower sorts.

A fixed predicate supplies a sequence $(U_i:i<\lambda)$ covering
$U$ and a function $T:U\times\lambda\to U$. In (T2) require
that for each $i$ some $z\in U$ satisfy $U_i=T(z,\cdot)[\lambda]$.
Use (T5) exactly as in the common criterion with a fixed table
$F(y,i,j,\zeta)$, $y\in U$, $i,j<\lambda$, $\zeta<\kappa$.
Require invariance on all ordinal-code arguments. Finally use
the same real-code formulation of (T1). The only universal
quantifiers on predicates on $U$ are those asserting surjectivity
of the decoders and the variable $B\subseteq U$ of (T5).
All fixed data combine into one predicate by finite tags.

By the common criterion this sentence excludes a countably
complete free ultrafilter on $D_{d+2}$ over $\mathrm{ZF}$.
We construct a model of the sentence and
$\mathrm{DC}_{<\ell(Y)}$. No hypothesis excluding nice choice sets
is involved.

## 2. The mixed support forcing

Work in $L$. Put $\mu=\aleph_{d-1}^L$ and $\lambda=\mu^+$.
Thus $\mu$ is regular uncountable and $\mu^{<\mu}=\mu$.
Choose a constructible family $(a_\xi:\xi<\lambda)$ of subsets
of $\mu$ each of size $\mu$, with pairwise intersections bounded
in $\mu$. Use the initial segments of $\lambda$ distinct elements
of $2^\mu$ under an injection of $2^{<\mu}$ into $\mu$.

Use an iteration of length $\lambda$ with rows $i<\lambda$.
Write $M_i$ for the full choice extension by the rows before $i$.
The two components of a row are called even and odd, with
the following support bounds across rows.

* At most $\mu$ even components may be nontrivial.
* Strictly fewer than $\mu$ odd components may be nontrivial.

All component names can be taken forced legal by the top of the
preceding iteration, using the trivial value as default outside
the required cone. At limits use the ordinary coordinatewise
definition with the stated bounds. Prefixes are complete suborders,
as strengthening a prefix permits retaining the later names.

In $M_i$ the even component consists of partial functions
$$
           \lambda\times\lambda\rightharpoonup
                         \mathcal P(\lambda)^{M_i}
$$
of size at most $\mu$, ordered by extension. Write $h_j$ for
the generic column on $\{j\}\times\lambda$. Its domain is
$\lambda$, and it hits each prescribed value in the old power
set by density. Code its whole membership table as a subset
$S_j\subseteq\lambda$ using fixed constructible pairing.

In the intermediate extension use for the odd component the
support-$<\mu$ product over $j<\lambda$ of the following orders.
At position $j$ a condition is a pair $(t,u)$ with
$t\in 2^{<\mu}$ and $u\in[\lambda]^{<\mu}$. An extension
lengthens $t$ and enlarges $u$, putting no additional ones on
$$
                    \bigcup_{\xi\in u\cap S_j} a_\xi .
$$
In particular an index outside $S_j$ is a permitted inactive
restraint. Legality of a condition is independent of the generic
table. Only the extension relation uses the table. Conditions
at the same position with the same stem always have a common
extension, by taking the union of the restraints.

For the generic subset $c_j$ of $\mu$ we have
$$
         \xi\in S_j\quad\Longleftrightarrow\quad
                           c_j\cap a_\xi\text{ is bounded in }\mu .
$$
If $\xi\in S_j$ one can add it to the restraints. Otherwise
the union of fewer than $\mu$ bounded intersections with $a_\xi$
is bounded by regularity of $\mu$, so arbitrarily late hits are
dense. In particular in $M_{i+1}$ there is a subset of $\mu$
coding an enumeration of length $\lambda$ of
$\mathcal P(\lambda)^{M_i}$. Every individual member of that
power set can likewise be decoded from a member of
$\mathcal P(\mu)$ by coding its column, then taking the requested
entry. An index below $\lambda$ can be coded by a wellorder on
part of $\mu$, and two subsets of $\mu$ combine into one.

## 3. Preservation and bounded occurrence

We prove the assertions for each prefix of this mixed iteration,
including the full iteration. Each is $<\mu$-closed by unions
on the two components, with lower bounds constructed recursively
and all component assertions needed only below the lower prefix.
Thus $\mu$ is preserved, no ordinal sequences of length below
$\mu$ are added, and $\mu^{<\mu}=\mu$ persists. The calculations
use only the cardinal $\mu$ and the ordinal $\lambda$ in the
definitions of the orders. Preservation of $\lambda$ is proved
next, and need not be presupposed for this closure argument.

Call a condition normalized if all its odd components are check
names for ground data. Such conditions are dense. Indeed, each
odd component value is coded by fewer than $\mu$ ordinals, so
the appropriate prefix forces that it is a ground object. Starting
with $p_0$, choose $p_{n+1}\le p_n$ deciding the values of all
the nontrivial odd components of $p_n$, using $<\mu$-closure.
These decisions already hold at the appropriate prefixes of
$p_{n+1}$ by completeness. Later conditions may have changed
the odd components or added new ones. For each odd coordinate
take the union of its successive decided values, including
empty values before it appears. This is a ground condition.
The union of the odd supports still has size below $\mu$, since
$\mu$ is uncountable regular. Construct a lower bound recursively,
using the unions of the even components under the preceding
lower prefixes and these particular checked unions on the odd
coordinates. Use the trivial even value outside the cone of
the common lower prefix so that all the names are total.
At each odd coordinate the preceding lower prefix
forces that the successive decided values form a descending
sequence, so their union extends them. This proves density.

For normalized conditions call a strengthening pure if it leaves
the odd components literally unchanged. Decreasing pure sequences
of length less than $\lambda$ have pure lower bounds in the
ground iteration, by union of the even functions and supports.
Indeed fewer than $\lambda$ ground stages means at most $\mu$
stages, and each even partial function is allowed size $\mu$.

**Lemma.** Given a normalized condition $p$ and a dense set $E$
of normalized conditions below it, some pure extension $p^*$
admits a predense subset of $E$ below $p^*$ of size at most
$\mu$.

**Proof.** Recursively take pure extensions $p_\alpha$ starting
at $p$ and taking pure lower bounds at limits. At step $\alpha$
choose $q_\alpha\le p_\alpha$ in $E$ incompatible with all
previous $q_\gamma$, if possible. If impossible the earlier
conditions are predense below $p_\alpha$.

Define $p_{\alpha+1}$ by retaining the odd components of
$p_\alpha$. At an even coordinate $\eta$ use the conditional
name equal to $q_\alpha(\eta)$ if
$q_\alpha\restriction\eta$ belongs to the prefix generic, and
to $p_\alpha(\eta)$ otherwise. This is a pure extension. On
the first event the new value extends $p_\alpha(\eta)$ by
$q_\alpha\le p_\alpha$, and on its complement it is unchanged.
Its support still satisfies the stated bounds.

If the recursion continued for $\lambda$ steps, consider the
sets of pairs $(i,j)$ used by the odd components of $q_\alpha$.
These are ground subsets of $\lambda^2$ of size below $\mu$.
There are two indices $\alpha<\beta$ such that the odd stems
agree on every shared pair. For details, identify the pairs
with ordinals below $\lambda$ and take a club of $\delta<\lambda$
closed under all earlier supports. On its points of cofinality
$\mu$ each intersection of the current support with $\delta$
is bounded in $\delta$. Press down a bound, then thin to
a constant intersection and a constant list of stems there,
using $\mu^{<\mu}=\mu$. This gives the required two indices.

Combine $q_\beta$ with the odd components of $q_\alpha$ by
union of the supports and of the restraints on shared positions.
Leave all even components of $q_\beta$ unchanged. Inductively
the common prefix extends both old prefixes. At an even
coordinate it therefore forces the conditional value installed
in $p_{\alpha+1}$ to be the value of $q_\alpha$ there. Since
$q_\beta\le p_{\alpha+1}$, its own even value extends this one.
At an odd coordinate equality of the shared stems makes the
combination an extension independently of the active restraints.
This produces a common extension of $q_\alpha,q_\beta$, a
contradiction. Thus the recursion stops before $\lambda$.
$\square$

Apply the lemma successively to the $\mu$ many dense sets
deciding the entries of a name for a function from $\mu$ to
the ordinals. A pure lower bound exists at the end. Below it
the range is covered by a ground set of size at most $\mu$,
using the possible answers on the predense lists. Thus no
such name can be cofinal in $\lambda$. This proves regularity
and cardinal preservation of $\lambda$.

For the full iteration the supports of all these lists together
have size at most $\mu$ in the ground and so are bounded in
$\lambda$. The answers on those lists yield a name in a bounded
prefix for the function below the final strengthening. Indeed
predensity gives an answer and incompatible answers have
incompatible restrictions to any prefix containing the two
conditions. By density, every ordinal sequence of length $\mu$
in the final extension belongs to some $M_i$. In particular
this applies to all subsets of $\mu$.

## 4. Relative homogeneity

In the even component one can permute the column labels $j$
simultaneously with their associated odd coding factors.
The row as a whole has a definition over the preceding model
from ground ordinals and the fixed family $(a_\xi)_{\xi<\lambda}$.
An automorphism of a prefix preserves the definition of that
row, since the transformed generic produces the identical
prefix extension. Within the row, permuting the even columns
carries each name of a coded table to the corresponding
permuted name, giving the claimed joint permutation of the
two components.

Let two conditions have compatible projections before row $i$.
They may first be taken normalized, keeping the projections
compatible. To do this, strengthen one below a common prefix
and normalize it. Then strengthen the prefix of the other to
that of the first and normalize the second. Its prefix still
extends the prefix of the first.

There is a coherent automorphism of the iteration fixing the
prefix before $i$ and carrying the first normalized condition
to one compatible with the second. Assume recursively that a
motion has been defined through the previous rows, with a
common extension of the moved and unmoved prefixes. In that
prefix extension each of the two even functions has size at
most $\mu$, and the supports of the checked odd components
have size below $\mu$. A permutation of $\lambda$ moves
the entire first set of column labels off the second.
Choose a prefix name for such a permutation on the cone of
the common extension, and use the identity elsewhere.
Under the permutation the two row requirements have disjoint
column labels. Union gives a common extension. This extends
both the action and the common prefix. Take coherent actions
at limits, as in the real-case proof of relative homogeneity.
The action preserves triviality separately at the even and
odd coordinates. The common bound uses only the union of the
two supports and the initial common prefix. The use of ground
values for the original odd coordinates makes it unnecessary
to decide any odd support using that row's even generic.
No normalization of the resulting automorphism is required.

For a precise set-sized presentation use top-total component
names modulo equality forced by the top of their preceding
prefix, as in [the real-case proof](finite-thresholds/real-case.tex).
The preceding argument is coordinatewise and leaves every
prefix power set $\mathcal P(\mu)^{M_i}$ invariant up to
forced equality. Thus an ordinal subset defined from the
whole sequence of these power sets, the final power set of
$\mu$, ordinals and parameters belonging to $M_i$ belongs to
$M_i$ already. Project positive decisions to the prefix, using
the incompatibility of projections for any two opposite
decisions. This uses the original ground iteration, with no
change of the domains of names at limit cuts.

## 5. The inner model and the tables

Let $W$ be the final full choice extension, $B=\mathcal P(\mu)^W$,
$B_i=\mathcal P(\mu)^{M_i}$ and $\vec B=(B_i:i<\lambda)$.
Work in
$$
                        N=L(B,\vec B)^W .
$$
It has the same $\mu,\lambda$ as $L,W$, and
$\omega_1^N=\omega_1^L$. All types through $Y$ are unchanged
from $L$ since every lower sort needed in computing $Y$ has
constructible size strictly less than $\mu$. In particular a
fixed constructible bijection of $\mu$ with $Y$ identifies
$U=\mathcal P(Y)$ in $N$ with $B$. We use that identification
below. We have $\ell(Y)^N=\lambda$, since $\mu$ remains a
cardinal with successor $\lambda$ and $Y$ has size $\mu$.

Every element of $N$ has a relative set-level definition using
the two base sets, ordinals and one member of $B$. To obtain
dependent choices through any length $\alpha<\lambda$, observe
that a sequence of length $\alpha$ of members of $B$ in $W$
is coded by one element of $B$, via a fixed constructible
injection $\alpha\times\mu\to\mu$. For a total rule of allowed
extensions of shorter histories in $N$, recursively in $W$
choose witnesses using at each step the least ordinal description
admitting a parameter in $B$, and choose that parameter. Every
proper initial history of parameters belongs to $N$ by the
coding calculation. Inductively each initial history of answers
therefore belongs to $N$ as well, by recomputing the least
definitions over its common set levels, so the rule applies
at all stages. Apply the same reconstruction to the full
parameter sequence to get a solution in $N$. This gives
$\mathrm{DC}_{<\ell(Y)}$.

Every subset of $\lambda$ in $N$ belongs to some $M_i$. Indeed
the single parameter in $B$ belongs to a bounded stage by §3.
Apply §4 to the definition relativized to $L(B,\vec B)$.
Hence the last paragraph of §2 gives a uniform surjection
$D:B\to\mathcal P(\lambda)$ in $N$. Explicitly use one part
of a subset of $\mu$ to decode the membership table by
bounded intersections and the other part to give an index
below $\lambda$ by a wellordering of part of $\mu$.

The pieces $B_i$ cover $B$ by §3. Each has an enumeration of
length $\lambda$ in $N$. The even generic of row $i$ enumerates
all subsets of $\lambda$ of $M_i$, and an odd generic of the
same row codes this entire enumeration in a member of $B$.
Intersecting the entries with $\mu$ produces the required
surjection. Each such enumeration has a diagram on
$\lambda\times\mu$ coded by a subset of $\lambda$. The function
$T$ in §1 is obtained uniformly from $D$ by decoding these
diagrams, with defaults. No choice of a sequence of these
enumerations is used.

Finally, for fixed $i$ there is a uniform surjection
$D_i:B\to\mathcal P(B_i)$ by using a member of $B$ to code
a parameter for an enumeration of $B_i$ and another member
of $B$ to specify via $D$ a set of positions. Take the
image of those positions if the enumeration is valid,
and the empty set otherwise. Put $\mathcal X_{i,j}=D_i[B_j]$.
These are uniformly defined sets of size at most $\lambda$
covering $\mathcal P(B_i)$ as $j$ varies. For each $y\in B$
order the members of $\mathcal X_{i,j}$ definable from
$B,\vec B,y$ and ordinals by least relative set-level
descriptions. Its order type is below $\kappa=\lambda^+$.
Use the entries of this order, with empty default, as
$F(y,i,j,\zeta)$. Each subset of $B$ in $N$ is definable
from a single $y$ and the fixed data. All its traces on
the $B_i$ are therefore definable from the same $y$ and
occur in the displayed table. This is (T5).

Transporting by the fixed bijection between $\mu$ and $Y$
gives the required sentence in $N$. All the constructions
use ordinary set forcing and relative constructibility.
This proves the claimed consistency over $\mathrm{ZF}$ and,
by §1, the lower bound for complete ultrafilters. $\square$
