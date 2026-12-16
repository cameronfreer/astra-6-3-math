# Direct amalgamation with full Universal Meager forcing

Audit of §§4–6 of [Interchangeable coordinates and automorphisms](../outputs/twin_coordinates_and_causal_automorphisms_2026-12-11.md), 11 December 2026.

**Finding.** I found no counterexample to the chain condition argument. The extension induction works for the stated groups and the tree with all the indicated types repeated \(\omega_1^W\) times. Two details merit explicit proofs. Twisting the near endpoint changes the type of the incoming edge, so the isomorphism of forward trees must be made *after deleting* that edge. The sequence of actions at a vertex must be chosen in its vertex extension, while a single global ground action is prescribed on only finitely many of those vertices at a time. The argument below checks both details. This audit concerns the ccc construction and does not assess the applications in §§7–8.

## 1. Ground choices and the group at a tree step

Use the notation \(B_i,\Gamma_i,L_i=L_i(M)\) of the draft. Write \(r\) for the root and \(e_v:B_i\to B_{i+1}\) for a vertex inclusion at a tree step. A tuple with finite connected support represents the meet of its vertex entries. Indeed one may extend support by entries equal to one, and compatible tuples have a common refinement by taking vertexwise meets on the connected hull. In the completion the intersection of finitely many vertex requirements is therefore represented by the tuple whenever the leaf test is positive. In particular a true tuple has true projections, and finitely many true entries imply the truth of the tuple. None of this uses ccc at \(i+1\).

For the ground extension assertion in §3 I checked the following dependencies.

* A presentation of an action in \(\Gamma_\eta\cap M\) may be taken in \(M\), including a countable exception set \(E\in M\). Hence \(E\subseteq M\). At a tree successor in \(M\), the vertex permutation maps the \(M\)-vertices onto themselves, with local actions there in \(M\). This gives normalization on those vertices by induction. Off them the exception bound suffices. At a limit in \(M\), choose the preservation threshold in \(M\) and first normalize at that threshold. For larger cutoffs use the restrictions of the presentation. At a successor rank outside \(M\), the rank lies outside \(E\), so a tree root stays fixed. At a successor in \(M\) the restricting action is in \(M\). This verifies normalization along the whole interval. UM steps use conjugation of permutations preserving the set of indices in \(M\).
* At a ccc stage in \(M\), a countable antichain of raw representatives for a Boolean value in \(M\) can be chosen in \(M\), with all its members in \(M\). At UM steps the Boolean values for each bit of each totalized tree name in \(M\) belong to \(M\). These facts prove fixation by induction. At a first possible nonccc tree step one still has fixation for raw tuples from \(M\), since the predecessor entries are already fixed.
* On a fixed edge of the \(M\)-subtree from \(v\) to \(w\), write its endpoint maps as \(k j_0,l j_1\) and put \(H=B_\beta\otimes\mathbb C\). Given \(a_v\in L_i\), put \(u=(k^{-1}a_vk)|B_\beta\). Normalization gives \(u\in L_\beta\). For every basic Cohen cylinder \([s]\), \(j_0(1\otimes[s])\) belongs to \(M\), so \(k^{-1}a_vk\) fixes it. On \(B_\beta\) the action is \(u\). By density of rectangles and completeness,
  \[
        a_v k j_0=k j_0(u\otimes\mathrm{id}_{\mathbb C}).
  \]
  If \(\tilde u\in L_i\) extends \(u\), setting \(a_w=l\tilde u l^{-1}\) gives the same induced edge action. Starting with compatible actions on a finite connected subtree containing \(r\), this prescription fills the rest of the \(M\)-subtree outward by distance. A vertex has only one parent, so there is only one previously assigned incident edge to check. This construction takes place in \(W\) for ground initial data.

For an edge leaving the fixed subtree, transform
\[
       (\beta,k,l,j_0,j_1)\longmapsto(\beta,a_vk,l,j_0,j_1).
\]
The rule is a bijection on oriented types. After removal of the incoming edge, each vertex in either rooted forward component has \(\kappa\) children of every oriented type. Removal has cost at most one child of any type. Recursively match children by type on every finite level. This gives a ground isomorphism preserving all the *internal* labels of the two components, although the deleted incoming types can differ. On the boundary the identity at the far endpoint still works because \(l j_1\) is unchanged. At each fixed vertex, excluding the countably many \(M\)-neighbors and honoring finitely many prescribed matches leaves \(\kappa\) available neighbors of each type on both sides. There is a bijective completion, with identity local actions on all the moving components. For \(i\notin M\) use just \(r\) as the fixed subtree and omit the \(M\)-neighbor requirement. This proves the ground extension needed for the successor and for motion at the image ranks of a limit.

## 2. Finite diagrams and intermediate models

For a finite conjunction with fixed parameters from \(N\) and remaining positions indexed by distinct elements of \(M\setminus N\), the set of tuples satisfying it has no countable hitting set. If such a set existed in the ground, it would belong to \(H_\chi\), and one could choose one in \(N\) by elementarity. It would then be contained in \(N\), contrary to the original tuple. Taking \(M\) itself as the proposed hitting set proves the needed avoidance. Enumerate the true formulas in a countable language, including the construction data as parameters or predicates. This yields the maps \(\tau_n\). In particular any *fixed* finite tuple of ground objects from \(M\) selected later using a generic still has the eventual diagram property. Finite subsets of \(M\) belong to \(M\).

Write \(k^*G=\{b:k(b)\in G\}\), with domain restricted as indicated. For a good sequence \(a_n\) at \(i\), \(k\in\Gamma_i\cap N\) and \(\beta\in N\cap(i+1)\), put
\[
       u_n=(k^{-1}a_nk)|B_\beta,\qquad F=(k|B_\beta)^*G_i .
\]
Then \(u\) is good at \(\beta\) for \(F\). Its location is exactly (2). For (1), use \(k(b)\in M\) and the eventual equality \(\tau_n(k(b))=k(\tau_n b)\). For the further location tests let \(q\in\Gamma_\beta\cap N\), take a lift \(Q\in\Gamma_i\cap N\) preserving \(B_\beta\), and use
\[
  (q^{-1}u_nq)|B_\gamma=((kQ)^{-1}a_n(kQ))|B_\gamma,\qquad
  (q|B_\gamma)^*F=((kQ)|B_\gamma)^*G_i.
\]
The lift exists in \(N\) by elementarity and the ordinary lift of §2. The same calculation with \(\beta=i\) proves invariance under changing the whole chart.

Here is a set-sized test for membership in the designated model. For each \(\eta\) collect in \(W\) all codes consisting, for each \(n<\omega\), of a maximal antichain of \(B_\eta\) with labels in the ground \(L_\eta\). Evaluate such a code at the given \(B_\eta\)-generic by taking the selected labels. The resulting set is exactly the sequences of ground \(L_\eta\)-members in that extension. For the reverse inclusion take a name, totalize away from a condition forcing its type by assigning the constant identity sequence, and use deciding antichains. This test is absolute between any two further extensions containing that same generic and the ground codes. Conditions (1) and (2) are now absolute tests on the specified sets, generics and sequences. The full extension can select qualifying sequences by a ground wellordering of the codes, including recursively along a countable tree. There is no need for a predicate for the entire ground, or for ccc of the top forcing.

## 3. UM successor

Let \(a_n\in L_i\) be the prescribed predecessor extension, with the sequence in \(W[G_i]\). At an index in \(N\), the transformed side trees \(T_n\) converge to the target \(T\) through each finite level by testing the Boolean values of all the relevant bits in the predecessor. The heights agree eventually. The sequence of evaluated sides belongs to \(W[G_i]\), since its names and the diagram maps are ground and \(a\) belongs to that extension. Finitely many undefined initial terms may be replaced there by a fixed legal tree.

In \(W[G_i]\), given \((m,K)\le(l,T)\), choose \(d\) so that \(T_n\) agrees with \(T\) through \(m\) for all \(n\ge d\). Put \(K'=K\cup\bigcup_{n\ge d}T_n\). It is pruned and preserves the required truncation. A branch in \([K']\setminus[K]\) has an initial segment outside \(K\) and hence outside \(T\), so only finitely many \(T_n\) remain possible for all its longer prefixes. It therefore lies in one of those finitely many closed sides. Consequently
\[
             [K']=[K]\cup\bigcup_{n\ge d}[T_n].
\]
This is closed and meager, hence nowhere dense. The strengthening \((m,K')\) forces the required entire tail into the coordinate filter. The density argument applies because the sequence used to form the strengthening is in the UM ground.

For the other indices, group any fixed finite collection of true demands by common target index. At each such index, existence of a common strengthening has a Boolean value in \(M\cap B_i\) that belongs to \(G_i\). Its transformed value is eventually true by the finite diagram and (1), so a common transformed strengthening is available in \(W[G_i]\). Distinct moving indices remain distinct eventually and lie outside \(M\). For every fixed legal predecessor condition and every finite excluded set, requiring that condition at some new index outside \(M\) and the excluded set is dense in the finite-support product. The product generic meets these dense sets for every predecessor choice. Thus even a finite list selected in the total extension can be realized at distinct fresh indices. The finite partial injection of indices is ground and extends there to a permutation fixing \(M\) pointwise. Its predecessor action is still \(a_n\). The longest feasible initial segment tends to infinity, and all proper chart restrictions are already those of \(a_n\) in the predecessor chart.

## 4. Tree successor

Let \(G_v=e_v^*G\). Each \(G_v\) is ground-generic by completeness. First extend the prescription to a good sequence at \(r\). For an oriented edge of the \(N\)-subtree, assume \(a_v\) already chosen and set
\[
   F=(k|B_\beta)^*G_v=(l|B_\beta)^*G_w,\qquad
   u_n=(k^{-1}a_{v,n}k)|B_\beta .
\]
The equality follows from the identified edge and the prefix requirement on \(j_0,j_1\). Section 2 of this audit puts the whole good sequence \(u\) in \(W[F]\). Apply the predecessor extension assertion to \(l^*G_w\) and \(u\), obtaining \(d\) in \(W[l^*G_w]=W[G_w]\). Set \(a_{w,n}=l d_n l^{-1}\). This is good for \(G_w\) and induces \(u_n\otimes\mathrm{id}\) on the edge for every \(n\), as verified in §1. All quantities used as charts and cutoffs here belong to \(N\). Choosing by levels gives simultaneous coherence. Only the individual vertex sequences have to belong to their respective vertex models.

Fix finitely many true raw tuples in \(M\). Close their supports under paths to the root, use unit entries at extra vertices, and meet repeated entries. Every vertex lies in \(M\). The \(N\)-part is connected since paths are definable from their endpoints. Every component of the remaining finite tree is attached to it by one edge. At a retained vertex \(v\), each vertex entry and each projection \(b\) of an attached component is a member of \(M\cap B_i\) true in \(G_v\). Eventually the \(\tau_n\)-images have precisely this incidence diagram, and each component projects to \(\tau_n b\), since projection is a ground operation on the finite tuple. The moved components lie wholly outside the \(M\)-subtree. Goodness gives \(a_{v,n}(\tau_n b)\in G_v\) eventually, and likewise for the retained entries.

For clarity, if the approximate component reduces internally to \(x\) at its first vertex, write its edge embeddings as \(f=k'j'_0,\ t=l'j'_1\). Its projection is \(f(\pi^t_H x)\), where \(\pi^t_H\) denotes upper projection pulled back through \(t\). After the near twist the projection is
\[
           (a_{v,n}f)(\pi^t_H x)=a_{v,n}(\tau_n b).
\]
Using §1, choose ground identifications of the forward tree with the copies of this twisted type. For these *fixed* data write \(D_w\) for the transported demand on the branch through \(w\), and \(c\) for its common projection. For every finite forbidden set \(S\) of neighbors,
\[
           e_v(c)=\bigvee_{w\text{ of the required type},\ w\notin M\cup S} D_w .
\]
Indeed all terms lie below the left side. Given a positive raw test below it, extend its support through \(v\). Choose \(w\) avoiding this finite support as well. At \(v\) the projection of the test meets \(c\) in that same nonzero projection, so the test meets \(D_w\). This proves the reverse inequality by density. Genericity now gives a realizing \(w\) whenever \(c\in G_v\). The join is a ground family even when its specific finite parameters were chosen after seeing \(G\). Iterate the argument finitely, excluding previous choices. Different components away from the connected \(M\)-subtree cannot rejoin. The corresponding branch matches and their internal identifications extend to one ground symmetry by §1.

Exhaust the \(N\)-subtree by finite rooted connected sets \(F_n\). At \(n\), prescribe the vertex actions on \(F_n\) and the retained part required by the currently tested finite segment. The empty segment is feasible by edge coherence. Each fixed segment is feasible eventually even with \(F_n\), because the moving offshoots avoid *all* \(M\)-vertices. Choose the longest feasible segment among the first \(n\), then a ground action with the required presentation, using a fixed wellordering. This gives \(h\in W[G]\) with each \(h_n\in L_{i+1}^W\). The root prescription holds at every index. For \(g\in\Gamma_{i+1}\cap N\), take a presentation in \(N\) sending \(r\) to \(v\) by local chart \(s\in\Gamma_i\cap N\). For \(\gamma\le i\) in \(N\),
\[
  (g^{-1}h_ng)|B_\gamma=(s^{-1}a_{v,n}s)|B_\gamma
        \quad\text{eventually},\qquad
  (g|B_\gamma)^*G=(s|B_\gamma)^*G_v .
\]
The right hand sequence belongs to the required model by vertex goodness. The finite initial discrepancy consists of ground elements and is itself ground. This proves (2), with the top case following from \(W[g^*G]=W[G]\). It proves the raw version of (1) without using top ccc.

## 5. Limit and contradiction

At a rank \(j\notin M\) the movement criterion (3) holds for arbitrary Boolean demands. Take a ground lift \(A\in L_{j+1}\) of the given \(a\in L_j\). The projection of \(A(b')\) equals \(a(\pi_{B_j}b')\), which belongs to \(G_j\) by hypothesis. Write \(A(b')\) as a ground join of raw refinements and project that join. Genericity chooses a raw refinement whose projection belongs to \(G_j\). For UM, realize its finite legal slot demands at fresh indices and permute the slots. For a tree, the root entry and all individual branch projections are true. Apply the join formula of §4 at the root and permute the components by type, with identity vertex actions. In both cases the extra motion fixes \(B_j\) pointwise. Composing it with \(A\) gives (3) without changing any earlier prescription.

For the limit \(\alpha\in N\), choose the coherent sequences along \(\beta_j\) of the draft using the name codes of §2. For a finite number of target ranks at or above \(\delta=\sup(N\cap\alpha)\), their images eventually lie above any one fixed \(\beta_j\), in the right order and outside \(M\). Thus the slow diagonal choice exists. At each image rank the already fixed restriction to its predecessor survives all further choices. For a fixed finite segment of true target entries the projection of their meet belongs to \(M\) and is true at the target predecessor. The inductive approximation assertion there makes (3) true for the image meet eventually. The longest feasible segment therefore succeeds on every fixed demand. Below \(\delta\), a fixed covering \(\beta_j\) works eventually. At limits the antichain of bounded refinements in \(M\) supplies a true bounded entry. For a given earlier chart restriction use a single \(\beta_j\) above its cutoff and the chart threshold, both in \(N\). The restriction then agrees on a tail with that at \(\beta_j\), and the pulled-back generics coincide.

The limit ccc argument is independent. At cofinality \(\omega_1\), after pressing down, let \(q_\xi\) be the positive bounded refinements of the reductions of \(p_\xi\), all in a fixed ccc stage on an unbounded set of indices. The decreasing tail joins stabilize by ccc at some positive \(d\). Choose an index past stabilization. Then \(p_\xi\wedge q_\xi>0\) by reduction and this meet lies below \(d\). Choose a tail beyond a cutoff containing the meet. Some \(q_\zeta\) in that tail meets it, and the resulting positive intersection is in the stage to which \(p_\zeta\) was reduced. It therefore meets \(p_\zeta\). Countable cofinality and cofinality above \(\omega_1\) follow by countable union and boundedness respectively.

Consequently a first failure could only be a tree successor. At that stage the alleged indexed raw antichain belongs to \(N\), and \(\xi=N\cap\omega_1\in M\setminus N\). In a generic containing \(p_\xi\) the raw conclusion yields \(h_n(p_{\tau_n(\xi)})\in G\) eventually. Each \(h_n\) fixes \(p_\xi\) by predecessor fixation and the \(M\)-vertex prescription. Since \(\tau_n(\xi)\notin M\) and eventually is an index of the same antichain, the two entries in \(G\) are incompatible. This finishes the audit of the chain condition.
