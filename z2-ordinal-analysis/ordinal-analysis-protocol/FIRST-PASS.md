# A first pass through an unfamiliar proposal

**Start with a sentence you might actually print.** “The ordinary ordinal of $T$ is the type of $D$” asks for a different argument from “the consistency of $T$ follows from a combinatorial assertion that I accept independently”. Choose a row of the [reporting table](README.md). Fill in the scope in [RUN.md](RUN.md) before giving any test a pass. The numbers OA01 through OA22 refer to [TESTS.md](TESTS.md).

## Trace one proof

Write down the following seven items for the same inference. It is fine to give a symbolic computation with variables ranging over all admissible data.

1. Give its conclusion, all its premises and the actual proof of each premise you intend to vary. Mark the eigenvariables.
2. Draw the cut which will consume the witness. List the two copies of the consumer's argument after contraction. Arrange that a later query uses something learned in the first.
3. Write the input of the algorithm. Cross out any data it is supposed to extract for itself. Often the decisive items are a rank on the premise, a choice of a witness, or a semantic correctness proof for a code.
4. Name the old label, the active occurrence, every argument slot, the saved context and the required inequalities. Give the scope check for a duplicated occurrence.
5. Execute each intermediate operation. Write down the new slots, label and comparison for each. If an operation changes names, apply it to a value stored inside another value and to the binders of the continuation.
6. Try a different legal input, including a fresh name and an equal old name. If a strategy has been specified, try to force it to choose the wrong new cut. If termination of all choices is asserted, start with that cut.
7. At an empty conclusion, give a reason there is a next operation on every challenge. A computation stuck on a missing value fails here even when the label would decrease at any available move.

In a semantic proof of an ordinal bound the crucial step can instead be a closure property for all parameters at once. State and test that property. Leave entries about syntactic reduction open until an actual reduction is available.

## For third-order arithmetic

Specify the three sorts and equality at each one. Test the comprehension instance
$$
 \exists\mathcal Y\ \forall X\ (X\in\mathcal Y\leftrightarrow
          D(X,\mathcal P)),
$$
where $D$ is allowed to quantify over collections, and $\mathcal P$ is a collection already in the environment. Ask for membership at $X$ and again at a set $X'$ built using the first answer. Next take different names for extensionally equal sets. Trace one membership transport. A table of answers on previously named sets needs an argument for extension to the new set. Pointwise existence of the answers does not by itself give a simultaneous code in the stated base. Record whether a choice axiom or an additional collection principle supplies it.

## For set theory

Fix how the arithmetic, reals, tree tests and well-ordering formulas of the proposal are interpreted. Consider a deduction of
$$
 \forall x\in a\ \exists! y\ \varphi(x,y,p)
$$
using further instances of Replacement, with $\varphi$ unbounded. Apply Replacement. Hide the output behind an ordinary cut and transport one of its parameters across an equality. Duplicate the output and use it in two subordinate arguments with different parameters. The test asks where the bounds on those calls come from in the original deduction. Also record the separate steps for Infinity, Power Set, Foundation and any use of Choice. For a large cardinal extension repeat this exercise at a use of the new axiom. Identify the new operation on the notation, or prove a conservation theorem explaining why no new operation is needed for the stated consequence class.

## A small worked verdict

Suppose the terms in block $p$ are the nodes of the tree in the conclusion of proof $p$, ordered by extension and first difference, with a greatest term added. Failed proofs have trivial blocks. The full assumptions and the two bounds are in [control 1](CONTROLS.md). Here are sample entries, shortened for display.

| Test | Candidate result | Evidence and probe |
|---|---|---|
| OA04 | PASS for the ordinary upper bound | A proof of each descending-list tree supplies its own block. Every element below the last entry gives a one-letter extension with a certificate. Induct up the given linear order to bound it by the root rank. |
| OA05 | PASS for labeling the indicated trees | Use the new greatest term in the checked block as the bound and the actual node as label. Extension strictly decreases. Neither the next input nor its length is needed to choose the bound. |
| OA06 | OPEN for a reduction of the hard inference | Looking up a block gives no calculation of the effect of a duplicated witness on any proof state. The construction supplies no such calculation. |
| OA10 | FAIL for the offered justification by erasure | After the proof check is erased one can insert an endless unary tree. Its prefixes in reverse extension order descend forever. |
| OA15 | FAIL for the stated presentation | The proof predicate determines the domain of the notation. Renumbering proofs leaves the same defect. |

**Defensible report.** Under the stated soundness hypothesis the ordinary ordinal is computed and the supplied trees can be labeled uniformly. The example does not establish an analysis of the difficult inference or independent grounds for consistency. This is a partial illustration. A real run must justify all prerequisites and record even the unattempted tests as OPEN.

## Hand the result to another researcher

Follow the [research handoff procedure](HANDOFF.md) from the first working draft. Retain the mathematical argument for a failed attempt as well as its repair. Publish the available working notes and a versioned guide with the release. Record any gaps in the [run sheet](RUN.md).

Give the exact revision, one link to the completed run, the release record and instructions for rerunning the checks. In the public sentence state the theory, consequence class, presentation, bases and any prior warrant. Say which part would still be missing under a stronger reading. For instance, a result about the recursive orders provably well-founded in a set theory leaves its general set-existence consequences to be investigated.
