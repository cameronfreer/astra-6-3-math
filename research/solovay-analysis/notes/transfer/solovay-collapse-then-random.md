# Random reals after the collapse of an inaccessible

Let K = L[b] satisfy ZFC with inaccessible κ. Collapse all ordinals below κ to be countable with Coll(ω,<κ), writing C for the extension. In C force with the product measure algebra on κ many random reals. Write W for the result. Then:

1. Every real x of W satisfies ω₁ of L[x] < κ = ω₁ of W.
2. For every real x of W there are an ordinal μ < κ and an actual K-generic h for Coll(ω,μ) *inside W* such that x belongs to K[h].

Thus inserting random forcing after the collapse removes the correct-ω₁ witnesses of the ccc-only construction but leaves b as a root for the bounded-collapse test.

**Small forcing for an individual real.** Take in C a nice name for x. The measure algebra is ccc, and each Boolean value has a representative on countably many coordinates. The countably many Boolean values needed for the bits of x give a ground-countable support I in C. Enumerating I there, we can write x as a Borel function of an ordinary random real r (interleave the selected random coordinates), with a Borel code s in C. Enlarge I to be countably infinite if needed. The marginal r is random over C. Its construction may use the enumeration of I; after it has been selected, only s and r are needed to evaluate the function.

Some bounded stage K[g] of the collapse contains s. Indeed the full collapse is κ-cc, so a nice name for a real uses fewer than κ coordinates, bounded by regularity. The real r is random over K[g], since avoidance of all C-coded null Borel sets entails avoidance of the null sets coded there. Hence x belongs to M = K[g][r] inside W. This is an extension of K by a forcing P of size <κ up to dense equivalence. The initial collapse is small and the random algebra at this bounded stage has a dense presentation by Borel codes of size at most its continuum. Inaccessibility in K bounds below κ the number of nice names for these codes, giving the claimed bound also for the two-step forcing in K.

Small forcing preserves the inaccessibility of κ, so M thinks its own ω₁ is below κ. Since L[x] is inside M with the same ordinals, its ω₁ is at most that of M. The full collapse makes κ the first uncountable ordinal, and the final ccc forcing preserves it. This proves (1).

**Internal collapse witness.** In K choose an uncountable cardinal μ < κ at least as large as a dense presentation of P. The forcing Coll(ω,μ) of finite sequences from μ is absolute between K and M. The family of its dense sets in M has size <κ there by inaccessibility. W makes this family countable. In W construct a filter h' meeting that enumeration. Then the original P-generic producing M followed by h' is generic for P × Coll(ω,μ) over K. The collapse absorption lemma identifies this product up to dense equivalence with Coll(ω,μ) in K. Transport the product generic to h in W. Then x ∈ M ⊆ K[h], as required. In particular the argument constructs the witness in the stated universe, which matters for the projective formulation.

This is a conditional analysis of a set-forcing row over a ground with a genuine inaccessible. It gives neither such a ground from an arbitrary Solovay-analysis model nor witnesses for arbitrary Π¹₂ sections.
