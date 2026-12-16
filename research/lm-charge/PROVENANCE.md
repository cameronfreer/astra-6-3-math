# LM and a charge · source handoff

This inventory accompanies the selected research notes. The papers at the two release commits govern the results and proof status. Earlier assertions, questions, citations, attempted proofs and reader judgments belong to their particular drafts. The readers were AI models. No independent human or formal verification is claimed.

## Version coverage

* **lm-charge-v1.0.0** at `d117bdd50966e639c206536f7e6af59381275f5b`. The finite construction developed through H0–H3. The dependent-choice argument is represented by P0a/b, P1a/b and the combined J1 draft. J2 is the complete released article. The release obtained the ZF equiconsistency and the version with DC relative to one inaccessible, in different models. Start with [the outline](notes/work/charge-checkpoint-2026-12-16-finite.md), [the marked partitions](notes/work/dc-approximation.md) and [the diagram argument](notes/work/dc-diagram.md).
* **lm-charge-v1.1.0** at `b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4`. The earlier arguments are shared. [J3](notes/drafts/J3.tex), [J4](notes/drafts/J4.tex) and the two original working fragments on [conditioning](notes/drafts/fragments/conditioning.tex) and [the opposite order of integration](notes/drafts/fragments/reverse-conditioning.tex) cover the development of §11. The fragments belong inside the paper. The release J5 added a joint conditional system on cells and translated lattices. Averaging over positions in Corollary 11.5 uses the integration property of Corollary 10.2. This addition received author checks only.

## Identification

The first digest is the pre-existing manuscript or review-object hash from [the findings ledger](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/verification/FINDINGS.md). The two released manuscripts are linked at their original commits.

| Object | SHA-256 of original | Copy |
| --- | --- | --- |
| [H0](notes/work/charge-checkpoint-2026-12-16-finite.md) | `725c677356afdc471772e52eca74c3ebdd5bb3c642f414e6fec076fad3b3ad3a` | edited as documented below |
| [H1](notes/drafts/H1.tex) | `3770ba84bdfe33c97630ec33af717cc462f3d892ea225a010d9ebb1b29957a2b` | exact |
| [H2](notes/output/pdf/charge-and-lebesgue-measurability.tex) | `97cfcf61c4952171d33ba5068c2e2e6dae249bd6f23dbe86877144d8a2bf586e` | exact |
| [H3](notes/drafts/H3.tex) | `239fe579ac896552c80185b5bd3c5c901fa5e503670eafd0e3d5a90eb038fbe8` | exact |
| [P0a](notes/work/dc-approximation-P0.md) | `67f2a6ce810fd72796b58bc2119699a5bd48dd2014de0c2385c83d19caee5b50` | exact |
| [P0b](notes/work/dc-diagram-P0.md) | `e62dd8fe2e37637cf09cad021903632b09de337ac5ffdd4f5f552904fd79f635` | exact |
| [P1a](notes/work/dc-approximation.md) | `765a4bff270ba005e8cadc6bf5204c4c8192d60b42ce243a30b9875d77600347` | exact |
| [P1b](notes/work/dc-diagram.md) | `78c68e8eb96288e13b7abb23e24ad44573b4e70586a20ff69e2fc87db9c1d480` | exact |
| [J1](notes/drafts/J1.tex) | `f881a42a63cbe9dc6c0e66a9005809a9a75d1b49c8c2c4651b828deb493bc5a4` | exact |
| [J2](https://github.com/elliotglazer/astra-6-3-math/blob/d117bdd50966e639c206536f7e6af59381275f5b/lm-charge/manuscript/charge-and-lebesgue-measurability.tex) | `a4dba98603bd478a881a8f46f2dfd17f100f99340ed12896ecae7bbf01625ea8` | released |
| [J3](notes/drafts/J3.tex) | `463abe5ca41650557021737e9ea569a6af8f05a6ce8ec03c301237357e259ae4` | exact |
| [J4](notes/drafts/J4.tex) | `817670a3e74a504b434f911cdbe283be246e54017dc79849436bbea905adc4a0` | exact |
| [J5](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/manuscript/charge-and-lebesgue-measurability.tex) | `29d02b0303fb503d97ba43ef543434a2dba0388b6316f4001b5d6a9719a6cb1b` | released |

P0a and P0b were recovered by applying the recorded edits to the two mathematical files and checking the resulting bytes against the existing SHA-256 identifiers. J3 and J4 were recovered from saved draft texts and checked the same way. No missing argument has been reconstructed. The original unversioned diagram link within P0a uses a filename later reused for P1b. Read [P0b](notes/work/dc-diagram-P0.md) alongside P0a. The link in P1a refers to P1b.

## Objections and limits

The [proposed extension of integrated tests](notes/work/dc-induction.md) met a [product counterexample](notes/work/dc-rows.md). A weak scalar reading can lose Hilbert norm convergence. The final construction uses compact maxima, norm estimates and finite truncations. The [truncation check](notes/work/dc-check-truncation.md) identifies its two P0 inputs explicitly. Other DC checks may address different intermediate stages. The seven `combined-*` files address J1, including [tower projection](notes/work/combined-tower.md), [mixing](notes/work/combined-trunc.md) and [the measure conclusions](notes/work/combined-limits.md). See the release ledger for later resolutions, particularly I16–I27 and I28–I33. The early notes do not certify the later revisions.

This selection covers the principal proof drafts, selected exploratory arguments and focused mathematical checks. It does not include every preliminary branch or transient version. Some earlier reader observations survive in the release findings without corresponding standalone reports. There is no separate third-party review of §11 in this material. All eleven historical working versions identified above are represented. No new resolution of a subsidiary open problem is claimed.

## Editorial record

H0 omits the supersession link to a preliminary checkpoint, the administrative status, the old permission sentence and the closing sentence pair about the review and drafting task. Its mathematical development and dated simplification remain. The attached inventory gives each original digest, delivered digest and any path or citation changes. The source links in unselected branches are retained as text where appropriate. The two unnumbered TeX fragments are saved working text with no earlier formal review digest.
