# A sparse exceptional set for the floors of rational tetration

Let $a=3/2$, $L=\log a$, $f(x)=a^x$, $t_0=1$ and $t_n=f^n(1)$. Distances below are ordinary real distances. A primitive recursive function will be called PR.

**Result.** There is a single explicit PR procedure returning either the correct full floor of $t_n$ or “undetermined”. For every fixed positive integer $r$, all sufficiently late intervals of $r+1$ consecutive heights contain at most one undetermined height. In particular the exceptional set has upper Banach density zero. The proof uses the finite-precision comparison theorem in the December 11 manuscript on effective Zilber–Pink, together with complex Schanuel. The procedure itself uses only integers. The result permits infinitely many exceptions.

This advances the three-successor estimate in the earlier problem statement. That estimate has the advantage of being independent of the new comparison theorem. The two tests can be run together.

## 1. A consequence of lifting on the logarithm graph

Write $\theta=2\pi i$. Use absolute logarithmic Weil heights, with affine coefficient height computed after adjoining a leading $1$ to the coefficient list. Integer polynomials of coefficient modulus at most $e^H$ have affine height at most $H$.

**Lemma 1.** Fix $r\ge 1$. For any real algebraic $b\ge1$ put $y_j=f^j(b)$ for $1\le j\le r$. Let $P$ be an algebraic-coefficient polynomial in the coordinates
$$
  b,\quad L,\quad\theta,\quad y_1,\ldots,y_r,\quad
  \log y_1,\ldots,\log y_r .
$$
Suppose $H\ge 2$ bounds the following quantities.

* The degree of a common number field for $b$ and the coefficients of $P$.
* The height of $b$, the affine coefficient height of $P$ and its total degree.
* $\log^+ b$ and all $\log^+ y_j$.

There is an integer $C_r\ge 1$, independent of $b,P,H$, such that every nonzero evaluation $v$ satisfies
$$
                   |v|\ge \exp(-H^{C_r}). \tag{1}
$$

**Proof.** Here are the precise inputs from [OpenAI, *Effective Zilber–Pink for mixed Shimura varieties*, §7](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L2224-L2300), abbreviated Z. Use its ultrapower setting, $g=0$, with infinite scale $u$.

1. In [§§7.5–7.6](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L2490-L2507) low polynomials can have degree, number-field degree and logarithmic height $u^{o(1)}$. A number is moderate when $\log^+$ of its modulus is at most $u^{o(1)}$. It is negligible when it vanishes or its reciprocal fails to be moderate. Evaluation of low polynomials on moderate tuples respects equality modulo negligible quantities. [A tuple has gap](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L2695-L2718) when each negligible low polynomial value there is zero.
2. [Finite-precision comparison, part (ii)](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L2792-L2862), gives a point with gap on the comparison graph in the same residue class as any moderate point of that graph. We need only the last sentence. In particular we do not have to compute the Mumford–Tate group.
3. Use the product of $r+1$ copies of the open line with $0,1$ removed. Each factor has a [Kummer path system](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L3970-L4028) with comparison matrix
$$
            \begin{pmatrix}1&0\\ \log z&\theta\end{pmatrix}.
$$
The affine realization in Z is $xy=(w-1)(w-z)$ with $w\ne0$, using its second cohomology and a Tate twist. These are path-geometric systems. Take their [direct sum on the product](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L1731-L1755) and include a separate Tate summand. Use fourth-root coordinates and the positive real lifts. This takes care of [level four](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L12428-L12434). The product of projective lines in root coordinates gives a normal crossings compactification. Take sectors containing the positive rays and the real-log marking there. On each of the finitely many charts needed on these rays the displayed entries are available in algebraic frames, allowing fixed integral changes of path by a loop. Such a change adds a fixed multiple of $\theta$ and can be undone in the tests. Equivalently one may use the displayed logarithmic frame on the rays, whose residues at zero and infinity are nilpotent.

If (1) fails, choose a counterexample for each exponent $k=1,2,\ldots$ and take their ultrapower with $u=H^k$. Then $H=u^{o(1)}$ and $0<|v|<e^{-u}$. Work at the graph point with endpoints $z_0=a$ and $z_j=y_j$ for $j\ge1$. All are at least $3/2$. The positive fourth roots, local boundary inverses, comparison entries and inverse matrices are moderate. Indeed the only approach to a puncture on these rays is towards infinity, where even the logarithm of the inverse local parameter is at most $H$. A finite choice of charts gives a fixed one in the ultrapower.

Write $\ell_j$ for the marked logarithm entry at $z_j$. The following low polynomial equations hold exactly, using $b$ as a low algebraic coefficient.
$$
  z_0=a,\qquad \ell_1=b\ell_0,\qquad
  \ell_j=z_{j-1}\ell_0\quad(2\le j\le r). \tag{2}
$$
Here the $z_j$ are fourth powers of the cover coordinates. On charts at infinity one can use the included inverses or clear unit denominators. The evaluation defining $v$ is a low polynomial test in the same coordinates.

Lift to the point with gap on the graph. Equations (2) still hold exactly there by residue compatibility and gap. The test for $v$ now vanishes for the same reason. But $z_0=a$ fixes its nearby fourth root and hence $\ell_0=L$. Equation (2) fixes $\ell_1$ and exponentiation fixes $z_1$. Induction fixes every remaining logarithm and endpoint. The Tate entry is constant throughout. Thus the test must retain the original nonzero value $v$, a contradiction. $\square$

**What is uniform here.** The number of endpoints is fixed before taking the ultrapower. The integer or algebraic seed, the polynomial, its degree and its field of coefficients can all vary. In particular this gives an all-scale polynomial measure for nonzero values in any fixed tower, including the pair $(t_3,t_4)$. The earlier block argument only located arbitrarily late good blocks. No bound on the growth of $C_r$ in $r$ follows from this diagonal argument.

## 2. Integer restarts

**Lemma 2.** For $m\in\mathbb Z_{\ge1}$ and $j\ge1$, $f^j(m)$ is nonintegral. Moreover $L,f^3(m),\ldots,f^j(m)$ are algebraically independent for $j\ge3$.

**Proof.** Write $y_j=f^j(m)$. Then $y_1=3^m/2^m$ in lowest terms. The positive algebraic number $y_2$ is irrational, since
$$
                y_2^{\,2^m}=(3/2)^{3^m}
$$
and a rational $y_2$ would have nonintegral $2$-adic valuation. Apply [complex Schanuel](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Schanuels-conjecture-December-11-2026/build/main.tex) to $L,y_2L,\ldots,y_{j-1}L$. For $j=3$ the inputs are rationally independent by irrationality of $y_2$. At each subsequent step independence follows from the preceding algebraic independence and $1,y_2$ being rationally independent. The field generated by the inputs and their exponentials lies in $\overline{\mathbb Q}(L,y_3,\ldots,y_j)$. The required transcendence degree is at least $j-1$, the number of displayed generators. This proves the induction. $\square$

For clarity, the use of Schanuel is for exact nonvanishing. The size estimate for nonzero values is a separate input.

Set $B_0=2$, $B_{n+1}=2^{B_n+1}$. For $1\le m\le B_n$ we have $1\le f^j(m)\le B_{n+j}$. Apply Lemma 1 to $P=Y_j-h$, where $h$ is a nearest integer, with $H=2B_{n+j}$. By Lemma 2 there is no zero case. We obtain
$$
 \min_{1\le m\le B_n}\operatorname{dist}(f^j(m),\mathbb Z)
              \ \ge\ \exp\big(-(2B_{n+j})^{C_j}\big). \tag{3}
$$
The same estimate holds for $|\log h-L f^{j-1}(m)|$ for positive integers $h\le B_{n+j}$ after increasing $C_j$. To see this, adjoin a Kummer endpoint $z=h$ fixed by the equation $z-h=0$ for $h\ge2$ in the proof of Lemma 1. Use zero for $\log 1$.

## 3. A single algorithm for every fixed separation length

For $n=0$ return $1$. For $n\ge1$ choose
$$
    p(n)=B_{2n},\qquad C'_0=0,\qquad C'_{k+1}=B_{k+1}C'_k+2,\qquad
    Q=2^{p(n)+1}(C'_n+1).
$$
Start with $[1,1]$. At each of $n$ steps apply $f$ to the lower and upper endpoints and round the results outwards on the $1/Q$ grid. The comparison of $f(P/Q)$ against $R/Q$ reduces to comparing $3^P Q^Q$ and $2^P R^Q$. During step $k+1$ it is enough to try $0\le R\le QB_{k+1}$. Indeed the image of $[1,B_k]$ lies in $[1,2^{B_k}]$ and rounding adds at most one. Its derivative is bounded by $B_{k+1}$ there. Thus the bracket at the end has width at most $C'_n/Q<2^{-p(n)}$ and contains $t_n$. This is the earlier bounded grid routine.

Return $h$ if the whole closed bracket lies in an open interval $(h,h+1)$, otherwise return “undetermined”. Every loop and number used has a PR bound in $n$. The parity version reduces a returned integer modulo two.

**Theorem 3.** If $E$ is the set of undetermined heights, then for each $j\ge1$ the set $\{n:n,n+j\in E\}$ is finite.

**Proof.** If $n\in E$, the bracket contains an integer $m\in[1,B_n]$ with $|t_n-m|<2^{-B_{2n}}$. Iterating the derivative estimate $j$ steps gives
$$
       |t_{n+j}-f^j(m)|\le (B_{n+j})^j 2^{-B_{2n}}.
$$
If $n+j\in E$ too, the triangle inequality and (3) give
$$
   \exp\big(-(2B_{n+j})^{C_j}\big)
             \le (1+B_{n+j}^j)2^{-B_{2n}}. \tag{4}
$$
For $n>j$ one has $B_{2n}\ge 2^{B_{n+j}+1}$. Taking logarithms in (4) now gives a contradiction for all sufficiently large $n$, since an exponential dominates the fixed polynomial in $B_{n+j}$. $\square$

Taking the union of these finite sets for $j=1,\ldots,r$ proves the promised interval assertion. Beyond a finite initial segment there are at most $1+N/(r+1)$ exceptions in any interval of length $N$. The finite initial segment contributes $O_r(1)$ uniformly in the starting position. Letting $N$ tend to infinity and then $r$ to infinity proves
$$
      \lim_{N\to\infty}\sup_{k\ge0}
      \frac{|E\cap[k,k+N)|}{N}=0 .
$$

The procedure does not use the constants $C_j$. The same proof works for the smaller precision $p(n)=B_{n+d(n)}$ whenever $d$ is nondecreasing, PR and tends to infinity.

## 4. Stronger simultaneous separation at most heights

The proof permits much larger sets of targets. Let $D(n)\ge2$ be any nondecreasing PR function. Call a height bad if some nonzero integer polynomial $P$ of degree at most $D(n)$ and logarithmic coefficient height at most $D(n)$ satisfies
$$
              |P(t_n)|<2^{-p_D(n)},\qquad
  p_D(n)=\left(2+B_{2n}+D(2n)\right)^{n+1}. \tag{5}
$$
For each fixed $j\ge3$ only finitely many pairs $n,n+j$ are both bad. Consequently bad heights have upper Banach density zero. At all other heights every one of the indicated tests has a PR sign determination by sufficiently accurate grid evaluation.

To prove this, factor the offending nonconstant $P$ over $\mathbb C$. The modulus of its leading coefficient is at least one. Some root $\alpha$ therefore satisfies $|t_n-\alpha|<2^{-p_D(n)/D(n)}$. It is real for all sufficiently large $n$. Indeed its primitive irreducible factor has degree at most $D(n)$ and its absolute logarithmic height as an algebraic number is at most $D(n)+\tfrac12\log(D(n)+1)$ by the Mahler measure bound from the coefficient norm. For a nonreal root the difference $\alpha-\overline\alpha$ would be nonzero of degree at most $D(n)^2$ and height at most twice that bound plus $\log 2$. The product formula would contradict $|\alpha-\overline\alpha|\le 2|t_n-\alpha|$. Thus $1\le\alpha\le B_n$ eventually, using $t_n\ge3/2$ and $t_n\le B_n/2$.

For every real algebraic $\alpha\ge1$, $f^j(\alpha)$ is transcendental for $j\ge3$. Integer $\alpha$ is Lemma 2. For rational noninteger $\alpha=p/q$ in lowest terms, $f(\alpha)$ is algebraic irrational by the same valuation argument. For algebraic irrational $\alpha$ the induction of Lemma 2 starts with $L,\alpha L$ and yields transcendence already at step one. Applying this to $f(\alpha)$ covers the rational noninteger case.

Fix $j\ge3$ and write $S=2+B_{2n}+D(2n)$. For $n\ge j$ the data for a second offending polynomial $R$ at height $n+j$ and the seed $\alpha$ satisfy Lemma 1 with $H=2S$. Hence $|R(f^j(\alpha))|\ge e^{-(2S)^{C_j}}$. On $[1,B_{n+j}]$ one has
$$
        |R'|\le (S+1)^2 e^S S^S .
$$
The error from replacing $t_n$ by $\alpha$ at its input is therefore at most
$$
          (S+1)^2 e^S S^{S+j} 2^{-S^n}.
$$
Adding $2^{-p_D(n+j)}$ gives a quantity strictly less than $e^{-(2S)^{C_j}}$ eventually. This proves the assertion about pairs. For fixed $r\ge3$, every sufficiently late interval of length $r+1$ has its bad heights within a run of three consecutive positions. The density argument of Theorem 3 applies. For the sign test, increase the precision in (5) by a PR upper bound for $\log_2(2+2\sup|P'|)$ on $[1,B_n]$ and use the mean value bound.

## 5. The remaining quantifier

The comparison theorem fixes the ambient dimension. A PR majorant for the particular constants $C_r$ of Lemma 1 would suffice for the original problem, by taking $b=1$, $r=n$, $H=2B_n$ and $P=Y_n-h$. Even a bound just for those terminal linear tests would do. The proof above only uses each fixed $C_j$ eventually. The [proof-search discussion in Z](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L2302-L2377) explicitly leaves the running time uncontrolled. The possibility of one isolated failure per increasingly long interval remains a genuine gap in a full algorithm.

**Source status.** The fixed-height deduction above is a paper argument using the stated finite-precision comparison theorem. [Sutherland's check of complex Schanuel](https://math.mit.edu/~drew/schanuel/) concerns the exact theorem. This note does not claim an independent formal check of the comparison theorem or of the application here.

