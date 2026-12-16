# Hodge specialization and the rank argument

This audit covers §§8–9 and L1–L7 of *Primitive Recursive Schanuel*, version 27. The SHA-256 of the reviewed TeX is `dc08175fcb59b4639771b5c4213ad51aab6e252ac5d999f16a6f56ed22832ede`. Line references refer to that version.

**Conclusion.** The direction of the rank argument, the metric and length normalizations, the order of choices, and the reuse of the selected Hodge data are consistent. The same choices support the entire prescribed list of measurements. The rank argument only needs a lower bound at one selected source, which is obtained under a rank defect hypothesis at the original point on the algebraic sheet. No nonzero jet is analytically continued from an arbitrary algebraic sample to establish rank at a different point.

This is an audit of implications. In particular it uses the geometric presentation and comparison results G0–G8, the register and disk laws B2–B3, X1–X6 and Y1–Y5, the grid estimates A1–A5 and E1–E4, the return and Kummer estimates of §§5–7 and the arithmetic price and probability estimates B1 and T5. It does not give independent proofs of all those inputs or certify the final numerical hierarchy bound.

## SY1. One length, two real copies and three scales

See lines 1014–1084, 19689–19707, 19840–19863, 20022–20050, 20118–20152 and 21304–21332. In this discussion $r=\log k$, $\rho=Nr$ and $T$ is the cap width. Write $r_V$ for the dimension of the sheet in §8.

- The base squared distance and energy use $2/k^2$ times the raw values. To pass from base to signal, divide squared distances and energies by $T^2\rho$, affine lengths and defects by $T\rho$. Take the difference of lengths before normalizing on a pad.
- For the macroscopic distances of T1 multiply signal distances by $T$. The resulting factor on raw distances is $\sqrt 2/(k\sqrt{\rho})$. For the quotient readings in T1 the difference of macroscopic lengths must still be divided by $T$ to obtain a size.
- A real coordinate over $j$ digits has hot size $j\log(2)/\rho$. An ordinary complex lattice of rank $n$ therefore has hot size $2nj\log(2)/\rho$. Floor errors at the two ends are $O(n/\rho)$. Subdividing the band using the same integer cuts has no cumulative rounding error at interior cuts.

The two moves from $W_{00}$ to $W_{11}$ are a product of two real moves. Each edge has projected length $\eta$ in scalar signal units. Hence the real defect used in L2 is $\eta$. The two orientations of an arbitrary complex flag subsequently give the factor $2$ in (L.4). If the columns of $D$ are gauge orthonormal in lattice coordinates, then $|\det D|=1/\operatorname{covol}(\Lambda)$. The wire determinant uses $\det_{\mathbb R}$, so its contribution is $-2\log\operatorname{covol}(\Lambda)/\rho$. On a fixed graded Hodge system the norm scaling on a rank $d_m$ piece adds $md_m r/2$ to log covolume. Hodge symmetry gives $\sum_m md_m/2=h(G)$. For an arbitrary graph sublattice one must keep its actual covolume. The estimate for §8 uses only bounds on it.

## SY2. The choice of active length

See lines 20030–20109, 20283–20316 and 21788–21797. The grids need no exponent choice to be constructed. For $I<m\le r^{1/4}$, the sum of all decreases of the monotone envelope on the disjoint midpoint neighborhoods is bounded by $4P+o_I(1)$ per scalar grid. Taking the minimum of the summed decreases over the midpoints works for an $I$-bounded list of grids. The discrepancy from the envelope is paid only at the chosen endpoints. Every positive margin $p$ gives a shift $|\log p|/r$ less than the neighborhood half-width $|J|/(3m)$. Thus the same midpoint works for the powers used in scaled frame changes. It is unnecessary to sum over $N$ different exceptional sets.

With $\alpha=1-8\lambda$, $\alpha'=1-6\lambda$, $\gamma=1-4\lambda$, the lower endpoint $1-7\lambda/4$ in §8 exceeds both $\gamma$ and $(1+\alpha')/2=1-3\lambda$ by margins. Also $1-\beta\ge5\lambda/4$ throughout the interval in §8. These gaps persist on shrinking that interval. Thus the analytic lower bound $\eta\ge1-\beta$ is sufficient, with slack even for a finite error below $\lambda/4$. There is no requirement that different embeddings have identical values of $\eta$.

## SY3. Cusp and transverse disk

See lines 11643–11684, 11720–11726, 11785–11790, 11826–11838, 17591–17609, 19409–19577, 20195–20268 and 25013–25073.

The cusp radius $e^{-Ck}$ is in the bridge coordinate $w$. The specialization radius $e^{-S}$ is in $s$, with $S=k^\beta$. The two radius estimates are used separately.

1. Compare the smooth seed flag at the cusp with $\exp(\tau N_0)F_\infty$ for one bounded determination of the argument. By (G.7) the error is at most $e^{-vCk}$ for a margin $v$. Choose $C$ after the grid range and its orbit exponent. Use the stronger fixed threshold of L3, since the qualitative stability statement in U alone would require every $C$. On the stable chain the action induced by the exponential is trivial on the final subquotient. For an additional $j$ turns, $(M^j-1)\Lambda_1\subseteq\Lambda_0$ by saturation. A saturated integral basis gives the identity on the final band for every power of two. Equivariance at that finite level handles all turns without any norm estimate on $M^j$.
2. The selected Laurent pivots are divided by their exact powers before evaluating at zero. Holomorphic extensions and the derivative bound follow on the reduced disk by G8. The pointwise estimate $e^{O_I(k^\gamma)}|s|^{-O_I(1)}$ on a simultaneous frame is used on the sampling circle only. Differentiating that singular estimate at zero would be unjustified. Instead the regular flag speed on the larger disk is $e^{O_I(k^\gamma)}$, so in unit disk and gauge coordinates it is at most $k^{O_I(1)} e^{-S/2+O_I(k^\gamma)}$. The signed orthogonal frame in L6 thus stays in its regular neighborhood.
3. In this frame the lowering entry has target first, with upper and lower entries $az,\overline{az}$. This is the ordered wire convention of X5. The inverse transpose is applied only when passing to labels. The Y5 formula gives $\sum |a|^2H$ for the density. For a scalar seed its integral on the line is at most $\pi s_0d^3\max H$ in base units for $s_0$ punctures and rank $d$, independent of their separation. The signed frame estimate gives the corresponding bound on the disk. Dividing by $T^2 r$ gives $J_{\rm sig}=o_I(1/k)$ in both applications.
4. In the interpolation proof the cutoff width goes to zero with the data and comparison radius $q$ fixed. The exchange estimate for the angle cutoff has remainder $O(\operatorname{Lip}(f)^2\delta\log^2(1/\delta))$, which need only vanish for that fixed input. The remaining bound at $q=e^{-(C_1+2)k}$ is $9e^{-2k}+\sqrt{(C_1+3)kJ_{\rm sig}}=o_I(1)$. This comparison precedes finite-band restriction. The resolving interval transports the comparison to that band. The meet with the active first corner, conjugation of the wires, and joins have constant size by fixed step dimensions. Submean for both defects and harmonicity of length then preserve the claimed order comparisons. Conjugation acts on the wires and leaves the parameter of the disk unchanged.

The resulting center is the prescribed Grassmannian limit. In particular no derivative of an ultralimit of register states is required.

## SY4. A simultaneous choice of disks

See lines 14187–14225, 14631–14651, 20268–20316 and 21530–21579. The following product argument makes the simultaneous choices in L7 explicit.

Expand the two sides of each computation as trees, treating an array of repeated inputs as a block. For a circuit with size and arity bounded by $a\in I$, the expansion multiplies each input count by at most $(a+1)^{a+1}\in I$. All bounded-rank Laurent occurrences, across the whole prescribed list, therefore number $m_0=O_I(N)$. At a selected embedding fix its one grid. Use the common deformation parameter on the sections of G5. For each occurrence choose once the scalar disk of L6, with internal error within $1/k$ of the best uniform error on the large disk. One can reuse a disk at every repetition with identical data. The maximum such error $\epsilon_0$ is $o_I(1)$ by applying L6 to a maximizing occurrence. One common inner exponent $C'$ exists by taking the worst orbit and regular flag bounds of the construction types.

After fixed identifications and including constant disks on any anchors, take the product of these disks. The centered register product has componentwise disk interpolation and squared distances add. For scalar errors $\epsilon_i$ its signal error satisfies

$$
 d_{\rm sig}^2\le \frac1N\sum_{i=1}^{m_0}\epsilon_i^2
                 \le \frac{m_0}{N}\epsilon_0^2 .
$$

The affine length and defect errors obey the corresponding $m_0/N$ bound by addition. These uses of the product precede the passage to potentially uncentered presentations. In particular they do not drop a cross term from raw noncentered tensor products.

Each desired input is recovered by taking the appropriate factors. Grading a split product fixes its two components. On each side of the disk one can pull back the chains through the projection maps, or compose grades by A2. This gives exactly the diagrams used in L7, with the same arithmetic instructions made before choosing the embeddings. Thus one can use a common product disk for the family. This assertion does not require an individual output of one diagram to coincide with a different output on another group.

## SY5. The later array choices leave the disk fixed

See lines 21327–21346, 21355–21446, 21466–21515, 21579–21597, 21660–21685 and 21786–21800.

The common background is fixed by success of the lists of scored tests. The lists include the candidate midpoints and mode indices for each prescribed group. The successful replica set is internally unbounded. One then selects the common midpoint, forms the disks, takes a quotient and a distance parameter $u$, and asks for accuracy $1/l$. For two selected disks take the larger inner exponent. Each lower bound required for the mode amplitude can be chosen positive and $o_I(1)$. The negative base-two logarithm of their maximum exceeds $I$, since $I$ is closed under exponentiation. Its floor, capped at the length of the chosen list, is an admissible $j>I$. A successful dyadic $n$ above both realization thresholds is now available.

A uniformity point in this order of choices is the mesh in T3. Freeze $k$ and the mode amplitude. Use a normalized line coordinate $z$ with the two endpoints fixed. At the input the principal part of $(z-p)^{-D}\Phi_p$ is $(z-p)^{-D}V$ up to a locally fixed sheet permutation. Thus the nonconstant phase derivatives of the principal part vanish. At every other puncture a derivative at fixed $z$ raises the pole allowance by at most the local ramification index, since differentiation in a chart $v^h=z-z_*(\tau)$ adds $-z_*'v^{1-h}\partial_v/h$. At infinity the polynomial divided by $(z-p)^D$ still vanishes. A single divisor of degree $O_k(1+m)$ works for the first $m$ derivatives, by differentiating the factors individually and pulling back to the normalization at the fixed phase. The principal-part kernel on a compact connected component consists of constants. The sum of the coefficient images therefore has dimension at most $O_k(1+m)d_0$ for register dimension $d_0$ without modes. Replication changes only the permutation matrices in the group-algebra frame, leaving the pole bounds unchanged.

With $m=\lfloor cD\rfloor$, the rank fraction is $O_k(c+1/D)$. The clipping threshold can be chosen first, then $c$, then the phase radius to control the Cauchy remainder. This uses that $\lambda_BD$ stays bounded above and away from zero at these fixed data, uniformly in $n$ for large block lengths. The mesh may be arbitrarily fine internally. It costs only a threshold on $n$. This argument concerns the differentiated meromorphic expressions before the cloud limit.

For a fixed amplitude the estimate (T.6) first divides the raw transport error by $R\lambda_BD$, with $R=k\sqrt{\rho}$. Summing separate line integrals over occurrences gives $\epsilon' k\rho$ for $\epsilon'=o_I(1)$. The ratio is $O_I(\epsilon'/\eta_0)$, while the change of jet scale costs $O_I(\eta_0)$. No bound by the number of distinct punctures of the union is used. In (T.10) the score errors are $o_I(R/P)$ before multiplying by $P/R$, allowing $P>I$. The prescribed approximants agree across thresholds. The accuracy parameter can vary after the original quotient distances have been defined. One first varies $l$ to compare those distances, then $u$ in (T.1) to compare the lengths. The geometric disks are unchanged throughout.

## SY6. Which jets have arithmetic coefficients

See lines 2064–2071, 2109–2125 and 2200–2293. For the action $(gQ)(Z)=Q(Zg)$, applying $\sigma^{-1}$ to the comparison on the input gives $Q(\sigma^{-1}c)=Q(\Phi^{-1})$ at the identity. The change of input $Q\mapsto \Phi(b)Q$ gives the row $Q(\Phi(S)^{-1}\Phi(b))$ at the fixed center $b$. Here $S$ denotes the tuple of ambient torus coordinates as in §8. In particular the two last-row coordinates, with the first one a vector, are

$$
 \frac{\log W_J(S)-\log W_J(b)+Z_J(b)-Z_J(S)}{U(S)},
 \qquad \frac{U(b)}{U(S)}.
$$

The derivatives are in $S$ only. Both logarithmic constants and the factor $\theta$ cancel. The Taylor matrices at algebraic $b$ have algebraic entries. The original row has full ambient jet rank from its polynomial columns and is transverse by differentiating horizontal identities. The replacement is a change at the individual center. It need not itself define a transverse family as $b$ varies.

For the replacement, a near-identity map with error $E$ of norm below $1/2$ moves the orthogonal projection of any subspace by at most $4\|E\|$, by estimating the two directed distances on unit vectors. The degree-$d$ action has error at most $e^{-k\log k/4}$. Apply this before restriction to an integer graph. For general subspaces, an intersection with a graph need not be stable under small perturbations, so this order is essential. The arithmetic residue is applied to the equivalent measurement, and the actual simultaneous-frame bounds are verified for the replaced flag.

For the second row the primitive relation has $y$ coefficient one. The product of the dyadic roots of the relation is a compatible family of roots of unity, which determines its unique loop correction. Thus all relation-line restrictions are arithmetic before the embedding is selected. In each analytic marking the correction is integral by the logarithm formula. The corrected horizontal logarithm $\tau$ vanishes at the center and has derivative $1/y$ in the new variable. Consequently it is a local coordinate and the enlarged truncated ring modulo $(\tau)$ is the original truncated ring. The columns $M\tau$ span exactly that ideal because the uncentered polynomials of degree below $m$ span all the jets in use. A coincidence of endpoints, including $y=1$, does not change this calculation.

## SY7. Conditioning the array without charging its length

See lines 1799–1816, 2295–2454, 26355–26519. In the subset basis of the exterior algebra, conjugation by the diagonal $D_*$ takes creation by generator $i$ to creation multiplied by $\mu_i$. With $c_i$ and $l_i$ the corresponding contraction and creation, $c_i l_j+l_jc_i=\delta_{ij}$. Summing over $i,j\in B_\nu$ with coefficients $\epsilon_i\mu_j$ gives exactly the scalar multiplication $R_\nu 1_N$ in every truncated jet ring, including signed summands. A single creation or contraction has norm at most one, so an integer layer costs at most $b_*$. Taking all subset products and inverses gives exponents bounded by the sum of the input magnitudes. For an upper bound $z_0$ on these absolute exponents, the number of different Laurent monomials is at most $(2z_0+1)^{D+1}$, still subpower. The number of occurrences may instead be exponential in $b_*$.

The return estimate uses $L_0=h(p_0)+k^\lambda$. It pays for $1+\log k$ as well as the height at each distinct call. Multiplying by a subpower factor and using $L_0\le\delta k^{1-20\lambda}$ leaves the budget with exponent $1-8\lambda$ even at half the minimum mass. For the nonzero minors the product formula gives a total excluded fraction at most $2k^{o_I(1)-16\lambda}$ in each packet at cutoff $k^{1-4\lambda}$. Zero minors require no lower estimate. The single-copy matrices must include the restriction $Q=0$. Both matrices need right inverses only on their images, obtained on maximal independent rows and columns.

For an inhomogeneous multiplication test, solve for its output jet in terms of the input jet and the prescribed right side. Substituting forward leaves exactly the $N$ independent copies of the single-copy equation with adjusted right sides. Existence of any original solution puts the adjusted sides in the remaining images. Lift each jet linearly by its centered truncated Taylor polynomial. This is valid at every step of the flag and also on $Q=0$. Orthogonal direct sums take maxima of the norms and the mixing matrices on the copies have their previously estimated operator norms. Thus these forward passes have log bounds $O_I(k^{1-4\lambda})$. The graph adaptation is triangular in orthogonal quotient coordinates, so its inverse has the same type of bound. This fits $k^{1-3\lambda}<k^\beta$. The integer shear and dormant requirements are polynomial. The graph involves only the auxiliary unit variables, leaving the gauge and dormant flag on the final $\mathcal W$ coordinates unchanged.

## SY8. Rank at the point $q$ on the algebraic sheet

See lines 1243–1366, 2064–2107, 2127–2198 and 2456–2554. Put $a_0=D-r_V$ for the number of algebraic equations, reserving $h=|J|+1$ for the number of graph equations in use. At the point $q$ and along the sheet, the $dR_\nu$ have rank $a_0$ by the separate $Y_\nu$ derivatives. The additional rank of $\omega_0,\omega_i$ modulo those rows is the rank of $d\Phi$ on $TV$, since their restrictions are the rows of $\theta\,d\Phi$.

Assume the rank at $q$ is $t<h$. Multiply each relevant minor by the product of the corresponding nonzero $W_i$ to obtain a small polynomial. All minors of size $a_0+t+1$ vanish identically on $V$ by the branch lemma. If that size exceeds the column count, the upper bound is automatic. Some minor of size $a_0+t$ survives, with the empty minor allowed. Its small polynomial has value at least $e^{-k^{1/25}}$ in modulus at $q$, and the displacement and derivative bounds keep it nonzero on the entire sheet. Thus each selected packet point has a constant-rank neighborhood. In fact only the source needs this conclusion for its jet count.

Inversion followed by multiplication by $\Phi(b)$ is a local biholomorphism of the group. After choosing $t$ independent output coordinates locally, the other outputs are independent of the remaining source coordinates by the rank identity. At the source the rank of the test on jets of degrees below $l$ is therefore at most $\binom{l+h-2}{h-1}$. Summing gives

$$
 \frac{h_F}{q_*}\ge Ad-
 \frac{\binom{Ad+h-1}{h}}{\binom{d+h}{h}}
 \ge Ad-A^h .
$$

The ratio is the product of $(Ad+j)/(d+1+j)$ for $0\le j<h$. For $h=1$ the jet image in the rank-zero case consists only of constants, giving the same estimate.

Choose the field defining the geometric data before choosing the rows, then the marking cover and sample. Later field extensions use all lifts, preserving the packet masses before exclusions. A short grade of $j$ digits is canonically a lattice modulo $2^j$ by multiplying by $2^{a+j}$ for integer digit endpoints $a,a+j$. For $j\le v$ the root marking fixes the entire test on this grade. A change by $g_i$ on inputs carries the functional $e_i=e_*\circ g_i$ to $e_i\circ g_i^{-1}=e_*$. The ordinary integral row used on the entire target band is $e_*$. Neither an integral lift of the dyadic $e_i$ respecting both flags nor a marking of the whole large band is needed.

At each target, evaluation at the identity kills its first positive active step because the argument of the polynomial equals the identity at that center. With scalar gauge $k^{-C_0d}$, active index zero and dormant index $C_0d$, the map norm is at most one and both flags are respected. The source lower bound and the upper bound for each image are respectively

$$
 2B_0q_*-4C_0dq_*+2\lambda h_F,\qquad
 2B_0+4C_0d
$$

up to negligible error. The joint kernel on a short grade has order at most $2^{2Nv_*}$, costing $2v_*\log(2)/\log k=o_I(1)$. Apply the kernel inequality separately on source grades. Transport the resulting sizes to their respective packets and apply the graded-image inequality for $e_*$ there. All row and grade counts are in $I$, so $h_F/q_*\le4C_0d/\lambda+o_I(1)$. Since $d>A^h$ and $A>4C_0/\lambda+2$, this contradicts the lower bound. This proves full rank at $q$, also ruling out $r_V<h$.

## SY9. Transfer to the corrected point

See lines 1957–1970 and 2556–2627. After full rank at $q$, a cleared maximal minor has the same branch lower bound. Undoing the denominators costs at most $e^{O_I(H_\infty+1)}$, giving the stated $e^{-k^{1/20}}$ lower bound. For a real structure the coordinate change makes it ordinary conjugation. Expanding the original minor in the new coordinates gives the weaker $e^{-k^{3/50}}$ bound for at least one new minor. The complementary coordinates are fixed at $p$ in that system.

The inverse Jacobian norm is at most $e^{k^{1/10}}$. On the ball of radius $e^{-k^{1/5}}$ the frozen Newton map has derivative norm at most $O_I(1)e^{k^{1/10}+k^{1/500}-k^{1/5}}<1/2$. Its displacement of the center is at most $e^{-0.9k^{3/2}}$. Thus in the original coordinates the solution is within $e^{-k^{4/3}}$ of $p$, which is smaller than the sheet radius $e^{-k\log k}$. Uniqueness in the algebraic $Y$-ball identifies the same branch. The discarded graph equations follow from the previously fixed logarithmic identities on that branch. The conjugated algebraic equations vanish on $V$ by the branch test and the complementary coordinates are real. The conjugate solution lies in the uniqueness ball, giving the required fixed point.

Finally the original nonzero minor remains nonzero there with lower bound $e^{-B}$, $B=\lfloor k^{1/3}\rfloor$, by the derivative bounds. The same reasoning applies to each required polynomial nonzero on $V$, separately. It needs no degree bound on a compositum of the coefficient fields of unrelated tests.
