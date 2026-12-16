# Small Knaster-tail cores in canonical tree amalgams

18 October 2026. Author-complete; submitted for independent review.

This note proves a preservation statement for the weaker small-base
requirement in canonical amalgams. It does not prove the stronger
requirement that every relative Cohen extension of a selected base has
a Knaster remainder.

## Two distinct base requirements

Fix an infinite cardinal kappa. All algebras, embeddings, and canonical
amalgams are in a ZFC ground model. A complete ccc algebra B has property
KCap_kappa if every X subset B of size at most kappa is contained in a
complete subalgebra A such that

    A is generated as a complete algebra by at most kappa elements,
    A forces B/A is Knaster.                            (1)

Complete generation, not forcing density or algebra cardinality, is
the size restriction. In particular A can have continuum many elements.

The stronger requested selection would require, for the same A,

    every E with A lessdot E lessdot B and
    A forcing E/A Cohen satisfies E forcing B/E Knaster. (2)

Property (1) alone does not assert (2). A sufficient additional
condition is that A forces every countable set in B/A to be captured
in a complete core with a topologically sweet presentation and a
Knaster remainder. Indeed, in the A-extension capture generators of
a given Cohen algebra in such a core, use the topologically sweet
Cohen-quotient theorem there, and compose its Knaster quotient with
the old remainder. This is the exact core property needed here; no
identification with the older class L, defined using original Shelah
sweetness, is required. The criterion is sufficient, not asserted
necessary.

## The canonical tree preservation theorem

**Theorem 1.** Let T be a graph tree of any set size. Its vertices carry
complete ccc algebras B_v. Each edge e has a specified complete algebra
E_e with specified complete embeddings into both adjacent vertices.
Assume:

1. Every B_v has KCap_kappa.
2. Every E_e is at most kappa generated as a complete algebra.
3. Each endpoint forces its adjacent vertex quotient B_v/E_e Knaster.

Then the canonical finite-support tree amalgam D has KCap_kappa.
The complete embeddings and amalgam in this statement are the retained
canonical constructions, not arbitrary diagrams having correct squares.

**Proof.** First establish ccc of D independently of any core choices.
Root T and attach vertices parent before child. At an attachment, the
new forcing is the fixed quotient B_v/E_e computed in the edge
extension. It remains Knaster in the larger ccc old-side extension.
Finite-support iteration therefore gives ccc, and gives a Knaster
quotient over any specified whole rooted connected subtree.

Now fix X subset D with |X|<=kappa. Represent each x in X by a countable
antichain of finite normal forms. Retain every vertex appearing in
these forms, add one fixed root, and add the finite paths joining the
retained vertices to that root. The resulting connected subtree U
has at most kappa vertices and edges. Retain the vertex components of
all the chosen normal forms.

At each v in U put into a requirement set the retained components
belonging to B_v, together with a generating set for the whole E_e
for every incident edge e of U. There are at most kappa requirements.
Choose a core A_v lessdot B_v satisfying (1) and containing them.
Since A_v is complete, it contains each whole incident E_e, not just
the chosen generators. Thus those E_e are complete subalgebras of A_v.

Let A be the canonical finite-support tree amalgam of the A_v along
the same whole E_e for e in U. For each such edge,

    E_e forces A_v/E_e Knaster,

by complete-subalgebra descent from B_v/E_e. Consequently the core
tree is ccc by the same parent-first argument. It is at most kappa
generated: the union of generating sets for its at most kappa vertex
algebras generates every finite normal form and therefore the complete
algebra A.

We now prove the required complete embedding and quotient by an exact
reconstruction. Starting with this core tree, replace its vertex A_v
by B_v, one vertex at a time. A single such replacement is exactly

    (current tree) *_{A_v} B_v.                         (3)

Every edge incident with that vertex inside U is already a whole
subalgebra of A_v. Thus unchanged-base associativity identifies (3)
with the tree having that vertex expanded and all other vertices left
as they were. It respects every specified vertex and edge map. This
is the canonical fixed-base identity; it does not follow merely by
projecting selected generators or by asserting correctness of a square.

The extension in (3) has the fixed quotient B_v/A_v, which remains
Knaster after the ccc current-tree/A_v extension. At limits take the
canonical finite-support completion. Every finite normal form in
the expanded vertex algebras appears at some earlier expansion stage,
so the result after all expansions is the full original subtree
algebra D_U. This proves

    A lessdot D_U, and A forces D_U/A Knaster.

Finally attach all vertices outside U, parent before child after
rooting each remaining branch at U. Original good edge quotients
make this another finite-support iteration of forced Knaster posets,
giving D_U lessdot D and D_U forcing D/D_U Knaster. Two-step
composition proves A forcing D/A Knaster. The original antichain
representations of X lie in A, and complete embedding preserves their
joins, so X is contained in A. This proves the theorem.

The theorem applies to one simultaneous coset-tree homogeneity step
when all scheduled edges are at most kappa generated. For the
small-endpoint version of the homogeneous completion with lambda=omega2,
one can use kappa=omega1 and every scheduled edge has that generator
bound. It does not automatically
apply to the additional designated-prefix variant, whose entire edge
algebras may require more than kappa generators.

At a canonical ccc limit of cofinality greater than kappa, with
Knaster tails and KCap_kappa at all earlier stages, KCap_kappa also
holds: all at most kappa many countable antichain representations are
bounded in one stage, whose core works by quotient composition.
This observation does not assert closure at smaller-cofinality limits.

## What a full Hechler successor still requires

The familiar natural choice of the next base can fail even when the
old selected base satisfies both (1) and (2). Assume CH and put

    I=RO(P_omega1), A=RO(P_delta), delta<omega1,
    B=RO(P_omega1*H_full),
    A^+=RO(P_delta*H_old),

where H_old is the full terminal Hechler forcing over V[G_A], embedded
in the actual full successor with the same terminal real.

Before the successor, A forces every countable family in I/A to be
captured by a countable topologically sweet initial tail, with a
Knaster remaining full-Hechler quotient. This uses the exact audited
countable-iteration topological-sweetness input, and suffices directly
for (1) and (2) by the preceding core criterion. After the successor
the retained terminal-gap theorem gives

    A^+ forces B/A^+ is nowhere Knaster.                (4)

Thus adjoining the shared terminal Hechler real to an old fully good
base is not a preservation rule for good bases. This is an obstruction
inside an actual pure full-Hechler iteration. It does not refute
existential KCap_omega1 for this B: B itself is omega1 generated and
is a trivial witness to that weaker property. Nor does it exclude
other, less direct choices of a new base.

The dependency issue in Theorem 1 is therefore precise. Small whole
edges permit small cores in an amalgam. A full Hechler step uses all
bound names from the entire preceding model. Capturing coefficients
of the particular target names produces a complete old/full Hechler
subalgebra, but does not make its ambient quotient Knaster. Formula
(4) shows that this is a real missing conclusion, not a bookkeeping
omission.

## Consequence for the repair task

Small Knaster-tail capture is preserved by the specified small-edge
tree operations. Neither taking whole new vertices of size c nor
replacing only their chosen generators is necessary: one can use
cores containing the whole retained edge algebras and prove the
canonical expansion identity (3).

The full-Hechler transition remains a separate problem. The direct
terminal-envelope selection fails in (4). Even obtaining a cofinal
family satisfying (1) after that step would not establish (2):
the needed stronger property is control of newly created relative
Cohen quotients over the selected bases. No unrestricted mixed Cohen
quotient theorem or counterexample is claimed here.

## Retained source dependencies

The canonical unchanged-base factorization, fixed-Knaster ccc
preservation, and tree finite-support embeddings used in Theorem 1
are retained inputs from:

* the earlier note on amalgamation (not included),
  Sections 2, 4, and 6-7,
  [source identifier omitted].
* `equivariant_repair.md`, SHA-256
  `759F02275945393C0C747634F1D0000A8F7A2E613BB2D8BE5F1AEE7241BFDC43`.

The actual terminal-gap and capture inputs used in (4) are:

* `audit_countable_hechler_sweetness.md`, for the exact topological
  sweetness input in the preceding illustration, SHA-256
  `3726C97C3E429373B8A77C080B677BF1DE1E270E114F6DE20AEABD1B3ECCD990`.
* the earlier note on mixed cores (not included),
  [source identifier omitted].
* the earlier note on sweetness and countable generation (not included),

  [source identifier omitted].
* `../outputs/no_hechler_absorption_2026-10-17.md`, for the stated
  CH terminal-envelope quotient calculation, SHA-256
  `FBC7F2FED6A9ECB7D67AE683DB14E6A0583FE9484609BFB3DC1CAB7E69ADD75A`.

These are source-level deductions relative to the pinned inputs,
with no publication-novelty or formal-verification claim.
