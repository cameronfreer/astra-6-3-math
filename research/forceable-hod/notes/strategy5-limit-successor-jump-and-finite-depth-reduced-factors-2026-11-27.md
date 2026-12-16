# Successor jump and finite-depth reduced factors at the diagonal limit

27 November 2026. Strategy 5 working draft. This note uses the diagonal finite-column construction and its countably distributive intersection lemma from the two companion notes of this date. It does not compute the intrinsic HOD of the entire limit and does not solve the all-ground problem.

## 1. Notation and the sharp jump

Let D_k=L[G^k] be the diagonal product models, with HOD(D_k)=D_(k+1) and rho(D_k)=lambda_k. Write

    lambda=sup_k lambda_k,
    D_infinity=intersection_k D_k=L[G cap A_infinity].

Here rho measures the least ORDINAL carrying a non-OD subset, not the least rank of an arbitrary non-OD set. All cardinals in the calculation below are initially L cardinals. The lambda_k are uncountable regulars, grow beyond the sizes of the earlier full column completions, and can be chosen to make lambda a strong limit of countable cofinality.

Claim. D_infinity has no new lambda-sequences of ordinals over L.

Proof. Let f:lambda->Ord belong to D_infinity. For each n choose k>n. The forcing for D_k has a dense <lambda_k-closed presentation, so f restricted to lambda_n belongs to L. The countable sequence of these restrictions exists in D_0. Encode its members by their least indices in a fixed L well-order of the relevant old set of bounded ordinal-valued functions. D_0/L is countably distributive, so the countable sequence of ordinal indices is in L. Decode and take the union in L to recover f. This proves the claim.

In particular A_infinity is lambda-distributive, and D_infinity preserves (lambda+)^L. A collapse of that ordinal to cardinality at most lambda would give a new lambda-sequence of ordinals. No ordinal between lambda and (lambda+)^L can become a new cardinal, since its old bijection with lambda remains available. Thus the successor used here is genuinely the successor inside D_infinity.

This argument does not, by itself, assert that the full outer D_0 preserves (lambda+)^L. The sharp-jump calculation only needs preservation in the limit model and its submodels discussed below.

Every column completion has size below lambda. Hence the full product has size at most lambda^omega, which is lambda+ in L by GCH. Complete projection to A_infinity gives a dense subset of A_infinity of size at most lambda+. Its generic can therefore be encoded by a set p subset lambda+, with

    D_infinity=L[p]=HOD(p).

If D_infinity is not self-HOD, p cannot be OD there; otherwise every L[p] set would be OD. On the other hand every subset of an ordinal at most lambda in D_infinity belongs to L and is OD. Consequently

    either D_infinity is self-HOD,
    or rho(D_infinity)=(lambda+)^L.

The jump is to the SUCCESSOR of the supremum, not merely to the supremum. This is stronger than the earlier no-new-subsets-below-lambda observation.

## 2. Identify the bottom reduced factor precisely

Let C_n be the bottom dummy Cohen algebra of column n. Its reduced product

    R_1=(product_n C_n^+)/Fin

has a coherent generic J_1 in every D_k and hence in D_infinity. Using the dense Cohen presentations, this is the forcing product_n Add(lambda_n,1)/Fin.

There is a lambda+-scale in product_n lambda_n in L. Indeed GCH bounds the cardinality of the product by lambda+. Every family of at most lambda functions is eventually bounded: write the family as an increasing union F_n with |F_n|<lambda_n, and at coordinate n take a strict upper bound of all values contributed by F_n. Regularity of lambda_n makes this possible. Recursively dominate the previous functions and the next member of an enumeration of the full product. This gives an eventually increasing cofinal sequence of length lambda+.

Golshani--Mohammadpour, *Cardinal collapsing and product forcing*, Theorem 1.3, therefore applies:

    product_n Add(lambda_n,1)/Fin is forcing equivalent to Add(lambda+,1).

Primary source, freshly read in full: https://arxiv.org/pdf/1506.02129 (version 3, 9 July 2021).

Thus L[J_1] is a Cohen extension at lambda+ and has HOD equal to L. It has no new lambda-sequences, preserves lambda+, and has rho(L[J_1])=lambda+.

The theorem is being used only for the BOTTOM Cohen factor. It is not an identification of A_infinity.

## 3. More than the bottom factor survives

For ell>=1 and n sufficiently large, let Q_n^ell be the complete algebra for the bottom ell stages of column n. In the original depth notation,

    Q_n^ell=B_n^(n+1-ell).

Ignore the finitely many columns too short to contain ell stages. Define

    R_ell=(product_n (Q_n^ell)^+)/Fin.

For any fixed k, if n>=k+ell-1 then Q_n^ell is a complete subalgebra of B_n^k. The coordinate projections and deletion of the finitely many exceptional columns therefore give a projection P^k->R_ell. These projections commute with those between the P^k. Hence the SAME generic J_ell for R_ell belongs to every D_k.

The inclusions Q_n^ell<=Q_n^(ell+1) similarly induce complete inclusions R_ell<=R_(ell+1), and

    L[J_1] subset L[J_2] subset ... subset D_infinity.

These inclusions are all strict.

To see this, use the fact that Q_n^(ell+1)/Q_n^ell is forced atomless: its new dummy Cohen coordinate is nontrivial on every cone. For every b_n>0 in Q_n^(ell+1), choose disjoint b_n^0,b_n^1<=b_n whose projections to Q_n^ell are BOTH pi(b_n). Such splits are obtained by choosing, below the lower projection, names for a two-way partition of the nonzero quotient value of b_n, and lifting them to the old complete algebra. Choose the sequence of splits in L.

The resulting two product conditions are incompatible modulo finite and have identical lower reduced-product projections. This works below every surviving quotient condition. Therefore R_(ell+1)/J_ell is atomless, so J_(ell+1) is not in L[J_ell]. In particular,

    L[J_1] is strictly smaller than D_infinity.

This does NOT exclude A_infinity itself being forcing equivalent to a Cohen algebra: a Cohen extension can have proper Cohen intermediate models. It only rules out identifying the actual limit model with its designated bottom reduced-factor extension.

## 4. What the old symmetries do and do not establish

For each finite ell, quotient homogeneity of the column step can be lifted by old names and old arrays, just as in the diagonal product proof. This gives weak homogeneity of R_(ell+1)/J_ell and hence

    HOD(L[J_(ell+1)]) subset L[J_ell].

The reverse inclusion is not supplied by the original GCH decoders: L[J_(ell+1)] has no new subsets at any coding cardinal below lambda, and so the original individual-column coding pattern is absent there. It would be incorrect to transfer the full-column HOD equality automatically to these reduced factors.

Likewise the old relative automorphisms used to prove HOD(D_k) subset D_(k+1) fix A_(k+1) pointwise. They therefore fix A_infinity pointwise. Restricting them supplies no nontrivial automorphism of the limit algebra. Intrinsic homogeneity of A_infinity needs an additional argument; it does not follow from that family of inherited symmetries.

Each A_infinity is a complete projection of a forcing with a dense <lambda_k-closed presentation, so the usual lifting game gives corresponding strategic closure at every fixed smaller scale. Promoting strategic closure and a size bound to a dense closed Cohen tree is a SEPARATE obligation. At a limit a strategy may choose only part of a Boolean branch meet, and arbitrary choices need not preserve predensity. No Cohen-equivalence conclusion for A_infinity is made here.

## 5. Remaining question

The finite-column model now gives a genuine omega HOD descent, a genuine set-ground limit, a sharp possible non-OD threshold at lambda+, and a strict infinite ladder of reduced finite-depth subextensions inside that limit. The unresolved step is to determine HOD(D_infinity), or to find a concrete symmetric presentation of its entire forcing algebra. The original all-ground problem remains further away: L is still a self-HOD set ground throughout this set-forcing construction.
