# Chain conditions for prescribed charts

This concerns the variant of [prescribed charts](prescribed-chart-forcing.md) with \(\kappa=\omega_1\) and countable vertex sets. An algebra at a vertex may have size continuum. Ordinary successors would have to add randoms and, cofinally, Borel null covers of the old null sets.

## 1. What the chain condition needs

Suppose every chart algebra is ccc. In the pressing-down argument take \(i<i'\) with \(e=d_i\wedge d_{i'}>0\) in the fixed earlier algebra. Then \(b_i\wedge e>0\) lies below the projection of \(b_{i'}\) to the direct limit through \(i'\). This suffices. A countably closed forcing adds no new reals, though by itself it might add a length-\(\omega_1\) sequence of old elements. The pressing-down argument constructs the witnessing chain and all the \(d_i\) **in the ground**, where ccc is assumed. Hence the final algebra is forced ccc. The support proof then works for all reals. To cover the nonrandom reals over any fixed earlier chart c, it suffices to extend c by a real coding a null set containing every set with a null code in the c-extension.

## 2. A sufficient criterion for the binary step

Consider a complete Boolean algebra B with a dense set of positive elements given as the image of a second-countable metrizable space P, via a map \(u:P\to B^+\). Require that whenever \(s_n\to s\) there is a subsequence such that
\[
 u(s)\le\bigvee_k\bigwedge_{j\ge k}u(s_{n_j}).
 \tag{1}
\]
Countably many such spaces can be joined by disjoint union. The algebra is ccc. Otherwise take one representative of a dense refinement of each member of an uncountable antichain. The resulting uncountable subset of P contains a nonisolated point approached by distinct points of that subset, contrary to (1). More generally every uncountable family of positive elements has an infinite subfamily with positive meet. This follows by the same argument, allowing repeated representatives.

The criterion passes to countable direct limits by taking disjoint union and composing the maps with complete embeddings. It also passes to **any** binary amalgam generated densely by positive meets of images under two complete embeddings. Use the subspace of \(P_0\times P_1\) where the displayed meet is positive. Its image is dense by complete distributivity of a single meet over an arbitrary join in a complete Boolean algebra. Pass to subsequences successively for the two coordinates. Complete embeddings preserve all countable Boolean operations, and
\[
 (\liminf_j b_j)\wedge(\liminf_j c_j)=\liminf_j(b_j\wedge c_j).
\]
This proves (1) there. In particular both binary constructors, even over an arbitrary complete relative random subalgebra, preserve this criterion.

Ordinary random forcing satisfies (1) under the symmetric-difference metric, by passing to summable differences and applying the first Borel–Cantelli lemma. The amoeba poset of open sets U of measure \(<\varepsilon\), stronger by enlargement, satisfies it as well. Identify null-equivalent open sets for this auxiliary metric. They give the same Boolean element because compatibility depends on the measure of each pairwise union. The metric is separable by approximation by clopens. If \(\sum_n\lambda(U_n\triangle U)<\infty\), let \(V_k=U\cup\bigcup_{n\ge k}U_n\). These are conditions eventually. Every \(r\le U\) is compatible with all sufficiently late \(V_k\). So \(\bigvee_k[V_k]=[U]\) in the completion, taking only sufficiently late k. This proves (1).

The same examples can be taken in a second stage over a separable probability algebra B. Use a metric on pairs consisting of the measure distance of the base events plus the integral of the distance of the globally defined second-stage names. The latter take values in a separable metric space of measurable sets modulo null sets. Such names have measurable readings because the forcing is random. The integral metric is separable by simple-function approximation. Pass to a subsequence of summable differences. Almost surely the base indicators eventually agree, and the second-stage metric differences are summable, enough for (1) by the proofs above. These arguments do not cover a second stage over arbitrary B.

## 3. Failure at a dominating base

Let B add an eventually dominating \(h\in\omega^\omega\). Over B use a fresh random real z, thought of as independent Bernoulli bits \(z_{i,s}\), \(i\ge1,\ s\in 2^{<\omega}\), of parameters \(2^{-i-3}\). For each ground \(t\in 2^\omega\) take
\[
 E_t=\{z:\ \forall i\ge1\quad z_{i,t\restriction h(i)}=0\}.
\]
Every \(E_t\) has relative measure at least \(7/8\). But the meet of any infinite family indexed by a ground set of distinct t's is zero in the two-stage algebra. Indeed take countably many such t's in the ground. For each i one ground-computable integer distinguishes their first \(4^i\) members by initial segments of that length. Eventually \(h(i)\) exceeds these integers. The joint relative measure is then at most \((1-2^{-i-3})^{4^i}\) for every sufficiently large i, hence zero. In particular §2 is impossible even on a dense refinement. This by itself does not contradict ccc.

The same failure holds with any fixed amoeba poset of positive budget \(<1\) in place of the second random real, by starting i late enough that the open complements of \(E_t\) lie below the budget. A common lower bound on these open sets would have to include their union modulo null sets, of measure one. Alternatively the Boolean meet of all their images is zero since already some finite subfamily has union measure larger than the budget.

The countable sequence of amoeba forcings at arbitrarily small budgets indeed produces a null cover as in §1, by taking the intersection of the generic open sets. At a single stage every old null set can be included by enlarging any given condition within its strict budget.

## 4. A direct obstruction to ccc after two null covers

In fact the two null covers yield a failure of **ccc itself** at one binary join. No domination hypothesis and no hypothesis on the ground are needed.

**Theorem.** Work in any choice ground V. Let \(B_0\lessdot B_1\) be complete Boolean algebras with \(B_0\) forcing a compact positive \(K_0\subseteq 2^\omega\) consisting entirely of reals random over V, and \(B_1\) forcing a compact positive \(K_1\subseteq 2^\omega\) of reals random over the \(B_0\)-extension. Membership in the compact sets is via their codes. Extend \(B_1\) by one ordinary random real to obtain B. There are two complete embeddings of the ground random algebra into B such that the independent product of the quotients over this common algebra is not ccc.

A Borel null cover of all earlier null sets gives the stipulated compact set by inner regularity. These are exactly the covering operations proposed in §1. This theorem excludes the proposed ccc realization with arbitrary random embeddings, including over a ground with \(\omega_1\) inaccessible to reals.

### 4.1. Prescribing sparse bits inside a compact set

In the \(B_0\)-extension take strictly increasing integers \(h(i)\), \(i\ge1\), such that any prescription fixing at most \(4^i\) bits in \([h(i),h(i+1))\) for each i and fixing no earlier bits extends to a point of \(K_0\).

Here are details. Put \(m=\lambda(K_0)>0,\ M_i=\sum_{j=1}^i4^j\). Choose the cuts h so that the clopen outer approximation \(L_i\) to \(K_0\) at length \(h(i)\) satisfies
\[
 \lambda(L_i\setminus K_0)<m\,2^{-i-2-M_i}.
\]
Under the product probability with the prescribed coordinates frozen, \(L_1\) has probability at least m. On the first \(h(i+1)\) coordinates the new law is dominated by \(2^{M_i}\lambda\), so \(L_i\setminus L_{i+1}\) has probability at most \(m2^{-i-2}\). Therefore \(\bigcap_iL_i=K_0\) has positive probability. The estimates are finite and work with prescriptions first appearing in the later extension.

### 4.2. Many individually possible labels with few simultaneous splitting levels

On a second Cantor space let \(z_{i,s}\), \(i\ge1,\ s\in2^{<\omega}\), be independent Bernoulli variables with parameters \(2^{-i-3}\). For instance each variable indicates that a separate block of \(i+3\) fair bits consists of ones. For each ground \(t\in2^\omega\) the set
\[
 \limsup_i\{z:z_{i,t\restriction h(i)}=1\}
\]
is null with a code in the \(B_0\)-extension. Thus every point of \(K_1\) is eventually outside these events. Apply the Baire theorem to the closed support of \(\lambda\restriction K_1\), using the countably many closed sets of points avoiding these events from step N on. Some clopen C cuts out a positive-measure piece of the support contained in one such closed set.

For each ground t choose a positive condition in \(B_1\) witnessing this with a fixed C, N and positive rational r lower bounding the measure of the piece. Retain an uncountable set of ground t's with the same C, N and r. Denote their chosen conditions by \(q_t\). In the extension let T be the labels whose \(q_t\) hold.
For \(i\ge N\) the number \(l_i\) of distinct prefixes at length \(h(i)\) in T is bounded by
\[
 r\le(1-2^{-i-3})^{l_i},
 \qquad l_i\le2^{i+3}\log(1/r).
\]
Indeed if T is nonempty the common slice of the support of \(K_1\) by C avoids all \(l_i\) corresponding events simultaneously. The empty case gives the same bound.

Write \(\Delta(t,s)\) for the first position where distinct labels differ, indexed from zero. The number of distinct values of \(\Delta\) below \(h(i+1)\) on T is at most \(l_{i+1}\). Each such value is the level of a branching node in the binary tree on these prefixes. A nonempty finite binary tree with l leaves has at most \(l-1\) branching nodes. Fix a ground integer \(i_0\ge N\) such that \(2^{i+4}\log(1/r)\le4^i\) for all \(i\ge i_0\).

For each \(b=0,1\) take a \(B_1\)-name \(x_b\in K_0\) with bit b at every splitting level of T at least \(h(i_0)\). This is possible by §4.1. Both names are random over V. Indeed all the old null codes are avoided by the earlier compact set even after further forcing, by absoluteness of emptiness of a Borel set with a given code. Strengthen the \(q_t\) and retain an uncountable family deciding \(h(i_0)=d\) for one fixed d and having the same t-prefix of length d. The names T and \(x_b\) can be left unchanged.

### 4.3. The two embeddings and the antichain

In B write the fresh random real as a fair bit and an independent random real. Use \(x_b\) on bit 1 and that new real on bit 0, obtaining an everywhere random name \(y_b\) inducing a complete embedding of the random algebra. Completeness follows because the name avoids each old null set and random antichains are countable. Injectivity follows on bit 0. Replace \(q_t\) by \(p_t=q_t\wedge\{\text{bit}=1\}\). For each t its projections to the two random subalgebras are positive events \(D_t^0,D_t^1\) in the ground random algebra.

For any two positive events one has positive intersection with some finite-coordinate XOR translate of the other. Indeed the saturation of the latter under these translations is a tail event of positive measure, hence conull by independence. By countability of the translations retain an uncountable family and one fixed translation g such that
\[
                   \lambda(D_t^0\cap gD_t^1)>0
\]
throughout it. Thin once more so all retained t have the same prefix up to and including the last coordinate moved by g, if any.

Use two copies of B, identifying \(y_0\) of the first with \(gy_1\) of the second. The pairs \((p_t,p_t)\) are positive in the independent product of the quotients because their projections overlap. Two distinct such pairs cannot coexist. The first copy would force the common real to have bit 0 at \(\Delta(t,s)\), while the second forces bit 1 there, since the level is at least d and unaffected by g. This is the promised uncountable antichain.

Only positivity of each individual pair at an overlapping projection was used. Any alternative join preserving the embeddings and all such pairwise possibilities has the same obstruction.

## 5. One specified pair forces a collapse

Strengthen the theorem as follows. Choose the embeddings and one condition on each side whose projections overlap. **Every** join identifying the random images and keeping the specified meet positive forces, below that meet, that the entire ground continuum is countable. There is no need to preserve all other overlapping pairs. Thus even preservation of \(\omega_1\) cannot replace ccc in this approach.

Fix an injection \(\gamma:\omega^3\to\omega\) with \(\gamma(c,d,\ell)\ge\ell\). Write \(x(c,d,\ell)\) for bit \(\gamma(c,d,\ell)\). In the \(B_1\)-extension enumerate triples of a clopen C, an integer N and a reciprocal integer \(r=1/k>0\) by distinct indices c large enough that \(c\ge N,k,1\). Let \(U=(2^\omega)^V\). For each triple put
\[
 T_c=\{t\in U:\lambda(C\cap K_1)>r,\
 z_{i,t\restriction h(i)}=0\text{ on }C\cap\operatorname{supp}(\lambda\restriction K_1)
 \ \forall i\ge N\}.
\]
Use empty sets at unused indices. These sets cover U by §4.2. For \(i\ge c\) there are at most \(2^{i+3}\log(c+1)\) prefixes at \(h(i)\) in \(T_c\).

For \(b=0,1\) choose a point \(x_b\in K_0\) satisfying the following prescriptions at each sufficiently large i. For \(c,d\le i\) and \(\ell\in[h(i),h(i+1))\) require
\[
 x_b(c,d,\ell)=b
 \quad\text{if }\ell\in\Delta(T_c)\text{ for }b=0
 \quad\text{or }\ell\in\Delta(T_d)\text{ for }b=1.
\]
Here \(\Delta(T)\) denotes all splitting levels on T. This is possible by §4.1. The number of prescribed **physical** bits in a window i is bounded by
\[
 \sum_{j\le i}(j+1)^2\,2^{j+4}\log(j+1)
 =O\big((i+1)^2 2^i\log(i+1)\big)\le 4^i
\]
for all sufficiently large i, since a prescription in a later window cannot move a coordinate backward to this one. Ignore all initial i where the bound need not hold.

As before turn the two \(x_b\) into complete random embeddings using the auxiliary fair bit. Require that bit to be 1 on each side. By one finite XOR translate on the second embedding ensure the two required conditions have overlapping projections. In any join realizing this pair the names \(x_0,x_1\) agree outside a finite set. Write \(T_c^0,T_d^1\) for the respective covers of U. For fixed c,d every sufficiently late split on \(T_c^0\cap T_d^1\) would give opposite values to the same physical bit. Hence this intersection has bounded splitting levels, so is finite. As the intersections cover U, the collapse follows.

There is also a simpler iteration argument if arbitrary positive pairs have to be retained. One may keep continuum many labels in the thinnings of §4 since the ground continuum has uncountable cofinality. The countable finite-support product of copies of the bad binary join collapses the ground continuum via this antichain. Each member can be hit by adding a fresh coordinate, and the countably many coordinates together hit them all. The chart rules allow such a product by successive ordinary joins over the root and the countable direct limit.

## 6. Consequences within ZF + LM

For a prescribed increasing h call a set of integers S sparse for h if
\[
 |S\cap[h(i),h(i+1))|\le2^i
\]
eventually. In both statements one may replace \(2^i\) by **any** fixed sequence of finite bounds. In §4.1 choose a correspondingly larger finite quota at each i.

**Countability lemma.** Suppose \(U\subseteq 2^\omega\) and for every h there is a sequence \((S_c)_c\) of sets sparse for h and a cover \(U=\bigcup_c T_c\) with \(\Delta(T_c)\subseteq S_c\). Then U is countable. In particular this applies when \(|T_c\restriction h(i)|\le O_c(2^i)\) eventually.

For \(b=0,1\) let \(X_b\) be the set of all x admitting a countable cover of U by \(T_c\) such that for every c,d
\[
 x(c,d,\ell)=b
 \quad\text{on every sufficiently late }\ell\in
 \begin{cases}\Delta(T_c)&b=0,\\ \Delta(T_d)&b=1.\end{cases}
\]
No measurability restriction on the individual \(T_c\) is necessary. Both sets meet every positive compact set. Indeed apply §4.1 to that compact set, take a corresponding cover, and reindex the cover by delaying each index until its sparse bound holds thereafter. Use the prescription of §5. In the prefix-count variant delay until \(|T_c\restriction h(i)|\le i2^i\) holds for all subsequent i. The total number of physical bits prescribed per window is still \(O(i^3 2^i)\) eventually. Thus by LM both \(X_b\) are conull, so they have a common point. The intersections of the two witnessing covers are finite as in §5. They are finite sets of reals, thus canonically listable in lexicographic order. This proves countability without any choice.

**Charge version.** Let m be a finitely additive probability on all subsets of \(\omega\). Suppose \(U\subseteq(2^\omega)^\omega\) has
\[
                  m\{n:u(n)=v(n)\}=0\quad(u\ne v\in U).
\]
For each h suppose there are sets \(T_{c,n}\subseteq 2^\omega\) such that \(\bigcup_n\Delta(T_{c,n})\) is sparse for h for each c and
\[
            \sup_k m\{n:\exists c\le k\quad u(n)\in T_{c,n}\}
                            >1/2\qquad(u\in U).
            \tag{2}
\]
Then U is countable.

Use the same argument with \(X_b\) defined by existence of the arrays satisfying (2) and the eventual bit conditions on the **unions** of splitting levels over n. At a point of \(X_0\cap X_1\) each \(u\in U\) has a pair c,d with positive m-mass on the membership event in \(A_n=T^0_{c,n}\cap T^1_{d,n}\), by finite additivity. For these fixed c,d there is a finite bound B on \(|A_n|\) independent of n, since all their splitting levels lie below a common integer. At most \(kB\) different u can have membership mass at least \(1/k\). Indeed for each finite sublist they are pointwise distinct off an m-null set, so the sum of those masses is at most B. Taking the countable union over c,d,k proves the assertion since sequences of reals admit a fixed linear order.

This is a necessary property of a charge in ZF + LM. No uncountable U satisfying these hypotheses has been deduced from the existence of the charge. The strict threshold in (2) ensures that the two witnesses can be used together without countable additivity.

## 7. Arbitrary fixed positive thresholds

In (2) one may replace \(1/2\) by \(r(u)>0\), varying with u but fixed independently of h. It even suffices to have a single c with that much mass. For a fixed integer J restrict to those u for which \(r(u)\ge1/J\). Use \(J+1\) positions, numbered 0 through J, and the physical coordinates
\[
                  x(j,k,c,d,\ell),\qquad 0\le j<k\le J,
\]
again coded by distinct integers at least \(\ell\). For each position j form \(X_j\) of all x admitting a witnessing array of sets, with the following constraints.

* In comparisons where j is the first position, require bit zero at all sufficiently late splits of the c-th member, taking the union over n.
* In comparisons where j is the second position, require bit one at all sufficiently late splits of the d-th member, again taking the union over n.

Each set is conull by the same argument, since the number of coordinates to be prescribed per window increases by a bounded factor for fixed J. Choose one x and its finitely many witnessing arrays. For each u under consideration take one of its finite subunions at each position. The \(J+1\) events have sum of m-masses greater than one. Two therefore intersect with positive m-mass. Some c,d in their finite subunions also do. The counting argument of §6 applies to every fixed j,k,c,d, and proves countability at this J. For all J together use the fact that in ZF + LM a well-ordered union of countable sets of reals is countable.

For completeness the last step follows from §6 itself. As in the averaging obstruction (`randomness-averaging-obstruction.md`), every well-ordered union of null sets is null. At a hypothetical first positive partial union compare first-entry ranks on its square. Each of the two opposite relations has null vertical or horizontal sections, hence measure zero by compact inner approximation, but together they cover a positive square. Thus for U a well-ordered union of countable sets and a fixed h, union over t in U of the null limsup sets of §4.2 is null. First union separately over each countable set. This requires no simultaneous enumerations. Choose a compact positive \(K_1\) outside it and use §5 to produce a countable cover of U by sets with bounded prefix counts as in §6. Section 6 gives countability. This is another proof of a consequence of Glazer's well-ordered union result, with the same choice-free convention.

The forced collapse of §5 also applies under [the panel variant](agent-profiles-panel-chart.md) whenever the two covering steps are still available. Simply form the first compact set after the distinguished extension d. Then every chosen point and every finite XOR translate is in its stipulated conull set, by randomness over d. The auxiliary fresh random real used on the other side of the fair bit is there as well.

## 8. Consistency strength check for the finite charts

The two-color comparison in §§4–5 has a precedent in [Horowitz and Shelah, Theorem 6](https://shelah.logic.at/files/232850/1094-47.pdf). Their lower bound for measurability without countable choice is compatible with the [finite chart construction](charge-checkpoint-2026-12-16-finite.md). The following computation makes the distinction precise.

Use the ordinary random and binary quotient constructors from that construction, with a countable set of labels. At the end of every nonroot constructor with preliminary algebra B, collapse the ground cardinal \(\lvert B^\omega\rvert\) to countable. This counts all names for reals of the preliminary model, and gives all required enumerations. The designated compact sets are chosen after this collapse. If needed the trivial preliminary unary successor can first add a random real. Use conventional small presentations of the algebras.

Put \(\kappa=\beth_\omega^V\). Every particular finite chart has a forcing of size less than \(\kappa\). This follows by finite recursion since a completion costs at most one power set, names for real codes are covered by \(B^\omega\), and a relative product of quotients has a dense presentation of triples of a base condition and one condition from each ground algebra. For the last assertion strengthen at the base to decide the two ground representatives of the quotient conditions. The collapse above also costs only finitely many power sets. There is no need for a bound on the size of the entire symmetric forcing to conclude that \(\kappa\) remains uncountable **in the symmetric model**. A real coding a well-order of that type would localize to a single chart by [finite chart audit](agent-lifts-finite-chart-audit.md) §3. A chart of size \(\tau<\kappa\) has at most \(\max(\omega,\tau)\) possible ordinal values across all entries of any one name for an ordinal sequence of length \(\omega\). It cannot make \(\kappa\) countable. Well-order type of the localized real is absolute.

Conversely there are present charts with algebras of arbitrarily large cardinality below \(\kappa\) in the sense of unboundedness. Starting with a present chart, append one of the indicated unary extensions, using the density of occurrence up to relabelling over that chart. The collapse supplies an antichain of size \(\lvert B^\omega\rvert\) by specifying the first value of its enumeration. The completed successor algebra therefore contains at least \(2^{\lvert B^\omega\rvert}\) elements. The next successor counts all ground ordinals below the size of this algebra. Applying this finite argument at each natural depth shows that every ordinal less than \(\kappa\) is countable in the symmetric model. No simultaneous choice of charts there is required.

Consequently \(\omega_1=\beth_\omega^V\) in this implementation, with the old cofinal sequence witnessing cofinality \(\omega\). This entails failure of countable choice already for sets of reals, by considering real codes of well-orders of the respective types in that sequence. It is consistent with the weaker lower bound of being a limit cardinal in L. The argument uses only the finite chart localization and successor operations, independently of the temporal assignment theorem.
