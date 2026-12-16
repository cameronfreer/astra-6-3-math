# Version 1.0.0 · 16 December 2026

**Protocol_A tracked author verification** · [Edition 2](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md) · [Tagged release](https://github.com/elliotglazer/astra-6-3-math/tree/km-nontightness-v1.0.0/km-nontightness)

[Non-tightness of Kelley–Morse theory with Global Choice](../manuscript/km-nontightness.pdf) · [TeX](../manuscript/km-nontightness.tex) · [Scope and targets T1–T4](../PROJECT.md)

## V01 · Conclusions and verification scope

Theorem A derives non-tightness from the consistency of KM, first for the common constructible set universe and then with opposite decisions of $V=L$. Theorem B gives the transitive witnesses assuming a $\beta$-model. Theorem 11.1 controls the first failure of ordinal-indexed class choice. Theorem C proves the agreement bound for mutually interpretable transitive models, with optimality under the $\beta$-model hypothesis.

The author checked the assembled argument in T after the changes recorded in [F01–F21](FINDINGS.md), including the conclusions of the title, abstract and introduction. The [inventory K01–K51](CLAIMS.md) gives the applications and dependencies. [B01–B12](FOUNDATIONS.md) supply background proofs, and [S01–S09](SOURCES.md) distinguish the published square principle from the contextual references. Checks included the choice-free construction of the ground, the two cases for its height, the use of weakened set theory, the projected forcing extensions, the simultaneous construction of trees, the scope of the quantifier-depth argument, the return isomorphisms, the theory enumeration, nonstandard indices, the regularity of the support bound and the rank disagreement.

The final text of the 1975 chapter in S07 was not verified for the earlier argument. The paper supplies the needed result directly in Appendix A. No required mathematical or source check is known to remain open for the conclusions under their stated hypotheses. The conclusions concern ordinary two-sorted first-order semantics with quotient interpretations. They do not establish consistency of KM or existence of a $\beta$-model. They make no claim of non-tightness with choice for every set-indexed family of classes.

This is an AI-generated manuscript with informal author verification. The earlier working proposals are identified separately in the findings record. There has been no independent peer review or formal verification.

## V02 · Release files and reproduction

Use the directory `km-nontightness/` at the tag, with Python 3.12, Git and pdfLaTeX. Run

```sh
git rev-parse 'km-nontightness-v1.0.0^{commit}'
python scripts/verify.py --self-test
python scripts/build.py
python scripts/build.py --check-bytes
```

The annotated tag binds the commit containing the [SHA-256 manifest](../SHA256SUMS). The manifest binds the other 13 files in this project. Text files use LF. The two manuscript digests are

```text
8b592c9a2e9dcebe682065800502377c2490796437e3ca66811f59abc7bbeafc  manuscript/km-nontightness.tex
a97c60989445fc1d93f74d0a9a4dccb92449f4fd0fbb64edaf24a2070e38f72c  manuscript/km-nontightness.pdf
```

**C01 · Integrity.** The [checker](../scripts/verify.py) verifies the payload and manifest, tracked paths in a checkout, local links, consecutive inventory identifiers, PDF envelope, TeX references and citation keys. The source has 47 labels, 47 referenced labels and nine cited works. The seven in-memory negative tests cover a duplicate label, unresolved reference, missing work, truncated PDF, broken local link, absent claim identifier and altered digest. The checker does not test external link availability.

**C02 · Build.** The release uses Python 3.12.14, Git 2.50.1.windows.1 and MiKTeX-pdfTeX 4.21 (MiKTeX 25.3, pdfTeX 1.40.27). The [builder](../scripts/build.py) copies the sole TeX source into a fresh directory and sets `SOURCE_DATE_EPOCH=1797379200`, `FORCE_SOURCE_DATE=1` and `TZ=UTC`. It makes three passes with shell escape disabled and checks the final log for errors, reference problems, missing characters, overfull boxes and warnings. The one excluded warning concerns EPS conversion with shell escape disabled. The paper uses no external graphics. The release PDF has **34 pages and 573494 bytes**. All pages were inspected as rendered images. A clean rebuild reproduced the PDF byte for byte. On other machines a different TeX engine, fonts or package versions can change the bytes. The ordinary build requires a clean final log, and the last command additionally requires identical bytes.

The default commands leave tracked files unchanged. For a future version the maintainer can run `python scripts/build.py --install` to install a new PDF and `python scripts/verify.py --write-manifest` after updating the inventories and reviewing the new release. No mathematical inference depends on an essential computation, numerical evidence or a proof checker. C01 and C02 check files and reproducibility only.

## V03 · Work record

The research predates this release. On 16 December 2026 the recorded elapsed intervals (UTC) were 16:15:14–16:36:31 for locating and reviewing the working arguments, source checks and assembly of R0, 16:36:31–16:55:23 for further proof and presentation work through T, and 16:55:23–17:08:02 for further review, inventories, rendering checks and the first independent build directory reproducing P. These intervals overlap activities and omit subsequent inventory work, final checks and publication. No reliable separate token or active agent-hour totals were available for the working notes or this edition.
