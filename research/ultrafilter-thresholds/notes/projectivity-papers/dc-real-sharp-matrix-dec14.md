# The sharp real-quantifier bound inside the third-order separator

This supplement uses [the simultaneous trace criterion and its real model](finite-thresholds/real-case.tex).
Write $R=2^\omega$. We use the *bare unary language* with number
variables, real variables and variables for subsets of $R$.
An atomic query to a third-sort predicate is $x\in A$ with a real
variable $x$. In particular a recursively computed real need not
be a term of that language. Real equality can be expanded
arithmetically. Equality at the third sort is understood extensionally
and expanded **before** counting real quantifiers. We do not take
equality or other quantified tests of a whole predicate as primitive
arithmetic operations.

**Theorem.** There is a parameter-free sentence
$$
       \Phi\ \equiv\
       \forall A\subseteq R\ \exists B\subseteq R\
       \forall x_1,\ldots,x_k\in R\quad
                       \theta(A,B,\vec x)
                     \tag{1}
$$
with $\theta$ arithmetic in the displayed variables, such that
$$
 \mathrm{ZF}+\mathsf U_3\vdash\Phi,\qquad
 \operatorname{Con}(\mathrm{ZF})
     \Longrightarrow
 \operatorname{Con}(\mathrm{ZF}+\mathrm{DC}+\neg\Phi).
$$
In fact (1) can be chosen equivalent in $\mathrm{ZF}$ to the
negation of the real-sort trace criterion, with the explicit
presentation below.

In the opposite direction every sentence of the form
$\forall A\subseteq R\,\exists B\subseteq R\,\psi(A,B)$ with
$\psi$ having only existential real quantifiers in negation normal
form and arbitrary number quantifiers, provable in $\mathrm{ZFC}$,
is provable in $\mathrm{ZF}+\mathrm{DC}$. This includes the
$\Sigma^1_1$ matrix and the arithmetic matrix. Fixed finite tuples
of predicates work equally well for this implication.

Consequently within these prefixes the negative real-quantifier
polarity is necessary and one universal real block suffices for
the $\mathsf U_3$ lower bound. The upper bound for $\mathsf U_4$
in the finite threshold theorem applies to this fragment. At
the outer level the one-block universal third-sort fragment with
arbitrary projective matrix is already choice-conservative over
$\mathrm{ZF}+\mathrm{DC}$, by the same-real model argument of §5.

## 1. Why explicit syntax matters

One can initially write down a candidate solution using indexed
bit tests $B(\vec x,n)$. There is a genuine obstacle to merely
treating them as unary atoms $B(v)$ in the presence of number
quantifiers. In the strict unary language and for fixed values
of other parameters, a formula
$\exists\vec x\ \vartheta(B,\vec x)$ with arithmetic $\vartheta$
defines an open set of predicates in $2^R$. For a fixed tuple
$\vec x$, only finitely many real arguments of $B$ are queried,
even when the arithmetic part uses arbitrary number quantifiers.
Thus this syntactic form is not closed under universal number
quantification. For distinct uniformly recursive reals $r_n$,
the statements $B(r_n)$ have uniformly existential-real
presentations, but $\forall n\ B(r_n)$ is not open. This issue
persists with Choice.

The way around it for (1) is to use some of the *existential*
predicate $B$ for certificates of number witnesses. Only
universal real tests are then needed to check these certificates.
The mechanism is exact in every model with no free ultrafilter
on $\omega$. In other models an independent disjunct will make
(1) true.

## 2. A finite compilation lemma

At the intermediate stage allow finite lists of predicates on
finite products of $R$ and $\omega$, including predicates with
no arguments. Use ordinary recursive tags and disjoint columns
of a real to represent all tuple arguments. Arithmetic graph
tests for these tags use no third-sort predicates. For example
the code for $(x,n)$ has a prefix marking its arity, a
self-delimiting integer part, and the bits of $x$ in a reserved
column. There is a uniform arithmetic graph of this coding
operation, with a unique real value for all arguments.
All finite lists of relations can therefore be regarded as a
single unary predicate when the arguments are explicit.

**Lemma.** Suppose a candidate verification, for each fixed
universal predicate $A$, has the form
$$
        \exists\vec B\quad
        \forall\vec x\in R\quad \vartheta(A,\vec B,\vec x),
                    \tag{2}
$$
where the auxiliary $\vec B$ are mixed-arity predicates as
above. The matrix allows arbitrary number quantifiers and
predicate applications at the displayed real arguments and
number terms. It may also use fixed recursive codings with
arithmetic, predicate-independent graphs. There is an effective
translation to the form $\exists B\ \forall\vec z\ \theta$
of (1) such that:

* Every true instance of (2) gives a true translated instance
  in $\mathrm{ZF}$.
* In $\mathrm{ZF}$ with no free ultrafilter on $\omega$ every
  true translated instance gives a true instance of (2).

**Proof.** Include the proposed $\vec B$ among the components
of the new predicate, along with truth tables $T_\psi$ for
the finitely many subformulas of $\vartheta$. Use free
arguments from the real tuple and the appropriate number
assignments. Require the top entry true at each real tuple.
Atomic and Boolean clauses use their truth definitions. Use
only negation, conjunction and existential number quantifiers
in the arithmetic syntax.

For a node $\psi(\vec x,\vec m)=\exists n\,
\chi(\vec x,\vec m,n)$ require at every indicated assignment
$$
 \begin{aligned}
   &\forall n\ [T_\chi(\vec x,\vec m,n)\ \longrightarrow\
                                      T_\psi(\vec x,\vec m)],\\
   &\forall n\
   [T_\psi(\vec x,\vec m)\ \wedge\
                 E_\psi(\vec x,\vec m,\{n\})
                       \ \longrightarrow\ T_\chi(\vec x,\vec m,n)].
 \end{aligned}                                      \tag{3}
$$
Here $E_\psi$ is another component and for each $\vec x,\vec m$
it is required to give an ultrafilter on $\omega$, with
the last argument a real. These axioms have universal real
tests. Require that the whole set be present, the empty set
absent, intersections satisfy the conjunction law and
complements the negation law. In particular one may universally
quantify the reals used as the intersection and complement
outputs and guard the law by the arithmetic graphs of these
operations. No existential real is needed for a singleton
in (3) either.

For an honest solution use true tables and the principal
ultrafilter at the least witnessing $n$ when $\psi$ holds,
and at zero otherwise. These choices for all assignments
form a single definable relation by Separation, so there
is no choice of real witnesses here. Conversely if all
ultrafilters on $\omega$ are principal, (3) gives the
correct existential number clause. Induction proves the
correctness of every truth entry.

To check the final syntax, the clauses now consist of universal
real and universal number quantification applied to finitely
many predicate queries and arithmetic tests without further
quantification of numbers *in the predicate arguments*.
For each occurrence supply a universally quantified real $v$
as its tag. Guard the clause by the conjunction asserting that
all these $v$ are the prescribed arithmetic codes of the
arguments. Replace the queries by the corresponding direct
unary queries, with their original signs. This is equivalent
because the codes exist uniquely. The universal number
assignments can be commuted past the universal tag arguments.
The guards and the remaining predicate-free arithmetic tests
may contain number quantifiers of either kind. There are only
finitely many clauses, each with a finite tuple of universal
reals. Their conjunction can be given one common finite
universal real block. This proves the lemma. $\square$

At this intermediate stage one may also prescribe a single
real, or a total real-valued function of a finite list of
real arguments, by existential bit predicates. For a function
$u$ use a component $B_u(\vec x,n)$. It always gives a
total real at every $\vec x$ by Separation. A test using
that value is written with a universally quantified real $v$
and the implication whose antecedent is
$$
               \forall n\ [v(n)=1\ \longleftrightarrow\
                                      B_u(\vec x,n)].
                                                        \tag{4}
$$
The antecedent is an arithmetic formula in the mixed-arity
predicates. The preceding lemma handles its number quantifier
even in negative position. Several functions are checked by
using one such real argument for each required value. Real
constants are the zero-input case. These conventions do not
assert that an arbitrary relation has a real uniformization.
We construct all functions explicitly below.

## 3. A presentation of the real-sort criterion

Use the real-sort model and transfer theorem cited above.
We give a presentation spelling out which data are fixed
before a challenge by a set of reals.

Let $\Lambda$ be the set of first constructible codes for
countable ordinals, one for each ordinal below $\omega_1^L$.
Work under the static requirement $\omega_1^L=\omega_1$.
One may include a predicate for $\Lambda$ and require it to
give exactly these codes. This assertion is projective. To
test a constructive code, use a real coding a sufficiently
high countable wellfounded level of $L$ containing the code
and its constructible predecessors, with satisfaction and
hierarchy tables. Check that its code is a wellorder and
that no earlier real in the canonical $L$-order codes an
isomorphic wellorder. Equivalently quantify over the
constructible real predecessors and real isomorphisms.
Constructible reals occur below $\omega_1^L$ by condensation,
and preceding levels compute the canonical order compatibly.
The canonical ordering of $\Lambda$ by represented ordinal
is a wellorder in the universe. The same coding for $L[c]$
makes $x\in L[c]$ a projective relation on real inputs.
These are the real-code tests in the common criterion.

Use fixed predicates for the following data.

* A cover $R=\bigcup_{i\in\Lambda}U_i$ such that for each
  $i$ there is a real $c$ satisfying
  $H(i,c)\iff U_i\subseteq L[c]$. Include $H$ as a predicate
  required to express exactly this relation.
* A pair of decoders
  $D(r)=(S_r,E_r)$ for $S_r\subseteq\Lambda$ and
  $E_r\subseteq\Lambda^2$. A separate requirement below
  is that the simultaneous decoder be onto. Its first
  projection already gives (T3).
* A predicate $K(z)$ testing that $E_z$ is a strict
  wellorder of $S_z$ with no extraneous pairs. Use the
  projective test for a linear order and the absence of
  a descending sequence of real codes. This suffices in
  $\mathrm{ZF}$ because a nonempty bad subset has a
  first element in the fixed order of $\Lambda$, and one
  can recursively take first smaller elements within it.
  If $D$ is onto, the valid $z$ represent all ordinals
  below $\kappa=\omega_2$.
* A membership table $F(y,i,j,z,x)$, for reals $y,x$,
  $i,j\in\Lambda$ and $K(z)$. Require its entries to
  be subsets of $U_i$. Require invariance in $z$ under
  isomorphisms given by decoded relations. All actual
  isomorphisms will be available when $D$ is onto.

All of these static requirements, apart from the stated
surjectivity, are one fixed projective formula $P$ of the
proposed data. They include the exact tests for $\Lambda,H,K$
and $\omega_1^L=\omega_1$. Values of relations outside their
intended arguments can be masked off. The subset convention
on the table loses nothing since the equality required of it
is with a subset of $U_i$.

The remaining conditions are surjectivity of the simultaneous
decoder, the absence of a nice choice set, and
$$
 \forall X\subseteq R\quad\exists y\in R\
 \forall i\in\Lambda\quad\exists j\in\Lambda\
 \exists z\in K\quad\forall x\in U_i\
        [x\in X\ \longleftrightarrow\ F(y,i,j,z,x)].
                                                     \tag{5}
$$
These are exactly the requirements of the real trace theorem
with the coding just specified. In particular they imply
$\neg\mathsf U_3$ over $\mathrm{ZF}$. They hold in the
model of $\mathrm{ZF}+\mathrm{DC}+\Psi_1$ constructed in the
real-sort proof. One chooses the simultaneous decoder there by
pairing subsets of $\omega_1$ into one such subset, and the
trace table is indexed by the represented ordinal.

## 4. A closed universal test for the negation

We now express the negation of the existence of such good
data by (1). The universal $A$ contains candidate data of §3
and candidate truth tables for the finitely many subformulas
of $P$. These tables have real and number assignments as
arguments. They can be true or false on each assignment
independently of other assignments until the local clauses
are imposed. An actual complete set of correct truth tables
exists for any data by the ordinary finite recursion on
the fixed formula $P$. This is a recursion through formulas
of fixed finite syntax, with no class truth predicate.

For each $A$, allow $B$ to specify one of the following
certificates. Branches are tagged by finitely many bits.
A choice of one branch can equivalently be written as a
finite disjunction of universal tests on independent
universal real tuples. We first describe the tests using
the intermediate syntax of §2.

**An incorrect static table or a false root.** A false root
is tested directly. For an incorrect atomic or Boolean truth
clause, specify the offending finite assignment by real bits
and integers and check the discrepancy. For a number quantifier
the discrepancy is arithmetic. For a real existential clause
$$
           T_\psi(\vec v)\ \longleftrightarrow\
                       \exists w\in R\ T_\chi(\vec v,w)
$$
either a false parent and true child are witnessed by a
finite assignment, or a true parent and all children false
are witnessed by the parent assignment and a universal real
test over $w$. Use (4) for the specified assignment.
Number assignments can also be presented as real codes of
finite tuples of integers with an arithmetic validity check.
Use negation and existential quantifiers as the primitive
quantifier syntax. Thus any failure of the static projective
assertion leaves a certificate regardless of the proposed
tables. If there is no failure and the proposed tables are
correct, this branch is unavailable.

**A missing decoder value.** Give as part of $B$ a subset
$S\subseteq\Lambda$ and a relation $E\subseteq\Lambda^2$.
For each real $r$ require a point of disagreement with
$(S_r,E_r)$, using a bit-coded function of $r$. Its possible
values are tagged members of
$\Lambda\sqcup(\Lambda\times\Lambda)$, coded by reals.
Use (4) and verify that the indicated point is valid and that
the membership bits disagree. If the decoder misses the pair,
choose at each $r$ the first disagreement in the fixed wellorder
of the tagged domain. This defines a single function on $R$.
Conversely any such function certifies failure of surjectivity.

**A nice choice set.** Use one component of $B$ for that
set. The tests of invariance under finite changes and opposite
answers on complementary pairs are universal in reals with
arithmetic matrix.

**A failure of the trace condition.** Give $X\subseteq R$,
a function $i(y)$ with values in $\Lambda$, and a further
real-valued function $u(y,j,z,c)$. Require $i(y)\in\Lambda$
for every $y$, and for all real arguments with
$j\in\Lambda$, $K(z)$ and $H(i(y),c)$ require
$$
       u(y,j,z,c)\in U_{i(y)},\qquad
       [u(y,j,z,c)\in X]\ \longleftrightarrow\
                 \neg F(y,i(y),j,z,u(y,j,z,c)).
                                                     \tag{6}
$$
Use (4) for all proposed function values. If (5) fails,
choose the first failing $i(y)$ in the wellorder of
$\Lambda$. Every required disagreement set in (6) is
nonempty and lies in $U_{i(y)}\subseteq L[c]$. Choose
its first member in the canonical $L[c]$-order, using a
fixed default on arguments not subject to the test. This
choice is uniform by definition in the ambient universe:
the **argument** $c$ supplies the wellorder, while $X$
and all the predicates may be external to $L[c]$.
There is no choice of an enumeration of the pieces or of a
real $c$ for each piece. Conversely, if the static clauses
hold, some $c$ exists for each indicated $i(y)$. For that
$c$ the function certifies disagreement with every proposed
$j,z$, proving the failure of (5).

All four alternatives have exactly the syntax (2), since
each residual complex projective predicate such as $H$ or
$K$ is taken directly from the universal data and verified
separately by the static table check. Only finitely many
such tests and clauses occur. Apply the compilation lemma
to get (1).

If $\mathsf U_3$ holds, no good data can exist. For any
$A$, use the first applicable failure. The constructions of
the honest functions and tables show in $\mathrm{ZF}$ that
the compiled formula holds. Conversely, suppose there are
good data. Use them with their actual truth tables as $A$.
There is no free ultrafilter on $\omega$, since any such
ultrafilter is a nice choice set. Thus the converse in the
compilation lemma applies. None of the four branches can
hold, so (1) is false. This proves the asserted equivalence
and, by the witnessing model, the relative nonprovability.

## 5. The opposite polarity

Fix a ground $V\models\mathrm{ZF}+\mathrm{DC}$ and a finite
tuple of predicates $A$ on $R$. Use countable partial maps
from $\omega_1$ to $R$, ordered by extension. The union of a
descending countable sequence is a condition by countable
choice. Dependent choice lets one decide successively every
bit of a real name below any starting condition and then
take a lower bound. Thus no reals are added. By density the
generic map enumerates the old $R$. Code the entire evaluation
of these reals, together with the membership of each
enumerated real in each of the fixed predicates, by one
bounded set of ordinals $z$. Then $L[z]$ is a choice model
with exactly the original reals and all the original
parameters $A$. All the needed coding uses ordinal pairing.
In particular each projective formula in just these fixed
parameters and old reals is absolute between $L[z]$ and $V$.

Suppose in $L[z]$ there are predicates $B$ satisfying a
matrix with only existential real quantifiers in negation
normal form and arbitrary number quantifiers. A finite
verification tree of the formula has choices at existential
quantifiers and at disjunctions, and retains both children
at conjunctions and all children at universal number
quantifiers. The tree has finite depth and at most countable
branching, since each existential real node retains one
witness only. In $L[z]$ one can choose such a successful
tree, with all finite assignments and selected witnesses.
Its data of real and integer labels are coded by one real.
Include in this real every argument queried of the
predicates $B$ and its answer. There are only countably
many such queries. The real code thus belongs to $V$.

In $V$ take for each component of $B$ exactly the real
arguments at which the recorded answer is positive.
The transcript is consistent, since it came from an actual
tuple of predicates, and these replacements agree with all
recorded negative queries as well. All atomic tests in the
tree now agree, and induction upwards gives the matrix in
$V$. This also permits fixed recursive real coding functions
of the displayed arguments, since the corresponding real
arguments are the same in the two models. No uniform choice
of these witnesses for varying $A$ is required.

The positive-fragment conservativity assertion even tolerates
primitive equality between third-sort variables. In the
choice model record the finite equality pattern of all fixed
and proposed predicates. For each pair of distinct classes of
this pattern, record one real where the predicates disagree
and their two answers there. For each class containing an
old predicate use that old predicate for its entire class.
For other classes combine the positive answers of all their
members in the recorded transcript, including the extra
disagreement tests. These replacements realize exactly the
same equality pattern. The observation about open sets in
§1 concerns the strict syntax with third-sort equality
expanded, as initially stated.

This proves the converse result by forcing and relativization
to $L[z]$, without a transitive-model assumption. It also
explains why number quantifiers surrounding positive
existential real quantifiers cause no difficulty in this
direction, even though the bare unary syntax need not be
closed under the corresponding formal prenex manipulations.
For the outer one-block universal third-sort fragment,
there is no additional $B$ to pull back. Absoluteness of the
projective matrix on the fixed parameters suffices directly.
