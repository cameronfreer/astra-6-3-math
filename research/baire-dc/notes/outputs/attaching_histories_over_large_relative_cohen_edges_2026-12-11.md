# Attaching histories over large relative Cohen factors

11 December 2026. This result allows the whole parameter algebra to move in the approximation. It proves ccc for a new family of amalgamations, including repeated attachments with different embeddings on the old side.

Call a history in this note an iteration of the two operations in [Full covering stages and sweet amalgamation](full_covering_stages_and_sweet_amalgamation_2026-12-11.md), with the countable memories of §3 there. Write \(S\) for its completion. Let \(A\) be any chronological prefix of \(S\), and
\[
                   A\lessdot H\lessdot S .
\]
Assume \(H\) is generated completely by \(A\) and countably many elements, and in the \(A\)-extension \(H/G_A\) adds no function eventually dominating every function in the \(A\)-extension, on any positive cone. In particular \(H\) can be \(A\) followed by an **arbitrarily marked relative Cohen real**. In this case the hypothesis follows directly by enumerating the countable forcing below any condition, assigning arbitrarily large fresh indices to each condition, and bounding a possible value of the named function strictly at each assigned index.

**Theorem.** A finite-support iteration is ccc if each step is either full UM over its predecessor or a fixed attachment of such an \(S\) over such an \(H\), with an arbitrary specified complete embedding of \(H\) in the predecessor. Different steps may use different histories, prefixes and embeddings. No bound on the size of \(A\) is required.

The hypothesis on the incoming \(S\) refers to its presentation before attachment. The theorem does not yet allow an arbitrary iteration produced by the theorem itself to serve as an incoming \(S\).

## Conditional projection

Choose a fixed countable closed selection of tail positions above \(A\) which, together with the whole prefix, supports \(H\). Such a choice exists by capturing the additional generators, including the tail parts of their memories. Denote the selected completion including \(A\) by \(K\). All this is fixed for the given attachment.

Use the diagrams of [the selected convergence theorem](projected_convergence_for_selected_iterations_2026-12-11.md) on the incoming side, but stop the recursion at \(A\). For every node record its restriction to \(A\) as one Boolean value. Use a fixed countable enumeration by potential addresses, putting one for unused addresses, with existence or absence included among the eventual finite matching tests. Thus for an incoming raw target \(p\) and approximating \(p_n\) one has arrays
\[
                  a_k,\quad a_{nk}\in A\qquad(k,n<\omega).
\]
They use only the data of \(p\) and of \(p_n\), respectively. No test condition is involved. Tail domain comparisons, class tests for the ground sweet labels and antichain answers are matched exactly as in the selected convergence theorem. Membership in the chosen countable tail selection and comparisons with each of its fixed indices are included. These tests are available when the incoming history, the prefix and the chosen tail selection belong to the elementary submodel.

In \(W[G_A]\) write \(L_m\) for the set
\[
 \{n\ge m:(\forall k<m)\ (a_k\in G_A\ \Longrightarrow\ a_{nk}\in G_A)\}.
\]
The sets decrease. They are not assumed infinite. For any fixed raw \(t\in S\), put \(b=\pi_H^S(p\wedge t)\) and \(b_n=\pi_H^S(p_n\wedge t)\).

**Conditional bound.** In \(W[G_H]\),
\[
          b\in G_H\quad\Longrightarrow\quad
          (\exists m)(\forall n\in L_m)\ b_n\in G_H. \tag{3}
\]

First take any infinite \(U\in W[G_A]\) almost included in every \(L_m\). In that model, along \(U\) one has the projection inequality of the selected convergence theorem over the tail selection, with \(K/G_A\) the selected algebra. Here are the details needed for using that proof in an extension.

* Factoring at the chronological cutoff gives the tail finite-support iteration. A node with its \(A\)-restriction in the generic gives a valid tail condition, and its approximating nodes are eventually valid along \(U\). A node whose restriction is absent has zero target and needs no lower bound. At any deciding antichain the surviving entries remain predense below the surviving prefix by factorization. When a target entry is used, its corresponding approximating entry survives eventually. The original address numbers can be kept, with holes.
* The induction starts at the trivial tail with precisely the implication about the restrictions to \(A\). At an unselected common position it suffices to compare the finite tree answers or the projected fixed label guards. At a selected tree position apply the compact tree argument (2) of the selected convergence theorem inside the current selected predecessor extension. All the needed sequences of possible finite answers belong to that model, since \(U\) was chosen in the prefix model. Tests in a factored algebra may be refined by surviving ground raw conditions. As in that theorem one takes joins over these refinements.
* At a fixed attachment the labels used before restricting to \(U\) form a ground sequence satisfying the sweet class tests eventually. Its Boolean tail bound holds in the ground and is preserved under the indicated complete embeddings. It also holds after factoring by \(A\) and passing to **any** infinite subsequence. This uses preservation of the ground countable Boolean calculation by factorization. It requires no sweetness of an old presentation in an extension. A retained attachment has its whole root in the selection including the prefix, as required.

These observations apply to every node in the same induction. If the restriction of \(t\) is absent, the conclusion is vacuous. Project further from \(K/G_A\) to \(H/G_A\). We obtain in the \(H\)-extension, if \(b\in G_H\), that all but finitely many \(n\in U\) have \(b_n\in G_H\). This applies to every such \(U\) of the \(A\)-extension.

Now suppose (3) fails and choose \(f(m)\in L_m\) with \(b_{f(m)}\notin G_H\) for each \(m\). By the hypothesis on \(H/G_A\) there is \(g\in W[G_A]\cap\omega^\omega\) with \(g(m)>f(m)\) infinitely often. In \(W[G_A]\) put
\[
                   U=\bigcup_m (L_m\cap [m,g(m)]) .
\]
This set is almost contained in every \(L_j\), because the portions for \(m<j\) are finite. It contains infinitely many distinct failures since \(f(m)\ge m\). This contradicts the preceding conclusion and proves (3).

Equivalently, let \(e_{nm}\) in \(A\) denote the conjunction of \(a_k\to a_{nk}\) for \(k<m\). Then in the ground algebra \(H\)
\[
       b\ \le\ \bigvee_m\bigwedge_{n\ge m}(\neg e_{nm}\vee b_n). \tag{4}
\]
The finite list of obligations in a term of (4) depends on the incoming target diagram. The bound \(m\) can also depend on the fixed test \(t\) and the generic.

## Proof of the theorem

Run the diagram ccc induction of Lemma 2 of the first note on the outer iteration. At an attachment use incoming raw labels from the history. At that entry record the stopped incoming diagram just described. Also, for each \(m<\omega\) and \(J\subseteq m\), using the old-side embedding, choose a countable maximal antichain of raw old-side refinements below
\[
             (r\restriction i)\wedge\bigwedge_{k\in J}a_k,
\]
where \(r\) is the current outer node and \(i\) this entry. Include the antichain entries as additional old-side children at cutoff \(i\). Use an empty list for zero and repeat entries of nonempty finite lists. Match the empty or nonempty flags eventually at each fixed address. Predecessor ccc suffices for these choices. At an approximating node the corresponding child strengthens \(r_n\restriction i\) and all the corresponding \(a_{nk}\) for \(k\in J\).

The combined diagrams are countable. Their outer recursion decreases the cutoff, and each incoming diagram is already a countable record. The same finite-test elementarity argument applies. At a literally shared outer position its history and designated tail selection are in the model. Thus the stopped incoming diagrams satisfy the hypotheses used for (4), including eventual avoidance of any fixed unshared ordinal in an incoming domain.

In the outer compatibility induction the only new case is when the last common position \(i\) is such an attachment. Let \(p,t\) be the two incoming labels of the target and the fixed outer test, and let \(q\) be the fixed outer test prefix. The element \((r\restriction i)\wedge q\wedge b\) is positive in the predecessor. By (4) refine this element to a positive part below one term \(m\), and decide the first \(m\) values \(a_k\) there. Let \(J\subseteq m\) be exactly the true indices. Take a compatible entry of the additional antichain for \(m,J\) and a fixed raw \(u\) below this entry and the refined part. The induction at \(i\) makes the corresponding approximating child eventually compatible with \(u\). A common refinement forces \(e_{nm}\), since the child enforces the positive obligations and \(u\) decides the antecedents. It therefore forces \(b_n\) by (4) and the choice of the term. This supplies the compatible incoming meet. Paste the disjoint remaining tails as before. Taking the fixed test equal to the target rules out an uncountable antichain.

## Consequences and boundary

For two such histories sharing a relative Cohen edge above an initial stage of the incoming one, the free amalgam is ccc. One can make a tree of copies with different edge identifications by inserting vertices after their parents. The map on the already constructed side only needs to be complete. In particular this permits a whole round of simultaneous identifications over different earlier parameter stages. Every stage embeds completely, since a fixed attachment is the ordinary quotient construction.

The remaining issue for iterating that round is the conditional projection assertion for a history that **already contains** such large attachments. At a countable selection cutting across an earlier uncountable root, the retained fixed label need no longer have its survival guard in the selected predecessor. The proof for retained fixed labels in the selected convergence theorem uses exactly this fact. Merely discarding the large root, or treating it as countably supported on account of its final Cohen coordinate, does not justify the next round.
