# Eliminating a limit coordinate in the Mahlo membership test

Fix the stage a, level i and base I. Write A=C_a(π), and abbreviate Mhᵃ_{i,c}(ξ) by M_c(ξ) in this note. Stationarity below π is the operation M from the paper, distinct from M_c. The same arguments work for the repaired stationarity condition that also checks hull cutoffs, as long as the consequent uses the same operation at each coordinate. All occurrences of M_c refer to one chosen hierarchy and one allowed test-label universe. Restrictions, empty functions and concatenations at disjoint coordinate ranges must be permitted, as in 3.4. [Arai, Definition 3.8(2)](https://arxiv.org/html/2311.12459v4#S3.Thmtheorem8)

## A direct identity at degree zero and one

At a fixed c the tail test on 0 or 1 accepts exactly the labels with empty suffix at c. For a nonempty suffix a terminal positive entry cannot be strictly below 1. If a later entry must be tested, the only possible positive segment of 1 has tail 1=T₁(0); every positive-distance inverse of 1 is zero, and a nonempty remaining suffix cannot pass at zero. The zero target itself has no positive segment. This calculation is valid on the printed clauses as well as in the total numerical repair.

Consequently M_c(0)=M_c(1), since both scalars are in every hull. In addition to the common base and hull conditions, membership means that for every finite label h strictly below c with field in A, whenever π satisfies all the memberships of h it reflects that same class below itself. This is obtained in 3.8(2) by taking an empty tail; conversely every allowed test there has empty tail. At c=ω such a prefix is bounded by a finite n. Conversely each prefix strictly below n is a prefix strictly below ω. The constants ω and all n belong to every hull. We obtain the pointwise class identity

    M_ω(1) = ⋂_{n<ω} M_n(0).

This step is independent of any extension to new degree values. It also identifies M_k(0) at a general nonzero limit k in A with the conjunction of M_c(0) for c∈A∩k, at the given π. It suffices to check c cofinally in A∩k. Given a finite prefix take a coordinate above its support in A∩k: the hull contains zero and successors, and k is a limit. Actual cofinality of the hull in k is unnecessary.

## A sharp bound for downward promotion

For the rest use the [total segment test and rank](Total-degree-projections.md), or the hereditary rank theorem on its domain. Suppose π∈M_k(ζ). Put z=ζ for ζ≥1 and z=1 for ζ=0, using the equality just proved. Then for c<k with c,ξ∈A,

    ξ < T_{k−c}(z+1)   implies   π∈M_c(ξ).                 (1)

The theorem concerns all available ordinary scalar queries if the test-label universe is hereditary and queries have been extended by the total projections. It also holds if both tests and queries use the full degree domain. The proof uses the same universe throughout.

Induct on ξ simultaneously for c<k. Fix a lower test f<ᶜξ and a satisfied prefix g_c with fields in A. For any c≤e such that f has a nonempty suffix at e,

    R_c(f) ≥ T_{e−c}(R_e(f)),       R_e(f)>f(e) if e is occupied.

For the first inequality insert e as an unoccupied cutoff if necessary, then drop the nonnegative prefix contributions in the rank recurrence, using composition of the shifts on nonempty ranks ≥2. For c=e the shift is the identity. A shift dominates its argument, so a positive entry f(e) is <ξ. If c≤e<k is occupied we have in addition

    T_{e−c}(R_e(f)) ≤ R_c(f) ≤ ξ
                       < T_{e−c}(T_{k−e}(z+1)).

Strict increase gives R_e(f)<T_{k−e}(z+1). The induction hypothesis thus supplies π∈M_e(f(e)) for all such entries. If the suffix at k is nonempty, the same argument with e=k gives R_k(f)<z+1, hence f<ᵏz. The empty suffix passes too. To invoke membership at k, take f restricted to positions ≥k as its tail. For its lower prefix take g_c together with the entries of f in [c,k). This prefix is satisfied at π by the original hypothesis and the induction. Its field and that of the tail remain in A. The upper test now supplies exactly the stationarity of the class of g_c*fᶜ required by the lower test. This proves (1), including zero scalar and missing intermediate coordinate cases.

The strict endpoint in (1) cannot in general be included. Suppose ζ>0 is a legal singleton value and M_k(ζ) is nonempty. At its least member the singleton f(k)=ζ has field in A and has rank T_{k−c}(ζ+1) at c. If that point satisfied M_c at this endpoint, the singleton test with empty prefix would make M_k(ζ) stationary below its least member, which is impossible. For ζ=0 use the equal class at 1. In particular for k=ω, c=0, ζ=1, (1) reaches every available ξ<φ₁(I·2), including the [whole first omitted interval](First-gap-in-the-degrees.md). The endpoint counterexample is conditional only on the stated nonemptiness. It identifies the first possible test carrying a nonempty suffix at ω in this example.

## Recovering membership at a limit from lower coordinates

Suppose k is a nonzero limit in A and the common base and hull conditions hold, in particular a,ζ∈A. For c<k put β_c=0 if ζ≤1, and β_c=T_{k−c}(ζ) otherwise. Assume the indicated β_c belong to A at the coordinates used. Then

    π∈M_k(ζ)  iff  π∈M_c(β_c) for cofinally many c in A∩k.     (2)

In the forward direction (1) in fact gives every available such test. In the reverse direction take any required f<ᵏζ and satisfied prefix g_k. Choose one of the certified lower c strictly above every coordinate of g_k. Its nonempty finite support is bounded strictly in A∩k by successor closure; the empty prefix puts no lower constraint. Set h=fᵏ. If h is empty it passes at c at any β_c, including zero. If h is nonempty then ζ≥2 and R_k(h)≤ζ. There are no h entries in [c,k), whence R_c(h)=T_{k−c}(R_k(h))≤β_c. Thus h is an allowed tail test at c. The whole g_k is now a prefix strictly below c. The resulting consequent at c gives stationarity for exactly g_k*fᵏ. This verifies every test at k. The assumption on availability can equivalently be stated as working on a cofinal set of coordinates where β_c belongs to A.

For k=ω and ζ≥2 the bound is the same at every finite n, namely β=φ₁(I·ζ). Provided β is in A, (2) becomes the intersection of all M_n(β), with ζ and a available at the point in question. For example ζ=2 gives the fixed β=φ₁(I·2), built from I, addition and the Veblen function in every hull. Therefore

    M_ω(2) = ⋂_{n<ω} M_n(φ₁(I·2)).

For a general last Cantor summand ρ of a limit k=k₀+ρ one has k−c=ρ throughout k₀≤c<k. If k₀ is available, a cofinal set of eligible c can be selected there; if ρ and T_ρ(ζ) are available the positive-degree test again uses one fixed scalar. The equalities concern membership, not a finite algorithm that decides all these reflection conditions. The missing proof-theoretic step is to use this reduction inside the construction and well-foundedness proof for the actual collapse terms, in particular when parameters and hulls vary.
