# Exact projection coherence does not give terminal fusion

17 October 2026. Author-complete proof, awaiting independent review.

The full terminal algebra at a countable limit does not turn an arbitrary projection-coherent sequence into a positive fusion. The example below uses the actual finite-support full-Hechler iteration. All its terms have a common empty terminal stem and exact Cohen projection one. It is contained in a single countable sweet core, so it is not a failure of Knasterness.

## Setting

Let P_omega1 be the finite-support iteration of full Hechler forcing, let d_gamma be its canonical real at coordinate gamma, and let b be the common final full-Hechler real. Put

    B=RO(P_omega1*H_b^full).

For countable eta let T_eta be the complete old-terminal algebra RO(P_eta*H_b^old) inside B, with the retained complete inclusions between these algebras. Fix countable delta and a complete single-Cohen C contained in T_delta.

Choose a strictly increasing sequence (gamma_n:n<omega), with gamma_0>=delta and countable limit lambda=sup_n gamma_n. Define

    f_n=max({0} union {d_gamma_k:k<n}),
    z_n=(1,empty,f_n).

Thus f_0=0 and z_0=1. Each z_n belongs to T_gamma_n. An empty-stem Hechler condition with bound f_n forces b>=f_n pointwise; this uses no inequalities at an existing nonempty stem.

## Exact coherence at every earlier full core

For n<m,

    z_m<=z_n,
    pi_(T_gamma_n)(z_m)=z_n.                            (1)

The first statement follows from f_n<=f_m. It gives the upper inequality in the projection equality.

For the reverse, take any normalized old test w=(a,s,h) in T_gamma_n compatible with z_n. Because both f_n and the data of w belong to the old P_gamma_n model, finite terminal compatibility supplies a positive strengthening a'<=a in P_gamma_n forcing

    f_n restricted to |s| <= s.

There is no additional finite requirement from z_n's terminal stem, which is empty. The two terminal bounds can always be replaced by their pointwise maximum after the stem test succeeds.

For each k with n<=k<m, add at the fresh coordinate gamma_k the Hechler component with stem 0^|s| and bound 0. These finitely many coordinates are outside P_gamma_n. They can be added in increasing order, and impose no change to a'. At all newly introduced coordinates the first |s| generic entries are now zero. Consequently the extended preterminal condition forces

    f_m restricted to |s| <= s.

Use terminal stem s and bound max(h,f_m). This gives a common extension of w and z_m. Every old test compatible with z_n is therefore compatible with z_m, proving (1). The argument uses arbitrary old tests, including arbitrary old bound names, rather than only zero-bound tests.

In particular, projection composition and z_0=1 give

    pi_(T_delta)(z_n)=1,
    pi_C(z_n)=1                                             (2)

for every n. All finite meets equal one of the positive z_n, and retain the same projections.

## The full countable-limit meet is zero

The forcing P_lambda forces the sequence of integers

    (d_gamma_k(0):k<omega)

to be unbounded. Given any P_lambda condition and any integer M, choose gamma_k above its finite explicit support. Add there a Hechler component with one-entry stem (M+1) and bound 0. This is a legitimate extension and forces d_gamma_k(0)>M. Hence unboundedness holds densely for each M and persists in T_lambda and B.

If a positive Boolean value lay below every z_n, it would force

    b(0)>=d_gamma_k(0) for every k<omega.

This contradicts the forced unboundedness, since b(0) is an integer. Therefore

    meet_(n<omega) z_n=0 in T_lambda and in B.           (3)

Equation (3) is computed in the full countable terminal algebra, not in the completion of a direct union. Every infinite subsequence has the same zero meet because the sequence is decreasing.

In a C-extension all terms survive by (2), but they still have no positive common lower bound in the completed quotient. One direct verification uses a quotient representative x and a Cohen condition c deciding that it is positive and below every z_n. Then c meet x is positive in B, while

    c meet x meet not z_n=0

for every n. This would give a positive B-value below all the z_n, contrary to (3). An infinite subsequence is cofinal in the decreasing sequence and gives the same contradiction.

## What the example does and does not rule out

The sequence satisfies exact coherence through all the indicated full short cores, not merely constant projection to C. Nonetheless no positive limit condition realizes all of its requirements. Replacing a nonregular direct union by the full terminal algebra does not by itself supply that realization.

This is a test for a proposed fusion argument. An argument based on short sweet topologies must establish an additional convergence or selection property that excludes this sequence. The example does not assert that the sequence converges in a sweetness topology, and it does not disprove a construction that establishes the required convergence separately.

All terms already lie in the single countable algebra T_lambda, whose Cohen quotient is covered by the retained positive sweetness theorem. Thus the example is fully compatible with sigma-linkedness of that quotient. It supplies no uncountable antichain or failure of Knasterness, and it does not settle the unrestricted mixed-Cohen quotient problem.

