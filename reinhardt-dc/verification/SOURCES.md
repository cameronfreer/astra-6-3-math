# Sources and scope of use

[Claim inventory](CLAIMS.md) · [Background arguments](FOUNDATIONS.md) · [Paper](../manuscript/reinhardt-dc.pdf) · [Release](RELEASE.md)

**External theorem premises for R01–R36** — none. The paper proves the particular results it needs. The list below distinguishes attribution and formulation checks from theorem invocations. The versions actually consulted and the relevant locations are given so the numbering is reproducible. Where a journal edition is listed, its bibliographic identification is separate from the version consulted for the mathematical content. This record does not claim inspection of every publisher PDF. No inference is entrusted to an inaccessible edition.

### S01 · Schlutzenberg's conjecture and the language

F. Schlutzenberg, [*Reinhardt cardinals and iterates of V*](https://doi.org/10.1016/j.apal.2021.103056), Annals of Pure and Applied Logic 173(2) (2022), 103056. Consulted [arXiv:2002.01215v4](https://arxiv.org/abs/2002.01215v4) of 29 June 2020, [§1.1, p. 3](https://arxiv.org/pdf/2002.01215v4#page=3) and [Conjecture 4.10, p. 21](https://arxiv.org/pdf/2002.01215v4#page=21). The v1 notes were subsequently split. The paper specifies the version for its numbering.

The comparison is between ZFR and the result of adding DC. The source uses expanded Separation and Collection and the $\Sigma_1$ presentation. R01 checks the function and graph conventions, the equivalence with expanded Replacement, and the passage to full pure elementarity. R16 settles the comparison for the specified theories. No ground-definability or iterability theorem is used.

### S02 · Workshop problem list

[*Choiceless Elementary Embeddings of Sets: Problems*](https://karagila.org/cheese/problems.pdf), version 5, 11 September 2022. Problem 20 on p. 2 asks about the change in strength on adding DC. Problem 8(d) on p. 1 concerns the consequence for choice and $I_0$ in a class setting. The introduction cites these for orientation. It fixes a first-order language and does not identify arbitrary second-order class theories with ZFR.

### S03 · Goldberg's question and strategy

G. Goldberg, *Even ordinals and the Kunen inconsistency*. Consulted [arXiv:2006.01084v3](https://arxiv.org/abs/2006.01084v3) of 18 February 2021, including [footnote 1](https://arxiv.org/pdf/2006.01084v3#page=3), [Question 6.4](https://arxiv.org/pdf/2006.01084v3#page=47) and [Theorems 6.16–6.19](https://arxiv.org/pdf/2006.01084v3#page=54). Also compared the [author's 19 March 2026 version](https://math.berkeley.edu/~goldberg/Papers/EvenOrdinalsAndTheKunenInconsistency.pdf#page=53), in particular the critical-sequence condition in the split forcing argument. Treated as a preprint.

Theorem 6.16 states the consistency conclusion under DC already from a suitable elementary embedding at height $\lambda+3$. In §7.2 the fixed $\lambda$ supplies that setting, explaining the short route to the result. **The proof used for R36 is R35**, which starts with the global map and establishes the required special case. The arXiv proof passes through a sharp, a reflection principle attributed to Cramer and a forcing theorem attributed to Woodin. R20–R23 construct the requisite diagram directly. R24–R26 and R27–R35 replace the other two invocations. This avoids relying on indexing conventions in the sharp argument, on a change of background choice in reflection, or on an implicit claim that the generic power set is computed correctly. We make no claim to have proved the theorem under only its weaker rank hypothesis. No part of the proof of R16 depends on this source.

### S04 · Inverse limit reflection

S. S. Cramer, [*Inverse limit reflection and the structure of L(Vλ+1)*](https://doi.org/10.1142/S0219061315500014), Journal of Mathematical Logic 15(1) (2015), 1550001. Consulted the [author's version of 19 February 2015](https://sites.math.rutgers.edu/~ssc127/papers/i0reflection.pdf), §§2–3, especially the successive refinements in §2 and the diagram in Theorem 3.9.

R24–R26 use the inverse limit method. Each step has a specified list of values, one required preimage and a shorter domain. The only countable recursion is on a set under DC. The actual lower diagram descends by product forcing on the old rank. Neither a general reflection assertion for arbitrary predicates nor an appeal to a theorem with a different choice convention enters the proof.

### S05 · The sharp convention

F. Schlutzenberg, [*On the consistency of ZF with an elementary embedding from Vλ+2 into Vλ+2*](https://doi.org/10.1142/S0219061324500132), Journal of Mathematical Logic 25(2) (2025), 2450013. Consulted the [accepted manuscript, arXiv:2006.01077v4](https://arxiv.org/abs/2006.01077v4) of 18 March 2024, [Remark 2.4, pp. 6–7](https://arxiv.org/pdf/2006.01077v4#page=6). This version incorporates revisions identified in its version record.

The remark discusses the Silver diagram of a transitive base and the characterization via an embedding. Appendix B gives an independent construction for the present base, including external countable completeness, well-foundedness, generator continuity and uniqueness. No implication from an unspecified notion of sharp is used.

### S06 · Woodin's forcing

W. H. Woodin, [*Suitable extender models I*](https://doi.org/10.1142/S021906131000095X), Journal of Mathematical Logic 10(1–2) (2010), 101–339. Theorem 226 is the source credited in S07. For this attribution and the construction the accounts consulted were S03 and S07. No claim of a direct check of the full text of Theorem 226 is made. The proof does not quote that theorem as an input. In particular the reflection hypothesis in Definition D.1, the successor endpoint selection, the order in (E.2) and the proof of Lemma F.1 are specified here for the global setting.

### S07 · The partial function presentation

J. P. Aguilera, J. Bagaria and P. Lücke, [*Large cardinals, structural reflection, and the HOD Conjecture*](https://arxiv.org/abs/2411.11568v4), arXiv:2411.11568v4 of 16 September 2025. Consulted [Theorem 6.6 and the discussion on pp. 36–38](https://arxiv.org/pdf/2411.11568v4#page=36). This supplies provenance for the partial functions, the split and the master condition.

R27–R34 prove the properties of the actual iteration used here. The proof does not infer the low-name inclusion from a factorization alone. The argument uses full elementary cuts already supplied by the input, countable closure of the initial forcing, DC in its extension, and strict size bounds at the start of a master block. The more general preservation and definability assertions in S07 are unnecessary.

### S08 · Forcing over a category

K. Yamamoto, [*Toposes from forcing for intuitionistic ZF with atoms*](https://arxiv.org/abs/1702.03399v2), arXiv:1702.03399v2 of 13 March 2018, [§2](https://arxiv.org/pdf/1702.03399v2#page=2). This is background on names over a site. The present construction is atom-free and uses dense covers to validate classical logic. R11–R16 give the semantics and all the needed scheme and proof checks explicitly. No equivalence-of-categories or sheaf-model theorem is assumed.

## Version checks

The numbering and comparisons in the paper refer to the specified copies. The source check included the revision histories and a search for corrections affecting the conjecture and consistency implication. The arXiv history in S01 distinguishes the early notes. S03 has distinct circulating copies, and S05 uses the revised accepted copy. These differences affect how one locates or phrases the cited material. No unidentified external assertion is needed to pass from the premises in the brief to either conclusion. In particular the release does not use any proposed inconsistency of the hypotheses.
