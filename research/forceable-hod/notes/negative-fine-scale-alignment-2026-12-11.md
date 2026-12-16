# Uniform alignment of elementary cuts on Shelah–Stanley scales

This is a combinatorial lemma for the limit construction. It gives a common tail of lower cardinals for the entire run, including limits of cofinality equal to that of the top singular cardinal. It does not ensure that the selected cuts exhaust all required square predecessors.

## Scale hypotheses

Use Theorem 1 and §1.2 of [Shelah and Stanley, *The combinatorics of combinatorial coding by a real*](https://arxiv.org/pdf/math/9402214). Work in \(L\), or use these structures from \(L\) in a model with the same sequences of ordinals of length at most \(\mu^+\). Fix a singular cardinal \(\mu\). Write \(S=\{\omega\nu:\nu\in S_\mu\}\), using their notation, and \(f_\alpha=\tilde f_\alpha\) for \(\alpha\in S\) with \(\operatorname{otp} C_\alpha<\mu\). The relevant facts are as follows.

* \(S\) is club in \(\mu^+\) and all sufficiently large members of \(S\) support scales. The club fact is also used in their §9.2 order isomorphism. Directly, closure follows by taking unions of the \(J\)-levels witnessing largest cardinal \(\mu\). Unboundedness follows by taking elementary hulls containing \(\mu+1\) pointwise in \(L_{\mu^+}\), then applying condensation.
* \(C_\alpha\) is closed in \(\alpha\), cofinal if \(\operatorname{cf}\alpha>\omega\), and \(C_\beta=C_\alpha\cap\beta\) whenever \(\beta\in C_\alpha\).
* The domain of \(f_\alpha\) is a final segment of the uncountable cardinals below \(\mu\), with \(\lambda<f_\alpha(\lambda)<\lambda^+\). The functions increase strictly modulo bounded sets and are cofinal for eventual domination of functions of this kind. For \(\beta\in C_\alpha\), \(\operatorname{dom} f_\alpha\subseteq\operatorname{dom} f_\beta\) and \(f_\beta\le f_\alpha\) there.
* If \(C_\alpha\) is cofinal in \(\alpha\) and \(\langle f_\beta(\lambda):\beta\in C_\alpha\rangle\) is not eventually constant, then its supremum equals \(f_\alpha(\lambda)\).
* For \(\lambda\) in the domain of \(f_\alpha\), the projection \(\{f_\beta(\lambda):\beta\in C_\alpha\}\) is a final segment of \(C_{f_\alpha(\lambda)}\). When \(\lambda\) is a limit cardinal, \(f_{f_\alpha(\lambda)}=f_\alpha\restriction\lambda\) in the notation of §1.2(C)(2).

The partial domains here matter. Taken literally, the later assertion of strict growth on **every** coordinate in §9.4(C)(1) would fail when a fixed lower coordinate is too small. Indeed choose \(\lambda\in D_\mu\), then \(\alpha\) of cofinality \(>\lambda^+\) supporting a club. Its accumulation points would give a strictly increasing sequence in \(\lambda^+\) of length \(>\lambda^+\). The proof below uses only the original §1.2 version.

## Lemma

Let \(\rho\) be an infinite regular cardinal with \(\operatorname{cf}\mu<\rho<\mu\). Choose a sufficiently large regular \(\Xi\) and a structure on \(H_\Xi\) with Skolem functions and prescribed parameters including the scale system at \(\mu\). A continuous increasing tower of elementary submodels \(N_j\), \(j\le\rho\), of size \(\rho\), with \(\rho+1\subseteq N_0\), may be chosen with the following properties. Write

\[
 N_j^\lambda=\operatorname{Sk}(N_j\cup(\lambda+1)),\qquad
 h_j(\lambda)=\sup(N_j^\lambda\cap\lambda^+),\qquad
 z_j=h_j(\mu)=\sup(N_j\cap\mu^+).
\]

There is a cardinal \(\lambda_0\in(\rho,\mu)\) such that for **all** \(j\le\rho\) and **all** cardinals \(\lambda\in[\lambda_0,\mu)\),

\[
 f_{z_j}(\lambda)=h_j(\lambda),\qquad N_j^\lambda\cap\lambda^+=h_j(\lambda).
\]

For \(i<j\), \(z_i\in C_{z_j}\) and \(h_i(\lambda)\in C_{h_j(\lambda)}\). At every pair of aligned cardinals \(\lambda<\lambda'<\mu\) where \(\lambda'\) is a limit cardinal, \(f_{h_j(\lambda')}(\lambda)=h_j(\lambda)\). The \(h_j\)'s increase strictly pointwise and are continuous in \(j\). We can take successor stages with heights of cofinality \(\rho\) or, by further thinning, of cofinality \(\omega\).

## Proof

For any model \(M\) as above and \(\lambda>\rho\), set

\[
 g_M(\lambda)=\sup\bigl(\operatorname{Sk}(M\cup\{\lambda\})\cap\lambda^+\bigr).
\]

This height is also \(\sup(\operatorname{Sk}(M\cup(\lambda+1))\cap\lambda^+)\). For any Skolem term with a fixed finite tuple of parameters in \(M\cup\{\lambda\}\), the supremum of the successors of its ordinal values below \(\lambda^+\) obtained by adding parameters in \(\lambda\) is still below \(\lambda^+\). The smaller hull contains this bound, using definable Skolem functions in a structure with a well-order. The larger hull contains every ordinal below \(\lambda\), hence intersects \(\lambda^+\) in an initial segment by elementarity and surjections from \(\lambda\). At \(\mu\), the smaller hull is \(M\) itself.

Build a continuous tower \(\langle M_i:i<\rho^+\rangle\) of size \(\rho\) with \(\rho+1\subseteq M_0\). Put the parameters and a bound on the exceptional initial segment of \(S\) in \(M_0\). At each successor include \(M_i\), the ordinal \(a_i=\sup(M_i\cap\mu^+)\), and the function \(g_i=g_{M_i}\) restricted to the cardinals strictly between \(\rho\) and \(\mu\), as elements of \(M_{i+1}\). These objects belong to \(H_\Xi\). The \(a_i\) and the \(g_i(\lambda)\) are strictly increasing and continuous, by these inclusions and finitary Skolem closure. For all relevant \(i\), \(a_i\in S\) by the club property and elementarity.

Let \(a_*=\sup_{i<\rho^+}a_i\), which has cofinality \(\rho^+\). Thus \(C_{a_*}\) is club in \(a_*\). Choose a club \(E\subseteq\rho^+\) with all \(a_i\), \(i\in E\), in \(\operatorname{acc} C_{a_*}\). All \(f_{a_i}\) for \(i\in E\) are defined on \(D=\operatorname{dom}f_{a_*}\setminus(\rho+1)\), a single tail of the cardinals below \(\mu\). They are pointwise nondecreasing there.

For each \(i<\rho^+\), choose \(e(i)\in E\) above \(i+1\). We have

\[
 g_i<^* f_{a_{e(i)}},\qquad
 f_{a_i}(\lambda)<g_{i+1}(\lambda)\quad(i\in E,\ \lambda\in D).
\]

For the first inequality, in \(M_{i+1}\) choose an eventual dominator of \(g_i\) from the scale. Its index is less than \(a_{i+1}\) and the scale is eventually strictly increasing. For the second, \(f_{a_i}\in M_{i+1}\) and its value is in the smaller Skolem hull used in defining \(g_{i+1}(\lambda)\).

Let \(j\in\operatorname{acc} E\) have cofinality \(\rho\) and be closed under \(e\). For cofinally many \(i<j\) the cutoffs witnessing the first inequality are bounded by a single ordinal below \(\mu\), since \(\operatorname{cf} j>\operatorname{cf}\mu\). On the resulting tail of \(D\),

\[
 g_j(\lambda)=\sup_{i\in E\cap j} f_{a_i}(\lambda).
\]

The terms on the right cannot eventually stabilize, since each is strictly below \(g_{i+1}(\lambda)<g_j(\lambda)\). The \(a_i\) for \(i\in E\cap j\) are cofinal in \(C_{a_j}\), and all functions on this club are nondecreasing there by coherence. Apply §1.2(B)(4) to get \(f_{a_j}(\lambda)=g_j(\lambda)\).

There are stationarily many such \(j<\rho^+\). Since \(\operatorname{cf}\mu<\rho^+\), thin to a stationary subset \(T\) on which a single cutoff \(\lambda_0\) works. This equality persists on the closure of \(T\) below \(\rho^+\). At a limit of elements of \(T\) use strict increase and continuity of the functions \(g_i(\lambda)\) and §1.2(B)(4) again. Pick a continuous increasing sequence of indices of length \(\rho+1\) in this closure, taking successor indices from \(T\) or from accumulation points of \(T\) of countable cofinality as desired. Restrict the tower to these indices. Coherence and §1.2(C) now give all assertions.

## Scope

The assumption \(\operatorname{cf}\mu<\rho\) is convenient when the desired run is shorter than \(\rho\), since one can take \(\rho\) to be any larger regular below \(\mu\). This choice may require beginning the aligned tail well above the first coordinate of the forcing. The argument does not place the indices of the run at consecutive accumulation points of \(C_{a_*}\) and does not bound the order type of that club by the run length. Both issues matter for mandatory predecessor rules.
