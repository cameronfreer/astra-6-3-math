# Prescribing a trace at the first countable limit

Working proof for scrutiny. This addresses an actual limit of the [binary coding steps](negative-regular-binary-coder-2026-12-11.md). It is conditional on the coding lemmas there and in the [real case](negative-two-dependent-cuts-2026-12-11.md). It does not yet give a class construction.

## Target

Work with \(\kappa_i=\aleph_i^L\) for \(i<\omega\), \(\theta=\sup_i\kappa_i\), \(k=(\theta^+)^L\). The same argument works starting at a higher infinite regular cardinal of \(L\) and using successive cardinals. Let \(U=L[z]\) have the same ordinal sequences of length at most \(k\) as \(L\), where \(z\subseteq(k^+)^L\). First use the binary coder \(Q=Q_z\) at \(k\), with generic \(x_*\subseteq k\) and \(X_*=U[x_*]=L[x_*]\). Write \(Q_i(y)\) for the coder at \(\kappa_i\) with upper input \(y\subseteq\kappa_{i+1}\).

We seek an \(X_*\)-forcing \(P^0\) with tails \(P^n\) such that its generic gives

\[
 X_n=X_*[G_n]=L[x_n],\qquad
 X_n=X_{n+1}[x_n]\ \text{via }Q_n(x_{n+1}),\qquad
 \bigcap_{n<\omega}X_n=X_*.
\]

The forcing \(Q*P^n\) is to be \(<\kappa_n\)-distributive over \(U\). No independence between the coordinates is assumed. We use only constructible data for defining \(P^n\) from \(x_*\).

## 1. Local hypotheses and rectangles

For a binary coder condition \(t\) at \(i\), its certificate is an initial segment of the upper input of length \(d(t)<\kappa_{i+1}\) witnessing that it is available, together with its stage tag if needed. Identical trees with different certificates can be kept as equivalent conditions. The top requires no input. Restrictions to nonempty basic cylinders retain the certificate. The stem of a tree is the common initial segment of all its branches, and can be lengthened arbitrarily below \(\kappa_i\) by a basic restriction. For \(i=0\) use perfect trees on the reals if \(\kappa_0=\omega\).

The needed closure convention is as follows. A descending chain of fewer than \(\kappa_i\) trees, simultaneously valid along one history, has a lower bound certified by the union of the histories already supplied. At a limit of ranks the intersection is included before the next bit is used. At a fixed last rank one may restrict the intersection to a basic piece of a last-rank tree. The relevant rank and clopen intersection properties are in the binary coding note. In applying this to a partial history one can first complete it by zeros in \(L\), then use only the indicated ranks. We always take the actual requested bits from the longer stem above.

A rectangle starting at \(n\) is a constructible sequence \(p=\langle p_i:i\ge n\rangle\) of trees with certificates such that the stem of \(p_{i+1}\) extends the certificate for \(p_i\). The order is coordinatewise inclusion of trees. Keep all such rectangles in the ground alphabet \(B_n\), of size at most \(k\) in \(L\) by GCH. Write \(\le^*\) for inclusion at every sufficiently late coordinate. An initial segment of a rectangle may be discarded. A tail can be strengthened arbitrarily while the earlier coordinates are left alone, since stems only grow.

Two elementary operations are useful.

* A descending chain in \(B_n\) of length \(<\kappa_n\) has a lower bound by taking coordinatewise lower bounds as above. The union of the upper stems is respected by the upper tree chosen. When only a tail is being constructed, keep a previously valid prefix if the new tail strengthens the old one.
* Given an eventual strengthening \(v\le^*p\), follow \(p\) up to a sufficiently late cutoff and \(v\) thereafter. This gives an actual strengthening of \(p\). In particular, a countable decreasing sequence modulo finite can be diagonalized by taking progressively later finite or infinite blocks. At each change of block the new rectangle must extend the preceding rectangle at the first coordinate of the new block. This also preserves the certificate across the boundary.

For later use, at a fixed \(m\) one can increase the rank of the tree at \(m\) above a prescribed \(\alpha<\kappa_{m+1}\). First lengthen the stem at \(m+1\) enough to decide the history through a sufficiently high new marker. Then choose a seed at that marker inside the tree at \(m\). This changes only two coordinates. One can instead just lengthen a stem as needed.

## 2. Two combinatorial devices in \(L\)

Use a square sequence \(C_\eta\) at \(\theta\) with the following guessing property. For each club \(D\subseteq k\) and each nonzero limit order type \(\tau<\theta\) one can find \(\delta<k\) with \(\operatorname{otp}(C_\delta)=\tau\) and every successor-indexed element of \(C_\delta\) in \(D\). In particular the nonzero accumulation points are also in \(D\). This is supplied by [Rinot, The Ostaszewski square and homogeneous Souslin trees](https://papers.assafrinot.com/rinot11.pdf) under GCH and Jensen square in \(L\). It still applies to clubs in \(U\), since \(U\) has no new subsets of \(k\).

For \(\eta<k\) of cofinality \(\omega\), fix a map \(c_\eta:{}^\eta2\to\mathcal B\) in \(L\), where \(\mathcal B\) consists of pairs \((n,p)\) for \(p\in B_n\). Require that it takes every value on the set of cofinal paths of every binary subtree of \({}^{<\eta}2\) having at most \(\theta\) nodes and \(k\) paths at height \(\eta\). There are at most \(k\) such trees since \(2^\theta=k\) and \(k^\theta=k\) in \(L\). Enumerate tree and target pairs in order type at most \(k\), choosing a fresh path each time. Where the requirement is empty, use any function.

**Reading a prescribed value.** In \(U\) let \(N\prec H_\Xi\) be an elementary submodel of size \(\theta\), containing the relevant data, with \(\theta+1\subseteq N\) and \(N\cap k=\eta\) of countable cofinality. If \(q\in Q\cap N\), every \(c_\eta\)-value occurs on a node of \(q\) at height \(\eta\).

To see this, choose a sequence of ordinals in \(N\cap k\) cofinal in \(\eta\). Build binary fronts in \(q\) in countably many batches, each front in \(N\). At batch \(j\) split through \(\kappa_j\) binary choices above each current node, and raise all endpoints beyond the \(j\)-th ordinal on the chosen cofinal sequence. This is possible by closure of the tree and splitting above every node. Each finite batch can be chosen by elementarity. Its size is less than \(\theta\), so all its nodes belong to \(N\), at heights below \(\eta\). The union of the fronts and their proper initial segments has at most \(\theta\) nodes. There are \(2^\theta=k\) cofinal paths through it, each giving a node of \(q\) at \(\eta\) by closure. The subtree and its paths are old by the sequence agreement with \(L\). This proves the claim. The same reasoning works for any prescribed basic restriction of \(q\) in \(N\).

## 3. Trace on a history

In \(L\), for each binary history \(s\) of length \(\eta<k\), construct a rectangle \(r_s\in B_0\) by recursion. Write \(r_\xi=r_{s\restriction\xi}\) within a history. Require

1. \(r_s\le^* r_\xi\) for all \(\xi<\eta\).
2. At a nonzero limit \(\eta\), whenever \(\operatorname{otp}(C_\eta)<\kappa_i\), require \(r_s(i)\le r_\beta(i)\) for every \(\beta\in\operatorname{acc}(C_\eta)\) below \(\eta\).
3. At a limit of cofinality \(\omega\), if \(c_\eta(s)=(n,p)\), impose \(r_s\restriction[n,\omega)\le p\) as an additional requirement whenever it is consistent with (1) and (2), meaning some rectangle exists with all three properties.

Start with tops. At a successor split the preceding rectangle into two refinements by taking disjoint basic pieces of each tree, using the new bit to choose a side. Use the \(L\)-least suitable choices throughout.

**Existence at limits.** At a coordinate \(i\) where (2) applies the mandatory trees are decreasing by coherence of square, and fewer than \(\kappa_i\) in number. If the accumulation points are cofinal and \(\operatorname{otp}(C_\eta)<\theta\), then for all sufficiently large \(i\) take lower bounds of those trees. For such \(i\) the histories are consistent since the trees at \(i+1\) are decreasing on the same indices. Earlier coordinates subject to no requirement can be tops. This gives (1) by transitivity. At an initial segment where (2) does apply, use the same lower bound rule. The set of coordinates where (2) applies is a tail or empty.

In the remaining cases the cofinality is \(\omega\). If the accumulation points are bounded and nonempty they have a maximum \(\gamma\). Use \(r_\gamma\) as an initial baseline in that case and tops otherwise. For order type \(\theta\) there are no mandatory indices and one may use tops even when there are cofinally many accumulation points. Diagonalize over any cofinal \(\omega\)-sequence of earlier rectangles, above \(\gamma\) if present. At the \(j\)-th block start choose the cutoff so the chosen rectangle is below all earlier chosen ones and the baseline from that cutoff on. This gives (1) and (2).

**An instance when (3) is possible.** Suppose \(\operatorname{acc}(C_\eta)\) is empty or has a maximum \(\gamma\), \(\operatorname{otp}(C_\eta)<\kappa_n\), the rectangle \(p\in B_n\) extends the baseline from \(n\) on, and some earlier \(r_\xi\le^*p\). Graft \(p\) onto the baseline at \(n\). Diagonalize as in the preceding paragraph, starting above \(\xi,\gamma\) and taking the grafted rectangle as the baseline. For coordinates governed by (2) the old maximum already extends all earlier mandatory trees there. Hence the resulting rectangle meets all three requirements.

## 4. Lifting the trace

In \(X_*\) put

\[
 P^n=\{p\in B_n:\exists \xi<k\ (r_{x_*\restriction\xi}\le^*p)\}.
\]

These are ordered by actual coordinatewise strengthening. Finite changes giving valid rectangles preserve membership. Discarding the first coordinate projects \(P^n\) onto \(P^{n+1}\). To lift a tail strengthening, keep the earlier tree. To realize an arbitrary tail initially, use the top for the first tree.

The quotient over a tail generic is exactly the available \(Q_n(x_{n+1})\), up to forcing equivalence, with \(x_{n+1}\) obtained by union of stems in that tail. In fact a surviving pair consists of a tree certified by the stem of some condition in the tail filter, together with that tail condition. The first trees are precisely those certified by some prefix of \(x_{n+1}\), by density of arbitrarily long stems. A stronger available tree can be substituted by strengthening the tail in its filter to cover the longer certificate. Compatibility of surviving pairs is thus equivalent to compatibility of the first trees. Throughout, trees and certificates are the constructible ones. The identification with the full history-based construction uses the sequence agreement proved next.

## 5. Distributivity of the combined forcing

Fix \(n\). Work in \(U\) with the iteration \(Q*P^n\). There is a dense collection of pairs \((q,p)\) where \(p\in B_n\) is an actual old rectangle and, for some \(\xi\) no greater than the length of the stem of \(q\),

\[
 r_{\operatorname{stem}(q)\restriction\xi}\le^*p.
\]

Strengthen to decide the rectangle, a witness and the prefix through that witness. This uses basic restrictions of the tree. Call these pairs certified. We may also use a specified prefix of the stem instead of the full stem.

Take \(\rho<\kappa_n\) many dense open sets and a starting certified pair. The finite case is immediate, so assume \(\rho\) is an infinite cardinal. In particular \(n\) is an index with \(\kappa_n>\omega\). Form a continuous chain of elementary submodels of a large \(H_\Xi^U\) of size \(\theta\), containing \(\theta+1\) pointwise and all the parameters, including the starting pair, the sequence of dense sets, and a fixed well-order for least choices. Use the club of intersections with \(k\). The following care about limit choices is useful. We may take the hulls \(N_\eta\) of all ordinals below \(\eta\) and the fixed parameters under fixed Skolem functions, at club many closure points \(\eta\). Every element chosen by a fixed first-order least-choice procedure in the previous parameters and ordinals below \(\eta\) belongs to \(N_\eta\).

Choose \(\delta\) as in Section 2 for this club and order type \(\omega\cdot\rho\). Write \(\eta_j=C_\delta(\omega\cdot j)\) for \(0<j<\rho\) using zero-based enumeration, and \(\eta_\rho=\delta\). At a successor endpoint \(\eta_{j+1}\) the earlier nonzero accumulation points are empty or have maximum \(\eta_j\). The endpoint has cofinality \(\omega\). All these endpoints are closure points. At every endpoint, the square predecessors are exactly the earlier endpoints, by coherence. Their order types are below \(\kappa_n\).

Maintain a certified pair whose lower rectangle at endpoint \(j>0\) is \(r_{x_*\restriction\eta_j}\restriction[n,\omega)\), with the prefix decided by the upper tree. At zero use the starting pair, with a prefix witnessing its membership. At a successor endpoint first meet the \(j\)-th dense set by a certified pair \((q,p)\) extending the current one, chosen in \(N_{\eta_{j+1}}\). Its certificate witness is below \(\eta_{j+1}\). By Section 2 take a node \(s\) of \(q\) at \(\eta_{j+1}\) with \(c_{\eta_{j+1}}(s)=(n,p)\). Restrict \(q\) to that node. Section 3 now applies to the baseline, since the actual \(p\) extends the preceding endpoint rectangle on the entire tail from \(n\). At the first endpoint the baseline is top. Thus \(r_s\) actually extends \(p\) on that tail. Use this as the next certified pair.

At a limit index \(j\le\rho\) take a lower bound of the upper trees by \(<k\)-closure. It forces the union \(s\) of the previously decided prefixes, of length \(\eta_j\). The rectangle \(r_s\) extends all earlier endpoint rectangles on the entire tail from \(n\) by (2). Use that rectangle restricted to this tail. The outcome is again certified.

To justify model membership at the successor steps, use the least choices at all steps, including the choice of lower bound and of the color witness. Each previous run through endpoint \(j\) is recoverable by the same recursion from the fixed parameters, the index \(j\), and the ordinal \(\eta_j\), since \(C_{\eta_j}=C_\delta\cap\eta_j\). Thus even at limits the entire previous run is in the next hull. The initial case uses the fixed starting data. This avoids a closure assumption on the hulls under \(\theta\)-sequences.

The final pair meets all the dense sets. This proves \(<\kappa_n\)-distributivity. Since \(Q\) is \(<k\)-closed and \(U\) agrees with \(L\) on all ordinal sequences of length at most \(k\), \(X_n\) has no new ordinal sequences of length \(<\kappa_n\) over \(L\).

## 6. Recovering all the inputs

Take \(G_0\) generic for \(P^0\) over \(X_*\), let \(G_n\) be the projected filters, and let \(x_n\) be the union of stems at \(n\). In \(X_{n+1}\) the history \(x_{n+1}\) has constructible bounded initial segments, and the trees with the appropriate certificates are exactly the constructible system along this history. This follows from the agreement on ordinal sequences of length \(\le\kappa_n\), by Section 5 at \(n+1\).

Before proving \(X_{n+1}=L[x_{n+1}]\), use only the elementary tree and marker properties of that system. Every old marked family along the history is predense. This follows from the local covering rule at each later stage and the presence of a new seed inside every earlier condition. The two sibling families are disjoint in a way witnessed by basic neighborhoods on splitting fronts. Every path arising here still has all its initial segments of length below \(\kappa_n\) in \(L\), by Section 5 at \(n\). Thus the front witnesses apply to it. By the decoding argument of the binary coding note, the generic path \(x_n\) determines its tree filter by membership in the trees and determines the successive bits of \(x_{n+1}\) by the sibling markers. All these readings use constructible data and the specified ordinals. They do not use a chain condition in \(X_{n+1}\) or a guess about the full history. Consequently \(L[x_n]\) contains the sequence \(\langle x_i:i\ge n\rangle\) by uniform recursion.

For every \(\xi<k\) the actual sequence of paths lies in the trees of \(r_{x_*\restriction\xi}\) on a tail. Indeed below any rectangle in \(P^n\) take a witness to membership, then go to a trace stage above both that witness and \(\xi\), and graft this later rectangle onto the given one sufficiently far out. This is a dense requirement for the given \(\xi\). At each successor of the trace, the two potential refinements have disjoint path sets at each coordinate. Thus from the actual sequence one can recursively read the bit of \(x_*\) as the unique side whose trees contain those paths eventually. All the histories used for the recursion are in \(L\). This gives \(x_*\in L[x_n]\), hence \(X_*\subseteq L[x_n]\).

For clarity, a rectangle \(p\in P^n\) belongs to \(G_n\) exactly when \(x_i\) is in its \(i\)-th tree for every \(i\ge n\). The forward implication is immediate. For the converse, the preceding grafting argument applied to the witness for \(p\) shows that for some \(m\ge n\), \(p\restriction[m,\omega)\in G_m\). This uses the actual eventual extension of the witness by a rectangle in the generic, and does not require all path-compatible rectangles to be jointly valid. Descend the finitely many remaining steps using the two-step factorization in Section 4. At each step the upper tail condition is in its filter and the first tree belongs to its quotient filter by path membership, so the combined condition belongs to the generic. This proves the criterion. Therefore \(G_n\in L[x_n]\) and \(X_n=L[x_n]\).

We can now use the full coding theorem at every \(n\), since its hypotheses have been established without using the theorem's chain-condition or minimality conclusion. In particular the step from \(X_{n+1}\) to \(X_n\) is \(\kappa_{n+1}\)-cc, adds a non-OD \(x_n\), and every ordinal set in \(X_n\setminus X_{n+1}\) constructibly generates \(X_n\).

## 7. Computing the intersection

Work over \(X_*\) with \(P^1\), which adds no countable ordinal sequences by Section 5. Use the complete Boolean algebra \(B\) of \(P^1\) and its decreasing tail subalgebras \(A_m\), for \(m\ge1\). Put \(C=\bigcap_m A_m\). For \(p\in P^1\) the least upper projection of \(p\) to \(A_m\) is its tail at \(m\), pulled back to \(B\). This follows from the literal tail lifting property. The projection to \(C\) is the increasing join of these tail projections because that join can be computed on every tail. For each fixed \(p\), the join is \(1\). Indeed below any rectangle \(q\) a sufficiently late trace stage extends both \(p\) and \(q\) eventually. Grafting that rectangle onto \(q\) late enough gives a refinement below a tail projection of \(p\). Thus the complete intersection \(C\) is trivial, since projections of rectangles are dense there.

If an ordinal subset \(y\) belongs to every \(X_m\) for \(m\ge1\), choose a membership name for \(y\) over each \(A_m\). Their countable sequence is old by the absence of new countable ordinal sequences, using one old well-order of the set of all such names on the fixed ordinal. For each bit take the Boolean limsup of the corresponding values. It lies in \(C\) since it can be computed on every tail. Its membership in the actual generic agrees with the bit, since the old families have unanimous membership and the generic respects their old joins and meets. Thus \(y\in X_*\). Rank induction using well-orders of rank segments in \(X_*\) reduces arbitrary sets to this case. We have proved \(\bigcap_{n<\omega}X_n=X_*\).

In particular every inner model of ZFC inside \(X_0\) that is not contained in \(X_*\) equals one of the \(X_n\). Take the least \(n\) for which it is contained in \(X_n\) but not \(X_{n+1}\), and use an ordinal code for an element witnessing the difference. The same argument applies to \(X_*/U\). Thus every inner model of \(X_0\) not contained in \(U\) fails self-HOD. The construction is set forcing over \(U\), so it does not remove any self-HOD grounds already below \(U\).

## 8. Preservation at the cut

Each \(\kappa_m\) is regular in \(X_m\) by Section 5. The finite lower iteration from \(X_m\) to \(X_0\) preserves it by the chain conditions of Section 6. Thus \(\theta\) is still a cardinal. To see that \(k\) remains regular, work first in \(X_1\). Given \(f:\theta\to k\) there, each \(f\restriction\kappa_m\) for \(m\ge1\) has range covered by a set of size at most \(\kappa_{m+1}\) in \(X_{m+1}\). Use the finite iteration down to \(X_1\), of density at most \(\kappa_{m+1}\) there, and collect possible values of a name. To put a cover in \(X_*\) instead, use the \(\kappa_{m+1}\)-chain condition of this finite iteration and regularity of \(\kappa_{m+1}\). Fewer than \(\kappa_{m+1}\) many ordinals suffice to cover the range, so an enumeration belongs to \(L\) by Section 5. The countably many old covers can be chosen as an old sequence by countable distributivity at \(1\). Their union is bounded in \(k\). The final step down to \(X_0\) preserves regularity by its chain condition. Larger cardinals are preserved over \(X_*\) by the size of \(B_0\), which is at most \(k\) for the rectangle alphabet of Section 1.

## Open obligations

The proof uses one boundary at a singular cardinal of countable cofinality, with no earlier internal limit constraints on the sequence of rectangles. It does not yet iterate through a limit of earlier limits. In particular a rectangle admissible at an earlier limit need not remain so after an arbitrary cofinal sequence of lower changes. A class construction must ensure the compatibility of those requirements, establish preservation and ZFC for the full forcing, and eliminate the final set ground \(U\) of this test.
