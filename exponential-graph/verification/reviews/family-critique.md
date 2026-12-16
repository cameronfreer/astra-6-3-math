# Uniformity over complex coefficient fields

This note reviews Sections 28 and 29 of *Primitive Recursive Schanuel*, v27, SHA-256 `dc08175fcb59b4639771b5c4213ad51aab6e252ac5d999f16a6f56ed22832ede`. Line numbers refer to that file. The deductions use the point and functional inequality at lines 6748–6779 and the arithmetic torus theorem at lines 7801–7813. They do not independently verify those inputs. The complex torus bound at lines 8371–8589 is checked below.

**Conclusion.** The coefficient-field loss proposed for torsion cosets is valid. The horizontal and vertical contributions can both be necessary. If general translates of subtori are allowed, there is a stronger assertion with no such loss. A single finite list of actual translates works for each fixed input and fixed coefficient field of finite transcendence degree. Both the number and the integer direction bounds are primitive recursive in the indicated format. Existence of this list does not give an algorithm for choosing its complex translating points from arbitrary complex coefficients.

## 1. A finite set of constants for relative Schanuel

Let $\theta=2\pi i$. Write $\operatorname{ldim}(z/L)$ for the dimension of the span of the entries of $z$ modulo a rational vector space $L$, taking both spans in the additive group of functions. Let $F\subset\mathbb C$ be any fixed field with
\[
 u=\operatorname{trdeg}_{\overline{\mathbb Q}(\theta)}
                     \overline{\mathbb Q}(F,\theta)<\infty .
\]
We may replace $F$ by its algebraic closure in $\mathbb C$. Fix $a\ge1$. There is a rational vector space $\Gamma\subset\mathbb C$ containing $\theta$, with a basis $\theta,\lambda_1,\ldots,\lambda_r$ where $r\le au$, such that, on writing
\[
 E=\operatorname{acl}_{\mathbb C}F(\Gamma,\exp\Gamma),
\]
every tuple $c$ of at most $a$ constants satisfies
\[
 \operatorname{trdeg}_E E(c,e^c)\ \ge\ \operatorname{ldim}(c/\Gamma). \tag{1}
\]

To construct such a space in the existence proof, start with $\Gamma_0=\mathbb Q\theta$ and use the analogous $E_i$ at each step. If (1) fails for this pair, choose a witnessing tuple. Keep a subtuple of $r_i$ entries independent modulo $\Gamma_i$ spanning the original entries modulo $\Gamma_i$, and add their rational span to $\Gamma_i$. Discarded entries and their exponentials are algebraic over $E_i$ and the retained pairs, by clearing denominators in their rational linear expressions. The integer
\[
 D_i=\operatorname{trdeg}_{\mathbb Q}E_i-\dim_{\mathbb Q}\Gamma_i
\]
starts at $u$ and is nonnegative by the point inequality applied to a basis of $\Gamma_i$. The exact decrease is
\[
 D_i-D_{i+1}=r_i-\operatorname{trdeg}_{E_i}E_i(c,e^c)\ \ge 1 .
\]
Consequently there are at most $u$ steps and $r=\sum_i r_i\le au$. With an a priori lower bound $q_0$ on $\operatorname{ldim}(z/\mathbb C)$ in the application, it suffices to test tuples of length at most $a-q_0$, giving $r\le(a-q_0)u$. The unrestricted choice handles all ranks at once.

Consider holomorphic tuples $(z,x,v)$ on a nonempty connected complex manifold, with $z$ of length $a$ and $w=e^z$. Set
\[
 m_*=\max\operatorname{rank}d(z,x,v),\qquad q=\operatorname{ldim}(z/\mathbb C).
\]
Here $x$ may have any finite length, and the rank uses all the displayed entries. We claim
\[
 \operatorname{trdeg}_{\mathbb C}\mathbb C(z,w,x,v)\ \ge\ q+m_* . \tag{2}
\]
Indeed let the left side be $s$. For the algebraic dependences on a selected transcendence basis from the entries, only finitely many complex coefficients are needed. Put these and $\theta$ in a field of finite transcendence degree $h$ over $\mathbb Q$. On the $N$-fold product of the domain the tuple of all $N$ copies, together with $\theta$, has transcendence degree at most $h+Ns$. The differential rank is $Nm_*$, by independence of the factors and simultaneous attainment of the maxima. The rational span of the logarithms and $\theta$ has dimension at least $1+Nq$. Fixing all other factors in any constant linear relation shows that each block of the relation is constant. The functional inequality with auxiliaries $(x,v)$ gives $h+Ns\ge 1+N(q+m_*)$ for every positive integer $N$, proving (2). This argument also works for a singleton domain.

Choose a basis $c$ of $\langle z\rangle_{\mathbb Q}\cap\mathbb C$ after clearing rational denominators so that its entries are integral combinations of the $z_i$. Then $(c,e^c)$ belongs to $E(z,w,x,v)$ and is constant. By (1), (2), and the tower law,
\[
 \operatorname{trdeg}_E E(z,w,x,v)
 \ \ge\ m_*+\operatorname{ldim}(z/\Gamma)+\epsilon,\qquad
 \epsilon=\operatorname{trdeg}_E E(c,e^c)-\operatorname{ldim}(c/\Gamma)\ge0 . \tag{3}
\]
The identity used here is $\operatorname{ldim}(z/\Gamma)=q+\operatorname{ldim}(c/\Gamma)$. The lower bound $q_0=\max\operatorname{rank}dz$ is valid if one is considering a specified rank, since all the logarithms are rational linear combinations of $q$ of them and constants.

## 2. One finite list of translates without a coefficient loss

Suppose $Q\subseteq T^{a+l}$ is cut out by degree at most $d$ equations over $F$ and has dimension at most $\rho$. Write $T=\mathbb C^\times$ and use the preceding $F,\Gamma,E$. For all tuples in Section 1 with $(w,v)\in Q$ there is one list, fixed before the tuple is chosen, of translates of connected subtori in $T^a$. For each tuple one member contains the whole image of $w$ and has codimension at least
\[
 a+m_*-\rho-t_F,\qquad
 t_F=\operatorname{trdeg}_{F(\theta,w,v)}F(\theta,w,v,z,x) . \tag{4}
\]
The stronger bound using $t_E$ in place of $t_F$ and adding $\epsilon$ holds for the same list, where $t_E=\operatorname{trdeg}_{E(w,v)}E(w,v,z,x)\le t_F$. In particular the field $F$ is fixed in (4). No bounds are imposed on the functions, the domain, or the length of $x$.

Put $\gamma=(e^{\lambda_1},\ldots,e^{\lambda_r})$ and use the algebraic set
\[
 Q'=\{\gamma\}\times Q\subset T^{r+a+l}
\]
over $E$. Let $P\subseteq Q'$ be the $E$-locus of $(\gamma,w,v)$, viewed over $\mathbb C$, and $\pi$ the projection onto the $(\gamma,w)$ coordinates. Irreducibility and dimension follow as at lines 8637–8655. Write $r(S)$ for the dimension of the smallest torsion coset of $S$, as at lines 7764–7783. Since $\theta,\lambda_1,\ldots,\lambda_r$ form a rational basis of $\Gamma$,
\[
 r(\pi P)=r+\operatorname{ldim}(z/\Gamma).
\]
Indeed an integer character is identically one precisely when the corresponding linear combination of the $\lambda_i,z_j$ is in $\theta\mathbb Z$, using connectedness. The character equations are defined over the prime field. By (3),
\[
 \dim P \ \ge\ r(\pi P)-r+m_*+\epsilon-t_E .
\]

Enlarge $P$ to an optimum $Y$ in $Q'$ of no greater defect as at lines 8335–8339. Applying the rank inequality at lines 8392–8401 to the projection gives
\[
 r(\pi Y)-r\ \le\ \dim Y-\dim P+r(\pi P)-r
                  \ \le\ \rho-m_*-\epsilon+t_E . \tag{5}
\]
The smallest torsion coset of $\pi Y$ projects onto the full parameter torus $T^r$, since $\gamma$ has no nontrivial multiplicative relation. Its fiber over $\gamma$ is a finite disjoint union of translates of a connected subtorus, each of dimension $r(\pi Y)-r$, by Smith form. The projection of $Y$ to $w$ is irreducible and nonempty. It lies in exactly one of these components, selected by $Y$, independently of the germ. This proves the codimension bound. There is no need to sum over the other components of the fiber.

For the direction bound take instead the smallest arbitrary translate containing this projection of $Y$. It is contained in the selected component, so (5) still applies. Its existence follows from the saturated lattice of characters constant on an irreducible variety. Saturation holds since a regular function whose positive integral power is constant takes finitely many values. Irreducibility forces a single value. The fibers of a saturated character lattice are connected by Smith form.

Use one such translate for each optimum of $Q'$. Its full direction lattice is bounded as in Section 3 below. The number of translates is at most
\[
 \max_{0\le h\le au} B(a+l+h,\max(1,d)),
\]
using the complex torus bound of v27. If only the input equations matter, choose a basis among them in the space of polynomials of degree at most $d$. With $A=a+l$ and $h=\binom{A+d}A$, their coefficients require at most $h^2$ generators, so the field they generate has $u\le h^2$. Choosing this field gives bounds purely in $A,d$. Enlarging $F$ to include additional fixed coefficients can improve $t_F$ and that field's $u$ must then be allowed in the bound.

For a graph in $V\subset\mathbb C^a\times T^a\times\mathbb C^b$ of dimension at most $D$, include the $z,x$ coordinates among the auxiliary torus coordinates. Each affine coordinate can be shifted by 0 or 1 to make it nonzero on a common nonempty open part, and identities extend to the connected domain. Now $m_*=m=\max\operatorname{rank}d(z,x)$ and $t_F=0$. Taking the union of the at most $2^{a+b}$ lists gives one finite list of actual translates of codimension at least $a+m-D$ for each required rank. More precisely, filter the fixed list by that threshold after the rank is specified. There is no period choice in the list of multiplicative translates. On taking logarithms a row determines its affine constant only modulo $\theta\mathbb Z$.

If the logarithms are real, each character $w^n=c$ gives the unique real affine equation $n\cdot z=\log|c|$ on the tuple. For a strip $\|\operatorname{Im}z\|_\infty\le H$, take the principal argument of $c$. The admissible period coefficients lie in an interval of length at most $a\|n\|_\infty H/\pi$. Enumerating them for every row therefore gives a finite list of affine spaces with a primitive recursive count in the preceding parameters and $\lceil H\rceil$. The rational direction bound is unchanged. Without a strip there is an obstruction in Section 6.

## 3. Bounding the full direction lattice

Let $S\subset T^A$ be irreducible of degree $D\ge1$ and dimension $s$, with coordinates $W_i$. Define
\[
 L(S)=\{n\in\mathbb Z^A:W^n\text{ is constant on }S\},\qquad
 q(S)=A-\operatorname{rank}L(S).
\]
For any coordinate projection it suffices to set the omitted exponents equal to zero. We give a direct bound for $L(S)$ using the orders in lines 1874–1914. The argument works over arbitrary complex coefficients.

Choose a countable algebraically closed subfield $k\subset\mathbb C$ over which $S$ and its equations are defined. The equations of its ideal can be taken from a finite generating family. The coordinate field $k(S)$ and its scalar extension have the same algebraic independence of coordinate subtuples, by the degree-space calculation at lines 8637–8655. A monomial constant after scalar extension is already constant over $k$, for instance by evaluation at a $k$-point. This descent permits the choice of complex numbers algebraically independent over the base field in the order construction.

For $s=0$ we have $L(S)=\mathbb Z^A$. Otherwise fix a transcendence basis $T$ of $s$ coordinates. Every remaining $W_i$ has a nonzero equation of total degree at most $D$ in $(T,W_i)$. In fact the proof at lines 7997–8018 gives a nonzero equation of this degree for a general linear projection to $s+1$ coordinates. Take a sequence of such matrices converging to the specific coordinate projection, normalize the coefficient vectors to norm one and pass to a convergent subsequence. The limit has norm one, and evaluating at each point of the variety gives zero by continuity. The existence of this relation descends to $k$ by linear algebra. Independence of $T$ forces positive degree in $W_i$. After removing any monomial factor of $W_i$, the leading and constant coefficients in $W_i$ are nonzero.

Hence $[k(S):k(T)]\le D^{A-s}$. For each irreducible polynomial of $k[T]$ and for the order at infinity given by negative total degree, one can take all extensions of the corresponding order by the branch construction of lines 1883–1897. A primitive element is separable. At a finite divisor choose the other variables algebraically independent over $k$ and the remaining variable equal to a simple root plus a parameter. At infinity use independent complex constants divided by the parameter. The resulting maps of $k(T)$ into meromorphic germs realize the chosen order and are injective. After shrinking around the puncture, the nonzero discriminant is nonvanishing off zero, and a cycle of branches becomes single valued upon taking the corresponding root of the parameter. Polynomial growth of the roots at the puncture gives meromorphic extensions. The order on $k(T)$ is multiplied by the cycle length, at most $D^{A-s}$.

The least term order in a vanishing polynomial must occur at least twice. Applying this to the degree $D$ equation bounds each entry of the row $(\operatorname{ord}W_i)_i$ by $2D^{A-s+1}$, also for basis coordinates. Every such row annihilates $L(S)$. Conversely, if all the rows annihilate $n$, then every conjugate branch of $W^n$ has order zero at every such place. The coefficients of its characteristic polynomial over $k(T)$ have no poles at the finite divisors or at infinity, by the elementary symmetric functions. Unique factorization and the degree order at infinity make them constant. Thus $W^n$ is constant, since $k$ is algebraically closed. Select at most $A$ rationally independent rows spanning the same row space. They give a bounded integer matrix whose integral kernel is precisely $L(S)$.

For $p$ retained coordinates, take the corresponding $p$ columns of that matrix. If their rank is $b$, the pivot determinant construction of lines 8682–8692 gives $p-b$ independent kernel rows of norm at most $(b+1)!(2D^{A-s+1})^{b+1}$. The triangular basis bound at lines 7078–7085 gives an integral basis of the full kernel with a primitive recursive entry bound. This argument applies directly to the full $Y$ in Section 2, using its degree bound from the complex torus theorem. No estimate of the torsion orders of $Y$ is required.

There is also a degree bound for weakly optimal subvarieties. Define weak defect by $\delta_w(S)=q(S)-\dim S$ and use the strict inequality for proper enlargements as in the definition of optimality. If $P$ is weakly optimal in $Q$ and $p\in P$, then $p^{-1}P$ is optimal in $p^{-1}Q$. Every enlargement in this translated problem contains the identity, so its constant characters take value one. Degrees are unchanged under this diagonal linear transformation. Consequently the complex torus theorem bounds the degree of each weak optimum individually, and the preceding calculation bounds its full direction lattice. There can be infinitely many weak optima. For instance, on an irreducible curve of positive weak defect every point is weakly optimal. This observation alone would not have supplied a finite list of translating points in Section 2.

### An alternative proof using only the universal family

One can avoid the valuation argument for weakly optimal directions. The following proof also produces an explicit universal list from the arithmetic torus algorithm of lines 8313–8367. Let $Q\subset T^A$ be given in degree at most $d$, put $u=\binom{A+d}{A}^2$, and use the family $X_b$ and $R_N$ of lines 8471–8492 with $N=u+A+1$. Fix $X_b=Q$ and a weakly optimal $P\subset Q$. Enlarge $\{b\}\times P^N$ to an arithmetic optimum $Y$ of $R_N$ of no greater defect. Then
\[
 \delta(Y)\le N\delta_w(P)+u+A.
\]
Indeed the contribution of the $N$ independent blocks to the multiplicative rank modulo constants is $Nq(P)$. All remaining constant values are products of the $u$ parameters and values of the same lattice $L(P)$, of rank at most $A$. Thus only one copy of the constants is charged.

Let $Y_i$ be the closure of the projection to the parameters and the first $i$ blocks. Define $d_i=\dim Y_i-\dim Y_{i-1}$ and $\Delta_i=r(Y_i)-r(Y_{i-1})$. Over a point of $\{b\}\times P^{i-1}$ choose a component $C_i$ of the corresponding fiber of $Y_i$ containing $P$. It lies in $Q$ and $\dim C_i\ge d_i$ by lines 8453–8465. Projection of $\Lambda(Y_i)$ to its last block gives a sublattice of $L(C_i)$ of rank $A-\Delta_i$, by taking the kernel of that projection. In particular
\[
 \Delta_i-d_i\ \ge\ q(C_i)-\dim C_i\ \ge\ \delta_w(P).
\]
The last inequality is strict if $C_i\ne P$. Since $\delta(Y_0)\ge0$ and $N>u+A$, telescoping forces equality for some $i$. For that index $C_i=P$ and $\Delta_i=q(P)$. The saturation of the last-block projection of $\Lambda(Y_i)$ is therefore exactly $L(P)$. Here $\Lambda(Y_i)$ is obtained by setting the last $N-i$ blocks of $\Lambda(Y)$ equal to zero. The bounded minors and triangular basis arguments above give primitive recursive bounds under both operations, with one finite list formed over the arithmetic optima $Y$ and indices $i$. The list of directions is independent of all complex coefficients.

Finally, every arithmetic optimum is weakly optimal. For $S\subset Z$ the group of constant-character values on $Z$ embeds in the group on $S$ by restriction, so $r(Z)-q(Z)\le r(S)-q(S)$ by taking rational ranks modulo torsion. Hence a strict increase of $\delta$ implies a strict increase of $\delta_w$. The alternative proof therefore also applies to the optima used in Section 2.

## 4. Torsion cosets and the incidence loss

Put $k=\overline{\mathbb Q}$, $\beta=(w,v)$, and
\[
 s=\operatorname{trdeg}_k k(\beta),\qquad
 t_0=\operatorname{trdeg}_{k(\beta)}k(\beta,\theta,z,x).
\]
Let $P_0$ be the $k$-locus of $\beta$, viewed over $\mathbb C$. For arbitrary complex $Q$ as in Section 2 let $D$ be a largest-dimensional irreducible component of $P_0\cap Q$ containing the entire image of $\beta$, and let $\sigma_Q=s-\dim D$. Such a component exists by the identity principle. The coefficients of $Q$ need no arithmetic bounds here.

Every integer monomial identity on the image of $\beta$ holds on $P_0$, hence on $D$. The reverse implication follows from containment. Thus the lattices agree before and after projection onto $w$, and
\[
 \delta(D)=\delta(P_0)+\sigma_Q .
\]
If $F$ is algebraically closed and contains defining coefficients of $Q$, the $F$-locus $P_F$ is an irreducible subset of $P_0\cap Q$ containing the image, with the same lattices. In particular
\[
 0\le\sigma_Q\le s-\dim P_F
   \le \operatorname{trdeg}_k F .
\]
When $F$ has finite transcendence degree, the last inequality follows by computing the transcendence degree of $F(\beta)$ in two ways. The projection onto the $z$ entries of the integral identities on $(\theta,z)$ is bijective onto the multiplicative lattice of $w$, by connectedness and the kernel of the exponential. Thus $1+r(\pi P_0)+m_*\le s+t_0$, by lines 6748–6779 applied with $(x,v)$.

For any irreducible enlargement $Y\supset D$ in $Q$ of no greater defect, lines 8392–8401 now give
\[
 r(\pi Y)\le\dim Y-\dim D+r(\pi D)
             \le\rho+t_0+\sigma_Q-1-m_* .
\]
Use a maximal-dimensional such enlargement and list the smallest torsion cosets of the projections of all optima of $Q$. This proves the bound
\[
             \operatorname{codim} C\ge a+1+m_*-\rho-t_0-\sigma_Q \tag{6}
\]
with one list of length at most $B(a+l,d)$. The lattice-entry bound in lines 8676–8696 uses arithmetic heights. A degree-only statement gives no analogous bound for these torsion relation lattices.

The argument allows local improvements. For any irreducible $D$ between the image and $P_0\cap Q$, one may use the largest dimension $\rho_D$ of a component of $Q$ containing $D$ and the loss $s-\dim D$. In particular one can minimize $\rho_D+s-\dim D$ over all the eligible components of $P_0\cap Q$, using the same list. This handles reducible sets with different component dimensions. It uses containment of the entire image in the chosen component.

For a complex graph variety $V$ of dimension at most $D_0$ put $\sigma_V$ equal to the corresponding incidence loss for the entire tuple $(z,e^z,x)$. Shifting the $z,x$ coordinates by 0 or 1 and restricting to a nonempty open torus patch preserves dimension and all the rational loci involved. The full image lies in the original maximal component and its intersection with that patch is nonempty. Hence there is no extra loss from the shifts. For
\[
                       j=a+m-D_0-\sigma_V>0
\]
one obtains the two alternatives at lines 8793–8799 with this value of $j$. Indeed $t_0\le1$ and if $\theta$ lies in the rational span of $z$ then $t_0=0$, giving the torsion-coset alternative with codimension at least $j+1$. Otherwise all the period coefficients of the listed character relations on these logarithms vanish. Their common kernel is a homogeneous rational linear space of codimension at least $j$. The same list gives the extra unit whenever $\theta$ is algebraic over $k(z,w,x)$. Neither the alternative nor the shift has to be chosen point by point on the manifold.

## 5. Fixed multiplicative projection and one fiber

Take the notation of lines 8829–8890. In particular $M$ is a rational affine space, $w=\exp(\theta y)$, $\beta=(w,\theta w)$, and $Q$ is contained in the $k$-locus of $E(M)$. Let $V\subseteq M\times Q$ be algebraic over arbitrary complex coefficients. Suppose a connected complex manifold of dimension $m$ lies on the graph in $V$, and **at one of its points** every component of the fiber of $V\to Q$ through that point has dimension at most $f$. Neither dominance nor an open set of such points is needed in the following estimate.

Write $s=\operatorname{trdeg}_k k(\beta)$ and $t_0=\operatorname{trdeg}_{k(\beta)} k(\beta,y)$. These agree with the parameters in Section 4 for $z=\theta y$ and $x$ empty, since $\theta$ is a ratio of the multiplicative coordinates. The rank $m_*$ equals $m$ by the graph parametrization. Let $J$ be a largest-dimensional component of the full $k$-locus of $(\beta,y)$ intersected with $V$ containing the graph image. Set
\[
 \sigma_{\rm full}=s+t_0-\dim J .
\]
The closure of the projection of $J$ into $Q$ lies in $P_0(\beta)\cap Q$, is irreducible, and contains the entire image of $\beta$. Its dimension is at most $s-\sigma_Q$. By the special-fiber inequality of lines 8453–8465 applied to $J$ and this closed projection, at the specified point every component of the fiber of $J$ through the point has dimension at least $\dim J-(s-\sigma_Q)$. Each is contained in a component of the fiber of $V$ through that point. Thus
\[
 \sigma_Q+t_0\le \sigma_{\rm full}+f .
\]
The very same list in (6) contains a torsion coset of dimension at most
\[
                       \rho+f+\sigma_{\rm full}-1-m . \tag{7}
\]
All these cosets are contained in $\exp(\theta M)$, itself a torsion coset containing the projection of $Q$. The list depends on $Q$ and the projection only. In particular the equations of $V$ may vary arbitrarily. If $V$ is defined over $k$ then $\sigma_{\rm full}=0$ and $f=\dim V-\rho$ recovers the numerical conclusion of v27.

For comparison let $F$ be any algebraically closed coefficient field for both $Q$ and $V$. Set $s_F=\operatorname{trdeg}_F F(\beta)$ and $t_F=\operatorname{trdeg}_{F(\beta)} F(\beta,y)$. Projection of the full $F$-locus has closure the $F$-locus of $\beta$ by elimination, or by restricting its ideal. Applying the same special-fiber argument to these two loci gives $t_F\le f$. The tower law gives
\[
 \sigma_{\rm full}\ \le\
 (s-s_F)+(t_0-t_F)
 = \operatorname{trdeg}_k k(\beta,y)-\operatorname{trdeg}_F F(\beta,y)
 \le \operatorname{trdeg}_k F .
\]
Thus the horizontal and vertical contributions add, with shared coefficient information counted only once. Replacing the field loss by the actual incidence loss can strictly improve the bound. These arguments require no choice of a generic point over $F$ and work at singular fibers.

For the general translates of Section 2 one can first replace $Q$ by $Q_\theta=Q\cap\{v=\theta w\}$. Let $\rho_\theta=\dim Q_\theta$, ignoring the vacuous empty case. With $F$ fixed of finite transcendence degree and all $V$ defined over $F$, the same list for $Q_\theta,F(\theta)$ works for all the intersections and gives
\[
                         \dim C\le\rho_\theta+f-m . \tag{8}
\]
This bound follows from (4), using $t_F\le f$ and $\theta\in F(\beta)$. With arbitrary $V$, replace $f$ by $f$ plus the incidence loss of the full $F(\theta)$-locus intersected with $V$, using its algebraic closure as coefficient field. The preceding proof gives exactly this assertion, since the $F(\theta)$-locus of $\beta$ lies in $Q_\theta$. If $\theta$ is transcendental over a field of definition of $Q$, then $\rho_\theta\le\rho-1$. Indeed a component contained in $v=\theta w$ would have a point over the algebraic closure of that field, forcing $\theta$ to be algebraic there. The other components drop dimension under the intersection.

For a pointwise rank statement one may similarly use each chart in lines 8730–8762 specialized at $U=\theta$. A chart of dimension $d'$ with restricted rank $h'$ has a graph through the point of dimension $d'-h'$. Its component specialized at $U=\theta$ has dimension at most $d'$, and at most $d'-1$ if $U$ is nonconstant there before specialization. Formula (4) with the other graph coordinates in auxiliary slots gives codimension at least $a-h_p$, with one additional unit in the latter case. A finite union of the chart and shift lists suffices. Starting from equations of bounded degree, retain a basis of their span chosen from the equations. This preserves the differential spans at every point. Pivots, minors, chart derivatives and their orders come from bounded finite lists by lines 6697–6726 and 8730–8752. The number of rank increases is bounded by the ambient dimension. Consequently the number and direction bounds are primitive recursive in dimension and input degree. For $U=\theta$ as the sole equation the full graph occurs and $h_p=a$, so the extra unit cannot be imposed without a hypothesis.

## 6. Sharpness and the quantifiers

**Horizontal and vertical losses can both be needed.** Take $a=2$, $M=\mathbb C^2$, $c=\sqrt 2$, $\alpha=\exp(c\theta)$, and
\[
 Q=\{(u,2,\theta u,2\theta):u\in T\},\qquad
 V=\{(c,\log 2/\theta)\}\times Q .
\]
This has $\rho=\dim V=1$ and $f=0$. The graph point has $w=(\alpha,2)$. There is no multiplicative relation, by absolute values and irrationality of $c$. The point inequality for $\theta,c\theta,\log 2$ gives algebraic independence of $\theta,\alpha,\log 2$ over $k$, since the three logarithms are rationally independent and their exponentials are $1,\alpha,2$. Over $F=\operatorname{acl}_{\mathbb C}k(\theta,\log 2)$ the locus of $\beta$ has dimension one, compared with two over $k$. The relative degree of transcendence of $y$ over $\beta$ drops from one to zero. Both the horizontal incidence loss and the vertical contribution are one, and $\sigma_{\rm full}=2$. Bound (7) gives exactly dimension two. Omitting either unit would force a proper torsion coset.

For a positive-dimensional example append a free coordinate $y_3$ and append a free $w_3\in T$ to the multiplicative parameter in $Q$, with the corresponding second-block coordinate $\theta w_3$. On the graph $w_3=\exp(\theta y_3)$. The two new functions $y_3,\exp(\theta y_3)$ are algebraically independent over $\mathbb C$, by growth along $y_3=-it$ for positive real $t$. The graph is connected, $m$ increases by one, $a$ increases by one, $\rho$ increases by one, and $f$ increases by one. Both unit losses persist. The smallest torsion coset is again the full torus, now of dimension three.

**The actual incidence loss can be smaller than the field loss.** Let $a=1$, $M=\mathbb C$, $Q=T^2$ and $V=\{c,\alpha\}\times Q$, with $c,\alpha$ as above. At the graph point $y=c$, the whole $k$-locus is contained in the first component of $V$. The full incidence loss is zero. The field $F=\operatorname{acl}_{\mathbb C}k(\alpha)$ has full field loss one, since $\alpha$ is a coordinate of the graph point and is transcendental.

**Codimension and the type of coset.** In two logarithmic coordinates take $V=\{z_1=1,w_1=e\}$, leaving $(z_2,w_2)$ free. The graph has $m=1$ and the algebraic set has dimension two. Its multiplicative image is exactly $\{e\}\times T$. Formula (4) is sharp at codimension one. No proper torsion coset contains this image, and the incidence loss in the arithmetic alternatives is one. Separately, the point $(-1,1)$ in $T^2$ satisfies two independent equations $w_1^2=w_2=1$. The only connected subgroup of codimension two is the identity. Keeping the component of the character kernel containing the image is essential.

**Derivative rank.** In (6) take $a=l=1$, $z=0$, $x$ empty, $v=e^t$, and $Q=\{1\}\times T$. Then $t_0=1$, $m=0$ and $m_*=1$. The rank using $v$ gives the exact codimension one, while using $m$ gives zero.

**One list and individual choices.** A connected complex manifold has a single choice of coset for the whole image. Neither connectedness of a reducible analytic set nor a common input $V$ implies a single proper coset for all branches. For the union
\[
 \{z_1=0,w_1=1\}\ \cup\ \{z_2=0,w_2=1\}
 \ \subset\mathbb C^2\times T^2
\]
the graph branches meet and each has excess one. The two coordinate subtori together lie in no proper translate. A separate issue arises on lifting to logarithms. Take $a=3$, $V=\{w=(1,1,1),\ z_1z_3=z_2^2\}$, of dimension two. All the points $z=\theta(n,n^2,n^3)$ for positive integers $n$ lie on this graph and have excess one. Each proper affine hyperplane contains at most three of these points by the polynomial root bound. A finite list of affine logarithmic spaces cannot replace the multiplicative alternative, even with complex affine constants. Taking a product with a free logarithm and its exponential gives the same obstruction for positive-dimensional graph pieces.

**Dependence on the input and field.** The entries of arithmetic relation lattices can be unbounded at degree one, even for real logarithms. Let $N$ be a positive integer and impose $w_1=2$, $w_2=2^N$, $z_2=Nz_1$ in two coordinates. The real graph solution has excess one and the primitive homogeneous row is $(N,-1)$ up to sign. The input has degree one. For the new translate theorem, the field in (4) must be fixed. On the irreducible curve $w_1+w_2=1$ in $T^2$, for each point choose logarithms and let the coefficient field contain those logarithms. Then $t_F=0$ at that point, and (4) would require a proper translate. No finite list works simultaneously for all such fields. Indeed the curve would lie in one proper translate by irreducibility, whereas $t^i(1-t)^j$ is constant on it only for $i=j=0$. These fields need at most two additional generators.

**Uniformity over varying incidence equations.** The fiber correction in (7) also has independent content. For $a=3$, $M=\mathbb C^3$, $Q=\{(w,cw):w\in T^3,\ c\in T\}$, for each integer $N\ge2$ let $V_N$ be cut out by
\[
 y_1=Ny_2,\qquad y_3=N^2y_2,\qquad
 w_3-w_2^{N^2}=y_2(w_1-w_2^N).
\]
Solving for $y_1,y_3,w_3$ gives a smooth irreducible open subset of $\mathbb C\times T^3$ with coordinates $(y_2,w_1,w_2,c)$. The map to $Q$ is dominant and generically one-to-one. The graph has $y=(Nu,u,N^2u)$ and fills the subtorus $(r^N,r,r^{N^2})$ of the first multiplicative block. The fiber dimension there is one. Using the generic fiber dimension zero would require a list for $Q$ of cosets of dimension at most two covering these images for all $N$. Any one proper translate containing such an image contains the identity and has a nonzero row $b$ with $b_3N^2+b_1N+b_2=0$. Only finitely many $N$ are possible for a finite list. The actual $f=1$ in (7) allows the ambient torus.

## 7. Checks on the original uniform arguments

The special-fiber calculation at lines 8403–8465 concerns every component of a nonempty fiber. In the lower bound for the growth of the local quotient, a multiplier outside the chosen maximal ideal cannot have all its polynomial entries in $\mathfrak n^{j_0}$, because it would belong to $\mathfrak n A$. The degree filtration therefore gives the asserted denominator-independent lower bound. For a finite projection of the target, the chosen fiber is one of finitely many disjoint closed fibers, preserving its components. The general slice can isolate a point on the chosen component away from the other components, by the degree statement at lines 7971–7989. This reasoning remains valid at a singular base point.

In the common-section argument at lines 8469–8589, the degree bound is on the projected closures of the universal optima. A general complementary slice avoids the smaller-dimensional complement of the constructible image, so its point count is controlled by the stated polynomial formula. Specializing the defining equations at the preceding point and then bounding **all** components of that fiber avoids any assumption of generic flatness. The stronger generic choices over the countable field containing all equations of the finite sublist are justified by irreducibility of each factor and analytic continuation on a smooth patch. They give both lattice equalities used in the telescoping proof. In particular $\Delta_i(P)=r(\{z_{i-1}\}\times Y_i)-r(\{z_{i-1}\})$. Applying the projection inequality first to retain preceding coordinates and then to retain the last block gives exactly the sign in lines 8574–8576. Strict optimality pays one unit at every successful step, and $\dim V_0\le t$ gives the contradiction at $m=t+1$. A common section for each finite sublist suffices, because the degree bound is independent of that sublist. Open restrictions preserve the relevant inclusions and closures.

In lines 8609–8697 arithmeticity enters through the containment of the arithmetic locus in $Q$ and the lattice norm bound. The order of quantifiers is preserved in (6) by using an optimum of the original $Q$, even though the component $D$ varies with the tuple. In lines 8701–8774 the rank argument selects a smooth chart before applying the graph inequality. Locally constant differential rank yields a local level manifold for the logarithmic primitives. The resulting pointwise claim need not give a common relation on every original branch. The same chart procedure underlies the complex-coefficient rank variant in Section 5. At lines 8787–8821 a nonzero period coefficient puts $\theta$ in the rational span of $z$ and forces $t_0=0$. Otherwise every relation row gives a homogeneous identity on the connected domain. This dichotomy holds for tuples of functions as well as for points.

Finally, in lines 8829–8890 the rational direction space of $M$ is carried to a coordinate space by a unimodular transformation using saturation of its integral annihilator. The first multiplicative block is therefore a torsion coset. The second block has a common multiplier and $\theta$ is transcendental, giving the asserted arithmetic closure by density of algebraic points of the first coset. The countable avoidance argument there is valid over $\overline{\mathbb Q}$. Section 5 gives a direct alternative using the special-fiber inequality. I found no outstanding mathematical gap in these implications under the stated inputs.
