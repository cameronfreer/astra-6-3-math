# Removing bounded dual actions by reduction to subgroups

Research note, 14 December 2026

This is the algebraic preparation for the multi-row induction
in [finite dual fibers](dual-fibers-dec14.md). It treats one high
phase at a time. The reduction deliberately permits common
fixed words between the variable blocks, as in the forcing.
It uses no conjugations of transfer maps after the initial
Sylow reduction.

## 1. Convention on levels and fixed words

Fix distinct low primes \(p_0,\ldots,p_{m-1}\) and a different
high prime \(q\). A low letter is a skip, or a use with bits
\(1,\ldots,m-1\). A variable slot is a legal block of such
letters in the sense of Section 1 of the dual-fibers note.
In particular, the selected support is the same for all uses
of this slot. At precision \(n\) its size is \(1\bmod p_0^n\).
For each \(1\le j<m\) the signed change in the number of
parent ones in row \(j\) between sibling options is
\(1\bmod p_j^n\), with the earlier input bits fixed.
The parent tags preserve prefixes.

An interval realizing a slot may also have fixed letters
outside its variable support. Those positions have identical
letters in the skipping and all using words. Applying a further
substitution preserves this convention: every fixed letter
remains independent of all new inputs, and on the variable
parents the signed changes add. When grouping slots, work
past the precision needed of each parent. We allow arbitrary
finite initial fixed words as well.

The groups \(E_i\) are finite, and the letter maps
\(R_{i,b}:E_{i+1}\twoheadrightarrow E_i\) are surjective.
For a finite word \(w\) let \(R_w\) be the composite in
chronological order, with \(R_{wv}=R_wR_v\).
Passing to a subsequence of cutoffs and skipping the gaps,
we can assume that the high phase is specified by surjections
\[
        \chi_i:E_i\longrightarrow \mathbb Z/q^{e_i},
               \qquad e_i\nearrow\infty,
\]
compatible under each letter upon reduction of precision.
Indeed, each prescribed finite precision of the original
phase factors through some finite level and is preserved by
all sufficiently late uses. Take the next retained slot late
enough for that precision.

Write \(P^+(m)\) for the one-phase conclusion in the
dual-fibers note with these fixed words allowed. The inverse
sequence of elements is then taken along the *skipping words
of the chosen slots*, including their fixed letters. In
applying the normalization proof in Section 2 of that note
with \(P^+(j)\), a fixed virtual low word is implemented by
its indicated low letters with all top choices zero. Its
normalized top record is the identity. The gauge calculation
is therefore unchanged. This argument uses the form with
fixed words and does not remove those words from a final
selection.

## 2. Sylow reduction and permissible refinements

Choose a Sylow \(q\)-subgroup \(Q_i\) at each level. It
projects onto the full phase there. Each letter sends the
next Sylow subgroup onto a Sylow subgroup, by surjectivity.
Choose a conjugation in \(E_i\) after each letter to bring
this image onto \(Q_i\). Use these adjusted transfers between
the \(Q_i\)'s. Any adjusted composite on a word is the
original composite followed by a single inner conjugation
at the output: move the successive conjugators through the
earlier homomorphisms. Thus an exact agreement for adjusted
transfers is an agreement up to conjugacy in the original
system. When a coherent sequence along the unadjusted
skipping words is required, conjugate its entries successively
to give exact coherence there. A prescribed conjugator at one
level can be lifted through the next skipping word, since the
original homomorphisms are onto. The assertions up to conjugacy
for using words and the prescribed phases are unaffected.

From this point all groups are finite \(q\)-groups. A refinement
may retain a subsequence of levels, form legal intervals as in
Section 1, and replace the groups at the retained levels by
subgroups. The resulting transfers must be the restrictions
of the indicated composites, onto the retained subgroups at
the preceding levels. All retained groups must still project
onto the prescribed phases at their levels. These refinements
compose. In particular, if the new starting level has moved,
any intervening mandatory prefix determines a homomorphism
from that starting group into the original group of interest.

We will temporarily produce systems in which the letter maps
preserve the retained subgroups but need not map onto them.
The next observation restores the stated convention.

**Lemma 1.** Suppose each level group still projects onto its
phase, and every letter maps the next group into the preceding
one compatibly with the phases. There is a further refinement
with all transfers onto.

**Proof.** At a cutoff \(i\) choose a finite fixed word \(w\)
starting there that minimizes the size of the image of the
group at its end in the group at \(i\). Keep this image at
\(i\). It projects onto the required phase, and the image of
every extension of \(w\) is the same, by inclusion and
minimality. After \(w\) keep a free letter, using a longer
fixed word if necessary for the precision bound. Start again
immediately after this letter. On each letter choice the
map from the next retained image subgroup onto the current
one is surjective, because the composite is obtained by
extending \(w\) by that letter and the next minimizing fixed
word. \(\square\)

## 3. A finite observation and its permutations

At some starting cutoff take a finite collection \(D\) of
homomorphisms of the starting group into finite groups. Treat
their targets as part of the tests. Transition on tests is
pullback \(d\mapsto dR_w\), hence injective. Suppose that
for each lower history through the rows \(<j\), the image
set of \(D\) is independent of the choices in rows
\(\ge j\). For \(j=0\) there is no lower history, and this
means independence also of the selected positions. Suppose
for now that \(j>0\).

For each \(l\) at or after the starting cutoff let \(D_l\)
be the union of the image sets of \(D\) along all words to
\(l\). Each is finite. Suppose the choices of rows \(>k\)
already act identically on all transported tests, where
\(j\le k<m\).
For fixed histories of the rows \(<k\) the two options
at row \(k\) give bijections of the corresponding source
and target image sets of \(D\). They are injections with
the same image by the assumption on \(D\). The
\(P^+(k)\) normalization of the dual-fibers note, using
the phase prime \(p_k\), therefore applies. If rows \(>k\)
are still present in the raw alphabet, copy each of their
input bits on one selected parent and use zero elsewhere.
They do not affect the tests.

After this refinement there is at each cutoff \(l\) a
permutation \(h_l\) of \(D_l\) of \(p_k\)-power order.
Indeed the permutations on the finitely many history fibers
agree on overlaps by injectivity of the top-zero transition
and their common defining identity there. For a fixed lower
use, writing \(R_0,R_1\) for its two row-\(k\) alternatives,
we have
\[
                  dR_1=(h_ld)R_0\qquad(d\in D_l).
                                                               \tag{1}
\]
The test permutations commute with transport:
\[
      h_{l+1}(dR_b)=(h_ld)R_b                                  \tag{2}
\]
for every letter \(b\), including a skip. On the top-zero
and skipped choices this is precisely the transport assertion
of normalization, and on the top-one choice it follows also
from (1). All equations are on the reindexed system after
the fixed words used by normalization. Earlier observations
are transported through any initial fixed word.

**Lemma 2.** There is a permissible further refinement on which
the row-\(k\) alternatives agree on each transported test of
\(D\). The previously secured identities for higher rows persist.

**Proof.** Define the homomorphism
\[
  u_l:E_l\to\prod_{d\in D_l}\operatorname{target}(d),
            \qquad u_l(x)=(d(x))_{d\in D_l}.
\]
On this finite product let \(\sigma_l\) permute coordinates
by \((\sigma_lv)_d=v_{h_ld}\). It preserves the image of
\(u_l\) by (1) and the surjectivity of \(R_0,R_1\).
It also preserves the image of \((u_l,\chi_l)\) if it acts
trivially on the phase coordinate, since both letters give
the same phase through the earlier precision.

Let
\[
           F_l=\{x\in E_l:\sigma_lu_l(x)=u_l(x)\}.
\]
These are subgroups, and (2) implies \(R_b(F_{l+1})\subseteq
F_l\) for every letter. They project onto every required
phase. To see this, the fiber over any fixed phase in the
image of \((u_l,\chi_l)\) has \(q\)-power size, being a
coset of a subgroup of a finite \(q\)-group. It is invariant
under the \(p_k\)-power order permutation \(\sigma_l\).
The two primes differ, so the orbit count gives a fixed
point in that fiber. Lift it to \(F_l\).

By (1) the two alternatives now have identical values on
all the specified tests. Restriction to subgroups may have
identified some distinct tests, which causes no problem:
the equality is pointwise on every retained input. Apply
Lemma 1. The desired pointwise identities persist under
further substitutions and restriction. Indeed the relevant
prefixes pull \(D\) into the indicated finite sets of tests,
and a change in the designated or a higher bit keeps all
earlier bits fixed. \(\square\)

When \(j=0\), after rows \(>0\) have been removed on the
specified tests, the same conclusion for variation of the
root follows directly. The finite image sets of \(D\) at
each level are independent of every earlier word. Identify
them using the skip maps. Infinitely many use transitions
then have one and the same permutation \(v\) in these
coordinates. The remaining positions can be skipped.
Group those uses into successive blocks, with block lengths
congruent to \(1\) modulo \(p_0^n\) and modulo the
\(p_0\)-part of the order of \(v\), and congruent to zero
modulo its prime-to-\(p_0\) part. Assign the input tags on
one parent only, with all remaining parent tags zero. The
new uses induce just the \(p_0\)-primary component of \(v\),
and skip is the identity. Equations (1) and (2) hold with
these use and skip transitions. The proof of Lemma 2 now
applies with \(p_0\).

## 4. Normalizing all bounded variations of one test

For a finite test \(d\) at a cutoff and a threshold
\(0\le j<m\), allow all legal tail refinements, subgroup
reductions as in Section 2, and fixed initial words. In each
resulting system count the number of different pullbacks of
the transported test along lifts of one common finite history
through the rows \(<j\). Take the supremum over all lengths
and such histories. The operations are made in the choice
ground on sets of codes, so we can minimize this number in
\(\{1,2,\ldots,\infty\}\) over the allowed systems.

If the minimum is infinite, the same unboundedness persists
after every further allowed refinement and fixed word. If it
is finite, take a system realizing the minimum and a lower
history witnessing the finite maximum \(b\). Fix one lift
of that history as a new mandatory word. At the end of the
word take as \(D\) the set of all \(b\) pullbacks obtained
from the available lifts. For each subsequent lower history
and any lift of it, the transported image of \(D\) has size
\(b\), by injectivity. The union over all lifts of that
history has size at most \(b\), by applying the original
bound to the concatenation. Thus these image sets are
identical. This property is inherited on restriction to
subgroups and further block substitution, since each new
pair of comparable lifts gives old lifts of a common lower
history, with fixed letters included. Duplicated restricted
tests are removed.

Starting at \(k=m-1\) and decreasing to \(j\), apply Lemma 2
for \(k>0\) and its root version for \(k=0\). At each step
the higher rows have already been removed on the transported
images of \(D\). At the end, the original test is unchanged
by any variation in the suffix beginning at \(j\). This
identity, unlike a mere finite bound established on an
unrefined set of histories, persists under all further legal
refinements. In this argument the induction hypotheses
needed are \(P^+(k)\) for \(1\le k<m\), with high phase
prime \(p_k\).

## 5. Retaining the finite levels

**Proposition.** Assume the just stated lower-arity hypotheses.
There is a refined system of finite \(q\)-groups and epimorphic
letter maps, with unbounded phase precisions, such that at
every retained cutoff \(i\) the following holds. For each
homomorphism from the group \(G_i\) there to a finite group of
size at most \(|G_i|\), and each threshold \(0\le j<m\),
either

* all pullbacks along lifts of any one lower word through
  the rows \(<j\) are equal, or
* the number of distinct such pullbacks is unbounded as
  the lower word varies, even after any fixed initial word
  and any further legal refinement of the tail.

Here a finite choice of target group representatives suffices.
The first case permits no change at any of the slots in the
remaining tail.

**Proof.** At a current cutoff minimize the size of its
projected subgroup over all allowed further tail systems
with fixed initial words. More precisely, for a tail starting
later with first group \(B\), project \(B\) by its fixed
initial word to the current group and minimize the cardinality
of that image. Realize the minimum and keep the image \(G_i\)
at the old cutoff. The intervening projection is onto this
image. It stays onto under every further refinement, including
any choice of a finite mandatory word: otherwise the composite
refinement gives a smaller projected subgroup at the old
cutoff. In particular all phases at the old cutoff remain
available.

Apply Section 4 successively to the finitely many tests
on \(G_i\), pulled back by this projection, and their
thresholds. An identity obtained earlier persists and an
unbounded case was defined against every later refinement.
Keep one free slot after all these preparations. The fixed
initial words are incorporated before this slot, with no
variable contribution. Start the next minimization immediately
after the retained slot. Take the next free slot sufficiently
late for all requested congruences.

The transfer from the next projected subgroup to \(G_i\)
is onto on every letter, since the word leading to that
letter, the letter itself, and the next fixed initial word
can all be treated as a single mandatory prefix for the
earlier minimum. For the same reason the evolving predicates
on \(G_i\) really are the original tests on this retained
group. The diagonal sequence consists of a legal refinement:
each interval was fixed at its step, uses finitely many
parent positions, and all the resulting groups and transfers
are actual subgroups and restrictions at the retained
levels. For each earlier request, its complete remaining
tail in this diagonal sequence is one of its permitted
refinements, not just a limit of tests on finite fragments.
This proves both alternatives of the assertion. \(\square\)

## 6. The block theorem

**Theorem.** \(P^+(m)\) holds for every \(m\ge 1\) and for
every list of distinct low primes and one further high prime.

**Proof.** For \(m=1\), the only threshold in Section 4
is zero. The explicit cyclic permutation construction at
the end of Section 3 handles it without a lower-arity
hypothesis. For \(m>1\), the finite-fiber argument in
[the dual-fibers note](dual-fibers-dec14.md) applies at
the strictly smaller arities \(1,\ldots,m-1\) by induction.
In both cases Section 5 gives the hypotheses of
[terminal matching](terminal-blocks-dec14.md). Its
Lemmas 1 and 2 give successive legal blocks whose joint
images contain the entire diagonal over the finite group
at the start of each block. For \(m=1\) there are no
nonzero rows, so only Lemma 2 is needed.

Start at positive phase precision with an element of
phase one there. Lift it successively through these full
diagonals. One may pass any requested earlier cutoff before
forming the next block, by first lifting along the reference
word. The resulting compatible phases determine a single
unit \(a\in\mathbf Z_q\), since its reduction modulo \(q\)
is one. Raise every element to the same \(q\)-adic exponent
\(a^{-1}\), interpreted modulo its finite \(q\)-power order.
This commutes with every homomorphism, so it gives exact
phase one while preserving all matches. Now undo the
initial Sylow conjugations as in Section 2 and fill any
intermediate levels using the reference maps. This gives
the required conjugacies at every prescribed earlier
cutoff, including those omitted from the retained sequence
of levels. \(\square\)

The fixed words allowed in \(P^+(m)\) are part of this
conclusion. The proof uses the restriction to one high
prime essentially in the fixed-point count.
