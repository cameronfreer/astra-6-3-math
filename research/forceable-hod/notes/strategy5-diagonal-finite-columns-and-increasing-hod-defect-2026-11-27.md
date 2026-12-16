# Diagonal finite columns with increasing first HOD defect

Date: 27 November 2026. Strategy 5 working note. This is not a solution of the original all-ground problem.

## 1. Target and status

There is a concrete way to obtain an omega-length strict internal HOD descent by SET forcing, with the first ordinal carrying a non-OD subset increasing along the descent. The construction uses a full-support product of separated finite coding towers. Its advantages over a homogeneous high-Cohen tail are the exact identities HOD(D_k)=D_(k+1) and explicit set generators D_k=L[p_k]. Its unavoidable present limitation is that L remains a self-HOD set ground.

Define rho(D) to be the least ordinal theta such that D has a subset of theta which is not OD in D, when D is not self-HOD. This is a cardinal/ordinal-subset threshold, NOT the least rank of an arbitrary non-OD set. In particular, no claim that V_lambda is preserved follows just from <lambda closure at a regular successor lambda.

The proposed theorem is as follows. Starting in L, choose a sufficiently separated increasing sequence of uncountable regular cardinals (lambda_n). There is set forcing giving models

    D_0 > D_1 > D_2 > ... > L

such that for each natural k:

* D_(k+1)=HOD(D_k), and D_(k+1) is a set ground of D_k;
* D_k=L[p_k]=HOD(p_k) for a set of ordinals p_k;
* rho(D_k)=lambda_k;
* all D_k have the same prescribed V_alpha as L, if lambda_0 was chosen above |V_alpha^L|.

No assertion is made that the intersection of the D_k is L, or that this intersection is self-HOD. No assertion excludes other self-HOD grounds; L is explicitly one.

## 2. The finite successor coding step

Suppose W=L[A] is an extension of L by set forcing, where A is an ordinal code for its literal generic filter under a fixed L enumeration of the forcing or its complete Boolean algebra. Let lambda be an uncountable regular cardinal with lambda^{<lambda}=lambda in W. Suppose the preceding construction has added no subsets of ordinals below lambda, when that preservation is wanted.

Choose a coding block in the tail where W satisfies GCH, above the size of the whole forcing previously used over L, and above lambda. Let theta be an old ordinal bounding the code A. At separated regular cardinals kappa_xi for xi<theta, use an Easton product coding xi in A by 2^{kappa_xi}=kappa_xi^{++}, and xi not in A by preservation of GCH. For example, use separated successor indices, leaving enough gap that the assigned Easton function is monotone. All block locations and enumerations are chosen in L and are fixed before interpreting A. They can be made uniform from the old forcing name and a sufficiently large ordinal bound.

Let C_A be this coding forcing, and force over W with

    Add(lambda,1) x C_A.

The coding block starts sufficiently high that the Add(lambda,1) factor does not change its cardinal or continuum pattern. The coding factors and the dummy factor are weakly homogeneous over W; the product is weakly homogeneous. The coding gives A in OD of the extension D, hence all of W=L[A] belongs to HOD(D). Conversely weak homogeneity gives HOD(D) contained in W. Therefore

    HOD(D)=W.

The whole forcing is <lambda closed in W, is cardinal preserving with the stated Easton hypotheses, and adds a new subset of lambda. Since this new subset is outside W=HOD(D), rho(D)=lambda whenever all smaller ordinal subsets were already in L. The extension is again a set-forcing extension of L, so an ordinal code p for its entire literal generic filter gives D=L[p]=HOD(p).

For a FINITE tower, the dummy cardinals can be chosen in reverse construction order: start from L and construct the bottommost nontrivial model first, then code each resulting generic above a fresh sufficiently high block while adding the next dummy at a lower prescribed regular cardinal. Thus finite strict HOD chains can have any fixed finite increasing dummy sequence along HOD descent. High coding and low dummy coordinates must not be conflated.

For the diagonal construction below, all steps WITHIN column n use the SAME lambda_n. Finite iteration of these <lambda_n-closed forcings remains <lambda_n closed. The earlier steps in the column preserve lambda_n^{<lambda_n}=lambda_n. Each successive coding block lies above the size of the entire earlier column forcing. Every one-step quotient is weakly homogeneous over its actual preceding model, and its high code decodes the literal preceding generic filter.

## 3. Build the finite columns in L

Construct columns indexed by n<omega. Column n is a finite tower of length n+1, given by complete Boolean algebras in L

    B_n^0 >= B_n^1 >= ... >= B_n^(n+1)=2.

Here B_n^k is the forcing for the model at depth k measured DOWN from the top of column n. Each inclusion is a complete inclusion. If G_n is B_n^0-generic over L and G_n^k=G_n cap B_n^k, then

    HOD(L[G_n^k])=L[G_n^(k+1)]  (k<=n).

Each B_n^k has a dense <lambda_n-closed presentation. For each k<=n the quotient B_n^k/G_n^(k+1) is forced weakly homogeneous. The high coding block at that step uniformly decodes the literal filter G_n^(k+1), not merely an unspecified generator of the same extension.

After completing column n, choose lambda_(n+1) above the sizes of ALL complete Boolean algebras, forcing presentations, and coding blocks used in columns <=n. This is stronger than bounding the last quotient alone. All construction data form a set in L. Consequently they are uniformly ordinal definable in every outer model from one fixed ordinal code in L.

The full column n is supported inside an interval I_n above lambda_n and bounded strictly below lambda_(n+1). The full forcing at each finite column is cardinal preserving. These intervals are pairwise separated.

## 4. Full products and complete projections

For k<omega let

    P^k = product_{n>=k} (B_n^k)^+

with FULL support. Use a one-point factor for n<k if a common index domain is convenient. The order is coordinatewise Boolean order. Let P=P^0 and take a P-generic filter G over L.

For A<=B a complete subalgebra, write pi_A(b) for the least A element above b. If 0<a<=pi_A(b), then pi_A(b meet a)=a and b meet a is nonzero. Applying this at each coordinate shows that

    pi^k : P^k -> P^(k+1)

is a projection: project each B_n^k coordinate to B_n^(k+1), and discard column k, whose target is 2. Given a target strengthening, intersect coordinatewise with it; Choice in L assembles the full product condition. Thus the induced generic G^k is P^k-generic, and D_k=L[G^k] contains D_(k+1)=L[G^(k+1)] as a set ground.

This argument uses full support, not finite support. It also bounds the entire product presentation only as a set; it does not pretend its size is the last-column or last-quotient size.

## 5. A full product generic is determined by its coordinate filters

Let P=product_n B_n^+ be any such old full product. In RO(P), for every old p in P,

    [p] = meet_n i_n(p_n),

where i_n embeds the nth Boolean factor. The forward inequality is clear. If a positive Boolean value lies below every i_n(p_n), choose an old product condition q below it. The separative order forces q_n<=p_n for every n, hence q<=p. This gives the reverse inequality.

For this FIXED old p, the Boolean values consisting of [p] and the first-failure pieces

    (meet_{j<n} i_j(p_j)) meet not i_n(p_n)

form an old maximal antichain after zero pieces are omitted. A generic whose nth coordinate filter contains p_n for every n cannot meet a first-failure piece, so it contains [p]. Therefore

    p in G  iff  for every n, p_n is in the nth coordinate filter.

This is not an appeal to countable completeness of a generic ultrafilter. The old first-failure antichain is essential. Separation over the old set P reconstructs G from the whole indexed sequence of coordinate filters. Thus equality of models with L[that sequence] follows, including the infinite product information.

## 6. Coding survives the other columns

Fix n and a coding block in column n. Earlier columns form a FINITE forcing whose total size is below lambda_n and below that coding block. Later columns have a full-support dense product which is <lambda_(n+1)-closed over L. The finite initial product has size below lambda_(n+1), by construction. Easton's lemma therefore gives the necessary distributivity of the later product over the finite initial extension. In particular it adds no subsets at any of the cardinals used in column n's coding.

The small earlier product does not change the already arranged high GCH pattern in column n. This can also be seen by commuting the independent product factors and counting names at regular coding cardinals where GCH holds. The prescribed coding cardinals and their successors are preserved.

Consequently the local decoder of G_n^(k+1) from the kth step's high block still works in D_k. The old uniform array of code locations/enumerations is ordinal definable from its L ordinal code. Hence, for fixed k, the ENTIRE indexed sequence

    (G_n^(k+1) : n>=k+1)

is ordinal definable in D_k. Section 5 now reconstructs the product filter G^(k+1) uniformly from this sequence. Every element of L[G^(k+1)] is ordinal definable from G^(k+1), an old L name and ordinals. It follows that

    D_(k+1) subset HOD(D_k).

One must code the literal filters, and must use the uniform indexed sequence. Merely proving each individual column model lies memberwise in HOD would not be enough.

## 7. Lift local quotient automorphisms BEFORE taking the product

The reverse HOD inclusion requires a precise product homogeneity argument. It is not justified by choosing an arbitrary new sequence of quotient automorphisms in the tail extension and assuming it acts on the old product.

Here is the appropriate Boolean lemma. Let A<=B be old complete Boolean algebras, and suppose A forces that B/G_A is weakly homogeneous. For any old nonzero b,c in B, set a=pi_A(b) meet pi_A(c). Below a, both quotient conditions survive. The maximum principle chooses an A-name for a quotient automorphism making them compatible there. Set the name equal to the identity off a. Factorization B congruent A*(B/G_A) then lifts that name to an OLD automorphism Phi of B fixing A pointwise. Its defining property is

    pi_A(Phi(b) meet c)=a.

The zero-a case is harmless and can use the identity. The displayed equality follows because a forces compatibility, while the projection of an intersection cannot exceed a. This uses a full quotient automorphism name, not merely an isomorphism of two cones.

Apply the lemma in L to every coordinate pair p_n,q_n in P^k, with A_n=B_n^(k+1) and B_n=B_n^k. Choice in L gives an OLD sequence (Phi_n). Coordinatewise application is therefore an automorphism of the OLD full product P^k and its completion, fixing P^(k+1) pointwise.

In the quotient by a P^(k+1)-generic H, suppose p and q survive. Their projected product conditions both belong to H, so their coordinatewise meet belongs to H. The old product condition with nth coordinate Phi_n(p_n) meet q_n has exactly that projection, hence survives and witnesses compatibility of Phi(p) with q. The quotient P^k/H is weakly homogeneous.

Thus HOD(D_k) is contained in D_(k+1). Together with Section 6,

    HOD(D_k)=D_(k+1).

The proof deliberately constructs the array of lifted automorphisms in L, avoiding the old-support/new-array problem.

## 8. Increasing first non-OD cardinals

Every factor B_n^k for n>=k has a dense <lambda_n-closed presentation. The full product of these dense presentations is dense in P^k and is <lambda_k-closed. Therefore D_k has no new subsets of ordinals smaller than lambda_k. Every such subset belongs to L and is OD in D_k.

Column k at depth k has exactly one nontrivial stage left. Its dummy adds a new subset c_k of lambda_k. The model D_(k+1), consisting only of columns n>=k+1, has no new subsets of lambda_k because it has a dense <lambda_(k+1)-closed presentation. Hence c_k is outside D_(k+1)=HOD(D_k), and

    rho(D_k)=lambda_k.

The product P^k and its generic are sets in the final universe. Ordinal-coding that generic gives p_k with D_k=L[p_k]=HOD(p_k). Thus every stage lies in the set-forceable-HOD side of the dichotomy.

If lambda_0>|V_alpha^L|, the dense <lambda_0-closed total presentation preserves V_alpha. This is the appropriate hereditary-size hypothesis. For a regular lambda which is not inaccessible, <lambda closure alone is not being identified with preservation of V_lambda.

## 9. What the construction does not compute

The proof establishes every finite successor identity and strictness. It does NOT identify intersection_k D_k. In full products, information invariant under deleting finitely many coordinates can survive in all tails. For an ordinary fixed-factor full product, the reduced product modulo finite has a projection from the full product: an eventual strengthening is lifted by correcting finitely many coordinates. Thus there is a concrete reason not to discard possible tail information.

Our D_k also changes the retained stage within each column, so even that reduced-product comparison requires a separate calculation before identifying a common residual algebra. No result about HOD of the intersection follows from the finite successor proof.

All D_k remain set-forcing extensions of L. Therefore L is a self-HOD set ground of D_0. The construction supplies transferable local and omega-length internal HOD-descent machinery, with an increasing defect threshold; it supplies no all-ground exclusion. A genuinely all-ground counterexample would still require an unbounded-rank construction outside a fixed set-forcing interval over L.

## 10. Source comparison

Reitz--Williams, *Inner mantles and iterated HOD*, Theorem 16 and Claim 17, prove exact HOD descent for their class construction. The successor quotient there is a proper-class product. Its arbitrarily high independent homogeneous coordinates prevent a set parameter from defining the whole extension. Thus that theorem is not itself the required set-forceable prototype. Their Section 2 explains the reversed-order dependency problem and is useful motivation for diagonal finite columns.

Primary source: https://juliakw.net/research/pubs/inner-mantles/inner-mantles.pdf

The finite coding step is the usual McAloon high-cardinal coding mechanism, described concretely in Reitz's *The Ground Axiom* and in the homogeneous coding discussion of *Large cardinals need not be large in HOD*. The argument above proves the needed finite-column application explicitly, rather than inferring a higher-rank analogue of the archived selector.

Primary source: https://openlab.citytech.cuny.edu/jonasreitz/files/2024/06/GroundAxiomPaper.pdf

The full text of Zadrożny's 1983 paper was not retrieved in this pass. Its abstract and the Reitz--Williams attribution are not used as a proof of this product construction or of a set-length transfinite extension beyond the theorem stated here.
