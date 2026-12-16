# The finite-flip invariant algebra of the stated KL construction

27 November 2026. This note records a positive replacement for the withdrawn ordinary-square-ccc argument. It does not solve the original forceable-HOD/ground question.

## 1. Source and scope

Source: Kanovei and Lyubetsky, Mathematics 2022, 10(3), 491, https://www.mdpi.com/2227-7390/10/3/491, Section 5. The source data used for the main theorem are its stage closure under finite flips and basic portions, refinement clause 2, finite one-factor covering clause 3, and finite off-diagonal rectangular covering clause 4. The model M_alpha is the least L-level satisfying the stated ZFC-minus theory, containing the earlier stage sequence, and counting alpha and all earlier stages. Lemma 1(ii) gives the finite-flip equivalence of basic portions of one Silver tree.

The main self-HOD-ground theorem below does NOT use the disputed ordinary-square-ccc assertion, Borel canonization, HOD(L[a])=L, an old selective ultrafilter, or ordinal minimality.

Work throughout in L when constructing the forcing and its Boolean algebras. Let P be the forcing specified by these clauses, B=RO(P), and Gamma the group of finite bit flips. Write [p] for the Boolean value of a condition when needed; otherwise identify conditions with their nonzero Boolean values. Let C be the complete subalgebra of B fixed pointwise by Gamma.

## 2. Projection and basic portions

For b in B put pi(b)=join{gamma(b):gamma in Gamma}. This is the least C-element above b. If c belongs to C then pi(b meet c)=pi(b) meet c. In particular, 0<c<=pi(b) implies b meet c is nonzero.

For every basic portion U|s of a Silver condition U,
pi(U|s)=pi(U).
Indeed, finitely many finite flips of U|s cover U, by the source's Silver-tree symmetry. The reverse inequality follows from U|s<=U. The same identity holds for finite flips of basic portions.

The family {pi(p):p in P} is dense in C: for nonzero c in C choose nonzero p<=c; then 0<pi(p)<=c.

## 3. Stage predensity without square ccc

For fixed alpha, P_alpha is predense in the full P. More precisely, conditions below some P_alpha member are dense from stage alpha+1 onward.

At alpha+1, clause 2 refines each earlier condition into U_alpha, and every P_alpha member already has the required property. Inductively suppose this density holds in P_<beta, where beta>alpha. The set
D_beta={r in P_<beta: there is t in P_alpha with r<=t}
belongs to M_beta: its parameters are recovered from the earlier stage sequence. It is dense there. Clause 3 gives a finite D_beta cover of each U in U_beta. Any nonempty basic portion of U has a further basic portion contained in one cover member. This follows from the Baire theorem for a finite closed cover of its perfect compact body. The resulting portion is below a P_alpha member. For a finite flip of a portion of U, translate the entire cover; P_alpha is closed under those flips. Limit stages follow by union.

Consequently {pi(U):U in U_alpha} is predense in C. Every C-generic ultrafilter over L contains at least one of these projections.

## 4. Exact reflection into M_alpha

Choose a sufficiently large regular L-cardinal Theta and a countable N elementary in L_Theta, containing P, its entire stage sequence, B, C, pi, and any finitely or countably many specified parameters. Put alpha=N intersect omega_1. Condensation identifies the transitive collapse of N with L_eta.

Every tree of P intersect N is fixed by this collapse, and
P intersect N=P_<alpha.
For one inclusion, the least entry stage of a tree in N is in N. For the other, each earlier stage is a countable set in N, hence is a subset of N. Finite tuples of trees are likewise fixed. The stage sequence collapses to its restriction below alpha.

The collapse sends omega_1 to alpha, so L_eta regards alpha as uncountable. M_alpha counts alpha. Therefore eta<height(M_alpha): otherwise the countability witness in M_alpha would already belong to L_eta. Thus every collapsed dense family in L_eta belongs to M_alpha.

If E in N is a dense subset of P or P squared, its collapse is exactly E intersect N, with the appropriate arity, and is dense in the corresponding local order. No claim that arbitrary Boolean elements of C are fixed by the collapse is needed. If membership in E asserts existence of a C-witness, elementarity chooses such a witness in N before collapse.

## 5. Stage projections decide a specified invariant element

Fix c in C and include it in N. The set
E_c={p in P:p<=c or p<=not c}
is dense and belongs to N. Its local trace belongs to M_alpha by Section 4. Clause 3 covers each U in U_alpha by finitely many members of that trace. One has a nonempty relative basic portion U|s inside one cover member p. Hence pi(U)=pi(U|s)<=pi(p), and pi(U)<=c or pi(U)<=not c. Thus EVERY stage-alpha projection decides c.

This step uses the finite-flip invariance of c. It would fail for a general element of B.

## 6. Distinct C-generics are jointly generic

Let H,J be distinct C-generic ultrafilters over L in any common outer universe. Given a dense D subset of C-positive squared in L, choose c in H with not c in J. Use Section 4 with c and D.

Set
E={(p,q) in P squared: some (u,v) in D has p<=u and q<=v}.
This is dense. To see this, refine (pi(p),pi(q)) into (u,v) in D and then choose conditions below the nonzero Boolean values p meet u and q meet v.

Pick U,V in U_alpha with pi(U) in H and pi(V) in J, using stage predensity. By Section 5, pi(U)<=c and pi(V)<=not c. Thus U and V are distinct, so clause 4 applies to E intersect N and provides a finite rectangular body cover
[U] x [V] subset union_{i<k} [p_i] x [q_i],
where (p_i,q_i) belongs to E intersect N. Choose witnesses (u_i,v_i) in D intersect N with p_i<=u_i and q_i<=v_i.

We claim that some i satisfies pi(p_i) in H and pi(q_i) in J. Otherwise choose h in H below pi(U) and j in J below pi(V), taking finitely many complements so that for every i either h meet pi(p_i)=0 or j meet pi(q_i)=0. Choose actual P conditions p<=U meet h and q<=V meet j; both meets are nonzero by Section 2.

The displayed finite closed cover also covers [p] x [q]. By Baire, one rectangle has nonempty relative interior. Thus basic portions of p and q lie below p_i and q_i respectively. This contradicts the corresponding Boolean disjointness for that i. Mere nonempty branch intersection would not have been sufficient here; the finite-cover argument supplies actual legal portions.

Therefore (u_i,v_i) lies in D intersect (H x J). Since D was arbitrary, H x J is C squared generic over L.

## 7. Atomlessness and the self-HOD ground

C is atomless. Given nonzero c in C, choose p<=c and two incompatible basic portions p0,p1. At a later stage alpha, clause 2 supplies U,V in U_alpha below p0,p1. For each k, the local dense set of pairs whose stems disagree somewhere above k belongs to M_alpha. Clause 4 implies that no branch of U is E0-equivalent to a branch of V. Hence pi(U) meet pi(V)=0: every finite shift of U is incompatible with every finite shift of V. Both projections are nonzero and below c.

Let G be B-generic over L and H=G intersect C. Put W=L[H]. There is exactly one C-generic ultrafilter over L in W, namely H. If a distinct J were in W, Section 6 would make J generic over L[H]=W for the old poset C-positive. This is impossible for an atomless poset: the complement of J in C-positive is a dense set in W that J misses.

C, and the set of all its L-dense subsets, are ordinal definable in W because they belong to L. Consequently the unique such generic H is ordinal definable in W. Coding C by a constructible ordinal enumeration makes this an OD set of ordinals. Every element of L[H] is then OD there. Thus
W satisfies V=HOD.

Since C is a complete subalgebra of B, the intermediate-model factorization gives L[G] as a set-forcing extension of W. Therefore W is a self-HOD set ground of L[G], and by composition it is also a set ground of every further set-forcing extension of L[G].

W is a proper extension of L: an atomless C has no L-generic ultrafilter belonging to L. This theorem requires only the source inputs in Section 1. The older fact that L itself is already a self-HOD ground is not being overlooked; the new conclusion identifies an additional, nontrivial such ground.

## 8. Stronger generic-pair statement for P

The same argument gives a stronger assertion. If a,b are P-generic over L and their projected C-generics differ, then (a,b) is P squared generic over L.

For a specified dense D subset of P squared in L, include D and all its transforms under the countable group Gamma squared in N. Choose the separating stage as before. The individual P-generics meet P_alpha, so their reals lie in finite shifts of basic portions of U,V in U_alpha. Distinct projections imply U differs from V. Clause 4 for the correspondingly shifted dense trace gives a finite D-cover of the two actual branch bodies.

For completeness, membership of a P-generic real x in an old condition body [p] is equivalent to p belonging to its generic filter. The dense set of conditions either below p or with body disjoint from [p] proves this: if a condition is not below p, a node outside p gives a legal disjoint basic portion. Thus the finite body cover puts the two individual filters into some rectangle of D. All dense D are met.

## 9. Application to the retained-cardinal model

This paragraph uses the separately reviewed Friedman input, not the withdrawn KL square-ccc theorem. Suppose M=L[a], V=M[h], U=V[r], and:
- V and M have the same reals;
- for every real b in U outside M, the actual coding decoder gives U=M[b];
- every set-forcing presentation of U over M has density at least lambda;
- the old P has size strictly below lambda in M.

Then every old-P generic b in U has the same C-projection H as a. If the projections differed, Section 8 would make b old-P generic over M. If b belongs to M, this contradicts atomlessness. If b does not belong to M, U=M[b] would have a presentation of density at most the M-size of old P, contradicting the lower bound.

Hence H is definable in U as the common projection of all its old-P generics. This avoids the old selective-ultrafilter and tower assertions. The self-HOD ground W already follows from Section 7, independently of this extra recognition conclusion.

## 10. General criterion and the unresolved global question

A useful abstract sufficient condition is:
- K is a transitive ground model of ZFC;
- C is an atomless complete Boolean algebra in K;
- every two distinct K-generic C-ultrafilters in a common outer universe are jointly generic;
- K is a subclass of HOD of K[H].

Then K[H] is self-HOD. The first three conditions give uniqueness of H inside K[H]. The set of all K-dense subsets of C belongs to K and is OD in K[H] by the last condition. Uniqueness makes H OD. Each K-name is OD there as well, so its evaluation by H is OD.

One sufficient replacement for the last condition is that K is self-HOD and ordinal definable in K[H]. For K=L this is automatic. For an arbitrary lower core, being recognizable only in a larger final coding extension does not give this downward definability or relative-selfness statement.

This result does not solve the original all-ground implication. If a self-HOD K is already known to be a set ground of the model under study, the original conclusion is already true. The difficult globalization must either extract such a ground without assuming it, or show that the projected extension makes an initially nonself core's sets ordinal definable. The fixed-algebra argument by itself supplies neither descent from final OD definitions nor exclusion of arbitrary crossing grounds.
