# Local identities and the dependence of uniform Schanuel bounds on coefficients

Additional consequences and sharpness examples for §§23–29 of *Primitive Recursive Schanuel*, revision 26. Line numbers refer to the TeX source with SHA-256 `18B342ADFE0D81BE0DAF80080DD7069F810B6EB1C8BC9494EAD6EC8E82EF1161`. These arguments use the cited results of that manuscript. The examples concern possible strengthenings beyond the stated hypotheses.

## LOC01. One partition for all reduced germ ideals

Let $S\subseteq\mathbb C^n$ be defined in real and imaginary coordinates over $\mathbb Q$ in the ordered real field with exponential and arctangent. For $K=\mathbb Q$ or $\overline{\mathbb Q}$ let $I_K(S,p)$ consist of the polynomials in $K[Z_1,\dots,Z_n]$ vanishing on $S$ in some neighborhood of $p$. The same definition applies to real coordinates.

There is a primitive recursive time algorithm in the input formula length giving a finite definable partition of the space of centers $p$ with generators of both ideals on each part. It also gives a formula for a positive radius $\eta(p)$ on which the entire germ ideal is realized. In particular this describes the ideal simultaneously at all centers, including those that have no definition over $\mathbb Q$.

Take the nonempty connected real analytic cells $C_i$ in $S$ from §18, lines 4734–4755. Closures in this argument are Euclidean. Put $J(p)=\{i:p\in\overline{C_i}\}$. Then
$$
I_K(S,p)=\bigcap_{i\in J(p)}I_K(C_i).
$$
An incident cell meets every neighborhood in a set containing a nonempty relatively open subset. Real analytic continuation on that cell proves one inclusion. For the other, use
$$
\eta(p)=\tfrac12\min\big(\{1\}\cup
\{\operatorname{dist}(p,C_i):i\notin J(p)\}\big).
$$
This excludes all nonincident cells. The empty intersection gives the unit ideal. Membership in the closures and the infima defining the distances have first-order descriptions. Partition by the finitely many incidence patterns. Empty parts can be removed by the decision theorem, lines 444–462.

For a real cell in $2n$ coordinates compute its ideal over $k=\overline{\mathbb Q}$ by §25, lines 7126–7138 and 7343–7448. Take the common complex zero set of the generators and apply the linear map $(u,v)\mapsto u+i v$. This constructible image has exactly the required identities over $k$ in the complex coordinates. Indeed a polynomial vanishing on the original cell in those coordinates pulls back to a member of the computed ideal, and the converse follows by containment. For each pattern take the union of the corresponding images and apply the constructible ideal algorithm, lines 7175–7269. This also computes the contraction to $\mathbb Q$ after the complex linear map. The real case omits the map. The number of patterns is at most exponential in the number of cells, so these operations have primitive recursive bounds.

On graph coordinates this gives the full lattice of homogeneous identities in $(U,Z)$ on the reduced germ. For example, take the constructible union just obtained and span its $(U,Z)$-values over $k$ using algebraic points. Polynomial elimination and witness selection as in §11, lines 3309–3330, find a point outside the current span until none exists. This takes at most $a+2$ tests when $Z$ has length $a$. Elimination over algebraically closed fields ensures that containment in the resulting span holds also for complex points. Expand the orthogonality equations in a number field basis and take the integer kernel as in §26, lines 7731–7735.

For solutions of algebraic tests on the complex exponential graph at centers bounded at $H$, one may first restrict the graph to the bounds at $H+1$. This leaves every germ in question unchanged. The real charts of §23, lines 6432–6454, with the enlarged bounds and algebraic isolating data give the required real description. The operation computes the vanishing ideal of the entire set germ, with no assumption of smoothness or irreducibility. It does not retain nilpotent multiplicities. A radius can shrink to zero as the incidence pattern changes.

## LOC02. Two distinct failures of continuation at singular points

The pointwise rank conclusion of §23, lines 6398–6416, and §29, lines 8701–8716, need not extend even to one branch through the point. Put $a=b=1$ and take the smooth affine hypersurface
$$
W=1+Z+X^2.
$$
At $p=(\theta,0,1,0)$ with $\theta=2\pi i$, the restricted form $dZ-dW/W$ vanishes and $dU$ has rank one. Thus $h_p=1$ and $Z=0$ is a relation at $p$. On the graph the two branches are
$$
x=\pm z\sqrt{(e^z-1-z)/z^2}.
$$
The quotient extends with value $1/2$, so a local holomorphic square root exists. The variable $z$ varies freely on each branch, and neither carries a nonzero rational relation on $(\theta,z)$.

Even connectedness of a reduced analytic set does not suffice for a common exceptional subspace or coset as in §29, lines 8787–8821. For $a=2$ take the union of the two algebraic sets
$$
\{Z_2=0,\ W_2=1\}\ \cup\ \{Z_1=0,\ W_1=1\}
\quad\text{in }\mathbb C^2\times T^2.
$$
Its dimension is two. On the graph the two dimension-one branches meet at the origin in logarithmic coordinates. Each has excess $2+1-2=1$. Their logarithmic projections together span $\mathbb C^2$ and any multiplicative row trivial on both coordinate subtori is zero. Each branch separately satisfies the conclusion. For the whole germ the intersection in LOC01 is essential.

## LOC03. A relative bound for arbitrary complex coefficients

Write $k=\overline{\mathbb Q}$ and $T^n=(\mathbb C^\times)^n$. Let $Q\subset T^{a+\ell}$ be a complex algebraic set cut out by polynomials of degree at most $d$, of dimension at most $\rho$. Let $\pi$ retain the first $a\ge1$ coordinates. On a nonempty connected complex manifold $\mathcal U$, possibly a point, let $z,x,v$ be holomorphic tuples with $z$ of length $a$, $v$ of length $\ell$ and $x$ of arbitrary finite length. Put
$$
w=e^z,\qquad \beta=(w,v)\in Q,\qquad
m=\max\operatorname{rank}d(z,x),\qquad
t=\operatorname{trdeg}_{k(\beta)}k(\beta,\theta,z,x).
$$
All fields refer to functions. Denote the $k$-locus of $\beta$ by $P_0$ in the complex torus and put $s=\dim P_0$. Define
$$
\sigma_Q(\beta)=s-\max\{\dim D:D\text{ an irreducible component of }P_0\cap Q
\text{ containing the image of }\beta\}.
$$
The image lies in a component by the identity principle. Indeed its complex Zariski closure is irreducible. This loss is zero for $Q$ defined over $k$.

There is a list of at most $B(a+\ell,d)$ torsion cosets, depending only on $Q$ and the projection, such that the image of $w$ lies in one listed coset of codimension at least
$$
a+1+m-\rho-t-\sigma_Q(\beta).
$$
Here $B$ is the primitive recursive bound of §28, lines 8371–8386. This is a bound for the number of cosets. Even a single complex point of degree one as a variety can have arbitrarily large torsion order.

To compare the loss with coefficient data, let $F\subset\mathbb C$ be an algebraically closed field containing $k$ and coefficients defining $Q$, of finite transcendence degree $h$ over $k$. One may take the algebraic closure in $\mathbb C$ of the field generated by a finite set of coefficients. Write $P_F$ for the $F$-locus and $s_F=\operatorname{trdeg}_F F(\beta)$. The base extension argument of §29, lines 8637–8655, applies over either algebraically closed field. Thus $P_F$ is irreducible of dimension $s_F$ and $P_F\subset P_0\cap Q$. Consequently
$$
0\le \sigma_Q(\beta)\le s-s_F
= h-\operatorname{trdeg}_{k(\beta)}F(\beta)\le h.
$$

**Proof of the bound.** For an irreducible set $A$ in a torus of dimension $n$, use $\Lambda(A)=\{u\in\mathbb Z^n:W^u=1\text{ on }A\}$, $r(A)=n-\operatorname{rank}\Lambda(A)$ and $\delta(A)=r(A)-\dim A$. Closures are understood for projections. Let $D$ attain the maximum above. The inclusions
$$
\beta(\mathcal U)\subset D\subset P_0
$$
give identical lattices on all three sets, since every monomial identity has rational coefficients. The same holds after projection. In particular
$$
r(D)-r(\pi D)=r(P_0)-r(\pi P_0)=:\kappa,\qquad
\delta(D)=\delta(P_0)+\sigma_Q(\beta).
$$
Projection of the integral identities on $(\theta,z)$ onto their last $a$ entries is bijective onto $\Lambda(\pi P_0)$ by connectedness and the kernel of the exponential. Hence the rational rank of $(\theta,z)$ is $1+r(\pi P_0)$. The point and functional inequality of §23, lines 6748–6779, gives
$$
1+r(\pi P_0)+m\le s+t,\qquad
\delta(D)\le t+\kappa-1-m+\sigma_Q(\beta).
$$
Among irreducible closed enlargements of $D$ in $Q$ of defect at most $\delta(D)$ take one of maximal dimension, say $Y$. It is optimal by §27, lines 7785–7791. By the projection inequality of §28, lines 8392–8401,
$$
r(\pi Y)\le r(Y)-\kappa\le \rho+t-1-m+\sigma_Q(\beta).
$$
Use the smallest torsion cosets of the projections of all optima of $Q$, with dimension $r(\pi Y)$ as in §27, lines 7762–7783. Their number is bounded by the sum of degrees of the optima. The argument also works for an open restriction of $Q$ with the dimension of the restriction, by taking $D$ relatively closed in that restriction. For the field comparison use $P_F$ intersected with the restriction, a nonempty relatively open subset of $P_F$ when the defining closed equations are over $F$. See lines 7792–7799.

## LOC04. Arbitrary complex graph varieties and rank drops

For a complex algebraic $V\subset\mathbb C^a\times T^a\times\mathbb C^b$ of dimension at most $D_0$, cut out in degree $d$, take $(z,e^z,x)$ as in §29, lines 8787–8821. Define $\sigma_V$ by the same intersection rule as in LOC03 for the $k$-locus of this entire tuple in the indicated ambient variety. Set
$$
j=a+m-D_0-\sigma_V.
$$
If $j>0$, then $z$ lies in a rational linear subspace of codimension at least $j$ or $e^z$ lies in a torsion coset of codimension at least $j+1$. There are lists for $V$ of at most $2^{a+b}B(2a+b,d)$ entries each.

Indeed translate by one those coordinates of $(z,x)$ that vanish identically, and restrict to a nonempty connected open patch where the other coordinates are nonzero and the rank is maximal. The translation is defined over $k$. The original $k$-locus and a maximal component in the definition of $\sigma_V$ meet the open torus and keep their dimensions. Identities on the patch extend to the domain. Thus the loss for the translated tuple is at most $\sigma_V$. In LOC03 take the translated coordinates for $v$, giving $t\le1$. When $\theta$ is in the rational span of $z$ one has $t=0$. Otherwise every lattice relation for the resulting coset has zero period coefficient upon taking logarithms, giving the first alternative. Containment extends to the whole domain. Taking all shifts gives the stated lists.

The loss is necessary even for the point $V=\{((1,0),(e,1))\}$. Here $a=2$, $m=D_0=0$ and there is precisely one independent homogeneous relation on $z$. The $k$-locus has dimension one by transcendence of $e$ from §23, so $\sigma_V=1$. Without this loss the first alternative would require $z=0$ and the second would require codimension three.

**Pointwise rank version.** In $D=1+2a+b$ graph coordinates, $a\ge1$, let a system of degree at most $d$ have complex coefficients in $F$ as in LOC03. At a graph solution $p$ write $h_p$ for the rank of the logarithmic forms on the kernel of the equation differentials. There is one finite list of torsion cosets for the system such that $w(p)$ lies in a listed coset of codimension at least
$$
1+a-h_p-h.
$$
The length has a primitive recursive bound in $D,d$, independent of the coefficient values.

To check uniformity, first retain a basis of the span of the equations chosen from them. At most $\binom{D+d}{D}$ equations suffice, preserving every differential span. Use the chart construction of §29, lines 8730–8762. At $p$ start with independent equations spanning the initial differentials, keeping their nonzero pivot. If the restricted rank increases nearby, a cleared minor vanishing at $p$ is nonzero as a germ. Its positive order is at most $L^D$ for a common degree bound $L$ on the chart equations and minor, by §23, lines 6697–6726. Differentiating along the chart to one order less and clearing the pivot gives a new independent equation through $p$. Its coefficients belong to $F$. The kernel shrinks, so restricted rank at $p$ cannot increase. All equation subsets, pivots, minors and derivative choices lie in finite lists of primitive recursively bounded sizes and degrees. Indeed one differentiation uses the inverse pivot matrix and the quotient rule, with numerator and denominator degrees bounded by sums and products of the previous bounds. Iterate at most $L^D$ derivatives in a stage and at most $D$ stages.

On the final chart of dimension $d'$ the rank is locally constant $h'\le h_p$. The local graph through $p$ is a manifold of dimension $m=d'-h'$ by constant rank applied to local primitives of the forms. Translate the coordinates other than $W$ by zero or one to make them nonzero at $p$. Use the entire open algebraic chart in the torus as $Q$ in LOC03, retaining its nonzero pivot. Its dimension is $d'$ by the implicit function theorem. All coordinates including $U$ occur, so $t=0$, and the rank of $(z,x)$ on the graph manifold is $m$. The field bound gives codimension at least $1+a-h'-h$. Taking the union over the finite chart and shift choices proves the assertion without any coefficient height bound.

Even linear equations can need the loss. At $z=(1,0)$ take $W_1=e Z_1$ and $W_2=1+Z_2$. Both logarithmic forms with positive index restrict to zero at the point, so $h_p=1$. The endpoint $(e,1)$ has exactly one independent multiplicative relation. Here $h=1$ suffices and is sharp.

## LOC05. A local fiber bound with one coefficient loss

Keep $M\subset\mathbb C^a$ affine rational and write
$$
E(y)=\beta=(w,\theta w),\qquad w=\exp(\theta y)
$$
as in §29, lines 8829–8890. Let the complex algebraic set $Q\subset T^{2a}$ have dimension $\rho$, equations of degree at most $d$, and lie in the $k$-Zariski closure of $E(M)$. Let $V\subset M\times Q$ be any complex algebraic set. Choose an algebraically closed $F$ as in LOC03 containing coefficients for both sets. Take a connected complex manifold of dimension $m$ on the graph in $V$. Suppose on some nonempty relatively open subset the components of the fiber $V_\beta$ through the indicated point $y$ all have dimension at most $f$. No dominance of $V\to Q$ is needed.

Define
$$
\lambda=\operatorname{trdeg}_k k(\beta,y)
-\operatorname{trdeg}_F F(\beta,y)
=h-\operatorname{trdeg}_{k(\beta,y)}F(\beta,y).
$$
Thus $0\le\lambda\le h$. The list for $Q$ in LOC03, of length at most $B(2a,d)$ and independent of $V$, contains a torsion coset in $\exp(\theta M)$ containing the whole $w$-image and of dimension at most
$$
\rho+f+\lambda-1-m.
$$

Indeed $\theta$ is the ratio of corresponding second and first block coordinates of $\beta$. Use $z=\theta y$ and empty $x$ in LOC03. The differential rank is $m$ because projection of the graph to $y$ is an immersion. Then
$$
t=\operatorname{trdeg}_{k(\beta)}k(\beta,y),\qquad
t_F=\operatorname{trdeg}_{F(\beta)}F(\beta,y).
$$
Choose a point in the specified open part realizing precisely the polynomial identities of $(\beta,y)$ over $F$. This field is countable by finite transcendence degree. Each nonidentity cuts out a closed set of empty interior by holomorphic continuation. Avoid these countably many sets by nested closed balls in a chart as in §28, lines 8540–8555. For a point there is nothing to avoid. Relative transcendence degrees are preserved since both the tuple and its projection have the same identities as before evaluation. Over the algebraic closure in $\mathbb C$ of the field generated by $F$ and the evaluated $\beta$, the locus of the evaluated $y$ has dimension $t_F$. It is irreducible, lies in the specified fiber and contains that point. Hence $t_F\le f$, even if the fiber has larger components elsewhere.

Using the notation of LOC03, the tower law gives
$$
\sigma_Q(\beta)+t\le s-s_F+t=\lambda+t_F\le\lambda+f.
$$
This counts the information in the coefficients only once. LOC03 gives the dimension bound. The projected cosets lie in $\exp(\theta M)$ because this is itself a torsion coset containing the first projection of $Q$, by §29, lines 8850–8861. For algebraic coefficients $\lambda=0$. In particular, for $f=\dim V-\rho+\Delta$ with $\Delta\ge0$ and algebraic coefficients the conclusion is $\dim C\le\dim V-1-m+\Delta$.

## LOC06. Smooth dominant examples forcing the fiber correction

A list independent of $V$ as in §29, lines 8839–8847, can fail without the nonjump condition even for smooth irreducible rational $V$ over $\mathbb Q$. Take $M=\mathbb C^3$ and fix
$$
Q=\{(w,cw):w\in T^3,\ c\in\mathbb C^\times\}\simeq T^4.
$$
This is exactly the required $k$-closure by §29, lines 8850–8859. For each integer $N\ge2$ define $V_N\subset M\times Q$ by
$$
y_1=Ny_2,\qquad y_3=N^2y_2,\qquad
w_3-w_2^{N^2}=y_2(w_1-w_2^N).
$$
Eliminating $y_1,y_3,w_3$ leaves the open subset of $\mathbb C\times T^3$ in coordinates $(y_2,w_1,w_2,c)$ where $w_2^{N^2}+y_2(w_1-w_2^N)\ne0$. Thus $V_N$ is smooth irreducible of dimension four. Projection to $Q$ is dominant with a single point over each $w_1\ne w_2^N$. On the exponential graph the intersection is the connected curve
$$
y=(Nu,u,N^2u),\qquad u\in\mathbb C.
$$
Every point of this curve lies over a fiber of dimension one. Its first multiplicative image fills
$$
H_N=\{(r^N,r,r^{N^2}):r\in\mathbb C^\times\}.
$$
The uncorrected bound on the coset dimension would be $4-1-1=2$. Any one coset of dimension at most two has a nonzero integral relation row $b$. If it contains $H_N$ then
$$
b_3N^2+b_1N+b_2=0.
$$
For a fixed nonzero row this happens for at most two integers $N$. No finite list for $Q$ can cover these cases in the required sense. Allowing the one-dimensional fiber jump raises the bound to three, which is attained by the ambient torus. The smoothness and generic fiber dimension of the total algebraic family therefore cannot substitute for control of fibers met by the analytic graph.
