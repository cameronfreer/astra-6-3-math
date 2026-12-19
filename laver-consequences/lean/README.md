# Lean proof guide

Lean 4.36.0, Std only. Run `lake build` and `lake env lean Check.lean` here. The [root module](Consequences.lean) imports both proof developments. The [axiom report](../verification/axioms.txt) concerns the declarations listed in [Check.lean](Check.lean). Mathematical hypotheses appear as parameters and must be read in the statements.

## Graphs · §6

| File | Main declarations | Scope |
| --- | --- | --- |
| [Graph](Consequences/Graph.lean) | `Model.comp`, `Minor.order_le`, `reflect_pad` | Branch-set minor relation, order monotonicity, Lemma 19 with isolates allowed on both sides |
| [Compactness](Consequences/Compactness.lean) | `tagged_pair`, `diagonal`, `longest_exists` | Finite tags, finite branching, existence of a greatest controlled length |
| [Obstructions](Consequences/Obstructions.lean) | `graph_sandwich`, `theorem20`, `compose_gaps` | Minor-closed classes, worst first gap with attainment, all three inequalities and the composition bound |
| [Runs](Consequences/Runs.lean) | `run_lower`, `block_growth`, `corollary21` | Consecutive obstruction orders and exponential growth |
| [Basic](Consequences/Basic.lean) | `upperOfSize`, `lower`, `sandwich` | Underlying order argument, including the strictly larger starting order |

A graph of order n uses the labels 0 through n−1. Symmetry and the endpoint condition rule out edges outside this range and loops. Connectedness of a branch set means every predicate closed along its internal edges spreads from any one vertex to the rest. Taking reachability from a chosen vertex as the predicate recovers the usual path characterization. Composing models replaces each branch vertex with its whole branch set. The cone uses label n for its apex. In the reflection proof, an ordinary branch containing the host apex receives the source apex branch. The proof handles an empty source separately.

`MinorClosed.obstruction` uses minimality in a preorder. Several labelled representatives of one graph may be obstructions. A comparison between them forces equal orders, which suffices because the intervals are disjoint. Conversely, forbidding a tagged antichain makes each selected entry a minimal nonmember. This direction only needs inclusion. Every isomorphic copy admits singleton branch sets in both directions, so membership in a downset is invariant under relabelling. No quotient or canonical labelling is needed.

`GraphMinorTheorem` is the sole external mathematical premise of `theorem20` and `corollary21` apart from the growth conditions on g in Theorem 20. Its statement is that every sequence of finite graphs has an earlier graph that is a minor of a later one. Lean handles tags and the passage to a uniform finite bound. Each column of an array of longer and longer sequences is stabilized by its tag, vertex count and finitely many adjacency bits. The diagonal argument needs a common row only for each pair of positions. Neither the deep graph minor theorem itself nor an executable enumeration algorithm is included.

## Laver consequences · §§1–3

| File | Main declarations | Scope |
| --- | --- | --- |
| [Basic](Consequences/Basic.lean) | `period_transfer`, `Lines.iterated` | General transfer to table orders and the path argument with retained prefix |
| [Rows](Consequences/Rows.lean) | `Rows.rules`, `Rows.four` | Derive the transport rules and Lemma 4 from the row identities |
| [Scaling](Consequences/Scaling.lean) | `Orbit.scales`, `Orbit.scaled_line`, `proposition6` | Translation, composition of square scales, recursive lines, removal of the initial segment |
| [Columns](Consequences/Columns.lean) | `Edge.trans`, `height_to_length`, `Chain.usable` | Definition 7, the chain after Lemma 8, and numerical availability |
| [Budget](Consequences/Budget.lean) | `tower_index`, `budget`, `game_chain` | Tower height, explicit edge costs and the initial usable chain |
| [Game](Consequences/Game.lean) | `Interpretation.play`, `adaptive` | Adaptive replies with arbitrary finite tuples, early stopping and simultaneous terminal tests |

There are two separate conditional arguments.

1. **Before insertion.** Supply `Rows` with application, composition, the capped action laws and critical points. `Orbit` supplies the first three values, an unsaturated top, translations and square scaling. Its elementary scales are $4^{2^i}=2^{2^{i+1}}$. The combination proof removes the highest bit of the exponent of four. `Low` retains just the inequalities and row equations of (5) needed here. Proposition 6 ends at the strict inequality below $j(4N)$ with a path of length $g(n)-n$. Identifying the model with actual Laver tables and proving the input laws remain external.
2. **After insertion.** Supply the tall edge of Lemma 8 in the projected table. Index zero in the chain is the base, hence index $X+1$ is the first game column. The budget proof uses the constants from §3, including the full terminal reserve. Supply `Starts` to realize an empty context on this chain and `Interpretation` for the local logical operations. These include the arity bound, fixed peak bound, shortening, bounded correctness, negative simulation, cut and the single-variable consequences of abstraction. Lean derives the tuple moves and game by induction. It does not derive these interpretation rules from a tableau. The intended numerical limit is $q(k)-1$.

`Win` is the alternating quantifier formulation of a winning strategy. The respondent chooses a tuple before future requests, and every history has a stopping condition. This result does not compute the strategy. Lemma 8's insertion, the actual finite interpretation, Theorems 12–14 and the coloring proof length at $q(5)$ remain outside the Lean development.
