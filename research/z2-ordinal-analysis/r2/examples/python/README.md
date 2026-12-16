# Earlier finite experiments

These programs accompanied working arguments about finite records, copying, interval comparisons, colour graphs and arithmetic interpreters. Their original archive locations appear in [the source table](../../SOURCES.tsv). The labels below use their historical opening lines. They do not report a fresh verification of the assertions in the drafts.

Use Python 3.12 in this directory. For a short experiment run `python3 -B difference_game_checks.py`. For the sample of the two-colour construction use `python3 -B bm4_binary_replay_check.py --width 4`. The pairing option of that program and `check_pair_digit_bound.py` need the independent Python directory from the revision identified in the [pair-width study](../../../notes/v1.0.0/studies/z2-pair-width-bound.tex). Those third-party files are excluded. Other programs can be expensive and some supply functions to their neighbours. The current paper has its own [computation instructions](../../../../../z2-ordinal-analysis/verification/COMPUTATIONS.md).

* [bm4_binary_replay_check.py](bm4_binary_replay_check.py) — Finite checks for the two-colour Buchholz replay theorem.
* [bm4_certificate_rules.py](bm4_certificate_rules.py) — Numeric witnesses for CertificateSyntax at Goucher revision fd800ecc.
* [bm4_comparison_games_check.py](bm4_comparison_games_check.py) — Check the one-row comparison games against the project's BM4 expansion.
* [bm4_diagonal_classes_check.py](bm4_diagonal_classes_check.py) — Direct tests of expansions in the diagonal-class argument, padded to three rows.
* [bm4_diagonal_models_check.py](bm4_diagonal_models_check.py) — Check generation paths and raw copying in Sections 3 and 5.
* [bm4_epsilon_interval.py](bm4_epsilon_interval.py) — Recognize the epsilon interval of a generated nonunit BM4 core.
* [bm4_exposure_cost.py](bm4_exposure_cost.py) — Exact costs for exposing a row ancestor. Compare predictions to native BM4.
* [bm4_finite_rows_check.py](bm4_finite_rows_check.py) — Finite tests of the nested-label insertion rule and equation (10).
* [bm4_forest_interval.py](bm4_forest_interval.py) — Search for the first generated core outside a forest interval.
* [bm4_frame_check.py](bm4_frame_check.py) — Adversarial finite checks for the paper on projective comprehension.
* [bm4_gamma_check.py](bm4_gamma_check.py) — Finite tests for Relative Veblen normal forms in the Bashicu matrix system.
* [bm4_graded_calls.py](bm4_graded_calls.py) — Finite multisets of graded BM4 calls, encoded with one additional binary row.
* [bm4_guarded_towers_check.py](bm4_guarded_towers_check.py) — Guarded moves and copy identities. Run next to bm4_native_hardy_check.py.
* [bm4_history_interpolation.py](bm4_history_interpolation.py) — Operations on padded column words and finite BM4 histories.
* [bm4_native_certificate_emitter.py](bm4_native_certificate_emitter.py) — Compile a native move to finite copy rules using local names for large addresses.
* [bm4_native_hardy_check.py](bm4_native_hardy_check.py) — Bounded checks for the native BM4 Cantor and Hardy paper.
* [bm4_parent_forests.py](bm4_parent_forests.py) — Expand raw BM4 parent forests and emit their step certificates.
* [bm4_prefix_limits.py](bm4_prefix_limits.py) — Decide whether every finite prefix of an affine column stream is generated.
* [bm4_reflected_labels_check.py](bm4_reflected_labels_check.py) — Finite matrix checks only. The stage-reflection argument is not simulated.
* [bm4_relative_cut_check.py](bm4_relative_cut_check.py) — Finite falsification tests for diagonal grafts and the two-column cuts.
* [bm4_relative_derivative_check.py](bm4_relative_derivative_check.py) — Try to falsify the two derivative rules, beyond the two-column test.
* [bm4_threshold_check.py](bm4_threshold_check.py) — Finite tests of the two threshold families. Run beside bm4_native_hardy_check.py.
* [check_address_recipe_observations.py](check_address_recipe_observations.py) — Finite checks of BM4AddressRecipes.footprintRead, trimmed_same and minimumFloor.
* [check_baire_decision_depth.py](check_baire_decision_depth.py) — Exact finite decision depths for the copy-address observable on zero columns.
* [check_bm4_epsilon_interval.py](check_bm4_epsilon_interval.py) — Bounded regression checks for the two-letter theorem's executable tests.
* [check_bm4_forest_interval.py](check_bm4_forest_interval.py) — Regression checks for unbounded forest endpoints and their certificates.
* [check_cnf_worm_paths.py](check_cnf_worm_paths.py) — Replay the one-row reachability algorithm in z2-arithmetic-comprehension-clocks.tex.
* [check_color_graph_retraction.py](check_color_graph_retraction.py) — Check the finite-width retraction for the colored interval-copy game.
* [check_color_rank_identities.py](check_color_rank_identities.py) — Exhaust the finite move identities used to calculate ranks in the color game.
* [check_first_fragment_clocks.py](check_first_fragment_clocks.py) — Finite replay checks for the fixed-level Arai-to-Bashicu schedule.
* [check_graded_native_calls.py](check_graded_native_calls.py) — Bounded checks of graded-call coding and literal paths in the BM4 expansion.
* [check_graph_loop_interpreter.py](check_graph_loop_interpreter.py) — Finite checks for the LOOP interpreter and its private graph clocks.
* [check_graph_native_pivot_compiler.py](check_graph_native_pivot_compiler.py) — Compile a colored interval-graph move to literal, normalized BM4 moves.
* [check_graph_shortcuts.py](check_graph_shortcuts.py) — Replay one-color shortcut compilation and the three-vertex colored examples.
* [check_heap_birth_history.py](check_heap_birth_history.py) — Replay numeric reference actions and compare lazy birth records to eager copies.
* [check_history_interpolation.py](check_history_interpolation.py) — Cross-check certificates, shortest distances, and width-only residuals.
* [check_linear_pair_clocks.py](check_linear_pair_clocks.py) — Check the spending and translation paths by replay of literal Bashicu digits.
* [check_matrix_stage_cuts.py](check_matrix_stage_cuts.py) — Finite checks for the native diagonal cuts and the pair-word stage formula.
* [check_native_word_embeddings.py](check_native_word_embeddings.py) — Finite replay of the KB and list embeddings using padded BM4 moves.
* [check_one_height_reset.py](check_one_height_reset.py) — Replay the native one-height reset and initialization using the BM4 rule.
* [check_one_row_evaluator.py](check_one_row_evaluator.py) — Check a primitive-recursion evaluator against raw padded BM4 expansion.
* [check_pair_digit_bound.py](check_pair_digit_bound.py) — Exercise the symbol-count digit rule on small generated pair sequences.
* [check_rectangular_graph_moves.py](check_rectangular_graph_moves.py) — Finite checks for the one-row graph reduction and the mixed-row copy formula.
* [check_reflection_column.py](check_reflection_column.py) — Finite replay checks for the two directions of the reflection-column theorem.
* [check_sparse_native_parents.py](check_sparse_native_parents.py) — Check direct parent edges after one native Bashicu expansion.
* [check_stored_closure_copy.py](check_stored_closure_copy.py) — Check an ordinary allocation with an all-set or all-number callback.
* [check_width_responder.py](check_width_responder.py) — Check the optimal width-only BM4 responder with explicit changed edges.
* [difference_game_checks.py](difference_game_checks.py) — Exhaustive checks of the departure rule and the nonroot ranking convention.
* [witness_spectra_check.py](witness_spectra_check.py) — Finite checks of the fresh-query map and the frozen comparison assignment.
* [bm4_finite_rows_pivot_audit.py](bm4_finite_rows_pivot_audit.py) — Test the manuscript's copy formulas directly against the native step function.
