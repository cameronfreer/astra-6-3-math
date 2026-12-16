# Preservation of arbitrary head-coded compact sets of Cohen reals

12 November 2026. The endpoint investigator proposed the argument and checked its central analytic witness. The coordinator completed the proof below and checked its application against the saved comparison construction. This extends the sufficient compact-supply class beyond compact sets read from one head Cohen factor. It does not settle arbitrary endpoint preservation.

## The compact-name theorem

Let M be the original ZFC model and H=UM^M its full Universal Meager forcing. Let K be an H-name for a nonempty compact subset of Cantor space. Assume H forces every point of K to be Cohen over M. Equivalently, for every M-coded closed nowhere-dense F,

    H forces K intersect F is empty.

The equivalence uses compactness: if K and F are disjoint in the head extension, their finite tree fronts are disjoint at some level. That finite certificate persists in all further extensions. Thus the hypothesis already applies to future branches through the interpreted compact code.

Let W be an outer model containing M, with the usual correct interpretations of the old real codes. Recompute the full head as H_W=UM^W, and interpret K by its old deciding rows. Then

    H_W forces every point of K is Cohen over W,

with the same persistence under further forcing.

In the bounded-head comparison of `bounded_um_head_compression.md`, the fixed countable head forcing P has the same property:

    P forces every point of the old name K is Cohen over W.

No assumption about a head Cohen factor containing the code for K is made.

## Validity of the compact code after recomputation

In M choose, for each n, a finite or countable maximal H-antichain (a_(n,j):j in J_n) deciding the level-n front of the pruned tree for K, where J_n is a subset of omega. Let E_(n,j) be the finite set of binary words of length n decided by a_(n,j).

Old UM antichains remain maximal in H_W. They also remain predense in the bounded P by the saved finite-front comparison. The finite Boolean relations between these rows persist in both interpretations. In particular, realized fronts are nonempty, compatible between successive levels, and pruned. They therefore define a nonempty compact set in both interpretations. All row codes and front labels can be collected into one real parameter belonging to M.

## The analytic obstruction

Code a closed nowhere-dense F by its pruned binary tree. Call an old row a_(n,j) a separation row for F when

    E_(n,j) intersect (F at level n) is empty.

Fix a full UM condition h. By compactness and maximality of the deciding rows,

    h forces K intersect F is nonempty

if and only if h is incompatible with every separation row for F. Indeed, a nonempty intersection fails exactly when some finite pair of fronts is disjoint. If a stronger condition forces such a separation, it is compatible with an old row deciding that front; the reverse implication is immediate from that row's decision.

Consider the assertion that there exist h and F such that h is a valid UM condition, F is closed nowhere dense, and h is incompatible with every separation row for F. This is an analytic assertion in the single old row-code parameter. Tree validity, nowhere density, the front test, and incompatibility of two UM conditions are Borel. The universal quantification over the countable list of rows preserves Borelness before the existential real quantifiers for h and F.

The assertion is false in M by the hypothesis on K. Analytic absoluteness makes it false in W. Therefore no H_W condition can force an intersection with any W-coded closed nowhere-dense F. Since forcing decides the statement densely, H_W forces K disjoint from every such F.

This proves the full-head assertion. It also shows why this argument is specific to compact outputs: nonempty intersection with a fixed closed set is the complement of the union of finitely witnessed separation decisions.

## Transfer to the fixed countable head

Fix p in P and a W-coded closed nowhere-dense F. View p as a condition of H_W. The full-head assertion gives a separation row a_(n,j) compatible with p in H_W.

The bounded-head construction has the following verified property: if p in P and an original H-condition a are compatible in H_W, they have a common P-strengthening. To check it directly, take a common finite front at the larger freezing height. A sufficiently large one of the increasing preparatory compact sets contains both side bodies. Restrict that compact set to the common front. The resulting P-condition extends p and a.

Apply this property to the separation row. Below every p there is therefore a P-condition forcing K disjoint from F by a finite-front certificate. Hence P forces that disjointness. Doing this for each W-coded F proves that every point of K is Cohen over W. Each certificate is absolute in further extensions, as asserted.

This argument uses compatibility with an old row, not a complete embedding of P into H_W. The latter need not exist.

## Consequence for the long-gap endpoint problem

Use the saved actual iteration and its bounded-head comparison. The actual iteration is a full UM head, an arbitrarily long full-UM gap, and a countable trailing full-UM block J. The compressed head followed by J uses the same retained tree names. Let c be a specified full-support Cohen endpoint in this compressed forcing.

Suppose there is an old head name for a countable sequence (K_m:m<omega) such that each K_m is compact and consists entirely of M-Cohen reals, and the compressed forcing forces

    c belongs to the union of the K_m.

Then the original endpoint quotient in the actual long-gap iteration is Knaster.

Here is the reduction to the already checked construction. In the comparison, the long history V is Knaster and the remaining forcing over W=M[V] is P followed by the full recomputation of the countable block J. Each K_m consists persistently of W-Cohen reals by the compact-name theorem. The original membership statement persists through the M-complete comparison, so the actual same c is W-Cohen throughout this final block, with arbitrary terminal side conditions allowed.

Full support is retained separately. Every originally positive c-cylinder has a positive condition in the compressed head-block iteration. Its original head condition has a P-realization; over that realization the positive old block condition remains positive in the full recomputation of J. Thus each such cylinder is positive in every W-comparison block. Together with W-Cohen genericity, this makes the specified full Cohen algebra a complete subalgebra of the block.

The block P*J is classically sweet, since P is countably dense and J is countable. Its quotient by the specified Cohen algebra has a sigma-centered dense presentation, by the checked Claim 7.4 argument in `correlated_terminal_blocks.md`. Factoring the comparison first by c leaves the fixed history V, still Knaster after Cohen forcing, followed by this sigma-centered quotient. The comparison quotient is Knaster. The complete inclusion of the original endpoint quotient into it gives the stated conclusion. If the saved history V has a sigma-centered dense presentation, the same argument and projection of centered witnesses give that stronger conclusion as well.

The head compact may depend on the entire old head. It need not be the particular perfect tree supplied by a single old head Cohen real. This removes that restriction from the sufficient compact-supply criterion in `bounded_um_head_compression.md`.

The criterion does not cover all endpoints. For example, a Cohen real over the full head extension avoids every head-coded compact set consisting of M-Cohen reals: each such compact set is nowhere dense, because it omits the dense set of M-reals. Other saved arguments handle some endpoints outside this criterion. Neither this theorem nor their union is asserted to cover the arbitrary mixed case.

## Review status

The full-head analytic argument was supplied and checked by the endpoint investigator. The coordinator independently checked the analytic predicate, preservation of the compact code, bounded-head transfer, and the deduction through the existing long-gap comparison. No automated formal verification is claimed. The arbitrary mixed Cohen-factor property and the full consistency repair remain open.

After reading the completed note, the endpoint investigator independently confirmed its compact-code validity, the exact separation-row characterization of a forced nonempty intersection, analytic absoluteness, bounded-union transfer, and the long-gap quotient deduction. This review included the persistent interpretation of all branches of the compact code.
