# A free ultrafilter obstructs invariant volume in three dimensions

**Theorem (ZF).** If a free ultrafilter on $\omega$ exists, there is no finitely additive probability on all subsets of the punctured Euclidean unit ball invariant under the two rotations constructed below. Consequently there is no total isometry-invariant extension of Lebesgue volume on $\mathbb R^3$, even with only finite additivity.

## A map conjugating the scalar $\sqrt2$

Fix a free ultrafilter $U$. For real $t$ and integer $n\ge1$, let $p_n(t)=\{nt\}$ be the fractional part, let $p(t)=\lim_U p_n(t)$ in the compact interval $[0,1]$, and put $e_n(t)=p_n(t)-p(t)$. In the ordered field $H=\mathbb R^\omega/U$ let $e(t)=[e_n(t)]$. Then $e$ is additive: for fixed $s,t$, the carry $p_n(s)+p_n(t)-p_n(s+t)$ is either 0 or 1, and is constant on a member of $U$. Subtracting its ultralimit gives the additive identity in $H$. This argument allows either endpoint as the limit of fractional parts.

Put $r=\sqrt2$, $K=\mathbb Q(r)$, and let $\sigma$ be the conjugation $r\mapsto-r$. Define

$$D(t)=e(rt)-r e(t).$$

It is additive and $D(rt)=2e(t)-r e(rt)=-rD(t)$, so $D(kt)=\sigma(k)D(t)$ for $k\in K$. It is injective. If $D(t)=0$, then on a member of $U$,

$$r\lfloor nt\rfloor-\lfloor nrt\rfloor=p(rt)-rp(t).$$

Irrationality of $r$ permits at most one integer pair $(\lfloor nt\rfloor,\lfloor nrt\rfloor)$ solving this equation. For $t\ne0$ a specified value of $\lfloor nt\rfloor$ occurs only finitely often, impossible for a free ultrafilter.

For $v\ne0$ in $\mathbb R^3$, set $w=(D(v_1),D(v_2),D(v_3))$. Divide $w$ by $\max_i |w_i|$ and take standard parts in each coordinate. This gives a nonzero vector: one coordinate of the normalized vector has absolute value 1. Write $\Phi(v)\in\mathbb{RP}^2$ for its projective class. Standard part of a bounded element is its ultralimit on a bounded representative. For $M\in\mathrm{GL}_3(K)$ one has

$$\Phi(Mv)=\sigma(M)\Phi(v).$$

Indeed $D(Mv)=\sigma(M)w$ coordinatewise. The image of the normalized standard vector under the invertible real matrix $\sigma(M)$ is nonzero, so normalizing again produces the same projective line. Only finite tuples, explicit representatives, and ultralimits in compact real intervals are used here.

## Two rotations

Set $a=1-r$, $d=1-a^2>0$, and $q(x,y,z)=x^2+y^2+dz^2$. Let $A$ act on $(x,z)$ by the matrix below and fix $y$. Let $B$ act on $(y,z)$ by that same matrix and fix $x$:

$$H_0=\begin{pmatrix}a&-d\\1&a\end{pmatrix}.$$

The determinant is $a^2+d=1$, and the block preserves $s^2+dz^2$. Under the coordinate identification $(x,y,z)\mapsto(x,y,\sqrt d\,z)$ both maps become actual Euclidean rotations, with two-dimensional block $\left(\begin{smallmatrix}a&-\sqrt d\\ \sqrt d&a\end{smallmatrix}\right)$. A hypothesized invariant volume therefore gives a total probability on $0<q\le1$ invariant under $A,B$ by transporting the normalized measure of the punctured ball. This use of coordinates requires invariance only under the two physical rotations.

Let $a'=\sigma(a)=1+r$ and $b=\sqrt{(a')^2-1}>0$. The conjugated block is $\left(\begin{smallmatrix}a'&b^2\\1&a'\end{smallmatrix}\right)$, whose eigenvalues are $a'+b>1$ and $a'-b=(a'+b)^{-1}<1$. Thus $\sigma(A)$ and $\sigma(B)$ have three eigenvalues of distinct absolute values. Their respective eigenline sets in the projective plane are

$$\{[0:1:0],[b:0:1],[-b:0:1]\},\qquad \{[1:0:0],[0:b:1],[0:-b:1]\}.$$

These finite sets are disjoint. Push the probability forward by $\Phi$. Totality permits arbitrary inverse images, and equivariance makes the resulting probability invariant under both conjugate matrices.

## The projective contradiction, using finite additivity

For any real matrix $C$ diagonalizable with three eigenvalues of distinct nonzero absolute values, every neighborhood $O$ of its three eigenlines has mass one for any $C$-invariant finitely additive probability on all projective sets. In an eigenbasis choose $0<c<1$ small enough that every point outside $O$ has two nonzero coordinates with $c\le |v_i/v_j|\le c^{-1}$. Indeed a vector normalized by its largest absolute coordinate lies near the corresponding axis when both other absolute coordinates are small. On the set for a fixed pair $i,j$, a power of $C$ multiplies this ratio by $|\lambda_i/\lambda_j|^k$. Choose $k$ of either sign so this multiplier exceeds $c^{-2}$. Then the translates by $C^{mk}$ of that ratio band are pairwise disjoint. Invariance and finite additivity give it mass zero, and finitely many such bands cover the complement of $O$.

Take disjoint neighborhoods of the two finite eigenline sets displayed above. Each would have mass one, a contradiction. This gives the measure implication directly without a selector on rotation orbits. The stronger question of a finite Banach–Tarski equidecomposition was discussed by [Glazer and Larson](https://mathoverflow.net/questions/506055/is-ultrafilter-lemma-over-n-sufficient-for-banach-tarski).
