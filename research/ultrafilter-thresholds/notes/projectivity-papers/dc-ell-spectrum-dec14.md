# The spectrum under agreement on the first uncountable ordinal

Let $R=2^\omega$, $U=\mathcal P(R)$, let $h$ denote the Hartogs
number, and let $\ell(X)$ be the least positive ordinal which is
not a surjective image of $X$. Write
$$
 T=\mathrm{ZF}+\mathrm{DC}_{<\ell(R)}+\omega_1^L=\omega_1 .
$$
We use dependent choice for histories of the stated lengths.
Let $\mathsf U_k$ assert a free ultrafilter on $V_{\omega+k}$.

**Theorem.** If $T$ holds, $\lambda=\ell(R)$ satisfies
$$
 \lambda=h(R),\qquad
 L\models\bigl(\lambda>\omega_1\text{ is regular and }
              (\forall\alpha<\lambda)\ |\alpha^\omega|<\lambda\bigr).
 \tag{*}
$$
Conversely let $\lambda$ be any ordinal satisfying the condition
inside $L$ in $(*)$. There is a set-forcing extension of $L$
with an inner model of $T$ in which
$h(R)=\ell(R)=\lambda$, all cardinals and cofinalities through
$\lambda$ are as in $L$, and one fixed $\Sigma^3_2$ sentence
holds which excludes $\mathsf U_4$ over $\mathrm{ZF}$.

Thus the absence of $\mathsf U_4$ witnessed by this type of
sentence imposes no additional restriction on which such values
of $\ell(R)$ can be realized over $L$. Besides successors of
uncountable cardinals of uncountable cofinality in $L$, the
allowed values include all inaccessibles of $L$. The converse
is a relative construction starting with the specified ordinal.
In particular the inaccessible case makes a stronger consistency
assumption than the successor case.

## 1. Necessity

If $h(R)<\ell(R)$, then $R$ cannot be wellorderable. Every
injective history of reals of length below $h(R)$ can therefore
be prolonged, and dependent choice of length $h(R)$ contradicts
the definition of this ordinal. Since $h(R)\le\ell(R)$ we have
equality.

The ordinal $\lambda=\ell(R)$ is an initial ordinal. If it had
a cofinal list $(\alpha_i:i<\gamma)$ of shorter length with
all entries positive and below $\lambda$, dependent choice
would give a simultaneous list of surjections $R\to\alpha_i$.
Using one surjection $R\to\gamma$ and $R^2\simeq R$ would
give a surjection onto $\lambda$. This proves regularity.
Every countable ordinal has a real code, so $\omega_1<\ell(R)$.

Consequently $L$ sees $\lambda$ as a regular cardinal above
its $\omega_1$. If $L$ had an injection
$\lambda\to\alpha^\omega$ for some $\alpha<\lambda$, we could
compose with an injection $\alpha\to R$ in the universe and
use $R^\omega\simeq R$ to contradict $\lambda=h(R)$. This proves
$(*)$. GCH and König's theorem in $L$ give the stated list of
possibilities. For a successor $\mu^+$ in $L$ of an uncountable
cardinal $\mu$, the critical bound is $\mu^\omega=\mu$ there,
equivalent to uncountable cofinality of $\mu$ by GCH. At a
regular limit of uncountable cardinals the bounds hold by GCH.

## 2. Removing the fixed predecessor from the transfer

Use clauses 1–5 of
[the ordinary type-two argument](dc-ell-real-free-dec14.md), §1,
but replace the fixed $\lambda=\omega_2$ by
$\lambda=h(R)$. This is a syntactic replacement. The indices
below $\lambda$ are precisely the order types of wellordered
subsets of $R$. Present them by their domains and order relations,
coded through type two. Full subsets and isomorphism tests on
these codes need only type two. A subset of $\lambda$ is an
isomorphism-invariant predicate on these presentations.
The stated decoder from $U$ onto such subsets and its companion
for binary relations on $\lambda$ have the same outer universal
tests. Thus they still yield indices below $\lambda^+$ by
wellordering parts of $\lambda$, and the sentence retains the form
$\exists A\subseteq U\ \forall B\subseteq U\ \varphi(A,B)$.

The transfer needs neither a predecessor of $\lambda$ nor its
regularity. It uses the absence of free ultrafilters on quotients
of $R$, the shared $\omega_1$ in clause 1, the ordinal pushforwards
through the orbit covers, and Jensen covering in $L[f]$ for
$f:\lambda\to\lambda^+$. This last application is valid because
$\lambda=h(R)$ is an uncountable cardinal also in $L[f]$.
A constructible cover of $\lambda\cup\operatorname{ran}(f)$
of $L[f]$-size $\lambda$ has order type below the ambient
$\lambda^+$. The rest of the proof in §1 there is unchanged.
This gives one fixed $\Sigma^3_2$ separator.

## 3. The construction with supports of all sizes below $\lambda$

We give the modifications to
[the successor construction](dc-ell-successors-dec14.md),
§§2–4, retaining its notation. They work for every $\lambda$
satisfying the condition in $L$ in $(*)$.

### 3.1. The high iteration

In $L$ put $\nu=\omega_1$. Prepare the same family
$(a_\xi:\xi<\lambda)$ of almost disjoint $\nu$-sets in $V_0$
by $\operatorname{Fn}_{<\nu}(\lambda\times\nu,2)$.
This preserves the bounds on countable sequences in $(*)$
as well as $\lambda^\omega=\lambda$. Use the high iteration
of length $\lambda$, with the even partial functions and even
supports both of size strictly below $\lambda$ and the odd
stems, restraints and supports countable.

Use simultaneous induction on the prefix length for preservation
of all cardinals and cofinalities through $\lambda$. In proving
it for a chosen prefix, every even coordinate is computed over
a strictly earlier prefix already preserving regularity of
$\lambda$. Thus even entries and even supports admit the needed
unions of length below $\lambda$. The even step alone is
$<\lambda$-closed there. Countable closure and the normalization
argument for the odd components apply. Pure extensions are
closed for every ground length below $\lambda$, by the same union
argument with these earlier regularity facts. The predensity
argument still stops before $\nu^+$, since the odd supports
are countable and CH holds in the ground of the iteration.
For each $\rho<\lambda$ successive pure refinements therefore
bound every entry of a prescribed $\rho$-sequence of ordinals
by a list of at most $\nu$ possibilities. This proves the
preservation step exactly as in the successor case. The argument
also covers the final prefix of length $\lambda$.

The combined predense lists for a name of length
$\rho<\lambda$ have a total support of size below $\lambda$ in
the ground, hence bounded there. Thus every such ordinal
sequence in $V_*$ belongs to some earlier $V_i$. Disjoint moves
of high columns remain available since each row requirement
touches fewer than $\lambda$ columns. Relative homogeneity is
unchanged.

The high decoder for an individual old subset of $\lambda$
uses a subset of $\nu$ coding an entire column and an index
$\eta<\lambda$ in that column. We shall supply the index
by a wellordered subset of reals of type $\eta$, without
choosing presentations for all $\eta$ at once.

### 3.2. The low group and the real images

Keep $I=\lambda$, $\nu$ colors, countable conditions for $Q$,
and finite conditions for $P$. Both are orders of $L$, since the
preparation and high forcing add no countable ordinal sequences.
The group is unchanged. Let the supports $(K,J)$ range over all
pairs of constructible subsets of $\lambda$ of size strictly
below $\lambda$ in $L$. The two low orders preserve cardinals
and cofinalities through $\lambda$ as in the successor case.

Each individual supported membership name for a set of reals
admits a support bounded by two initial segments below
$\lambda$. Choose an infinite $\rho<\lambda$ bounding
their cardinalities in $L$. Once rows are restricted and labels
have been permuted into a fixed countable reservoir off $K$,
the number of possible remaining pair types in $L$ is bounded
by $(\rho+\nu)^\omega$ in cardinal arithmetic there. It is
therefore below $\lambda$ by $(*)$. The normalized table is
a short ordinal sequence and occurs already in some high $V_i$.
This proves $U=\bigcup_i U_i$ with the same supported name
sets $\mathcal A_i$. Also $\mathcal P(\delta)^W\subseteq N$
for every $\delta<\lambda$, since a low name for a subset of
$\delta$ can use at most $\nu$ conditions per entry, hence
only bounded labels and rows.

For each $\delta<\lambda$ the injection
$j_\delta:\delta\to R$ with $j_\delta(\eta)=g_\eta$ belongs
to the auxiliary symmetric model $N$. The wellorder induced on
its range is coded by a member of $U$. For the orbit map
of a particular supported name use $j_\delta$ for a bound
$\delta<\lambda$ large enough to tag all the source and row
positions. Enlarge its support to fix those tags. The orbit
proof in the successor note therefore still gives an individual
surjection from $R$ with diagram coded in $U$.
The argument excluding free ultrafilters on real quotients
uses only the fresh color row outside the fixed $J$,
the countable constructible residual supports, and the
independent Cohen masks. All are available here.

### 3.3. The final inner model and closure

Use all wellordered subsets of $R$ in $U$ presenting ordinals
below $\lambda$ in the aggregate predicate $A_0$. Include the
family of high almost disjoint sets on $\nu$, the cover
$(U_i)$, and the orbit table. A high decoder argument comprises
the subset of $\nu$ coding a column and one index ordinal
below $\lambda$ as in §3.1. Both are coded in $U$, using the
first constructible real codes for ordinals below $\nu$.
Require the column code to be in $V_*$ when defining the orbit
table, as in the successor case. Include all equivalent index
presentations. These aggregates are invariant for both the low
and high motions by §4 of the successor note.

Put $M=L(U,A_0)$. For each $\delta<\lambda$, the wellorder
giving $j_\delta$ in §3.2 is in $U$ under coding, so this
particular map is in $M$ as its increasing enumeration.
Consequently
$$
           \mathcal P(\delta)^W\subseteq M
                    \qquad(\delta<\lambda).
$$
For a function $R\to\mathrm{Ord}$ in $N$ the same support count
as in §3.2 bounds its range in $W$ by a cardinal below
$\lambda$. Thus $h(R)=\ell(R)=\lambda$ in $M$. The individual
$j_\delta$ are all that is needed. A list of them of length
$\lambda$ in $M$ would contradict this equality.

For any $\rho<\lambda$, a $\rho$-sequence from $U$ in $W$
lies pointwise in a single $U_i$. In a length-$\lambda$ high
list of names for $U_i$ the indices selected in $W$ are bounded
by some $\delta<\lambda$. The evaluated list below $\delta$
has a common support of size below $\lambda$, by regularity,
and is coded by a subset of $R^2$ using $j_\delta$. The index
sequence is coded by a subset of an ordinal below $\lambda$.
Thus the original sequence is in $M$.

For an arbitrary $\rho$-sequence $v$ of ordinals in $W$,
apply Jensen covering in $L[v]$ to
$\omega_1\cup\rho\cup\operatorname{ran}(v)$. The resulting
constructible cover has order type below $\lambda$, since the
displayed set has size below $\lambda$ in $L[v]$. Its index
sequence is again coded by a subset of an ordinal below
$\lambda$. This gives $M^{<\lambda}\subseteq M$ in $W$ by
the same least-description argument, hence the required
history axiom.

### 3.4. The remaining tables

In coding a low restricted generic, take a bound below
$\lambda$ on the constructible cardinality of the restricted
order. Such a bound exists by $(*)$, since the restricted order
has only countably many entries per condition on a fixed bounded
set of coordinates. Use the corresponding $j_\delta$ to code
the filter. Its decision table belongs to one high prefix,
is coded by a subset of $\lambda$ there and is recovered from
the high decoder argument of §3.1. These finitely many objects
give the surjection from $U$ onto $\mathcal P(\lambda)$ as in
§6 of the ordinary note. The proof bounding the order of
definable traces by $\lambda^+$ is unchanged. It uses the
same enumerations in length $\lambda$ at the next high row
and the recovery of every individual high-prefix wellorder on
part of $\lambda$ in $M$.

This completes the construction. In particular the argument
makes no demand for one wellordered subset of $R$ presenting
a predecessor cardinal of $\lambda$.

## 4. Absence of all free ultrafilters in the models

Each constructed $M=L(U,A_0)$ in fact has no free ultrafilter
on any set. This also holds in the successor constructions.
The following proof uses the particular bases of $M$, in
addition to the five transfer clauses.

Fix a nonempty $X$ in $M$. Every $x\in X$ has a least ordinal
template for a definition over a relative set level from the
two bases and one argument in $U$. For each template, the
partial map on $U$ obtained by allowing all arguments and
keeping only outputs in $X$ belongs to $M$. The least
templates of the elements of $X$ form a set by Replacement,
ordered by their ordinal codes. An ultrafilter on $X$ must
concentrate on a single such template by the ordinal argument.
Next take the first $i$ at which an argument in $U_i$ works,
and fix this index on a measure-one set. Choose one witness
to the cover of this $U_i$ by the sets $W(z,\xi)$. Applying
the same argument to the first working $\xi$ concentrates
the ultrafilter on an image of a part of $W(z,\xi)$.
This nonempty image is a quotient of $R$, extending partial
maps by a fixed output. Hence the ultrafilter is principal.

The use of $V=L(U,A_0)$ here is essential to the argument.
The transfer sentence alone does not give this conclusion.
For example, by the upper preservation theorem one can
retain that sentence over the strong history base when
adjoining $\mathsf U_5$.

## 5. A consequence for conservativity

One may impose the additional axiom that $\ell(R)$ be a limit
cardinal, or that it be inaccessible in $L$, on the base $T$.
Relative to the consistency of an inaccessible cardinal,
the ordinary free-ultrafilter threshold for $\Pi^3_2$
conservativity over either base is still exactly $5$.
The lower bound is the construction above at an inaccessible
$\lambda$ of $L$. For the upper bound the fixed-type theorem
preserves all relations on $R$ and therefore all ordinal
prewellorder lengths and the cardinal structure below
$\ell(R)$ when $\ell(R)=h(R)$. The history axiom preserves
regularity at $\ell(R)$, and $L$ does not change.
