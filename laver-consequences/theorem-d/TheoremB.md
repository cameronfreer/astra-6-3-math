# Theorem B in Lean

[Paper, §5.3](../manuscript/laver-consequences.pdf#page=22) · [Statement](../manuscript/laver-consequences.tex#L99) · [Build instructions](README.md#reproduction) · [Seventeen axiom reports](../verification/theorem-b-axioms.txt)

**The numerical comparison in B(2) is complete.** Lean proves $M_*<f_{\varepsilon_0}(120)$ with no hypotheses and proves $f_{\varepsilon_0}(120)<q(5)-1$ given that some first-row period reaches 32. In particular, the comparison does not require a proof interpreter or the coloring theorem.

**B(1) has a conditional Lean proof.** The remaining work concerns integer polynomials. The formal statement [theoremB_one_of_descent](TheoremB/Coloring.lean) quantifies over a class of legal families and a starting family. It takes their arithmetic properties as hypotheses. The statement allows any coloring of the natural numbers by two colors. Its conclusion puts both witnesses, their sum and their product in the required interval, so an arbitrary extension of a coloring on the interval suffices.

## What is the integer being bounded?

[Bounds](TheoremB/Bounds.lean) computes a step function for a suffix of equal coordinates. [Recurrence](TheoremB/Recurrence.lean) proves the base cases, the last-nonzero-coordinate rule and the identity with the expression in the paper. Entries start with the most significant. Iteration at zero coordinates is the identity, even at positive stage. No tower or entire recursion is evaluated.

The key estimate `full_bound` uses three more iterations of Goucher’s operator at type one per coordinate. The comparison `Below n f g` bounds $f(x)$ by $g(y)$ for $x\le y$ and $y\ge n$. This lets us iterate the estimate without assuming the lower argument stays large. [Start](TheoremB/Start.lean) pays for $E$ and the starting tower from argument 120. It reuses the doubling estimate from E. [TheoremB](TheoremB.lean) puts the result below level three and then uses the grid strictly below the sixth point of the first successful table.

## Where the coloring proof stops

* [Progression](TheoremB/Progression.lean) constructs the centers and all the comparisons between them. The induction is on the output radius. The lower bound `P_min` makes both smaller calls available. A profile records the colors at $2m+1$ shifts. The earlier centers are constructed in the translated coloring. Pigeonhole gives the desired progression.
* [Pair](TheoremB/Pair.lean) checks the three rows of pairs. The product rule propagates a change of color up through exponent 25. One choice of $z$ has five powers of one color, forcing the colors of the required multiples. The proof includes the divisibility, gap and interval checks for every pair used in a contradiction.
* [Coloring](TheoremB/Coloring.lean) dilates the integer interval by the divisor, moves its center and combines the two arguments at the exact $H$ of the paper.

Two arithmetic tasks are open.

1. Instantiate `Descent` with families of integer polynomials of degree at most 200. Verify zero constant terms, the weight decrease after subtracting the least-degree polynomial, the new coefficient bounds and the size of the appended center. A zero difference may be discarded.
2. For each allowed divisor and gap parameter, supply a legal initial family at the constant vector of 200 copies of $T$ and verify `Layout`. This requires checking the listed quotients and shifts at every positive step up to $H$, the bounds on the monomials and the final room in $E(H)$. The family is fixed before the coloring and step are chosen.

Neither task assumes a coloring result. The [paper](../manuscript/laver-consequences.pdf#page=23) supplies both arguments. The divisor and gap parameter can each equal 32. This remains a two-color, two-term result.
