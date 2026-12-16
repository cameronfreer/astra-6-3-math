# Unique generics and the selector's complete subalgebras

Date: 2026-11-27. Status: new structural comparison. This is not a construction of a higher selector or a solution of the self-HOD-ground problem.

Throughout, M is the forcing ground and C is a complete atomless Boolean algebra in M. Completeness, automorphisms, embeddings, and subalgebras mentioned without qualification are computed in M. In an outer model, the forcing order remains the literal old positive algebra; it need not remain complete there.

## 1. The two genericity properties

Write MG for the following absolute property: in every common outer model, any two distinct M-generic C-ultrafilters are jointly generic for the product of the two old C forcing orders over M.

Write UG for the weaker property that, for every M-generic H, H is the only M-generic C-ultrafilter in M[H]. MG implies UG. Indeed, a second filter J in M[H] would, by product genericity, be generic for the old C order over M[H]. This is impossible. In M[H], the old positive conditions outside J form a dense set: split any old condition in two using old atomlessness and choose a piece outside J.

This argument concerns uniqueness inside M[H]. It does not assert uniqueness in all later extensions.

## 2. MG forces simplicity

Suppose A is a proper atomless complete subalgebra of C, and let pi_A(c) be the least A-element above c. Choose c in C outside A. Then

    a = pi_A(c) meet pi_A(not c) > 0.

Otherwise pi_A(c) and pi_A(not c) are complements, which forces c=pi_A(c), contrary to the choice of c.

Take an M-generic A-ultrafilter K containing a. Both c and its complement are positive in the quotient C/K. In a common further extension, choose quotient generics through the two respective conditions. Their lifts H and J are distinct M-generic C-ultrafilters, and both restrict to K on A. This works whether the chosen quotient cones are atomic or atomless.

The pair (H,J) is not product-generic over M. The set of pairs (u,v) of positive C-conditions for which there are disjoint a_0,a_1 in A with u<=a_0 and v<=a_1 is dense in the product. To see this, start with u,v; atomlessness of A gives disjoint nonzero a_0<=pi_A(u), a_1<=pi_A(v). Then u meet a_0 and v meet a_1 are nonzero. A pair of generics with the same A-trace misses this dense set.

Thus MG precludes every proper atomless complete subalgebra. In the usual terminology, C is simple. This proof is stronger than merely proving rigidity, and avoids any inference from nontriviality of a quotient to its atomlessness.

## 3. Self-embeddings and homogeneous factors

Already UG precludes every nonidentity complete unital self-embedding e:C->C. If e(b) differs from b, force H through the nonzero symmetric difference. The filter J=e^{-1}[H] is M-generic because e is complete, belongs to M[H], and differs from H at b. This contradicts UG. In particular, UG implies rigidity and excludes a proper complete copy of C inside C.

There is a pointwise failure of UG for every homogeneous atomless C. Given any M-generic H, choose 0<c<1 with c in H. Homogeneity gives an old Boolean isomorphism theta:C restricted to c -> C restricted to not c. Swap those two cones by theta and its inverse. The resulting old automorphism sigma sends H to a different M-generic sigma[H] in M[H]. Every such generic extension therefore contains at least two M-generic C-filters.

Now suppose an atomless B has the property that every atomless complete subalgebra is isomorphic to B. If a proper atomless complete C subset B had MG, transport MG through an isomorphism B->C. The resulting MG algebra B has a proper atomless subalgebra, contradicting Section 2. Equivalently, transporting the inclusion back gives a forbidden proper complete self-copy. If B is also homogeneous, each atomless complete subalgebra C is homogeneous, and the preceding cone-swap argument excludes uniqueness in every M[H], including when C=B.

For the classical selector this is an actual source property. Scharfenberger-Fabian constructs the isomorphism between B and any complete atomless subalgebra in Section 7.6, and proves homogeneity in Proposition 8.1 of [Chain Homogeneous Souslin Algebras](https://arxiv.org/pdf/1005.4948), printed pages 24-25. Those source passages were freshly read on 27 November. The proposed higher selector has analogous complete-subalgebra requirements only as an uncompleted target. No higher construction is inferred from the classical theorem.

## 4. When uniqueness produces a self-HOD intermediate

Let H be M-generic and suppose it is the unique M-generic C-filter in W=M[H]. Assume in addition that every member of M is in HOD of W.

In M, form the set D of all dense subsets of the old C order belonging to M. The Boolean algebra C, its operations, and D belong to M, so they are ordinal-definable in W under the additional hypothesis. H is the unique proper C-ultrafilter meeting every member of D. Consequently H is ordinal-definable in W. Its elements lie in M and are hereditarily ordinal-definable there as viewed from W, so H itself belongs to HOD of W.

Every x in W is the evaluation tau^H of an M-name tau. Both tau and H belong to HOD of W, and name evaluation is definable. Thus W=HOD of W. This argument does not require a separate ordinal definition of the class M once the stated memberwise containment is available.

Over M=L the containment is automatic. For a nonself-HOD base it is a real extra requirement. A decoder showing M subset HOD in the FULL selector extension does not prove that M subset HOD in the smaller invariant-factor extension M[H]. The actual branch-pattern decoder must be evaluated in that smaller extension before this criterion can be used there.

Strategy 1's KL invariant-factor result supplies MG over L, and therefore supplies such a self-HOD intermediate if its published-clause verification holds. This note uses that result only as a comparison; it does not reprove the KL verification.

## 5. What subsequent coding preserves

If C is a complete subalgebra of an old forcing B and H=G intersect C, the intermediate-model theorem makes M[H] a set-forcing ground of M[G]. Every further set-forcing extension of M[G] still has M[H] as a set-forcing ground, by composition. If M[H] is internally self-HOD, its intrinsic first-order truth remains so. No later definition of H is required for this persistence.

Ambient uniqueness has a different status. Over W=M[H], forcing with the old positive C order adds a second M-generic filter J. It is distinct from H because the old conditions outside H are dense in W. Thus uniqueness in W has no blanket upward preservation theorem. A sufficient preservation condition for a particular further forcing is that it add no subsets of a fixed old dense set D subset C: every C-filter is determined by its trace on D. Such a no-new-subsets condition must be checked for the actual coding; distributivity at an unrelated cardinal does not suffice.

In the other direction, if J was already a second M-generic in W, later forcing cannot erase it. Membership in the old dense sets and distinctness remain unchanged. The same applies to the explicit old product-dense witness showing a pair is not mutually generic. Hence the failure of uniqueness proved by cone swaps in Section 3 survives all further extensions of that instance.

## 6. Consequences and limits for strategy 5

The intended homogeneous, self-similar selector architecture blocks the particular unique-generic factor mechanism studied here. This gives a reason to distinguish it from the KL invariant factor and from simple rigid higher factors. It does not establish the existence of the intended higher selector. The arbitrary-record admission and cofinal commitment problems remain.

It also does not remove a self-HOD ground that arose before the selector. The current set-forcing towers retain L as a ground; a KL self-HOD intermediate, once present, is another persistent set ground. Excluding MG for new selector factors neither handles all old grounds nor rules out other routes to a self-HOD ground.

The next concrete interface test is therefore twofold. For any proposed fixed factor, decide whether its algebra has a complete self-copy or a cone-swapping automorphism, which immediately tests UG. If it instead has the unique-generic property, check the old-core decoder inside that FACTOR extension itself, not only after the final compressor. Neither test can be replaced by distinct-label product genericity in an external local packet.
