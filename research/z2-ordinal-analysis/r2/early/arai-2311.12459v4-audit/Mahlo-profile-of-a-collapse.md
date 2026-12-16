# The finite label determines the Mahlo degrees at its proper collapse

Fix a stage a, a positive stability level i and one of the repaired hierarchies with the [total tail test](Total-degree-projections.md). Use ordinary scalar queries and initial-seed hulls with the [ordinary constituent and compression properties](Finite-Mahlo-profiles.md). Keep the same universe of finite test labels throughout. Write M_c(ξ) for the class Mhᵃ_{i,c}(ξ). Let v be the least actual candidate for ψᶠ_{i,π}(a) in equation (7), so v<π, and write A=C_a(v). Assume v is uncountably regular with the finitary hull bounds below, or that the chosen reflection operation supplies the smaller hull-cutoff witnesses used in the upper-bound argument. If regularity is an eligibility condition it is included in the base class of the recursion. [Arai, Definition 3.8](https://arxiv.org/html/2311.12459v4#S3.Thmtheorem8)

For every coordinate c<I and ordinary scalar ξ in the declared degree domain,

    v∈M_c(ξ)    iff    c,ξ∈A and ξ<R_c(f).

Compute the suffix rank from right to left. An empty suffix has rank zero. At the last occupied position e the rank is f(e)+1. At a queried or occupied d below the next occupied position e it is f(d)+T_{e−d}(R_e(f)), where an unoccupied f(d) counts as zero. The T operations are the positive shifted Veblen functions of the rank construction. A finite label g passes the tail test against ξ iff R_c(g)≤ξ. The strict inequality in the point-membership formula is essential.

## Degrees below the rank

This implication works at any eligible w satisfying the finite label with its field and a in C_a(w). Work in the ordinary compression of that hull onto an initial ordinal interval. It preserves forward ranks. At the terminal coordinate e, satisfaction at f(e) and downward monotonicity give every degree below f(e)+1. For a queried c with nonempty suffix, descend along the finite list of occupied coordinates at or above c, inserting c itself if necessary.

Suppose every degree below r=R_e(f) is accepted at e in this compression. Here r≥2. Take d preceding e in the list and let x=f(d), or zero if absent. At an occupied d the label supplies membership at x. For each 1≤z<r use [promotion, equation (4)](Successor-coordinate-reduction.md) with the accepted degree z at e. It gives every degree below x+T_{e−d}(z+1) at d. The unoccupied-d version needs no premise at zero. When r is a successor, take z=r−1. At a limit r the indicated endpoints have supremum x+T_{e−d}(r) by continuity of addition in its right argument and normality of the shift. Compression matters here: every smaller z in the compressed interval represents an available query, even when the original hull is bounded below the uncompressed limit r. This gives precisely the required lower interval at d. An empty suffix asks for no lower implication.

## Why the endpoint fails

At the proper least candidate v the prefix of f below any c is already satisfied. If c,ξ∈A and ξ≥R_c(f), the suffix of f passes the test at c. Membership of v at ξ would therefore imply reflection at v of the whole finite-label class Mhᵃ_{i,0}(f), using that prefix and suffix in 3.8(2). This also works for an empty prefix or suffix, with the specified base-class convention.

At uncountably regular v the set of η<v satisfying C_a(η)∩v⊆η contains a club. In fact each C_a(η) has size at most max(ℵ₀,|η|), so its intersection with v is bounded there; take limit closure points of the function of these bounds and use continuity of the increasing hulls. All of π,a and the finitely many field elements are available on a tail below v, since their generations over the initial seed v use only finitely many seed elements. Stationarity thus gives η<v in the same finite-label class, meeting that tail and club. By monotonicity C_a(η)⊆A; as A∩π⊆v, it follows that C_a(η)∩π⊆η. Hence η satisfies every condition of (7) for the same parent, stage and label, contradicting minimality. The cutoff-witness variant uses exactly the same smaller-witness property. Finally, unavailable c or ξ fail the explicit hull condition in 3.8(2).

Thus the same-stage, same-level scalar queries at a proper point reduce to its finite generating label and the hull tests. At coordinates beyond the last entry even degree zero fails, while the empty finite label still denotes the base class by convention. The proof assumes a proper witness and the stated hull and reflection properties. Neither the existence of every required witness nor the upper and lower proof-ordinal bounds follows from it.
