# Approximation after a delay

Research note, 14 December 2026

Write \(R=2^\omega\). This note proves three local facts needed
for the attempt to seal the ordinal information in the hierarchy.
They also isolate a weaker requirement on adjacent stages. The
intermediate forcings need not have approximation over their
immediate ground. One must separately verify the stated
hypotheses on the stages of an actual tower.

## 1. An obstruction to surjectivity by continuous maps

For transitive models \(B\subseteq M\), put
\[
       (\dagger)_{B,M}\qquad
       (\forall f:R\to R\text{ continuous in }M)
                   \quad f[R^B]\ne R^M .
\]
The functions are interpreted on the current reals. This implies
there is no perfect set of old reals. Indeed a homeomorphism
from a perfect subset of the old reals onto Cantor space would
extend to a continuous map on Cantor space by first retracting
onto that closed set.

**Lemma 1.** Let \(C*\dot J\) be a nonempty row of the kind in
[the simultaneous coding lemma](synchronized-coding-dec14.md).
Suppose that \(C\) adds no reals. In the extension by the row
one has \((\dagger)\) relative to the ground.

**Proof.** Fix a name for a continuous map \(f\), and include
it in the master construction there. Keep a finite rectangular
front. At step \(n\), decide on each assignment to the current
front the *whole finite table*
\[
                         x\longmapsto f(x)(n).
\]
Here a table consists of a length and values on the binary
strings of that length. Such a table exists by compactness.
Decide its integer code on each assignment, use finite
amalgamation, and perform the other refinement tasks such
as raising the required ranks. Only then protect **one**
additional splitting decision, in one coordinate. Schedule
the coordinates so that every active one is advanced
infinitely often. This is a legal fusion.

On the final condition let \(y(n)\) be the chosen direction
at the split protected at step \(n\). The schedule and the
sequence of finite tables, indexed in their finite fronts,
are coded by a real in the intermediate extension, hence
in the ground. If \(y=f(x)\) for a ground real \(x\), the
tables and \(x\) reconstruct the successive split directions
by induction. The first \(n\) directions determine the
assignment on which the \(n\)-th table is to be applied.
The final tree at a distinguished active coordinate is itself
a ground real code. Thus the directions reconstruct the generic
branch there in the ground. This is impossible, since
restriction to a node separates it from each ground real.
\(\square\)

The same proof permits any finite alphabet of protected choices
at a stage. Before the next choices are protected, decide the
tables for a block of sufficiently many output digits to encode
one of these choices, then let that block of \(y\) encode the
actual choice. It also works relative to a fixed earlier
parameter extension if the tables and the final tree belong
to that extension and the distinguished branch is new over
it. The proof only requires recovery of a single new real.

**Lemma 2.** Suppose \(B\subseteq M\) satisfy
\((\dagger)_{B,M}\) and every countable set of ordinals in
\(M\) is covered by a set countable in \(B\). A countably
closed forcing in \(M\) cannot add a new subset of an
ordinal whose restrictions to every set of ordinals
countable in \(B\) belong to \(B\).

**Proof.** Fix the ordinal \(\tau\), interpreting the
assertion by the old sets of possible traces. If a condition
forced a counterexample \(\dot a\subseteq\tau\), build in
\(M\) a binary tree \(p_s\), \(s\in 2^{<\omega}\), of
conditions below it and indices \(\alpha_s<\tau\) with
\[
    p_{s^\frown i}\Vdash \dot a(\alpha_s)=i\qquad(i=0,1).
\]
There is always a split, since otherwise that condition
determines the whole set in \(M\). Only dependent choice
in \(M\) is needed. Cover the countably many indices by a
set \(d\) countable in \(B\), and fix in \(B\) an enumeration
of \(d\), allowing repetitions.

In \(M\) define a continuous function \(f:R\to R\) by
starting at the root, reading in the input real the bit
for \(\alpha_s\) under this enumeration and proceeding to
the indicated child. Its output is the resulting path.
Every \(z\in R^M\) gives a descending sequence \(p_{z|n}\)
with a lower bound. A further extension decides the value
of \(\dot a\cap d\) as one of the old possibilities in
\(B\). Its real code \(x\in R^B\) has \(f(x)=z\).
This contradicts \((\dagger)_{B,M}\). \(\square\)

This argument uses only an old *cover* of the indices of
disagreement. No stationary set of elementary models with
old traces on arbitrarily high ordinals is required. The
weaker assertion that no perfect set of old reals exists
does not by itself give this proof, since many input reals
can lead to one path.

## 2. Essential and inessential coordinates

Let \(M\) now be the intermediate model after the first
step \(C\), and write \(J=\prod_{i\in I}J_i\) with
countable supports. Work where the synchronized fusion of
[Section 2 of the product note](synchronized-coding-dec14.md)
is available. In particular, the elementary choices below
are made in the enumerated intermediate structure and
the recursion can be replayed in every active coding
level. No assertion is made for an arbitrary product
without this fusion.

Let \(\dot a\) be a name for a subset of an ordinal \(\tau\).
For \(p\in J\), say \(i\) is **inessential below \(p\)**
if for every \(u\le p\), every \(\alpha<\tau\), and
\(\epsilon\in 2\),
\[
 u\Vdash \dot a(\alpha)=\epsilon
       \ \Longrightarrow\
 u[i\mapsto p(i)]\Vdash\dot a(\alpha)=\epsilon .
                                                               \tag{1}
\]
This persists under strengthening. When a finite set \(F\)
consists of such indices, all its coordinates in a decision
may be restored to their values at \(p\), by successive
applications of (1). Say that \(i\) is **essential on a cone**
if it is inessential on no subcone.

**Lemma 3.** If some \(i\) is essential on a cone, there
is a further condition and a countable \(d\subseteq\tau\)
in \(M\) such that the \(i\)-th generic branch is recoverable
from \(\dot a\cap d\), the other generic branches, and
parameters of \(M\). In particular the trace is new over
\(M\).

**Proof.** Use the simultaneous fusion on this cone. At a
finite front take two assignments agreeing off \(i\)
and differing at \(i\). The two restrictions thus have
one common remaining factor and two disjoint cones at
coordinate \(i\). In the product of that remaining factor
with **both** cones one can force a disagreement between
the two readings of \(\dot a\) at some \(\alpha<\tau\).
Otherwise equality is forced. In that case any decision
in the first cone has to hold in the second with just
the same strengthened remaining factor: a contrary decision
there could be combined with the first one. Hence that
decision holds also with the first \(i\)-cone fully
restored, by the same comparison. This makes \(i\)
inessential below the first restriction, a contradiction.

Take a strengthening deciding a disagreement. The decisions
hold on the respective projections, since the unused copy
of the coordinate is an independent product factor. Restore
the protected front, putting the two subtrees into its
two disjoint \(i\)-cones, and using the common refinements
on all other coordinates. The finite amalgamation rule
allows this. Do this successively for every such pair on
the front, including the forced opposite signs in the
finite record. Add the usual coding-rank tasks and
increase the front. The elementary construction can be
chosen by the supplied enumeration, so has a legal fusion.

Let \(d\) be all the indices used in these recorded decisions.
Given the other branches, one knows their choices at each
protected front. The trace on \(d\) then identifies the
only possible \(i\)-choice at that front, by the pairwise
disagreements. The resulting successive choices give
the generic branch at \(i\). If the trace were in \(M\),
that branch would belong to the extension by the other
factors alone, impossible by independence and the
node-restriction argument. \(\square\)

**Lemma 4.** On a countable product, if no coordinate is
essential on any subcone, one may refine to a single
condition \(p\) below which every coordinate is inessential.

**Proof.** At any finite stage keep a finite set \(F\)
of indices already made inessential. For the next
\(i\notin F\) find a strengthening \(u\) of the current
condition \(t\) making \(i\) inessential. Restore the
\(F\)-coordinates to their values at \(t\), obtaining
\(u'\). Then \(i\) is still inessential below \(u'\).
Indeed a decision below \(u'\) remains a decision upon
restoring \(F\) to \(t\), by (1). Put \(u|F\) there,
erase the \(i\)-coordinate to \(u(i)\) by inessentiality
below \(u\), and restore \(F\) once more using (1) at
\(t\). Strengthening on \(F\) to the original deciding
condition proves (1) at \(u'\). Thus the protected splits
on \(F\) are all retained.

Do this before first protecting a new coordinate. Raise
the appropriate ranks and carry out the usual fusion.
The countable index set belongs to the countable elementary
model, so every coordinate occurs in its enumeration.
Each earlier instance of (1) persists at the fusion
condition by heredity. \(\square\)

The restriction in Lemma 4 is substantive. A statement
about arbitrary names in the full product over uncountably
many coordinates would require a different argument.

**Lemma 5.** Suppose that a name for a subset of a ground
ordinal in a product of identically presented independent
copies is invariant, up to forced equality, under all
permutations fixing a countable \(S\subseteq I\) pointwise.
If \(I\) is uncountable, it is equivalent to a name on
the subproduct on \(S\).

**Proof.** Whenever a condition decides a bit of the name,
its restriction to \(S\) already decides that bit. A
contrary condition extending this restriction could be
made compatible with a moved copy of the first condition
by moving the other countably many indices away from its
support while fixing \(S\). This contradicts invariance.
Use the forcing relation on the subproduct to collect
the decisions. \(\square\)

In applying this to a whole row of two-step copies, first
reduce the name to a countable subproduct of those copies
and then apply the dense two-step presentation on that
subproduct. Include that countable index set in the
elementary model used for synchronization.

## 3. The quotient modulo finite changes

On a countable subproduct as above write \(u\le^*v\) if
\(u(i)\le v(i)\) for all but finitely many \(i\).
Work below the condition \(p\) of Lemma 4, taking the
actual products of its coordinate cones. Their order
modulo finite changes is countably closed. For a sequence
descending modulo finitely many exceptions, enumerate
the countable index set and at the \(k\)-th coordinate
use the last entry of the longest initial segment of
length at most \(k+1\) on which the sequence descends
there. These lengths tend to infinity, as every fixed
finite initial segment eventually has no exceptions.
This gives a lower bound. The finite-index quotient is
trivial.

The quotient map is a forcing projection. If \(u\le^*v\),
one can restore the finitely many exceptional coordinates
of \(u\) to those of \(v\). By (1), conditions with
compatible quotient images cannot give opposite decisions
about \(\dot a\): take a representative extending both
off finitely many indices, erase the exceptional indices
in both decisions, and use this representative. Thus
the decisions give a name for the same set in the quotient
extension.

**Proposition 6.** Let \(B\) be an earlier ground satisfying
the hypotheses of Lemma 2 in the ground of the row. Assume
that countable ordinal sets in the intermediate extension
are still covered by ones countable in \(B\). If the first
step is countably closed, the whole row adds no new subset
of an ordinal, with a countably supported name, all of whose
restrictions to sets countable in \(B\) belong to \(B\).

**Proof.** Reduce to a countable subproduct by Lemma 5.
The first step adds no such set by Lemma 2, and it preserves
\((\dagger)\) since it adds no reals. If the second step
added one, the essential case of Lemma 3 would give a new
trace on a countable set. Covering that set by a set
countable in \(B\) contradicts the trace assumption. In
the other case the quotient calculation and Lemma 2 in
the intermediate model contradict newness. The dichotomy
and all choices for Lemmas 3 and 4 are carried out after
the synchronized first step, in the enumerated intermediate
structure containing the relevant name. If a subcone and
an essential index exist, elementarity gives them there.
Otherwise the choices in Lemma 4 are available there.
The current condition can always be taken as the one
from the master construction, so this argument applies
to any proposed condition forcing a counterexample.
\(\square\)

This permits one step of delay. Once \(M_{b+1}\) has
\((\dagger)\) over \(M_b\), later rows of this kind cannot
contribute further \(M_b\)-approximated ordinal sets,
provided the hypotheses continue to hold over \(M_b\).
The step \(M_b\to M_{b+1}\) itself need not have the
approximation property over \(M_b\). A first-step forcing
with only distributivity, for instance a club shooting
order, requires its own version of Lemma 2. The binary
splitting proof works when every path of the constructed
tree has a lower bound, which may be arranged by meeting
the relevant dense requirements in one countable model on
which all such end extensions have master conditions.
