# Full covering stages and sweet amalgamation

Research proof, 11 December 2026. The target here is [Judah–Shelah, Sh:446, Theorem 1.2](https://shelah.logic.at/files/94693/446.pdf#page=3). The [withdrawal](https://shelah.logic.at/papers/446/) applies to the original argument. This is a different construction. It uses neither a closure assertion for the forcing of towers nor a Knaster assertion for arbitrary quotients.

**Claim.** Over a ground model \(W\) of ZFC there is a ccc set forcing giving a ZFC model in which every boldface projective set of reals has the Baire property and \(\operatorname{add}(\mathcal M)>\omega_1\). Thus the relative consistency assertion starts from \(\operatorname{Con}(\mathrm{ZF})\), by first passing to the constructible universe.

We use Cantor space, and use \(\le\) for stronger. Identify conditions with their Boolean values when taking meets. All the algebras, diagrams, projections and complete embeddings in the construction are ground objects. In particular a fixed quotient and a forcing defined anew by a formula in an extension play different roles.

## 1. A convergence fact for sweetness

For \(H\lessdot S\) write \(\pi_H^S(x)\) for the least element of \(H\) above \(x\), identifying \(H\) with its image. This map preserves all joins, is monotone, and commutes with intersection with an \(H\)-element. The same notation allows a specified embedding in place of an inclusion.

Use classical sweetness as in [Rosłanowski–Shelah, Sh:672, Definition 4.1.2](https://shelah.logic.at/files/95909/672.pdf#page=58). A sweet completion has a forcing presentation with dense \(D\) and refining equivalences \(E_n\) on \(D\) with countably many classes each. Classes are directed towards stronger conditions. For \(p\le s\) in \(D\) and \(k\) there is \(N\) such that every member of \([s]_{E_N}\) has a strengthening in \([p]_{E_k}\). Also, given \(s_n E_n s\), for every \(N\) there is a strengthening of \(s\) in \([s]_{E_N}\) below all \(s_n\) for \(n\ge N\). We keep the presenting labels even if their Boolean values coincide.

**Lemma 1.** If \(s_n E_n s\) for all sufficiently large \(n\), then
\[
 s\le\bigvee_m\bigwedge_{n\ge m}s_n.
\]
Consequently, for any \(v\in S\),
\[
 \pi_H^S(s\wedge v)\le
 \bigvee_m\bigwedge_{n\ge m}\pi_H^S(s_n\wedge v). \tag{1}
\]

Indeed, below any positive part of \(s\) take a presenting condition \(p\in D\) strengthening \(s\) in that part. By lifting with \(k=0\) and directedness, all members of some \([s]_{E_N}\) are compatible with \(p\). Increase \(N\) past the finite exceptions and replace the exceptional terms by \(s\). Fusion gives an element of this class below the tail, hence a positive part of \(p\) below the tail. This proves the first inequality by density. Intersect with \(v\) and project. Projection preserves the outer join and the projection of a meet is at most the meet of the projections. A further complete embedding of \(H\) preserves (1).

We also use [Sh:672, Theorem 4.1.5(1) and Proposition 4.1.6(1)](https://shelah.logic.at/files/95909/672.pdf#page=59). Two sweet presentations have a sweet free amalgam over a common complete factor, with sweetness models extending the given ones. A sweet forcing followed by full Universal Meager forcing is sweet. For clarity on coherence, whenever a sweet completion \(B\) extends a previously presented sweet \(A\) completely, apply the amalgamation theorem to the old presentation and a presentation of \(B\) over **all of \(A\)**. The completion is \(B\) over \(A\), since one quotient is trivial. This gives an extending presentation even if a one-step preservation result supplied only existence. At countable direct limits take increasing unions of these presentations. The old classes are unchanged by Definition 4.1.4, so directedness and fusion are witnessed in the stage containing the class, and lifting is witnessed in a stage containing the two conditions. There are only countably many classes at each level. The union is dense in the finite-support limit completion. Thus any countable iteration of the two operations starting at the trivial algebra has a sweet presentation.

## 2. The two steps and the chain condition

Take an ordinal length finite-support iteration. Write \(P_i\) for a dense forcing at cutoff \(i\), \(B_i\) for its completion. At each \(i\) allow either of the following.

* **Full covering.** Use the full Universal Meager forcing in the \(P_i\)-extension. A condition is \((l,T)\), where \(T\) is a nonempty pruned nowhere dense binary tree. Strengthening increases \(l\), enlarges \(T\) and preserves the old tree through level \(l\). A weakest condition can be adjoined. Two conditions with heights \(l\le m\) are compatible precisely if the trees agree through \(l\) and the first through \(m\) is contained in the second through \(m\). Use their union with height \(m\). In particular compatibility depends on two finite answers. Conditions with a common frozen part are centered.
* **Fixed attachment.** Specify ground complete embeddings of \(H\) into \(B_i\) and into a ground sweet completion \(S\). Use the poset of ground \(s\in S^+\) with \(\pi_H^S(s)\in G_H\), ordered as in \(S\). Its completion after the first step is understood in the actual extension. Equivalently this is the free amalgam of \(B_i\) with \(S\) over \(H\). A dense set of labels is given by the fixed sweet \(D\). Indeed the projections of all \(D\)-refinements of any ground \(s\) join to its projection, and \(G_H\) is ground generic. For labels \(s,v\), compatibility is exactly \(\pi_H^S(s\wedge v)\in G_H\). If the meet survives it is itself a witness. This test is unchanged in further extensions with the same \(G_H\).

Use raw finite conditions whose prefixes force validity of each entry. At attachments use a decided ground label from \(D\). At covering stages use a decided natural height and a tree name, totalized off the prefix if needed. These forms are dense by induction, strengthening the prefix to decide a label or height. Prefixes of a raw condition are raw. Once two prefixes have a common extension, any remaining disjoint domains can be pasted by working upward, since the stronger prefixes still force validity. This applies also if an extension is first obtained as a positive Boolean meet, by passing to a raw refinement.

**Lemma 2.** Every such iteration is ccc. The factors \(H\) can be arbitrary complete factors with the indicated embeddings.

Prove the assertion by induction on the cutoff \(\eta\). Assume ccc at every \(i<\eta\). We describe the argument even when \(\eta\) is a successor, without assuming in advance that the last fixed quotient is ccc in the full predecessor extension.

For each raw \(r\in P_\eta\) make a countable diagram. Record the finite domain in increasing order and the types of its entries. For fixed labels record their class numbers at every level, using a fixed numbering into \(\omega\) for each stage and level. At covering stages record the height. Add child nodes as follows, with addresses indexed by the position in the finite domain and the indicated natural indices.

1. At every position \(i\) include the restriction \(r\restriction i\) at cutoff \(i\).
2. At every covering position \(i\) and every depth \(b\) include a sequence of raw conditions forming a maximal antichain below \(r\restriction i\) deciding \(T\) through \(b\), with their finite answers. Repeat entries to pad a finite list. Each of these conditions is a child at cutoff \(i\).

Repeat the procedure at each child. There are only countably many finite addresses and cutoffs strictly decrease on edges. The antichains exist by earlier ccc. We keep the actual conditions along with the records.

Take a family \((p_\xi:\xi<\omega_1)\) with chosen diagrams. Let \(N\prec H_\chi\) be countable containing the indexed family, the iteration, the numbering data and \(\eta\), with \(\chi\) sufficiently large regular. Choose \(\xi_*\notin N\) and write \(p=p_{\xi_*}\). There are distinct \(\xi_n\in N\cap\omega_1\) whose diagrams approximate that of \(p\) as follows.

* At each fixed address of the target, eventually the address exists, with the same finite domain length, entry types and heights. Each fixed finite answer eventually agrees.
* An individual domain ordinal in \(N\) is eventually copied literally. If the target ordinal is outside \(N\), the corresponding ordinal eventually avoids every fixed finite set of ordinals.
* At a fixed attachment position shared literally in \(N\), the corresponding label \(s_n\) satisfies \(s_n E_n s\) for all sufficiently large \(n\).

To see this, enumerate the address requirements and exhaust \(N\cap\eta\) by finite sets. At step \(n\) impose the first \(n\) requirements, using level \(n\) for each included class test and the current finite avoidance set for each included outside ordinal. All required class numbers, heights and finite answers are hereditarily finite or coded by integers. The finite tests use only parameters in \(N\). The target index realizes them and avoids the previously chosen indices. Elementarity supplies a new index inside \(N\). Every ordinal appearing in a diagram from \(N\) belongs to \(N\), which accounts for avoidance of ordinals outside it.

We prove the following assertion at the root and at corresponding nodes of eventually identical cutoff \(\delta\) in \(N\). Write \(r,r_n\) for the target and approximating raw conditions. For **each fixed** raw \(t\in P_\delta\) compatible with \(r\), eventually \(r_n\) is compatible with \(t\). Induct on \(\delta\). Eventually
\[
 \operatorname{dom}(r_n)\cap\operatorname{dom}(t)
 =\operatorname{dom}(r)\cap\operatorname{dom}(t)\cap N=J.
\]
If \(J\) is empty paste the disjoint domains. Otherwise take \(i=\max J\). Above \(i\) the two remaining domains to be pasted are disjoint.

At a fixed attachment let \(s,v\) be the labels of \(r,t\) at \(i\). In \(B_i\) write \(b,b_n\) for the images of \(\pi_H^S(s\wedge v),\pi_H^S(s_n\wedge v)\). Compatibility of \(r,t\) implies
\[
 (r\restriction i)\wedge(t\restriction i)\wedge b>0.
\]
By (1) choose a **single** raw \(u\) below this expression and below every \(b_n\) on some tail. By induction on the restriction child, \(r_n\restriction i\) is eventually compatible with \(u\). A common refinement then forces the labels at \(i\) compatible, as required.

At a covering position take \(b\) equal to the maximum of the two heights. Choose a common prefix strengthening witnessing compatibility at \(i\) and deciding both trees through \(b\). Choose an entry \(k\) in the target's depth-\(b\) antichain compatible with that strengthening, and a raw \(u\) below both. By induction at cutoff \(i\), the corresponding approximating entry \(k\) is eventually compatible with \(u\). It strengthens \(r_n\restriction i\) and gives the same finite answer as the target entry. A common refinement with \(u\) therefore forces compatibility at \(i\). This completes the induction after pasting the tails.

Taking \(t=p\) at the root rules out an uncountable antichain. In fact the argument gives \(p\le\limsup_j p_{\xi_{n_j}}\) for every ground infinite subsequence, by testing raw refinements of \(p\). Only the fixed **sweet** side was required to supply a Boolean lower bound for a whole tail. No appeal was made to fusion of a new sequence in an old presentation.

## 3. Countable selections

For the rest of the construction every fixed attachment has a declared countable set of earlier coordinates, closed under earlier such declarations, through whose selected completion the embedding of \(H\) factors. A covering coordinate has no mandatory predecessors. For a closed selection \(X\), at covering coordinates in \(X\) use full UM over the **selected** predecessor, and at fixed coordinates use the specified quotient over the declared copy. Use finite support in the induced order.

**Lemma 3.** These selections embed completely in the full iteration and in one another for nested selections, with the natural commuting maps. The upper projection of an old full condition onto a selection does not change when later selected coordinates are included.

Here and below the construction can be done by recursion, maintaining the assertion at every cutoff. For a retained coordinate, in the full predecessor extension the selected iterand computed in the selected predecessor extension embeds regularly for maximal antichains belonging to that smaller model. For a fixed quotient the poset and compatibility test are identical. For UM a maximal antichain in the smaller model is countable. Existence of a new tree condition incompatible with the entire list is analytic in the list, since validity and compatibility are Borel. Well-foundedness of a ground tree on \(\omega\) is preserved by forcing, so such a witness cannot first appear in the larger extension. Order and incompatibility are absolute as well. The two-step complete embedding follows by evaluating generics, or by testing maximal antichains in the two-step iteration.

For the projection assertion, if \(p\) is an old full condition and a selected condition strengthens its old upper projection, its selected prefix at the old cutoff is compatible with \(p\) in the full predecessor. Take a common refinement there and append the selected tail. Its successive entries are valid under the stronger prefixes. Thus every selected refinement of the old projection meets \(p\), proving equality of projections. At a skipped coordinate the selected algebra is unchanged. At a limit, each full raw condition occurs at an earlier cutoff. Its old projection is a reduction against all later selected tests by the same pasting argument, giving regularity at the limit. The maps commute on names and on labels, hence on completions. The induction for nested selections uses exactly these arguments with the larger selection as ambient iteration.

**Lemma 4.** Each countable closed selection has sweet completion of size at most \(\lambda=(2^{\aleph_0})^W\) if all attached sweet completions have size at most \(\lambda\). Every countable list of full Boolean coefficients, in particular every nice name for a real, is contained in one such selection.

For sweetness use the countable coherent construction in §1. For size, a dense set of size at most \(\lambda\) has at most \(\lambda^{\aleph_0}=\lambda\) countable antichains with finite answers. Use nice tree names at successor steps and finite support at countable limits. By ccc the completion has the same upper bound.

For capture represent each coefficient by a countable antichain of raw conditions below it with the given join. Include their finite domains and close under declared dependencies. For each tree name used at a covering coordinate include raw deciding antichains for its bits in the earlier iteration, using a total name. Repeat for all conditions so encountered. This uses countably many coordinates. By induction on cutoffs the recorded conditions occur in the selected completion. Indeed the earlier antichains translate to the same Boolean coefficients by completeness, and validity of a selected tree name under the selected prefix reflects from the full iteration by Borel absoluteness. At a fixed coordinate the survival test already belongs to the selected predecessor. Countable unions of closed selections are closed. One may include any previously specified countably many countable selections in this argument.

## 4. Bookkeeping and covering

Build \(\omega_2^W\) successive blocks. In each block put a full covering stage, a fresh independent Cohen coordinate (a fixed attachment over the trivial algebra), and the following catalogue for the prefix before the block. For every countable closed selection \(X\) of the prefix, every specified complete copy of \(A\) in its completion, and every labelled complete embedding \(j:A\to S\) into a sweet completion of size at most \(\lambda\), insert a fixed attachment of \(S\) along these maps. Declare \(X\) as its memory. Use representatives on subsets of \(\lambda\), with the embedding data, so these are sets. Sweet witnesses can be chosen once per completion, retaining at most \(\lambda\) representative labels for density when estimating sizes. The block can have any requisite set ordinal length. There is no demand that the whole forcing have size \(\lambda\). Lemmas 2–4 justify this recursion. Earlier supported occurrences remain supported at all subsequent blocks.

Write \(V=W[G]\). An occurrence of a ground complete algebra is **supported** if it is contained with its specified map in a countable closed selection. For any supported \(A\) and any such \(j:A\to S\), whenever \(\pi_A^S(b)\in G_A\), some supported occurrence of \(S\) extending this occurrence along \(j\) has \(b\) in its induced generic. Indeed, below the indicated projection it is dense to choose a later block beyond a given finite condition and put \(b\) into the booked copy, refining to a sweet label if necessary. At that stage the quotient supplies an \(S\)-generic over \(W\) by factorization, with the prescribed \(A\)-generic. The complete copy of \(S\) is supported by \(X\) together with that coordinate. This density statement applies to each ground tuple separately.

At a full UM stage the union of the frozen parts is a pruned nowhere dense tree \(T_*\). Heights are unbounded, and for every string it is dense to freeze a missing extension, since the current side tree is nowhere dense. Let
\[
 M_*=\bigcup_{f\in 2^{(\omega)}}(f+[T_*]),
\]
where addition is coordinatewise modulo two and the flips have finite support. This is meager in every subsequent extension. For every predecessor closed nowhere dense code \(K\) it is dense to ensure \(K\subseteq M_*\) by tree inclusion. Given \((l,T)\), choose an occupied level-\(l\) node \(w\). Translate each nonempty piece of \(K\) above a level-\(l\) node to \(w\) by flipping the first \(l\) bits. Add the finitely many translated trees to \(T\), leaving its frozen part unchanged. This covers the full later interpretations of the codes. It follows that \(M_*\) covers every predecessor countable union of closed nowhere dense codes.

By ccc and the regularity of \(\omega_2\), every \(\omega_1\)-list of real codes is in some block prefix. In \(V\) choose such covers for any \(\omega_1\)-family of meager sets. The next full covering stage covers their union. Likewise, for each supported \(A\), the reals in \(V\) that are not Cohen over \(W[G_A]\) form a meager set, by applying a later full stage to the complements of dense open sets from this intermediate model.

## 5. Projective truth and the open representative

We include the argument from [the earlier free tower calculation](projective_truth_in_the_universal_free_sweet_tower_2026-12-03.md) to specify its hypotheses here. In \(W\), for each small complete \(A\) embeddable into a small sweet completion and each tuple of \(A\)-names for reals, define \(v^A_\varphi\in A\) by induction on a projective formula. Small means of size at most \(\lambda\). Use ordinary arithmetic Boolean values, Boolean complementation and conjunction, and
\[
 v^A_{\exists x\,\psi(\vec a,x)}
 =\bigvee_{j:A\lessdot S,\ \tau}
     \pi_A^S\!\left(v^S_{\psi(j\vec a,\tau)}\right).
\]
Range over the labelled small sweet completions of §4 and nice real names. The recursion respects isomorphisms by induction, so representatives suffice. Number quantifiers, if needed outside the arithmetic matrix, use countable joins and complements.

**Truth lemma.** For every supported occurrence, \(v^A_\varphi\in G_A\) iff \(V\models\varphi(\vec a[G_A])\). Arithmetic truth is absolute. The Boolean steps are immediate by genericity. For a real witness in \(V\), capture its name together with the entire selection supporting \(A\) in one countable closed selection. Its completion \(S\) is small and sweet by Lemma 4. The induction hypothesis for this occurrence puts the corresponding value in \(G_S\), hence its projection in \(G_A\). Conversely membership of the join in \(G_A\) gives membership of an individual projected term, by refining the ground join to a maximal antichain below it. The supply property of §4 gives a supported copy over the same \(G_A\) through the unprojected value. Apply the induction hypothesis in this copy to obtain the witness in \(V\).

Now fix a selected \(A\) containing names for the real parameters, and let \(z\in V\) be Cohen over \(W[G_A]\). Capture its name in a selected \(K\) containing the selection for \(A\). In \(G_K\) choose \(p\) forcing that the name is Cohen over \(W[G_A]\). This can be tested against the ground set of nice \(A\)-names for dense open subsets of the countable Cohen poset. The test for this real is absolute between \(W[G_K]\) and \(V\).

Write \(A\otimes\mathbb C\) for the completion of the forcing product with Cohen forcing. Extend \(K\) by two later independent Cohen coordinates \(c,d\) over the trivial factor. Put \(\epsilon=c(0)\) in the actual extension. Use the name \(z'\) equal to the given name on \(p\wedge[c(0)=\epsilon]\) and to \(d\) elsewhere. It is forced Cohen over the \(A\)-extension and its actual value is \(z\). This gives a complete homomorphism from \(A\otimes\mathbb C\) to the enlarged selected completion by generic evaluation. It is injective because every positive rectangle \(a\times[s]\) is realized on the positive event \(a\wedge[c(0)\ne\epsilon]\wedge[d\in[s]]\). The two possible choices of bit both define ground maps.

Thus the **same abstract value** \(v^{A\otimes\mathbb C}_{\varphi(\vec a,\dot z)}\) gives the truth at every such \(z\) by the truth lemma. Its Cohen section in \(W[G_A]\) has an open representative, equivalently the union of the basic cylinders forced into the section. This agrees with the required set at all Cohen inputs. The exceptional set is meager by §4. All real parameters have been covered. The usual homeomorphisms of dense \(G_\delta\) subspaces transfer the conclusion to Baire space and the real line.

This ends the proposed proof of Theorem 1.2. Its quantifier argument uses capture of **one real** at a time. It gives no such conclusion for a witness coding an arbitrary \(\omega_1\)-sequence. In particular this argument by itself does not establish Theorem 1.1.
