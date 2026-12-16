# A one-step reduction for primitive recursive precision in rational tetration

This text specifies the remaining uniform comparison input precisely. The deductions in Sections 1–6 below use it as a hypothesis. Its fixed-dimensional version follows the manuscript *Effective Zilber–Pink for mixed Shimura varieties* (hereafter [Z](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex)). The point of the hypothesis is control when dimensions and the precision exponent vary together.

## 1. Size conventions

Use the sequence of increasing primitive recursive functions
$$
 F_0(x)=2^{x+2},\qquad F_{l+1}(x)=F_l^{[x+1]}(x),
$$
where the brackets denote iteration, with **fixed standard** $l$. Take an ultrapower over $\mathbb N$ by a nonprincipal ultrafilter. If $X$ is a positive infinite hyperinteger, use the initial segment
$$
    I=I_l(X)=\bigcup_{a\in\mathbb N}[0,F_l^{[a]}(X)] .
$$
The union ranges over ordinary integers. In particular $F_{l+1}(X)$ exceeds every element of $I$. All ordinary mathematics, including theorems about finite inputs with arbitrarily large witnesses, is available internally by transfer. There is no inference from being internally finite to being in $I$.

For reals, $O_I(1)$ means bounded in absolute value by an element of $I$, and $o_I(1)$ means smaller in absolute value than the reciprocal of every positive element of $I$. Use $\asymp_I$ for two-sided positive bounds with factors in $I$ and $\simeq_I$ for additive equality modulo $o_I(1)$. A positive **margin** is a positive $I$-bounded number with $I$-bounded reciprocal. Let $k$ be a positive hyperinteger with $\log k>I$, meaning that it exceeds every element of $I$. Use $k^{o_I(1)}$ as an upper bound meaning $\le k^{1/a}$ for every $a\in I$, $a>0$. We call this a subpower bound in this text. Thus powers with $I$-bounded exponents, sums indexed by elements of $I$ and products of $I$-bounded length preserve subpower bounds. The maximum of an internal list is itself a member. The quotient of the $I$-bounded reals by $o_I(1)$ is an ordered field. No completeness assertion about this field is being made.

Call algebraic data small if the number of entries, degrees, common field degree and logarithmic heights are subpower. A polynomial in $I$-boundedly many variables of subpower degree has a subpower number of monomials. We may take derivatives through $I$-bounded order, multiply subpower many polynomials of subpower degrees and heights, or form determinants with subpower side, with a common field, and keep small data. For example in a determinant of side $b$ the degree is at most $b$ times the largest degree and the placewise triangle loss at infinity is bounded in logarithm by $\log b!+b\log M$ for at most $M$ terms in an entry. We will not assume closure of this class under exponentiating the numerical height or compositing subpower many unrelated fields.

## 2. The required uniform input

Use the [wire, flag and availability statements of Z, §11](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L6080-L6586), including the convention of measuring $N$ copies together in units of $N\log k$. The special case needed will be denoted by U.

* Use $I$-bounded parameters wherever those statements have fixed positive integer parameters, $O_I,o_I$ for normalized estimates, and margins for positive gaps between exponents. All simultaneous lists are internal. Take $I$-bounded numbers of packets, tests and operations. Each test uses $O_I(N)$ lattice dimensions at a time, and $N$ itself is unrestricted. Take equalities of sizes modulo $o_I(1)$. In particular sets of losses indexed by $I$-bounded internal lists can be summed.
* We need only the Kummer systems with a shared Tate line, their symmetric powers, sums, constant units, and the covariant jet flags in [Z, §16.5](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L12297-L12505). The bases are open tori, with fourth roots for level, and the coordinate rows will be specified below. The template parameters (numbers of variables, orders, degrees and coefficient bit lengths) are in $I$. The field required by availability may have any subpower degree. The moving polynomial cutting out a hypersurface in Section 4 is **not** part of a template.
* More precisely, take $\alpha=1-8\lambda$ for $0<\lambda<1/100$ a margin, and use an interval for $\beta$ strictly inside $(1-2\lambda,1-\lambda)$ with width and endpoint gaps margins. Each packet has mass at least $\delta$ and the distinct algebraic calls meet the height budget in Z, (callcost), with this $\alpha$. We need the transported tests to agree at one simultaneous selection of embeddings, with the size formula, map, stability, product, grading, residue and kernel rules from that section, and active length at least $\lambda$ modulo $o_I(1)$.

The assertion needed is that U is valid for some fixed $l$ for all $X$ and $k$ as above. It is enough that it hold for all sufficiently large fixed $l$. The standard-version statements do not, by themselves, imply this assertion.

## 3. Induction on the prefix

Put $a=3/2$, $L=\log a$, $\theta=2\pi i$, $\beta_0=t_2=3\sqrt6/4$, and for $j\ge2$ put
$$
 x_j=(\theta,L,t_3,\ldots,t_j),\qquad B_0=2,\quad B_{j+1}=2^{B_j+1}.
$$
Define $S(j,c)$ for positive integer $c$ by requiring, for every integer $H\ge B_j$ and every nonzero integer polynomial $P$ of total degree and log maximum coefficient at most $H$, that
$$
                  |P(x_j)|\ge \exp(-H^c).
                 \tag{S}
$$
There exists an ordinary $c_2$ satisfying $S(2,c_2)$ by the logarithm graph lemma of [the companion note](sparse-exceptions.md). Schanuel for $(\theta,L)$ removes the zero case, since their exponentials are $1,a$ and the inputs are rationally independent.

**Proposition.** Assuming U for $I_l$, there is a standard integer $x_*$ such that for all $j\ge3$, $c\ge1$, and $X\ge\max(x_*,j,c)$,
$$
             S(j-1,c)\quad\Longrightarrow\quad S(j,F_{l+1}(X)).
                 \tag{6}
$$

To prove this, suppose it fails for arbitrarily large $X$ and pass to such an ultrapower counterexample. Let $I=I_l(X)$, $C=F_{l+1}(X)$, $H,P$ be failure data for $S(j,C)$ and
$$
                    k=H^{\lfloor C/4\rfloor}.
$$
Then $\log k>I$, $H$ is subpower, and $|P(x_j)|<\exp(-k^4)$. Set $t=x_{j-1}$, of length $r=j-1\in I$. The inductive hypothesis gives the following stronger form of separation at $t$.
$$
 R\text{ a nonzero small polynomial}\quad\Longrightarrow\quad
       |\log|R(t)||\le k^{o_I(1)}.                     \tag{7}
$$
For the upper bound use $\|t\|_\infty\le B_j$. For the lower bound, take the polynomial norm down to $\mathbb Q$ and clear denominators. Its degree, log coefficient bound and the log cost of clearing denominators are subpower by the common field degree and the affine height bounds, using the product formula. Every other conjugate polynomial evaluated at $t$ has log modulus bounded above by a subpower. Apply (S) to the integer polynomial with a size bound also at least $B_{j-1}$ and use $c\in I$. No evaluation of conjugated arguments is involved.

The polynomial must depend on the last variable, say $Y$. Its leading coefficient evaluated at $t$ satisfies (7). Factoring the specialized polynomial shows there is a root $z$ within $\exp(-k^3)$ of $t_j$. Choose a normalized absolutely irreducible factor $D(T,Y)$ of $P$ vanishing at $(t,z)$, now writing $T$ for the first $r$ variables. It has small data. Indeed its conjugates, after normalizing one coefficient to one, are among the at most $H$ factors. Mahler measure bounds the logarithmic factor height by the original log coefficient bound plus $O(jH+j\log(H+1))$, by Jensen's formula in each variable. No factor independent of $Y$ vanishes at $t$. The leading coefficient and the resultant of $D,D_Y$ satisfy (7). Consequently $D_Y(t,z)$ has inverse of log modulus bounded above by a subpower, by the Sylvester identity. The same argument applies to any normalized irreducible rational factor containing this branch, which is separable over $\mathbb Q(T)$.

Write $V$ for the smooth open of $D=0$ in the torus where projection to $T$ is étale. A single integer equation $P_0=0$ cuts out the chosen germ there, with nonzero last derivative and subpower degree and bit length. Use the primitive integer factor just described and shrink the open as needed. The inverse function theorem with a frozen last derivative gives a sheet over
$$
           \mathcal D=\{T:\|T-t\|_\infty<\exp(-k\log k)\}.
$$
Indeed polynomial values and derivatives up to second order on a unit neighborhood have log upper bounds of subpower size. A radius $\exp(-k^{o_I(1)})$ suffices for contraction with derivative norm at most $1/2$, and the implicit Lipschitz constant is at most $\exp(k^{o_I(1)})$. All points of the sheet are within $\exp(-k\log k/2)$ of $x_j$. In particular no chosen coordinate vanishes. No smoothness of the entire algebraic hypersurface is needed.

## 4. A uniform supply of conjugates

Here is a quantitative version of the polynomial obstruction in [Z, §14.1](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L10719-L10862). It uses only the previous prefix estimate. Put $K=\mathbb Q(i)$, $U=2k\log k$ and
$$
       \xi=\frac{1}{10^4(c+1)32^{r+1}} .
$$
For any subtuple $t'$ of $t$, use
$$
 \mathcal L(R)=\log\frac{\max|\operatorname{coeff}(R)|}
     {\displaystyle\sup_{\|u-t'\|_\infty\le e^{-U}}|R(u)|}.
$$
At $t$ no nonzero polynomial over $K$ of total degree $\le m$, $m\ge1$ arbitrary, can have both
$$
       h_{\rm proj}(R)\le m k^\xi,\qquad
       \mathcal L(R)\ge m k^{1-\xi}.                    \tag{8}
$$

**Proof.** We track the two bounds with an exponent $v=16^b\xi$ after $b$ variable removals. In particular $v$ is a margin and $v\le1/(10^4(c+1))$. For a factorization over $K$, both projective height and $\mathcal L$ are additive up to total error $O((r+1)m)$. For the archimedean terms compare each norm on the unit polydisk with Mahler measure, also after substituting $t'+e^{-U}X$. The coefficient and sup norm losses are at most $O((r+1)\deg)$ in logarithms by iterated Jensen and the binomial coefficient bound. At nonarchimedean places use the Gauss norm. Translating the Taylor expansion back gives, for any nonconstant factor $A$,
$$
       \mathcal L(A)/\deg A\le U+O((r+1)(1+\log^+\|t\|_\infty))\le 2U.
$$
Give a factor weight $\deg A/m$, with multiplicities, using zero to fill any missing mass. The factors with $\mathcal L(A)/\deg A\ge k^{1-2v}$ have total weight at least $k^{-2v}$. Since projective heights are nonnegative, one of them has height per degree at most $k^{4v}$. Replace $R$ by that irreducible factor and $m$ by its degree, and scale a maximum-modulus coefficient to $1$. Its affine height now equals its projective height.

If $m\le k^{4v}$, the norm polynomial obtained by multiplying by its coefficient conjugate and clearing denominators has degree and log coefficient bound at most $k^{10v}$. For example take primitive Gaussian integer coefficients before forming the norm, using the class number one of $K$. The other factor and the clearing scalar have upper log bounds at most $k^{10v}$ at $t'$. Apply (S) with size $\lceil k^{10v}\rceil$ (which exceeds $B_{j-1}$), ignoring unused variables. This contradicts $\mathcal L(R)\ge m k^{1-2v}$, since $10vc<1/4$.

Otherwise choose a variable of degree $d'\ge m/r$. With derivatives in that variable let $J=\operatorname{Res}(R,R')\ne0$, of degree $\le 2m^2$. Its affine height is at most
$$
       2m h_{\rm aff}(R)+O((r+1)m\log(2m))\le m^2 k^{5v}.
$$
Thus $\log\max|\operatorname{coeff}(J)|\ge-2m^2 k^{5v}$. Fix all remaining coordinates in their small polydisk. Translate the eliminated variable to its center, preserving the resultant. Write $D_*=\mathcal L(R)$ and $q_0=\lfloor D_* /(8rU)\rfloor$. Now $D_*/U\ge m k^{-3v}>k^v$ and $q_0<d'$. By Cauchy's bound the translated coefficient of index $a$ has log modulus at most $-D_*+aU$. The first $q_0$ rows of the Sylvester matrix, with rows in increasing output degree, therefore have every entry bounded by $e^{-D_*/2}$, allowing the derivative and its factor at most $m$. The other entries have log modulus at most $m k^{o_I(1)}$ by the original normalization and the size of the center. Consequently
$$
 \log\sup |J|\le -q_0 D_*/2+O(m^2 k^{o_I(1)}+m\log(2m)).
$$
Since $q_0D_*\ge D_*^2/(16rU)\ge m^2k^{1-5v}$, this gives (8) for $J$ on the shorter tuple with $m$ replaced by $2m^2$ and $v$ by $16v$.

All comparisons just used hold uniformly for the internal list $0\le b\le r$, for all subtuples and all $m$. For example $k^v$ dominates $(r+1)^a(\log k)^a$ for every $I$-bounded positive $a$, and $\log(2m)/m$ is absolutely bounded. The descent is ordinary **internal** induction with the stated numerical inequalities. In zero variables $\mathcal L$ vanishes, a contradiction. $\square$

**Returns.** Let $E$ contain $K$ and the fields needed for the equation, the level and the templates, with $[E:\mathbb Q]$ subpower. Take any connected finite étale cover of degree $b$ of the chosen open of $V$ over $E$. For each prescribed lift of the sheet, there is a common algebraic sample on the cover for which, writing $p$ for its projection to $V$ and $\delta$ for the least absolute packet mass,
$$
              h(p)+k^{\epsilon}\le b\,k^{1-\epsilon}\delta,
             \qquad \epsilon=\xi/16.                    \tag{9}
$$
A packet consists of the embeddings taking that point to the specified lifted sheet. Mass uses all embeddings in the denominator. To see (9) apply the arithmetic intersection argument of [Z, lines 10864–11064](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L10864-L11064) with the base scale equal to $k$, $g=0$, $\kappa=1$ and $\xi'=\xi/2$. Here are the uniformity details.

* The divisor used there adds the metric function $k^{\xi'}-k^{1-\xi'}f$ to the Fubini–Study hyperplane, with $f$ supported in the two conjugate polydisks and one on the smaller pair. If pseudo-effective, after adding the hyperplane plus $[2]$ it would give a nonzero integer small section of degree at most $m=2j'$ with coefficient logs $\le m k^{\xi'}$ by Cauchy's inequality. On the smaller polydisk the log upper bound is at most $-m k^{1-\xi'}/3$ since $\log(1+\|t\|^2)$ is subpower. This contradicts (8).
* The numerical criterion, resolution in characteristic zero, projection formula and simultaneous approximation by one closed point as used there apply internally, for arbitrary finite data and tolerances. No bound for the complexity of any of these witnesses enters the subsequent argument. They give a nonnegative $M$, a mass $\rho$ with $M+k^{\xi'}<k^{1-\xi'}\rho$, and one point of projected height $h(A)\le M+1$ on the free coordinates, giving mass at least $\rho/(8e)$ to each selected sheet. Here $e=b[E:K]\deg_Y D$ is the generic degree of the composite over $K$. The same constants work for every dimension, as the normalizing intersection degree cancels in the projection formula and the approximation tolerance can be $\min(1,\rho/(12e))$.
* The last coordinate is a root of a small polynomial over the free coordinates with nonzero leading coefficient. The usual root height bound gives $h(p)\le k^{o_I(1)}(h(A)+1)$. Absorb these factors, $e/b$ and $8$ in the loss from $\xi'$ to $\epsilon$. This proves (9). Extending a number field and taking all lifts of the selected embeddings preserves their masses.

In particular choose $\lambda=\epsilon/100$. For $b\le k^\lambda$ we may use
$$
 L_p:=h(p)+k^\lambda\le\delta k^{1-20\lambda}.
                                                         \tag{10}
$$

## 5. The Kummer image at the hypersurface

The only group needed is
$$
 G=\left\{\begin{pmatrix}1_s&0\\z&u\end{pmatrix}:z\in\mathbb G_a^s,\ u\in\mathbb G_m\right\},
 \qquad s=j-1,\qquad h=\dim G=s+1=j .
$$
Use the Kummer paths from $1$ to the endpoints $w=(a,Y_3,\ldots,Y_j)$, with shared loop. Here $(U_0,U_1,Y_3,\ldots,Y_j)$ denote the $j$ ambient coordinates on the torus. On the chosen sheet, with the nearby logarithm branches, define
$$
 c(w)=\begin{pmatrix}1_s&0\\ \log w&\theta\end{pmatrix},\qquad
 \sigma=\begin{pmatrix}1_s&0\\ U_1(1,\beta_0,Y_3,\ldots,Y_{j-1})&U_0\end{pmatrix},
       \qquad \Phi=c(w)^{-1}\sigma .
$$
Truncate the list after $\beta_0$ when $j=3$. At $x_j$ the matrices agree, so $\|\Phi-1\|<\exp(-k\log k/3)$ on the sheet. This follows directly by differentiation since the endpoints stay away from zero and all log upper bounds for entries are subpower.

We give the orbit estimate separately to avoid any bound for general Mumford–Tate groups. Let $F=E(V)$, taking $E$ large enough to define the geometrically integral $V$. Its degree over $\mathbb Q$ as a constants field is subpower. Since all endpoints are units, the Kummer action of the absolute Galois group of $F$ on the compatible roots and on roots of unity factors through the arithmetic fundamental group of the open. Let $\Gamma\subset G(\mathbb Z_2)$ be this image, in the sheet marking.

**Claim.** The translations in $\Gamma$ contain $2^u\mathbb Z_2^s$ with $2^u\le k^{o_I(1)}$. The cyclotomic projection has index at most $[E:\mathbb Q]$ in $\mathbb Z_2^\times$.

The projection assertion follows because $E$ is algebraically closed in $F$. To prove the translation assertion, first use the geometric valuations on the normalization of the projective hypersurface. Each order of a coordinate has absolute value at most $\deg D$, by intersecting a hyperplane pulled back to the normalization with the appropriate power of the hyperplane bundle. A nonzero prime divisor contributes at least one to this intersection. The divisor matrix of $Y_3,\ldots,Y_j$ has rank at least $s-2$, since $Y_3,\ldots,Y_{j-1}$ are algebraically independent and only constants have zero divisor on a normal projective variety. The constants here can be checked after extending the field algebraically. Besides the column for $a$, there is at most one independent constant monomial. If present its primitive exponent vector $b_*$ has subpower entries by minors. Write $a_*=Y^{b_*}\in E^\times$. Its logarithmic height is subpower. For example specialize the free coordinates to nonzero integers bounded by $O(1+\deg D)$ avoiding the leading and constant coefficients of $D$ in $Y_j$. Apply the height bound for a nonzero root and then the monomial height inequality. The relation holds throughout the torus part of $D=0$.

When present, $a_*$ is multiplicatively independent of $a$ modulo torsion. Indeed if $a_*^q=\zeta a^p$ with $q>0$, $\gcd(p,q)=1$ and $\zeta$ torsion, the valuation above $2$ gives $q\le[E:\mathbb Q]$. Taking real log moduli at the sheet gives
$$
          q\sum_{i=3}^j b_{*,i} t_{i-1}-p
                       =O(\exp(-k^2))
$$
by evaluation at $(t,z)$ and division by $L$, so $|p|$ is subpower. The left side is the evaluation of a nonzero small polynomial at $t$. If only its constant term occurs, irrationality of $\beta_0$ suffices. This contradicts (7).

Here are details controlling the possible divisibility over a cyclotomic extension. Suppose a character given by a primitive vector of exponents $v\bmod 2^a$ kills the translation image. In this paragraph use $a'$ for the base $3/2$ and $a$ for the integer exponent of $2$. Then $w^v$ has a $2^a$-th root in $F_\infty=F(\mu_{2^\infty})$. The Galois group of this extension is abelian, and contains $\gamma$ with $e=v_2(\chi(\gamma)-1)$ satisfying $2^e\le4[E:\mathbb Q]$. For the cocycle $b(\sigma)$ of the chosen root, written additively in $\mu_{2^a}$,
$$
    (\chi(\gamma)-1)b(\sigma)=(\chi(\sigma)-1)b(\gamma).
$$
Thus multiplication by $2^e$ makes it a coboundary. Adjusting by a root of unity gives a $2^a$-th root of $(w^v)^{2^e}$ in $F$. It follows that $w^v$ is a $2^{a-e}$-th power up to torsion in $F$ if $a>e$.

The divisor matrix now kills $v$ modulo $2^{a-e}$. By Smith form the product of its nonzero invariant factors divides a nonzero maximal minor, of subpower magnitude. Thus modulo $2^m$, where $m=\max(0,a-e-e')$ and $2^{e'}$ is subpower, $v$ lies in the reduction of its integer kernel. This kernel is generated by the column direction of $a'$ and, when present, the primitive $b_*$. For $m>0$ at least one coefficient $p,q$ in these directions is odd. Consequently $(a')^p a_*^q$ is a $2^m$-th power up to torsion in $E$: a root in $F$ of a constant is constant. Omit $a_*^q$ when absent.

Among the $2^m$ distinct multiples of $(p,q)$ modulo $2^m$, two are in the same box of a partition into fewer than $2^m$ squares of side at most $4\cdot 2^{m/2}$. Taking their difference and removing multiples of $2^m$ gives exponents $p',q'$ of that size, not both zero, with the same power property. Multiplicative independence shows that the resulting root is nontorsion. Its height is at most
$$
           4\cdot 2^{-m/2}(h(a')+h(a_*)).
$$
The [Voutier lower bound](https://arxiv.org/abs/1211.3110) gives a lower bound by an inverse polynomial in $[E:\mathbb Q]$ (handle bounded degrees by Northcott). Hence $2^m$, and then $2^a$, are subpower. Applying this uniformly to primitive annihilators, or using Smith form on the closed translation subgroup, proves the claim. If necessary take a single exponent via a largest finite invariant factor. An infinite invariant factor would give primitive annihilators of all orders, contradicting the same bounds.

**Evaluation rows.** For an $I$-bounded degree $d\ge1$, let $W$ be the polynomials in $(z,u)$ of total degree $\le d$ with the monomial lattice and action $(gP)(Z)=P(Zg)$. It is the direct sum of the symmetric powers of the shared-loop path representation through degree $d$. Put $q=\binom{d+h}h$. In the dyadic dual lattice the span of the rows $e\circ g$, $g\in\Gamma$, with $e$ evaluation at the identity, has subpower index.

Indeed choose $d+1$ different cyclotomic values modulo $2^v$ with $2^v\le 8(d+1)[E:\mathbb Q]$. Over each use the translated grid with increments $2^u$ and integer coordinates from $0$ through $d$ in every direction. Interpolate first in the translation variables on each grid and then in the cyclotomic variable. The 2-adic denominator exponent is at most $sd(u+\lceil\log_2(d+1)\rceil)+dv$ by Lagrange's formula. Its power of two, even raised to $q$, is subpower. Choose $q$ rows $e_i=e\circ g_i$ forming a basis of the span by reduction modulo twice that span. The determinant has absolute 2-adic valuation $t_0$ with $t_0/\log k=o_I(1)$. On every block of $m$ digits the joint kernel of the rows has order at most $2^{t_0}$ per real copy by elementary divisors. This error will be negligible in the normalized size inequality, so a change of lattice is unnecessary here.

## 6. The contradiction conditional on U

First choose the margin $\lambda$ in (10). The integer $C_0$ in the following bound is independent of the degree $d$ and jet order $m$. At points $p$ of the sheet, Hodge indices on $W$ have modulus at most $C_0d$, and its Hodge gauge differs from the monomial Euclidean norm by factors at most $k^{C_0d}$. The same bound holds for the norm of $e$ into the ordinary scalar norm. In fact the shared Kummer system has weights $0,-2$ and only the log entries in its splitting, of subpower modulus on this sheet. Weight scaling uses factors $1,k^{-1}$. Tensoring multiplies the estimates, and the factors from symmetrization, the monomial basis and evaluation are $I$-bounded for every $d\in I$. One may enlarge $C_0$ by an absolute constant to absorb them.

Choose integers $A>4C_0/\lambda+2$, $d>A^h$ in $I$, and $m=Ad$. Let the active flag on $W$ at $p$ have step $l$ given by the kernel of
$$
          Q\longmapsto Q\big(\Phi(\cdot)^{-1}\Phi(p)\big)
                                     \pmod{\mathfrak m_{V,p}^l}
                  \qquad(1\le l\le m).
$$
It is full at $0$ and zero at $m+1$. Let $H_F$ be the sum of dimensions of its positive steps. The germ has source dimension $h-1$, so
$$
          H_F\ge mq-\sum_{l=1}^m\binom{l+h-2}{h-1}
                 = mq-\binom{m+h-1}{h}.                  \tag{11}
$$
No rank or genericity estimate for the analytic map is needed.

### Realizing the moving jet test

For clarity, we describe the use of [Z, §§16.5–16.6](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L12297-L12726) under U. The data $P_0$ from Section 3 can have subpower size larger than every element of $I$. Treating the coefficients as parameters of a transverse flag would be unjustified.

Write $T$ for all $h$ ambient coordinates, $R_l$ for the ambient jet ring at $p$ modulo degree $l$, and $J=\mathbb Q[T]_{<m}$ with unit summands. The ring of the sheet is $R_l/(P_0)$. The desired step is the projection to $W$ of the kernel of
$$
             (Q,f)\longmapsto
       Q(\Phi^{-1}\Phi(p))-P_0(T)f(T)\quad\text{in }R_l.     \tag{12}
$$
The two templates below, and free units with active index $m$, suffice. The kernels of the successive covariant derivatives of a de Rham row are transverse by differentiation. Here the polynomial inputs span the required jets, so ranks are constant. In the second template, on the full system the shared loop and monomials already span the ambient jets. Each template has a description in $I$.

1. On $W\oplus J$ use the row giving $Q(\Phi^{-1})-f(T)$ on horizontal Betti inputs. In de Rham coordinates this uses the algebraic frame $\sigma(T)$, so it is algebraic on the torus. Replace the first term by $Q(\Phi^{-1}\Phi(p))$ using stability on the active flag. The change of input is within $\exp(-k\log k/4)$ of the identity in degree $d$. The resulting Taylor matrices at $p$ are algebraic, as the horizontal solution now starts in the prescribed algebraic frame $\sigma(p)$.
2. To impose $f'-\mu f=0$ on jets with $\mu=2^e T^v$, introduce a further coordinate $y$, the Kummer paths for $(T,2,y)$ and the row
$$
           f'(T)-y f(T)+\sum_M M(T,y)\Lambda_{\rm Kum}(w_M).
$$
Here $M$ ranges over monomials of degree $<m$ in $(T,y)$ and $\Lambda_{\rm Kum}$ is the common logarithm row. Evaluate at $y=\mu(p)$. Restrict each $w_M$ to the path vector for $y\,2^{-e}T^{-v}=1$ with zero logarithm, then project to $J\oplus J$. The loop correction makes it arithmetically invariant by the compatible roots description in [Z, lines 4001–4013](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L4001-L4013). Its horizontal log is $s=\log(y/\mu(T))$ vanishing at the center. Its multiples by the $M$ span the ideal $(s)$ in the extended jet ring, so projection gives just the indicated substitution. The system over endpoint $1$ uses two endpoint symbols, as in Z.

To multiply by $P_0$, expand in binary as $\sum_{i=1}^{b_*}\varepsilon_i\mu_i$ with $b_*$ subpower and $\varepsilon_i=\pm1$. Use $N=2^{b_*}$ copies. On the exterior algebra in the subset basis take $L_*$ the sum of the exterior multiplications and $R_*$ the signed sum of the contractions. Let $D_*$ be diagonal with subset entries $\prod_{i\in S}\mu_i$. The anticommutator identity gives
$$
        R_* D_* L_* D_*^{-1}+D_* L_* D_*^{-1}R_*=P_0\,1_N .
$$
The integer layers have norm $\le b_*$. The exponents on each diagonal have subpower magnitudes, and even the number of distinct powers is subpower, since $h\in I$. Thus (10) bounds the cost of all the distinct calls, including height of each monomial and fourth roots and all logarithmic overheads, by $k^{o_I(1)} L_p<(\delta/2)k^{1-8\lambda}$. Choose the template field before taking (9). We may retain half of each packet.

Here are more details on conditioning, which is necessary when taking residues. Use “controlled” in this paragraph for log norms $\le k^{1-3\lambda}$ or smaller by a power margin, allowing $I$-bounded factors in log bounds when there is slack. All maps between centered and uncentered polynomial jets and the substitution with local coordinate $s$ have log norms at most subpower, by Taylor expansion of the logarithm and exponential through order $m$ and the size and inverse-size bounds on the coordinates and powers. In the second test solve at $s=0$ by $f'$ and then divide by $s$, a shift on coefficients. The relation vectors have subpower entries, including the loop correction by bounded angular markings, and coefficient one for the $y$ path. They give unimodular adaptations and are sub-Hodge structures. For the dormant flag the needed frame bounds follow here from the log matrices, the relation vectors and their inverses, all of polynomial norm in $k$.

On one copy of (12), including the restriction $Q=0$, all entries and minors have height at most $k^{o_I(1)}L_p$. Their number is $I$-bounded, and the estimates follow from the algebraic initial condition and derivatives through order $m$. For each nonzero minor the fraction of embeddings within any one packet with absolute log modulus $>k^{1-4\lambda}$ is at most $2 k^{o_I(1)}L_p/(\delta k^{1-4\lambda})$ by the product formula. Discarding them retains at least half of every packet. Solving by minors yields controlled right inverses on the images.

As in Z, make each diagonal output a free jet variable and take the graph of the integer expressions for the inputs and final sums. Use a direct sum of the two tests and the free units, restrict to that graph and project to $W^{\oplus N}$. This graph in unit blocks has a unimodular shear adaptation of polynomial norm in $k$. The dormant flags and gauges on the $W$ blocks remain unchanged. For controlled solutions solve the inhomogeneous multiplication equations in order, keeping the original $f$ free. Substitution leaves $N$ independent copies of (12) with adjusted right sides. Solve them using the preceding minor bounds, then recover the intermediate jets. This works too when $Q=0$. Orthogonal block norms use maxima and every layer mixing the $N$ copies has polynomial norm. No factor $N$ occurs in the log bound. A right inverse on the image of a restricted row supplies a splitting for the induced flag by subtracting a solution from any perpendicular representative of a quotient vector, step by step in a basis adapted to that quotient. This is exactly the [jet adaptation argument of Z](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L12356-L12382), with at most $m+1$ steps, and gives the required active frames. Thus the restriction and projection are available by U. All instructions transport arithmetically.

### Short bands and the mean order

Choose a margin $\tau$ with $\tau q^2<\lambda/2$, mark a basis of the $W$ lattice modulo $2^b$ for $b=\lfloor\tau\log_2 k\rfloor$, and use the connected finite cover of its $\Gamma$-orbit. Its degree is $\le2^{bq^2}\le k^\lambda$. Obtain (9) for a source marking and the translates by the $g_i$. Prescribe the tests of the pushforwards by $e_i$ of each grade on subbands of at most $b$ digits on a sufficiently large band, as in [Z, lines 12188–12233](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L12188-L12233). The number of subbands is $I$-bounded since $\tau^{-1}\in O_I(1)$. In packet $i$ the row becomes $e_i\circ g_i^{-1}=e$ on these grades. Indeed the stabilizer fixes the marking on each such grade, since a digit interval of length at most $b$ is a quotient of the marked lattice modulo $2^b$. On the full bands before grading, only the transported constructions above are used. The [packet transport argument](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L11161-L11209) is internal.

Let $Z_i$ denote the resulting object in packet $i$ and $Z_0$ the source. Write $B$ for the right band endpoint in units of $\log_2 k$. By the size formula, using the covolume upper bound $k^{C_0dq}$, the dormant index lower bound and the source active length, we have
$$
 \operatorname{size} Z_0\ \ge\ 2Bq-4C_0dq+2\lambda H_F+o_I(1).
$$
Evaluation $e$ kills the first active step and has norm at most $k^{C_0d}$ into the ordinary scalar norm. Use the target scalar with gauge $k^{-C_0d}$, active index $0$ and dormant index $C_0d$. The map and size rules give $\operatorname{size}(e_! Z_i)\le2B+4C_0d+o_I(1)$. Apply the [two wire inequalities](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L6274-L6293) and the transport equality. On each short grade the joint kernel contributes at most $2t_0\log 2/\log k=o_I(1)$, accounting for both real copies and the normalization by $N$. Thus
$$
 \operatorname{size} Z_0
 \le\sum_{i,J}\operatorname{size}\big((e_i)_!\operatorname{Gr}_J Z_0\big)+o_I(1)
 \simeq_I\sum_{i,J}\operatorname{size}\big(e_!\operatorname{Gr}_J Z_i\big)
 \le\sum_i\operatorname{size}(e_! Z_i)+o_I(1).
$$
All the sums have $I$-bounded length. Consequently $H_F/q\le4C_0d/\lambda+o_I(1)$, whereas (11) gives $H_F/q\ge Ad-A^h$ by taking the ratio of the two binomial coefficients. This contradicts the choices of $A,d$, proving (6) under U.

### Computing the floor if U holds

Given (6), fix the two ordinary constants $x_*,c_2$ and define
$$
        c_j=F_{l+1}(\max(x_*,j,c_{j-1}))\quad (j\ge3).
$$
Ordinary induction proves $S(j,c_j)$. For $P=Y_j-m$ with $m$ nearest to $t_j$ take $H=B_j$. Thus the grid of the companion note at precision $2 B_j^{c_j}+1$ returns the full floor at every $j\ge3$. Heights $0,1,2$ all have floor $1$. This proves primitive recursiveness if U holds. For an eventual bound needing no choice of $c_2,x_*$ in its formula one can instead start at $c_2(n)=n$ and iterate $c\mapsto F_{l+1}(\max(n,c))$ a total of $n$ times. This works for $n\ge\max(c_2,x_*,3)$. The finite exceptional inputs can be handled by a constant table for purposes of the existence claim.

