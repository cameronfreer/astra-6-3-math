# Independent audit: preservation of the old terminal gap

17 October 2026. Internal mathematical review.

Source: `nondominating_preextensions_preserve_terminal_gap.md`.

Source SHA-256: `3C0FA919265CB896D12EDD3EA96B7F315BF272FB22F0FEB9CDB772982ABF5CF3`.

Verdict: positive. The monotone lemma, preservation theorem, and actual nowhere-Knaster conclusion follow with the stated hypotheses. No correction is required. This is an independent mathematical review within the session, not formal verification or external peer review.

## Primary input and the new monotone argument

I checked [Palumbo's primary paper](https://arxiv.org/pdf/1201.2932), especially Definition 9, Lemma 10, its proof of (1) implies (2), and the localization used in Corollary 15. The source uses the correct nondecreasing forcing. Failure of domination on a cone gives a smaller cone with bad stems dense. Each bad stem has fixed-length witness extensions whose first entries tend to infinity and whose phi-values tend to infinity. Theorems 3 and 4 supply the representation and the specified tail-minimum factorization; neither is applied directly to an arbitrary ordinary Hechler real in place of the nondecreasing generic.

The additional monotonicity argument is valid. For each k, phi greater than k supplies an n at least k and a favored upper bound for y(n). Global monotonicity transfers that favored bound to y(k). Choosing witness indices l_k at least k makes their first entries tend to infinity. Hence, for a fixed condition r and a fixed bad stem above it, all sufficiently late chosen concatenations obey r's finitely many new-entry bounds. A diagonal function g bounds the countably many resulting functions z_s eventually.

For any f not eventually below g, arbitrarily late k simultaneously satisfy legality and f(k)>g(k)>=z_s(k). The favored inequality then has a deciding extension below the concatenated stem equipped with r's bound. That extension may lengthen the stem; the source correctly does not identify favoring with a same-stem decision. This proves the dense violations asserted in (1). Consequently a nondecreasing name bounding an unbounded family from N must dominate N. The old scale itself is an N-set witnessing the unbounded family needed in the application.

## The second contradiction

An alleged interpolator can be replaced by its running maximum. The old upper functions are nondecreasing and unbounded, so the finitely many earlier exceptional values are eventually absorbed. Totalizing the name and taking its running maximum makes monotonicity global, as needed for the preceding argument.

The hypothesis that N has no M-dominator keeps the old cofinal scale unbounded in N. Its interpolator therefore dominates N and has the stated Palumbo lower representation with z0,z1 in N. For the N-function a(n)=min{k:z1(k)>n}, choose a strictly increasing old f not eventually below a. Thus X={n:z1(f(n))>n} is infinite.

The strict inequality in the definition of X is decisive. It leaves a terminal coordinate strictly after n at which the generic can be raised after its value at n has been fixed. The two successive stem extensions in the source are legal for the arbitrary full nondecreasing-Hechler bound. Unboundedness of z0 allows the later value to make z0(d(z1(f(n)))) exceed d(n). These violations are dense after every cutoff. They contradict the eventual representation and gap upper inequality, exactly as displayed.

Equivalently, one can choose f directly from the old scale since that scale remains unbounded in N; this avoids any additional hypothesis. The source's formulation through a cofinal old scale and no M-dominator is sufficient as written.

## Ordinary forcing and the actual quotient

The passage to ordinary b uses the specified d(n)=min_{k>=n}b(k), followed by its Cohen remainder over N[d]. The gap is already present in N[d], has the same omega1 index set, and is preserved by this Knaster remainder. This validates preservation in N[b] without assuming a new ordinary-Hechler representation theorem.

For N=M[c_Gamma], countable support of real names in the Cohen product gives the no-M-dominator hypothesis. The reviewed full-factor theorem supplies exactly the required full Hechler genericity of the actual b over N. Thus the old M-scale gap really lies in the specified J-extension.

In the full B-extension, the stated increasing majorant a of d_delta dominates every old lower function strictly. The preterminal function f composed with (a+1) composed with f is nondecreasing. Terminal domination therefore also holds with the tail minimum d on the right. The retained inverse calculation gives a+1 eventually below the corresponding upper function, establishing the required strict upper margin. This uses the actual terminal real and holds on every B-cone.

Accordingly J forces that every positive cone of B/J fills an omega1-gap from its ground model and is non-Knaster, under d^M=omega1. The distinction from the separately preserved full M[c_Gamma]-scale gap is correct. A non-Knaster further quotient does not imply that B/C0 is non-Knaster, so the source correctly leaves the unrestricted single-Cohen theorem and the full consistency repair open.

The retained dependency hashes in the source were checked against the stated gap construction, full-parity product theorem, and terminal-genericity theorem. This audit approves the exact pinned source, including its narrower hypothesis and scope; it does not assert any general quotient closure principle.
