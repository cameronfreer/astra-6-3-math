# Names between all the finite singleton collapses and the limit singleton

In the ordinary-degree extension let A_n be the singleton at finite coordinate n with value 1, let B be the singleton at ω with value 1, and for 1≤m<ω let G_m be the singleton at 0 with value e_m=φ₁(I+m). These scalar parameters are available without any nonconstant field letters. Each e_m is legal for the completed coefficient rule: it is one base-I monomial with coefficient one. It is in the [first missing interval of the hereditary domain](First-gap-in-the-degrees.md).

At cutoff zero the respective ranks are T_n(2), H=T_ω(2)=φ₁(I·2), and e_m+1. The supremum in n of T_n(2) is E=φ₁(I+1). In fact the positive finite T_n are successive iterates of p↦I^p, so their increasing sequence from 2 has as supremum the first fixed point above I. Consequently, for every n and m,

    R(A_n) < R(G_m) < R(G_{m+1}) < R(B).

The [limit-coordinate equivalence](Limit-coordinate-reduction.md) identifies the candidate class at B with an intersection of finite-coordinate conditions. Substituting the supremum of the finite *ranks* for the rank of B would reverse its comparison with every G_m.

## Strict inequalities for proper collapse values

Take one parent, stage and level in the hierarchy with ordinary singleton tests. Write u_n, w_m, v for the corresponding least candidates for A_n, G_m, B, respectively, using (7). Suppose v is proper in the regular-point version with the reflection and cutoff hypotheses of the [candidate-set argument](Limit-coordinates-in-the-collapse.md). Then

    u_n < w_m < w_{m+1} < v  for all finite n and positive finite m.

To obtain an eligible point for G_m strictly below v, use downward promotion from v∈M_ω(1): e_m<H implies v∈M_0(e_m). At coordinate ω take G_m as the satisfied prefix and the empty tail. The consequent reflects M_0(e_m). The common cutoff and parameter argument supplies a G_m candidate below v, hence w_m<v. At w_{m+1} the coordinate-zero target e_{m+1} accepts G_m as a *tail*, since e_m+1≤e_{m+1}. Its consequent with empty prefix reflects M_0(e_m), yielding w_m<w_{m+1}. At w_m the same argument with tail A_n works since T_n(2)<e_m. The scalar class in the consequent is M_n(1), so u_n<w_m. All field constants used here lie in every hull. When the repair requires regular lower witnesses, that restriction is included in the reflected classes. The strict comparisons assume the proper upper value and those witness rules; the arithmetic inequalities on ranks hold independently.

## Admission in the single-parent term calculation

The same labels can be compared as actual finite keys in a specific modification of the [old singleton example](Label-repair.md). At N=1 use S=0†¹, parent π=ψ_S^ℓ(1) with ℓ(ω)=2, and form all children at stage 2. Use the rank comparison at a common parent and stage. In 3.31(6) permit field *values* in the ordinary degree sort of the [guard repair](Guard-repair.md), with their original strongly critical letters as field parameters. The coordinates and ordinary stages still obey their original bounds.

For A_n take d=n and c=ω. The forbidden open interval has no occupied point of that child, the lower prefix is empty and the tail at ω is empty. Its unit entry satisfies the head bound T_ω(2)·ω since ω−n=ω. For B use d=0: its entry 1 at ω is strictly below the parent value 2 there. For G_m take d=0; its tail at ω is empty and e_m<H<H·ω. Every child is a singleton. The parent uses a legal direct-root degree 2<I². Apart from the distinguished base, all the fields are closed ordinary arithmetic, including the high values e_m in the new sort. Their nonconstant coefficient sets are empty. The only parent stage needed for the strict stage bound is 1<2, and the fields and inherited direct stage 1 satisfy the same local hull check as in the original single-parent calculation. Thus a high field cutoff at ε(I) was the barrier to these particular intermediate children; it is absent in the specified two-sorted version. [Definitions 3.31(5)–(6)](https://arxiv.org/html/2311.12459v4#S3.Thmtheorem31)

Within this modified fragment the rank comparisons transfer to the corresponding ψ_Ω terms by the earlier-stage clause with stages equal to the respective children. The only possible exposed numerical stage parameters are 1 and 2, below each proper child under the elementary collapse bounds, and the three sorts of child lie below the same parent. This gives named countable comparisons under those assumptions. It neither proves that this interval had no other old names nor identifies the order type of the enlarged countable system. In particular it supplies a reason an order-cofinality argument based solely on the finite singleton family would fail after this particular enlargement.
