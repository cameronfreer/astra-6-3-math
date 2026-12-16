# Projected convergence through a large relative Cohen amalgam

11 December 2026. This note treats one further level of nesting. The two arms above a common prefix may be arbitrarily long finite-support iterations of full Universal Meager forcing. An arbitrary relative Cohen real identifies the two arms. The resulting algebra can itself be used as an incoming side over a countably generated factor. There is also a relative version below.

The key is to separate the finite tests used to describe a projection from the conditions they describe. In the transfer between models, the limiting record need not be the record of a genuine forcing condition. Only the approximating records need to supply nowhere dense trees.

We use the conventions of [the original iteration argument](full_covering_stages_and_sweet_amalgamation_2026-12-11.md), [projected convergence](projected_convergence_for_selected_iterations_2026-12-11.md), [the large-edge theorem](attaching_histories_over_large_relative_cohen_edges_2026-12-11.md) and [regularity across one Cohen amalgam](regular_selections_for_one_relative_cohen_amalgam_2026-12-11.md). In particular \(\pi\) is upper projection, and \(\le\) means stronger.

## 1. The small forcings and their tests

Fix in a model \(M\) two **countable length** full UM iterations \(D_0,D_1\) with real codes for complete Cohen marks. Write \(D=D_0*_{\mathbb C}D_1\) for their amalgam, using completion notation. In a further forcing extension use the same codes and recompute both iterations and the amalgam. By the regularity note all ground maximal antichains survive. Thus a ground Boolean element, represented by an antichain, has an unambiguous image. Ground countable Boolean calculations are preserved. Write \(T_i^*\) for the generic tree at a position \(i\) of a small arm.

We will need one additional consequence of the rank certificates in the regularity note. In a countable full UM iteration, **positivity of a countable well-founded Boolean expression** in raw conditions and finite tests on the generic trees has a \(\Sigma^1_2\) certificate, uniformly in real codes for the data. Use well-founded syntax, countable joins and complements. For an atom given by a raw condition, take a maximal antichain consisting of that condition with label one and disjoint entries with label zero. For a tree test use a maximal antichain deciding the relevant frozen level by conditions of sufficient height and with decided truncation. Frozen answers are checked using the predecessor names and finite compatibility. Alternatively, the tree test is the union of the countably many possible frozen patterns at that height, each specified by a finite tree test on such a deciding antichain.

At every subexpression give a pair of countable lists representing the element and its complement with incompatible opposite entries and predense union. A complement swaps the lists. For a join one can use the concatenated positive lists of the children, and a countable antichain for the complement. No disjointness within a positive list is required. An empty positive list represents zero. Predensity has the certificate of the regularity note. All remaining consistency checks use finite simultaneous compatibility. Include the witnesses for every subexpression in one countable array. A nonempty positive list certifies positivity. This only uses the predensity certificates of the **pure arms**.

For a pair of such expressions \(e_0,e_1\), positivity of their joint image in \(D\), also after intersection with a fixed raw pair \(d\), has a \(\Sigma^1_2\) certificate. For each arm intersect with the corresponding entry of \(d\). The two projections onto Cohen overlap iff there is a cylinder such that every subcylinder has positive meet with each of these two expressions in its respective arm. The additional tests are countably many positive assertions of the preceding kind. Prefix tests for the marked real use the given deciding antichains. This proof does not require a certificate for predensity of a list in \(D\).

## 2. Boolean expressions for side trees

On one small arm consider countable well-founded expressions with the following operations.

* A bit, with value zero or one, or a countable disjunction.
* At position \(i\) of the small arm, a height \(l\) and predecessor expressions \(e_{b,F}\) for \(b\ge l\) and finite pruned fronts through depth \(b\). Here \(F\) denotes the whole truncation, including its predecessors. Write \(B_{b,F}\) for their values. The value of the new expression is
\[
  \bigwedge_{b\ge l}\ \bigvee_F
     \left(B_{b,F}\wedge
        [T_i^*\restriction l=F\restriction l]\wedge
        [F\subseteq T_i^*\restriction b]\right).                 \tag{5}
\]

Use depth restrictions inclusive of the stated level. Values are transported to later cutoffs by the chronological complete embeddings. Empty joins are allowed. Bits in a fixed syntax can be supplied by a real varying in a further extension.

We call a position of the second kind **witnessed** if the small predecessor forces the following statement. Whenever \(B_{b,F}\) holds, there is a nonempty pruned nowhere dense tree \(T\) with truncation \(F\) at \(b\) such that \(B_{d,T\restriction d}\) holds for every \(d\ge l\). Only these countably many implications are required. This property persists in any larger recomputation of the small arm. Choose old names for the witnessing trees on the indicated events and totalize off them. The truth of the required statements about these names uses only countable Boolean calculations, including the tests for being nowhere dense. The old names and the Boolean values of all the predecessor expressions transport by regularity.

### Where the expressions come from

In one full UM iteration retain a countable selection of positions and take the ordinary subiteration with UM recomputed at the retained positions. Given two raw conditions, compute the projection of their meet to the selection. Above the last position which is either shared or occupied by at least one of the conditions and selected, both tails are disjoint and unselected. They can be dropped, by pasting them with any compatible selected test. If no such position remains the value is one, for valid conditions.

At an unselected common position take the disjunction over pairs of predecessor deciding entries for the trees through the larger height which give compatible answers. Each summand is the projected meet of those two entries. Choose the deciding antichains below the respective prefixes. At a retained position use the larger height \(l\), or the single height if only one entry is present. For each \(b\ge l\), take \(e_{b,F}\) to be the disjunction over pairs of deciding entries whose answers are compatible and have union \(F\) through \(b\). For a missing entry use just the restriction of that condition with no tree contribution. Each summand is again a predecessor problem. All recursion steps go to strictly earlier cutoffs.

To verify (5), work over the selected predecessor. In the remaining prefix forcing the two trees, on the event that they are compatible, give a joint side of height \(l\). The bit \(B_{b,F}\) says precisely that \(F\) is a possible joint truncation below this demand. Each possible truncation extends to a nowhere dense tree with every finite truncation possible. Indeed this is true in a further extension realizing that truncation, and existence of such a tree is analytic in the array of possible answers. This proves witnessedness. The actual joint condition implies (5) in the full iteration. Conversely, refine any selected test meeting (5) to one below (5) with frozen height \(b\ge l\). Its frozen part must admit a possible \(F\) at that depth with the indicated inclusion and agreement. Realize \(F\) in the full predecessor. The two sides can be united with the test at its frozen height. This gives the reverse projection inequality.

These arguments work after an arbitrary initial prefix has been factored out. In this case the raw entries of the deciding lists have guards in that prefix. Put the conjunction of the two prefix guards at every terminal bit, using zero for an absent entry. When a guard is false all its descendant entries also have false guards. Equivalently multiply each node by its guard using the same terminal bits. Under false guards the corresponding expression vanishes and every required witness implication is vacuous there. Below a retained position these rules compute the possible truncations in the factored iteration exactly as before.

## 3. One-sided convergence of expressions

Here is the precise comparison used in the proof. At each fixed node of a target syntax tree, eventually the corresponding approximating operation has the same kind, with the same selected index and height when present. For each fixed target summand, its corresponding summand occurs eventually. Summands can be indexed by finite tuples of integers, and extra summands are harmless. At terminal bits a target one is eventually a one. It suffices to require these agreements one fixed finite address at a time. The approximating expressions can have different well-founded syntax trees.

**Lemma.** If every tree operation in the approximants is witnessed, then
\[
                        B_e\le\liminf_n B_{e_n}.                  \tag{6}
\]
This holds for arbitrary target bits and operations of the stated syntax, even if their witness implications fail.

Induct on the target expression. Bits and disjunctions follow by monotonicity. At (5), factor by the small predecessor and apply induction simultaneously to all \(b,F\). Each true target bit in this array is eventually true. Take any UM condition \((m,K)\) below the target value, refining to \(m\ge l\). For each \(b\ge m\), the strengthening \((b,K)\) shows there is a true target entry \(F_b\subseteq K\restriction b\) agreeing with \(K\) through \(l\). No coherence among these choices is needed. Choose \(b_n\to\infty\) on a tail with \(b_n\ge m\) such that the entry for \(F_{b_n}\) in the \(n\)-th array is true. By witnessedness choose a nowhere dense \(T_n\) extending that truncation with every required answer true in that array.

The tree \(K'=K\cup\bigcup_n T_n\), using the tail, agrees with \(K\) through \(m\). A branch arising from unboundedly many indices is in \([K]\), since \(T_n\restriction b_n\subseteq K\restriction b_n\). Hence the body is a closed countable union of nowhere dense closed sets and is nowhere dense. The condition \((m,K')\) is below each late expression (5). Density proves (6). This argument uses only the direction from the target's finite positive tests to the approximants' tests.

## 4. Transfer over a moving prefix

In \(M\) let \(R\) be a forcing. In the \(R\)-extension use the recomputed small \(D\). Suppose \(e^0,e^1\) are names for two expressions of fixed countable syntax with varying terminal bits. Combined they have value \(b\) in the recomputed amalgam. Denote by \(b_n\) the corresponding joint values of approximating expressions with witnessed operations. The syntactic comparisons of §3 hold, with the following weaker requirement on bits.

> Whenever finitely many target bits, possibly in different arms, can jointly be one in an \(R\)-extension, their corresponding bits can jointly be one for every sufficiently late \(n\).

Let \(\rho\) project from the total iteration \(R*D^{\rm recomputed}\) onto the old \(D\), via the canonical complete map. Then
\[
                       \rho(b)\le\liminf_n\rho(b_n).               \tag{7}
\]

Take a ground raw pair \(d\) meeting \(\rho(b)\). Some \(R\)-condition forces the target expressions to meet \(d\). Form the closed ground subset of the space of two bit lists obtained by forbidding every finite set of ones not jointly possible in \(R\). The actual target lists belong to this set. In the extension there is a member of the closed set giving expressions meeting \(d\). By §1 this last existential statement is \(\Sigma^1_2\), so by Shoenfield there is such a pair of lists already in \(M\). Denote the joint ground value so obtained by \(w\). In particular \(w\wedge d>0\). No claim about witnessedness of \(w\) is needed.

Enumerate its positive terminal bits. By the hypothesis there are \(R\)-conditions \(r_n\) forcing the corresponding positive bits through an initial segment increasing to the entire list. There is no requirement that these conditions be mutually compatible. Pass to a common outer extension with one \(R\)-generic through each \(r_n\), for instance by the finite-support product of these cones. A finite initial segment is immaterial. In each coordinate model, \(b_n\) is below the image of the old \(\rho(b_n)\) by the definition of upper projection. These inequalities and witnessedness persist in the common fully recomputed small amalgam by regularity from each coordinate model, preservation of the countable calculations and the witness argument of §2. In that model (6) applies separately to the two arms. Finite meets commute with Boolean liminf, so \(w\le\liminf_n\rho(b_n)\) there. The old amalgam embeds completely, hence this inequality between old Boolean elements holds already in \(M\). Since every raw \(d\) meeting the target projection admits such a positive part, (7) follows.

The auxiliary product serves solely to compare old Boolean values in a common model. It need not preserve any cardinal. Shoenfield is used for existence with real codes. The ground wellorders of syntax, rank certificates and selected positions remain well-founded, and old countable maximal antichains are preserved by the recomputation result.

## 5. Application to a large amalgam

Let \(A\) be a history with the projected convergence property of [the selection theorem](projected_convergence_for_selected_iterations_2026-12-11.md). In this section it suffices to take a pure full UM iteration for \(A\). Over \(A\) take two arbitrary length pure full UM tails sharing only a marked relative Cohen factor, and form their canonical amalgam \(B\) over \(A\otimes\mathbb C\). It is ccc by the large-edge theorem. Fix a small selection consisting of a countable closed \(K\) in \(A\) and countable selected tails supporting the Cohen marks over \(K\). Write \(X\) for this total small amalgam. It is complete by the regularity note. A dense presentation of \(B\) uses pairs of ground raw conditions, and similarly for \(X\). Prefix restrictions need not be equal, since both are imposed in the common prefix.

For an uncountable indexed family of raw pairs, form the diagrams of the two arms down to \(A\), exactly as for the large-edge theorem. Include the prefix restriction of every node as an entry of a countable list \(a_k\in A\). Include also, for **each finite subset** of these addresses, a maximal antichain of raw refinements below the meet of the indicated prefix restrictions, with their full diagrams in \(A\). Use an empty flag for a zero meet. The entire diagram is countable. Match finite tests by the countable elementary submodel argument, with the selection and the two tail iterations in the submodel. Thus for each fixed finite set \(J\) and fixed \(v\in A\)
\[
  \pi_K\!\left(v\wedge\bigwedge_{k\in J} a_k\right)
  \ \le\ \liminf_n
  \pi_K\!\left(v\wedge\bigwedge_{k\in J} a_{nk}\right).             \tag{8}
\]
Indeed apply projected convergence separately to each antichain entry against \(v\), then take the join. Nonempty and empty flags and each fixed index in a list are eventually matched.

Write \(p,p_n\) for the target and approximants. For **every fixed** raw test pair \(t\) one has
\[
                \pi_X^B(p\wedge t)\le\liminf_n\pi_X^B(p_n\wedge t). \tag{9}
\]
To prove it, factor by \(K\) and work in \(M=W[G_K]\) with \(R=A/G_K\). In each arm construct the §2 expression for the corresponding meet over the full prefix, using the chosen diagrams for \(p,p_n\) and any fixed ones for \(t\). Over \(A\), projection from the full amalgam to the recomputed selected amalgam is the joint image of the two arm projections. To see this, factor first by the Cohen mark, then take the coordinatewise projections of a rectangle in the product of the two quotients. Upper projection of a rectangle is the rectangle of the projections, by testing all smaller rectangles. This calculation includes zero values on non-surviving prefixes.

There is a small adjustment on the **target** syntax. At every recursive pair, when finding the last relevant position, retain the selected entries and only those unselected common positions in the countable elementary submodel. Drop any higher unselected positions, even when they are shared outside the model. The result is an upper bound for the true target projection. This follows by induction, since dropping demands only enlarges a value, compatibility at unselected common positions is a disjunction of earlier demands, and (5) is monotone. In particular the relaxed expression need not be witnessed. Use the exact construction without any such deletion on every approximant.

At every fixed target address, the selected positions stabilize by the selection tests. Each unselected position shared with the fixed test in the elementary submodel stabilizes literally. Other moving entries of the approximants eventually avoid the entire finite domain of the fixed test at that address. Hence the last relevant position, its type, its heights and the individual deciding answers are eventually matched. When the target uses a restriction at a selected position contributed by the fixed test alone, include comparisons with all selected positions as in the selection theorem. Use the same indexed antichains for the retained entries of each restriction. The finite tests in the diagrams give exactly the one-sided correspondence of §3. All of these syntax trees are countable in the ground, even when the full tails are long.

For any finitely many positive target leaf bits their joint possibility over \(G_K\) amounts to membership in \(G_K\) of the left side of (8), for a finite list of restrictions from \(p\) and the conjunction \(v\) of the fixed restrictions from \(t\). The corresponding addresses use these same fixed restrictions eventually. Therefore (8) gives the joint possibility hypothesis of §4. Apply (7) to the relaxed target and the exact approximants. The target upper bound, transitivity of upper projection and factorization by \(K\) prove (9).

## 6. What can now be reused

The small selections of a pair of pure histories capture any countable family of elements and the selected countable prefix can be enlarged as necessary, by the regularity note. Thus (9) passes by upper projection to every specified countably completely generated factor on this incoming side. In the diagram ccc argument for an outer iteration one can now attach these entire amalgams over such factors. Record both incoming diagrams and their finite prefix tests at the outer fixed position. For any shared outer position its data belong to the elementary submodel. The required projected tail inequality against a fixed label there is (9).

There is a relative version when the new edge is \(A'\otimes\mathbb C'\) for a chronological prefix \(A'\) **within the common pure prefix \(A\)**. Stop the prefix diagrams at \(A'\), and record every \(A'\)-restriction there. In \(W[G_{A'}]\) restrict the approximants to any old infinite pseudointersection of the finite truth obligations for these restrictions, as in the conditional projection argument of the large-edge note. The intermediate calculation (8) then holds on this subsequence by the factored selected convergence proof. The countable selected tails over \(A'\) may include the whole countable support of the new mark, obtained by capture of the mark together with the original amalgamation data. The small amalgam embeds regularly over this prefix by exactly the same recomputation proof. Steps (5)–(9) take place inside this model. Project from the small amalgam to \(A'\otimes\mathbb C'\) and use the nondomination argument of the large-edge theorem. This gives its conditional bound (4) for the new incoming side. The same antichain children for finite obligations therefore give ccc of repeated outer attachments of this form.

The argument does not yet cover arbitrary new edges whose base passes through just one of the two arms, or arbitrary further alternations of full UM and large attachments within the arms. In particular §1 uses the rank certificates for each pure arm separately. Predensity certificates of the same complexity for a general amalgam would require a further argument.
