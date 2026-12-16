# Idempotents from coherent towers

The arbitrary-cofinality construction in
coherent towers (`agent-orthogonal-coherent-towers.md`) gives
an algebraic conclusion at the level of the full substitution
laws. It does not require a compact topology on the class of
variance-bounded laws.

## 1. Abstract argument

Let C be a set-sized nonempty semigroup. Suppose one can always
extend a coherently built tower through a limit ordinal by adding
a top stage. The data are \(a_\alpha\in C\) and
\(b_{\beta,\alpha}\in C\) for \(\alpha<\beta\), with
\[
      a_\beta=b_{\beta,\alpha} a_\alpha,\qquad
      b_{\gamma,\alpha}=b_{\gamma,\beta}b_{\beta,\alpha}
                                 \quad(\alpha<\beta<\gamma).
\]
At successors any prescribed multiplier in C is allowed.

There is a minimal nonempty principal left ideal L among sets
\(Ca=\{ta:t\in C\}\). Otherwise, starting at any a, choose a
strictly smaller principal left ideal at each successor. One
can realize a strict drop by a left multiplier. Indeed if
\(Cd\subsetneq Ca\), take \(v\in Cd\subset Ca\), so that
\(v=ta\) for some t, and \(Cv\subseteq Cd\).
The tower rule gives lower bounds at limits. This would give
a strictly decreasing chain of subsets of C with more than
\(|C|\) successor drops, which is impossible by choosing a
different element lost at each drop. For any \(a\in L\)
one has \(Ca=L\), so L is also minimal among all nonempty
left ideals.

For every \(a\in L\), right multiplication
\[
                         r_a:L\to L,\quad t\longmapsto ta
\]
is a **bijection**. Surjectivity follows since \(La\) is
a nonempty left ideal contained in L. For injectivity suppose
\(r_a\) is not one-to-one. Build a tower of length
\(\lambda+1\) with every successor multiplier a, taking
\(\lambda\) an infinite cardinal larger than \(|L|^2\).

Every multiplier \(b_{\beta,\alpha}\) belongs to L, since
it is a when \(\beta=\alpha+1\) and otherwise equals
\(b_{\beta,\alpha+1}a\). In particular there is no requirement
that the general limit construction be performed inside L.
For \(\alpha<\lambda\) put
\(p_\alpha=r_{b_{\lambda,\alpha}}\) and
\(p_\lambda=\operatorname{id}_L\). All these maps are onto.
For \(\alpha<\beta\) one has
\(p_\alpha=r_{b_{\beta,\alpha}}\circ p_\beta\).
Thus the kernel equivalence relations
\[
     E_\alpha=\{(s,t)\in L^2:p_\alpha(s)=p_\alpha(t)\}
\]
are decreasing. At every successor
\(p_\alpha=r_a\circ p_{\alpha+1}\), so the decrease is
strict by surjectivity of \(p_{\alpha+1}\) and the assumed
failure of injectivity of \(r_a\). This contradicts the size
of \(L^2\).

Now choose e in L with \(ea=a\). Since
\(e^2 a=ea\), injectivity gives \(e^2=e\). Moreover
\(ue=u\) for every \(u\in L\), either by the same argument
or by \(L=Ce\). For every \(a\in L\) this gives a unique
idempotent e in L with \(ea=a\). Different a need not
have the same such e.

## 2. Application to substitutions

Take C to be the variance class \(\mathcal C\) of
projective substitution (`agent-orthogonal-projective-substitution.md`)
§2. The hypotheses are exactly the composition and tower
properties there and in coherent towers §§1–3. For e above,
\[
        e\star e=e,\qquad R\star e\in L,\qquad
        \mathcal C\star(R\star e)=L
                       \quad(R\in\mathcal C).
\]
These are identities of the ultrafilters at every arity.

At arity n let \(Y_n\subset\beta(S^n)\) be the closure of
the laws of the n substituted words when the input tuple is
an arbitrary actual tuple and the multiplier is e. Right
substitution by e induces a continuous idempotent of
\(\beta(S^n)\), whose image is exactly \(Y_n\) by density
of principal points. In particular it is the identity on
\(Y_n\). Right substitution by any \(A\in L\) has the same
image, by the mutual left factorizations of A and e. It
induces a homeomorphism of \(Y_n\). To see this choose
\(B\in L\) with \(BA=e\); then right substitution by B is
a right inverse on \(Y_n\). Also one has \(AB\in L\) and \((AB)A=Ae=A\), whence \(AB\) is the
idempotent associated with A. As every idempotent in L acts
as the identity on its own image \(Y_n\), this supplies the
other inverse. The same argument holds in the Lipschitz
quotient by the projective coupling estimate.

For the scalar readout operator this says \(T_e^2=T_e\)
on all bounded functions. It need not say that \(T_e f\)
is constant. A diffuse nontrivial e as obtained here is not
an idempotent for the different operation of taking the
ordered concatenation of two independently sampled words
of equal weight.
