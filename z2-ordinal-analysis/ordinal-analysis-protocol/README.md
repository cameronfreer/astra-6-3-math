# Ordinal Analysis Protocol

**Version 1.1 · 16 December 2026 · A subject-specific extension of [Protocol A, edition 2 with the research handoff amendment](https://github.com/elliotglazer/protocols/blob/ed51f74964c5fcddeb6ce0c517c1c1c4937b332a/Protocol_A.md)**

[Start here](FIRST-PASS.md) · [22 tests](TESTS.md) · [Run sheet](RUN.md) · [Research handoff](HANDOFF.md) · [Worked example](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/z2-ordinal-analysis/verification/ORDINAL-ANALYSIS.md)

Version 1.1 adds a cumulative research handoff to the release procedure. The mathematical tests and reporting profiles are unchanged. To adapt a 1.0 run, keep the old run and add the four report fields described in [the handoff guide](HANDOFF.md).

Use this protocol to state, test and report an ordinal analysis of a recursively presented theory. The output is a list of proved implications with their bases and a precise public claim. A project can establish an exact ordinal and leave the consistency argument open. It can also prove a consistency reduction without determining the exact ordinal.

Protocol A governs how to verify the work. This protocol specifies which mathematical questions to ask. It adds no requirement for an outside reviewer, a proof assistant, a particular family of ordinal terms or a particular reduction calculus. A formalization and the paper can receive different verdicts.

## What the tests separate

```mermaid
flowchart TD
  S["OA01–02 · Theory and notation"] --> O["OA03–04 · Both ordinal bounds"]
  S --> R["OA05–06 · Proof reduction and hard inference"]
  O --> T["OA07 · Tree comparison and conservation"]
  R --> T
  R --> G["OA08 · Relative consistency"]
  G --> K["OA09 · Exact cost of the premise"]
  K --> W["OA10 · Grounds for accepting it"]
  R --> N["OA11–14 · Functions, induction and reflection"]
  O --> F["OA15–16 · Structure and fragments"]
  S --> P["OA17–19 · Proof normal forms and their strength"]
  S --> H["OA20–22 · Higher types and effectiveness"]
```

Arrows suggest a reading order. The reporting table below gives the actual prerequisites. For a proposed solution, start with [one concrete stress test](FIRST-PASS.md), then follow the relevant branches. Cite an exact relative consistency statement whenever the warrant remains disputed.

## Run it

1. Copy this directory. Pin the protocol version and the version of the research under review. Read Protocol A. Start with [the run sheet](RUN.md). Its entries can point into an existing project inventory.
2. Before inspecting the proposed upper bound, fill out the scope and choose the claims to test. Write down the independent reasons, if any, for accepting the proposed consistency premises. Record the answer even if it is “none yet”.
3. Try the [negative controls](CONTROLS.md). Then trace the hardest inference on an actual example. A failure here can save months of verification of a weaker theorem.
4. Work through [the tests](TESTS.md) in order. For each, record the exact statement, argument location, established inputs, and a check which could have failed. Record the first missing implication even if a different proof establishes the conclusion. Use [the consistency test](CONSISTENCY.md) for OA09 and OA10.
5. Check the proof of every implication needed for the proposed wording. Run the computations and deliberate failures in the release instructions. Repeat affected tests after repairs. Complete the Protocol A release record with the resulting wording and the remaining limitations.
6. Preserve the actual research as the argument develops. Follow [the handoff procedure](HANDOFF.md) to publish the cumulative evidence with the release, record gaps and test recovery. Include this check for every reporting profile. Keep the mathematical verdict and the status of the release distinct.

The optional command `python3 audit.py init my-run.md` copies a blank form without overwriting an existing file. Run `python3 audit.py check my-run.md` to list omissions and `python3 audit.py check my-run.md --require full` for a full-suite report. Python 3.10 or later suffices. The command checks the record, never the mathematics. The same procedure works on paper.

| Command or option | Result |
|---|---|
| `python3 audit.py selftest` | Tests a blank record, a synthetic completed record, ten damaged records, the status rules and fourteen command-line cases. |
| `check` with no profile | Exit 0 for a filled record, including one with open problems. |
| `check --require` with one of `ordinal`, `reduction`, `gentzen`, `evidence`, `structural` or `full` | Exit 1 if the filled record lacks a required pass. The six names refer to the rows below in order. |
| `check my-run.md --require full --release` | Additionally requires the handoff status `CHECKED`. A pending or missing handoff gives exit 1. A checked handoff needs links in both evidence fields. The software does not follow them. |
| A malformed or incomplete run | Exit 2 for the record check. An unreadable file or an attempt to overwrite with `init` is an operating error (exit 1). |

For instance, changing only OA10 from PASS to OPEN leaves the Gentzen verdict available and blocks the evidence verdict. Run the checker with both options on a copy of a completed form to see the distinction.

## Interpret the result

| Wording supported by this protocol | Required tests |
|---|---|
| “The ordinary proof-theoretic ordinal of $T$ is $\alpha$.” | OA01–OA04 |
| “We give a uniform ordinal reduction of proofs of $W_e$.” | OA01, OA02, OA05, OA06 |
| “We give a relative Gentzen consistency proof.” | OA01, OA02, OA05, OA06, OA08 |
| “The analysis supplies independent consistency evidence relative to $W$.” | The preceding consistency tests and OA09–OA10. Name $W$ and the reason for accepting it. |
| “We give a structural ordinal analysis of $T$.” | OA01–OA08, OA11–OA16. Name the consequence class and base. |
| “The analysis passes the full test suite, including consistency evidence relative to $W$.” | OA01–OA22, including the normalization and higher-type statements at their specified scope. |

These are reporting conventions for this protocol. They are not assertions about how every proof theorist uses the word “analysis”. A project may report any additional individual result that passes its own test and dependencies. No averaging is allowed. A missing implication cannot be compensated for by another impressive result.

| Status | Meaning |
|---|---|
| **PASS** | The precise claim is supported, with the agreed base and explicit prior commitments. |
| **CONDITIONAL** | A needed mathematical input or source application remains unestablished. State the implication and identify that input. |
| **OPEN** | No proof has been verified. This includes questions outside the project's chosen scope. |
| **FAIL** | A specific obstruction defeats the stated argument or claim. Record which, and give the obstruction. |

A relative theorem can pass as a relative theorem. For example one can prove the reduction in primitive recursive arithmetic while taking termination as the stated premise. Passing that test supplies no evidence by itself for accepting the premise. A blanket “assuming the analysis is correct” cannot turn an open entry into a pass. Every affirmative release claim also requires the corresponding Protocol A checks. An unreviewed source reading can be informative without constituting a release.

## Portability

The defaults in the tests concern ordinary $\Pi^1_1$ ordinals and finitely coded deductions. For a stronger theory first specify its interpretation of numbers, reals and trees. A claim about arbitrary conclusions in the stronger language needs a separate reduction and a matching lower comparison. If the question changes, keep the old entry and add the new one. An ordinal, a functor on orders, and a reduction on proof terms have different types.

Compare the [original version 1.0 run](https://github.com/elliotglazer/astra-6-3-math/blob/79b939bcee618a1ecf38f9e77940d020ae1b3bb2/z2-ordinal-analysis/verification/ORDINAL-ANALYSIS.md) with the [updated record](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/z2-ordinal-analysis/verification/ORDINAL-ANALYSIS.md) and its [working notes](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/RESEARCH.md). The protocol can be used independently of every result from that project.
