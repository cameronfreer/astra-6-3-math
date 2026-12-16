# From a Reinhardt embedding to the consistency of \(I_0\)

16 December 2026. Private verification note. References to numbered sections of the draft mean [Dependent choice and a Reinhardt embedding](output/pdf/berkeley-dc/reinhardt-dependent-choice.tex). The argument in §1 below takes Goldberg's Theorem 6.16 as an external input. Subsequent sections examine the proof dependencies separately.

## 1. The short deduction

Use \(\mathsf{ZFR}\) as in [Schlutzenberg, *Reinhardt cardinals and iterates of V*, §1.1](https://arxiv.org/pdf/2002.01215#page=3). The predicate is the graph of a nontrivial \(j:V\to V\) which is \(\Sigma_1\)-elementary in pure set theory. Separation and Collection are allowed in the expanded language. One can equivalently use expanded Replacement and Separation. The usual cofinality argument upgrades pure elementarity one formula at a time. The \(\Pi_1\) description of rank levels gives \(j(V_\alpha)=V_{j(\alpha)}\), so \(j\) is membership-cofinal. For the induction from \(\Sigma_n\) to \(\Sigma_{n+1}\) pull a witness on the right inside a set of the form \(j(a)\), then pull back the resulting bounded existential applied to a \(\Pi_n\) formula. The critical point exists since a map fixing all ordinals fixes all ranks pointwise by induction.

Write \(\kappa=\operatorname{crit}(j)\), \(\kappa_n=j^n(\kappa)\), \(\lambda=\sup_{n<\omega}\kappa_n\), \(\eta=\lambda+3\). Expanded Replacement forms the critical sequence. Applying \(j\) to this set gives its tail and \(j(\eta)=\eta\).

[Goldberg, *Even ordinals and the Kunen inconsistency*, Theorem 6.16](https://arxiv.org/pdf/2006.01084#page=54) states that over \(\mathsf{ZF}+\mathsf{DC}\) a nontrivial \(\Sigma_1\)-elementary self-embedding of \(V_{\lambda+3}\) implies \(\operatorname{Con}(\mathsf{ZFC}+I_0)\). [Question 6.4](https://arxiv.org/pdf/2006.01084#page=47) asks for precisely the deduction from ZFR. Use the \(I_0\) convention in [Goldberg, p. 3, footnote 1](https://arxiv.org/pdf/2006.01084#page=3), an elementary self-embedding of \(L(V_{\mu+1})\) of critical point below \(\mu\). The class can be presented through the usual set-coded formulation, cf. [Schlutzenberg, *On the consistency of ZF with an elementary embedding from \(V_{\lambda+2}\) into \(V_{\lambda+2}\)*, Proposition 3.5](https://arxiv.org/pdf/2006.01077#page=10). The first argument below uses the same recursive theory as Goldberg. Strengthening it to an elementary self-embedding of the ambient ZFC universe would change the statement entirely.

### A bounded graph suffices

Use §§2–6 of the draft. The category \(\mathcal C\) is a set with a parameter-free pure definition. In particular \(j(\mathcal C)=\mathcal C\). There are arrows \(\pi_A:A\to j(A)\) natural in every stage and arrow. All stages force ZF and DC. The remaining assertion can be obtained using just one set of pairs of names.

Let \(\mathcal N_\xi(A)\) be the hierarchy in §5. Write
\[
 W_{\xi,A}=\{(f,\sigma): f:B\to A,\ \sigma\in\mathcal N_\xi(B)\}.
\]
These names restrict exactly, and \(W_{\xi,A}\) is forced to be \(V_{\check\xi}\). At a successor stage the stable subnames of \(W_{\xi,B}\) are precisely the names in \(\mathcal N_{\xi+1}(B)\), and the Power Set proof gives representatives for all subsets locally. At limits use the union definition and local representation of a member of a check ordinal. This argument does not assert that a new rank consists of old ground sets.

For \(\sigma\in\mathcal N_\eta(A)\) set
\[
 L_A\sigma=(\pi_A)^*j(\sigma).
\]
Pure definability and \(j(\eta)=\eta\) put this in \(\mathcal N_\eta(A)\), and naturality gives exact commutation with restriction. At the terminal stage \(\mathbf 2\) take the name generated under restriction by
\[
 (!_{A},\langle\sigma,L_A\sigma\rangle)
 \quad (\sigma\in\mathcal N_\eta(A),\ A\in\mathcal C).
\]
This name is a set by expanded Replacement. Forced equality of inputs implies forced equality of outputs by applying pure \(j\)-elementarity to the formula defining forced equality and then restricting along \(\pi_A\). Thus the name gives a total function on the interpreted rank. Apply the same argument separately to both signs of the **single** pure forcing formula for set satisfaction
\[
 A\Vdash \operatorname{Sat}(W_{\eta,A},\check n,\langle\sigma_i:i<r\rangle).
\]
The image of \(W_{\eta,A}\) under \(j\) is \(W_{\eta,j(A)}\). The codes and arities are fixed. The two implications give a forced biconditional by refinement to deciding stages. Codes and finite tuples in the interpreted model are locally represented by checked integers and finite lists of bounded names. This proves full internal elementarity, uniformly even for the internally quantified formula codes. The map sends \(\check\xi\) to \(\check{j(\xi)}\) for every \(\xi<\eta\). Its critical point is \(\check\kappa\), and the supremum of its critical sequence is \(\check\lambda\).

Apply the fixed pure theorem of Goldberg in that interpretation. The result is the interpretation of one arithmetic sentence. Arithmetic is absolute by induction on formulas because a member of \(\check\omega\) is locally a checked integer, and ground arithmetic operations have their checked graphs. No stage forces a false ground arithmetic assertion. Therefore
\[
 \mathsf{ZFR}\vdash \operatorname{Con}(\mathsf{ZFC}+I_0).
\]

The precise logical use of Goldberg is **one fixed proof of one sentence**. The forcing interpretation of that proof needs only the finitely many scheme instances occurring in it. No truth predicate for the ground universe is involved. No claim that ZFR proves its own forcing soundness for all proof codes is needed. In particular the argument does not pass from a mere external relative consistency theorem to the internal arithmetic sentence. The global lift of §7, generic realization, symmetric presentation, Berkeley application and countable-transitive-model conclusions can all be omitted for this deduction. If §7 is used, the manuscript's shorter corollary takes the restriction of the interpreted class embedding by expanded Replacement and reaches the same conclusion.


## 2. Stress test of the draft's new input

I reread the definitions and proofs in §§2–7, including the extra stage conditions on arrows. The following points are the ones I tried to break.

1. **No hidden commutation of embeddings.** For a cone isomorphism \(u:A\cong B\restriction b\) induced on supports by an injection \(v:C_A\to C_B\), and a later sufficiently high \(k\), one has \(k(v)^{-1}[k[C_B]]=k[C_A]\). If \(k(v)(y)=k(z)\), then \(z\) is in the range of \(v\) by elementarity for that membership test and \(y\) is the unique \(k\)-image preimage. Thus \(k(u)(m_A^k)=m_B^k\land k(b)\), giving naturality. This includes \(u=\pi_A^j,\ v=j\restriction C_A\). Neither \(k\) nor \(j\) needs to know the other as a class.
2. **Supports do not need to preserve joins.** For a separative basis \(\mathbb P\), the basis below \(e(a)\land m\) consists exactly of images \(\pi(p)\) for \(p\le a\) in the basis. If \(p\nleq a\), a basis \(r\le p\) disjoint from \(a\) has \(\pi(r)>0\) disjoint from \(e(a)\). Surjectivity onto the basis cone gives the converse direction. The support of a completed element is a union over all subconditions, so this proves transport exactly. With an exact basis projection \(u\), a positive part of \(\widehat u(\bigvee_i a_i)\) disjoint from all \(\widehat u(a_i)\) would let one cut a basis condition to project inside that part, then refine below one \(a_i\), contradicting positivity. The join of all basis witnesses mapping below \(x\le\widehat u(a)\) projects to \(x\). No maximal antichain or choice function is used.
3. **The row equations do not choose a path.** For \(f\) an arrow, exact lifting gives \(f(b\land f^\dagger z)=f(b)\land z\), including when \(f(1)<1\). This supplies the cuts on descendant rows. A nonimage history cannot be an initial segment of an image history because lengths are finite. Setting nonimage rows to zero and transporting every image row by \(\pi\) respects the equations by actual join preservation into a cone. The support test recovers the positive histories and the distinguished row cones. Unique rowwise inversion recovers the entire condition without a simultaneous choice of representatives. Separativity by cutting at a row of positive difference uses only nodes at finite height. It does not presuppose an infinite branch.
4. **Bounding a pure definition.** The tagged size measure \(W_D(d)\) uses only positive histories, both the relative algebras and their support carriers. Each has a bijection with the corresponding sort at \(\pi_D(d)\), including the full relative cone by surjectivity. Restricting \(j\) to one sufficiently high fixed rank gives a set witnessing these bijections. The equality \(t(jD)=j(t(D))\) instead uses elementarity in the universe for the pure definition. The formulas defining stages and arrows quantify over elementary maps on sets, not over a proper class parameter. If the realized minima were unbounded, the strictly increasing ordinal enumeration would be pure definable and every entry fixed, impossible at index \(\kappa\). This is a bound on least presentations, not a simultaneous choice of them. For an individual diagram one chosen minimizing bijection relabels **all** retained rows and supports at once, so finite products, boundedly many power sets and finite label lists suffice uniformly even if the cutoff ordinal is singular.
5. **Sites without common refinements.** Atomic induction is on the decreasingly sorted pair of name ranks. For substitution and equality transitivity use the sorted triple. Dense local witnesses always refine a given arrow, and comparison of two witnesses refines the first to realize the second. No arbitrary incompatible arrows have to be pulled back. Closure under all precompositions is essential. Transitivity applied to a component of the first name and a local representative from the second strictly lowers the sorted triple. The right substitution step replaces the right-hand name by a lower-rank component before using left substitution. These arguments justify the two-sign transfer used in §1.
6. **Power Set, Collection and DC.** The stable subname obtained by separating a given name by membership in a forced subset witnesses Power Set. Collection bounds the least witness rank at every test that actually has a witness, using set many tests, then includes all bounded witnesses. For DC use all children with the required edge and literal component membership. Restriction to a positive cone and local representation of the successor ensure the image tops cover the row unit. The pruned coherent diagram may have a root arrow whose top has proper image. This suffices because the same argument applies after every refinement of the original stage. At any natural number, factorization through a partition piece is unique for a given arrow by positivity and inclusion. Coherence along a child then gives the next edge. The whole graph is a name generated from the partition pieces without a selected branch, even in the ground.
7. **Expanded lift if used.** The operation \(\sigma\mapsto(\pi_A)^*j(\sigma)\) respects forced equality by the pure equality transfer. Its literal commutation with restrictions permits iterated terms. Expanded Separation and Collection use the corresponding ground schemes on the definitions of individual forcing formulas. The lift transfers pure formulas, with no assertion of elementarity for the expanded predicate itself. Restricting the new class to a fixed rank is justified by the expanded schemes. Full uniform bounded-code elementarity follows instead from applying pure transfer to the one satisfaction formula, as in §1.

I found no failure of §§2–7 in these tests. In particular, arithmetic transfer here does not rely on the arguments about actual generic paths or any correspondence between generic and symmetric models in §8.


## 3. What is imported in the short deduction

Goldberg 6.16 suffices exactly as stated. For an audit of the underlying proof, [pp. 54–55](https://arxiv.org/pdf/2006.01084#page=54) contain the following more detailed route.

* Theorem 6.19 assumes a \(\Sigma_1\) embedding of \(V_{\lambda+3}\) with \(\kappa_\omega=\lambda\), and dependent choice on \(V_{\lambda+1}\). It gives a set forcing extension with a rank below \(\lambda\) satisfying \(\mathsf{ZFC}+I_0\). The embedding supplied above satisfies the stronger hypotheses of this detailed statement as well.
* Corollary 6.11 produces \(V_{\lambda+1}^\#\). In the arXiv proof, the \(\theta\) subscripts in the statement of 6.10 and its invocation in 6.11 require care. Section 4 below obtains the needed sharp from the interpreted global embedding instead.
* Theorem 6.17 attributes the reflection step to Cramer. [Cramer's inverse-limit argument](https://sites.math.rutgers.edu/~ssc127/papers/i0reflection.pdf) is the source for the method. I distinguish the DC formulation quoted by Goldberg from the background choice conventions in the original. Sections 5–6 below give a direct argument in the stronger global setting for precisely the needed reflection.
* The last forcing ingredient is Goldberg 6.18, attributed to Woodin, *Suitable extender models I*, Theorem 226. Use the additional condition \(\mu=\kappa_\omega(h)\) present in the [author's PDF](https://math.berkeley.edu/~goldberg/Papers/EvenOrdinalsAndTheKunenInconsistency.pdf#page=54). [Aguilera, Bagaria and Lücke, Theorem 6.6](https://arxiv.org/pdf/2411.11568#page=36) provide an independent statement and sketch of the split forcing and master condition in ZF, with \(\mu\in C^{(3)}\). The low-name equality \(V_{\mu+1}[G]=V[G]_{\mu+1}\) appears explicitly in Goldberg's statement. I retain that equality as an input rather than deducing it merely from closure of the tail.
* None of these results uses the new category argument. The proof order is from ZFR to a DC interpretation to the fixed arithmetic assertion. The opposite direction of an equiconsistency theorem about \(I_0\) is not needed.

The rest of the note is a backup proof in the stronger setting obtained by §7 of the draft. It does not purport to establish the full Goldberg 6.16 for only a rank embedding.

## 4. A sharp directly from the global embedding

Work in \(\mathsf{ZFR}+\mathsf{DC}\), writing \(J\) for the class embedding, with \(\kappa_n,\lambda\) as before, and \(A=V_{\lambda+1}\). Here \(L(A)\) includes \(A\) and its elements. Finite tuples of elements of \(A\) are uniformly codable by one such element since \(\lambda\) is limit. Every element of \(L(A)\) is definable from ordinals, \(A\), and a member of \(A\), with a definable ordinal-indexed list of partial maps on \(A\) covering the model. This follows by unwinding the relative constructible hierarchy. Witnesses can be selected up to an \(A\)-parameter by taking the least ordinal code at which any witness occurs.

First \(J\restriction\mathrm{Ord}\) is not pure definable from any set parameter. If it were, fix a defining formula \(\varphi\). Let \(c\) be the least possible first moved ordinal of any class function defined by \(\varphi\) with some parameter that is strictly increasing on ordinals, continuous at suprema of increasing \(\omega\)-sequences, and agrees at every sufficiently high limit fixed rank, on ordinals below that rank, with an elementary self-map of the rank. These are pure first-order tests on the parameter. \(J\) qualifies by the expanded schemes. Take a witness \(f\) for \(c\). By finite reflection, find a sufficiently high limit \(\theta>c\) reflecting the pure definition of \(c\), with \(f(\theta)=\theta\). Indeed, recursively take the least reflecting rank for a suitable finite list above the image under \(f\) of the preceding rank and take the supremum. The finite list is closed under subformulas, so its correctness passes to the limit. An elementary self-map at this \(\theta\) agreeing with \(f\) on ordinals must fix the ordinal \(c\) definable in that rank, a contradiction.

In \(L(A)\) take the external class
\[
 H=\{J(f)(a): f\in L(A),\ \operatorname{dom}(f)=A,\ a\in A\}.
\]
This class contains \(J[L(A)]\) by constant functions and \(A\) pointwise by the identity. It is elementary by Tarski–Vaught. Given finitely many such parameters, combine their functions on an input tuple, take for each tuple the least ordinal witness code with a possible \(A\)-parameter, then evaluate using an extra input from \(A\). The resulting function in \(L(A)\), made total by a default value, has \(J\)-image providing the desired witness. This uses no choice of the extra input uniformly over tuples. The collapse is \(L(A)\), since it is transitive, contains \(A\) pointwise and as a set, has every ordinal by unbounded order type, and satisfies relative constructibility.

If \(H=L(A)\), then for every \(\xi>0\) the comparison structure on pairs \((f,a)\), where \(f:A\to\xi\) belongs to \(L(A)\) and \(a\in A\), ordered by \(J(f)(a)\), has quotient order type \(J(\xi)\). Truncate any representing function at \(\xi\) by replacing values not below \(\xi\) by zero. The comparison is definable from the set \(J\restriction\mathcal P(A\times A)\), by evaluating the image of the comparison relation on the two input arguments. This contradicts the preceding nondefinability. Thus the inverse collapse of \(H\) is a nontrivial elementary self-map of \(L(A)\) fixing \(A\) pointwise. It fixes \(\lambda+1\) as well and its critical point exceeds \(\operatorname{rank}(A)\). For this last assertion it must move some ordinal, since fixing all ordinals and all of \(A\) would fix every definable presentation.

Use Kunen's sharp characterization as recalled in [Schlutzenberg, Remark 2.4, pp. 6–7](https://arxiv.org/pdf/2006.01077#page=6). For transitive \(A\) the elementary self-map just obtained gives \(A^\#\). Write \(X\subseteq A\) for its canonical code, using finite tuple coding. The code is the indiscernible diagram of \(L(A)\) with parameters from \(A\cup\{A\}\), with a club of ordinal indiscernibles generating the model. It is fixed by \(J\) by uniqueness and pure definability from \(A\). This use of Kunen's characterization, including its ordinary set-coded meaning, is an external input.


## 5. Reflection using a supply of elementary maps on longer ranks

The following is a version of the inverse-limit method specialized to the global \(J\). Its use of successively shorter domains avoids assuming any form of iterability of a rank embedding. Put
\[
 R_m=V_{\lambda+\omega\cdot m}\qquad (1\le m<\omega).
\]

**One step.** Suppose \(e:R_{m+1}\to R_{m+1}\) is elementary, fixes \(\lambda,X\), has critical point \(c\), and \(\kappa_\omega(e)=\lambda\). Given \(\beta<c\), a countable list \(D=(x_\ell:\ell<\omega)\) of elements of \(A\), and \(B\in A\), there is an elementary \(k:R_m\to R_m\) fixing \(\lambda,X\), having critical point \(d\) with
\[
 \beta<d<c,\qquad k(d)=c,\qquad \kappa_\omega(k)=\lambda,
 \qquad k(x_\ell)=e(x_\ell),\qquad B\in\operatorname{ran}(k).
\]
To see this, express the assertion over \(R_{m+1}\) with parameters \(c,\beta,D,e(D),B,\lambda,X\). The image assertion has witness \(e\restriction R_m\). In particular its critical point is \(c\), its value there is \(e(c)\), it sends \(e(D)\) to \(e(e(D))\), and its range contains \(e(B)\). Here the list images are pointwise because \(\omega\) is fixed pointwise. The graph of the restriction and satisfaction for the set \(R_m\) fit in the spare \(\omega\) ranks. Thus the reflected assertion is correct externally. No square-root identity for the whole embedding is asserted.

By DC, for each \(i<\omega\) use this observation with \(e=J\restriction R_{i+3}\), retaining the \(\kappa_n\) and using the preceding critical point as a strict lower bound (use \(\omega\) at the start). Obtain \(e_i^*:R_{i+2}\to R_{i+2}\) as above with strictly increasing critical points \(c_i^*<\kappa\) and
\[
 e_i^*(c_i^*)=\kappa,\qquad e_i^*(\kappa_n)=\kappa_{n+1}.
\]
DC here is on a set of finite sequences with bounded domains. Let \(\mu=\sup_i c_i^*<\kappa\). The strict inequality follows from regularity of \(\kappa\), since a shorter cofinal map would have the same values under \(J\) and could not be cofinal in \(J(\kappa)\). More generally no \(V_\alpha\) for \(\alpha<\kappa\) maps cofinally into \(\kappa\), by the same argument. These facts also apply to critical points of the displayed maps on sufficiently long ranks.

For any such \(e\) with \(\kappa_\omega(e)=\lambda\), the ranks \(V_{e^n(c)}\) form an elementary chain. At the first step apply \(e\) to the satisfaction test on \(V_c\) with all parameters fixed. Subsequent steps follow by applying \(e\) to the set-sized comparison. The union is \(V_\lambda\). Thus \(V_{c_i^*}\prec V_\lambda\) for every \(i\), \(V_\mu\prec V_\lambda\), and \(V_{\kappa_n}\prec V_\lambda\) for all \(n\). The cardinals \(c_i^*\) and their limit \(\mu\) are initial ordinals. Also \(V_\lambda\) satisfies ZF, since \(V_\kappa\) satisfies ZF by the no-cofinal-map property, and \(V_\kappa\prec V_\lambda\).

Call a sequence \(E=(e_i:i<\omega)\) admissible when its \(e_i:R_{m_i}\to R_{m_i}\) are elementary with positive integer \(m_i\to\infty\), fix \(\lambda,X\), have \(\kappa_\omega(e_i)=\lambda\), and satisfy
\[
 c_{i-1}^*<\operatorname{crit}(e_i)\le c_i^*,\qquad
 e_i(c_i^*)=\kappa,\qquad e_i(\kappa_\ell)=\kappa_{\ell+1},
\]
where \(c_{-1}^*=\omega\). The initial sequence is admissible. For \(n<\omega\), define \(K_n^E:V_\mu\to V_\lambda\) by the pointwise eventual value of \(e_n e_{n+1}\cdots e_t\), with rightmost map applied first. This is well-defined since later critical points tend to \(\mu\). Each map is elementary on \(V_\lambda\) and \(V_\mu\prec V_\lambda\), so \(K_n^E\) is elementary. The equality
\[
 K_n^E(c_t^*)=\kappa_{t-n}\quad(t\ge n)
\]
makes it cofinal. Write \(\bar A=V_{\mu+1}\). Extend \(K_n^E\) to \(\bar A\) by
\[
 K_n^E(a)=\bigcup_{\alpha<\mu}K_n^E(a\cap V_\alpha).
\]
The fragment at \(V_{K_n^E(\alpha)}\) is exactly \(K_n^E(a\cap V_\alpha)\) by elementarity on the lower rank and nesting of the fragments. Hence these extensions are injective and preserve and reflect membership. An input of rank \(\mu\) has image of rank \(\lambda\), and membership of a lower-rank input is tested at a sufficiently large fragment. The factorization \(K_0^E=e_0\cdots e_{n-1}K_n^E\) persists on \(\bar A\) by comparing all the cofinal fragments. This does not require applying an individual \(e_i\) to the external sequence as a fixed object.

**Tail refinement.** Given a finite \(F\subseteq\bar A\) and \(n\) large enough that \(m_i\ge 2\) for \(i\ge n\), any \(B\in A\) can be put into \(\operatorname{ran}(K_n^{E'})\) with \(E'\) admissible, \(E'\restriction n=E\restriction n\), and \(K_n^{E'}\restriction F=K_n^E\restriction F\). Start with \(B_n=B\). At each \(i\ge n\) apply the one-step observation to \(e_i\), decreasing \(m_i\) by one and keeping the lower bound \(c_{i-1}^*\). Retain the values at \(c_i^*\), all \(\kappa_\ell\), and
\[
 e_{i+1}\cdots e_t(a\cap V_{c_t^*})
       \qquad (a\in F,\ t\ge i),
\]
where \(t=i\) gives an empty composition. These form a countable list using any one enumeration of the finite set. Require \(B_i\) in the range and let the new map \(e_i'\) send \(B_{i+1}\in A\) to it. The iteration is a DC recursion on a set of histories. The critical points obey the specified bounds, and \(m_i-1\to\infty\). For each \(t\ge n\), telescoping shows that the new composition on the displayed \(t\)-fragment of any \(a\in F\) agrees with the old one. Later factors fix that fragment. This proves the claimed preservation.

Set \(b=\bigcup_{i\ge n}(B_{i+1}\cap V_{c_i^*})\). The fragments agree because \(\operatorname{crit}(e_{i+1}')>c_i^*\). At \(V_{\kappa_{i-n}}\) the image \(K_n^{E'}(b)\) has fragment exactly \(B_n\cap V_{\kappa_{i-n}}\), by the finite composition from \(i\) back to \(n\). Thus \(K_n^{E'}(b)=B\).

**Set forcing.** Use conditions \((E,F)\) as above, \(F\) finite. Strengthening enlarges \(F\) and preserves \(K_0^E\) on the old \(F\). This is a nonempty set preorder. A generic union of the finite maps is total on the old \(\bar A\) since any individual argument may be added. It preserves and reflects equality and membership. Its range is elementary in the old set structure \((A,\in,X)\). Indeed, for any existential formula and finite tuple of arguments, add the arguments to \(F\). If the formula holds on their images, pull it back through the first \(n\) factors of \(E\) to the images under \(K_n^E\), because these factors act elementarily on \((A,\in,X)\). Choose any witness \(B\) there. Tail refinement makes \(B=K_n^{E'}(b)\) and preserves the designated values. Add \(b\) to the finite set. This gives the Tarski–Vaught dense sets for all formula codes and arguments, without a simultaneous choice of witnesses.

In the generic extension, put \(K\) equal to the union and \(\bar X=K^{-1}[X]\). Then
\[
 K:(\bar A,\in,\bar X)\prec(A,\in,X).
\]
Both \(A\) and \(\bar A\) still denote ground sets. The generic extension is not assumed to satisfy DC or to have the same countable sequences.


## 6. Decoding the lower structure without new-sequence assumptions

Use the standard set-coded Silver diagram. A term consists of a formula for a unique value, finitely many parameters from \(A\cup\{A\}\) and a finite increasing tuple of ordinal indices for the indiscernibles. Undefined terms may be assigned the default value \(\varnothing\). Truth of any formula on finitely many terms is read by a syntactic substitution in \(X\), using the order pattern of the combined indices. These operations are uniform on finite codes and commute with the fixed finite tuple coding in either structure.

Each of the following properties of the diagram is a first-order test over \((A,\in,X)\), because a finite combined index pattern may be replaced by a finite ordered set of positions.

* The diagram respects substitution, extensionality, the Boolean operations on formulas and equality, and states the correct membership relation between the named parameters. Any term the diagram puts in the named set \(A\) equals a named element.
* A true existential formula on terms has a witnessing term using the same index positions, with further \(A\)-parameters allowed. Indeed in \(L(A)\) take the least ordinal presentation of a possible witness and an input parameter for that presentation. The least code is definable from the given tuple, so no additional ordinal index is needed. This is the definable presentation property of \(L(A)\) used in §4.
* The diagram gives increasing ordinal indiscernibles and the relative constructibility assertion. The finite diagram tests use the usual set-coded indiscernible theory, not an attempt to define satisfaction in \(V\).

These properties transfer to \((\bar A,\in,\bar X)\). Equivalently, use the elementary diagram test on all terms with indices restricted to any fixed set ordinal. The second test gives the truth lemma by induction on formula codes in these **set** structures, for every code at once. Inclusion when the index ordinal increases is elementary. This also takes care of the \(A\) parameter versus all its individual elements.

In the generic extension the lower term system maps into the upper one by applying \(K\) to each parameter and keeping all ordinal **indices** unchanged. Equality and membership are read correctly by the same finite-pattern test. Upper terms are unchanged by forcing, since they use ground parameters and finitely many ordinals. Their values lie in the old \(L(A)\). Thus the lower quotient is well-founded and set-like. For set-likeness, use least-rank Scott representatives for terms in a given equivalence class. Predecessors of a fixed such class inject definably into the set of predecessors of its upper value. Separation and Replacement on that set bound the lower representatives. Well-foundedness also follows by the ranks of the upper values. This avoids postulating that every new countable sequence of old inputs belongs to the old rank.

Collapse the lower term system. It contains \(\bar A\) pointwise and as a set, has all ordinals because the indiscernibles have unbounded order type, and satisfies relative constructibility. It is exactly \(L(\bar A)\), unchanged by forcing. The lower indiscernibles \(i_\xi'\) are continuous. If \(z<i'_\nu\) at a limit \(\nu\), its upper image under the term embedding lies below \(i_\nu\), hence below some \(i_\xi\) with \(\xi<\nu\), so \(z<i_\xi'\). They generate by construction and form a club. Consequently \(\bar X\) is the Silver diagram of the old \(\bar A\).

Here is a way to make uniqueness and descent explicit. In the product of two copies of the generic forcing, build both term systems over the same old \(\bar A\). They collapse to the same \(L(\bar A)\). The two definable clubs of ordinal indiscernibles have arbitrarily long finite tuples in common, by alternating their next-point operations through \(\omega\) and taking suprema. To compare diagrams uniformly on all formula codes, choose infinitely many common indiscernibles in a set. Start each index bound above their indices. Alternately enlarge the bounds so that all values of terms below each current bound in either presentation occur below the next bound in the other. This uses Replacement on sets of terms and the least sufficient index bounds, without selecting representatives for each value. At the limit the two set-sized term structures have the same transitive image as membership structures, with the chosen common indiscernibles and all parameters identified. Set satisfaction and the term truth lemma therefore identify the two diagrams for all codes. All proper class assertions here can be implemented using the definable term evaluation and set-sized initial systems.

Thus product forcing forces equality of the two readings of \(\bar X\). Opposite ground decisions at any argument would give incompatible values in a product condition. Hence \(\bar X\in V\). The term construction descends as well. For each set of indices the relation and quotient are ground sets. Well-foundedness descends since a nonempty ground subset without a minimal element would persist. Bounds on representatives of predecessors descend too, since the code, ordinal bounds and finite tests use the same ground objects. The class collapse and its indiscernibles are consequently the same in the ground.

Finally the assertion that there exists \(h\in A\) coding a nontrivial elementary self-map of \(V_\lambda\) with cofinal critical sequence and whose canonical extension to \(A\) preserves the \(X\)-predicate in both directions holds in \((A,\in,X)\). Use \(J\restriction V_\lambda\), whose graph is coded in \(A\) because \(\lambda\) is limit. Satisfaction for \(V_\lambda\) is expressible there, either by coding its table as a subset of \(V_\lambda\) or by the recursion for each formula. On \(a\subseteq V_\lambda\) the extension uses the union of the images of \(a\cap V_\alpha\) for \(\alpha<\lambda\). This is \(J(a)\) by cofinality. The predicate test is preserved since \(J(X)=X\). Transfer by \(K\) and absoluteness of satisfaction for the ground set structure now gives in the ground a corresponding map on \(V_\mu\) with extension \(h:\bar A\to\bar A\). Acting by \(h\) on parameters and fixing every ordinal index gives an elementary map of the lower term system and therefore
\[
 e:L(\bar A)\longrightarrow L(\bar A),\qquad
 e\restriction\bar A=h,\qquad \kappa_\omega(h)=\mu.
\]
In particular \(h\) is elementary on \(\bar A\). This last assertion follows because \(e\) fixes the named set \(\bar A\).

There is a useful way to restrict to \(\delta=\kappa>\mu\) without any claim that \(e\) is definable *inside* \(L_\delta(\bar A)\). The \(\delta\)-th lower indiscernible is \(\delta\). In fact, for \(\xi<\delta\), every ordinal below \(i_\xi'\) is represented by a term with indices below \(\xi+\omega\). Fix its low indices through \(\xi\), its parameters and its finite number of higher indices. The comparison of its values on two disjoint increasing higher blocks is constant by indiscernibility. Strict increase would inject arbitrarily large ordinals into \(i_\xi'\), and strict decrease contradicts well-foundedness, so the two values agree. Comparing any two blocks to a common later block gives independence of the higher indices. This bounds the required index set as asserted. These terms are coded in some rank below \(\delta\), so \(i_\xi'<\delta\) by the no-cofinal-map property. Continuity gives \(i_\delta'=\delta\). The term map fixes all indiscernibles, hence fixes \(\delta\) and restricts to an elementary self-map of \(L_\delta(\bar A)\). Its graph on this set exists in the ambient universe.


## 7. Last forcing step and amenability

Work in \(U=V_\lambda\) and set \(\delta=\kappa\). We have \(V_\mu\prec V_\delta\prec U\). In \(U\), \(\delta\) is supercompact in [Goldberg's Definition 6.15](https://arxiv.org/pdf/2006.01084#page=53). Given \(\alpha<\lambda\) at least \(\delta\), take \(\beta=\kappa_m>\alpha\) and \(n\) large enough that \(\kappa_n>\alpha\). The restriction of \(J^n\) to \(V_\beta\) is a set in \(U\), has critical point \(\kappa\), and maps elementarily into \(V_{\kappa_{m+n}}\). This target is closed under \(V_\alpha\)-indexed families in \(U\), because the ranks of such a family are bounded by the no-cofinal-map property at \(\kappa_{m+n}\), transferred from \(\kappa\) by \(J\). The graph \(e\restriction L_\delta(\bar A)\) obtained above also lies in \(U\) by rank. Thus \(U\) has the required data without any class-embedding predicate.

Use the following external facts from [Goldberg, Theorem 6.18](https://math.berkeley.edu/~goldberg/Papers/EvenOrdinalsAndTheKunenInconsistency.pdf#page=54), with input \(h\) and \(\mu=\kappa_\omega(h)\). There is a forcing \(P\subseteq \bar A\), definable without parameters over \(\bar A\), and a master condition such that, for \(G\) generic containing it, \(h[G]\subseteq G\), \(U[G]\) satisfies \(\mu\)-DC, and
\[
 \bar A[G]=V^{U[G]}_{\mu+1}.
\]
There is a further \(<\mu^+\)-closed forcing \(Q\) over \(U[G]\) giving \(D=V^{U[G][H]}_\delta\models\mathsf{ZFC}\). For the reasoning below, the only low-name requirement is
\[
             V^{U[G]}_{\mu+1}\subseteq L_\delta(\bar A)[G].
\]
No claim about all names for higher-rank sets is needed.

Let \(e_\delta=e\restriction L_\delta(\bar A)\). Since \(P\) is defined over the named set \(\bar A\), \(P\in L_\delta(\bar A)\) and \(e_\delta(P)=P\). The map \(e_\delta\) lifts on this set structure by \(\dot x^G\mapsto e_\delta(\dot x)^G\), because \(e_\delta[G]=h[G]\subseteq G\). Well-definedness and elementarity follow by applying \(e_\delta\) to the forcing test for each formula and its negation. The structure \(L_\delta(\bar A)\) is the relative constructible inner model computed in \(V_\delta\models\mathsf{ZF}\). The low-name property identifies the new rank \(A'=V^{U[G]}_{\mu+1}\) as its corresponding internal rank after adding \(G\). The lifted map fixes \(\mu\), preserves \(A'\), and is elementary on \(A'\), with the same critical sequence as \(h\).

Here are the details that keep \(A'\) unchanged at the second forcing. In \(U[G]\) the critical sequence tends to \(\mu\) and its terms \(\rho\) satisfy that no \(V_\alpha\), \(\alpha<\rho\), maps onto \(\rho\), by the critical point argument on \(A'\) and its elementary images. An injection of \(\rho\) into such a \(V_\alpha\) would yield a surjection in the reverse direction. By \(\mu\)-DC, if \(V_\alpha\) were not the range of an enumeration of length less than \(\rho\), one could choose \(\rho\) distinct members by extending partial injective lists. Therefore \(|V_\alpha|<\rho\). Using \(\mu\)-DC also for the family of enumerations gives \(|V_\mu|=\mu\). Under \(\mu\)-DC and \(<\mu^+\)-closure, \(Q\) adds no new \(\mu\)-sequences of old objects. Extend a descending list to decide the next coordinate, taking a lower bound at limits and at the end. Hence no new subsets of the old \(V_\mu\) appear, and the least possible rank of a new element excludes any change through \(V_{\mu+1}\). This uses the longer dependent choice supplied **after the first forcing**, not just the original countable DC.

By restriction to relative constructibility the lifted map now gives an external elementary self-map
\[
             l:L_\delta(A')\longrightarrow L_\delta(A')
\]
of critical point below \(\mu\). The class \(L(A')\) computed in \(D\) is exactly \(L_\delta(A')\). No equality \(L_\delta(A')[G]=L_\delta(A')\) was used.

### An explicit class code inside \(D\)

It suffices to have a set parameter defining an elementary self-map of \(L(A')^D\) in \(D\), to cover the convention adding a class symbol with ambient expanded schemes. The following check avoids assuming that \(l\) itself is definable over its own domain, or that \(\delta\) remains externally regular after every forcing in the proof.

The low graph
\[
 s=l\restriction\bigl(\mathcal P(A'\times A')\cap L_\delta(A')\bigr)
\]
is in \(D\), since it is a set in \(U[G][H]\) of rank \(<\mu+\omega<\delta\). In \(D\) take the class of pairs \((f,a)\) with \(a\in A'\) and \(f\in L(A')\) a function on \(A'\). Equality and membership of their intended values \(l(f)(a)\) are definable using \(s\). For instance, membership of \((f,a)\) in \((g,b)\) means
\[
             (a,b)\in s\bigl(\{(x,y)\in A'^2:f(x)\in g(y)\}\bigr).
\]
The equality formula is analogous. The resulting term quotient is set-like in \(D\). For a given \(f\), choose \(\xi<\delta\) with all its values in the transitive \(L_\xi(A')\), enlarging this level to contain \(\varnothing\). Every predecessor is equivalent to a term with all values in \(L_\xi(A')\), by replacing values outside this level by \(\varnothing\). Indeed the intended value was in \(L_{l(\xi)}(A')\) already. The same bound covers the transitive downward closure. These bounded terms form a set of \(D\). They are well-founded by the external realization and extensional on the quotient by the elementary hull argument below. Thus their collapses can be computed internally and agree on overlaps.

Externally the realized terms form the elementary hull of \(l[L_\delta(A')]\cup A'\) in \(L_\delta(A')\), by the same Tarski–Vaught argument as in §4 using ordinal-indexed presentations in that set model. This hull collapses onto \(L_\delta(A')\). It contains \(A'\) pointwise and as a set, contains the order type \(\delta\) in its ordinal part via the image of the ordinals, and satisfies relative constructibility. The collapse of each constant-function term for \(x\) therefore defines an elementary self-map \(l_0\) of \(L(A')^D\), agreeing with \(l\) on \(A'\). This definition uses only \(s\) in \(D\). Expanded Separation and Replacement in the ambient model follow by substitution of the defining formula, with a default value outside the intended domain if using a total function symbol. The set-coded convention is covered too.

All structures for this last step are sets in the ambient argument. Their satisfaction relations verify full internal elementarity, and the one fixed class definition translates formulas with the extra predicate to pure formulas uniformly. Thus the generic extension has a set model of the indicated recursive theory. Preservation of arithmetic by ordinary set forcing gives its consistency in the original model. This last deduction uses a set forcing in \(U\), which is itself a transitive set. Equivalently, reason by the forcing relation in the ambient universe with the same ground forcing poset. Its generic is automatically generic over \(U\).

**Status of this verification.** The short proof in §1 depends exactly on Goldberg 6.16. Sections 4–7 give a second route in the interpreted stronger theory, using the characterization of sharps in §4 and the specific Woodin forcing input at the beginning of §7. They do not independently reconstruct that forcing theorem. In particular the precise low-name inclusion is isolated and must be included if citing a different version of the forcing lemma.


## 8. Direct verification of the low-name inclusion

The following argument addresses the additional equality in §7. It separates properties of the initial segments of Woodin's forcing from a choice problem at the inverse limit. One must not assume the maximum principle over an arbitrary choice-free initial segment in order to decide a tail name simultaneously for every generic prefix.

Work in a ZF + DC universe \(U\), and let \(\mu=\sup_{n<\omega}\rho_n\), where the \(\rho_n\) are strictly increasing supercompact cardinals. Put \(A_0=V_{\mu+1}^U\). Suppose \(P\subseteq A_0\) is an ordinary inverse limit at \(\mu\), with complete initial segments \(P_n\in V_\mu\), at heights \(\rho_n\). Denote the completions by \(B=\operatorname{RO}(P)\), \(B_n=\operatorname{RO}(P_n)\). Identify the smaller algebras with their complete images in the larger ones and write \(f_{mn}:B_m\to B_n\) for the least upper projection for \(m\ge n\). Write \(f_n:B\to B_n\) as well. Thus \(f_n(\|p\|)=\|p\restriction n\|\). Here and below an ordinary condition at a lower stage can be padded by the trivial tail. The following are the hypotheses needed.

1. \(P\) is countably closed, and for ordinary conditions \(p,q\), having \(p\restriction n\le q\restriction n\) in the original order for every \(n\) implies \(p\le q\). Projection and padding are ordinary restriction and extension by top coordinates.
2. \(\operatorname{rank}(B_n)<\rho_{n+1}\). For each \(\gamma<\rho_{n+1}\) there is a **specified** \(P_{n+1}\)-name for a wellordering of the old \(V_\gamma\). Equivalently for this use, a specified name for a surjection from a wellordered set suffices. This is stronger than just forcing that some wellordering exists.
3. For \(n\ge1\), \(P\) forces every member of \(V_{\rho_{n-1}+1}\) to be in the \(P_n\)-extension, with \(P_n\)-names from a fixed bounded rank \(<\mu\).
4. The initial segments, restriction maps and their identifications inside \(P\) are coded in \(L(A_0)\), or in \(L_\delta(A_0)\) for the bounded version, where \(\delta>\mu+\omega\) is as in §7.

Then
\[
                     V^{U[G]}_{\mu+1}\subseteq L_\delta(A_0)[G]
\]
in the bounded version. In fact each new subset of \(V_\mu\) is the union of values of a sequence of initial-segment names coded by a single old element of \(A_0\).

### Coherent Boolean rows

A row system \(b=(b_n)_{n<\omega}\) has \(b_n\in B_n^+\) and \(f_{mn}(b_m)=b_n\). Use coordinatewise strengthening. Let
\[
                  [b]=\bigwedge_{n<\omega} b_n\qquad\text{in }B.
\]
Every such meet is positive, and \(f_n([b])=b_n\). To prove both assertions, fix an index \(n\) and any positive part of \(b_n\). Choose \(p_n\) below that part. Given \(p_m\) with Boolean value below \(b_m\), the projection identity implies \(b_{m+1}\wedge\|p_m\|>0\). Take \(p_{m+1}\) below \(b_{m+1}\) and literally extending the padded \(p_m\). Such an ordinary refinement exists by density and compatibility. Ground DC and countable closure give a common ordinary lower bound. This proves positivity below the chosen part and hence the projection identity.

For an ordinary \(p\in P\) its row system \(b^p_n=\|p\restriction n\|\) satisfies \([b^p]=\|p\|\). If there were a positive part outside \(\|p\|\), take an ordinary \(q\) below it and below \([b^p]\). Then \(\|q\restriction m\|\le\|p\restriction m\|\) at every stage. Construct compatible ordinary refinements \(s_m\) of both restrictions recursively, with \(s_{m+1}\) extending the padding of \(s_m\). To take the next step, first extend the prefix of \(q\restriction(m+1)\) by \(s_m\), then use the Boolean inequality to obtain a literal common refinement with \(p\restriction(m+1)\). DC and countable closure give a lower bound. Its every prefix refines both corresponding prefixes, so the inverse-limit order makes it a common extension of \(p,q\), a contradiction.

Consequently ordinary extensions of a row system can be used to decide any forcing assertion below it. It matters that fusion below is of *row systems*. Mere stabilization of the projections of arbitrary decreasing Boolean values need not ensure a positive final meet.

### A small subfamily of refinements

Suppose \(\mathcal D\) is a set of refinements \(p\) below \([b]\), possibly tagged by additional data, such that \(\bigvee_{d\in\mathcal D}\|p_d\|=[b]\). Then there is \(\mathcal D'\subseteq\mathcal D\), an image of some \(V_\gamma\) for \(\gamma<\rho_{n+1}\), with
\[
                  \bigvee_{d\in\mathcal D'} f_n(\|p_d\|)=b_n .
\]
Indeed the requirement is to hit all \(y\in B_n^+\) below \(b_n\) by some \(d\) with \(f_n(\|p_d\|)\wedge y>0\). Take a supercompactness embedding of sufficiently long \(V_\tau\) into a transitive \(N\) with critical point \(\rho_{n+1}\), sending this critical point above a rank \(\alpha\) containing all data and with closure under \(V_\alpha\)-indexed families. In \(N\) the direct image of \(\mathcal D\) is a set of size at most \(V_\alpha\) and witnesses the image requirement. Indeed all the tests are fixed pointwise, and for each test an original witness has an image witness. For the closure convention phrased using subsets of size \(V_\alpha\), first use the direct image of \(V_\alpha\) and its transitive collapse in \(N\) to obtain the restriction of the embedding and \(V_\alpha\) there. Arrange room above \(\alpha+\omega\) in \(\tau\). Reflect the assertion back. This argument chooses the covering family as one object and never selects a function assigning a witness to each Boolean test.

### Mixing at the next stage

Put \(a_{d,m}=f_m(\|p_d\|)\) and \(v=\bigvee_{d\in\mathcal D'} a_{d,n+1}\). By the specified wellorder name and one ground surjection onto \(\mathcal D'\), there is a specified \(P_{n+1}\)-name wellordering \(\mathcal D'\). In \(B_{n+1}\), let \(c_d\) be the Boolean value that \(d\) is the least member in that order with \(a_{d,n+1}\) in the generic. The \(c_d\) are disjoint, \(c_d\le a_{d,n+1}\), and \(\bigvee c_d=v\). This use of Boolean values is legitimate in ZF. The wellorder name is already supplied, and no choice from an arbitrary family of names is being inferred.

For \(m\ge n+1\) put
\[
              b'_m=\bigvee_{d\in\mathcal D'} (c_d\wedge a_{d,m}).
\]
For earlier indices use the projections of \(v\). Projection preserves joins and commutes with meet by an element of the target algebra. Hence the result is a coherent row system below \(b\), with \(b'_n=b_n\), and all earlier rows also unchanged. For every \(d\in\mathcal D'\),
\[
                    [b']\wedge c_d\ \le\ [b^{p_d}]=\|p_d\|.
\]
The inequality follows at every later row, using disjointness of the pieces, and hence at every earlier row by projection.

### Reading the bounded fragments

Fix an ordinary \(p\) forcing that \(\dot x\subseteq V_\mu\) and begin with \(b^p\). At step \(n\ge1\), take **all pairs** \((t,\sigma)\) in which \(t\) is an ordinary condition below the current Boolean meet and \(\sigma\) is an initial-segment \(P_n\)-name within the fixed rank bound, with
\[
                  t\Vdash\dot x\cap V_{\rho_{n-1}}=\sigma^{\dot G_n}.
\]
The notation means the canonical translation of the initial-segment name. These pairs project densely by hypothesis 3. Including the names in the pairs avoids needing to choose one name for each deciding condition. Apply the small-subfamily argument and mixing at \(n+1\). Mix the chosen bounded names themselves on the pieces \(c_d\) to give a single \(P_{n+1}\)-name \(\tau_n\). One may first work with Boolean names and then translate bounded ranks using all ordinary subconditions below each Boolean value. All ranks involved for this \(n\) are bounded below \(\mu\), by the size of the initial stages and the original name rank bound. The new row system forces \(\dot x\cap V_{\rho_{n-1}}=\tau_n^{\dot G_{n+1}}\) and has unchanged rows through \(n\).

Repeat by ground DC. The eventual rows form a coherent system below each system in the construction, so their meet is positive. On that meet
\[
                   \dot x=\bigcup_{n\ge1}\tau_n^{\dot G_{n+1}}.
\]
The graph of \(n\mapsto\tau_n\) is a subset of \(V_\mu\), because each individual name is in \(V_\mu\) and \(\mu\) is a limit ordinal. This graph is a single ground element of \(A_0\), even though its entries need not have a common rank bound below \(\mu\). Evaluation and taking the union are available inside \(L_\delta(A_0)[G]\). Starting below every ordinary condition proves the inclusion.


## 9. Application of the row argument and the master condition

Use \(U=V_\lambda\) and \(\rho_n=h^n(\operatorname{crit}(h))\) from §6. DC holds in \(U\), because for any relation in that rank the countable sequence given by ambient DC still has rank \(<\lambda\). The \(\rho_n\) are supercompact in \(U\). The argument in §7 applied to \(h\restriction V_\mu\) proves supercompactness of \(\rho_0\) in \(V_\mu\), and its images are supercompact there by elementarity. Now use \(V_\mu\prec U\). Also \(V_{\rho_n}\prec V_\mu\) by the elementary-chain argument. If \(U\) already satisfies choice then \(V_\delta\) satisfies ZFC and the map of §6, with the low graph code of §7, suffices. Otherwise failure of choice reflects to \(V_{\rho_0}\), and the first regular failure of the dependent-choice hierarchy in \(U\) is below \(\rho_0\).

Consider the ordinary partial-function presentation of Woodin's iteration as outlined by [Aguilera–Bagaria–Lücke, pp. 36–37](https://arxiv.org/pdf/2411.11568#page=36). I use the basic initial-segment facts about this iteration as external input. In particular, at a supercompact closure point \(\rho_i\), its cut is the direct limit with \(P_i\subseteq V_{\rho_i}\), the extension by that cut satisfies \(<\rho_i\)-DC and preserves strong inaccessibility of \(\rho_i\), and later tails are \(<\rho_i\)-closed over that cut. The final cut through \(\delta\) gives ZFC below \(\delta\). For comparison see [J. Spoerl, §5.2, Definition 43 and Theorem 44](https://diposit.ub.edu/server/api/core/bitstreams/7cf6497e-0aef-4e41-bc1c-a84ef0aa63f0/content#page=24). This reference is useful for the formulation of the iteration. I do not use its short secondary proof of the initial-segment theorems. In particular, literal inclusion elementarity between two different ranks of the form \(V_{\xi+\omega}\) with \(\xi\) an infinite limit cannot hold, since the largest limit ordinal is definable there.

The hypotheses of §8 can be checked from these usual initial-segment facts as follows.

* The inverse limit at \(\mu\) has the coordinatewise iteration order. The first collapse parameter exceeds \(\omega\) by ground DC. At every stage the partial functions are \(<\chi\)-sized, with the relevant regular \(\chi>\omega\). An \(\omega\)-descending list has the canonical coordinatewise lower bound by union, using names for unions. In the induction, prior countably closed partial iterations preserve DC. To check this, recursively strengthen conditions and choose names for successive witnesses by ground DC, then use a lower bound. The choices are from a set, by bounding witnesses by the components of the given name for the domain. Countable unions of the small supports remain small at the coordinate stages. At a direct limit the supports of the countably many conditions have bounded union since the limit is inaccessible. At an inverse limit there is no new support constraint. This verifies countable closure for the ordinary presentation, where unions of valid partial-function names are used or replaced by the equivalent canonical nice names. It does not say that regular open algebras are countably closed.
* Each \(B_n\) has rank \(<\rho_{n+1}\). The old \(V_\gamma\), for \(\gamma<\rho_{n+1}\), has a uniformly named wellordering in the \(P_{n+1}\)-extension. Choose an earlier collapse with upper endpoint above \(\gamma\). Its generic partial-function union on the column for \(\gamma\) enumerates the \(V_\gamma\) of that intermediate stage, allowing the usual harmless index shift. Restrict to old elements and take least preimages. This supplies the specific name used in §8.
* In the \(P_n\)-extension, \(|V_{\rho_{n-1}}|<\rho_n\) by preserved inaccessibility and the choice available below \(\rho_n\). The \(<\rho_n\)-closed tail adds no subsets of that set by \(<\rho_n\)-DC, exactly as in §7. Thus every fragment through rank \(\rho_{n-1}+1\) can be read using a \(P_n\)-name. The usual recursive hierarchy of bounded forcing names gives a fixed bound on their ranks below \(\mu\). For example, repeatedly use all sets of pairs of previous names and conditions, with unions at limits. The construction carried out for \(\rho_{n-1}+1\) steps in \(V_{\rho_{n+1}}\) is absolute. To find representatives for arbitrary forced subsets use all bounded names and all conditions forcing membership, without a choice of names.
* The iteration below \(\mu\) and all its cuts are given by the same parameter-free definition as in \(U\), since \(V_\mu\prec U\). The graphs of the sequence of cut orders and the sequence \((\rho_n)\) are coded in \(A_0\). The complete suborders are the usual initial segments.

Thus the reading of the \(\mu+1\) rank can be obtained using only initial-segment preservation at the smaller supercompact cuts, countable closure, and the explicit collapse columns. This includes the difficult passage from separately read fragment names to one old code.

### Why the first coordinate of a master block needs its own estimate

In the usual presentation let \(P_\alpha\) here denote the cut at the *iteration index* \(\alpha\), and \(\chi_\beta\) its collapse parameters. Thus \(P_{\rho_n}\) is the \(P_n\) of §8. The following argument uses that the \(\chi_\beta\) are regular at the relevant stage or, more precisely, that a union of fewer than \(\chi_\beta\) many compatible partial conditions of the given bounded size remains a condition there. It also uses that at direct limits there is no cofinal map into the inaccessible limit from a smaller rank. These are the properties required of the iterated presentation, and should be checked if changing the forcing.

The goal is to build \(m\in P_\mu\) such that \(h[G]\subseteq G\) whenever \(m\in G\). For a direct construction, at the successive blocks build \(m\restriction\rho_{n+1}\) to ensure
\[
 s\le m\restriction\rho_{n+1},\quad
 r\in P_{\rho_n},\quad s\restriction\rho_n\le r
 \quad\Longrightarrow\quad s\le h(r)
                      \quad\text{in }P_{\rho_{n+1}}.
\]
The initial requirement below \(\rho_0\) is empty, and every member of \(P_{\rho_0}\) is fixed by \(h\). Inductively, for \(\rho_n\le\beta<\rho_{n+1}\) and \(m\restriction\beta\) already defined, let the \(\beta\)-th name be the union of the partial-function values
\[
                  h(r)(\beta)^{G_\beta}
                      \qquad(r\in G_\beta\restriction\rho_n).
\]
Use the trivial condition at coordinates off the support. This is a canonical name obtained by Boolean restriction and union, or by translating the fixed defining formula for membership in the partial graph. At the base \(\beta=\rho_n\), the preceding block implies that \(h(r)\restriction\rho_n\) belongs to the generic whenever \(r\) belongs to the generic at \(\rho_n\), since
\[
                 h(r)\restriction\rho_n=h(r\restriction\rho_{n-1})
\]
for \(n>0\). At later \(\beta\), the inductive implication already established through \(\beta\) gives the same conclusion at that cut. The values are consequently directed and compatible. The union extends every indicated value, which gives the implication through \(\beta+1\) in the literal iteration order. At limits the implication follows from all the coordinate inequalities. For implementation of the name use a default trivial value away from \(m\restriction\beta\) if totality of the coordinate name is required.

At \(\beta>\rho_n\) there are at most \(\rho_n\) many contributing \(r\), since the initial generic wellorders the old \(V_{\rho_n}\) with size \(\rho_n\). This is fewer than \(\chi_\beta\). At \(\beta=\rho_n\) this bound alone would be insufficient. For \(n>0\), the value at this coordinate depends only on \(r\restriction(\rho_{n-1}+1)\), because \(h(\rho_{n-1}+1)=\rho_n+1\). This smaller forcing is in \(V_{\rho_n}\) and has size strictly below \(\rho_n\) in the \(P_{\rho_n}\)-extension. For \(n=0\) there are only trivial tail values. Hence the union is small at this coordinate too. Similarly the supports permitted for the whole block can be taken inside the union of the supports of \(h(r)\) over \(r\in P_{\rho_n}\). They are bounded at every direct limit \(\alpha\) with \(\rho_n<\alpha\le\rho_{n+1}\), by the no-cofinal-map property at \(\alpha\) applied to the function assigning the individual support bounds to the smaller-rank \(r\)'s.

Concatenation at the inverse limit gives \(m\). If \(s\le m,p\), then
\[
 s\restriction\rho_{n+1}\le h(p\restriction\rho_n)
                              =h(p)\restriction\rho_{n+1}
\]
for every \(n\), so \(s\le h(p)\). Directedness of \(G\) yields \(h[G]\subseteq G\). This proof explains why an argument based solely on \(<\rho_n\)-directed closure for an entire set of \(\rho_n\) many conditions would not justify a master block.

**Remaining external inputs.** Sections 8–9 verify two additional passage arguments for the usual presentation. They do not replace the underlying theorem on the existence and preservation properties of Woodin's iteration. One can bypass all of §§4–9 by the actual statement of Goldberg 6.16. I found no circular dependence on ZFR forcing DC in the literature inputs.


## 10. A replacement for the forcing theorem in this stronger setting

This separate construction uses the partial-function collapses of [Aguilera–Bagaria–Lücke, pp. 36–37](https://arxiv.org/pdf/2411.11568#page=36), and takes advantage of the extra supercompacts and elementary cuts supplied by the global embedding. It is not a proposed proof of their theorem under its original weaker hypotheses.

Work in \(U=V_\lambda\). Call an uncountable limit cardinal \(\eta\) inaccessible if no map from a \(V_\xi\), \(\xi<\eta\), has range cofinal in \(\eta\). All the supercompacts here are inaccessible, by applying the embedding to a putative cofinal function. An elementary embedding into a transitive target fixes the hierarchy below its critical point pointwise by rank induction. An inaccessible \(\eta\) stays inaccessible after any forcing \(R\in V_\eta\). Indeed the name hierarchy for the rank \(V_\xi\) after forcing is bounded in rank below \(\eta\), since it starts with \(R\) and involves only \(\xi<\eta\) successive applications of finite products, power sets and unions at limits. If an ordinal-valued map were forced to be cofinal, take the values decided for each bounded input name by each particular deciding condition. The resulting partial map on a bounded rank would be cofinal in \(\eta\). The same name argument gives \(V_\eta[G]=V_\eta^{U[G]}\). No simultaneous choices of deciding conditions are needed.

The universe \(U\) satisfies DC and has arbitrarily large supercompacts, since all the \(\kappa_n\) are supercompact there by §7 and the elementarity of \(J\restriction V_\lambda\). The cuts satisfy
\[
  V_{\rho_n}\prec V_\mu\prec U,\qquad V_\delta\prec U,\qquad
  \mu=\sup_n\rho_n<\delta.
\]
The \(\rho_n\) will be intermediate direct limits, \(\mu\) an inverse limit, and \(\delta\) the final cut. None of them is used as a parameter in the recursion.

### The elementary images needed for one step

Given a supercompact \(\eta\), an inaccessible \(\zeta>\eta\), a finite list \(x\) of parameters of rank below \(\zeta\), and \(a<\eta\), there are
\[
 i:V_{\bar\zeta+\omega}\to V_{\zeta+\omega}
   \quad\text{elementary},\qquad
 a<b=\operatorname{crit}(i)<\bar\zeta<\eta,\qquad
 i(b)=\eta,\quad i(\bar\zeta)=\zeta,\quad x\in\operatorname{ran}(i).
\]
Take a supercompactness embedding \(I:V_\tau\to N\) moving \(\eta\) above a rank well beyond \(\zeta+\omega\), with closure for families indexed by that rank. The restriction \(I\restriction V_{\zeta+\omega}\) belongs to \(N\) and witnesses the image statement there. Its range includes \(I(x)\), and \(I(a)=a\). As in §8, closure phrased via subsets suffices by taking the direct image of the larger rank and its transitive collapse. Reflect back. Satisfaction for set structures and the bounded requirements are absolute by taking \(\tau\) sufficiently large. In particular \(b,\bar\zeta\) are inaccessible, by reflection of the tests for \(\eta,\zeta\) and the room above their ranks.

If \(R\in V_b\) is a previously used forcing and \(F\) is \(R\)-generic, the map lifts with the same generic, since it fixes \(R\) and its conditions. Its restriction gives
\[
 i_F:V_{\bar\zeta}^{U[F]}\to V_\zeta^{U[F]}.
\]
The rank equalities and preservation of the relevant inaccessibles follow by the small forcing observation. Any finite list of \(R\)-names in the original range yields interpreted parameters in this range.


### One-step collapse lemma

Let \(R\in V_\eta\), and suppose in \(W=U[F]\) for \(F\) generic for \(R\) there is an uncountable regular cardinal \(\chi<\eta\) with \(<\chi\)-DC. In \(W\) take \(T_{\chi,\eta}\) to consist of partial functions on \(\chi\times\eta\) with wellorderable domain of size \(<\chi\), whose value at \((u,\xi)\) is in \(V_{\xi+1}^W\). Order by extension, with \(\varnothing\) as top. Then in \(W[g]\) for \(g\) generic for \(T_{\chi,\eta}\),

* \(\eta\) remains a regular cardinal,
* \(<\eta\)-DC holds,
* each old \(V_\xi^W\) for \(\xi<\eta\) is enumerated by a specified \(\chi\)-sequence when nonempty.

A generic column gives a total enumeration of \(V_{\xi+1}^W\) by the two dense-set tests, for each argument and each old value. This gives the last assertion. The forcing is \(<\chi\)-closed by union, since \(<\chi\)-DC supplies shorter choice and \(\chi\) is regular. It adds no sequences of length \(<\chi\) of old objects. The decision recursion uses \(<\chi\)-DC in \(W\).

Fix names for a proposed instance of \(\chi\)-DC or a cofinal map from \(\xi<\eta\) to \(\eta\). Take \(\zeta\) inaccessible large enough for all the names, including the \(R\)-names for the second forcing data, and reflect this finite list with \(b\) above \(\chi,\xi,\operatorname{rank}(R)\). The cut \(T_{\chi,b}\) is a complete suborder by restriction to columns below \(b\). It is exactly the smaller collapse computed in \(V_{\bar\zeta}^W\). Every condition there has rank below \(b\) by regularity and is fixed by \(i_F\). The restriction \(g_b\) is generic on the smaller collapse and \(i_F[g_b]\subseteq g\). Lift again to obtain
\[
 i^*:V_{\bar\zeta}^W[g_b]\longrightarrow V_\zeta^W[g]
                         =V_\zeta^{W[g]} .
\]
Let \(M\) be its range. This is an elementary substructure containing the specified data, with \(M\cap\eta=b\). Thus a function in \(M\) from \(\xi<b\) to \(\eta\) has range contained in \(b\). This rules out the proposed cofinal map and proves regularity.

The set \(M\) is wellorderable in \(W[g]\), since its elements have representatives among names in \(V_{\bar\zeta}^W\) and the latter is enumerated by a generic column. Moreover \(M^{<\chi}\subseteq M\) there. For a shorter list of members of \(M\), take the least representatives in the specified enumeration of old names. The list of representatives is in \(W\) since the collapse adds no such lists. It belongs to \(V_{\bar\zeta}^W\) by regularity of \(\bar\zeta\) in \(W\). The name for the sequence of their values belongs to the source, and \(i^*\) acts pointwise on its positions. This proves the closure. A serial relation on strings of length \(<\chi\) in \(M\) therefore admits a branch of length \(\chi\) by taking the least available successor in the wellordering of \(M\). At every point the partial sequence belongs to \(M\), so elementarity supplies the successor. This proves \(\chi\)-DC in \(W[g]\).

Since every ordinal below \(\eta\) is covered by \(\chi\), this implies \(<\eta\)-DC. Indeed DC at an infinite cardinal implies the string version for all ordinals of at most that cardinality. Induct on such ordinals. Successors are immediate, and at a limit take an increasing cofinal sequence of length at most the cardinal, then use dependent choice on successive blocks. Each block can be filled by the induction hypothesis, applied to the relation of extensions of the current string. The same block argument proves \(\tau\)-DC from \(<\tau\)-DC at any singular ordinal \(\tau\) with a given shorter cofinal sequence.


## 11. A definable iteration with larger successor endpoints

In \(U\) define ordinals \(\eta_\alpha\) and forcing orders \(P_\alpha\) by the following pure recursion. Use \(\eta_0=\omega_1\), \(P_0=\mathbf 1\). At a limit take \(\eta_\alpha=\sup_{\beta<\alpha}\eta_\beta\), and take the direct limit if \(\eta_\alpha\) is inaccessible in \(U\), the inverse limit otherwise. At a direct limit \(\alpha=\eta_\alpha\), since the \(\eta_\beta\) are strictly increasing and \(\eta_\alpha\) is regular. At a nondirect limit \(\eta_\alpha\) is singular. Indeed it is a limit of inaccessible cardinals, so no \(V_\xi\) below it surjects onto it. If regular, even an unbounded map from a lower \(V_\xi\) would yield such a surjection by taking the order type of the range.

Once \(P_\alpha,\eta_\alpha\) are given, take \(\eta_{\alpha+1}\) to be the least supercompact cardinal above both \(\eta_\alpha+\omega\) and \(\operatorname{rank}(P_\alpha)+\omega\). In the \(P_\alpha\)-extension use
\[
 \chi_\alpha=
 \begin{cases}
   \text{least cardinal above }\eta_\alpha&
        \text{if }\alpha\text{ is a nonzero nondirect limit},\\
   \eta_\alpha&\text{otherwise}.
 \end{cases}
\]
The successor here is computed in the extension. Since \(P_\alpha\in V_{\eta_{\alpha+1}}\), the next endpoint remains inaccessible by §10, and \(\chi_\alpha<\eta_{\alpha+1}\) there. The definition has a canonical name, using the values of the forced membership test on ordinals below \(\eta_{\alpha+1}\). Set
\[
           P_{\alpha+1}=P_\alpha*\dot T_{\chi_\alpha,\eta_{\alpha+1}}.
\]
The verification below proves that every \(\chi_\alpha\) is an uncountable regular cardinal at the stage where it is used and that \(<\chi_\alpha\)-DC holds there.

Use ordinary iteration conditions, functions on subsets of the iteration length, omitting trivial coordinates and padding by trivial coordinates for comparisons. More precisely, permit coordinates naming the trivial condition as well, so restrictions and concatenations are literal. At a direct limit require bounded support, using the domain as support. At every coordinate \(\gamma\) require a \(P_\gamma\)-name in \(V_{\eta_{\gamma+1}+\omega}\) forced by the preceding part to be a valid partial function. The order is coordinatewise forced extension. This is a preorder, which presents the usual forcing after taking the separative quotient. The primitive top at each coordinate is the empty name. The fixed rank allowance causes no loss. A condition of the next collapse has rank below \(\eta_{\gamma+1}\) in the extension by regularity and its small domain. For any name so forced under an earlier condition, take all pairs consisting of a bounded name for an element of \(V_{\eta_{\gamma+1}}\) and a condition below the earlier condition forcing membership. The resulting name is equivalent there, has rank \(<\eta_{\gamma+1}+\omega\), and is specified without choosing individual representatives. The same construction makes all coordinatewise unions below valid conditions into admissible names. Relative to a fixed earlier condition it suffices to give the indicated partial-function value under that condition.

The recursion is a first-order class definition, using only set recursion along any requested ordinal. In particular for a cut \(\nu\) with \(V_\nu\prec U\), all stages of index below \(\nu\) agree literally with the computation in \(V_\nu\). Their data are in \(V_\nu\), and \(\eta_\nu=\nu\) for limit \(\nu\) by strict increase and closure. Thus this applies to \(\rho_n,\mu,\delta\).

### Initial segments and the quotient order

For \(\alpha<\beta\), \(P_\alpha\) is a complete initial segment of \(P_\beta\). Any strengthening \(s\le p\restriction\alpha\) can be concatenated with the unchanged tail of \(p\), by induction on the intermediate coordinates. This gives the usual complete projection by restriction. Let \(G_\alpha\) be generic. On ground \(p\) with \(p\restriction\alpha\in G_\alpha\) use the localized order
\[
 p\preceq q \ \Longleftrightarrow\
 (\exists s\in G_\alpha)\ 
 s\le p\restriction\alpha,q\restriction\alpha\ \text{ and }\
 s^\frown p_{\ge\alpha}\le s^\frown q_{\ge\alpha}.
\]
This gives the quotient forcing. It extends the ordinary order on such conditions, and any \(p\preceq q\) admits the literal common refinement \(s^\frown p_{\ge\alpha}\) with the same localized value as \(p\). The relation is transitive by common refinement in \(G_\alpha\). Consequently its separative quotient agrees with the ordinary quotient by \(G_\alpha\). This avoids identifying the quotient with an unrestricted iteration newly defined in the smaller extension.


## 12. Verification of the iteration

Induct on \(\beta\). At each \(\beta\) first verify that for every \(\alpha<\beta\) the preceding quotient over \(P_\alpha\) is \(<\chi_\alpha\)-closed. This uses the stage assertions only at indices \(<\beta\). Then verify at \(\beta\) regularity of \(\chi_\beta\) and \(<\chi_\beta\)-DC, including inaccessibility of the endpoint at a direct limit. The base uses DC, which also makes \(\omega_1\) regular.

### Closure over a cut

In \(U[G_\alpha]\) let \((r_i:i<\tau)\) be a decreasing list for the localized quotient, \(\tau<\chi_\alpha\). Take a single \(P_\alpha\)-name \(\dot r\) for the list and \(b\in G_\alpha\) forcing that it is such a list of ground conditions of the specified length. Build \(p\in P_\beta\) starting with \(p\restriction\alpha=b\). We require at each \(\xi\in[\alpha,\beta]\) that whenever \(s\le b\) decides \(\dot r(i)=r\) and \(s\le r\restriction\alpha\), then
\[
               s^\frown p_{[\alpha,\xi)}\le r\restriction\xi .
\]
The requirement starts true. If it holds through \(\xi<\beta\), under \(p\restriction\xi\) all the prefixes \(r_i\restriction\xi\) belong to the current generic. Indeed, each \(r_i\) is decided by some prefix in the generic and the prefix can be taken below its restriction to \(\alpha\). The displayed requirement then applies. The resulting coordinate values \(r_i(\xi)^{G_\xi}\) are decreasing by the definition of the localized order. More explicitly, a witnessing common prefix in \(G_\alpha\) and the relevant \(r_j\restriction\xi\in G_\xi\) have a common refinement in the generic, so the coordinate comparison forced after prefix substitution holds there.

Use as \(p(\xi)\) the canonical bounded name for the union of those partial-function values. It is valid by regularity of \(\chi_\xi\), \(<\chi_\xi\)-DC in that intermediate extension and \(\tau<\chi_\xi\). The last inequality follows from the condition \(b\) at the first coordinate, and subsequently from \(\tau<\eta_{\alpha+1}\le\eta_\xi\le\chi_\xi\). This construction uses the name for the whole list. No simultaneous choices of witnesses for different prefixes occur. The union extends each indicated value, so the displayed requirement persists at \(\xi+1\).

For support bookkeeping use a coordinate only if it occurs in some possible value of the named list below \(b\). At a direct limit \(\nu\) with \(\alpha<\nu\le\beta\), those support bounds below \(\nu\) are indexed by a partial map on \(P_\alpha\times\tau\). For each condition and each \(i\), if that condition decides \(\dot r(i)\), there is a unique value, hence a unique support bound. The set \(P_\alpha\times\tau\) has rank \(<\nu=\eta_\nu\), since \(\eta_{\alpha+1}<\nu\), and \(\nu\) is inaccessible in the ground. The union of the supports is bounded below \(\nu\). At inverse limits nothing is required. This gives a legitimate limit and the displayed requirement is inherited by coordinatewise comparison. Finally \(p\) is a lower bound for the list in the localized order, by taking deciding prefixes in \(G_\alpha\) for each \(i\).

A \(<\chi_\alpha\)-closed forcing over \(<\chi_\alpha\)-DC preserves that choice principle and adds no sequences of old elements of length \(<\chi_\alpha\). For preservation, given a length \(\tau<\chi_\alpha\), recursively strengthen conditions and choose names for successive witnesses using the previous string of names, taking lower bounds at limits and at the end. Ground dependent choice for this length suffices. Bound the choices of names by the components of the fixed domain name, using local representation after one further strengthening. For the no-new-sequence claim decide each coordinate instead. In particular \(\chi_\alpha\) stays regular. The case \(\alpha=0\) gives countable closure of the whole iteration at \(\beta\) in the ordinary order.

### The next endpoint

At a successor stage §10 applies to the prior small forcing \(P_\alpha\), since its rank is below the new supercompact \(\eta_{\alpha+1}\). It gives precisely regularity and \(<\eta_{\alpha+1}\)-DC. At a limit \(\beta\), the quotient argument gives \(<\eta_\beta\)-DC because the earlier endpoints are cofinal in \(\eta_\beta\). If the limit is nondirect, a shorter cofinal sequence in \(\eta_\beta\) is already present in \(U\). The block argument gives \(\eta_\beta\)-DC, hence \(<\chi_\beta\)-DC. It also gives regularity of \(\chi_\beta\). Indeed, a cofinal sequence in this successor of length at most \(|\eta_\beta|\), together with choices of enumerations of its terms by \(\eta_\beta\), would give a surjection from \(\eta_\beta\times\eta_\beta\) onto the successor. This reasoning does not require preservation of the ground successor at a nondirect limit.

At a direct limit \(\beta=\eta_\beta\), an alleged short cofinal map into \(\beta\) can be read already at some earlier cut \(P_\alpha\) whose \(\chi_\alpha\) exceeds its length, by quotient closure. This forcing has rank below \(\beta\), so cannot add such a map by §10. Thus \(\beta\) stays regular. To verify the full rank property, for each \(\xi<\beta\) the rank \(V_\xi\) eventually stabilizes at an earlier cut where it has size \(<\chi_\alpha\). Induct on \(\xi\). The empty set poses no problem. Once \(V_\xi\) is small at a cut, the tail adds no subsets of it by quotient closure. At a subsequent successor stage with sufficiently large endpoint, the collapse then enumerates the old \(V_{\xi+1}\) by the preceding \(\chi\), strictly below the new endpoint. At a limit rank take an earlier cut above all the earlier stabilization bounds and then apply one more collapse. Such a bound exists by the regularity just proved. This induction can be made in the final extension using the least adequate earlier cuts and the restrictions of its generic. It uses no simultaneous choice of rank enumerations.

Every \(V_\xi\) below \(\beta\) therefore has size \(<\beta\) in the final extension, and \(\beta\) is inaccessible there. Its rank is a model of ZFC, since no lower-rank domain can map cofinally into \(\beta\) and all lower-rank sets are wellorderable. This completes the simultaneous induction.


## 13. Applying the custom iteration

Use the ordinary \(P_\mu\) from §11 and its complete initial segments \(P_{\rho_n}\). Since \(V_{\rho_n}\prec U\), the data below \(\rho_n\) are computed in \(V_{\rho_n}\), \(\eta_{\rho_n}=\rho_n\), and \(P_{\rho_n}\subseteq V_{\rho_n}\) is the direct limit. The same holds at \(\delta\). The cut \(\mu\) is a nondirect limit with \(\eta_\mu=\mu\), so \(P_\mu\subseteq V_{\mu+1}\). Each condition is the graph of a function with coordinate names in \(V_\mu\). The forcing and its ordering are parameter-free definable over \(V_{\mu+1}\): compute each proper initial iteration in \(V_\mu\) by the fixed formula of §11, using \(V_\mu\prec U\), then require membership and comparison of all proper initial segments. In particular \(h\) respects the initial segments, and \(e_\delta\) of §7 fixes \(P_\mu\) and its order as sets in \(L_\delta(A_0)\).

The assumptions of §8 hold for this presentation, as a consequence of §§10–12 alone.

1. \(P_\mu\) is countably closed and ordered by iteration restrictions. The completion of each cut at \(\rho_n\) has rank below \(\rho_{n+1}\).
2. Each old \(V_\gamma\), \(\gamma<\rho_{n+1}\), has a specified wellorder name at the cut \(\rho_{n+1}\), by taking least representatives in a generic column at an earlier successor stage with sufficiently large endpoint.
3. After \(P_{\rho_n}\), the rank \(V_{\rho_{n-1}}\) has cardinality strictly below \(\rho_n\) by §12. The quotient to \(P_\mu\) is \(<\rho_n\)-closed over this cut which satisfies \(<\rho_n\)-DC. Thus no new subsets of this rank are added. The name hierarchy in \(V_{\rho_{n+1}}\) supplies the bound for the \(P_{\rho_n}\)-names of the fragment.
4. The sequence of initial orders, together with their inclusions and the sequence of cut ordinals, is coded in \(A_0\) by taking the graph of the sequence of data of ranks below \(\mu\).

Consequently \(V_{\mu+1}^{U[G_\mu]}\subseteq L_\delta(A_0)[G_\mu]\).

The master block argument of §9 applies as well, since §12 proves the requisite regularity and choice at every stage, and direct limits occur only at inaccessible indices with smaller-rank prior segments. To be precise about a possible choice issue, one only needs \(|P_{\rho_n}|\le\rho_n\) in \(U[G_{\rho_n}]\). One can see this without invoking \(\rho_n\)-DC there. For each old \(x\in V_{\rho_n}\), take its rank \(\xi\), the least successor endpoint above \(\xi+1\), and its least preimage in the generic column enumerating \(V_{\xi+1}\) at that stage. The pair of \(\xi\) and this preimage is in \(\rho_n\times\rho_n\) and determines \(x\). The iteration and its generic define all columns simultaneously. The smaller forcing \(P_{\rho_{n-1}+1}\) is a member of \(V_{\rho_n}\) and is strictly smaller than \(\rho_n\) there after forcing, as needed at the first coordinate of the block. Therefore there is \(m\in P_\mu\) ensuring \(h[G_\mu]\subseteq G_\mu\).

Finally the quotient \(P_\delta/G_\mu\) is \(<\chi_\mu\)-closed, where \(\chi_\mu\) is the extension's successor cardinal above \(\mu\), and \(U[G_\mu]\) satisfies \(<\chi_\mu\)-DC. The rank \(V_\mu\) at this stage has size at most \(\mu\). Indeed each of its lower ranks is already stable and of size below some \(\rho_n\), and here \(\mu\)-DC supplies the family of enumerations. The quotient adds no subsets of the old \(V_\mu\), so preserves \(V_{\mu+1}\). By the direct-limit result at \(\delta\) the final \(D=V_\delta^{U[G_\delta]}\) satisfies ZFC. Choose a generic containing the master, or reason under its forcing value. The lift and the low graph argument of §7 give the desired \(I_0\) in \(D\). From the existence of this set model in an ordinary forcing extension the arithmetic assertion follows, exactly as in §7.

The route using §§4–6, the lift and coding of §7, §8, the master proof of §9 and §§10–13 uses the usual sharp characterization as its only substantial outside input after the new DC interpretation. It does not need the general forcing theorem for arbitrary supercompact endpoints. This longer argument is an independent check in the stronger global setting. The shortest proof is still §1.
