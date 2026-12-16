# A terminal side outside the shared continuous-reading criterion

This note gives a concrete limitation of the continuous-side reduction in `arbitrary_endpoint_preservation_2026-11-12.md`. The construction takes place in the actual bounded-UM-head comparison. It does not give a non-Knaster quotient or an old endpoint trapped by the constructed side.

Let W contain the preparatory UM tree and let K_j be the increasing compact nowhere-dense sets used for the countable head forcing P. Set L equal to their union. Every original M-coded compact nowhere-dense set is contained in some K_j. In particular L contains the old eventually-zero reals and is dense. A P-condition is (n,K_j restricted to its specified nonempty n-front), ordered as in full UM. Let H_W be the full UM forcing of W.

Fix an old eventually-zero real r_infty. Choose a P-condition p_* whose side contains r_infty. In W choose distinct r_i outside L converging to r_infty, with all r_i inside the frozen-front cylinder of p_* containing r_infty. This is possible because L is meager. The set consisting of r_infty and the r_i is countable compact, hence nowhere dense.

## A new Cohen name for the bounded head

Write t for the head tree induced by P. For each i, P forces r_i not in t. Indeed, the side of any P-condition is contained in L and therefore omits r_i. Increasing its frozen height sufficiently excludes a prefix of r_i permanently.

Let e_i be the least positive length at which the prefix of r_i is absent from t. Define y(i) as the parity of e_i. These give a binary P-name in W.

The following finite freedom is useful. Suppose p is a P-condition whose frozen front contains the corresponding prefixes of r_i for i in a finite set A. One can prescribe arbitrarily the values y(i) for i in A below p. The compact side of p omits each r_i. Choose lengths d_i beyond the frozen height at which that side already misses r_i, with each d_i of the desired parity. Each r_i is isolated in the compact convergent sequence, so the lengths can also be chosen so that the omitted cylinder at r_i is disjoint from all other sequence points and from r_infty. Add an old eventually-zero branch which follows r_i through length d_i-1 and then takes the other successor. Choose these branches to avoid the other prescribed omitted cylinders. The old side and finitely many added branches are contained in a K_l. At a height N above all d_i, restrict K_l to the exact front of their union. The resulting bounded condition extends p and makes d_i the first omitted length of r_i for each selected i.

One can also retain front inclusion for every unselected r_j whose prefix was in the old front. Before taking the final K_l, add old eventually-zero witnesses for all their length-N prefixes. There are only finitely many such prefixes, and none is in a prescribed omitted cylinder. Restrict at N to the resulting finite front. Thus this extra requirement does not alter the assigned exit parities.

Below p_*, y is Cohen over W. For any p extending p_*, the side still contains r_infty. Since r_i tends to r_infty, its frozen front contains every r_i-prefix for all sufficiently large i. Choose I beyond all exceptional indices. The exceptional y-bits are already fixed by that front. Use finite freedom to decide the remaining bits below I while retaining front inclusion for every r_i with i at least I. Let s be the decided word. Given an open dense set of Cohen words, choose a word v extending s in that set. A further finite-freedom extension decides the remaining bits of v. Thus every dense open set can be met. At p_* no initial bit is forced, so every finite y-word has positive support.

For the separation result below, only the displayed finite freedom is needed. The Cohen assertion is an additional description of the singleton side.

## Failure of local reduction through an old head name

Below no P-condition p extending p_* can the singleton {y} be enlarged into a shared continuous compact nowhere-dense reading through an old head name. More explicitly, the following data cannot coexist.

* z is an M-name for a real under the original full UM head.
* D has a W-coded Borel presentation and f has a W-coded Borel graph, is continuous relative to D, and takes nonempty compact nowhere-dense values. The codes have their usual interpretations in forcing extensions.
* Both P below p and H_W below the same p force z in D.
* P below p forces y in f(z).

The assertion also includes a countable tuple of old head names, coded as one real. It extends to another specified coding class only if failure of the finite-neighbourhood certificate used below is analytic and its emptiness is therefore absolute. Continuity may be required just at the generic points, provided it supplies the same relative finite-neighbourhood certificates.

To prove the assertion, choose I so that every r_i with i at least I lies in an allowed frozen-front cylinder of p. Enlarge p's side in full H_W by the compact tail

    R = {r_infty} union {r_i : i at least I}.

The finitely many r_i with i less than I lie outside this enlarged side. Increase the height until their first omitted prefixes are fixed. Let s be the resulting length-I word of exit parities. Realize that same finite front by a bounded condition p_0 extending p: choose finitely many old eventually-zero witnesses for its nodes, put these and p's side into a sufficiently large K_l, and restrict to the chosen front. In H_W let h have this front and side equal to the side of p_0 union R. Thus h extends p_0 and p, contains every r_i with i at least I, and fixes the initial parity word s for the earlier points.

Suppose a full H_W-extension h' of h decides a finite prefix u of the old name z. Choose an old deciding-row condition a compatible with h' which forces that prefix. Since h' contains R, the frozen front of a contains all the corresponding prefixes from R. The same is true for p_0. Use their simultaneous full compatibility to form a bounded common extension b with a frozen front still containing the prefixes of every point of R. Its side is contained in L. Consequently, for every finite word v extending s, the finite-freedom construction gives a P-extension of b forcing both u to be a prefix of z and v to be a prefix of y.

Now apply this to the alleged reading f. In a full H_W-extension below h, compact nowhere density supplies a finite v extending s with its cylinder disjoint from f(z). Relative continuity supplies a finite prefix u of z such that f(z') misses that cylinder for every z' in D extending u. For the standard codes under consideration this finite-neighbourhood assertion is absolute: its failure is analytic nonemptiness of the coded relation. Strengthen the full condition to decide u and v. The preceding paragraph supplies a P-extension of p_0 forcing z to extend u and y to extend v. It also forces z in D and y in f(z), contradicting the neighbourhood certificate.

This proves that the new terminal condition (p_*,0,{y}) has no strengthening obtained by the local continuous compact enlargements in the preceding note. The obstruction persists even when one chooses an arbitrary old head real-name as the input to the continuous reading.

There is a further consequence. For every specified old head Cohen factor x, no P-cone below p_* forces y to belong to W[x]. Otherwise refine to a fixed W-coded Borel reading y=g(x). A Borel function is continuous on a comeager G_delta domain after restricting its domain. Both full H_W and P force this same old x to be Cohen over W, so both force x into that domain. The continuous singleton reading f(x)={g(x)} then contradicts the proved separation. Thus the preserved old head Cohen factors are not cofinal for real names in the countably dense replacement, even though y itself is Cohen over W.

## Consequence for the proposed proof

Arbitrary terminal singleton sides in P followed by full UM already exceed the shared continuous-reading criterion. In particular one cannot finish the arbitrary endpoint theorem by claiming that those readings are dense among terminal conditions. The original Cohen endpoint rows could still remain predense against this singleton side by another argument. Constructing an old endpoint and a W-closed nowhere-dense output set that this side forces it to meet remains a separate problem.
