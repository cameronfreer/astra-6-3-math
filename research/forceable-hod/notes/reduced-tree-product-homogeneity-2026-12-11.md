# Cone isomorphisms for the reduced tree product

This computes the internal HOD of the ground at the jump in [the example with free Souslin trees](collapse-ground-limit-density-2026-12-11.md). The proof uses coherence of clubs in the constructible ground. It does not infer homogeneity from strategic closure.

## Proposition

Work in \(L\). Let \(\kappa_n\) be increasing uncountable regular cardinals with \(\lambda_n=\kappa_n^+<\kappa_{n+1}\), and \(\theta=\sup_n\lambda_n\). Let \(T_n\) be normal trees of height \(\lambda_n\) with levels of size at most \(\kappa_n\), no cofinal branches, and upper bounds for all increasing chains of length less than \(\kappa_n\). Assume every node extends to every higher level. Let

\[
 R=\prod_{n<\omega}T_n/\mathrm{Fin},
\]

where stronger means extending in all but finitely many coordinates, and eventual equality is identified. **Any two cones of \(R\) have isomorphic dense suborders.** Thus for \(H\) generic for \(R\) over \(L\), \(\mathrm{HOD}^{L[H]}=L\). Freeness, used to identify the collapse ground in the example, is unnecessary for this part.

## Level bijections

Fix rectangles \(p,q\) representing the two conditions. Use \(2^\theta=\theta^+\) to list all members of \(\prod_n\lambda_n\) as \(\langle g_\alpha:\alpha<\theta^+\rangle\), allowing repetitions. Take a Jensen square sequence \(\langle C_\alpha:\alpha<\theta^+,\ \alpha\text{ a nonzero limit}\rangle\) in \(L\). Thus \(C_\alpha\) is club in \(\alpha\), has order type at most \(\theta\), and \(C_\beta=C_\alpha\cap\beta\) whenever \(\beta\) is a nonzero limit point of \(C_\alpha\). See [Squares and uncountably singularized cardinals, introduction](https://sites.math.rutgers.edu/~ds2005/sing.pdf) for the square principle in \(L\). Write \(S_\alpha=\operatorname{acc}(C_\alpha)\), using nonzero limit points below \(\alpha\).

For \(\alpha<\theta^+\) choose \(h_\alpha\in\prod_n\lambda_n\) with \(h_\alpha(n)>g_\alpha(n)\) and above the heights of \(p_n,q_n\). Choose bijections \(e_{\alpha,n}\) from the level of height \(h_\alpha(n)\) above \(p_n\) to the corresponding level above \(q_n\).

Say that a later pair of height and bijection respects an earlier one at \(n\) if the later height is strictly greater and taking a predecessor at the earlier height commutes with the two bijections. This relation is transitive and holds for the inverse bijections as well. Require the following.

1. For every \(\beta<\alpha\), the data at \(\alpha\) respect those at \(\beta\) for all sufficiently large \(n\). The bound can depend on the pair.
2. For \(\alpha\) a nonzero limit with \(\operatorname{otp}(C_\alpha)<\kappa_n\), the data at \(\alpha\) respect those at **every** \(\beta\in S_\alpha\) at that coordinate \(n\).

### Choosing which predecessors to respect

At stage \(\alpha\) and coordinate \(n\), the mandatory indices in (2), if any, are already mutually coherent. Indeed if \(\beta<\gamma\) are both in \(S_\alpha\), then \(\beta\in S_\gamma\) and \(\operatorname{otp}(C_\gamma)<\kappa_n\) by square coherence. Thus (2) at \(\gamma\) applies. There are fewer than \(\kappa_n\) mandatory indices.

At a successor require the immediate predecessor at every coordinate. At zero require none. At a limit of uncountable cofinality the mandatory indices suffice, since \(S_\alpha\) is cofinal and \(\operatorname{otp}(C_\alpha)<\theta\). Equality with \(\theta\) is impossible here since \(\operatorname{cf}\theta=\omega\). For all sufficiently large \(n\) the entire cofinal set is therefore mandatory.

At a limit of countable cofinality with \(S_\alpha\) cofinal and \(\operatorname{otp}(C_\alpha)<\theta\), the very same argument works. Two other cases remain.

* If \(\operatorname{otp}(C_\alpha)=\theta\), there are no mandatory indices at any \(n\). Take an increasing cofinal \(\omega\)-sequence in \(\alpha\). At \(n\) require the longest initial segment of length at most \(n\) whose members are mutually coherent at \(n\). Its length tends to infinity by the finitely many applications of (1) needed for any fixed finite segment.
* If \(\operatorname{otp}(C_\alpha)<\theta\) and \(S_\alpha\) is bounded, it is either empty or has a largest element \(\gamma\), by closedness. Take an increasing cofinal \(\omega\)-sequence above this maximum if present. Make the same finite choice, additionally requiring that all chosen members respect \(\gamma\) at \(n\) when it exists. The length still tends to infinity. Where the mandatory indices are present, coherence with their maximum gives coherence with them all.

In each case the required indices form a mutually coherent chain of size less than \(\kappa_n\). For every earlier \(\beta<\alpha\), either \(\beta\) itself is required eventually, or some fixed later predecessor is required eventually and respects \(\beta\) eventually. Transitivity gives (1).

### Extending the chosen bijections

Fix \(n\). Choose a level \(\rho<\lambda_n\) strictly above all required earlier heights and the heights of the two roots. Each compatible thread through the specified earlier levels above one root has an extension to level \(\rho\), by the closure and normality assumptions. The inverses of the earlier bijections commute with predecessors too, so the two collections of such threads are in bijection. With no required levels there is just the empty thread on each side.

Every node has \(\kappa_n\) distinct extensions at some common higher level. Indeed every cone splits, since otherwise it yields a cofinal branch. Continue along one side of successive splits for \(\kappa_n\) steps, using closure at intermediate limits. The unused sides form an antichain of size \(\kappa_n\) and can be extended to a common level by regularity of \(\lambda_n\) and normality. There are at most \(\kappa_n\) nodes at \(\rho\), so one level \(h_\alpha(n)>\max(\rho,g_\alpha(n))\) works for all of them.

Every earlier thread therefore has exactly \(\kappa_n\) extensions on this level, by the width bound. Match these extensions by an arbitrary bijection for each corresponding pair of threads. Their union is the required \(e_{\alpha,n}\). This completes the recursion in \(L\).

## Passing to the reduced product

The classes having a representative on some common vector of levels \(h_\alpha\) above \(p\) are dense below \([p]\). First repair any finitely many exceptions to lying above \(p\), then use the list \(g_\alpha\) to dominate the vector of heights everywhere and apply normality. The index \(\alpha\) is unique because the heights increase strictly modulo finite. On this dense suborder apply \(e_{\alpha,n}\) at each coordinate. The map is independent of finite changes, bijective onto the corresponding dense suborder above \(q\), and preserves and reflects the order by (1).

Thus conditions cannot force contrary answers to a statement with only old parameters. Membership of each ordinal in an OD set of ordinals is decided by the top condition, so all such sets are in \(L\). Coding hereditarily OD objects and using \(L\subseteq\mathrm{HOD}^{L[H]}\) gives the equality claimed.

In the example the collapse ground \(K_\theta\) is exactly \(E=L[H]\), strictly larger than \(L\). It follows that \(K_\theta\) fails \(V=\mathrm{HOD}\) internally even though every \(K_\nu\) for infinite \(\nu<\theta\) satisfies it. Both \(V\) and \(L\) are self-HOD in this example. This separates the limit step from the original existence question.

## The remaining forcings distinguish the traces

Let \(P\) denote the original full product in the example. In \(E\), take the orbit \(\mathcal T\) of \(H\) under the constructible automorphisms of the Boolean completion of \(R\), identifying filters with their Boolean extensions. Then

\[
 |\mathcal T|^E\ \geq\ (\theta^+)^E .
\]

Indeed \(\mathcal T\) is OD in \(E\), being exactly the collection of generics for this algebra over \(L\) generating \(E\), by the [cone isomorphism argument](rigid-initial-factor-2026-12-11.md). If its size were at most \(\theta\), the set of least points separating pairs of members under a constructible well-order would be OD in \(E\) and of size at most \(\theta\). This set belongs to \(L=\mathrm{HOD}^E\), and has a constructible enumeration of length at most \(\theta\) because \((\theta^+)^E=(\theta^+)^L\). Code the restriction of \(H\) to these points by a subset of \(\theta\). This code is constructible by agreement on subsets of \(\theta\). The unique member of \(\mathcal T\) with that restriction is then OD in \(E\), contradicting \(H\notin L\).

For \(F\in\mathcal T\) form the quotient \(Q_F=P/F\) from the reduced-product projection. For distinct \(F,F'\in\mathcal T\), **no nonzero principal parts of the Boolean completions of \(Q_F\) and \(Q_{F'}\) are isomorphic in \(E\)**. The same holds with the collapse of \(\theta\) appended to each quotient.

Otherwise a generic over \(E\) on one common cone yields a single extension containing two full-product generics over \(L\) inducing distinct traces \(F,F'\). In the case without the collapse the unique branch property at every coordinate already contradicts this. In the case with the collapse this contradicts the [diagonal argument in §5](collapse-ground-limit-density-2026-12-11.md), which works for every full-product generic over \(L\) followed by the collapse.

Thus in this example the symmetries of the reduced product are plentiful, and every change of the actual reduced trace forces a change of the remaining forcing even up to isomorphism of cones. In particular the [nonlifting obstruction](simultaneous-liftable-symmetries-2026-12-11.md) occurs at an actual canonical collapse ground. The argument uses the requirement of a full-product lift. It does not follow just from homogeneity of the reduced product.
