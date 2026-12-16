# Finite scales and the order of the limits

Reviewed `v22/exponential-graph.tex`, SHA-256 `d751f29111efb40231e318e70ac9414bab8fb2f681c3d9a845b8c0ed8c2551ed`. Section names refer to this source. The line numbers below use its convention.

## Scope and result

The question here is whether a proof at one prescribed finite scale needs some further unspecified lower bound on that scale. I traced the calls in the uniform rank step through the claims at the beginning and the tower algorithm. I find no such extra lower requirement in the order of the choices. This conclusion uses the local estimates as stated. It is a check of their quantifiers and uses, and does not independently establish each geometric input, fixed-data theorem, Lean comparison, or numerical inequality in C2–C5. In particular the formal provenance of individual fixed-data results does not formalize this extraction.

The numerical argument needs an ordinary finite instance of the disk comparison for the particular rank tests. The stronger qualitative proposition U allows a family of further choices. Deducing the numerical statement from qualitative U by overspill would leave the constant unjustified. C5 and C6 instead specify a finite list at the requisite accuracy. An optional independent presentation of the last selection step is in `schedule.tex`.

## Rank and height quantifiers

1. **The induction premise ranges over all sizes.** At the start of the step, the rank and the two accuracy exponents are fixed. For a given point put `k = max(H^floor(C/4), H∞^(1000(c+1)))` and `γ = 1/(10000 u₀(c+1)²)`, as in the descent. The previous rank may be used at `H₁ = floor(k^γ)` and `H₂ = max(H₁,H∞)`. Its extra hypothesis concerns precisely the size-`r` tuples in this point. The height classes increase, the cutoff for required vanishing increases, and
   \[
       \max(H_1^c,H_2^{1/u_0})\le \max(H^C,H_\infty^{1/u_0}),
       \qquad H_2^c\le k^{1/100}<H_\infty^C .
   \]
   The first estimate follows from `1000(c+1)γc < 1/u₀` and `γc < 1`. The bound on imaginary parts persists. If the extra hypothesis fails, ordinary finite negation supplies one tuple satisfying the separation estimate (lines 1155–1214). This deals also with the empty tuple at rank zero.

2. **Tests retain separate coefficient fields.** Only the `D−r` defining polynomials for the complementary coordinates are used in the jet construction. The branch test on any given polynomial in the input class uses its field separately. All of its small-size estimates are uniform in that polynomial. The component, rank proof, corrected point, and choice of the minor are made without taking a compositum of the test fields. Thus the conclusion holds for every test at the same point (lines 1307–1365, 2478–2626 and C6). In particular the number of equations entering the jet graph remains bounded by `D`.

3. **The obstruction is uniform over the unbounded degree.** In the argument excluding small sections, the descending variable count is at most `r`. At step `j` the exponent is `16^j ξ ≤ γ/100` with `ξ = γ/(100·32^(r+1))`. Losing a factor `log(2m)/m` at degree `m` is harmless since this quotient is at most two. The factor-selection and floor estimates use one uniform lower requirement on `k^ξ`. The operation `m → 2m²` is performed in a contradiction for each originally alleged section. There is no assertion that arbitrary `m` lies below the arrow budget. For the small-degree case the norm polynomial fits the separated tuple’s original `H₁`. For the large-degree case the terms involving `H∞` occur within `k^(1/500)` in the determinant losses or against `k log k` in the inverse translation, so they need not be smaller than `k^ξ`. This order gives absence of small sections for **all** degrees at the given `k`, as required by concentration.

4. **Concentration returns an unrestricted auxiliary point.** The concentration proposition (lines 1375–1585) takes the entire finite lifted list and the exceptional set before selecting the point. Its compactness and limiting assertions hold for each finite input. With `e = b₀[E:Q(i)] deg(V/T)` and `η = min(1, ρ/(8e))` the witness has `δ ≥ ρ/(8e)`. For `ζ = ξ/10⁴` one can demand `e/b₀ ≤ k^ζ` and `h(p₀) ≤ k^ζ(M+2)`. The estimate relevant after this selection is
   \[
      b_0 k^{1-\epsilon}\delta
       > \frac{k^{\xi/2-\epsilon-\zeta}}{8}(M+k^{\xi/2}) .
   \]
   It absorbs the affine height term and `k^ε` uniformly for **every** `M ≥ 0`. Thus no bound on the convergence index, sample degree or auxiliary `M` occurs downstream. In rank zero the degree and height of the component point already have the small bounds. Each prescribed lift then has mass `1/(b₀[E:Q])`. The same conclusion follows directly.

5. **The Kummer field is fixed before the sample.** The two-step choice in lines 2457–2477 resolves a possible circle involving the endpoint list `J` and the field of the templates. Geometric integrality makes `E⊗_{E₀}E₀(V)` a field, so the old substitutions into the Laurent series field extend injectively with their integer orders intact. Extending constants cannot create a new identity `(Wⁿ)^e = 1`. The cyclotomic and translation-index estimates and the determinant of the row lattice are then taken over `E`. Only now is the marking cover of degree `b₀ ≤ k^λ` used for the sample. Later extensions repeat all lifts and retain the original masses. Feeding the degree of any of these extensions back into the translation-index estimate would invalidate the argument.

6. **The arithmetic instructions are independent of the later selected embeddings.** On each multiplication call the path coefficients of the relation for `y 2^(−e) S^(−v) = 1` are fixed. The unique loop correction at every dyadic level agrees with the analytic integer at each realization by the same identity of compatible roots (lines 2257–2276). Grouping repeated powers makes the height bound depend on the number of distinct exponent tuples (2336–2348). The integral exterior-algebra graph has bounded depth and uses operator norms on all copies at once. The small list of minors at the algebraic sample is formed on one copy before discarding bad packet embeddings. A full short-grade row is fixed in the arithmetic basis before the thermal selection. Although its matrix in the analytic basis changes, the equations in lines 2505–2522 identify the tested row with evaluation at the target. Only the short grades involve this row marking, so enlarging an auxiliary band later never increases the required degree of the cover.
