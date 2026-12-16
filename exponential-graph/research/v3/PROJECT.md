# EG · Primitive recursive approximation on the exponential graph

The target is a paper argument in classical mathematics. Treat the unpublished external results specified in the manuscript as hypotheses.

## Main target

Let $u=2\pi i$. In dimension $D=1+2m+b$ use the graph of coordinatewise complex exponentiation with variables $(u,z,\exp z,x)$ for $z\in\mathbb C^m$ and $x\in\mathbb C^b$. We seek a simultaneous correction theorem in which the logarithmic height and requested precision enter through an integer $H\ge2$ and an exponent depending only on $D$. For $\|z\|_\infty\le H$, $\|x\|_\infty\le e^H$, kill every integer polynomial of total degree and log coefficient size at most $H$ whose absolute value is below $\exp(-H^{c(D)})$, by moving less than $\exp(-H)$ along the graph. The same point must work for every test. The function $c$ must have a primitive recursive majorant. Seek also a smooth algebraic locus at the corrected point with full rank for the remaining logarithm equations after accounting for multiplicative relations. Include real correction where $z,x$ are real.

## Applications and bounds

Obtain separation for exponential expressions with locally isolated values, including rational tetration starting at one with base $3/2$. Specify integer algorithms. For the tower, bound bit operations by a function in a fixed finite level of the primitive recursive hierarchy, expressed also in Knuth notation. An existential threshold in a running time majorant is allowed. Distinguish it from an explicit numerical precision schedule. Keep unbounded zero searches separate from the bounded-box assertion.

## Trust and release

The method is based on the [OpenAI mathematics repository at d8a83e9](https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676). The proof must account separately for the extension to growing dimension. A fixed-dimensional comparison theorem alone does not give the required conclusion. There is no claim of independent validation of the imported preprints, kernel checking, priority, or optimal complexity.
