# Addendum: reflected bounding, distributivity, and minimality

27 November 2026. These arguments supplement strategy1-fixed-algebra-unique-generic-self-hod-ground-2026-11-27.md.

## 1. Current status of the ordinary KL square

The earlier proof of P squared bounding through a square-ccc assertion remains withdrawn. The square-ccc assertion conflicts with the stated construction clauses, by the dense E0-separated-pair argument already recorded in the correction.

However, P squared IS omega^omega-bounding by the following different proof. Thus failure of ccc must not be reported as failure of bounding.

Work in L. Start with a P squared name f forced to be in omega^omega, and an arbitrary product condition (p,q). If the name was only forced total below a given cone, replace it by a total name agreeing on that cone and having a fixed default value outside the cone. Choose incompatible basic portions p'<=p and q'<=q.

For each n let D_n be the dense set of product conditions deciding f(n), and let ell_n:D_n -> omega assign the decided value. Choose a countable N elementary in a sufficiently high L_Theta containing p',q', the whole P-stage sequence, and the countable sequence of pairs (D_n,ell_n). Put alpha=N intersect omega_1 and collapse N to L_eta.

As verified in the fixed-algebra note, P intersect N=P_<alpha. The collapse fixes each tree and each integer. Therefore the collapsed D_n is exactly D_n intersect N, dense in P_<alpha squared. Its integer labels remain the actual labels of the original global name. The entire sequence of these collapsed labelled dense sets belongs to L_eta.

L_eta regards alpha as its omega_1. The source model M_alpha regards alpha as countable. Hence eta<height(M_alpha), and M_alpha contains all the collapsed labelled dense sets. This step does not use countability of the original maximal antichains or of the name.

By source clause 2 choose U,V in U_alpha below p',q' respectively. They are distinct because the basic portions are incompatible. For each n, source clause 4 gives a finite set F_n subset D_n intersect N whose closed rectangles cover [U] x [V]. Define
g(n)=max{ell_n(r,s):(r,s) in F_n}.
Choose these finite covers in L, so g belongs to L.

For each n, every product condition below (U,V) has a further product of legal basic portions below one rectangle in F_n. Indeed its compact body is covered by finitely many closed rectangles; Baire yields a rectangle with nonempty relative interior. Those portions force f(n)<=g(n). Thus (U,V) forces f<=g pointwise.

This proves bounding below an arbitrary original condition. It establishes the ordinary P squared result independently of ccc. The same reflection proof with clause 3 gives one-factor bounding.

Source: Kanovei and Lyubetsky, Mathematics 2022, 10(3), 491, Section 5, https://www.mdpi.com/2227-7390/10/3/491. The inputs here are clauses 2 and 4, the exact M_alpha definition, and closure under basic portions. No HOD, ordinal minimality, old selective ultrafilter, or rapid trace is used.

## 2. A shorter finite-cover projection argument

Let C=B^Gamma and pi be as in the fixed-algebra note. A finite closed rectangular cover
[U] x [V] subset union_{i<k} [p_i] x [q_i]
has some rectangle containing a product of nonempty basic portions of U and V. Therefore
pi(U)<=pi(p_i) and pi(V)<=pi(q_i)
for some i, because every basic portion has the same projection as its parent Silver tree.

This gives the distinct-C-generics proof directly: the reflected finite cover yields ONE dense-set element above the whole projected stage rectangle. The longer filter-complement proof in the main note is also valid.

## 3. C and C squared are countably distributive

For C, let (D_n:n<omega) be open dense subsets in L. Reflect simultaneously the dense P-sets
E_n={p:pi(p)<=some d in D_n}.
For each U in the reflected stage, clause 3 and the portion-projection identity give pi(U)<=d_n for some d_n in D_n, for every n. Thus all the stage projections lie in the intersection of the D_n, which is dense because they are predense.

For C squared, first refine any initial pair of nonzero C-elements to disjoint nonzero coordinates c,d. This is possible by atomlessness. Reflect their deciding sets and the countable sequence of dense P squared sets obtained from the D_n. Choose U,V in the reflected stage with pi(U)<=c and pi(V)<=d. They are distinct. Clause 4 and Section 2 place (pi(U),pi(V)) below a member of each D_n. Hence the intersection of the D_n is dense.

These are countable distributivity statements. They do not assert ccc of C squared.

C itself is ccc by a similar one-factor argument. For a maximal antichain A in C, reflect E_A={p:pi(p)<=some a in A}. Every reflected stage projection lies below some a in A intersect N. Hence A intersect N is predense, so A is countable.

Since {pi(p):p in P} is dense and P has size at most omega_1, the atomless complete algebra C is a Souslin algebra. In particular W=L[H] adds no reals over L. This proof of no new reals does not depend on the KL ordinal-minimality or HOD assertions.

## 4. Minimality of the extracted extension

Assume the distinct-generic-pair theorem for C from the main note. Then W=L[H] is minimal among transitive ZFC models between L and W.

Suppose instead L properly contained in N properly contained in W. By the intermediate-model theorem, N=L[K], where K is generic for a complete subalgebra D of C. K is not in L.

Factor C over K and take the Boolean completion of the quotient inside N. The actual quotient generic producing W cannot be on an atomic component, since an atomic generic extension is trivial. Thus it selects an atomless component. In a further outer universe, take two distinct N-generic filters on that component, lifting K to two distinct L-generic C-filters H0,H1.

The distinct-pair theorem makes (H0,H1) C squared generic over L. Their projections (K,K) are consequently D squared generic over L. This is impossible for a nonground K. For example, mutually generic forcing extensions intersect in L, so the same set K in both must belong to L. Equivalently K would be D-generic over L[K]; an internal such filter must be principal at a ground atom, again making K belong to L.

Therefore no such N exists. The stronger universal distinct-pair hypothesis also makes C simple: it has no proper atomless complete subalgebra. For such a subalgebra A and b outside A, force its generic through pi_A(b) meet pi_A(not b), then choose two quotient lifts on opposite sides of b. Their common nonground A-trace contradicts mutual genericity, even if those quotient choices are atoms. Arbitrary proper complete subalgebras with atomic parts are not excluded by this statement.

## 5. Retained-model spectrum, with exact dependencies

Under the decoder and presentation-density hypotheses in Section 9 of the main note, every old-P generic in U has the same projection H. It follows immediately that no two such reals are P squared generic over L: a product-generic pair would project to a C squared generic pair (H,H), impossible for an atomless C.

This particular conclusion needs no square-bounding theorem. The latter now has its independent proof in Section 1, but is not being used as a substitute for the common-projection argument.

The original all-ground question remains unresolved. L was already a self-HOD set ground of the retained candidate. The new theorem identifies a nontrivial minimal self-HOD ground W and invalidates reliance on the claimed equality HOD(L[a])=L; it does not by itself extract such a ground from an arbitrary universe with a forceable self-HOD extension.
