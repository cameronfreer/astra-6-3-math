# Computing the coordinate cuts from the cut at zero

Fix a stage a, a level i and a tested point π in the base class with a∈A=C_a(π). Use all ordinary degrees as scalar queries. The test labels can be restricted to hereditary ones with the conservative query extension, or enlarged as in the [hull argument](Limit-coordinates-in-the-collapse.md). Keep the choice fixed. This result uses the [successor](Successor-coordinate-reduction.md) and [limit-coordinate](Limit-coordinate-reduction.md) equivalences. It determines the whole same-point profile given its coordinate-zero cut. It does not compute that first cut by deciding stationarity.

## Putting the hull in ordinal order

Use ordinary constituent closure of the initial-seed hull. Its elements are exactly the ordinary Veblen values over its strongly critical letters: downward constituent extraction gives one inclusion, closure under addition and the Veblen functions gives the other. Its strongly critical letters have greatest element I. Replace them in order by the first strongly critical ordinals, sending I to ι. Ordinary Veblen normal forms yield an isomorphism χ from the hull onto the interval [0,B) with B=Γ(ι), the next strongly critical ordinal. Indeed no generated value reaches B, and every ordinal below B has its finite ordinary Veblen form in those letters. This is the same arithmetic hull-collapse argument as in [the regular-point construction](Regular-point-images.md), applied to the full ordinary degree sort. It preserves addition, the Veblen functions and products, including left differences on their domains. In particular the available coordinates correspond to all b<ι, and successor versus nonzero limit is preserved. If only selected numerical alphabets are supplied, the calculation below applies to their free Veblen completion with this property.

For b=χ(c)<ι let λ_b≤B be the endpoint of the initial interval

    {χ(x) : x∈A and π∈M_c(x)}.

Downward monotonicity here follows by inclusion of the successful finite tests for smaller scalars and their availability; the stationary consequent does not change. Thus the displayed set is precisely [0,λ_b). Knowing λ_b resolves every scalar membership at c. The hull and the field checks remain separate.

## Computing a successor cut

Let λ=λ_b. If λ>0 write λ=γ+ρ by removing one copy of its last ordinary Cantor monomial ρ=ω^e. At λ=0 use ρ=0. For t>0 and λ>0,

    (for every x<λ, x+t<λ)  iff  t<ρ.

For t<ρ, when γ≤x<λ the remainder of x after γ plus t stays below the additively principal ρ. For x<γ use x+t≤γ+t<λ. When t≥ρ, x=γ witnesses failure. The argument includes γ=0. Under the compression the universal x in the successor equivalence ranges over this entire interval, even when some x are only scalar queries. When λ=0 its unoccupied-prefix conjunct fails. At ρ=1 every positive increment fails. Otherwise the increments for the scalars 0 and 1 are one; a scalar s≥2 has increment ι^s=ω^(ι·s). Hence

    λ_{b+1} = F(λ),
    F(λ)=0                                       if ρ≤1,
    F(λ)=max(2, leftCeiling(e,ι))                 if ρ=ω^e>1.

Here leftCeiling(e,ι) is the least s with e≤ι·s. Divide e on the left by ι and take the quotient, increased by one exactly when the remainder is nonzero. At λ=B the expression gives B, as it should. The formula returns the first *failing* scalar, not the last successful one.

F(λ)≤λ. For e>0 the ceiling is ≤e because ι·e≥e. Apart from zero the only fixed points of F are epsilon numbers strictly above ι, including B. In fact any fixed λ>0 must be infinite and λ=e=ω^e, since e≤ω^e≤λ and the formula could not give λ=2. At λ≤ι the ceiling of λ is at most one, so this cannot be a fixed point. Conversely for an epsilon number λ>ι one has ι·λ=λ and the quotient is λ.

## Computing a limit cut

Promotion from b′ to any b<b′ shows λ_{b′}≤λ_b: the scalar s accepted at b′ is below T_{b′−b}(max(1,s)+1) at b. A nonincreasing sequence of ordinals stabilizes on a tail preceding each nonzero limit coordinate. For instance take the least previous cut value and an index where it occurs. In fact there can be only finitely many strict changes in the whole sequence, since infinitely many would give an infinite strictly decreasing subsequence.

At a nonzero limit b let μ be the stabilized preceding cut and let r=ω^j>1 be the final Cantor summand of b. For cofinally many u<b one has b−u=r and λ_u=μ. The [limit equivalence](Limit-coordinate-reduction.md) now reads as follows. If μ=0 then λ_b=0. Otherwise the scalars 0 and 1 pass. For s≥2 one has

    s<λ_b   iff   φ_j(ι·s)<μ.

If every s<B passes set λ_b=B. This uses cofinality *inside the compressed hull*, where every ordinal <b is represented. It requires no sequence cofinal in the uncompressed coordinate.

## Finding the finitely many change positions

The preceding rules need no traversal through the full coordinate interval. Start with b=0 and its given cut λ. The following choices locate the first change after the current position.

* If F(λ)<λ, change at b+1 to F(λ).
* If λ=0 or λ=B, retain it thereafter. Zero is immediate at limits as well, and every admissible shifted evaluation on s<B is <B.
* In the remaining fixed-point case λ is an epsilon number with ι<λ<B. It is not strongly critical and has ordinary canonical form λ=φ_j(v)>v with j>0. If j≥ι, retain λ for the rest of the coordinate interval. Otherwise change at b+ω^j to max(2,leftCeiling(v,ι)).

For the last rule put r=ω^j. For 0<d<r a successor update fixes λ. At a limit d the final monomial of b+d is ω^h with h<j. The terminal block of earlier coordinates is cofinal above b. By induction on d those cuts are λ. Both ι·λ=λ and φ_h(λ)=λ, so strict increase gives φ_h(ι·s)<λ exactly for s<λ. The limit cut therefore also stays λ. The same reasoning covers every coordinate above b if j≥ι, since every distance then has Cantor indices <j. When j<ι, strong criticality gives b+r<ι. The preceding stable cut there is still λ, and φ_j(ι·s)<φ_j(v) exactly if ι·s<v. This is the displayed new endpoint, strictly below λ because v<λ and λ is an epsilon number above ι. Repeating the rules terminates after finitely many changes by strict ordinal descent. For a cut below B the computations are on ordinary Veblen terms; the full cut B can be represented by a separate greatest marker. Ordinary subtraction and division introduce no extra free strongly critical letters.

For an example take E=φ₁(ι+1). If the starting cut is E, all the finite-coordinate cuts are E. At ω it drops to 2 since the left ceiling of ι+1 by ι is 2. At ω+1 it drops to zero. If the starting cut is H=φ₁(ι·2), it gives the same cuts from ω onward, though the coordinate-zero cuts differ. These are evaluations of the numerical transformation. No realization of either particular starting cut by a Mahlo point is assumed.

This replaces a family of same-point semantic tests by one unknown coordinate-zero cut and a finite ordinal calculation. The stage, hull, stationarity at smaller points and identification of the syntactic ψ-order remain essential to the full target theorem. [Arai, semantic hierarchy](https://arxiv.org/html/2311.12459v4#S3.Thmtheorem8)
