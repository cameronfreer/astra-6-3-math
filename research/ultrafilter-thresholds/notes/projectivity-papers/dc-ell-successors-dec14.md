# Successor values of the real Lindenbaum number

This supplement extends the [ordinary type-two lower bound](dc-ell-real-free-dec14.md).
The upper bound is [the fixed-type preservation theorem](u4-dc-fixed-dec14.md),
§7. We use the same notation for the type hierarchy, ordinal
decoders, and ultrafilters.

**Theorem.** Let $\mu$ be any uncountable cardinal of $L$ of
uncountable cofinality in $L$, and put $\lambda=(\mu^+)^L$.
There is a set-forcing extension of $L$ with an inner model
$M$ containing all ordinals in which the following hold.

* The cardinals and cofinalities through $\lambda$ agree with $L$.
* $M$ satisfies $\mathrm{ZF}+\mathrm{DC}_{<\ell(R)}$ and
  $h(R)=\ell(R)=\lambda$.
* A single $\Sigma^3_2$ sentence, independent of $\mu$, holds
  in $M$ and implies $\neg\mathsf U_4$ over $\mathrm{ZF}$.

Consequently the exact ordinary free-ultrafilter threshold for
$\Pi^3_2$ conservativity is $5$ also when the base is strengthened
by $h(R)=\ell(R)=\aleph_{m+1}$, for each fixed positive integer
$m$. One can further require agreement of cardinals and
cofinalities with $L$ through this bound. The singular case of
the construction includes $\mu=\aleph_{\omega_1}^L$.

The uncountable-cofinality restriction on $\mu$ is necessary if
one retains $\omega_1^L=\omega_1$. We prove this last assertion
separately at the end.

## 1. A uniform transfer sentence

Use the five clauses of §1 of the ordinary note with the following
change. In the leading existential predicate present a wellordered
subset of $R$ of infinite initial ordinal type $\mu$, requiring
$\mu\ge\omega_1$. Use this subset in place of the previous
$\Lambda$ to code the ordinals below $\lambda=\mu^+$. The order,
its domain and the maps testing whether it is isomorphic to a
proper initial segment or has cardinality below its order type
are coded at type two. The cardinal test specifically excludes
a bijection to any proper initial segment. The test for
uncountability excludes an injection into $\omega$. Keep
$\omega_1^L=\omega_1$ in clause 1, using the original real-code
test independently of the chosen $\mu$. Neither that clause nor
the proof about ultrafilters on ordinals changes.

The transfer proof now uses Jensen covering in $L[f]$ for
$f:\lambda\to\lambda^+$, exactly as before. In particular
the choice of a constructible cover does not require that $L$
enumerate its elements in length $\lambda$.
A constructible cover of $\lambda\cup\operatorname{ran}(f)$
of size $\lambda$ in $L[f]$ has order type below the ambient
$\lambda^+$. After intersecting with $\lambda^+$ it gives
a possible $C$ in §1 there. A presentation of $C$ on part
of $\lambda$ is included in the individual argument of the
decoder $e_C$. All other uses of the indices and the orbit
covers are unchanged. Thus the sentence excludes $\mathsf U_4$.

## 2. High coding at a fixed smaller cardinal

Write $\nu=\omega_1^L$. Since $\operatorname{cf}^L(\mu)>\omega$,
GCH in $L$ gives
$$
       \mu^\omega=\mu,\qquad \lambda^\omega=\lambda,\qquad
       \nu^\omega=\nu .
$$
For the first equality every countable subset of $\mu$ is
bounded in $\mu$. For each infinite $\gamma<\mu$, the number
of sequences in $\gamma$ is at most $2^{|\gamma|}\le\mu$.

First force over $L$ with
$\operatorname{Fn}_{<\nu}(\lambda\times\nu,2)$. This forcing is
countably closed and $\nu^+$-cc by the countable
$\Delta$-system argument under CH. It preserves all cardinals,
cofinalities and the three displayed equalities. Call the
resulting choice model $V_0$. By density its $\lambda$ columns
are distinct elements of $2^\nu$. Use the old injection
$2^{<\nu}\to\nu$ to turn their lists of initial segments into
a family $(a_\xi:\xi<\lambda)$ of $\nu$-sized subsets of $\nu$
with pairwise bounded intersections. Retain this family as
a parameter throughout the high iteration.

Over $V_0$ apply the mixed iteration of
[the complete variant](dc-u4-omega1-high-dec14.md), §§2–4,
with the following two different width bounds.

* The iteration has $\lambda$ rows. In each even component
  take partial functions $\lambda^2\to\mathcal P(\lambda)$
  computed before that row, of size at most $\mu$. Use
  support of size at most $\mu$ across the even components.
* At odd components take stems in $2^{<\nu}$ and restraints
  of size $<\nu$, using the displayed almost disjoint family.
  Both the product support within a row and the support
  across odd components have size $<\nu$.

Write $V_i$ for the model before row $i$ and $V_*$ for the
full high extension. A single $\nu$-subset added at the odd
component codes the corresponding whole even column, including
an enumeration in length $\lambda$ of
$\mathcal P(\lambda)^{V_i}$. For a specified individual entry
one also supplies its index below $\lambda$ by a wellorder on
part of $\mu$. Thus the entire data for decoding an individual
subset of $\lambda$ are coded by a subset of $\mu$, given
the fixed family $(a_\xi)$.

We detail preservation where the two width bounds differ.
The iteration is countably closed by the recursive union of
the components, and the countable normalization of all odd
names in §3 there still applies. Pure extensions keep the
normalized odd components fixed. Pure lower bounds for
sequences of length $<\lambda$ exist by taking unions of at
most $\mu$ even supports and functions, each of size at most
$\mu$. This uses $\mu\cdot\mu=\mu$, with no regularity assumption
on $\mu$.

In the predensity lemma of §3 run the recursion only up to
$\nu^+$. All odd supports together within any one normalized
condition give a countable set of pairs of ordinals. If the
recursion did not stop, the $\Delta$-system lemma and CH
would give two conditions whose odd stems agree everywhere on
their common pairs. To use the pressing-down proof there,
relabel the union of these $\nu^+$ countable sets by ordinals
below $\nu^+$ and apply it there. The common extension
using the conditional even entries installed by the earlier
pure extensions is precisely the one constructed in that
lemma. The recursion therefore stops with a predense list
of size at most $\nu$.

Consequently each name for a sequence of ordinals of length
$\rho\le\mu$ admits a strengthening under which each entry has
at most $\nu$ ground possibilities. Use the predensity lemma
successively at its $\rho$ arguments and take a final pure
lower bound. This rules out changes of cofinality at each
ground regular cardinal $\delta$ with $\nu<\delta\le\lambda$,
since for $\rho<\delta$ the total number of possibilities
is at most $|\rho|\cdot\nu<\delta$ for nonzero $\rho$.
Countable closure protects the lower cofinalities. Protecting
the regular cardinals through $\lambda$ preserves all cardinals
and cofinalities there, since each ground limit cardinal
is the supremum of preserved successor cardinals, and each
ordinal has its ground cofinal map from a regular cardinal.
This argument works for every prefix. In the full iteration
the combined predense lists for $\rho\le\mu$ have bounded
support in $\lambda$. Therefore every $\mu$-sequence of
ordinals in $V_*$ lies in some $V_i$.

Relative homogeneity is unchanged. The even column sets used by
a pair of conditions have size at most $\mu<\lambda$, and the
odd supports are countable. The coherent motion of §4 can move
all those column labels to fresh labels at each later row and
fix $V_i$ pointwise as a model of parameters. The family
$(a_\xi)$ is a parameter from $V_0$ and is untouched.

## 3. Low colors, marker names and real images

Use the same low forcing over $V_*$ as in §§2–4 of the ordinary
note, with $I=\lambda$ and
$$
 P=\operatorname{Fn}_{<\omega}(I\times\omega,2),\qquad
 Q=\operatorname{Fn}_{<\nu}(\lambda\times I,\nu).
$$
In particular the colors are ordinals below $\nu$, even when
$\mu>\nu$. Allowing arbitrary colors below $\mu$ on countable
conditions could collapse $\mu$. The group $\Gamma$ still uses
only countable lists from $L$, with masks from $R^L$, while
the supports $K,J$ for names may have size at most $\mu$ in
$L$. Write $W=V_*[c,g]$ for the full extension and $N$ for
its symmetric submodel over $V_*$. The product is $\nu^+$-cc
under CH. The countably closed factor preserves $\nu$ and
adds no countable ordinal sequences, and the Cohen factor
is ccc. Hence cardinals and cofinalities through $\lambda$
are preserved and all nice real names can again be taken in
$L$. The set $B_0$ of pairs of nice real names and conditions
has size $\lambda$ in $L$.

Apply Lemma 1 of the ordinary note with $\mathcal A_i$
taken over $V_i$. After restricting rows to $J$ and permuting
the countably many labels outside $K$ into a fixed countable
set, there are at most $\mu$ types of pairs in $L$ because
$\mu^\omega=\mu$ there. The membership table on these types
has length at most $\mu$ and so already belongs to a high
prefix. Likewise every subset of $\mu$ in $W$ has a low
name mentioning at most $\mu$ conditions, hence supported
by some initial segments below $\lambda$. Thus
$$
          U=\mathcal P(R)^N=\bigcup_{i<\lambda}U_i,\qquad
          \mathcal P(\mu)^W=\mathcal P(\mu)^N .
$$

For coding real images, enlarge $K$ to contain every label
below $\mu$. The map
$$
                      j:\mu\to R,\qquad j(\eta)=g_\eta
$$
is then fixed on names by $\Gamma(K,J)$ and is injective
by genericity. It belongs to $N$. In particular its range
and the wellorder carried by it are coded by an element
of $U$. Use $j$ in Lemma 2 of the ordinary note to encode
a countable list of ordinals below $\mu$ by a countable list
of reals. This is needed for changed source positions in $K$
and row indices in $J$, written using fixed constructible
injections $K,J\to\mu$. The graph name for the decoder is
formed by taking all the same constructible instructions as
there and using the corresponding $g_\eta$ names for these
ordinal tags. Equal tags imply equal indices. Each left motion
from $\Gamma(K,J)$ fixes every tag and acts on the remaining
slot labels and masks exactly as in that proof. Thus the
decoder graph remains hereditarily supported. It is still
coded by a subset of $R^2$. Each orbit is a real image by
a map coded in $U$.

Lemma 3 of the ordinary note applies verbatim with
$\nu$ colors. The residual support sets are countable,
and restrictions of $c$ to any countable constructible
set of cells belong to $L$ by the three successive
countable-closure calculations before the Cohen factor.
One fresh row outside $J$ is available since $|J|<\lambda$.
All the ambient models agree on $\omega_1$ with $L$.
The proof therefore gives no free ultrafilter in $N$ on
any quotient of $R$.

## 4. Invariant predicates and the final model

There need not be a constructible injection $\mu\to R$.
To ensure invariance of the fixed predicates, allow *all*
presentations in $U$ of a wellordered subset of $R$ of
type $\mu$. A marked subset of such a presentation codes
a subset of $\mu$. Each set of ordinals so decoded lies
in $N$. For ordinal arguments below $\lambda$ use any
wellorder on a subset of the indicated presentation.
These codes are available at type two, and equivalent
ordinal presentations are treated identically.

Define $A_0$ as in §5 of the ordinary note with these changes.

1. Include the sequence $(U_i)$ at all presentations of
   its indices. Include also the membership relation for
   $(a_\xi:\xi<\lambda)$ using all presentations of its
   ordinal arguments.
2. For the argument $z$ of the orbit table, use a marked
   presentation of $\mu$ as above. Require that the decoded
   subset of $\mu$ belong to $V_*$. For a valid high subset
   recover the same $\lambda$-list of supported names by
   the decoder of §2 and include their full orbits. Use the
   empty default off this domain.

All these tests have low names invariant under $\Gamma$.
For example take every possible supported membership name
from $\bigcup_i\mathcal A_i$ for the presenting arguments,
and put in the conditions forcing the order-type and marked
subset tests against given ground ordinals or subsets of
$\mu$ in $V_*$. The name families are closed under the
group, the tests respect the action, and the outputs are
whole orbits. Thus the graph is invariant with hereditary
support. The same constructions are invariant under high
motions fixing $V_0$, since they use just the low forcing and
its forcing relation, the fixed family $(a_\xi)$, the high
prefixes as classes, and $V_*$ as a class.

Put $M=L(U,A_0)$. It contains the map $j$ of §3 as the
increasing enumeration of the wellordered subset of $R$
coded in $U$, without needing to name $j$ in $A_0$.
Thus $\mathcal P(\mu)^W\subseteq M$ by coding subsets of
$\mu$ on the range of $j$ in $N$. All ordinals below
$\lambda$ inject into $R$ in $M$ by composing a constructible
injection into $\mu$ with $j$. Every map $R\to\mathrm{Ord}$
in $N$ has range size at most $\mu$ in $W$ by the same
type count as in §3. Hence $h(R)=\ell(R)=\lambda$ in $M$.
Cardinals and cofinalities through $\lambda$ agree between
$L$ and $W$, so they agree in $M$ as well.

The remaining verification in §§5–6 of the ordinary note
uses the following substitutions.

* A bounded initial segment of an evaluated list of names,
  of length $\delta<\lambda$, is fixed by one common support.
  Code its membership diagram using $j$ after a constructible
  injection $\delta\to\mu$. Consequently the argument for
  $M^{<\lambda}\subseteq M$ in $W$ is unchanged. In the use
  of Jensen covering, $\mu$ need only be an uncountable
  cardinal. A constructible cover of size $\mu$ in $L[v]$
  has order type below $\lambda$, regardless of the
  cofinality of $\mu$.
* The high prefix forcing tables of §6 there use the fixed
  family $(a_\xi)$ from $V_0$, which is available in $M$ by
  $A_0$. The name for $j$ is not needed in these tables.
  In the low restriction argument bound $K,J$ by initial
  segments below $\lambda$. The restricted order has size
  at most $\mu$ by $\mu^\omega=\mu$ in $L$. Use $j$ to code
  the restricted filter, the high table code and the bounds
  by one member of $U$.
* In bounding the order of definable traces, the name set
  $\mathcal A_i$ still has an enumeration in length $\lambda$
  in $V_{i+1}$. Its corresponding $\lambda$-list is coded by
  a subset of $\mu$ over the fixed family in $V_{i+2}$.
  Every wellorder on part of $\lambda$ from a high prefix is
  likewise recoverable in $M$. Thus the same calculation
  gives the required order bound below $(\lambda^+)^M$.

This proves all five clauses and $\mathrm{DC}_{<\lambda}$.
For the upper bound, passing first to the inner model with the
specified predicate and then to the preserving extension in
the fixed-type theorem does not change any relation on $R$.
Wellorders and prewellorders on $R$ therefore give the same
$h(R)$ and $\ell(R)$ in all three models. Every relation on
any ordinal below $\lambda$ can be coded by a relation on
$R$ via an individual injection into $R$. Thus all cardinals
and cofinalities below $\lambda$ agree, and regularity of
$\lambda$ follows in each model from the history axiom.
The inner class $L$ remains the same. These observations
justify the added base axioms in the theorem.

## 5. Exclusion of a predecessor of countable cofinality

**Proposition.** In $\mathrm{ZF}$ suppose
$\omega_1^L=\omega_1$, $\mu$ is an uncountable cardinal of
cofinality $\omega$, and $\mu$ injects into $R$. Then
$\mu^+$ also injects into $R$.

**Proof.** Fix a cofinal sequence $s:\omega\to\mu$ and put
$\beta=(\mu^+)^L$. We first show $\beta=\mu^+$. Otherwise
$\beta<\mu^+$ and we can code an injection $r:\beta\to\mu$
by a set of ordinals. Work in $L[s,r]$. There $\mu$ is
still a cardinal and is singular. Since $\beta$ has size
$\mu$ there and its cofinality is regular, it has a cofinal
subset of size strictly below $\mu$. Adjoin $\omega_1$ to
that subset. Jensen covering applies in $L[s,r]$ by
$\omega_1^L=\omega_1$, and yields a constructible cover
of size below $\mu$ in $L[s,r]$. Its intersection with
$\beta$ is cofinal in $\beta$, yet has order type below
$\mu$, contradicting regularity of $\beta$ in $L$.

It follows that $(\mu^+)^{L[s]}=\mu^+$. In $L[s]$ König's
theorem gives $\mu^\omega>\mu$ since $\mu$ has countable
cofinality. Thus there is an injection $\mu^+\to\mu^\omega$.
The given injection $\mu\to R$ and the pairing of countably
many reals into one now give an injection $\mu^+\to R$.
$\square$

In particular $h(R)=\mu^+$ is impossible under these hypotheses.
The argument uses agreement of $\omega_1$, with no hypothesis
on agreement of $\omega_2$.
