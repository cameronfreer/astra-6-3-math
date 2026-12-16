# Version 1.0.0 · 16 December 2026

**Protocol_A tracked author verification** · [Edition 2](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md) · [Tagged commit](https://github.com/elliotglazer/astra-6-3-math/tree/reinhardt-dc-v1.0.0/reinhardt-dc)

## V01 · Result and review

[Dependent choice and Reinhardt embeddings](../manuscript/reinhardt-dc.pdf) · [Complete source](../manuscript/reinhardt-dc.tex) · [Targets T1–T2](../PROJECT.md)

Theorem A proves arithmetic conservation and the equiconsistency of ZFR and ZFR + DC. Corollary B proves in ZFR the consistency of ZFC with $I_0$, and gives the implication between consistency sentences over PA. Theorem A.1 supplies the argument with DC from a global Reinhardt embedding.

The author checked the assembled paper after the last changes against [R01–R36](CLAIMS.md), including the [background arguments B01–B12](FOUNDATIONS.md), [source applications S01–S08](SOURCES.md) and the resolutions of [F01–F19](FINDINGS.md). The checks cover the theory conventions, all-stage interpretation, choice-free size bound, witness tree, expanded schemes, arithmetic proof translation, inner-model diagram and descent, iteration, computation of the new power set, master condition, lift and set model. The introduction and abstract were checked against both proofs. The derivation with DC uses the global hypothesis throughout. The weaker rank-embedding theorem cited for context is not a premise. No required external theorem, mathematical finding or source application is known to remain open.

This is informal author verification of an AI-generated manuscript. Earlier same-family contributions to working arguments are identified separately in the findings ledger. There has been no independent peer review or formal verification. The paper does not assert that the theories are consistent or that a given model of ZFR satisfies dependent choice. It makes no equiconsistency claim for longer forms of dependent choice.

## V02 · Release checks

From `reinhardt-dc/` at the tag, with Python 3.12, Git and a pdfLaTeX installation, run

```sh
git rev-parse 'reinhardt-dc-v1.0.0^{commit}'
python scripts/verify.py --self-test
python scripts/build.py
python scripts/build.py --check-bytes
```

The [manifest](../SHA256SUMS) binds all 13 other files in this directory. The annotated tag binds the manifest through the commit. The release uses LF text files. The two manuscript hashes are

```text
d22803749711945a6c40ee84402c95777170cc80a010b206471157f12d07b673  manuscript/reinhardt-dc.tex
b3a01d913c01c89e970283addb798ec34a0c093f5923108ac87774778bafe2da  manuscript/reinhardt-dc.pdf
```

- **C01 · File checks.** The [checker](../scripts/verify.py) compares SHA-256 digests, the tracked inventory in a checkout, local document links, ledger IDs, TeX references, bibliography keys and the PDF envelope. The paper has 77 distinct labels, 68 distinct referenced labels and eight cited works. The checker rejects seven in-memory fixtures for a duplicate label, unresolved reference, missing work, truncated PDF, broken link, missing claim identifier and changed file digest. It does not check remote link availability or the validity of proof steps.
- **C02 · Typesetting.** Python 3.12.14 and MiKTeX-pdfTeX 4.21 (MiKTeX 25.3, pdfTeX 1.40.27) were used. The [builder](../scripts/build.py) copies the TeX file into a fresh directory, sets `SOURCE_DATE_EPOCH=1797379200`, `FORCE_SOURCE_DATE=1` and `TZ=UTC`, disables shell escape, and makes three passes. It checks the final log for reference errors, overfull boxes, missing characters and warnings. It ignores only the warning about disabled EPS conversion. The paper uses no external graphics. The release PDF is **29 pages, 587853 bytes**. All 29 pages were inspected as rendered images. Two further clean builds reproduced the released bytes. The last command is an optional exact comparison on other machines, where fonts, engine and packages can affect the output.

The default commands leave the release files unchanged. For maintainers, `python scripts/build.py --install` installs a new PDF and `python scripts/verify.py --write-manifest` updates the manifest after review. Neither C01 nor C02 is evidence for a mathematical implication. There are no essential numerical computations, external proof certificates or software assumptions in the proof.

## V03 · Work record

The mathematical work predates the release session. The available elapsed intervals for this edition on 16 December 2026 (UTC) were 12:17:49–12:38:48 for scope, source checks and assembly of the first complete draft, 12:38:48–12:52:31 for revision and initial review of the rendering, and 12:52:31–13:07:19 for the inventories, further proof review and initial release checks. These intervals end at the first byte check of T and exclude publication. The activities overlap in wall-clock time. Separate accurate token and active agent-hour counters for the prior research and the release were unavailable.
