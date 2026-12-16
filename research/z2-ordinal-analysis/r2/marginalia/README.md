# Annotations from earlier formal work

These extracts preserve 867 distinct comments in 353 project source versions. The annotations concern proofs and definitions explored during the development of v1.0.0. They retain the original wording and module names. A comment about the intended meaning of a lemma is evidence of the approach taken. Its correctness requires checking the statement and proof.

| Material | Extract | Index |
|---|---|---|
| Source addresses, histories, numerical bounds and calls | [497 comments](addresses.txt) | [223 source versions](addresses.tsv) |
| Matrix expansions, proof compilation and witnesses | [247 comments](matrices.txt) | [95 source versions](matrices.tsv) |
| Finite orders, graphs, comparisons and clocks | [123 comments](orders.txt) | [35 source versions](orders.tsv) |

The indices name the source or a containing archive, identify the module bytes by SHA-256 and give inclusive line numbers. The text files insert a heading before each selected comment. The input hash in [SOURCES.tsv](../SOURCES.tsv) is of the selected blocks in table order joined by two LFs and terminated by one LF, before the added headings and final text normalization. The selection retains distinct standalone comment blocks of at least 26 characters, comparing text modulo whitespace. Generated copies and third-party sources are outside this selection.

These are historical extracts. The supported executable development and its dependencies are documented separately in [the released computation record](../../../../z2-ordinal-analysis/verification/COMPUTATIONS.md).
