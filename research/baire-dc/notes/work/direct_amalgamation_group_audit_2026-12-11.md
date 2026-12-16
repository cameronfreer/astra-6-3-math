# Independent audit of the free tree and the automorphism groups

11 December 2026. I checked §§1–4 of [Interchangeable coordinates and automorphisms in the Judah–Shelah problem](../outputs/twin_coordinates_and_causal_automorphisms_2026-12-11.md), including their use for the finite prescriptions in §5. I found no counterexample to these lemmas. The main clarification concerns offshoots whose incoming label changes. One should compare the rooted components **after deleting the incoming edge**. The argument below explains why the needed isomorphisms exist. This audit does not independently establish the entire chain condition or the consistency conclusion.

## 1. Finite tests and complete inclusions

For an embedding \(e:A\to B\) of complete algebras write \(\rho_e(b)\) for the least \(a\in A\) with \(b\le e(a)\). The equivalence
\[
 b\wedge e(a)>0\quad\Longleftrightarrow\quad \rho_e(b)\wedge a>0
\]
follows by taking complements in the defining inequality. In a free amalgam over \(A\), testing a pair \(b,c\) amounts to testing whether the two projected values have positive meet. Indeed exactly on that common event both ground conditions survive in the quotient product. Conversely a condition in the two-step presentation can be refined to decide the two quotient entries and absorb its \(A\)-part into either entry. This gives density of such pairs without a chain condition.

Pad a finite tuple with ones on its finite connected hull. For each edge from a parent \(v\) to a child \(w\), let \(e_v,e_w\) be its endpoint maps. If \(d_w\) is the value after reducing the descendants to \(w\), the contribution to \(v\) is
\[
 e_v\bigl(\rho_{e_w}(d_w)\bigr).
\]
Conjoin the contributions with the entry at \(v\). Rerooting across one edge compares positivity of the same meet \(\rho_{e_v}(d_v)\wedge\rho_{e_w}(d_w)\) in the edge algebra. Thus the choice of root has no effect on positivity. Adding paths of ones has no effect either. For the pointwise order on finite tuples padded by ones, a common extension exists exactly when the coordinatewise meet passes the test. Necessity follows from monotonicity and sufficiency from taking that meet.

For a nonempty connected subtree \(S\), reduce the parts of a tuple \(p\) outside \(S\) to their attaching vertices. If its hull misses \(S\), first add the unique shortest path to \(S\). This gives a finite tuple \(r_S(p)\) on \(S\). For every finite tuple \(q\) on \(S\),
\[
 p\text{ is compatible with }q
 \quad\Longleftrightarrow\quad
 r_S(p)\text{ is compatible with }q.
\]
Compute the outside contributions first in the combined test. In particular every maximal antichain on \(S\) remains predense, and the displayed equivalence against a dense set of tests identifies \(r_S(p)\) with the upper projection in the completions. The same argument identifies the images of an edge element at its two endpoints, by testing the meet of one image with the complement of the other in both directions. No local finiteness of \(S\) is needed.

## 2. Presentations, offshoots and lifts

A compatible tree presentation preserves the preceding recursion. If \(a\) is the induced isomorphism of edge algebras and \(g_w e_w=e'_{g(w)}a\), the defining least-upper-bound property gives
\[
 \rho_{e'_{g(w)}}(g_w b)=a(\rho_{e_w}(b)).
\]
Hence the entire local reduction is carried by the action at the parent. Apply this also to the inverse presentation. The map on finite tuples induces an automorphism of the completion, even if different vertex names describe overlapping complete subalgebras.

The homogeneous tree exists by outward recursion. Each vertex has \(\kappa\) neighbors of every oriented type. Removing a single incoming edge leaves \(\kappa\) children of each type, including the reverse type of the removed edge. Thus **any two forward rooted components are isomorphic with all their internal oriented types preserved**, even when the two removed edges have different labels. Choose bijections of children of each type and continue at the next finite depth. A finite partial identification of rooted connected parts respecting internal types extends by this same argument. Rerooting the entire tree gives a type-preserving translation to any specified vertex. This works for types equal to their own reverse.

At a distinguished vertex carrying \(h\in\Gamma_i\), replacing the near multiplier \(k\) by \(hk\) permutes the set of types, with inverse given by \(h^{-1}\). On each outgoing offshoot use a rooted isomorphism as above and identity local actions. On the deleted edge itself the near map changes from \(k j_0\) to \(h k j_0\), while the far map stays \(l j_1\). The common abstract edge action is the identity. The root contribution of an offshoot of reduced value \(d\) changes from \(k j_0\rho_{l j_1}(d)\) to its image under \(h\). This proves both the ordinary root lift and the projection formula used for moving demands.

For UM one may code total side tree names by functions \(2^{<\omega}\to B_i\) giving the Boolean membership values. Full UM is defined in the predecessor extension, so name transport by an automorphism preserves legality and order. The slot permutation can be any ground permutation and commutes with name transport. Finite decided supports, decided heights and totalized names give a set of dense raw representatives.

For fixed countable \(E\) the classes \(\Gamma_\alpha(E)\) are subgroups by composing and inverting presentations. At a limit take the larger of the two preservation thresholds. They are monotone in \(E\), so taking the union over countable \(E\) still gives a group. A lift from \(\eta\) keeps its original exception set by using the root lift, the UM lift and a coherent union at limits. The union on the dense bounded algebra has a coherent inverse, hence extends to the completion. At the limit its threshold may be taken to be \(\eta\). This argument does not require the original motion at \(\eta\) to preserve every earlier prefix.

## 3. Normalization at all intervening ranks

Fix countable \(M\) as in the proof and put \(D=M\cap\mathrm{Ord}\). Each \(L_\alpha(M)\) is a subgroup of \(\Gamma_\alpha(D)\). By induction every member preserves every canonical prefix with restriction in the corresponding \(L\). At a tree successor this follows from the required root action.

Prove normalization for \(\lambda\in M\) by induction on \(\lambda\). Given \(g\in\Gamma_\lambda\cap M\), choose all witnesses in \(M\), in particular one countable \(E\in M\) witnessing membership. Then \(E\subseteq D\). At a tree successor \(i+1\in M\) the vertex permutation \(\sigma\) of \(g\) preserves the set of \(M\)-vertices in both directions. For \(h\in L_{i+1}\), \(\sigma(v)\) is fixed by \(h\) for \(v\in M\). The local action of \(g^{-1}hg\) there, expressed back at \(v\), is
\[
 g_v^{-1} h_{\sigma(v)} g_v\in L_i,
\]
since \(g_v\in\Gamma_i\cap M\). The root is among these vertices, even when \(g\) moves it. On the other vertices the common bound \(D\) suffices. At a UM successor the slot permutation of \(g\) preserves \(M\cap\kappa\) setwise, and the same predecessor induction applies.

At a limit \(\lambda\in M\) take the threshold \(\eta_0\in M\) **for the chosen \(E\)**. The conjugate \(c=g^{-1}hg\) restricts to \(L_{\eta_0}\) by induction, so it already behaves correctly on every smaller prefix. For all \(\eta\in[\eta_0,\lambda)\), \(c\) preserves \(B_\eta\) and its restriction is in \(\Gamma_\eta(D)\). Induct through **all** these ordinals to improve membership to \(L_\eta\).

* At a successor in \(M\), the restriction of \(g\) is in \(M\), so the earlier normalization assertion applies.
* At \(i+1\notin M\) we have \(i\notin D\). In a tree presentation of \(g\restriction B_{i+1}\) witnessing the bound \(E\), the root is fixed. The conjugate still fixes the root and its root action is \(c\restriction B_i\in L_i\). There is no additional vertex requirement. At a UM step the same predecessor restriction suffices and there is no slot requirement.
* At an intervening limit every smaller restriction has already been checked, which is precisely the limit clause of \(L\).

This proves the conclusion at \(\lambda\) and also for the inverse conjugation. In particular it never assumes normalization by an arbitrary action at a rank outside \(M\).

## 4. Fixation and extension

At a ccc stage in \(M\), each \(b\in B_\alpha\cap M\) is the join of a countable antichain of raw values below it. Choose the antichain with presentations in \(M\) by elementarity. All entries and their presentations then lie in \(M\) by countability. A limit representative has a cutoff in \(M\). A tree representative has its finite vertices and entries in \(M\). A UM representative has its literal slots in \(M\), and each of its predecessor membership values for the tree names is in \(M\), since every finite binary string is there. Thus induction fixes the representatives and completeness fixes their join. At a tree step this proof for a single raw representative only uses predecessor fixation. The same bit argument gives forced equality for total real names.

For extension at a tree rank \(i\in M\), every vertex path between vertices of \(M\) lies in \(M\) by uniqueness and finiteness. Each internal edge has its full labels in \(M\). Given the near action \(h\in L_i\), put \(q=k^{-1}hk\in L_i\) and \(u=q\restriction B_\beta\in L_\beta\). For a basic Cohen cylinder \([s]\), \(j_0(1\times[s])\in M\) is fixed by \(q\). Consequently for **every** \(b\in B_\beta\)
\[
 qj_0(b\times[s])=j_0(u(b)\times[s]).
\]
These rectangles are dense, so the identity determines the map on the entire completed edge as \(u\otimes\mathrm{id}\). Extend \(u\) to \(\tilde u\in L_i\) by the earlier extension assertion. The far action \(l\tilde u l^{-1}\) belongs to \(L_i\) by normalization and gives exactly the same abstract edge map. Only the cylinder values need fixation. Arbitrary \(b\) need not be in \(M\).

Starting from any compatible finite connected prescription containing the root, continue outward along the \(M\)-subtree. Each new vertex has just one neighbor closer to that prescribed part. At each fixed vertex remove its \(M\)-neighbors from the pool of departing edges. Countably many removals leave \(\kappa=\omega_1^W\) edges of every type. A finite injection of offshoots obeying the type transformation of §2 extends to a bijection by matching the remaining edges type by type. The rooted isomorphisms of §2 finish the construction, with identity local actions off the fixed subtree. At a rank outside \(M\) use only the fixed root. At UM ranks use the identity slot permutation for an ordinary lift. Coherent unions give the arbitrary cutoff extension, now preserving **all** prefixes since the starting motion belongs to \(L\).

The ground qualification matters. Each finite tuple of ground actions and ground finite prescriptions is itself ground data even if selected in an extension. The remaining assignments can be made in \(W\) by choice. A prescribed countable list selected in the extension need not have this property. The finite exhaustions in §5 respect this distinction.

## 5. The approximating maps and restrictions through charts

Use a countable language with the system and its presentations coded by sets and a sufficiently large regular \(\chi\). In a finite conjunction from the diagram of \(M\), substitute a single variable for each distinct parameter from \(M\setminus N\) and retain the remaining parameters in \(N\). If no realization avoided \(M\) in all variable positions then \(M\in H_\chi\) would be a countable hitting set. Existence of such a hitting set is first order for this fixed formula, so there would be one in \(N\) and hence contained in \(N\). The original tuple contradicts that. With no variable positions the conjunction holds unchanged. This proves the required finite approximation, including eventual preservation of all the particular functions and ground Boolean computations recorded in the diagram. Actual generic truth is handled by (1), separately from this argument.

Write \(e_\beta^\alpha\) for the canonical inclusion. For \(k\in\Gamma_\alpha\cap N\) and \(\beta\in N\) let \(f=k e_\beta^\alpha\). By normalization there is a unique ground \(r_n\in L_\beta\) with \(h_n f=f r_n\). If \(b\in M\cap B_\beta\) belongs to \(f^{-1}G_\alpha\), then \(f(b)\in M\cap G_\alpha\) and eventually \(\tau_n(f(b))=f(\tau_n b)\). Equation (1) therefore transfers to \(r_n\). Equation (2) places the sequence in \(W[f^{-1}G_\alpha]\). For a further chart \(l\in\Gamma_\beta\cap N\), choose a lift \(\bar l\in\Gamma_\alpha\cap N\) by elementarity. For \(\gamma\le\beta\) in \(N\),
\[
 f l e_\gamma^\beta=k\bar l e_\gamma^\alpha .
\]
Thus both the twice restricted sequence and its pulled-back generic are exactly those of the composite chart in the original location clause. This checks repeated restriction, including changes of chart at the same cutoff.

Finally, membership of a sequence of ground group elements in a specified intermediate extension is tested using a ground set of names. For instance use Boolean arrays indexed by \(\omega\) and the group, with each row a disjoint partition of unity coding one value. Every such sequence in the intermediate extension has such a name by totalizing on the complement of a condition forcing the correct type. This also explains why finite changes by ground values preserve membership in that extension.
