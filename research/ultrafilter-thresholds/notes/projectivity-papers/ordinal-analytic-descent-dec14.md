# Descent of ordinal Boolean projections through wellorderable forcing

These observations delimit what can be obtained by the
[ordinal-marker construction](u4-analytic-base-dec14.md) without
the nonwellorderable collapse. They apply equally to the
[rank-preserving version](u4-dc-rank-dec14.md). No choice in the
ground is needed.

For this note the boldface classes use wellfounded Boolean
expressions with a wellorderable set of nodes, ordinal coordinate
tests, wellordered unions and complementation. A leading block
quantifies one subset of a bounded ordinal, using disjoint tags
to combine finitely many variables. Alternation gives the classes
$\Sigma^\infty_m,\Pi^\infty_m$ with $\Delta^\infty_0$ denoting
the Boolean tests. In particular $\mathsf{An}$ means every set
of sets of ordinals is $\Sigma^\infty_1$.

## 1. A descent theorem

Let $M\models\mathrm{ZF}$, let $P\in M$ be a wellorderable
set forcing in $M$, and fix an $M$-generic filter $G$. Suppose
$M\subseteq W\subseteq M[G]$ is a transitive model of
$\mathrm{ZF}$ with the same ordinals. For a subset
$u\subseteq P\times\tau$ put
$$
                        u[G]=\{\xi<\tau:
                            \exists p\in G\ ((p,\xi)\in u)\}.
$$
Use a fixed ordinal presentation of $P$ in $M$. Say that a
family $Q_\tau\subseteq\mathcal P(P\times\tau)$ in $M$ presents
the witnesses at $\tau$ if
$$
                \mathcal P(\tau)^W=\{u[G]:u\in Q_\tau\}.
                       \tag{1}
$$
The requirement is just equality in the actual extension. No
assumption of a definition of $W$ in all forcing extensions is
made.

**Theorem.** Fix $X\in M$ with $X\subseteq\mathcal P(\gamma)$.

1. If $X$ has an $\infty$-Borel code in $W$, then it has one in
   $M$. This conclusion requires no presentations (1).
2. Suppose $X$ is $\Sigma^\infty_m$ or $\Pi^\infty_m$ in $W$,
   $m\ge1$. For every witness sort $\tau$ in a fixed defining
   formula assume (1) with $Q_\tau$ $\infty$-analytic in $M$.
   Then $X$ is in the same stated class in $M$.
3. More generally if all the indicated $Q_\tau$ are
   $\Sigma^\infty_n$ in $M$, $n\ge1$, the result is in
   $\Sigma^\infty_{m+n-1}$ or $\Pi^\infty_{m+n-1}$,
   respectively.

It suffices throughout that the defining test in $W$ be correct
on $\mathcal P(\gamma)^M$. It need not continue to define
exactly the old family on newly available inputs.

### Proof of the Boolean calculation

Choose in $W$ an ordinal presentation of the syntax of the
Boolean matrix, including a rank function witnessing its
wellfoundedness. Take in $M$ names for the resulting sets.
All syntax nodes and their ranks are bounded by fixed ordinals
$\eta,\chi$, respectively. A condition in $G$ forces these
bounds, the syntax requirements, and the strict decrease of
rank on each child. The root can be placed at address zero.
We use only conditions below this condition. In each extension
the rank function ensures that truth at each node is computed
absolutely between transitive models containing the syntax and
the displayed arguments.

For an old input $x$ and finitely many name diagrams
$u_j\subseteq P\times\tau_j$ in $M$, the predicate
$$
             q\Vdash B_{\dot c}
                     (\check x,\dot u_1,\ldots,\dot u_k)
                     \tag{2}
$$
is uniformly an $\infty$-Borel test in $M$ on $x,u_1,\ldots,u_k$.
Here $\dot u_j$ is the literal name read by the rule preceding
(1). To see this, the membership test for a variable diagram is
$$
 q\Vdash\xi\in\dot u_j
 \quad\Longleftrightarrow\quad
 \forall r\le q\ \exists s\le r\ \exists t\in P\
              [s\le t\ \wedge\ (t,\xi)\in u_j].
$$
The right side uses wellordered Boolean operations and
coordinate tests only. The old input uses the single bit test
$\xi\in x$.

Now construct tests for each condition forcing a given node
$i<\eta$ to have a specified rank $\alpha<\chi$. The test
asserts that the condition forces the value of this node to
be true. After strengthening to decide its operation and
indices, the following are the local positive tests.

* For a leaf use the preceding bit calculation.
* For a complement with child $j$, once the child's rank
  $\beta<\alpha$ has been decided, require that no extension
  force the child true by the earlier test.
* For a union require density below the given condition of
  extensions choosing a child, its rank below $\alpha$, and
  forcing it true by the earlier test.

For a condition not yet deciding the local operation require
density of extensions passing the appropriate test after such
decisions. Decisions of the operation and child or bit
indices, and of a specified child relation and rank, are
recorded by fixed ordinary forcing tables in $M$ on ordinal
indices. Thus these density clauses are just intersections
and unions over ordinal indices. Forcing of negation and
the density form of the forcing theorem show by induction
on $\alpha$ that the tests are correct. At the root also
allow a dense decision of its rank. This gives (2).

This recursive construction uses no simultaneous choices of
syntax nodes from a varying generic. All tables and the
recursion on $\alpha$ are in $M$, and tags by the finite
addresses in the recursion give a wellorderable syntax for
the final expression. In particular a possible dependence
of the *shape* of the original syntax on $G$ does not affect
the claim.

### Passage through the quantifiers

For part 1 use the truth lemma to choose $p\in G$ which also
forces, on every input in the checked ground set
$\mathcal P(\gamma)^M$, agreement with $\check X$. Then the
test (2) for $q=p$ defines $X$ in $M$.

For the other parts expand each quantifier over $\mathcal
P(\tau)^W$ in the actual extension by quantification over
$\check Q_\tau$, interpreting the diagram with the generic.
This expression has the correct truth value by (1).
Choose $p\in G$ forcing agreement of the expanded expression
with $\check X$ on the checked ground input set. This is an
ordinary statement in the full forcing language because all
the diagram families are ground sets. It need not assert that
the presentations work at other generics.

For a leading existential define its *possible* truth at $p$
as truth forced by some stronger condition. For a leading
universal use *forced* truth at $p$. These give the same
answer about $X$ at the top, since $p$ forces the defining
equivalence. At inner nodes use the following paired rules,
writing $\Diamond_p\varphi$ for possible truth and
$\Box_p\varphi$ for forced truth.
$$
\begin{aligned}
 \Diamond_p\bigl(\exists u\in\check Q_\tau\ \varphi(u)\bigr)
     &\iff \exists u\in Q_\tau\ \exists q\le p\
                           \Box_q\varphi(\check u),\\
 \Box_p\bigl(\forall u\in\check Q_\tau\ \varphi(u)\bigr)
     &\iff \forall u\in Q_\tau\ \forall q\le p\
                           \Diamond_q\varphi(\check u).
\end{aligned}
$$
The first rule is density of individual witnesses in a check
name below a positive existential decision. The second is
its dual, using density of positive decisions for a forced
statement. The occurrence of $\check u$ refers to the diagram
as ground data, with its entries evaluated by the generic
at the Boolean matrix. Thus the $\Diamond,\Box$ modes
alternate exactly with the set quantifiers. At the Boolean
matrix both modes are Boolean tests by (2), since possible
truth only takes one further wellordered union.

A varying condition $q$ can be coded as part of the currently
quantified subset of ordinals using its index. Validity and
comparison of these indices are Boolean tests. The guards
$u\in Q_\tau$ are conjoined at existential blocks and used
as antecedents at universal blocks. Inserting a
$\Sigma^\infty_1$ guard therefore requires no additional
alternation. More explicitly, at an existential block combine
its witness with $u,q$, and at a universal block universally
quantify the possible certificates of the guard along with
$u,q$. In the latter case a false certificate places no
requirement on the ensuing matrix. For
$\Sigma^\infty_n$ guards the same prenex calculation gives at
most $n-1$ additional blocks overall. At the innermost block
the complexity is at most $n$. At every preceding block one
adds just its own quantifier to the already alternating
suffix, combining the guard with the resulting prefix of the
same polarity. Finite combinations of these prefixes use
only products of nonempty argument sorts. No choice over
a family of sections is involved. This proves all assertions.
$\square$

## 2. Applications to symmetric presentations

For $W=M[G]$ itself take every ground diagram as legal. The
forcing theorem supplies diagrams for all actual subsets of
an ordinal by keeping exactly the conditions forcing each
positive bit. Therefore $\mathsf{An}$ in a wellorderable
forcing extension implies $\mathsf{An}$ in the ground.
This is a descent statement, not a claim that such forcing
preserves all codes on new inputs.

For a symmetric submodel defined by a group of automorphisms
of $P$ and a normal filter of subgroups, suppose there is a
wellorderable basis $(H_i:i\in I)$ in $M$. Define $Q_\tau$
by the requirement
$$
 \exists i\in I\ \forall\xi<\tau\ \forall p,q\in P\
 \left[\bigl(\exists\pi\in H_i\ \pi p=q\bigr)
       \ \Longrightarrow\
       ((p,\xi)\in u\ \longleftrightarrow\ (q,\xi)\in u)\right].
$$
The orbit relations in the antecedent are fixed subsets
of $I\times P\times P$, hence can be included as ordinal
data in one code. The family $Q_\tau$ is therefore Boolean.
If $u$ passes the test, its literal name is hereditarily
symmetric since all its subnames are check names. Conversely
for a hereditarily symmetric name take the pairs
$(p,\xi)$ for which $p$ forces membership of $\xi$. Their
diagram is invariant under a supporting subgroup by the
automorphism lemma. It reads exactly the given subset at the
actual generic. This proves (1). The same argument works for
an $\infty$-analytic family of possible orbit relations
without a wellordered basis, by guessing one relation and
its certificate.

In particular a wellorderable forcing followed by an ordinary
symmetric reduction with wellorderable support basis cannot
make a nonanalytic old family analytic. One needs a different
source of witness diagrams. In the ordinal-marker construction
the collapse
$\operatorname{Fn}_{<\omega}(\omega,R)$, or in the rank
version $\operatorname{Fn}_{<\omega_1}(\omega_1,X)$, is
generally not wellorderable in the starting model. The
high comparison forcing alone does not do the work of the
construction.

## 3. A separate obstruction for sequence definability

Suppose an inner model $W$ containing $M$ is obtained inside
a forcing extension of $M$. Assume no new ordinal
$\omega$-sequences occur in $W$. Suppose further that a set
$z\in W$ has a fixed name and there is a group of
automorphisms preserving the definition of $W$ and fixing
all ground parameters. Assume that below each condition
forcing $z\in W$ one can strengthen to a condition $p$ and
find such an automorphism $\pi$ with $p$ compatible with
$\pi p$ and with the two names for $z$ forced unequal below
their common extension. Then
$$
                          z\notin\mathrm{OD}_{\mathrm{Ord}^\omega}^W.
$$
Otherwise fix in the actual extension an old ordinal sequence
and ordinal data defining $z$ over some set level of $W$.
A condition in the generic forces that the named object is
the unique such output. The stated compatible motion below
that condition fixes the definition and gives two distinct
outputs, a contradiction.

For the direct dependent-choice ordinal-marker construction
this applies already to one primary orbit $b_i\oplus D$.
The comparison collapse adds no countable ordinal sequences,
and the high steps preserve them as well. To move $i$ choose
a fresh $j$ outside the current bounded collapse domain.
First assign $i$ a ground value if necessary, keeping $j$
fresh. Transpose $i,j$ and correct the high strings and nodes
on the moved slots exactly as in the compatibility calculation.
The collapse conditions are compatible, and the two orbits
are distinct by the generic disagreements. Thus the resulting
rank-preserving $\mathsf{An}$ model itself cannot satisfy
$V=\mathrm{HOD}_{\mathrm{Ord}^\omega}$.

Consequently the mixed assertion requires an additional
construction. In particular, absence of new ordinal sequences
in a comparison argument cannot by itself supply the missing
definability. A forcing which adds sequence parameters for
the moving orbits can evade this obstruction.
