# Exact HOD at every step of the proposed tower

12 December 2026. This audit concerns a strengthening of the [proposed counterexample](hod-ground-D2.tex). The basic counterexample needs only \(\mathrm{HOD}^{X_i}\subseteq X_{i+1}\), and does not use the strengthening. Below I show that equality can be arranged by **one extra diamond task** in the local lemma. This replaces the three tasks in the [earlier note](positive-local-unique-history-2026-12-12.md). It also gives a test for failure of equality in the unmodified construction. All global conclusions here are conditional on the rest of the tower construction.

## 1. What an apparent history already implies

Use the notation of the local lemma of the draft. Work in \(B\) at \(\kappa\), \(\rho=\kappa^+\), with a table for all bounded histories. In \(M\supseteq B\) the bounded sequences through length \(\kappa\) are unchanged and the chosen diamond still guesses. Take \(H\in{}^\rho 2\cap M\) and a \(\mathbb Q(H)\)-generic \(G\) over \(M\), with path \(x\). Write \(N=M[G]\). Call \(J\in{}^\rho 2\) an **apparent history** in \(N\) if each proper initial segment belongs to the table's history domain and there is \(y\in{}^\kappa 2\) lying in a marked tree on the \(J\)-side at every stage. This is a first-order test using the table. The actual \(H\) passes.

Every apparent \(J\) belongs to \(M\). Indeed, for a new subset of \(\rho\) the local record recovers \(x\) using only the portion of that subset below some \(\alpha<\rho\) and old parameters. All proper initial segments of \(J\) are in \(B\). Thus a new \(J\) of this kind would give \(x\in M\).

There is a useful strengthening of the marked-family argument. For any \(J\in M\), if \(y\) witnesses the test in \(N\), then
\[
            F_y=\{T\in\mathbb Q(J): y\in[T]\}
\]
is a generic filter over \(M\). In particular \(y\notin M\). Only the existing first-power diamond task for predense sets is used.

To see this, let \(D\in M\) be dense in \(\mathbb Q(J)\). At a correct guess with the predensity test for \(D\) successful, each fresh marked image of that stage is locally covered by members of \(D\). Here one must verify the cover for **new** paths too. The following detail avoids an inference from arbitrary old topological covers. For each particular seed \(U\) and old map \(g\) used at this stage, the requirement of refining \(D\) for that pair is performed simultaneously on its relevant leaves at one pass \(j<\kappa\). On every route the designated split at that pass and the next split on the chosen side mark a basic piece of the final seed within the chosen refinement. For a marked image \(W=g[U\vert s]\), the canonical maps carry the splitting nodes of the restricted tree to the splitting nodes of the image in the same order, with the same binary choices. This holds for their compositions by restriction to the indicated subtree. If the route through \(s\) has already passed the designated front, the whole image lies in the corresponding refinement. Otherwise the images of the front pieces are decided by a bounded number of splitting choices on \(W\), for instance through the first \(j+2\) choices there. Each such piece is contained in a particular tree in \(D\), as an inclusion of old trees. The same applies to basic restrictions of a marked image. All bounded choices along the path belong to \(B\), by agreement and \(<\kappa\)-closure of \(\mathbb Q(H)\). Consequently every new path through this image also enters a member of \(D\). This argument uses boundedly many choices **per path**. No uniform bound on the heights of all nodes in a front is necessary. The case \(\kappa=\omega\) uses only a finite front.

The marked tree containing \(y\) at this guessed stage now gives a member of \(D\) containing \(y\). For directedness, if \(T,U\in F_y\) use the dense set of conditions contained in both or with stem outside at least one of them. It is dense by successive basic restrictions at omitted nodes. Hence \(F_y\) meets it in a condition contained in both. This proves the assertion. For the global tower alone one may instead define the test directly using genericity over the largest proper ground, which is a uniformly definable class there by the ground classification. The bounded-front proof avoids needing that classification for the local theorem.

Since \(y\notin M\), the local splitting record gives \(x\) from \(y\) and old data, so \(M[y]=N\). Applying the same local splitting argument along \(J\) gives \(y\) from \(x\). For clarity, for **subsets of \(\kappa\)** use the decision task on \(\rho\) after padding the subset by zeros. Every split index of a correct record is \(<\kappa\), since there are no opposite answers outside \(\kappa\). A record on a seed determines a total map \(d:{}^\kappa2\to{}^\kappa2\), following the successive splits and taking unions at limits. Each output prefix is decided locally by fewer than \(\kappa\) input bits. Thus the maps are continuous in the bounded topology and have codes of hereditary size \(\le\kappa\) in \(B\). The two applications yield maps
\[
                    d(y)=x,\qquad e(x)=y.
\]
These are codes from the respective earlier splitting records on \(H\) and \(J\). They can be evaluated on all inputs in the extensions by their explicit algorithms.

## 2. A single additional task

Reserve a new diamond tag at cofinality \(\kappa\). At a successful guess at \(\beta<\rho\), the data consist of two distinct histories \(u,v\in{}^\beta 2\) and indices of two earlier records as in §1 on those respective histories. Require the splitting indices of both records to be \(<\kappa\). These tests are on the earlier part of the table, with failed tests skipped. Call their maps \(d,e\), in that order. In \(B\), put
\[
 D=\{z:d(e(z))=z\},\qquad R=\{w:e(d(w))=w\},\qquad f=e\restriction D .
\]
The two sets are closed, and \(f:D\to R\) is a homeomorphism with inverse \(d\restriction R\). This holds for any two total continuous record maps, irrespective of whether the guessed names were correct.

Form the two new sibling families at \(u\) simultaneously with the two new sibling families at \(v\). Require, for any marked tree \(A\) from the first pair of siblings and \(C\) from the second,
\[
                        f[[A]\cap D]\cap[C]=\varnothing
                        \quad\text{in }B.                 \tag{1}
\]
Here is the fusion check. For an old map \(g\) on \(u\), the auxiliary map \(f\circ g\) restricted to \(g^{-1}[D]\) in its old domain is a partial homeomorphism with closed domain and closed range. Its range is \(f[D\cap\operatorname{ran}(g)]\), closed relatively to \(R\) and hence closed. Resolve this domain on the relevant input leaves and compare its image front with the image front of an old map on the \(v\)-side. Both unions are closed with relatively clopen pieces. Refine the first input leaves to meet at most one opposite image leaf per image, or miss the opposite union. Then do the same in the other direction. Mutual matched pairs can be made disjoint by choosing distinct output points and shrinking to disjoint output cylinders. Each restriction is a basic refinement on the **input**. No statement is needed about \(f\) carrying tree conditions to tree conditions. The seeds on the two histories are separately indexed, and the ordinary sibling and generator requirements still apply within their own histories. There are at most \(\kappa\) tasks across the four families. A single diamond guess coordinates only one pair of histories, so simultaneous fusion of more than \(\kappa\) leaves per pass is never required.

Suppose \(J\ne H\) in §1. Since \(H,J\in M\), the joint data consisting of both histories, the tag and the two earlier record indices can be coded as a subset of \(\rho\) in \(M\). The records are indexed by a stage, a rank indicator and an index \(<\kappa\). Take a correct guess above both records and the first disagreement. This yields (1) on the indicated histories. Choose a marked tree \(A\in G\) at that stage and a marked tree \(C\) there containing \(y\) on the \(J\)-side. Take \(p\in G\) below \(A\) forcing
\[
                  d(e(\dot x))=\dot x,\qquad e(\dot x)\in[C].
\]
For every old \(z\in[p]\) these two assertions hold with \(z\) in place of \(\dot x\). Indeed any failure is witnessed by a bounded discrepancy. The two record algorithms require only boundedly many initial bits of \(z\) for this calculation, and taking that basic restriction of \(p\) forces the failure. There is an old \(z\in[p]\) in \(B\) by perfectness of the old tree. This contradicts (1). The proof does not invoke upward absoluteness of disjoint closed sets.

This gives the local unique-history assertion of the earlier note. Alternatively that note's direct reading task can still be used. The present proof needs only the old record maps and one extra diamond tag, and rules out even a common generic extension by the two different histories under the fixed local hypotheses.

## 3. Consequences for the tower

The new tag is independent of the two existing tags. Standard tuple coding on \(\rho\) at closure points gives stationarily many correct guesses for each designated payload. The extra requirements use only old basic refinements, add no generators across different histories and increase neither the size of the table nor the size of any history certificate. The input to the preparation is still the table in \(K_{i+1}\) built using its fixed diamond. To obtain closure along an actual history in the subsequent extension one needs only bounded sequence agreement, as in the original proof. The new guessing argument is used later, after diamond preservation has been proved. The first-power chain condition for the virtual history in the stopping argument is unchanged.

As the table is in \(K^*\subseteq\mathrm{HOD}^{X_i}\), the unique apparent \(J=x_{i+1}\) is OD in \(X_i\). The recovery proposition gives \(X_{i+1}\subseteq\mathrm{HOD}^{X_i}\), and cone homogeneity gives the reverse inclusion. For the inaccessible presentation the test is a set statement about bounded histories, paths and marked trees, of rank below the cutoff. The proof of uniqueness in \(U_i\) therefore gives the same uniqueness in \(X_i\).

The class of grounds is uniformly definable by the ground parameters. In the proposed tower its inclusion order is a strict reverse well-order after identification of equal grounds. For a fixed \(i\), being the \(i\)-th ground is a first-order property: there is a sequence of parameters of length \(i+1\) listing successively that ground and every one of its strict supergrounds in order from the top, with the specified ground last. The needed parameters for this set-sized list can be collected in the class realization containing the uniformly interpreted extensions, using the ground theorem. This also gives a first-order definition of the resulting family in \(X_0\). By the exact intersection lemma, every set-length HOD iterate coincides with its indexed member of that family. The intersection over all ordinal stages is \(K^*\), and no set stage equals it. There is no requirement here of an internal truth predicate for the whole universe.

## 4. A criterion for an unmodified table to skip a step

Here one needs no unique-history task. Put
\[
       V=X_i,\qquad M=X_{i+1},\qquad E=X_{i+2},\qquad
       \kappa=\kappa_i,\quad\rho=\kappa^+,\quad\lambda=\rho^+ .
\]
Write \(A\in E\) for the local forcing from \(E\) to \(M\), \(H=x_{i+1}\), and \(Q(J)=\mathbb Q_i(J)\) for the lower local coder in \(M\). Identify \(A\)-generic filters with their paths. The [blurry HOD calculation](positive-scrutiny-2026-12-12.md) gives
\[
                 E\subseteq\mathrm{HOD}^V\subseteq M .
\]
Thus there are just two possibilities by the local minimality at \(i+1\). Each of \(M,E\) is definable in \(V\) as its first or second proper ground. Indeed the grounds of \(X_i\) are exactly the tail of the given sequence, by composition and the bounded quotients.

Let \(C\) be the following family in \(V\). Its members are \(A\)-generic paths \(J\) over \(E\) in \(M\) for which there is a \(Q(J)\)-generic path \(y\) over \(M\) in \(V\). Thus \(E[J]=M\) and \(M[y]=V\) by the two local minimality assertions. All the parameters in the definition are ordinal definable in \(V\), including the two local forcing tables. In particular \(C\) is OD in \(V\), contains \(H\) and has size at most \(\rho\) because each \(y\in{}^\kappa 2\) determines its history. Also \(C\in M\). Indeed \(C\) is an OD subset of the old set \(({}^\rho 2)^M\), so membership of each old element is decided by the homogeneous last step over \(M\), using that element as a ground parameter. Cardinal preservation gives \(|C|^M\le\rho\).

**Local isolation criterion.** We have \(\mathrm{HOD}^V=M\) if and only if for some \(a\in A\) on the actual path \(H\),
\[
                              C\cap[a]=\{H\}.                 \tag{2}
\]

Sufficiency holds since \(a\in E\subseteq\mathrm{HOD}^V\), and recovering \(H\) suffices. For necessity let a fixed formula with ordinal parameters define \(H\) uniquely in \(V\). Over \(E\) take the forcing \(A*Q(\dot H)\). Some condition in the actual generic forces that this formula defines the first generic path. Strengthen its \(A\)-part if necessary to force the local hypotheses for \(Q(\dot H)\), which hold in \(M\). By cone homogeneity of the second step, once the first generic is fixed the displayed assertion is decided by the top of the second step. Thus some \(a\) in the first generic forces that the top of the second step forces this definition. For any \(J\in C\cap[a]\), take its witnessing \(y\). Then \(E[J][y]=V\), so the very same definition in \(V\) gives \(J\), hence \(J=H\). This proves (2).

**Density cost of failure.** If \(\mathrm{HOD}^V=E\), the family \(C\) is dense on some \(A\)-cone through \(H\). Indeed
\[
                 S=\{a\in A:C\cap[a]\ne\varnothing\}
\]
is an OD subset of \(A\in E=\mathrm{HOD}^V\), so \(S\in E\). It contains the actual generic filter. By genericity some \(a\) in that filter has its whole cone in \(S\). Moreover every \(a\) on \(H\) satisfies \(|C\cap[a]|=\rho\). Otherwise this is an OD family of size at most \(\kappa\) containing a non-OD ordinal set, contrary to §10 of the structural scrutiny. One can also see the latter implication directly for this particular family: since all members are in \(M\), their restrictions to a distinguishing set of size \(\le\kappa\) are coded by elements of \(K^*\). The distinguishing set of least disagreements is OD. Each such restriction therefore singles out its path ordinal definably.

In particular **\(A\) must make its old order \(\rho\)-centered**. Inside \(M\), the cone found above is a union of at most \(\rho\) centered families, the filters from \(C\) restricted to that cone. Lift this statement to all of \(A\) by taking in \(E\) a maximal antichain of conditions with dense cones isomorphic to dense subcones of the specified cone. Such conditions are dense by local cone equivalence. The antichain has size \(\le\rho\) by the chain condition. Centeredness passes to the dense suborders and then upwards to the entire order by choosing a refinement for each condition. Finally this statement about the old order, with only ground parameters, is forced by the top of \(A\) by homogeneity. It follows that \(A^\tau\) is \(\lambda\)-cc in \(E\) for each \(\tau<\rho\) with full support, since \(\rho^{<\rho}=\rho\) and \(\lambda\) is preserved. For the old products choose compatibility witnesses by a fixed old choice function. Thus failure of even one such chain condition for the upper forcing would already prove exactness of the preceding HOD step.

This is stronger than just counting possible upper histories. It distinguishes uniform isolation of the actual path in the forcing topology from uniqueness among all conceivable codes.

## 5. Why uniqueness does not follow just from the basic local requirements

There is a simple test case with two different apparent histories. Let \(h\) flip the first bit on \({}^\kappa 2\), and use the analogous involution on nonempty histories in \({}^{<\rho}2\). One can construct a table satisfying the original requirements with
\[
                         Q(hH)=h[Q(H)]                         \tag{3}
\]
and the corresponding matching of marked families at every rank.

At the first fresh stage choose the left seeds below all rank-zero conditions, each inside a first-bit cylinder. On the right use their \(h\)-images, with the old starting conditions permuted by \(h\). Require the left seeds to be mutually disjoint and disjoint from the \(h\)-images of all left seeds. For different seeds these are the ordinary two-front refinements, using the maps identity and \(h\); for the same seed and its flipped image the first-bit restriction suffices. Also meet the old-path omission requirements on both images. Every subsequent seed may again be taken in a first-bit cylinder. On any such cylinder the flip preserves the order of all subsequent splitting choices, so conjugation by \(h\) carries the canonical generator between two seeds to the corresponding canonical generator between their images.

At any later stage construct one of the two histories paired under this involution and copy the fresh data to its mate. The inherited generators, preliminary ranks and intersections already match by induction. The diamond tests on the two histories can both be honored: pull any requested predense requirement or decision array on the mate back by \(h\). This adds at most one more requirement of the same kind. Two split records at one split can be obtained by first refining both sides for the first record, then refining these sides for the second record. Its test for opposite decisions holds below every subcondition in question, and the first decisions persist. The clopen and separation arguments are carried over by conjugation. This verifies (3) without needing the two diamond guesses to be symmetric.

Consequently, given a generic \(x\) along \(H\), the path \(h(x)\) is generic along the distinct \(h(H)\) and gives the same extension. This example refutes automatic **uniqueness of histories** for the basic local construction. It does not refute automatic **equality of HOD** in the full tower. In particular a two-element OD ambiguity can be resolved by a distinguishing ordinal, and a flipped upper path need not even be generic for the chosen upper order. The missing implication for automatic equality would have to rule out the much stronger situation of §4, or exhibit it in simultaneously chosen upper and lower tables.

## 6. The unmodified tower already has the same limit iterates

An exact successor calculation is unnecessary for a proper class of strictly decreasing HOD iterates. In the original tower let \(s(i)\in\{i+1,i+2\}\) be the index of \(\mathrm{HOD}^{X_i}\) by §4. This is a uniformly first-order definable function, using the indexed grounds and the fixed formula for HOD relativized to each. Set
\[
 h(0)=0,\qquad h(\alpha+1)=s(h(\alpha)),\qquad
 h(\delta)=\sup_{\alpha<\delta}h(\alpha)\quad(\delta\text{ a nonzero limit}).
\]
This set recursion determines a uniformly definable class function. The intersection calculation gives
\[
                    \mathrm{HOD}^{\alpha}=X_{h(\alpha)}
\]
for every ordinal. At every nonzero limit \(\delta\) we have \(h(\delta)=\delta\): partition the ordinals into intervals \([\omega\cdot\xi,\omega\cdot(\xi+1))\). Starting at the left endpoint, finitely many steps stay within that interval, while their indices are cofinal in it. Take suprema also at limit values of \(\xi\). Thus the original and sharpened constructions both yield all HOD iterates as grounds and the same indexed ground at each limit, with the mantle equal to their intersection. The sharpened version adds that no successor ground is passed over. These are statements about this tower and do not resolve a universal assertion that all models with forceable HOD behave this way.

## 7. Checks against published results and descriptive-set arguments

* [Zadrożny, *Iterating ordinal definability* (1983)](https://doi.org/10.1016/0168-0072(83)90008-8) gives class-length HOD iteration and arbitrarily long Boolean derivative sequences in its stated results. [Reitz–Williams, *Inner Mantles and Iterated HOD*, pp. 2–3, 11–12](https://juliakw.net/research/pubs/inner-mantles/inner-mantles.pdf) discuss that precedent and obtain prescribed set-length iterates by a different method. A proper class of distinct stages is therefore not by itself an obstruction. I found no implication there that all these stages must arise via the minimal set quotients of this proposal.
* [Zadrożny, *Ordinal definability in Jensen's model* (1984), theorem in the extract](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/ordinal-definability-in-jensens-model/8C06EF915B8AF82D8F9064D4528252EB) has an \(\omega\)-stage stabilization result for the specified Jensen class coding. Its hypothesis requires that coding forcing, and its argument uses the almost disjoint coding algebras. The local perfect trees here use no almost disjoint code, and the labels at the first cut impose an additional eventual-membership test linking the earlier coordinates to a new endpoint. In fact the basic chain gives \(\mathrm{HOD}^{\omega}=X_\omega\ne\mathrm{HOD}^{\omega+1}\) by §6. Thus it could not be an instance of that Jensen construction. The local coder is also distinct from Jensen's rigid minimal real forcing, whose uniqueness concerns the generic real itself. For that distinction see [Gitman–Matthews, §2.D, Theorem 2.10](https://victoriagitman.github.io/files/UnionModels.pdf#page=12). Here many generic paths yield the same extension even when their *history* is unique.
* [Hamkins–Yao, §13, Theorem 17 and Questions 18–20](https://arxiv.org/html/2611.19573v1#S13) discuss the obstacle of uniform presentations and why presentations by ground parameters address it. The construction supplies a stronger input for this particular model, a uniform list of grounds closed under the required intersections. At a limit, triviality of an intersection of the algebras is augmented by the old-list argument for Boolean names. Without that latter step a limit-stage claim would remain vulnerable. There is no general transfer of the resulting limit calculation to an arbitrary chain of grounds.
* [Smythe, *Equivalence of generics*, Lemma 2.11 and Theorems 2.12, 2.16](https://arxiv.org/pdf/1810.04704#page=7) treats equality of forcing extensions over a countable transitive model by a **fixed** set order. Generic ergodicity and nonsmoothness for a weakly homogeneous atomless forcing do not conflict with the uniqueness proof. In the space of generics for \(Q(H)\) with \(H\) fixed, the recovered history is constant. There is no selector for paths. On the other hand the composite \(A*Q(\dot H)\) has the first path as an extension invariant when the extra tag is used, so one should explicitly test whether that composite somehow remains weakly homogeneous.

The composite indeed cannot be cone homogeneous on a cone where the hypotheses of §2 hold. Fix the old tables and regard the unique-history assertion as a definition in the extension. On any such cone the first path varies. To see this, project to the first step and refine its positive tree along either side of a split. The lifted conditions force different answers to the sentence about the bit of the uniquely defined history, with ground parameters only. Thus the total forcing fails the required cone equivalence right there. In Boolean terms every automorphism of that total cone fixes the Boolean values of the bits of the first path. One can therefore have weak homogeneity at each separate step and failure of weak homogeneity of their composite. An isomorphism between first-step cones would have to carry the second-step forcing to an isomorphic forcing, at least after taking appropriate restrictions, to give a lift. The additional tag rules out common second-step extensions for distinct histories in the same intermediate model. The Borel argument distinguishing total extensions by the first path applies to a composite where the key weak-homogeneity premise already fails.

The descriptive-set claims above use only the indicated theorems for countable transitive models. Neither nonsmoothness nor the construction of a Borel field of generics gives an internal choice function on upper paths in an arbitrary model of ZFC. In particular, distinguishing total generic extensions using histories imposes no Borel selection on equivalence classes of first-step extensions. Distinct upper paths generating the same intermediate model lead to different possible final extensions. This also distinguishes the result from [Hamkins–Miller–Williams, *Forcing as a computational process*, Theorem 30](https://arxiv.org/pdf/2007.00418#page=23) on nonfunctoriality. Here the input already includes information from the final extension. There is no rule taking a presentation of an arbitrary ground and its forcing to a canonically chosen generic.

## Scope

I find no contradiction to either version from these results. The extra task forces a solution of the exact-successor problem within the proposed construction. I have not proved that the original unsupplemented local requirements already force exact HOD equality, and the symmetric example shows why the straightforward proof by uniqueness would not do that. The unique-history strengthening is independent of the basic negative answer. In particular the consequence about all limit iterates in §6 uses no new task.
