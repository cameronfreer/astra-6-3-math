# Synchronized block choices with a proper intermediate real degree

Research note, 14 December 2026

The independent rows in [the mixed-run calculation](mixed-runs-dec14.md)
admit insertions that force every two-generated finite frame group.
Here is a way to couple two rows which avoids that conclusion. There
are reals \(X,Y\) with \(Y\notin L[X]\) over a constructible ground,
while the finite groups on all jointly presented tuples remain cyclic.
The construction controls the first row by signed counts. Section 6
shows that over this first row a free ultrafilter is already
definable, even though the second row has no definable representative.

## 1. Conditions

Work over a ground model \(N\) of ZFC. A stem is a pair of finite
subsets of \(\omega\). A slot contains two options
\[
                      U_i=(a_i,b_i),\qquad V_i=(\varnothing,c_i),
\]
with \(a_i,c_i\) nonempty and \(b_i\) arbitrary, all finite.
The supports of the slots, namely \(a_i\cup b_i\cup c_i\), are
strictly increasing and above the stem. Require
\[
                           |a_i|\equiv1\pmod {i!}.
\]
A condition consists of a stem and infinitely many such slots.
An input selects at each slot either option or neither. Its output
is the pair obtained by taking the two componentwise unions together
with the stem. The compact set of outputs is the chart of the
condition. The input is recovered from the output since a nonempty
first component identifies \(U_i\) and the nonempty second component
of \(V_i\) distinguishes it from skipping.

A word is a nonempty finite ordered selection from distinct slots,
with skips implicit. To strengthen the condition, increase the stem
by an arbitrary word or leave it unchanged. Each new slot uses
two words on the remaining indices. The new \(U\) uses at least
one old \(U\), and the new \(V\) uses only old \(V\)'s. All indices
used by one new slot must precede those of the next, and all must
follow the extension of the stem. Each new slot satisfies the
original congruence at its new index. These requirements make
extension transitive by substitution of words. A pure extension
leaves the stem unchanged.

Write \((X,Y)\) for the generic output. The corresponding class
\(C\) consists of the pairs differing from it finitely in each
coordinate. Isomorphisms replacing one stem by another with the
same tail identify the two generic extensions and preserve \(C\).
The two components individually have fixed \(E_0\)-classes, denoted
\(C_X,C_Y\).

## 2. Pure decision

**Lemma 1.** Every sentence in the forcing language can be decided
by a pure extension.

**Proof.** First fuse as in Lemma 1 of
[the single-prime note](prime-matet-dec14.md). Test each finite
selection when its last index has been retained, also testing
the empty selection at the start. If a pure extension at that
stem decides the sentence, take its tail. Otherwise no pure
decision is available there. At the next retention skip far
enough to satisfy the stronger congruence at the index in the
fusion. Deletion of any initial segment weakens the congruence
requirements. Thus relative to the fused slots a deciding
extension with any specified stem selection \(w\) implies that
the decision at \(w\) was already made on the full tail past \(w\).
If the empty selection decided the question we are done.

Let \(\mathcal O\) be the event that a sequence of selected options
has a finite initial segment with a recorded decision of yes.
This is open. We show how to refine the slots so that the event
holds on every input with infinitely many \(U\)'s, or on none.
The requirement of infinitely many \(U\)'s always holds for the
generic by density.

Use the semigroup of tail ultrafilters on the set of finite words.
Here a tail ultrafilter contains every set of words beginning past
a fixed cutoff. Define
\[
    A\in vw\quad\Longleftrightarrow\quad
           \{s:s^{-1}A\in w\}\in v,\qquad
    s^{-1}A=\{t:s<t,\ st\in A\}.
\]
The order means that all the indices of \(s\) precede those of
\(t\). This is associative by concatenation, and the maps
\(v\mapsto vw\) are continuous. The tail ultrafilters concentrating
on \(V\)-only words form a nonempty compact subsemigroup. Choose
an idempotent \(v\) there. For clarity, in a minimal nonempty
compact subsemigroup \(M\) one has \(Ma=M\) for \(a\in M\), so
the nonempty compact subsemigroup \(\{b\in M:ba=a\}\) is all of
\(M\). This gives the required idempotent using only the indicated
one-sided continuity.

Let \(w\) be a tail ultrafilter on one-letter \(U\)-words, and
put \(u=vw\). Then \(vu=u\), and \(u\) concentrates on words
ending in their unique \(U\)-letter.

Consider finite sequences of successive words from this last
set. There is a tree of such sequences with \(u\)-large sets of
successors on which either every infinite branch, after
concatenation, belongs to \(\mathcal O\), or no branch does.
Indeed start by marking finite sequences whose concatenation
already has a witnessing initial segment. Repeatedly mark every
node with \(u\)-many marked successors and take unions at limits
until the marking closes. If the root is marked, require the
marking rank to decrease strictly until an initial witness appears.
If it is unmarked, keep unmarked successors. These are the two
claimed trees.

Write \(A_s\in u\) for the allowed successors of node \(s\) in
the chosen tree. During the construction of new slots keep the
following condition for all the finitely many previous input
selections. Parse the old words after each \(U\)-letter. The
completed part gives a node \(s\) in the tree and the remaining
word \(d\) is made of \(V\)-letters only, possibly empty. Require
\(d^{-1}A_s\in u\), with the evident convention for an empty
remainder. This holds initially. Since \(vu=u\), a \(v\)-large
set of choices for the next \(V\)-word preserves all these
requirements simultaneously. Choose one far enough out. Choose
the new \(U\)-word even later in the intersection of the
\(d^{-1}A_s\)'s, using its unique final \(U\)-letter so late
that the slot has the required congruence. The new node is
allowed and the remainder is empty. Skipping a slot leaves all
requirements intact.

Every input using infinitely many new \(U\)'s now parses into
a branch of the tree. In the positive case any such input has
a deciding initial segment. If it ends inside a new word, extend
the stem through that whole word. This shows that decisions of
yes are dense. In the negative case no extension can decide yes,
since its stem selection would already be a recorded witness and
could be continued by infinitely many new \(U\)'s. This proves
the lemma. \(\square\)

As before, pure fusion reads real names by ground continuous
functions of the generic output, and any real definable from
ground parameters and \(C\) is old. At a stage with \(i\) retained
slots one needs \(3^i\) tests rather than \(2^i\). The usual
localization bound \(2^n\) for the \(n\)-th finite coordinate
is obtained by delaying retention so \(3^i\le2^n\).

## 3. Two different levels

**Lemma 2.** The first component \(X\) is generic for the factorial
forcing \(\mathbb M_!\) of Section 9 of the single-prime note.
The second component \(Y\) is not definable from \(X,C\) and
ground parameters.

**Proof.** Project to the first stem and the sequence of first
components \(a_i\). Any stronger projected condition can be
lifted. Use the prescribed \(U\)-selections to increase the pair
stem and form the new \(U\)-words. In each corresponding new
slot use as its \(V\)-word the old \(V\) at one of the indices
used in the \(U\)-word. This gives the exact prescribed projection.

If a condition forced a definition of \(Y\) from the indicated
parameters, use two stronger cones omitting and inserting one
new \(V\)-block respectively, with the same later tail. The
extensions are identified and \(X,C\) are fixed while \(Y\)
changes, a contradiction. In particular over \(L\) the model
\(L[X]\) is a proper intermediate model of the reals. \(\square\)

## 4. Quotients of the joint class

**Proposition 3.** Let \(f\) be a function on \(C\) definable
from \(C\) and ground parameters. On a ground chart containing
the generic output, either equality of values is determined by
an injective real code for the image, definable from those same
kinds of parameters, or equality is given by the signed difference
of the numbers of selected joint \(U\)-slots modulo a subgroup
of \(\mathbb Z\).

**Proof.** By Lemma 1 fuse all the finite common-tail comparisons
as in Proposition 3 of the single-prime note. This gives an
equivalence on finite words, including the empty word, with
right cancellation under any common later word. Its countable
space \(Z\) of states has partial injections \(T_w\) given by
appending a later word. A state from a fixed finite selection
is in the domain of every sufficiently late word.

Use the graph topology on partial injections and record also
the cardinality of the first component of \(w\) in
\(\widehat{\mathbb Z}\). Let \(K_0\) be the intersection of
the tail closures for \(V\)-only words, and \(K_+\) that for
words using a \(U\). They are compact semigroups and the mixed
products in either order are in \(K_+\). This follows from
separate continuity as in the single-prime calculation.
\(K_0\) projects to zero. The projection of \(K_+\) is onto,
by using arbitrarily many late \(U\)-letters. Choose an
idempotent \(e_0\in K_0\). Within the compact semigroup
\(e_0K_+e_0\), choose an idempotent \(e\) with group at \(e\)
projecting onto \(\widehat{\mathbb Z}\) by the same minimal
left ideal argument. Write \(D_0,D\) for the domains of the
partial identities in \(e_0,e\). Then \(D\subseteq D_0\).
A group element \((h,1)\) permutes \(D\) and is undefined off it.

If \(D\ne\varnothing\), put a representative of \(c\in D\) in
the stem. At stage \(i\) choose a \(V\)-word approximating
\(e_0\) on the finite orbit segment \(c,hc,\ldots,h^ic\).
It fixes that segment. Choose the joint word approximating \(h\)
there and having first size \(1\bmod i!\). This is possible
arbitrarily far out. In the new chart the state is exactly
\(h^kc\) after \(k\) joint selections, which proves the count
alternative.

If \(D=\varnothing\), let \(Z_i\) be the finite set of states
reachable with the slots already retained. Choose a \(V\)-word
approximating \(e_0\) so that its graph meets \(Z_i\times Z_i\)
only on the diagonal. Then choose a joint word with the required
congruence and with no graph entries from \(Z_i\) into
\(Z_i\cup T_V[Z_i]\). Both maps are defined on \(Z_i\).
This last choice is possible because the graph of \(h\) is empty.

Record a skip or a \(V\) fixing the current state by the symbol
zero, a \(V\) moving it by one, and a \(U\) by two. Equality of
states after finitely many steps is precisely equality of the
resulting symbol strings. Indeed distinct final symbols give
distinct states by the two graph exclusions, and equal final
symbols preserve the previous equality or inequality by
injectivity. For two members of the orbit inside this chart the
inputs agree at all sufficiently late slots. The common-tail
table therefore says that their \(f\)-values agree exactly
when their infinite symbol strings agree. The string itself is
defined from any preimage, and is independent of that preimage.
This provides the asserted real code. \(\square\)

If the count alternative has infinite index, the irrational
rotation construction in Section 9 of the single-prime note gives
an injective real code as well. Group sufficiently many late
joint options to obtain rapidly increasing original joint counts
while keeping the raw cardinality requirement. In each such slot
one may retain a pure \(V\)-option at any of its original indices.
The new \(V\)'s have no first component and hence make no
contribution to the rotation. If the index is finite, the signed
displacement is cyclic. In particular on every jointly presented
finite tuple of distinct objects the group of type-preserving
permutations over the indicated parameters is cyclic. This follows
by applying Proposition 3 to the tuple itself and using the
definable displacement, as in Corollary 4 of that note.

## 5. The low chart still works

For each prime \(p\) every pair \((u,t)\in C_X\times\mathbf Z_p\)
is covered by a ground compact chart separating distinct first
coordinates under signed excess. This holds also after a further
extension with the Laver property. Use the avoidance construction
of the single-prime note, with \(3^i\) possible assignments at
stage \(i\), taking the exponent so large that more than twice
the square of the total list size of possible output residues
remain available after the congruence \(1\bmod i!\) is imposed.
The next joint option can use an arbitrary positive number of
sufficiently late old \(U\)'s fulfilling that congruence. Retain
a \(V\)-option in the new slot as well. For two different first
coordinates in one \(E_0\)-class, their last differing joint
selection gives the separating inequality, independently of
all the second-coordinate choices. The projected chart is compact.
Thus an ultrafilter still gives a representative of the first
class by its \(p\)-adic count.

## 6. A free ultrafilter over the first row

**Proposition 4.** Every nonempty compact set \(K\subseteq 2^{C_Y}\)
definable from \(X,C\) and ground parameters has a member definable
from \(X,C\) and one ground real by a fixed formula. No linearity
or convexity of \(K\) is required.

**Proof.** Write \(K_X\) for this definition and use the same
definition at each hypothetical \(u\in C_X\), with the singleton
zero function as a default if the result is not a nonempty compact
subset of \(2^{C_Y}\). Begin below a condition forcing the given
hypotheses at \(X\).

Fuse successive finite decision tables. At a cutoff \(m\) above
the original stem and the retained slots, use the cone with the
original stem and the remaining tail. Write \((z_0,z_1)\) for its
generic part past the cutoff. For each binary table \(b\) on the
pairs of subsets \(s,t\subseteq m\) decide, by pure extension,
whether
\[
       \text{for each }s\subseteq m\text{ some }u_s\in K_{s\cup z_0}
           \text{ satisfies }
       u_s(t\cup z_1)=b(s,t)\quad(t\subseteq m).
                                                               \tag{1}
\]
There are only finitely many tests. Then retain one new slot and
repeat above it. The admissible tables at the cutoffs are nonempty
and project onto the earlier tables when the intervening slot is
omitted. This follows by using a common generic tail and extending
the finite set of evaluation coordinates, choosing the new \(u_s\)'s
independently for new first stems. Also, for any option
\(w=(w_0,w_1)\) at the next slot, the table on the earlier cutoff
given by
\[
                    (s,t)\mapsto b(s\cup w_0,t\cup w_1)
                                                               \tag{2}
\]
is admissible whenever the larger table is admissible. Indeed the
earlier tail can select that option. The change-of-stem maps keep
the two classes fixed and the first argument of \(K\) in (1)
records the actual first stem under this selection. This is why
we used all hypothetical first stems and kept their feasibility
tests separate.

Let \(Z\) be the compact inverse limit of these finite tables,
viewed as a space of functions on pairs of finite subsets of
\(\omega\). Work in the ground for the rest of the construction.
Each option \(w\) at a retained slot gives a continuous self-map
\(T_w\) of \(Z\) by (2) on its preceding cutoff, extending the
resulting finite table canonically to \(Z\), for example by its
lexicographically least completion. For a word of successive options
use \(T_{w_1}\circ\cdots\circ T_{w_k}\). On the first cutoff this
gives (2) with the whole word, because every intermediate argument
is within the next cutoff.

Use the compact space \(Z^Z\times\widehat{\mathbb Z}\) with pointwise
convergence, recording raw first cardinalities as before. Form the
two tail semigroups \(K_0,K_+\) of neutral and joint words. Products
with a joint factor lie in \(K_+\). Indeed, to approximate a product
first approximate the left factor with the right one fixed. The
new left factor is continuous on \(Z\), so the right factor can
then be approximated with still later indices. Only the original
finite-word maps are assumed continuous. The limiting maps need
not be continuous.

Choose an idempotent \(e_0\in K_0\). We give the group argument
for this one-sided topology. The set \(K_+e_0\) is a compact left
ideal in \(K_+\). Choose in it a minimal nonempty compact left
ideal \(L\) of \(K_+\) and an idempotent \(f\in L\). Then
\(fe_0=f\). Put \(e=e_0f\). This is idempotent and \(e_0e=ee_0=e\).
Also \(e\in L\), since \(e=(e_0f)f\) and \(e_0f\in K_+\).
As \(K_+b=L\) for each \(b\in L\), the algebraic argument for
left inverses in the single-prime note shows \(eK_+e\) is a group.
Its projection onto \(\widehat{\mathbb Z}\) is onto because the
projection of \(K_+\) is onto and \(e\) projects to zero.
This argument does not assume that the sandwich map is continuous.

Choose an element projecting to one and write \(h\) for its action
on the image of \(e\) in \(Z\). This is a bijection on that image,
which is fixed pointwise by \(e_0\). For some \(v_0\) in the image
put \(v_k=h^{-k}(v_0)\) for \(k\ge0\).

We now choose the final slots and a subsequence of cutoffs \(m_i\).
At step \(i\), beyond \(m_i\), choose the neutral word approximating
\(e_0\) on \(v_0,\ldots,v_i\) through this cutoff. Choose the joint
word approximating \(h\) on \(v_1,\ldots,v_{i+1}\) through the
cutoff, with the required congruence modulo \(i!\). Move \(m_{i+1}\)
to a later original cutoff above both words. Consequently, for
every \(s,t\subseteq m_i\) and every \(k\le i\), the neutral option
\(V\) and joint option \(U\) of the new slot satisfy
\[
 \begin{split}
    v_k(s\cup V_0,t\cup V_1)&=v_k(s,t),\\
    v_{k+1}(s\cup U_0,t\cup U_1)&=v_k(s,t).
 \end{split}                                                    \tag{3}
\]

In the resulting cone let \(k_i\) be the number of selected joint
options among the first \(i\) new slots. It is read from \(X\)
alone using the ground slots. For \(y\in C_Y\) put
\[
                    u(y)=\lim_i v_{k_i}(X\cap m_i,y\cap m_i).
                                                               \tag{4}
\]
This sequence is eventually constant by (3), since \(y\) and
\(Y\) eventually make the same second-coordinate selections.
For any finite family of \(y\)'s choose a cutoff after stabilization
and past all their differences from \(Y\). They all use the same
first stem \(X\cap m_i\) and the same tail. The table (1), transported
to the actual stem by the cone map, makes their recorded values
simultaneously feasible in \(K_X\). Compactness gives \(u\in K_X\).
All the slots, cutoffs and tables in (4) are jointly coded by one
ground real. Such cones were dense, as required. \(\square\)

**Theorem 5.** In the extension there is a free ultrafilter on
\(\omega\) definable from \(X,C\) and a ground wellordering of the
ground reals. More generally any proper filter on \(\omega\)
definable from these parameters has an ultrafilter extension
definable from the same parameters.

**Proof.** List the ground-coded continuous maps
\(g:(2^\omega)^2\to2^\omega\) in the indicated wellorder.
Starting with the given filter, for each \(g\) add decisions
on the sets \(g(X,y)\), for \(y\in C_Y\). Possible lists of
decisions which preserve the finite intersection property form
a nonempty compact subset of \(2^{C_Y}\). Indeed a failure has
a finite witness and the ambient set-forcing extension satisfies
choice. Use the least ground real supplying a valid solution by
(4). The previous recursion is definable from the indicated
parameters. Close under filter generation, and take unions at
limits. Lemma 1 gives continuous reading of every real, hence
the final filter is an ultrafilter. Starting with the cofinite
filter yields the free case. \(\square\)

Thus the two levels can avoid the independent insertion argument
only at a significant cost in this example. The high choices alone
cannot prevent an ultrafilter definable over the low row. This
remains a local construction with no collapse of large cardinals
or projectively specified exhaustion of the reals.
