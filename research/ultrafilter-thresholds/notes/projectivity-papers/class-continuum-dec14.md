# Local cardinal bounds for the countable-class diagonal

The real approximation assumption in the countable-class argument
can be imposed at one class, after the construction has already
started. This permits a use of CH in a smaller inner model. In
the prime-power argument a cofinality assumption suffices.

Fix a real \(a\), put \(\nu=\omega_1^{L[a]}=\omega_1\), and let
\(M=L[b]\) contain \(a\). Let \(Y\) be the set of reals generating
\(M\) over \(L\), assumed \(\mathrm{OD}_a\), and let
\((E_\alpha:\alpha<\nu)\) be an \(\mathrm{OD}_a\) continuous
increasing chain from equality to union \(Y^2\). We assume that
its classes are countable already in \(M\). The proofs apply to
other domains with the same common definability and countability
properties. All ordinal definitions below are evaluated in the
ambient universe. For \(x\in Y\) and a class \(D\) containing
\(x\), put
\[
 H=\mathrm{HOD}_{a,x},\qquad H_D=\mathrm{HOD}_{a,D}.
\]
Here \(D\) is a single parameter. The model \(H\) is independent
of \(x\), since any two generators are mutually constructible.
In particular \(M\subseteq H\). We write \(\mathfrak c^N\)
for the initial ordinal measuring the continuum in a choice
model \(N\).

## 1. A cardinal comparison

**Lemma 1.** The extension \(H/H_D\) is ccc. In particular all
the displayed models and any intervening inner models of ZFC
have the same cardinals and cofinalities. If \(C\subseteq D\)
are classes then \(H_D\subseteq H_C\).

**Proof.** An ordinal code for a nonempty \(\mathrm{OD}_{a,D}\)
subset of \(D\) can be chosen by taking its least definition
code over a rank segment. The set of these canonical codes and
its partial order corresponding to inclusion belong to \(H_D\).
The model \(H_D\) contains \(L[a]\), so computes \(\nu\)
correctly. An uncountable antichain there would give \(\nu\)
pairwise disjoint nonempty subsets of \(D\) in the universe,
which is impossible. Each maximal antichain in \(H_D\) covers
\(D\), since any omitted part is itself definable over \(a,D\)
and ordinals. Evaluation at \(x\) therefore gives an \(H_D\)-generic
filter \(G_x\).

Both \(H_D\) and \(G_x\) are included in \(H\) in the appropriate
sense, since \(D\) is definable from \(a,x\) and ordinals.
Conversely, any subset \(A\) of an ordinal \(\beta\) in \(H\)
has a definition \(\varphi(\eta,a,x,\vec\gamma)\) of its
membership predicate. The sequence of codes of
\[
        \{y\in D:\varphi(\eta,a,y,\vec\gamma)\},\qquad\eta<\beta,
\]
with a special symbol for the empty set, belongs to \(H_D\).
Evaluation with \(G_x\) recovers \(A\). Since \(H\) satisfies
choice, coding transitive closures gives \(H=H_D[G_x]\).
Finally \(D\) can be recovered from any nonempty child \(C\)
and the stage at which \(D\) occurs. This proves the inclusions.
\(\square\)

This lemma alone does **not** show equality of the continua.
Evaluation recovers \(x\) from \(G_x\), but the argument does
not recover \(G_x\) from the bits of \(x\) by a Borel reading
with a code in \(H_D\).

## 2. The cofinality version of the prime-power theorem

Use the hypotheses of [the prime-power note](prime-spectrum-dec14.md)
on this generator domain, including the uniform assignment of a
non-\(\mathrm{OD}_a\) real \(z_\alpha(D)\) to every class.
Drop its compact approximation assumption (2). Let
\[
      \mu=\min\{\mathfrak c^{H_D}:D\text{ is a class at some stage}\}.
\]

**Theorem 2.** If \(\operatorname{cf}^H(\mu)=\nu\), the conclusion
of the prime-power theorem holds for every prime, with one common
layer for all primes and exponents. In particular it suffices for
CH to hold in one \(H_D\).

**Proof.** Choose the first stage \(\delta\) where the minimum
occurs and put
\[
          Y_0=\{x:\ x\in Y,\ \mathfrak c^{H_{[x]_{E_\delta}}}
                                                   =\mu\}.
\]
These data are ordinal definable over \(a\). For an
\(E_\delta\)-class \(C\subseteq Y_0\), choose the least
\(\mathrm{OD}_{a,C}\) definition of an increasing exhaustion
\((S_i(C):i<\nu)\) of the \(p\)-adic integers of \(H_C\)
by sets in \(H_C\) of cardinality \(<\mu\). This exists by
Lemma 1 and the cofinality assumption. The cardinal bounds
remain valid in \(H\). For any later class \(D\supseteq C\),
\(\mathfrak c^{H_D}=\mu\) by minimality and Lemma 1.

As in Section 2 of the prime-power note, assume bounded
\(p\)-exponent for the finite type groups, so that all the
required local and global \(p\)-adic primitives exist by the
finite quotient argument. Construct \(F_\alpha\) as in that
note, with zero shifts through stage \(\delta\). In particular
\(F_\delta\) may simply be zero. At a successor
\(\alpha+1>\delta\) in a class \(D\) meeting \(Y_0\), use
the same real table labels \(h_C\) for the current children
\(C\subseteq D\). For children with distinct labels and
\(x\in C\cap Y_0,\ y\in C'\cap Y_0\), require
\[
\begin{split}
 F_{\alpha+1}(y)-F_{\alpha+1}(x)
        \notin S_\alpha([y]_{E_\delta})-S_\alpha([x]_{E_\delta}).
                                                               \tag{1}
\end{split}
\]
Take a constructible continuous injection \(f\) of Cantor
space into the \(p\)-adic integers such that no signed sum of
four distinct values is zero. The elementary clopen refinement
argument in Section 3 of the prime-power note with forbidden
compact set \(\{0\}\) gives such an \(f\). For each
\(r\in\mathbb R^{H_D}\) propose \(b_C=f(h_C,r)\), interleaving
the two reals. For fixed \(x,y\) and a fixed target difference,
at most one \(r\) fails, by subtraction of the two failed tests.
In \(H\) there are fewer than \(\mu\) tests. Indeed \(D\) is
countable, each pair contributes fewer than \(\mu\) target
differences, and \(\operatorname{cf}^H(\mu)=\nu>\omega\).
All the local families used in this count belong to \(H\),
being definable from \(a,D\), ordinals and elements of \(M\),
with hereditary elements in \(H\). There are \(\mu\) candidates
in \(H\) by Lemma 1. Use the first successful
\(\mathrm{OD}_{a,D}\) real in order of least definition.
Use zero shifts on classes disjoint from \(Y_0\).

If \(u\) is the global \(\mathrm{OD}_a\) primitive supplied by
the same finite quotient argument, it is constant on every
\(E_\delta\)-class \(C\), because \(F_\delta=0\). Its value
there belongs to \(H_C\). Thus for some \(i<\nu\) the set
\[
   P=\{x\in Y_0:u(x)\in S_i([x]_{E_\delta})\}
\]
is nonempty and \(\mathrm{OD}_a\). For every
\(\alpha>\max(i,\delta)\), all children of an
\(E_{\alpha+1}\)-class meeting \(P\) have the same table by
(1). As in Section 3 of the prime-power note, for any fixed
\(\xi>\max(i,\delta)\) the value \(z_\xi([x]_{E_\xi})\) is
then constant on \(P\). Indeed this assertion holds within each
\(E_\xi\)-class, the entries for \((\xi,P)\) propagate it
through successors, and every pair appears sooner at limits.
The unique value is \(\mathrm{OD}_a\), a contradiction.
\(\square\)

## 3. Low parameters and a finite auxiliary parameter

Here the target is the binary group \(G=2^\omega\). Take an
old real layer \(B=\mathbb R\cap L[v]\) with \(v\in M\).
Assume \(B\) is \(\mathrm{OD}_a\), and allow as old parameters
finitely many members of \(B\). All generators \(v\) of this
layer are mutually constructible. Assume
\(W=\mathbb R\cap M_*\) is an \(\mathrm{OD}_a\) subgroup of
\(G\), where \(M_*\) is a transitive inner model containing
\(L[a]\), and that every real ordinal definable over \(a\)
and old parameters lies in \(W\). Suppose the assigned reals
\(z_\alpha(D)\) lie outside \(W\).

**Theorem 3.** In the countable-class argument of Section 6
of the finite symmetries manuscript, the compact approximation
condition for this row can be replaced by
\[
        \mathrm{HOD}_{a,C,v}\models\mathrm{CH}
                    \quad\text{for some class }C.              \tag{2}
\]
This does not require a wellorder of \(B\) definable from
\(a,C\). The limit condition is unchanged.

**Proof.** Let \(\delta\) be the first stage admitting such a
class and let \(Y_0\) be the union of the successful classes
there. These are \(\mathrm{OD}_a\), since the model in (2)
is independent of which generator of the old layer is used.
For \(C\subseteq Y_0\) an \(E_\delta\)-class put
\(K_C=\mathrm{HOD}_{a,C,v}\). We have
\(H_C\subseteq K_C\subseteq H\), so \(K_C\) and \(H_C\)
have the same cardinals by Lemma 1.

List the \(\mathrm{OD}_{a,C}\) cosets of \(W\) in \(G\) which
contain a member of \(K_C\), in increasing order of least
definition over \(a,C\). The ordinal sequence of their least
codes belongs to \(H_C\). In \(K_C\) the intersections of these
cosets with its real line form a sequence of disjoint nonempty
sets. Indeed the sequence of intersections is ordinal definable
over \(a,C,v\) and its hereditary members belong to \(K_C\).
Thus the order type of the list has size at most \(\nu\) in
\(K_C\), by (2), and hence already in \(H_C\). Use a surjection
from \(\nu\) onto the order type in \(H_C\), chosen by least
definition, to list the cosets as \(Q_i(C)\), for \(i<\nu\).
This list is uniform over \(a,C\) and requires no representative
of any coset.

Start the binary construction with all shifts zero through
stage \(\delta\). Use the original limit procedure thereafter.
At stage \(\alpha+1>\delta\), in a class \(D\) with children
\(C,C'\) having distinct table labels, require for
\(x\in C\cap Y_0,\ y\in C'\cap Y_0,\ i<\alpha\) that
\[
    F_{\alpha+1}(y)+F_{\alpha+1}(x)
        \notin Q_i([x]_{E_\delta})+Q_i([y]_{E_\delta}).         \tag{3}
\]
Each right hand side is one coset of \(W\). To check existence,
partition the integers recursively into infinite sets \(A_j\).
In \(L[a]\) take an almost disjoint family
\((A_{j,\rho}:\rho<\nu)\) of infinite subsets of each \(A_j\),
using a fixed constructible construction from \(a\).
For candidate \(\rho\), the shift of child \(C\) repeats the
real \(z_{\alpha+1}(D)\), in increasing order, on \(A_{j,\rho}\)
whenever \(h_C(j)=1\), and is zero elsewhere. If two candidates
fail for the same triple \(x,y,i\), the sum of their two shift
differences lies in \(W\). Fixing a bit where the two labels
differ, the restriction of this sum to
\(A_{j,\rho}\setminus A_{j,\rho'}\) recovers all but finitely
many bits of \(z_{\alpha+1}(D)\) in \(M_*\). The omitted finite
bit pattern is itself in \(M_*\), giving a contradiction.
There are only countably many triples, so take the least
successful \(\rho\).

Suppose now that the union cocycle has a primitive definable
over \(a\), old parameters and one member of a finite
\(\mathrm{OD}_a\) set \(T\). Vary these parameters with the
definition fixed, retaining just the primitives. This gives a
nonempty \(\mathrm{OD}_a\) family \(\mathcal U\). Any two of
its members differ by a constant in \(W\). For fixed old
parameters the finitely many possible constants obtained by
varying members of \(T\) are individually definable over the
old parameters by their lexicographic positions. Each
\(u\in\mathcal U\) is constant on every \(E_\delta\)-class
and its constant value on \(C\) lies in \(K_C\), by the same
finite lexicographic argument, now allowing \(C\) as a parameter.
All these values on \(C\) determine a single coset of \(W\),
definable over \(a,C\) by the definition of the family.

Consequently for one \(i<\nu\) the set
\[
  P=\{x\in Y_0:(\exists u\in\mathcal U)\
                       u(x)\in Q_i([x]_{E_\delta})\}
\]
is nonempty. It is \(\mathrm{OD}_a\). Even using different
primitives for the two points, their cocycle difference lies
in the sum of the two indicated cosets, as their constant
discrepancy belongs to \(W\). Now (3) and the table induction
give the same contradiction as before. This proves the
nonexistence of a primitive with the allowed parameters.
The passage to independent binary coordinates and the finite
group lifts uses the unchanged limit assumption, exactly as
in the manuscript. \(\square\)

## 4. Limitations

Condition (2) of Theorem 3 concerns just one countable class,
but does not follow here from sealing of \(\mathcal P(\nu)\).
Theorem 2 does not cover a minimum continuum of cofinality
strictly greater than \(\nu\). The all-primes Matet example
allows unbounded prime powers in one cyclic direction, so the
prime-power conclusion alone does not defeat that example.
