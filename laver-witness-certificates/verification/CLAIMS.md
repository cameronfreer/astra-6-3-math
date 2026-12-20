# Proof inventory

| Result | Checked conclusion | Limits |
| --- | --- | --- |
| Theorem 1 | [Cutoffs](../formal/Cutoffs.lean) proves the interval bound, relaxes genuine play to interval play, and proves the dichotomy for any ordered list covering final costs. | Apply it to the sorted set for one strategy, taking the observed reply at each history. Enumeration of histories and that identification are on paper. |
| Theorem 2 | The same file proves failure of every common cutoff and constructs a winning strategy. `finite_sharp` restricts the questions to the finite menu of size $2^r$. | As in Theorem 1, passing to the list of actually attained maxima is on paper. |
| Lemma 3 and Corollary 4 | [Certificates](../formal/Certificates.lean) extracts the least crossing from the earlier witness in A. [Progressions](../formal/Progressions.lean) proves the odd-step case, the 33-term instance and the missing-label bound by disjoint blocks. | The interpretation via subalgebra inclusion is a paper argument. |
| Theorem 5 | [Certificates](../formal/Certificates.lean) proves transfer under a supplied game hypothesis, plus the numerical level bound for a strictly increasing list. | The game hypothesis includes the ceiling and legality of the inputs. The proof calculus, the adaptive interpretation and the restriction of that game to a fixed menu are external to Lean. |
