# A common criterion using finite patterns

Work in \(\mathsf{ZF}+V=L(R)\), where \(R=2^\omega\).
Let \(B_m\) be an increasing exhaustion of \(R\). Definitions
over \(B_m\) allow ordinals and finitely many real parameters
from \(B_m\). We state a sufficient condition for a same-real
model of ZF with a free ultrafilter on \(\mathcal P(\mathcal P(R))\).
It incorporates both ordered indiscernibility and the finite-group
construction. No necessity assertion is intended.

## 1. The patterns

Let \(D\subseteq\omega\) have two equivalence relations
\(\approx\,\subseteq E\). Let \(I=D/E\) be infinite, either
with no additional structure or with a linear order having no
largest point. For each \(n\ge1\) and \(s\in[D]^{\le n}\), let
\[
                W_n(s)\subseteq \mathcal P(R)^s
\]
be nonempty. Restrictions of members to \(s'\subseteq s\)
belong to \(W_n(s')\). Let \(m_n\) increase to infinity.

1. All these data are definable over \(B_{m_1}\). All labels from
   earlier rows, taken in any finite list, are definable over
   \(B_{m_n}\) at row \(n\).
2. For each fixed finite \(s\subseteq D\), for all sufficiently
   large \(n\), all members of \(W_n(s)\) have the same type
   over \(B_{m_n}\). This means that no subset definable over
   that base separates two of them.
3. For each fixed \(d,e\), all sufficiently large \(n\) satisfy
   the following on all members of \(W_n(\{d,e\})\). If
   \(d\approx e\) the labels are equal. If \(\neg(dEe)\)
   the labels are distinct.
4. Call a permutation \(h\) admissible if it preserves both
   equivalences and the optional order on \(I\), and for every
   fixed finite \(s\), for all sufficiently large \(n\),
   \[
        W_n(hs)=\{w\circ h^{-1}:w\in W_n(s)\}.
   \]
   For every finite \(S\subseteq D\), some cofinite subset of
   \(I\), or some right tail in the ordered case, has the
   following property. For any \(i,j\) in the subset there is an
   admissible \(h\) taking \(i\) to \(j\) with \(h(d)\approx d\)
   for \(d\in S\).

In 4 the threshold may depend on both \(h\) and \(s\). In 2 the
threshold may depend on \(s\). In particular these assumptions
say nothing about all the labels of a large row together.

**Theorem.** Under 1–4 there is a same-real inner model of a
set-forcing extension satisfying ZF and \(U_3\).

## 2. Conditions and names

A condition is a length \(l\ge1\), an active set \(F\in[D]^{\le l}\),
and a list \((w_n:1\le n<l)\) where \(w_n\in W_n(s_n)\) for
some \(s_n\subseteq F\) of size at most \(n\). An extension
lengthens the list, enlarges \(F\), and requires that every
appended row assign all indices in the old \(F\).
This order is transitive. One can always lengthen, assigning
just the current active set, then enlarge the active set to
include any prescribed finite set.

For \(d\in D\) let \(b_d(n)=w_n(d)\) in the generic sequence,
using the empty set if undefined. Code this sequence by a subset
of the old \(R\). For \(i\in I\), let \(A_i\) consist of all
finite variants of \(b_d\) for \(d\in i\), allowing arbitrary
old subsets of \(R\) as exceptional entries. By 3 these
parameters are nonempty and pairwise distinct. Let \(\mathcal A\)
be the set of \(A_i\)'s with the optional order transported from
\(I\), omitting the indexing map. Take \(N=L(R,\mathcal A)\)
over the transitive closure of the parameters, with the old \(R\).

The resulting model contains the old \(L(R)\). Its elements are
definable in it from ordinals, the distinguished parameters and
finitely many elements of their transitive closure, by induction
on constructibility. We can therefore specify all parameters in
any particular definition using old data and finitely many
\(b_d,A_{[d]_E}\). Indeed a finite variant is specified by a
column and its finitely many exceptional old values. Call the
finite set of indices in the specification its support \(S\).

Any two conditions with the same length and active set have
isomorphic cones by replacement of their initial lists. This
preserves each \(A_i\) and the structure \(\mathcal A\), since
only finitely many values in each column can change. If the
initial values of \(b_d\) for \(d\in S\) match, any forcing
question about such a definition has identical answers at these
two conditions. Each corresponding pair of generics gives the
same structure and parameters for the definition.

## 3. Real preservation

Fix a definition as above and a condition forcing it to specify
a real of \(N\). Enlarge the active set to include \(S\), and
lengthen to \(l_0\) so that all old parameters are definable over
\(B_{m_{l_0}}\) and clause 2 holds for \(S\) at every row
\(n\ge l_0\). Let \(p\) be the enlarged condition. This is
possible since each old parameter is ordinal-definable from a
real. The condition \(p\) itself is definable over \(B_{m_{l_0}}\)
by clause 1.

If two extensions decided some digit oppositely, lengthen them
to a common length \(l\) and enlarge their active sets to a common
\(F\), first ensuring \(l\) is large enough. For
\(u_n\in W_n(S)\), \(l_0\le n<l\), consider the predicate
\[
  \begin{gathered}
     \text{some extension of }p\text{ of length }l
     \text{ with active set }F\\
     \text{has }w_n\restriction S=u_n\ (l_0\le n<l)
     \text{ and forces the digit to be }1 .
  \end{gathered}
\]
It is a ground-model predicate with parameters definable over
\(B_{m_{l_0}}\), by the forcing theorem and clause 1. Its value
is constant on the indicated product of the \(W_n(S)\)'s.
Indeed, eliminate the final argument by existential quantification,
equivalent to using its actual value by clauses 1 and 2 with all
earlier arguments fixed. Repeat in reverse order. The constant
is true because of the extension forcing 1. Apply this to the
restricted labels of the extension forcing 0. The resulting
extension forcing 1 contradicts the cone comparison in Section 2.
Hence \(p\) decides every digit. Such conditions are dense, so
\(N\) has exactly the old reals.

## 4. Comparing tails without uniform automorphisms

Consider a fixed definition of a subset of the domain of
\(\mathcal A\), using support \(S\). Let \(i,j\) and \(h\) be as
in 4. Suppose \(p\) forces membership of \(A_i\) and nonmembership
of \(A_j\). Enlarge its active set \(F\) to include
\(S\cup h^{-1}S\). Increase its length \(l\) past the transport
threshold of 4 for \(F\), past the equality thresholds of 3
for the pairs \(d,h^{-1}d\) with \(d\in S\), and to at least
\(|F\cup hF|\). Continue to denote the condition by \(p\).

Take \(p'\) with the same length, active set \(hF\), and initial
rows obtained by restricting the rows of \(p\) to \(S\).
These are legitimate rows since \(S\subseteq hF\). The supported
column values in the two initial lists are identical.

We compare generics below \(p,p'\) by a simultaneous forcing.
Use pairs of extensions of the same length \(k\), with active
sets \(F',hF'\), such that the transport identity for \(F'\)
holds at every \(n\ge k\). Require in each step that throughout
the appended rows the labels on the previously active set and
its image correspond under \(h\). Other newly activated entries
need not yet match. This is a transitive order. Both projections
meet every dense open set below their respective starting
conditions. To extend one side as prescribed, extend it further
to a common future cutoff past the threshold for its new active
set. On the other side copy just the previously active entries,
transported by \(h\) or \(h^{-1}\), in all the appended rows.
This is allowed by restriction and the old threshold. At the
new cutoff activate the required enlarged set on the other side.
In particular any prescribed extension on either side can be
refined by the projection of a simultaneous condition.

For the two projected generics, \(b_d\) in the first agrees
eventually with \(b_{hd}\) in the second, for every \(d\).
Thus \(A_i\) in the first is exactly \(A_j\) in the second,
and the two structures \(\mathcal A\) agree, including the
optional order. For \(d\in S\) the two representatives \(b_d\)
agree exactly, since after the initial segment the first
generic assigns equal labels to \(d,h^{-1}d\). The two inner
models and the parameters of the definition are identical.
These equalities can be checked in the common simultaneous
extension by absoluteness of the constructible hierarchy over
the fixed sets and ordinals.

It follows that \(p'\) forces membership of \(A_j\). Otherwise
a contrary extension could be lifted by the second projection.
Now enlarge the active sets of \(p,p'\) to \(F\cup hF\) without
changing their initial lists. The cone comparison in Section 2
contradicts the opposite answers about \(A_j\). The reversed
membership case is identical.

Every subset in \(N\) of the domain of \(\mathcal A\) is thus
constant on some cofinite set or some right tail, respectively.
In \(N\), the cofinite filter or the right-tail filter is a
free ultrafilter, and inclusion of the domain into
\(\mathcal P(\mathcal P(R))\) gives \(U_3\). \(\square\)

## 5. Two specializations

For the [ordered-row argument](ordered-rows-dec14.md), take
\(D=\mathbb Q\) in a recursive enumeration, and both equivalences
to be equality. Let \(W_n(s)\) be all increasing subtuples of
length \(|s|\) of members of \(T_n\), indexed in the order on
\(s\). These families are equivariant under every order
automorphism. For each fixed \(k\), eventual agreement in type
of all increasing \(k\)-subtuples across all members of \(T_n\)
suffices. The additional hypothesis of full tuple homogeneity
in that note can therefore be dropped.

For the [torsor argument](torsors-dec14.md), take \(D=\Gamma\)
in a recursive enumeration. Use \(d\approx e\) for
\(dH=eH\) and \(dEe\) for \(\pi(d)0=\pi(e)0\), in the notation
of its Section 3. Let \(W_n(s)\) consist of the simultaneous
labels
\[
                  d\longmapsto t\,\rho_n(d)L_n\qquad(d\in s)
\]
as \(t\) varies over the frames of row \(n\), coding the
functions by subsets of \(R\). The translations of \(\Gamma\)
are admissible, and the support condition is exactly the
finite-coset construction. It suffices that the displayed
patterns for every fixed \(s\) have one type eventually.
In particular full frame homogeneity from
[the fixed-base lifting theorem](cofinal-lifts-dec14.md)
is sufficient.
