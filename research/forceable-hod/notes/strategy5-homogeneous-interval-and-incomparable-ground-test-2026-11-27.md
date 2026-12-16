# Homogeneous intervals and an incomparable self-HOD ground

Date: 2026-11-27. The countertest is conditional on an atomless forcing over L with a self-HOD generic extension; strategy 1's KL invariant-factor theorem supplies such an instance under its separately reviewed source verification.

## 1. An interval theorem using only weak homogeneity

Let M be a forcing ground. Suppose B in M is a complete atomless Boolean algebra, weakly homogeneous as a forcing, and every atomless complete unital subalgebra of B is isomorphic to B in M. If G is M-generic and

    M properly contained in N contained in M[G],

where N is an intermediate ZFC model, then HOD of N is contained in M. In particular N is not self-HOD. If M is nonself-HOD, no model in the whole interval from M to M[G] is self-HOD.

Proof. By the intermediate-model theorem write N=M[K], where K=G intersect A for a complete unital subalgebra A of B. Let a be the complement, in A, of the join of its atoms. An A-generic filter meets the maximal antichain consisting of those atoms together with a if a is nonzero. If it chooses an atom, its extension is M. Therefore the assumed proper extension has a in K.

Inside B form the unital complete subalgebra

    A' = {x join y : x in A, x<=a, y in B, y<=not a}.

The first factor A restricted to a is atomless; the second factor is atomless whenever nonzero because B is atomless. Thus A' is atomless and A' is isomorphic to B. The filter K restricted to a induces an A'-generic filter K' supported on a. Its extension is exactly M[K]=M[K']. Apply weak homogeneity to the WHOLE A', which is isomorphic to B. No homogeneity assertion about the principal algebra A' restricted to a is needed.

Weak homogeneity makes each statement with ordinal parameters decided by the largest condition. Thus every ordinal-definable set of ordinals of M[K'] belongs to M, using the forcing relation in M. Coding hereditarily ordinal-definable sets by well-founded relations on ordinals and taking the collapse in M gives HOD of M[K'] contained in M. Since N properly extends M, N cannot be its own HOD.

The proof requires weak forcing homogeneity, not the stronger assertion that every nonzero principal algebra is isomorphic to the whole. Earlier discussion passed unnecessarily through homogeneity of a principal algebra; this proof supersedes that step.

This applies in particular to the single classical chain-homogeneous selector algebra. Its complete-subalgebra isomorphism property and homogeneity are verified in Section 7.6 and Proposition 8.1 of [Scharfenberger-Fabian, Chain Homogeneous Souslin Algebras](https://arxiv.org/pdf/1005.4948). It does not automatically apply to a product, a selector-compressor iteration, or the proposed higher analogue.

## 2. Weak homogeneity also excludes unique generics

Let C be a complete atomless weakly homogeneous Boolean algebra in M. Every M-generic H has another M-generic C-filter in M[H].

Choose 0<c<1 in H. The supremum of the old automorphism orbit of not c is 1: otherwise weak homogeneity would move not c compatibly with the nonzero complement of that supremum. Hence the old conditions lying below some automorphic image of not c form a dense set. Genericity gives an old automorphism sigma such that sigma(not c) belongs to H. Then sigma^{-1}[H] contains not c, whereas H contains c. This is the required distinct generic, and it belongs to M[H].

More generally, if a group of old automorphisms acts weakly homogeneously on B and preserves a complete atomless C subset B setwise, its restrictions act weakly homogeneously on C. The preceding conclusion applies to C. For example, preservation holds for C=B^Gamma if Gamma is normal in that group. The preservation assumption cannot be omitted: weakly homogeneous forcing can contain nonhomogeneous complete factors.

## 3. Incomparable grounds defeat an all-ground inference

Assume C in L is a complete atomless Boolean algebra and an L-generic H yields W=L[H] with W=HOD of W. Choose an infinite cardinal kappa of L at least the L-cardinality of C. Over L take a product-generic pair (H,h) for

    C times Coll(omega,kappa).

Put M=L[h] and V=L[H,h]. Product genericity gives both V=M[H] and V=W[h]. Therefore W is a self-HOD set ground of V.

In M, the literal old positive C order is countable, atomless and separative. Its OLD Boolean completeness is not asserted to survive. Its NEW Boolean completion, formed in M, is the Cohen algebra B.

Every atomless complete subalgebra A of the Cohen algebra has a countable dense set. Project a countable dense subset of B to A by the least-upper-bound projection. The projection image is dense in A. A complete atomless Boolean algebra with a countable dense set is the Cohen algebra: close a countable dense family under Boolean operations and countably many chosen splits to obtain a countable atomless dense Boolean algebra, then take its completion. Thus B satisfies the hypotheses of Section 1.

The collapse is weakly homogeneous and ordinal-definable over L, so HOD of M is L. In particular M is nonself-HOD. Every nontrivial intermediate N between M and V is a Cohen extension of M, by the same intermediate-algebra argument. The canonical Cohen forcing is ordinal-definable and weakly homogeneous in M. Its forcing relation therefore shows HOD of N contained in HOD of M=L; conversely L is always contained in HOD of N. Consequently

    HOD of N = L

for every such intermediate, and also for M itself.

Nevertheless W is a self-HOD ground of V. It is incomparable with M. H is generic for the atomless old C order over M and hence is not in M. Likewise h is generic for the atomless old collapse order over W and is not in W. In fact product genericity gives M intersect W=L.

The example has exactly the desired interval confinement and still has a self-HOD ground outside that interval. It is not a counterexample to the original implication; both L and W are self-HOD grounds. It is a countertest to upgrading interval control to control of all grounds.

## 4. A separate total-density preservation test

Suppose C has the stronger property that in every common outer model any two distinct M-generic C-filters are mutually generic over M. Fix H and put W=M[H]. Let the literal old C order, as computed in W, have density greater than delta below EVERY positive condition. If a forcing R in W has a dense set of size at most delta, then forcing with R cannot add a second M-generic C-filter.

Indeed, such a new filter would be generic for the old C order over W by the stronger mutual-genericity property. A name for it below a condition in R induces a complete Boolean homomorphism from the W-completion of old C into the completion of that cone of R. Removing its kernel gives an embedding of a positive cone. A complete subalgebra of an algebra of density at most delta itself has density at most delta, by projecting a dense family. This contradicts the assumed cone-density lower bound.

Both qualifications matter. The density lower bound is measured in W, using its completion of the literal old order. The small forcing must be the TOTAL forcing from W to the final model. A small final quotient, or a small code for the final generic object, does not establish this hypothesis. No claim is made here that the actual compressor satisfies it.

The test concerns preservation of ambient uniqueness. It is unnecessary for preservation of an already self-HOD ground: further SET forcing preserves that ground by composition even when it adds more old generic filters. Class extensions require a separate analysis.
