# The sets of ordinals of the strong-history countermodels

Use the models of the [spectrum theorem](dc-ell-spectrum-dec14.md),
including the [successor variant](dc-ell-successors-dec14.md)
and the [original $\omega_2$ model](dc-ell-real-free-dec14.md).
Retain their notation. The high choice prefixes are $V_i$,
$i<\lambda$, their union forcing extension is $V_*$, the
low product generic is $G=(c,g)$, the ambient choice model is
$W=V_*[G]$, and the lower-bound model is $M=L(U,A_0)$.
For initial segments $K,J$ of $\lambda$ of length below
$\lambda$, write $G_{K,J}$ for the generic on the coordinates
$$
                   (J\times K,\quad K\times\omega)
$$
of the color and Cohen orders respectively.

**Theorem.** For each ordinal $\tau$,
$$
        \mathcal P(\tau)^M
          =\bigcup_{i,K,J}\mathcal P(\tau)^{V_i[G_{K,J}]} .
                         \tag{1}
$$
There is a set of reals in $M$ outside $L(\mathcal P(\mathrm{Ord}))^M$
which misses every finite level of the $\infty$-projective
hierarchy in $M$. In fact it is not definable over the
structure of the ordinals and all their subsets even with
ordinal and ordinal-set parameters. Moreover the least
surjective Kinna--Wagner level in $M$ is two, and the
least injective one is three.

The point of (1) is that every individual bounded high
prefix is recoverable in $M$. One does not need the general
assertion that an iteration at an inverse limit is generated
by the individual coordinate generics.

## 1. Smallness of the high prefix orders at later stages

In the prepared versions, $V_0$ is obtained from $L$ by
adjoining the array of $\lambda$ many subsets of $\omega_1$
from the initial countably closed forcing. The almost disjoint
family in $A_0$ recovers the array by decoding the initial
segments in each of its entries and taking their union. The
ordinal presentations used in $A_0$ give the family itself
in $M$, since every ordinal below $\lambda$ has at least one
presentation there and all presentations give the same bits.
It follows that $V_0\subseteq M$. In the original version
$V_0=L$ and this inclusion is automatic.

For every $i<\lambda$ we have
$$
                      \mathcal P(\lambda)^{V_i}\subseteq M.
                         \tag{2}
$$
Indeed the next high row provides a subset of $\omega_1$
coding a column enumerating the old subsets of $\lambda$.
That subset belongs to $M$ by the low preservation and tagging
arguments of the spectrum proof. The decoding family is also
present, and one may use the particular ordinal index of the
desired value as a parameter. This proves (2).

Present the high iteration in $V_0$ with top-total names at
each component modulo equality forced by the top of its
preceding prefix. Use the bit-decision tables below as the
actual representatives, retaining only tables for legal values.
This gives a set at each step without forming a set of all
names of arbitrary rank. Use $\mathbb H_\beta$ for the initial
iteration through the components of index $<\beta$, counting
even and odd components separately. There are two components
per row, so the full length is $\lambda$. Each component
value has a presentation by a subset of $\lambda$ using
a fixed coding in $V_0$. For the even part record the
domain of the partial function together with its membership
table. For the odd part record the affected positions, stem
lengths, stem bits and restraints.

**Lemma.** For each $\beta<\lambda$ there is $s<\lambda$
with $|\mathbb H_\beta|^{V_s}\le\lambda$.

**Proof.** Use induction. At zero this holds in $V_0$.
For the successor step, the name of the component at
$\beta$ is determined up to top-forced equality by the set
$$
 \{(p,\xi):p\in\mathbb H_\beta,\ \xi<\lambda,\
       p\Vdash \xi\text{ belongs to the component code}\}.
$$
Indeed different names have some condition forcing a
different bit, after a further decision of its index if
needed. Thus a condition of $\mathbb H_{\beta+1}$ is
coded by a condition of $\mathbb H_\beta$ and such a
table in $V_0$. A domain tag can be added if trivial entries
are explicitly retained. If $|\mathbb H_\beta|\le\lambda$
in $V_s$, these pairs inject there into $\mathcal P(\lambda)$.
The next row enumerates this power set in length $\lambda$,
so the required bound holds in $V_{s+1}$.

At a limit $\beta<\lambda$ take a common $s<\lambda$
above all earlier bounds. These bounds may be given in
$V_0$ by the recursion starting at zero, adding one at
successors and adding one to the supremum at limits, so
regularity in $V_0$ suffices. In $V_s$ choose injections of
all earlier orders into $\lambda$ simultaneously. A condition
is determined by its proper initial segments, hence the
limit order injects into $\lambda^\beta$ there, and therefore
into $\mathcal P(\lambda)$. The bound follows in $V_{s+1}$.
$\square$

Fix $i<\lambda$ and a wellordering in $V_0$ of the order
$\mathbb H_{2\cdot i}$ of the high prefix through row $i$
excluded. At a stage $V_s$ with $s\ge i$ large enough by
the lemma, present this wellordering on a subset of
$\lambda$ and mark exactly the positions of the actual
high prefix filter $H_i$. This presentation, with the
marking, is coded by one subset of $\lambda$ in $V_s$.
By (2) it belongs to $M$. The original ground wellordering
belongs to $M$ since $V_0\subseteq M$. The unique order
isomorphism recovers $H_i$ in $M$. Consequently
$$
                            V_i\subseteq M
                                 \qquad(i<\lambda).
                       \tag{3}
$$

## 2. Bounded determination in both directions

Each low restricted order at $(K,J)$ has constructible
size below $\lambda$. Indeed its conditions are countable
data on a fixed collection of fewer than $\lambda$ possible
entries in $L$, and $(|\alpha|^\omega)^L<\lambda$ for
$\alpha<\lambda$. Its filter $G_{K,J}$ is therefore coded
by a subset of some $\delta<\lambda$ in $W$. Every such
subset lies in $M$ by the protected Cohen tags. The order
is a factor of the full product by restriction and union,
and is the same in the high prefixes. By (3) this proves
$V_i[G_{K,J}]\subseteq M$.

For the other inclusion fix $b\subseteq\tau$ in $M$.
Give it a relative set-level definition from $U,A_0$,
ordinals and a single $y\in U$. Use a low supported name
for $y$ in $V_i$ and enlarge its support to initial segments
$K,J$. The positive membership decisions for $b$ as a
table on $\tau$ and the low forcing belong to $V_i$ by
the high homogeneity calculation (2) in §6 of the ordinary
note. Here the ordinal $\tau$ may be arbitrarily large.
The restriction calculation (3) there shows that the
subtable on the restricted low order suffices. Its evaluation
on $G_{K,J}$ belongs to $V_i[G_{K,J}]$ and gives $b$ by
the forcing theorem. This proves (1). The argument also
gives a particular name from $V_i$ on this restricted order
for any individual ordinal-set parameter under consideration.

## 3. A change of two columns

Let
$$
                     Z=\bigcup_{a<\lambda}(g_a\oplus R^L).
$$
Its low name is invariant under the old group $\Gamma$,
since the label permutations and constructible masks
preserve the displayed union. It is hereditarily supported,
so $Z\in U$ and $Z\in M$.

Choose distinct $a,b<\lambda$ and use the automorphism on
the low product which replaces $g_a$ by $g_a\oplus g_b$
and leaves all other columns and the color array unchanged.
Formally one can use the dense order in which the finite
Cohen domains at $a,b$ agree, and replace the indicated
bits by their exclusive-or. The transformation is its own
inverse. Write $G'$ for the resulting generic. It gives
the same full ambient extension $W$. Construct $M'$ from
$G'$ by the same definitions as $M$.

For every $K$ containing $a,b$ the two restricted extensions
$V_i[G_{K,J}]$ and $V_i[G'_{K,J}]$ coincide. Such $K$ are
cofinal among the initial segments in (1), and the smaller
extensions are contained in the larger ones along this
increase. Therefore the models $M,M'$ have exactly the
same sets of ordinals, and thus the same structure of
ordinals and ordinal sets. In contrast
$$
                     Z(G)\ne Z(G').
$$
For example $g_a$ belongs to the former and not the latter.
Its difference from every unchanged distinct column is
nonconstructible by the mutual Cohen genericity, and its
difference from the new column at $a$ is $g_b$.

Suppose a fixed formula over the ordinal-set structure defined
$Z$ in $M$ from finitely many ordinal and ordinal-set parameters.
For each ordinal-set parameter fix a restricted name as above,
and increase $K,J$ to cover these finitely many restrictions.
In the full low forcing over $V_*$ take a condition $p\in G$
forcing that the formula gives exactly the set $Z$ in the
indicated model, using these names. For a fixed formula this
is a first-order assertion by relativization. Choose $a,b$
outside $K$ and the labels used in $p$. Then $p\in G'$ and
the parameter names have the same values at both generics.
The structures also agree, so the two versions of $Z$ must
be equal, a contradiction.

The same argument applies to $L(\mathcal P(\mathrm{Ord}))$.
Its levels agree in $M,M'$ since they use the same ordinal
sets, and every individual object at a level has a relative
construction from ordinal data and finitely many ordinal-set
parameters. Equivalently one may evaluate a fixed finite
definition term over the common set levels. If $Z$ belonged
to this inner universe, taking a condition forcing that
particular construction of $Z$ would give the same contradiction.

Finally, any wellorderable Boolean syntax and its ranks can
be presented by ordinal sets. Its evaluation is absolute by
wellfounded recursion. Projection and complementation at
each subsequent finite level are absolute for the two models
on ordinal-set arguments, since all the witness domains
$\mathcal P(\eta)$ agree. A purported code for $Z$ can
therefore be treated by exactly the same two-column change.
This proves the theorem. $\square$

## 4. Exact surjective Kinna--Wagner level

Write $\mathrm{KWP}_n^*$ for the assertion that every nonempty
set is a surjective image of $\mathcal P^n(\gamma)$ for some
ordinal $\gamma$.

**Proposition.** $M\models\mathrm{KWP}_2^*
                    +\neg\mathrm{KWP}_1^*$.

**Proof.** Since $M=L(U,A_0)$, every nonempty set is an image
of $\delta\times U$ for an ordinal $\delta$, by bounding the
least definition templates of its elements. The finite base
parameters beyond $U,A_0$ are coded by a single element of
$U=\mathcal P^2(\omega)$. Tagging an index below $\delta$
and such an element in a single member of $\mathcal P^2(\gamma)$
for an appropriate ordinal $\gamma$ gives the upper bound.

For the lower bound suppose a map $f:\mathcal P(\tau)^M\to U$
in $M$ is surjective. Since $M\subseteq N$, a low name for $f$
is fixed by $\Gamma(K,J)$ for some bounded initial segments.
Choose $t\notin J$ and put
$$
               B_t=\bigcup_{\substack{i<\lambda\\c_t(i)=0}}
                                    (g_i\oplus R^L).
$$
Its canonical name is fixed by the subgroup protecting row $t$,
so $B_t\in U$. Take $s\subseteq\tau$ in $M$ with $f(s)=B_t$.
By (1) fix for $s$ a low name over a restricted product on
$(K_s,J_s)$, with parameters in a high prefix. Take $p\in G$
forcing that the displayed name for $f$ is a function and its
value on this name for $s$ is $B_t$. This statement requires
no agreement on the full power set of $\tau$ between $M$
and $W$.

Choose $i$ outside $K\cup K_s$ and all labels mentioned in
$p$. Apply the motion which transposes colors zero and one
at the single cell $(t,i)$ and changes nothing else. It fixes
$p$, the name for $f$, and the restricted name for $s$.
Consequently $p$ forces the two versions of $B_t$ equal.
But a condition extending $p$ by $c_t(i)=0$ forces them to
differ on $g_i$, as the constructible-mask orbits of distinct
Cohen columns are disjoint. This contradiction proves the
lower bound. $\square$

In particular the witnessing models do not have the form
$L(A,\mathcal P(\gamma))$ for any
$A\subseteq\mathcal P(\gamma)$. Such a presentation would
give the surjective level one by the same template argument.

## 5. Exact injective Kinna--Wagner level

Write $\mathrm{KWP}_n$ for the assertion that every set
injects into $\mathcal P^n(\gamma)$ for some ordinal $\gamma$.

**Proposition.** The model $M$ satisfies
$\mathrm{KWP}_3+\neg\mathrm{KWP}_2$. In fact a family of
pairs of elements of $\mathcal P(U)$ has no choice function.

**Proof.** The level-three upper bound follows from the
surjective level two by taking the whole preimage of each
point. For the lower bound the set
$$
      \mathcal Y=\{r\oplus R^L:r\in Z\}
             =\{Y_i:i<\lambda\},\qquad Y_i=g_i\oplus R^L ,
$$
belongs to $M$ by the first description. The second is
notation in the outer model. These sets are nonempty and
pairwise disjoint. In $M$ consider all $B\in U$ which are
unions of members of $\mathcal Y$. For each such $B$ and
$e=0,1$ put
$$
       C_B^e=\{ B\mathbin{\triangle}\bigcup F:
                F\subseteq\mathcal Y\text{ finite},
                    \ |F|\equiv e\pmod 2\}.
$$
These are disjoint nonempty members of $\mathcal P(U)$.
Let $\mathcal D$ be the family of unordered pairs
$\{C_B^0,C_B^1\}$ for all such $B$, and let
$X=\bigcup\mathcal D$. Both sets are in $M$ by Separation
and Replacement. Changing $B$ by a single column $Y_i$
interchanges the two sides, since symmetric difference
of a finite subfamily with $\{Y_i\}$ reverses its parity.

Suppose $f:X\to\mathcal P^2(\gamma)$ is injective in $M$.
As in §4 fix a supported name for $f$ and a row $t$ outside
its row support. Use $B_t$ from §4. There is an
$s\subseteq\gamma$ in $M$ with
$$
                 s\in f(C_{B_t}^e)\setminus f(C_{B_t}^{1-e})
$$
for one of the two $e$. Choose a restricted name for $s$
by (1), and take a condition $p\in G$ forcing that the name
for $f$ is a function and the displayed assertion holds.
The names for $C_{B_t}^e$ can be formed by ranging over all
finite sets of column indices. This agrees exactly with the
internal definition, since all finite subfamilies of
$\mathcal Y$ are present in $M$.

Take a fresh label $i$ outside the restricted columns of $s$
and the labels used by $p$. Apply the single-cell transposition
of colors zero and one at $(t,i)$. It fixes $p,f,s$ on names.
Below $p$ extended by $c_t(i)=0$, the moved name for $B_t$
is the old value changed by exactly $Y_i$. The moved
$C_{B_t}^e$ therefore equals the old $C_{B_t}^{1-e}$, and
the other side changes back. The old and moved decisions
of $p$ now contradict one another. This proves failure
of $\mathrm{KWP}_2$.

Finally a choice function on $\mathcal D$ would admit a
supported name. Use a fresh row $t$ and a condition deciding
which side is selected for its pair. The same transposition,
with no parameter $s$ needed, exchanges the two sides on the
indicated extension and leaves the unordered pair fixed.
This contradicts functionality and proves the final assertion.
$\square$

**Corollary.** For every nontrivial abelian group $A$ of
cardinality at most $\omega_1$ in $M$ there is a family of
sets, each equipotent to $A$, with no simultaneous assignment
of a proper nonempty subset of each member. The individual
members can be taken to be subsets of $\mathcal P(U)$.
In particular choice fails for families of $k$-element sets
for each finite $k\ge2$ and for families of countably
infinite sets.

**Proof.** Represent $A$ on a set of reals using the
constructible injection of $\omega_1$ into $R$. Fix a
surjection $d:\omega_1\to A$ with $d(0)=0_A$. A coloring
$v:\mathcal Y\to A$ is coded by a subset of $R^2$, using
the common value on each column. For each $a\in A$ let
$C_v^a$ consist of the codes of colorings $w$ agreeing with
$v$ off a finite set and satisfying
$$
                     \sum_{Y\in\mathcal Y}(w(Y)-v(Y))=a.
$$
Each such class is nonempty by changing one value. The
family in question consists of the sets
$\{C_v^a:a\in A\}$ as $v$ varies over the colorings in $M$.
Replacing $v$ by a finite modification of total change $b$
preserves its family member, translating the labels by $b$.

Suppose a proposed assignment exists. Protect its name and
those of $A$, its operation and $d$ before choosing a fresh
row $t$. Use $v(Y_i)=d(c_t(i))$. Its code belongs to $U$
by protecting this row in addition to the earlier parameters.
Choose a selected class with label $a$ and a missed one with
label $a'$. Take a condition $p\in G$ deciding these two
answers and $d(\eta)=a'-a$ for an appropriate $\eta<\omega_1$.
The two real labels have nice Cohen names, so the color
changes fix their names. At a label $i$ unused in $p$ swap
colors $0$ and $\eta$ at $(t,i)$ and then extend $p$ by
$c_t(i)=0$. The moved selected class is the original missed
one. The family member is unchanged. As in the pair case,
all finite modifications involved are present, since the
operation table and the column family are fixed. The two
forced answers are incompatible. $\square$
