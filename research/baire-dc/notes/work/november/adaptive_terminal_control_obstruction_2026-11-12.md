# A compact side defeating adaptive controls with finite joint realization

This note gives one compact nowhere-dense terminal side which cannot be enlarged into any shared continuous reading supplied by the finite-joint-realization strategy. The control and its domain may be chosen after seeing this side. The assertion concerns that strategy, including all the exit-control tuples for which the earlier joint-realization theorem was proved. It does not assert failure for every conceivable Borel encoding, and it does not produce an old Cohen endpoint trapped in a meager set.

Use the bounded-head forcing P in the comparison model W, with its interpretation of the original UM head tree t. Let H_W be the full UM forcing of W. The same original head-tree name is used in both interpretations. For each n let d_t(n) be the least m at least n such that every length-n node has a length-m extension outside t. This is the old head name used in `full_um_head_endpoints.md` and `arbitrary_endpoint_preservation_2026-11-12.md`.

## One fixed diagonal function

Full H_W forces d_t eventually to dominate every W-function. A direct grafting proof chooses a spine in an allowed frozen cylinder and, along pairwise disjoint offshoots of that spine, adds finite bushes filling all extensions of a selected length-n node through level g(n). This can be done for every sufficiently large n in one compact countable side. The resulting frozen-front extension forces d_t(n)>g(n) for all those n.

On the other hand P is countable in W. Enumerate its conditions as p_j. For every pair (j,N), choose a distinct n at least N and an extension of p_j deciding d_t(n)=k. Define g(n)>max(k,n), and give all remaining coordinates values greater than n. This defines g in W. For each N, extensions forcing d_t(n)<g(n) for some n at least N are dense in P. Therefore

    P forces infinitely many n with d_t(n)<g(n),

whereas full H_W forces d_t(n)>=g(n) for every sufficiently large n.

The diagonal uses the particular old head name d_t. It does not replace it with an arbitrary name for a Cohen generic function.

In P define

    f(i) = min { n>=i : d_t(n)<g(n) }.

Every f(i) exists by the preceding density assertion.

## A compact side encoding finite witnesses

Let s_i be the binary word consisting of i zeroes followed by one. The cylinders [s_i] are pairwise disjoint and converge to the point 0^omega. Define

    K_f = {0^omega} union
          union over i of { s_i concatenated with u concatenated with 0^omega : u in 2^{f(i)} }.

For each i the displayed set inside [s_i] is finite. The only accumulation outside those separate finite pieces is 0^omega. Thus K_f is a nonempty countable compact set, hence nowhere dense. It is a legitimate P-name for a terminal UM side. Every point used in its definition is an original eventually-zero real, although the compact-set code depends on the new function f.

For any nonempty compact nowhere-dense S, define h_S(i) as the least positive k for which some extension of s_i by k additional bits has its cylinder disjoint from S. Nowhere density makes h_S(i) finite. This value is determined by a finite tree front of S.

If K_f is contained in S, then

    f(i) < h_S(i).

Indeed K_f meets every extension cylinder of s_i through relative length f(i). Consequently P forces, for every such enlargement S and every i,

    there exists n with i<=n<h_S(i) and d_t(n)<g(n).       (1)

The witness assertion in (1) concerns finitely many d_t-values once h_S(i) has been decided.

## The precise control class

Suppose a finite or countable control tuple Y has the following property on a P-cone. For every p in that cone there are p_0<=p, h in H_W, and a finite Cohen-product cylinder s such that:

* h<=p_0 when p_0 is viewed as a full UM condition;
* whenever h'<=h, a is an original head condition compatible with h', and v extends s in the control product, some P-condition below p_0 and a forces Y in [v].

An old joint deciding row may be used for a. Thus the property includes simultaneous realization of finitely many bits of any finite list of original head names. The exit-parity construction and its countable partition into controls satisfy this property, as proved in `joint_terminal_readings_2026-11-12.md`. The following argument needs only the stated property.

Let z be any original head name for a real. Suppose S=Phi(z,Y) is a shared continuous compact nowhere-dense reading. Precisely, assume P below p forces (z,Y) in a coded domain D and forces K_f contained in Phi(z,Y). In H_W times the independent control product, below the associated (h,s), assume (z,eta) lies in the same interpreted domain and Phi(z,eta) is compact nowhere dense. The map is continuous relative to that domain, with the finite-front certificates absolute in the relevant extensions. Standard Borel domain and continuous-map codes have this property. The control, z, Phi and D may all be chosen after K_f has been fixed.

These assumptions are contradictory.

## Proof of the obstruction

Use the finite-joint-realization property below p. In full H_W strengthen h to h_1 and choose N so that

    h_1 forces d_t(n)>=g(n) for all n>=N.

Fix i>=N. In the independent control product below (h_1,s), refine to decide the finite integer k=h_{Phi(z,eta)}(i). Relative continuity supplies a finite z-prefix and finite eta-cylinder certifying this value of k throughout D in that neighbourhood. Refine the full head further to the z-prefix. If k>i, also choose an original joint deciding-row condition a compatible with this full-head refinement which decides d_t(n)>=g(n) for every n in [i,k). This is possible because the full condition already forces these finitely many inequalities. Include the old z-prefix decision in that same row. If k<=i, no d_t-decisions are needed.

Although the entire function g is new over M, the finitely many numerical values used at this step form a finite tuple of integers. They may therefore be used in an original head deciding row for the original name d_t. No original name for the whole new function g is required.

Apply finite joint realization to a and the chosen eta-cylinder. The resulting P-condition lies below p, forces (z,Y) in D, and forces h_{Phi(z,Y)}(i)=k. It also forces that no n in [i,k) satisfies d_t(n)<g(n). This contradicts (1), which follows from the asserted containment K_f subset Phi(z,Y). The case k<=i contradicts (1) immediately because its interval is empty.

Thus K_f has no such local compact nowhere-dense enlargement, even when the control is selected adaptively for K_f. In particular none of the finite or countable exit-control tuples satisfying the stated joint-realization property can make the previously proved shared-continuous side criterion dense in all terminal UM conditions.

The statement applies to actual terminal conditions with side K_f. Every strengthening keeps K_f in its side, so an enlargement supplied by this strategy would contradict the theorem. This still leaves open a direct proof that old endpoint rows remain predense against K_f, and it leaves open a construction of an old endpoint which this side traps. No non-Knaster quotient is inferred here.

The coordinator independently reviewed this proof on 12 November 2026. The review checked that d_t is the same old head name in both interpretations, that the diagonal function belongs to W, that K_f is countable compact and nowhere dense, and that h_S(i) is decided by a finite front. It also checked the use of finite old numerical decisions for the new function g and the quantifiers allowing the control and domain to be chosen after K_f. The accepted conclusion is the obstruction to the stated adaptive comparison method.

The branching investigator supplied a further independent audit. It confirmed the full-UM grafting argument, the diagonal for the countable P, the compact coding and the finite transfer contradiction. Its suggested clarification that k measures additional bits after s_i has been incorporated. No endpoint-trapping or non-Knaster conclusion follows from this obstruction.
