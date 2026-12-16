# Strict label descent can give the fallback at every later stage

This example uses the original one-stage semantics in (7). It requires neither a Mostowski image operation nor any high-degree inverse. Take N=1, U=0†¹<I in the intended shrewd interpretation, t=1, and singleton labels m(0)=U+1 and f(0)=U. Both fields are generated in every stage hull from 0 and the dagger. Let ρ=ψᵐ_{1,U}(t) be proper, as supplied at the direct root by the intended root nonemptiness statement. Then, with (7) as written,

    ψᶠ_{1,ρ}(s) = ρ    at every later stage s>t in the domain.

The ranks decrease from U+2 to U+1, and the two labels also compare in the decreasing direction under the printed same-coordinate test. The obstruction is the use of the *new* stage for both the Mahlo class and the cutoff. [Arai, Definition 3.8](https://arxiv.org/html/2311.12459v4#S3.Thmtheorem8) · [Lemma 3.19 on direct roots](https://arxiv.org/html/2311.12459v4#S3.Thmtheorem19)

## What the small degrees require

Abbreviate membership at coordinate zero, level 1 and stage a by Mᵃ(x). For x<I a nonzero degree is a single base-I unit monomial with coefficient x. Its principal tail is 1, whose inverse at any positive distance is zero. Thus an active entry beyond zero cannot pass the printed test. All positive u<x are legal singleton values. Besides the stage, hull and common base tests, Mᵃ(x) requires the base class to be stationary and requires Mᵃ(u) stationary below the tested point for each positive u<x available there. This is true also for zero with the list of positive tests empty. [Arai, Definitions 3.2–3.4](https://arxiv.org/html/2311.12459v4#S3.Thmtheorem2)

For any t≤s, at any tested limit point w with t and u∈C_t(w), u<I, membership in Mˢ(u) implies membership in Mᵗ(u). Induct on u. For each old available positive v<u the new clause gives stationarity of Mˢ(v) since C_t(w)⊆C_s(w). On a tail below w, t and v are in C_t(η) by finite generation, and the induction hypothesis gives Mᵗ(v) there. Removing a bounded initial part of a stationary set preserves stationarity even at singular limits: every club restricted to a final tail is still club. The base test is the same. This proves the implication including u=0. Unlike the general injection theorem, this direction uses no regularity.

## Why every candidate fails

For η≤ρ the old root cutoff gives C_t(η)∩U⊆ρ. Suppose ρ∈C_s(η) and η∈Mˢ(ρ). Then η∈Mᵗ(U). Indeed each old available positive u<U belongs to C_s(η) and is <ρ, so the source class asks for stationarity of Mˢ(u). Apply the preceding transfer on a tail to get stationarity of Mᵗ(u). The common base is stationary by the same source premise; U and the finite t are in every old hull.

Now suppose σ<ρ were a candidate for the displayed later collapse. It would satisfy σ∈Mˢ(U), with ρ∈C_s(σ) and C_s(σ)∩ρ⊆σ. We show σ∈Mᵗ(U+1). For old degrees u<U use Mˢ(U) and downward stage transfer on the parameter tail as before. For the additional old degree u=U, use the **new** degree ρ<U in C_s(σ). Mˢ(U) gives stationarity of Mˢ(ρ) below σ. The preceding paragraph converts that into stationarity of Mᵗ(U) there. Thus every old test for U+1 succeeds, including the common base test. All its field data are available.

Finally C_t(σ)∩U⊆ρ by the old root cutoff and this intersection is in σ by the proposed child's cutoff and stage monotonicity. Therefore σ itself is a candidate for ψᵐ_{1,U}(t), below its least candidate ρ. This contradiction proves the fallback claim. It does not rely on a stationary set meeting an arbitrary second club at a singular point.

## The corresponding repaired move

In the revised regular-point interpretation keep t as the local Mahlo stage and advance only the outer generating stage. At ρ, membership in Mᵗ(U+1) directly reflects the singleton f(0)=U. Intersect its stationary class below regular ρ with the outer cutoff club and the finite parameter tails. For example s=t+1 makes s and ρ available on a tail, since the root is now an earlier operation with all its parameters available. This produces a proper child with the same label that gave the fallback in the one-stage interpretation. The list-free selector uses the same argument with an outer stage that retains the required finite structural data. [Two-stage selector](Selector-stages.md)

The example tests a proposed general replacement of the failed label comparator by strict rank descent. It is **not** a counterexample to the full statement of 5.8 on its own: these labels are not its special guards, and the singleton parent at position zero cannot supply d<c in 3.31(6). The original semantic operation (7), in contrast, is expressly defined on these labels. The distinction prevents this counterexample from being misapplied to the syntactic lemma.
