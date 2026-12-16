# Products, compatibility and simultaneous scales at an exact limit

11 December 2026. These necessary conditions apply to a set of layers within a proposed counterexample. The forcing considered is the remaining forcing over the exact limit model. Factoring off that model is important, since independent choices of the limit trace lead to a different product.

## 1. Failure of the Knaster property

Work in a ground \(E\). Fix an infinite regular cardinal \(\delta\) and a decreasing sequence of atomless complete subalgebras \(A_i\), \(i<\delta\), of a complete Boolean algebra \(B\). Assume

\[
 \bigcap_{i<\delta} A_i=\{0,1\},\qquad
 B\text{ adds no ordinal sequences of length }\delta.
\tag{1}
\]

Let \(\langle \kappa_i:i<\delta\rangle\) be strictly increasing regular cardinals above \(\delta\), with supremum \(\theta\). Suppose there are \(A_i\)-names \(x_i\) forced to be fresh binary sequences of length \(\kappa_i\), meaning new sequences whose proper initial segments belong to \(E\). Suppose there is a scale of length \(\theta^+\) in \(\prod_i\kappa_i\) under strict eventual domination.

**Proposition.** No cone of \(B\) is \(\theta^+\)-Knaster.

For each function \(f\) in the product, the vector of initial segments \(x_i\restriction f(i)\) is old in a single generic extension by (1). Its equivalence class modulo bounded differences is forced to be one fixed old class. Indeed the Boolean value of eventual agreement with any candidate is computed on every tail and belongs to every \(A_i\).

Let \(f_\xi\), \(\xi<\theta^+\), be the scale and fix old representatives \(t^\xi\) of these classes. Below a proposed Knaster cone take \(p_\xi\) forcing \(x_i\restriction f_\xi(i)=t^\xi_i\) for every \(i\ge m_\xi\). Thin to a single cutoff \(m\). Knaster gives an unbounded old set \(I\subseteq\theta^+\) of pairwise compatible conditions. For every \(i\ge m\) all strings \(t^\xi_i\), \(\xi\in I\), are pairwise compatible. In \(E\) take their union, padding it by zeros as needed to obtain \(y_i\) of length \(\kappa_i\).

Now work in any \(B\)-generic extension. Let \(g(i)\) be the first disagreement of \(x_i\) with \(y_i\), taking zero before \(m\). This is an old vector by (1). Some \(\xi\in I\) has \(f_\xi>^*g\). The old representative \(t^\xi\) agrees eventually with the actual segments in this extension, regardless of whether \(p_\xi\) belongs to its generic. This contradicts the definition of \(g\).

### A version without fresh names

Retain (1) and the \(\kappa_i\)'s. In place of the fresh names and scale assume each \(A_i\) adds no ordinal sequences of length below \(\kappa_i\), the density of \(B\) is at most \(\theta^+\), and \((\theta^+)^\delta=\theta^+\). The conclusion still holds.

Project a dense set of \(B\) to get dense sets \(D_i\subseteq A_i^+\) of size at most \(\theta^+\), and enumerate \(Y=\prod_iD_i\) in length \(\theta^+\) with repetitions allowed. For every \(\alpha<\theta^+\), write the first \(\alpha\) entries as an increasing union of lists \(Y^\alpha_i\) of size less than \(\kappa_i\), omitting a bounded initial set of indices or using empty lists there if necessary. This is possible since the \(\kappa_i\)'s are strictly increasing regular cardinals above \(\delta\): at \(i>0\) use the first \(\sup_{j<i}\kappa_j\) entries in a re-enumeration of length at most \(\theta\).

For each \(\alpha\) choose a condition \(p_\alpha\) below the proposed cone deciding the generic's membership assignment on all

\[
 \{a_i:a\in Y^\alpha_i\},\qquad i<\delta.
\]

The sequence of assignments is old by distributivity of the individual \(A_i\)'s and then (1).

If the cone were Knaster, select an unbounded \(I\) of pairwise compatible conditions. For every \(i\), the union of the partial assignments at \(i\) for \(\alpha\in I\) is a well-defined binary function on its domain. Pairwise compatibility alone need not imply that the whole function extends to an ultrafilter. The following argument needs only that each two assigned positive literals are compatible.

At coordinate \(i\), let \(F_i\subseteq D_i\) be the set of all elements assigned true by at least one \(p_\alpha\), \(\alpha\in I\). Then \(D_i\setminus F_i\) is dense in \(A_i\). Indeed split any positive element into two incompatible members of \(D_i\), at most one of which belongs to \(F_i\). In an actual generic \(G\) choose \(a_i\in (D_i\setminus F_i)\cap G\). This gives an old \(a\in Y\) by (1). Its eventual truth value in the sense of [the compactness note, §1](positive-compactness-obstruction-2026-12-11.md) is the constant true class. Choose \(\alpha\in I\) beyond its enumeration index. Then \(p_\alpha\) decides \(a_i\) at every sufficiently late \(i\), hence forces it true at all sufficiently late indices. Otherwise its old list of decisions would contradict the forced eventual truth. Thus \(a_i\in F_i\) eventually, a contradiction.

## 2. What a pair of independent copies must do

Return to (1) and the fresh names. No scale assumption is needed. In the product extension take the first disagreement \(g(i)\) between the two interpretations of \(x_i\). It exists since a fresh set cannot occur in both mutually generic extensions. Indeed if two names in separate factors are forced equal below a rectangle then each factor already decides every bit there. For every old \(f\in\prod_i\kappa_i\), the argument with old representatives of segments of lengths \(f(i)+1\) shows that \(g>^* f\).

Consequently every set \(Y\in E\) of ordinals covering the range of \(g\) has \(E\)-size at least \(\theta\). Otherwise, for all sufficiently large \(i\), regularity gives \(\sup(Y\cap\kappa_i)<\kappa_i\), an old bound contradicting strict eventual domination.

**Collapse consequence.** Suppose in the product extension every uncountable set of ordinals is covered by a member of \(E\) of the same size in that extension. Then the product forces, under this assumption,

\[
 |\theta|\le\max(\omega_1,|\delta|).
\]

Pad the range of \(g\) with \(\omega_1\) and cover the result by \(Y\in E\). The preceding paragraph gives an injection from \(\theta\) into \(Y\) in \(E\). The claimed inequality follows. For instance, if the product extension has no \(0^\#\), [Jensen covering](https://www.cambridge.org/core/books/sets-and-proofs/covering-properties-of-core-models/4F7E429EEE43DB3DC94601A0A811E208) suffices since \(L\subseteq E\).

The two generics cannot even coexist as mutually \(E\)-generic filters in any outer model with this covering and with \(|\theta|>\max(\omega_1,|\delta|)\), by the same proof there. The argument says nothing comparable for two copies taken over different limit traces.

## 3. Simultaneous approximation of inner limits

Keep the fresh names and the scale \(f_\xi\) from §1. Assume \(\theta^+\) stays regular. Work in a single \(B\)-extension. Let \(I\subseteq\theta^+\) be any unbounded set. Then at **every sufficiently large nonzero limit** \(i<\delta\), the family

\[
 \{f_\xi\restriction i:\xi\in I\}
\]

is cofinal in \(\prod_{j<i}\kappa_j\) for eventual strict domination. Otherwise choose, for unboundedly many failing \(i\), a function \(g_i\) there which no listed restriction strictly dominates eventually. The whole triangular array of \(g_i\)'s is old by (1), as it is coded by \(\delta\) ordinals. For each \(j\) take an old bound \(g(j)<\kappa_j\) for all \(g_i(j)\) with \(i>j\), using \(\delta<\kappa_j\). Some \(\xi\in I\) eventually strictly dominates this bound by cofinality of the original scale. This contradicts failure at every sufficiently large selected \(i\).

For an application, take \(I\) unbounded with a single cutoff beyond which \(t^\xi_j=x_j\restriction f_\xi(j)\) for all \(\xi\in I\). Such a set exists in the extension by regularity. At every sufficiently high limit \(i<\delta\), these old approximations restricted to \(i\) recover the entire trace of bounded initial segments of the \(x_j\)'s modulo bounded subsets of \(i\). Given lengths \(g\) on \(i\), choose \(\xi\in I\) whose restriction eventually dominates \(g\), and truncate \(t^\xi\). In the general situation \(I\) itself is new by §1. Its existence in the extension cannot be used as a parameter-free reconstruction in \(E\).

## 4. The shapes of possible dense runs

Here is a necessary alignment condition that does not depend on any particular rectangle construction. Assume \(B\) adds no ordinal sequences of length \(\rho\), where \(\delta<\rho<\kappa_0\) and \(\rho\) is regular. Retain the fresh names. At each nonzero limit \(i\le\delta\) assume a scale

\[
 \langle f^i_\alpha:\alpha<\kappa_i\rangle
 \quad\text{in}\quad\prod_{j<i}\kappa_j ,
\]

where \(\kappa_\delta=\theta^+\). No mutual coherence of the scales is assumed. For \(j<\delta\), let \(h_j(p)<\kappa_j\) be the least bit of \(x_j\) undecided by \(p\in B^+\). At \(\delta\) allow an independently chosen ordinal \(h_\delta\) below \(\kappa_\delta\), or use the same rule if there is a further fresh name of that length.

For any \(\rho\)-sequence of dense open sets and any starting condition, there is an old decreasing sequence \(p_\zeta\) below it, \(\zeta<\rho\), meeting these dense sets in order and having a common lower bound. Write \(h_j^\zeta=h_j(p_\zeta)\), with the convention just stated for the top. The heights can be taken strictly increasing in \(\zeta\) at every coordinate and to satisfy

\[
\begin{split}
 f^i_{h_i^\zeta}(j)&<h_j^{\zeta+1} &&(j<i),\\
 h_j^\zeta&<f^i_{h_i^{\zeta+1}}(j) &&(\text{all sufficiently large }j<i).
\end{split}
\tag{2}
\]

In particular there are cutoffs \(m_i<i\) and one club \(C\subseteq\rho\) of limit stages such that for every nonzero limit \(i\le\delta\), every \(j\in[m_i,i)\), and every \(\gamma\in C\cup\{\rho\}\),

\[
  \sup_{\zeta<\gamma} h_j^\zeta
   =\sup_{\zeta<\gamma} f^i_{h_i^\zeta}(j).
\tag{3}
\]

**Proof.** Work first in a generic extension through the starting condition. Every initial run of length at most \(\rho\) is old by the sequence agreement. A generic filter on a complete algebra is closed under meets of old families of its members, so one can continue the run inside the generic even at limits. At a next stage every coordinate height can be required to exceed any specified old bound below \(\kappa_j\), simultaneously at all \(j\), by deciding the old vector of initial segments through those bounds. For each \(j\) the lower bounds from all larger \(i\)'s in the first line of (2) are jointly bounded below \(\kappa_j\) by regularity. For the second line choose an index on each scale eventually dominating the previous lower height vector. Raising the next height at \(i\) above that index suffices. At a limit of stages the earlier heights at each coordinate are bounded since \(\rho<\kappa_0\). Also meet the specified dense open set. The entire run is old and its meet is positive.

For each limit \(i\le\delta\), one cutoff \(m_i\) in the second line of (2) works on an unbounded set of stages by \(\delta<\rho\). Take \(C\) to be the intersection of the clubs of limit points of these unbounded sets, for all such \(i\). Equation (3) follows by the strict increase of the heights and both inequalities in (2). If \(2^\delta<\rho\), there is even a single unbounded set of stages on which the entire vector of cutoffs is constant.

This last calculation gives agreement of suprema along runs with a common lower bound. It does not assert continuity of the given scale at the supremum of its indices, or that any arbitrary sequence of refinements at the indicated heights has a lower bound. In particular a construction using earlier nonstrategically closed blocks still needs to supply actual compatible runs.
