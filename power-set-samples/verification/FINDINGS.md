# Findings

* Lemma 2 of [One more sample](../papers/One_more.tex) is correct as stated for available relations. Lean uses its argument, including the two descents through one failure table.
* The row clause is needed there only for nonempty faces that do not pass their own anchor. The new index need not exceed the old maximum. This agrees with the remark in [Sampled faces](../papers/Sampled_faces.tex), Section 2, and lets one Lean proof cover both rules.
* The formula interpretation also avoids late indices. To code $(x,y)$ let $a$ have first member $x$. If $y<a$, a code for the pair $y,a$ lies above $a$ and has first member $y$. Otherwise any label with first member $y$ lies above $a$.
* The finite form of the bound uses 13 spare samples after the given solution, or 18 from the nonincidence matrix. We have not tried to reduce these numbers.
* Replacement needs clause (b) only in the form that a definable function on an initial segment of labels is bounded.
* The Power Set step does not need ordinals. Subsets of an initial segment have canonical labels, compared lexicographically, and these labels are bounded once the projection uses one more sample.
* When power sets exist, every unbounded class has two labels whose rows agree below a given bound. Then lists can be built without the reserved places of [III](../papers/Unary_threshold.tex), Section 4. The same lists pass for every delay. This does not check that section, which works without Power Set.
* The two finite rules enter the interpretation only through two principles. Bounded classes are rows arbitrarily late, and a definable family of nested rows is bounded if its rows differ early enough. For the diameter-edge condition both hold for rows without their greatest member.
* For that condition one list and one simplex work for either tested sample and every target spanned by labels up to the anchor.
* For the six-vertex rule the anchor of clause (b) can be `max F` in both uses. This agrees with the restriction allowed in the theorem of [One more sample](../papers/One_more.tex).

## Open checks

* Independent review of [III](../papers/Unary_threshold.tex), Section 4, where two places are filled after the next size is known.
* Formalization of the comparison of arithmetic, including the upper bounds in the right set theories.
* Diameter edges with arbitrary lengths, where real tables replace integer ones, and the rule with one repeated motion.
* The four cited papers were copied for reference. Of these, only the truncation lemma has been checked here.
* We know of no independently studied geometric principle equivalent to the diameter-edge condition.
