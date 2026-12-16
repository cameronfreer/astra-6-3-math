# A necessary end-homogeneity condition in a sealed tower

Write \(R=2^\omega\), \(X=\mathcal P(R)\), \(I=\mathcal P(X)\).
All power sets without superscripts are computed in the ambient
model \(V\). Let \(W=L(R)\). The ordinal parameters in type
comparisons below are unrestricted.

## 1. The restriction ideal

Suppose \(U\) is a free ultrafilter on \(I\) and is closed under
intersections indexed by arbitrary ordinals. Call an index set
admissible here if it is a countable union of individually
wellorderable sets. No simultaneous sequence of wellorders is
assumed. Then \(U\) is closed under intersections indexed by
any admissible set. Indeed take the intersection on each piece,
then the countable intersection of the resulting uniquely specified
sets. Similarly this holds for surjective images of admissible sets.

Define
\[
 J=\{Y\subseteq X:\text{the image of }U
              \text{ under }A\mapsto A\cap Y\text{ is principal}\}.
\]
This is a proper ideal on \(X\), closed under unions indexed
by admissible sets. For each \(Y\in J\) the unique principal
restriction is the intersection with \(Y\) of
\[
                    A_*=\{x\in X:\{A:x\in A\}\in U\}.
\]
Thus \(Y\in J\) exactly when \(U\)-almost every \(A\) satisfies
\((A\triangle A_*)\cap Y=\varnothing\), proving the assertion.
In particular singletons are small. If \(Y\) is positive and
\(f:Y\to Z\) has admissible range, one fiber of \(f\) is positive.

This last fact does not assert that \(J\) is maximal.

## 2. Coding simultaneous types

Suppose \(R=\bigcup_n R_n\) is an increasing exhaustion definable
in \(W\) from ordinals, each piece wellorderable there of cardinality
at most \(\nu\), an infinite initial ordinal of \(W\). Put
\(\kappa=(\nu^+)^W\). Suppose additionally that

* \(X_n=\mathcal P(R_n)\) is the same in \(V\) and in \(W\).
* In \(W\) the disjoint union of the \(X_n\)'s is an image of \(R\).
* In \(V\) the set \(\mathcal P(\kappa)\) is admissible.

For \(m<\omega\), compare tuples of elements of \(X_n\) by their
types in \(W\) over \(R_m\), allowing finitely many individual
real parameters from \(R_m\). Equivalently compare them by all
subsets of the tuple space definable with those parameters and
ordinals. This relation is uniformly definable in \(W\) by
satisfaction in rank segments and reflection. It is generally
incorrect to use full truth in \(W\) as an internally definable
predicate.

**Lemma 1.** Fix \(m\) and a positive arity \(k\). There is a
map \(c:X^k\to\mathcal P(\kappa)\) in \(V\) such that
\[
 c(\bar a)=c(\bar b)
 \quad\Longleftrightarrow\quad
 \text{for all }n,\ \bar a\restriction R_n,\bar b\restriction R_n
         \text{ have the same type in }W\text{ over }R_m.
\]
Here the restriction acts by intersecting each entry with \(R_n\).

**Proof.** In \(W\) fix just one wellorder of \(R_m\). Wellorder
the codes of possible separating tests, using ranks, ordinal
parameters, formula numbers and this wellorder for finite tuples
of real parameters. Use a set-like class wellorder. For all
pairs of distinguishable tuples at all levels \(n\), take the least
separating test, including \(n\) in its code. The resulting set
\(D\) of tests is wellordered and, if nonempty, is a surjective
image of \(R\). Indeed the disjoint union of the pair spaces
is such an image by finite coding. Replacement applies because
rank-segment satisfaction suffices.

Every wellordered image of \(R\) injects into \(\kappa\) in \(W\).
Use a fixed surjection to the image. Each restricted range on
\(R_n\) has order type below \(\kappa\), so a point is specified
by the least such \(n\) and its order rank in that restricted
range. This needs no simultaneous wellorders of the \(R_n\)'s.
Fix an injection of \(D\) into \(\kappa\). The truth values of the
tests in \(D\) on the corresponding restrictions of \(\bar a\)
give the desired code in \(V\). The individual test tables belong
to \(W\) and can be used together as a single ground parameter.
\(\square\)

For example, these coding hypotheses hold in a tower
\(M_n=L[x_n]\subset M_{n+1}\) with \(R_n=R^{M_n}\) as above,
\(\nu=\omega_1^L=\omega_1^V\),
\(\omega_2^{M_n}\nearrow\kappa\) strictly, with
\(\kappa=\omega_2^W\), and every subset of \(\kappa\) in \(V\)
belonging to some \(M_n\). Here we assume the sequence of layers
is definable in \(W\) from ordinals, without a distinguished
sequence of generators.

Indeed code subsets of \(R_n\) by subsets of \(\nu\) using one
enumeration from \(M_n\), then use capture and nesting.
In \(W\) there is a surjection \(R\to\kappa\). For each \(n\)
and any real generating \(M_{n+1}\), take its constructibly
least surjection from \(\nu\) onto \(\omega_2^{M_n}\), and use
real codes of countable ordinals to evaluate it. Vary the real
and \(n\). Using this surjection and real generators of \(M_j\)
one enumerates the subsets of \(R_n\) in \(M_j\), \(j\ge n\),
using indices below \(\omega_2^{M_j}\) by GCH in \(L[x_j]\).
Finally \(\mathcal P(\kappa)\) is the union of its individually
wellorderable parts in the \(M_n\)'s.

## 3. End-homogeneous lists

**Proposition 2.** For each \(m\) there is a positive
\(Y\subseteq X\) whose projections at every level \(n\) have a
single type over \(R_m\). For every positive integer \(k\) there
are distinct \(a_0,\ldots,a_{k-1}\in Y\) such that for all
\(i\le j<k\), at every level \(n\),
\[
 (a_0,\ldots,a_{i-1},a_i)\restriction R_n
  \quad\text{and}\quad
 (a_0,\ldots,a_{i-1},a_j)\restriction R_n
\]
have the same type in \(W\) over \(R_m\).

**Proof.** First use Lemma 1 at arity one and localize to a
positive fiber. At step \(i\), with the preceding entries fixed,
localize the current positive set to a positive fiber of
\(x\mapsto c(a_0,\ldots,a_{i-1},x)\). Choose \(a_i\) there and
discard that singleton before the next step. Earlier decisions
persist on the smaller set. Only finitely many choices are made.
\(\square\)

For all sufficiently large \(n\) the projected entries of any
one of these lists are distinct. The reason is that the \(R_n\)'s
increase to \(R\), so a witness to each of the finitely many
inequalities eventually occurs. No simultaneous choice of
increasingly long lists follows from this observation.

## 4. A finite-group obstruction

For a group acting on a set, say a list of distinct points
\(a_0,\ldots,a_{k-1}\) is end-homogeneous if the pointwise
stabilizer of the points before \(a_i\) can send \(a_i\) to
each \(a_j\) with \(j\ge i\).

**Lemma 3.** If the group is solvable of derived length at most
\(d\), any end-homogeneous list has length at most \(2^d\).

**Proof.** Induct on \(d\), the trivial group giving the bound 1.
Take an abelian normal subgroup \(N\) with quotient of derived
length at most \(d-1\), for instance the last nontrivial term
of the derived series in the nontrivial case. Project to the
\(N\)-orbits. If any two projected entries agree, then from the
earlier of these two entries onward all the projected entries
agree. Indeed the stabilizer of the earlier entries including
the first one in this orbit fixes that orbit and is transitive
on the remaining list in the sense of the definition.

The initial part through the first entry of the final constant
block projects to a list of distinct orbits, end-homogeneous
under the quotient. Its length is at most \(2^{d-1}\). If the
projections were all distinct, this already suffices. Otherwise
the rest of the list is in the \(N\)-orbit of a point already
fixed by the stabilizer of that initial part. The intersection
of that stabilizer with \(N\) fixes the whole orbit pointwise,
by commutativity of \(N\). On the orbit the stabilizer therefore
acts through a subgroup of the quotient. The remaining list
is end-homogeneous for this action and has length at most
\(2^{d-1}\). Add the two bounds. \(\square\)

Let \(Y\) be as in Proposition 2. Write \(T_n\subseteq X_n\)
for the entire type class over \(R_m\) of its projected elements.
If \(T_n\) is finite, let \(G_n\) be the group of permutations
of \(T_n\) preserving the restrictions of all relations of finite
arity on \(X_n\) definable in \(W\) over \(R_m\).

**Corollary 4.** For every \(d<\omega\), at every sufficiently
late \(n\), either \(T_n\) is infinite or \(G_n\) is not
solvable of derived length at most \(d\).

**Proof.** Use a list of length \(2^d+2\) from Proposition 2
and take \(n\) sufficiently large that its projections are
distinct. Write \(t_i=a_i\cap R_n\). The first point \(t_0\)
defines \(T_n\) using the type equivalence relation. If \(T_n\)
is finite, the remaining list is end-homogeneous under its finite
relational automorphism group fixing \(t_0\).

To verify this last assertion, suppose no permutation preserving
all the indicated relations and fixing \(t_0,\dots,t_{i-1}\)
sends \(t_i\) to \(t_j\), with \(1\le i\le j\). Already finitely
many relations prevent this, since the permutation group is
finite. The isomorphism type of the resulting finite relational
structure with the distinguished tuple
\((t_0,\ldots,t_{i-1},t_i)\) is given by integer data. The test
that the structure with a proposed tuple has that finite
isomorphism type is definable over \(R_m\), using the first entry
to define the domain. This separates the two tuples in
Proposition 2, a contradiction. Lemma 3 now gives the result.
\(\square\)

This is a necessary restriction on a model carrying \(U_3\)
under the stated hypotheses. It does not construct a model
where the finite-group obstruction is forced by a projective
sentence. Nor does it upgrade end-homogeneity to agreement of
all increasing subtuples. For example, on the leaves of a binary
rooted tree one can take successively later first divergences
from a fixed branch. The stabilizers have the required forward
moves, while pair types record the first divergence. The full
automorphism groups of those trees have unbounded derived length.
