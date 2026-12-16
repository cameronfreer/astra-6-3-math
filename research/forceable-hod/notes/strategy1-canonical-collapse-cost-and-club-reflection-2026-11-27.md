# Canonical collapse HODs, selfification cost, and a closure-club criterion

Date: 27 November 2026. Strategy 1 research note. This is a reduction of the original problem, not a solution. The final successor-scale estimate is an additional audit target.

The problem is whether a universe having a set-forcing extension satisfying V=HOD must have a set-forcing ground satisfying its own V=HOD. Throughout, V is in the forceable-HOD case. Let M denote its mantle.

## 1. Canonical downward-cofinal grounds

For an infinite ordinal theta, let K_theta be HOD in a Coll(omega,theta) extension of V. Use the usual collapse of theta onto omega, whose conditions are finite ordinal functions. Equivalently, inside V define

    x in K_theta iff 1_Coll(omega,theta) forces check(x) in HOD.

This is a uniformly first-order definable family. Weak homogeneity decides the displayed assertion even with the old set x as a parameter. Since the collapse is ordinal definable, its extension's HOD is contained in HOD^V, so the displayed definition captures the entire HOD and is independent of the selected generic.

If eta>=theta, the two consecutive collapses are equivalent to Coll(omega,eta). The second collapse is ordinal definable and homogeneous over the first extension. Thus K_eta is contained in K_theta.

If D is a ground of V and V=D[G] by P in D, choose theta above the D-size of P. The iteration P*Coll(omega,theta) is absorbed by Coll(omega,theta) over D. Consequently K_theta is contained in HOD^D, hence in D; this holds for all sufficiently large theta.

Hamkins--Yao Theorem 7 makes HOD in every forcing extension a ground of that extension. As K_theta is contained in V, the intermediate-model theorem then makes K_theta a ground of V. Hence the K_theta form a decreasing, downward-cofinal family of grounds and their intersection is M. Theorem 16 identifies M with generic HOD.

Source: J. D. Hamkins and B. Yao, The contingent HOD dichotomy, arXiv:2611.19573v1, Theorems 7 and 16 and Question 20, https://arxiv.org/html/2611.19573 . The cofinal collapse formulation also follows by the absorption argument in their proof of Theorem 16.

## 2. The cost is an internal ordinal, not merely an ambient cardinality

For a transitive model K in this multiverse, let c(K) be zero if K is self-HOD. Otherwise let c(K) be the least infinite K-cardinal mu for which a forcing with underlying set mu in K has a generic extension satisfying V=HOD. If a condition rather than the top forces the assertion, pass to that cone. Forceability and Choice ensure existence. Put c(theta)=c(K_theta). Relativizing this first-order assertion to the uniformly defined K_theta makes c a definable class function of V.

An ordinal presentation on mu has an order code q contained in mu x mu. A fixed constructible pairing converts it to a subset of mu. This pairing is available because an infinite K-cardinal is an L-cardinal. Thus q has rank at most mu+1, up to a fixed finite coding adjustment.

The following elementary lemma is the useful input. If P in K has underlying ordinal mu and some P-generic extension is self-HOD, then K=HOD_q^K, for q its order code. Indeed, for each old x choose a condition i<mu and an ordinal definition phi of x which i forces to be unique. Over K, x is the unique old y such that i forces phi(check(y),the specified ordinals). The forcing relation is definable from q; i is an ordinal. Thus every old x is OD from q. Applying this to all old sets gives the hereditary assertion.

In particular, if q is already OD in K, then K is self-HOD. This is the old-set OD-transfer argument: forcing belonging to HOD cannot turn an old non-OD set into an OD set.

## 3. Rank stabilization supplies the relevant club

For each ordinal alpha, let t(alpha) be the least theta for which

    K_theta intersect V_alpha = M intersect V_alpha.

It exists. For each x in the set V_alpha minus M, choose the least height excluding x from K_theta. Replacement bounds these heights, and the decreasing property of K_theta gives simultaneous exclusion at a sufficiently large height. The reverse inclusion holds at every height.

Let C be the class of infinite limit ordinals theta satisfying t(beta)<theta for every beta<theta, also closed under beta -> beta+omega if desired for coding conventions. C is a definable closed unbounded class, by the ordinary closure-point construction for a definable ordinal class function.

For theta in C,

    K_theta intersect V_theta = M intersect V_theta.

To verify this, put an arbitrary x of rank below theta in some V_beta with beta<theta, and use K_theta contained in K_t(beta).

Now suppose theta in C and c(theta)<theta. The order code q witnessing the cost belongs to K_theta intersect V_theta, and therefore to M. Since M is generic HOD throughout this multiverse, M is contained in HOD^{K_theta}. Thus q is OD in K_theta. Section 2 gives

    K_theta = HOD^{K_theta}.

This proves the closure-club criterion. It does not show that any such regressive-cost height exists.

## 4. Exact stationarity consequences; no class Fodor is used

Write S={theta:c(theta)<theta}.

* Any member of S intersect C supplies a self-HOD ground.
* If S intersect C is unbounded, the self-HOD K_theta are downward-cofinal among all grounds.
* It is enough that S meet every definable closed unbounded class (with the parameters used here). Intersecting C with a tail gives arbitrarily high witnesses. This is a definable-class stationarity hypothesis, not a theorem of ZFC asserting that S has it.
* For a set-sized reflection, let Theta be a limit point of C. If S intersect Theta is stationary in Theta, meaning that it meets every closed unbounded subset of that ordinal, then it meets C intersect Theta and each tail thereof. Regularity of Theta is not needed for this implication, since no pressing-down argument is used. Regular uncountable Theta would be needed for the usual Fodor alternative. A single such Theta yields a self-HOD ground and witnesses below every starting ground whose collapse-cofinality threshold is below Theta; unboundedly high witnesses are needed for a global cofinality conclusion.

Contrapositively, if V has no self-HOD ground, then

    c(theta) >= theta for every theta in C.

Mere unboundedness of S is insufficient: an unbounded class can avoid a club. Neither a top-model real generator nor a uniform definition of the K_theta by itself proves stationarity or regressivity of c.

## 5. Why this does not force a bedrock

The cost c(K) measures forcing above K that achieves self-HOD. It is not the density of the forcing presenting V over K. These two quantities must not be conflated. A self-HOD ground has cost zero even if the presentation of V over it is arbitrarily large. In particular, the existence of bottomless self-HOD examples in Hamkins--Yao Theorem 15 is compatible with a downward-cofinal family of cost-zero grounds. A conclusion that their total presentation densities were uniformly bounded would instead give a bedrock, and is a different assertion.

The criterion likewise supplies no contradiction merely from V=L[r]. That hypothesis bounds the complexity of the top-model generator, not the internal selfification costs of all deeper grounds. Any application to a particular bottomless L[r] example must verify the behavior of its costs or its specific canonical grounds; no such verification is claimed here.

## 6. Successor-scale calibration for V=L[r]

This additional bound is intended to show the gap left by the known size estimates. Fix one forcing over V achieving self-HOD, with a presentation on the V-cardinal sigma. For every sufficiently large infinite V-cardinal theta>=sigma,

    c(theta) < (theta^{+++})^V.

Here the inequality is between ordinals. It is not a regressive bound.

Proof. Let g be Coll(omega,theta)-generic and N=V[g]. A real s codes r and the collapse enumeration (use its order/equality relation on omega), so N=L[s]. Thus N satisfies GCH, omega_1^N=(theta^+)^V, and omega_2^N=(theta^{++})^V.

The ordinal-coded Vopenka forcing for s belongs to K_theta=HOD^N and has N-cardinality at most 2^{2^omega}, hence at most omega_2^N. Use codes for OD subsets of the reals, not those subsets themselves as presumed HOD elements. N is the extension of K_theta by the corresponding generic, since N=L[s].

The intermediate-model theorem presents V over K_theta by a complete subalgebra of the completion. The complete subalgebra itself need not have the size of the original forcing. Instead project the original dense forcing into that subalgebra; its image is dense and has N-cardinality at most omega_2^N. This image is a set in K_theta, hence in V. Coll(omega,theta) preserves cardinals above theta, so its V-cardinality is at most (theta^{++})^V.

Compose this dense presentation with a K_theta-name for the fixed selfifying V-forcing on sigma. After deciding each second-coordinate ordinal name, pairs (b,check(xi)), xi<sigma, give a dense presentation whose V-cardinality is at most (theta^{++})^V. Its internal K_theta-cardinality mu therefore satisfies mu<(theta^{+++})^V: an internal bijection is still a bijection in V. The composed forcing is a selfifying forcing over K_theta, proving the bound.

Together with Section 4, a hypothetical counterexample of the form L[r] would have

    theta <= c(theta) < (theta^{+++})^V

at sufficiently large V-cardinal closure points. The interval is nonempty. No reflection argument in this note turns the upper bound into c(theta)<theta.

## 7. Current boundary

The source inputs and the closure-club reduction are separated from the unresolved implication. The remaining positive task is to force or reflect a genuinely regressive cost bound at a closure height, or to find another reason that a canonical collapse HOD is self-HOD. The mere existence of a fixed set parameter for V and the successor-scale Vopenka bound do not do this. This note does not classify the previously constructed omega-limit algebra, and no game-theoretic Cohen equivalence is used.
