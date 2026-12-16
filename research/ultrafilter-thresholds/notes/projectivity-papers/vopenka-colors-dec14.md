# Amalgamation of ordinal-definable labels

Research note, 14 December 2026

Write \(R=2^\omega\). Suppose \(V=L(R)\), and let
\(Y\subseteq\mathcal P(R)\) be ordinal-definable. For a finite
tuple \(t\) of reals put
\[
                       D_t=Y\cap \mathrm{OD}_t .
\]
Use satisfaction in rank segments and reflection for this
definition. In particular \(D_t\) is uniformly definable from
\(t\), and \(D_t\subseteq D_{t,u}\). Each element of \(Y\)
belongs to some \(D_t\).

**Theorem.** Assume the following.

1. \(D_t\ne Y\) for every finite tuple \(t\).
2. For every \(t\), if \(P,Q\) are nonempty \(\mathrm{OD}_t\)
   sets of real tuples of fixed finite lengths, there exist
   \(u\in P,\ v\in Q\) such that
   \[
                   D_{t,u}\cap D_{t,v}=D_t.                 \tag{1}
   \]

There is a model \(N\) of ZF in a forcing extension of
\(\mathrm{HOD}\) that agrees with \(V\) on all sentences of
second-order arithmetic and that contains an amorphous subset of
\(\mathcal P(\mathcal P(R^N))\). In fact one may obtain an
amorphous subset of \(\mathcal P(R^N)\), giving projective
transfer already to \(U_2\). The same proof works with a fixed
real parameter throughout.

## 1. The forcing

Let the ground be \(H=\mathrm{HOD}^V\). In \(V\) describe a
condition by
\[
                         (s,P,c),
\]
where \(s\subseteq\omega\) is finite, \(P\subseteq R^s\)
is nonempty and OD, and \(c\) is an OD assignment taking
\(x\in P\) to a map
\[
                 c(x):D_x\longrightarrow \omega\cup\{\bot\}.
\]
The numerical values used throughout \(P\) lie in a fixed
finite set. The null value \(\bot\) does not name a column.
An extension enlarges \(s\), projects into \(P\), and, at
each tuple, extends the previous map pointwise. There is a
natural weakest condition if one requires the value \(\bot\)
on \(D_\varnothing\) throughout. Make that harmless convention.

Take canonical ordinal codes for the OD relations in this
description. All predicates and assignments have bounded rank,
so the index sets are sets. For example one may enumerate
the distinct eligible subsets by their least definition codes.
The order on the codes is an OD relation on ordinals and thus
belongs to \(H\). The same applies to all of the operations on
codes below, in particular projection, evaluation of tests,
and the two permutation actions. The forcing and its names
use these codes in \(H\). No actual set of non-OD reals needs
to belong to \(H\).

One can always add new indices to the support, allowing arbitrary
new real entries, and give the null value to all newly available
labels. One can restrict a predicate to any nonempty OD part.
In particular the filter decides each OD test on any finite
tuple of indices. If a ground sequence of such tests in \(H\)
covers the possible tuples of a condition, a generic containing
it accepts one of the tests, since the restrictions to those
meeting a condition are dense below it. We use this also for
sequences indexed by \(\omega\).

Each integer \(i\) occurs as a value somewhere on a dense
set. Given a condition, choose one actual \(t\in P\) in \(V\).
By the first hypothesis some \(y\in Y\setminus D_t\) has the
form \(f(t,u)\) for an OD function and a further finite tuple
\(u\), since \(V=L(R)\). Extend the support by the length of
\(u\), and restrict to pairs with the displayed function defined
and outside \(D_t\). This is a nonempty OD predicate on pairs.
Give this one new label the value \(i\), and the other new labels
the null value.

## 2. The interpreted structures

Work in \(H[G]\) for this forcing. A real term consists of
a finite index tuple and an OD function of its entries with
values in \(R\). Its value in \(H[G]\) is the real whose bits
are the outcomes of the corresponding OD tests. Write \(R_*\)
for the range of these terms. They can be indexed by a set
in \(H\), using the same ordinal coding as in part 1.

Two real terms are equal precisely when the OD equality test
is accepted. For inequivalence, the tests for individual
disagreeing bits cover the inequality predicate. The generic
accepts at least one. The same argument shows that the outcome
of any fixed formula of second-order arithmetic on finitely
many terms is its actual truth in \((\omega,R_*)\). Indeed
arithmetic tests are computed by bits, Boolean connectives
are preserved, and existential integer quantification is a
countable union of tests. If an existential real test is
accepted, a new index for a witness can be added densely
below it. Use the existential matrix itself to restrict
the extended predicate and extend the map by the null value
on new labels. Conversely each term witnessing the matrix
implies the original test. This proves the assertion by
induction on the fixed formula.

Likewise take terms valued in \(Y\), defined by OD functions on
finite index tuples. Allow partial functions when their domains
are accepted. Interpret such a term \(a\) by the subset \(a^*\)
of \(R_*\) consisting of the values of real terms for which the
membership test is accepted. Terms passing the equality test
have equal interpretations. If they pass the inequality test,
one can densely add a new index for a real distinguishing them,
so the converse holds as well.

The generic assigns the term \(a\) a value in
\(\omega\cup\{\bot\}\). Indeed after including the indices
used by \(a\) its actual value belongs to \(D_x\), and one
may restrict the predicate to decide its color. The extension
order and the equality test make this well defined on the
interpretations. Put
\[
 A_i=\{a^*: a\text{ has color }i\},\qquad
 \mathcal A=\{A_i:i<\omega\}.
\]
The sets \(A_i\) are disjoint and nonempty. The construction
uses sets of names with their tests in \(H\), and hence
\(\mathcal A\) exists in \(H[G]\).

Let \(N=L(R_*,\mathcal A)\), including the transitive closure
of the two displayed parameters at its base. It satisfies ZF.
Each individual element has an ordinal definition there from
the two parameters and finitely many members of their transitive
closure, by induction through constructibility. Thus we need
only finitely many real terms, label terms, and \(A_i\)'s
as additional parameters.

## 3. Amalgamation

Fix \(r=(s,P,c)\), and suppose \(p,q\le r\) have supports
intersecting exactly in \(s\). If their predicates have a
common point in their projections to \(s\), they are compatible.
Indeed fix such a point \(t\) in \(V\). The two fibers are
nonempty and \(\mathrm{OD}_t\), so (1) provides \(u,v\)
whose label sets meet only on \(D_t\). There both maps agree
with \(c(t)\). Use as new predicate the OD set of all such
combined tuples, and merge the two maps, giving the remaining
labels the null value. This is the desired condition.

Finite permutations of tuple indices act by renaming coordinates.
They fix \(R_*,\mathcal A\), and each \(A_i\), and fix terms
whose indices are fixed. Finite permutations of the numerical
colors act on the maps alone, fixing the null value. They fix
all individual interpreted real and label terms, and permute
the \(A_i\)'s in the indicated way. Both actions are defined
on the coded forcing in \(H\).

## 4. No further reals

Fix a formula defining a real in \(N\) from the permitted
parameters, with a default value in case unique existence
fails. Take a condition \(r=(s,P,c)\) in the generic including
all the indices of the terms and deciding any needed domain
tests. For each integer \(k\), let \(P_k\subseteq P\) be the
union of the projections to \(s\) of predicates of extensions
of \(r\) forcing bit \(k\) to be one. This is a uniformly OD
sequence in \(V\). Indeed the sequence of sets of codes of
the extensions forcing these assertions belongs to \(H\) by
the forcing theorem in \(H\), so it is OD in \(V\).

No extension forcing zero has projection meeting \(P_k\).
Otherwise take an extension forcing one witnessing the overlap,
move its extra indices off those of the first extension by
a finite permutation fixing \(s\), and use part 3. The bit
test and its parameters are fixed by that permutation, giving
a contradiction. Therefore the real in question is read by
the OD real term
\[
                       t\longmapsto\{k:t\in P_k\}.
\]
This proves \(R^N=R_*\), and part 2 gives the asserted
projective agreement.

## 5. Amorphousness

Take \(D\subseteq\mathcal A\) in \(N\), specified by a
definition as before. Fix \(r=(s,P,c)\) covering all its
tuple indices. Let \(J\) be finite and include all column
parameters of the definition and all numerical values used
in \(c\). For \(i,j\notin J\), suppose \(p\le r\) forces
opposite decisions about \(A_i,A_j\) in \(D\). First
interchange colors \(i,j\), and then move the extra indices
of \(p\) off its original support outside \(s\). The new
condition \(q\le r\) forces the reversed decisions. Its
projection to \(s\) is the same, and the definitions and
their parameters were fixed. Part 3 gives compatibility,
a contradiction. Thus \(D\) is finite or cofinite. The
cofinite filter on \(\mathcal A\) gives the free ultrafilter
after pushforward by inclusion.

To see the stronger conclusion, enumerate the OD partial maps
\(f_\xi:R\to Y\) by their ordinal codes in \(V\), for
\(\xi<\lambda\). They cover \(Y\) since a finite tuple of real
parameters is coded by one real. In \(H[G]\) take their interpreted
graphs on \(R_*\), using OD composition with real terms and the
domain and value tests of part 2. They are well defined on the
interpreted reals by the equality tests. Include the resulting
sequence of graphs as an extra parameter at the base of \(N\).
Both permutation actions fix this sequence. Its transitive
closure only requires ordinal parameters, individual graphs,
and finitely many individual interpreted real and label terms,
so the proofs above apply without change.

For each \(A\in\mathcal A\) take the least \(\xi\) whose graph
has a value in \(A\). Such a graph exists by applying a real
tuple coding function to the finite indices of a label term in
\(A\). The ordinal-valued function on the amorphous set has
finite range, since otherwise the first \(\omega\) distinct
values split the family into two infinite parts by parity.
Thus for one \(\xi\) a cofinite subfamily meets the range of
the interpreted \(f_\xi\). Taking its inverse images yields
pairwise disjoint nonempty subsets of \(R_*\), an injective
image of that cofinite subfamily. This proves the stronger
conclusion. \(\square\)

## 6. Limitation in nested towers

Suppose \(R=\bigcup_m B_m\) with \(B_m\) increasing and
uniformly OD, and every \(B_m\) is contained in the reals
ordinal-definable from some single real. For each \(t\)
choose \(y\in Y\setminus D_t\). There is an \(m\) such that
\(y\) is OD from a finite tuple in \(B_m\). The predicate
on \(u\) saying \(B_m\subseteq\mathrm{OD}_u\) is nonempty
and OD. Taking it on both sides in (1) forces \(y\) into
both label sets. Thus the theorem cannot alone address the
case of a countable tower of real-generated inner models.
