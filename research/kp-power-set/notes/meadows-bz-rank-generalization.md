# A possible common generalization via ranks of transitive models

Consider a set \(U\) of sentences of the pure membership language, all of some fixed bounded prenex complexity. Write \(KP\) for the version with Infinity and full Set Induction. Assume
\[
       Z+\mathrm{KP}+\mathrm{AC}+U
       \quad\text{is consistent.}
\]
Then \(U+\mathrm{KP}\) is **not tight**. The same holds with \(BZ\) and Choice added to the target theory. Here \(Z\) includes full Separation. The argument uses full Separation in an auxiliary model of the displayed theory. It includes the case \(U=\{V=L,\ \text{there is no countable transitive model of }Z+\mathrm{KP}\}\), by the consistency argument in Section 1 of [the constructible proof](meadows-bz-tightness.md).

This note gives the extra steps beyond Sections 3–5 of that proof. It replaces the use of a definable global well-order for building countable transitive models, and the use of the sequence of constructible levels for coding an ordinal. It relies on the tableau construction in [Glazer–Meadows, *Loose Inductive Set Theories*, Section 4](https://arxiv.org/pdf/2610.41862#page=21). A [short proof for the required set-model case](meadows-rank-diagram-lemma.md) derives the universal rank constraints directly from all low-complexity decisions.

## 1. Work in a possibly nonstandard model

Fix any model \(W\) of the displayed background. The following constructions are internal to \(W\), including all statements of countability, transitivity and well-foundedness. We only need finitely many standard formulas at a time. We never assume \(W\) has standard natural numbers or that \(U\) is coded in \(W\).

Choose a standard complexity bound \(k\) for \(U\). Fix a formula \(G(g)\) defining the real \(g\) which gives the true \(\Sigma_k\) sentences of the universe, using a fixed partial truth predicate and the prenex conventions of Glazer–Meadows. In \(W\) this real exists by full Separation. Increase \(k\) first if necessary to accommodate the prenex presentation of \(U\). For every fixed standard sentence in \(U\), the partial truth predicate correctly evaluates it over KP.

Fix a finite theory \(A\) true in \(W\) containing the finitely axiomatizable part of KP with \(\Pi_1\)-Foundation and Infinity, Power Set, ordinal-form Choice, existence of the unique \(g\) satisfying \(G\), Mostowski collapse for well-founded extensional set relations, and existence of ordinal rank functions on well-founded set relations. These last two principles hold by full Separation and bounded Collection. For ranks, one uses the same partial-function proof as for collapse, replacing the recursion clause with the supremum of the successors of the predecessor ranks. One may also include the existence of order types of well-orders. The content of \(A\) is fixed before introducing the coding procedure below.

Call \(P\) **good for \(g\)** if it is transitive, \(P\models A\), \(g\in P\), and \(P\models G(g)\). This predicate is bounded in \(P,g\), by direct relativization of fixed formulas. Every such \(P\) agrees with the background on each standard sentence of \(U\).

## 2. A countable good model containing a prescribed real

For each real \(s\) of \(W\) there is a countable good \(P\) containing \(s\). We cannot simply take a Skolem hull with an unspecified class choice function. The following finite-diagram construction needs no such function.

Fix a finite subformula-closed list including \(A,G(v)\), extensionality, equality, membership, the empty-set predicate, the successor predicate and the predicate for being a real. Use only negation, conjunction and existential quantification as logical primitives. Use constants with fixed interpretations for \(s,g\) and each natural number. Additional constants will be assigned ordinal ranks and allowed to vary subject to these ranks.

Build a branch one finite stage at a time. Maintain a finite set of signed instances of the formulas in the list and a rank for each additional constant used so far. Require the instances to be jointly realizable, respecting all prescribed ranks and fixed constants. This test is first-order definable over \(W\). It asks for a finite assignment of values and checks each requirement by a disjunction over the fixed finite formula list.

Use a recursive fair schedule to decide each instance on the available constants. For example, in round \(n\) consider all instance codes at most \(n\) whose constants have appeared or are fixed. Choose the positive sign if it is jointly realizable with the current requirements, and choose the negative sign otherwise. For a true existential instance, introduce a fresh constant, assert the corresponding instance of its matrix, and prescribe for that constant the least ordinal rank allowing a simultaneous realization. Such a rank exists, since the positive existential test just succeeded. There is no need to keep earlier realizing tuples fixed. The invariant refers only to the signed statements, ranks, and fixed constants.

These deterministic rules define each finite stage by a finite computation table. Set Induction gives existence and uniqueness of every finite stage, including internally nonstandard stages. Full Separation therefore gives equality and membership diagrams on the constant indices. Pass to least representatives of the equality classes. Finite realizability ensures that equality is an equivalence relation and membership respects it. The resulting structure agrees with every signed decision by induction on the fixed formula list. Boolean consistency follows from joint realizability of each finite part. Positive existential decisions have named witnesses, and a witness to a negative decision would already contradict some finite part. In particular the structure is extensional and satisfies \(A\).

The class of prescribed ranks strictly increases along membership, including the ordinary ranks assigned to the fixed constants. Every nonempty subset of the domain has a member of least prescribed rank. To see this, bound the search by the rank of any selected member and apply Separation. The class of all assigned ranks need not be a set. The diagram thus has a transitive collapse \(P\) in \(W\). All numeral constants collapse to the actual natural numbers, and the constants for \(s,g\) collapse to those reals by the decisions about their bits. The infinite list of fixed constants is harmless, since each finite stage uses only finitely many of them. This proves the claim.

## 3. Good models of every countable rank

For good \(P\) define
\[
      h_g(P)=\sup\{h_g(Q)+1: Q\in P,\ Q\text{ is good for }g\}.
\]
This is the ordinary rank in the membership relation restricted to the good members of \(P\cup\{P\}\). This restriction is a set by bounded Separation. Transitivity makes the calculation independent of the ambient set containing \(P\). In any larger good model containing \(P\), the same rank is obtained, since the good-model test is bounded in its arguments and rank assignments are unique. One has \(h_g(P)\leq \operatorname{Ord}\cap P\). Indeed if \(Q\in P\) is transitive, \(\operatorname{Ord}\cap Q\) is an ordinal of \(P\) by bounded Separation in \(P\).

Every countable ordinal \(\nu\) is \(h_g(P)\) for some countable good \(P\). Argue by induction. For each \(\mu<\nu\), some real codes a countable good model of rank \(\mu\). By full Separation on \(\nu\times\mathcal P(\omega)\) and Choice there is a simultaneous selection of codes. No collection of unbounded model witnesses is required. Since \(\nu\) is countable, interleave the chosen reals into one real \(s\), using an enumeration of \(\nu\) when \(\nu>0\).

By Section 2, take a countable good \(P\) containing \(s\). It can extract each of the chosen codes by elementary arithmetic. A relation coded in \(P\) which is well-founded in \(W\) is well-founded in \(P\), and the collapse obtained in \(P\) is also a collapse in \(W\). Thus \(P\) contains good models with all ranks below \(\nu\), giving \(h_g(P)\geq\nu\). Now take the least realized countable-model rank at least \(\nu\), bounding the search by \(h_g(P)\). If it is larger than \(\nu\), a good member of a model witnessing that least rank has rank at least \(\nu\) but strictly smaller. It too is countable, by transitivity of the outer model. This is impossible, proving the claim.

In a good \(P\) of rank \(\rho+1\), the parameter-free definition of \(g\) within \(P\) recovers \(g\). The greatest \(h_g(Q)\) among good \(Q\) of \(P\) exists and equals \(\rho\). This is a first-order description within \(P\). It requires no rank for \(P\) itself to be available in \(P\).

## 4. Coding a constructible real and transferring to \(L^W\)

The constructible universe \(L^W\) satisfies \(Z+\mathrm{KP}+V=L\) by [Mathias, *The Strength of Mac Lane Set Theory*, Theorem 5.27](https://www.sciencedirect.com/science/article/pii/S0168007200000312), applied separately for the needed standard complexities. Full Set Induction relativizes to \(L\) by applying induction in \(W\) to formulas relativized to \(L\). For every \(x\in L^W\cap 2^\omega\), its index \(\xi\) in the canonical constructible order of all constructible sets is countable in \(L^W\), hence in \(W\), by applying Section 2 above inside \(L^W\), adding \(V=L\) to its finite list and taking \(s=x\). The resulting countable transitive model is some \(L_\beta\) containing \(x\). Every \(<_L\)-predecessor of \(x\) belongs to \(L_\beta\), so the index is countable.

For \(j=0,1\), choose a countable good \(P\) with
\[
          h_g(P)=2\cdot\xi+j+1 .
\]
It recovers \(\rho=2\cdot\xi+j\) as the greatest good-member rank, then \(\xi,j\) by ordinal division. Its ordinal height exceeds \(\xi\). If \(x\) first appears at \(L_{\eta+1}\), all ordinals below \(\eta\) precede \(x\), so \(\eta\leq\xi\). Thus \(P\) contains \(x\in L_{\xi+1}\) and computes its constructible index correctly, since the constructible hierarchy and its coherent order are absolute between these transitive models. This gives fixed, parameter-free label sentences \(\lambda_j\) and a real decoder \(R(y)\). Require uniqueness and successful decoding, and exclude the opposite remainder explicitly.

Apply the tableau construction of [Glazer–Meadows, Lemma 40, Corollary 41 and Lemmas 43–45](https://arxiv.org/pdf/2610.41862#page=33) to the set structure \(P\). Use a fixed standard complexity bound \(m\) sufficiently large for \(U\), \(A\), the labels, existence and uniqueness for \(R\), and all sentences expressing individual bits of the selected real. These last sentences have a common bound since they can be written with an initial existential block for \(y,u_0,\ldots,u_n\), followed by
\[
 R(y)\land u_0=\varnothing\land
 \bigwedge_{i<n}\mathrm{Succ}(u_i,u_{i+1})\land u_n\in y .
\]
The varying finite portion is bounded. This gives a well-founded countable model agreeing on those sentences and having a parameter-free definable class enumeration given by a formula depending only on \(m\). In particular the selected real is still \(x\). The reasoning takes place in \(W\) for all \(n\in\omega^W\). Here the initial universe for the tableau is a set \(P\), so its bounded truth tests are available in \(W\), the canonical branch on natural indices can be recovered by Separation from finite initial segments, and the assigned ranks witness well-foundedness as in Section 2. The tableau argument requires no appeal to an external standardness assumption.

Turn the enumeration into the canonical labelling \(e\) of Section 3 of [the constructible proof](meadows-bz-tightness.md), retaining \(0\) for the set representing the bit code and \(2n+2\) for \(n\). For a fixed standard finite \(\Delta\subseteq U+\mathrm{KP}+BZ+\mathrm{AC}\), the assertion that some diagram \(E\) satisfies the label and enumeration tests, models \(\Delta\), and has \(\chi(E)=x\), is analytic in \(x\). It does **not** require \(g\) as a parameter.

This assertion transfers to \(L^W\). Write it as the existence of a branch through a tree recursive in \(x\). If \(L^W\) saw no branch it would have an ordinal rank on the tree, by the well-founded relation rank principle available there. Indeed, any nonempty set of nodes without a terminal node in the set for the extension order gives a branch by recursively choosing the first available strict extension. The same ordinal rank in \(W\) would preclude a branch. Only arithmetic absoluteness and ranks of well-founded trees are needed.

## 5. Finish by games and compactness

For each fixed standard \(\Delta\), run the two arithmetical games of Sections 4–5 of [the constructible proof](meadows-bz-tightness.md) inside \(L^W\). The transfer just proved provides a response to every strategy in that universe. [Martin, Corollary 2.3.9](https://www.math.ucla.edu/~dam/D.A._Martin_Determinacy_of_Infinitely_Long_Games.pdf#page=97) supplies determinacy. The two replay interpretations and round-trip isomorphisms use fixed formulas independent of \(\Delta\).

Externalize only the standard finite assertions. A structure on \(\omega^W\) whose diagram in \(W\) satisfies a fixed standard sentence satisfies that sentence externally, by induction on the sentence. The two structures obtained for each \(\Delta\) therefore witness finite satisfiability of the desired pair of theories with interpretations and round-trip isomorphisms. One can take an ultraproduct over finite \(\Delta\) using an ultrafilter containing each cone of supersets of a fixed finite fragment. This gives incompatible bi-interpretable complete extensions of the target theory. No assertion that the resulting models are externally \(\omega\)-standard is needed.

## 6. Uniform finite support

The argument yields a further consequence once the finite stages are packaged into one sentence. For each fixed standard \(k\), there is a standard \(m\) such that, for every external \(U\subseteq B\Sigma_k\),
\[
 \mathrm{KP}+\mathrm{AC}+\mathrm{Power\ Set}
      +\Sigma_m\text{-Separation}+U\text{ consistent}
 \quad\Longrightarrow\quad
 \mathrm{KP}+U\text{ is not tight}.
\]
No additional collection beyond KP appears on the left. Here \(B\Sigma_k\) means Boolean combinations, which can be synchronized into prenex \(\Sigma_{k+1}\) formulas by padding quantifier blocks over nonempty domains. Increase the bound for \(G\) accordingly.

Here are the details of the packaging. Fix \(k\), hence the formulas \(G,R,\lambda_j,e\), and the replay and isomorphism formulas. In the background \(Z+\mathrm{KP}+\mathrm{AC}\), with no additional \(U\), consider the single assertion that for each \(n\in\omega\) there are two canonical diagrams with the required labels, replay identities and round-trip isomorphisms, satisfying \(A\), the first \(n\) Set Induction instances, and the condition
\[
        G(g^{\mathrm{model}})\ \text{in the model},
        \qquad g^{\mathrm{model}}\cap n=g\cap n.
\]
The prefix test uses the model's own \(G\), with bits read at the prescribed numeral labels. For a model in Section 4 obtained by the tableau construction, the prefix agrees because its truth on every bit of \(G\) agrees with that of \(P\). To guarantee this, include the bounded-complexity family of bit sentences for \(G\) alongside those for \(R\) in the choice of the tableau complexity bound. This argument concerns formula codes with a bounded number of quantifier blocks, with no bound on the length of the initial existential block.

This assertion is provable uniformly in \(n\).

* The prefix \(g\cap n\), viewed as a finite string of length \(n\), belongs to \(L^W\). No use is made of the entire real \(g\) as a parameter of the game.
* The existence of a diagram satisfying the tests and coding \(x\) is analytic uniformly in \(n,x\) and the given prefix. Quantify existentially over an auxiliary real coding satisfaction on the diagram for the formulas to be checked. Correctness of its recursive clauses is arithmetic. This auxiliary real is used for transfer only.
* The game remains a finite-rank Borel game for each input \(n\). Its payoff is evaluated by the actual finite formulas in question, with no auxiliary satisfaction real played. Induction on the syntax gives a finite Borel code for each formula by countable unions for existential quantifiers and complements for negations. Codes for these operations can be formed from the finite syntax tree with the number assignments attached. Thus the finite-rank verification is uniform even though the ranks need not have a common finite bound.
* Martin's Theorem 2.3.7(a) and Corollary 2.3.9 are uniform in the finite rank. The finite powerset iterations needed there exist by induction on the length of a finite sequence. Only finitely many standard instances of the axioms of \(Z+\mathrm{KP}\) inside \(L^W\) are used to prove the requisite determinacy and tree-rank statements. Those follow from finitely many standard applications of Mathias's result.

A first-order proof of the displayed uniform assertion therefore uses only finitely many Separation instances beyond KP. Bound their prenex complexities by a common \(m\). For any model of the bounded background with \(U\), the assertion now holds. Each standard sentence of \(U\) eventually has its normalized code in the prescribed initial segment, so the corresponding standard sentences hold externally in all sufficiently late diagram models. Each standard instance of Set Induction similarly holds eventually. The ultraproduct argument applies unchanged.

There is also a one-model shortcut. By compactness, choose the auxiliary model of the bounded background with \(U\) and with an internal natural number \(c\) above every standard numeral. Apply the single uniform assertion at \(n=c\). The resulting pair of diagrams satisfies each standard induction instance and every standard sentence in \(U\), since every relevant standard code lies below \(c\). Externalizing their standard assertions immediately gives the required pair of structures.

For the weaker conclusion with \(\Pi_m\)-Collection also assumed, one can instead package the construction directly over ZFC. Replace good-model ranks by the earlier-rank count among \(V_\alpha\) reflecting \(A\) and \(G(g)\). Reflection for the fixed list is a single ZFC theorem. All the other uniform tests are the same. A finite bound now covers both Separation and Collection instances in a single ZFC proof. This variant avoids the weak-background formalization of Sections 2 and 3.
