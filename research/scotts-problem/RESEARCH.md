# Scott’s problem through the joint release

**Research archive · 16 December 2026**  
[Version 3.0.0, 12 December](https://github.com/elliotglazer/astra-6-3-math/tree/scott-v3.0.0/scotts-problem) · [Paper](../../scotts-problem/paper/scott.pdf) · [Source](../../scotts-problem/paper/scott.tex) · [Claim inventory](../../scotts-problem/verification/Inventory.md) · [Findings](../../scotts-problem/verification/Findings.md)

A Scott set is a nonempty collection of reals closed downwards under Turing reducibility and under finite joins, containing a path through every infinite binary tree it codes. The standard system of a nonstandard model of Peano arithmetic consists of the reals read on the **standard** bit positions of codes in the model. Can every Scott set be obtained this way?

The joint paper gives two proposed relative independence proofs over ZFC. Its positive argument realizes every Scott set of size at most $\aleph_1$, hence every Scott set under CH. The negative arguments use **different** Scott sets in forcing extensions. A third theorem in ZFC concerns extending a **specified** model. The [project statement](../../scotts-problem/PROJECT.md) fixes these quantifiers. The release records an informal author check. External review and a machine-checked proof remain outstanding.

## How the question changed

### 1–6 November 2026 · Finite sets of random coordinates

The [November notebook](notes/scott_zfc_counterexample_goal_2026-11-01.md) asks whether a model of PA can code precisely the reals obtained from finitely many coordinates of a joint random extension. Theorem 66 gives a realization argument for a family built from an arithmetically closed ground Turing ideal of size at most $\aleph_1$. When the ideal consists of all ground reals, that size restriction leaves out grounds with larger continuum. Sections 104–110 explain why choosing one-variable types independently does not settle whether they admit compatible joint types in every finite arity.

The notebook predates both counterexamples in v3. Its status reports concern that stage of the investigation. The December constructions use different families and do not settle the full random case by themselves.

### 28 November 2026 · Controlling individual traces

The [first intersections draft](notes/standard_system_intersections_v1.tex) starts with a countable nonstandard model and uses a family of extensions indexed by sets of branches. An intersection law would give each coded real a least finite support. It lets one try to include specified reals while avoiding specified others. The [second](notes/standard_system_intersections_v2.tex), [third](notes/standard_system_intersections_v3.tex) and [fourth](notes/standard_system_intersections_v4.tex) versions preserve the successive formulations. In particular Theorem 10 of v4 uses a decoder. Generating a target from a hull and one further real leaves a serious question. Can the decoder be added while every trace stays inside the target? If it could always be added, Turing closure would finish the original problem.

### 10–11 December · Which failures would apply to every model?

The [one-real extension test](notes/scott-prescribed-target-one-real.md), [finite fusion construction](notes/scott-perfect-factor-fusion.md), [countable-overlap example](notes/scott-countable-overlap-amalgamation.md) and [local representations](notes/scott-rootless-amalgamation.md) study different parts of that question. Realizing compatible diagrams separately can give paths and finite joins. The outstanding step was to make the choices of representatives compatible across all diagrams.

A useful control was the [correlated Cohen tree](notes/scott-correlated-tree-realization.md). It gives a realizable system even though a proposed amenable ultrafilter is unavailable. [Sampling](notes/scott-branch-sampling-obstructions.md), [branch uniformization](notes/scott-tree-uniformization.md) and [row orbits](notes/scott-countable-row-orbits.md) test what could be inferred from a particular choice of coordinates. Failure of that method by itself cannot exclude an arbitrary realizing model. The [standard cut note](notes/scott-standard-cut-extension-2026-12-10.md) instead supplies a way to constrain comparisons in **any** model omitting the halting problem $0'$. The [coinitiality calculation](notes/scott-coinitial-diagonal.md) explains why synchronizing arbitrary predicates globally would overreach.

### 11 December · Two routes to global incompatibility

**Tournaments.** A sequence of orientations can be transitive eventually on every finite set, with different thresholds for different sets. A repair consists of linear orders on *all* the vertices agreeing eventually on each pair. The [first tournament manuscript, V1](notes/scott_tournaments_v1.tex) turns this distinction into a candidate obstruction. Its [audit, A1](notes/scott_tournaments_v1_audit_v1.md) is especially useful for tracing the route from the earlier constructions. Sections 5–7 isolate the converse, a fixed-model application and links back to the positive approaches. The [second manuscript, V2](notes/scott_tournaments_v2.tex) incorporates a smaller forcing and the revised invariants.

**Inner reals.** The [Cohen manuscript, X1](notes/scott_inner_reals_v1.tex) gives a separate obstruction for the reals of an inner model. Finite observation factors allow arithmetic closure. Their overlap can nevertheless prevent one global assignment of codes. X1 uses a category argument at the separation step. In the joint paper that step has a direct forcing proof. No separate working note for the two-automorphism simplification in v3 Lemma 7 is known. Its evidence here is the [joint manuscript](../../scotts-problem/paper/scott.tex) and finding C02. The [provenance note](../../scotts-problem/verification/Findings.md#provenance) describes related independent work. No outside manuscript is included here and no priority inference is intended.

## What the joint argument needs

| Target | Mechanism in the joint paper | Where to check |
|---|---|---|
| Positive direction | The feasibility tree tests finitely many prescriptions on a **single** argument. Its code comes from the old traces and finitely many earlier reals. A path preserves all finite restrictions. Each proper stage up to $\omega_1$ is countable. | Proposition 4, inventory P |
| Cohen counterexample | Over CH a ccc extension has continuum $\aleph_2$. There is an $X$ of that size with $\mathbb R^{L(X)}=X$ and no realizing model in the outer universe. Arithmetic closure puts $0'$ in $X$. | §§3–4 as located by C1–C6 and T1, especially Lemmas 5–9 |
| Tournament equivalence | For the set constructed from the given base and tournaments, repair, exact realization over the base and containment in a standard system omitting $0'$ are equivalent. | Lemmas 13–16, Proposition 14, §8, R3–R8 and T10 |
| Tournament counterexample | A ccc forcing of size $\aleph_2$ gives an $S$ omitting $0'$ of that size. Every standard system containing $S$ contains $0'$. CH in the ground gives the stated continuum. | §4, Lemma 12, R2, T10 and T2 |
| Fixed old model | A model and a realizable target of size $\aleph_1$ witness failure of an extension demand in ZFC. An elementary extension must keep exact old comparisons. A new realization may change them. | §9, R1 and T3 |

In the Cohen argument a pair of binary branches shares one row per sufficiently late level. A third branch eventually has a different prefix, so triple overlaps are finite. Each vertex sees a row real combined by XOR with a finite or cofinite mask. A difference cancels the shared row and gives an eventual parity and its stabilization threshold. If codes were chosen once per vertex, overspill on one **initial segment** of comparisons would constrain all standard common rows at once. The test bounds the row indices by the column and checks the threshold. Separate overspill for each row would fail to give this bound. The finite-support contradiction then splits according to whether the nonstandard part has coinitiality $\omega$, $\omega_1$ or larger. In the revised separation argument two translations each preserve the appropriate observation factor and have the **same image condition**, yet reverse the required parity. This excludes arbitrary choices of model codes. See C01–C03 in the findings.

For tournaments the base has a clock on apparent halts. A separator distinguishing true halts from the coinitial false positives would code $0'$. Applied to a single pair, the discrepancy test therefore forces eventual agreement in each direction. Linearity at any one round comes from a single model. There is no common threshold for all pairs in this argument. Conversely, the finite contexts give term traces directed under inclusion. A repair allows simultaneous realization of the contexts. The detailed construction depends on the finite Ramsey and word arguments and arithmetic coding in the [proof supplement](../../scotts-problem/verification/Foundations.md), F1–F6.

Three corrections matter when reading V1.

* **A01–A03.** Size blocks in increasing order of variables, eliminate in reverse, and fill unused slots on the representative before substitution. The arithmetic horizon predicate on bounded tables permits overspill without a truth predicate.
* **A04–A06.** The stronger assertion that arbitrary assignments to both children pull back to one parent is false. The required inclusion starts once the given finite context stabilizes. Choose a bit separately for each specification. Projection of the resulting traces is enough.
* **A07–A08.** A fresh four-cycle extends the four original forcing conditions directly. Extending an already amalgamated support would impose an extra transitivity requirement. For the fixed-model theorem the old orders must be kept exactly, even though the corresponding sequence on $\aleph_1$ vertices admits a repair if they may change.

## Review boundary and next checks

The [release record](../../scotts-problem/RELEASE.md) describes the 15-page build, visual comparison, negative hash control and the [file manifest](../../scotts-problem/SHA256SUMS). The [checker](../../scotts-problem/verification/check.py) verifies the package and optionally rebuilds it. These tests concern files and typesetting. The mathematical checks, including the packaging correction P02, are scoped to the hashes in the findings.

An independent check should first reconstruct Lemma 7 with an arbitrary finite extra support, then test Lemma 8 with countable coinitiality. On the other route, check Lemma 16 on repeated labels and a newly activated rank before using it in Theorem 10. Finally check that §9 uses only membership of discrepancy traces in the omitting ideal. The release leaves open what happens for the extension principle restricted to proper arithmetically closed targets. It also leaves separate the earlier arithmetically closed random candidates.

## Original documents and provenance

This archive collects 61 substantive mathematical sources and one zero-byte placeholder from three working collections, including the four originals in the release ledger. The narrative above is a retrospective guide. Exploratory lemmas, proposed strengthenings and earlier verdicts retain their original scope. Dates use the text where given and otherwise the saved file date, so they do not establish an order of discovery within a day. V1, A1, V2 and X1 match the original byte digests in [Findings](../../scotts-problem/verification/Findings.md#provenance). Blank record cells indicate additional working files. The tagged package has its own manifest.

The empty file [scott-uniformizer-descent.md](notes/scott-uniformizer-descent.md) is retained to document the surviving record. It contains no argument. The distinct [scott-tree-uniformization.md](notes/scott-tree-uniformization.md) is the substantive note on branch masks.

The 16 December supplement to `scott-v3.0.0` adds the November notebook exactly as recovered. Its cross-references to an earlier full standard systems manuscript use the original relative filenames. Its numbering passes from §60 to §62, with Theorem 61 under §60. No separate working note for the two-automorphism argument in Lemma 7 was recovered. The proof appears in the [released paper](../../scotts-problem/paper/scott.pdf).

Six copies have editorial changes only. Two attribution phrases were removed from the exponential integer part and standard cut notes. Three cross-directory links were made relative to this archive in the forest, prescribed-target and simultaneous-branch notes. The perfect-factor note now describes that location as the archive. The original hashes for those six are below. No missing conversations, external manuscripts or unseen intervening revisions have been reconstructed.

- scott-exponential-integer-part-with-traces.md had original SHA-256 `e580dff98cb937b2e832d618a7f41fb55a5ffeb5b4c7f3b44805b1d8a602ef7b`.
- scott-perfect-factor-fusion.md had original SHA-256 `96f55e0a504cbd8472092f6877c7ffa88242afaf8aa06888fa99040639ee5ecc`.
- scott-standard-cut-extension-2026-12-10.md had original SHA-256 `91fd0717a7ee3965394204e64196a5d059dbc70d70bbe3f2f409c41e24669345`.
- scott-correlated-forest-cardinalities.md had original SHA-256 `de54d47f845aa4adf5139d2223e486962c363446284dd1465dd00cf74260b499`.
- scott-prescribed-target-one-real.md had original SHA-256 `2b1893a916f31d0090725abf8990d21b2f7abf4125e5981e48fe57bcdb1c4136`.
- scott-simultaneous-branch-realizers.md had original SHA-256 `42e1520b85dbb1045efc48d6f37e2cb911aed2c19799fec8c7057619400fe147`.

### File index

| 2026 | Record | Document | Copy | SHA-256 of download |
|---|---|---|---|---|
| 11-01 |  | [scott_zfc_counterexample_goal_2026-11-01.md](notes/scott_zfc_counterexample_goal_2026-11-01.md) | original | `b5b6de7354586a17532afc7345fcba255a57400beb092c9146342e3457e7294c` |
| 11-28 |  | [standard_system_intersections_v1.tex](notes/standard_system_intersections_v1.tex) | original | `51884a76b7a9e778e4ab4fc7af7d37917d44bc6dc060c98200fc7772b140d4c4` |
| 11-28 |  | [standard_system_intersections_v2.tex](notes/standard_system_intersections_v2.tex) | original | `ad0ed7333f0d69c36e43465f917a46ce888eed0548cdbe95b020f665378f6b68` |
| 11-28 |  | [standard_system_intersections_v3.tex](notes/standard_system_intersections_v3.tex) | original | `bf8c910369e15cd2accd35e5764a166e34bd378d9e16967b7176d29b8183539c` |
| 11-28 |  | [standard_system_intersections_v4.tex](notes/standard_system_intersections_v4.tex) | original | `337d2a61dcb9e399ef876f8f46ad079579f175ad722014db30e0f6b5e12503e5` |
| 12-10 |  | [scott-admissible-height-split.md](notes/scott-admissible-height-split.md) | original | `199b685915cfba18e2f6921589fb9ebb1f3aeb3af9eeca53c2043831eb696927` |
| 12-10 |  | [scott-amalgam-spectrum.md](notes/scott-amalgam-spectrum.md) | original | `64b6ed199b84b1f5a86cfc783ec89b17c86d304d17fdcbcdba72d749b60050d6` |
| 12-10 |  | [scott-atomic-coordinate-reduction.md](notes/scott-atomic-coordinate-reduction.md) | original | `81539edfcee0ea361162e982b363d03f799b0b38395455eec10a18c8dd2a65e9` |
| 12-10 |  | [scott-bounded-extension.md](notes/scott-bounded-extension.md) | original | `5b31b6095aa434a2c6a623f9e5a9e8d366c46735bb53ed04042cdf48f0ed9be7` |
| 12-10 |  | [scott-closed-subfamilies.md](notes/scott-closed-subfamilies.md) | original | `4f13372e9f00214c2547920c78f277c612357a2a1d924145fd05d70e6fe459e0` |
| 12-10 |  | [scott-cohen-coordinate-functor.md](notes/scott-cohen-coordinate-functor.md) | original | `366c594f348e60c692f66755ceff41198414b8e3aea996fd463c15fbec55fa70` |
| 12-10 |  | [scott-cohen-intermediate-ideals.md](notes/scott-cohen-intermediate-ideals.md) | original | `e20ac1ac3e28e6c97ba9ab557f568d42ec02c23a4c28a5e3c84e6493a8dab6d0` |
| 12-10 |  | [scott-cohen-jump-obstruction.md](notes/scott-cohen-jump-obstruction.md) | original | `8e484e41ec2802dc656819f32a51971cbda08f3430d4b28aeb40318cbd54a002` |
| 12-10 |  | [scott-cohen-unbounded-dnr.md](notes/scott-cohen-unbounded-dnr.md) | original | `fe682461f15feee83c3a92500eb59004fcfe3fb1aed0ac0dc735eeb252893e6b` |
| 12-10 |  | [scott-coherent-inner-model-ultrafilters.md](notes/scott-coherent-inner-model-ultrafilters.md) | original | `11a722e8e51c7011c1bb59bdd3f40247d6bf429fd8c3a2ad28e92a5e43cbb593` |
| 12-10 |  | [scott-compact-trace-descent.md](notes/scott-compact-trace-descent.md) | original | `51884a81e1776c3539948f5817defa01d460bb6ea08cac309f4229e5a44e8206` |
| 12-10 |  | [scott-countable-overlap-amalgamation.md](notes/scott-countable-overlap-amalgamation.md) | original | `a60e4b2432ce2478c410dc51146e28bf590578ee054833a6d4438c0571d40209` |
| 12-10 |  | [scott-cyclic-cohen-ultrafilters.md](notes/scott-cyclic-cohen-ultrafilters.md) | original | `2ee6d110d9dbeb0cffd02e61cb17e01d0b61b1684b907ca272c5b620b2d007d2` |
| 12-10 |  | [scott-exponential-integer-part-with-traces.md](notes/scott-exponential-integer-part-with-traces.md) | edited | `43995e0d113c04e0378f2e04f74207be3205aecd38f8a02179e21ab8f52f8108` |
| 12-10 |  | [scott-full-ultraproduct.md](notes/scott-full-ultraproduct.md) | original | `677efefd4774e099136fb4a8eafe6603a7801ae50b35e6596d0fcf8fc8af7c64` |
| 12-10 |  | [scott-local-perfect-forcing.md](notes/scott-local-perfect-forcing.md) | original | `7440f76068f77e8f670448617d629cfcff0d421446de13eff7876a5de7dfb413` |
| 12-10 |  | [scott-merging-factors.md](notes/scott-merging-factors.md) | original | `2edd71baa1689a1fe24da87acde72a7e6d8025f40549583fcda72cdcdff6b52e` |
| 12-10 |  | [scott-mixed-ground-product.md](notes/scott-mixed-ground-product.md) | original | `cdc4e148f8f925f5fafa1fd8db4db51099f310175bc26781359fc3123115319f` |
| 12-10 |  | [scott-one-generator-overlap-spectrum.md](notes/scott-one-generator-overlap-spectrum.md) | original | `18608efe6600f73a5b9eaed95d500f4f36a5d631a3cb9f628704344a6093e795` |
| 12-10 |  | [scott-open-induction-four-squares.md](notes/scott-open-induction-four-squares.md) | original | `db48645ba023d747bc7c51319fdeaa26dd1532a06e7783cab362a035a623a71b` |
| 12-10 |  | [scott-oracle-bounds-for-random-traces.md](notes/scott-oracle-bounds-for-random-traces.md) | original | `c5ddb41e9e52da09d12cb149733531996c51f2069583f80e556f53b8c1ae69e5` |
| 12-10 |  | [scott-perfect-factor-fusion.md](notes/scott-perfect-factor-fusion.md) | edited | `cb8423e20163e77d55720ce99ee6a974515a208e492e8662da080263126a5530` |
| 12-10 |  | [scott-perfect-families-with-avoidance.md](notes/scott-perfect-families-with-avoidance.md) | original | `5c5749ec5968a9d1f1e7ee4dd1006f3a7f28a531cae13217be332b35ccfffc2d` |
| 12-10 |  | [scott-perfect-hull-intersections.md](notes/scott-perfect-hull-intersections.md) | original | `c1aa80db2810ce106991c89c9315c0ee59031aefe1c0a53bfbbc5d18318b9604` |
| 12-10 |  | [scott-perfect-target-reservoirs.md](notes/scott-perfect-target-reservoirs.md) | original | `60caa28acbe89ca289ad089d76131b7ca46af6afb238f29ed3ba943a976ce40a` |
| 12-10 |  | [scott-perfect-type-amalgamation.md](notes/scott-perfect-type-amalgamation.md) | original | `8e7e521dabdb3448c0d7fb4effcbbed69b955c419cf3e26642a63297358704aa` |
| 12-10 |  | [scott-prescribed-singleton-ultrafilters.md](notes/scott-prescribed-singleton-ultrafilters.md) | original | `cf8a9e4f2819efcd117f89d2ec812eca9438d7183fbe3a14196996368ffb1c86` |
| 12-10 |  | [scott-prescribed-target-one-real.md](notes/scott-prescribed-target-one-real.md) | edited | `5bfb53a55ebc165a1ec761aa2835e4f85736f01c019c65d3f5a9099b6b00081d` |
| 12-10 |  | [scott-random-effective-base.md](notes/scott-random-effective-base.md) | original | `a0dc37a35f51f6ddbc8f03c44d32ef93111bb096f9166fb431ae3562e59b46a4` |
| 12-10 |  | [scott-random-intermediate-ideals.md](notes/scott-random-intermediate-ideals.md) | original | `d5dea3b23baf7f14c9414b17492b7a6c7873a0c932917b59698c23c90912de32` |
| 12-10 |  | [scott-random-jump-test.md](notes/scott-random-jump-test.md) | original | `19f40510d25a1a81a4f77de9a2c4bba319c2b259c77729d0e007017856807a31` |
| 12-10 |  | [scott-random-law-density.md](notes/scott-random-law-density.md) | original | `9d73b2963884d81a149aff3228dc305760ee5f21c630b8353e42cce0f0c64ba0` |
| 12-10 |  | [scott-rootless-amalgamation.md](notes/scott-rootless-amalgamation.md) | original | `82a3661bd3d5c8890986780d1e09a4904efdb47925d3c35a6a67a2f84e33409d` |
| 12-10 |  | [scott-sacks-one-generator.md](notes/scott-sacks-one-generator.md) | original | `b3ab2452e4f7788985c63104d11a4679446ef0593996ec75810c6129a78c5a14` |
| 12-10 |  | [scott-standard-cut-extension-2026-12-10.md](notes/scott-standard-cut-extension-2026-12-10.md) | edited | `bbb409188e2c10b192158492d8a9dceb72040bbf0369cf1d474d9b054091b3e2` |
| 12-10 |  | [scott-trace-commitment-forcing.md](notes/scott-trace-commitment-forcing.md) | original | `66ccfd8cc93ac9092789fc183864613be4a6edd2088a388d35bcca43d0ed7629` |
| 12-10 |  | [scott-ultrafilter-masks-escape-constructibility.md](notes/scott-ultrafilter-masks-escape-constructibility.md) | original | `6faa1bae3c4165472542b9a41024808f1894bccaba023b1189289cb2d26a14bb` |
| 12-10 |  | [scott-unary-good-binary-capture.md](notes/scott-unary-good-binary-capture.md) | original | `f87db36d9cbb3fdaaa0e9961511b42855c6d2f1453de865ea0aa4ece1ac6395f` |
| 12-11 | X1 | [scott_inner_reals_v1.tex](notes/scott_inner_reals_v1.tex) | original | `71987d3b44b7a3e7f8d7c67e7feabea7efe2ea21d2ec741de6e94596588a9699` |
| 12-11 | A1 | [scott_tournaments_v1_audit_v1.md](notes/scott_tournaments_v1_audit_v1.md) | original | `b51cbe4113eaa994df68f8c516b5bd14e3bd13bca51995c76b2f1711cba1c15e` |
| 12-11 | V1 | [scott_tournaments_v1.tex](notes/scott_tournaments_v1.tex) | original | `ffbba86698af4aa03ef4aa68dbb0911a38f3edecfe4bd6f9708a5d15c9732e6e` |
| 12-11 | V2 | [scott_tournaments_v2.tex](notes/scott_tournaments_v2.tex) | original | `8d3118bb13da63da5dc42e66edb68546fc9a271001b049c223caed5c592c494c` |
| 12-11 |  | [scott-branch-sampling-obstructions.md](notes/scott-branch-sampling-obstructions.md) | original | `bd8a6d4ac88f5b4e0e4f94920306e357a2ca5d81308fb1b36486987c12589f79` |
| 12-11 |  | [scott-coinitial-diagonal.md](notes/scott-coinitial-diagonal.md) | original | `d057014e54048a34a88ae0e3dd75f0e048b3bb5a77ac35473d18c343eeaaf668` |
| 12-11 |  | [scott-correlated-forest-cardinalities.md](notes/scott-correlated-forest-cardinalities.md) | edited | `4b98b22c13a24c9efecfe4898af2e369cad9de53433f7f7c83f77e29230eed61` |
| 12-11 |  | [scott-correlated-tree-realization.md](notes/scott-correlated-tree-realization.md) | original | `0c8835a37f37a96c03595819b480056f9fb707e29fcd31578bb6251828df8c52` |
| 12-11 |  | [scott-countable-ordinal-definable-masks.md](notes/scott-countable-ordinal-definable-masks.md) | original | `c546d176ad4ec3da15d2e51a78a58fe072d29912c211207180ecf0872bf95772` |
| 12-11 |  | [scott-countable-row-orbits.md](notes/scott-countable-row-orbits.md) | original | `e0fec95afe77bc36fd1ab2ce573d122adb425a61d678dde9c69663e5ed188fed` |
| 12-11 |  | [scott-cut-filling-ultrafilter-spectrum.md](notes/scott-cut-filling-ultrafilter-spectrum.md) | original | `40ac1cf545f9c9581972fbf3975cb7800f604e850f3d3666a6c025ba2e1dcc48` |
| 12-11 |  | [scott-cut-window-approximation.md](notes/scott-cut-window-approximation.md) | original | `b48b04271ac9c1e7a1986acf7d8c77c2bc1be5a21deba6666aeef2701d9ba06e` |
| 12-11 |  | [scott-dependent-forcing-factors.md](notes/scott-dependent-forcing-factors.md) | original | `c053784c2baebeea528f4efa9fe8b3bd7c021d7035a686c098831768d3590215` |
| 12-11 |  | [scott-gauge-intersections.md](notes/scott-gauge-intersections.md) | original | `e4d22626f137be8c2ff936ab8235348766670bd8ff5154cbeafc6355ba643e07` |
| 12-11 |  | [scott-pure-node-ultrafilter.md](notes/scott-pure-node-ultrafilter.md) | original | `aef7d063750d361a536ecb4d6eb73bfa8da882ab01f5c9c916ee689f62877f53` |
| 12-11 |  | [scott-simultaneous-branch-realizers.md](notes/scott-simultaneous-branch-realizers.md) | edited | `b3defe330293db9bda1f7152d7d27fdeba2366427d4d6042d3abac415b049d07` |
| 12-11 |  | [scott-tree-uniformization.md](notes/scott-tree-uniformization.md) | original | `6b279614ac06b6d6d22342b66cd781523a44d5a0ec68089381fc6da4466950bd` |
| 12-11 |  | [scott-unavoidable-cut-traces.md](notes/scott-unavoidable-cut-traces.md) | original | `584f02162b30662fd52e120b90542181fd01815d0828ba04b4a298acf38a5b28` |
| 12-11 |  | [scott-uniformizer-descent.md](notes/scott-uniformizer-descent.md) | empty placeholder | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
