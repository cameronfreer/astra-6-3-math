# Comparing central sizes across packets

This part concludes the proposed uniform input U of [the reduction](../early/one-step.md). We prove the arithmetic comparison stated at [L6](flags.md). Use the notation of [T1–T4](transport.md), the height estimate (T.4) there and the internal linear presentation calculus of [Z, §13.1](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L8680-L8869). Here $P$ will be a number of Fourier windows. Unlike a flag range, this number is allowed to exceed the cut.

## T5a. From the arithmetic expressions to a distance test

Fix a diagram, a quotient, positive integers $u,l,C'\in I$ used in T1 and (T.7), and $\epsilon=1/l$. We call these choices a group of tests. All choices in this section can be made uniformly over $\beta$ in the exponent interval and $0<\eta_0=2^{-j}\le1$, $j$ any internal nonnegative integer. The geometric comparison with a disk will only be used for suitable $\eta_0$, but the arithmetic tests are prescribed for all of them.

For large $B$ take the sample count $\mathcal N$ and the window length $m$ to be the dyadic roundings upward of
$$
             H_0R/(\lambda_B S),\qquad
             \theta R/(\lambda_B k)
$$
respectively, $H_0\in I$ a large integer and $\theta$ a small dyadic margin. Thus $P=\mathcal N/m\asymp H_0 k/(\theta S)$ is even and larger than every member of $I$, yet has only internally finitely many values at fixed $k,n$, and can be held fixed along the cloud ultrafilter. For an array of $\mathcal N$ equidistant samples on the $s$-circle take Fourier coordinates. For window $p$, $0\le p<P$, put the earlier outputs equal to zero and project the remaining output to the window, obtaining $I_p$. These are Z's innovations.

Use the internal array and window calculations in [M, lines 8427–8626](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/build/main.tex#L8427-L8626) and [Z, lines 10060–10089](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L10060-L10089). The arrays have polynomial length in $B$ at fixed internal data. Their squared distances are means of the squared entry distances, common tensor factors pass through the projections, and
$$
 \frac1P\sum_p d(I_p(E),I_p(E'))^2\le d(E,E')^2,\qquad
 d(I_{P/2}(E),D)^2\le\frac2P\sum_p d(I_p(E),D)^2
                                                        \tag{T.8}
$$
for the sample arrays under consideration and constant window target $D$. The first estimate uses the volume inequality along the coordinate flag at fixed $k,n$. The second uses opposite monotonicities of the two directed tail integrals. A cyclic shift by one window preserves the sample array (it is phase multiplication on the samples). Shifting the constraints for window $p+1$ back to window $p$ leaves one extra zero constraint on the last window. The resulting order makes the value of one tail integral at the middle bounded by its mean on the first half including the middle, and the other by its mean on the second half. In particular there is no outer summation of $P$ individual small errors.

For the disk $G$ in (T.7) use its order bounds by shifts $\pm LR$. In [M, lines 8648–8914](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/build/main.tex#L8648-L8914) the holomorphic presentation approximations to the disk are taken to arbitrary tolerance internally. The Fourier-conjugated output, with the $i$th coordinate rescaled by $z^{-i}$, differs from its lower triangular constant part by $z^{\mathcal N}$ times a holomorphic matrix with the stated upper bound. For windows ending at $j_{\max}$ the cyclic error can be absorbed into the independent lower summand on **all** outputs when
$$
       \lambda_B(\mathcal N-j_{\max})\min(u_1,u_2)\ge4LR ,
$$
where $u_1=S/5-\log2$ and $u_2=C'k-4S/5-\log2$ after rescaling the outer disk. Thus $\min(u_1,u_2)\ge S/6$ since $C'\ge1$ and the exponents have margin gaps. As in [Z, lines 10092–10124](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L10092-L10124), bounds on local rescaling and the exceptional fraction are
$$
 b=\lambda_B(m-1)\max(u_1,u_2)/R \le 2(C'+1)\theta,
 \qquad f\le 24L/H_0+1/P .
$$
The internal triangular comparison after taking the tolerance to zero gives the following bound on the increase of root mean square distance to the repeated center in passing from the inner circle to the windows on the sampling circle, in macroscopic units,
$$
               \sqrt2\left(2b+\sqrt{(4L+b)(b+8Lf)}\right).
$$
Indeed in raw units the triangular window after local diagonal rescaling is a common lower bound, on qualifying windows, with normalized log volume at least the central value by subharmonicity applied to scaling the subdiagonals. On the remaining fraction the lower bound loses at most $4LR$ by clipping. The mean log volume before rescaling is the central value by telescoping and harmonicity, up to an error tending to zero with the internal tolerance. Rescaling adds at most $bR/2$ to this mean for each array. Thus the sum of directed gaps has mean at most $(b+8Lf)R$. The displayed bound follows from the support bound $4L+b$ on the relative variable in units of $R$ and this mean gap bound. The two rescalings move the repeated center by at most $2b$ in the same units. Choose $\theta$ and $H_0$ by the two numerical inequalities to make this less than $\epsilon$, using $1/P=o_I(1)$. For example take both $2(C'+1)\theta$ and $24L/H_0$ below $\epsilon^2/(10^5(L+1)^3)$. All prescribed constants and their inverses are bounded in $I$. By (T.7) the resulting root mean square distance is at most $2\epsilon+o_I(1)$.

**Replacing templates by linear presentations.** Approximate $A(s,w)$ and $D_{\rm ref}$ to error $\epsilon$ each in macroscopic distance by lattice expressions $\mathcal A(s,w),\mathcal D$ on a common product $G_b$ of identity wires, with common origin factors allowed. The operations are joins, meets and raw shifts. We check the size bounds in [Z, lines 10126–10173](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L10126-L10173).

* The two endpoints of the apartment midpoint in [M, lines 8978–9017](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/build/main.tex#L8978-L9017) use permutations of wire products at temperatures of modulus at most four times the given amplitude. This works for a replicated alphabet of size at least four, which holds in the inner limit for a nontrivial wire. For example at amplitude $a_*$, use temperature lists $((0,4a_*),(0,4a_*))$ and $((2a_*,0),(0,2a_*))$. Their midpoint has lists $((a_*,2a_*),(0,3a_*))$. One factor carries the desired template and the other an auxiliary template. Label permutations on finite fields have rational permutation matrices. Concatenation of the temperature lists and subdivision at their common breakpoints use $I$-boundedly many groups. All bounds follow by counting the leaves in T4, using a single extra origin of matching size where required in the stabilized template construction. The bit count is $O_I(\rho)nB+o_B(B)$ at fixed $k,n$. The centered auxiliary state at a leaf has squared distance from the origin $O_I(1)$ by the wire and template formulas. Taking $a$ placements by successive geodesic means divides this squared error by $a$. Choose $a\in I$ using the worst bound and the number of leaves, accounting for less than $\epsilon/3$ of the error.
* The endpoints are now $VG_b$ with $|\det V|=1$. The matrices satisfy (T.3)–(T.4) with constants in the same classes, uniformly for $0<\eta_0\le1$. Clip to $[G_b[-MR],G_b[MR]]$ for an integer $M\in I$. Use the chain $G_b,O,VO,VG_b$ and the fourth moment estimate in T1, giving squared clipping error $\le O_I(1)/M^2$. Choose $M$ to spend less than $\epsilon/3$ distance error.
* For the fraction $a$ of the segment from $X$ to $Y$ in that interval use
$$
         \bigvee_{v\in\mathcal M}\big(X[av]\wedge Y[-(1-a)v]\big)
$$
on a mesh $\mathcal M$ of $[-2MR,2MR]$, then clip again. In the two-chain description the unmeshed maximum gives $a\xi$ at $v=\xi$ for relative variable $\xi$. Hence a mesh spacing $\omega R$ costs at most $\sqrt2\omega$ in macroscopic distance per operation. Use $\omega$ a margin smaller than $\epsilon$ divided by ten times the number of operations. Convexity and nonexpansion of clipping allow summing these errors. Numbers of operations and the expanded tree size stay in $I$, by finite products, powers and primitive recursion. These constructions can be made by fixed numerical rules for each given format. They preserve the phase continuity of T3 at fixed $k,n$.

On the $\mathcal A$ array include all $e$ branches of $w$ with equal weight as a second index. Use Fourier windows in $s$ only. Write $I_{\rm mid}$ for the middle innovation, $D_{\rm mid}$ for the corresponding repetition of $\mathcal D$, and $d_{\rm test}=d(I_{\rm mid},D_{\rm mid})$. Along phases converging in the cloud limit the array calculation still applies by T3. The array of $\mathcal A$ is within $2\epsilon+o_I(1)$ of the array of $G$ with common passive factors, by (T.7). By (T.8) the middle innovation differs from the repeated center by at most $4\sqrt2\epsilon+o_I(1)$. Including the reference and center errors gives
$$
         |d_{\rm test}-d_*|\le(4\sqrt2+2)\epsilon+o_I(1)
                                                        \tag{T.9}
$$
for every initial phase when (T.7) is available.

## T5b. Linear equations and volume differences

We give the arithmetic checks in [Z, lines 10205–10335](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L10205-L10335). Write $A_0$ for the sample array after Fourier change and $G_0,D_0$ for the repetitions of $G_b,\mathcal D$. With projections to the later and middle windows set
$$
  \mathcal U=A_0+\Pi_+G_0[MR],\qquad
  \mathcal U_t=\mathcal U+\Pi_{\rm mid}D_0[-tR].
$$
Here $t$ is the real threshold parameter for the volume test. We use rational $t$ with numerator and denominator in absolute value in $I$. Each sum has independent inputs. The term $\Pi_+G_0[MR]$ independently fills every later mode up to its allowed upper bound. Additivity of total log volumes over earlier, middle and later windows gives, after the internal limit of the difference in raw units,
$$
       v(\mathcal U_t)-v(\mathcal U)
          = \frac{R}{P}\,C_X(t),\qquad C_X(t)=\mathbb E(X-t)_+ ,
                                                        \tag{T.10}
$$
where $X$ is the raw relative variable from $D_{\rm mid}$ to $I_{\rm mid}$ divided by $R$. The later outputs, after setting the earlier and middle to zero, have the common upper bound supplied independently. Both middle objects lie within the raw shifts $\pm MR$ of one baseline, so $|X|\le 2M$. For $a=2M$ we have
$$
        \frac12d_{\rm test}^2=\mathbb E X^2
                      =a^2-2a C_X(-a)+2\int_{-a}^a C_X(t)\,dt .
$$
Thus if the differences of the two volumes agree up to $o_I(R/P)$ at every such rational threshold, the test distances agree modulo $o_I(1)$. Use the 1-Lipschitz bound and internal rational meshes of size in $I$ for arbitrarily small margin tolerances, taking maximum error over each mesh. In particular the approximants, clipping and window sizes must be the same across thresholds within the group and for the same $\beta,j,n$.

The two volumes in (T.10) can be computed from scored tensors. At fixed $B$ use row presentations for the equations and outputs, and difference of their total log volumes as in T1. We detail why the bounds are uniform over the unrestricted repetition count and number of modes.

1. Array operations are made at the leaves. Conjugation by the Fourier changes turns the coefficient of $s^i w^j$ of a sampled endpoint into its tensor product with the cyclic shift by $i$ and the diagonal $(b^{ej})_{b\in\mu_e}$ on the branches. They have norm one at all places. Thus the required coefficient field extension adds only $\mu_e$ independent of $n,B$. The paired index transformation fixes the origin wire. The index tags cost $O_I(\lambda_B k\log(e\mathcal N))$ per dimension, which vanishes in the cloud limit. The register size is $d_0=e\mathcal N\dim G_b$, with $\lambda_B^2\log d_0=O_I(\rho)$ for large $B$.
2. Push shifts down to the leaves. An occurrence of a leaf gives one block column with an invertible matrix and a scalar score. Strip them off temporarily. Each join or meet has surjective output on the kernel of its equations, by allowing a single summand or requiring the same output on both respectively. Thus scalar pivots can be used for the equations on the projected summands and for the equations with the output on the unprojected summand. The selected block minor is triangular with projection matrices only off the diagonal. Reducing it to identity blocks uses rational matrices of format in $I$ and projections. In fact there are $I$-boundedly many block rows with scalar entries of $I$-bounded bit length and identity factors, so scalar inverse matrices have $I$-bounded bit lengths by determinant estimates. Determinant corrections are common to all embeddings. Restore the column factors and use the inverse of the unshifted pivot matrix on each pivot block row. These latter operations have determinant of modulus one.
3. The resulting tensor has a hub of dimension $d_*=q d_0$ where $1\le q\in I$, omitting empty systems. Each block column has a flag at every cloud point, and the tensor is supported on equal flags. The $q$ pivot flags carry full unscored identity wires into the corresponding hub blocks. A real score $s_a=O_I(R)$ multiplies column $a$ by $\exp(s_a/\lambda_B)$. The number of flags and the number of temperature groups are in $I$, the temperatures are $O_I(k)$, and rational block heights contribute at most $O_I(1)$ to the slopes or offsets of (T.4). This follows from the tree bound and (T.3)–(T.4) also for all inverse endpoint matrices. No inverse of a moving entry other than these prescribed matrix inverses was taken. The root permutations at a turn commute with all projections, acting at the array leg and hub, so the resulting value is single-valued on the base. Each normalized log volume has multiplier $\pm q$ in the original differences. Thus agreement of these tests to $o_I(R/P)$ suffices.

## T5c. The probability estimate

We check all costs in [Z, lines 10337–10588](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L10337-L10588), especially those paid after dividing by a packet mass. In this paragraph $\delta$ denotes the least mass for the seed calls after the reductions, and $H\le\delta k^{\alpha'}$ is as in T3. Require $2\beta-1-\alpha'$ bounded below by a common margin. Field extensions carrying the arithmetic data may be arbitrary. To allocate disjoint complex places despite possible overlapping packets, take a linearly disjoint totally real multiquadratic extension of degree between the packet count and twice that count, assigning a different lift index to each packet. One can use independent rational square classes outside the classes defining quadratic subfields of the fixed internal number field. The packets extend the specified embedding containing $i$, so the choice of complex embedding over a place is unambiguous. With weights $n_v$ as in R1, the mass **before any exclusions by slopes** of each assigned packet is at least $\delta/C_0$ for some $C_0\in I$. All height estimates retain the old weights summed over lifts. Choose a place in each packet according to its conditional weights, a local functional at the block-length scale and uniform phases on the two circles. The sampling is shared across tests, and placements and values are rescaled by $1/\sqrt n$ at each replica number as in Z.

For each scored volume of T5b the comparison is with a common value $E_\infty$ at fixed $k,n,B$ (which may vary in these indices). For any tolerance $\tau\le1$ a margin, the failure probability for accuracy $\tau R/P$ in each packet satisfies
$$
        \limsup_{B\to\infty}\Pr(\mathrm{failure})
           \le O_I(1)\frac{k^{1+\alpha'}}{\tau S^2}
           =o_I(1).                                      \tag{T.11}
$$
Here small block lengths where the prescribed tensor is undefined count as failures. The bound after the limit is uniform in $n$. We include the proof since an ineffective dependence in the exponent or the coefficient of $H$ could affect (T.11).

Let $\mathsf T$ be the tensor before scoring and put $\lambda=\lambda_B$ just in this calculation. Write $\mathcal H_h$ for the geometric functional at hub $(h,0)$, to distinguish it from the height budget $H$. At fixed internal data, including $h\ge2R$, take the coefficient $C_{p,i,j,\nu}$ of $s^i w^j$ of the $p$-th tensor power in the sector with flag multiplicities $\nu$. Write $s_\nu=\sum_a\nu_a s_a$. Define
$$
 E_{h,p}=\max_{i,j,\nu}
  \left(\frac{\mathcal H_h(C_{p,i,j,\nu})+s_\nu-\lambda(Si+Ckj)}p
                                       -h\log d_*\right),\qquad
 E_h=\limsup_{p\to\infty}E_{h,p}.
$$
We have $i\ge0$, $j\in e^{-1}\mathbb Z$, $j\ge-pm_0$ as in (T.4), with $\lambda m_0=O_I(\sqrt\rho)$ at sufficiently large $B$ by (T.2), uniformly after taking the block-length limit. This last inequality need only hold for each fixed $k,n$ eventually, since $\lambda\,O_k(1)$ tends to zero. All the following tensor inequalities at fixed placements are the internal ones of [A, Theorem A.1](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex#L386-L414).

Gathering the temperature legs to $(R,0)$ costs per copy at most $(R+O_I((\lambda k)^2/R))(\log d_0+O_I(1))$. The gathered value is at most $(h-R)\log d_*$ per copy by rank. Since $\lambda^2\log d_0=O_I(\rho)$, the resulting upper bound per copy is $h\log d_*+O_I(R)$. Here moving an individual leg costs at most the distance times the log dimension by A. The total extra log dimension from the flags per copy is $O_I(1)$, and $d_*=q d_0$. The radial penalty now gives attainment of the maximum. For a lower bound take the constant coefficient in the sector of balanced counts on the $q$ pivots alone. Each word supplies only identity wires of value at least $ph\log d_0$, and its flags and block indices give a direct sum on all occupied points. If $M_p$ counts those words, the extra gain is at least $h\log M_p$, with $\log M_p/p\to\log q$ internally by the multinomial formula. Subtract the bounded score allowance. This proves $|E_h|\le O_I(R)$ uniformly in $h$, and hub transport gives monotone decrease to $E_\infty$. Comparing these two estimates at any maximizing index, for sufficiently large $p$ at each fixed $h$, gives
$$
      \lambda(Si+Ck|j|)/p=O_I(R),\qquad
      \lambda(i+|j|)/p=O_I(R/S).                         \tag{T.12}
$$
Indeed $Ck\ge S$ and the total penalty from a negative exponent is bounded by $Ck\lambda m_0=O_I(R)$ per copy.

For the unscored coefficient take the convolution estimate
$$
   \log^+\|C_{p,i,j,\nu}\|_v
       \le p b_v + a'_v(i+j+pm_0),\qquad
                   \sum_v n_v a'_v=O_I(H).
$$
Tensor products of the coefficients use the product bound on operator norms, and projecting to the indicated flag sector can only decrease them. At infinity increase the slope by one, absorbing the log sum of the exponential weights on the exponent lattice in the offset per copy as in T3. The total offset is finite internally independently of $B$. Discard infinite places with $a'_v\ge S/2$ for the torus upper bound. Their weight is $O_I(H/S)$.

At retained packet places let $V_h$ be the local functional $P_v$ of the scored tensor minus $(h+\lambda/2)\log d_*$. On the two tori $\mathcal T_l$ of radii $e^{-S-l},e^{-Ck-l}$ for $l=0,1$ we have
$$
        V_h\le L_{h,v}=E_h+\lambda b_v+c_0(1+a'_v)R/S,
                        \qquad c_0\in I.                \tag{T.13}
$$
The conversion to the Frobenius norm costs at most $(\lambda/2)\log d_*$ per copy, already subtracted. For $\lambda(i+|j|)/p\le c_1 R/S$ this proves the bound by the coefficient estimate, including the radius change. Outside this cutoff half of the radial penalty on positive indices survives. All pole terms are $O_I(R)$ per copy, also $\lambda a'_v m_0$. Taking $c_1\in I$ large leaves at least $\lambda S(i+|j|)/(4p)$ more decay in the value per copy. At fixed placement the ordinary sum bound of [A, lines 1858–1873](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex#L1858-L1873) now contributes a vanishing error per copy as $p\to\infty$. Inside the cutoff the count is polynomial in $p$ at these fixed data since the multiplicity vector has at most $(p+1)^f$ possibilities with $f$ the number of flags. Outside the cutoff one sums two geometric series for the indices and uses the same polynomial count for the sectors. The sum inequality is a log-sum-exp estimate with positive parameter depending on the placement and number of points but independent of $p$, as powers keep the same set of points. The numbers of flags, parameters and places are fixed internally here. The constants $c_0,c_1$ use only the estimates preceding (T.12) and the score and pole allowances, with the offset kept separately.

For the lower bound, use $g=\sqrt\rho$ and choose a subsequence realizing the limsup at $h+2g$, with maximizing coefficient $C_p$. Move the two groups of $d_0^p$ legs in the original placement outwards by $g$ each, as in [Z, lines 10465–10485](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L10465-L10485). Write $m_p$ for the loss of geometric value from the maximal gain $2gp\log d_0$. After translating, the new placement differs from that at $h+2g$ only on flags and block indices of total log dimension $O_I(p)$. The definitions at the two hub positions give
$$
        0\le m_p/p\le E_h-E_{h+2g}+O_I(g)+o_p(1).
$$
The error $o_p$ tends to zero internally for fixed data. Include **all** infinite places at this point and define the nonnegative quantity
$$
 \Delta_v=\mathcal H_h(C_p)+(\lambda p/2)\log d_*
          +\lambda\big(p b_v+a'_v(i+j+pm_0)\big)-P_v(C_p).
$$
Nonnegativity uses both the norm bound and the local comparison. By the [bridge inequality of A](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex#L1920-L1941) for dimension $d_0^p$, replacing the dyadic local terms by their upper bounds, the weighted sum of $\mathbb E P_v(C_p)-\mathcal H_h(C_p)$ at infinity plus $\lambda$ times the weighted finite log norms is at least
$$
             (\lambda p/2)\log d_0-2m_p
                       -(\log 2)\lambda^2 p\log d_0/(2g).
$$
Thus $d_*$ instead of $d_0$ leaves only the extra $(\lambda/2)\log q$ per copy, and $\lambda^2\log d_0/g=O_I(\sqrt\rho)$. By (T.12) at the farther hub,
$$
 \frac1p\sum_{v\mid\infty} n_v\mathbb E\Delta_v
 \le O_I(1)\left(E_h-E_{h+2g}+\sqrt\rho+
                    \lambda\sum_v n_v b_v+\frac{R H}{S}\right)+o_p(1).
                                                        \tag{T.14}
$$
Only now restrict to any subset of the retained packet places, by nonnegativity.

At such a place use the discrete Fourier coefficient on $\mathcal T_1$ in $s,w^{1/e}$, with $p^2$ samples in each variable and sector $\nu$. The selected indices $(i,ej)$ and the negative pole range are $O(p)$ at the fixed internal data, including $h,B$. Thus there are no downward aliases for large $p$. The upward aliases tend to minus infinity in value per copy by the tail estimate in (T.13). The sector projection is contractive. Summing the $p^4$ sample tensors costs at most a constant at fixed data times $\log p$ before division by $p$, by A §A9. A pivot projection bounds the value of the scored tensor below at fixed data. This gives the estimate of [Z, lines 10523–10545](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L10523-L10545), namely
$$
    0\le L_{h,v}-\sup_{\mathcal T_1} V_h
       \le E_h-E_{h+2g}+\Delta_v/p+O_I((1+a'_v)R/S)+o_p(1).
$$
Indeed subtracting the aliases gives
$
  \frac{P_v(C_p)+s_\nu-\lambda((S+1)i+(Ck+1)j)}p-(h+\lambda/2)\log d_*
         \le \sup_{\mathcal T_1}V_h+o_p(1).
$
Inserting the definition of $\Delta_v$, one uses the hub movement bound $2gp\log d_*$ and (T.12) for the radial change. Take the lower limit along the subsequence, then average with the original weights using Fatou's lemma and (T.14).

Finally $V_h$ is single-valued on the base by simultaneous permutation of the root sheets. Use subharmonicity separately in $s$ and $w$, adding $\lambda m_0\log|w|$ to remove the pole in the second variable. The two Poisson kernels have a common absolute lower bound $(\exp(1)-1)/(\exp(1)+1)$ on going from $\mathcal T_0$ to $\mathcal T_1$, since this is on the **base**. Consequently
$
 \left(\frac{e-1}{e+1}\right)^2\mathbb E_{\mathcal T_0}(L_{h,v}-V_h)
    \le L_{h,v}-\sup_{\mathcal T_1}V_h+\lambda m_0
$
where $e$ in this numerical factor denotes $\exp(1)$. Let $h$ tend to infinity internally. The renormalized local value decreases to the volume, $E_h-E_{h+2g}$ tends to zero, and the upper bounds and Fatou argument give
$$
 \sum_{v\ {\rm retained\ in\ packet}} n_v
       \mathbb E|\operatorname{vol}(\mathsf T_{\rm scored})-E_\infty|
       \le O_I(1)\left(\sqrt\rho+\lambda\sum_v n_v b_v+R H/S\right).
$$
Divide by $R$ and the original assigned packet mass. In the $B$ limit the offset disappears at each $k,n$. The rest is $O_I(1/(\delta k)+ H/(\delta S))=O_I(k^{\alpha'}/S)$, using $1\le H\le\delta k^{\alpha'}$. Discarded places cost $O_I(H/(\delta S))$ in probability. On retained places Markov's inequality at $\tau/P$ in units of $R$ multiplies the bound by at most $O_I(k/(\tau S))$. This proves (T.11). In particular every multiplier surviving the cloud limit is bounded by an element of $I$, and the positive exponent gap is common over the whole interval.

## T6. Simultaneous selection

The selection in [Z, lines 10590–10699](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/build/main.tex#L10590-L10699) is modified to allow $I$-bounded families. We specify the quantifiers because the exponent must be selected **after** the thermal data, the amplitude after the disk, and the replica number after the amplitude.

1. Before choosing thermal data, extend the field as in T3 and T5c. All volume tests at all group parameters use the same field. Besides the prescribed lifts, frame coefficients and checkpoint data, the finite extension needed for the array constructions only involves $\mu_e$. The shifts are scores on the complex tests, not algebraic coefficients in (T.4). For each group use common approximants, expressions and window rules across all thresholds. The numerical choices in T2–T5 can be made by internal formulas with bounds in $I$ for every tuple of parameters in $I$. For example use the displayed error bounds with upper bounds on dimensions, gauge, temperature and orbit constants, choose the first integers satisfying the respective inequalities, and use the stated placement and tree operations. An upper bound in $I$ on the common input sizes is fixed at the start. The unbounded frame offsets do not enter these choices. The tests are computable as mathematical expressions at the prescribed parameters without a disk, a grid or any geometric realization. All choices not affecting the bounds may be fixed by internal choice. Equivalently, for groups up to each cofinal bound one can assign the new groups in that block their own formulas and then retain those formulas in every subsequent list. Only a countable sequence of nested internal blocks is needed.
2. For an internal $b\in I$, $b\ge2$, take every diagram and quotient, $1\le u,l,C'\le b$, $0\le j\le b$, rational thresholds with numerator of absolute value and positive denominator at most $b$, and the midpoints of **each** subdivision of the exponent interval into $m\le b$ equal subintervals. Include the volume tests for the full difference in (T.10). The length of this entire list is in $I$. At block length $B$ use the same embeddings, local functionals and angles in every test and at every dyadic replica number. Call a replica number successful if all tests are defined and the corresponding normalized scored volumes agree between packets to within $\tau R/P$ with each test's own $P$. These events are measurable by finite sampling approximation of the phases and continuity in tensor entries, with the volume taken through integer hub positions. The pivots ensure full row rank. For any margin $0<\tau\le1$, the limit of the success probability along the cloud ultrafilter is at least $1/2$ for every internal dyadic $n$. In fact use (T.11) at $\tau/2$ and add over the list and packets. The worst bound on the list is negligible by applying (T.11) to a maximizing test. This gives the assertion at all dyadic $n$ at once in the sense that the **internal sentence** requiring it separately for every $n$ holds. There is no union bound over $n$.
3. Fix the internal cloud ultrafilter. By countable saturation we can take a common list through an integer $b_*>I$ with $b_*\le r^{1/4}$, and $\tau>0$ with $\tau=o_I(1)$, with the same success property for every dyadic $n$. Indeed require $b_*$ to exceed and $\tau^{-1}$ to exceed each of the countable cofinal bounds of $I$. The preceding paragraph gives finite satisfiability. In the block formulation one also imposes the internal tables on each of the prescribed initial segments, extending them by arbitrary entries if necessary. The midpoint rule is imposed for all list indices, and for every prescribed group one uses its internal arithmetic family at **all** listed $\beta,j$ and thresholds. This last condition can be imposed one cofinal block of groups at a time. Finite satisfiability still uses only list lengths in $I$ and the same estimates. No validity assumption on extraneous unprescribed groups is needed. In particular no bound on the arithmetic error is asserted for an arbitrary group indexed by $b_*$. What is obtained for the large list is the joint event, which restricts to success for every group needed later.
4. Work internally at this point. At each $B$ there is a law of the sequence of success bits indexed by dyadic $n=2^i$. Take its weak limit along the cloud ultrafilter. Each tail union of successes has probability at least $1/2$, so infinitely many successes have probability at least $1/2$. Choose a support point with this property. Each finite prefix has positive limiting probability, hence can be imposed together with any finite initial list of admissibility tests for the tensor functionals in [A §B10](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/build/main.tex#L3720-L4020), whose probabilities tend to one as used in Z. At each $B$ impose both lists through the greatest feasible prefix length at most $B$. That length tends to infinity along the ultrafilter. The embedding tuple is constant on an ultrafilter-large set because the range is finite internally. This gives admissible thermal data and success along the ultrafilter for an internally unbounded set of dyadic replica numbers. The proof is the ordinary internal probability argument, and no rate for the prefix or for any realization is asserted.
5. Form the grids with these thermal data, one at each selected embedding. Apply L1 with $m=b_*$ to their scalar length functions. The midpoint $\beta$ selected there is on the common list, all selected grids satisfy (L.2), and the active lengths obey (L.3). This replaces any appeal to a countable set of exceptional real exponents. The actual seed states at fixed phases use only the grids, independently of the active and dormant projections.
6. For a prescribed diagram take any two specializing disks at selected embeddings. Take one quotient and one $u,l\in I$, and choose $C'\in I$ large enough for both disks. Choose $j\le b_*$ with $j>I$ slowly enough that $\eta_0=2^{-j}$ meets both lower requirements in T4. In detail, each lower requirement can be a positive $o_I(1)$ number, whose negative base-two logarithm exceeds every integer in $I$ by closure under exponentiation. The minimum of their rounded-down negative logarithms and $b_*$ suffices. Thus $\eta_0=o_I(1)$. Choose an internally successful dyadic replica number above both realization thresholds. The selected phases may vary with $B$ but have limits on the compact covered torus, and the tests agree to $o_I(R/P)$ at every threshold in the specified range. This is exactly where the continuity statement of T3 for phases varying with $B$ is needed. For two disks at the same selected embedding the same volume tests are used. For distinct packets use success, also when the embeddings restrict to the same point on smaller fields. Although individual volume offsets need not have limits, we compare the finite-$B$ differences, in which the rational pivot corrections agree and cancel between embeddings. The loss $\tau R/P$ is multiplied by $I$-bounded row counts, even when $P>I$. Only the normalized difference is subsequently multiplied by $P/R$. The bounded linear combinations and (T.10) give agreement of the two test distances to $o_I(1)$.
7. By (T.9) the two desired distances in (T.1) therefore differ by at most $2(4\sqrt2+2)/l+o_I(1)$. The distances for this $u$ were defined before the accuracy, amplitude and replica choices. Vary $l$ through $I$, giving equality of distances modulo $o_I(1)$. For each such $u$ the distances are $I$-bounded and so the same holds for their squares. Now vary $u$ through $I$ in (T.1), for both quotients. This gives the required equality of the final measured sizes.

This proves the disk comparison of L6. Subject to the preceding calculations and the cited internal theorems, L7 gives U and the induction of [the one-step reduction](../early/one-step.md) follows. None of the block length, Taylor degree in the transport operators, choice of replica number, or denominators of a high-level frame occur in the external hierarchy majorant. Only the fixed primitive recursive bounds on finite constructions, and a fixed finite number of additional levels for the cut induction in A1, enter that majorant.

