# An ordinal analysis of full second-order arithmetic $Z_2$

[**Read the paper**](manuscript/Z2.pdf) · [Standalone TeX](manuscript/Z2.tex) · [Verification record](verification/RELEASE.md)

[**Ordinal Analysis Protocol 1.1**](ordinal-analysis-protocol/README.md) · [First pass for another theory](ordinal-analysis-protocol/FIRST-PASS.md) · [Worked Z₂ audit](verification/ORDINAL-ANALYSIS.md)

[**Cumulative research handoff**](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/RESEARCH.md) · [Recovered notes and revisions](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/README.md) · [Recovery script](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/replay.py)

**v1.1.0 · 16 December 2026 · Research manuscript for review**

The [16 December Protocol A amendment](https://github.com/elliotglazer/protocols/blob/ed51f74964c5fcddeb6ce0c517c1c1c4937b332a/Protocol_A.md#publish-the-cumulative-research-handoff) is covered by research supplement `z2-research-handoff-2026-12-16-r2` for manuscript versions 1.0.0 and 1.1.0. It preserves the original tags. The [research handoff procedure](ordinal-analysis-protocol/HANDOFF.md) and the updated checker are portable parts of protocol 1.1.

How much of a combinatorial well-order does a single proof require? The starting objects are finite triangles of natural numbers. A move deletes the last vertex or replaces a final portion by consecutive copies of a block. A minimum rule sets the entries between copies. The choices, legal histories and comparison can all be specified before a language of arithmetic is chosen.

The manuscript identifies the order type of the histories with the ordinary proof-theoretic ordinal of $Z_2$. It gives primitive recursive embeddings in both directions between this order and the fourth Bashicu matrix system (BM4). [Goucher](https://github.com/apgoucher/z2_eq_bm4/tree/fd800eccc0d345f9d23dddbe86781d92c0de86b0) established the BM4 equality for full arithmetic. The [finite-row project of hzy](https://github.com/hzyhhzy/proof-theoretic-ordinal-results/tree/837d7d02f96a1955b1a72ae97658fa267fb45a3b/bms-bounds) established the corresponding ordinal equalities for the comprehension fragments. The paper gives direct arguments, including the distinction between a numerical equality of suprema and provability for a specified presentation.

For $n\geq 1$, the paper proves that $\Pi^1_n\text{-}\mathrm{CA}_0$ proves termination from a given triangle exactly when its height is at most $n+1$. Every fixed width at that height is allowed. The next seed has all positive widths of the preceding row bound as immediate choices. The fragment cannot prove their simultaneous termination. The same transition appears in the classification of provably total functions by lengths of plays.

## Consistency and the cost of termination

The new appendices separate four questions about the same copying rule. Write $T=Z_2$. The first test concerns a finite derivation of a numerical identity. The others vary which computations or plays are permitted.

| Assertion | Strength | Base |
|---|---|---|
| No certificate in the equational calculus of D.2 that a specified unit-budget start runs forever | Consistency of $T$ | PRA |
| Every unit-budget start stops | Reflection for $T$ proofs of totality of a specified program | PRA |
| No perpetual safe play computable in the $k$th jump, for each fixed $k\ge0$ | $\Pi^0_{k+3}$ reflection for $T$ | ACA₀ |
| Every infinite play on a finite transition table witnesses a reachable marked cycle in the starting data | Reflection for $T$ proofs of tree pathlessness | ACA₀ |

The first and second assertions are related by an exact calculation. Permit one extra true nonhalting equation at a time in the certificate test. Requiring exclusion to persist under every such addition is equivalent to the second assertion.

**What a reader needs to grant.** Appendix F proves the graph assertion without using the proof calculus or soundness of $T$. One proof assumes classical Kripke–Platek set theory with Infinity and an ordinal admitting no injection into the natural numbers. These assumptions already allow a separate construction of a set ω-model of $T$. The consistency evidence is relative to independent acceptance of those resources. A second proof uses inductively generated countably branching trees with explicit recursion and selection assumptions. See [the argument and its limitations](verification/PROBES.md).

## Using the protocol for another theory

Copy [the protocol directory](ordinal-analysis-protocol) to a separate location and start with the [first pass](ordinal-analysis-protocol/FIRST-PASS.md). It includes test cases for higher-order comprehension and Replacement. The 22 tests separate the ordinary ordinal bounds, a proof reduction, consistency evidence, numerical and tree consequences, structural comparisons, normalization and higher types. Each public claim has its own prerequisites. The record checker is optional.

## Where to check the arguments

| Question | Manuscript | Claim records |
|---|---|---|
| How do triangles give two orders, and why are the bounds exact? | [§§1–4](manuscript/Z2.tex#L151) and [§9](manuscript/Z2.tex#L2207) | C01–C07, C11–C12 |
| How is a bound chosen before the next challenge, even for two dependent uses of one set? | [§§5–7](manuscript/Z2.tex#L1180) and [§8](manuscript/Z2.tex#L1875) | C08–C10, C52 |
| What can be computed, and how does the converse work? | [§§10–11](manuscript/Z2.tex#L2455) | C13–C15 |
| Why does one further level of comprehension change the row bound? | [§§12–15](manuscript/Z2.tex#L2948), [Appendix A](manuscript/Z2.tex#L8479) and [§§16–17](manuscript/Z2.tex#L4135) | C16–C28 |
| Which reductions terminate, and what is the output? | [§18](manuscript/Z2.tex#L5221) and [§§19–23](manuscript/Z2.tex#L5637) | C29–C34 |
| What happens at higher types and on signed inputs? | [§§24–29](manuscript/Z2.tex#L6417) and [§30](manuscript/Z2.tex#L7885) | C35–C48 |
| What does the finite comparison in Arai's version 4 show? | [Appendix B](manuscript/Z2.tex#L9137) | C49 |
| Which statements have formal evidence? | [§31](manuscript/Z2.tex#L8209) | C50, C68 |
| How do we translate proofs in both directions using quantifier-free induction? | [Appendix C](manuscript/Z2.tex#L9251) | C53–C55 |
| How much stronger is termination than consistency? | [Appendix D](manuscript/Z2.tex#L9759) | C56–C59 |
| Which changes of the copying rule matter? | [Appendix E](manuscript/Z2.tex#L10341) | C60–C63 |
| What justifies the premise? | [Appendix F](manuscript/Z2.tex#L10783) | C64–C65 |
| How does allowing more information to choose moves affect strength? | [Appendix G](manuscript/Z2.tex#L11213) | C66–C67 |

## Verification and scope

**Protocol_A tracked author verification** under [edition 2](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md). This AI-generated research manuscript contains paper proofs and supplementary Lean checks. The [author's run](verification/ORDINAL-ANALYSIS.md) records the scope of each result, including the additional assumptions for consistency. There is no claim of independent review of the release or end-to-end formal verification.

* [Project and conventions](PROJECT.md) · [Claim inventory](verification/CLAIMS.md) · [Source applications](verification/SOURCES.md)
* [Findings and revisions](verification/FINDINGS.md) · [Computation guide](verification/COMPUTATIONS.md) · [Release record](verification/RELEASE.md) · [File hashes](SHA256SUMS)

Use these commands from this directory. The first two require only Python. The last also requires pdfLaTeX and Poppler.

```sh
python -B ordinal-analysis-protocol/audit.py check verification/ORDINAL-ANALYSIS.md --require full --release
python -B verification/check.py --negative --examples
python -B verification/check.py --negative --examples --rebuild
```

The first checks the reported scope. The second checks files and transcripts and runs examples and negative controls. The third also rebuilds the manuscript and compares every page. To compile and replay the Lean proofs see [E01–E05 and E07](verification/COMPUTATIONS.md). The [standalone reduction](verification/lean/Pivot) and [additional checks](verification/lean/Induction) use Lean core. The [ordinal comparisons](verification/lean/Ordinal) use the pinned external projects.
