# Which coordinates of a dependent tower survive at its first limit?

The [two-step construction](negative-two-dependent-cuts-2026-12-11.md) shows why the positive argument cannot just minimize the size of a global definability parameter and pass to a proper ground of no greater cost. This note identifies one further difficulty with extending the positive argument through a countable limit. All claims about a tower are conditional on the stated hypotheses.

## 1. The two-step test

Let \(h(D)\) be the least infinite cardinal of \(D\) carrying a subset \(p\) with \(D=\mathrm{HOD}_p^D\), and put \(h(D)=0\) if \(D\) is self-HOD. In the two-step construction \(V=L[r]\) has \(h(V)=\aleph_0\), and every intermediate \(L\subsetneq W\subsetneq V\) has \(h(W)=\aleph_1\).

Indeed such a \(W\) lies in \(M\), which has the reals of \(L\). Hence no real parameter suffices since \(\mathrm{HOD}^W=L\). Conversely \(W\) is generated over \(L\) by a generic for a complete subalgebra of the small Souslin algebra in \(L\). That algebra has size at most \(\aleph_1\) under CH by countable antichains and a dense set of size \(\aleph_1\). This gives the upper bound. Here one can cite [Scharfenberger-Fabian, Proposition 8.1](https://arxiv.org/pdf/1005.4948) directly for the isomorphisms of Souslin subalgebras used in the two-step proof. The theorem is local. The ground \(L\) itself is self-HOD.

## 2. The trace of bounded initial segments

Suppose \(K\subseteq U\) are transitive ZFC universes with the same ordinals, and \(U\) has no new countable sequences of ordinals over \(K\). A countable sequence in \(U\) of members of a fixed old set therefore belongs to \(K\). Let \(\langle\kappa_n:n<\omega\rangle\in K\) consist of infinite cardinals of \(K\). In \(U\) suppose we have \(x_n\in2^{\kappa_n}\) with all bounded initial segments in \(K\), given as a sequence. For \(J\subseteq\omega\) infinite and \(f\in\prod_{n\in J}\kappa_n\) put

\[
T^J(f)=\left[\langle x_n\restriction f(n):n\in J\rangle\right]_{\rm Fin}.
\]

The brackets denote the equivalence class among old sequences of the indicated type under equality with only finitely many exceptions. Thus \(J,f\), and each individual value \(T^J(f)\) belong to \(K\). The entire function \(T^J\) need not belong to \(K\).

If \(D_m\) are intermediate models containing the sequences \(\langle x_n:n\ge m\rangle\) for all \(m\), then \(T^J\) belongs to every \(D_m\). Finitely many initial coordinates do not affect a value, and the old domain and classes suffice to calculate the function. More explicitly the set of all bounded strings of each length in \(K\), and the set of all the old equivalence classes, are fixed parameters in \(K\). In the present no-new-sequence setting the relevant sequence spaces over those fixed old sets are unchanged in every \(D_m\).

## 3. Reading the next trace by closed tests

Assume that in \(K\) there is a system of families of trees

\[
\mathcal U_{n,a,t}\subseteq\mathcal P((2^{<\kappa_n})^K),
\qquad a<\kappa_{n+1},\quad t\in(2^a)^K.
\]

For each \(n,a\) suppose the unique \(t\) for which

\[
\exists S\in\mathcal U_{n,a,t}\quad
\forall \gamma<\kappa_n\quad x_n\restriction\gamma\in S
\tag{1}
\]

is \(x_{n+1}\restriction a\). This is an abstract form of reading a higher coordinate from membership of a lower one in marked closed sets. The families can have arbitrarily many members.

**Claim.** Every ZFC intermediate model containing \(K\) and \(T^J\) contains \(T^{J+1}\), where \(J+1=\{n+1:n\in J\}\).

**Proof.** Fix a vector of lengths \(a_n<\kappa_{n+1}\) for \(n\in J\). In the intermediate model consider old vectors \(t_n\in (2^{a_n})^K\) and trees \(S_n\in\mathcal U_{n,a_n,t_n}\). It suffices to demand this membership outside a finite set of indices, with arbitrary default trees at the other indices. Test whether

\[
  \forall f\in\prod_{n\in J}\kappa_n\quad
  \text{for a representative }s\in T^J(f),\
  s_n\in S_n\text{ for all but finitely many }n\in J.
\tag{2}
\]

The test is independent of the representative, and all quantification can be over fixed old sets. The actual vector of correct initial segments and a chosen vector of witnesses to (1) are old, since they are countable sequences of members of old sets. They pass (2). Conversely, if (1) fails for the proposed trees at infinitely many indices, the least failing levels at those indices, padded by zeros elsewhere, form an old vector \(f\). It witnesses failure of (2). By the uniqueness assumption the accepted vector \(t\) is therefore correct modulo finitely many coordinates. This defines \(T^{J+1}\) uniformly from the stated data.

It follows that if \(J\) has bounded gaps then \(T^J\) recovers \(T^\omega\). Indeed finitely many shifts cover a tail, and a finite union of finite sets of errors is finite. Thus in a tower satisfying (1), dividing the coordinates into the odd and even subsequences does not give two incomparable models of traces.

## 4. What this argument does not prove

When \(J\) has arbitrarily long gaps, knowing the trace on every fixed finite shift still leaves a diagonal problem. A countable union of finite error sets may meet every gap. In particular this argument does not identify the full limit model, show that every sparse trace generates it, or separate two such traces. It also does not prove the existence of a forcing tower satisfying (1) at all stages.

For a negative construction using minimal steps one would want to know whether some trace is genuinely new at the limit over the proposed next ground while failing to generate the full limit. Newness and failure of generation are separate assertions. For a positive argument even such a separation would require an additional step to obtain a self-HOD ground. The general implication remains open here.

## 5. An exact alternative for countable towers over \(L\)

The rest of this note uses a larger trace, recording truth in initial segments of the constructible universes with predicates for the individual coordinates. It does give recovery from every infinite set of coordinates.

Suppose \(D_1\supseteq D_2\supseteq\cdots\) are grounds of \(D_1\), represented there by a sequence of ground parameters. Suppose \(D_n=L[x_n]\) for \(x_n\subseteq\kappa_n\), with the \(x_n\)'s given as a sequence in \(D_1\). Assume the following.

* \(D_1\) has the cardinals of \(L\) and no new countable ordinal sequences over \(L\).
* The infinite cardinals \(\kappa_n\) increase to \(\theta\), and \(D_n\) adds no subsets of ordinals below \(\kappa_n\) over \(L\).
* Each \(D_n\) presents \(D_1\) by forcing of size less than \(\theta\) in \(D_n\).

Write \(E=\bigcap_n D_n\). Then \(E\) is a ground of \(D_1\). Either \(E=L\), or its least size of a presentation of \(D_1\) is exactly \(\theta^+\), and \(E=L[z]\) for some \(z\subseteq\theta^+\). The case \(E=L\) already gives a self-HOD ground.

**Proof.** By [Usuba's downward set-directedness](https://arxiv.org/abs/1707.05132), take a common ground \(K\subseteq D_n\) of \(D_1\). Write \(D_1=K[G]\) by a complete algebra \(B\). Choose decreasing complete subalgebras \(A_n\) over \(K\) presenting the \(D_n\)'s using the same generic. This can be done recursively by the intermediate model theorem inside the preceding extension, since each next model is also a ground of the preceding one. All these choices are from a fixed set in \(K\), and their countable sequence belongs to \(K\) by the first hypothesis. Thus \(E=K[G\cap C]\), where \(C=\bigcap_n A_n\), by the old-name argument of [§3 of the collapse example](collapse-ground-limit-density-2026-12-11.md). The [density estimate in §4](rigid-initial-factor-2026-12-11.md) applies with \(\nu=\theta\) and \(\eta=\omega\). The actual small presentations give small cones of the displayed quotients by the common-extension theorem. Hence \(d_E(D_1)\le(\theta^\omega)^K=\theta^+\), where the equality uses sequence agreement, GCH in \(L\), and König's theorem.

Every subset of \(\theta\) in \(E\) has all its bounded initial segments in \(L\). Taking its restrictions to the \(\kappa_n\)'s gives an old sequence, so the whole set belongs to \(L\). If \(D_1=E[J]\) by a forcing of size at most \(\theta\), code the order and a nice name for \(x_1\) by subsets of \(\theta\). These are in \(L\), hence \(D_1=L[J]\). This implies \(E=L\). Indeed, for any \(Y\subseteq\alpha\) in \(E\cap L[J]\), choose an old \(L\)-name and a condition in \(J\) forcing in \(E\) that the name equals \(\check Y\). That condition decides all bits of the name also in \(L\), by absoluteness of the forcing relation for atomic formulas on old names. This puts \(Y\) in \(L\). No hypothesis that \(E/L\) is a set-forcing extension is needed.

Finally take a presentation of size at most \(\theta^+\) over \(E\) and code the order and a nice name for \(x_1\) by one \(z\subseteq\theta^+\) in \(E\). Again \(D_1=L[z][J]\). Applying the same atomic-forcing argument with \(L[z]\) in place of \(L\) gives \(E=L[z]\).

## 6. Recovery from sparse coordinates using a larger trace

Under §5, for any ordinal \(\delta<\theta^{++}\) and infinite \(J\subseteq\{1,2,\ldots\}\), form the trace \(R^J_\delta\) as follows. Its arguments are old sequences indexed by \(n\in J\) of triples \((\alpha_n,\varphi_n,\vec\gamma_n)\) where \(\alpha_n<\delta\), \(\varphi_n\) is a formula, and \(\vec\gamma_n\) is a finite tuple of ordinals below \(\alpha_n\). Its output is the truth vector modulo finitely many changes for

\[
 L_{\alpha_n}[x_n]\models\varphi_n(\vec\gamma_n).
\]

In each \(D_m\) the tail sequence of \(x_n\)'s for \(n\ge m\) is available. Indeed they lie individually in \(D_m\), and the sequence of their indices in a fixed \(D_m\)-well-order of a large enough rank segment is in \(L\). Thus \(R^J_\delta\in E\). The set of arguments has cardinality at most \((\theta^+)^\omega=\theta^+\) in \(L\), and the possible truth vectors have constructible codes.

There is a single \(\delta<\theta^{++}\) such that for **every** infinite \(J\) the trace \(R^J_\delta\) generates \(E\) over \(L\).

To see this take \(z\subseteq\theta^+\) as above, allowing \(z=\varnothing\) when \(E=L\). In each \(D_n=L[x_n]\), \(z\) belongs to some \(L_{\beta_n}[x_n]\) with \(\beta_n<\theta^{++}\). One justification is to collapse a sufficiently large elementary hull of size \(\theta^+\) containing all ordinals up to \(\theta^+\) and the predicates and sets in question. The predicate \(x_n\) and \(z\) are fixed by the collapse, and the relativized constructible hierarchy is computed by the same recursion in the collapse. Taking a slightly larger level below \(\theta^{++}\), membership in \(z\) is definable there using ordinal parameters via the canonical well-order relative to \(x_n\). More explicitly take an ordinal index of \(z\) in a well-order of the lower level and a level containing the enumeration at that index. Such a level below \(\theta^{++}\) exists by the same hull argument, since this enumeration and the lower level have hereditary size at most \(\theta^+\).

Choose the resulting countable sequence of defining levels, formulas, and parameters in \(D_1\). It belongs to \(L\). Bound its levels strictly by a single \(\delta<\theta^{++}\). For each \(\xi<\theta^+\), include \(\xi\) as the additional ordinal parameter in those definitions and restrict the sequence to \(J\). All levels can be taken above \(\theta^+\). The answer in \(R^J_\delta\) is the constant truth value of \(\xi\in z\) modulo finite error, so this recovers \(z\) in \(L[R^J_\delta]\). The reverse inclusion follows from \(R^J_\delta\in E\).

This larger trace is a necessary test of an attempted construction of the first limit. In a tower satisfying §5 whose intended intersection is generated by a prescribed \(x_*\), all these traces must be in \(L[x_*]\). The statement does not identify the smaller bounded-initial-segment trace of §2 with the larger one.
