# Proof inventory

| Result | Checked conclusion | Limits |
| --- | --- | --- |
| Theorem 1 | [Cutoffs](../formal/Cutoffs.lean) proves the interval bound, relaxes genuine play to interval play, and proves the dichotomy for any ordered list covering final costs. | Apply it to the sorted set for one strategy, taking the observed reply at each history. Enumeration of histories and that identification are on paper. |
| Theorem 2 | The same file proves failure of every common cutoff and constructs a strategy on the interval of size $2^r$. | Lean allows any natural question. Restricting to the finite menu through $2^r-1$ preserves the strategy and all blocking questions. |
| Lemma 3 and Corollary 4 | [Certificates](../formal/Certificates.lean) extracts the least crossing from the earlier witness in A. | The interpretation via subalgebra inclusion and the odd-step progression count are paper arguments. |
| Theorem 5 | The same file proves transfer under a supplied game hypothesis, plus the numerical level bound for a strictly increasing list. | The game hypothesis includes the ceiling and legality of the inputs. The proof calculus, the adaptive interpretation and the restriction of that game to a fixed menu are external to Lean. |
