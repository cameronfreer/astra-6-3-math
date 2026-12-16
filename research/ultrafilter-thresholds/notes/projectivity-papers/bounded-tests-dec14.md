# Only low parameter values matter in the obstruction at level three

Research note, 14 December 2026

Let \(R=2^\omega\), \(X=\mathcal P(R)\) and
\(I=\mathcal P(X)\). Work in ZF. Assume an increasing exhaustion
of \(R\) by \(B_n=R\cap M_n\), where
\(M_n=L[x_n]\) are increasing inner models. We assume the
uniform presentation of the layers, with no simultaneous choice of
generators. Put \(\nu=\omega_1^L=\omega_1\), \(\kappa=\nu^+\).
Assume
\[
                   \mathcal P(\kappa)=
                       \bigcup_{m<\omega}\mathcal P(\kappa)^{M_m}.
                                                               \tag{1}
\]
This is the conclusion of the ordinal-capture part of
[the projective tests](projective-capture-dec14.md).
Write \(X_n=\mathcal P(B_n)\). For the applications to a
projective sentence assume also the interpretation of \(H_\kappa\)
there. In particular all the individual members of \(X_n\)
are coded, though the set \(X_n\) need not itself have a code.

Fix arbitrary tests, uniform in \(n\),
\[
    P(n,\xi,x)\in\{0,1\},\qquad Q(n,\xi,x)\in R
                \qquad(\xi<\kappa,\ x\in X_n).
\]
One may use a prescribed finite list of tests by ordinal pairing.
For \(x\in X_n\) set
\[
                 s_n(x)=\{\xi<\kappa:P(n,\xi,x)=1\}.
\]
Define \(L_{m,n}\subseteq X_n\) by two requirements on \(x\):
\[
 \begin{split}
       &s_n(x)\cap\alpha\in M_m \qquad(\alpha<\kappa),\\
       &Q(n,\xi,x)\in B_m\qquad(\xi<\kappa).
 \end{split}                                                     \tag{2}
\]
The second requirement is redundant if all the individual
output bits are included in \(P\) via a bounded coding. We
keep it visible for applications. The first requirement uses
only proper initial segments and is meaningful even when the
whole profile has size \(\kappa\).

## 1. The uniform bound

**Lemma 1.** For every \(a\subseteq R\) there is an \(m\) such
that \(a\cap B_n\in L_{m,n}\) for **every** \(n\). In fact
the whole sequence of profiles belongs to \(M_m\).

**Proof.** Code the sequence \((s_n(a\cap B_n):n<\omega)\)
by one subset of \(\kappa\), using ordinal pairing in \(L\).
Apply (1). The same argument, coding also a digit index, handles
the real outputs. Alternatively the outputs form a wellorderable
set of reals. Any such set is contained in a single \(B_j\),
since otherwise the first real outside each \(B_j\) in a fixed
wellorder gives a sequence coded by one real. That real belongs
to some \(B_j\), a contradiction. Enlarge \(m\) to include all
the bounds. \(\square\)

The real-output assertion alone needs no hypothesis (1).
The proof also allows the tests to take finitely many further
real arguments from one fixed \(B_e\). Use a single wellordering
of \(B_e\) in \(M_e\), of order type at most \(\nu\), and a
common bound \(m\ge e\). When using (2) in this version, require
the two conditions for each choice of the further arguments.
The bound \(m\) is an output. One cannot assume \(m=e\).

## 2. The implication of a free ultrafilter

Assume that no free ultrafilter exists on
\(\mathcal P(\mathcal P(\kappa))\). In the application this
follows from (1), the increasing second uncountable cardinals
of the layers cofinal in \(\kappa\), and the absence of a
free ultrafilter on the integers. See the last assertion
of Section 4 of the projective tests.

For fixed \(m,e\) allow any relation test
\(\Phi(m,n,\gamma,r,\bar x)\), with
\(\gamma<\kappa,\ r\in B_e^{<\omega}\) and
\(\bar x\in X_n^{<\omega}\). The choice of \(e\) is **not**
required to precede the choice of \(m\) if (2) was defined
without reference to \(e\).

**Proposition 2.** If \(U_3\) holds, there is \(m\) such that
for every \(e\), every \(\Phi\) as above and every finite
\(k>0\), for all sufficiently large \(n\) there are distinct
members \(x_0,\ldots,x_{k-1}\) of \(L_{m,n}\) satisfying all
the following equivalences:
\[
 \Phi(m,n,\gamma,r,x_0,\ldots,x_{i-1},x_i)
 \ \longleftrightarrow\
 \Phi(m,n,\gamma,r,x_0,\ldots,x_{i-1},x_j)
                    \quad (i\le j<k,\ \gamma<\kappa,\ r\in B_e^{<\omega}).
                                                               \tag{3}
\]

**Proof.** Use a free ultrafilter \(U\) on \(I\), and call
\(Y\subseteq X\) positive if
\[
 \{A\in I:(A\triangle A_*)\cap Y\ne\varnothing\}\in U,\qquad
 A_*=\{a\in X:\{A\in I:a\in A\}\in U\}.
\]
Singletons are small and \(X\) is positive. A map from a
positive set to \(\mathcal P(\kappa)\) has a positive fiber.
Otherwise
\(A\mapsto f[(A\triangle A_*)\cap Y]\)
would send \(U\) to a free ultrafilter on
\(\mathcal P(\mathcal P(\kappa))\), as the image is nonempty
almost everywhere but omits each fixed element almost everywhere.
The same holds for smaller codomains.

Apply this to the least bound in Lemma 1 and fix a positive
fiber \(Y\) of bound \(m\). This choice does not involve \(e\),
\(\Phi\) or \(k\). Now fix them. For any finite prefix of
previously chosen elements \(a_0,\ldots,a_{i-1}\in Y\), code
all answers of \(\Phi\) on the restrictions of
\((a_0,\ldots,a_{i-1},a)\) to all \(B_n\) by one subset of
\(\kappa\), using a single \(M_e\)-wellordering of \(B_e\).
Restrict to a positive fiber of this map on the remaining
positive set, take one member \(a_i\), and delete it before
continuing. Only \(k\) choices are made. The answers persist
on all smaller fibers, and each restriction lies in \(L_{m,n}\)
by definition. For all sufficiently large \(n\) the \(k\)
restrictions are distinct, since there are finitely many
inequalities and \(B_n\) increases to \(R\). They give (3).
\(\square\)

In particular the finite-group obstruction need only hold on
the \(L_{m,n}\)'s, separately at each \(m\). It is enough that
for every \(m\) there be some \(e,d<\omega\) and unboundedly
many \(n\) such that all unary classes of the indicated test
**inside** \(L_{m,n}\) are finite with relational automorphism
groups of derived length at most \(d\). Use the finite table
enlargement of Section 5 of the projective tests on that
restricted domain and take \(k=2^d+1\).

## 3. A sufficient local presentation

An alternative criterion avoids the need to compute the
automorphism groups of full unary type classes. Suppose that
for every \(m\) there are \(e,d\) such that, at unboundedly
many \(n\), a family \(\mathcal F_{m,n}\) of finite subsets
of \(X_n\) covers \(L_{m,n}\). Assume that each such finite
set is specified by an index \((\gamma,r)\) as in (3), and
that for each one the group of permutations preserving a
uniform family of finite-arity tests with the same allowed
index space has derived length at most \(d\). There is no
requirement on the rest of \(X_n\).

Then \(U_3\) fails. Include membership in the specified sets
among the unary tests. All the entries of a list as in (3)
must lie in any such finite set containing its first point.
For each indexed set include also the finite table tests
on that set. If a required matching of marked positions
cannot be realized by its group, finitely many relations
already exclude all permutations inducing the proposed
matching. A finite table for these relations with the marked
positions distinguishes the tuples. Thus (3) gives an
end-homogeneous list for the group. Its length is at most
\(2^d\) by Lemma 3 of [the restriction note](restriction-ideal-dec14.md).

For instance a finite cyclic torsor with its group difference
relation permits no such triple, whatever its size. The same
direct conclusion holds for an **infinite** set equipped with
definable pair labels from a space coded by \(\kappa\) many
bits, provided distinct second arguments have distinct labels
at every fixed first argument. Indeed (3) at \(i=1\) would
give identical labels for \((x_0,x_1)\) and \((x_0,x_2)\).

## 4. Projective scope

Using fixed projective formulas on the codes of \(H_\kappa\),
all of (2) is projective. For each \(\alpha<\kappa\) the
profile segment has a code since it is a subset of
\(\alpha\). Test its defining entries and membership in
\(M_m\) by the layer test of Section 3 of the projective
tests. A finite set in Section 3 above is given by a finite
list of codes exhausting a specified predicate. Membership
in its automorphism group is tested by permutations of the
finite list and quantification over the allowed indices and
finite tuples. All of this uses fixed formulas, with no
truth predicate for arbitrary formulas of the universe.

The distinction matters for the
[prime-power argument](prime-spectrum-dec14.md). There an
obstruction can arise on a countable class \(D\) having a
high real uniformly definable from \(D\). If this assignment
is expressible by the fixed test \(Q\), and the label codes
\(D\), that label is automatically **outside** \(L_{m,n}\)
as soon as the recovered real lies outside \(B_m\).
The local ambiguity at that class need not be bounded in
the proposed lower-bound argument. This does not control the
global case \(D=Y\) of the prime-power argument, nor does
it construct a model of the hypotheses.

## 5. Which sets of generators a low label can name

Assume the full hypotheses of Section 4 of
[the projective tests](projective-capture-dec14.md), using
either version of approximation there. Write
\(\lambda_j=\omega_2^{M_j}\) and
\[
        Y_j=\{y\in R:R\cap L[y]=B_j\}.
\]
For \(b<j\) and \(y\in Y_j\), let \(f_{b,y}\) be the first
surjection \(\nu\to\lambda_b\) in the canonical wellorder
of \(L[y]\). This exists because \(\lambda_b<\lambda_j\).
Its graph has a code in \(H_\kappa\), and the canonical
order is computed there by the level calculation of
Section 3 of the projective tests. In particular the maps
\((b,j,y)\mapsto f_{b,y}\) on the indicated domains are
uniformly projective on codes.

**Lemma 3.** Suppose \(\varnothing\ne D\subseteq Y_j\).
If for every \(\xi<\nu\) the set
\[
                  S_\xi(D)=\{f_{b,y}(\xi): y\in D\}
\]
is countable, a real outside \(B_b\) can be obtained from
\(D,b,j\) by a fixed projective formula on codes. In
particular this holds for every nonempty countable \(D\).

**Proof.** Each \(S_\xi(D)\) has countable order type.
Enumerate it by the first constructible enumeration of that
order type composed with the increasing isomorphism.
These choices give a surjection
\(g:\nu\times\omega\to\lambda_b\), since one element
of \(D\) already has full range. Code the prewellordering
induced by \(g\) as a subset \(c\) of \(\nu\), using a
fixed constructible bijection for the coordinates.
Then \(c\notin M_b\). If \(c\) belonged to \(M_b\),
the prewellordering would have that same length there,
contrary to the definition of \(\lambda_b\).

By capture at \(\nu\), choose the first \(l>b\) with
\(c\in M_l\). If all its proper initial segments belonged
to \(M_b\), they would belong to \(M_{l-1}\), contradicting
adjacent weak approximation at the regular cardinal \(\nu\).
The stronger countable approximation variant gives the same
conclusion since every countable subset of \(\nu\) in
\(M_{l-1}\) is bounded there. Encode the least
\(c\cap\delta\notin M_b\), \(\delta<\nu\), by the first
constructible enumeration of \(\delta\). Its real code
cannot belong to \(B_b\). Each of the operations just
used is a fixed formula on \(H_\kappa\), with the layer
tests as in Section 4 above. \(\square\)

This proof is insensitive to how \(D\) is presented. For
example, \(D\) can be the set of all generators from which
a given label passes a specified test. The set itself lies
in \(H_\kappa\), being a subset of \(B_j\). There is no
need for a wellorder of \(D\) as an input. In particular
the high real function on countable generator classes used
in [the reaping argument](reaping-tower-dec14.md) has this
direct definition when the stated tower assumptions hold.

For the full low condition (2) there is a stronger conclusion.
Fix any projective definition of
\(D=D(n,x,b,j,\gamma)\subseteq Y_j\) from a label \(x\),
the indicated integers and an ordinal \(\gamma<\kappa\).
Include in the profile \(P\) all the bits of the relation
\[
             S(D)=\{(\xi,\eta):\xi<\nu,\ 
                         \eta<\lambda_b,\ \eta\in S_\xi(D)\}.
\]
Use the indices \(b,j,\gamma,\xi,\eta\) coded by ordinary
ordinal pairing. At fixed \(b,j,\gamma\) all these indices
are bounded below \(\kappa\). Indeed their input coordinates
are bounded there, and the initial segment of the pairing
order up to a fixed bound has cardinality at most \(\nu\).

**Corollary 4.** Suppose \(x\in L_{m,n}\), \(j>b\ge m\),
and \(D\ne\varnothing\). Then \(S(D)\in M_m\). In \(M_m\)
at least one \(S_\xi(D)\) is unbounded in \(\lambda_b\)
and has cardinality \(\lambda_b\).

**Proof.** The first assertion follows from (2) and the
boundedness of the indices. The ordinal \(\lambda_b\) is
a regular cardinal in \(M_m\), since it is one in \(M_b\)
and \(M_m\subseteq M_b\). The union of the sets \(S_\xi(D)\)
is all of \(\lambda_b\). It cannot be covered by \(\nu\)
bounded subsets in \(M_m\). \(\square\)

One can include all the refinements
\[
          D_{\vec\xi,\vec\eta}
         =\{y\in D:f_{b,y}(\xi_i)=\eta_i
                                  \text{ for each }i<k\}
\]
in the same profile by finite tuple coding. Every nonempty
such refinement must still have an ordinal coordinate with
unbounded range. More generally this applies to any fixed
family of projective refinements with the indicated index
space. Thus a low label cannot determine a generator even
up to pointwise bounded alternatives. The observation
does not forbid families with large ranges at the nodes,
as one expects for a homogeneous collapse.

## 6. Countable transversals suffice

The following strengthening of Lemma 3 does not require a
canonical countable support. It suffices that a countable
support meeting every alternative exists.

**Lemma 5.** Let \(\nu=\omega_1^L=\omega_1\) and let
\((f_y:y\in Y)\) be a given family of surjections
\(\nu\to\lambda\), where \(\lambda>0\) is an ordinal.
Let \(\mathcal E\) be a nonempty family of countable subsets
of \(Y\). Suppose some countable \(S_0\subseteq Y\) meets
every member of \(\mathcal E\). There is a surjection from
\(\nu\) onto \(\lambda\) uniformly definable from the given
family of maps and \(\mathcal E\), without \(S_0\) as a
parameter.

**Proof.** For \(\eta<\lambda\) put
\[
     h(\eta)=\min_{S\in\mathcal E}
          \sup_{y\in S}\min\{\xi<\nu:f_y(\xi)=\eta\}.
\]
The inner minima exist, and the suprema lie below \(\nu\)
by regularity. For each \(\alpha<\nu\) we have
\[
              \{\eta:h(\eta)\le\alpha\}
                 \subseteq \bigcup_{y\in S_0} f_y[\alpha+1].
\]
Indeed a set \(S\) witnessing \(h(\eta)\le\alpha\) meets
\(S_0\), and any point of that intersection supplies the
required value. The right side is countable as an image of
the product of two countable sets. In particular every
fiber of \(h\) has countable order type. Map each \(\eta\)
to the pair consisting of \(h(\eta)\) and its position in
that fiber. This is an injection into \(\nu^2\) defined from
the stated data. Ordinal pairing and inversion with default
value zero give the desired surjection. \(\square\)

Thus every nonempty pairwise intersecting family of countable
supports suffices. There is no need for an invariant member,
an invariant transversal or an enumeration of the family.
For \(Y=Y_j\), \(\lambda=\lambda_b\) and
\(f_y=f_{b,y}\), the same proof as in Lemma 3 gives a high
real. In this assertion the argument over \(H_\kappa\)
may range over all countable \(S\) satisfying a fixed
projective predicate. The entire family of such sets need
not belong to \(H_\kappa\), since a minimum is computed by
existential quantification over individual \(S\) and an
ordinal comparison. The individual sets have real codes.

For the full profile (2) one can even omit approximation in
this step. Include the graph of the resulting injection
\(\lambda_b\to\nu^2\) in the profile by bounded ordinal
pairing. If \(j>b\ge m\) and \(x\in L_{m,n}\), the graph
would be in \(M_m\), contradicting that \(\lambda_b\) is
a cardinal above \(\nu\) there. This is independent of the
use of approximation to establish (1).

**Corollary 6.** For any one of the fixed tests just described,
a low label \(x\in L_{m,n}\) with \(j>b\ge m\) admits either
no such supports or supports disjoint from every specified
countable subset of \(Y_j\). In particular, if it has at
least one support, it has two disjoint supports.

One can use the same argument for any set \(Y\) of objects in
\(H_\kappa\) with the indicated uniformly given surjections.
There is no requirement that an individual \(y\) generate
an entire layer. For example, it may code a single generic
collapse in a row of independent copies.
