# Low forcing under dependent choice and identification of a list of columns

This is the technical part of the fixed-rank dependent-choice
argument. The notation agrees with [the finite construction](u4-structural-dec14.md)
except that the low forcing has $\nu$ many columns and the
collapse conditions have size below $\nu$.

Let $U$ be transitive with $\omega\subseteq U$, let
$X=U^{<\omega}$ and $A\subseteq X$, and take $V=L(U,A)$.
Let $\nu$ be an uncountable regular cardinal. Use
$\mathrm{DC}_{<\nu}$ in the history formulation. For each
infinite wellordered cardinal $\mu<\nu$ and each assignment
of nonempty admissible successor sets to all sequences of
length below $\mu$ in a given nonempty set, there is a history
of length $\mu$ taking admissible steps. Assume this in $V$.
For every such $\mu$ assume separately that there are surjections
$$
                    X\longrightarrow\mu,\qquad
                    X\longrightarrow X^{\le\mu}.
                    \tag{1}
$$
Here $X^{\le\mu}$ includes the actual ordinal domain of each
function, which may be any $\xi\le\mu$. We will never need
a single family of surjections indexed by all $\mu<\nu$.
The familiar case $\nu=\omega_1$ uses ordinary dependent choice.

Equivalently one may ask for all ordinal lengths below $\nu$.
For the choice assertion, if there were a least failing length
$\alpha$, it could not be a successor or an initial ordinal.
Split $\alpha$ by a continuous increasing cofinal sequence
of length $\operatorname{cf}(\alpha)<\alpha$ into shorter
intervals. Each admissible history through a cut extends
through the next cut by minimality, applying the corresponding
shorter history principle with that past fixed. At limit cuts
use the union of the earlier histories. The history principle
at $\operatorname{cf}(\alpha)$ chooses these intervals successively,
contradicting failure. For (1), given any infinite ordinal
$\alpha<\nu$ and $\mu=|\alpha|$, use bijections to recode a
history on $\alpha$ as a function on $\mu$. A separate
$\mu$-valued tag can record any prescribed domain $\xi\le\alpha$,
with default values on the rest of $\alpha$. Pairing on $X$
therefore supplies the two surjections at length $\alpha$.

## 1. The low forcing and the collapse

Let $\theta$ be the least positive ordinal not an image of
$X$, and put $H=\mathrm{HOD}_{U,A}^V$ using the two fixed
parameters. By (1), $\theta\ge\nu$. As in §1 of the finite
construction, $\theta$ is regular in $V$ and $H$,
$\theta\hookrightarrow\mathcal P(X)$ and there is a uniform
family of surjections $X\to\alpha$ for $0<\alpha<\theta$.
Use
$$
 P=\operatorname{Add}(\theta,\nu)^H,\qquad
 D_0=\{h\in H:h\subseteq\theta,\ h\text{ bounded in }\theta\}.
$$
The actual order $P$ consists of $H$-partial binary functions
on $\nu\times\theta$ of $H$-size below $\theta$. Write $G$
for a generic over $V$ and $g_i\in2^\theta$ for its columns.

**Lemma 1.** The extension by $P$ adds no subsets of $X$, no
sequences of length $<\theta$ of members of a fixed old set,
and satisfies $\mathrm{DC}_{<\nu}$.

**Proof.** The flat dense-set calculation is worth specifying.
Any $X$-indexed family of open dense sets on a cone is given
by a definition from $U,A$, ordinals and a single finite tuple
in $X$. Vary that tuple over $X$, replacing incorrect inputs by
the family consisting of the whole cone. There are now demands
indexed by $X^2$. Starting at the cone, take at each step the
first extension in an $H$-wellordering of $P$ covering some
as yet unmet demand and mark every demand covered by this
condition. At a limit below $\theta$ take the first lower bound
in $H$. The recursive initial segments belong to $H$, since
they are definable using the two fixed parameters, ordinals
and parameters in $H$, and all their entries belong to $H$.
Closure in $H$ therefore suffices. Every $X$-argument is
available in the defining recursion in $V$, but there is no
chosen sequence of such arguments. If the process lasted
$\theta$ steps, first coverage would yield a surjection of
$X^2$ onto $\theta$. Length tags in $U$ give a surjection
$X\to X^2$, a contradiction. Thus a lower bound meeting
all the original dense sets exists on every cone.

Apply this to bit decisions for a subset of $X$. Also, for
any sequence name with domain $0<\eta<\theta$ and values in
a given old set, precompose the dense sets deciding its
individual entries with one surjection $X\to\eta$. A single
condition decides every entry as an old element. The forcing
relation and Replacement in $V$ recover the sequence. In
particular $\theta,\nu$ remain regular and the same functions
witness (1).

Fix $\mu<\nu$ as in (1). In $V[G]$ each object is definable
from $U,A,G$, ordinals and a tuple in $X$. Use a ground name
defined over the relative hierarchy $L(U,A)$ and evaluate
it at $G$. This is a uniform operation on rank-segment codes
and tuple inputs. Given a history-dependent choice problem in
$V[G]$, reduce it to one on $X$. At a tuple history first
reconstruct the successive points of the intended history
recursively. At each valid step take the least ordinal
definition code that yields a unique admissible next point
on some tuple in $X$, then permit every tuple which realizes
that code with an admissible value. Continue arbitrarily on
invalid histories. This gives a relation on
$X^{<\mu}\times X$ in $V[G]$ with nonempty sections.

The histories of tuples are old by the sequence calculation.
By (1) and pairing on $X$, this relation is the image of its
pullback along a fixed ground surjection from $X$ onto the
domain of possible pairs. The pullback belongs to $V$ by the
subset calculation, so the relation itself belongs to $V$.
Its sections are nonempty there. Applying $\mathrm{DC}_\mu$
in $V$ gives a sequence of tuples. Recomputing the successive
least codes in $V[G]$ gives a solution there. This works for
all $\mu$ separately. $\square$

Let $\mathbb J=\operatorname{Fn}_{<\nu}(\nu,U)$ be the actual
old collapse with functions of size below $\nu$. It is still
the full indicated collapse in $V[G]$. Any new condition could
be enumerated there by a sequence of length below $\nu$ of
old ordered pairs, and that sequence is old. The relation of
extension is unchanged.

**Lemma 2.** Over $V[G]$ the collapse adds no sequences of
length below $\nu$ of members of old sets. In the combined
extension $V[J,G]$ all sequences of length below $\nu$ of
members of a fixed set in $V$ are in $V$. Both $\nu$ and
the inequality $\operatorname{cf}(\theta)\ge\nu$ are preserved.

**Proof.** Fix a cardinal $\mu<\nu$ and carry out $\mu$ successive
decisions below an arbitrary condition. Earlier conditions have
a union which is again a condition, including at the last step.
Indeed their domains are bounded in $\nu$ by regularity, and
there are fewer than $\nu$ of them. Choose the next deciding
extension by the history version of $\mathrm{DC}_\mu$ in
$V[G]$. This proves the sequence claim, and the claim for
arbitrary lengths below $\nu$ follows by reindexing. The
product can be factored in this order since the posets are
fixed ground sets. Lemma 1 now gives the assertions about
ground sequences and cofinalities. $\square$

In the auxiliary choice comparison of the high construction,
take the new regular cardinal $\rho$ larger than $\theta$
and both small forcing sizes. Each of its high steps over
the choice ground is $<\rho$-closed there and adds no sequences
of ordinals of length $<\rho$ over the small product extension.
For the latter assertion first take the high step, then use
the array of possible ordinal decisions by the small product,
as in §1 of [the DC rank proof](u4-dc-rank-dec14.md). Thus
Lemma 2 still gives the ground sequence calculation and
$\operatorname{cf}(\theta)\ge\nu$ in the full comparison model
$\mathcal U$. In this statement $\theta$ need not remain a
cardinal of $\mathcal U$. The proof uses only its cofinality.

## 2. Identification of a whole list of low representatives

**Lemma 3.** Work in $\mathcal U$. Fix $0<\beta<\nu$. Let
$\vec y=(y_j:j<\beta)$ be a tuple from
$\bigcup_{i<\nu}(g_i\oplus D_0)$ with pairwise distinct
bounded-difference classes. If $\vec y$ is generic over $H$
for $\operatorname{Add}(\theta,\beta)^H$, then the unique
lists
$$
       s:\beta\hookrightarrow\nu,\qquad
       \vec h\in{}^\beta D_0,\qquad
       y_j=g_{s(j)}\oplus h_j
       \tag{2}
$$
are jointly in $H$. Conversely every tuple specified by such
joint $H$-lists is generic as above.

**Proof.** Different actual columns disagree unboundedly,
by meeting the corresponding dense sets in $H$. This gives
the unique pointwise representations and the injection $s$.
The sequence $s$ might not a priori belong to $H$. Use the
regularity of $\nu$ in $\mathcal U$ to fix $\gamma<\nu$
bounding its entire range. Use
$\operatorname{cf}^{\mathcal U}(\theta)\ge\nu$ to choose
$\alpha<\theta$ such that every $h_j$ is supported below
$\alpha$. These two bounds are ordinals and belong to $H$.

For every $\alpha'<\theta$ the two matrices
$$
     (g_i\restriction\alpha':i<\gamma),\qquad
     (y_j\restriction\alpha':j<\beta)
$$
belong to $H$. For the first, the set of conditions defining
all these entries is dense in $P$ in $H$, since
$|\gamma\times\alpha'|^H<\theta$. The second uses exactly
the candidate's joint genericity. There is an $\alpha'>\alpha$
below $\theta$ such that the strings
$(g_i\restriction[\alpha,\alpha'):i<\gamma)$ are pairwise
distinct. In $H$, extend any condition by taking a fresh
interval of length $\gamma$ above $\alpha$ and its column
domains, assigning the unit vector at the corresponding
position for each of the $\gamma$ columns. This is possible
by regularity of $\theta$ in $H$ and $\gamma<\nu\le\theta$.
Meeting this dense requirement gives the desired interval.
Comparison of the two matrices there gives $s$ by uniqueness
inside $H$. Comparison below $\alpha$ now gives $\vec h$
inside $H$ as well.

Conversely an injection in $H$ extends there to a permutation
of $\nu$, since removing fewer than $\nu$ points leaves both
complements of size $\nu$. Reindex the forcing by it and
apply the joint list of translations. Projection to the first
$\beta$ columns is the ordinary factor projection, so the
tuple is generic. $\square$

Here are the exact parameters needed to apply this lemma in
the high argument. When choosing $E\in H$ for
$K=\mathrm{HOD}_E^{V[J]}$, include a wellfounded diagram of
the family of actual $H$-orders
$\operatorname{Add}(\theta,\beta)^H$ and their $H$-dense sets
for $\beta<\nu$, together with $P,D_0$, the $H$-permutations
of $\nu$, the $H$-injections from each $\beta<\nu$ to $\nu$
and the joint $H$-lists of low translations of length at most
$\nu$. All this is a set of $H$ and hence admits such coding.
Choose $\rho$ larger also than the hereditary sizes of these
tables in $K$. The tests of joint low genericity are then
ordinary wellordered Boolean tests on a tuple of subsets of
$\theta$. The data they use have ordinal codes in the
power-set-base model. The actual reindexings and shifts
from Lemma 3 are in $K$ by the coding and induce the
required permutations of all their associated high slots.

One can replace the hypothesis of joint genericity by merely
requiring all the joint initial matrices to be in $H$, with
their ground lists coded in $E$. The proof used only this
part of genericity. Keeping genericity as the test has the
advantage that the converse follows by the factor argument
without any separate matrix calculation.

## 3. Typed coding from the preceding sort

Let $d\ge1$ be finite and use
$$
              Y=V_{\omega+d-1},\qquad U=\mathcal P(Y).
$$
There is a fixed definable coding of finite tuples in $Y$
by single elements of $Y$ with a definable inverse on the
range. At $V_\omega$ use natural-number codes. The successor
operation preserves the coding by using disjoint tags and a
length marker on the preceding domain. Consequently one can
code pairs of subsets of $Y$, finite tuples of such subsets
and subsets of $Y^2$ by individual elements of $U$.

In an arbitrary original model, any surjection $Y\to\mu$
onto a nonzero ordinal yields a prewellordering of $Y$ with
type $\mu$. This prewellordering has a code in $U$. It
follows that one such surjection is available already in
$L(U,A)$ for every $A\subseteq U^{<\omega}$, independently
of any choice of the codes as $\mu$ varies. The quotient map
of a fixed code gives the required surjection.

Fix one such map $h:Y\to\mu$. Every $\mu$-sequence of elements
of $U$ is coded by a single member of $U$ via the relation
$$
                  (y,z)\longmapsto [z\in f(h(y))].
$$
To allow arbitrary domains $\alpha\le\mu$ attach a separate
domain marker $\{y:h(y)<\alpha\}$, recording the rows which
are present. Invalid data may have a fixed default value.
Coding each finite tuple in $X=U^{<\omega}$ first by a member
of $U$ gives (1). This proves also that **every** sequence in
the original model of elements of $X$ of length at most $\mu$
lies in $L(U,A)$. Relations on $\mu^2$ can be pulled back to
$Y^2$ as well. Hence all such relations agree between the two
models, and the cardinal and successor computations at an
infinite wellordered cardinal $\mu$ agree.

To see the preservation of dependent choice by the initial
passage, fix a history assignment in $L(U,A)$. In the
original universe run the least-code recursion on histories
of tuples in $X$ as in Lemma 1, using definitions over
$L(U,A)$. At each limit the tuple history is in this inner
model by the preceding coding. Thus it can reconstruct the
point history and give its next admissible step. Apply
dependent choice at length $\mu$ in the original universe.
The resulting tuple list belongs to the inner model by the
same coding and there reconstructs the required solution.

For one fixed attainable infinite cardinal $\mu$ and
$\mathrm{DC}_\mu$ use $\nu=\mu^+$. Regularity follows
by choice for families of length $\mu$, and all preceding
cardinals meet (1) as well. For a simultaneous version put
$\nu=\ell(Y)$, the least positive ordinal not an image of $Y$,
and suppose $\mathrm{DC}_{<\nu}$. Then $\nu$ is regular.
Otherwise for a cofinal sequence of shorter length the
corresponding choice principle chooses surjections onto its
positive entries, and pairing on $Y$ gives a surjection onto
$\nu$. Here $\nu$ is a limit ordinal since $Y$ admits finite
tags. The same $\nu$ is computed in $L(U,A)$ by the
prewellordering argument. Moreover $\theta>\nu$ since $U$
maps onto $\nu$ by taking the types of prewellorderings of
$Y$, including a default at illformed codes. Thus (1) and
the cofinality hypotheses hold simultaneously at every
required length. At $d=1$ this gives $\nu=\omega_1$.

Finally take a counterexample in the original theory to a
sentence
$$
              \forall A\,\exists B\,\varphi(A,B)
$$
where $A,B$ have the next type above $U$ and all quantifiers
of $\varphi$ are at or below the type of $U$. Code the
counterexample predicate as the $A$ of $L(U,A)$. The
nonexistence of an appropriate $B$ descends by absoluteness
of the lower sorts. The fixed-rank forcing construction has
exactly the same subsets of $U$ as this inner model, so
the nonexistence persists. At $d=1$ and $\mu=\omega$ the
conclusion is $\Pi^2_2$ conservativity over $\mathrm{ZF}+
\mathrm{DC}$ for the fixed $\mathsf U_4$ result. This is
the finite-type assertion, distinct from structural
conservativity with a variable high carrier.
