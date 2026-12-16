# A compactness obstruction at an exact limit of grounds

11 December 2026. The obstruction below concerns the extension over an exact intersection, including the intersection of a countable sequence of iterated HODs. Its local version uses only the indicated sequence agreement. It gives a conditional positive answer to the ground question. The missing global hypothesis is identified at the end.

## 1. A homomorphism supplied by the extension

Work in a ground \(E\). Let \(\delta\) be an infinite regular cardinal. Suppose that \(B\) is a complete Boolean algebra with a decreasing sequence of atomless complete subalgebras \(A_i\), \(i<\delta\), and

\[
 \bigcap_{i<\delta} A_i=\{0,1\}.
\]

Suppose \(B\) adds no ordinal sequences of length \(\delta\). Write \(X=\prod_{i<\delta} A_i\). There is a Boolean homomorphism

\[
 \Phi:X\longrightarrow\mathcal P(\delta)/{\rm bd}
\]

which fixes the canonical copy of the binary sequences modulo bounded sets. To define it, take any \(B\)-generic \(G\). For each \(a\in X\) the set \(u_a=\{i:a_i\in G\}\) is old. For each old \(u\subseteq\delta\) the Boolean value of \(u_a=^*u\) is

\[
 \bigvee_{j<\delta}\ \bigwedge_{j\le i<\delta}
 \begin{cases}
 a_i&i\in u,\\
 \neg a_i&i\notin u.
 \end{cases}
\]

It belongs to every \(A_j\) by computing the outer join on any tail, hence is zero or one. Exactly one old class has value one. This defines \(\Phi(a)\) in \(E\), and the homomorphism property follows by evaluating in one generic.

Call a sequence \(F_i\) of ordinary ultrafilters on the \(A_i\)'s a lift on \(Y\subseteq X\) if

\[
 [\{i:a_i\in F_i\}]_{\rm bd}=\Phi(a)\quad(a\in Y).
\]

**There is no lift on \(X\) in \(E\).** Suppose one existed. At coordinate \(i\) the positive elements outside \(F_i\) are dense by atomlessness. Choose a maximal antichain of them. A generic \(G\) meets all these antichains. The vector \(a\) of selected elements is old since \(B\) adds no \(\delta\)-sequences of ordinals and a ground well-order of \(B\) codes the choices. Now \(\Phi(a)=1\), yet \(a_i\notin F_i\) for every \(i\).

## 2. Local lifts, including at a singular cardinal

Suppose \(\kappa_i\) are nondecreasing infinite cardinals of \(E\), and \(A_i\) adds no ordinal sequences of length below \(\kappa_i\). If \(Y\subseteq X\) is an increasing union of \(Y_i\), \(i<\delta\), with \(|Y_i|<\kappa_i\), there is a lift on \(Y\) in \(E\).

Indeed, in the \(B\)-extension first restrict \(G\cap A_i\) to \(S_i=\{a_i:a\in Y_i\}\). This restriction belongs to \(E\) by the hypothesis on \(A_i\). The entire sequence of restrictions is old by the hypothesis on \(B\), using a ground well-order of the ground power set of \(B\). Each partial assignment gives a centered family in \(E\) by taking positive literals for elements present and negative literals for those absent. Extend them to ultrafilters in \(E\). Every \(a\in Y\) enters the prescribed part at some stage and stays there, proving the assertion.

In particular the following two bounds hold.

* If \(B\) adds no sequences of length below \(\kappa>\delta\), all families of size less than \(\kappa\) admit lifts. Use \(\kappa_i=\kappa\) throughout.
* If \(\delta=\omega\) and \(\theta=\sup_n\kappa_n\) is singular of cofinality \(\omega\) with no \(\kappa_n=\theta\), even families of size \(\theta\) admit lifts.

For the second case take the first \(\lambda_n\) entries in an enumeration of length \(\theta\), choosing nondecreasing \(\lambda_n<\kappa_n\) with supremum \(\theta\). In fact the same bound extends to uncountable \(\delta=\operatorname{cf}(\theta)\) when the \(\kappa_i\)'s increase cofinally in \(\theta\). First pass to a cofinal subsequence \(\langle i_j:j<\delta\rangle\) with \(\sup_{k<j}\kappa_{i_k}<\kappa_{i_j}\) for every \(j\). Apply the argument to this subsequence, for which one can take the initial lists of sizes \(\sup_{k<j}\kappa_{i_k}\). This supplies the same compactness and density obstructions below. It gives lifts for the homomorphism of the subsequence, which suffices for those obstructions.

## 3. Failure of infinitary compactness

Suppose that all families of size less than \(\kappa\) admit lifts. Then there is no fine \(\delta^+\)-complete ultrafilter on \(\mathcal P_\kappa(X)\) in \(E\). Indeed choose a lift \(F_i^Y\) for each such \(Y\in\mathcal P_\kappa(X)\). If \(W\) were the indicated ultrafilter, put

\[
 F_i=\{b\in A_i:\{Y:b\in F_i^Y\}\in W\}.
\]

These are ultrafilters. For a fixed \(a\in X\), fix one representative of \(\Phi(a)\). On a \(W\)-large set of \(Y\)'s, the lift of \(Y\) agrees with this representative beyond a bound below \(\delta\), by fineness. By \(\delta^+\)-completeness one such bound works on a \(W\)-large set. The \(F_i\)'s therefore give a lift on \(X\), a contradiction.

For \(\delta=\omega\) this rules out \(\omega_1\)-strong compactness of \(\kappa\) in \(E\), using the fine-ultrafilter definition in [Lücke and Poveda, p. 6](https://www.math.uni-hamburg.de/personen/luecke/publications/cover_exacting.pdf#page=6). In the singular case of §2 we can take \(\kappa=\theta^+\).

The failure is witnessed by an explicit theory in propositional infinitary logic. Use one variable \(P_{i,b}\) for each \(b\in A_i\), and impose the finitary ultrafilter axioms. For each \(a\in X\) impose a disjunction over \(j<\delta\) of conjunctions over \(i\ge j\) of the literal \(P_{i,a_i}\) or its negation according to a fixed representative of \(\Phi(a)\). Every subtheory of cardinality below \(\kappa\) has a model, but the whole theory has none.

## 4. Two density bounds

In the setting of §2, no dense subset of any cone of \(B\) admits an increasing exhaustion \(P_i\) of sizes less than \(\kappa_i\). For each \(i\) take a maximal antichain in \(A_i\) simultaneously deciding the upper projections of the elements of \(P_i\). Such conditions are dense by distributivity. Split each member of this antichain into two positive pieces, and join one piece from each pair to form \(a_i\). Each nonzero projection in the list meets both \(a_i\) and its complement, so every \(p\in P_i\) is undecided about \(a_i\). But some condition in the dense subset decides the entire vector of truth values of the \(a_i\)'s, a contradiction. In particular the density exceeds \(\theta\) at the countable singular limit of §2. This argument also works without the trivial-intersection hypothesis.

Suppose additionally each \(A_i\) has a name forced to be a new binary sequence \(x_i\) of limit length \(\rho_i\), with all proper initial segments old. For each \(p\in B^+\) let \(f_p(i)<\rho_i\) be the least bit of \(x_i\) undecided by \(p\). For any old \(g\in\prod_i\rho_i\) the entire vector of segments of lengths \(g(i)+1\) is old in the \(B\)-extension. In any dense subset of a cone there is therefore some \(p\) with \(f_p(i)>g(i)\) for every \(i\). Every cone has density at least \(\operatorname{cof}(\prod_i\rho_i,\le)\), hence also at least the cofinality modulo bounded sets. This calculation uses the actual lengths of the fresh sequences.

## 5. Application to the HOD question

Suppose \(V=\mathrm{HOD}_p\), equivalently \(V=\mathrm{HOD}\) is set-forceable by [Hamkins and Yao, Theorem 7](https://arxiv.org/html/2611.19573v1). Write \(\mathbb M\) for the mantle. Let \(D\) be a ground and suppose that for some uncountable cardinal \(\kappa\) of \(V\), every ordinal sequence of length below \(\kappa\) in \(D\) belongs to \(\mathbb M\).

**Dichotomy.** Either one of the finite iterates \(D_n=\mathrm{HOD}^n(D)\) is self-HOD, or \(E=\bigcap_{n<\omega}D_n\) is a ground in which \(\kappa\) fails to be \(\omega_1\)-strongly compact. In the second case the failure is witnessed by the specific theory in §3.

Every \(D_n\) is a ground by the cited forceability result. The iteration can be handled as a set sequence of ground parameters. To see this without a truth predicate for the full universe, fix the uniform ground formula of [Fuchs, Hamkins and Reitz, Theorem 12](https://arxiv.org/pdf/1107.4776). A single formula can express that one ground is the HOD of another, by relativizing the formula defining HOD. Start at a parameter for \(D\), and at each step retain all successor parameters of the least possible rank for each parameter at the preceding step. Replacement produces a set at each step and the sequence of these sets, from which one chain of parameters is selected by choice. Now use [Usuba's downward set-directedness](https://arxiv.org/abs/1707.05132) to take a common ground \(K\subseteq D_n\) for all \(n\).

Write \(D=K[G_0]\) and take decreasing complete subalgebras \(A_n^0\) of its presenting algebra representing the successive \(D_n\)'s. One can simply take the fixed-algebra iteration over \(K\) by [§2 of the rigidity note](rigid-initial-factor-2026-12-11.md), since \(K\subseteq D_{n+1}=\mathrm{HOD}^{D_n}\) throughout. Thus the sequence is in \(K\). By the old-name argument in [Part I of the strategic obstruction](positive-strategic-obstruction-2026-12-11.md), \(E=K[G_0\cap\bigcap_n A_n^0]\). Indeed the countable sequence of names for any common ordinal subset can be chosen in \(D\), so it belongs to \(K\) by coding with a \(K\)-well-order. Passing to the quotient over \(E\) gives complete subalgebras with trivial intersection, as proved there. If none of the iterates is self-HOD, they all strictly contain \(E\), and the same quotient argument yields atomlessness.

The actual extension \(D/E\) adds no ordinal sequences of length below \(\kappa\). To enforce this on the algebra, localize to one condition forcing that all functions into the old underlying Boolean algebra of lengths below \(\kappa\) are old. This is one set-sized assertion true in the actual extension. It suffices, since for any ordinal sequence name one can record the selected members of old maximal antichains deciding its entries. Localization preserves trivial intersection: for a cone \(b\), if \(b\wedge a_n=y\) with \(a_n\) from the \(n\)-th subalgebra, then \(b\wedge\limsup_n a_n=y\). Atomlessness also persists since the image of a complete subalgebra in a cone is isomorphic to its restriction to the upper projection of that cone. Apply §§1–3 to this localized algebra.

In particular a self-HOD ground exists if a \(D,\kappa\) as above can be found with \(\kappa\) remaining \(\omega_1\)-strongly compact in every ground of \(D\). The sequence hypothesis alone is available at arbitrary fixed \(\kappa\) in some familiar cases. For example, under Jensen covering by \(L\), take a ground \(D\) agreeing with the mantle on all subsets of ordinals up to a cardinal of \(V\) above \(\kappa\). Cover the range of any short ordinal sequence in \(D\), padded to be uncountable, by a set in \(L\) of \(V\)-cardinality at most \(\kappa\). Its increasing enumeration is in the mantle and its order type is less than \((\kappa^+)^V\). The indices of the sequence in that enumeration code a set of ordinals of the agreed size, giving the assertion. The same reasoning applies with the core model in [the covering note](covering-at-singular-cuts-2026-12-11.md) under its hypotheses.

There is no conclusion here that the needed compactness holds in the exact intersection. An ultrafilter merely in an outer model would produce a lift in that outer model, and the original generic already provides such a lift. Thus the obstruction alone does not give a ZFC answer.

## 6. What happens when only the reals agree?

For this section take \(\delta=\omega\), retain the atomless decreasing algebras and trivial intersection, and suppose only that \(B\) adds no reals. The proof in §1 still defines \(\Phi\) since it uses real agreement up to the no-lift assertion. Now there is an exact characterization in \(E\).

**Theorem.** The map \(\Phi\) admits a lift in \(E\) if and only if some \(A_n\) carries a countably complete ultrafilter in \(E\). Any two lifts agree on an entire tail. If \(B\) adds no countable sequences of ordinals below an infinite cardinal \(\kappa\) of \(E\), then every lift has a tail of \(\kappa\)-complete ultrafilters, even when the initial witness is only countably complete.

**Proof.** Suppose \(F_i\) is a lift. For each old sequence \(a_i\in A_{i+1}\), the truth of \(a_i\) at coordinate \(i\) is exactly its truth at coordinate \(i+1\) in the actual generic. Apply the lift first to \(\langle a_i:i<\omega\rangle\) and then to that sequence shifted right by one place with an arbitrary initial entry. Outside a finite set,

\[
 a_i\in F_i\quad\Longleftrightarrow\quad a_i\in F_{i+1}.
\]

If \(F_i\cap A_{i+1}\ne F_{i+1}\) at infinitely many places, one old sequence of witnesses would violate the conclusion. Thus a lift eventually consists of restrictions of a single ultrafilter. Comparing two lifts on a sequence of witnesses to their disagreements proves eventual equality in the same way.

If infinitely many \(F_i\)'s missed an entire countable maximal antichain, choose such antichains in \(E\), taking the singleton top elsewhere. The vector of indices selected by the generic is old, since it is a sequence of natural numbers. This yields \(a\in X\) with \(\Phi(a)=1\) while \(a_i\notin F_i\) infinitely often. Hence eventually \(F_i\) meets every countable maximal antichain, which is equivalent to countable completeness. With the stated stronger sequence agreement the same argument uses arbitrary maximal antichains of size below \(\kappa\), proving eventual \(\kappa\)-completeness.

Conversely let \(F\) be a countably complete ultrafilter on \(A_n\). For every \(a\in X\) take one representative of \(\Phi(a)\). The Boolean value of eventual agreement with this representative, calculated on the tail starting at \(n\), is \(1\) in \(A_n\). This is a countable join of countable meets. The ultrafilter \(F\) respects this evaluation, so its restrictions to \(A_i\) for \(i\ge n\) give the required answers modulo finite error. Fill in the remaining finitely many ultrafilters arbitrarily.

In particular the existence of a lift in the no-new-reals setting implies a measurable cardinal in \(E\). Indeed any countably complete ultrafilter on an atomless complete algebra misses a maximal antichain. Let \(\rho\) be the least cardinality of such an antichain. Then \(\rho>\omega\) and the ultrafilter is \(\rho\)-complete by the minimality. Pulling it back along the complete embedding of \(\mathcal P(\rho)\) given by the antichain gives a nonprincipal \(\rho\)-complete ultrafilter on \(\rho\).

There is also a concrete consequence for the actual generic in the lift case. Choose, for each sufficiently large \(i\), a maximal antichain of the least size \(\rho_i\) missed by the corresponding restriction \(F_i\). The \(\rho_i\)'s are nondecreasing since these ultrafilters are restrictions on a tail. Write \(U_i\) for the associated measures on \(\rho_i\). The generic selects one index \(\alpha_i<\rho_i\) at each such antichain, and for every old sequence of sets \(S_i\in U_i\) it satisfies

\[
 \alpha_i\in S_i\quad\text{for all sufficiently large }i.
\]

Apply the lift to the joins specified by the \(S_i\)'s. The index sequence is new, as witnessed by taking complements of singletons if it were old. This conclusion requires no normality of the \(U_i\)'s.

Finally, §2 for the constant bound \(\kappa\) requires only that \(B\) adds no subsets of ordinals below \(\kappa\). For each \(Y\) of size less than \(\kappa\), the whole assignment on \(Y\times\omega\) is coded by one such subset. Thus in this weaker situation, \(\omega_1\)-strong compactness of \(\kappa>\omega\) in \(E\) forces the measured alternative just proved. Without a sequence-agreement hypothesis the exact model intersection in §5 still requires a separate proof.
