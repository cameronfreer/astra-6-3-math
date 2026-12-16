# Finite array selectors and the four arithmetic volumes

This supplement checks the passage from the presentations of T5a to the arithmetic tensors of T5c in *Primitive Recursive Schanuel*, version 27. The TeX SHA-256 is DC08175FCB59B4639771B5C4213AD51AAB6E252AC5D999F16A6F56ED22832EDE. Page and line references below refer to this version. The calculation uses the internal price and presentation rules of B1–B2. It does not require a bound on the conditioning of a stacked row matrix.

## CV01. Which labels reach the arithmetic tensors

The central shift preceding a split in T2 is defined by the common anchor line. All alphabet permutations preserve this line pointwise, and it splits on product coordinates (X1, pp. 187–189, lines 14313–45). Thus the shift is the same on the two descriptions of a label set. Apply the comparison of subtractions only at the separated state and the reading endpoint. In particular the distinction between the two group laws costs the carry estimate of T0, pp. 284–285, lines 20929–47. At the new register the section and the change of decomposition are permutations. The old label register is fixed under arbitrary permutations by Y1, pp. 229–231, lines 18430–41. In T4 the realization spectators remain on the disk and its order bounds. They cancel from the comparison of the arithmetic expression and the reference by the common-factor rule for windows (T0, p. 287, lines 21080–85 and T4, pp. 298–299, lines 21549–69).

The resulting visible alphabets before adding the sample and branch indices are binary, including the dyadic Taylor modes. The midpoint and common padding of T0 and T5a, pp. 289–290 and 299–302, lines 21265–88 and 21631–57, give one and the same ordered list of wire factors for all leaf columns. The reverse signed midpoint factor is an auxiliary geometric state. Its Fourier matrix never has to occur in an arithmetic column. The only registers in the following computation are the visible padded register, the array indices and the scalar column selectors.

## CV02. A uniform comparison at finite block length

Fix the input, replica number $n$ and a sufficiently large block length $B$. Put $\lambda=(nB)^{-1/2}$, $m_A=e\mathcal N$, $d_0=m_A\dim G_b$, and let $\mathcal T$ denote the distinct cloud temperatures of the common wire product, including zero. Use the direct sum with the column selector $a$ and the array selector $\alpha$ recorded at every cloud site. Here $a$ identifies a leaf occurrence, and $\alpha$ is the pair of sample and branch indices. Keep $a$ everywhere, but keep $\alpha$ only at zero. For each full-row-rank hub matrix on this input, the two normalized log volumes differ by at most

\[
                 \eta_B=\lambda\log(m_A)\sum_{t\in\mathcal T}|t|.
\]

Indeed, starting from the latter tensor, copy $\alpha$ at zero by sending a basis vector to the vector with the same index in each desired copy. This is a local isometry with contractive left inverse. Move one copy of dimension $m_A$ from zero to $(0,\lambda t)$ at each other site. The resulting tensor agrees with the first one up to local relabeling and unused coordinates, which can be inserted and deleted by norm-one maps. Apply the one-leg movement rule in both directions. The cost bound already holds before sending the hub to infinity, since neither the original selector nor any copy moves to the hub. All operations commute with multiplication of the hub rows by arbitrary matrices. This proves the estimate also on the equation stack and on the stack with output, with the relevant number of rows multiplying $\eta_B$ in each total. The rules used are B1, pp. 161–163, lines 11884–99 and 12048–57, and B2, pp. 166–168, lines 12363–84 and 12432–54.

The order of this operation matters. For instance, let $F$ be the Fourier matrix of order $m>1$ with negative exponent and let $\omega=\exp(2\pi i/m)$. Acting by $F\otimes\overline F$ on the first two factors of $\sum_j e_j\otimes e_j\otimes e_j$ gives the coefficient $m^{-1}\omega^{(s-r)j}$ at $(r,s,j)$. Off-diagonal coefficients persist. Removing the third copy first gives the identity wire, fixed by $F\otimes\overline F$. This explains why an extra array selector must be removed or otherwise accounted for before the Fourier calculation. The bound above pays for this step uniformly even with arbitrary real column scores.

## CV03. Column matrices over a fixed field

Write a sampled leaf as $V(s,w)=\sum_{r,j} V_{r,j}s^r w^j$ with $r\ge0$ integral and $ej$ integral. Choose a root $z$ with $z^e=w$. For samples indexed by $i$ and branches $b\in\mu_e$, the matrix is block diagonal with evaluations at $s\omega^i$ and root $bz$, where now $\omega=\exp(2\pi i/\mathcal N)$. Fourier-transform the equations in the sampled arm as well as its output. This equation basis change has determinant of modulus one. Apply the conjugate Fourier matrix at the surviving zero-temperature sample index. By CV02 it is available there without another correlated sample tag. The change is local unitary, also when applied conditionally on the column selector. The matrix for this leaf becomes

\[
       \widehat V(s,z)=
       \sum_{r,j} s^r z^{ej}
          \big(S^r\otimes\operatorname{diag}_{b\in\mu_e}(b^{ej})
                                  \otimes V_{r,j}\big),
       \qquad S e_i=e_{i+1\bmod\mathcal N}.
\]

This follows by summing the character with exponent $r+i'-i$ for input frequency $i'$ and output frequency $i$. The same calculation gives the inverse by using the inverse leaf. The projected constant arms in T5b may be taken in frequency coordinates from the outset. The nonbinary part of the array index is an ordinary zero-temperature wire and requires no binary midpoint.

The finite band and checkpoint data are specified in advance (L6–L7, pp. 272–274, lines 20272–87). The marked entries for every Taylor order come from the same field by R0.2, pp. 276–277, lines 20460–75 and 20503–53, and T3, pp. 292–294, lines 21357–94. Neither the radius parameter $\beta$ nor the mode count appears in the choice of roots in the coefficient field of the displayed formula. There is no need to adjoin $\omega$. Under an embedding the list of the $b$ is permuted. A turn in $w$ also permutes the list. These simultaneous changes commute with the frequency projections and act at the zero site and the hub. The numerical scores and the column selectors are unchanged.

## CV04. The signed finite-volume identity

Take, in order, the stacked and equation systems for $\mathcal U_t$, then the stacked and equation systems for $\mathcal U$ of T5b, pp. 302–303, lines 21669–92. Give them signs $\sigma=(1,-1,-1,1)$. Empty systems are omitted. Write $q_i d_0$ for their row counts. Move every scalar shift to its descendant columns. Each equation entirely in the shifted subtree acquires the same multiplier on its whole row, with identical total log determinant contribution in the two systems for that presentation. Thus this operation preserves their difference exactly.

For each system let $C_i$ be its matrix after stripping the individual column gates and scores. Choose pivots $J_i$ as in T5b, with the two projected arms first. All equation pivots of each projected arm are internal to that arm. Projection matrices occur only below the diagonal blocks, since the output of the unprojected arm is surjective on the kernel of its own equations. Consequently $|\det (C_i)_{J_i}|=|\Delta_i|^{d_0}$ for a nonzero rational product of scalar minors $\Delta_i$. After restoring the unscored gates, multiply the rows by
\[
        \operatorname{diag}_{a\in J_i}(\widehat V_a^{-1})
                              ((C_i)_{J_i})^{-1}.
\]
No projection has to commute with a gate. Each unscored pivot becomes a full identity wire. The log absolute determinant of the row multiplier is $-d_0\log|\Delta_i|$ because each gate has determinant of modulus one. Let $\mathsf T_i$ be this tensor with the column scores restored. All copies of $a$ remain, so the balanced pivot words used in T5c, pp. 303–305, line 21716, are recorded at every occupied cloud site.

Use the direct-sum convention of CV02 to realize all the arms with the array selector initially at every site, including in the repeated constant arms. Let $D_B$ denote the finite-block difference of normalized volumes before compressing the array selectors. The determinant rule and CV02 give

\[
 \left|D_B-
  \sum_i \sigma_i\left(q_i\operatorname{vol}(\mathsf T_i)
                          +\lambda\log|\Delta_i|\right)\right|
                 \le \eta_B\sum_i q_i.
\]

In particular each scalar correction has the plus sign when recovering the original volume. For a pair of embeddings the corrections cancel at each $B$. The remaining error is at most $2\eta_B\sum_i q_i$. It tends to zero even after multiplication by $P/R$, since the block limit fixes $k,n$, the flags and temperature list, and the window count has finite range there. The estimate contains neither a hub height nor an individual volume offset. At this same fixed $k,n$ the summable offset in T5c, pp. 304–306, lines 21723–29 and 21778–84, contributes a constant times $\lambda\sum_v n_v b_v$ tending to zero. Only after the separate block limits is the common unbounded set of replica numbers selected (T6, pp. 306–307, lines 21791–96). The calculation thus allows an unrestricted coefficient field degree and arbitrary fixed frame offsets.
