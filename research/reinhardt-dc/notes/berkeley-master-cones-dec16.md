# Adding branches and lifting the embedding

*16 December 2026. Work on the [Berkeley question](berkeley-reinhardt-dc-dec16.md). Only the relations present in the ground are dealt with by the theorem below.*

## 1. The assertion

Suppose that \(\delta\) is Berkeley. There is a set symmetric extension \(N\) of the universe in which

1. every serial relation on a nonempty set **belonging to the ground**, with an optional prescribed initial point, has a chain of order type \(\omega\), and
2. for every ordinal \(\eta>\delta\) and every \(\alpha<\delta\) there is in \(N\) an elementary self-embedding of \(V_\eta^N\) with critical point in \((\alpha,\delta)\).

For (2) one can also insist that any specified finite list of ordinals below \(\eta\) are fixed. We do not assert that all the old embeddings lift through the full generic extension or that the Berkeley property itself is preserved.

Work with the usual definition of a Berkeley cardinal. We use that for any sufficiently high rank one can take elementary self-maps of that rank with critical point arbitrarily high below \(\delta\), fixing a specified finite tuple of sets from that rank. This is the parameter coding lemma for Berkeley cardinals, cf. Bagaria, Koellner and Woodin, [*Large cardinals beyond choice*](https://doi.org/10.1017/bsl.2019.28). One direct verification is to use the transitive set with top elements \(V_\Theta\) and \(\{V_\Theta,a\}\), where \(a\in V_\Theta\) codes the tuple. More precisely take \(V_\Theta\cup\{V_\Theta,\{V_\Theta,a\}\}\) with \(\Theta\) a sufficiently large limit. The last set is the unique member belonging to no member, and of its two members \(V_\Theta\) is the one containing the other. Restrict an elementary self-map to \(V_\Theta\).

## 2. A set of tree forcings

There is an ordinal \(b\) such that every ground serial relation with a designated initial member has a serial subrelation containing that member, isomorphic to a relation in \(V_b\). Indeed, take the uniform elementary submodel bound for \(\alpha=0\) in [the companion note](berkeley-reinhardt-dc-dec16.md). Its diagonal proof only needs one Berkeley cardinal in this case. Concretely, if least possible collapse ranks were unbounded, recursively choose for \(i<\delta\) the least heights \(\beta_i\) with some parameter admitting no elementary hull in \(V_{\beta_i}\) of collapse rank below
\[
 d_i=\sup(\{\omega\}\cup\{\beta_k+\omega:k<i\}).
\]
Choose a high \(j\) fixing this ordinal sequence and \(\delta\), with critical point \(c<\delta\). Choose just one bad parameter at \(c\). Its image at \(j(c)\) lies in \(j[V_{\beta_c}]\prec V_{\beta_{j(c)}}\), a hull of collapse rank \(\beta_c<d_{j(c)}\). The definition of badness is absolute at the chosen height. For the application take the relation, its domain and the initial point in the hull and use its transitive collapse. Enlarge \(b\) by \(\omega+\omega\) to accommodate finite play trees and codes.

Use as factor labels all nonempty pruned trees \(T\in V_b\) of finite sequences, ordered by extension of nodes. Put
\[
 Q_T=\{U\subseteq T: U\text{ is a nonempty downward closed pruned subtree}\}
\]
with stronger conditions smaller. This poset is separative. If \(U\nsubseteq W\), restrict \(U\) to nodes comparable with a node of \(U\setminus W\). The result is incompatible with \(W\). Restricting through a node of length \(n\) gives a dense set of conditions deciding the first \(n\) terms of a branch. Only finite choices are used. For a high elementary map \(j\),
\[
 m_T=j[T]\in Q_{j(T)},\qquad
 U\longmapsto j[U]=m_T\cap j(U)
\]
is an isomorphism of \(Q_T\) onto the cone below \(m_T\). All pruned subtrees of \(m_T\) pull back, including ones which are not values of \(j\). This direct image is the reason for allowing arbitrary pruned subtrees.

Take \(\tau=\omega_1\) of the ground and use slots \(I=\{(T,\zeta):T\text{ as above},\ \zeta<\tau\}\). Put \(P=\prod_{s\in I}Q_{T_s}\) with at most countable wellorderable supports. Here and below a support can be empty. Only finite unions of countable sets are needed. Write \(P_A\) for the product on \(A\subseteq I\) and \(\mathbb B=\mathrm{RO}(P)\). We identify conditions with their Boolean values. The forcing splits as a product across any partition into two pieces. A cone below \(p\) is written \(P\mathbin{\downarrow}p\).

## 3. The group

Slot permutations alone would be problematic. A name for the set of all coordinate branches on one tree could be invariant under all such permutations, although a change to a generic on just one cone could change that set. We include changes of this latter kind in the symmetry group.

For a countable set \(A\) of slots, take conditions \(p,q\in P_A\). Consider isomorphisms from the cone of \(p\) to the cone of \(q\) given by a permutation of \(A\) and level-preserving tree isomorphisms from each of the trees \(p_s\) to the corresponding \(q_{s'}\), acting on subtrees by direct image. Outside \(A\) the action is the identity. The cone isomorphism induces an isomorphism of the corresponding relative Boolean algebras. This follows directly by taking the induced maps on regular opens. If \(p,q\) are incompatible, swap the two cones by this isomorphism and its inverse and act identically on the Boolean complement of \(p\vee q\). Include these swaps and all countably supported permutations of equal tree factors in the generators of a group \(\mathscr G\) of Boolean automorphisms.

For countable \(S\) let \(\mathscr G_{-S}\) denote the subgroup generated by those operations which use only slots outside \(S\), including in their tests. These subgroups generate a normal filter. For example, if \(g\) is a product of finitely many generators using slots in \(A\), then \(g\) commutes with \(\mathscr G_{-(A\cup S)}\). Every name for a generic on a single coordinate can be taken hereditarily symmetric. The symmetric model therefore contains all the branches required by (1).

We use Boolean names and ordinary hereditary symmetry. A support for a name means fixation as a name by the corresponding subgroup. We will also use forced equality, denoted by \(\simeq\). If a name whose immediate subnames are hereditarily symmetric is fixed up to forced equality by \(\mathscr G_{-S}\), it is equivalent to a hereditarily symmetric name. Take the union of the translates of its set of name-coefficient pairs under that subgroup. In every generic all these translates have the same value. This operation respects name-rank bounds.

**Local comparison.** Suppose \(\theta\) is a cone isomorphism as above, using only slots outside \(S\), with no disjointness assumption. On the cone where it is defined, it preserves every \(S\)-supported name up to forcing equality, in the sense of transporting evaluations between the two generic filters.

To prove this, work just in the countable set of slots used by the isomorphism. Densely below the domain condition either the isomorphism is identity on a subcone, or some subcone has disjoint image. Indeed below any condition \(r\), if every \(u\le r\) is compatible with \(\theta(u)\), then \(\theta(v)=v\) for every \(v\le r\). Otherwise if \(v\nleq\theta(v)\) take \(u\le v\) incompatible with \(\theta(v)\); if \(\theta(v)\nleq v\) take such a refinement on the image side and pull back. In the disjoint case restriction to the smaller cones is still induced by tree isomorphisms. The corresponding swap is a generator fixing the name. Identity and these swaps give the conclusion on a dense set. The same proof works with any other slots held fixed, or below an independent restriction on those slots.

## 4. The maps on supports

Fix a ground elementary map \(j:V_\Theta\to V_\Theta\) with uncountable critical point fixing \(\delta,b\), and the symmetric system. The height is taken high enough for all names and tables in use below. For countable \(S\subseteq I\), \(j(S)=j[S]\). Define \(m_S\) on \(j(S)\) by the conditions \(m_{T_s}\) at \(j(s)\), with tops elsewhere.

There is a cone isomorphism
\[
 \Phi_S:P\longrightarrow P\mathbin{\downarrow}m_S
\]
given on \(S\) by \(s\mapsto j(s)\), \(U\mapsto j[U]\), and off \(S\) by an identification of \(I\setminus S\) with \(I\setminus j(S)\) using identical factors. It can be the identity off a countable set. Here is an explicit way to arrange the latter identification. Take a countably infinite reservoir of second coordinates missing those in \(S\cup j(S)\), with a fixed enumeration. For each affected tree, both the unused and the target unused copies among the reservoir and the affected labels can be enumerated in type \(\omega\) using a single enumeration of \(S\cup j(S)\) and the reservoir. Match those enumerations and leave all other labels alone. The set of slots used is countable by this description. This does not require countable choice.

Write \(\Phi_S^*\) for pullback of Boolean names, replacing a coefficient \(a\) by the inverse image of \(a\wedge m_S\) under the relative Boolean isomorphism. If \(\sigma\) is supported by \(S\), put
\[
                     L_S\sigma=\Phi_S^*j(\sigma).
\]
Pullback along such an isomorphism preserves hereditary symmetry. For each subname, add the countable set of slots used by the isomorphism to a support of that subname. All generators outside this union commute with pullback. Induction on names proves the assertion.

**Independence.** If \(S\subseteq S'\) are two such supports then \(L_S\sigma\simeq L_{S'}\sigma\), including arbitrary choices in the two complement identifications. On \(j(S)\) the two cone maps agree. Off \(j(S)\) their transition \(\Phi_{S'}\Phi_S^{-1}\) is a cone isomorphism induced by tree isomorphisms and a permutation on a countable set, independent of the slots in \(j(S)\). Since \(j(\sigma)\) is supported by \(j(S)\), local comparison applies. For arbitrary supports use their union. Write \(L\sigma\) for this uniquely determined equivalence class of names.

**Naturality.** For \(g\in\mathscr G\),
\[
                            L(g\sigma)\simeq g(L\sigma).                \tag{1}
\]
It suffices to take a generator using slots \(A\), and to enlarge \(S\) to include \(A\). Both \(\sigma\) and \(g\sigma\) have support \(S\). On the whole cone of \(m_S\),
\[
                    j(g)\Phi_S=\Phi_S g
\]
as Boolean maps. For a permutation this is immediate. For a swap with tests \(p,q\in P_A\), the pullbacks of the two tests \(j(p),j(q)\) are exactly \(p,q\). Indeed on a slot the test cuts \(j[T_s]\) down to \(j[p_s]\) or \(j[q_s]\). On the swap pieces the action is conjugate since \(j(h)(j(t))=j(h(t))\) for every component tree isomorphism \(h\); in particular \(j(g)\) preserves the master on their union. The residual piece is fixed pointwise as a Boolean algebra. This proves the claimed Boolean identity, hence (1) by induction on names. The argument applies to products of generators by successive substitution.

## 5. Getting the maps inside the symmetric model

Here are set bounds for applying elementarity without a truth predicate for the universe. Write \(B_0=\varnothing\), and let \(B_{\nu+1}\) consist of the hereditarily symmetric Boolean names made from names in \(B_\nu\) and coefficients in \(\mathbb B\). Take unions at limits. The hierarchy is increasing. The name containing all of \(B_\nu\) with coefficient \(1\) is invariant. Its value is \(V_\nu^N\). For the inductive step, an arbitrary hereditarily symmetric name \(\dot x\) whose value is a subset of \(V_\nu^N\) in a specified generic can be replaced there by
\[
             \{(\rho,\Vert\rho\in\dot x\Vert):\rho\in B_\nu\}.
\]
This name is supported by a support of \(\dot x\), and gives precisely the intersection of its value with \(V_\nu^N\). Membership coefficients use only ordinary atomic forcing. No maximum principle is required.

Take \(\Theta\) sufficiently high for the hierarchy through \(\eta+\omega\), the ordinary forcing tables for truth in the named set structure \(V_\eta^N\), and the relevant group actions. These tables can be computed by set recursion for all formula codes and all tuples of names from \(B_\eta\), using atomic values, Boolean operations, and joins over \(B_\eta\) for existential quantifiers. The truth lemma for these tables follows by induction, since a ground join belongs to a generic ultrafilter exactly when some summand does. Choose \(j\) as above fixing \(\eta\) and these tables, in addition to the specified ordinal parameters. All the data to be fixed form a single set. We need no global elementarity for the symmetric forcing relation.

If \(p\) forces such a formula with parameter names supported by \(S\), then \(p\upharpoonright S\) forces it. Otherwise a condition forcing the opposite below the restriction could be made compatible with \(p\) by moving its countably many other slots to free copies with a permutation fixing \(S\). The Boolean value of the formula is invariant under that permutation. Apply \(j\) to the forcing assertion with \(p\upharpoonright S\). The tuple of names goes to its image tuple, and the condition to \(j(p\upharpoonright S)\). Pulling back by \(\Phi_S\) restores \(p\upharpoonright S\). To justify the same interpretation of the quantified structure on pullback, the name for \(V_\eta^N\) is fixed by every generator. It is therefore preserved under \(\Phi_S\) by local comparison with empty support. Equivalently, in either direction, pullbacks and inverse cone translations of the bounded names are hereditarily symmetric and have the same rank bound, with the inverse translations set to zero outside the cone.

It follows for every generic that
\[
                      \sigma^G\longmapsto (L\sigma)^G
                      \qquad(\sigma\in B_\eta)
\]
is well defined and elementary on \(V_\eta^N\), by the equality test and the argument for formulas and their negations. Ground check names are sent to their ground images. In particular all ordinals below \(\eta\) have the action of \(j\).

To put the graph into \(N\), take **all** the pairs of names \((\sigma,L_S\sigma)\) for \(\sigma\in B_\eta\), supports \(S\) and permitted cone identifications, as names for ordered pairs with coefficient \(1\). These form a ground set, using the bounded graph of \(j\). Its immediate subnames are hereditarily symmetric and the graph name is invariant up to forced equality by (1) and independence. Taking the union of its translates as in §3 gives a hereditarily symmetric graph name. This proves (2). \(\square\)

## 6. Consequence and remaining question

In particular, take a sufficiently high original map with critical-sequence limit \(\lambda<\delta\), using the least Berkeley cardinal and the fixed-point lemma of Bagaria, Koellner and Woodin. In the symmetric extension the critical points of the maps of (2) are strongly inaccessible, by the usual critical point argument. If \(V_\zeta^N\) mapped cofinally into such a critical point \(\kappa>\zeta\), applying the map to that function would leave its domain and all values fixed, yet require them to be cofinal in the image of \(\kappa\). Thus the first inaccessible above \(\lambda\) is below \(\delta\). A lifted map with this critical-sequence limit fixes \(\lambda\) and hence this inaccessible. Restriction gives a set model of ZFR, including the expanded schemes by inaccessibility in \(N\).

The simultaneous branch conclusion is external to this last rank model and applies to the old relations. For DC it would suffice to handle the **new** relations even just in this one rank. Ordered pairs of names and descending conditions can themselves be arranged into an old pruned tree, but a branch through that tree need not have all of its conditions in the actual generic filter. The projection issue in this last step is real.
