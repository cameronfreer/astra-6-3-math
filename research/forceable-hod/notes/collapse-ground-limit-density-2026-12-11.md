# A successor jump in density at a limit of canonical collapse grounds

11 December 2026. This note concerns the limit issue in the [rigid initial factor strategy](rigid-initial-factor-2026-12-11.md). All forcings are sets. The example has \(V=\mathrm{HOD}\), so it does not refute the implication being investigated.

For a ground \(D\) of \(V\), let \(d_D(V)\) be the least cardinal in \(D\) that is the size in \(D\) of a forcing presenting the actual \(V\) over \(D\). For each infinite cardinal \(\nu\) in \(V\), write

\[
K_\nu=\mathrm{HOD}^{V^{\operatorname{Coll}(\omega,\nu)}},
\qquad f(\nu)=d_{K_\nu}(V).
\]

Here the collapse uses finite functions. The value of \(K_\nu\) is independent of the generic by homogeneity.

**Proposition.** There is a set-forcing extension \(V\) of \(L\) satisfying \(V=\mathrm{HOD}\), with a strong limit cardinal \(\theta\) of countable cofinality, such that

* \(f(\nu)\le\nu\) for every infinite cardinal \(\nu<\theta\), and \(\sup_{\nu<\theta}f(\nu)=\theta\).
* \(E=\bigcap_{\nu<\theta}K_\nu\), with \(\nu\) ranging over infinite cardinals, is a ground of \(V\) strictly containing \(L\). It has no new subsets of \(\theta\) over \(L\).
* \(K_\theta=E\) and \(f(\theta)=d_E(V)=(\theta^+)^E=(\theta^+)^L=(\theta^+)^V\).

Even the canonical grounds at \(\nu<\theta\), each self-HOD, need not have an intersection with residual density at most the supremum of their earlier bounds.

## 1. Tree factors

Work in \(L\). Choose a definable sequence of uncountable regular cardinals \(\kappa_n\) with \(\lambda_n=\kappa_n^+<\kappa_{n+1}\), for example \(\kappa_n=\aleph_{3n+1}^L\). Set \(\theta=\sup_n\lambda_n\). For each \(n\) take a uniformly \(L\)-definable normal \(\kappa_n\)-complete free \(\lambda_n\)-Souslin tree \(T_n\). We can always take the \(L\)-least suitable tree coded on \(\lambda_n\). Completeness here means closure under increasing chains of length less than \(\kappa_n\), giving a \(<\kappa_n\)-closed forcing ordered by extension. The only freeness needed is that for distinct nodes \(s,t\) at the same level, the product of the two cones has the \(\lambda_n\)-chain condition.

For the existence input see [Brodsky and Rinot, *Reduced powers of Souslin trees*, Definition 1.3 and the proof of Corollary 1.11 using Theorem 6.7](https://doi.org/10.1017/fms.2016.34). The hypotheses of that proof, GCH and diamond on the ordinals of cofinality \(\kappa_n\) below \(\kappa_n^+\), hold in \(L\). See also the regular case of [Jensen's construction in Jech, Theorem 27.7](https://fa.ewi.tudelft.nl/~hart/onderwijs/set_theory/Jech/27-combinatorial_principles_in_L.pdf). For the product assertion, pairs on equal levels are dense by normality.

For clarity, forcing with such a \(T_n\) adds exactly one cofinal branch. Put \(\lambda=\lambda_n\) temporarily. If a second branch existed, take two distinct nodes \(s,t\) at the same level and strengthen on the generic side so that the generic extends \(s\) and the second branch goes through \(t\). The product chain condition implies that the \(s\)-cone forces the old \(t\)-cone to be \(\lambda\)-cc. But a cofinal branch through it would give a \(\lambda\)-antichain of side nodes. In detail, above every old node there are two incompatible extensions, since a cone with no splitting would produce an old cofinal branch. Choose a side extension and continue along the branch above that extension's height, repeating \(\lambda\) times. The height stays below \(\lambda\) at each intermediate step because the generic tree forcing is \(\lambda\)-cc. This proves uniqueness.

Also, a forcing of size below a regular \(\lambda\) adds no new cofinal branch to an old tree of height \(\lambda\). For a name of a branch, choose conditions in the actual filter deciding its nodes on all levels. One condition recurs unboundedly, and the old decisions of that condition determine the entire branch.

## 2. The product and its collapse grounds

Take the full-support product \(P=\prod_{n<\omega}T_n\) in \(L\). Let \(G\) be generic, let \(b_n\) denote the coordinate branches, and set

\[
V=L[G],\qquad D_n=L[G_{\ge n}].
\]

The branches determine the generic. If an old rectangle has its coordinates on the respective branches, it is compatible with each member of \(G\), since any two comparable nodes in each coordinate have an old coordinatewise common extension. By genericity the rectangle belongs to \(G\). Thus \(V=L[x]\) for a single \(x\subseteq\theta\), coding the countable list of branches, and similarly for tails.

Fix \(m\). The product of the factors above \(m\), taken first, is \(<\kappa_{m+1}\)-closed in \(L\), so it adds no subsets of \(\lambda_m\) and preserves regularity of \(\lambda_m\). It preserves all the relevant tree and two-cone chain conditions on \(T_m\). Now force with \(T_m\), preserving regularity of \(\lambda_m\) and adding its unique cofinal branch. The finitely many earlier factors have size below \(\lambda_m\) and add no further branch. The same is true of any subsequent collapse \(\operatorname{Coll}(\omega,\nu)\) with \(\nu<\lambda_m\).

In particular the \(\lambda_m\)'s remain cardinals cofinal in \(\theta\), so \(\theta\) remains a cardinal of cofinality \(\omega\). It is a strong limit in \(V\). For \(\xi<\theta\), choose \(n\ge1\) with \(\xi<\kappa_n\). In \(D_n\) the initial product has size \(\lambda_{n-1}<\kappa_n\). Nice names for subsets of \(\xi\) can be coded by subsets of an old set of size less than \(\kappa_n\), hence belong to \(L\) by closure of the tail. Their number in \(L\) is less than \(\theta\) by GCH.

For \(\nu<\theta\), let \(n\) be least with \(\nu<\lambda_n\). Then

\[
K_\nu=D_n.
\tag{1}
\]

Indeed all \(b_m\) for \(m\ge n\) are uniformly OD after the collapse as the unique cofinal branches through their specified constructible trees. Their sequence, hence the tail generic, belongs to the collapse HOD. Conversely the initial finite product has size at most \(\nu\) in \(D_n\) (and is trivial for \(n=0\)). Absorbing it into the collapse over \(D_n\) gives \(K_\nu\subseteq\mathrm{HOD}^{D_n}\subseteq D_n\). In particular \(D_0=V\) and every \(D_n\) are self-HOD.

For \(n>0\), \(d_{D_n}(V)=\lambda_{n-1}\), since the tail adds no branch through \(T_{n-1}\) and a smaller forcing could not add that branch. For \(n=0\) the size is \(1\). This proves the first assertion.

## 3. The intersection

Let \(B=\mathrm{RO}(P)^L\), and identify the tail completions \(A_n\) with their images in \(B\). Put \(C=\bigcap_n A_n\), and identify the generic with its extension to \(B\). Then

\[
E=\bigcap_nD_n=L[G\cap C].
\tag{2}
\]

Here is the argument to avoid assuming that arbitrary decreasing intersections commute with generic extension. The full product is countably closed, hence adds no countable sequence of ordinals. For \(y\subseteq\alpha\) in every \(D_n\), choose in \(V\) one old \(A_n\)-valued membership name for \(y\) at each \(n\). All these names can be coded in a fixed old well-ordered set of functions from \(\alpha\) to \(B\). Their sequence is therefore old. For each \(\xi<\alpha\) the limsup of the corresponding Boolean membership values belongs to \(C\) because it can be computed on every tail. It belongs to the generic exactly when \(\xi\in y\), by genericity for the old families. Thus \(y\in L[G\cap C]\). For an arbitrary common \(y\), use rank induction and a well-order in \(L[G\cap C]\) of a rank segment there containing all elements of \(y\), then apply the subset-of-ordinals argument. Equation (2) also shows that \(E\) is a ground of \(V\).

The model \(E\) has no new subsets of \(\theta\) over \(L\). If \(y\subseteq\theta\) belongs to \(E\), then \(y\cap\lambda_n\in L\) by closure of the product starting at \(n+1\). The sequence of these old sets is in \(L\) by countable distributivity of \(P\), hence so is \(y\). This also preserves \((\theta^+)^L\) in \(E\), since a collapse would give a new well-order of a subset of \(\theta\).

On the other hand \(E\ne L\). Order old rectangles by eventual extension, disregarding finitely many coordinates, and identify eventual equals. The map from \(P\) to this reduced product is a forcing projection, since an eventual strengthening can be changed on finitely many coordinates to be an actual strengthening. Its induced \(L\)-generic filter belongs to every tail extension, as deletion of finitely many coordinates induces the same reduced order. It is new, since the reduced order is atomless by splitting above every coordinate. This proves the second assertion.

Write \(H\) for this reduced-product filter. In fact \(E=L[H]\). For an old rectangle \(p\), the least upper projection in \(B\) to \(C\) is

\[
\pi_C(p)=\bigvee_{n<\omega}\pi_{A_n}(p).
\]

Indeed the join is increasing and can be computed on every tail, so it belongs to \(C\) and is bounded by every \(C\)-upper bound of \(p\). Each term is the rectangle omitting the first \(n\) coordinates of \(p\). Consequently \(\pi_C(p)\in G\) precisely when the eventual class of \(p\) belongs to \(H\). For the forward implication use genericity at this old join, and for the reverse take an old rectangle in \(G\) eventually extending \(p\). The \(\pi_C(p)\)'s form a dense set in \(C\). Thus \(H\) determines \(G\cap C\), proving the equality.

## 4. A small presentation would split off a redundant generic

The lower bound uses an observation applicable to other limits. Suppose \(L\subsetneq E\) is a set-forcing extension with no new subsets of an infinite cardinal \(\theta\), and \(V=L[x]\) for \(x\subseteq\theta\). If \(V=E[J]\) by a presentation of size at most \(\theta\) in \(E\), recode the presentation by an ordinal relation on a subset of \(\theta\). Both the relation and a nice name for \(x\) belong to \(L\), since they can be coded by subsets of \(\theta\). It follows that

\[
V=L[x]\subseteq L[J]\subseteq V.
\]

But \(J\) is generic over \(E\) for an old forcing in \(L\). By product mutual genericity, \(E\cap L[J]=L\), contrary to \(E\subseteq V=L[J]\) and \(E\ne L\). For the intersection fact, if the two coordinates give names for a common set of ordinals, a product condition forcing equality makes each coordinate condition decide every membership question independently. Rank induction gives the general case.

In the example, this yields \(d_E(V)>\theta\). The product in \(L\) has size at most \(\theta^\omega\le 2^\theta=\theta^+\). Its quotient over \(C\) therefore has a dense set of size at most \((\theta^+)^L\) in \(E\), by taking the surviving members of the original dense set. Thus the lower bound is sharp.

## 5. The endpoint collapse sees exactly the intersection

Let \(N=V[g]\) for \(g\) generic for \(\operatorname{Coll}(\omega,\theta)\). Absorption over every finite tail shows \(K_\theta\subseteq E\). To get the reverse inclusion we show that in \(N\) all full-product \(L\)-generics have the same reduced-product trace. This provides an ordinal definition of \(H\) in \(N\).

**Bounding fact.** Every \(a\in\prod_n\lambda_n\) in \(V\) is pointwise strictly dominated by some \(\beta\in(\prod_n\lambda_n)^L\). Work in \(L\) below a condition forcing that a name is such a function. At step \(n\) freeze the factors through \(n\). Their product \(P_{\le n}\) has size \(\lambda_n\) and is \(\lambda_n\)-cc, since the earlier finite product has size below \(\lambda_n\) and \(T_n\) is \(\lambda_n\)-cc. The remaining product \(P_{>n}\) is \(<\kappa_{n+1}\)-closed. Factoring the latter first, a nice prefix name for the \(n\)-th value, below the frozen prefix, is coded by a subset of the old set \(P_{\le n}\times\lambda_n\). The closure shows that this code belongs to \(L\). Strengthen the later factors alone to choose one such old prefix name. The chain condition bounds its possible ordinal values below the frozen prefix strictly below \(\lambda_n\), so choose a strict upper bound \(\beta_n<\lambda_n\) in \(L\). Continue with this strengthened rectangle. Each coordinate changes only finitely often. The coordinatewise eventual values give a condition forcing the bound at every \(n\). This construction in \(L\) works below any starting condition, which proves the fact by density.

The same fusion preserves \((\theta^+)^L\) in \(V\). Given a name for a map from \(\theta\) to \((\theta^+)^L\), at step \(n\) handle its first \(\kappa_n\) inputs. In the tail extension a prefix name for this restriction can be given by \(\kappa_n\) deciding antichains with ordinal labels. It is coded by a sequence of at most \(\lambda_n\) ordinals, hence is old by closure. Strengthen the tail to fix that name, collecting an old set of at most \(\lambda_n\) possible outputs. The fused condition confines the whole range to an old set of size at most \(\theta\). This rules out a surjection.

**Uniqueness of the trace.** Consider in \(N\) any \(P^L\)-generic \(G'\) over \(L\) with branches \(b'_n\). In \(V\) fix a name for it and a condition \(s_0\in g\) forcing the indicated genericity. Enumerate the collapse conditions below \(s_0\) using indices below \(\theta\). For each such condition \(s\) and each \(n\), if \(s\) fails to decide the whole branch \(b'_n\), let \(\alpha(s,n)<\lambda_n\) be the least level where it fails to decide the node. If every node were decided the forcing relation would give the branch in \(V\) and \(s\) would decide it.

For each \(n\), bound the defined \(\alpha(s,n)\)'s for the first \(\kappa_n\) indices by a single \(a_n<\lambda_n\), using regularity in \(V\). By the bounding fact, choose an old vector \(\beta\in(\prod_n\lambda_n)^L\) strictly above these bounds. The vector

\[
\langle b'_n(\beta_n):n<\omega\rangle
\]

belongs to \(L\), because old rectangles reaching all the specified levels simultaneously are dense in the old full product. Hence a single actual collapse condition \(s\le s_0\) decides that entire vector as an old object. For all sufficiently large \(n\), the index of \(s\) is below \(\kappa_n\). If \(s\) failed to decide the whole \(n\)-th branch, it would fail to decide a level below \(\beta_n\), impossible since it decides the node at \(\beta_n\). For those \(n\), \(b'_n\) is a branch already in \(V\), which by §2 must be \(b_n\).

Eventual agreement of the coordinate branches gives exactly the same reduced trace. In \(N\), therefore, \(H\) is the unique trace induced by some full-product \(L\)-generic. Existence is witnessed by \(G\) itself, and the forcing and projection are uniformly definable in \(L\). Since the elements of \(H\) are constructible, \(H\in\mathrm{HOD}^N\), giving

\[
E=L[H]\subseteq\mathrm{HOD}^N=K_\theta\subseteq E.
\]

This proves the last assertion. The argument identifies the traces that admit full-product lifts **inside \(N\)**. It does not show that every reduced-product generic in \(N\) has such a lift. The [separate homogeneity argument](reduced-tree-product-homogeneity-2026-12-11.md) computes the intrinsic \(\mathrm{HOD}^E=L\). Thus \(K_\theta=E\) fails self-HOD even though all \(K_\nu\) for infinite cardinals \(\nu<\theta\) are self-HOD.
