# The finite Kinna–Wagner extension and the problem of removing Choice

## What the existing argument establishes

I found no gap in Section 7 of [the diagonal games note](output/pdf/meadows-games/diagonal.tex). The two uses of a fixed finite Kinna–Wagner principle are independent.

* Once the Glazer–Meadows rank construction has produced its class model \(N\), the internal diagram \(D\) of its constant labels and the reading of ordinal labels are available. For each **fixed standard** \(t\), the two directions of the recursive formula for \(B_{t+1}\) express equality of the actual members of the proposed value with the represented members. The induction is an external one on the formula depth. When a set is injected into \(s\)-fold subsets of an ordinal, the range has depth \(s+1\). The Kuratowski pairs have depth \(s+2\) and the transferred membership relation has depth \(s+3\). Existence of the collapse on the intended codes follows from the original injection's inverse. On any other code, the formula asks for a collapse and can default to the empty set. The uniqueness proof is by Set Induction in KP. There is never a need to collect the class diagram in a set.
* For an infinite initial ordinal \(\mu\), an injection \(\mathcal P^{s+1}(\mu)\hookrightarrow\mathcal P^s(\alpha)\) implies that \(\alpha\) cannot inject into \(\mu\). Indeed repeated direct image would give a forbidden injection into \(\mathcal P^s(\mu)\). Bounded Separation with the displayed powers as bounds suffices. Full Set Induction gives the least excluded ordinal. The resulting finite lists of initial ordinals stay initial in \(L\), which has KP and its definable well-order. Bounded Collection there gathers the injections needed for regularity of existing successor cardinals. Finite Skolem hulls inside a successor cut suffice for the subset bound. In particular the hull need only satisfy the finite fragment for transitive models of constructibility with correct levels. The hull has the ambient rank on its elements, so collapsing it does not require the general axiom of collapse. See [the cut argument](meadows-constructible-cuts.md).

Consequently the vacuity claim for the sequel follows already from the version with ordinal well-orderability, and Section 7 extends the conclusion to the stated weaker hypotheses.

## What would still be needed for a stronger theorem

Suppose instead \(W\models\mathrm{KP}+\mathrm{Power}+U\) with arbitrary bounded-complexity \(U\). The rank procedure continues to produce the diagram and the reading of ordinal labels. Extending the proof this way would require both of the following.

1. A **single** formula interpreting the actual values of the labels, or another way to produce the definable return maps for the interpretations.
2. Enough determinacy and certificates for the particular games, independently of the cardinal argument invoking a fixed \(\mathrm{KWP}_s\).

Neither is a requirement on the existing theorem. A family of formulas \(B_t\) of increasing complexity would not by itself give the first property. A relation in the model collecting the true matches between natural labels and all elements of an arbitrary transitive set would already enumerate the set by an internal well-ordered domain. Such a relation cannot be assumed available in a model with failures of Choice.

## An alternative for the game-theoretic part

The following elementary substitute for determinacy works in KP with full Set Induction. It only applies directly to closed payoffs for Player II. Both players may have countably many moves, with finite positions coded by integers. The tree of legal positions is recursive or given as a set. Player I wins by leaving it.

Call a position red if I can supply a set of legal positions supporting a strategy which reaches a failure in ordinally bounded time. More precisely use a tree of positions with ordinals strictly decreasing down its edges. At each live I-node include one chosen successor and at each live II-node include all successors. A position where the closed condition has already failed may be a leaf. All the checks are bounded with the tree, strategy, ordinal map and integer domain supplied. Thus redness is \(\Sigma_1\).

At I-nodes redness means some child is red. At II-nodes it means all children are red. The latter implication uses only bounded Collection to collect rooted certificates. If a collection includes several per child one can merge all of them, retaining at each position the least ordinal offered there. At an I-node choose the least move from a certificate realizing that minimum. At a II-node every successor has a smaller ordinal offered by that same certificate. The union of the domains, minimum map, and choices are obtained by bounded tests on the collected data. A new root receives an ordinal above all numbers in the rank ranges.

At any nonred root II can therefore choose the least nonred successor at every II-node. This is a class strategy definable over the ambient model. It meets every class play for which finite histories exist by induction. A red certificate, conversely, defeats every definable class response by ordinal induction. If the starting tree belongs to \(L\), these claims can be proved within \(L\), but the losing side's class response need not belong to \(L\). One can also choose all red certificates constructibly by taking redness in \(L\) and using the same strategy argument there.

To use this in the diagonal argument one replaces a finite arithmetic test by a closed one. II supplies a supplementary stream of witnesses for the arithmetical evaluation of the diagram. Call this stream \(y\) and the diagram \(E\). Then the replay requirement becomes
\[
 x(m)=\chi(E)(p((E,y)\restriction m)).
\]
The diagonal response to a ranked I-strategy survives this change, with the auxiliary witnesses chosen by least number. However, for interpreting the other model the input reconstructed by this formula must be definable from \(E\) by one formula independent of the fragment index. If the witnesses compute truth of the first \(n\) induction instances, their complexity grows with \(n\). Consequently this change alone does not replace the original determinacy proof.

The bounded-complexity version does work when no unbounded induction scheme is required of the resulting two models. In that restricted case one can demand the least Skolem witnesses for a fixed arithmetical test, using a fixed finite list of truth and subtruth tables checked locally. Those witnesses are then uniformly arithmetical in \(E\). The next issue is how to preserve full Set Induction in the output.
