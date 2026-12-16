# Simultaneous reduction of the jet tests

*Primitive Recursive Schanuel*, v26, TeX SHA-256
18B342ADFE0D81BE0DAF80080DD7069F810B6EB1C8BC9494EAD6EC8E82EF1161.

The following identities supplement the conditioning and transport
calculations at 2210–2288, 2295–2317, 2353–2454 and 2479–2548. They
give a single change of variables for all jet orders. The last identity
also tracks independent changes of path bases at the two ends of a
transport. These are checks on the use of the measurement rules
at 1014–1152.

## OJ1. A shear on the power template

At a fixed sheet point $b$ put $x=S-S(b)$,
$A_j=\mathbb C[x]/(x)^j$ for $1\le j\le m$ and $A_0=0$.
Use the Euclidean coefficient norm on the centered monomials.
The space $J_0\otimes\mathbb C$ of uncentered polynomials of degree
less than $m$ identifies bijectively with $A_m$ by translation.
All smaller jets are reductions $\pi_j:A_m\to A_j$. Each reduction
has a linear section of norm one by padding coefficients with zeros.
These sections need no multiplicative property.

For the additional variable $y$ on the power template put
$\tau=\log(y/\mu(S))$ with value zero at the center, as at
2277–2280. Write $\widetilde A_m=\mathbb C[x,\tau]/(x,\tau)^m$.
The uncentered monomials $M(S,y)$ of degree less than $m$ are a
basis of this jet space. In fact translation to centered $(S,y)$
is invertible, followed by the invertible change
$y=\mu(S)e^\tau$. Restrict to the relation lines. In the coordinates
of their primitive integral generators let $h$ denote the linear
combination of those monomials. The restricted row becomes
$$
 f'-\mu e^\tau f+\tau h
     = f'-\mu f+\tau(h-\mu g(\tau) f),\qquad
 g(\tau)=\sum_{i=0}^{m-1}\frac{\tau^i}{(i+1)!}.
$$
Here $f,f'$ are independent inputs in $A_m$ and are included in $\widetilde A_m$ as
polynomials independent of $\tau$. The displayed identity follows
from $\tau g(\tau)=e^\tau-1$ in this ring. The shear replacing
$h$ by $h-\mu g(\tau)f$ preserves $f,f'$ and is the identity on
the kernel of projection to those two entries.

For every $j$ the target splits orthogonally as
$\widetilde A_j=A_j\oplus\tau\widetilde A_{j-1}$, with
$\widetilde A_0=0$. On relation lines alone the image is the
second summand, with right inverse given by a coefficient shift
and padding. With the two unit inputs the image is the entire
target, using $f'$ for the first summand and setting $f=0$.
The projected kernel is therefore exactly $f'=\mu f$ in $A_j$.
This proves all the steps with one shear at the largest order.
The case $j=1$ uses a zero second summand. Variation of rank
across orders does not require choosing compatible pivot minors.

For a norm bound each monomial acts on the centered jet space
as a partial shift of norm at most one. Hence a multiplier has
operator norm at most its coefficient sum. In particular
$\|g(\tau)\|\le\exp(1)$ in multiplication norm. For
$\mu=2^e\prod_i S_i^{v_i}$, put $z_0=\max_i |v_i|$, using zero
for the empty maximum. The two multipliers $\mu^{\pm1}$ have
log norms bounded by
$$
 \log\dim A_m + |\log|\mu(b)||+
 m\left(\log(1+z_0+m)+\max_i\log^+\bigl(|S_i(b)|^{-1}\bigr)\right).
$$
Indeed expand each $(1+x_i/S_i(b))^{\pm v_i}$ and use
$|\binom{\pm v_i}{a}|\le(1+z_0+m)^a$ for $a<m$.
Together with the translation and change-of-jet-coordinate
estimates at 2373–2395 and 26379–26427 this gives the required
small log norm for the shear and its inverse. The relation
generators have a unit $y$ coordinate, so recovering their
scalar coordinates costs at most one in the original lattice
norm. The change in the opposite direction uses the stated
path and loop bounds.

## OJ2. A normal form for all exterior copies

Use the exterior matrices $C_\nu,L_\nu,D_*$ of 2295–2317,
acting on $A_m^N$. In this calculation $D_*$ and its inverse
multiply by the corresponding unit jets. For a single input
$f_\nu\in A_m^N$ introduce four independent output variables
$z_\nu=(a_\nu,b_\nu,c_\nu,d_\nu)$ in four copies of $A_m^N$.
The four power tests impose
$$
 a_\nu=D_*^{-1}f_\nu,\qquad b_\nu=D_* L_\nu a_\nu,\qquad
 c_\nu=D_*^{-1}C_\nu f_\nu,\qquad d_\nu=D_* L_\nu c_\nu .
$$
The output contributing to the final comparison is
$C_\nu b_\nu+d_\nu$. These are precisely four diagonal layers
for the two terms of the anticommutator. Duplicate inputs, the
integer linear expressions feeding the layers, and the final sum
can be imposed on the graph in 2412–2422. The independent variables
are retained as their own unit coordinates. Consequently the graph
is adapted by an integral shear with off-diagonal part the list
of those integer expressions. The same linear expressions act
after translating each copy from $J_0$ to $A_m$, since they act
only on the copy indices.

Write $f=(f_\nu)_\nu$ and $z=(z_\nu)_\nu$. Define operators
$$
 \begin{aligned}
 (Bf)_\nu&=(D_*^{-1}f_\nu,0,D_*^{-1}C_\nu f_\nu,0),\\
 (Lz)_\nu&=(0,D_*L_\nu a_\nu,0,D_*L_\nu c_\nu),\\
 Pz&=\sum_\nu(C_\nu b_\nu+d_\nu).
 \end{aligned}
$$
In particular $L^2=0$, so $H=1-L$ has inverse $1+L$.
Let $\Psi(Q)$ be the vector of the $N$ jets of
$Q(\Phi^{-1}\Phi(b))$ in the manuscript's branch marking.
The comparison and layer residuals on the graph together form
the operator
$$
 \mathcal M(Q,f,z)=(\Psi(Q)-Pz,\ Hz-Bf).
$$
Define the invertible changes
$$
 \mathcal U(Q,f,z)=(Q,f,Hz-Bf),\qquad
 \mathcal V(y,r)=(y+PH^{-1}r,r).
$$
Both the domain change and its inverse fix the first two
coordinates and preserve $Q=0$. Direct multiplication gives
$$
 \mathcal V\mathcal M\mathcal U^{-1}(Q,f,z)
  =(\Psi(Q)-PH^{-1}Bf,\ z)
  =\left(\Psi(Q)-\sum_\nu R_\nu f_\nu,\ z\right).
$$
For the second equality the coefficient on $f_\nu$ is
$C_\nu D_*L_\nu D_*^{-1}+D_*L_\nu D_*^{-1}C_\nu$.
In the subset basis, conjugation by $D_*$ multiplies creation
at $i$ by $\mu_i$. Contraction at $i$ anticommutes with every
other creation, and its anticommutator with creation at $i$
is the identity. This proves the equality over $A_m$, including
all the signs of the binary expansion.

All output operations are over $A_m$ and preserve the powers of
its maximal ideal. Hence the *same* $\mathcal U$ gives this
normal form at order $j$ with $\mathcal V$ reduced to $A_j$,
the final block now $\pi_j z$, and the first component the
$N$ copies of the comparison at order $j$. This applies to
the restriction $Q=0$ as well. The map $\Psi$ need only be
complex-linear on its coefficient space. No module structure
on $\mathcal W$ over the jet ring is assumed. With no defining
equations the auxiliary block is empty and the formula gives
the bare ambient comparison.

For a bound set
$$
 Z=1+\max\{\|D_*^{\pm1}\|,\ \max_\nu\|C_\nu\|,\
                          \max_\nu\|L_\nu\|\}
$$
and let $q$ be the number of defining equations. For nonempty
auxiliary blocks,
$\|B\|\le 2Z^2$, $\|L\|\le Z^2$, $\|P\|\le 2qZ$.
Indeed the first two use maxima on orthogonal blocks, and the
last sums only over the equations. These imply
$$
 \max\{\|\mathcal U^{\pm1}\|,\|\mathcal V^{\pm1}\|\}
          \le16(q+1)Z^4 .
$$
The same bound holds after reduction, by the norm-one sections.
By OJ1 the diagonal norms use just the largest multiplier norm
and the integer matrices have norm at most the signed binary
list length. Thus the estimate is independent of the number
of subsets used for replication. To solve on the image, apply
the reduced output change, use the single-copy inverses at
2397–2410 in orthogonal sum and pad the remaining target
coefficients. Apply $\mathcal U^{-1}$ to recover a solution.
This works for both restrictions in 2427–2444. The only
arithmetic minors needed are those before replication.

This suffices for a frame simultaneous in the flag index.
For the prescribed subspace $S$ and a kernel step
$F^j=\ker A_j'$, a class in the projected step, represented
orthogonally by $v$, has $A_j'v\in A_j'S$. Subtract the
solution in $S$ above to obtain a lift to $F^j$. Use this
lift on the orthogonal graded summand of index $j$ of the
projected flag. For every lower index that lift is already
in its kernel. The lifted higher summands together with the
restricted flag therefore span every step. The frame is
triangular with identity diagonal blocks in orthonormal
coordinates. Its inverse changes the sign of the off-diagonal
block. Summing estimates over the at most $m+1$ indices costs
no factor depending on $N$. In particular there is no
compatibility requirement on the chosen single-copy right
inverses for different orders.

## OJ3. Level markings, row orientation and the corrected comparison

At level $2^v$ let $r_i$ be the roots marked by the sheet
logarithms and $\zeta$ the root marked by the positive loop.
The root tuple $(\zeta^{u_i}r_i,\zeta^a)$ with odd $a$ corresponds to
the matrix
$$
 K=\begin{pmatrix}1_s&0\\u&a\end{pmatrix}.
$$
Indeed a positive loop multiplies a lifted endpoint by $\zeta$.
Transport of the $i$th path therefore adds $u_i$ loops and
transport of the loop multiplies it by $a$. Composition on
roots gives the lower row $(u+a u',aa')$ for the product with
a second matrix of row $u',a'$. On coefficient columns of
polynomials use $\rho(K)Q(Z)=Q(ZK)$ as at 2066–2071.
Thus $\rho(K)\rho(K')=\rho(KK')$. A fixed arithmetic row
is read at the destination by precomposing with the inverse
of the transported input matrix. This is valid on every
$j$-digit subband for $j\le v$, since multiplication by the
power of two at its upper endpoint identifies it with the
lattice modulo $2^j$.

There is a separate issue if a path basis chosen to agree
with a fourth root differs from the sheet basis. Write $B$
for its columns in the sheet basis. This change may be an
integral shear adding loops. The new comparison is $c'=cB$.
Even when $\Phi=c^{-1}\sigma$ is close to one,
$(c')^{-1}\sigma=B^{-1}\Phi$ may be far from one. The input
change used at 2232–2240, expressed in these new coordinates,
is the conjugate $B^{-1}\Phi(b)B$. Keeping $B$ locally constant
in the horizontal frame, the corrected argument is exactly
$$
 \sigma(S)^{-1}c(S)B\,B^{-1}\Phi(b)B
     =\Phi(S)^{-1}\Phi(b)B.
$$
Hence the evaluating row at the center is $e_*\rho(B)$.
The near-identity estimate survives conjugation, since the
path changes and their symmetric powers have subpower norm
and inverse norm at 2159–2171. In particular one can perform
the algebraic minor tests in the original sheet marking.
A right inverse for the changed input is obtained by the
inverse basis change on its values. The changed matrices
need no further averaging of their minors, even if $B$ varies
with the selected embedding.

For independent such bases $B_{\rm s},B_{\rm t}$ at the source and
destination, the packet-$i$ input transport at these digits
is $\rho(B_{\rm t}^{-1} g_i B_{\rm s})$. The source row
$e_i=e_*\rho(g_i)$ in the sheet marking therefore gives
$$
 e_i\rho(B_{\rm s})\,\rho(B_{\rm t}^{-1}g_iB_{\rm s})^{-1}
       =e_*\rho(B_{\rm t}).
$$
This is exactly the required evaluating row in destination
coordinates. The equality needs no simultaneous analytic
choice of fourth roots across embeddings. It also explains
why the high-precision correction and the algebraic minor
calculation can both be made in the manuscript's original
sheet branches while keeping all later field lifts of a
packet.
