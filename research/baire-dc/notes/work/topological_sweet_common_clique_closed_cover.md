# Topological sweetness extracts one old closed clique cover

18 October 2026. Author-complete; submitted for independent review.

Topological sweetness suffices for the compact common-clique
extraction previously proved under caliber omega_1. The argument
uses a convergent sequence of finite groups of witnesses. It does
not require an uncountable family with a common lower bound.

## Statement and primary input

Work in M satisfying ZFC. Let S be a complete Boolean algebra
with a topologically sweet dense presentation P. We use the
convention that stronger conditions are smaller. Let

    (F_(alpha,beta):alpha<beta<omega_1)

be an M-old matrix of closed subsets of Cantor space. For x define
the graph G_x on omega_1 by

    alpha~beta iff x belongs to F_(alpha,beta).

Assume Cohen forcing over M forces G_x to have no uncountable
clique at its canonical generic real. All closed sets are given by
codes, with their full interpretation in every later extension.

Let dot K be an S-name for a compact subset of Cantor space. Define
d_K to be the Boolean assertion

    there exists an uncountable T subset omega_1 such that
    K subset F_(alpha,beta) for all distinct alpha,beta in T.  (1)

**Closed-cover extraction.** Below d_K, conditions q forcing

    K subset Z for some M-old closed nowhere-dense set Z    (2)

are dense.

**Countable-catalog form.** For an M-countable family of compact
names (K_theta), there is one M-old countable sequence (Z_i) of
closed nowhere-dense sets such that S forces, for every theta,

    d_(K_theta) implies K_theta subset Z_i for some i.      (3)

The only topological inputs are
[Roslanowski–Shelah, *How much sweetness is there in the universe?*,
Definition 0.2(ii) and Lemma 0.3(2), printed p.72](https://shelah.logic.at/files/95398/856.pdf):

* If r_n converges to p, topological sweetness supplies a condition
  stronger than p and infinitely many r_n.
* For p in an open neighborhood W and any fixed finite m, a
  neighborhood V of p can be chosen so every m conditions in V
  have a common strengthening in W.

The presentation has a countable topological basis. In particular
it is ccc, as also follows from the local linked-neighborhood case
of that lemma. No original E_n-sweetness model or caliber assumption
is used.

## An indexed condensation observation

If (p_alpha:alpha in A) is an uncountable indexed family in a
space with countable basis, some member p_* has the property

    {alpha in A:p_alpha belongs to V} is uncountable
    for every neighborhood V of p_*.                     (4)

Indeed, for each basis member whose indexed membership set is
countable, mark all those indices. Only countably many indices
are marked. An unmarked alpha supplies p_*=p_alpha. Repetitions
of conditions are allowed; if a condition occurs uncountably
often it automatically satisfies (4).

## Proof of the extraction

Fix any positive Boolean p<=d_K. Choose a nonzero condition in
the dense presentation below p and, after this refinement, an
S-name dot T witnessing (1). We continue to call this condition p.
Uncountably many old indices alpha can be forced into T below p;
otherwise p would force T into one fixed countable set. Choose
membership witnesses p_alpha in P below p for uncountably many
such distinct indices.

Apply (4) to this indexed family. The resulting p_* is itself
one of the witnesses and therefore is stronger than p. Choose
a decreasing countable neighborhood base (W_n:n>=1) at p_*.
Finite intersections of basis neighborhoods can be refined by
basis neighborhoods, so this choice needs no metrizability or
separation assumption.

Enumerate all nonempty Cantor cylinders as (U_i:i<omega). For
each n>=1, apply the finite-neighborhood property with 2n
conditions and W_n. Choose a neighborhood V_n of p_* such that
any 2n conditions in V_n have a common strengthening in W_n.
The indexed set

    A_n={alpha:p_alpha belongs to V_n}

is uncountable by (4).

For each i<n choose distinct alpha_(n,i),beta_(n,i) in A_n with

    U_i is not a subset of
    F_(alpha_(n,i),beta_(n,i)).                            (5)

Such a pair must exist. If every pair from A_n contained U_i,
then the Cohen condition U_i would force the old uncountable
A_n to be a clique. Cohen preserves its uncountability, contrary
to the matrix hypothesis. Closedness in (5) gives a nonempty
Cantor cylinder

    V_(n,i) subset U_i minus
                  F_(alpha_(n,i),beta_(n,i)).             (6)

There are 2n selected membership witnesses, counting repetitions.
Let r_n in W_n be their common strengthening. It is below p and
forces

    K subset F_(alpha_(n,i),beta_(n,i)) for every i<n,       (7)

because both selected indices belong to T. These finite choices
are all made in M.

Since r_n belongs to W_n, the sequence r_n converges to p_*.
Topological sweetness, applied with target strengthening p_*
itself, gives q in P stronger than p_* such that

    A={n>=1:q is stronger than r_n}

is infinite. In particular q<=p. Both q and the infinite index
set A belong to M. Now define in M

    Z=intersection{F_(alpha_(n,i),beta_(n,i)):
                    n in A and i<n}.                    (8)

This countable intersection has an M-old closed code, and (7)
implies q forces K subset Z. For each i choose one n in A with
n>i. Then (6) supplies a nonempty subcylinder of U_i disjoint
from Z. Hence Z has empty interior and is nowhere dense.

The holes V_(n,i) may vary with n. This causes no problem: Z is
chosen after q, from the old infinite set A, and one selected
hole for each U_i suffices. A sequence handling only one cylinder
at a time would not suffice, since sweetness might select an
infinite subsequence omitting some cylinders. Including the first
n cylinders in r_n is the step that resolves this issue.

We have found q<=p satisfying (2). Since p was arbitrary below
d_K, the required density follows. QED.

## Proof of the uniform catalog

For each theta, use the extraction to choose in M a maximal
antichain below d_(K_theta) consisting of conditions q with a
chosen old closed nowhere-dense cover Z_(theta,q) as in (2).
The antichain is countable because S is ccc and has join
d_(K_theta). When that assertion holds, the actual S-generic
meets its antichain and obtains the corresponding cover.

Collect these covers for the countably many theta and enumerate
them in M as (Z_i). Add empty sets if the collection is finite
or empty. This proves (3). All codes in this catalog belong to
M, and all containments refer to full interpretations. The
catalog need not have been chosen before the names K_theta or
the edge matrix were specified.

## Exact use in the mixed-reader proof

The compact envelopes K_theta of
`initial_cohen_borel_reader_knaster_transfer.md`, SHA-256
`CBA8FF92500AF9D20B629F7B5C6D4D4CF4C4CE0111B1F9A3D37936C50F9868DC`,
are a countable family of compact names over the reader-code base.
If that base has a topologically sweet dense presentation, the
catalog above replaces the source's initial-Cohen catalog.

Knaster reflection of their compact-containment graphs through
the preterminal remainder, and the nondecreasing-Hechler
stem-length domination argument, are separate inputs supplied
by that source. The present proof has no hypothesis that the
reader code belongs to a Cohen extension and no bound on its
Borel complexity.

The retained countable full-Hechler presentation audit
`audit_countable_hechler_sweetness.md`, SHA-256
`3726C97C3E429373B8A77C080B677BF1DE1E270E114F6DE20AEABD1B3ECCD990`,
supplies the topologically sweet presentations for countable
full-Hechler stages. Applying the extraction to those stages
does not assume they have caliber omega_1.

This note proves the extraction and catalog lemmas. The complete
arbitrary-name capture and resulting whole-quotient theorem are
to be stated and reviewed in their own source. It makes no
claim that all relative-base homogeneity requirements for the
full consistency repair have been settled.
