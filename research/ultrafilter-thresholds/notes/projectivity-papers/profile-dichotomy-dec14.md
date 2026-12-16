# A dichotomy for restriction profiles

Write \(R=2^\omega\), \(X=\mathcal P(R)\), \(I=\mathcal P(X)\).
Use the notation of [the restriction ideal](restriction-ideal-dec14.md).
The ground structure in the type calculations is \(W=L(R)\).

## 1. When a positive fiber is needed

**Lemma 1.** Suppose \(U\) is a free ultrafilter on \(I\). Define
\[
 A_*=\{p\in X:\{A\in I:p\in A\}\in U\},\qquad D_A=A\triangle A_*.
\]
Call \(Y\subseteq X\) positive if
\(\{A:D_A\cap Y\ne\varnothing\}\in U\). If \(Y\) is positive
and \(f:Y\to Z\), either some fiber is positive or
\(\mathcal P(Z)\) carries a free ultrafilter.

**Proof.** In the second case use the pushforward by
\(A\mapsto f[D_A\cap Y]\). The image is nonempty almost
everywhere but omits each fixed \(z\in Z\) almost everywhere.
The ultrafilter is therefore free. \(\square\)

This observation requires no completeness of \(U\). In particular
the positive-fiber proof of Proposition 2 and Corollary 4 of
[the restriction note](restriction-ideal-dec14.md) needs only
the absence of a free ultrafilter on
\(\mathcal P(\mathcal P(\kappa))\), in place of the admissibility
of \(\mathcal P(\kappa)\). If the latter subdomain already
carries a free ultrafilter, the original level-three problem
has a positive answer in that universe by pulling back
subsets along a surjection \(R\to\kappa\).

## 2. The exact ordinal-coded obstruction

Assume that \(B_n\) is an increasing uniformly ordinal-definable
exhaustion of \(R\) in \(W\), with
\(\mathcal P(B_n)^W=\mathcal P(B_n)\), and that
\(\pi:R\to\kappa\) is an ordinal-definable surjection in \(W\).
For \(a\subseteq\kappa\), possibly outside \(W\), put
\[
            p(a)=\pi^{-1}(a),\qquad p_n(a)=p(a)\cap B_n .
\]

**Lemma 2.** Each \(p_n(a)\) is the unique element of its
ordinal-definable type in \(W\) among subsets of \(B_n\).
The sequence of the complete restriction profiles of \(p(a)\)
and \(a\) are interdefinable using the fixed presentation of
the profile tests.

**Proof.** Each \(p_n(a)\) belongs to \(W\), and its type
includes the test that membership is constant on the fibers
of \(\pi\) inside \(B_n\). It also answers, for every
\(\xi<\kappa\), the test whether some member maps to \(\xi\).
These tests determine it uniquely. The union of the positive
answers over all \(n\) is \(a\). Conversely \(a\) defines
all the individual restrictions, so defines the sequence of
their profiles. The argument applies also to the compressed
profiles of Lemma 1 of the restriction note, since each
restriction is then the unique point realizing that profile.
\(\square\)

Consequently, any proposed classification of *all* profiles by
an admissible palette must already classify arbitrary subsets
of \(\kappa\). A bound on the subsets of \(\omega_1\) in the
ordinal-definable closure of the profile cannot by itself
distinguish these special profiles from arbitrary ordinal input.

## 3. A normal form for a failure of capture

Suppose \(M_j=L[x_j]\) are increasing, uniformly definable
layers with all ordinals, \(B_j=R\cap M_j\) exhausting \(R\),
\(\nu=\omega_1^L=\omega_1\), and
\(\lambda_j=\omega_2^{M_j}\) increasing to
\(\kappa=\omega_2\). Assume every subset of \(\nu\)
belongs to some \(M_j\). No sequence of generators is
assumed. We use the countable ordinal sequence lemma of
[the upper-bound manuscript](ultrafilter-levels.tex), whose
proof by Jensen covering needs only this much capture.

Every wellorderable family of subsets of any fixed
\(\beta<\kappa\) lies pointwise in a single stage. Fix an
injection \(\beta\to\nu\) in a sufficiently late layer and
use it to reduce to \(\nu\). Otherwise the first member of
the wellordered family outside each \(M_j\) gives a sequence
of subsets of \(\nu\) coded by one subset of \(\nu\),
contradicting capture.

**Lemma 3.** If \(a\subseteq\kappa\) lies in no stage, then
for each \(j\) there is a least \(\alpha_j<\kappa\) such that
\(a\cap\alpha_j\notin M_j\). These ordinals increase weakly
and tend to \(\kappa\). Each \(a\cap\alpha_j\) is a fresh
subset of \(\alpha_j\) over \(M_j\) in a later stage, in the
sense that it is new but all its proper initial segments
belong to \(M_j\).

**Proof.** All proper segments of \(a\) belong to stages by
the preceding observation. If they all belonged to \(M_j\),
use one wellorder of \(\mathcal P(\kappa)^{M_j}\) in \(M_j\)
to code \((a\cap\lambda_n:n<\omega)\) by a sequence of
ordinals. That sequence belongs to some stage. A stage also
containing the wellorder recovers \(a\) by union. This proves
existence of the least failure, and convergence follows since
each fixed proper initial segment belongs to all sufficiently
late stages. \(\square\)

The same argument can be run for the least \(\alpha\) at which
*some* subset in \(\mathrm{HOD}_a\) fails to belong to \(M_j\).
The uniform bound for wellorderable families at each fixed
\(\beta<\kappa\) proves convergence again.

## 4. Weak approximation suffices under countable covering

Add the assumption that every set of ordinals countable in
a layer is covered by a set countable in \(L\).

**Lemma 4.** For sufficiently large \(j\), the \(\alpha_j\)
of Lemma 3 have uncountable cofinality in \(L\) and in all
the layers. Consequently capture of every subset of \(\kappa\)
follows if each adjacent pair \(M_i\subset M_{i+1}\) adds no
fresh subset of any ordinal below \(\kappa\) of uncountable
cofinality.

**Proof.** For each constructible countable \(b\subseteq\kappa\),
code \(a\cap b\) by a real using the least constructible
enumeration. These codes form a wellorderable family of reals,
which is contained in one layer. Otherwise the first real
outside each layer would form a sequence coded by one real,
contrary to exhaustion. Hence for all sufficiently large \(j\),
\(a\cap b\in M_j\) for every \(b\) countable in \(M_j\), by
covering such \(b\) by a constructible countable set and
restricting back.

Fix such a \(j\). A least failure \(\alpha=\alpha_j\)
cannot be a successor, since a final bit can be appended in
\(M_j\). If \(\operatorname{cf}^{M_j}(\alpha)=\omega\),
take a cofinal sequence \((\beta_i)\) there. In a later
stage containing \(a\cap\alpha\), form the ordinal indices
of \(a\cap\beta_i\) in a fixed \(M_j\)-wellorder of
\(\mathcal P(\alpha)^{M_j}\). Cover all these indices by
one constructible countable set. Thus in \(M_j\) there are
countable lists of possible values on each \(\beta_i\),
containing the correct answers. In \(M_j\) take the least
ordinal of disagreement for each distinct pair on each list.
Their union is one countable set \(b\). The single old trace
\(a\cap b\) identifies the correct answer on each list, so
the entire sequence of prefixes belongs to \(M_j\). This
contradicts the failure at \(\alpha\).

Countable covering prevents any of the layers from changing
an uncountable cofinality in \(L\) to countable cofinality.
Indeed a countable cofinal sequence would be covered by a
constructible countable set, whose intersection with the
ordinal would still be cofinal. At the first later stage
containing \(a\cap\alpha_j\), therefore, the preceding stage
has all its proper initial segments and the ordinal has
uncountable cofinality. This contradicts the indicated adjacent
weak approximation hypothesis. \(\square\)

This reduction does not rule out a tower with fresh subsets at
arbitrarily high ordinals of uncountable cofinality. It explains
where such failures must occur if the ordinal-coded alternative
of Lemma 1 is to be realized under countable covering.
