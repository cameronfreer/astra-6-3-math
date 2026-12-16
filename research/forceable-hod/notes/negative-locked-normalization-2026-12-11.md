# Synchronizing lower labels by excluding later exceptional cylinders

This is a local lemma for the negative construction. It separates the order on actual forcing conditions from the data needed to copy a limit label. It does not by itself construct the class preparation. In particular the lemma assumes the earlier labels, the admissible trees, and the previous exceptions are available when a fresh synchronized top is added.

## 1. Setting

Use an interval of regular cardinals \(\langle\kappa_i:i\in I\rangle\) enumerated in increasing order. At a limit index \(\beta\) put \(\theta_\beta=\sup_{i<\beta}\kappa_i\), \(\kappa_\beta=\theta_\beta^+\), assumed regular with \(2^{\theta_\beta}=\kappa_\beta\). There is no direct predecessor of \(\beta\). Write \(B\) for the limit indices at which a trace is assembled. At adjacent indices \(i,i+1\), each tree at \(i\) has a certificate that its upper input has an indicated initial segment. The upper tree's stem extends this certificate. Strengthening the upper coordinate while leaving lower coordinates alone is legal. Use the trees and stage conventions of [the regular coder](negative-regular-binary-coder-2026-12-11.md).

A rectangle's actual order is coordinatewise inclusion. Say \(p\le^* q\) over an interval ending at \(\beta\) if inclusion holds on some final segment of that interval. When grafting a new tail onto an older prefix choose its first index to be a successor. The boundary certificate is preserved if the new tree there lies inside the previous one. At internal limit cuts higher than the changeover, a bounded change of predecessor coordinates leaves every eventual-order witness intact.

### Locks

At each \(\beta\in B\), an increasing sequence of heights \(h_{\beta,t}<\kappa_\beta\) is available, including the initial height zero. At some of the heights there is one distinguished exceptional node \(e_{\beta,t}\) of that height. At height \(h_{\beta,t}\), every binary node \(s\) has an associated lower rectangle \(r^\beta_t(s)\) on the indices below \(\beta\). Along each path these labels are decreasing in the actual eventual order.

An underlying tree \(T\) at \(\beta\) can be registered at a birth time \(b\), with one common stem extending \(u\) of length \(h_{\beta,b}\). A descriptor \(D=(T,b,u)\) at exposure \(t\ge b\) stands for the region

\[
 [D]_t=[T]\setminus
 \bigcup\{[e_{\beta,j}]: b<j\le t,\ e_{\beta,j}\text{ exists}\}.
\]

Keep the certificate for \(T\). Interpreting this region as the union of the basic restrictions of \(T\) through the good nodes at height \(h_{\beta,t}\) gives an ordinary forcing region. If it is nonempty, it has a dense presentation by genuine conditions within its good basic pieces. This statement concerns a single coordinate. It does not assert that every arbitrary simultaneous strengthening of unboundedly many coordinates preserves admissibility of a rectangle.

As long as the exposure vector \(H\) is bounded coordinatewise below the respective \(\kappa_\alpha\)'s, let \(F_H\) raise exposures to their indicated values without changing the raw descriptors. The operation leaves nonlimit coordinates unchanged. Only use it on descriptors for which the indicated exposures are legal. For \(H\le H'\) it has the identities

\[
 F_{H'}F_H=F_{H'},\qquad
 F_H(p\restriction J)=F_H(p)\restriction J,\qquad
 F_H(p\restriction c\,{}^\frown q\restriction[c,\beta))
 =F_H(p)\restriction c\,{}^\frown F_H(q)\restriction[c,\beta).
\]

Subscripts on \(F\) are tacitly restricted to the relevant indices. These identities are literal for descriptor presentations. In particular equality of raw descriptors on a tail becomes equality of actual regions there after raising to a common exposure vector. Inclusion of two actual regions at old exposures alone need not be preserved by simultaneously raising both exposures. An exceptional node can pass through an old region while the replacement is newly registered there. All comparisons to an old checkpoint below are to its **old actual regions**.

## 2. Keeping the regions nonempty

At \(\kappa=\theta^+\), each tree \(T\) as in the regular coder has \(\kappa\) different nodes at some bounded height above its stem. One proof splits through \(\theta\) binary choices in batches of lengths cofinal in \(\theta\). At any proper stage with \(<\theta\) choices, there are \(<\theta\) nodes if \(\theta\) is strong limit. Across all proper stages there are at most \(\theta\) chosen nodes, hence their heights are bounded in \(\kappa\). At the limit there are \(2^\theta=\kappa\) paths. The same count works under \(2^{<\theta}\le\theta\). Extend the paths to the common bound. Denote some witnessing height by \(m(T)\).

Require every later exceptional node through the birth stem to have length greater than \(m(T)\). Then each later exception removes at most one node's worth of possibilities at that witnessing height. At any proper exposure there have been fewer than \(\kappa\) exceptions, so a whole basic piece of \(T\) survives. This is also true at every proper limit of exposures.

There is a useful local forcing for such requirements. A stem is an initial sequence of increasing heights and optional exceptional nodes of length \(<\kappa\). It may be supplemented by fewer than \(\kappa\) pairs \((h,f)\), where \(h<\kappa\) and \(f:{}^h2\to\kappa\). Any new exception \(e\) after a pair was imposed must have length greater than both \(h\) and \(f(e\restriction h)\). A family of trees indexed by birth stems of length \(h\), with \(\le\theta\) trees per stem, requires only one such function. Use the supremum of the witnessing heights at each stem. For a prescribed full path one can always choose a sufficiently long initial segment meeting all currently imposed requirements.

For this local order, with only the indicated side requirements, unions of descending plays of length \(<\kappa\) are allowed. Two conditions with the same stem merge by union of their side sets. Thus the order is \(\kappa^+\)-cc when \(\kappa^{<\kappa}=\kappa\). Even if individual functions have size \(\kappa\), the final sequence of markers determines the generic filter. A condition belongs precisely when its stem is initial in that sequence and its side requirements hold at every subsequent exception. Indeed this makes it compatible with every condition in the filter by merging side sets at the longer stem. These are facts about the local order. Extra simultaneous consistency requirements at larger coordinates need separate projection or amalgamation arguments.

## 3. An invariant at an old stage

At the old stage take a vector \(H\) of the latest times so far. For each upper label \(d=r^\beta_t(s)\) under discussion make the following assumptions.

1. Every internal limit component \(d_\alpha\) on the indicated tail is a registered lock. Exposures used by old labels are at most \(H\) and all their copies to \(H\) are nonempty.
2. The raw descriptor list of \(d\restriction\alpha\) is equal modulo a bounded initial segment of \(\alpha\) to that of \(r^\alpha_b(u)\), where \((T,b,u)\) is the descriptor at \(\alpha\).
3. For any path extending a birth node and avoiding subsequent exceptions through time \(v\), the raw list of the label at \(v\) is equal modulo bounded to that at birth. In particular this holds when labels are copied literally on such paths. Bounded repairs are also allowed if this property is checked at limit stages.

It follows that, for every internal \(\alpha\) as in (1) and every path \(w\in [d_\alpha]_{H_\alpha}\), we have

\[
 F_H(d)\restriction\alpha\ \le^*\
 r^\alpha_{H_\alpha}(w\restriction h_{\alpha,H_\alpha}).
\tag{A}
\]

Indeed the right side and the left have eventually the same descriptors. The left's exposures dominate the right's, giving actual inclusion. This direction of inclusion is useful when registering a fresh exception. It is different from the direction of a membership witness for an original lifted condition.

For a public rectangle the usual membership witness at an internal limit \(\alpha\) is a label \(r^\alpha_t(s)\le^*p\restriction\alpha\), where the actual upper region forces that earlier history. It suffices more generally that each possible path has such a witness, possibly different on different basic pieces. If the earlier exposure vector in a synchronized frame is the common vector for all labels in that frame, the right side of (A) is actually equal to the left on a tail. Thus all the ordinary newly copied labels will have the required public witnesses. Without synchronization the one-sided inclusion (A) does not itself give a public witness.

## 4. Normalizing a single actual request

Let \(p\) be a lifted rectangle on \([n,\delta)\) with public witnesses as above, including a prescribed top witness \(r^\delta_t(s)\le^*p\) chosen by the upper coordinate. Suppose the witnesses have already been exposed by \(H\). We seek a strengthening whose choices at the old top of each internal limit tree permit a fresh, synchronized exception with the specified lower projection.

There is a preliminary coordinatewise strengthening \(P\le p\) with the following property. At every internal limit \(\alpha\in(n,\delta)\), one can take a genuine basic tree below \(P_\alpha\) through an old last height \(h_{\alpha,H_\alpha}\), with prefix \(s_\alpha\), satisfying

\[
 P\restriction[n,\alpha)\ \le^*\ r^\alpha_{H_\alpha}(s_\alpha).
\tag{B}
\]

If the upper coordinate at \(\delta\) is part of the actual request, choose a genuine restriction deciding its old last height first. For this choice the old last label is eventually stronger than the specified witness. The same conclusion (B) will hold there too.

**Proof by decreasing endpoints.** Start at \(b=\delta\) and use its old last label \(d\). Choose a successor \(c\) with \(n\le c<b\) above the exception bound for \(d\le^*p\restriction[n,b)\), and above the lower bound on the normalized tail of \(d\). Replace the interval \([c,b)\) by \(F_H(d)\) there. This is a strengthening. Every internal limit \(\alpha\) of that interval satisfies (B) by (A), regardless of what happens before \(c\). The new interval also establishes (B) at \(b\).

It remains only to handle the shorter prefix ending at \(c\). When the current endpoint is a successor, retain its last coordinate and peel it off. Whenever the endpoint is now a limit \(b>n\), choose one path of its current region and restrict to a genuine basic piece through the old last height, deciding \(s_b\). The public witness at \(b\), followed by monotonicity of the labels, gives \(d=r^b_{H_b}(s_b)\le^*p\restriction[n,b)\). Repeat the preceding graft. The as yet untreated initial part of \(p\) has been unchanged, so its witnesses are still available. When there are no more coordinates, stop. This recursion terminates after finitely many decreases of the ordinal endpoint. No cofinality assumption on \(\delta\) or on the shorter limits was used.

At any internal limit \(\alpha\) in a copied interval now choose one basic piece as specified in (B). There is no requirement of a common physical height for these choices at different cardinals. They are made for one actual request. The resulting simultaneous strengthening retains the inequalities (B). It need not yet be a public rectangle. Its next use is to register the new synchronized exceptions.

## 5. The fresh synchronized response

Suppose the new frame permits one actual exception in each relevant limit coordinate, with arbitrary sufficiently long heights subject to the old side bounds of §2. Choose such a node \(e_\alpha\) in the basic piece just obtained. It may be chosen a splitting node by lengthening along a path through the finitely or set-many old side bounds, then continuing to a split. Let \(R_\alpha\) be that genuine tree restricted to \(e_\alpha\), newly registered with birth \(e_\alpha\). At nonlimit coordinates keep the prepared conditions, or further restrict them in a certificate-preserving way. At each \(\alpha\) declare the new exceptional label on \([n,\alpha)\) to be exactly \(R\restriction[n,\alpha)\). This is noncircular since the inputs to a lower label have already been determined. It extends the old last label eventually by (B). Any earlier synchronized checkpoint whose actual projection was extended by \(p\) on \([n,\alpha)\) is extended exactly there.

When a full lower label below \(n\) is also needed, take the earlier required baseline up to \(n\) provided the coordinate at \(n\) strengthens its old coordinate there. This is automatic when there is one prior checkpoint on the chosen path and the original request extends it on \([n,\alpha)\). The initial case can use tops below \(n\). Membership and agreement across the boundary require the same certificate check as for any graft. At \(n\) itself, if \(n\) is a limit and its lower label has requirements independent of this play, no lower projection of \(p\) is specified and those requirements must be handled separately.

Each newly assigned exceptional label is now normalized on its whole active interval. For each lower limit the indicated lower projection agrees literally there with the appropriate birth label, and the earlier part omitted by this equality is bounded. Give every ordinary label the common new exposures using \(F\) and copy its previous raw list wherever no repair is necessary. Since every ordinary copied lock excludes its newly traversed exception, its possible paths see the ordinary label one level down. With synchronized exposures the raw equality in (A) is actual equality modulo bounded. This proves public admissibility of the copies and the actual response, provided older repaired labels satisfy the invariant of §3.

One must distinguish actual and ordinary cases. A genuine response may enter a new exceptional cylinder, while an ordinary copied lock excludes that cylinder. The response is contained in the **old** region. It is in general disjoint from the new exposed copy of that region.

## 6. Limits of controlled histories

The following observations apply to a run of length \(\zeta<\kappa_n\) along which actual checkpoint rectangles descend exactly on \([n,\delta)\). They concern also histories outside the selected actual branch whenever the same exact descent has been arranged there.

At a nonlimit coordinate use the intersection convention of the regular coding step. At a limit coordinate \(\alpha>n\), consider the descriptors along this particular history.

* If the descriptor is eventually fixed, its copy at the supremum of the old exposures remains nonempty by §2. The lower projection must still agree modulo bounded with the indicated old birth label. This follows when the lower raw lists have likewise stabilized modulo a **common** bounded error, or are obtained by literal copying from a fixed time. Pointwise bounded errors with no common bound do not imply it.
* If the descriptor is renewed cofinally often by genuine restrictions, assume the corresponding birth stems are increasing in length and cofinal in the supremum of old local heights. Their union \(s\) gives the limiting node. The underlying trees, on the common history certified by the upper coordinate, have an intersection tree \(T_\infty\). It lies below the actual old checkpoint regions if every later renewal was inside those regions. If all the chosen stems were splitting, \(s\) is a splitting node of the intersection by the splitting closure of those trees. Register the limit tree at \(s\) and use the actual lower limit projection as the new label at \(s\), when this projection is unambiguously determined and extends the old labels eventually. Along a single genuine synchronized stream this follows from the equality in §5 at cofinally many steps. The equality is on the same fixed suffix at every step.

For a way to make underlying intersection trees unambiguous, suppose every earlier birth height has at most \(\theta_\alpha\) templates per stem, available at the time a new genuine activation is chosen. At each genuine activation refine its tree so that, for each earlier template \(T\), its selected basic piece either lies in \(T\) or has a cylinder disjoint from \([T]\). Only templates whose birth stem is on the selected route need treatment. Process earlier heights in order, first lengthening to their height, then treating the \(\le\theta_\alpha\) templates at that particular stem. If the current basic piece is not contained in \(T\), a node witnessing this gives the disjoint cylinder. At limits of the process take unions of the nodes inside the tree. This uses fewer than \(\kappa_\alpha\) steps. Finally satisfy the old side bounds and lengthen to a split.

Now two cofinal sequences of genuine activations yielding the same limiting stem \(s\) have the same intersection. Each sufficiently late piece in either sequence must be below each fixed earlier template of the other sequence, since it shares a node with that template on the route to \(s\). Thus the intersections coincide by both inclusions. This argument controls the tree. It does not by itself prove that two competing sequences prescribe the same lower projection. For that stronger assertion one needs exact projection agreement on a common suffix, or enough information in the path at \(\alpha\) to identify one cofinal sequence of lower projections refining both.

## Remaining issues

The local response lemma requires an extension procedure for entire frames, including old histories not on the one actual branch. In particular the global proof must justify exact descent on the indicated tail through intervening arbitrary preparation extensions, and the two limit requirements just stated. At a limit where a path avoids new exceptional nodes, retaining old raw data is essential. The change of a descriptor at one cut has consequences for all larger copies containing it. The local Hechler forcing calculation does not imply that the whole coupled order factors as a progressively distributive class preparation. The compatibility of the required choices with such a factorization, and the resulting exclusion of all self-HOD grounds, remain to be established.
