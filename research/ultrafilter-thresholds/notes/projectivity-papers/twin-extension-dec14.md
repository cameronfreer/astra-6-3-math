# An elementary extension with new indistinguishable sets of sets of reals

Let \(M\) be any countable model of \(\mathsf{ZF}+V=L(R)\), where
\(R=2^\omega\). No well-foundedness or standardness of the integers
is assumed. If \(M\) is initially just a model of ZF, pass to its
internal \(L(R)\) before starting. Put \(X=\mathcal P(R)\) and
\(I=\mathcal P(X)\), with power sets computed in the indicated model.

**Theorem.** There is a countable elementary extension \(N\succ M\)
with unchanged reals and a sequence of pairwise distinct
\(c_0,c_1,\ldots\in I^N\) such that the following hold.

1. The \(c_i\)'s have the same complete one-variable type over \(M\).
2. For every function \(f:I\to X\) in \(M\), all \(f^N(c_i)\) are
   equal. In particular the \(c_i\)'s have the same trace on \(X^M\).
   They differ on new subsets of \(R\).

The index sequence here is external. The theorem does not assert
that \(N\) contains the sequence as a set.

## A coloring ideal

For a finite positive integer \(k\), write \(I^{\underline k}\) for
the ordered lists of \(k\) distinct elements of \(I\). Say
\(E\subseteq I^{\underline k}\) is negligible if there is a map
\(f:I\to X\) such that no list in \(E\) lies in a single infinite
fiber of \(f\). Here infinite means not finite, and no sequence
in a fiber is required.

**Lemma 1.** The full space is not negligible.

**Proof.** Some fiber of every \(f:I\to X\) is infinite. Otherwise
fix an injection \(b:X\times\omega\to X\), using real tuple coding.
For each \(x\in X\), consider the finite set of binary sequences
\[
      \bigl\{(\mathbf 1_{b(x,n)\in u}:n<\omega): f(u)=x\bigr\}.
\]
Choose the first eventually zero sequence missing from this set,
in a fixed recursive enumeration. There is a subset of \(X\)
with precisely the chosen bits at all the points \(b(x,n)\).
It cannot have any \(f\)-value. This is a contradiction.
An infinite fiber contains lists of each finite length. \(\square\)

**Lemma 2.** The negligible sets of each fixed arity are closed
under unions indexed by \(R\).

**Proof.** Suppose \((E_r:r\in R)\) is such a family. For each
\(r\), take the least ordinal definition code which with *some*
real parameter defines a witnessing map for \(E_r\). In \(L(R)\)
such a code exists since every set is ordinal-definable from a real.
One can use rank-segment definitions throughout. For each \(s\in R\)
use this code with parameter \(s\) if it gives a witness,
and otherwise take the constant empty value. Write \(f_{r,s}\)
for the resulting map. No simultaneous choice of witnesses is
involved. Assign to \(i\in I\) the code for
\[
             \{(r,s,t)\in R^3:t\in f_{r,s}(i)\}.
\]
This is a member of \(X\) by real tuple coding. Each infinite fiber
of the combined map is contained in an infinite fiber of every
witnessing map, proving the assertion. \(\square\)

The ideals are coherent between finite arities. The inverse image
of a negligible set under coordinate projection is negligible,
by the same coloring. If a set is nonnegligible, its inverse image
is nonnegligible, since any finite list in one infinite fiber
extends to an arbitrarily long finite list of distinct points
in the same fiber.

## The elementary extension

Work externally in the elementary diagram language of \(M\), with
new constants \(c_i\) for \(i<\omega\). Require them to be pairwise
distinct members of \(I\), with every finite sublist avoiding
all old negligible sets of its arity. This theory is consistent
by Lemmas 1 and 2 and coherence, applied to each finite fragment.
We omit the partial type
\[
                z\in R,\qquad z\ne\check r\quad(r\in R^M).
\]
In detail, a formula \(\psi(c_0,\ldots,c_{k-1},z)\) consistent with
the theory and implying \(z\in R\) gives the set
\[
       E=\{u\in I^{\underline k}:\exists z\in R\ \psi(u,z)\}
\]
in \(M\). Parameters from \(M\) are allowed. By coherence and
finite-union closure, consistency means exactly that \(E\) is
not negligible. If each fixed-\(z\) set were negligible, their
union would be negligible. Thus some \(r\in R^M\) gives a
nonnegligible set, and \(\psi(c_0,\ldots,c_{k-1},\check r)\)
is consistent with the theory. This proves nonprincipality of the
partial type. The omitting types theorem gives a countable elementary
extension \(N\) with no new reals. It also adds no integers, by using
the reals coding singletons of integers.

For any \(f:I\to X\) in \(M\), the graph where its two values
differ is negligible, as witnessed by \(f\) itself. Thus
\(f^N(c_i)=f^N(c_j)\). In particular every predicate on \(I\)
with old parameters gives such a function with two possible
values. This proves the equality of one-variable types. Testing
membership of each old \(b\in X^M\) proves the trace assertion.
Extensionality gives the required new member of \(X^N\).

## An internal homogeneous set for unary tests

There is also a version with a set \(A\in N\) such that
\(N\models A\subseteq I\) and \(N\models A\text{ is infinite}\).
For every old \(f:I\to X\), the extension \(f^N\) is constant on
\(A\). To prove this, use the space of infinite subsets of \(I\).
A family of candidates is negligible if some \(f:I\to X\) has
no monochromatic member of the family. Lemma 1 still gives
nontriviality, by taking a whole infinite fiber. Lemma 2 still
gives closure under unions indexed by \(R\). Apply the same proof
with one constant \(A\) avoiding all old negligible families.

This \(A\) is in fact wellorderable in \(N\). For \(u\in I\)
let \(\gamma_u\) be its least ordinal definition code allowing
a real parameter, and let \(s_u\in X\) be the set of all real
parameters making that code define \(u\). The map \(u\mapsto s_u\)
is an old \(X\)-valued function. Its value is constant on \(A\),
and is nonempty. Distinct \(u,v\in A\) must have different
\(\gamma\)'s, since using one common real parameter would
otherwise give \(u=v\). Thus the homogeneous set obtained here
is far from amorphous in the full elementary extension.

## End homogeneity for longer tests

The first theorem can be strengthened in a different direction.
One can require, for every old function
\(f:I^{<\omega}\to X\) and every finite increasing list of indices
\(i_0<\cdots<i_{k-1}\), that
\[
       f^N(c_{i_0},\ldots,c_{i_{k-1}},c_j)
\]
be independent of \(j>i_{k-1}\). This includes the empty initial
list. It does not say that the result is independent of the
initial list.

For a proof, call \(D\subseteq I\) bounded if it is empty or
there is a surjection \(X\to D\) in the ground model. The
bounded sets form a proper ideal closed under unions indexed by
\(X\). Indeed, for a family \((D_v:v\in X)\), use all real
parameters witnessing surjections with the least possible
ordinal definition code for each nonempty \(D_v\). The union
is the range of a partial map on \(X\times R\times X\), and
this product injects into \(X\). In the nonempty case totalize
with a single default element of the range. Properness is
Cantor's theorem.

For a finite sequence \(a\) of distinct points and a fixed
\(f:I^{<\omega}\to X\), define the tail cell by
\[
 T_f(a)=\{z\in I:(\forall i<|a|)(\forall D\subseteq i)\
                        f(a_D,z)=f(a_D,a_i)\},
\]
where \(a_D\) is the sublist in increasing order. Require both
that \(a_i\in T_f(a\restriction i)\) for every \(i\) and that
\(T_f(a)\) be unbounded. Call such a list admissible for \(f\).

Every admissible list extends by one more point. Indeed, on its
unbounded tail cell partition by the finite vector of values
\((f(a_D,z):D\subseteq |a|)\). Some fiber is unbounded, since
there are at most \(X\) colors. Take the next point in that
fiber, avoiding the earlier finitely many points. The fiber
is the new unbounded tail cell. Every sublist of an admissible
list is admissible since deleting entries only drops constraints.

Now call a set of lists of a given arity negligible if some
\(f\) admits no admissible list in it. The full space is
nonnegligible by the extension observation. A single \(X\)-valued
test on finite lists can encode all the simultaneous tests of
Lemma 2 by the same real triple coding. Admissibility for this
test implies admissibility for every coded test. Thus the new
ideals are closed under \(R\)-indexed unions. They are coherent
for projection to *initial segments* by the extension observation.
For ordinary sublists only preservation of negligibility under
inverse image is needed, and this follows from deletion of
entries. In the consistency and omission arguments take all
constants occurring up to the largest index in the formula,
so that extending this list only uses initial-segment coherence.
Repeating the argument gives the promised sequence.

### A sequence internal to the extension

The same end homogeneity can even be arranged for a sequence
belonging to \(N\), including all its internally finite lists
of indices. The choice of the ground space for the construction
is important here.

Let \(\Lambda\) be the least positive ordinal not surjected onto
by \(X\). Such an ordinal exists by coding a surjection by its
wellordered sequence of fibers and using Hartogs' theorem.
There is a wellorderable \(W\subseteq I\) of order type
\(\Lambda\). Indeed, for \(0<\alpha<\Lambda\) take the least
ordinal definition code providing a surjection onto \(\alpha\)
from \(X\) with some real parameter. Varying the parameter and
using \(R\times X\hookrightarrow X\) gives a uniform surjection
from \(X\) onto \(\alpha\), with value zero at invalid inputs.
Code its prewellorder by a subset of \(X\) using
\(X\times X\hookrightarrow X\). The resulting codes are distinct
and nonempty, so one can add the empty set as the code of zero.
Use the displayed indexing for the wellorder of \(W\).

In defining \(T_f(a)\) require \(z\in W\), and use only tuples
in \(W\). The empty tuple is admissible because \(W\) is
unbounded for the ideal above. At every step the least point
of \(W\) yielding another admissible tuple is defined. Hence
ordinary recursion in ZF produces a sequence in \(W\) of length
\(\omega\) with all initial segments admissible, for each \(f\).
Use the space of all injective sequences in \(W\), declaring a
family negligible if some \(f\) admits no such sequence in the
family. The same simultaneous coding of tests proves closure
under unions indexed by \(R\). With one constant for the whole
sequence, the type omission argument applies directly. All old
tests now satisfy end homogeneity on the entire internal sequence.

This version explicitly places the sequence inside an old
wellorderable domain. Its existence alone cannot produce the
intended ultrafilter on its range. For instance if the model has
no nonprincipal ultrafilter on \(\omega\), it also has none on
the range of any internal injective sequence of length \(\omega\).

## An obstruction to full homogeneity

In \(L(R)\) fix a surjection \(\pi:\Theta\times R\to X\).
For instance collapse hulls over all reals and the set of reals
being coded, and use the resulting definitions below \(\Theta\).
For \(u\ne v\in I\), let \(\alpha\) be the least ordinal with
\[
 U_\alpha=\{r:\pi(\alpha,r)\in u\}\ne
 V_\alpha=\{r:\pi(\alpha,r)\in v\}.
\]
Color \((u,v)\) by \((\alpha,U_\alpha,V_\alpha)\), coded in
\(X\) using the injection \(\Theta\to X\) by prewellorders.
There is no triple \(u,v,w\) for which all three ordered pairs
in this order have the same color. The trace of \(v\) at the
common ordinal would equal both differing components. Thus
the preceding result cannot be strengthened to full homogeneity
for \(X\)-valued pair tests.

There is a related obstruction even to eventual homogeneity
for real-valued functions when parameters from the enlarged
model are allowed. Suppose \(R=\bigcup_{n<\omega}B_n\) in the
model, with each \(B_n\) wellorderable. Suppose an external infinite
sequence is eventually homogeneous on increasing tuples for
every real-valued function of every standard finite arity with
arbitrary model parameters. Then every \(X\)-valued function
on increasing tuples is eventually constant as well. Indeed,
compare its values on two consecutive disjoint blocks. The
least \(n\) witnessing a difference on \(B_n\), with a separate
default for equality, is eventually constant. In the unequal
case fix a wellorder of this one \(B_n\). The first difference
in that order is a real and hence eventually constant. This
is impossible on three successive blocks, since at one fixed
point three binary membership values cannot be pairwise
distinct. In the equal case use a common later block to compare
any two earlier blocks on the tail. Applying the conclusion
to the preceding pair coloring gives a contradiction. This
argument also works if the index \(n\) is nonstandard.

## Scope

This proof yields an external ultrafilter on the old Boolean
algebra of subsets of \(I^M\), by asking whether their extensions
contain \(c_0\). For every old map \(I\to R\) it concentrates on
an old fiber. It does not supply an internal ultrafilter on
the recomputed domain in \(N\). Indeed elementarity preserves
any original failure of that conclusion.

## A normal cut with exactly the old reals

Here is a different elementary extension construction, again for
a countable \(M\models\mathsf{ZF}+V=L(R)\). For any prescribed
nonempty set \(Z\in M\) there exists a countable elementary extension
\(N\succ M\) with the same reals such that \(Z^M\), meaning the
external collection of its old elements, is a set in \(N\) and
is a surjective image of \(R\) there.

For clarity, writing the elementary embedding as \(j:M\to N\)
rather than using inclusion, the conclusion is that the external
collection \(j''Z\) is represented by an element \(a\) of \(N\),
with \(N\models a\subseteq j(Z)\) and \(N\models R\twoheadrightarrow a\).
The equality of external extensions is
\[
                  \{u:N\models u\in a\}
                      =\{j(z):M\models z\in Z\}.
\]

**Proof.** Work inside \(M\). Put
\[
 D=\{a\subseteq Z:R\twoheadrightarrow a\}.
\]
For \(F:R\times Z^{<\omega}\to Z\) let \(C_F\) be the set of
all \(a\in D\) closed under every operation \(F(r,\cdot)\).
Call a subset of \(D\) small if it misses one such \(C_F\).
All \(C_F\)'s are nonempty. Start from a single point of \(Z\)
and close under the operations. The closure is an image of the
set of finite terms with real labels, a surjective image of \(R\).

The small sets form a proper ideal closed under \(R\)-indexed
unions. For simultaneous closure under an \(R\)-indexed family
of functions use real pairing on the first input. For a family
of small sets choose witnessing operations with the least
ordinal definition codes, using *all* successful real parameters
for each such code as in Lemma 2. The resulting operations can
still be combined into a single one.

The ideal is fine. For each \(z\in Z\), the set of \(a\)'s missing
\(z\) is small by the constant operation. It is also normal in
the following precise sense. Suppose \(E\subseteq D\) is not
small and \(f:E\to Z\) satisfies \(f(a)\in a\) for \(a\in E\).
If every fiber were small, choose for each \(z\in Z\) a family
of operations witnessing smallness of its fiber, with all the
real parameters for a least code. Combine them into one operation
by using \(z\) as an extra entry of the finite tuple.
For \(a\in E\) closed under this operation, the entry
\(z=f(a)\) belongs to \(a\), so \(a\) is closed under a witness
to smallness of the very fiber to which it belongs. This is a
contradiction.

Externally enumerate all subsets of \(D\) belonging to \(M\).
By successively refining a nonsmall set, form an ultrafilter
\(U\) on this old Boolean algebra, each of whose members is
nonsmall. Incorporate the following countably many additional
requirements in the enumeration.

* For every old relation \(B\subseteq D\times R\) whose projection
  belongs to \(U\), some old real \(r\) satisfies
  \(\{a:B(a,r)\}\in U\).
* For every old partial regressive function with domain in \(U\),
  one old fiber belongs to \(U\).

At each such step either restrict to the complement of the domain
or projection if this is nonsmall, or use the current nonsmall
part inside it and apply \(R\)-completeness or normality.
No countable completeness of \(U\) for external lists is asserted.

Take the ultrapower of \(M\) using its own functions on \(D\).
For Łoś's theorem with an existential formula, on the set of
indices where a witness exists, express an arbitrary witness by
an ordinal definition with a real parameter. The relation between
indices and real parameters for which some ordinal definition
gives a witness is an old relation. By the first requirement,
one old real works on a member of \(U\). Use the least successful
ordinal definition there, with a default elsewhere, to obtain
an old witness function. This supplies the existential step,
without choosing arbitrary witnesses on the full domain.
For an old function with real values on a member of \(U\), the
same requirement on its graph gives one fixed old value almost
everywhere. Hence the ultrapower adds no reals.

Finally \(a=[\operatorname{id}]_U\) belongs to \(j(D)\).
Fineness puts every \(j(z)\) for \(z\in Z\) into \(a\), and
the regressive-function requirement makes every member of \(a\)
one of these. This proves the assertion. \(\square\)

In particular, include \(\Theta\) as a subset of \(Z\).
Then \(a\cap j(\Theta)\) represents exactly \(j''\Theta\).
It is an ordinal in \(N\): each \(\xi<\Theta\) is an image of
\(R\) if nonzero, so \(j(\xi)\) contains only old elements.
This proves transitivity of the represented collection.
It is a proper initial segment of \(j(\Theta)\) because \(a\)
is an image of \(R\) in \(N\). For every \(g\subseteq\Theta\)
in \(M\), the set \(j(g)\cap j''\Theta\) is exactly the copy of
its old elements. One can also put a full rank segment in \(Z\).
The old membership structure on that segment is then internally
represented in \(N\), and expansions of the represented set
structure by parameters of \(N\) cannot define any new real.

The normal cut is not by itself a rank reduction of an amorphous
family. In particular a new real surjection onto the old cut
can expose the cutoff and give new distinctions between classes.
It has not been proved that an ultrafilter on the old domain
extends to the larger power set in such an expansion.
