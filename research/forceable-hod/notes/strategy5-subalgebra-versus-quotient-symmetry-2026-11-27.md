# Subalgebra symmetry is not relative quotient symmetry

Date: 2026-11-27. This note gives an exact distinction and a concrete example for one intermediate subalgebra. It does not settle whether the property for ALL complete atomless subalgebras imposes an additional quotient restriction.

## 1. The two automorphism groups

For a complete subalgebra A of B, automorphisms of A witness internal nonrigidity of the A-generic extension. Automorphisms of the forcing quotient B/H_A instead correspond to relative symmetries: automorphisms of B fixing A pointwise, possibly specified by A-names and mixed over A-conditions.

In particular, the existence of many automorphisms of A says nothing directly about automorphisms fixing A pointwise in B. These are different requirements.

A sufficient relative condition is this: every positive b in B supports a nonidentity automorphism of B which fixes A pointwise. Such automorphisms induce quotient automorphisms. To see that enough remain nontrivial in each quotient cone, work below b and any positive A-condition compatible with b. Apply the hypothesis below their intersection and take a nonzero moved piece. The A-projections of these moved pieces are dense below the projection of b. Hence an A-generic meeting that projection sees one of these automorphisms nontrivially inside the quotient cone.

This relative condition implies quotient nonrigidity. It is not supplied by absolute nonrigidity of A or B, nor by the separate automorphism argument for a canonical A-generic filter.

## 2. A concrete rigid quotient between two Cohen-like forcings

Work over L, so CH holds. Let P be Jech's forcing adding a generic normal Suslin tree T by countable tree approximations. The standard dense presentation uses normal trees of countable successor height, ordered by end extension. P is countably closed and has size omega_1.

The iteration P*T has a dense set consisting of pairs (t,u), where t is a countable successor-height tree and u belongs to its top level. This dense set is countably closed: along a descending countable sequence, the distinguished nodes specify a branch through the union tree; add its endpoint at the new top level and add countably many further endpoints to cover all old nodes. The resulting pair extends the sequence. Its size is omega_1 under CH.

Both these nontrivial countably closed size-omega_1 forcings are equivalent to Add(omega_1,1). Thus the Boolean algebra B=RO(P*T) and its intermediate complete subalgebra A=RO(P) are each homogeneous and nowhere rigid.

Nevertheless, in the P-extension the quotient forcing is T, which has the unique branch property. Its Boolean completion is rigid: a nonidentity Boolean automorphism would, for a generic through a moved Boolean value, produce a distinct generic filter in the same extension. Each such generic filter determines a cofinal T-branch, contradicting uniqueness.

The required source facts are explicitly proved in Fuchs--Hamkins, *Degrees of Rigidity for Souslin Trees*, Theorem 2.1, PDF pp. 5--6: countable closure of P, the distinguished-node dense set for P*T and its countable closure, and the unique branch property of the generic T.

https://arxiv.org/pdf/math/0602482

For the usual identification of Jech forcing with countable-condition Cohen forcing, see also Kanamori, *Historical Remarks on Suslin's Problem*, p. 4 and footnote 8.

https://math.bu.edu/people/aki/18.pdf

## 3. The global-parameter interpretation

Let V=L[T,b], where b is the T-generic branch. The P-generic is recovered from T, so the first intermediate model is L[T]. The unique branch property defines b from T in V. Hence

    V = HOD(T).

The tree T can be coded by a subset of omega_1 using the constructible enumeration of its possible nodes. Since P and P*T are each forcing-equivalent to countable-condition Cohen forcing over L, both L[T] and V have HOD equal to L. They are nonself-HOD.

Thus V=HOD(p) can have a nontrivial rigid quotient over L[p], here with p coding T, despite the absolute homogeneity and local nonrigidity of both the full Boolean algebra and the intermediate algebra. The old parameter p is precisely what makes the quotient generic definable; p itself is not OD in V.

This example does not verify that EVERY complete atomless subalgebra of B is nowhere rigid. It therefore separates the individual-algebra conditions, not the full hereditary-subalgebra hypothesis from hereditary quotient nonrigidity. That stronger implication remains open in this analysis.

## 4. Consequence for the current construction test

To prevent a nontrivial quotient above K[p] when V=HOD(p), one needs nonrigidity in that actual quotient, or a verified condition supplying relative automorphisms fixing the p-subalgebra. Replacing this by automorphisms of the p-subalgebra itself is invalid.

Conversely, to show an intermediate model K[H_A] is nonself, absolute local nonrigidity of A is sufficient and no quotient claim is needed. The two uses of symmetry must be kept separate in an all-ground construction.
