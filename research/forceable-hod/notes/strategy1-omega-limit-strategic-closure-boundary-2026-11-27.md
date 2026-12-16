# The omega-limit algebra: strategic closure and the Cohen boundary

Date: 27 November 2026. Strategy 1. The application assumes the separately audited omega-column construction and the decreasing-intersection theorem.

## 1. Setting and exact limit information

Let lambda_n be the increasing uncountable closure thresholds (discard the zeroth stage if it starts at omega), lambda=sup_n lambda_n, and let A be the intersection of the old complete subalgebras presenting D_n inside the completion presenting D_1. Thus D_infinity=L[H], where H is A-generic and D_infinity=intersection_n D_n.

For every n there is in L a <lambda_n-closed presentation P_n and a complete projection P_n -> A^+. Each positive element of A can be refined by a projected P_n-condition. Complete projection here includes the lifting property: if a<=pi(p) is positive, some p'<=p has pi(p')<=a.

The limit adds no lambda-sequences of ordinals. If f:lambda->Ord belongs to D_infinity, each f restricted to lambda_n is old, by working in D_k for k>n. The sequence of least L-codes of these initial segments belongs to D_1 and is old because D_1 adds no countable ordinal sequences. Thus f is old. Using D_1 avoids an unnecessary assumption that D_0 adds no real.

Under the chosen size separation and L's GCH, each column has size below lambda and the full countable product has size at most lambda^omega=lambda^+. Projection of a dense subset gives density(A)<=lambda^+. Any non-OD ordinal set in D_infinity, if there is one, can be witnessed by its generating filter coded as a subset of lambda^+; otherwise an OD generating filter would make D_infinity self-HOD. This does not itself prove that the filter is non-OD.

## 2. Block-lifting strategy of length lambda+1

Use the standard descending game in which player II moves first at limit stages and must supply a lower bound at stage lambda. Fix a cofinal sequence of limit cutoffs below lambda, with each block shorter than the closure of one available P_n. Fix also a countably closed presentation P_* projecting to A, for example a sufficiently early P_n.

At the start of a block retain p_* in P_* and an A-condition below pi_*(p_*). Choose a lift in the presentation allocated to that block, refining the current A-condition. During the block, after each opponent move a below the previous projected response, use the complete-projection lifting property to strengthen the current lift to a condition whose projection is below a. At a limit inside the block, take a lower bound in that presentation and project it. Its closure exceeds the whole block length.

At the block endpoint, take the block lower bound and project it to an A-condition a. Every response in the block has remained below pi_*(p_*), so a does too. Lift a to a stronger condition in P_*, and use its projection as an additional strengthening of the endpoint response. Start the next block below that response in its more closed presentation.

At stage lambda the auxiliary P_* conditions form a countable descending sequence. Its lower bound projects to an A-condition below all block endpoints, hence below every earlier move. This is a legal final response.

All least choices and the cutoffs can be fixed in L, so this describes one strategy. The argument only supplies the game with II first at limits. It does not supply the stronger game in which the opponent first chooses an arbitrary positive part of the old meet at every limit. Such a choice need not be compatible with a previously selected lifted lower bound.

## 3. The source-supported prolongation

Ishiu and Yoshinobu, *Directive trees and games on posets*, Proceedings AMS 130 (2002), 1477-1485, Theorem 3.3, prove that square_lambda is equivalent to every (lambda+1)-strategically closed poset being lambda^+-strategically closed. Their Definition 1.4 uses the II-first-at-limits game, exactly as above. The proof is in the actual primary paper at printed pp.1479-1483; the theorem is on p.1483.

DOI: https://doi.org/10.1090/S0002-9939-01-06235-9

Accessible primary-paper mirror: https://scispace.com/pdf/directive-trees-and-games-on-posets-2jui28wspu.pdf

The AMS direct PDF returned 403 during this audit. The primary paper itself was read through the mirror; this is not reliance on a secondary summary. Square_lambda holds in L, so A has a lambda^+-strategically closed presentation there.

## 4. What follows about Cohen forcing

Benhamou, Gitik and Hayut, *The variety of projections of a tree-Prikry forcing*, Lemma 17, printed p.7, state that a kappa-strategically closed forcing of size at most theta is a projection of Col(kappa,theta). At theta=kappa this gives a projection from Add(kappa,1) to its Boolean completion. The paper also states the converse for such a projection. This paragraph and lemma were read in the primary PDF.

https://homepages.math.uic.edu/~tomb/Variety_of_Projections.pdf

Apply this to a dense presentation of A of size at most lambda^+, with kappa=lambda^+. Thus A is isomorphic to a complete subalgebra of the completion of Add(lambda^+,1).

This is not a proof that A is Cohen forcing, weakly homogeneous, or nowhere rigid. A binary-tree equivalence proof needs predensity at limit levels: a strategic response gives one lower bound of a branch, which may omit other positive parts of its Boolean meet. A projection theorem does not solve this.

For comparison, Dobrinen's *More ubiquitous undetermined games and other results on uncountable length games in Boolean algebras*, Theorem 31 and Section 5, gives closed-dense-subset results from the stronger I-first-at-limits game and explicit cardinal arithmetic. Those hypotheses have not been proved here.

https://cs.du.edu/~ndobrine/Dobrinen_Lecce07.pdf

## 5. A countertest that is excluded by the stronger information

An old normal kappa-Suslin tree T cannot be kappa-strategically closed in the II-first-at-limits convention: playing ever higher nodes against the strategy constructs a cofinal branch of T in the ground model. Complete projections preserve strategic closure. Therefore T times Add(kappa,1) cannot be kappa-strategically closed either, because it projects onto T.

Consequently a Suslin-times-Cohen example can test distributivity and density alone, but cannot refute the stronger package just obtained for A. A genuine obstruction must preserve that strategic-closure package or use the specific column algebra.

## 6. Current unresolved target

Determine whether this specific A is weakly homogeneous, has a nontrivial automorphism on every positive cone, or at least has a non-OD generating subset of lambda^+ in L[H]. None is presently implied by the checked argument. The original all-ground question remains open, and L is still a self-HOD ground of every model in the prototype.
