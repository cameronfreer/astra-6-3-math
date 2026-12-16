# Passing to anonymous rows and adding another marker

Research note, 14 December 2026

This note gives sufficient hypotheses and transfer arguments for
the high rows in [the descent calculation](row-reduction-dec14.md).
In particular a hypothesis about a simultaneous fusion *in the
full forcing* occurs below. It is not inferred from the isolated
one-row fusion. An additional sealing step is needed to get
capture of all subsets of \(\omega_1\).

## 1. The two systems of models

Write \(\nu=\omega_1^L\), and use the paired marker notation
\(H_d=L[S,v_d]\) of
[the marker language](projective-markers-dec14.md).
For \(j\le d<\omega\), distinguish the indexed model
\[
                   M_{j,d}=H_d[\vec G_1,\ldots,\vec G_j]
\]
from its submodel
\[
 N_{j,d}=L(K_{j,d}),\qquad
 K_{j,d}=(S,(C_h:h<d),((Y_i,T_i):1\le i\le j)).
\]
Here \(\vec G_i=(G_{i,\eta}:\eta\in I_i)\) consists of
independent coordinate filters, \(Y_i\) is their unordered
set, and
\[
         T_i=\{(G_{i,s(n)}:n<\omega):
                         s\in (I_i^\omega)^{N_{i-1,i}}\}.
                                                               \tag{1}
\]
One can restrict to tuples without repetitions, adjoining the
finite tuples separately. The wellordered index sets are
uncountable. The finitely many marker classes at the bottom
have representatives in the transitive base, whence
\(N_{0,d}=M_{0,d}=H_d\).

At row \(i\) the forcing presentation is computed in
\(N_{i-1,i}\) and is then kept fixed, including its original
countable supports, when further markers are present. Assume
the indexed models are forcing extensions satisfying ZFC.
The same finite iteration of rows through \(j\), as a poset
from \(H_j\), is used over every \(H_d\), \(d\ge j\).
The filters are mutually placed in one outer universe with
the paired markers, in which \(\nu\) remains uncountable.
The notation \(N_{i-1,i}\) thus refers to an earlier stage,
not to a model obtained by erasing higher markers from the
final universe.

Here are the two full-forcing hypotheses used for closure.

1. Every countable set of ordinals in \(M_{j,d}\) is covered
   by a set countable in \(L\).
2. Each real of \(M_{j,d}\) is read from \(v_d\), together
   with countably many indexed branch reals of the first
   \(j\) rows, by tables in \(L\) using countable lists of
   indices from \(L\). The branch real is uniformly recovered
   from its individual coordinate filter using earlier data.

The second hypothesis holds, for example, when a simultaneous
fusion in the full ground uses only the projected marker
choices through \(d\) in evaluating such names and records
all branch readings with an old schedule. It would not be
enough to have a reading using unrestricted later marker
representatives.

**Lemma 1.** Under these hypotheses,
\[
             (N_{j,d}^\omega)^{M_{j,d}}\subseteq N_{j,d}.
                                                               \tag{2}
\]
In particular \(N_{j,d}\) satisfies DC and has the same
countable sets of ordinals as \(M_{j,d}\).

**Proof.** The real readings in 2 belong to \(N_{j,d}\),
since all the prescribed lists of branch parameters come
from tuples in (1). Thus the two models have the same reals.
Every ordinal sequence in \(M_{j,d}\) belongs to \(N_{j,d}\)
as well. Cover its range by a constructible countable set
and apply its first constructible enumeration to a real
sequence of indices.

For a sequence of arbitrary elements of \(N_{j,d}\), choose
in \(M_{j,d}\) their term descriptions in the relative
constructible hierarchy. A term requires finitely many
ordinals and parameters from the transitive base. A parameter
from \(Y_i\) uses one index, and one from \(T_i\) uses
a sequence of indices. Elements deeper in the transitive
closure of an individual filter, other than the filter
itself, belong to \(N_{i-1,i}\), since they lie in the
old forcing or its transitive closure. Replace each such
parameter by a corresponding term in that earlier hierarchy.
The row number strictly decreases, so this process terminates.
Ordinary finite sequence coding and the finite marker tuples
introduce only integer indices of finite changes. Treat the
fixed base sets themselves as named constants.

The countably many resulting ordinals, formulas, finite
trees of descriptions and index lists are available in
\(N_{j,d}\) by the preceding paragraph. For each row, cover
the union of the indices used there by one countable set in
\(L\). Its constructible enumeration provides one tuple of
actual filters in (1). These finitely many tuples and the
ordinal lists suffice to reconstruct the whole sequence by
term evaluation in \(N_{j,d}\). There is no need for the
full enumeration of any one row in that model. This gives
(2). Choosing a dependent sequence in the indexed model
and applying (2) proves DC. \(\square\)

In particular when entering row \(j\) from \(M_{j-1,j}\)
the countable-support products and the countably closed
collapse conditions of the anonymous ground \(N_{j-1,j}\)
are still the full products and countable conditions on
those ground objects. For example, a countable list of
old conditions in \(M_{j-1,j}\) is in \(N_{j-1,j}\) by
(2). There is no corresponding assertion when replacing
\(j\) by a larger \(d\) in the **second** index alone.
For such larger \(d\), the permutation arguments for
disjoint supports use the old permutations. Indeed the
finitely many supports of the actual conditions and the
tuples occurring in any one such argument are old, so
their finite union and the required fresh moves can
be chosen in the original anonymous ground.

## 2. One more marker over a fixed set of rows

We give the relevant forcing fact explicitly. Over
\(H_d\) take the Vopěnka forcing \(P\) of nonempty
subsets of \(C_d\) definable in the marker model from
the whole marker sequence, \(v_d\), and ordinals.
Use canonical ordinal codes for the subsets and the
inclusion order, rather than the subsets themselves,
which need not belong to \(H_d\). A range of set size
suffices by the least-code convention for a family of
subsets of one set. The resulting order and the branch
membership tests on it belong to \(H_d\). The countable
group \(\Gamma\) of finite flips acts on these codes.
It acts weakly homogeneously. For actual points in two
nonempty subsets of the same orbit, one flip moves the
first point to the second, giving compatibility.

For any representative \(x\in C_d\), the codes of the
subsets containing \(x\) form a \(P\)-generic over
\(H_d\). For a dense set in \(H_d\) its union in the
marker model is definable in the same parameters. Its
complement in \(C_d\), if nonempty, would itself yield
a condition disjoint from that dense set. The generic
determines \(x\) from its bits, and is in \(H_{d+1}\)
by definability from the new representative. Thus the
extension is \(H_{d+1}\) by the formula \(H_{d+1}=L[S,v_d,x]\).

**Lemma 2.** For \(j\le d\), the passage
\(M_{j,d}\subseteq M_{j,d+1}\) is forcing by this
same \(P\). It is ccc and has approximation for subsets
of ordinals with respect to countable sets of the
earlier indexed model. The anonymous passage
\(N_{j,d}\subseteq N_{j,d+1}\) has the same approximation
property.

**Proof.** The finite high iteration used in the two
indexed models is the same earlier poset. Commutation of
the two ground posets therefore gives the first assertion.
An uncountable antichain in \(M_{j,d}\) would contain a
subsequence of length \(\nu\). In the common outer world
it would give that many disjoint nonempty subsets of the
countable orbit, impossible. The old weak homogeneity
witnesses are unchanged.

Here is a useful general proof of the approximation claim.
For a \(P\)-name \(\dot a\) for a subset of \(\tau\), and
each \(\gamma\in\Gamma\), take all possible least ordinals
of disagreement between \(\dot a\) and \(\gamma\dot a\).
There are only countably many, by ccc. The union \(b\)
over \(\Gamma\) is countable in the ground. If \(a\cap b\)
is old, take \(p\) deciding it. Suppose \(p_0,p_1\le p\)
decide opposite answers at some index. Move \(p_1\) by
\(\gamma\) to be compatible with \(p_0\). A common extension
forces that \(\dot a,\gamma\dot a\) agree on \(b\) and
disagree somewhere, contrary to its definition. Thus
\(p\) decides all bits.

For the anonymous assertion, countable ordinal sets agree
at the earlier stage by Lemma 1. Hence the indexed argument
first puts the approximated set in \(M_{j,d}\). We have
\(N_{j,d+1}\subseteq N_{j,d}[x]\), since the new class is
the finite-change orbit of \(x\). The generic filter itself
belongs to \(N_{j,d}[x]\) whenever this notation denotes
the forcing extension, and the needed inclusion simply uses
that it contains \(x\). Any subset of ordinals given by
an \(N_{j,d}\)-name which happens to lie in \(M_{j,d}\)
is already in \(N_{j,d}\). Indeed one condition forces its
equality to an old indexed value. Atomic decisions about
membership of each ordinal in the original name are absolute
between the two grounds with the same forcing and name,
by the recursion for atomic forcing. Separation in the
smaller ground recovers that subset. This proves the
assertion. \(\square\)

The last observation applies to a high row as well. In
particular a subset of an ordinal in \(N_{j,j}\) which
already belongs to \(M_{j-1,j}\) belongs to \(N_{j-1,j}\).
The unordered set, the allowed tuples and the evaluations
of their relative constructible hierarchy all have names
in the earlier anonymous model. A name obtained by a
term for such a subset is supported by a countable set
of indices in row \(j\). Indeed the earlier model is
fixed, and the set of tuples (1) is invariant under the
index permutations there. In the indexed ground the same
is true for arbitrary permutations, since each moved
countable index tuple belongs to the anonymous ground
by Lemma 1.

## 3. Stationarity and coverage

Suppose the fresh cardinal block at row \(j\) is high
enough that its regularity and its fixed constructible
stationary partitions persist in \(M_{j-1,j}\). This is
ensured, for example, if the total forcing to reach this
indexed model has size below the first regular in the
block. Compute a club shooting component as in
[the stationary coding note](stationary-dec14.md) through
patterns for reals in a prescribed nonempty family \(D\)
in \(N_{j-1,j}\). Every countable subset of the block in
the indexed model belongs to the anonymous one by Lemma 1.
Thus the forcing uses the full indicated ground patterns
also in the indexed model.

For each \(x\in D\), the indexed model has stationarily
many countable elementary submodels with the pattern for
\(x\), by mutual stationarity. With several disjoint
fresh blocks one may prescribe one allowed pattern at
each. At such a model every coordinate can use the
same trace as its new top after meeting the dense sets,
inserting the raw column bits by
[the ladder lemma](ladder-payload-dec14.md). The model
then gives the master in
[the simultaneous coding note](synchronized-coding-dec14.md).
This proves preservation of the chosen positive pattern
in \(M_{j,j}\). The individual generic clubs give the
negative witnesses.

After the block has been collapsed to size \(\nu\) the
positive assertion is ordinary stationarity on \(\nu\),
by the trace equivalence in the stationary coding note.
Later marker passages are ccc by Lemma 2 and preserve
it. For subsequent high rows the prescribed earlier
stationary subset of \(\nu\) may be included when
choosing the countable model, by Lemma 3 of the same
stationary coding note, since \(\nu\) is below all
fresh blocks. This verifies preservation on the indexed
diagonal whenever all further components of those rows
admit these masters. If every subset of \(\nu\) in the
final model occurs in one of its stages, the assertion
therefore remains true there. An alleged club killing
it would be present at a finite indexed stage. The
negative witnesses from an individual copy are in the
anonymous stage and persist by their explicit chains.

## 4. The delayed capture application

Suppose in addition to the preceding assumptions that
the simultaneous ground fusion of hypothesis 2 can decide
any prescribed finite block of integer names on the
protected front **before** exposing the next finite list
of choices. For names in \(M_{j,d}\) use the projected
marker choices through \(d\) and the indexed branches
through row \(j\). The schedule and tables are constructible,
and the final tree of a chosen active coordinate of row
\(j\) belongs to the intermediate model of that row
before its branch is added. These are precisely the
conditions for the finite-choice version of Lemma 1
of [the delayed approximation note](lagged-approximation-dec14.md).
It gives
\[
               (\dagger)_{M_{j-1,j-1},M_{j,d}}
                         \quad(1\le j\le d).
\]
Indeed the real encoding the actual choices belongs to
\(M_{j,d}\) by the schedule and parameters. An earlier
preimage would recover all those choices, including
the branch of the chosen coordinate, which is new
over the intermediate ground.

Consequently, for fixed \(b\) and \(j\ge b+2\), apply
the product result of that note at row \(j\) over
\(M_{j-1,j}\), using \(B=M_{b,b}\). It applies also to
the stated club components, with the end-extension
qualification there. Cover follows from hypothesis 1.
An ordinal subset in \(N_{j,j}\) whose countable
\(N_{b,b}\)-traces are in \(N_{b,b}\) is therefore in
\(N_{j-1,j}\), by the support and intersection observations
after Lemma 2. Its traces on any countable set in
\(N_{j-1,j-1}\) belong to that model, by first taking
a countable constructible cover and then intersecting.
Lemma 2 puts it in \(N_{j-1,j-1}\). Iterating gives
membership in \(N_{b+1,b+1}\).

No approximation claim for the passage from \(b\) to
\(b+1\) was used. This is important for codes supplied by
the initial closed collapse. A separate issue in applying
this section is the proof of the full-forcing fusion
hypotheses with all intended components. The argument of
this section only transfers those properties.
