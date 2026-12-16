# Source checks

[Inventory](CLAIMS.md) · [Background proofs](FOUNDATIONS.md) · [Findings](FINDINGS.md) · [Release](RELEASE.md)

Checked 16 December 2026. S01 supplies the one specialized theorem used without proof. S02–S09 identify the problem, conventions and related constructions. The local proof of Proposition A.1 removes dependence on inner-model or unrolling results quoted second hand. The discussion of solidity does not use the validity of any positive solidity theorem.

### S01 · Global square in the constructible universe

**Application in Lemma 3.1 and §11.** S. D. Friedman, [*Fine Structure and Class Forcing*](https://doi.org/10.1515/9783110809114), de Gruyter Series in Logic and Its Applications 3, Berlin, 2000, print ISBN 3-11-016777-8. Checked the published text in the [electronic preview, printed pp. 9–12](https://api.pageplace.de/preview/DT0400.9783110809114_A19976543/preview-9783110809114_A19976543.pdf#page=19), PDF pages 19–22. The electronic reprint is catalogued under ISBN 9783110809114. The 24-page preview inspected has SHA-256 `6dd7d9ea8b8c11f9f82bb167f4d28a4ab34d9cd37f97669a9752baa9e4827ba5`. The preview contains the complete statement and the construction needed here. No third-party copy is bundled.

- **Statement checked.** §1.2, “The □ Principle,” clauses (a)–(c) on pp. 9–10. Under $V=L$ the sequence covers singular limit ordinals $\mu$. Each club has order type strictly below $\mu$. For a limit point $\bar\mu<\mu$ the index is singular and the corresponding club is the restriction. The prescription on pp. 10–11 uses least levels, complexities and parameters and the indicated hulls. The order-type discussion and Lemma 1.14 with the paragraph proving (c) on p. 11 supply the parts for which the statement alone might leave a definability question. Clause (d), coding by reshaped strings and any relative square principles are unused.
- **Substitution.** Apply the fixed definition over the set $L_\kappa^D=V_\kappa^D$, a model of ZFC and constructibility. It computes ordinals, subsets and functions at ordinals below $\kappa$ correctly relative to $D$. Collection and Separation in $D$ make the resulting sequence a set. This works also for a nonstandard ground because a fixed formula and the ordinary standard proof of its properties are used. No square sequence at $\kappa$ itself is required.
- **Use.** Press down the order types on strong limits of cofinality $\chi$ above $\chi$. At a proper limit point of this stationary set with uncountable cofinality, minimal inaccessibility gives singularity. The accumulation points of the club there witness strict increase of the earlier club order types. This proves nonreflection as used for the recursion. The diamond sequence is proved separately in Lemma 3.1.
- **Comparison.** The statement of R. B. Jensen, [*The fine structure of the constructible hierarchy*](https://doi.org/10.1016/0003-4843(72)90001-0), *Annals of Mathematical Logic* 4 (1972), 229–308, [Theorem 5.1, p. 271](https://www.math.cmu.edu/~laiken/papers/FineStructure.pdf#page=43), emphasizes the stationary class and coherence. Its displayed statement alone does not specify the strict bound used for pressing down. The published version in Friedman states all required clauses together. The publisher preview and searches for revisions, corrections and errata to the square statement revealed no applicable change. See F02.

### S02 · Quotient convention and the correction to the solidity argument

A. Enayat, [*Corrigendum & Addendum to: Variations on a Visserian theme*](https://arxiv.org/pdf/2602.15081v1), v1, 2026. Read Definition 2.2, Remark 2.3, Remarks 2.5–2.6 and the statement and opening of the proof of Theorem 2.7. The corrigendum distinguishes the general quotient argument from the case in which equality is preserved. In §1 of the manuscript, set-indexed choice allows parameters, the uniqueness scheme is proved by comprehension, and the return relations are saturated on the two inverse images of equality. The present failure of solidity follows directly from a chain of the three interpreted structures. There is no appeal to Theorem 2.7 as a premise, or to the earlier unamended claim of solidity for KM.

### S03 · Earlier non-tightness questions

A. R. Freire and K. J. Williams, [*Non-tightness in class theory and second-order arithmetic*](https://doi.org/10.1017/jsl.2023.38), *Journal of Symbolic Logic* 90 (2025), 627–654. Checked the publisher record and [v2 abstract](https://arxiv.org/abs/2212.04445v2). The comparison in §1 concerns restrictions on comprehension. An older attribution of tightness for full KM must be read in light of S02. This paper supplies neither an inference to the full theory nor the construction used here.

### S04 · Class choice and trees

V. Gitman, J. D. Hamkins and T. A. Johnstone, [*Class choice and the surprising weakness of Kelley–Morse set theory*](https://arxiv.org/pdf/2601.23165v1), v1, 2026, Theorems 19–20 and their tree arguments, pp. 12–13. The parameter and cardinal hypotheses differ between the two theorems. The reference in §1 concerns the idea of using a family of trees. This manuscript builds its own tables for repeated arguments, proves its own simultaneous choice below a bound, and proves failure at the bound by the elementary matrix in Proposition 7.3.

### S05 · Branches away from the named coordinates

G. Fuchs and J. D. Hamkins, [*Degrees of rigidity for Souslin trees*](https://doi.org/10.2178/jsl/1243948321), *Journal of Symbolic Logic* 74 (2009), 423–454. Read [preprint v1](https://arxiv.org/pdf/math/0602482v1), Definition 2.2 and Theorem 2.5, as numbered there. The analogy in §1 concerns the cones off finitely many generic branches. No passage from finite powers to a countable product is attributed to this result. Lemmas 3.2–3.4 prove the required facts for the varying trees and all slot lists in use.

### S06 · Collection without Power Set

V. Gitman, J. D. Hamkins and T. A. Johnstone, [*What is the theory ZFC without power set?*](https://doi.org/10.1002/malq.201500019), *Mathematical Logic Quarterly* 62 (2016), 391–406. Checked the [author's publication record](https://victoriagitman.github.io/publications/2011/12/09/what-is-the-theory-zfc-without-powers-set.html) and [preprint v2 abstract](https://arxiv.org/abs/1110.2430v2). §2 stipulates full Collection and Separation. All uses of forcing, recursion and hulls with this convention are justified here and in the background proofs. No implication from a Replacement-only theory is used.

### S07 · The historical ground construction

W. Marek and A. Mostowski, [*On extendability of models of ZF set theory to the models of Kelley–Morse theory of classes*](https://doi.org/10.1007/BFb0079429), in *ISILC Logic Conference, Kiel 1974*, Lecture Notes in Mathematics 499 (1975), 460–542. Publication identified in the bibliography of S08 and the attribution of Theorem 18 in S09. I did not establish the exact original hypotheses from the final chapter. This would leave a source check open for the former two-theorem derivation of the ground. The release uses the direct construction of Appendix A instead. The citation credits the historical method. No specific theorem of this chapter is invoked.

### S08 · Choosing representatives in an unrolling

K. J. Williams, [*The Structure of Models of Second-order Set Theories*](https://arxiv.org/pdf/1804.09526v1), CUNY dissertation, 2018, Chapter 2, in particular Proposition 2.61 and the proof of Lemma 2.62.1, pp. 104–106. Read the warning about collecting a sequence of ordinal codes when trying to establish reflection. Appendix A first proves bounded closure by an explicit ordinal estimate. In one case it cuts at the first ordinal which lacks a cover. In the other case the least covers induce actual well-orders on canonical subsets of the old ordinals. The paper proves these steps and the two conclusions directly. It does not use the dissertation as a published theorem.

### S09 · Theory conventions and inner models

K. J. Williams, [*Minimum models of second-order set theories*](https://doi.org/10.1017/jsl.2019.27), *Journal of Symbolic Logic* 84 (2019), 589–620. Publisher metadata checked. The numbered references in §§1–2 and Appendix A refer to [v2](https://arxiv.org/pdf/1709.03955v2), dated 28 February 2019. Read Definition 7, Definition 17, the discussion of unrolling following it, Theorem 18 and the use in the proof of Theorem 46. These give the convention without Global Choice at the start, the form of inaccessibility in the absence of Power Set and the scope of the historical alternative. The release gives the definitions in full and makes no use of any unverified final journal theorem to derive Proposition A.1.
