# Simultaneous avoidance by old slaloms

The real-valued avoidance argument of
[the smooth-layers note](smooth-layers-dec14.md) requires a list of
candidate real values of length \(\omega_1\). The following version
uses a cover by sets of possible values instead. In particular,
the real produced by combining the coordinate primitives need
not belong to the layer in which the cocycle is constructed.

Let \(R=2^\omega\), with addition modulo two, and put
\(\nu=\omega_1=\omega_1^L\). Let \(S\) be a fixed parameter and
write definable for ordinal-definable from \(S\). Suppose \(Y\)
is a nonempty definable set carrying a uniformly definable
continuous increasing sequence \((E_\alpha:\alpha<\nu)\) of
equivalence relations, starting with equality and with union
\(Y^2\). Suppose every class is countable and the classes
have uniformly definable enumerations from the class itself.
Assume that every nonempty definable subset of \(Y\) is
uncountable.

Use successive disjoint blocks \(I_n\) of \(\omega\) of lengths
\((n+1)^2\), and let
\[
           \Sigma(s)=\{x\in R:\forall n\
                               x\restriction I_n\in s_n\}
\]
for \(s_n\subseteq 2^{I_n}\) of size at most \(2^n\).
Assume every real in the ambient universe is in some \(\Sigma(s)\)
with \(s\in L\). This follows, for instance, if all reals belong
to one of a family of extensions of \(L\) with the Laver property.
Only this fixed choice of block sizes and widths is needed.

**Proposition.** There is a definable cocycle
\(c:Y^2\to R\) with no definable primitive. In fact the space
of definable binary cocycles modulo definable coboundaries
has infinite dimension.

**Proof.** Enumerate the constructible slaloms in the constructible
wellorder as \(s^i\), \(i<\nu\), and abbreviate
\(\Sigma(s^i)\) by \(\Sigma_i\). These closed sets are interpreted
in the ambient universe. Each \(\Sigma_i+\Sigma_j\) is contained in
the closed set
\[
       K_{ij}=\{x:\forall n\
                  x\restriction I_n\in s^i_n+s^j_n\}.
\]
The code for \(K_{ij}\) belongs to \(L\). The measure of the
constraint on the \(n\)-th block is at most
\(2^{2n-(n+1)^2}\), so \(K_{ij}\) is null.

In \(L\) take a sequence \((r_\xi:\xi<\nu)\) of distinct reals
meeting every constructible closed null set only on a bounded
set of indices. To construct it, enumerate the closed null codes
in \(L\) by \(\nu\) and at step \(\xi\) avoid the preceding reals
and the first \(\xi\) closed sets. The countable union is null
in \(L\). Membership of constructible points in a given closed
set is absolute, so for every \(d\in R^L\) the indices
\[
                      \{\xi:r_\xi\in d+K_{ij}\}
\]
are bounded in the true \(\nu\). No preservation of Sierpiński
sets against arbitrary new translations is required.

Define compatible \(c_\alpha:E_\alpha\to R^L\) by recursion.
Start with zero and use unions at limits. For a class \(D\) of
\(E_{\alpha+1}\), list the \(E_\alpha\)-classes inside \(D\)
in their order of first occurrence in its enumeration. For such
a class \(C\) write \(s(C)\) for its first point in its own
enumeration. For \(x\in C\) put
\[
                        F(x)=c_\alpha(x,s(C)).
\]
In the indicated order choose a shift \(a_C\) from the sequence
\((r_\xi)\), taking the first point outside all the sets
\[
            F(x)+F(y)+a_{C'}+K_{ij}
       \qquad(x\in C,\ y\in C',\ C'\text{ earlier},\ i,j<\alpha).
\]
Every translating real is constructible by induction. Each
forbidden set excludes a bounded set of indices, and the bounds
are jointly bounded by regularity of \(\nu\). This regularity
follows from \(\omega_1=\omega_1^L\) using the constructible
enumerations of countable ordinals. The family of conditions in
this step is explicitly countably indexed by the enumeration of
\(D\) and that of \(\alpha\).

For \(x,y\in D\) put
\[
       c_{\alpha+1}(y,x)
           =F(y)+a_{[y]_{E_\alpha}}+F(x)+a_{[x]_{E_\alpha}}.
\]
This is a cocycle extending the previous one. Its values are
constructible because they are finite sums of constructible reals.
The union \(c\) is a definable cocycle on \(Y\).

Suppose \(u:Y\to R\) is a definable primitive. For some
\(i<\nu\) the definable set
\[
                        p_i=\{x:u(x)\in\Sigma_i\}
\]
is nonempty, hence uncountable. Take \(x,y\in p_i\) in different
\(E_{i+1}\)-classes. Their first meeting is at some successor
\(\alpha+1\) with \(i<\alpha\). The construction gives
\(c(y,x)\notin K_{ii}\), whereas
\(u(y)+u(x)\in K_{ii}\), a contradiction.

The same argument forbids any primitive definable from \(S\)
and an extra parameter \(t\) in a finite definable set. Indeed,
if a nonempty countable subset of \(Y\) were definable from
\(S,t\), take the union of the countable outputs of that
definition over all possible \(t\)'s in the finite set.
This would give a nonempty countable definable subset of \(Y\).

If the binary quotient had finite dimension, choose definable
representatives of a basis, and take for \(t\) a tuple of binary
primitives of these representatives. The set of such tuples is
finite, definable and nonempty, since fixing any point of \(Y\)
gives one by evaluation. Every coordinate of \(c\) then admits
a primitive definable from \(S,t\), by subtracting a combination
of the representatives and adding back the same combination of
their chosen primitives. Least rank-segment definitions give a
uniform sequence of such coordinate primitives. Combining them
gives a forbidden real-valued primitive. \(\square\)

The proof only needs a definable list of slaloms with the stated
coverage and a definable sequence of shifts in a common additive
subgroup of \(R\), on which the old translates of each \(K_{ij}\)
have bounded index sets. It does not supply the enumerations
of the countable equivalence classes. In particular the
nonsmooth limit issue for general high layers remains.

## A tree in place of selectors

The following argument does not require the equivalence relations
\(E_\alpha\) or their selectors. Suppose now \(Y\subseteq R\)
has no nonempty countable definable subset. Suppose there is a
definable connected acyclic undirected graph on \(Y\), with a
definable labeling of its edges by \(\nu\) for which every
component formed by labels below any \(\gamma<\nu\) is countable.
Keep the old slalom assumption and \(\nu=\omega_1^L\).

**Proposition.** Under these hypotheses the space of definable
binary cocycles modulo definable coboundaries has infinite
dimension. Every definable cocycle with values in a finite group
lifts definably through every finite group surjection.

**Proof.** We shall use the slalom assumption simultaneously on
a sequence of reals. For each \(n\), encode blocks of length
\((n+1)^2\) of the first \(n+1\) reals into one block of length
\((n+1)^3\). Here one may just require the Laver property for
these larger blocks. Alternatively use disjoint blocks of the
original lengths, allocating infinitely many to each real and
keeping the width bound \(2^n\) on the block indexed by \(n\).
Partition \(\omega\) into infinite constructible sets \(D_m\).
Use, in order, the blocks with \(n\in D_m\) to encode the
\(m\)-th real. For each slalom index \(i\) this gives closed
sets \(\Sigma_{i,m}\) for the individual reals, with the property
that every sequence of reals belongs coordinatewise to some
\((\Sigma_{i,m}:m<\omega)\). Let \(K_{ij,m}\) be the corresponding
closed null superset of each sum, as in the previous proof.

Order the labels \((\xi,m,s,t)\) first by \(\xi<\nu\), then in
a fixed enumeration of the countably many triples \(m<\omega\),
\(s,t\in2^m\). Recursively choose constructible reals
\(v_{\xi,m,s,t}\), each outside
\[
                    d+ K_{ij,m}\qquad(i,j<\xi),
\]
where \(d\) ranges over all finite sums of earlier choices.
The recursion takes place in \(L\) and avoids only countably
many closed null sets at each step.

For an edge \(\{x,y\}\) with \(x\) lexicographically less than
\(y\), let its \(m\)-th weight be
\(v_{\xi,m,x\restriction m,y\restriction m}\), where \(\xi\)
is its original label. Define \(c_m(x,y)\) as the sum of these
weights on the unique finite path between \(x\) and \(y\).
The symmetric difference of two successive paths is the third
path, so each \(c_m\) is a cocycle.

If the binary quotient had finite dimension, all coordinates
of all these cocycles would have simultaneous definable
primitives \(u_m\), after fixing one finite auxiliary tuple
as above. Take a nonempty definable locus \(p\) on which
\(u_m(x)\in\Sigma_{i,m}\) for every \(m\), using one fixed \(i\).
It is uncountable. Pick \(x,y\in p\) in different components of
the edges with labels at most \(i\). Their path uses some edge
of label greater than \(i\). Choose \(m\) separating all the
finitely many vertices of this path by initial segments.
Every edge then has a distinct refined label. Its largest
refined label has first component \(\xi>i\) and occurs once.
The choice of that weight gives \(c_m(x,y)\notin K_{ii,m}\).
This contradicts \(c_m(x,y)=u_m(x)+u_m(y)\).

For the lifting assertion, orient each edge by the lexicographic
order and lift its value by any fixed section of the group
surjection. Use the inverse for traversal in the other direction.
Multiply along the unique finite paths, with the same convention
as for the given cocycle. Backtracking cancels, proving the
cocycle identity, and projection recovers the given values.
\(\square\)

For real generators \(Y=\{y:L[y]=M\}\) of a single layer
\(M=L[x]\) with the same \(\omega_1\), the edge-label assumption
is automatic for any definable tree on \(Y\). Use the two
indices of the endpoints in the respective canonical
\(L[y]\)-enumerations of \(Y\) and pair them below \(\nu\),
ordering the endpoints lexicographically. The edges of one
color have degree at most two at each vertex. The finitely
iterated neighbors of bounded colors are countably indexed
using the constructible enumerations. Existence of a definable
tree is an additional hypothesis.

## A quotient cocycle for nonsmooth chains

Let \(Y\) again have the continuous equivalence relations of
the first proof, without the enumeration assumption. Suppose
we have uniformly definable \(h_\xi:Y\to R\), constant on
\(E_\xi\)-classes for \(\xi<\nu\), each taking no definable
value. For example, a nondefinable real uniformly selected
in \(\mathrm{HOD}_{S,C}\) for every class \(C\) would suffice.
Thus no \(h_\xi\) is constant on a nonempty definable subset
of \(Y\).

Let \(G\) be the group of arrays of reals
\((z_{k,m}:k,m<\omega)\), identifying arrays agreeing on every
entry of all but finitely many rows \(k\). Retain the slalom
assumption and choose, as in the tree proof, a family of closed
sets \(\Sigma_{i,k,m}\) simultaneously covering arrays, with
closed null sets \(K_{ij,k,m}\) covering the pairwise sums.
Choose in \(L\) weights \(v_{\xi,m}\in R^L\) recursively in the
order of \((\xi,m)\), avoiding
\[
                 d+K_{ij,k,l}
      \qquad(i,j<\xi,\ k,l<\omega)
\]
for all finite sums \(d\) of previous weights. Allow the
empty sum. The one-real slaloms of the first proof can also
be included among the forbidden sets at each step.

Choose in \(L\) coherent injections \(e_\alpha:\alpha\to\omega\)
with infinite complements for \(\alpha<\nu\), where coherence
means agreement modulo finite differences on the smaller domain.
For clarity, at a countable limit take a cofinal sequence of
earlier domains and extend already chosen injections on these
domains one by one, changing the next prescribed injection on
only finitely many arguments. On each extension protect the
previously chosen range and finitely many reserved omitted
integers. Only finitely many values on the new part hit those
forbidden places by coherence. Move them to unused integers,
then reserve one more omitted integer. The union is the desired
injection. At a successor use one available integer.

For \(xE_\alpha y\) define \(c(y,x)\in G\) by the array with
entries
\[
        c(y,x)_{e_\alpha(\xi),m}
        =(h_\xi(y)(m)+h_\xi(x)(m))v_{\xi,m}
                   \qquad(\xi<\alpha)
\]
and zero elsewhere. The coefficient is a bit. For larger
\(\alpha\) the additional rows have zero entries, and moving
finitely many rows makes no difference in \(G\). Thus the
definition is independent of \(\alpha\). Computing any three
pairwise differences at a common level proves the cocycle law.

**Lemma.** If \(c\) has a definable primitive then there are
a nonempty definable \(p\subseteq Y\) and \(i<\nu\) such that
for every \(x,y\in p\) the set
\[
      \{\xi>i:h_\xi(x)\ne h_\xi(y)\}
\]
is finite.

**Proof.** For some \(i\) the definable set \(p\) of points whose
primitive has a representative in the array slaloms
\(\Sigma_{i,k,m}\) is nonempty. Fix two points in \(p\)
and one suitable representative for each. The displayed
array for \(c(y,x)\) agrees with their sum except on finitely
many rows. For every \(\xi>i\) witnessing inequality, at least
one bit \(m\) differs. Then the displayed entry is
\(v_{\xi,m}\notin K_{ii,e_\alpha(\xi),m}\) and its row must be
exceptional. The injection \(e_\alpha\) gives the assertion.
\(\square\)

**Corollary.** Either \(c\) has no definable primitive, or the
binary quotient on some nonempty definable \(p\subseteq Y\)
has infinite dimension.

**Proof.** Given \(p,i\) from the lemma, on \(p\) define
\[
             b_m(y,x)=\sum_{\xi>i}
                (h_\xi(y)(m)+h_\xi(x)(m))v_{\xi,m}.
\]
Each sum has finite support and these are real-valued cocycles.
If the binary quotient on \(p\) were finite-dimensional, take
simultaneous primitives after fixing the usual finite auxiliary
tuple. Choose a nonempty locus \(q\subseteq p\) where they are
all trapped by one index \(j\) of the simultaneous slaloms
used in the tree proof. For \(\xi>\max(i,j)\), if \(h_\xi\)
is nonconstant on \(q\), pick \(x,y\in q\) and a bit \(m\)
witnessing this. The largest nonzero summand of \(b_m(y,x)\)
has index above \(j\), contradicting the choice of weights
and the slalom bound. In making the choices of weights one
includes all the simultaneous slalom codes of the tree proof.
Finally \(h_\xi\) cannot be constant on \(q\). A real definable
with the additional finite tuple belongs to a finite definable
set of reals, every member of which is definable by its index
in the lexicographic ordering. This contradicts the hypothesis
on \(h_\xi\). \(\square\)

The first alternative of this corollary does not automatically
give two independent binary obstructions. A homomorphism on
the group of arrays modulo finitely many rows cannot in general
be obtained by taking a single coordinate.
