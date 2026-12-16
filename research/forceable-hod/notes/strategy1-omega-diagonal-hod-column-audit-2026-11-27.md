# The diagonal finite-column construction for omega HOD steps
27 November 2026. Audit of the constructive proposal.

## 1. Precise setup

The construction is carried out in L. Choose increasing regular cardinals lambda_n, with lambda_0 infinite. For column n construct finite forcing presentations R_(n,j), j<=n+1, with R_(n,n+1) trivial and
    R_(n,j) = R_(n,j+1) * dot Q_(n,j).
The extension by R_(n,j) is denoted S(n,j).

In S(n,j+1), let g_(n,j+1) be the entire R_(n,j+1)-generic filter, coded as an ordinal subset x_(n,j+1) using a fixed L-enumeration of the presentation. Define Q_(n,j) as the direct product, computed in that model, of:
* the old Add(lambda_n,1), a new dummy Cohen subset at the SAME lambda_n for all j in this column;
* a deterministic Easton coding forcing for x_(n,j+1) on a fresh reserved block of successor regular cardinals.

The coding block is above the size of the entire previous forcing presentation. Its target cardinals and the ordinal enumeration used to code the previous filter are fixed in L, not chosen from the actual generic. Use target values theta^+ and theta^{++}, with fixed spacing sufficient for an Easton function. Both choices may use the usual Easton Cohen factors; no lottery is involved.

After the finite column is completed, choose its endpoint above every forcing-size bound and every coding target used in that column. Choose lambda_(n+1) above that endpoint and above the sizes of all preceding complete column presentations. Thus the finite prefix of columns before n has size below lambda_n, and all of column n is below lambda_(n+1).

These instructions are an ordinary recursion in L. Bounded-rank name pools suffice at each two-step iteration, so each full presentation is a set before the next size bound is chosen. Taking least suitable bounds and enumerations in L makes the entire schedule uniform from fixed ordinal parameters.

All orders are OLD orders computed in the indicated isolated column model. They are not recomputed after adjoining other columns.

## 2. Finite-column properties

Each Q_(n,j) is weakly homogeneous over S(n,j+1). The code x is an old parameter determining which Easton factors occur. Bit-flip automorphisms witness homogeneity of each Cohen factor, and their coordinatewise product witnesses homogeneity of the coding product and of the dummy-times-coding product.

Each R_(n,j) is less-than-lambda_n closed in L when lambda_n is uncountable; for lambda_n=omega the corresponding finite-closure statement is enough. This follows by the standard finite-iteration lower-bound construction. No earlier forcing adds new sequences of length below lambda_n, so the dummy Cohen order remains the old L order.

Fresh coding intervals have the required local GCH: forcing of size kappa leaves GCH unchanged at every cardinal theta>kappa. This follows from the bound on names for subsets of theta, coded by subsets of theta times the forcing.

All finite column stages preserve cardinals. The usual local Easton theorem applies above the preceding forcing-size bound. The dummy factor can be commuted with the old coding order over the current column base; it has size lambda_n and preserves cardinals under the retained GCH at lambda_n.

Later high coding blocks are closed above earlier coding targets. Later dummy factors have size lambda_n, below every coding target. Therefore both preserve the earlier GCH codes. This uses the general small-forcing preservation fact; no extra power-calculation induction is required.

## 3. Full product and its projections

Let
    R^k = product_(n>=k) R_(n,k)
with FULL support. Start with an R^0-generic and let G^k be its coordinatewise projection to R^k. Put
    D_k=L[G^k].

The coordinate projections are complete, hence their full-support product is complete: a proposed stronger lower condition is lifted separately in each coordinate, and L chooses the resulting countable sequence. Thus G^k is R^k-generic.

The product filter is determined by its coordinate filters. If a ground product condition p has p_n in every coordinate generic, it is compatible with every condition of G^k. Product compatibility is coordinatewise, since L can choose the coordinate lower bounds for two ground conditions. The generic meets the old dense set of conditions below p or incompatible with p. Hence p belongs to G^k.

This observation is essential: reconstructing the coordinate filters uniformly reconstructs the full product filter.

## 4. Protection of the GCH codes from other columns

Fix n and a target theta in column n. The preceding finite product has size below lambda_n, hence below theta. Viewed after the isolated nth-column forcing, it remains a small old order and cannot change the continuum value at theta.

The tail of columns beyond n is less-than-lambda_(n+1) closed in L. The prefix through n has size below lambda_(n+1). Easton's lemma therefore makes the old tail less-than-lambda_(n+1) distributive over the prefix extension. It adds no subsets of theta.

These factorizations also preserve all the displayed lambda_n and target cardinals. No assertion about cardinals at or above the supremum of all intervals is needed here.

Thus every reserved immediate-predecessor code is read correctly in the full D_k.

## 5. The actual quotient is the full product of homogeneous factors

For the step D_k/D_(k+1), regard the kth lower coordinate as trivial, and write
    Q_n = Q_(n,k) evaluated by g_(n,k+1), for n>=k.
These are old isolated-column orders, now sets in D_(k+1).

The base D_(k+1)/L adds no countable ordinal sequences. Its first active column is k+1 and lambda_(k+1)>omega; the full base product is less-than-lambda_(k+1) closed in L.

This discharges a potential product-of-iterations gap. Given a condition q=(q_n) in the full product of the Q_n in D_(k+1), choose for each q_n a name from the fixed L name pool for members of dot Q_n, with evaluation q_n under g_(n,k+1). The sequence of ordinal indices of these names lies in L, because the base adds no countable ordinal sequences.

Choose also p_n in g_(n,k+1) forcing that the selected name is a Q_n condition. Their ordinal index sequence is likewise in L. By Section 3, the product p belongs to G^(k+1). Thus the selected old name sequence represents a condition of the quotient of R^k by G^(k+1), evaluating exactly to q.

The same argument with lower bounds shows that this evaluation gives a dense forcing equivalence with the full product of the Q_n. In particular, the quotient is not merely an unspecified restricted product.

Each Q_n is weakly homogeneous in its own isolated lower model. For two full-product conditions choose coordinate automorphisms making them compatible. Their name-index sequence can again be taken in L by the no-new-countable-sequences fact. The product automorphism is an automorphism in D_(k+1). Therefore the ACTUAL quotient D_k/D_(k+1) is weakly homogeneous.

## 6. Uniform decoding and exact HOD

In D_k, the immediate predecessor block in column n uniformly recovers x_(n,k+1), hence g_(n,k+1). The same formula works for every n, using the L-defined schedule and the integer k. Replacement gives the entire sequence of lower coordinate filters as one ordinal-definable set.

Section 3 then reconstructs the full G^(k+1). It follows that every element of L[G^(k+1)]=D_(k+1) is ordinal definable in D_k: its L-name has an ordinal definition, and the generic filter used for evaluation is OD. Hereditariness gives
    D_(k+1) subseteq HOD^{D_k}.

Weak homogeneity of the actual quotient gives the reverse inclusion. Consequently
    HOD^{D_k}=D_(k+1)
for every finite k.

The uniform sequence recovery matters; individual OD coordinate filters without a uniform definition would not establish this conclusion.

## 7. Least ordinal with a non-OD subset

D_k/L adds no sequences of length below lambda_k, by closure of the full tail product. Hence every subset of any ordinal beta<lambda_k in D_k belongs to L and is OD in D_k.

The bottom step of column k contributes a new dummy subset of lambda_k. D_(k+1)/L adds no subsets of lambda_k, since its first active cardinal is lambda_(k+1)>lambda_k. Thus that dummy is not in D_(k+1)=HOD^{D_k}, and is not OD in D_k.

Therefore lambda_k is exactly the least ordinal admitting a non-OD subset in D_k.

## 8. Scope and source

This gives an explicit set-forcing extension of L with an omega-long sequence of proper HOD steps and prescribed separated least-non-OD subset cardinals. L remains a self-HOD ground. No conclusion about HOD^omega, its axioms, or its precise value is asserted.

The local GCH-coding input is standard Easton forcing. A primary presentation directly matching the required interval coding is Reitz, The Ground Axiom, proof of Theorem 11, printed pp10--11:
https://openlab.citytech.cuny.edu/jonasreitz/files/2024/06/GroundAxiomPaper.pdf .
The proof of Theorem 10 explicitly records the small-forcing preservation of GCH above the forcing size. The support and quotient arguments above are separate checks for this diagonal product, not assertions imported from the class iteration.

