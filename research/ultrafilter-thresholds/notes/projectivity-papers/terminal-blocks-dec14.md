# Terminal matching for several low rows

Research note, 14 December 2026

This note gives the final step in the one-phase block induction.
It assumes the normalized or escaping alternatives specified
below. It does not assume a simultaneous version of the
two-factor subdirect product theorem. Such a version for three
or more factors would in general be false.

## 1. Hypotheses on the terminal system

Use the low alphabet \(A_r\) of
[the dual fibers note](dual-fibers-dec14.md), with
\(r\ge1\), and the distinct primes \(p_0,\ldots,p_{r-1}\).
Let \(G_i\) be finite groups with a surjective homomorphism
from \(G_{i+1}\) to \(G_i\) for every letter in \(A_r\).
Intervening common words may be absorbed into the maps.
For a word \(w\) on \([i,k)\) write
\(R_w:G_k\to G_i\) for its composite, and
\(T_w\alpha=\alpha R_w\) for pullback of any
homomorphism from \(G_i\). Pullbacks are injections on
each set of homomorphisms to a fixed finite group. For a
concatenation \(wv\) they satisfy \(T_{wv}=T_vT_w\).

At a cutoff \(i\), use all tests
\(\alpha:G_i\to D\) for finite groups \(D\) of size at most
\(|G_i|\), using finite tables with integer entries. This
is a finite family. Keep the target groups as separate
sorts. For \(1\le j<r\) two words agree below \(j\) if
their supports coincide and they agree on every bit in
rows \(1,\ldots,j-1\) there. At \(j=0\) there is no
restriction. Suppose that at every cutoff used below and
every \(j<r\), each test \(\alpha\) has one of two properties.

* **Invariance.** For any two subsequent words \(w,w'\)
  ending at the same cutoff and agreeing below \(j\),
  \(T_w\alpha=T_{w'}\alpha\).
* **Escape.** After any subsequent word \(v\), the test
  \(T_v\alpha\) has arbitrarily many distinct images under
  words ending at a common cutoff and agreeing below \(j\).

For the argument it suffices to have these alternatives at
an unbounded sequence of designated cutoffs. One may skip
extra positions to reach one. Extending comparisons to
later cutoffs by common skips preserves distinction.
When referring to the size of the target groups at a
later cutoff use \(|G_k|\ge |G_i|\), by surjectivity.
Only the terminal system is used in the following proof.

## 2. The two-factor calculation

For epimorphisms \(S:H\to G,\ T:H\to J\), the joint
image consists precisely of pairs \((x,y)\) satisfying
\[
                  \alpha(x)=\beta(y)
       \quad\text{whenever}\quad \alpha S=\beta T
                                                               \tag{1}
\]
for homomorphisms to a common group of size at most
\(\min(|G|,|J|)\). Indeed the images of the two kernels
in the other factors are normal. After quotienting by
these images, the joint subgroup projects isomorphically
onto each factor. The equality identifying these two
quotients is one of the tests in (1). This is the
two-factor subdirect product argument.

## 3. A binary choice for any nonzero row

**Lemma 1.** Fix \(1\le j<r\), a designated cutoff \(i\)
and a precision \(n\), starting sufficiently late that
all raw slot precisions are at least \(n\). One can find
two words \(w_0,w_1\) above \(i\), of the same length,
agreeing below \(j\), with change in row \(j\) equal to
one modulo \(p_j^n\), and such that
\[
                  \{(R_{w_0}z,R_{w_1}z):z\in G_k\}
                        \supseteq\{(x,x):x\in G_i\}.
                                                               \tag{2}
\]
Here \(k\) is their common terminal cutoff.

**Proof.** At one parent position use two fillers, both
selected, with all bits zero except that the second has
bit \(j\) equal to one. These give the required initial
change. Take the images of all escaping tests at \(i\)
under both fillers, as a single finite set of states.
The hypotheses for the simultaneous separation lemma in
[the sunflower calculation](sunflower-canonization-dec14.md)
hold for that whole collection. In that proof the only
unboundedness used is at states reachable from members
of the given collection. Here every such state is
escaping, by definition. Use agreement below \(j\) as
the common lower word. All later bits may vary.

Take more than \(p_j^n\) alternatives with pairwise
disjoint image sets of these states, and use two with
equal top count residue in row \(j\). Append one to
each of the fillers. If there are no escaping tests,
just use the fillers. The count difference has the
desired residue. For actual rather than virtual slots
use actual counts in row \(j\) when taking the common
residue. The filler contributes one by its sibling test.

Suppose \(T_{w_0}\alpha=T_{w_1}\beta\).
If either test is invariant it has the same pullback on
both sides, so injectivity gives \(\alpha=\beta\).
If both escape, this equality of pullbacks is impossible
by disjointness. Thus (1) gives (2). \(\square\)

## 4. Combining the nonzero rows

Choose successive segments as in Lemma 1 for
\(j=1,\ldots,r-1\), starting each after the previous
one. Use skips as necessary between them. For a tag
\(t\in2^{r-1}\), take the choice \(t_j\) on the
\(j\)-th segment. Denote the concatenation by \(v_t\),
from the initial cutoff \(i\) to a cutoff \(l\).
All these words have one common support. At any fixed
position the parent bits through \(j\) depend only on
the input bits through \(j\). On a segment assigned
to a later bit the earlier bits are the same in its
two alternatives. At row \(j\) the change on toggling
the input bit \(j\) comes from exactly its own segment.

For every \(x\in G_i\) there is \(y\in G_l\) with
\[
                        R_{v_t}y=x\quad\text{for every }t.
                                                               \tag{3}
\]
Start with \(x\) and lift through each successive pair
using (2) for the **entire** group at its input cutoff.
One lift works for both choices, so induction gives (3).
There is no need to examine joint relations on three
or more copies. For \(r=1\) take the empty word here.

## 5. The root comparison

We must compare the selected words with the single
all-skip option, without losing (3). Reserve \(p_0^n\)
further positions for padding, ending at a designated
cutoff \(h\) after any further skips. Write
\(\pi:G_h\to G_i\) for the all-skip map. Choose a word
\(w\) beyond \(h\) such that for every escaping
\(\beta:G_h\to D\) at row zero, \(T_w\beta\) avoids
all skip images of the tests \(\alpha\pi\) with
\(\alpha:G_i\to D\).

Indeed apply the simultaneous separation lemma at
row zero to all the escaping tests at \(h\), taking
more alternatives than the total number of tests
at \(i\). At their common terminal cutoff \(k\),
each forbidden skipped image rules out at most one
alternative. Choose a remaining one. If there are
no escaping tests take \(w\) empty. Write
\(s:G_k\to G_h\) for the all-skip map on this last
segment.

Use between one and \(p_0^n\) padding positions, in
the selected option only, with constant zero tags.
Determine their number after \(w\) is chosen so that
the total number of selected parents in \(v_t\), the
padding and \(w\) is one modulo \(p_0^n\). Extend
\(v_t\) through the padding and intervening skips,
writing \(v'_t\) for this extension. Then for each
\(x\in G_i\) we still have \(y\in G_h\) with
\(R_{v'_t}y=x\) for all \(t\), since the padding is
common and its map is onto.

**Lemma 2.** For this \(x,y\) one has
\[
                         (\pi s) z=x,\qquad R_w z=y
                                                               \tag{4}
\]
for some \(z\in G_k\).

**Proof.** Consider an equality
\(\alpha\pi s=\beta R_w\) in (1). By the choice of
\(w\), the test \(\beta\) is invariant at row zero.
Thus \(\beta R_w=\beta s\), so \(\beta=\alpha\pi\).
If \(\alpha\) were escaping at \(i\), its image
\(\alpha\pi\) would be escaping at \(h\), a
contradiction. Thus \(\alpha\) is invariant at
row zero. Consequently
\[
              \beta(y)=\alpha\pi(y)=\alpha R_{v'_t}(y)
                                                =\alpha(x).
\]
Now use (1) on the two epimorphisms \(\pi s\) and
\(R_w\). This proves (4). \(\square\)

The selected words \(v'_t w\), together with the
all-skip option, form a legal low block at precision
\(n\). Equations (3) and (4) say their joint image
contains the entire diagonal over \(G_i\).

## 6. Successive blocks

In the application the groups are finite \(q\)-groups
with compatible onto phase maps to
\(\mathbb Z/q^{e_i}\), \(e_i\nearrow\infty\).
Start at a level with \(e_i\ge1\), choosing an element
with phase one there. Lift successively through the
full diagonal just established. The starting cutoff
of each block can include all earlier comparisons.
The compatible sequence of phases gives a unit
\(a\in\mathbf Z_q\). Raise every entry of the sequence
to the same \(q\)-adic power \(a^{-1}\), interpreting
the exponent modulo the order of the entry. This
preserves every comparison, since power maps commute
with homomorphisms, and makes the phase exactly one.
Undoing the initial inner changes of the maps gives
conjugacies in the original system as explained in
[the subgroup reduction](dual-minimization-dec14.md).

The terminal proof deliberately uses no restriction of
the input group by equalities from earlier slots.
Such a subgroup need not have full image under the
other alternative maps. Instead each binary comparison
has the **full** diagonal property on the groups already
prepared by the preceding normalization.
