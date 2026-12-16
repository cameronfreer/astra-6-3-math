# Simultaneous perfect tree coding in a row of independent copies

Research note, 14 December 2026

The purpose of this calculation is to synchronize the *countable*
limit of a fusion in a product. A tree in one coordinate must
belong to its own coding level even when the successive choices of
subtrees depended on the other coordinates. The payload in
[the ladder lemma](ladder-payload-dec14.md) suffices. The argument
does not require one of the generic collapses to code the full
indexed family of other collapses.

## 1. Conditions

First work in a ground \(M\) satisfying ZFC and
\(\nu=\omega_1^L=\omega_1\). The elementary submodel proof
below also works under ZF with DC for the stated forcings,
using countable elementary submodels in a sufficiently large
rank and meeting dense sets of witnesses in place of choosing
maximal antichains.

Take a wellordered index set \(I\) and countable supports.
At each \(i\) let \(C_i\) be countably closed, with a factor
\(\operatorname{Fn}_{<\nu}(\nu,2)\) supplying a raw column.
Write \(C=\prod_i C_i\). Upon forcing with \(C_i\) there
is a subset \(A_i\) of \(\nu\) containing the raw column as
a separate uniformly tagged component. The other data in
\(A_i\) may be arbitrarily complicated. Require \(\nu\) to
be preserved.

For clarity we state the exact one-coordinate facts used.
They are the perfect tree coding interface of
[the coding note](perfect-coding-dec14.md), in the spirit of
[Fischer, Friedman and Khomskii, Section 3](https://www.logic.univie.ac.at/~vfischer/cichon_wellorder_s.pdf).
They are hypotheses of the product lemma, not conclusions
deduced here from the published version, whose ground
hypotheses differ.

* The forcing \(J(A)\) consists of perfect binary trees in
  \(L[A]\), ordered by inclusion. At countable ordinals
  \(\gamma\) the levels \(B_\gamma(A)\) are transitive,
  increasing, closed under the finite tree operations, and
  satisfy enough of \(\mathrm{ZF}^-\) for recursion and
  wellfounded collapse. At a countable limit \(\delta\)
  under consideration, \(B_\delta(A)\) contains \(\delta\),
  a fixed constructible ladder on it, and \(A\cap\delta\).
* A perfect tree in \(B_\gamma(A)\) whose branches code
  \(A\) below \(\gamma\) is a condition. A condition of
  rank \(\gamma\) belongs to this level and has this
  coding property. Branch coding is absolute for the
  interpretations used, and a generic branch recovers
  \(A\).
* Restriction to a node is allowed. Every condition can
  be refined to arbitrarily high prescribed countable
  ranks above its rank, preserving any specified finite
  number of its first splits, with all branches coding
  through the indicated precision.

These conditions give the usual finite amalgamation rule.
When some of the cones on a protected splitting front have
been refined, take a common rank above the finitely many
new ranks. Raise each cone, including the untouched ones,
to this rank before taking their union. The union belongs
to the common level and all its branches have the required
coding. Thus no branch in an untouched cone is required
to code a new digit merely because another cone was
refined.

Write
\[
                 P=C*\prod_{i\in I}J(A_i).
\]
Here and below the perfect tree order at \(i\) is the
one calculated from \(A_i\) itself. This forcing has a
dense presentation as a countable-support product of
the individual \(C_i*J(A_i)\). In fact \(C\) adds no
countable sequences of ground objects. A support and a
countable list of trees may therefore be decided in the
ground on a dense set. When a condition of \(C\) forces
such a ground tree to be legal at \(i\), its projection
at \(i\) already forces this, by independence and
absoluteness of the one-coordinate test. Conversely the
coordinate decisions give the required condition in the
two-step presentation. All these density claims use at
most countable dependent choice. This product presentation
is important for the disjoint-support calculation.

## 2. Synchronization

**Lemma 1.** Let \(N\) be a countable elementary submodel
of a sufficiently large structure containing the forcing,
the starting condition and any parameters for a fusion.
Let \(\delta=N\cap\nu\). There is a master condition for
the first step such that the following assertion holds in
the intermediate extension. The collapsed structure of
\(N\) with its induced first-step generic, including a
particular enumeration of it, is available in
\(B_\delta(A_i)\) for every \(i\in I\cap N\).

**Proof.** Use a countable language containing the relevant
name evaluations and the predicates for the forcing
relations needed in the argument. Fix a real \(r\) coding
the entire collapsed ground structure with its enumeration,
the distinguished parameters and any further prescribed
countable data. Choose the first constructible ladder on
\(\delta\). The height in the ladder lemma is an upper
bound for the ordinal domains of all the raw column bits.
It is countable by the support convention. That lemma
gives a descending sequence in \(C\cap N\), meeting all
the dense sets there, by a fixed procedure from the
enumeration, the ladder and \(r\). Its lower bound forces
each active raw column along the ladder to agree eventually
with \(r\). The pairing for the tagged column is closed
below \(\delta\) by elementarity.

Each \(B_\delta(A_i)\) in the assertion therefore contains
\(r\), as a finite variant of a real in it. It reconstructs
the collapsed structure and the very same descending
sequence on the collapse. The generated filter is the
restriction to \(N\) of every generic containing the
master condition. Indeed for each condition in \(N\)
the sequence meets the dense set of conditions below
or incompatible with it. Evaluation of the collapsed
names reconstructs the indicated intermediate structure.
No common definable choice of the finite errors is needed.
\(\square\)

The use of an isomorphic collapsed copy causes no problem
at indices higher than \(\delta\). Relabel them by their
positions in the collapsed structure. The ground trees and
finite fronts themselves are real-coded and are fixed by
the collapse. At a coordinate one only needs the tree
computed for the corresponding collapsed index.

**Lemma 2.** Given a first-step master as in Lemma 1, a
fusion over the countable intermediate structure has a
lower bound in the actual product if the following
conditions are imposed.

1. The successive conditions lie in that intermediate
   structure and are constructed by a fixed recursion
   in its enumerated copy, with parameters as in Lemma 1.
2. The protected sets of coordinates increase to all
   active indices and the numbers of protected splits
   there tend to infinity.
3. At each active coordinate the required coding ranks
   of the successive trees are cofinal in \(\delta\).

**Proof.** The genericity in Lemma 1 preserves the trace on
the ordinals of the intermediate model, so its \(\nu\)-trace
is still \(\delta\). All its countable supports are subsets
of \(N\cap I\). Take the intersection trees, using the top
off those indices. By 2 they are perfect. By 1 and Lemma 1
the real code of the intersection at each active coordinate
belongs to its own \(B_\delta(A_i)\). By 3 every branch
codes through all smaller precisions. The first two
one-coordinate hypotheses show that the intersections
are legal conditions. There are only countably many, so
the tuple of the intersection trees is a product
condition. \(\square\)

For example, in the actual intermediate extension one can
run the following procedure. Exhaust the countable list
of dense open sets in the intermediate structure and the
countable list of coordinates. At stage \(n\) protect a
finite rectangular front. Below each assignment on this
front meet the next dense set, then amalgamate the result
using the finite rule of Section 1. On nonprotected
coordinates simply take the strengthened trees for all
assignments. This strengthens the previously treated
assignments as well. Raise ranks at the first \(n\)
coordinates above the \(n\)-th ladder bound preserving
the protected splits, and increase protection. Each
finite refinement is chosen as the first adequate one
in the supplied enumeration. The existence assertions
are elementary, and the finite tests and forcing decisions
may be made using the predicates of that structure.
In particular the recursion required in Lemma 2 is a
recursion over the *coded countable structure*, not a
recursion relative to truth in the full intermediate
extension.

The limit forces the generic to meet every such dense
set within the intermediate structure. At any one
stage the finitely many assignments are predense below
the limit, and each lies below the chosen member of the
dense set. This proves properness of \(P\) and countable
cover over the ground. It also allows finitely many
additional elementary decision tasks at each stage.
Notice that this is a proof using master models chosen
before forcing with \(C\). It does not assert properness
of an arbitrary product of perfect tree codes over an
unrelated intermediate model.

## 3. No perfect set of old reals

**Proposition 3.** Suppose \(I\ne\varnothing\). Every
perfect binary tree in the final extension has a path
which is not in \(M\).

**Proof.** Include the name of the perfect tree and a
fixed distinguished index in \(N\). Use the simultaneous
fusion of Section 2. At each protected front maintain
a string for each assignment, forced by the restricted
condition to belong to the named tree. Extend these
strings along the refinement of fronts, so at the next
stage the strings are pairwise incompatible. To do so
first decide more incompatible extensions of each former
string than there are current assignments, using the
perfectness forced there. Amalgamate each decision as
above and then select pairwise incompatible strings by
taking the candidate strings all at one common length,
or by first using disjoint subcones for each earlier
assignment and making the finite choices within that
cone. In the latter method, for the assignments above
one common earlier cone first choose a common length
at which all of them force enough candidates, then decide
the candidates and use distinct strings.

The finite reading tables form a real in the intermediate
extension and hence in \(M\), as \(C\) is countably closed.
Following the generic choices gives a path through the
named tree. That path recovers every protected choice,
in particular the generic branch at the distinguished
coordinate. This branch is new over the intermediate
model by the ordinary node-restriction argument, since
each condition is perfect. The path cannot belong to
\(M\). \(\square\)

## 4. Scope

The same reasoning applies to a first step with end-extension
columns whose descending sequences in the selected elementary
models have lower bounds, provided finite additions to the
raw factor are unrestricted, the needed countable sequence
distributivity holds, and the specified traces on \(\nu\)
are preserved. In that case the proof produces masters only
on the indicated models. Preservation of any particular
stationary set requires a separate verification that those
models can be chosen on it. The proof supplies neither
the uniform presentation of the successive rows nor the
preservation of the marker argument over their parameters.
