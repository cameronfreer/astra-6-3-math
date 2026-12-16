# Local Cohen capture and the preservation package do not imply Knaster

17 October 2026. This note gives a counterexample to an abstract route toward the mixed Cohen-factor problem. It does not give a counterexample inside a pure full-Hechler iteration.

Assume that a normal Suslin tree T exists. Its finite specialization forcing P(T) is nowhere Knaster, although its completion has countable Cohen cores capturing every countable family of Boolean values. It is Y-ccc, has ccc finite powers, has the omega_1-approximation property, adds no cofinal branch through an old omega_1-tree, preserves gaps of uncountable cofinality, and satisfies the open-hypergraph anticlique covering conclusion discussed below. Thus even the conjunction of these properties cannot prove Knaster.

The countable cores are an instance of an existing factorization. [Corey Bacal Switzer, *The Special Tree Number*, Definition 3.4, Lemma 3.5 and Corollary 3.8](https://arxiv.org/pdf/2203.04186) use finite promises to isolate a countable part of the specialization generic. For countable-level trees the resulting factor is countable. The direct Boolean verification below records the exact local-capture statement needed here. It is not a claim of a new specialization factorization.

## 1. The specialization algebra and its countable complete cores

Work in a model W with a normal tree T of height omega_1, with countable levels and no branch of length omega_1. A condition in P(T) is a finite function p from T to omega such that distinct comparable nodes in its domain receive different values. Stronger conditions extend the function. Write B=RO(P(T)), and let g be the total generic specializing function.

Fix an infinite countable ordinal delta. Put

\[
A_\delta=T_{<\delta},\qquad L_\delta=T_\delta.
\]

The countable poset R_delta consists of pairs (f,F), where f is a specializing condition with domain in A_delta and F is a finite subset of L_delta times omega. Its validity requirement is

\[
(t,n)\in F,\quad x\in\operatorname{dom}(f),\quad x<_Tt
\quad\Longrightarrow\quad f(x)\ne n.
\tag{1}
\]

The order extends both f and F. For t in L_delta and n in omega, let

\[
e(t,n)=\bigwedge_{x<_Tt}\|g(x)\ne n\|_B.
\]

Define

\[
j_\delta(f,F)=\|f\subseteq g\|_B\wedge
\bigwedge_{(t,n)\in F}e(t,n).
\tag{2}
\]

**Lemma 1.** The map (2) induces a complete embedding of RO(R_delta) into B.

First, every valid (f,F) has positive image. To realize a promise (t,n), assign n to a fresh descendant of t. This forces every strict predecessor of t to avoid n. There is no n-colored predecessor in f by (1). For a fixed t, the finitely many distinct promised colors can be assigned to different descendants. Nodes above distinct members of L_delta are incomparable. This realizes all promises simultaneously in a finite specializing condition.

The same argument proves preservation and reflection of incompatibility. Two core conditions are incompatible exactly when their union is not a valid pair. A failure consists either of inconsistent coloring requirements, equal colors at distinct comparable nodes, or a color assignment contradicting one of the promises. These failures also make the Boolean images disjoint. If the union is valid, its image is positive and lies below both images.

For completeness, take an arbitrary p in P(T). Retain its colors below delta and replace every colored node u of height at least delta by the promise

\[
(u\mathbin{\upharpoonright}\delta,p(u)).
\]

Here u restricted to delta is its ancestor on level delta, including u itself when u has height delta. Call the resulting core condition rho_delta(p). It is valid, and

\[
p\leq j_\delta(\rho_\delta(p)).
\tag{3}
\]

Every core strengthening (f',F') of rho_delta(p) is compatible with p. Indeed, p union f' is a valid specializing condition. A conflict between a new color below delta and an old color above delta would violate the corresponding promise already in rho_delta(p).

It remains to realize F' over p union f'. Process its promises finitely. If a current node at or above t already has color n, it witnesses e(t,n). Otherwise, no n-colored strict predecessor of t exists, by (1) and the captured colors of p. By the case assumption, no n-colored descendant of t exists either. Choose a fresh descendant of t above the heights of the finite current support and color it n. No existing node with color n is comparable with it. The new assignment remains compatible with every other promise: promises on the same level-delta node have different colors, and different level-delta nodes have disjoint cones. This produces a common extension of p and j_delta(f',F').

Thus rho_delta(p) is a reduction of p to the core. Every maximal antichain of R_delta has images predense in P(T). Together with incompatibility reflection, this gives the asserted complete embedding after taking separative quotients and completions.

The poset R_delta is countable. It is atomless when A_delta is infinite. Given (f,F), choose an uncolored node x in A_delta and two distinct colors absent from both the finite range of f and the finite set of colors mentioned in F. The corresponding two extensions coloring x are incompatible valid conditions. Consequently RO(R_delta) is a Cohen algebra. Denote its image in B by E_delta.

**Lemma 2.** Every countable subset of B is contained in some E_delta.

The specialization forcing is ccc. For each Boolean value in the given countable family, choose a countable maximal antichain of specializing conditions below it with that value as its join. The union of the finite node supports of all these conditions is countable. Choose an infinite countable delta above all their heights. Every representing condition p is j_delta(p,empty), hence belongs to E_delta. Completeness of E_delta puts all the specified joins there.

In particular B is locally sweet in the exact sense that every countable Boolean family is contained in a complete algebra having a sweet presentation. Here the presentation can be countable and Cohen. Mere restriction to finite colorings below delta would not prove this: the promise coordinate is what supplies reductions for conditions using higher nodes.

## 2. Failure of Knaster and the preservation properties

Now assume T is Suslin. Below any p in P(T), choose a color n outside its finite range. For every t outside dom(p), the condition

\[
p_t=p\cup\{(t,n)\}
\]

is valid. Two such conditions can be compatible only when their two new nodes are incomparable. An uncountable linked subfamily would therefore give an uncountable antichain in T. This is impossible. There are omega_1 many eligible nodes, so every cone of P(T) is non-Knaster. The same holds for every nonzero Boolean cone of B, since it contains a specializing condition.

[Chodounsky and Zapletal, *Why Y-c.c.*](https://people.clas.ufl.edu/zapletal/files/axiomy3.pdf) proves Y-ccc for P(T) in Corollary 3.3. Its Theorem 2.8 gives omega_1-approximation, and Corollary 2.9 excludes new cofinal branches through old omega_1-trees. Theorem 2.3 gives countable ground anticlique covers for open H contained in X^omega when X is second countable. The discussion after Corollary 2.6 states preservation of gaps of uncountable cofinality. Theorem 6.2 gives finite-support iteration closure, and Theorem 2.1 includes sigma-centered forcing among the Y-ccc forcings.

These cited results supply all the preservation assertions used here. For finite arity m, replace an open H contained in X^m by the cylinder of omega-sequences whose first m coordinates belong to H. It has the same nonempty anticliques, so the omega-arity theorem implies the finite-arity conclusions. This is stronger than the finite-arity property retained for the actual mixed Hechler quotient; no omega-arity theorem is being inferred for that quotient.

P(T) has ccc finite powers. One proof identifies a finite product with the specialization forcing for the disjoint union of finitely many copies of T. This forest is a tree in the predecessor-chain definition, has countable levels, and has no omega_1-branch. Corollary 3.3 therefore applies. Alternatively, successive specialization steps add no branch to the old T, so the old specialization poset remains ccc at each step. Its finite-function conditions and their order do not change in an outer model.

There is also a direct failure of productive ccc. The family

\[
\{(t,\{(t,0)\}):t\in T\}
\tag{4}
\]

is an uncountable antichain in T times P(T). If two nodes are incomparable, their first coordinates are incompatible. If they are comparable and distinct, their second coordinates conflict. Thus finite-power ccc and all the preservation properties above still allow a bad product with another ccc forcing.

## 3. Countable-core short times long products do not resolve the issue

The example also satisfies a basic analogue of the bounded-core product conclusion. Suppose E and F are complete subalgebras of B, E is contained in F, and F has a countable dense subset. In an E-extension the fixed quotient F/G_E has a countable dense subset, namely the surviving images of a countable dense set of F. It is therefore sigma-centered. The quotient B/G_E is ccc. Hence

\[
E\Vdash (F/G_E)\times(B/G_E)\text{ is ccc}.
\tag{5}
\]

The countable dense set remains dense in every later extension for the fixed quotient. Its elements, order, and density witnesses have not changed. Thus this fixed short factor remains sigma-centered there.

There is a corresponding two-vertex formulation. If E_0 and E_1 are countable-dense cores with the same specified complete Cohen edge C, their canonical core amalgam N=E_0 amalgam_C E_1 is countable-dense. Consequently N/E_i is countable-dense and sigma-centered. It preserves ccc of an old ccc quotient B_i/E_i. If a countable-dense F_0 extends E_0, then over N the fixed product

\[
(F_0/E_0)\times(B_1/E_1)
\]

is ccc. This uses no Knaster property of B_i/E_i. It shows why a short times long conclusion, without a uniform statement about two unbounded remainders, is compatible with the present non-Knaster example. It does not identify these factors with the terminal quotients in the pure-Hechler problem.

## 4. A sigma-centered total algebra with this Cohen quotient

There is a relative-consistency version with a specified single-Cohen factor of a sigma-centered total algebra. Start with V satisfying MA_{omega_1}, and let C be one Cohen forcing. Choose a C-name T for a normal Suslin tree in V[c]. The existence of such a tree after one Cohen real is recorded in [Goldstern, Kellner, Mejia and Shelah, *Controlling cardinal characteristics without adding reals*, Lemma 4.2(2)](https://shelah.logic.at/files/179729/1166.pdf). Lemma 4.2(6) also gives the consequence of MA_{omega_1} that a ccc forcing of size at most omega_1 is sigma-centered.

Set

\[
B_0=\operatorname{RO}(C*P(\dot T)).
\tag{6}
\]

This forcing is ccc and has a dense subset of size omega_1. Present T on a fixed ground carrier of size omega_1. Refine a two-step condition until its finite specialization function is decided. The resulting conditions are pairs of a finite Cohen condition and a ground finite function on that carrier. There are only omega_1 many such pairs. MA_{omega_1} therefore makes B_0 sigma-centered. The specified quotient B_0/C is exactly P(T), with the properties in Sections 1 and 2 and with failure of Knaster.

B_0 is itself locally Cohen. Given countably many Boolean values, represent them by countably many antichains of decided two-step conditions as above. Cohen ccc gives a ground countable bound delta on the heights, in T, of the countably many nodes used. Each retained Cohen condition then forces its finite specialization condition into R_delta. Totalize that condition by the empty function outside the retained Cohen condition if needed. The two-step forcing C*R_delta is complete in C*P(T), has a countable dense presentation, and captures the given Boolean values. Its countability follows by choosing a C-name enumerating R_delta and deciding the finite index of a condition. It is atomless because it extends the first Cohen factor completely. Thus its completion is again Cohen.

This is a specialization variant of the older Cohen/Suslin-tree obstruction, not a claim about the quotient in Brendle's example being specialization forcing. [Brendle, *Shattered iterations*, Counterexample 10](https://arxiv.org/pdf/2302.05069) instead uses the tree forcing T itself after Cohen. The present choice of P(T) supplies approximation and the open-hypergraph preservation properties that the branch-adding tree forcing lacks.

## 5. Adding a full Hechler step retains the counterexample to the abstract route

One can require the total construction and its quotient to add a dominating real. Put

\[
B_1=\operatorname{RO}(B_0*\mathbb H_{\mathrm{full}}).
\tag{7}
\]

Finite iterations of sigma-centered forcings are sigma-centered, so B_1 is sigma-centered in V. To check the two-step assertion directly, decide the centered-cover index of the second component. A finite family with the same two cover indices has a common first-component extension; that extension forces a common lower bound for the second components.

The audited local-sweet full-Hechler theorem in work/weaker_repair_invariant.md, Theorem 2, makes B_1 locally sweet. Its proof captures the countably many earlier Boolean coefficients of bound names in one sweet core, then uses the complete old/full-Hechler embedding. In this example the earlier core can be the countable forcing C*R_delta from Section 4.

Over C, the quotient in (7) is

\[
P(T)*\mathbb H_{\mathrm{full}}.
\tag{8}
\]

It is locally sweet by the same full-Hechler theorem. It is Y-ccc by the cited iteration closure, since P(T) is Y-ccc and full Hechler is sigma-centered in the specialization extension. Therefore (8) has the preservation properties listed in Section 2. It adds a dominating real over V[c], and its complete first-stage subalgebra P(T) makes it non-Knaster. The latter implication uses preservation of incompatibility by a complete embedding, not any assertion that arbitrary ccc forcing preserves failure of Knaster.

The quotient (8) also has ccc finite powers. For a finite m, its m-th power factors as P(T)^m followed by the product of the m fixed Hechler posets computed in the respective coordinate extensions. The first factor is ccc by Section 2. In its extension each fixed Hechler poset still has its stem-centered cover: finitely many old bounds with the same stem have their pointwise maximum in their original coordinate model. The finite product of these fixed factors is therefore sigma-centered. This proves ccc of the whole power.

Thus even a sigma-centered first iterand followed by full Hechler can have a specified Cohen quotient which is locally sweet, has the indicated preservation profile, and fails Knaster. This rules out proofs based only on those abstract features of an iteration of sigma-centered posets.

## 6. Scope for the research problem

The result eliminates a proposed implication, not the pure-Hechler mixed-factor conjecture. The actual algebra P_{omega_1}*full H has additional coordinate structure. No complete embedding of (6) or (7) into that algebra has been constructed here, and neither example is asserted to be a pure full-Hechler iteration.

Local sweetness, approximation, branch preservation, finite open-hypergraph preservation, gap preservation, and finite-power ccc do not collectively force Knaster. Even strengthening the preservation package to Y-ccc does not do so. The countable-core short times long conclusion (5) does not fix this implication either.

A proof for the dense fresh canonical-bound conditions must therefore use an additional feature of the Hechler coordinates or establish a new implication whose hypotheses exclude this specialization algebra. In particular, the needed control concerns joint compatibility across unboundedly many stages. The available preservation statements only control the relevant new objects or their countable names.

Independent review is recorded in work/audit_local_sweet_preservation_counterexample.md. The parent researcher also checked the core reductions, the Cohen-stage capture, and the full-Hechler extension.

