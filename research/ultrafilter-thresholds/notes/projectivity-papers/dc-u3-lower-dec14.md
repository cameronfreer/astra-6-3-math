# The sharp lower bound for type-two conservation over dependent choice

Take $R=2^\omega$, $\nu=\omega_1$ and $\kappa=\nu^+$. Use type
zero for natural numbers, type one for reals and type two for sets
of reals. Write $\mathsf U_j$ for a free ultrafilter on $V_{\omega+j}$.
Thus $\mathsf U_3$ asks for one on $\mathcal P(\mathcal P(R))$.

**Theorem.** Assuming consistency of $\mathrm{ZF}$, there is a
sentence
$$
               \exists A\subseteq R\ \forall B\subseteq R\
                                  \varphi(A,B)
$$
with projective matrix, consistent with $\mathrm{ZF}+\mathrm{DC}$
and implying $\neg\mathsf U_3$ over $\mathrm{ZF}$.

Together with [the upper bound](u4-dc-fixed-dec14.md) this gives
the least rank $4$ for $\Pi^2_2$ conservation over
$\mathrm{ZF}+\mathrm{DC}$. For purely projective sentences the
least rank over this base is already $0$, as explained in
[the lower-rank note](dc-u2-lower-dec14.md).

## 1. The sentence

The predicate $A$ codes a sequence $(R_i:i<\nu)$ of sets of reals,
a map $D:R\to\mathcal P(\nu)$ and a family
$$
        F(y,i,\xi)\subseteq R\qquad(y\in R,\ i<\nu,\ \xi<\kappa).
$$
Require the following.

1. $\omega_1=\omega_1^L$.
2. The $R_i$ cover $R$, and for each $i$ some real $x$ satisfies
   $R_i\subseteq L[x]$.
3. $D$ maps onto $\mathcal P(\nu)$.
4. No $B\subseteq R$ is a nice choice set, meaning one invariant
   under finite changes and containing exactly one of $x$ and its
   complement for each $x\in R$.
5. For every $B\subseteq R$ there is a **single real** $y$ such that
   $$
           \forall j<\nu\ \exists i<\nu\ \exists\xi<\kappa
                    \quad B\cap R_j=F(y,i,\xi).
                  \tag{1}
   $$

Here are the syntax details, including the interpretation in ZF.
Code finite tuples of reals by reals with tags distinguishing
predicates. Present a countable ordinal by a real coding a
wellordering of a subset of $\omega$. For a linear order on
such a domain the absence of an infinite descending sequence
suffices, since in a bad subset one can recursively use the least
integer for the next point. Isomorphism is witnessed by a real.
Clause 1 says that every such code is isomorphic to a constructible
one. Membership of a real in $L[x]$ is projective via a countable
wellfounded diagram of a relative level, by condensation there.

Use codes for $\alpha<\nu$ in testing $\alpha\in D(y)$, and require
all ordinal arguments to be independent of representatives.
For surjectivity require for each $B\subseteq R$ constant on
isomorphism classes of valid codes that some $D(y)$ agree with
$B$ on these codes. This deals with the entire power set of $\nu$.
For clarity include in $A$ a further decoder $r\mapsto(S_r,E_r)$
of subsets of $\nu$ and binary relations on $\nu$, requiring
surjectivity onto pairs by the identical tagged test. This
decoder exists given $D$, by constructible pairing.

Represent $\xi<\kappa$ by a wellordering of some $S_r$ by $E_r$.
A graph witnessing isomorphism is another decoded binary relation.
To test wellfoundedness of a linear order on $S_r$, test absence
of a real coding a descending sequence of countable ordinal
codes. A bad subset permits a descending sequence by choosing
the least ordinal at each step, and clause 1 gives a sequence of
first constructible codes without invoking any choice. Conversely
such a coded sequence contradicts wellfoundedness. These orders
represent exactly the ordinals below $\kappa$.

Require $F$ to be independent of isomorphic codes. In (1) quantify
only over real codes, testing equality at all reals. All checks
apart from universality over $B$ in clauses 3–5 use just integers
and reals. The universal tests combine by conjunction with the
same variable. The auxiliary decoder uses disjoint tags for the
two parts. This proves the stated complexity.

## 2. The exclusion argument

Call an ordinal-indexed union of individually wellorderable sets
a wellordered union. A sequence of wellorderings is unnecessary.

**Lemma.** Under clauses 1–3, $\kappa^\nu$ is a wellordered union.

**Proof.** For $u:\nu\to\kappa$ work in $L[u]$, using ordinal
pairing to code the graph. We have $\omega_1^{L[u]}=\omega_1^L$,
so $0^\#$ does not exist there. Jensen covering gives a
constructible cover of $\nu\cup\operatorname{ran}(u)$ of
$L[u]$-size $\nu$. Intersect it with $\kappa$ to obtain a
constructible $C\subseteq\kappa$ containing $\operatorname{ran}(u)$
with $\operatorname{ot}(C)<\kappa$. The bound follows from the
injection into $\nu$ in $L[u]$. See Jech,
[Set Theory, Chapter 18](https://fa.ewi.tudelft.nl/~hart/onderwijs/set_theory/Jech/18-large_cardinals_and_L.pdf),
Corollary 18.3 and Theorem 18.30.

For each such $C$ and $i<\nu$ take the image on $R_i$ of the
following partial decoding map. Use the subset of $\nu$ supplied
by $D$ to code a wellorder on part of $\nu$ isomorphic to $C$
and a $\nu$-sequence of points of its domain, using constructible
pairing. Transport the sequence to $C$ by the unique isomorphism.
Every $u$ has such a code, by choosing just one presentation of
its $C$, taking preimages of the entries and applying surjectivity
of $D$. Each image is wellorderable since $R_i$ is. The possible
$C$ are wellordered in $L$. This proves the lemma. $\square$

**Corollary.** $\mathcal P(R)$ is a wellordered union.

**Proof.** Fix a constructible pairing of $\nu\times\kappa$ into
$\kappa$, which exists since $\kappa$ is a cardinal of $L$.
For a fixed $B$ and a witness $y$ of (1) take for each $j$
the least paired index working there. This gives $u:\nu\to\kappa$.
The pair $(y,u)$ recovers $B$ by taking the union of the indicated
$F$ values. Hence $\mathcal P(R)$ is covered by the images of
$R_i\times T$, where $T$ ranges over the pieces in the lemma.
Each product is individually wellorderable, and the index set
is wellorderable. $\square$

By clause 4 there is no free ultrafilter on $\omega$, since
any such ultrafilter is itself a nice choice set. Thus every
ultrafilter is countably complete. Otherwise the first failed
test in a sequence of measure-one sets gives a free pushforward
to $\omega$ after restriction to the positive set where some
test fails.

Clause 1 precludes a countably complete free ultrafilter on
any ordinal. Take its trace on the constructible subsets of
its carrier and code the trace by a set of ordinals $S$ using
the constructible wellorder. In $L[S]$ each countable sequence
of trace members has nonempty intersection by ambient countable
completeness. The ultrapower of $L$ by the trace using its
constructible functions is wellfounded by this property and
choice in $L[S]$. It is set-like since representatives below
a fixed class can be bounded in rank after replacing values
on a null set. Łoś's theorem uses the constructible wellorder.
The collapse has all ordinals and satisfies $V=L$, hence is
$L$. The identity class gives nontriviality of the embedding.
Kunen's theorem yields $0^\#$ in $L[S]$, contradicting
$\omega_1^{L[S]}=\omega_1^L$. See Jech, Chapter 18, Theorem
18.20 and Corollary 18.3, or [the cardinal note, §10](anonymous-cardinals-dec14.md).

Now let $U$ be a free ultrafilter on $\mathcal P(\mathcal P(R))$.
Put
$$
           B_*=\{b\subseteq R:\{Y:b\in Y\}\in U\}.
$$
Almost every $Y$ differs from $B_*$. Push forward by the first
piece in the corollary meeting $Y\triangle B_*$. This concentrates
on one index. Fix a wellorder of that one piece and push forward
by its least point of disagreement, using defaults off the
measure-one domains. This pushforward also concentrates on one
point, contrary to the definition of $B_*$. Thus $\neg\mathsf U_3$.

## 3. A full iteration over the constructible universe

Start in $L$ with $\nu=\omega_1^L$. Take a countable-support
iteration of length $\nu$, grouping iterands $2\cdot i$ and
$2\cdot i+1$ into row $i<\nu$. Let $M_i$ denote the full indexed
extension before row $i$ and $W$ the full final extension.
The iteration takes place in the usual choice setting.

The first iterand of the row consists of countable partial
functions from $\nu$ to $\mathcal P(\nu)^{M_i}$, ordered by
extension. The generic map is onto that set. This order is
countably closed and weakly homogeneous by domain permutations.

Fix in $L$ a sequence of $\nu$ pairwise almost disjoint infinite
subsets $d_\xi$ of $\omega$, for example the initial segments
of distinct constructible reals. In the postcollapse model take
the finite-support product of a single Cohen forcing and
$$
       \operatorname{AD}(S)_{n},
           \qquad (S,n)\in\mathcal P(\nu)\times\omega,
$$
using the entire power set in that postcollapse model. The order
$\operatorname{AD}(S)$ adds a real $c$ with
$$
             \xi\in S\quad\Longleftrightarrow\quad
                       |c\cap d_\xi|<\omega .
                  \tag{2}
$$
Use finite binary stems and finite sets of indices from $S$.
Extensions lengthen the stem and enlarge the restraints, adding
no further ones on the restrained sets. One can always restrain
any given member of $S$, and outside $S$ arbitrarily many
further hits are dense by almost disjointness. Each order is
$\sigma$-centered by stems. The finite-support product is ccc
by the finite $\Delta$-system lemma and matching stems on the
common root. It is weakly homogeneous by independent permutations
of the copies $n$ for each $S$ and bit flips on the Cohen
component. Write $x_i$ for the separate Cohen real of row $i$.

Each iterand is definable in its current model from ordinals
and the fixed constructible family. In particular its definition
does not remember the presentation of any earlier generic.
Both types of iterands are proper. By the countable-support
iteration theorem the whole iteration is proper and preserves
$\nu$. See Jech, [Set Theory, Chapter 31](https://fa.ewi.tudelft.nl/~hart/onderwijs/set_theory/Jech/31-proper_forcing.pdf),
Theorems 31.7 and 31.15 and Examples 31.12–13.

All reals of $W$ occur in some $M_i$. Given a name and a
condition take a countable elementary submodel containing
them and a master condition below the given condition. Each
bit is read below the master from the countably many members
in the submodel of a chosen maximal antichain deciding the bit.
The supports of these conditions have countable union, hence
are bounded in $\nu$. Completeness of the prefix embeddings
gives a name for the same real below the master in a bounded
prefix. This argument is dense.

### Homogeneity relative to initial stages

Work with the actual ground-model iteration $P_\eta$. A motion
of a prefix lifts through later stages preserving the names
of the sets of reals of every prefix. Moreover for $p,q$ with
compatible projections to $P_\xi$ one can fix $P_\xi$ pointwise
and move $p$ to be compatible with $q$.

To see this suppose a coherent motion $e_\eta$ has been defined
up to stage $\eta$ and $r_\eta$ is below both
$e_\eta(p\restriction\eta)$ and $q\restriction\eta$. Start
with the identity up to $\xi$ and a common strengthening there.
The motion preserves the next poset name up to forced equality
since the definition is absolute under reindexing of the
earlier generic. Choose a name for a next-order automorphism
which, under $r_\eta$, sends the transformed $p(\eta)$ to
a condition compatible with $q(\eta)$. This uses the explicit
weak homogeneity above and the maximum principle in the choice
ground. Outside the cone use any automorphism. Act on component
names by the earlier motion followed by this named automorphism,
and extend $r_\eta$ with a name for a common strengthening.
Where both coordinates are trivial take the identity and the
top. At limits use the coherent actions coordinatewise. The
motion and its inverse preserve countable supports. The common
extension has support contained in that of the initial
strengthening together with those of the two conditions.

Formally one may take as allowed component names equivalence
classes, under equality forced by the top of the prefix, of
names forced by that top to be members of the next order.
These form a set using maximal antichains mixing names from
the domain of a fixed name of the order. Names needed only
below a condition can be completed by the top elsewhere.
The action on classes is well-defined and invertible. This
is the usual coherent automorphism argument for homogeneous
iterations, as in Dobrinen and Friedman, [Homogeneous iteration
and measure one covering relative to HOD](https://www.logic.univie.ac.at/~dsyfriedman/papers/joint.natasha.homog.pdf),
Lemma 4. Every prefix generic and its image generate the
identical prefix extension, hence identical sets of reals there.

Consequently for assertions involving only the sets of reals
of the prefixes, the final set of reals, ordinals and parameters
from $M_i$, opposite decisions have incompatible projections
to $P_{2\cdot i}$. A subset of an ordinal defined by such
assertions therefore has a prefix name. Explicitly include
$(\check\gamma,p\restriction(2\cdot i))$ whenever $p$ forces
the assertion at $\gamma$. A false positive would give opposite
decisions with compatible projections. A true membership has
a witness by the truth lemma.

## 4. Passing to the inner model

Write $R=R^W$, $R_i=R^{M_i}$ and $\vec R=(R_i:i<\nu)$. In
$W$ take
$$
                        M=L(R,\vec R),
$$
using the transitive closure of the parameters. Every real of
$W$ belongs to $M$, and $M$ has $\omega_1^L=\omega_1=\nu$.
It satisfies dependent choice. Each object is definable there
from $R,\vec R$, ordinal data and a single further real by
induction on the relative hierarchy. Use definitions over set
levels, ordered by least ordinal bounds and a fixed wellordering
of the finite syntax and ordinal data. In $W$, for a serial
relation in $M$ and a given starting point, recursively take
the least description code admitting some real parameter for
an allowed successor and choose such a parameter. The sequence
of real parameters is coded by one real and hence belongs to
$M$. Recomputing the least descriptions in $M$ reconstructs
the dependent sequence. The set-level uniqueness tests are
absolute.

Every $S\subseteq\nu$ in $M$ belongs to some $M_i$. Its
definition uses a real in a bounded prefix, and relative
homogeneity in §3 applies to that definition relativized
to $L(R,\vec R)$. In the second iterand of row $i$, (2)
therefore supplies a real coding $S$. Thus (2), read as a
decoding function on arbitrary reals, gives a surjection
$D:R\to\mathcal P(\nu)$ in $M$.

For each $i$ the postcollapse model of that row has an
enumeration of $R_i$ of length $\nu$, by the collapse of
$\mathcal P(\nu)^{M_i}$. Encode its bits by a subset of
$\nu$ using constructible pairing, and use the second
iterand to code this subset by a real $c$. The enumeration
is recovered in $L[c]$ by (2). Hence $M$ sees both
$R_i\subseteq L[c]$ and $|R_i|\le\nu$. No simultaneous
choice of the reals $c$ is required.

There is no nice choice set in $M$. Suppose $B$ were one
and fix a description over a set level from the two bases,
ordinals and one real from $M_i$. Take a condition forcing
niceness and a definite answer to $x_i\in B$. Strengthen
its prefix before the second iterand of row $i$ to decide
the finite Cohen string in that component. In that iterand
flip every bit of $x_i$ after the finite string. This fixes
the chosen component below the strengthened prefix and sends
$x_i$ to a real agreeing modulo finite with its complement.
Extend the motion through later stages by the recursion of
§3, making the transformed condition compatible with the
original one. The defining parameters are fixed. A common
strengthening forces the same answer for $x_i$ and the
transformed real, contrary to niceness. This proves clause 4.

## 5. Coding the simultaneous trace test

Work now in $M$. A uniform partial decoding from $R$ covers
all $T\subseteq R$ of size at most $\nu$. Use $D$ and
constructible pairing to code a domain contained in $\nu$
and a binary table on that domain times $\omega$, and take
the set of real rows of the table. Write $\mathcal T_i$
for the outputs on $R_i$. Each $\mathcal T_i$ has size at
most $\nu$, and they cover all the indicated sets $T$.

For fixed $y\in R$ wellorder the objects definable over
set levels of $L(R,\vec R)$ from the two bases, $y$ and
ordinal data, using their least description codes. Restrict
this wellorder separately to the definable members of each
$\mathcal T_i$. Its order type there is strictly below
$\kappa$, since $\mathcal T_i$ has size at most $\nu$.
Let $F(y,i,\xi)$ be the object at position $\xi$ in this
order, with the empty set as default for missing positions.
The definition is uniform by set-level satisfaction, giving
the required tables inside $M$ by Separation and Replacement.
There is no truth predicate for the whole universe.

Given $B\subseteq R$ in $M$, take a single real $y$ from
its description. For each $j$, $B\cap R_j$ has size at most
$\nu$, and it is definable from the same data together with
$j$. In a larger set level one can use the earlier definition
via satisfaction for that level and form this intersection.
It therefore occurs in the corresponding restricted order
for some $\mathcal T_i$. This proves (1). The auxiliary
surjective decoder is obtained from $D$ by pairing. All the
fields of $A$ are now available in $M$, which witnesses
the stated consistency. $\square$

The auxiliary predicate $A$ stores these restricted orders
uniformly. Its universal test asks for one real working
across all traces, which is stronger than merely asking for
a wellorderable cover of $R$.
