# What information can be hidden at a singular cut?

This note gives two obstructions to a coordinated class forcing counterexample to [Hamkins and Yao, Question 20](https://arxiv.org/html/2611.19573v1). The first shows that a support ideal is recoverable in a broad class of singular cuts, even if the tail has lost the sequence of generic labels. The second treats orders which are not ordinal definable but have few possible forcing equivalence types. Both obstructions are conditional. No general construction or answer to Question 20 follows.

## 1. A support ideal with independent binary choices

Let \(D\) be a ground of \(V\). Let \(\lambda\) be a cardinal in \(V\) which is a singular strong limit in \(D\), let \(\kappa=\operatorname{cf}^D(\lambda)\), and put

\[
   \chi=(|\kappa|^+)^V,\qquad \eta=(2^{|\kappa|})^V.
\]

Assume \(\eta<\lambda\) and \(\mathcal P(\lambda)^D\subseteq\mathrm{HOD}^D\). For instance, the cardinal arithmetic hypotheses hold if \(\lambda\) is a strong limit in \(V\) and is singular in \(D\). The ordinal \(\chi\) is regular in \(D\) and \(\kappa<\chi\). Neither preservation of the cardinal \(\kappa\) nor agreement on its power set is required.

In \(D\) let \(I\) be an ideal on \(\lambda\) containing the finite sets. Allow the entire power set as a degenerate ideal. Write

\[
   \mathbb C_I=\{s:s\text{ is a partial map from }\lambda\text{ to }2,\ 
                      \operatorname{dom}s\in I\}
\]

ordered by extension. Suppose \(V\) contains a \(D\)-generic filter for \(\mathbb C_I\), with union \(y\). This may be just one projection of the forcing from \(D\) to \(V\). Nothing requires \(D[y]=V\).

**Theorem.** Under these hypotheses \(I\in\mathrm{HOD}^D\). More precisely, let

\[
   \mathcal J=\{S\in\mathcal P(\lambda)^D:\ 
          \forall\alpha<\lambda\ (S\cap\alpha\in I)\}.
\]

There is \(T\in D\) with \(|T|^V\le\eta\) and \(|T|^D<\lambda\) such that inside \(D\)

\[
   I=\{S\in\mathcal J:S\cap T\in I\restriction T\},
   \qquad I\restriction T=I\cap\mathcal P(T).
\]

Thus all deviations from the rule of keeping every locally permitted support are determined by a single small restriction. The bound on \(T\) uses no definability hypothesis. The conclusion about HOD uses the hypothesis about \(\mathcal P(\lambda)^D\).

### 1.1 A coloring lemma in ZFC

Fix an infinite regular cardinal \(\chi\). For each ordinal \(\theta\) there is a map

\[
      c_\theta:{}^\theta 2\longrightarrow [\chi]^{<\omega}
\]

with the following property. If at least \(\chi\) coordinates are left free and the other bits are prescribed, every \(\xi<\chi\) belongs to the output of some completion. The outputs are finite sets, with no uniform bound on their lengths.

**Proof.** First choose \(h:{}^\chi 2\to\chi\) taking every value on every subcube with \(\chi\) free coordinates. Enumerate the pairs consisting of such a subcube and a desired color in order type at most \(2^\chi\). Each subcube has size \(2^\chi\), so at each step a fresh vector can receive the desired color. Assign any color to the remaining vectors.

Construct \(c_\theta\) by recursion up to the desired ordinal, using Choice for this set of stages. Set \(c_0\) constantly empty. At a stage with \(\operatorname{cf}\theta=\chi\), partition \(\theta\) into \(\chi\) bounded intervals using a continuous cofinal sequence. On each interval choose a representative of every equivalence class of binary vectors under finite difference. The parity of the number of differences from the representative changes when one bit is flipped. Include in the output the single color \(h\) of this sequence of interval parities. At other stages omit this contribution.

At every \(\theta>0\) also choose a representative \(r(x)\) of the class of \(x\) modulo differences supported inside some \(\alpha<\theta\). This convention matters at successors. Put

\[
    d=x\mathbin{\mathrm{xor}}r(x),\qquad
    \ell=\sup\{a+1:d(a)=1\}<\theta.
\]

Include in the output all of \(c_\ell(d\restriction\ell)\). The output is finite by induction.

For the induction proof of the covering property, restrict the free coordinates to a set \(A\) of order type \(\chi\), fixing any others. Write \(\delta=\sup\{a+1:a\in A\}\). If \(\delta=\theta\), regularity gives \(\operatorname{cf}\theta=\chi\). The free coordinates meet \(\chi\) intervals, so \(\chi\) parities can be chosen independently, as required by \(h\).

If \(\delta<\theta\), the representative \(r(x)\) is fixed throughout the subcube. Split \(A\) into two cofinal subsets of order type \(\chi\). Fix the bits on the first to disagree with this representative. Now \(\ell\) is fixed, equal to the maximum of \(\delta\) and the support length of the already fixed differences outside \(A\). The second subset gives \(\chi\) free coordinates below \(\ell\) for the difference vector. The induction hypothesis at \(\ell\) gives the desired color. This finishes the proof.

### 1.2 Each locally permitted support has a small representative

In \(D\) fix a partition \(\langle B_i:i<\kappa\rangle\) of \(\lambda\) into bounded intervals. For \(S\in\mathcal J\) each \(S_i=S\cap B_i\) belongs to \(I\). Consequently \(y\restriction S_i\in D\), since conditions deciding all of \(S_i\) are dense. Apply the coloring lemma in \(D\) to each \(S_i\) in its ordinal order, using \(\chi\) as above.

In \(V\) the union of the \(\kappa\) finite outputs misses some \(\xi<\chi\). The same omission holds in the binary forcing extension of \(D\), since the sequence and the ordinal are there. By the truth lemma a condition \(s\) in the binary generic forces that \(\xi\) is missing. For each \(i<\kappa\),

\[
    |S_i\setminus\operatorname{dom}s|^D<\chi .
\]

Otherwise the coloring lemma gives a completion on \(S_i\) exhibiting \(\xi\). Adding that whole completion is legal because \(S_i\in I\), contradicting the choice of \(s\). Regularity in \(D\) and \(\kappa<\chi\) now give

\[
    |S\setminus\operatorname{dom}s|^D<\chi.
\]

In particular, modulo \(I\) every \(S\in\mathcal J\) has a representative of \(D\)-size below \(\chi\). The statement about existence of representatives only quantifies over sets in \(D\).

### 1.3 Bounding the number of classes

Take a transversal in \(D\) for \(\mathcal J/I\), where equivalence means that the symmetric difference belongs to \(I\). For each representative \(S\) and \(i<\kappa\), use the finite-difference parity on \(S\cap B_i\), choosing all parity maps in \(D\). This gives each representative a binary sequence of length \(\kappa\) in \(V\).

Distinct representatives \(S,S'\) give distinct sequences. Below any condition some \(a\in S\mathbin\triangle S'\) is still free. Inside its block \(B_i\), fill both \(S\cap B_i\) and \(S'\cap B_i\), which together form a legal support. Changing the bit at \(a\) flips just one parity, so an extension forces the two sequences to disagree. Genericity gives the assertion for every pair. Thus

\[
   |(\mathcal J/I)^D|^V\le\eta.
\]

There is no assertion that parity is independent of the choice of representative.

In \(D\) choose one small representative of every class by Section 1.2 and let \(T\) be their union. The number of representatives has \(V\)-size at most \(\eta\), and each has \(V\)-size at most \(|\kappa|^V\). Hence \(|T|^V\le\eta<\lambda\), so \(|T|^D<\lambda\). For each \(S\in\mathcal J\), a representative inside \(T\) witnesses \(S\setminus T\in I\). This proves the displayed recovery formula.

### 1.4 Why the recovery is ordinal definable

Inside \(D\) the collection of bounded members of \(I\) has hereditary size at most \(\lambda\), since \(\lambda\) is a strong limit and there are \(\lambda\) bounded initial segments. This collection determines \(\mathcal J\). The two sets \(T\) and \(I\restriction T\) also have hereditary size at most \(\lambda\). Any such set in \(D\) can be coded there by a subset of \(\lambda\) via a well-founded extensional relation with a distinguished point, using ordinal pairing. Thus each of these parameters belongs to \(\mathrm{HOD}^D\). The recovery formula makes \(I\) OD in \(D\). Since every member of \(I\) is a subset of \(\lambda\), \(I\in\mathrm{HOD}^D\).

### 1.5 Two additional tests

If \(D\subseteq D'\subseteq V\), \(\mathcal P(\kappa)^{D'}=\mathcal P(\kappa)^D\), and \(y\restriction[\beta,\lambda)\in D'\) for some \(\beta<\lambda\), then \(I=\mathcal J\). Indeed for \(S\in\mathcal J\setminus I\), the support \(S\setminus\beta\) is still positive. Its sequence of block parities belongs to \(D'\) and differs from every old binary sequence, since any condition can be extended by filling a block containing a free coordinate of this support. The main theorem allows the indexed labels to be absent from every such \(D'\).

There is also a reduced power bound. In \(D\) let \(W=\mathcal P(\kappa)\) with addition given by symmetric difference. For \(S\in\mathcal J\) consider functions \(f:S\to W\) modulo disagreement on a member of \(I\). For each block output the finite sum of \(f(a)\) over coordinates where \(y\restriction S_i\) differs from its fixed finite-difference representative. If \(f,g\) are inequivalent, one can fill a block containing a free point of disagreement. Flipping that bit changes the difference of the outputs by \(f(a)+g(a)\ne0\). This gives an injection of any \(D\)-transversal into \(\mathcal P(\kappa\times\kappa)^V\) and proves

\[
      |(W^S/I)^D|^V\le\eta .
\]

An earlier, weaker route used Donder's theorem. If a positive \(S\in\mathcal J\) has no positive subset of \(D\)-size at most \(\tau=(\eta^+)^V\), take \(A\subseteq S\) positive of minimum \(D\)-size \(\rho>\tau\). A \(D\)-ultrafilter extending the dual of \(I\restriction A\) is uniform on \(A\). If it were \((\omega,\tau)\)-regular, there would be \(\tau\) members of it with each point in only finitely many. At each point use fixed finite indices to encode which of these memberships belong to a chosen \(t\subseteq\tau\). Distinct \(t\)'s produce functions \(A\to W\) inequivalent modulo \(I\), contradicting the bound. In the absence of an inner model with a measurable cardinal, Donder gives this regularity for every uniform ultrafilter on \(\rho\) whenever \(\tau<\rho\), both for regular and for singular \(\rho\). See [Usuba, Theorem 8.1](https://link.springer.com/article/10.1007/s00153-026-01010-w#Sec8). The coloring lemma supersedes this route and needs no assumption on inner models.

## 2. The role of dependence between stages

The binary projection exists for a product of nontrivial independent factors with \(I\)-support. Choose opposite realizable outcomes of a binary test in each factor. Strengthen a condition separately at each supported coordinate to decide its test. On this dense suborder the map to the supported outcomes is a projection, since any new legal set of labels can be imposed by adding conditions at fresh coordinates.

The same proof applies to genuinely dependent forcings of the following form. A condition has support in \(I\), with a literal binary label at every supported stage, followed there by a name for a condition in a poset which may depend on the earlier generic and that label. Extensions retain existing labels. Assume any legal enlargement of the support with arbitrary labels at fresh stages and top conditions there gives a valid extension. This holds when the old stage requirements are forced by the old prefixes, stronger prefixes preserve them, and both new choices are always available. Forgetting everything except the labels then projects onto \(\mathbb C_I\). No homogeneity of the later posets is used.

This argument does not automatically apply when the labels are themselves arbitrary names, when the support ideal is evaluated in an earlier generic extension, or when inserting new labels can invalidate a condition. It proves that the ideal alone cannot be the missing parameter in the displayed class of dependent forcings. It gives no automatic definability of the remaining stage rules.

## 3. A bound using the possible Boolean completions

Suppose \(V=\mathrm{HOD}_p\) where \(p\subseteq\mu\) and \(\mu\) is an infinite ordinal. [Hamkins and Yao, Theorem 7](https://arxiv.org/html/2611.19573v1) gives the set parameter from forceability, and it can be coded by a set of ordinals. Put \(\nu=(2^{|\mu|})^V\), \(\zeta=(\nu^+)^V\).

Let \(V=D[G]\) by a forcing on an ordinal \(\gamma\) with order \(R\in D\). Suppose an OD family in \(D\) of orders on \(\gamma\) contains \(R\). The family can include many non-OD orders. Suppose the possible regular open completions of cones in this family, up to isomorphism in \(D\), have at most \(\Lambda\) classes as counted in \(V\), where \(\Lambda\ge\nu\) is a \(V\)-cardinal.

**Claim.** There are \(\beta<(\Lambda^+)^V\) and \(r\subseteq\beta\) in \(D\) with \(D=\mathrm{HOD}_r^D\). It suffices to bound the classes passing the single test below, at its specific ordinal condition \(q\).

**Proof.** Encode a name for \(p\) by \(t\subseteq\mu\times\gamma\), interpreting \(s\) as the set \(\dot x_s\) of indices \(\xi<\mu\) with \((\xi,i)\in s\) for some \(i\) in the generic. In \(V\), the pair \((R,t)\) has a unique definition from \(p\) and ordinals. Fix \(q\in G\) forcing this unique definition of \((\check R,\check t)\) from \(\dot x_t\), that the power set of \(\check\mu\) has cardinality \(\check\nu\), and that \(\check\zeta\) is a cardinal.

Inside \(D\) form the OD set \(X\) of all pairs \((Q,s)\) with \(Q\) in the given family and \(s\subseteq\mu\times\gamma\) which pass the same three forcing tests at \(q\), substituting \(Q,s\) for \(R,t\) throughout. Partition \(X\) according to \(D\)-isomorphism of the completions below \(q\).

For any one nonempty class, choose in \(D\) simultaneous isomorphisms from a common completion to all the indicated completions. A generic for the common algebra induces generics containing \(q\) for all those orders, with the same extension. In that common extension, evaluations of the names \(\dot x_s\) using their respective generics are distinct for distinct pairs, by the unique definition. This gives an injection of the class into the power set of \(\mu\). Since this extension has the two forced cardinal facts, the class could not have contained a \(D\)-injection of \(\zeta\). Thus its \(D\)-size is below \(\zeta\) and its \(V\)-size is at most \(\nu\).

It follows that \(|X|^V\le\Lambda\). Encode all pairs on one common ordinal domain by a fixed ordinal coding. For each pair of distinct codes take the least coordinate of disagreement. The set of such coordinates is OD in \(D\), and its order type \(\beta\) is below \((\Lambda^+)^V\). The restriction of the actual code to this ordered set gives \(r\subseteq\beta\) from which \(D\) can recover \((R,t)\). For each \(z\in D\), a condition \(i\in G\) forces its unique definition from \(\dot x_t\) and ordinals. Because \(i\) is an ordinal, the forcing relation in \(D\) defines \(z\) from \(R,t\) and ordinals. This proves the claim.

## 4. An OD family of forcing conditions

Here the conditions themselves may fail to be OD. Assume \(\mathcal P(\alpha)^D\subseteq\mathrm{HOD}^D\) for \(\alpha<\zeta\), and let \(V=D[G]\) by any set forcing \(Q\in D\). Suppose for every \(q\in G\) there is a set \(U\) OD in \(D\) of pairs consisting of a forcing and a condition in it, such that

* \((Q,q)\in U\), and
* for every \((R,u)\in U\), some \(D\)-generic \(J\) for \(R\) in \(V\) contains \(u\) and satisfies \(D[J]=V\).

Then \(D\) is self-HOD. In fact the hypothesis on \(q\) only needs to hold on a cofinal subset of \(G\) in the direction of stronger conditions.

**Proof.** By [Hamkins and Yao, Theorem 7](https://arxiv.org/html/2611.19573v1), \(D=E[H]\) where \(E=\mathrm{HOD}^D\) and \(H\) is generic for a complete algebra \(A\in E\). In \(V\) take a definition of \(H\) from \(p\) and ordinals. Choose \(q\in G\) forcing that unique definition of \(\check H\) from a name for \(p\), and choose the corresponding \(U\).

Form in \(D\) the set \(Y\) of all \(F\subseteq A\) for which some \((R,u)\in U\) and some name for a subset of \(\mu\), coded by a subset of \(\mu\times R\), force this same definition with \(\check F\) in place of \(\check H\) at \(u\). This is OD because \(U,A\) are OD, and \(H\in Y\). Every \(F\in Y\) is uniquely defined in \(V\) by the fixed formula and ordinal data from some subset of \(\mu\), using a generic provided by the hypothesis. Thus \(|Y|^V\le\nu\). As in Section 3, separate the members by their least disagreements in a well-order of \(A\) belonging to \(E\). The resulting code for \(H\) is a subset in \(D\) of an ordinal below \(\zeta\), hence OD there. Therefore \(H\in E\) and \(D=E\).

For example, if \(Q\) is OD and weakly homogeneous, take all \((Q,u)\). For any \(u\) the conditions that some automorphism sends below \(u\) are dense, so one can move \(G\) to a generic containing \(u\). Another sufficient case is that \(Q\) is OD and the collection of \(u\in Q\) whose cones have completions isomorphic in \(D\) to the completion below \(q\) is OD for every relevant \(q\). The generic transfers along the isomorphism. These cases do not require an OD enumeration of \(Q\).

**Combined variant.** Drop the assumption on the small power sets of \(D\). For cofinally strong \(q\in G\), assume \((Q,q)\) is in a set \(U\) OD in \(D\) of pointed forcings that can be covered by at most \(\Lambda\) families as counted in \(V\), where \(\Lambda\ge\nu\). Each family must belong to \(D\) and admit in \(D\) a common nonzero complete Boolean algebra isomorphic to a principal algebra of the completion of each pointed cone. The cover itself need not be OD. Then \(D=\mathrm{HOD}_r^D\) for some \(r\subseteq\beta<(\Lambda^+)^V\).

To see this, choose \(q\) as in the preceding proof, also forcing the two cardinal facts of Section 3. Retain in \(U\) only the pointed forcings satisfying those cardinal tests. The set \(Y\) defined from the retained pairs is still OD. For each covering family in \(D\), its contributions to \(Y\) form a set in \(D\). If there are any retained pairs in that family, force over \(D\) with the common algebra. This produces all required generics with one common extension. In that extension the contributions are distinguished by subsets of \(\mu\), and \(\zeta\) is still a cardinal. The \(D\)-size of the contribution is therefore below \(\zeta\), so \(|Y|^V\le\Lambda\). Coding \(H\) by least disagreements gives \(r\) as claimed. All elements of \(D=E[H]\) are definable from \(r\) and ordinals, because each name in \(E\) is OD in \(D\). This is the version of the [simultaneous symmetry bound](simultaneous-liftable-symmetries-2026-12-11.md) for arbitrary OD families of pointed forcings.

## 5. Application with weaker rank agreement

Retain the cardinal arithmetic and binary generic hypotheses of Section 1. Assume only

\[
   \mathcal P(\alpha)^D\subseteq\mathrm{HOD}^D\quad(\alpha<\lambda),
   \qquad \lambda\ge\zeta.
\]

In particular every set of hereditary \(D\)-size strictly below \(\lambda\) belongs to \(\mathrm{HOD}^D\). Assume \(\mathcal J\) is OD in \(D\), and that there is an OD partition into \(\kappa\) bounded intervals \(B_i\) such that every permutation acting separately inside each \(B_i\) preserves \(\mathcal J\). An OD cofinal sequence in \(\lambda\) is an extra hypothesis here. The stronger rank assumption of Section 1 is unnecessary for the construction of \(T\).

The ideal \(I\) is conjugate under a block-preserving permutation in \(D\) to an OD ideal \(I^*\). Indeed, let \(\tau=|T|^D\) and \(\delta=\operatorname{otp}(T)<\lambda\). In \(D\) record for each \(i<\kappa\)

* the order type of \(T\cap B_i\), at most \(\delta\), and
* the cardinality of \(B_i\setminus T\) if \(|B_i|\le\tau\), using a marker otherwise.

The whole sequence has hereditary size below \(\lambda\) and is OD in \(D\). If \(|B_i|>\tau\), the complement necessarily has the size of \(B_i\). For each block choose the first subset with the specified data under the canonical HOD order. It exists because \(B_i\) is bounded and every subset of it in \(D\) is in \(\mathrm{HOD}^D\). These choices form an OD set \(T^*\) by taking their union. The increasing bijection from \(T\) to \(T^*\) extends to a block-preserving permutation of \(\lambda\), using the matching complement sizes.

Pull \(I\restriction T\) back to \(\delta\) via the increasing enumeration of \(T\). This pulled-back ideal has hereditary size strictly below \(\lambda\) by the strong limit assumption. Transport it to \(T^*\) and use the recovery formula of Section 1 with \(\mathcal J\). This defines \(I^*\) from OD data, and the indicated permutation carries \(I\) to \(I^*\).

Suppose the forcing back to \(V\) is defined from \(I\) by a rule OD in \(D\) that takes blockwise conjugate ideals to isomorphic forcings. It then has an OD copy given by the rule at \(I^*\). If the resulting forcing is weakly homogeneous, or its relevant pointed cone types are OD as in Section 4, \(D\) is self-HOD. This conclusion permits a non-OD unbounded sequence \(T\) and non-OD conditions in the forcing. Without restrictions on the stage rules or on the cones of the resulting poset, the existence of this OD ideal copy does not suffice.

## 6. Application and limit of the result

If the singular cut in Section 1 has \(\lambda\ge(\nu^+)^V\) and the remaining head forcing has an ordinal presentation OD in \(D\) from \(I\) and parameters of hereditary \(D\)-size at most \(\lambda\), its order is OD in \(D\). Apply Section 3 to the singleton family, bounding only the class at \(q\). The resulting \(r\) belongs to \(\mathrm{HOD}^D\), so \(D\) is internally self-HOD. The same conclusion holds for the family case if \(\lambda\ge(\Lambda^+)^V\).

In a hypothetical counterexample no such cut can exist. One must explain how every potential cut fails, for example by a lack of low-rank agreement, by genuine dependencies preventing the binary projection, or by stage rules with too many possible cone types even after recovering the support ideal. None of these failures alone produces the required generic extension or excludes self-HOD intermediate grounds.

The general argument that a fixed rank bound suffices on a downward-cofinal family of grounds is in [the companion note on presentation parameters](presentation-parameter-and-rigidity-2026-12-11.md). The direct application of Section 1 uses \(\mathcal P(\lambda)^D\subseteq\mathrm{HOD}^D\) at the actual cut, which may move with the forcing size. Section 5 weakens this under extra symmetry hypotheses. Agreement at each fixed rank eventually does not by itself give either moving agreement.
