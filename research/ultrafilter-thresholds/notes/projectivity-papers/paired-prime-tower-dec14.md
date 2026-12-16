# A tower with incompatible prime requirements and only cyclic finite ambiguity

Research note, 14 December 2026

This construction addresses the interaction between the
[single-prime example](prime-matet-dec14.md) and the
[mixed-run obstruction](mixed-runs-dec14.md). The change is to
require a high choice to be embedded in the same low word on
both alternatives. The high choice can have a nontrivial prime
phase without being available as an isolated insertion.

Fix a sequence of distinct primes \(p_j\) in \(L\). They may all
be odd.

**Theorem.** There is a forcing extension of \(L\) with an inner
model \(W=L(\mathcal C)\models\mathsf{ZF}\), where
\(\mathcal C=(C_j:j<\omega)\) is a sequence of single
\(E_0\)-classes of reals, with the following properties.

1. The reals of \(W\) are the union of the strictly increasing
   layers \(R_d=\mathbb R\cap L[X_0,\ldots,X_{d-1}]\), where
   \(X_j\in C_j\) may be chosen arbitrarily at any finite number
   of coordinates. The layers are individually wellorderable in
   \(W\). There is no simultaneous choice of representatives.
   The ordinal \(\omega_1^L\) is preserved.
2. There is no free ultrafilter on \(\omega\) in \(W\).
3. Let \(A\) be any finite set in \(W\) definable there from
   \(\mathcal C\) and ordinals. The permutations of \(A\) preserving
   all the finite-arity relations on \(A\) definable from the same
   parameters form a cyclic group. More precisely its order has
   prime factors among a finite initial segment of the \(p_j\)'s.
4. Every \(p_j\)-power occurs as the order of such an action on
   a finite set in \(W\).

The [finite-group calculation](paired-finite-groups-dec14.md)
also proves assertion 3 with one fixed representative of
\(C_0\) allowed in all definitions, in which case \(p_0\)
is omitted from the list of possible primes. It gives a normal
form for every definable finite-group cocycle on each finite
product of the remaining marker classes.

Consequently even the absence of noncyclic finite permutation
groups of this kind need not give a free ultrafilter on the
integers. This is not a separation for a free ultrafilter on
\(\mathcal P^2(\mathbb R)\). Section 8 explains why the present
model has a same-real extension with such an ultrafilter.

## 1. Why disjoint primes alone do not suffice

Suppose a two-level block construction has a low \(X\)-coordinate
and a high \(Y\)-coordinate. Suppose below any condition one can
select or omit, with fixed common surroundings, a joint word of
nonzero \(X\)-count modulo \(p\), and separately a high-only word
of nonzero \(Y\)-count modulo \(q\). Allow the joint word to
contain arbitrary high data. Assume the changes of choices give
isomorphic cones preserving the markers and the test parameters,
as in the mixed-run calculation.

There is then a finite obstruction at the pair. Use the group
\[
                G=\mathbb F_q^p\rtimes\mathbb Z/p\mathbb Z
\]
where the generator \(s\) of the second factor rotates the \(p\)
coordinates of the first. In the ordered merge of \(X,Y\),
write \(s\) for every low occurrence and the first basis vector
\(b\) for each high occurrence. As in the mixed-run calculation,
the ratio of the ordered products of two streams through a common
cutoff stabilizes under finite changes. It defines a \(G\)-cocycle.

Decide the finite vector of a definable coloring of its frames
at translates of the normalized generic frame. The high-only
insertion forces invariance under a nonzero multiple of a basis
vector, since conjugation rotates the coordinate. The low
insertion forces invariance under an element projecting to
\(s^k\), \(k\not\equiv0\bmod p\), whatever its high component.
Conjugating the first vector by powers of this element generates
all \(p\) basis directions. The two elements therefore generate
\(G\), so the color vector is constant. In particular the entire
frame torsor is indistinguishable and has a noncyclic Sylow
\(q\)-subgroup. The argument works for distinct primes too.

## 2. A different forcing

Use a fixed baseline \(b=(b_j:j<\omega)\) of possibly infinite
subsets of \(\omega\), together with infinitely many slots. At
slot \(i\) one can skip or select an option
\[
                        A_i^t,\qquad t\in 2^i .
\]
Each option is a finitely supported vector of finite sets of
integers. The integer supports of the slots are strictly increasing
and disjoint from the integer support of the baseline. The
coordinates are numbered starting at zero, and the tags \(t\)
have entries \(t_1,\ldots,t_i\).

For a selected option the zeroth coordinate does not depend on
the tag, is nonempty, and has size \(1\bmod p_0^i\). For \(1\le
j\le i\) its \(j\)-th coordinate depends only on \(t_1,\ldots,t_j\).
At any fixed earlier prefix its signed change of cardinality is
\(1\bmod p_j^i\) on changing \(t_j\) from zero to one. No
requirement is made on coordinates \(j>i\). There is an initial
condition with empty baseline, zeroth coordinate \(\{i\}\) at
slot \(i\), and \(j\)-th coordinate \(\{i\}\) or empty according
to \(t_j\) for \(1\le j\le i\), all other coordinates empty.
Work below this condition.

A strengthening can freeze any unused old slots by choosing
their options or skipping, adding the resulting fixed values to
the baseline. A new slot \(i\) uses a nonempty finite set of old
indices \(J_i\), with \(\max J_i<\min J_{i+1}\). Each selected
option uses **every** old slot in \(J_i\). For \(k\in J_i\) the
old tag is given by a map \(t\mapsto t(k)\in2^k\) preserving
prefixes through level \(i\). Thus equal input prefixes of length
\(j\le i\) give equal old tag prefixes of length \(j\). Take
componentwise unions and impose the displayed cardinality
requirements at the new index. Skipping skips the whole set of
old indices. These rules are transitive under substitution.
There is always \(k\ge i\) for \(k\in J_i\).

Write \(\vec X\) for the generic union, \(C_j=[X_j]_{E_0}\),
and \(W=L(\mathcal C)\) as in the statement. Fixing two different
assignments on finitely many free slots gives isomorphic cones by
replacing those assignments in every further baseline. The generic
outputs differ by a fixed vector of finite changes of finite
support. The two extensions are identified and \(\mathcal C\)
is fixed.

As a precise convention for deleting initial slots one may retain
an offset \(a\ge0\), so at position \(i\) the tag length is
\(i+a\) and the cardinality tests are through precision
\(p_j^{i+a}\) at the indicated levels. The initial offset is zero.
Require each parent position used in a new slot to have at least
its new tag length, and require preservation of prefixes up to
that length. An extension may change the offset whenever these
rules hold. Dropping \(r\) slots then permits raising the offset
by \(r\), with the whole tail unchanged. Conversely one may always
keep a sufficiently sparse subsequence and restrict the tags by
padding with zeros to return to any specified offset. All fusion
constructions below return to offset zero. In particular a cone
fixing a finite initial assignment retains every option of the
remaining slots.

## 3. Fusion

With \(i\) protected slots, one may extend below a particular
assignment on those slots and restore them afterwards. Indeed
erase their fixed contribution from the stronger baseline, then
put the old slots back. Thin the new tail first, so the slot
retained at each new position \(k\ge i\) had index at least
\(k\) in the stronger tail. Restrict its tags by filling the
unused final bits with zeros. This gives the required cardinality
conditions at the restored indices. Restricting back to the
chosen assignment strengthens the prescribed extension, and every
other assignment has also only been strengthened.

Consequently finitely many decisions can be made successively at
all assignments to the protected slots, before protecting another
slot. At each step freeze all slots before the next one to be
protected. The limit baseline is the union of the fixed assignments.
All slots eventually freeze or become part of a protected slot.
This is the usual fusion verification, with a prefix-preserving
substitution at each stage. In particular a real name is continuously
read from the generic vector on a stronger chart. The forcing is
proper by doing the same finite rounds inside a countable elementary
submodel, meeting its next dense open set on every assignment by
a condition in that submodel. The fusion is a master condition.

For each real in \(W\) a definition uses only ordinals,
\(\mathcal C\) and finitely many \(X_j\)'s. This follows from the
constructible hierarchy over the transitive closure of
\(\{\mathcal C\}\). When reading such a real by fusion, the answers
on assignments agreeing on the indicated initial coordinates coincide
by the cone isomorphisms. Here the remaining tail after the finite
assignment is common. Thus the real is continuously read from an
initial tuple \(X_0,\ldots,X_{d-1}\) by a ground code. For each
digit only finitely many assigned prefixes are used, so any unused
prefixes may be assigned default values. This proves the exhaustion
of the reals.

At any sufficiently late slot one can change tag \(j\) while
keeping all earlier coordinates fixed, or insert and omit the
slot for \(j=0\). This changes \(X_j\) and preserves
\(\mathcal C,X_0,\ldots,X_{j-1}\). Hence no real in \(C_j\) is
definable from those parameters and ordinals, since a fixed finite
change would then also define \(X_j\). In particular the layers
are strict and there is no simultaneous choice, which would be
coded by one real. Each layer is wellorderable in \(W\) by
choosing just the finitely many generators for that layer.

## 4. Separating charts at every coordinate

For \(uE_0u'\) let \(d(u,u')=|u\setminus u'|-|u'\setminus u|\).
Fix \(j\). We claim that for every \(u\in C_j\) and every
\(v\in\mathbf Z_{p_j}\) in the full extension, there is a
constructibly coded compact chart \(K\subseteq2^\omega
\times\mathbf Z_{p_j}\) containing \((u,v)\) such that
\[
        (r,t),(r',t')\in K,\quad rE_0r',\quad r\ne r'
                   \quad\Longrightarrow\quad t-t'\ne d(r,r').
                                                               \tag{1}
\]
It suffices to treat \(u=X_j\), since a fixed finite change and
the corresponding signed change of the second coordinate preserve
the condition.

Suppose \(i\) slots have been protected. With \(M\) their finite
number of assignments, choose \(m\) so large that
\(p_j^{m-i}\) exceeds, for example,
\(10 M^2(2^i+1)^2\). Decide \(v\bmod p_j^m\) on each assignment
\(e\) by the fusion procedure, obtaining \(v_e\). For two
assignments let \(d_{ee'}\) be the signed difference in coordinate
\(j\) on the protected slots.

We specify the next slot so that for any of its options with
different \(j\)-th outputs, of cardinalities \(r,r'\), respectively,
\[
                 r-r'\ne v_e-v_{e'}-d_{ee'}\pmod {p_j^m}
                                              \quad\text{for all } e,e'.
                                                               \tag{2}
\]
Include skipping as output of size zero. For \(j=0\) the only
other output is the common selected output. Its cardinality can
be any residue congruent to one modulo \(p_0^i\) by using the
appropriate positive number of sufficiently late parent slots.

For \(1\le j\le i\), assign distinct cardinality residues
to all tag prefixes of length \(j\), including the comparison
with zero. Across each pair of siblings require increase by
\(1\bmod p_j^i\). Choose the residues successively, first the
zero child and then the one child in each sibling pair. At each
step there are at least \(p_j^{m-i}\) candidates and at most
\(2(2^i+1)M^2+(2^i+1)\) exclusions, allowing both signs in (2).

To realize these choices use a common number \(N\ge p_j^m\)
of sufficiently late parent slots with \(N\equiv1\bmod p_0^i\).
For each level \(l<j\) of the new tags, copy the \(l\)-th
input bit to one parent and use zero in all others. This gives
the required sibling difference at that level. For each fixed
prefix before \(j\), setting the old \(j\)-th tag bit to one
in any one parent instead of zero changes the corresponding
cardinality by one modulo \(p_j^m\). Hence choosing how many
parents receive that bit realizes each desired residue, separately
for each new prefix of length \(j\). For all later levels through
\(i\) copy the corresponding bit to one parent as for the early
levels. Complete unused tag bits by zeros. The resulting maps
preserve prefixes. For the finitely many steps \(i<j\) in this
argument we can instead keep the slots without any avoidance
requirement, and take separate charts for each assignment to
those early slots.

Reading the \(j\)-th real coordinate and the recorded digits of
\(v\) gives a compact set of pairs by projection from the compact
space of selections. The last
slot on which two such reals differ exists because the supports
are disjoint and the reals differ finitely. At its protection,
all the higher slots were still undecided but the necessary digits
had already been fixed. Equation (2) gives (1). The code is
constructible, and the test of (1) on a fixed finite change is
the emptiness of a finitely branching tree.

If \(U\) were a free ultrafilter on \(\omega\) in \(W\), the
compatible \(U\)-limits
\[
                         v_j(u)=\lim_{n\to U}|u\cap n|
                                             \in\mathbf Z_{p_j}
\]
would satisfy \(v_j(u)-v_j(u')=d(u,u')\) on \(C_j\). The first
constructible chart satisfying (1) and meeting the graph would
pick a unique representative, uniformly in \(j\). The ordinary
compact tree test and the finite changes involved are absolute.
This contradicts Section 3 and proves assertion 2.

## 5. Finite words and a compact group

Let \(A\) be a finite set as in assertion 3. There is a finite
\(d\ge1\) and a function
\[
          f:C_0\times\cdots\times C_{d-1}
                              \longrightarrow\operatorname{Enum}(A)
\]
definable over \(W\) from \(\mathcal C\) and ordinals, where the
target consists of the enumerations without repetitions. Indeed
take a definition of one enumeration from finitely many generators.
On any other tuple search through finite changes to find the first
one making that definition an enumeration. The search always
succeeds. Work below a condition forcing the definitions to have
these properties and the size of \(A\) fixed.

Fuse decisions of equality of the \(f\)-values on the finitely
many initial assignments, evaluated on a common further generic
tail. Such comparisons can be decided together, since each
assignment changes the generic vector by only finitely many bits.
One may decide all comparisons in the cone skipping the initial
slots and then restore them as in Section 3. The definition of
\(f\) and the classes are unchanged by restoration. Once a
comparison is decided it is unchanged by appending any identical
later selection to both inputs.

Consequently the finite words of the retained slots, including
the empty word, carry an equivalence with right cancellation for
common later words. Here a word lists the non-skipped indices
and their tags. The fixed data inserted by further refinements
are the same in both inputs and will be part of the final
baseline. There are only finitely many equivalence classes, since
any finite collection of comparisons is realized at one common
cutoff and the codomain has fixed finite size. Write \(Z\) for
the state set. Every sufficiently late option acts by a
permutation of \(Z\), since each state has an earlier representative
and right cancellation gives injectivity.

For a word \(w\) on such late indices record its permutation
\(T_w\) and its vector of cardinalities in
\[
                      \prod_{j<\omega}\mathbf Z_{p_j}.
\]
Use chronological products for the permutation action on states.
Let \(H\) be the intersection of the closures of these records
on all tails. It is a compact subgroup of
\(\operatorname{Sym}(Z)\times\prod_j\mathbf Z_{p_j}\).
Indeed it is a nonempty closed semigroup by concatenation.
Modulo any finite set of coordinates and precisions its image is
a subgroup of a finite group. Compactness therefore supplies
the identity and inverses in \(H\).

For \(j\ge1\), form the subgroup \(J_j\le H^2\) by the same
tail-closure construction for pairs of words on identical index
sets whose tags agree through level \(j-1\) at every selected
index. It contains the diagonal. Thus
\[
                  D_j=\{g:(1,g)\in J_j\}
\]
is a closed normal subgroup of \(H\), and \(D_{j+1}\le D_j\).
Put \(D_0=H\). The group \(D_j\) has zero projection at every
earlier cardinality coordinate and full projection onto
\(\mathbf Z_{p_j}\). For the latter assertion take pairs of
single late options differing first at bit \(j\), with the
second having bit one. Their differences in coordinate \(j\)
tend to one, and multiplying by the inverse of a diagonal element
gives an element of \(D_j\) with that projection. The closed
subgroup generated by one there is the whole additive group.
For \(j=0\) use the first-component counts of single late slots.

## 6. Simultaneous cyclic representatives

For each \(g\in H\) its primary components are defined in the
closed subgroup generated by \(g\). Concretely, in any finite
quotient of this subgroup, take powers with exponent one modulo
the primary part of the order in question and zero modulo the
remaining part. These prescriptions are compatible and define
the component by compactness.

There is a single \(g\in H\) whose \(p_j\)-primary component
\(h_j\) belongs to \(D_j\) and has projection one in coordinate
\(j\), for every \(j\). To verify finite satisfiability, suppose an
element \(g'\) has already been found for \(j<i\), and replace it
by the product of its indicated primary components. It has only
the earlier primes. Multiply it by an element of \(D_i\) with
projection one in coordinate \(i\). The new element still
satisfies all the earlier conditions, because \(D_i\subseteq D_j\)
for \(j<i\), and primary components commute with taking continuous
quotients. Its \(p_i\)-part belongs to \(D_i\) since the image
modulo \(D_i\) still has only earlier primes. This proves finite
satisfiability. The component operations are continuous, as can
be seen in each finite quotient of \(H\), so compactness finishes
the construction.

At slot \(i\), consider the subgroup of \(H^{2^i}\) given by
the tail closures of all tuples of words on a common set of old
indices with prefix-preserving maps on the tags. It contains
the diagonal. For every \(j\le i\), \(j\ge1\), and each fixed
prefix of length \(j\), it contains the tuple which acts by
any prescribed \(h\in D_j\) on just the leaves under that prefix
and by the identity elsewhere. Indeed approximate the pair
\((1,h)\) by words from \(J_j\), using the second word on these
leaves and the first elsewhere. This assignment is prefix
preserving because the two words agree through level \(j-1\).
It follows that this subgroup contains the tuple
\[
                 \left(h_0\prod_{j=1}^i h_j^{t_j}
                                       :t\in2^i\right).
                                                               \tag{3}
\]
All factors belong to the same procyclic group. Their count
projections are zero off the indicated coordinate by distinctness
of the primes. Choose arbitrarily late realizing words agreeing
with (3) on the permutation coordinate and through precision
\(p_j^i\) at the coordinates \(j\le i\). They give the next
legal slot. Continuing produces an actual stronger condition.

## 7. The permutation bound

On the chart just obtained the state after any finite sequence
of selections is the effect of an element of one finite cyclic
permutation group on the initial state. Here we have omitted
any earlier slots needed to get permutations on all states.
One may fix their choices first. The group generated by the
permutations in (3) is cyclic since it is contained in the
finite permutation image of a procyclic group.

For two inputs in the projection of this chart to the first
\(d\) coordinates which belong to the indicated classes,
the common-tail comparisons apply. Indeed any such input differs
from the actual generic on finitely many projected bits. It
therefore has a presentation obtained by changing finitely many
whole slots and keeping all later actual selections. This uses
disjoint supports and only the finite projection, without
assuming that an infinite tuple of representatives is given
in \(W\).

At a cutoff past their differences take the difference of the
two prefix products in the cyclic group, modulo the stabilizer
of the initial state. This displacement is well-defined on
the two \(f\)-values. Appending identical later choices leaves
it unchanged and equal states have identical cosets. If another
choice of the finitely many lifts has been made, compare its
output with the first one using the same eventual tail. The
values of \(f\) coincide, so the intervening displacement is
zero. These observations also give an internal definition in
\(W\) using just the ground chart and finite tables. For each
pair of projected inputs choose any cutoff past their differences
and compatible finite presentations with common continuing
projected selections. The table on that prefix computes the
same displacement. It is additive on triples and vanishes
precisely on equal \(f\)-values.

The refinements were dense, so use such a chart in the actual
generic. The chosen enumeration \(a=f(X_0,\ldots,X_{d-1})\)
belongs to its image. Every permutation of \(A\) preserving
the indicated relations takes \(a\) to an enumeration in that
same image. Membership in the image is itself a definable test.
The displacement between any two such enumerations is preserved
under simultaneous application of the permutation, since the
displacement is definable too. Consequently sending the permutation
to the displacement of \(a\) from its translate embeds this
permutation group in the finite cyclic group. Only finitely many
primary components in (3) act nontrivially on the finite state
set, proving the bound on prime divisors.

For the reverse example fix \(j,k\). Use the frames of signed
excess modulo \(p_j^k\) on \(C_j\). They form a cyclic torsor
of this order, with constant translations definable over the
markers. Any definable test on a finite list of frames pulls
back to a test on one frame and its specified translations.
Decide the finite vector of values of this test on all translates
of the normalized frame at the generic input. In a sufficiently
late slot change tag \(j\), fixing earlier tags, or insert and
omit the option if \(j=0\). The comparison moves the normalized
frame by one modulo \(p_j^k\) and preserves the markers. Thus
the vector is constant and translations preserve every such
relation. Conversely the translation table is among the
relations, so the group is just this cyclic group.

## 8. The limitation at the next rank

Every real in \(W\) belongs to the image of some constructibly
coded continuous function on a finite product of the \(C_i\)'s.
Each such domain is countable in \(W\), although its enumeration
need not be uniform in the indices. All the images form a
uniformly \(\mathrm{OD}_{\mathcal C}\) family. The distributivity
and symmetric-column argument in
[the rank upper bound](../glazer-thread-rank-upper.md) applies
at \(\mu=\omega_1^L=\omega_1\), with this parameter. In detail,
all definitions used in the distributivity calculation may
carry the fixed predicate \(\mathcal C\) since it is unchanged.
The relevant model of choice is the class of sets hereditarily
ordinal definable using \(\mathcal C\) as a single parameter,
which has its canonical wellordering by least definitions.
Alternatively the partial conditions and the countable
recursions needed there can be taken in \(L\). Every countable
sequence of countable ordinals definable from \(\mathcal C\)
and ordinals is constructible, by Lemma 3's bit-reading argument
in the [neutral tower](synchronized-tower-dec14.md), using here
the fusion in Section 3 and the constructible real codes for
countable ordinals. In either presentation the uniform cover by
countable pieces gives the required distributivity. The resulting
amorphous family therefore gives \(U_3\) without adding a real.

The example isolates one issue for a prospective lower bound.
Eliminating the independent finite groups is compatible with
the failure of \(U_0\). A genuine counterexample at \(U_3\) must
also avoid the small definable cover used in this last argument.
