# Equivariant amalgamation and the remaining domination obstruction

17 October 2026. Research continuation. These arguments concern the class \(\mathcal L\) and canonical finite-support amalgamation towers described in the earlier analysis. They do not establish the original consistency target.

Two conclusions emerge. Existing automorphisms can be preserved while extending an isomorphism between absolute Cohen subalgebras. However, an arbitrary tower of the allowed countably generated amalgamations over \(\operatorname{RO}(P_{\omega_1})\) cannot add a bound for the original \(\omega_1\)-sequence of Hechler reals. Consequently that tower cannot replace the missing full-Hechler successor or satisfy the ambient category-additivity hypothesis in the historical approach.

The arguments below are new deductions from the earlier analysis’s fixed-base and tower theorems. The root researcher independently reviewed the retained-subtower argument and its use of exact fixed-base products. This is an internal mathematical review, not publication or formal verification.

## 1. What the historical sufficient condition requires

The retracted [Judah–Shelah paper, Sh:446](https://shelah.logic.at/files/94693/446.pdf), Definition 2.3 and Theorems 2.4–2.5, describes an intended sufficient construction with two requirements. Homogeneity must handle Cohen extensions over parameter algebras that capture arbitrary \(\omega_1\)-sequences of ordinals. The final extension must make the union of all Borel meager sets coded over each such parameter model meager. Its Section 2 proposes full Hechler steps for the latter task. These are stronger demands than extending isomorphisms between absolute Cohen subalgebras. The cited article is retracted; this paragraph identifies the proposed construction requirements, not a verified repair.

## 2. Extending a Cohen isomorphism while preserving a group action

Suppose \(B\in\mathcal L\), a set group \(\Gamma\) acts on \(B\) by complete automorphisms, and
\[
i_0,i_1:C\longrightarrow B
\]
are complete embeddings of a Cohen algebra. We want to extend \(i_1i_0^{-1}\) and preserve every automorphism already represented by \(\Gamma\).

**Equivariant extension theorem.** There are \(D\in\mathcal L\), a complete embedding \(j:B\to D\), and an action of
\[
\Lambda=\Gamma*\langle t\rangle
\]
on \(D\) such that
\[
\gamma(j(b))=j(\gamma(b)),\qquad
t(j(i_0(c)))=j(i_1(c)).
\]
Moreover \(B\Vdash D/G_B\) is Knaster.

**Construction.** Take a copy of \(B\) for each left coset \(g\Gamma\) in \(\Lambda\). Use maps \(j_g\) satisfying
\[
j_{g\gamma}(b)=j_g(\gamma(b)).
\]
For each \(g\in\Lambda\), attach an edge between vertices \(g\Gamma\) and \(gt\Gamma\), and identify
\[
j_g(i_1(c))=j_{gt}(i_0(c))\qquad(c\in C).
\]
The graph is the Bass–Serre tree of the free product written with one vertex group \(\Gamma\), one loop, and trivial edge group. Equivalently, reduced-word normal forms show that it is connected and has no nontrivial reduced cycle. Stabilizer twisting is already included in the rule for \(j_{g\gamma}\).

Form the canonical finite-support amalgam of this tree of Boolean algebras. Each vertex belongs to \(\mathcal L\), and each edge algebra is Cohen. The earlier analysis’s arbitrary-size tree theorem therefore gives \(D\in\mathcal L\), complete embeddings of the vertex copies, and a Knaster quotient over the root vertex.

Left multiplication defines the action
\[
\lambda(j_g(b))=j_{\lambda g}(b).
\]
It preserves both the vertex twisting and the edge identifications. On the root copy, an element \(\gamma\in\Gamma\) acts as the specified old automorphism. The edge indexed by the identity gives
\[
j_t(i_0(c))=j_1(i_1(c)),
\]
so \(t\) extends the required isomorphism. \(\square\)

The use of the free product is deliberate. It imposes no unjustified commutation relation between the new automorphism and old ones. At later stages, repeat the construction with the enlarged acting group. At limit stages take coherent unions of the actions on the direct-limit forcing and extend them to its completion. Expanding the tree operations into individual attachments retains the tower hypotheses.

This resolves persistence for absolute Cohen tasks. It does not establish the historical strong homogeneity requirement. A relative Cohen extension \(A\lessdot A*\mathbb C\) over an \(\omega_1\)-generated parameter algebra has a large absolute edge algebra \(A*\mathbb C\). The existing theorem supplies neither \(\mathcal L(B/A)\) nor the necessary arbitrary large-base amalgamation theorem.

**Broader quotient-controlled version.** The same group-action construction works for arbitrary isomorphic complete subalgebras \(Q_0,Q_1\lessdot B\), provided
\[
Q_i\Vdash B/G_{Q_i}\text{ is Knaster}\qquad(i=0,1).
\]
If \(B\) is ccc, each new tree vertex then has a Knaster quotient over the algebra already constructed. This follows by expressing its edge amalgam as the fixed quotient \(B/Q_i\) after a ccc forcing. Attach vertices parent before child, and take finite-support limits. The resulting \(D\) is ccc and \(B\Vdash D/B\) is Knaster. If \(B\) is Knaster, so is \(D\). No countable-generation hypothesis is needed for these chain-condition assertions. If also \(B\in\mathcal L\) and the common edge algebra is countably generated, the earlier analysis’s tower theorem gives \(D\in\mathcal L\). The latter conclusion is not established for arbitrary large \(Q_i\).

## 3. A countable-dependency retained-subtower lemma

Consider a tower
\[
B_{\alpha+1}=B_\alpha*_{C_\alpha}E_\alpha,
\]
with finite-support direct-limit completions. Assume all the tower hypotheses from the earlier analysis: \(B_0,E_\alpha\in\mathcal L\), each \(C_\alpha\) countably generated, and
\[
C_\alpha\Vdash E_\alpha/C_\alpha\text{ is Knaster}.
\]
Cohen edges are a special case.

First establish that the ambient tower is ccc. At each successor its new quotient is the fixed \(E_\alpha/C_\alpha\) from the edge extension. It remains Knaster after the ccc forcing \(B_\alpha/C_\alpha\). Finite-support iteration therefore gives ccc at every stage and Knaster tails. This precedes, and does not depend on, the restricted-tower construction.

For a final real name \(\dot g\), choose countable deciding antichains of finite normal forms. Retain the vertices appearing in those forms. For each retained attachment, choose countable-antichain normal forms for generators of its old-side edge algebra and retain the vertices in those forms. Repeat this closure countably often. The retained set \(J\) is countable. Let \(X\subseteq B_0\) be the countable set of initial-vertex components appearing anywhere in these representations.

Choose any complete \(A\lessdot B_0\) containing \(X\). Construct \(D\) by starting with \(A\) and making precisely the retained attachments, retaining the whole algebras \(E_\alpha\). Dependency closure puts each retained edge algebra inside the old stage of \(D\). Separately, construct \(R\) by the same retained attachments but start with all of \(B_0\).

Then
\[
D\lessdot R\lessdot B_\lambda,\qquad
R\simeq B_0*_{A}D,
\]
with the displayed embeddings respecting \(B_0,A,D\), and \(\dot g\) is a \(D\)-name.

**Detailed induction for completeness.** Maintain restricted stages \(D_\alpha,R_\alpha\), their complete embeddings into \(B_\alpha\), and the correct squares for each transition. Start with \(D_0=A\) and \(R_0=B_0\). Dependency closure ensures that each chosen generator of a retained \(C_\alpha\) has its antichain representation inside \(D_\alpha\). Since \(D_\alpha\lessdot B_\alpha\), all the represented Boolean elements, and then the entire complete algebra they generate, belong to \(D_\alpha\).

At a retained successor define \(D_{\alpha+1}=D_\alpha*_{C_\alpha}E_\alpha\) and \(R_{\alpha+1}=R_\alpha*_{C_\alpha}E_\alpha\). Use the canonical unchanged-base embedding
\[
R_\alpha*_{C_\alpha}E_\alpha
\longrightarrow B_\alpha*_{C_\alpha}E_\alpha.
\]
The old-side inclusion is complete, and the fixed quotient \(E_\alpha/C_\alpha\) remains Knaster after the relevant ccc extension. The fixed-base amalgam theorem supplies both completeness and the correct transition square. Apply the same statement to \(D_\alpha\subseteq R_\alpha\).

At a skipped successor set \(D_{\alpha+1}=D_\alpha\) and \(R_{\alpha+1}=R_\alpha\). The squares are correct because the restricted algebras stay fixed and the ambient inclusion is complete. At limits take the corresponding direct-limit completions and apply the correct-system direct-limit theorem. Only countably many retained transitions change \(D\) or \(R\), but arbitrary intervening ambient intervals are allowed. This proves \(D\lessdot R\lessdot B_\lambda\). Thus this is a separately constructed complete subtower, not an inference of regularity from an arbitrary correct square.

The deciding antichains for \(\dot g\) lie in \(D\), and completeness makes them maximal there as well. They therefore define the same real name over \(D\).

**Reason for the factorization.** Every edge of the retained tower lies on the \(D\) side. Starting from the identity \(B_0=B_0*_{A}A\), unchanged-base associativity at successors yields
\[
R_\alpha=B_0*_{A}D_\alpha.
\]
Finite normal forms give the same identity at direct limits. In the \(A\)-extension this says
\[
R/A\simeq (B_0/A)\times(D/A).
\]
The latter product is ccc: \(D/A\) is the retained finite-support iteration of the prescribed Knaster quotients, and stays Knaster after the ccc extension by \(B_0/A\).

Retaining whole vertices is important. Replacing them by arbitrarily chosen sweet cores and using only correctness would reopen the nonregularity issue already identified in the earlier analysis.

## 4. Product independence preserves an unbounded real

The following elementary fact isolates the needed forcing argument.

**Lemma.** Let \(P,Q\in W\), and let \(\dot x\) be a \(Q\)-name forced unbounded over \(W\). In the product extension by \(P\times Q\), \(x\) is unbounded over \(W[G_P]\).

**Proof.** Suppose \((p,q)\) forces \(x\leq^*\dot y\), for a \(P\)-name \(\dot y\). Strengthen it to decide a cutoff \(N\). In \(W\), define
\[
f(n)=\min\{m:\exists p'\leq p\ (p'\Vdash\dot y(n)=m)\}.
\]
For every \(n\geq N\), \(q\) forces \(x(n)\leq f(n)\). Otherwise a \(Q\)-extension forcing \(x(n)>f(n)\) could be combined with a \(P\)-extension deciding \(\dot y(n)=f(n)\), a contradiction. Hence \(q\) forces \(x\leq^*f\), contrary to its unboundedness over \(W\). \(\square\)

## 5. Cohen-amalgamation towers preserve the initial Hechler family

**Preservation theorem.** Let
\[
B_0=\operatorname{RO}(P_{\omega_1}),
\]
with \(h_\xi\) its canonical Hechler real at coordinate \(\xi\). Every tower satisfying Section 3 forces
\[
\{h_\xi:\xi<\omega_1\}\text{ is unbounded in }\omega^\omega.
\]
No CH hypothesis is needed.

**Proof.** Fix a final real name \(\dot g\). Apply the retained-subtower construction. Its countable set \(X\subseteq B_0\) is contained in
\[
A=\operatorname{RO}(P_\delta)
\]
for some \(\delta<\omega_1\), by ccc support capture in the finite-support iteration. We therefore have a complete intermediate algebra
\[
R\simeq B_0*_{A}D
\]
with \(\dot g\) a \(D\)-name.

Over \(W=V[G_A]\), the quotient \(B_0/A\) adds \(h_\delta\), which is full Hechler over \(W\) at its first coordinate and is consequently unbounded over \(W\). The preceding product lemma, applied to
\[
(B_0/A)\times(D/A),
\]
shows
\[
R\Vdash h_\delta\not\leq^*\dot g.
\]
Since \(R\) embeds completely into the final algebra, and eventual domination between two fixed reals is absolute in further forcing extensions, the final algebra forces the same inequality. This works for every \(\dot g\). \(\square\)

Consequences:

1. The final forcing has \(\mathfrak b=\omega_1\).
2. It cannot contain a complete copy of \(B_0*\mathbb H_{\mathrm{full}}\) extending the specified copy of \(B_0\). Such a copy would add a common bound for all \(h_\xi\).
3. Arbitrarily long equivariant Cohen-amalgamation closure cannot replace the missing domination step after \(P_{\omega_1}\).
4. The result also covers the earlier analysis’s enlarged class of countably generated edges with Knaster vertex quotients.

The standard ZFC identity
\[
\operatorname{add}(\mathcal M)=\min\{\mathfrak b,\operatorname{cov}(\mathcal M)\}
\]
therefore gives \(\operatorname{add}(\mathcal M)=\omega_1\). A primary research source restating this identity is [Schilhan, Generalised pseudointersections](https://onlinelibrary.wiley.com/doi/full/10.1002/malq.201800084). Thus the final ambient ZFC model cannot have every \(\omega_1\)-indexed union of meager sets meager. In particular it cannot meet the historical sufficient covering requirement for every \(\omega_1\)-sequence parameter: one such parameter can code the entire witnessing sequence of Borel meager sets.

## 6. What is still needed

The equivariant tree construction removes a bookkeeping gap for absolute Cohen maps. It does not remove either of the following mathematical requirements.

* Relative Cohen homogeneity over large parameter algebras needs a theorem beyond the present absolute-Cohen tower theorem.
* Covering meager sets over an \(\omega_1\)-sized prefix needs an extension operation that can destroy the initial unbounded family. Every tower in Section 3 preserves it.

A preplanned large vertex only helps if it can be attached through an operation outside the proved tower class, or if its relation to the intended initial prefix is substantially different. Adding even an enormous independent vertex through a countably generated edge does not evade Section 5: every proposed new bound uses only countably many old-side coefficients.

This is an obstruction to this construction scheme. It is not a proof that the consistency target fails, or that no different symmetric-model argument can work.
