# Audit of the Cohen and inner-model arguments

11 December 2026

I checked §§7–8 of [the direct amalgamation draft](../outputs/twin_coordinates_and_causal_automorphisms_2026-12-11.md). Both transfers follow from the structural hypotheses below. In particular a single open representative works for **all** inputs Cohen over the parameter stage. No extra forcing coordinates or hypothesis about the size of a stage are necessary. This is a conditional check of the consequences of the construction. It does not independently certify the proof of ccc in §§3–6.

The targets are [Judah and Shelah, Theorems 1.1 and 1.2, p. 437](https://shelah.logic.at/files/94693/446.pdf#page=3). I use the history-dependent interpretation of choice on [p. 436](https://shelah.logic.at/files/94693/446.pdf#page=2). The [2020 retraction](https://shelah.logic.at/files/204858/Shelah2020_Article_RetractionNoteOfBairePropertyA.pdf) identifies a gap in the old proof and supplies no contrary theorem. The following verification uses neither the old construction nor the homogeneity and transfer theorems quoted there.

## 1. Exact hypotheses

In a ground model \(W\) of ZFC let \(B\) be the ccc completion of an increasing system of complete subalgebras \(B_i\), with dense union and index cofinality greater than \(\omega_1\). Suppose the following two operations occur cofinally often.

* At a covering step, the next quotient includes the finite-support product of countably many full Universal Meager forcings over the current model as a complete factor. The draft uses \(\omega_1\) copies.
* At a tree step \(i\), for each \(\beta\le i\) and each ordered pair of complete embeddings \(j_0,j_1:H=B_\beta\otimes\mathbb C\to B_i\) fixing \(B_\beta\), a neighboring copy \(e:B_i\to B\) is free from the original over \(e j_0=j_1\), and \(e\) is the restriction of an automorphism of \(B\). Here \(\mathbb C\) denotes Cohen forcing and the tensor denotes the completion of the forcing product. Identical embeddings are allowed in the pair.

The second item uses only the identity auxiliary labels at the edge. In the draft the edge test gives freeness, and a labeled translation with identity local maps followed by chronological lifts supplies the automorphism. The translation needs only the tree rank as an exception.

Every Boolean element is a join of a countable antichain drawn from the union by density and ccc. This join lies in a bounded stage by completeness. A name forced to be an \(\omega_1\)-sequence of ordinals can be replaced by an equivalent bounded-stage name by bounding the stages for all the countable deciding antichains, one per index. An actual sequence has such a total name by assigning a default off a condition forcing the type. The same argument applies to \(\omega_1\) many real codes. It uses regularity of the cofinality in the ground and preservation of \(\omega_1\) by ccc.

## 2. Covering and Cohen inputs

At a full UM coordinate, let \(T^*\) be the union of the frozen initial parts of the trees in the generic. Arbitrarily high freezing is dense. Directedness and pruning ensure that \(T^*\) is pruned and contains every whole side tree of a condition in the filter. For every finite string it is dense to freeze a missing extension, so \([T^*]\) is closed nowhere dense in every later extension.

Let \(F\) be the group of finite-support bit flips. Then
\[
                   M_*=\bigcup_{f\in F}(f+[T^*])
\]
is meager and covers every closed nowhere dense set coded in the predecessor, with its full later interpretation. Indeed, from \((l,T)\) choose \(w\in T\) of length \(l\). For each nonempty level-\(l\) piece of the given closed set, translate its prefix to \(w\) and adjoin the resulting pruned tree to \(T\). This keeps the frozen part and forms a finite union of closed nowhere dense sets. The resulting tree inclusions hold in all further extensions. This proves the claim by density separately for each code. In particular the complement of the open set associated to any predecessor dense open subset of the Cohen poset is covered. All reals failing Cohen genericity over any specified earlier prefix are therefore covered by this one \(M_*\).

**An elementary replacement for support normalization.** Choose distinct UM slots \(\zeta_n\), \(n<\omega\), and one further slot \(\zeta_*\). Read the bit \(d(n)\) as the indicator of the node \(\langle 0\rangle\) in the generic tree of slot \(\zeta_n\). Read the same bit \(t\) on \(\zeta_*\). Either answer is possible at a fresh slot by a height-one condition whose tree has a single branch. From any finite condition decide the bits on its finitely many used slots, and then choose arbitrary bits on any finite set of unused slots. Thus \(d\) meets every predecessor dense open set of strings and
\[
          \|t=b\ \land\ d\in[s]\|>0
\]
in the quotient for each \(b\in 2\) and every finite string \(s\), over every predecessor condition. In particular the selector \(t\) and the required full-support Cohen real are already available in the proposed product.

Fix a generic \(G\) for \(B\), put \(V=W[G]\) and \(G_i=G\cap B_i\), and fix \(\beta\). For any \(z\in V\) Cohen over \(W[G_\beta]\), choose a bounded-stage name \(\dot z_0\) at some \(\lambda\ge\beta\). There is \(p\in G_\lambda\) forcing the relative Cohen assertion. Indeed all the dense open sets of \(2^{<\omega}\) in \(W[G_\beta]\) are evaluations of a ground set of \(B_\beta\)-names, for example Boolean membership tables indexed by the strings. Quantification over their evaluations and the test for meeting each one are absolute between the extensions containing the indicated generics and real.

Use \(d,t\) from a later UM block. For \(b=0,1\) define in the ground a name \(\dot y_b\) by taking \(\dot z_0\) on \(p\wedge\|t=b\|\) and \(d\) elsewhere. It is forced Cohen over \(W[G_\beta]\), and the choice \(b=t[G]\) gives exactly \(z\). Evaluating the generic of the product \(H\) by \((G_\beta,\dot y_b)\) induces a complete homomorphism \(j_b:H\to B\) fixing \(B_\beta\). Completeness follows because the pair is forced to meet every ground maximal antichain of the product. For \(a\in B_\beta^+\) and finite \(s\), the image of the rectangle \(a\times[s]\) majorizes
\[
          a\wedge\|t\ne b\|\wedge\|d\in[s]\|>0.
\]
The rectangles are dense, so both homomorphisms are injective. Thus an actual relative Cohen input is represented at a ground **unital complete embedding**. The choice between two ground embeddings can depend on the generic.

## 3. One common value for all embeddings

Fix a bounded-stage parameter name \(\dot a\) at \(\beta\), ordinal parameters and a formula \(\varphi\). Write \(b_j=\|\varphi(\dot a,j(\dot z))\|_B\), where \(\dot z\) is the canonical Cohen input. For any two embeddings \(j_0,j_1\) into \(B\) there is a tree step \(i\ge\beta\) containing both ranges and both final values. To see this, bound the countably many images of the Cohen cylinders and the two values. Every rectangle image is then present, and completeness puts the images of arbitrary joins of rectangles in \(B_i\). In particular these are actual embeddings into \(B_i\), even if that algebra is very large. Nothing in this reduction compares truth in \(W[G_i]\) with truth in \(V\).

Let \(\pi_j(b)\) be the least \(h\in H\) with \(b\le j(h)\). For \(b\in B_i\) this definition is the same in \(B_i\) and \(B\). Use the edge with root mark \(j_1\) and opposite mark \(j_0\). The automorphism extending its embedding \(e\) fixes \(B_\beta\) pointwise and takes \(j_0\) to \(j_1\) on \(H\). By invariance of forcing values it takes \(b_{j_0}\) to \(b_{j_1}\). The edge test therefore gives
\[
          \pi_{j_0}(b_{j_0})\wedge\pi_{j_1}(\neg b_{j_1})=0.
\]
Otherwise the neighboring value \(e(b_{j_0})\) would be compatible with \(\neg b_{j_1}\) in \(B\).

With both labels equal to \(j\), the two projections are complements since they join to \(1\). Thus \(j(\pi_j(b_j))=b_j\), using \(\neg b_j\le j(\pi_j(\neg b_j))\) for the reverse inequality. Applying the displayed identity in both orders shows that the projected values are equal for all embeddings. Write \(u\in H\) for this single value. There is at least one embedding by the Cohen construction.

In \(W[G_\beta]\) use the explicit open set
\[
      O=\bigcup\{[s]:\exists a\in G_\beta\ (a\times[s]\le u)\}.
\]
For a Cohen real \(z\) over \(W[G_\beta]\), the product generic \((G_\beta,z)\) contains \(u\) exactly when \(z\in O\), by density of rectangles deciding \(u\). Represent \(z\) by the embedding of §2. The product generic it induces is precisely \((G_\beta,z)\), so \(z\in O\) is equivalent to \(b_j\in G\), as desired. All exceptions are contained in the single envelope \(M_*\) from any subsequent full covering step. This proves the Baire property for the indicated definitions. It also proves the projective conclusion, since these definitions allow real parameters. Separately, choose a sequence of Borel meager hulls for any \(\omega_1\)-family of meager sets in \(V\). Their codes are bounded together and a single later \(M_*\) covers every hull. Passing from Cantor space to the real line uses homeomorphic dense \(G_\delta\) subspaces with meager complements.

## 4. The inner model and full choice along histories

Let \(D=\mathcal P(\omega_1)^V\) and \(K=L(D)\) built over the transitive closure of \(\{D\}\). This is the ordinary constructible hierarchy over a transitive set, a transitive ZF inner model. It contains all reals and has the same \(\omega_1\) by real codes for countable wellorders. Its power set of \(\omega_1\) is exactly \(D\), and it sees \(\omega_1\) regular since \(V\) does.

Use a **single definable evaluation relation** for the finite definition trees in this hierarchy. Leaves specify \(D\), a member of \(D\), or an ordinal in the base. A successor node specifies the ordinal of a level and a formula index with the child values as parameters, evaluated using satisfaction for that set-sized level. Limits just take unions. Induction on the levels gives a finite tree for every element, by attaching the finitely many parameter trees to a root. Finite shape, formula and ordinal data below any fixed bound form a wellorderable set. Finite subset labels can be read from a single \(d\in D\) by a fixed definable injection \(\omega_1\times\omega_1\to\omega_1\) available in ZF, for example by ordering pairs by maximum and then lexicographically.

The evaluation relation is uniform in \(V\) since \(D\) itself is definable. Consequently **one instance** of the preceding forcing argument applied to membership in an evaluated code covers all sets of reals of \(K\). This avoids inferring an internal universal assertion from an external list of formulas. Real codes for the open set and a countable sequence of closed nowhere dense sets covering the symmetric difference belong to \(K\), and their pointwise verification is absolute. Thus \(K\) has the Baire property for all sets of reals.

In \(K\), bound the elements of any nonempty \(X\in K\) in one level. The same evaluation construction gives a surjection \(f:\gamma\times D\to X\) in \(K\), using ordinal indices for the wellorderable data and one fixed element of \(X\) for invalid codes. For a serial \(R\in K\) on histories in \(X\) of length \(<\omega_1\), write
\[
       m(h)=\min\{\eta<\gamma:\exists d\in D\ R(h,f(\eta,d))\}.
\]
In \(V\) recursively choose a witnessing \(d_\alpha\) at this least index, with reply \(f(m(h),d_\alpha)\). The induction that the recursion is defined includes all limits. Each previous sequence of \(d\)'s, including one of length \(\omega_1\), has a single code in \(D\) by the pairing above. From the code and its length, \(R\) and \(f\), the model \(K\) reconstructs the replies by recursion, using least indices and a fixed fallback on invalid data. Its computations agree with those in \(V\) since the search is over exactly \(\gamma\times D\) in both, and uses the same set relation \(R\). Hence at each proper initial stage the actual history belongs to \(K\) and seriality applies. At the final stage the entire play belongs to \(K\). This proves full \(\mathrm{DC}_{\omega_1}\) without assuming \(K\) contains arbitrary external sequences of large ordinals.

If global definable class rules are intended, in \(K\) take an increasing sequence \(\theta_\xi\), \(\xi<\omega_1\), choosing each successor above the least reply ranks for all countable histories in \(V^K_{\theta_\xi}\). Replacement bounds these ranks. At \(\Theta=\sup_\xi\theta_\xi\) every countable history with entries in \(V^K_\Theta\) already has its entries bounded in a preceding rank by regularity. Restrict the rule to this set and apply the preceding argument.

## 5. Relative consistency

All arguments can be read as forcing assertions in ZFC, with the uniform evaluation formula for \(K\) as above. Thus, once the structural hypotheses are proved in ZFC, the constructible-universe interpretation of ZFC in ZF, the set-forcing interpretation, and the inner-model interpretation give the claimed consistency implications. This uses no assumption that \(\mathrm{Con}(\mathrm{ZF})\) supplies a transitive set model. The two conclusions hold in the indicated different models, \(V\) for the ZFC statement and \(K\) for the choiceless one.
