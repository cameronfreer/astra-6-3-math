# Finite Fourier transfer and unit-distance colourings

[Articles](verification/papers.md) · [Research guide](RESEARCH.md) · [Claims and dependencies](verification/README.md)

## Uniform transfer

The principal arithmetic target is a single implication in $\mathsf{ACA}_0$ with dimension $d\ge2$, palette size $k\ge1$ and accuracy parameter $e\ge0$ all variable. An edge joins points at Euclidean distance exactly one. A colouring is an arbitrary function on the finite vertex set. In the comparison problem use the uniform point modulo the periods of a periodic grid colouring and an independent uniform unit direction.

Use the ordered-pair convention of [§10, (26) and Corollary 17](releases/v1.21.0/double.pdf). A certificate consists of finitely many finite configurations $U_j$ of real algebraic points in $\mathbb R^d$, positive rationals $a,g$, rational constants $A_j$, a rational symmetric $k$ by $k$ matrix $D$ and rational label matrices $C^j_{xy}$ with $C^j_{yx}=(C^j_{xy})^t$. Include diagonal pairs. Write $\Omega_d(t)$ for the expectation of $\exp(2\pi i tY_1)$ for $Y$ uniform on the unit sphere and put

$$
M(t)=D+a\Omega_d(t)I_k-\sum_{j,x,y}\Omega_d(t\lVert x-y\rVert)C^j_{xy}.
$$

Require the local sum of the entries selected by any assignment of labels to $U_j$ to be at least $-A_j$. Require the quadratic form of $M(t)$ to be positive semidefinite on the sum-zero subspace for every $t>0$. At frequency zero require $v^t M(0)v-\sum_i v_iD_{ii}-\sum_j A_j\ge g$ for every probability vector $v$. Use $g/a\ge2^{-e}$. The [finite sufficient tests](releases/v1.18.0/hopf.pdf) are one way to verify the frequency condition. The implication assumes that the hypotheses hold. It does not decide every proposed inequality at all real frequencies.

A finite search produces an induced graph with chromatic number exactly $k+1$. Put $u=2^e$, $J=2^{72}(3e+1184)$ and $h=\max(2^{664},e+10)$. The bounds from Corollary 17 are as follows. The middle column bounds the number of vertices, the absolute coefficient heights of the integer defining polynomials and absolute numerators and denominators of dyadic isolating endpoints. The last column bounds both the polynomial degrees and the degree of a common real field.

| Dimension | Order and heights | Degree |
| --- | --- | --- |
| $2$ | $2^{2^{2J}}$ | $2^J$ |
| $3$ | $2^{2^{53000h}}$ | $2$ |
| $4$ | $2^{96\cdot 2^{14}u(16+e)}$ | $2$ |
| $d\ge5$ | $2^{d(2^{26}u+32\lceil\log_2 d\rceil)}$ | $1$ |

The [three-dimensional refinement](releases/v1.22.0/hopflight.pdf) for a lower bound $1/u$ on periodic agreement uses $X$ equal to the least power of two at least $\max(2^{32},1024u)$ and gives a bound $2^{X^{14}}$ over $\mathbb Q(\sqrt2)$. For simultaneous comparison of ordered colour matrices at several distances, distinguish a mixture from a single periodic colouring. The precise distance lists, algebraicity hypotheses, alphabet dependence and error norms are given in [the rotation paper](releases/v1.22.0/planesample.pdf) and the [comparison table](RESEARCH.md#from-characters-to-exact-edges).

## Applications

For the plane use [the angular band argument](releases/v1.16.0/bands.pdf) and [Corollaries 2 and 15](releases/v1.21.0/double.pdf). A finite algebraic graph of chromatic number six has order below $2^{2^{2^{92}}}$. The enclosing Cartesian square need not itself be critical. In three dimensions the applications and their numerical bounds are in [spherical projection](releases/v1.22.0/spatialplus.pdf) and [great circles](releases/v1.22.0/tree.pdf). Passing to a vertex-minimal noncolourable induced subgraph gives the corresponding exact chromatic number. A bound on a forced fraction of monochromatic edges pertains to the designated weighted or selected graph.

In the [heptagon problem](releases/v1.22.0/directions.pdf) the three comparisons start with fixed coordinate lists. The additive obstruction concerns homomorphisms from the indicated module into the group of order five. Ordinary five-colour extensions are supplied for the minimizing configurations. For the [prefix problem](releases/v1.22.0/prefix.pdf) the scalar order is part of the assertion.

## Evidence and destination

The [first public edition](verification/releases.md) contains the TeX and PDF articles, working notes, data, standard-library Python programs and linked records under the Hadwiger–Nelson directory of Astra 6.3 Math. The [edition inventory](verification/editions.md) lists the source versions, edits and omissions. Attributions to unpublished and preprint antecedents are distinguished from mathematical premises. External supplied graph lists enter only the named file comparisons. Claims about general measurable colourings are separate from the finite implications. The proofs of formalizability are mathematical arguments. No kernel-checked formal development is asserted.
