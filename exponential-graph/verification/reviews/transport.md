# Transport, windows and simultaneous selection in Primitive Recursive Schanuel

This review concerns **v24**, SHA-256 of the TeX source
`a51e939c387d7a4add471e0615fb489edb179db3ef558cca7138f85a13e10cac`.
All line numbers refer to that source.

I checked T3–T6 (21345–21794) and C5 (25157–25967), including their uses of T0–T2, Y1–Y3, L5–L7, the price and disk assertions of B1–B3, and the quantitative inputs from C1–C4. I found **no further obstruction to this part of the proof** under the inputs stated there. The qualifications below matter. This check treats the underlying fixed-data lemmas, the geometry of G0–G8 and the local radius results of R0–R2 as inputs. It does not certify those results independently, replay a formal proof, or establish the final arithmetic theorem by itself.

## 1. Order of the limits

At fixed $k$ set $r=\log k$, $\rho=Nr$, $R=k\sqrt\rho$. The only common randomness required at a block length $B$ is the embedding tuple, its price draws at charge $B^{-1/2}$, and the phases. At replica number $n$ divide placements and prices by $\sqrt n$, using the price at the original placement scaled up by $\sqrt n$. The charge becomes $\lambda=(nB)^{-1/2}$. Log volumes, gaps and distances then divide by $\sqrt n$, and energies divide by $n$. In the price inequality a movement $g$ and a loss $m$ correspond to $\sqrt n\,g$ and $\sqrt n\,m$ before this division. This gives exactly the same bridge inequality at the new charge. It requires no homogeneity of an individual price (12069–12143, 20851–20867).

The order needed for the arithmetic probability is as follows.

1. Hold $k,n,B,h$ and the test fixed while the tensor power $p$ tends to infinity. In particular the common root degree, pole depth and number of flags are fixed in this limit.
2. Send the hub position $h$ to infinity at fixed $k,n,B$, after estimating the differences of prices by their weighted shortfalls. Integer positions suffice.
3. Pass to the block limit separately for each $n$. In this limit the window count $P$ has finite range at the fixed data. It may be fixed on a set in the ultrafilter. Terms such as $\lambda B_0$, with $B_0$ a fixed summable height offset, disappear **at this stage**.
4. Select one thermal system and arbitrarily large successful dyadic $n$ by the prefix argument. Form the grids, choose their common midpoint, and only then use the realization thresholds. For different pairs of disks the successful $n$ can be different.

For the geometric realization the centered data are doubled **before** choosing a fresh finite bottom. A noncentered approximation need not retain its accuracy after arbitrary tensor powers. A scalar center error $a$ repeated $q$ times can give $\sqrt q\,a$ in the rescaled distance. The construction in 19064–19124 and 20946–21004 avoids this. It also places all auxiliary comparisons on finitely many surfaces and nets before applying the matrices. None of these arguments extracts a bound on the block, replica or tensor-power limit.

## 2. T3 and the gate estimates

**Frames and inverses** (11373–11401, 18991–19030, 21347–21382, 25272–25323). The contragredient action is a representation, since $(gh)^{-\mathsf t}=g^{-\mathsf t}h^{-\mathsf t}$. For a frame $\sum f_g g$ the matrix on one replicated occurrence is $\sum f_g P_g^{\otimes nB}$. The inverse is the same construction on the group-algebra inverse. The triangle inequality gives a bound by $\sum|f_g|$ at infinity, and by $\max|f_g|$ entrywise at a finite place.

This distinction is necessary. For the regular representation of the group of order two, with idempotents $e_\pm=(1\pm g)/2$, the unit $e_++2e_-$ has augmentation one and norm two. Taking a tensor power of its **evaluated matrix** would give $\lambda\log\|\cdot\|=\sqrt{nB}\log 2$. Applying the group algebra to the replicated permutation representation keeps the norm at most two. T3 uses the latter operation, then multiplies over the occurrences at the fixed $k$. There is one Taylor index for the whole product.

On polynomials of degree less than $D$, multiplication by $F$ modulo $(z-p)^D$ is inverted by multiplication by $F^{-1}$ modulo the same ideal. Thus the two long operations are $J_1J_0^{-1}$ and $J_0J_1^{-1}$ even if intermediate lifts are on different components. The same normalized coordinate and the same lifts must be used on return. On a short operation the last Taylor read is back at the input coordinate while the frame remains the output frame. The two Cauchy losses in Y3 give $2K^2(96B_0^2\,2^{-C_1})^D$, with $K$ independent of $n,B$ at the fixed data. For normalized short charts one may use $B_0=4$. This applies to the two loops separately. The three triangular factors and signed exchange have determinant one, and their inverse uses the same short maps. No inversion of an approximate short map is needed. The original checkpoint vector and functional are the arithmetic data. Their translates are implemented by inverse travel, the original shear and return. Arithmetic fixedness of the translates is unnecessary.

**Coefficient losses** (20774–20838, 21386–21409, 25315–25401). For a given rank the order of the largest dyadic frame group is divisible by the orders at smaller levels. One common preliminary factorial and the product of these group orders over the ranks suffice. In particular $\log e\le4(v+1)^5(1+r)$ for the enlarged $v$. Each moving frame contributes a fixed pole allowance and an offset. Taking the local maximum of slopes over distinct calls and fixed shuttle vertices costs at most their sum. Adding exponents shifted by the respective pole allowances leaves the same local slope for a product, with one extra unit at infinity to sum the convolution. The logarithm of the geometric series over $i\ge0,j\in e^{-1}\mathbb Z_{\ge0}$ is at most $\log(8e)$ per factor. Even for arbitrarily many repetitions its total is independent of $B,n$ at the fixed $k$.

Differentiation is after the product. At primes outside $e$ the binomial coefficient $\binom jh$ is integral by continuity on $\mathbb Z_p$. At $p\mid e$ the denominator contributes at most $h\operatorname{ord}_p(e)+h/(p-1)\le2h\operatorname{ord}_p(e)$. The summed extra slope is at most $2\log e$. At infinity Cauchy on radius $1/2$ gives the bound in 25334–25337. For $h\le vD$ the increase $2vD+2$ in the pole allowance both pays for lowering the exponent by $h$ and leaves at least $vD$ for additional log losses proportional to $D$. Use $|j|\le j+2m_0$ with the constant part of $m_0$ charged to the offset. Powers of $1-w$ and translations of the polynomial coordinates have the stated binomial bounds. Mode sums use block operator norms, with no dimension of the label register multiplying them.

Consequently the finite rule $2^{40}(v+1)^{20}$ in 25361–25387 dominates the new coefficients from a step on at most $v$ operands. The unrestricted product over seed occurrences must be handled first as above. With $\eta_0\sqrt\rho\le\lambda D<2\eta_0\sqrt\rho$, the eventual bounds used below are $\limsup_B(\lambda/R)\log^+\|M^{\pm1}\|,\,\limsup_B(\lambda/R)\log^+\|U^{\pm1}\|\le2v\eta_0$ and $\lambda m_0\le3v\sqrt\rho$ for sufficiently large $B$. The latter allows integer rounding. Summability of the offsets is a fixed-field assertion. It does not supply a uniform height bound for frames.

**Uniformity before $n$** (21411–21440). The principal part $(z-p)^{-D}V$ at the input lift is fixed when taking a phase derivative in the normalized coordinate. At each other lift it is changed by a locally constant permutation. Hence every positive-order derivative has zero principal part there. At another puncture with coordinate $v^h=z-z_*(\tau)$ differentiating at fixed $z$ adds $-z_*'v^{1-h}\partial_v/h$, costing at most $h$ in pole order. The polynomial divided by $(z-p)^D$ still vanishes at infinity. For collisions of punctures from different calls, take the derivatives on the individual covers first, then pull them to the normalization at the chosen phase. The distinct sections in one call are provided by G3 and G5 (11350–11373, 11650–11677).

A **single** divisor of degree $O_k(1+m)$ bounds all coefficients of orders $1$ through $m$. Taking principal parts bounds the dimension by the degree plus the number of components. Multiplying by $(z-p)^D$ and taking the output jet is a common linear map. This gives a rank fraction $O_k((1+m)/D)$ for the sum of the images. Summing a separate dimension estimate for each derivative would spoil this calculation.

With $m=\lfloor cD\rfloor$, first clip the input, then choose $c$ for the rank fraction, then shrink the relative phase radius $q$. For $q\le1/2$ the norm of the retained Taylor sum is bounded by twice the Cauchy supremum, independently of the final shrinkage. The remainder in scaled logs has upper bound $\lambda D(C_k+c\log q)+o_B(1)$. The positive lower bound on $\lambda D$ is independent of $n$ here. Telescoping through a fixed product multiplies the norm bound by the fixed scale losses and adds rank fractions. Thus the relative change is $1+P_0+E_0$, where $P_0$ has the required small rank fraction and $E_0$ has arbitrarily negative scaled log norm. The singular value bound in 21415–21440 controls the first moment on the clipped interval, and bounded relative support controls the second moment there. Determinant one is needed for the reverse gap. The T1 fourth moments allow removal of the clipping uniformly. The argument applies along sequences of phases varying with $B$ and gives the net required before the successful $n$ is known.

## 3. T4 and C5 recovery

**Preparing the reading** (20869–20944, 21324–21343, 25184–25270). For a common quotient size $L_Q$, the two inequalities (T.1) give an error at most
\[
 \frac{20(16x+u\sqrt x)}{ul}+\frac{256x^2}{u}
\]
per quotient when distances agree within $20/l$. The choices $u=\lceil2^{20}(x+1)^3y\rceil$, $l=\lceil2^{22}(x+1)^3y\rceil$ make four times this bound less than $1/(4y)$, covering both quotients and division by $T=1/2$. The nested residue error has its own $1/(4y)$ allowance. The choice $A=\lceil2^{18}(x+1)l\rceil$ and $A^2$ placements costs at most $96x/A<1/(20l)$ across the two divisions. The successive mean is nonexpanding for a common perturbation of the retained input at each placement. Multiplying that perturbation by the number of placements would give an erroneous bound.

In the common cap of width one, a self-defect bound $\sigma$ gives at most $16v\sqrt\sigma$ for the tests in the split comparison by displacement and the reading speed. With $e=16v\sqrt\sigma\le1$ and $V=4v$, (N.1) at $q=\lceil e^{-1/4}\rceil$ costs at most $2^{42}(4v+1)e^{1/4}$. Adding the chord errors leaves room in $2^{52}v^3\sigma^{1/8}$. Busemann comparison cancels $T^2L_Q$ before taking a square root. A cyclic section has at most one borrow bit in each coordinate. Thus the per-occurrence allowance $2^{26}v^2\sigma^{1/16}+2U_*\sqrt{v/r}$ is sufficient. The tree bound already counts the occurrences.

**Diagonal** (18512–18562, 21444–21458, 25445–25466). The two quantities $a^2$ and $D_0^2$ agree up to the profile error by the central translation identity (14437–14438). The normalizing scalar for the bridge costs at most the larger positive log norm of the matrix and its inverse. Because the bridge is the identity on the external factor, it moves the bottom of the other factors by at most $8v\eta_0$ after normalization. This compares the two displacements at cost twice that amount. The tangent argument is made only at the checkpoint, where the short-loop error is exponentially small in $1/\lambda$.

Plain norm convergence at the origin would be insufficient. For $n=1$ let $V_B=1+B^{-1}E_{12}$ and $D_t=\operatorname{diag}(e^{-ta/\lambda},e^{ta/\lambda})$ with $a>0$. Then $\lambda\log\|D_t^{-1}V_BD_t\|\to2ta$ for every fixed $t>0$. This gives positive tangent displacement even though $V_B\to1$. For the actual loops the exponential bound supplies a fixed interval of zero leakage at the fixed data, as Y2 requires. Conjugating the small error through the long bridge before using that interval could invalidate the estimate.

For each Smith block the image contains all multiples of $2^{b_1}$. Conditional on the original external label and even on the discarded low pattern of the image, its retained upper labels are uniform. This remains true for a product of blocks and for the opposite sign. The retained readings therefore split as independent product coordinates. Fiberwise changes of complement can be absorbed into the zero-temperature legs. The two sectors contribute equal weights in squared distance. The Smith cost uses the number of **coordinates** times the worst valuation per block. One can include the number of real coordinates divided by $N$ in $v$ in 25404–25418. It is already bounded by the former occurrence and rank bounds after the enlargement by $Z_0$. This gives the stated discarded distance $2v^2\sqrt{\log 2/r}$ per reading and fits the squared loss $2^{12}v^5(\eta_0+1/\sqrt r)$. A valuation of the determinant of the entire sum used as a bound on each coordinate could introduce an unwanted extra factor $N$.

**Leakage** (19032–19199, 20192–20225, 21460–21507, 25467–25493). On each component of the product cover, projection to an individual compactified component is onto and unramified near the ports. The normalized hole cost is unchanged by pullback. Branching away from the holes is allowed by the finite-cover rule. The input coefficient $V_j$ becomes $r_p^{j-D}V_j$ in the normalized principal part. The output coefficient of order $i$ is multiplied by $r_q^{-i}$ before multiplying by $(z-p)^D$. For $|q-p|=1$ the two positive log costs are bounded by $D|\log r_p|$ and $D\log2+M|\log r_q|$. The extra divisor is fixed independently of $B,n,D$ by using a maximum within each frame and adding the pullbacks. For the auxiliary cover one sums the individual normalized energies. Replacing the individual puncture counts by the total count of moving punctures in every summand would lose the required multiplicity estimate.

The single-seed signal bound $kJ_{\rm sig}\le\sigma$ converts to raw energy at most $(T^2/2)\sigma kr$ per seed. The allowance $2v\sigma k\rho$ suffices after summing at most $vN$ occurrences and allowing realization error. The meromorphic inequality per **input** mode gives
\[
 \frac{\sqrt2}{R}\left(\frac{J_*}{2\pi\lambda D}
                   +64 C_1^2 C'' k\lambda D\right)
 \le 2^{10}v^4(2v\sigma/\eta_0+\eta_0).
\]
Here $C_1$ is the mode ratio and $C''$ the hole exponent included in $v$. The raw units agree because $J_*$ divides by $n$ and $\lambda$ divides by $\sqrt n$. Marked permutation steps are first tested with the actual markers. Replacing them by the external reading after recentering costs the stated displacement bound. Together with the two bridge steps, the three triangular block factors and equality of directed gaps, this fits $g=2^{20}v^8/W$ for the first absolute moments.

**Feasible errors** (18759–18792, 21509–21573, 25403–25559). Before the enlargement by $Z_0$, the sum of $a/Z_0$ is at most $2v^3/(1000v^4)<1/(10l)$. Then enlarge $v$ and take
\[
 W=2^{2^{v^{32}}},\qquad \eta_0=W^{-1},\qquad
 \sigma=W^{-8},\qquad r^{-1}\le\sigma.
\]
C4 at reciprocal tolerance $W^{16}$ allows the stated distance-to-defect and squared-distance changes with factors bounded by the tree and reading speeds. In particular $2v\sigma<\eta_0^2$. The fourth norms in Y2 are required between $o,E,Uo,UE$. Second norms suffice for the unknown geometric state and its image. Their bounds follow by the profile, product rule and isometry. With $M_1=2^{16}v^4$, the two difference-of-squares errors fit $2^{10}M_1^2g^{1/3}$ each.

For the last convexity substitution put $t=1/Z_0$. The potentially large terms cancel since $t(Z_0-1)^2=t(1-t)^2 Z_0^2$. The two error coefficients are $1-t$ and $(1-t)^2$, so there is no division of the errors by $t$. The resulting squared bound is $a^2/Z_0^2+2^{16}M_1^2g^{1/3}$. The extra distance over all leaves is at most $2^8vM_1g^{1/6}$, below $1/(100l)$ with the chosen $W$. The separation terms use $\sigma^{1/16}=W^{-1/2}$ and $r^{-1/2}\le W^{-4}$ and meet the same allowance.

The tail calculation uses convexity of the integrated calls for the mean of signed swaps. Charging a new chain step for every member of that mean would invalidate the cutoff. One swap uses at most nine links, giving $C_4=9^4M_1^4$ and one may use $C_5=100v^4$ for the mean squared distance. The two-link estimate $2T_b\le16C_4/b^2+2C_5/m$ follows by splitting the threshold in half. With $m=L=\lceil10^5(C_4+C_5+1)l^2\rceil$ and $b=\sqrt2 L$, the clipping distance is below $1/(10l)$. The whole spectator reference is retained in the comparison with the geometric disk. Only independently added anchors are cancelled from the swap argument (21543–21563). The remaining finite realization and mesh costs can be made less than $1/(100l)$ each at the fixed data. These estimates leave the stated $1/l$ for each of the three bounds in (T.7).

## 4. Windows, lattice expressions and scored volumes

**Triangular estimate** (21006–21258, 21582–21623, 25561–25578). Dyadic rounding gives $H_0k/(2\theta S)\le P\le2H_0k/(\theta S)$. Thus the middle window is available and $P$ can be large. The array comparison uses total gaps, then two averages of opposite monotone calls. At $p=P/2$ both ranges have at least $P/2$ windows, giving the factor two in squared distance. A bound for arbitrary projection to one window alone would allow a factor $P$.

In the triangular comparison the downward shift for the error uses $\mathcal N-j_{\max}$ on the entire window. When it pays $4LR$, the independent lower summand absorbs the error on **all** modes. One can adjoin the error as an independent output of zero limiting excess before imposing the zero constraints. Conditioning at total dimension scale and then dividing by the retained dimension is valid since $P$ is fixed in the block limit. Local diagonal rescaling cancels the window starting index and costs at most $b=2(C'+1)\theta$ in units of $R$. The exceptional fraction is bounded by $24L/H_0+1/P$, using $S/5-\log2\ge S/6$. The common triangular lower bound has volume at least that of the central presentation by subharmonicity under scaling the subdiagonals. The affine volume of the disk is harmonic by B3 (13281–13351). Telescoping and the two rescalings thus cost at most $bR$ in the mean plus $8LRf$ on the exceptional fraction $f$. Support has width at most $(4L+b)R$ for the relative variables. If $t=\epsilon^2/(10^5(L+1)^3)$, the choices give $b\le t$, $f\le2t$ and
\[
 \sqrt2\big(2b+\sqrt{(4L+b)(b+8Lf)}\big)<\epsilon.
\]
The formal two-circle estimate in T0 supplies the same comparison in the original scale $\sqrt n\,R$. Its normalized distance must be multiplied by $\sqrt2$ here.

**Wire replacements** (21262–21295, 21625–21659, 25580–25628). The visible labels, including doubled Taylor modes, have dimensions that are powers of two. The second index of size $e$ is added after the binary midpoint construction. Concatenating the lists once per leaf uses a common wire source. The auxiliary midpoint factors are centered, so $a$ placements divide their distance error by $\sqrt a$. With the enlarged data bound $v$, taking $\lceil(10vlM_1)^2\rceil$ placements costs at most $1/(10l)$ summed over the old leaves. Recompute $v$ for the resulting tree. With $M_2=2^{20}v^5$, $M=\lceil10vlM_2^2\rceil$ and $\omega=(100vl)^{-1}$, the accumulated clipping and interpolation errors are bounded by $vM_2^2/M$ and $\sqrt2v\omega$. The mesh includes zero and both endpoints. The approximation costs less than $1/l$ on each side. The root mean square error from the sampling array to the disk is at most $2/l$, and from the disk innovations to its center at most $2/l$. Applying (T.8) once to the combined comparison and adding the two reference errors gives $(4\sqrt2+2)/l<8/l$.

**Noncommuting matrices** (21661–21687, 25630–25678). With $d_0=e\mathcal N\dim G_b$, represent the independent variables as block columns of dimension $d_0$. Keep $\Pi_+$ and $\Pi_{\rm mid}$ as two full matrices. There is no scalar row per window. Before restoring the column gates the pivot system is block triangular with scalar diagonal blocks tensored with identities. The projected summands supply equation pivots from their own columns. The unprojected summand has independent equations and a surjective output on their kernel, hence it also supplies the total output pivots. Empty equation systems contribute zero volume. If $C_J$ denotes the selected matrix with column gates omitted and $V_j$ are the omitted gates, the restored **unscored** pivot is
\[
 C_J\,\operatorname{diag}(V_j).
\]
Apply $\operatorname{diag}(V_j^{-1})C_J^{-1}$ on the hub. In particular no step commutes a gate through a projection. The determinant correction is determined by the scalar diagonal minors because $|\det V_j|=1$. It is common to both tests at every block length. The real scores are restored as scalar column factors, leaving an identity wire on each unscored pivot. A shift pushed through a meet multiplies the affected equation rows as well, whose volume changes cancel in the stacked-row difference.

Fourier conjugation on the sample index sends the monomial $s^iw^j$ to the cyclic shift by $i$ and the diagonal of $b^{ej}$ on $b\in\mu_e$, besides its scalar monomial. It is done at the leaves. Resulting matrix products can retain their order. The Fourier roots of growing order do not need to be adjoined to the coefficient field. The sample and branch tags have log cost $O(\lambda k\log(e\mathcal N))$ at fixed input, tending to zero. This remains true after the fixed-$P$ conditioning. Multipliers of the normalized scored volumes are the scalar row counts, bounded by $v$.

**Thresholds** (21668–21679, 25655–25678). The earlier projections agree. The independent upper summand fills the later outputs even after setting earlier and middle outputs to zero. Hence the only difference is on the middle window, which has fraction $1/P$ of the rows. On $[-a,a]$, $a=2M$, the identity for the second moment follows by integrating $(X-t)_+$ pointwise and using $C_X(-a)=\mathbb E(X+a)$. Taking
\[
 h=\tau=(2^{14}(v+1)^4l^2)^{-1}
\]
with integer $v\ge M,l$ gives a mesh containing both endpoints. Scored errors $\tau R/P$ between the embeddings yield a call error at most $4v\tau+2h$ throughout the interval. The factor four counts the two stacked-row volumes for each of the two terms in (T.10). It follows that
\[
 |d_{\rm test}^2-(d'_{\rm test})^2|\le12a(4v\tau+2h)<l^{-2}.
\]
Taking square roots and adding $8/l$ twice costs less than $20/l$. Agreement at scale $\tau R$ alone would allow errors growing like $P\tau$. The same array, baseline, gates and windows must be used for all thresholds of a group. The estimates only require agreement of finite-block differences, with their common rational corrections cancelled.

## 5. Price comparison and numerical probability

**Field and packing** (1112–1135, 11870–11915, 12018–12066, 21689–21708). The fixed field contains $i$, the lifts and frame coefficients, $\sqrt2$ and $\mu_e$. Choose new independent square classes of positive primes avoiding the support of the quadratic subfields of this finite field. The resulting multiquadratic extension intersects it trivially, since each nontrivial subextension contains a quadratic subfield. The extension is Galois, so the two fields are linearly disjoint. Its degree can be taken between the packet count and twice that count, including degree one for a single packet. Assigning one lift index to each packet then gives disjoint places. The orientation is fixed by $i$. With the local weights of B1 the assigned mass is at least $\delta/(2V)$ before slope exclusions, where $\delta$ is the least packet mass **after** the preliminary reductions. In the convention of U each complex place in fact has twice the mass of one of its two embeddings. Summing local weights over all lifts of each old place preserves its weight.

**Geometric value** (21710–21715, 25710–25737). Use $d_*=qd_0$ here for the hub dimension. Gathering all cloud legs to $(R,0)$ leaves a wire of rank at most $d_*^p$. Its total contribution per copy, including the movement cost and subtracting $h\log d_*$, is bounded by
\[
 RV+\frac{(\lambda Vk)^2}{R}(\log d_0+V)\le4V^3R
\]
for large $B$, using $\lambda^2\log d_0\le V\rho$. In the opposite direction take balanced words on the $q$ pivots alone. The pivot identity contributes at least $h\log d_0$ per copy. The block word at the hub and the full word of flags at **every occupied cloud site**, including zero, make the word sum a direct sum there. Its extra gain is at least $h\log M_p$ before dividing by $p$, as the Gaussian width is at least the distance between a hub and a cloud site. Since $M_p\ge q^p/(p+1)^q$, the loss tends to zero per copy at each fixed $h$. Remembering the word only at the hub would fail even for two identical scalar columns with a one-dimensional cloud input. Their sum into different hub coordinates is still rank one and has zero geometric value in that example.

The scores and negative exponents add at most $VR$ and $V^2R$ respectively. Thus for $D_1=2^{10}V^5$ the bounds $|E_h|\le D_1R/8$ and $\lambda(Si+Ck|j|)/p\le D_1R$ at the maximizing indices have ample room. The second inequality is for sufficiently large $p$ at the given $h$. The negative pole allowance is counted twice when placing the absolute value on $j$. Movement of the hub gives monotone decrease of $E_h$ and a finite $E_\infty$.

**Upper and lower comparison** (21717–21765, 25739–25788). A complete word of flags at one cloud site suffices to project to multiplicities, by a norm-one coordinate projection. The tensor product of operator norm bounds and convolution give the stated $p b_\nu + a'_\nu(i+j+pm_0)$ bound. At infinity converting operator to Euclidean coefficient norm costs at most $(p/2)\log d_*$ before multiplying by $\lambda$. On the retained places $a'_\nu<S/2$. In the cutoff $\lambda(i+|j|)/p\le c_1R/S$, $c_1=64D_1$, the extra loss is at most
\[
 (1+a'_\nu)c_1R/S+\lambda a'_\nu m_0
 \le c_0(1+a'_\nu)R/S,\qquad c_0=4c_1,
\]
since $\lambda m_0\le V\sqrt\rho\le VR/S$. Beyond the cutoff half the radial penalty on positive indices survives the slope, and a further quarter absorbs all the remaining losses including the bounded negative range. At fixed data the sum inequality uses a positive parameter independent of $p$. Within the cutoff the number of terms is polynomial in $p$. Outside, the residual decay sums as two geometric series times a polynomial. These costs vanish after division by $p$.

For the lower bound keep all infinite places initially. Moving only the $d_0^p$-dimensional groups out by $g=\sqrt\rho$, then translating, costs at most $2gV$ per copy on the residual flags and block indices. The difference in the hub normalizations adds $2g\log(d_0/d_*)\le0$. Hence on a maximizing subsequence at $h+2g$,
\[
 m_p/p\le E_h-E_{h+2g}+2gV+o_p(1).
\]
The bridge gain in B1 is $(\lambda p/2)\log d_0$. Relative to the Frobenius upper bound the remaining cost per copy is $(\lambda/2)\log q\le\lambda V/2$. The dyadic correction is at most $(\log2)Vg/2$. Summing the nonnegative $\Delta_\nu$ with the original weights and bounding the finite norms by the same slopes therefore gives
\[
 \frac1p\sum_{\nu\mid\infty}n_\nu\mathbb E\Delta_\nu
 \le 2(E_h-E_{h+2g})+8Vg+\lambda B_0+
       (D_1+V)V RH/S+o_p(1).
\]
Restricting to the packet earlier could destroy the bridge gain. The weighted bound on the infinite-place shortfalls uses $\log F_\nu$ at finite places, so the upper estimate by $\log^+$ there is harmless.

At fixed input the selected frequencies $(i,ej)$ and the negative range are $O(p)$. On the $p^2$ by $p^2$ filter every nontrivial alias for large $p$ is upward by at least $p^2/e$ in an original exponent. The tail just estimated makes their total contribution vanish even for a very large fixed $e$. The $p^4$ samples cost $O(\log p)$ before division by $p$. A single scored pivot gives a finite pointwise lower bound at fixed data. With $L_{h,\nu}$ as in (T.13), coefficient extraction then bounds $L_{h,\nu}-\sup_{\mathcal T_1}V_h$ by the hub difference plus $\Delta_\nu/p+(c_0+D_1)(1+a'_\nu)R/S+o_p(1)$. The sign of the slope term in the lower estimate is favorable since $i+j+pm_0\ge0$. Fatou applies to the nonnegative shortfalls.

**Poisson and Markov** (21767–21778, 25788–25818). The complete branch index makes one turn in $w$ a permutation on both the cloud and hub. It commutes with the projections and the scored pivot reduction. Thus the price descends to the base. The corrected function $V_h+\lambda m_0\log|w|$ is bounded above near zero on the root cover. Comparing on an annulus and decreasing the extra positive log coefficient to zero gives the Poisson bound on the base. The correction costs $+\lambda m_0$ for moving one log radius. The two kernel lower bounds have product at least $1/9$. A comparison only on the root cover would instead use a radius ratio $\exp(-1/e)$ for root degree $e$ and would lose uniformity.

Letting $h$ grow removes $E_h-E_{h+2g}$. For the absolute difference add $L_{h,\nu}-E_h$ to $L_{h,\nu}-V_h$ before the second Fatou argument. Since $H\ge1$ and $\sum n_\nu a'_\nu\le VH$, the preceding constants fit
\[
 \sum_{\nu\ {\rm retained\ in\ packet}} n_\nu
       \mathbb E|\operatorname{vol}-E_\infty|
 \le 2^{30}V^{10}(g+\lambda B_0+RH/S).
\]
The weighted excluded mass is at most $2VH/S$. Divide by $R$ and the assigned mass. In the block limit $\lambda B_0/R$ vanishes and $g/R=1/k\le H/S$. Markov at $\tau R/(2P)$ contributes at most
\[
 2^{30}V^{10}\cdot\frac{2H}{S}\cdot
 \frac{2V}{\delta}\cdot\frac{2P}{\tau}
 \le 2^{34}V^{13}\frac{k^{1+\alpha'}}{\tau S^2}.
\]
Here $H\le\delta k^{\alpha'}$ and $P\le2V^2k/S$. The conditional excluded mass is at most $4V^2k^{\alpha'}/S$. Together these fit $2^{40}V^{14}k^{1+\alpha'}/(\tau S^2)$ per test and packet, including the half-tolerance needed to compare two embeddings through $E_\infty$. Neither the unrestricted degree of the lift field nor an inverse packet mass survives in this coefficient.

## 6. Joint success and size accounting

At each midpoint $V$ bounds both $1/\tau$ and the **total** test count including all packets, thresholds, quotient readings and scored terms (25680–25699). Including the $m$ midpoint candidates, the bound just obtained gives
\[
 2^{40}mV^{16}k^{-1/x}
\]
by $2\beta-1-\alpha'\ge1/x$. Taking $m\ge\max(V,w)$ with $w$ the C4 lower requirement at reciprocal accuracy $W^{16}$, the condition $r\ge2^{2^m}$ makes this less than $1/2$ and gives $m\le r^{1/4}$. This also pays the $1-\beta$ gap for the window count. Here $m$ counts midpoint candidates and is separate from the window length and the number of placements in clipping.

The quantifiers in 21784–21792 and 25864–25921 are essential. The bound is $\inf_i\lim_{\mathfrak u}\Pr(S_{i,B}=1)\ge1/2$ with $n=2^i$. This does not imply existence of a draw succeeding at all replica numbers. For example, one fair bit can make exactly the even indices succeed on one outcome and exactly the odd indices succeed on the other. The actual construction takes limits of the probabilities of finite prefixes. In the resulting law every union of success events over $i\ge j$ has probability at least $1/2$. Continuity from above gives unbounded successes with probability at least $1/2$. Exclude the countable union of zero-mass cylinders and fix one such sequence. Each finite prefix still has positive limiting probability when intersected with admissibility at the finite embedding tuple. Choosing a longest feasible prefix of length at most $B$ realizes every fixed prefix on a set in the ultrafilter. A finite partition fixes the embedding tuple there. No independence or uniform convergence in the replica number is needed.

For the cut argument the same reasoning is internal after the list is fixed by countable saturation. Finite satisfiability uses lists with parameters in the cut, and a maximum over such a list is attained at a member. The required amplitude is selected from the list by taking the minimum of its upper index and the rounded-down negative binary logs of the two lower requirements. These all exceed the cut by closure under exponentiation. The proof makes no estimate for arbitrary extraneous tests beyond the cut. In the finite argument the single amplitude $1/W$, finite threshold mesh and one full subdivision suffice. The bounds in C4 on the band, $C,C'$ and the speed exponents are forward bounds independent of the increased precision (24652–24680, 25135–25155). Thus choosing $W$ before the later arithmetic constants and taking $m$ afterwards creates no circular lower bound on $\eta_0$.

Finally, the eight groups of choices in 25924–25967 use elementary operations of C1, the stated bounded tree traversals and the C2 scalar-minor estimates. In particular the mesh expansion occurs after the leaf count is bounded. The unbounded multiplicity is handled by maxima of slopes and sums of normalized energies. The sweep over $m$ midpoints costs one explicit factor $m$ in probability. The block, phase-net, tensor-power and replica thresholds are excluded from the size traversal for the reasons above. Under the C1 loop accounting, even $b$ five-arrow applications per node give a six-arrow traversal, and the fixed group allowances with the additional C4 call and backward estimates fit the claimed $(2\uparrow^8)^{[b_2]}y$ requirement. This conclusion is limited to the C5 use of the earlier bounds. The choice of a final numerical constant for the tower algorithm also depends on other parts of the paper.
