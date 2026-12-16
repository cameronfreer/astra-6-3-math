# A bounded finite return size on an orbit of finite modifications

Work here in a model of ZFC, for instance a single layer in a tower.
Put \(\nu=\omega_1\), \(G=[\nu]^{<\omega}\) with symmetric difference
as addition, and \(C=x+G\) for one \(x\subseteq\nu\). Allow one fixed
set-of-ordinals parameter throughout ordinal definitions and write
\(H\) for the corresponding HOD. Suppose \(C\) is ordinal-definable
and every nonempty ordinal-definable subset of \(C\) is uncountable.
Use \(p,q\) for nonempty ordinal-definable subsets of \(C\).

This note studies the orbit inside the layer. Applying these statements
to a larger universe requires the same closure properties for the
definitions and the same cardinal bounds in the layer. An externally
defined predicate need not be an element of the layer.

## A uniform bound

Define \(d(p)\) to be the least \(k\) for which there is \(a\in C\)
and an uncountable pairwise disjoint family of \(k\)-element sets \(F\)
such that \(a+F\in p\) for every \(F\) in the family. Each \(d(p)\)
exists and is positive. Indeed write members of \(p\) as \(x+g\)
and take an uncountable delta system of the finite sets \(g\).
Absorb its root into \(x\). Equivalently, one can require \(F\)'s
above every bound in \(\nu\). Regularity gives a disjoint family by
recursion in this formulation.

**Lemma 1.** The integers \(d(p)\) have a finite maximum \(d\).

**Proof.** Suppose \((p_i:i<\omega)\) is a uniformly ordinal-definable
sequence of conditions. Choose \(\delta<\nu\) such that
\[
 q=\{z\in C:(\forall i<\omega)(\exists h\in[\delta]^{<\omega})
                          \ z+h\in p_i\}
\]
is nonempty. Such a \(\delta\) exists by choosing a point of each
\(p_i\), taking their finite differences from a common point and
bounding their supports. Thus \(q\) is a condition. For a witness
\(a+F\in q\) to \(d(q)\) and a fixed \(i\), some single shift
\(h\in[\delta]^{<\omega}\) puts uncountably many of the \(a+F\)'s
in \(p_i\). Use the point \(a+h\) and these same sets \(F\) to see
that \(d(p_i)\le d(q)\). If the displayed integers were unbounded
over all conditions, taking the least ordinal definition witnessing
\(d(p_i)>i\) would contradict this conclusion. \(\square\)

Any nonempty definable subset of a condition with \(d(p)=d\) still
has value \(d\). In the rest of the note only such conditions are
used. In the construction of \(q\) in Lemma 1, if any \(p_i\) has
value \(d\), so does \(q\).

## A countably complete ideal

For \(E\subseteq[\nu]^d\) and a condition \(p\), let
\[
 A_E(p)=\{a\in C:\text{uncountably many pairwise disjoint }F\in E
                                  \text{ satisfy }a+F\in p\}.
\]
For \(E\in H\), call \(E\) small if \(A_E(p)=\varnothing\) for
some condition with \(d(p)=d\).

**Lemma 2.** The small sets form a proper countably complete ideal in
\(H\) containing \(\{F:F\cap\delta\ne\varnothing\}\) for every
\(\delta<\nu\).

**Proof.** The ideal is defined in the ambient model by ordinal
definitions, and its elements belong to \(H\), so it belongs to \(H\).
For a sequence of small sets in \(H\), choose witnessing conditions
\(p_i\) by their least definitions. Use the condition \(q\) of
Lemma 1. If \(a\) witnessed membership in \(A_{\bigcup_i E_i}(q)\),
uncountably many sets \(F\) in the witness would belong to one
\(E_i\). As before a fixed \(h\) would put uncountably many of
the corresponding points in \(p_i\), contradicting the choice of
\(p_i\). Downward closure, properness and the assertion about
bounded initial intervals follow from the definitions. \(\square\)

In particular, suppose \(H\) has an injection of \(\nu\) into the
reals. Then there is an ordinal-definable map \(b:\nu\to 2^\omega\)
whose values are linearly independent over \(\mathbb F_2\). One may
code the finite prefixes of the reals in an injection by subsets
of \(\omega\), giving an almost disjoint family. The maps
\[
       \chi_j(F)=\sum_{\alpha\in F}b(\alpha)(j)\pmod2,\quad j<\omega,
\]
jointly separate all the finite sets. Some \(\chi_j\) takes both
values on positive sets. Otherwise the countably many large fibers
would have large intersection by Lemma 2, although their intersection
has at most one member. This conclusion uses no measurability
assumption.

## Returns at each point

**Lemma 3.** Let \(E\) be positive in \(H\) and let \(d(p)=d\).
For every \(y\in p\) and \(\delta<\nu\), there is \(F\in E\) above
\(\delta\) with \(y+F\in A_E(p)\).

**Proof.** First remove all sets meeting the bounded interval, which
does not affect positivity. The set \(r\) of counterexamples in \(p\)
would be ordinal-definable, and if nonempty it would have \(d(r)=d\).
Take \(a\in A_E(r)\). Any of its witnessing points \(y=a+F\in r\)
has \(y+F=a\in A_E(p)\), a contradiction. \(\square\)

Consequently for every \(y\in p\) one can choose a \(d\)-set
\(F\in E\) as high as desired and then uncountably many pairwise
disjoint \(G\in E\) above \(\max F\) with
\[
                              y+F+G\in p.
\]
This yields finite cubes inside \(p\). At a step with previously
chosen axes \(H_0,\ldots,H_{k-1}\), take the nonempty condition
\[
            q=\bigcap_{I\subseteq k}
                         \left(p+\sum_{i\in I}H_i\right)
\]
containing \(y\). Apply the same assertion to \(q\) and any new
positive \(E_k\), obtaining \(H_k=F_k+G_k\) above all earlier axes.
The full enlarged cube with base \(y\) remains in \(p\). This can
be continued for \(\omega\) steps in the layer. The resulting list
of axes need not belong to \(H\). Every finite sum preserves
membership of this one point, and no infinite sum is asserted.

## Why a linear splitting is insufficient

If a definable primitive \(u:C\to\mathbb F_2\) satisfies
\(u(a+F)=u(a)+\chi(F)\), refine \(p\) so that \(u\) is constant
there, say \(i\). A point \(a\) contributing to \(A_E(p)\) then
has \(u(a)=i+\chi(F)\) for each contributing \(F\). For a parity
whose two fibers are positive, both types of point exist. There
is no contradiction, since the point \(a\) need not belong to \(p\).
The actual returns supplied by Lemma 3 are \(F+G\), and \(\chi(F+G)\)
vanishes when \(F,G\) lie in the same parity fiber.

For a quadratic refinement let \(M:\nu^2\to\mathbb F_2\) be a
definable symmetric matrix, zero on the diagonal. Suppose every
linear parity has a definable primitive and choose primitives
\(u_\alpha\) for the rows of \(M\) by least definitions. Prescribe
the change along a single flip at \(\alpha\) to be \(u_\alpha(y)\)
at \(y\). A flip followed by its inverse contributes zero by the
zero diagonal. Interchanging successive distinct flips preserves
the sum by symmetry. Hence the prescription integrates along finite
paths to a definable binary cocycle on \(C\). If this cocycle has
a definable primitive \(w\), pass to a condition \(p\) of value
\(d\) where \(w\) is constant. For every two axes of any of the
above cubes the four vertices give
\[
  0=w(y)+w(y+H)+w(y+K)+w(y+H+K)
    =\sum_{\alpha\in H,\,\beta\in K}M(\alpha,\beta).
\]
Thus one obtains arbitrary finite and countably infinite sequences
of mutually orthogonal axes with the stated positive-set control.
The freedom to choose the second half of each axis within a
monochromatic fiber, and the lack of a uniform definition of the
whole sequence, remain barriers to converting these constraints
into a parity without a primitive.
