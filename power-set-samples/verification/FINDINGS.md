# Findings

* Lemma 2 of [One more sample](../papers/One_more.tex) is correct as stated for available relations. Lean uses its argument, including the two descents through one failure table.
* The row clause is needed there only for nonempty faces that do not pass their own anchor. The new index need not exceed the old maximum. This agrees with the remark in [Sampled faces](../papers/Sampled_faces.tex), Section 2, and lets one Lean proof cover both rules.
* The formula interpretation also avoids late indices. To code $(x,y)$ let $a$ have first member $x$. If $y<a$, a code for the pair $y,a$ lies above $a$ and has first member $y$. Otherwise any label with first member $y$ lies above $a$.
* The finite form of the bound uses 13 spare samples after the given solution, or 18 from the nonincidence matrix. We have not tried to reduce these numbers.

## Open checks

* Independent review of [III](../papers/Unary_threshold.tex), Section 4, where two places are filled after the next size is known.
* Formalization of clause (b), and with it Replacement and Power Set.
* Existence of finite lists with both halves of the label set.
* The four cited papers were copied for reference. Of these, only the truncation lemma has been checked here.
* We know of no independently studied geometric principle equivalent to the diameter-edge condition.
