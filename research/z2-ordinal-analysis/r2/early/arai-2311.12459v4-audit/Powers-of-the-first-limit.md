# Extending the internal lower bound to powers of the first limit stable

In the revised N=1 presentation, put Λ=ψ_I(0). The [change of lower alphabet](Multipliers-below-the-first-limit.md) and the [initial segment test in a stable gap](Stages-after-the-first-limit.md) yield an internal well-order for the countable segment below

    ψ_Ω(Λ^ε₀).

The exponent is the ordinary ε₀=φ₁(0). The proof below keeps track of the parameters of each stage bound. This is necessary when using an argument at one coefficient inside an argument at the next coefficient.

## Extension with a fixed initial part

Use W₀=Ω and Wᵢ=Uᵢ for i>0 as possible starting boundaries. Suppose D=0 or D is a left multiple of all positive finite-base stables Uⱼ. Allow D to be an arithmetic expression in Λ, closed Cantor notations up to ε₀ and finitely many fixed parameters below the starting boundary Wₐ. Any fixed finite dagger constants needed in an intermediate application are freely available. The parameters of D are consequently available at the seeds of all stable gaps above Wₐ. Assume given the high operators at cutoff D starting at each Wᵢ for i≥a, with the ordered inputs below that boundary. Keep any fixed parameters in their earlier alphabet. At D=0 the only high atomic outputs at a finite stable base are its finite dagger string and I, with the analogous initial string at Ω. These give the starting operators.

For 0<r≤ε₀ we prove both of the following extension assertions, uniformly in the allowed data. Write μ=Λ^r.

1. Construct the high operators at cutoff D+μ, for all starting indices i≥a.
2. For any finite k≥a, construct them at D+μ·Wₖ, again for every i≥a.

For this statement D and the requested endpoints must lie below every strongly critical ordinal strictly greater than Λ. This holds for all applications here: the expressions for D, the powers, their products with Wₖ or smaller parameters, and finite sums are formed from ordinals at most Λ by operations under which each such greater strongly critical ordinal is closed. Thus every possible ordinary strongly critical constituent of a top-marker stage is ≤Λ. At a successor base above Λ all exposed caps still have local stage zero. These are the two bounds on the stages used to construct the high marker layers.

The proof is by induction on the standard Cantor notations r up to ε₀. For a gap at Uⱼ restrict m to the tail m≥j+2. Define a sequence Rₘ of increments at exponent r as follows.

| Exponent | Rₘ | How to construct operators at E+Rₘ given those at E |
| --- | --- | --- |
| r=1 | Uₘ | Use the finite active-base advance at E, stopping at the specified starting boundary. At E=0 this is the original finite-base result. |
| r=u+1 with u>0 | Λ^u·Uₘ | Apply assertion 2 at u with multiplier boundary Uₘ, then use its operators down to the specified starting boundary. |
| r limit | Λ^uₘ | Apply assertion 1 at uₘ along an increasing positive fundamental sequence for r. At ε₀ use the finite ω-towers. |

The increments are strictly increasing. Every *named* q<μ is below some Rₘ. In the successor case divide q by Λ^u on the left (by 1 for r=1). Its quotient is <Λ and hence is below one of the Uₘ, by the finite-base test on its ordinary constituents. In the limit case the actual powers are cofinal by continuity. All cutoffs E+Rₘ are left multiples of the base of the gap for the indicated tail of m. Their data are available at its seeds as long as the parameters of E lie below the chosen starting boundary.

For assertion 1 use E=D in the table. The stage lists of named atoms generated below D+μ are each bounded by some D+Rₘ. For a listed s≥D, take the ordinary ordinal difference s=D+q and apply the preceding cofinality calculation to q; entries below D already fit. The gap test makes the least qualifying m a monotone block index. The [limit construction](Stages-after-the-first-limit.md) now combines the earlier operators from the table. At the marker indices use the alphabet below Λ plus the fixed Λ, as justified above. This gives all the claimed operators at D+μ.

## The variable coefficient

For assertion 2 first work only above S=Wₖ with the alphabet B below S fixed, as in [the multiplier-boundary proof](Multipliers-below-the-first-limit.md). Induct on η∈Γ(B) with a greatest point appended for the endpoint multiplier S. At zero use the assumed operators at D. Under the induction hypothesis at δ, operators at

    E = D+μ·δ

are available for all starting indices i≥k. To construct the operators at a nonzero η, use as gap blocks all E+Rₘ for δ<η, ordered by (δ,m). At the greatest point allow all δ in Γ(B). The table applies with starting index k: the added parameters of E come from δ in B, hence lie below S. In its middle row the lower-exponent step may first work above Uₘ and then descend, but only as far as S. It never needs δ below a cap in a gap *below* S. E is a permitted fixed initial part for these calls. When δ=0 use D itself.

The least block containing an actual gap atom can be computed from its finite stage list. Entries s<D impose no restriction. For s≥D form the unique s′ with D+s′=s, then write

    s′=μ·δₛ+qₛ,       qₛ<μ.

Here μ=ω^(Λ·r). On the leading Cantor summands of s′ whose exponents are at least Λ·r, remove Λ·r from each exponent and keep the coefficient. These summands give δₛ. The remaining summands give qₛ. Since s′<μ·S, every resulting exponent is <S and δₛ lies in Γ(B) on the actual input. Ordinary left subtraction discards initial summands and can adjust a finite coefficient. It introduces no new variable strongly critical atom. For each such s find the least allowed m with qₛ<Rₘ. Use the greatest resulting pair (δₛ,m), or the first block if there is no restriction. This is precisely the least qualifying block, including when several stages have the same quotient. For the least-m test in the limit case one may search the fundamental sequence on natural numbers. Its cofinality proves termination on the indicated inputs.

The cutoffs for successive δ groups are strictly ordered because Rₘ<μ. Their empty roots give the initial segment criterion within each stable gap. All atoms of δₛ were already visible in the divided expression and lie in the fixed B. Thus the block computation is compatible with changing the additional, higher alphabet and with relabelling B together with its parameters. The earlier representation inside the block retains the whole original input, including support that did not survive the subtraction or division. Inherited parameters of D are fixed in the application. Any extra support attributable to such fixed parameters lies below the permanent starting boundary. In a nested call, the new inherited coefficient δ is already recorded at the calling block. At the outermost call D=0. These facts prevent an inherited coefficient from adding an unrelated variable index to a cap comparison.

At the greatest η the high operator above S is well-order preserving for every well-ordered B. Apply it now as an operator of the lower alphabets and close the finitely many remaining gaps down to Wₐ by the usual active-base construction. This step uses the completed endpoint D+μ·S, with no variable δ designated. If a lower cap index occurs in a quotient tag within that operator, it belongs to the original numerical data and is included in the actual path support. The still-fixed parameters of D lie below Wₐ and hence below every gap now being closed. This proves assertion 2.

At each fixed exponent the inner induction is bar induction along Γ(B) with a last point. The outer induction uses bar induction along Cantor notations through ε₀. Both are available in the target Σ¹₃-DC+BI. The assertions quantify over the starting alphabets and the supplied well-order-preserving operators. Use the fixed operator templates or give the supply as an input code, including its finite-support action. The ambient orders have finite tagged codes: a lower-exponent or earlier-coefficient component is explicitly embedded in the calling expression, and a finite active-base descent has a bound determined by m. The fundamental sequences and comparisons of the fixed exponents are recursive. Thus the ordinal inductions establish well-order preservation for a uniform family of presentations; they do not serve as an oracle for constructing their term order. The Veblen and Bachmann–Howard well-order principles and the first-bad-layer argument are the same as in the component constructions.

For a boundary check take r=2, D=Λ³+Λ·2, and s=D+Λ²+Λ·U₄. In normal form s=Λ³+Λ²+Λ·U₄. Left subtraction recovers s′=Λ²+Λ·U₄ even though addition absorbed the tail Λ·2 of D. Division gives δₛ=1 and qₛ=Λ·U₄. At the first stable gap the allowed m begin at 3. The first passing block is (1,5), since (1,4) gives equality and all blocks of multiplier zero fall below s.

## The countable endpoint

Take D=0, a=0 and r=ε₀ in assertion 1. The resulting operator represents all atomic constituents generated at stages strictly below L=Λ^ε₀. Every admissible d<L has such a generation at seed Ω. Applying ordinary Γ and then the [countable-support construction](Boundary-dilator.md) gives the embedding of the indicated countable segment in Γ(ϑ(T)). L itself has empty countable support and is freely available at positive stages. Use the [fixed-endpoint comparison with checked keys](Countable-prefix-comparator.md) to obtain the internal well-order proof.

As a size check, L=ω^(Λ·ε₀), so a nonzero normalized stage is below L exactly when its leading Cantor exponent is below Λ·ε₀. Equality fails. The threshold Λ² is strictly smaller and is available at L, hence ψ_Ω(Λ²)<ψ_Ω(L). All countable support stages must still be checked recursively. This is a conditional lower bound for the changed presentation. It does not settle the required higher stages, the cases N>1, or the upper bound for Z₂. [Arai, Theorems 1.1–1.4](https://arxiv.org/html/2311.12459v4#S1)
