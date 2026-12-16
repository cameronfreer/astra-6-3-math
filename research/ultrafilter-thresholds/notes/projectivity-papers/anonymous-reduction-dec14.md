# Projective descent with anonymous Cohen coordinates

Research note, 14 December 2026

Write \(R=2^\omega\), \(\nu=\omega_1^L=\omega_1\) and
\(\kappa=\nu^+\). The aim is a projective sentence implying
that there is no free ultrafilter on \(\mathcal P(\mathcal P(R))\).
This note proves the implication and gives the local forcing
verification of the new clauses. Only capture at \(\nu\)
and countable ordinal sequences will be needed. The stronger
capture statement at \(\kappa\) is dispensable here.

## 1. The local tests

Use clauses 1–4 of [the delayed capture note](projective-delay-dec14.md),
with \(N_0=L\) and
\[
        K_j=(Z_1,\ldots,Z_j),\qquad
        N_j=L(K_j),\qquad X_j=N_j\cap H_\kappa=L_\kappa(K_j),
        \qquad B_j=N_j\cap R.
\]
The hierarchy starts with the transitive closure of the indicated
base. Here \(Z_j\) is a set of reals coding sequences
\[
               z=((c_k,x_k): k<\omega),
               \qquad c_k,x_k\in R.
\]
Use the usual fixed pairing on the integers. The members \(c_k\)
within a sequence are distinct. For \(j\ge1\) let \(\lambda_j<\kappa\)
be the ordinal collapsed at row \(j\). Require that each \(c\)
occurring at that row carries a uniformly given surjection
\(f_c:\nu\to\lambda_j\), and that **there is no injection**
\(\lambda_j\to\nu\) in \(N_{j-1}\). The latter assertion uses
only \(X_{j-1}\), since a putative injection would be hereditarily
of size at most \(\nu\) in the ambient universe.

Use term descriptions
\[
                       a=F_e(p,z),\qquad z\in Z_j,\quad
                       p\in X_{j-1}.                    \tag{1}
\]
The code \(e\) gives a level below \(\kappa\), a formula, and
finitely many ordinal parameters. The term is the unique result
of that formula at the indicated level of the hierarchy on
\(K_j\), with parameters \(p,z,K_j\) as applicable. It is
undefined when a parameter is missing or uniqueness fails.
Use finite tuples of earlier parameters by coding them as one.
Require that each \(a\in X_j\) has such a description.

For \(a\in X_j\), let \(\mathcal E_j(a)\) consist of the sets
\(\{c_k:k<\omega\}\) occurring in descriptions (1) of \(a\).
Call \(a\) **intersecting at \(j\)** if every two members of
\(\mathcal E_j(a)\) intersect. In that case define
\[
        h_a(\eta)=\min_{S\in\mathcal E_j(a)}
                    \sup_{c\in S}\min\{\xi:f_c(\xi)=\eta\}.
\]
It takes values in \(\nu\), which is regular since it is
\(\omega_1^L=\omega_1\). For a fixed \(S_0\in\mathcal E_j(a)\),
\[
           \{\eta:h_a(\eta)\le\alpha\}
                  \subseteq \bigcup_{c\in S_0} f_c[\alpha+1].
\]
The right side is countable. The pair of \(h_a(\eta)\) and
the increasing position of \(\eta\) in that fiber thus gives,
using a fixed constructible pairing, an injection
\[
                        g_j(a):\lambda_j\longrightarrow\nu. \tag{2}
\]
This definition does not use \(S_0\). Only individual descriptions
need be quantified over.

Fix a projective predicate \(P_j(q,z)\) on \(q\in X_{j-1}\),
\(z\in Z_j\). Its role in the forcing construction is described
below. Call a triple \((e,p,q)\) successful for \(a\) if
\[
        \{F_e(p,z): z\in Z_j,\ P_j(q,z),\
                         F_e(p,z)\text{ defined}\}=\{a\}. \tag{3}
\]
Use the least \(\delta<\kappa\) such that a successful triple
belongs to \(L_\delta(K_{j-1})\), and let \(J_j(a)\) be the set
of **all** successful triples in that level. Put
\[
                       b_j(a)=(\delta,J_j(a)).
\]
The following three clauses are imposed for every \(j\ge1\)
and every \(a\in X_j\) which is not intersecting at \(j\).

1. The indicated bound exists and \(b_j(a)\in X_{j-1}\).
2. If \(a\subseteq B_{j-1}\), then \(a\in X_{j-1}\).
3. If \(a\subseteq B_j\), then there are \(z\in Z_j\),
   \(k,n<\omega\) with
   \[
          x_k\in a \quad\longleftrightarrow\quad
                           x_k\triangle\{n\}\in a .       \tag{4}
   \]

In particular \(b_j\) is injective on its stated domain. A
member of its nonempty second coordinate determines \(a\) by
(3). Each clause is projective over the given interpretation
of \(H_\kappa\). For example (3) is a test of existence and
uniqueness over individual real codes, with satisfaction only
over set-sized levels whose diagrams belong to \(H_\kappa\).
There is no uniform truth predicate for the ambient universe.

## 2. A single bound for each set of reals

**Lemma 1.** For each \(A\subseteq R\) there is \(m<\omega\)
with both of the following properties. Write \(a_n=A\cap B_n\).

* If \(j>m\) and \(a_n\in X_j\), then \(a_n\) is not
  intersecting at \(j\).
* The following descent always reaches level at most \(m\).
  Start at \(d_n=\min\{d:a_n\in X_d\}\) with \(a_n\). At
  level \(j>m\) replace the current label \(a\) by \(b_j(a)\)
  and decrement \(j\). A label intersecting at \(j\) would
  halt the descent prematurely.

**Proof.** Each \(B_n\) has cardinality at most \(\nu\)
externally by the delayed capture clauses. Thus every \(a_n\)
is in \(H_\kappa\), and belongs to some \(X_d\) by those clauses.
For each \(n\) carry out the descent all the way to zero or to
the first intersecting label. Record (2) in case of
such a halt. Also, independently, record (2) for
**each original** \(a_n\) and each \(j\ge1\) at which
\(a_n\in X_j\) is intersecting. Include the two kinds of
records and \(n,j\) in their tags. For an injection
\(g:\lambda_j\to\nu\) record its range and the order on that
range induced by \(g\) from \(\lambda_j\). All these records
together are coded by one subset of \(\nu\) by ordinal pairing
in \(L\). There are only countably many records.

By clauses 1–3 this subset belongs to some \(N_m\). If any
record had level \(j>m\), collapsing its wellorder in
\(N_m\subseteq N_{j-1}\) would give the same order type
\(\lambda_j\). The inverse collapse would be the forbidden
injection \(\lambda_j\to\nu\). Both conclusions follow.
\(\square\)

The point of the two kinds of records is that an injective label
for a subset of \(B_j\) need not itself be a subset of \(B_j\).
The first conclusion in Lemma 1 allows one to retain the original
subset when applying clause 2.

**Lemma 2.** There is no free ultrafilter on \(\omega\).

**Proof.** Such an ultrafilter \(U\) would give a set
\[
       A=\{x\in R:\{r<\omega: |x\cap r|\equiv1
                           \pmod 2\}\in U\}.
\]
Changing one bit reverses membership in \(A\) because it
reverses the displayed parity on a cofinite set. Take \(m\)
from Lemma 1 and \(j=m+1\). Then \(a_j=A\cap B_j\) belongs
to \(X_j\). Indeed start at any \(d\ge j\) containing \(a_j\)
and use the first conclusion of Lemma 1 and clause 2 at
each level above \(j\), since \(B_j\subseteq B_{d-1}\)
there. The first conclusion at \(j\) and clause 3 now
contradict the parity reversal. All the reals in (4) are
in \(B_j\), by the definition of \(N_j\). \(\square\)

## 3. A wellorderable decomposition

**Lemma 3.** \(\mathcal P(R)\) is a countable union of
wellorderable sets, each injecting into \(\kappa^\omega\).

**Proof.** For fixed \(m\), consider the family of all \(A\)
for which the combined record in Lemma 1 belongs to
\(N_m\). Send \(A\) to the sequence of pairs consisting of
\(d_n\) and the final label at cutoff \(m\), using \(a_n\)
unchanged when \(d_n\le m\). This map is injective. The
individual pairs determine \(a_n\) by successively using
injectivity of the \(b_j\)'s, and \(A=\bigcup_n a_n\).
The sequence takes values in \(X_m\), which is closed
under the indicated pairing.

There is an injection \(X_m\to\kappa\) belonging to some
\(N_t\). Indeed an external injection of the transitive
base into \(\nu\) is an object of \(H_\kappa\), so belongs
to some \(N_s\) with \(s\ge m\). Take
\(K_s\in L[r]\subseteq N_t\) with \(t\ge s\) as in the
delayed capture clauses. In \(L[r]\) that injection
and \(K_m\) give an enumeration
of \(L_\kappa(K_m)\) by finite terms with parameters from
the base and ordinals below \(\kappa\). This yields the
desired injection, since \(\kappa\) remains a cardinal in
every inner model.

Every countable sequence \(u\) of ordinals belongs to some
stage, by the first paragraph of the delayed capture theorem,
which uses only clauses 1–4. In detail, Jensen covering in
\(L[u]\) gives a constructible cover of
\(\nu\cup\operatorname{ran}(u)\) of \(L[u]\)-size \(\nu\),
since \(\omega_1^{L[u]}=\omega_1^L\) excludes \(0^\#\).
Its order type is less than \(\kappa\), so it injects
into \(\nu\) in some stage by clause 4. The sequence of
resulting indices is coded by one real using constructible
enumerations. Together with the injection that real recovers
\(u\) in a later stage. Apply this to the sequence of pairs
coded by the injection for \(X_m\) above. Thus this sequence
belongs to some \(N_\ell\), enlarging \(\ell\) to include
the injection. For each fixed \(m,\ell\)
take the subfamily whose sequence belongs to \(N_\ell\).
This subfamily is wellorderable since its sequences all
belong to one \(L[z]\) with \(K_\ell\in L[z]\), and the
map is injective. The injection into \(\kappa^\omega\)
follows from the one for \(X_m\). The subfamilies themselves
are specified uniformly without any simultaneous choice
of \(r,r',z\) or of the wellorderings. \(\square\)

**Theorem.** The projective clauses above and clauses 1–4
of the delayed capture note imply that there is no free ultrafilter on
\(\mathcal P(\mathcal P(R))\).

**Proof.** By Lemma 2 every ultrafilter is countably
complete. A countably complete ultrafilter on \(\kappa\)
concentrates on some \(\lambda_j\), since those ordinals
are cofinal. Such an ordinal injects into \(\nu\), hence
into \(R\) by taking first constructible real codes of the
countable ordinals. Testing the bits shows that every
countably complete ultrafilter on \(R\) is principal.
Consequently all ultrafilters on \(\kappa^\omega\) are
principal by testing the countably many ordinal coordinates.

Let \(U\) be an ultrafilter on \(\mathcal P(\mathcal P(R))\)
and put
\[
          A_*=\{a\subseteq R:\{A:a\in A\}\in U\}.
\]
If \(U\) is free then \(A\triangle A_*\ne\varnothing\)
almost everywhere. By countable completeness and Lemma 3
some fixed wellorderable piece meets this difference
almost everywhere. The least element of that intersection
in a wellordering of this one piece would give a free
ultrafilter on the piece, since every individual element
belongs to the difference only on a null set. Its injection
into \(\kappa^\omega\) contradicts the preceding paragraph.
\(\square\)

## 4. Verification by one row of generic copies

Here are the hypotheses for the generic verification. Work
over \(M=N_{j-1}\), and let the row have an uncountable
wellordered index set \(I\). The generic extension by this
row is used for the verification, even if the indexed
generic sequence is absent from the eventual model. All
computations in (1) and (3) must agree in the local generic
extension and in the intended model, with the indicated
base sets, ground parameters, and fixed ordinal bounds.

Use a product of identical copies with countable supports
for the first parts and finite supports for the final parts.
It suffices to have a dense presentation with the following
properties.

* A condition is a list of earlier-ground coordinate
  conditions with the indicated support restrictions.
  Conditions on disjoint coordinates amalgamate. A list
  belongs to the generic precisely when each listed
  coordinate belongs to its coordinate generic.
* Coordinate permutations and independent finite flips of
  the final Cohen real \(x_i\) act on the forcing. The
  action includes simultaneous finite changes at each of
  countably many coordinates, specified by an earlier-ground
  list. The remainder of the individual data, represented
  by a real \(c_i\), is fixed by the flips. The \(c_i\)'s
  are distinct and carry the stated surjections.
* \(Z_j\) consists precisely of the codes
  \[
             ((c_{s(k)},x_{s(k)}\triangle F_k): k<\omega),
             \quad s:\omega\hookrightarrow I,\qquad
             F\in([\omega]^{<\omega})^\omega ,
  \]
  with **both** \(s,F\) in \(M\). This set as a whole is
  invariant. The individual sequences, as names, form
  one orbit of the earlier-ground group.
* The predicate \(P_j(q,z)\), for a legal list \(q\) of
  conditions in \(M\), tests coordinate membership in the
  coordinate filters represented by \(z\), with its
  indicated Cohen representatives. All lists actually used
  below have codes in \(X_{j-1}\). It is harmless to define
  this test on other parameters as well, provided that
  every test used in (3) is absolute between the two models
  specified above.

For example in the collapse, club, specialization,
almost-disjoint coding and Cohen presentation, the test
requires that the two initial fragments are contained in
the recovered collapse and club, that the finite coloring
is contained in the recovered specializing function, and
that the Cohen string agrees with the displayed \(x_k\).
For an almost-disjoint coding condition with finite stem
and finite restraints, require the stated stem of \(c_k\)
and absence of any forbidden hits past the stem for the
restrained indices in the decoded set. This uses the
convention allowing inactive restraints at other indices. The
test is absolute when the data are decoded from \(c_k\)
via the fixed constructible almost-disjoint family on
\(\nu\) and wellfounded diagrams. In particular one needs
no test of genericity over the whole earlier class. For
each legal condition these checks are equivalent to filter
membership, since they exclude every incompatible condition
and the generic meets the dense set deciding that condition.
For mixed support products the same argument works
coordinatewise. Outside the union of the two finite
supports only the initial parts need be amalgamated,
and countable choice in \(M\) suffices there.

**Proposition.** Under these hypotheses the three local
clauses of Section 1 hold.

**Proof.** First, a finite list of parameters from \(Z_j\)
can be recovered from one member of \(Z_j\) and a parameter
in \(X_{j-1}\). Interleave the original index lists, remove
repetitions and take the tuple with zero flips on the
resulting injective list. The maps back to the original
lists and the corrections by their flips are earlier-ground
data of countable hereditary size. Thus all term
descriptions required in (1) are available by the
constructible hierarchy recursion.

If \(a\) is not intersecting there are two descriptions
with disjoint sets of \(c_i\)'s, hence disjoint index
supports. Some condition in the generic forces equality
of the two corresponding names. By
[the disjoint-support lemma](disjoint-supports-dec14.md)
there is an invariant name \(\theta\) for their common
value below that condition. The lemma applies to the
enlarged group. Indeed when duplicating a condition on
fresh indices, use the same flips for the two copies off
the support of the first term and the prescribed flips
on that support in the moved copy. All conditions involved
have countable supports, and the same disjoint movements
respect the finite supports of the last factors. This gives
agreement on overlaps for arbitrary permutations with
flips and hence an invariant amalgam.

Fix one actual term for \(a\) with tuple \(z\). Take a
condition forcing its equality to \(\theta\) in the generic.
Its restriction to the support of \(z\) already forces
this equality, since the remaining coordinates can be
moved off any competing condition without altering the
term or \(\theta\). Transfer the restricted condition to
the displayed order and flips in \(z\), obtaining \(q\).
Every other tuple in \(Z_j\) is obtained by some ground
permutation and flips. If it passes \(P_j(q,\cdot)\),
the transported restricted condition belongs to the
generic. Thus the corresponding term also equals
\(\theta[G]\), proving (3).

The least bound \(\delta\) exists by hereditary smallness
of the witnesses. At that fixed bound the truth of (3)
with \(\theta\) in place of \(a\) is invariant for each
ground triple. Any two conditions can be made compatible
by moving the countable support of one away from the
other. Hence every such truth is decided by the top.
Separation with the forcing relation in \(M\) gives
\(J_j(a)\in M\). The set is hereditarily small by its
bound, proving clause 1. If \(a\subseteq B_{j-1}\) the
same argument decides membership of each old real in
\(\theta\), proving clause 2.

Finally suppose that (4) failed for every entry and bit.
Some condition in the generic forces \(\theta\) to
reverse membership on every such flip. Strengthen it
to decide \(x_i\in\theta\) for a fixed index \(i\).
Choose a bit \(n\) not decided by its finite Cohen
component at \(i\). Flipping this bit fixes the condition
and \(\theta\) up to forced equality. Thus the same
condition forces the identical membership decision for
\(x_i\triangle\{n\}\), a contradiction. This proves
clause 3. \(\square\)

The construction of the rows, the projective definition
of the \(Z_j\)'s and clauses 1–4 remain separate from
this local argument. In particular, after the specializing
tree at a row has been shown to have no uncountable chain,
the present argument needs only the indicated chain
condition and covering facts for the final finite-condition
orders. Their approximation property is not needed.
