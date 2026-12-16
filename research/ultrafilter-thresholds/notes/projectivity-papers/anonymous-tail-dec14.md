# The finite support limit of the anonymous rows

Research note, 14 December 2026

This note concerns the outer forcing and the inner model at
the limit. Only the **iteration of rows** uses finite support
here. Within a row the initial factors can have countable
support and the final factors finite support.

## 1. The recursion

Start in \(L\), with \(K_0=\varnothing\). At the end of
row \(j\) put
\[
     K_j=(Z_1,\ldots,Z_j),\qquad N_j=L(K_j).
\]
Use the transitive closure of the parameter as base. A row
is a poset \(Q_j\) with designated top, computed by a fixed
recipe in \(N_{j-1}\). All ordinal constants are fixed in
\(L\). Its public value \(Z_j\) is obtained from the
coordinate generic by the rule of the construction, using
the index and flip lists in \(N_{j-1}\). The rule is
absolute between transitive forcing extensions with the
same ordinals, the same \(K_{j-1}\) and the same row
generic. In particular no computation of this rule uses
the possibly larger collection of index lists in the
indexed outer model.

Take the finite support iteration of these rows. Write
\(\widehat M_j=L[G_1,\ldots,G_j]\) for a finite indexed
extension and \(\widehat M_\omega=L[(G_j:j\ge1)]\) for
the full indexed extension. In \(\widehat M_\omega\) take
\[
               V=L(\mathbf Z),\qquad
               \mathbf Z=(Z_j:1\le j<\omega).
\]
This is a model of ZF. We show that every subset of an
ordinal in \(V\) belongs to some \(N_m\). This conclusion
does not require the outer iteration to preserve
\(\omega_1^L\) at the limit or even at each finite
indexed stage. The relevant preservation hypotheses in
Section 4 concern the anonymous stages.

We give the forcing details because replacing the
earlier-ground list domain by all current lists, or
using all names of a larger indexed ground without a
density argument, could change the tail forcing.

## 2. Presentations and change of ground

For a finite prefix poset \(P\) take \(P\)-names
\(\dot Q,\dot{\preceq},\dot 1\) for the next poset,
order and top. The following ordinary presentation
suffices at its successor:
\[
       (p,\tau),\qquad p\in P,\quad
       \tau\in\operatorname{dom}(\dot Q)\cup\{\dot 1\},
                 \qquad p\Vdash\tau\in\dot Q .
\]
Here the domain is the set of names occurring in pairs
of \(\dot Q\). Use the usual two-step order. This is dense
in the sense of the two-step construction, since any name
forced to be in \(\dot Q\) can on a dense set of extensions
be identified with a name in its domain. Identify \(p\)
with \((p,\dot 1)\) in passing to longer strings.
The embeddings of finite prefixes into the union are
complete. A strengthening of the projection to an earlier
prefix can always be combined with the unchanged remaining
names of a condition. This proves predensity of every
earlier predense set in the union.

The recursion may be performed in ZF. For a uniquely
defined object forced to exist, there is a name without
invoking the maximum principle for arbitrary existential
formulas. For each condition take the least rank bound
within which some name witnesses the definition on some
strengthening. Replacement gives a common rank bound.
Take the union of all such names restricted to the cones
where they witness the definition, using that bound.
The cones are predense and the names agree on overlaps.
This also gives a uniform choice of names by a fixed
recipe. If necessary make a recipe total by using the
trivial forcing in the absence of its specified data.
In the intended histories the actual posets are the
ones constructed at the finite stages.

For a cut \(m\), build this finite support tail in
\(W=N_m\) starting with the given \(K_m\). This **same
presentation** can be used in \(\widehat W=\widehat M_m\).
To see it, suppose the finite prefix \(P\) is already
common. A \(\widehat W\)-generic for \(P\) is \(W\)-generic.
The two extensions have the same earlier public sets,
by induction and the rule in Section 1. They therefore
compute the same next \(L(K)\) and the same row poset,
order and top. The names from \(W\) still evaluate to
these objects. The displayed domain presentation is
dense in the larger world too. Its membership and order
are unchanged, since atomic forcing for names in the
smaller ground with the same poset is absolute by the
recursion for atomic forcing. The public value of this
row is computed in the same way, completing the induction.
Taking the union of finite levels gives the common
presentation at the limit.

## 3. Factoring the iteration

We record why using this particular presentation after
the cut is legitimate. For a finite succession of rows,
the ordinary two-step forcing theorem, applied by
induction, says that the generic is exactly a sequence
of coordinate filters successively generic over the
preceding extensions. For the reverse implication evaluate
a pair \((p,\tau)\) by requiring membership of \(p\) in
the earlier generic and of the evaluated \(\tau\) in
the next filter. Density of the domain presentation
gives the same generic as in the usual two-step order.
Thus finite generic tuples can be read in any of the
indicated presentations. Their membership tests for
individual finite conditions are set-theoretic formulas
on these tuples.

For precision consider a ground \(W_0\), a finite
support iteration \(P_\omega\) there and a finite cut
at \(l\). After a \(P_l\)-generic \(G\), use any of
the dense finite support presentations \(R_\omega\)
of the remaining recursion in \(W_0[G]\), specified
by a name. At every finite length the preceding
paragraph identifies \(R\)-generic tuples over \(W_0[G]\)
with the remaining tuples of \(P\)-generics over \(W_0\)
having that initial part. The same identification holds
at the limit. Here is a verification of the density
point at the limit.

* Suppose a \(P_\omega\)-condition forces that the tail
  misses a dense \(D\in W_0[G]\), fixing a name for \(D\)
  by strengthening. Take a length \(k\ge l\) containing
  the condition, and realize that finite condition by a
  finite generic tuple. In \(W_0[G]\), by the finite
  identification and truth lemma, some finite tail
  condition in the tuple forces membership of the
  original condition in the concatenation. Extend this
  tail condition to \(d\in D\) and realize it at a
  sufficiently large finite length. This gives a finite
  original generic tuple through the original condition,
  with an actual member of \(D\) in its tail. By the
  finite forcing theorem a strengthening at this length
  forces such membership, contradicting the original
  assertion. Membership of the witness uses only the
  cut and that finite length.
* Conversely suppose a cut condition forces that a
  tail condition forces the concatenation to miss a
  fixed dense \(D\subseteq P_\omega\) from \(W_0\).
  Fix a name for that tail condition and its finite
  length by strengthening. Realize the cut and this
  finite part of the tail. By the finite identification
  and truth lemma some original condition at that length
  forces membership of the chosen cut condition and of
  the named tail condition in their respective filters.
  Extend it to \(d\in D\), and realize \(d\) by a finite
  original tuple. At its cut, the finite tail is now
  generic through the named tail condition and the
  concatenation contains \(d\). A finite tail
  strengthening forces this membership, a contradiction.

In either argument the finite forcing statements persist
at the limit by completeness of the finite embeddings.
The language of generics here is the usual forcing
argument with successive finite stages. It does not
assume existence of a transitive set model.

In particular the actual tail over \(\widehat M_m\)
is generic for the presentation from \(N_m\) of Section 2,
and hence generic over \(N_m\). At a further finite cut
one may concatenate any generic for the recursively
specified tail over the corresponding finite extension.

## 4. Homogeneity for the public values

Assume each row has the permutation action of
[the local verification](anonymous-reduction-dec14.md).
Any two row conditions can be made compatible by an
index permutation in the anonymous model over which that
row was defined. Indeed their supports there are countable
and the index ordinal is uncountable there. Such a
permutation fixes the public row set. These assumptions
are required along the finite indexed histories through
the chosen cut.

**Lemma.** In the tail forcing from \(N_m\), every assertion
about the public sequence \(\mathbf Z\) and fixed parameters
in \(N_m\) is decided by the top.

**Proof.** Suppose conditions \(p,q\) force opposite
answers, and give them the same finite length by padding.
Work first over \(\widehat M_m\) with the common presentation.
Recursively realize two generic tuples through those
finite conditions. At each intermediate step their
indexed extensions agree and their public values agree.
Evaluate the two next component names separately. They
are conditions in the same poset computed in the common
anonymous model. Choose there a permutation \(\pi\)
moving the first condition to one compatible with the
second. Take a generic \(H'\) through the common extension
over the indexed ground at this step and put
\(H=\pi^{-1}H'\). These two generics meet the required
conditions, yield the same public value, and give the
same indexed extension, since \(\pi\) belongs to the
common ground. All earlier conditions remain met.

The finite tuples also give generic extensions over
\(N_m\) by Section 2. Those two smaller extensions agree
by the same induction, since each \(\pi\) belongs to
the common \(L(K)\) inside them. Take an identical
remaining infinite tail over this common smaller
extension. By Section 3 both concatenations are generic
over \(N_m\), through \(p,q\) respectively. They give
identical full extensions of \(N_m\) with the same
\(\mathbf Z\), contradicting the opposite decisions.
\(\square\)

The use of actual permutations after the preceding
finite data are known avoids any requirement that
all moving permutations be chosen in \(L\) in advance.
It also avoids a syntactic lifting of an automorphism to
an arbitrary bounded collection of iteration names.

**Theorem.** For every ordinal \(\tau\),
\[
               \mathcal P(\tau)^V=
                    \bigcup_{m<\omega}\mathcal P(\tau)^{N_m}.
\]

**Proof.** Each element of \(L(\mathbf Z)\) is definable
there from \(\mathbf Z\), ordinal parameters and finitely
many elements of its transitive base, by induction on
the relative constructible hierarchy. Apart from
\(\mathbf Z\) itself the needed parameters belong to
some \(N_m\). For a subset of \(\tau\), use its definition
relativized to \(L(\mathbf Z)\) in the tail extension of
\(N_m\). This is the same \(L(\mathbf Z)\) as in the
indexed outer extension, since they have the same
ordinals and the same public sequence. By the lemma each
ordinal membership statement is decided at the top.
Separation in \(N_m\) with the forcing relation gives
the desired set. The reverse inclusion follows from
\(K_m\in V\). \(\square\)

In particular if all \(N_m\) preserve \(\nu=\omega_1^L\),
then \(V\) does also, by coding a purported enumeration
as a subset of an ordinal. If the \(\lambda_j\)'s are
increasing with supremum \(\kappa_*\), if each admits
a surjection from \(\nu\) in \(N_j\), and if
\(\lambda_{m+1}\) does not inject into \(\nu\) in \(N_m\),
then \(\kappa_*=\nu^+\) in \(V\). Every smaller ordinal
injects into \(\nu\) in a finite stage by taking first
preimages. An injection of \(\kappa_*\) would, by the
theorem and ordinal pairing, give one already in some
\(N_m\), contradicting the assumption at \(m+1\).
