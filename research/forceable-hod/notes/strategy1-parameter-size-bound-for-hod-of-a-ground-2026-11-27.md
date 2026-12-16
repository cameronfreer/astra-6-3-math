# A parameter-size bound for HOD of a ground
27 November 2026. Strategy 1. Direct proof.

Theorem. Suppose V=HOD_p, where p is a subset of an ordinal kappa. Suppose V=D[G], where D is a transitive ZFC ground and its forcing has a presentation P in D whose underlying set has V-cardinality at most delta. Let
    eta=max(aleph_0, |kappa|^V, delta).
Then V has a forcing presentation over HOD^D whose underlying set has V-cardinality at most
    F(eta)=2^(2^eta),
with cardinal arithmetic computed in V.

Here an upper bound on density means there is a dense presentation belonging to D with the stated V-cardinality. It does not mean an arbitrary externally chosen dense set.

Proof.

1. Present P on an ordinal theta, using an enumeration in D. Thus |theta|^V<=delta. A nice name tau for p is a subset of kappa times theta; it can be arranged always to name a subset of kappa, by retaining just integer/ordinal membership antichains, while agreeing with p in the actual generic extension.

2. Code the order on theta and tau by one ordinal subset b. No unproved cardinal-preserving pairing convention is needed: use the ordinal product theta times theta to code the order, and a disjoint block kappa times theta to code tau. The endpoint chi of these two ordinal blocks has V-cardinality at most eta. The block endpoints kappa and theta are allowed ordinal parameters. Thus b subseteq chi is an element of D and uniformly recovers P and tau from those ordinals.

3. D=HOD_b^D. For any A subseteq gamma in D, V=HOD_p gives a formula defining A from p and ordinal parameters. By the truth lemma, some q in G forces that formula to define check A. In D, the forcing relation then defines A from P, tau, the ordinal index of q, and the original ordinal parameters:
    xi in A iff q forces phi(xi,tau,alpha).
The code b suffices. Since every D-set has an ordinal code in D, this proves the stated global HOD equality. No ground-definability parameter or extra power-set data is required for this step.

4. Apply the direct Vopenka presentation inside D with the ordinal-definable domain S=P(chi)^D. The forcing Q consists of canonical ordinal codes for nonempty OD^D subsets of S. The actual b selects a HOD^D-generic filter K, and D=HOD^D[K]. Its size, measured in V, satisfies
    |Q|^V <= 2^(|S|^V) <= 2^(2^eta).
The first injection is the code-to-subset map computed in D; the second compares D-subsets of chi with V-subsets. Thus the bound does not assume that D and V compute cardinalities or power sets alike.

5. In HOD^D take a Q-name for the ordinal-domain order P. Below a condition in the actual K, this name has the fixed domain theta. The two-step iteration has a dense subset of conditions (q,check xi), q in Q and xi<theta, because each second-coordinate name can be decided by strengthening the first coordinate. Hence its V-cardinality is at most |Q|^V times |theta|^V, at most F(eta). Its generic extension is V. This proves the theorem.

Fresh-row corollary. Let lambda be regular in V and lambda>F(eta). If h subseteq lambda is an element of V and every proper bounded initial segment h intersect alpha belongs to L, then h belongs to HOD^D. In particular h is ordinal definable in D.

Indeed HOD^D contains L. For each alpha<lambda, a condition in the actual generic filter for the presentation in the theorem decides the initial segment of the name for h to its actual old value. There are fewer than lambda conditions. Regularity gives one condition deciding cofinally many initial segments. The union of its decided initial segments, defined in HOD^D using the forcing relation and the name, is h.

This is a pointwise bound from the actual HOD parameter and the actual ground presentation. It does not assume a uniform family of witnesses or a bound valid independently of the universe.

Application to the retained Section 3 model. There U=L[r], U satisfies GCH, kappa_0=aleph_omega, lambda=kappa_0^+, and h is L-fresh at lambda. For every ground D of U with a presentation of density delta<kappa_0, the theorem gives h in HOD^D: delta is bounded by some aleph_n, and its double power set is still below lambda. Therefore h cannot witness nonselfness of any such ground. The endpoint delta=kappa_0 is not covered, since the double power set is kappa_0^{++}>lambda.

This does not show that the small grounds are self-HOD. It identifies why their possible failure of self-HOD must involve other information. In the independently reviewed invariant-algebra setting, any nonself crossing ground containing W must have its global small HOD parameter outside W.

For an arbitrary set parameter p, first use Choice in V to code its transitive closure by an ordinal subset. The same theorem then applies with eta also bounding |TC({p})|^V. A rank bound by itself is useful only through the size of the relevant rank segment.

Source context: Hamkins--Yao, The contingent HOD dichotomy, Theorem 7 and Question 20, https://arxiv.org/html/2611.19573 . The theorem above combines the forcing-relation parameter argument with the quantitative Vopenka proof in the separate fixed-rank note. The original forceable-HOD/self-HOD-ground problem remains open.

