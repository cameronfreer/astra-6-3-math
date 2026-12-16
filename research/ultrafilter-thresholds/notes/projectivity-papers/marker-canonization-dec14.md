# Canonizing arbitrary quotients of a finite tuple of paired markers

Research note, 14 December 2026

Use the forcing of [the paired prime tower](paired-prime-tower-dec14.md).
The fixed parameters of a definition will be denoted by \(B\).
They include the marker sequence \(\mathcal C\), and may include
constructible parameters. The proof only requires that the changes
of finitely many initial slot choices preserve their interpretations,
and that the usual common-tail comparisons can be fused. Write
\(D_d=\prod_{j<d}C_j\), with \(D_0\) the one-element set consisting
of the empty tuple.

**Theorem.** Suppose \(a\) is the value of a \(B\)-definable
function on \(D_d\). There are \(l\le d\), \(u\in D_l\) and a
finite set \(T\) containing \(a\) such that

* \(u\) is uniformly recoverable from \(a\) and \(B\), with
  constructible chart parameters,
* \(T\) is definable from \(B,u\) and those chart parameters.

In particular the entire type class of \(a\) over the base tests
is finite. If \(l=0\), the finite set may be taken definable over
the base alone. If \(l=d\), one can take \(T=\{a\}\).

This theorem is about arbitrary values, including infinite sets
and objects of higher rank. There is no assumption that the
original function has finite range.

## 1. The right-cancellative table

It suffices to work with \(a=f(X_0,\ldots,X_{d-1})\), since
the actual tuple and any given element of \(D_d\) differ by a
finite list of finite changes. Apply those fixed changes to the
definition if needed.

Here and below the refinements are dense below any condition
forcing that the displayed definition is a function. For \(d>0\)
first omit enough slots so that the tags through \(d-1\) are
available on all the remaining slots. At each cutoff, fuse all
decisions of equality of \(f\) on pairs of initial assignments
with the same subsequent generic choices. This is the fusion
of Section 5 of the paired prime tower. It uses finitely many
decisions at each cutoff, irrespective of the cardinality of
the range. We obtain states of finite words given by the
decided equality relation, with
\[
       [v]=[v']\quad\Longleftrightarrow\quad [vw]=[v'w]
                                                               \tag{1}
\]
for every common later word \(w\). In particular different
states stay different under a common later assignment.

Only the indicated initial \(d\) marker coordinates matter.
Choices differing only on higher tags give the same state.
For \(d>1\) call the tag at \(d-1\) the top tag. A lower
word records the support of selected slots and all tags
below the top tag. Its lifts vary the top tags independently.
For \(d=1\) there is no lower choice and a top word can
use or skip each designated slot.

For a prefix \(v\) and later lower word \(w\), let
\[
            Z_v(w)=\{[v\widehat w]:\widehat w
                                   \text{ a lift of }w\}.
\]
At \(d=1\) use a finite interval of slots for \(w\), with all
its subwords allowed as lifts. Define
\[
       N=\min_{v,k}\ \sup_{w\text{ beyond }k}|Z_v(w)|,
                                                               \tag{2}
\]
where \(k\) is beyond \(v\), and the supremum is taken in
\(\{1,2,\ldots,\infty\}\). Further fixed initial choices
and the omission of finitely many more slots are allowed
in this minimum.

## 2. The finite case

Suppose \(N<\infty\). Freeze a minimizing prefix, skipping
the rest up to its cutoff, and call this prefix \(v_*\).
For every extension \(v\) of it and every later cutoff
the supremum in (2) is exactly \(N\). The upper bound follows
by appending the intervening lower assignment to the word
being tested at \(v_*\), with its already chosen top tags
among the allowed lifts. The lower bound is minimality.

Choose a finite lower word \(w_*\) after \(v_*\) and \(N\)
of its lifts \(w_i\), \(i<N\), giving distinct states.
Freeze \(w_0\) and keep all subsequent slots. Denote the
new chart by \(Q\), and by \(Q_i\) the otherwise identical
chart with \(w_i\) in place of \(w_0\). The lower projections
of the \(Q_i\)'s coincide. For \(u\) in that lower projection
and in \(D_{d-1}\), set
\[
            F(u)=\{f(u,h): h\in C_{d-1},\
                              (u,h)\in\bigcup_{i<N}Q_i\}.
                                                               \tag{3}
\]
This is a definition from the base and the ground charts.
Put \(F(u)=\varnothing\) at other inputs if necessary.

For any given finite continuation of its lower prefix,
the \(N\) choices \(w_i\), followed by identical top tags
on that continuation, have distinct states by (1). They
exhaust all states obtainable by varying the top tags,
by the uniform upper bound. Thus (3) has size exactly \(N\).
To pass from finite words to actual inputs use a cutoff
after the finitely many projected differences from the
generic choices. Disjoint slot supports and the nonzero
tag changes in the first differing coordinate imply that
the lower and top choices through the displayed rows are
determined at each slot. Every input in (3) is obtained
by finitely many changes of these choices. Consequently
every finite comparison of its labels can be made on
a common continuing tail, as in (1).

**Claim.** For any two inputs \(u,u'\) on this lower chart,
\(F(u)\) and \(F(u')\) are disjoint or equal.

**Proof.** If they meet, choose a cutoff as above witnessing
two equal states \([v]=[v']\), one for each side. List all
\(N\) states on each side at this cutoff. Take a later lower
word \(w\) with \(|Z_v(w)|=N\), possible by (2). For each lift
\(\widehat w\), (1) gives
\([v\widehat w]=[v'\widehat w]\). Hence at the extended
cutoff the two sets of possible states contain \(N\) common
members and are equal. Appending any one fixed lift to the
two original lists gives exactly those two extended lists,
because each list already has \(N\) distinct entries and (1)
preserves distinctness. Right cancellation then gives equality
of the original lists. This proves the claim. \(\square\)

In particular the value \(a=f(X_0,\ldots,X_{d-1})\)
determines the **unique** nonempty set \(F(u)\) containing
it, using only the base and the charts. There is no need
to name \(u\) in this recovery.

## 3. The unbounded case

Suppose \(N=\infty\). For \(d=1\) the result follows from
the partial injection argument in Section 3 of
[the single-prime calculation](prime-matet-dec14.md),
or by the finite simultaneous separation argument below
with just the two options skip and use.

For \(d>1\) use the simultaneous separation lemma of
[the sunflower calculation](sunflower-canonization-dec14.md).
For any finite set \(E\) of earlier states, arbitrarily far
out one can obtain arbitrarily many lifts of one common lower
word whose images of \(E\) are pairwise disjoint. Its
hypothesis is exactly the assertion that every individual
reachable state has unboundedly many images under variation
of the top tags, arbitrarily far out. This holds by (2).

Consequently each next slot can be chosen so that the sets
of output states for **different displayed choices** of that
slot are disjoint, allowing all earlier prefixes on each side.
Here the common lower word of the disjointifying block can
be the same on every selected alternative. Reserve finitely
many earlier filler positions for the required lower tag
changes and the zeroth coordinate count. Include their
possible assignments along with all earlier prefixes in
\(E\). Retain sufficiently many disjoint lifts with the same
top count residue, discarding those whose images meet the
states of the skipped alternative. Assign different such
lifts to the different tag prefixes through \(d-1\).
The first filler carries the required top change as well.
The remaining tag levels are handled by that same filler.
The sunflower calculation gives the slot details, including
the zeroth count congruence. At \(d=1\) one can instead
use a later nonempty word whose images miss the states of
the skipped option, requiring the correct zeroth count
by reserving the corresponding finitely many fillers.

After fusion, the last slot where two displayed inputs differ
separates their states. Later common choices preserve this
by (1). On this chart the function is therefore injective
on the displayed marker product.

## 4. Iteration and scope

Induct on \(d\). At \(d=0\) the function has just one value.
In the unbounded case use the unique inverse in the ground
chart, and take \(l=d\) and \(T=\{a\}\).
In the finite case apply the induction hypothesis to the
value \(F(X_0,\ldots,X_{d-2})\) in (3). That value is itself
recoverable from \(a\), by the claim. The resulting tuple
\(u\) is therefore recoverable from \(a\). A finite set
containing the parent value and definable from \(B,u\) is
given by induction. Restrict it to actual nonempty values
of (3) and take their union. This is a finite set \(T\)
containing \(a\) and definable from the same parameters.
All refinements in this finite induction may be performed
below an arbitrary starting condition. Identities obtained
for the earlier charts continue to hold below refinements.

For the type assertion, every other label of the same type
must pass the tests saying the recovery succeeds, with
the same individual bits of the recovered tuple. It must
also belong to the finite set obtained from that tuple.
These tests use only the base and the ground chart codes.
This proves the theorem.

The [relative permutation theorem](relative-permutations-dec14.md)
now bounds the derived length of the induced groups by two
for any recovered initial tuple, in the paired marker model.
For \(l=0\) or \(l=1\) the earlier finite-group arguments
give the stronger conclusion that the groups are cyclic.
