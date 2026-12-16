# Rank locality of one projection with a fixed small-violation witness

Let $\mathsf{An}$ assert that every $X\subseteq\mathcal P(\delta)$,
for every ordinal $\delta$, is a projection of an $\infty$-Borel test
on $\mathcal P(\delta)\times\mathcal P(\tau)$ for some ordinal $\tau$.
The Boolean codes have wellorderable syntax, ordinal coordinate
tests at leaves, and operations of wellordered union and complement.
All projections are internal. For a set $S$ let $\mathrm{SVC}(S)$
assert that each nonempty set is a surjective image of $a\times S$
for some ordinal $a$. Write $h$ for Hartogs' number. No form of
choice is assumed in the first three sections.

## 1. Compressing both the inputs and the witnesses

**Theorem 1.** Assume $\mathrm{ZF}+\mathrm{SVC}(S)$ and put
$$
                \eta=\max(\omega,h(\mathcal P(S))).
$$
Then the following are equivalent.

1. $\mathsf{An}$.
2. Every $C\subseteq\mathcal P(\eta)$ is $\infty$-analytic.
3. Every $C\subseteq\mathcal P(\eta)$ is the projection of a
   Boolean test on $\mathcal P(\eta)\times\mathcal P(\eta)$
   having a wellordered presentation of its syntax in
   $V_{\eta+\omega}$.

In fact every $\infty$-analytic family on **any** ordinal has a
projection with witness alphabet $\eta$. The bound on the syntax
in clause 3 is for inputs already on the small alphabet.

**Proof.** For a nonempty family $X\subseteq\mathcal P(\delta)$ fix
a surjection $f:a\times S\to X$. Form
$$
          R_{i,\xi}=\{s\in S:\xi\in f(i,s)\},
                        \qquad i<a,\quad \xi<\delta.
$$
Order the distinct sets obtained by the first pair of indices
giving each, in a fixed wellorder of $a\times\delta$. Write the
result as $(R_j:j<\gamma)$ and let $k(i,\xi)$ be the corresponding
index of $R_{i,\xi}$. Then $\gamma<h(\mathcal P(S))$.
For $s\in S$, $b\subseteq\eta$ define
$$
       b_s=\{j<\gamma:s\in R_j\},\qquad
       w(i,b)=\{\xi<\delta:k(i,\xi)\in b\}.
$$
The map $(i,b)\mapsto w(i,b)$ is given bitwise by the ordinal
table $k$. We have $w(i,b_s)=f(i,s)$.

First use this calculation on $X$ itself, and set
$C_X=\{b_s:s\in S\}\subseteq\mathcal P(\eta)$. Then
$$
 x\in X\quad\Longleftrightarrow\quad
        \exists b\subseteq\eta\
          \bigl[b\in C_X\ \land\
                       \bigvee_{i<a} x=w(i,b)\bigr].
                     \tag{1}
$$
If $C_X$ is analytic, include its certificate together with $b$
in one witness by disjoint tags. The equality in (1) is Boolean,
using the table $k$. The empty family has a constant negative
test. This proves $2\Rightarrow1$, and applies to families on
arbitrarily large alphabets.

Next let $X$ be given by a Boolean test $B(x,w)$ projected over
$w\subseteq\tau$. Apply the calculation now to the **whole**
witness space $\mathcal P(\tau)$, in place of $X$. The resulting
function satisfies
$$
            \{w(i,b):i<a,\ b\subseteq\eta\}=\mathcal P(\tau).
$$
The inclusion from right to left follows from the $b_s$. The
other inclusion holds for every $b$ because $w(i,b)$ is a
subset of $\tau$ by definition. Consequently
$$
 x\in X\quad\Longleftrightarrow\quad
             \exists b\subseteq\eta\
                         \bigvee_{i<a} B(x,w(i,b)).
                        \tag{2}
$$
There is no requirement that $b=b_s$ for any $s$. Imposing that
condition would introduce a potentially nonanalytic guard.
Substitution in a coordinate test of $B$ uses only the ordinal
table, and the disjunction in (2) is wellordered. This proves
the uniform witness bound.

For clause 3 it remains to compress a Boolean test with both inputs
on $\eta$. Let
$D=\mathcal P(\eta)\times\mathcal P(\eta)$. At each node of
the test record its truth set, a subset of $D$. Let $E$ be the
set of distinct truth sets so obtained. Fix the original
wellordering of the syntax. For each element of $E$ use an
occurrence of *least syntactic rank* and, among those, the
first occurrence in that wellorder. Relabel the selected
operation by its truth set, replacing the children by their
truth sets. If several children have the same truth set, keep
only one copy for a union. Every new child has strictly smaller
least rank. Thus the resulting directed diagram is wellfounded
and computes the original truth sets by induction. The set $E$
is wellorderable by the selected occurrences.

The root address, operations, leaf coordinates, child relation and
a wellorder of $E$ all lie in $V_{\eta+\omega}$. No actual
ordinal order type of that wellorder needs to lie there. If a
tree presentation is required, use finite paths from the root
in this diagram. Present paths as finite function graphs with
values in $E$, so their ranks are bounded by $\eta$ plus one
fixed finite constant, independent of the path length. Use the
wellorder by length and then lexicographically on paths of
fixed length. The tree and all its labels and relations are
still in $V_{\eta+\omega}$. The construction also handles the
constant Boolean expressions. This proves $1\Rightarrow3$,
and $3\Rightarrow2$ is immediate. $\square$

**Remark.** The argument with truth sets is independent of
$\mathrm{SVC}$. For a fixed alphabet, Boolean definability on
that alphabet is already witnessed at bounded rank. The extra
ingredient in (2) is the bound on the alphabet of arbitrary
witnesses.

## 2. Locality and extension obstructions

**Corollary 2.** Suppose $M\subseteq W$ are transitive models with
the same ordinals, $M\models\mathrm{SVC}(S)$ and
$W\models\mathrm{SVC}(S)$ for the same $S$. Put
$\eta=\max(\omega,h(\mathcal P(S))^M)$. If their ranks agree
through
$$
       V_\chi,\qquad
       \chi=\max(\eta,\operatorname{rank}(S))+\omega,
$$
then $M\models\mathsf{An}$ if and only if $W\models\mathsf{An}$.

**Proof.** The two models agree on $\mathcal P(S)$ and on
all graphs of maps from ordinals at most $\eta$ into
$\mathcal P(S)$. Thus they agree on the Hartogs bound. They
also have the same families on $\eta$ and all the same
bounded presentations of clause 3. All relevant subsets of
the bounded syntax are in the shared rank, so wellfoundedness
and the existence of a witnessing wellorder are absolute here.
Boolean evaluations agree by induction, and the witness
domain is identical. Apply Theorem 1 twice. $\square$

In the absence of a common small-violation witness, the same
calculation applies in one direction to any particular small
family. Suppose there is a nonanalytic $C\subseteq\mathcal P(\delta)$
in $M$. If $W\models\mathsf{An}+\mathrm{SVC}(S)$ with
$S\in M$, and the two ranks agree through
$\max(\delta,h(\mathcal P(S))^M,\operatorname{rank}(S),\omega)+\omega$,
then (2), followed by truth-set compression on the larger of
the two alphabets, gives a code for $C$ already in $M$, a
contradiction. No $\mathrm{SVC}$ hypothesis in $M$ is needed for
this version.

**Corollary 3.** Suppose $M\models\mathrm{SVC}(S)$,
$W\supseteq M$ adds no ordinal $\omega$-sequences and
$W\models V=\mathrm{HOD}_{\mathrm{Ord}^{\omega}}$. Then
$W\models\mathrm{SVC}(S)$. In particular an extension as in
Corollary 2 with no new ordinal $\omega$-sequences and the
internal sequence-HOD equation cannot change the truth of
$\mathsf{An}$.

**Proof.** For any nonempty $Z\in W$, ordinal-sequence
definability gives in $W$ a surjection from
$\alpha\times\beta^\omega$ onto $Z$ for some ordinals
$\alpha,\beta$, with $\beta$ positive. Indeed take the least
ordinal data admitting a sequence parameter for each element,
including the set level used to evaluate its definition and
a bound on the parameter entries. Replacement bounds the
data. Use an arbitrary member of $Z$ at invalid inputs.
Since $(\beta^\omega)^W=(\beta^\omega)^M$, the old
$\mathrm{SVC}(S)$ map for this space still works. Compose
and absorb the pair of ordinal factors. $\square$

There is a related obstruction when the only new data are
branches through trees. Suppose in $W$ a family $B$ of cofinal
branches through a wellorderable tree of height $\rho$ is the
image of $a\times S$. Suppose also that a common outer model
with choice has $|S|<\operatorname{cf}(\rho)$. For each fixed
$i<a$, the corresponding set $B_i$ of branches is separated
at a single level below $\rho$. In the outer model, bound the
first disagreements of all pairs in that image. Existence of a
separating level is absolute, and the least such level and the
fixed tree wellorder give a canonical wellorder of $B_i$ in
$W$. These orders combine by the first index covering each
branch. Thus $B$ is wellorderable in $W$. Together with
Corollary 3 this excludes using old sequence parameters alone
to distinguish a nonwellorderable family of such branches.

## 3. Structural formulation

For a fixed parameter-free definition of the set $S$ with
absolute bounded-rank interpretation, the locality equivalence
has a structural meaning. We use $S=\mathcal P(\omega)$
below and also $S=\mathcal P(\aleph_m)$ for fixed $m<\omega$.
The latter interpretation needs the finitely many cardinal
checks for $\aleph_m$.

There is a first-order sentence $\sigma_S$ saying that the
specified $S$ exists, $\eta=\max(\omega,h(\mathcal P(S)))$
exists, and some $C\subseteq\mathcal P(\eta)$ has no test of
clause 3. For the syntactic guard require a limit height and
the existence of the ordinals and rank sets through
$\max(\operatorname{rank}(S),\eta)+\omega$. The fixed finite
initial cardinal computations are required when relevant.
These clauses can be written using wellorders, function
graphs, and the usual recursive rank and evaluation tests.
The test can either be a wellfounded diagram or its tree of
finite paths.

If a rank $V_\zeta$ satisfies $\sigma_S$, it computes $S$
and $\eta$ correctly. For the fixed cardinals all potential
bijections and collapses through the asserted cardinal are
present, and for the Hartogs bound all the relevant injections
through the asserted bound are present. Its small family is
an actual family, and its assertion about bounded tests is
absolute. Indeed every node relation and every subset used to
test wellfoundedness or wellordering is present. The evaluation
of a given test is witnessed by a relation of bounded rank
on the nodes with bits as entries. Existence of this relation
and its correctness use only a finite rank increase over the
syntax. Thus Theorem 1 implies
$$
 \mathrm{ZF}+\mathrm{SVC}(S)+\mathsf{An}
                  \ \vdash\ \neg\exists\zeta\
                           (V_\zeta\models\sigma_S).
                       \tag{3}
$$
Conversely if $\mathsf{An}$ fails under $\mathrm{SVC}(S)$,
Theorem 1 gives a small family with no bounded test. Any
sufficiently large limit rank witnesses $\sigma_S$.
Hence over this fixed-witness theory $\mathsf{An}$ itself is
equivalent to the structural assertion on the right of (3).
It is crucial here that the same $S$ be specified in advance.

## 4. A counterexample with dependent choice

**Theorem 4.** Relative to consistency of $\mathrm{ZF}$,
$\mathrm{ZF}+\mathrm{DC}+\mathrm{SVC}(R)$ does not prove
$\mathsf{An}$. In fact there is a model with these axioms
in which a set of reals is not definable from any set of
ordinals. The failure can coexist with a proper class of
measurables, relative to a choice ground with such a class.

**Proof.** Work over a choice universe $D$. Put $\kappa=\omega_1$
and force with
$$
                   P=\operatorname{Fn}_{<\omega}
                                   (\kappa\times\omega,2).
$$
Write $x_i$ for the generic reals and $A=\{x_i:i<\kappa\}$.
Use all ground permutations of $\kappa$ acting on columns and
the normal filter generated by pointwise stabilizers of countable
ground sets of columns. Let $N$ be the hereditarily symmetric model.
We use the standard symmetric extension theorem for $\mathrm{ZF}$
and the forcing theorem relativized to hereditarily symmetric names.
See [*Sequential and distributive forcings without choice*, §2 before Example 2.1](https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/sequential-and-distributive-forcings-without-choice/3091B1B28B91617CE7207685AF8FAA76)
and Jech, *Set Theory*, Lemma 15.51.
The same proof below works with $\kappa=\mu^+$ and supports of
size at most $\mu$ over $D$ for any infinite wellordered $\mu$.
For this version replace the small-violation witness $R$ by
$\mathcal P(\mu)$.

The order is ccc by the finite $\Delta$-system argument. All
cardinals are preserved in the full extension and hence in
$N$. The canonical name of $A$ is invariant under the full
group and each individual column has a singleton support.
Every real of the full extension has a nice name supported on
countably many columns.

Here are details establishing closure, including the version
with $\mu$ arbitrary. Let $f$ be any list of length
$\delta<\kappa$ of elements of $N$ in the full extension.
Take an ordinary name $\dot f$. In $D$, for each $i<\delta$
take a maximal antichain among the conditions forcing that
$\dot f(i)$ equals some specified hereditarily symmetric name,
and fix such a name for each member. This collection of
conditions is a set by Separation. For witnesses one may
first take the least possible rank of such a name, then
use choice on the resulting sets. The antichain need only
be maximal among the indicated conditions. The actual generic
meets it because it contains a condition witnessing equality
by the truth lemma and the antichain is predense below that
condition. More explicitly the generic meets the dense set
of extensions of the antichain or conditions incompatible with
all of it, and the second alternative is impossible.

For each entry mix the chosen names on its antichain, taking
their restrictions to the corresponding conditions. Each
antichain is countable. Fix a support for each chosen name
and include all columns mentioned by these conditions. The
union of these supports for all entries has size below
$\kappa$ by regularity in $D$. Its pointwise stabilizer fixes
the mixed list, which is hereditarily symmetric. This proves
$N^{<\kappa}\subseteq N$ in the full choice extension. In
particular $N\models\mathrm{DC}_\mu$ in the general version,
and $N\models\mathrm{DC}$ in the stated one.

We verify $\mathrm{SVC}(\mathcal P(\mu))$. For any nonempty
set of outputs in $N$ take its symmetric name. The immediate
subnames form a set of hereditarily symmetric names in $D$.
Enumerate them there by an ordinal, and choose for each
subname $\sigma$ an enumeration of a support of size at most
$\mu$. A tuple of the corresponding distinct Cohen reals
is coded by a subset of $\mu$, using a fixed injection
$\mu\times\omega\to\mu$ in $D$. The length and the chosen
enumeration are fixed for this subname. Form the graph
matching this tuple code to $\sigma$ and, simultaneously,
every corresponding permuted tuple code to the permuted
name. The orbit graph has an invariant name and its
constituents are hereditarily symmetric. It is functional
in the extension. Indeed equal tuple codes give the same
ordered real tuple. Distinct columns are different by density,
so the two permutations agree on the support, and the
two image names are identical. The combined list of these
graphs is likewise invariant, since the ground positions in
the list do not move and each whole graph is invariant.
In $N$ evaluate the corresponding partial map on an ordinal
times $\mathcal P(\mu)$, using one fixed output for invalid
codes and for values outside the desired set. Every actual
member is reached at its own subname and the identity tuple.
This proves the required surjection.

It remains to verify the definability obstruction, which is
stronger than a failure of a particular choice principle.
Any set of ordinals $c$ in $N$ can be given an equivalent
ordinary name using only a ground set $S_0$ of fewer than
$\kappa$ columns. Indeed take a hereditarily symmetric
name for $c$ supported on $S_0$ and an ordinal bound on its
actual elements. For each bit project the ordinary forcing
decisions of positive membership to $S_0$. Two opposite
decisions with compatible restrictions to $S_0$ would become
compatible by moving the remaining finitely many columns
of one away from those of the other, fixing $S_0$. The names
for the tested bit and the set are fixed. Thus the projected
name reads the actual $c$ and is fixed by any coordinate
change outside $S_0$.

Suppose now $A$ had a definition in $N$ from $c$ and ordinals.
Use the symmetric forcing relation for the particular formula
expressing that definition and its uniqueness. The projected
name for $c$ is hereditarily symmetric because its conditions
mention only columns in $S_0$ and its subnames are check names.

For precision about the changes of columns, flipping a single
bit in column $i$ is an automorphism of the full Cohen forcing.
It maps the class of hereditarily symmetric names onto itself.
A name supported by $S$ is carried to one supported by
$S\cup\{i\}$, since every permutation fixing this enlarged
support commutes with the flip. Induct on names, and use that
the flip is its own inverse. Thus the flip preserves the inner
model as a class and preserves the truth of formulas relativized
to it, with the parameter names transported. This argument
does not require that the flip belong to the permutation group.
Indeed the induction proving symmetry of the relativized
forcing relation uses just that all the quantified names are
carried bijectively to the same class of names.

Choose a condition forcing the unique definition just stated,
and $i$ outside $S_0$ and the finitely many columns of this
condition. Flip the first bit in column $i$. This fixes the
condition, all ordinal parameters and the projected name for
$c$. It replaces $A$ by the family in which just $x_i$
has been changed at that bit. The replacement is forced to be
different from $A$, since different generics differ at
arbitrarily late bits. Thus the condition forces two distinct
outputs of the same unique definition, a contradiction.
In particular $A$ cannot be $\infty$-analytic. Any such code
can be presented by a set of ordinals using a wellorder of its
nodes, and then defines its projected family from that parameter
inside $N$.

Finally, if $D$ has a proper class of measurable cardinals,
those above the size of $P$ remain measurable in $N$. For an
old measure take in $N$ the subsets containing an old
measure-one set. In the full choice extension this same rule
is the small-forcing lift. To verify it directly, partition
the measured cardinal according to the forcing Boolean value
of each membership decision of a named subset. There are fewer
than the measured cardinal many values by its strong limit
property in $D$. A unique fiber is measure one and decides
the correct side after evaluation. For a list of fewer than
the measured cardinal many measure-one sets, the corresponding
old large fibers are obtained uniformly from one name for
the list. Their intersection is an old large set contained
in the evaluated intersection. Restricting this verification
to lists in $N$ proves completeness there. $\square$

For the basic consistency assertion one may start with $D=L$.
One can alternatively take $N'=L(R^{L[G]},A)$ inside the same
Cohen extension for $\mu=\omega$. In this variant every object
uses only ordinals, a real and the two aggregates. All countable
ordinal sequences in the full extension belong to $N'$ by ccc
cover and coding the indices by one real, so the same closure
and $\mathrm{SVC}(R)$ follow. The single-bit flip preserves
$N'$ since the two versions of $A$ differ by replacing one
real and both models have all the reals. This gives the
counterexample without invoking symmetric extensions for the
basic ground $L$.

## 5. Consequences for mixed conservativity

By (3) and Theorem 4, adjoining $\mathsf{An}$ is **not**
structurally $\Pi_2$-conservative over
$\mathrm{ZF}+\mathrm{DC}+\mathrm{SVC}(R)$. The same holds
over the base with a proper class of measurables, relative to
consistency of the corresponding choice ground. For each
fixed $m<\omega$ the parallel assertion holds with
$\mathrm{DC}_{\aleph_m}+\mathrm{SVC}(\mathcal P(\aleph_m))$.
Use $\mu=\aleph_m$ in the construction. The correct cardinal
is preserved by the bounding choice models.

This is a constraint on **fixing the witness in advance**.
It is consistent with the separate
[rank-preserving construction](u4-dc-rank-dec14.md) over
$\mathrm{ZF}+\mathrm{DC}$, where the new $\mathrm{SVC}$
witness can be moved above any protected rank. More precisely,
in the model just constructed, given any ordinal $\delta$
first protect a rank through
$$
     \max\bigl(\delta,\omega,h(\mathcal P(V_\delta))\bigr)+\omega.
$$
Every extension preserving this rank and satisfying
$\mathsf{An}$ must fail $\mathrm{SVC}(S)$ for each nonempty
$S\in V_\delta$. Otherwise the same surjection, with a default
map from $V_\delta$ onto $S$, gives $\mathrm{SVC}(V_\delta)$,
and the nonanalytic set of reals $A$ descends by (2) and
truth-set compression, a contradiction.

In particular a rank-preserving route to
$\mathsf{An}+V=\mathrm{HOD}_{\mathrm{Ord}^{\omega}}$
from this example must either add ordinal $\omega$-sequences
or give up the protected rank. This is an obstruction to
eliminating the sequence-adding part of a proposed mixed proof.
It does not establish that a particular Prikry construction
is necessary, or that a proper class of measurables is the
weakest possible sufficient hypothesis.

## 6. A single universal old test without a forcing presentation

Let $M$ be a transitive model of $\mathrm{ZF}$ and $W$ any
common-ordinal outer model of $M$. A projection for an old
family $X$ is **exact in $W$** if its projection in $W$
equals $X$, including the exclusion of every new input.

**Proposition 5.** Suppose in $M$ we have
$\mathrm{SVC}(S)$ with $S\subseteq\mathcal P(\tau)$.
Put $\eta=\max(\omega,h(\mathcal P(S))^M)$. There is
a single $Y_*\subseteq\mathcal P(\eta)$ in $M$ such that
in any such $W$, an exact $\infty$-analytic code for $Y_*$
gives an exact one for every old family of sets of ordinals.

**Proof.** The reduction (1) of Theorem 1 preserves exactness
upward. Indeed the table $k$ is an ordinal table in $M$.
If $C_X$ has an exact projection in $W$, every successful
$b$ in (1) is old. The ordinal $i$ is old as well. Thus
$w(i,b)$ is the old value in $X$, and all old outputs have
the indicated witnesses. The reverse implication of this
particular reduction is not required.

In $M$ fix a surjection
$$
       e:a\times S\twoheadrightarrow\mathcal P(\mathcal P(\eta)).
$$
Code the triples
$$
             (i,s,x),\qquad i<a,\quad s\in S,\quad x\in e(i,s)
$$
by one family $Y$ on a larger ordinal, using disjoint
intervals with a singleton for $i$. Take $Y_*=C_Y$ in (1),
or the empty family if needed. An exact code for $Y_*$
in $W$ gives one for $Y$. At any old parameters $i,s$,
substitution in that code gives an exact code for the
corresponding section $e(i,s)$. This applies to every old
family on $\eta$, in particular to $C_X$ for each old
family $X$ on an arbitrary ordinal. Applying (1) again
finishes the proof. No family of choices of section
parameters is used. $\square$

This gives the old-family reduction in the one-projection
part of the mixed construction using only the displayed
$\mathrm{SVC}$ hypothesis. A choice ground and its forcing
are unnecessary for this lemma. The alphabet here is the
Hartogs bound of the witness power set and might exceed
the size of a particular forcing presentation. If a later
stage uses a measurable above this alphabet, it can be
chosen after the test is fixed under the assumption of
unbounded measurables. This observation does not eliminate
the uses of a choice cover at other stages.
