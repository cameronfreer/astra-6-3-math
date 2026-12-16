# Prime gaps of at most 158

**Cumulative research record · edited working extracts and a source-based reconstruction of both public editions**

[Conditional edition](https://github.com/elliotglazer/astra-6-3-math/tree/prime-gaps-v1.0.0/prime-gaps) · [Second edition](https://github.com/elliotglazer/astra-6-3-math/tree/prime-gaps-v2.0.0/prime-gaps) · [Paper](../../prime-gaps/manuscript/prime-gaps.pdf) · [Proof dependencies](../../prime-gaps/verification/CLAIMS.md) · [Release and review scope](../../prime-gaps/verification/RELEASE.md)

The proposal concerns the increasing sequence of primes $p_m$. For every real $B$ it seeks a pair with $p_m>B$ and $p_{m+1}-p_m\le158$. The size of the gap may vary. The first edition assumes the hybrid large-sieve estimate (7.5). The second proposes to prove it in Appendix D. Its recorded status is **Argued**, with internal model review. Human expert assessment and formal verification remain open.

This page is a reconstruction based on the two tagged packages and the working extracts linked below. The [first-edition findings](../../prime-gaps/verification/HISTORY.md), [later findings](../../prime-gaps/verification/FINDINGS.md), [eight source questions](../../prime-gaps/verification/YOUNG.md) and [calculation record](../../prime-gaps/verification/COMPUTATIONS.md) supply the review history. D01–D10 in the first ledger identify earlier examinations by PDF digest. Several refer to the same paper. Those identifiers are distinct from the nine parts of Appendix D. The narrative follows dependencies where the order of discovery is undocumented.

## Surviving working material

[Supplement 1.0.0](notes/README.md) preserves 22 passages from the project’s mathematical working files in five edited extracts. The passages retain their original wording, objections and historical line numbers. Selection, headings, links and the supplement guide are editorial. The [extract register](notes/EXTRACTS.tsv) gives descriptive source names, one-based line ranges and SHA-256 digests of the selected text in UTF-8 with LF endings, before the headings were added. The supplied files are reproduced unchanged.

| Extract | Coverage and reading cautions |
| --- | --- |
| [1. Signed score](notes/01-signed-score.txt) | Both editions. The arithmetic audit records a tighter internal margin of about 256.18 millionths. The proof spends only 245.614 before approximation. The signed replacement is for a mixed sum after a nullity argument. Applying it to the diagonal changes the calculation. |
| [2. Fourth moment](notes/02-fourth-moment.txt) | Both editions, with the change of input marked at the end. The earlier translation to a time interval using $4T$ compares the application to the published theorem. The final passage uses the second edition’s Appendix D directly at $T$. |
| [3. Determinant switch](notes/03-determinant.txt) | Both editions. It tracks shared prime factors through the switch, the dependence of the weights and the return of the diagonal. Its S74–S81 margins refer to **exponents**, distinct from the final excess in the first extract. |
| [4. Weight and price](notes/04-weight-and-price.txt) | Both editions. The density bound 3300 applies after averaging on each slice. A vertex exceeds it. The ordered square and the carry into the next cell give separate checks on the marked calculation. |
| [5. Paired residues](notes/05-paired-residues.txt) | Second edition only. The four working TeX passages also appear in D.1, D.4, D.7 and D.9 of the published source. The shifted integral bounds and the case of zero determinant require separate arguments. |

All 22 selected passages match their registered hashes. The four passages in the fifth extract also match the indicated lines in the second edition. The register permits checking the selections as supplied. It does not recover the omitted context. For an integrity check run `sha256sum -c SHA256SUMS` in `research/prime-gaps/notes/`. The [supplement manifest](notes/SHA256SUMS) itself has SHA-256 `375eeed6665f7916a9110c6822771ef0316b2f5d1ffa87eb6c6b89252342caa1`.

Coverage is partial. The public tags provide the chosen trial and its replay. The complete optimization search, every intermediate binary, separate copies of superseded drafts, private exchanges and third-party source texts are outside this collection. The historical calculations supply context for a fresh audit and carry no new review verdict.

## Starting point and the change of weight

The [opening](../../prime-gaps/manuscript/opening.tex) fixes 35 shifts from 0 to 158. It exhibits an omitted residue for each prime through 31. Every larger prime has more residues than shifts. Let $r(n)$ count prime translates. If $r(n)\ge2$, the interval contains at least two primes, and therefore also a consecutive pair at distance at most 158. The arithmetic target is a positive weighted sum supported on $x<n<2x$ with a summand that is nonpositive whenever $r(n)\le1$.

A single nonnegative divisor-square weight has competing requirements. Length $x^{0.2866}$ can lead after squaring to a progression modulus as large as $x^{0.5732}$. Shortening the sum can lose the gain. The alternative is to separate the score $H$ earned for each hit from the cost $D$ paid at every integer. The only pointwise requirements are $D\ge0$ and $D-H\ge0$.

For the real-valued quantities in the trial write $R=F-U$, $G=F-B$ and $Z=U-C$. The two useful identities are

$$
\begin{aligned}
 H&=2GZ-Z^2,\\
 D&=(G-VR)^2+(VF-(C-B))^2+B^2,\\
 D-H&=(VF-(G-Z))^2+(VR+B)^2+(C-B)^2 .
\end{aligned}
$$

This permits a signed score. The inequality $H\le G^2$ suggests the simpler cost $G^2$. The extra variable $V$ instead gives room to reduce the mean cost over ordinary integers, while keeping $V$ out of the prime average. With $B=C=0$ the formal minimizer is $FR/(F^2+R^2)$ wherever the denominator is positive. Estimating that quotient would create a new problem. The trial uses a tractable combination of a constant, single-coordinate divisor sums and products on distinct coordinates. The largest extra exponent is $0.186$, leaving $2(0.2866+0.186)=0.9452<1$ for the ordinary residue calculation.

## How the same trial reaches both sides

The [specification](../../prime-gaps/manuscript/specification.tex) and [coefficient appendix](../../prime-gaps/manuscript/chapters/data.tex) fix a single choice of arrays and profiles. The fragment cap is $0.148250$, $Y=0.286600$, $h=Y/3477$ and the inner endpoint is $X'=3189h$. The final knot of $U$ is $0.262231135502821$. The looser comparison bound $0.262920$ is a different number. The final shell includes $Y$.

**Arithmetic and the prime side.** At a prime hit, the local factor of a prime divisor in that coordinate simplifies to $1/(p-1)$. One can sum out that coordinate. A key issue is that a proposed factorization can fail on the original tuple. The common failure event defines $B$ and $C$ before the coordinate is erased. Testing only the retained coordinates would change the problem and the later loss estimates. In the sampling calculation, ordering the marked fragments alone also misses their law. Successive selections are weighted by size divided by remaining mass, before imposing the cap.

The [arithmetic chapter](../../prime-gaps/manuscript/chapters/arithmetic.tex) constructs the divisor decompositions and compatible residue classes. The local trace estimates separate coincident centres from generic cancellation. Both bilinear period conditions must hold on the same fiber. The P, S and C ranges in the [scope](../../prime-gaps/SCOPE.md) reach $0.525858$, $0.532481$ and $0.541220$ on the respective specified families. The separate positive estimate O is used on $[0.573204,0.573210]$. These are restricted estimates. They give no general distribution assertion for all moduli up to those powers.

**Comparison and prices.** The signed replacement is confined to the approved disjoint shells. The [comparison](../../prime-gaps/manuscript/chapters/comparison.tex) keeps a common inner prefix and charges its terminal projection once. The exterior estimates must also handle bins of zero limiting volume. The [price recurrence](../../prime-gaps/manuscript/chapters/prices.tex) uses directed integer ceilings. Its five starting constants need the separate enumeration in C06. Replaying a recurrence with the same five inputs cannot independently justify them.

**Ordinary side.** The smooth probes must be inverted before projecting onto capped lists. Projecting early deletes a cross term. The [kernel argument](../../prime-gaps/manuscript/chapters/kernel.tex) keeps coincident lines with their multiplicities and their singular measures. The unmarked background, first-failure region, adjoint calculation and signed marked contraction have separate error allowances. The omitted coordinate still counts when bounding the loss on the common failure event. At finite $x$, the two mixed terms are bounded using the square inequality with coefficients 13 and 25. This explains the fractions $14/13$ and $26/25$ in the multiplier calculation. Separate norm bounds alone would not prove convergence of the mixed terms.

## The issue that separated the editions

The [hybrid chapter](../../prime-gaps/manuscript/chapters/hybrid.tex) and [ternary estimate](../../prime-gaps/manuscript/chapters/ternary.tex) identify the eight rows S74–S81 where the direct estimates fall short. The needed fourth moment uses the same characters and time in the relevant factors. Reducing a ratio too soon can turn a zero character value into a nonzero one. For instance a common factor divisible by a conductor prime could disappear from both arguments. The unit mask has to survive until its explicit removal. The coefficient norm is organized by product height $uv\le L$ on reduced positive ratios.

For $V/2<r\le V$, $(r,k_0)=1$, take primitive characters $\xi\bmod r$ and **all** characters $\theta\bmod k_0$. Here $V$ denotes the local modulus scale. The required estimate bounds the sum over these characters of the squared modulus of

$$
 \sum_{\substack{(u,v)=1\\uv\le L}} b_{u/v}
 (\xi\theta)(u)\overline{(\xi\theta)(v)}(u/v)^{it}
$$

integrated against $dt/T$ on $[-T,T]$, by a constant times

$$
 x^\varepsilon (k_0V^2+L/T)\sum_{u/v}|b_{u/v}|^2 .
$$

The [parameter ranges](../../prime-gaps/SCOPE.md) matter. For fixed $A\ge1$ and $\varepsilon>0$, the constant must work simultaneously for $x\ge2$, integer $1\le k_0\le x^A$ and real $1\le V,T,L\le x^A$, for all complex coefficient arrays. The denominator character is conjugated, and induced characters retain all nonunit zeros.

A comparison with [Young's published theorem](https://doi.org/10.4064/aa230213-1-1) identified the intended statement. The first edition left the inequality explicit as a premise. Simply removing that condition by citation did not resolve the earlier questions about the proof. For example, forcing an enlargement by a prescribed prime can annihilate an entire character family if the fixed modulus contains the available primes. A size condition at $Q^2kT$ can fail after replacing $k$ by a proper conductor. The [source notes Y1–Y8](../../prime-gaps/verification/YOUNG.md) distinguish these issues from a counterexample to the theorem.

The second edition follows Young's method and supplies its own derivation. Its [norm](../../prime-gaps/manuscript/chapters/rational-1.tex) uses unnormalized time and aims at $Q^2kT+N$ up to arbitrarily small powers. The two recursions attack different terms in that bound.

* D2–D5 handle enlargement, the character pair, the functional equation, Mellin residues and the shifted integrals. Keeping the local omissions together and imposing the same cutoff permits comparison of the residues for each pair before bounding errors.
* D6–D8 treat low conductors and the divisor switch. The cutoff includes the Möbius divisor. [C13](../../prime-gaps/audit/check_rational.py) includes a small negative test for dropping it.
* [D9](../../prime-gaps/manuscript/chapters/rational-9.tex) alternates $\mathcal B(2)\Rightarrow\mathcal A(3/2)\Rightarrow\mathcal B(4/3)\Rightarrow\mathcal A(5/4)$ and continues by $2-1/(1+1/j)=1+1/(j+1)$. For a prescribed power loss, one sufficiently large finite even $j$ suffices. No bound uniform in the iteration count is needed. Set $(Q,k,T,N)=(V,k_0,T,L)$ and divide by $T$ only at this point.

**A hand check of C13.** Use the script’s residue comparison with $k=j=x=z=1$ and $g=2$. Here $x,z$ are the two local arguments. The only indices are $r=s=a=1$. The retained local factor is $(2-1)^2/(2(2-1)+1)=1/3$ and the low-conductor side is $1/3$. Both $d=1$ and $d=2$ pass the divisibility and coprimality tests. The actual cutoff $rsda\le j$ keeps only $d=1$, so the switched side is $1/3$. Dropping $d$ keeps both terms with opposite Möbius signs and gives zero. This checks the sensitivity of one coefficient in the finite test. It says nothing about uniform bounds for the shifted integrals.

One notation issue survives in the released text. The [D7 reading note](../../prime-gaps/verification/FINDINGS.md) explains that $v=-z'$ when $z'$ is the Mellin variable for $w_2(x)=x^2w(x)$. The substitution $v=2-z'$ uses the variable for $w$. An audit should check the common residue using one convention throughout.

## Where the sign comes from

The [closing computation](../../prime-gaps/manuscript/conclusion.tex) uses one common approximation for all profiles. In millionths the prime contribution after the base cost is greater than $-8867$ and the multiplier contributes more than $9600$. The remaining loss is bounded above by

$$
 96.390+13.159+14.216(10.77)+1.50(10.891)+27.05(7.704)
 =487.38502<487.386 .
$$

The lower bound before approximation is therefore $245.614$ millionths. Taking an approximation loss below $100$ millionths while preserving all strict support margins still leaves a positive lower limit for the normalized sum of $rH-D$. This is what would force the two prime hits arbitrarily far out. The arithmetic on this last line is conditional on all the preceding estimates being valid together.

## Reproduction and checks still worth doing

| Edition | Claim to check | SHA-256 of the released PDF |
| --- | --- | --- |
| [v1.0.0](https://github.com/elliotglazer/astra-6-3-math/blob/prime-gaps-v1.0.0/prime-gaps/SHA256SUMS) | PG158 assuming (7.5) | `65579ced79583207705c195a6a4a01bab2f21c3385b989cc33ab1b9dff0dcfee` |
| [v2.0.0](https://github.com/elliotglazer/astra-6-3-math/blob/prime-gaps-v2.0.0/prime-gaps/SHA256SUMS) | PG158 with the proposed proof of (7.5) | `3bab6257e5770a7263170ec5f84d1931275147f61c37a8f4ad4fba0a3f881a26` |

The [published inputs](../../prime-gaps/verification/SOURCES.md), [ten calculation inputs](../../prime-gaps/verification/INPUTS.sha256), [program and platform requirements](../../prime-gaps/verification/COMPUTATIONS.md) and [recorded transcript](../../prime-gaps/verification/REPLAY.txt) are distinct parts of the evidence. The following commands reproduce the second edition's checks from `prime-gaps/` on Linux x86-64 with its listed toolchain, at least 2 GiB of scratch space and a populated Tectonic cache. The [scope file](../../prime-gaps/SCOPE.md) gives the first-time cache setup.

```bash
export TMPDIR="$(mktemp -d)"
export OMP_NUM_THREADS=2 PYTHONOPTIMIZE=0 PYTHONDONTWRITEBYTECODE=1
sha256sum -c --quiet SHA256SUMS
bash scripts/paper.sh
bash scripts/replay.sh
sha256sum -c --quiet SHA256SUMS
```

For a fresh verification, the most informative checks are these.

1. **Analytic proof.** Independently derive D4–D5 and D7–D8, including both residue comparisons, uniform conductor changes and the divisor cutoff. Trace the exact normalization back through §7 to S74–S81. The finite tests cannot establish the large-sieve inequality.
2. **Trial identity.** Compare the decoded data, C06's ceilings and the terminal price against the precise trial actually used. The active price schedule uses the J3 file with its replacement terminal rule. The older H32 table is different. The historical H42 diagnostic omitted the annular density factor 3300. The [corrected envelope test](../../prime-gaps/audit/check_envelopes.py) is needed.
3. **Numerical assumptions.** Check that the native guards detect deliberately wrong rounding and an insufficient norm. The two expected aborts are documented. Recheck the enclosures under the stated binary64 and extended-precision assumptions, compiler flags, library calls and analytic tail estimates. An exact input digest cannot validate floating-point semantics.

The tagged [AI usage and license statement](../../prime-gaps/README.md) gives attribution and separates documentation from code and data. This historical guide adds no review verdict, priority claim or independent rerun of the numerical proof.
