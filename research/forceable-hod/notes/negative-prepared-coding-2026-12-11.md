# Local coding and ground recognition over a prepared universe

## Local hypotheses

Let \(K\) be an inner model of GCH. For every regular uncountable \(\nu\) used below assume there is \(B_\nu\in K\), \(B_\nu\subseteq\nu\), with

\[
 \mathcal P(\nu)^K\subseteq L[B_\nu].
\tag{1}
\]

This follows if the preparation over \(L\) factors at \(\nu\) into an initial segment with a generic code \(B_\nu\) of length \(\nu\), followed by a remainder adding no subsets of \(\nu\). It is a genuine additional hypothesis on a preparation.

Fix a regular infinite \(\kappa\), write \(\nu=\kappa^+\), and suppose \(M\supseteq K\) agrees with \(K\) on all sequences of ordinals of length at most \(\kappa\). Suppose \(H\subseteq\nu\) lies in \(M\) and

\[
 \mathcal P(\nu)^M\subseteq L[B_\nu,H].
\tag{2}
\]

The notation \(K[Y]\) in the recovery argument below can be read without a class predicate. The assertion needed is that every transitive ZFC inner model \(W\) of the extension which contains \(K\) and \(Y\) contains the recovered object.

## Guesses uniformly along the histories

In \(M\), the two-predicate constructible model \(L[B_\nu,H]\) agrees on all subsets of \(\nu\), hence on cardinals up to \(\nu\), on the club filter on \(\nu\), and on the cofinalities of ordinals below \(\nu\). For an ordinal \(\alpha<\nu\) of cofinality \(\kappa\), let \(D_\alpha\) be the first coordinate of the least pair \(X,C\subseteq\alpha\) in the canonical well-order of \(L[B_\nu\cap\alpha,H\cap\alpha]\) such that \(C\) is club in \(\alpha\) and \(X\cap\beta\ne D_\beta\) whenever \(\beta\in C\) has cofinality \(\kappa\). Use the empty guess if necessary. In this definition the test on \(\beta\) is the fixed predicate

\[
 S=\{\beta<\nu:\operatorname{cf}\beta=\kappa\},
\]

restricted to \(\alpha\). It is convenient to include \(S\) as a third predicate at every stage, to avoid any demand for the correct computation of cofinalities in small predicate models. This does not enlarge the final predicate model, and \(S\) belongs to \(K\) by sequence agreement.

This is diamond on \(S\) in \(M\). Otherwise take the least avoiding pair in \(L[B_\nu,H,S]\) for the actual fixed sequence of guesses. Take a sufficiently large limit level of this hierarchy containing the pair and the guess sequence, and computing that choice correctly. In this predicate model collapse an elementary substructure of size \(\kappa\), closed under sequences of length \(<\kappa\), containing the data and all of \(\kappa+1\) pointwise. Closure is available by \(\kappa^{<\kappa}=\kappa\). Its intersection with \(\nu\) is an ordinal \(\alpha\) of cofinality \(\kappa\). The collapse is a level of the corresponding hierarchy with all three predicates truncated to \(\alpha\). Indeed the hierarchy and its ordering at the ordinals of the collapse are recovered by recursion with those predicates. The collapsed pair is \((X\cap\alpha,C\cap\alpha)\) and the collapsed guess sequence is precisely the actual earlier sequence. Avoidance for that sequence with the fixed truncated predicate is absolute. Since the order on the collapsed level is an initial segment of the full relative order, this is the least avoiding pair in the small predicate model. It follows that \(D_\alpha=X\cap\alpha\), contradicting \(\alpha\in C\).

For the second diamond at regular uncountable \(\kappa\) use (1) for \(B_\kappa\) and the same least-pair construction at **all** limit ordinals, with no cofinality restriction. In the proof of correctness take a hull with ordinal intersection with \(\kappa\). Such a hull is obtained by choosing a closure point \(\alpha<\kappa\) of the function taking \(\xi\) to the supremum of the intersection of the Skolem hull of \(\xi\) and the fixed parameters with \(\kappa\), then taking the hull of all ordinals below \(\alpha\) and the fixed parameters. No closure under sequences is needed in this version. The resulting sequence in \(K\) still guesses every path and every club in \(M\) by agreement. At \(\kappa=\omega\) the real construction needs no second diamond.

All bounded histories of \(H\) and all bounded entries for the first diamond belong to \(K\). Fixed choices of requirements, enumerations and fusion witnesses may be made in \(K\), once for all histories, by choice on a set. An inner model containing \(K\) has the complete table. This avoids any assumption that its own ambient canonical well-order is the same as that of \(K\).

## Recovery and the upper input

With these two diamonds the proofs in [the binary construction](negative-regular-binary-coder-2026-12-11.md) and [the real case](negative-two-dependent-cuts-2026-12-11.md) work with \(K\) in place of \(L\) for the trees, the records, the fixed choice tables and the small ordinal sequences. In particular the forcing at \(\kappa\) is weakly homogeneous, \(\nu\)-cc, and for uncountable \(\kappa\) it is \(<\kappa\)-closed with the same rank bounds. A new arbitrary ordinal set \(Y\) in \(M[G]\) recovers \(x_\kappa\) in every \(W\supseteq K\) containing \(Y\). For the arbitrary-ordinal step, the list of at most \(\kappa\) representative indices on a single seed belongs to \(K\) by agreement. Path membership and the sibling decisions then recover \(H\). If every inner model containing \(K,H\) also contains \(M\), then \(W=M[G]\).

Here is a useful way to obtain (2). Suppose \(M=M'[H]\) is the extension by a coder at \(\nu\), and \(M'\) agrees with \(K\) on sequences of ordinals of length at most \(\nu\). Suppose the upper coder has the path-membership criterion, \(\nu^+\) many ranks with \(\le\nu\) trees per rank, and

\[
 \operatorname{cf}^{M}((\nu^+)^{M'})>\nu .
\tag{3}
\]

For each \(Y\subseteq\nu\) in \(M\), take a name in \(M'\). In \(M\) choose one deciding generic tree per bit of \(Y\). By (3) their ranks are bounded by some \(\gamma<(\nu^+)^{M'}\). In \(M'\) record **all** decisions for this name on trees of rank \(<\gamma\). There are at most \(\nu\) trees and each is coded by \(\nu\) bits, since \(\nu^{<\nu}=\nu\). Use a fixed coding of trees and pairs in \(L[B_\nu]\), which has the same \(\nu\)-sized alphabets as \(K\) by (1). The record has a \(\nu\)-sized code in \(M'\), hence in \(K\), hence in \(L[B_\nu]\). Evaluating the record on trees containing \(H\) recovers \(Y\) in \(L[B_\nu,H]\). This proves (2). If the upper coder's \(\nu^+\)-cc is already available, use nice names directly. The bounded-rank version avoids relying on the next chain condition, but does require (3).

## A way to recognize \(K\) in grounds

Here is a separate conditional sufficient criterion that leaves GCH available to the coding forcings. At unboundedly many regular successors \(\lambda=\theta^+\), with \(\theta\) regular uncountable and the indicated cardinals as in \(L\), fix in \(L\) a partition of \(E^\lambda_\theta=\{\alpha<\lambda:\operatorname{cf}\alpha=\theta\}\) into \(\lambda\) stationary pieces. Such a partition can be made by the usual Ulam matrix, taking a fixed bijection \(\theta\to\beta\) for each \(\theta\le\beta<\lambda\). For each possible value \(\xi<\lambda\), some fixed argument \(i<\theta\) gives that value on stationarily many \(\beta\) in \(E^\lambda_\theta\) by completeness of the club filter. One \(i\) works for \(\lambda\) many different \(\xi\), producing disjoint stationary subsets. Assign leftovers to one piece. Use the \(L\)-least choices.

Suppose these stations are fresh in the preparation, in the sense that the pieces are still stationary and GCH holds there. To encode a set \(a\subseteq\lambda\), pair the pieces by \(\xi<\lambda\), and let \(S\) be the union of one member of each pair according to \(a\). Force with closed bounded subsets of \(\lambda\setminus S\) ordered by end extension, including the empty condition. This forcing has size \(\lambda\), is \(<\theta\)-closed and is \(<\lambda\)-distributive. It kills exactly the chosen pieces among those in the partition. For the distributivity claim, given \(\theta\) dense sets and a starting condition take an elementary model \(N\) of size \(\theta\), containing \(\theta+1\) pointwise and closed under sequences of length \(<\theta\), with \(N\cap\lambda=\eta\) on a surviving stationary piece. Such heights contain the intersection of \(E^\lambda_\theta\) with a club, by a continuous tower whose successors are \(<\theta\)-closed. Build inside \(N\) at every proper stage an end-extension chain meeting the dense sets, raising the maxima cofinally to \(\eta\). At proper limit stages append the supremum, of cofinality \(<\theta\), and at the end append \(\eta\notin S\). The same proof applied to a club name, choosing forced points of the club cofinally in \(\eta\), preserves each surviving stationary piece. The generic union is a club disjoint from \(S\). GCH follows by size and distributivity at this step.

Assume that subsequent preparation adds no \(\lambda\)-sequences, that higher forcing adds none before the \(\lambda\)-coder, that the \(\lambda\)-coder is \(<\lambda\)-closed, and that the remaining lower forcing is \(\lambda\)-cc. Then the nonstationary pieces remain so and the other pieces remain stationary. The closed step preserves the indicated stationary sets by the same model argument, using closure to obtain a final bound, and the chain condition preserves stationary subsets of \(\lambda\).

If each ordinal code for the initial segments of a class predicate generating \(K\) is repeated at unboundedly high such stations with ordinal-definable decoding parameters, any set ground \(W\) of the final model contains \(K\). For all sufficiently high repetitions, the forcing from \(W\) to the final model has size below \(\lambda\) and is \(\lambda\)-cc. Thus both models agree on stationarity of the fixed \(L\)-pieces at those repetitions. Decoding in \(W\) supplies each initial segment, which suffices to reconstruct the sets of \(K\). If the repetitions have a uniformly ordinal-definable schedule in the final model then the codes are OD there as well. For class applications one must still exhibit the preparation, prove its local size and distributivity bounds, and check the stated preservation at the coding stations.
