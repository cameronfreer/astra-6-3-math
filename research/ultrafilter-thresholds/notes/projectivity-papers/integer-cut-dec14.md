# Conservative integer cuts and a limitation of finite approximations

Use externally countable models, with no assumption of standard
integers or wellfoundedness. For an initial segment \(I\subseteq
\omega^N\), write
\[
      \mathrm{SSy}_I(N)=
        \{a\cap I:N\models a\subseteq\omega\},
\]
where the trace is taken externally using the model's membership
relation.

## 1. A conservative end extension on the integers

**Lemma.** Every countable \(M\models\mathsf{ZF}\) has a countable
elementary extension \(N\) such that \(I=\omega^M\) is a proper
initial segment of \(\omega^N\) and
\[
                      \mathrm{SSy}_I(N)=\mathcal P(\omega)^M.
\]
Here the right side means the external extensions of the reals
of \(M\). For every set-forcing extension \(N[G]\), including
any intermediate symmetric extension, the same equality holds.
Consequently the full second-order structure on this external
cut has exactly the original projective theory.

**Proof.** Use the elementary diagram of \(M\), a constant \(c\)
for an integer above the old integers, and countably many fresh
constants for the usual Henkin construction. At a given step
there is a finite ordinary condition \(\psi(c,\vec z,\vec v)\)
with old parameters. For finitely many designated fresh real
constants \(z_j\), a trace \(r_j\in\mathcal P(\omega)^M\)
has been prescribed. The liveness requirement on these finite
data is the following first-order assertion in \(M\):
\[
   \forall n\in\omega\ \exists c\in\omega\ \exists\vec z,\vec v\
       \left(c>n\ \land\ \psi(c,\vec z,\vec v)
                \ \land\ \bigwedge_j
                  (z_j\subseteq\omega\ \land\
                    z_j\cap n=r_j\cap n)\right).
\]
This holds initially. At every finite partition into alternatives
of the current ordinary condition one alternative is live. Otherwise
the bounds on the failures have a common upper bound. One may also
introduce a new witness constant whenever the current condition
requires an existential assertion.

If a new constant \(z\) is required to be a real, form in \(M\)
the binary tree of finite strings \(\sigma\) for which adding the
ordinary requirement \(z\supseteq\sigma\), in characteristic
function notation, leaves the condition live. Every internal
level is nonempty. Otherwise the internally finite collection
of failure bounds, taking the least bound for each string, has
a maximum in \(M\). An instance of liveness beyond that maximum
would give a prohibited string. The tree has a branch \(r\)
in \(M\), by taking the first successor with arbitrarily long
extensions at each step. Prescribe \(r\) as the trace of \(z\).
For each \(n\), the liveness of the string \(r\restriction n\)
gives the required instance of the new liveness condition.

Likewise, if a constant is required to be an integer less than a
given integer \(a\) of \(M\), it can be required to equal one
specific \(b<a\) of \(M\) while preserving liveness, by the same
internally finite maximum argument. Schedule this test for all
constants and all old bounds, deciding first whether the inequality
holds. Schedule the real test for each constant in the same way.
Interleave these tasks with decisions of all formulas, witnesses,
the elementary diagram, and the inequalities \(c>a\) for old
integers \(a\). The prescriptions on traces mean that each of their
individual digit requirements must hold in the final theory.
Every finite subset is satisfied in \(M\) by liveness at a large
enough old integer. The Henkin model therefore has the asserted
properties.

Finally take any \(a\subseteq\omega\) in \(N[G]\). Its restriction
to \(c\) belongs to \(N\), since the binary string of length \(c\)
is coded by an integer and forcing does not change the integers.
This argument is internal and applies even when \(c\) is nonstandard.
Extending that old string by zeros gives a real of \(N\) with the
same trace on \(I\). The reverse inclusion is immediate. \(\square\)

## 2. Why this does not transfer arbitrary choice principles

The trace identity by itself is an assertion about an external
two-sorted structure. It does not make the cut the integer sort
of a model of set theory carrying the ultrafilter of \(N[G]\).
There are two elementary obstructions to the most direct attempts.

First, on the internally finite domain \(2^c\) quotient by equality
on \(I\). Any internal predicate invariant under this equivalence
is decided by a single prefix length in \(I\). Indeed if there is
a disagreeing pair, maximize their common prefix length among all
disagreeing pairs, internally. This maximum lies in \(I\), since
otherwise the chosen pair agrees on \(I\). Its successor is the
required bound. The test on that finite level is coded by an
integer of \(I\), since \(I\) is closed under the relevant old
arithmetic operations. Thus this method produces only old clopen
tests. In particular it cannot even represent all subsets of the
trace reals required by separation.

Second, all ultrafilters on any internally finite iteration of
power sets of \(2^c\) are internally principal. Restricting to
invariant predicates and pushing to a quotient on which the
generating point has a trace leaves a principal filter. Simply
discarding the generating point requires a separate verification
that the retained predicates still represent an ultrafilter
and that separation and power set hold in the new structure.

At level three an additional obstruction concerns the ground
set \(X=\mathcal P(R)^M\). If \(M\models V=L(R)\), then in
every extension \(X\) still has a covering by an ordinal-indexed
family of images of the ground reals, by least ordinal definitions
with a real parameter. If there is no free \(U_2\), and an
ultrafilter \(U\) on \(\mathcal P(X)\) is closed under
ordinal-indexed intersections, it must be principal. To see this,
let \(A=\{x\in X:\{B:x\in B\}\in U\}\). On each piece the trace
of \(U\) on the power set of that piece is principal, by the
injection into \(\mathcal P(R)\) from inverse image under the
given surjection. Its generating point must be the corresponding
restriction of \(A\), by testing individual coordinates.
Intersect these ordinally many measure-one requirements. This
gives \(\{A\}\in U\).

Thus a forcing which only colors the old \(X\), with no new
subsets of \(R\), cannot address the hard case by producing an
ordinally complete ultrafilter. A successful cut argument still
needs a construction of the higher sorts over the cut, including
genuinely new sets of reals or a different way around this
obstruction.
