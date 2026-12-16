# Weakly optimal varieties and a uniform result over complex coefficient fields

These deductions use the point and functional dimension inequality of §23, the torus calculations of §27 and the complex torus bound of §28 of *Primitive Recursive Schanuel*. Line references here use the TeX text with SHA-256 18B342ADFE0D81BE0DAF80080DD7069F810B6EB1C8BC9494EAD6EC8E82EF1161. Write $\theta=2\pi i$, $T^n=(\mathbb C^\times)^n$ and $B(n,d)$ for the bound on the sum of degrees of the ordinary optima in §28. Use degree in the standard affine coordinates.

## CX01 · Direction bounds

Let $X$ be a Zariski open part of a zero set in $T^n$ given by polynomials of degree at most $d$. For each nonempty irreducible relatively closed $P\subseteq X$ set

$$
 L_0(P)=\{b\in\mathbb Z^n:W^b\text{ is constant on }P\},
 \qquad q(P)=n-\operatorname{rank}L_0(P).
$$

The lattice is saturated by irreducibility, since the solutions of a power equation with nonzero constant right side form a finite set. Its constant character equations give the smallest translate of a connected subtorus containing $P$, of dimension $q(P)$, by the integer basis changes of §27, lines 7764–7783 and 7843–7863. Call $P$ weakly optimal if every strictly larger irreducible relatively closed set in $X$ has larger $q-\dim$. Then

$$
                         D=\deg P\le B(n,d).
$$

Indeed choose $p\in P$ and translate both sets by $p^{-1}$. On every enlargement through the identity a constant character has value one. Thus the translated $P$ is an ordinary optimum of the translated $X$. The translation is an invertible diagonal linear transformation, so preserves degree and the degree bound on the equations. Apply §28, lines 8371–8382. Different choices of $P$ may require different translations. This does not bound the number of weak optima, as is already seen from all points of a full torus.

In fact $L_0(P)$ is the integer kernel of an integer matrix of at most $n$ rows with every entry of modulus at most $D$. This last statement works for any irreducible $P$ of degree $D$. For a point take the empty matrix. For positive dimension $s$ the argument follows.

### CX02 · A projection bound

For any $s+1$ linear forms in the coordinates of $P$ there is a nonzero relation of total degree at most $D$. For general forms the first $s$ give a finite projection of the affine closure of field degree $D$. The hypersurface argument of §27, lines 7925–7989 and 7997–8017, bounds the degree of the irreducible equation after appending the last form. The separation from an outside point used there is unnecessary for this degree assertion. To specialize the forms, the monomials of degree at most $D$ in them lie in the finite-dimensional span of the restricted ambient monomials of degree at most $D$. In a fixed basis their coefficients depend polynomially on the forms. Existence of a relation is rank deficiency and hence closed. This also proves the result when the forms are far from general.

Consequently, if $S$ consists of $s$ algebraically independent coordinates, then

$$
                  [\mathbb C(P):\mathbb C(S)]\le D.
$$

Choose a linear form in the coordinates generating the finite extension. In characteristic zero a form separating all distinct embeddings is primitive, and avoiding the finitely many forbidden hyperplanes suffices. Apply the preceding relation to $S$ and this form. Independence of $S$ ensures a nonzero equation of positive degree in the last variable. The trivial extension also satisfies the bound.

### CX03 · Orders detecting every nonconstant character

Take $u=W^b$ nonconstant and complete it by $s-1$ coordinate functions $T$ to a transcendence basis. Take an order normalized to have value group $\mathbb Z$, positive on $u$ and trivial on nonzero rational functions of $T$ over the constants. Here are details allowing the elementary branch construction of lines 1883–1902 despite the uncountability of $\mathbb C$.

Work in the subfield $L=k(W)$ of $\mathbb C(P)$ for a countable algebraically closed $k\subseteq\mathbb C$. Include in $k$ the values of all constant characters, and coefficients witnessing algebraicity of each $W_i$ over $\mathbb C(T,u)$. For each $i$ for which $T,W_i$ are dependent include the coefficients of one dependence. For the other $i$ include the coefficients of the primitive form, its relation of degree at most $D$ from CX02 and rational expressions for all the coordinates in terms of the form and $T,W_i$. These choices require only countably many complex numbers. Thus $L$ is finite over $k(T,u)$ and has degree at most $D$ over $k(T,W_i)$ in the independent cases.

Map $T$ to complex constants algebraically independent over $k$ and $u$ to a variable on a punctured disk at zero. A separable primitive polynomial for $L/k(T,u)$ has simple roots throughout a sufficiently small punctured disk after this substitution. Continue a local root around zero. Its cycle becomes single-valued after a positive integral power substitution. The monic polynomial root bound gives at most a pole at zero, so this gives an embedding of $L$ into meromorphic germs. Indeed the base field embeds by independence and a root of the irreducible polynomial gives an injective homomorphism of the simple extension. Divide the resulting orders by the positive generator of their image to obtain $\nu$. This yields $\nu(u)>0$ and $\nu(k(T)^\times)=0$.

Put $v_i=\nu(W_i)$. If $v_i\ne0$, distinct powers of $W_i$ have distinct orders even with nonzero coefficients in $k(T)$. Thus $T,W_i$ are independent, and the value group of $k(T,W_i)$ is $v_i\mathbb Z$. For $f\in L$ of order one, the elements $1,f,\ldots,f^{|v_i|-1}$ are linearly independent over that subfield, by their distinct order classes. Hence

$$
                |v_i|\le [L:k(T,W_i)]\le D.
$$

This avoids losses from combining denominators of ratios of orders. The row $v$ kills every element of $L_0(P)$ and satisfies $v\cdot b>0$. Taking a maximal independent subset of the rows so obtained proves the assertion of CX01.

### CX04 · Explicit finite lists

For the projection to any $a$ specified coordinates use the corresponding columns of the matrix. The resulting integer kernel is the constant-character lattice of the projection, or equivalently of its closure. Retain at most $a$ independent rows and pad by zeros. Thus for all weak optima together the number of possible projected directions is at most

$$
                        (2B(n,d)+1)^{a^2}.
$$

Enumerating these matrices and taking their integer kernels gives a universal list, possibly with repetitions. For rank $q<a$, choose a largest nonzero pivot determinant of modulus $\delta$, with $\delta=1$ in rank zero. Projection of the integer kernel to the $a-q$ nonpivot coordinates is injective and contains $\delta\mathbb Z^{a-q}$ by the adjugate formula. Successively lifting smallest positive pivots and reducing later coordinates modulo $\delta$ gives a triangular basis bounded by $\delta$, as in lines 7076–7085. Each recovered pivot coordinate is a combination with coefficients of modulus at most one by maximality of the determinant. Thus kernel basis entries are bounded by $(a-q)q!D^q\le a!D^{a-1}$ for $a\ge1$. In full rank the basis is empty. The translate itself is cut out by the corresponding character equations with constants on the right. Its degree is therefore bounded in terms of $a,D$ by §27, lines 8024–8065, without a height bound on those constants.

## CX05 · A constant field for all germs

Let $F\subseteq\mathbb C$ have finite transcendence degree $h$ over $\mathbb Q$. Finite generation is unnecessary. Fix $a\ge1$ and write

$$
 h_0=\operatorname{trdeg}_{\mathbb Q(\theta)}F(\theta)\le h.
$$

There is a canonical finite-dimensional rational subspace $\Gamma$ of $\mathbb C$ containing $\theta$, depending only on $F,a$, with $\dim_{\mathbb Q}\Gamma=1+r$ and $r\le ah_0$. Choose a basis $\theta,\mu_1,\ldots,\mu_r$ and put $\gamma_i=e^{\mu_i}$, $K=F(\theta,\mu,\gamma)$. For arbitrary holomorphic tuples $z,x,v$ on a nonempty connected complex manifold, with $z$ of length $a$, $w=e^z$, and $m=\max\operatorname{rank}d(z,x,v)$, one has

$$
 \operatorname{trdeg}_K K(z,w,x,v)
 \ \ge\ m+\dim_{\mathbb Q}\big((\Gamma+\langle z\rangle_{\mathbb Q})/\Gamma\big).
 \tag{1}
$$

Here angle brackets on tuples denote the rational span of their entries as functions. The domain may be a point. For holomorphic germs take a small connected representative, using the generic rank of the germ.

For a finite-dimensional rational subspace $U$ of complex constants containing $\theta$, define

$$
 \delta_F(U)=\operatorname{trdeg}_{\mathbb Q}F(U,e^U)-\dim_{\mathbb Q}U .
$$

Taking exponentials of a basis suffices up to algebraic extension. This integer is nonnegative by §23, lines 6748–6758, applied at a point. The same inequality with the empty tuple gives transcendence of $\theta$, so $\delta_F(\mathbb Q\theta)=h_0$. The function is submodular. The field for $U+V$ is the compositum of the two fields and the field for $U\cap V$ is contained in their intersection. Taking transcendence bases over the latter field gives the assertion by the dimension formula for vector spaces.

Call $U$ terminal if $\delta_F(H)\ge\delta_F(U)$ whenever $H\supseteq U$ and $\dim(H/U)\le a$. Starting at $\mathbb Q\theta$, pass to a violating $H$ while possible. The integer decreases at each change, so there are at most $h_0$ changes. Terminal spaces are closed under pairwise intersection. Indeed for terminal $U,V$ put $I=U\cap V$ and take $H\supseteq I$ with $\dim(H/I)\le a$. Since $\dim((U+H)/U)\le a$, submodularity gives $\delta_F(H)\ge\delta_F(U\cap H)$. Applying the same argument against $V$ gives $\delta_F(U\cap H)\ge\delta_F(I)$. A terminal space of least dimension is therefore contained in every terminal space. Take it as $\Gamma$. This proves the bound on $r$. One can reach $\Gamma$ by taking at each change a violating extension of least dimension. If the current space is contained in $\Gamma$, intersection of the extension with $\Gamma$ still lowers the value by submodularity and terminality of $\Gamma$.

To see (1), first put $b=\dim_{\mathbb Q}((\mathbb C+\langle z\rangle_{\mathbb Q})/\mathbb C)$, regarding $\mathbb C$ as the constants in the function field. Then

$$
             \operatorname{trdeg}_{\mathbb C}\mathbb C(z,w,x,v)\ge b+m.
 \tag{2}
$$

Indeed let $s$ denote the left side. Select a transcendence basis among the entries, and finitely many complex coefficients of algebraic dependences for the remaining entries over that basis. On the product of $N$ copies of the domain take the $N$ tuples on separate factors. Their combined field together with $\theta$ has transcendence degree over $\mathbb Q$ at most $Ns+c$, with $c$ the transcendence degree of the chosen coefficients and $\theta$. The maximum differential rank is $Nm$, achieved on the product of the rank loci. The rational rank of the $z$ entries with $\theta$ is at least $Nb+1$, since a sum of functions of independent factors equal to a constant forces each summand to be constant. Apply §23 with all the $x,v$ as extra coordinates. Thus $Ns+c\ge N(b+m)+1$ for every $N$, proving (2).

Take $c_1,\ldots,c_j$ generating the new constant directions in $(\mathbb Q\theta+\langle z\rangle_{\mathbb Q})\cap\mathbb C$ modulo $\Gamma$, independently modulo $\Gamma$. Clear denominators so each is an integral combination of $\theta,z$. There are at most $a$ of them. They and their exponentials belong to $K(z,w)$, since the latter are monomials in $w$. Terminality gives $\operatorname{trdeg}_K K(c,e^c)\ge j$. The remaining transcendence degree is at least the left side of (2) because $K(c,e^c)$ is constant. Since $b+j$ is exactly the dimension on the right side of (1) after subtracting $m$, this proves (1). No sample involving nonconstant germs is needed.

## CX06 · Relative optima

For an irreducible $Z\subseteq T^n$ write

$$
 L_\Gamma(Z)=\{b\in\mathbb Z^n:W^b\text{ is a constant in }e^\Gamma\},
 \qquad r_\Gamma(Z)=n-\operatorname{rank} L_\Gamma(Z).
$$

The group $e^\Gamma$ contains all roots of unity and is closed under extraction of roots. Thus $L_\Gamma(Z)$ is saturated. Define relative optima by strict increase of $r_\Gamma-\dim$ on every proper enlargement among irreducible relatively closed subsets of $X$. They correspond exactly to ordinary optima of $\{\gamma\}\times X$. In fact, using $r_{\rm tor}$ for the ordinary rank in §27, one has

$$
                 r_{\rm tor}(\{\gamma\}\times Z)=r+r_\Gamma(Z).
$$

The $\gamma_i$ are multiplicatively independent modulo torsion by the choice of basis. Project integral relations onto the $W$ entries. The kernel is zero, and the image lies in $L_\Gamma(Z)$ and contains an integer multiple of each of its members by clearing denominators. Thus the ranks agree as claimed. In particular the number of relative optima is at most $B(n+ah_0,\max(1,d))$, by padding $\gamma$ with ones if necessary before applying §28. Adding these fixed coordinates preserves all ordinary defects and the inclusions between the sets.

Each relative optimum is weakly optimal. Indeed $r_\Gamma(Z)-q(Z)$ is the rank of the image of $L_0(Z)$ under evaluation of its constant characters in $\mathbb C^\times/e^\Gamma$. This image can only shrink on enlargement. Thus a strict increase of $r_\Gamma-\dim$ implies a strict increase of $q-\dim$. In particular the individual degree and direction bounds of CX01–CX04 apply with the original $n,d$, independent of $h$.

For a coordinate projection $\pi$ and $A\subseteq Y$ irreducible one has

$$
 r_\Gamma(A)-r_\Gamma(\pi A)
 \le r_\Gamma(Y)-r_\Gamma(\pi Y).
 \tag{3}
$$

As in lines 8392–8401 use closures for images. Each difference is the number of discarded coordinates minus the rank of the projection of the corresponding lattice onto them. The inclusion $L_\Gamma(Y)\subseteq L_\Gamma(A)$ gives (3).

## CX07 · Relative bound over complex coefficients

Take $n=a+l$, $l\ge0$. Let $Q\subseteq T^n$ be an algebraic set of dimension at most $\rho$, defined over $F$ and cut out by equations of degree at most $d$. A total component degree bound $d$ also suffices by §28, lines 8471–8482. Fix the projection $\pi$ onto the first $a$ coordinates. There is a single list of translates of connected subtori of $T^a$ of length at most

$$
                    B(a+l+ah_0,\max(1,d)).
$$

The directions belong to the finite universal list of CX04 with $n=a+l$. For all the germs in CX05 satisfying $(w,v)\in Q$, one of these translates contains $w$ throughout and has codimension at least

$$
                 a+m-\rho-t,\qquad t=\operatorname{trdeg}_{F(\theta,w,v)}
                                              F(\theta,w,v,z,x).
 \tag{4}
$$

The list consists of the smallest translates containing $\pi Y$ for the relative optima $Y$ of $Q$, with $\Gamma$ from CX05. In particular it depends only on $F,Q$ and the projection. The bounds here are on the number of actual translates and on their directions. No algorithm for unspecified complex constants is asserted.

More precisely put $E=F(\gamma)$, $K=F(\theta,\mu,\gamma)$ and define

$$
 t_K=\operatorname{trdeg}_{K(w,v)}K(w,v,z,x),
 \qquad
 \eta=\operatorname{trdeg}_E E(w,v)-\operatorname{trdeg}_K K(w,v)\ge0 .
$$

For one of the indicated $Y$ the codimension is at least

$$
                       a+m-\dim Y-t_K+\eta.
 \tag{5}
$$

To prove this, take $P$ to be the locus of $(w,v)$ over the algebraic closure of $E$ inside $\mathbb C$, extended to $\mathbb C$. It is irreducible of dimension $\operatorname{trdeg}_E E(w,v)$ and is contained in $Q$. The argument of §29, lines 8637–8655, applies over this algebraically closed subfield. The ideal of identities is prime by analytic continuation. On each finite degree space extension of scalars gives the vanishing space on the locus, by expanding in linearly independent constants and testing on points over the smaller algebraically closed field. Any failure of primality at fixed degrees would descend by polynomial elimination. Coordinate independence is preserved by the same degree-space test.

All of $e^\Gamma$ is algebraic over $E$. Thus $b\in L_\Gamma(\pi P)$ exactly when $b\cdot z\in\Gamma$. Exponentiation gives one direction. For the other use that the difference from a constant logarithm in $\Gamma$ is an integral multiple of $\theta$, constant on a connected domain. Consequently $r_\Gamma(\pi P)$ equals the dimension modulo $\Gamma$ in (1). Equation (1) gives

$$
                     \dim P\ge m+r_\Gamma(\pi P)-t_K+\eta.
$$

Take an irreducible $Y\supseteq P$ of largest dimension in $Q$ subject to $r_\Gamma(Y)-\dim Y\le r_\Gamma(P)-\dim P$. It is a relative optimum. By (3),

$$
 q(\pi Y)\le r_\Gamma(\pi Y)
 \le\dim Y-\dim P+r_\Gamma(\pi P)
 \le\dim Y-m+t_K-\eta.
$$

This is (5) and implies (4), since $t_K\le t$. Taking the smallest translate directly avoids any assumption that cutting an ordinary torsion coset at $\gamma$ gives a connected set.

When $F$ is algebraic, $h_0=0$, $K=F(\theta)$ and $\eta=1-\operatorname{trdeg}_{F(w,v)}F(w,v,\theta)$. This recovers the period term of §29 with the maximum rank now including $v$. If $F$ is chosen as the field generated by the coefficients of a basis selected from the defining equations of $Q$, one can use $h\le\binom{n+d}{n}^2$. This observation applies with $t$ computed over that field. Enlarging $F$ can shrink $t$.

## CX08 · Sharpness and dependence on the field

**Codimension.** Take $a=2$, $l=0$, $Q$ given by $w_1=1$, and $z=(0,u)$ on $\mathbb C$, with $x$ empty. Then $m=\rho=t=1$. Indeed $u$ is transcendental over $\mathbb C(e^u)$, since a relation $\sum_j P_j(u)e^{ju}=0$ with polynomial coefficients is impossible by considering the largest nonzero index along the positive real axis. The image fills a one-dimensional subtorus. The bound (4) is exact and a universal extra unit fails.

**Number of actual translates.** Fix $Q$ given by $w_1+w_2=1$ in $T^2$, with no extra coordinates. For $1\le i\le N$ take a logarithm $\lambda_i$ of $1-e^i$ and put $F=\mathbb Q(\lambda_1,\ldots,\lambda_N)$. At the point $z=(i,\lambda_i)$, both $m$ and $t$ are zero, so (4) requires a proper translate. No proper translate contains two of the points. For $i\ne j$ the two quotient coordinates are the values at $X=e$ of

$$
                     X^{i-j},\qquad (1-X^i)/(1-X^j).
$$

They are multiplicatively independent, by transcendence of $e$, order at zero and nonconstancy of the second function. Here $h=h_0=N$. Indeed the functions $X,1-X,\ldots,1-X^N$ are multiplicatively independent by successively taking orders at primitive roots of unity in decreasing order, then at zero. Transcendence of $e$ follows from §23 at $z=1$. Hence $\theta,1,\lambda_1,\ldots,\lambda_N$ are rationally independent, and the same dimension inequality forces $\theta,e,\lambda_1,\ldots,\lambda_N$ to be algebraically independent. At least $N$ translates are needed even for this fixed rational line when the field used to measure $t$ varies.

**Dimension of the constant space.** The estimate $r\le ah_0$ is exact for terminal spaces. Choose $ah$ distinct primes and group their real logarithms into $h$ blocks of length $a$. Write $f_i$ for the sum of squares of the logarithms of block $i$ and take $F=\mathbb Q(f_1,\ldots,f_h)$. By unique factorization and §23 the logarithms together with $\theta$ are algebraically independent, so $h_0=h$. For one block let $A$ be its span with $\theta$. If a terminal $U$ fails to contain $A$, put $I=A\cap U$ of dimension $c<a+1$. The block sum $f_i$ is transcendental over $\mathbb Q(I)$. Indeed in the independent variables of this block choose a nonzero rational direction annihilated by the forms in $I$, keeping $\theta$ fixed. Differentiation in that direction kills $\mathbb Q(I)$ and every element algebraic over it in characteristic zero, whereas it has a nonzero linear derivative on the sum of squares. Since $F(U,e^U)$ already contains $I$ and $f_i$, adjoining $A$ adds at most $(a+1)-(c+1)$ to transcendence degree. Its exponentials are algebraic and the dimension increases by $a+1-c\le a$. This contradicts terminality. Hence every block belongs to $U$, giving $r\ge ah$. This tests the size of the auxiliary space, independently of how many translates a particular $Q$ needs.

## CX09 · Two qualifications

**Meaning of degree.** A bound solely on the top-dimensional degree of a nonequidimensional $Q$ would make the assertion false. For a prime $p$, use $Q=\{w_1=1\}\cup\mu_p^2$ in $T^2$, where $\mu_p$ is the group of $p$th roots of unity. It is defined over $\mathbb Q$ and has dimension and top-dimensional degree one. At each of the $p^2$ torsion points choose logarithms in $\mathbb Q\theta$. Thus $m=t=0$ and a proper translate is required. Every proper translate of a connected subtorus satisfies a primitive character equation. At least one exponent is nonzero modulo $p$, so at most $p$ grid points satisfy it. At least $p$ translates are needed, with $a,l,h$ fixed. This is why CX07 uses defining degree or total component degree.

**Choice of translates.** The weak translates in CX07 are defined over the algebraic closure of $E=F(\gamma)$ in $\mathbb C$. Indeed a relative optimum $Y$ is an irreducible component of the intersection of $Q$ with the constant-character equations indexed by a basis of $L_\Gamma(Y)$. Any strictly larger irreducible subset through $Y$ in this intersection has no larger relative rank and therefore strictly smaller defect. The intersection is defined over the stated algebraically closed field, so its components are defined there by irreducible decomposition over that field and preservation of irreducibility as in CX07. Evaluating constant characters at a point over this field proves the assertion for the weak translates.

For a different choice, use the equations of $L_\Gamma(\pi Y)$ alone with their constant right sides. Their common solution set is a connected translate by a point of $(e^\Gamma)^a$. Indeed the lattice is saturated, so an integral change of coordinates makes these equations constraints on single coordinates. Its dimension $r_\Gamma(\pi Y)$ still gives (5). The universal direction estimate of CX04 concerns the smaller weak translates.
