# A proposed proof of both Judah–Shelah consistency assertions

**Superseded.** See the [revised paper and the second round of reviews](second_referee_round_2026-12-11.md), including a correction to the scope of the lifting assertion. The material below records the first draft.

11 December 2026

Read the manuscript (outside this selection) · TeX source (outside this selection) · [Markdown source](twin_coordinates_and_causal_automorphisms_2026-12-11.md)

The manuscript gives a new argument for [Judah and Shelah, Sh:446, Theorems 1.1 and 1.2, p. 437](https://shelah.logic.at/files/94693/446.pdf#page=3). It uses the [history-dependent reading of dependent choice on p. 436](https://shelah.logic.at/files/94693/446.pdf#page=2). [Shelah's 2020 retraction](https://shelah.logic.at/files/204858/Shelah2020_Article_RetractionNoteOfBairePropertyA.pdf) concerns a gap in the original argument. No lemma from that argument is assumed here.

**Status.** The manuscript contains proofs of both implications. Four additional AI reviews of separate parts found no remaining gap. Some of their notes refer to an earlier title or version. The argument has yet to undergo external peer review or proof-assistant verification. The main point for further scrutiny is the extension of sequences of automorphisms in §5, especially the requirement (2) on where each sequence belongs.

## What the construction gives

Work in a ground \(W\) of ZFC. Alternate free tree amalgams and finite-support products of full Universal Meager forcing for \(\omega_2\) rounds. Write \(V\) for the extension and \(D=\mathcal P(\omega_1)^V\). Sections 1–6 prove ccc, so the cofinality of the construction and \(\omega_1\) are preserved.

| Target | Model | Argument |
| --- | --- | --- |
| Theorem 1.1 | \(K=L(D)^V\) with \(D\) and its elements in the base | Sections 7–8 give Baire witnesses for all sets of reals in \(K\). The code for an entire sequence of choices is a subset of \(\omega_1\). The reconstruction uses least ordinal labels at every history. |
| Theorem 1.2 | \(V\) | Section 7 evaluates a uniform projective definition with arbitrary real parameters. A single later UM tree and its finite flips cover any prescribed family of \(\omega_1\) meager sets. |

The constructible-universe interpretation gives the required starting consistency of ZFC from that of ZF. The remaining steps use set forcing and the inner model \(K\). No inaccessible cardinal or transitive set model is assumed.

## Dependency check

1. **Build the whole system before proving ccc.** A finite tree of requirements is tested by projecting leaves across edges. The resulting complete inclusions and the extensions of the ambient automorphisms in §§1–2 require no chain condition. Every allowed edge type is repeated \(\omega_1^W\) times at each vertex.
2. **Fix a possible first failure.** The product argument and the direct-limit reduction in §6 exclude UM and limit stages independently. At a remaining tree successor take elementary models \(N\prec M\) containing the indexed raw antichain, with \(N\in M\). All strict predecessors are ccc. This suffices in §3 to fix their Boolean values in \(M\) and at the top to fix the finite tuples in \(M\).
3. **Separate ground data from generic choices.** The ground maps \(\tau_n\) of §4 eventually preserve each finite part of the diagram and send \(M\setminus N\) outside \(M\). The individual automorphisms \(h_n\) are ground objects. Their sequence can depend on the generic, subject to (2). This condition supplies the entire sequence in the predecessor extension when a UM condition must absorb a tail of converging trees.
4. **Extend the sequence.** At a tree step the two actions on a shared edge induce the same prefix action and fix the marked Cohen cylinders. A rooted recursion determines coherent sequences in the vertex extensions. Only finite parts of those assignments are used at any one index. The ground join equality on p. 7 supplies fresh outgoing branches satisfying the moved demands. At a limit, (3) handles the ranks above \(\sup(N\cap\alpha)\). The comparison induction uses each fixed finite list eventually.
5. **Close the contradiction using raw conditions only.** For \(\xi\in(M\cap\omega_1)\setminus N\), work below \(p_\xi\). The generic must eventually contain \(h_n(p_{\tau_n(\xi)})\), although \(h_n\) fixes \(p_\xi\) and the two indices differ. There is no appeal to a countable decomposition of arbitrary Boolean values at the first failure.
6. **Transfer truth and Baire witnesses.** In §7 a root translation puts an assertion and the negation of its translate on the same free edge. Their incompatibility forces one Boolean value over the parameter stage and the marked Cohen real. A spare bit and a Cohen real from separate UM slots realize any actual relative Cohen input at a unital embedding. The open representative therefore agrees on every such input. The remaining inputs have one meager cover. Section 8 uses a uniform evaluation of finite definition trees and absoluteness of the real-coded witnesses.

## Supporting checks

| Review | Points checked |
| --- | --- |
| [Free tree and group actions](../work/direct_amalgamation_group_audit_2026-12-11.md) | Complete inclusions, normalizers, changes of incoming label, approximation maps and composition of restrictions |
| [Successor stages](../work/direct_amalgamation_successor_audit_2026-12-11.md) | UM tail absorption, agreement over shared edges, supply of copies and finite prescriptions in the ground |
| [Limits and the first failure of ccc](../work/direct_amalgamation_limit_audit_2026-12-11.md) | Direct-limit reduction, diagonal choice of the cutoffs and the absence of a circular appeal to ccc |
| [Cohen and inner-model transfers](../work/direct_amalgamation_transfer_audit_2026-12-11.md) | Unital embeddings, the common open representative, coding the errors, full dependent choice and the starting consistency strength |

The construction avoids the separate question whether an arbitrary mixed Cohen quotient is Knaster. The [earlier argument for Theorem 1.2](full_covering_stages_and_sweet_amalgamation_2026-12-11.md) and the [finite tree tests for reusing a large amalgam](reusing_a_large_cohen_amalgam_by_tree_tests_2026-12-11.md) are background. Neither is a premise of the new proof.

The build script (outside this selection) turns the Markdown source into TeX and assembles the review PDF.
