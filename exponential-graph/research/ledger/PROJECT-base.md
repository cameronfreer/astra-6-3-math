# Scope and targets

**EG, version 1.0.0.** This project develops a quantitative version of simultaneous correction on an exponential graph, starting from the rational tetration problem. The mathematical scope is that of the [manuscript](../../manuscript/exponential-graph.pdf). Use classical mathematics with choice. All bounds on bit operations are for deterministic machines.

## Graph targets

**EG1.** For all integers $a,b\ge0$, put $D=1+2a+b$, $p=(2\pi i,z,w,x)$ with $z\in\mathbb C^a$, $w_i=e^{z_i}$ and $x\in\mathbb C^b$. For integers $2\le H\le H_\infty$ require $|z|\le H_\infty, |\operatorname{Im}z|\le H, |x|\le e^{H_\infty}$ coordinatewise. For every integer $u\ge1$ seek a primitive recursive exponent $c(D,u)$ and one point on the graph within $e^{-H_\infty}$ of $p$ annulling every polynomial of value less than $\exp(-H_\infty^{c(D,u)})$ in modulus at $p$. Each test has total degree, coefficient field degree and joint affine logarithmic height at most $H$. Fields may vary by test. Preserve one prescribed real structure from §1 when it fixes $p$.

**EG2.** At the new point seek a smooth algebraic germ with equations in separate dependent coordinates, a basis of independent endpoints modulo torsion, integral multiplicative and period relations for the others, and full rank of the remaining logarithm equations with the algebraic ones. Bound the algebraic sizes and relation coefficients by $\max(H^{c(D,u)},H_\infty^{1/u})$. Require the simultaneous lower bounds, minors and radius of the algebraic germ theorem as modified by the separate bounds theorem.

**EG3.** For $t_0=1$, $t_{n+1}=(3/2)^{t_n}$, produce an integer algorithm computing the full floor, hence parity, for **every** $n\ge0$ in primitive recursive time in the numerical height. Give a bound in Knuth arrows and resolve the role of the additive constant. A precision search with a proved primitive recursive bound is allowed. Also treat arbitrary words with positive algebraic bases and a positive algebraic initial value. The inputs use dense integer polynomials and rational isolating intervals.

## Further targets

**EG4.** In the ordered real field expanded by exponentiation and arctangent, seek primitive recursive transformation to existential formulas, numerical decision over the rationals and algorithms for uniquely specified points. Separate geometric constructions, including those for named restricted Pfaffian chains, from numerical statements that need arithmetic comparison. Use the box and syntax conventions of the real formula sections for polynomial bounds at fixed dimension, counting the real argument variables and quantifier depth. Include separation and a power inequality independent of the number of atoms.

**EG5.** For the same exponential graph seek exact short integer relations at rank drops, bounds for the whole lattice on analytic branches, and bounds for generators of the vanishing ideal of a definable set over the rationals and over the algebraic numbers. Distinguish the existential complexity bounds from the explicit procedures with successively specified branches.

**EG6.** In an algebraic torus use defect equal to the dimension of the smallest torsion coset minus the dimension of the subvariety. Optimality means strict increase of defect on every strict irreducible enlargement in the ambient variety. Bound relation lattices and the sum of affine degrees for algebraic input by polynomials in $H$ with primitive recursive dimension dependence. For arbitrary complex coefficients bound the degree sum by a primitive recursive function of dimension and degree. Use these bounds for uniform Schanuel statements without an input bound on the point.

## Trust boundary and delivery

The arithmetic results are **conditional** on H1–H5 of §2, including the specific fixed-input assertions of three unpublished OpenAI manuscripts. H0 with H1 and H2a is a distinct route for the fixed-dimension statement. The topological and analytic constructions imported with those systems are also hypotheses. The real geometric transformations use ordinary mathematics and the published facts P1 and P2 in [the source inventory](../../verification/SOURCES.md). See the inventory for the assumptions in each application. No assertion of formal verification or independent validation of the preprints is intended.
