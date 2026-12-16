# Smoothings, cut orbits and Vaught’s conjecture

**Cumulative research record · original working sources and a reconstructed guide through v1.3.0**

[Paper](../../smoothings-and-vaught/manuscript/smoothings-and-vaught.pdf) · [TeX](../../smoothings-and-vaught/manuscript/smoothings-and-vaught.tex) · [Scope SV1–SV7](../../smoothings-and-vaught/PROJECT.md) · [Proof dependencies](../../smoothings-and-vaught/verification/CLAIMS.md) · [Findings and revisions](../../smoothings-and-vaught/verification/FINDINGS.md)

[The motivating question](https://mathoverflow.net/questions/474243) asks whether the number of smooth structures on a connected manifold must be countable or continuum. Fix the **underlying topological space**. Count all maximal smooth atlases up to diffeomorphism. A diffeomorphism can change the marking, act at infinity and reverse orientation. Classifying only smoothings with a fixed marking would give a different problem.

The paper proposes, for each $n\ge 11$, a simply connected one-ended open subset of $\mathbb R^n$ with exactly $\aleph_1$ diffeomorphism types. Failure of CH makes this strictly intermediate. Under CH a second distinction survives. A Cantor family of atlas codes meets all types, but there is no Cantor family of pairwise inequivalent codes. The latter property is called *thinness*.

This retrospective follows the argument through the [original working sources](notes/PROVENANCE.md), the five published versions and their linked checks. The [version ledger](../../smoothings-and-vaught/verification/FINDINGS.md#version-bindings) identifies the manuscript snapshots by digest. The [release record](../../smoothings-and-vaught/verification/RELEASE.md) separates the author verification of v1.3.0 from reviews of earlier texts.

## Guide to the working archive

The six intermediate manuscripts below and the five published versions in the [release table](#versions-evidence-and-next-checks) cover D0 through D10. The working sources keep their earlier notation and claims. When a proof changed, refer to the later corrections before using it.

| File or group | What to compare |
| --- | --- |
| [D0](notes/drafts/D0.tex), [D1](notes/drafts/D1.tex), [D2](notes/drafts/D2.tex) | The first bound was 48. D1 changed the telescope and branch argument. D2 gives the dimension-44 spectrum. Compare D2 to the effective construction added in the first public release D3. |
| [D5](notes/drafts/D5.tex), [D6](notes/drafts/D6.tex) | After the AMS edition D4, Appendix A expands the analysis of finite matches and surviving representatives. Compare the clauses on eventual merging to [F15–F18](../../smoothings-and-vaught/verification/FINDINGS.md#f15-reconstructing-a-branch-from-its-limit-diagram). Both drafts still use the old stabilization. |
| [D7](notes/drafts/D7.tex), [dimension-eleven construction](notes/dimension-11/) | D7 is the first complete two-piece candidate. Fourteen TeX fragments record replacements in the previous proof. They depend on the surrounding manuscript. Read the [geometry](notes/dimension-11/geom.tex), [diagonal](notes/dimension-11/diag.tex), [first](notes/dimension-11/lift1.tex) and [second](notes/dimension-11/lift2.tex) lifting fragments, then compare D8 and the correction of the attaching maps in D9. |
| [Component proofs](notes/dimension-11/d13.md), [matching the boundary](notes/dimension-11/d45.md), [varying the smoothing](notes/dimension-11/d7.md), [effective details](notes/dimension-11/d9extra.md) | These working arguments have their own section numbers. The [provenance note](notes/PROVENANCE.md#how-the-working-pieces-fit) gives the fragment order. The released [supplementary proofs](../../smoothings-and-vaught/verification/DETAILS.md) contain both retained and revised arguments. |
| [Fixed-tree note](notes/arguments/afk-branch-orbits.tex) | This shortcut fixes the unmarked structure before choosing the system to represent. It depends on a separate first-order preprint. Compare C49 before treating it as an input. |
| [Comparison of §5.1](notes/arguments/comparison-section-5-1.tex) | This post-D9 note compares the proof by relative tangential equivalence to an alternative using a proper spine. D10 retains the relative theorem. [F35](../../smoothings-and-vaught/verification/FINDINGS.md#f35-the-alternative-argument-for-the-order-piece) identifies the separate audit being discussed. |
| [Thinness note](notes/arguments/thinness-of-smoothings.tex) | Starting with D9, it asks which families distinguish types under CH and which conclusions hold for every probability. Compare the general statements to the particular product law in D10. |
| [D2 Lean interface](notes/formal-history/Spectrum.lean) | The theorem `Smoothings.spectrum` asks for existence of a sentence with the required properties. The later [release interface](../../smoothings-and-vaught/formal/Spectrum.lean) also identifies the particular sentence and model conditions for Appendix C. The historical file requires the upstream proof environment. |

**Source integrity.** D0, D2, D5 and D6 survived as files. D1 was recovered from source blocks with an overlapping working copy. D7 was reassembled from D6, the replacement fragments and the matching bibliography from D8. All six match the earlier published TeX hashes. The recovered Lean interface matches the digest recorded in F12. In the fixed-tree note the working revision identifier was replaced with its public name D6. This is a bibliographical edit. No mathematical text was changed in that substitution.

Verify the [archive manifest](notes/SHA256SUMS) with `sha256sum -c SHA256SUMS` in `research/smoothings-and-vaught/notes/`. Its SHA-256 is `f7532568464d492855ca93bb2bcdeeaa7192c437577730963de37c4420fe784a`. Compare bytes before normalizing any text. D0 and D1 both contain mixed line endings.

**Historical references.** The three relative links in the opening of [d13.md](notes/dimension-11/d13.md) assume its original location alongside the verification files. They are preserved in the source. For the first released dimension-eleven version use the [D8 manuscript](https://github.com/elliotglazer/astra-6-3-math/blob/smoothings-and-vaught-v1.2.0/smoothings-and-vaught/manuscript/smoothings-and-vaught.pdf), [D8 claims](https://github.com/elliotglazer/astra-6-3-math/blob/smoothings-and-vaught-v1.2.0/smoothings-and-vaught/verification/CLAIMS.md) and [D8 sources](https://github.com/elliotglazer/astra-6-3-math/blob/smoothings-and-vaught-v1.2.0/smoothings-and-vaught/verification/SOURCES.md). The historical Lean file’s README reference points to the formal supplement. The [current formal README](../../smoothings-and-vaught/formal/README.md) describes the later interface.

The source archive omits historical PDF builds, individual typesetting passes, the separate §5.1 audit, independent expansions of Appendix A, private exchanges and third-party publications. It preserves a sequence of mathematical texts without claiming a continuous history of discovery.

## The two directions of the problem

For a general second-countable Hausdorff manifold without boundary, present each smoothing by a countable chart family with witnesses for smooth transitions. Countable choice enters when passing **from** a maximal atlas to such a family, by taking chart restrictions on a countable basis. With the compact tests of §7, validity is a $G_\delta$ condition. A homeomorphism, its inverse and the transition witnesses for comparing two atlases form existential data. Thus diffeomorphism on the codes is analytic. The perfect-set dichotomy used for analytic equivalence relations gives at most $\aleph_1$ classes or a Cantor antichain. This leaves just one possible strictly intermediate cardinal.

To reach it, one must produce many smoothings, control their identifications under every diffeomorphism and show that the list exhausts all possibilities. The transfer theorem addresses this stronger problem. Start with a countable structure $A$ in a countable finitary language. One distinguished sort $I$ is linearly ordered. Write $G$ for the induced action of $\operatorname{Aut}(A)$ on $I$. Theorem 2 proposes to realize **the orbits of all final segments of $I$** as the full smoothing quotient. Empty and full segments and cuts at nonrealized gaps all count.

### From functionals to cuts

Use the direct sum and its flag

$$
 V=\bigoplus_{b\in I\times\mathbb N}\mathbb F_7 e_b,\qquad
 V_t=\bigoplus_{\ell(b)\le t}\mathbb F_7 e_b,\qquad \ell(t,k)=t .
$$

The algebraic dual is the full product. An arbitrary linear functional $\lambda$ gives the final segment $U_\lambda=\{t:\lambda|_{V_t}\ne 0\}$. Conversely set $\chi_U(e_b)=1$ if $\ell(b)\in U$, and zero otherwise. This gives back $U$ even if there is no least level in it.

Here is the orbit calculation. Set $a_b=\lambda(e_b)$. Replace each basis vector with $a_b\ne0$ by $a_b^{-1}e_b$. For $a_b=0$ with $\ell(b)\in U_\lambda$, choose $c$ with $\ell(c)\le\ell(b)$ and $a_c\ne0$, and send $e_b$ to $e_b+a_c^{-1}e_c$. Keep the remaining vectors fixed. The correction columns use only vectors that are themselves rescaled. Inversion therefore takes finite sums on every column, even when a row occurs infinitely often. The map and its inverse preserve each flag member, and the new functional is $\chi_{U_\lambda}$. Allowing the level permutations from $G$ now gives precisely the desired orbit relation.

This explains two choices that affect the geometry. Restricting to finite support in the dual would miss cuts. Providing only one generator per level would make some modular basis changes impossible to realize integrally. Even for one level an integral invertible one-by-one matrix reduces only to $\pm1$ modulo seven. Spare columns permit determinant corrections in finite extensions.

## How the dimension changed

[Findings F03 and F06](../../smoothings-and-vaught/verification/FINDINGS.md#f06-rank-gluing-and-the-improved-dimension) describe the first two bounds. The eleven-dimensional telescope in draft D0 led to $n\ge48$. Removing the prism interiors over top simplices after their first occurrence lowered the necessary dimensions to 21 for the base and 23 for the extra rank. The retraction argument took place on finite truncations. This route to 44 needed a finite-rank triviality check and control at infinity. Simply lowering the rank in that argument would lose its hypotheses.

The construction in D7, first released in D8, separates the two jobs.

* On the **order side**, encode relations as incidences with distinct positions and recover the colors by the number of attached triangles. The old vertices have infinite degree. This makes the induced action on $I$ exactly $G$. A four-dimensional complex records the resulting graph and the flags. Its relative thickening can be handled in dimension eleven.
* On the **torsion side**, a degree-seven attaching map in a six-dimensional handlebody places torsion in degree two. Crossing with a five-sphere produces the required seventh homology. The two pieces meet along an open ten-manifold. The glued space has an eight-dimensional CW model $X$ with $H_7(X;\mathbb Z)=V$ and $H_8(X;\mathbb Z)=0$.

The integral homology diagonal constrains arbitrary self-equivalences. Its squares detect vertex axes, incidence subgroups recover edges after quotienting out vertex combinations, and the torsion terms detect the subspaces $V_t$. Projecting only to the free part would forget the flag. The possible global sign from the five-sphere preserves every $V_t$.

The reverse inclusion in the group calculation takes the bulk of §§4–5. Three checks in [D2–D4 of the supplementary arguments](../../smoothings-and-vaught/verification/DETAILS.md) are especially useful when replaying it.

1. **An elementary addition must move the marked sphere correctly.** The central attaching circle and the rim of a parallel disc are different. Fixing a parallel alone gives no extension by the identity on the handle. D9 explicitly inserts the connecting annulus and uses radial compression to fix a germ on the entire original attaching tube. The sum can then be read after surgery. [F27–F28](../../smoothings-and-vaught/verification/FINDINGS.md#f27-the-rim-of-the-two-handle) record the objections to D8 and the revised relative comparison.
2. **Infinite changes must give inverse homeomorphisms.** Schedule extensions alternately on source and target. Protect growing compact sets on both sides, with the inverse step expressed in the changed basis. Local stabilization of the maps and their inverses does the topological work. Agreement on growing finite lists of homology generators alone would only certify the algebra.
3. **The two restrictions must glue.** On the order piece the spine satisfies $4<11/2$. Applying the relative realization argument directly to the glued eight-dimensional model would exceed its range. The integral boundary actions are matched, the orientation adjusted and the remaining discrepancy treated by a proper track of the core. The normal correction uses $\pi_2 SO(7)=0$. A boundary concordance across an inserted cylinder is sufficient.

### Why the list exhausts all smoothings

The ordinary integral group $H^8(X;\mathbb Z)$ is $\operatorname{Ext}(V,\mathbb Z)$ by universal coefficients. Using the resolution with diagonal seven, or the connecting map for $\mathbb Z\subset\mathbb Q$, identifies it naturally with $\operatorname{Hom}(V,\mathbb F_7)$. Pullback acts by precomposition.

The smoothing classification in [S07](../../smoothings-and-vaught/verification/SOURCES.md) and the coordinate trivialization reduce concordance to maps into the stable smoothing fiber. After collapsing the lower part of the CW model, one tests on a wedge of degree-seven Moore spaces in degree seven. At one summand multiplication by seven has kernel of size seven on the cyclic group of order 28 and is invertible on the degree-eight group of order two. The seven lifts have distinct second Pontryagin classes because the coefficient $\pm6$ is a unit modulo seven. [Claims C15–C24](../../smoothings-and-vaught/verification/CLAIMS.md) check the discarded part, the infinite wedge and the return to actual smoothings.

Now two smoothings in the same cut orbit can be compared by the constructed homeomorphism. Its pullback matches $p_2$, hence the concordance class, giving a diffeomorphism. Conversely a diffeomorphism respects the diagonal and $p_2$, so cannot identify different cut orbits. In higher dimensions the model is crossed with $\mathbb R^{n-11}$ and the classification is applied to the entire product. This last step covers smoothings of the product that were never presented as products.

## Producing the exceptional order

The infinitary input **V** asserts the existence of a countable relational language and a single $L_{\omega_1,\omega}$ sentence with no finite models, exactly $\aleph_1$ isomorphism types on $\mathbb N$ and no perfect antichain. The [Lean interface](../../smoothings-and-vaught/formal/Spectrum.lean) links the Ackerman–Freer–Knight proof. It also identifies the specific stage-$\omega$ sentence and the model conditions used for effectiveness. For a strictly ZFC reading, the paper proves the implication from V, with the specified model-class input for the effective refinement. The [formal record](../../smoothings-and-vaught/formal/README.md) explains the scope of the linked proof. It supplies no formal check of the topology or of the intervening constructions.

The careful point is to get **one** countable structure with the required action. Appendix A develops a version of the path construction of Conant, Freitag, Harrison-Trainor and Terry.

1. A finite tuple of a model gives a truth table for the chosen subformulas. Uncountably many tables would permit Cantor selection with continuous model witnesses. Each fixed countable model realizes just countably many such tables. Thinning to avoid cross-realization would give a perfect antichain, contrary to V. Thus the supply of labels is countable.
2. Organize the labels in finite diagrams with bounded witness requests. Increasing distance to the top eventually enforces every applicable existential request. Joins let witnesses be read together with their parameters. Directed unions recover models. Alternating extensions lift isomorphisms of the models.
3. Amalgamate finite closed configurations into a countable tree. Descending ranks prevent persistent unboundedness along a branch. Eventual stabilization and merging identify the survivors. To lift an isomorphism one must match these surviving diagrams while extending the old finite match. [F15](../../smoothings-and-vaught/verification/FINDINGS.md#f15-reconstructing-a-branch-from-its-limit-diagram) and C07–C08 explain why one sufficiently late level accommodates the finite constraints. Every infinite diagram occurs and finite diagrams supply at most countably many additional types.
4. Replace children by a densely colored rational order. Each branch determines a cut by nested cones straddling it. Cuts that stop at a node, or are improper, add at most countably many orbits. The branch orbits therefore give exactly the desired cardinal.

The converse test in C26 adds a final-segment predicate to a Scott description of the reduct. It explains why the infinitary input matters. The separate first-order shortcut in C49 is optional. For the other cardinals one can use rigid examples immediately. An ordered sort of $m-1$ points yields $m$ cuts including both endpoints, $\mathbb N$ yields countably many and naming every rational gives continuum many. The empty sort gives one type.

## A check invisible to cardinal arithmetic

On locally finite regions the seven local choices give a continuous family of atlas codes indexed by the product of seven-element fields. To go back, compare an arbitrary atlas to a family member. Naturality of the marked characteristic class makes each coordinate independent of the comparison. Each of its seven values has an analytic witness test, and the union of the other six gives the complement. This proves Borel recovery without choosing the comparison diffeomorphisms simultaneously.

For the special example, a Cantor antichain would now transfer through the cuts and the Borel branch decoding to a forbidden antichain of models. Silver’s dichotomy excludes coanalyticity even on the compact family meeting every class. Individual classes remain Borel. Appendix B explains why an atomless distribution across types would make the equivalence relation product null and lead by fusion to a Cantor antichain. Thus for each probability on codes countably many types have conull union. The list can depend on the probability. Relative category gives a Cantor subset of one type in every nonempty perfect set. Every partial transversal is perfectly meager and null for every atomless Borel probability.

The uniform product law illustrates the difference between meeting all classes and measuring them. The chance that the first $m$ root coordinates vanish is $7^{-m}$. Almost surely the cut is full, yet the exceptional closed family meets all remaining types. The rigid $1+\mathbb Q$ example admits the same concentration for the uniform law and also admits a different law giving each type measure zero.

## Versions, evidence and next checks

Each link goes to a frozen release. The fingerprints identify the PDF, not the separate TeX or computational inputs. The [historical findings](../../smoothings-and-vaught/verification/FINDINGS.md) also identify D0–D2 and D5–D7. There D-numbers refer to manuscripts. In the supplementary proofs they refer to sections.

| Package | Main change | SHA-256 of the released PDF |
| --- | --- | --- |
| [D3 · v1.0.0](https://github.com/elliotglazer/astra-6-3-math/tree/smoothings-and-vaught-v1.0.0/smoothings-and-vaught) | First public dimension-44 proof | `81d24fd910b4e4b8879959e2f1fd1a256dd0b4890e0fe68971a981144c2324e7` |
| [D4 · v1.1.0](https://github.com/elliotglazer/astra-6-3-math/tree/smoothings-and-vaught-v1.1.0/smoothings-and-vaught) | Standalone AMS version, same bound | `6265d3fd9763f0e9c07df419d3c8376a2c2d87b32d93066233bc7a72a7c37b42` |
| [D8 · v1.2.0](https://github.com/elliotglazer/astra-6-3-math/tree/smoothings-and-vaught-v1.2.0/smoothings-and-vaught) | Separate order and torsion pieces, dimension 11 | `3365eb55cd22c8569ff058b0e76dc6b97e6615003081e61fec0bff7b1c4ac897` |
| [D9 · v1.2.1](https://github.com/elliotglazer/astra-6-3-math/tree/smoothings-and-vaught-v1.2.1/smoothings-and-vaught) | Relative markings, boundary, validity and effective checks | `0ce90160108381151ae0dbde85014ed1179c9503d2ec4be4b60b37e528c45345` |
| [D10 · v1.3.0](https://github.com/elliotglazer/astra-6-3-math/tree/smoothings-and-vaught-v1.3.0/smoothings-and-vaught) | Probability, category, dimension obstructions and choice | `7d27391b9bb0cb7d6e1acdeead4513ee3333e2d980b1a48776eea4faf7a5b33c` |

The [calculation record](../../smoothings-and-vaught/verification/COMPUTATIONS.md) describes independent checks with different scopes. From `smoothings-and-vaught/` run

```bash
python scripts/verify.py --negative-test
python scripts/flags.py
python scripts/balls.py --self-test
python scripts/test_balls.py
```

The first checks package integrity and damage detection. Finite flag examples exercise the algebra. The distance programs start with a finite list of local zero faces. Appendix C supplies the earlier steps from decidable finite records to the computable order and the rational piecewise linear descriptions on unit cubes. With squared distance $d^2$ to the closed complement and positive radius $r$, the open ball fits when $r^2\le d^2$ and the closed ball when $r^2<d^2$. Tangency and very large exact rationals are useful regression tests. These checks cannot establish termination of the full construction.

For the Lean replay, inspect the [lock](../../smoothings-and-vaught/formal/proof-lock.json) and follow E1 of the calculation record in an isolated checkout. Compare the exported theorem and controls with the [recorded run](../../smoothings-and-vaught/verification/lean-result.txt). For the topology, an independent audit should follow the two boundary maps through C44–C47, then check the fiber calculation and every infinite-wedge step in C15–C24. The review of the dimension-44 construction cannot answer these questions for the later proof.

**Open dimension question.** The paper puts the first possible uncountable thin quotient for a simply connected Euclidean open set between 5 and 11. The lower argument in dimension four uses a Cantor antichain obtained via Gompf end sums. Its extension beyond Euclidean open sets requires the embedding assumptions of Appendix B. Retaining the particular seventh-homology torsion forces dimension at least 10. A useful test for any attempted reduction to 10 is to identify which replacement for the five-dimensional isotopy and the free coordinates still yields the relative attaching maps and a boundary concordance.

This historical guide adds no independent review verdict or fresh Lean replay.
