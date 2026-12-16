# Canonizing an unbounded last coordinate in the paired-marker forcing

Research note, 14 December 2026

This is the unbounded case of canonization for a function on a
finite product of the marker classes from the
[paired-prime note](paired-prime-tower-dec14.md). The argument
does not require its values to be reals, or even to range over
a wellorderable set. All finite words, state spaces, and blocks
in the combinatorial proof are in the choice ground.

## 1. Injective transitions

Work below a condition on which a function \(f\) on the product
of the first \(j+1\) marker classes is given by a fixed formula,
allowing the entire sequence of marker classes and ordinals.
One may additionally fix representatives of rows \(<m\), for
\(m\le j\), and regard the function as acting only on the
remaining rows. In this case all comparisons are made over
the same representatives in the fixed rows.

Fuse decisions of equality of the outputs for the finitely
many assignments to the initial slots on a common generic
tail, as in Section 5 of the paired-prime note. Take all
remaining slot lengths at least \(j\). In the version with
parameters, assignments with different words through rows
\(<m\) belong to formally disjoint state spaces. For a fixed
lower word compare every pair of assignments with that word.
The usual finite restoration of the slots applies to these
comparisons. The parameter representatives are the same on
both sides of each comparison. The common tail may later be
extended on further slots without changing the decision.

At cutoff \(k\) let \(Z_k\) be the finite set of equivalence
classes of earlier assignments, with the lower-word convention
just described. A word \(w\) on slots \([k,l)\) gives an
injection
\[
                     T_w:Z_k\longrightarrow Z_l .
\]
Indeed appending the same word preserves both equality and
inequality. Transitions compose under concatenation. A block
of skips is allowed, and words may always be extended to a
larger common cutoff by skips.

For \(j>0\) the *lower word* of a word records the selected
positions and their tags through \(j-1\). The remaining
variation of interest is at \(j\). Tags past \(j\) can be
set to zero for this purpose, since the displayed rows do
not depend on them. For \(j=0\) the lower word is empty and
one varies the selected positions freely. In either case a
list of alternatives is required to have one common lower
word. At a cutoff call a state reachable if some assignment
produces it.

Assume the unbounded alternative:

> For every cutoff, reachable state \(z\), and integer \(L\),
> there is a later cutoff and a list of alternatives at which
> the set of images of \(z\) has size at least \(L\).

The corresponding finite alternative is that some stem
leading to a state \(z\) makes all subsequent variations of
the last coordinate at each common lower word bounded by one
fixed finite number of outputs. The statement here concerns
only variations on the available slots, with their common
tail. It does not impose any condition on the function away
from the resulting chart.

## 2. Simultaneous separation

**Lemma.** Under the unbounded alternative, for any finite
nonempty set \(E\) of reachable states at a cutoff \(k\) and
any integer \(L\), there is a list of \(L\) alternatives
\(w_1,\ldots,w_L\) to a common cutoff \(l\) for which the
sets \(T_{w_i}(E)\) are pairwise disjoint.

**Proof.** A sunflower of indexed sets has a common core,
and the remainders after removal of that core are pairwise
disjoint. Repetitions are allowed, in which case a repeated
set is its whole core. For all finite sizes \(b,L\) there is
a finite bound \(D(b,L)\) guaranteeing an \(L\)-sunflower
among \(D(b,L)\) indexed sets of size \(b\). To see this,
either there are \(L\) disjoint sets, or the union of a
maximal disjoint subfamily has size at most \(b(L-1)\) and
meets every set. Some point is then in many sets, and the
claim follows by induction after removing that point from
those sets. The case \(b=0\) is immediate.

Let \(b=|E|\). By the unbounded alternative at one point of
\(E\), there are arbitrarily large lists. The sunflower
bound supplies a least \(d\) such that arbitrarily large
sunflowers of the sets \(T_w(E)\) with one common lower
word and core size \(d\) exist. If \(d=0\) the result follows.
Suppose \(d>0\). Fix \(L_0\ge2\) so that no such sunflower
of length \(L_0\) has core size less than \(d\).

Choose alternatives \(w_i\) giving a sunflower
\(T_{w_i}(E)=D\cup P_i\) with \(|D|=d\) and more than
\(L_0(d+b+1)\) petals. All its elements are reachable at
the new cutoff \(l\). At a single \(z\in D\), the unbounded
alternative yields a common further lower word with at
least \(D(d,L_0)\) distinct images of \(z\) after increasing
the requested bound by the factor \(d\), if necessary. In
detail, each distinct image set of \(D\) contains at most
\(d\) possible images of \(z\). Thus one may take
\(dD(d,L_0)\) distinct images of \(z\) to obtain at least
\(D(d,L_0)\) distinct image sets of \(D\). Pass to
alternatives \(v_1,\ldots,v_{L_0}\) whose image sets of
\(D\) form a sunflower. They are distinct \(d\)-sets,
so their core has size less than \(d\).

For \(h=1,\ldots,L_0\), choose a previously unused \(i_h\)
so that \(T_{v_h}(P_{i_h})\) misses every \(T_{v_a}(D)\)
and the already chosen images of petals. For fixed \(h\),
the sets \(T_{v_h}(P_i)\) are pairwise disjoint by injectivity.
The total number of forbidden points is at most \(L_0(d+b)\),
and fewer than \(L_0\) indices were already used. The choice
is possible by the number of petals. The concatenations
\(w_{i_h}v_h\) have one common lower word and carry \(E\)
to a sunflower with the smaller core, a contradiction.
\(\square\)

## 3. A legal block with all displayed alternatives separated

**Proposition.** Under the unbounded alternative there is a
strengthening for which the displayed output determines its input
uniquely on the chart, with the fixed representatives as parameters
in the relative version.

**Proof.** Allow a starting offset at least \(j\), as in the
paired-prime note. At a new slot of precision \(n\ge j\),
reserve \(p_0^n\) sufficiently late old slots as possible
fillers. Use as \(E\) all states obtained from the choices
in the earlier new slots followed by arbitrary assignments
on the reserved slots, with the other intervening slots
skipped. This is a finite set at a common cutoff.

For \(j>0\), take sufficiently many alternatives given by
the lemma after this cutoff. Their common lower word has a
fixed number \(k\) of selected positions. Discard alternatives
whose image of \(E\) meets the image of \(E\) by skipping the
whole block. There are at most \(|E|\) such alternatives.
Among the rest take \(2^j\) whose cardinalities in row \(j\)
have a common residue modulo \(p_j^n\), using the pigeonhole
principle. Thus it suffices to start with
\(|E|+2^jp_j^n\) alternatives. Assign one to each possible
input tag prefix through \(j\). Its old tags past \(j\) are
constant zeros. Its tags before \(j\) are independent of the
input, so the required prefix condition holds. The case
\(j=0\) needs only one alternative whose image misses the
skipped image. Let \(k\) then be its number of selected
positions.

Use \(r\) reserved fillers, with
\(1\le r\le p_0^n\) and \(r+k\equiv1\pmod{p_0^n}\).
In the first filler copy all input bits through \(n\),
padding later bits by zero. In the other fillers use zero
tags. The selected parents of the new slot are precisely
these fillers and the selected positions of the chosen
common support. Skipping the slot skips all of them.
All other unused positions in the block are skipped.

Each selected parent contributes one modulo \(p_0^n\) in
the root row. In rows \(1\le l\le n\) the first filler
contributes the prescribed sibling difference, and the
other fillers contribute zero to it. The later separating
block contributes zero modulo \(p_l^n\) to sibling differences:
for \(l<j\) its lower tags are constant, at \(l=j>0\) this
is the common residue, and for \(l>j\) its old tags do not
depend on the \(l\)-th input bit. The block is therefore a
legal new slot. Different displayed prefixes of the selected
slot send all preceding states into disjoint sets, and the
skipped option is separated from all of them.

Repeat at each new slot. The ground-coded chart consists of
the tuples on the first \(j+1\) rows arising from arbitrary
selections on the resulting condition, with its fixed
baseline. It is compact, by continuity from the product of
the finite choice sets. A displayed option is recoverable
from its displayed rows at that slot: choosing versus
skipping is seen at the root, and the first different tag
bit produces a nonzero cardinality difference in its row.
Thus any tuple in the chart that is in the actual product
of the marker classes differs from the generic displayed
choices at only finitely many slots. It can be realized by
changing finitely many initial choices and keeping the
generic tail. Hidden higher tags can be ignored.

Two distinct tuples of this kind that agree in the fixed
rows have a last slot with different displayed choices.
The separation arranged there makes their output states
different. The common later choices preserve inequality by
injectivity. The fused comparison decisions therefore make
their \(f\)-values distinct. \(\square\)

In particular a value of \(f\) realized in this chart recovers
the tuple, using the chart code, the defining parameters of
\(f\), and the fixed lower representatives. When the chart
is constructibly coded, one may use the least constructible
chart with the indicated injectivity property meeting the
fiber of that value. This is a way of obtaining a real tuple
from the value in the unbounded case. The bounded case still
requires its own finite ambiguity analysis.
