# Finite ordered tuples suffice for a same-real extension with \(U_3\)

Throughout this note \(R=2^\omega\), and \(U_3\) means a free
ultrafilter on \(\mathcal P(\mathcal P(R))\). Work in
\(\mathsf{ZF}+V=L(R)\). The proof uses a dense linear order of
indices. It requires no nontrivial permutation to preserve order on
a finite tuple.

## 1. Hypotheses

Let \(B_m\), \(m<\omega\), be a uniformly definable increasing
exhaustion of \(R\). Write “over \(B_m\)” for ordinal definitions
with finitely many real parameters from \(B_m\). Fix an increasing
sequence \(m_n\) tending to infinity. Suppose there is a sequence
\(T_n\), \(1\le n<\omega\), where \(T_n\) is a nonempty family
of ordered \(n\)-tuples of distinct subsets of \(R\). Make the
following assumptions.

1. The sequences being used are definable over \(B_{m_1}\), and
   any finite list of chosen tuples from the rows before \(n\)
   is definable over \(B_{m_n}\).
2. For fixed \(n\), all tuples in \(T_n\) have the same type over
   \(B_{m_n}\).
3. For each fixed \(k<\omega\) and all sufficiently large \(n\),
   the increasing \(k\)-subtuples of each \(t\in T_n\) have the
   same type over \(B_{m_n}\).

Type comparisons can be made by all subsets definable over the
specified base, using satisfaction in rank segments. Assumptions 2
and 3 imply that the type in 3 is also independent of the row
member \(t\). The usual stronger version of 3 requires this for
all \(k\le n\) on every row.

**Theorem.** Under these assumptions there is a same-real inner
model of a set-forcing extension satisfying ZF and \(U_3\).

## 2. Forcing and the inner model

Let \(Q=(\mathbb Q,<)\). A condition consists of \(l\ge 1\),
a finite \(F\subseteq Q\) with \(|F|\le l\), and rows
\[
     (t_n,i_n),\quad 1\le n<l,\qquad t_n\in T_n,\quad
           i_n:\operatorname{dom}(i_n)\longrightarrow n
\]
where \(\operatorname{dom}(i_n)\subseteq F\) and \(i_n\) is
strictly increasing. An extension increases \(l\), extends the
list of rows without changing earlier rows, enlarges \(F\) and
requires every newly appended row to include the whole old \(F\)
in the domain of \(i_n\). Either the length or the finite set
can be unchanged. Arbitrarily long conditions are dense, and
every fixed rational eventually belongs to \(F\). In fact one
can first lengthen the condition sufficiently, then enlarge
the finite set without appending any further row.

In the generic extension define the \(q\)-column by
\(b_q(n)=t_n(i_n(q))\) where defined, with the empty set otherwise.
Code it by a subset of the old \(R\) using a fixed injection
\(\omega\times R\to R\). Let \(A_q\) consist of the codes of
all sequences agreeing with this sequence from some row onward
and using arbitrary **old** subsets of \(R\) in the finitely many
other rows. Each \(b_q\) is eventually assigned an entry in
every row. For \(q\ne q'\) these entries are eventually distinct,
so \(A_q\ne A_{q'}\). Let \(\mathcal A\) denote the structure
with these \(A_q\)'s as domain, ordered by \(A_q<A_{q'}\)
exactly when \(q<q'\).

Use the inner model \(N=L(R,\mathcal A)\), with the old \(R\)
as a set parameter and with the transitive closure of the
parameters included in the construction. This model of ZF
contains the entire old \(L(R)\). Its elements are definable
from ordinals, \(R,\mathcal A\), and finitely many parameters
from their transitive closure. This follows by induction through
the constructible hierarchy over these sets. Thus all individual
parameters can be specified by ground data, finitely many \(A_q\)'s
and finitely many \(b_q\)'s. In particular a finite variant is
specified by its finitely many exceptional old entries together
with its column. The list of indices used for such specifications
is called the support \(S\subseteq Q\) of a given definition.
The enumeration of the columns by the rationals is not included
as a parameter.

## 3. Two comparisons of conditions

**Finite initial segments.** Two conditions with the same length
and the same finite set have identical possible futures. Replacing
one initial list of rows by the other is an isomorphism of
their cones. The two corresponding generic extensions are the
same, since replacing finitely many rows using ground data is
invertible. All the \(A_q\)'s and \(\mathcal A\) agree, because
the columns have changed in at most finitely many places. If
the specified entries of the columns in \(S\) agree in the two
initial lists, the \(b_q\)'s for \(q\in S\) also agree. Hence
the two conditions cannot force opposite answers about a formula
whose parameters are preserved in this comparison.

**Changing fresh tuples.** Fix a condition of length \(l_0\)
and a forcing question with ground parameters all definable
over \(B_{m_{l_0}}\), also allowing the canonical names used
above for the chosen columns and structure. In a longer condition
keep the length, the finite set and all the finite position maps
\(i_n\) unchanged. Its verdict on that question is invariant
under arbitrary replacements of the \(t_n\)'s for
\(l_0\le n<l\) by other members of \(T_n\). Indeed the forcing
predicate is a ground-model predicate using the given data.
With the earlier tuple values fixed, existential quantification
over the last row is equivalent to using its actual value,
by assumptions 1 and 2. Repeat in reverse order. The position
maps and finite sets consist only of rational and integer data.
The same argument applies separately to forcing a formula
and forcing its negation.

## 4. No new reals in the inner model

Fix a definition of a real in \(N\), including its parameters
as described above. Work below a condition forcing the definition
to specify a real. Increase the condition to include \(S\) in
its finite set and increase its length \(l_0\) so that the
ground parameters are definable over \(B_{m_{l_0}}\) and
assumption 3 holds for \(k=|S|\) at every row \(n\ge l_0\).
This is possible since the old universe is \(L(R)\).

Suppose two extensions decide a digit oppositely. Lengthen them
until they have the same length, large enough for the union of
their finite sets, then enlarge the two finite sets to that
union. In every fresh row both position maps assign the
supported columns in their increasing order, possibly at
different positions. We can replace the tuple in one condition
so that those supported entries agree with the other.

Indeed, for either increasing list \(I\) of \(k\) positions, the
property of a \(k\)-tuple that it occurs at \(I\) in a member
of \(T_n\) is definable over \(B_{m_n}\). Every increasing
\(k\)-subtuple has this property, by the type assumptions and
nonemptiness. This proves the required replacement in each
of the finitely many rows. The second comparison of Section 3
preserves the decisions, while the first now contradicts their
being opposite.

Consequently the enlarged condition decides every digit of the
real and it is old. These conditions are dense below the original
condition. This argument concerns only \(N\). It is not necessary
that the full generic extension preserve the reals, and the
sequences of chosen positions are deliberately absent from
the list of parameters used to build \(N\).

## 5. Right tails give the ultrafilter

Every order automorphism \(\pi\) of \(Q\) acts on conditions
by replacing \(F\) by \(\pi F\) and each position map by its
transport along \(\pi\). It carries column names to the
corresponding permuted column names and preserves \(\mathcal A\).

Let \(D\) be a subset of the domain of \(\mathcal A\) in \(N\),
with a fixed definition of finite support \(S\). For two
rationals \(q,q'\) in one gap of \(Q\setminus S\), take
\(\pi\) fixing \(S\) pointwise and sending \(q\) to \(q'\).
Such an order automorphism exists, for example by a piecewise
linear map with rational breakpoints. Suppose a condition forces
\(A_q\in D\) and \(A_{q'}\notin D\) using that definition.
Its image forces \(A_{q'}\in D\). To compare the two cones,
first lengthen the original condition enough to accommodate
\(F\cup\pi F\) and take the image of this lengthening.
Then enlarge both finite sets to the union without adding
rows. All the supported columns agree between these two
conditions, since \(\pi\) fixes \(S\). The first comparison of
Section 3 contradicts the two answers on \(A_{q'}\).
This argument also applies with the two answers reversed.

Every such subset \(D\) is therefore constant on each gap of a
finite set of indices, in particular on a final interval. Inside
\(N\) the family of subsets containing a right tail of
\(\mathcal A\) is a proper ultrafilter. It is free because that
order has no last point. Its pushforward by inclusion into
\(\mathcal P(\mathcal P(R))\) witnesses \(U_3\). \(\square\)

