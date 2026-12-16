# From a uniform step to the graph and the tower

This check uses the finite step at the constant in C1. It concerns the front graph conclusions and the tower, independently of the real elimination arguments later in the paper. Section names and line numbers are for `v22/exponential-graph.tex` as in `audit.md`.

## A fixed number of arrows

Write `T(x) = 2↑⁸ x`. The two bounds in C1 distinguish sizes which must work for every later tolerance from sizes of an auxiliary object constructed to meet an already specified tolerance. For instance the heat iteration count and midpoint mesh may depend on the accuracy, but the full-pad orbit exponent and eventual band must have independent bounds. The C3 clamp and the C4 ordering in `comparison.md` serve exactly this purpose.

If a loop length `m` and the preparation bound are at most `y = (2↑ʲ)^[a] v`, the cost of the two passes in C1 is at most `2a(m+1)` applications of `j` arrows to `v`. With `1 ≤ a ≤ b₂` and `v ≥ b₃ = b₂²`, the first application of `j+1` arrows reaches more than `v+2a(y+1)`. Indeed the first half of the iterations passes `v`, the next `a` reach `y`, and the next reaches at least `2^y`. The second application can reserve `v` iterations to pass `v` and still afford both passes. A varying length within this kind of loop therefore leaves a fixed arrow count. This does depend on bounding the number of updates **before** running the loop. The remaining unbounded lengths in the application, notably obstruction degrees, multiplicities, packet field degrees, tensor powers and replica thresholds, are covered by the separate arguments in `audit.md` and `comparison.md`.

Using C6’s total block count, the greatest reciprocal error or initial exponent and the required lower bound on `log k` are at most `w = T^[20 b² b₂] X₀`. The inequality `20b² b₂ + 2 < b₃` gives `T^[b₃] X₀ > max(w²,4w)`. The prescribed `c_* = 2↑↑6` exceeds `b₃ = 2^(2^37)` by more than two. Thus `C = T^[c_*] X₀ > 2^(2^(T^[b₃] X₀))`. These inequalities justify the initial scale, including the division by four in `floor(C/4)` for `H ≥ 2`. The numerical deduction here assumes the count of the individual blocks supplied in C2–C5.

Starting with `x₀ = max(D,u₀,c_*)`, the impossible extra hypothesis at rank `−1` gives the base for **all** point and test sizes. The ordinary induction takes `x_{j+1} = T^[c_*] x_j`. At rank `r` it uses exactly `c_*(r+1)` iterations of one fixed primitive recursive map. A growing rank changes the number of applications of that map. It does not change the number of arrows in the map. In particular the rank-`D` conclusion has the exponent in the split theorem. No single induction instance has to be run again for every size threshold in a family of counterexamples.

## Which conclusions use which assertion

* The split theorem gives the germ and correction theorems by `H∞ = H` and `u₀ = 1`. The branch test keeps its two lower bounds at the original and corrected points by using the derivative bound and the single displacement bound. Real conjugate equations vanish on the same component. Newton uniqueness is invoked on the fixed square system after real coordinates have been chosen.
* In the primitive recursive Schanuel theorem take `r` to be the transcendence degree of `Z,W` on the selected variety, capped at `a`. The corresponding independent coordinates pass every nonzero test separately. When `r<a` the period is either absent from all obtained rows or expressed by one of them. In the latter case `dim V = r` and eliminating the period loses one independent row and costs at most `2B²` in coefficients. In the real case every period coefficient is already zero. Both cases use one corrected point.
* The short exact relations theorem in the introduction calls the later excess bound twice. This is a downstream use. It is not an input to isolation, the mixed-prefix argument, or the finite rank step. The present audit is not an independent verification of the later real sampling and height exponents.
* At a locally isolated point, the qualitative dimension inequality uses a larger unspecified height containing a finite list of exact integer relations on each `d+1` tuple. The numerical isolated-value lower bound is used separately at the actual prescribed height. One may not infer a small-height polynomial from a transcendence degree alone.

## The tower of three halves

The exact nonintegrality test uses the isolated dimension inequality on the prefixes. The first two values are `3/2` and `3√6/4`. The latter is irrational algebraic. At height two the period and `L = log(3/2)` are algebraically independent. At height three the coefficient `3√6/4` makes `L t₂` independent over the rationals of the period and `L`. At each later height `L t_{j−1}` increases the rational rank by one since `t_{j−1}` is transcendental over the preceding field. The prefix’s field is obtained by adjoining the new endpoint, so the induction proves transcendence of `t_j` for all `j≥3`. This does not prescribe the eventual working precision.

For the numerical step take `D = 2n+1` and `r = n`, with `H_n = 2 ceil(t_{n−1})+20`. For `n≥2` the required relations on every `n+1` tuple at this **particular** height can all be written down.

1. Either of the first two endpoints suffices by `2W₁−3` or `8W₂²−27`.
2. The arguments `Z₁,Z₂,Z₃` present are multiples of `L` by numbers with squares `1, 9/4, 27/8`. Any two give a nonzero polynomial by eliminating `L²`.
3. A pair `W_j,Z_{j+1}` with `j≥3` determines `L`. It gives a relation with any of the early arguments, or with another such pair. For example `8 Z₃² W_j² − 27 Z_{j+1}²` vanishes.
4. Without these configurations the subset contains at most the period, one early argument and one entry from each of the `n−2` groups starting at `W₃`, hence at most `n` entries. To see this last count when a pair is present, it occupies two positions but excludes all early arguments and every second pair.

All degrees are at most four and the coefficient bound `216` suffices. The triangular isolating relations and nearest-integer test also fit `H_n`. Hence one may invoke the rank-`n` assertion directly, giving `dist(t_n,ℤ) ≥ exp(−H_n^{e_n})` with `e_n = T^[c_*(n+1)] max(2n+1,c_*)`. The case `n=1` is immediate.

The integer procedure doubles precision until the bracket lies strictly between consecutive integers. It never evaluates the exponent or the auxiliary heights used in the proof. The geometric width bound at `p ≥ 8H_n^{e_n}` applies to the intermediate brackets by induction because the predicted error is below one. Each next argument is therefore at most `ceil(t_{n−1})+1 ≤ p`. This also rules out a premature abort at the certifying precision.

For the arrow conversion, put `M = max(2n+1,c_*)` and `q = c_*(n+1)`. The stated bit bound is dominated by `2↑⁷ (T^[q] M)`. The first `n+3` iterations of `T` from one pass `M`, since three suffice to exceed `c_*` and each additional iteration at least doubles the value. Of `(c_*+2)(n+1)` iterations at least `q` then remain for `n≥1`. Strict inequality after the seed suffices even at `n=1` because
\[
 T^{[q]}(M+1)\ \ge\ 2\uparrow^7\!\big(T^{[q]}M\big).
\]
This gives the nine-arrow bound. The ten-arrow version follows from `2↑¹⁰ 3 > 2(c_*+2)` and doubling at each increment of its right argument before one final application of nine arrows. At height zero the algorithm returns immediately. The runtime dependence on `n` is primitive recursive even with binary input.
