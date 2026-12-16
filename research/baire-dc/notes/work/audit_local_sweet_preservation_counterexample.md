# Independent audit of the specialization counterexample

17 October 2026. Internal mathematical review.

Reviewed source: `work/local_sweet_preservation_counterexample.md`.

Frozen SHA256: `96E52DC07397D39470F392CE41CA43E75AED0BB9A55870F0B79191D785A04B1E`.

Verdict: the mathematical claims in Sections 1–5 pass, with the scope restrictions in Section 6. This is a counterexample to an abstract implication toward Knaster. It is not a counterexample for a complete Cohen factor of the pure full-Hechler iteration in the research question. This is a mathematical source review, not a formal proof check.

## 1. The promise cores are complete

The strict convention matters: the finite coloring lies below delta, while the promises are indexed by nodes on level delta. A promise at (t,n) excludes n only from strict predecessors of t. It does not require a particular color at t.

For a valid finite pair (f,F), assign each promised color to a descendant of its level-delta node. For one boundary node, distinct promised colors can occupy distinct points on a branch. For different boundary nodes, the entire cones are incomparable. The validity requirement excludes all conflicts with the old coloring below delta. This gives a finite specializing condition below the displayed Boolean image, so that image is positive.

Two pairs have compatible images exactly when their union is valid. Every possible failure of validity gives an actual Boolean contradiction. Conversely the preceding finite realization works for a valid union. Thus both directions of incompatibility are checked; positivity alone would not suffice.

For an arbitrary specializing condition p, its reduction retains p below delta and replaces each colored node at or above delta by the corresponding boundary promise. A strengthening of this reduction has no color conflict with p: every possible cross-level conflict is forbidden by a captured promise. For each remaining promise, an existing node with that color at or above its boundary node already witnesses it. If none exists, there is neither a same-colored ancestor nor a same-colored descendant, so assigning that color to a fresh high descendant is valid. New assignments cannot spoil other promises, by the same-level cone separation. This verifies simultaneous realization over p, rather than only realization in isolation.

These reductions imply predensity of every core maximal antichain in the ambient forcing. Together with incompatibility reflection, they give the claimed complete embedding after separative completion.

The core is countable. It is atomless because an unused node below delta can receive either of two colors omitted from all finite current requirements. Hence its completion is Cohen. Finally, ccc gives countable antichain representations of any countable Boolean family. A single level above all their finite supports places every representing condition in one core; completeness captures the joins. This proves the stated Boolean-family capture, not merely capture of individual real names.

The cited prior construction is correctly attributed to [Switzer, Definition 3.4, Lemma 3.5 and Corollary 3.8](https://arxiv.org/pdf/2203.04186). The source note does not claim this factorization as a new theorem.

## 2. Non-Knaster and the cited preservation profile

The nowhere-Knaster witness works below every finite p. Choose a color outside the range of p and assign it separately to each eligible tree node. Two such extensions are compatible only if their new nodes are incomparable. An uncountable linked family would therefore be an uncountable antichain of the Suslin tree. Every nonzero Boolean cone contains a finite specializing condition, so the conclusion passes to all Boolean cones.

I checked [Chodounsky and Zapletal's primary paper](https://people.clas.ufl.edu/zapletal/files/axiomy3.pdf). Corollary 3.3 covers this exact finite specialization forcing. The source's cited Theorem 2.3, Theorem 2.8, Corollary 2.9, the discussion following Corollary 2.6, and Theorem 6.2 support the stated anticlique, approximation, branch, gap, and iteration assertions. Theorem 2.1 supplies the sigma-centered input. No claim about arbitrary Cohen quotients inheriting Y-ccc is used.

The cylinder reduction from finite arity to omega arity preserves the relevant anticliques. For finite powers of P(T), the disjoint finite forest has no omega_1 branch, so its specialization forcing is ccc. Equivalently, the source's successive-forcing argument applies. The explicit product antichain with tree forcing also checks in both cases of comparable and incomparable nodes.

## 3. The short times long analogue

If E is complete in a countable-dense F, the surviving ground dense conditions give a countable dense quotient F/G_E. For any surviving Boolean condition, maximal-antichain refinement selects such a surviving dense condition below it. Thus the quotient is sigma-centered. Its old witnesses continue to work for that fixed poset in further extensions.

The two-core amalgam is countable-dense because, over its countable-dense Cohen edge, it is a product of two countable-dense quotients. Its quotients over the individual cores are countable-dense as well. The old long quotient remains ccc after this sigma-centered forcing. Multiplying it by the fixed countable-dense short quotient is therefore ccc. This verifies the source's analogue without identifying it with a terminal-Hechler quotient.

## 4. The total sigma-centered example

I checked [Goldstern, Kellner, Mejia and Shelah, Lemma 4.2(2) and (6)](https://shelah.logic.at/files/179729/1166.pdf). The former supplies a Suslin tree after one Cohen real; the latter gives the small-forcing sigma-centered consequence of MA_{omega_1} used in the source.

With the tree presented on a fixed ground carrier of size omega_1, deciding the finite specializing function gives a dense set of size omega_1 in C*P(T). Applying MA_{omega_1} in the original ground model therefore proves sigma-centeredness of the total forcing. The specified Cohen quotient is still the specializing forcing computed in the Cohen extension.

For local Cohen capture of the total algebra, ccc of the first Cohen forcing bounds the countably many named node heights by one ground countable ordinal. A retained Cohen condition forces its finite coloring into the corresponding core. Totalizing by the empty condition away from that retained Cohen condition handles the name's global validity. The core iteration has a countable dense set: choose a name enumerating the second countable poset and decide the finite enumeration index. The complete first Cohen factor makes its completion atomless. Thus this argument gives a complete Cohen core containing all specified Boolean values.

## 5. The full-Hechler enhancement

The finite-iteration argument for sigma-centeredness is valid after deciding each component's centered-cover index. A common first-coordinate refinement forces the finite second-coordinate family to have a lower bound. The local sweetness argument uses the separately reviewed full-Hechler capture theorem in `work/weaker_repair_invariant.md`, Theorem 2, with exactly its hypotheses. This audit treats that theorem as an explicit internal dependency, not as a new proof here.

Over the first Cohen factor, the quotient is P(T)*H_full. The cited Y-ccc iteration theorem supplies its preservation profile. Its first-stage complete subalgebra already fails Knaster, so the total quotient fails Knaster by reflection to complete subalgebras. This step does not assume that failure of Knaster survives arbitrary forcing.

The added finite-power argument is sound. The m-th power first forces with P(T)^m. Its remaining factors are the fixed Hechler posets of the respective coordinate models. Each fixed factor retains its centered cover by stems: a finite family with one stem has the maximum of its bounds in its own coordinate model. Their finite product is sigma-centered in the joint extension. Hence every finite power of P(T)*H_full is ccc. The last Hechler step also adds the asserted dominating real.

The resulting example has the advertised abstract properties and a non-Knaster specified Cohen quotient. No absorption into a pure full-Hechler iteration, universal Cohen-quotient theorem, or resolution of the unrestricted mixed case follows from this audit.
