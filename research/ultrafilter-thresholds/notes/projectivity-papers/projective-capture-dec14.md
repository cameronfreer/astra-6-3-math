# Projective recognition of weak approximation below the second uncountable cardinal

Let \(R=2^\omega\), \(\nu=\omega_1\) and \(\kappa=\nu^+\) in
\(\mathsf{ZF}\). A projective condition here is a **fixed** formula
of second-order arithmetic. Parameters will be reals, which can
be quantified at the beginning of the sentence. In particular
there is no quantification over arbitrary projective formulas.

The key observation is that the projective list certificate in
Section 4 of [the sealing note](lower-dec14.md) supplies more
than membership in an old layer. It supplies a uniform real
code for every subset of \(\nu\). This permits direct translation
of assertions about all wellorderable structures of size at most
\(\nu\), including assertions about adjacent constructible layers
up to the true \(\kappa\). We give the details and separate the
translation from the construction of a model of its hypotheses.

## 1. The certificate

Assume \(\nu=\omega_1^L\). This is projective by requiring every
countable ordinal to have a constructible real code. In particular
\(\nu\) is regular. A countable cofinal sequence would yield a
countable enumeration of \(\nu\) using the least constructible
enumerations of its entries.

Suppose \(B_n\) is an increasing exhaustion of \(R\) given by a
fixed projective formula, and each \(B_n\) is the set of reals of
some \(L[x_n]\). This is itself projective, using
\[
   \mathrm{Gen}(n,x)\quad\Longleftrightarrow\quad
             \forall y\in R\ (y\in B_n\ \longleftrightarrow\
                                              y\in L[x]).
\]
Membership of a real in \(L[x]\) can be tested using countable
wellfounded codes for levels of \(L[x]\), by condensation.
Write \(M_n=L[x]\) for any such generator. The generators
need not be available as a sequence. The model \(M_n\) is
independent of this choice, by mutual constructibility.

For each real \(x\), require a real \(z\) with \(x\in L[z]\)
and a list \((b_\xi:\xi<\nu)\) of subsets of \(\nu\) whose
membership relation
\[
                        \eta\in b_\xi                              \tag{1}
\]
is given by one fixed projective formula on real codes of the two
ordinals interpreted in \(L[z]\), with parameter \(z\).
Additional real coding data can be incorporated into \(z\).
Require a rational-valued strictly increasing map on the tree
\[
     T=\left\{t\in({}^{<\nu}2)^{L[x]}:
               \forall \xi<\operatorname{lh}(t)\
                         t\not\subseteq b_\xi\right\},
\]
ordered by initial segment. The map too must be given by a fixed
projective formula on real codes, with an allowed real parameter.
This is the list certificate. It is harmless also to require that
the listed sets are branches through the old tree.

All these are projective tests. The nodes are countable strings,
which can be coded by reals. Membership of such a string in
\(L[x]\) is equivalent to having an \(L[x]\)-real code of the
same string, since \(\omega_1^{L[x]}=\nu\). Relativize real
quantifiers of the formula for (1) to reals in \(L[z]\), and
use equivalent \(L[z]\)-codes when the input ordinal codes
are external. Existence of these codes follows from
\(\omega_1^L=\nu\). Require invariance under the choice of
codes. Totality, uniqueness and strict increase of the map
are tested on the coded nodes. The interpreted list belongs
to \(L[z]\) by separation there.

**Lemma 1.** Under these assumptions every subset of \(\nu\)
belongs to some \(M_j\). Moreover there is a fixed projective
relation \(D(r,\eta)\), on reals and codes for countable ordinals,
invariant under change of the ordinal code, for which
\[
        r\longmapsto \{\eta<\nu:D(r,\eta)\}
                   \quad\text{maps }R\text{ onto }\mathcal P(\nu).
                                                                  \tag{2}
\]

**Proof.** Let \(A\subseteq\nu\). Code its countable initial
segments by reals using the least constructible enumerations
of their domains. Some \(B_n\) contains such codes for an
unbounded set of domains, by regularity of \(\nu\).
Taking one generator \(x\) of this layer, every countable
initial segment of \(A\) belongs to \(L[x]\).

Use the list for \(x\). If \(A\ne b_\xi\) for every \(\xi\),
take the first disagreement with \(b_\xi\) plus one as a function
of \(\xi\). At all countable limit closure points \(\delta\)
of this function we have \(A\restriction\delta\in T\). There
are unboundedly many such points, by regularity. Strict increase
of the rational map on this chain is impossible. Hence \(A\)
is listed and belongs to \(L[z]\), thus to some \(M_j\).

For (2) take a real coding \(x,z\), any extra certificate
parameters and a real code for \(\xi\). Return (1) if the
certificate and inputs are valid, and the empty set otherwise.
This is a fixed projective definition with the asserted range.
\(\square\)

## 2. Coding the whole hereditary segment

The next observation needs only (2) and \(\omega_1^L=\nu\).
Write \(H_\kappa\) for the sets whose transitive closure, including
the set itself, admits an injection into \(\nu\). This is a
transitive set. For instance, all its elements have rank below
\(\kappa\), since every lower rank is represented in the
transitive closure and that closure is wellorderable.

**Lemma 2.** The structure \((H_\kappa,\in)\), with its reals
and countable ordinals identified with their usual real codes,
has a projective interpretation. For each fixed first-order
formula on it one obtains one fixed projective formula.

**Proof.** A finite tuple of relations on \(\nu\) of fixed
finite arities is coded by a real using (2) and ordinal
pairing. For example order pairs by their maximum and then
lexicographically, and take their order ranks. The order
rank of a pair of countable ordinals is countable and can
be computed on countable codes. Finite tags and higher
arities are handled in the same way.

Use codes for triples \((D_0,E,d)\), with
\(D_0\subseteq\nu\), \(d\in D_0\), and \(E\) a wellfounded
extensional relation on \(D_0\), every member reachable
from \(d\) by a finite downward path. These are projective
requirements. In particular illfoundedness is witnessed by
a real coding a descending sequence of countable ordinals.
For existence of such a sequence in the illfounded case,
recursively take the least predecessor remaining in a
nonempty set with no minimal member, then use constructible
codes for the resulting ordinals. No dependent choice is needed.

Interpret a code by the collapse of its root. Equality is the
existence of a rooted isomorphism, and membership the existence
of an isomorphism with the downward closure of an immediate
predecessor of the second root. Such graphs are themselves
relations on \(\nu\), hence available by (2). Every member
of \(H_\kappa\) has a code by the definition of this segment.
The usual translations of real and countable ordinal parameters
use their countable pointed structures. Replacing each quantifier
by a quantifier over valid codes and translating atomic formulas
proves the claim. \(\square\)

## 3. True constructible layers

**Lemma 3.** For every real \(x\),
\[
                       L[x]\cap H_\kappa=L_\kappa[x].
                                                                  \tag{3}
\]
The predicate \(y\in L[x]\) for \(y\in H_\kappa\) is therefore
projectively recognizable on the codes of Lemma 2.

**Proof.** For \(\beta<\kappa\), the level \(L_\beta[x]\)
and its preceding hierarchy have hereditary size at most
\(\nu\) in the ambient universe. In \(L[x]\) their size
is at most \(\max(\omega,|\beta|)\) by the ordinary
definability recursion, and \(\beta\) injects into \(\nu\)
externally. Thus these hierarchy witnesses belong to
\(H_\kappa\). The standard level definition, including
satisfaction for each set-sized predecessor, is absolute here.
More explicitly, satisfaction tables use only finite tuples
of elements and formula numbers, so the tables and the
entire sequence through this one \(\beta\) are still in
\(H_\kappa\).

Conversely, if \(y\in L[x]\cap H_\kappa\), form inside
\(L[x]\) a Skolem hull of the members of the transitive closure
of \(\{y,x\}\) in a sufficiently large limit level of \(L[x]\).
The hull has size at most the maximum of \(\omega\) and the
size there of that closure. Thus it injects into \(\nu\)
externally, using the external injection of the closure and
the finitely many arguments of each Skolem term. Its collapse
fixes \(y,x\), and by condensation is \(L_\beta[x]\) for
some \(\beta<\kappa\). This proves (3). Over \(H_\kappa\)
it suffices to ask for one such level containing \(y\).
Apply Lemma 2. \(\square\)

Neither the regularity of \(\kappa\) nor an assumption that a
given code has reached the true second uncountable cardinal
of an inner model is involved.

## 4. A single projective hypothesis excluding the ordinal alternative

The following requirements can now be appended to the certificate
of Section 1 as a single projective conjunction.

1. The ordinals \(\lambda_i=\omega_2^{M_i}\) are strictly
   increasing below \(\kappa\) and cofinal in it.
2. For each ordinal \(\alpha<\kappa\), every subset of
   \(\alpha\) countable in some \(M_i\) is covered by a
   subset of \(\alpha\) countable in \(L\).
3. For each \(i\) and each ordinal \(\alpha<\kappa\) with
   uncountable cofinality in \(M_i\), there is no
   \(a\in M_{i+1}\setminus M_i\), \(a\subseteq\alpha\),
   all of whose proper initial segments are in \(M_i\).

For 1 use the least ordinal in \(H_\kappa\) not admitting
an injection into \(\nu\) in \(M_i\), requiring it to exist.
All relevant injections are members of \(H_\kappa\), so
the test is exact. Quantify over the integers and all ordinals
of \(H_\kappa\) to express cofinality. For 2 the sets and
their enumerations are in \(H_\kappa\), since each test
is made below one \(\alpha<\kappa\).
For 3 all sets in question, initial segments and countable
cofinal maps belong to \(H_\kappa\). In all three conditions
use (3) with any generator of the given layer. No sequence
of such generators is required.

Here is a convenient variant avoiding any coverage of unbounded
ordinal indices. In place of 2 and 3 require

* every \(M_i\)-countable subset of any \(\alpha<\kappa\)
  is contained in an \(L\)-countable subset of \(\alpha\), and
* for each adjacent pair and every \(\alpha<\kappa\), every
  subset \(a\subseteq\alpha\) of the later model whose
  restrictions to all countable subsets of \(\alpha\) in
  the earlier model belong to the earlier model is itself
  in the earlier model.

These are projective by Lemmas 2 and 3. In the weak version,
the bounded coverage clause is enough whenever the old lists of
ordinal indices used at countable cofinality can themselves
be placed below \(\kappa\). Under 1 this is automatic. For
\(\alpha<\kappa\) and an earlier \(M_j\), choose a strictly
later \(\lambda_t>\alpha\). This cardinal of \(M_t\) is also
a cardinal of \(M_j\), as is the still larger \(\lambda_{t+1}\).
By GCH in \(M_j=L[x_j]\), a wellorder of
\(\mathcal P(\alpha)^{M_j}\) in \(M_j\) can be taken of length
at most \(\lambda_t<\kappa\). Thus the countable set of
indices used for \(\alpha\) in Lemma 4 of
[the profile note](profile-dichotomy-dec14.md) is bounded
below \(\kappa\). The initial countable tests there need
only range over bounded subsets, since the argument treats
one proper initial segment at a time.

**Theorem.** The list certificate and 1–3 imply
\[
           \mathcal P(\kappa)=
                         \bigcup_{i<\omega}\mathcal P(\kappa)^{M_i}.
\]
If in addition there is no free ultrafilter on \(\omega\),
there is no free ultrafilter on
\(\mathcal P(\mathcal P(\kappa))\).

**Proof.** Lemma 1 supplies capture of subsets of \(\nu\).
Apply Lemmas 3 and 4 of the profile note, with the bounded
coverage refinement just explained. Alternatively the stronger
adjacent approximation variant gives the result directly by
descending through finitely many layers for each proper initial
segment with all its countable constructible traces in one fixed
layer. For the last assertion all ultrafilters are countably
complete. Any such ultrafilter on \(\kappa\) concentrates on
an initial segment of size at most \(\nu\), which embeds in \(R\)
by \(\omega_1^L=\nu\). Hence it is principal. Apply the power
set argument twice, using the countable increasing covers by
wellorderable pieces on \(\kappa\) and \(\mathcal P(\kappa)\).
\(\square\)

## 5. A projective test for the remaining obstruction

Fix \(m<\omega\), put \(X_n=\mathcal P(B_n)\), and let
\(\Phi(n,\gamma,r,\bar x)\) be a fixed projective test on the
codes from Section 2, invariant under change of codes. Here
\(\gamma<\kappa\), \(r\in B_m^{<\omega}\), and
\(\bar x\in X_n^{<\omega}\). Finite tags and finite lists of
ordinals below \(\kappa\) can equally be allowed. Every element
of \(X_n\) belongs to \(H_\kappa\), since the reals of the
corresponding \(M_n\) have a wellorder of type \(\nu\) there.
The entire \(X_n\) need not belong to \(H_\kappa\).

Call a list \(x_0,\ldots,x_{k-1}\) of distinct elements of \(X_n\)
end-homogeneous for this test if for all \(i\le j<k\) and all
\(\gamma,r\) as above, the answers are identical on
\[
             (x_0,\ldots,x_{i-1},x_i)
        \quad\text{and}\quad
             (x_0,\ldots,x_{i-1},x_j).
\]

**Proposition.** Assume the certificate of Section 1 and that
\(\mathcal P(\mathcal P(\kappa))\) carries no free ultrafilter.
If \(U_3\) holds then for every positive integer \(k\) and all
sufficiently large \(n\) there is a list of length \(k\) in \(X_n\)
end-homogeneous for \(\Phi\).

**Proof.** For each finite tuple of subsets of \(R\), record all
the answers of \(\Phi\) on its restrictions to each \(B_n\).
This is one subset of \(\kappa\), using a single wellorder of
\(B_m\) of type \(\nu\) and ordinal pairing. The chosen wellorder
is used only for the argument, not as a required parameter of
the projective sentence.

Apply Lemma 1 of [the dichotomy note](profile-dichotomy-dec14.md)
with \(Z=\mathcal P(\kappa)\). Starting with all subsets of \(R\)
as the positive set, at stage \(i\) fix the earlier chosen subsets
\(a_0,\ldots,a_{i-1}\) and take a positive fiber of the code for
\((a_0,\ldots,a_{i-1},a)\) as \(a\) ranges over the current
positive set. Choose \(a_i\) in that fiber and continue with
the fiber minus the chosen point, which remains positive since
singletons are small. There are just \(k\) steps. For every
sufficiently large \(n\), all the restrictions of the \(a_i\)
to \(B_n\) are distinct. They have the required property.
\(\square\)

Thus failure of this conclusion for one fixed test and one
fixed length is a projective clause excluding the remaining
alternative. Only one fixed formula is required, and there is
no need for a truth predicate for all ordinal definitions.

Here is a convenient sufficient version. Use the finite-arity
relations supplied by \(\Phi\) on \(X_n\). Partition \(X_n\)
by equality of all unary tests. For infinitely many \(n\),
suppose each class \(T\) is finite, and the group of permutations
of \(T\) preserving all the induced relations has derived length
at most some fixed \(d\). This condition is projective: given
one point, equality of unary answers defines its class, a finite
list can be required to exhaust it, and preservation by each
permutation is checked on all finite input lists and indices.
The finite group calculation is arithmetic.

Enlarge the test by one more uniformly specified family of
predicates. Allow a finite list of relation indices, a finite
table of their values and finitely many marked positions in
the table. Test whether the unary class of the first point
has an enumeration with that table, with the input tuple at
those positions. This is a fixed projective test, with the
same kind of parameters as before. If a list is end-homogeneous
for the enlarged test, all its entries lie in one unary class.
When that class is finite, each required matching of two
initial tuples is realized by a permutation preserving all
relations. Indeed otherwise finitely many relations already
exclude every permutation making that match, and the table
for one enumeration gives a distinguishing test. Lemma 3 of
[the restriction note](restriction-ideal-dec14.md) bounds its
length by \(2^d\). Applying the proposition with \(k=2^d+1\)
is a contradiction.

This is a projective **recognition** result. It does not
construct a model of the list certificate, the approximation
clauses, and the additional obstruction simultaneously. Nor
has the further hypothesis excluding a free ultrafilter on
\(\omega\) been derived here from the list certificate.
