# When can a directed limit acquire its set of reals?

Work externally with a directed system of membership models M_i and embeddings elementary for bounded formulas. Assume each stage has a designated ω_i carried to ω_j by the embeddings, and an internal power set R_i of ω_i. The integers may be nonstandard. Let D be the ordinary direct limit with the induced membership relation, ω its designated integer set, and h_i the limit embeddings.

**Stabilization.** D has an internal power set of ω if and only if there is an i such that for all j ≥ i the transition map takes R_i to R_j. In that case the limit power set is h_i(R_i).

Each h_i is bounded-elementary. For the induction step on a bounded existential formula, put its parameters and a proposed limit witness in a common later stage, apply induction there, and reflect the resulting bounded existential to the original stage. Atomic formulas hold by the construction of the limit.

If R exists in D, write it as h_i(a). The bounded assertion that every element of a is a subset of ω holds in M_i. Consequently a ⊆ R_i there, and R ⊆ h_i(R_i) in D. The reverse inclusion holds because every element of h_i(R_i) is a subset of ω, again by bounded elementarity. Thus h_i(R_i) = R. For each j ≥ i we also have h_j(R_j) ⊆ R. In M_j the image of R_i consists of subsets of ω_j and is therefore included in R_j. Hence both limit images equal R, and injectivity gives the required equality at stage j.

Conversely suppose the images of R_i stabilize as stated. Any limit object x satisfying x ⊆ ω is represented in a stage j ≥ i, where its representative satisfies the same bounded test and belongs to R_j. Thus x belongs to h_i(R_i), and every member of h_i(R_i) satisfies the subset test.

**Application to Solovay transfer.** Assume the stages also carry the intended arithmetic operations, as in models of a sufficient finite fragment of ZF. The graphs of the operations can be included among the designated parameters and preserved by the maps. Alternatively their bounded recursion and totality clauses on ω ensure agreement at later stages with ordinary arithmetic induction. Once R stabilizes, each projective formula translates into a bounded set-theoretic formula with the real and number sorts and the arithmetic graphs as parameters. Its truth on parameters from a tail stage is the same at that stage and in D. In particular, if D satisfies a prescribed projective totality sentence and has a set of reals, some stage already satisfies that very totality sentence.

This rules out repairing totality for the first time at a directed limit of bounded-elementary extensions of finite-fragment models with their own sets of reals. The argument also covers non-end embeddings with nonstandard integers. A construction using stages without their own power sets of ω, weaker transition maps, or a further operation after taking the limit requires a different argument.
