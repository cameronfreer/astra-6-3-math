# Removing one row of independent supports

Research note, 14 December 2026

The first part is a forcing lemma in ZFC. The second part
connects it with the countable transversal calculation of
[the bounded tests note, Section 6](bounded-tests-dec14.md).
The purpose is to reduce the number of parameters needed by
a label at one row. The construction of an entire tower with
recognizable parameters is a separate question.

## 1. Equality over disjoint supports

Let \(I\) be an uncountable set, \(Q\) a forcing with top,
and let \(P\) be its product over \(I\) with countable supports.
The proof also applies to the finite support product.
Write \(\Gamma=\operatorname{Sym}(I)\), acting by index
permutations. A name is supported by \(S\subseteq I\) when
every permutation fixing \(S\) pointwise sends the name to
one forced equal to it. An invariant name is one supported
by the empty set. The support of a condition refers to the
actual coordinates at which it differs from the top.

**Lemma 1.** Let \(\sigma,\tau\) be names with disjoint
countable supports \(S,T\). If \(p\Vdash\sigma=\tau\), there
is an invariant name \(\theta\) such that
\(p\Vdash\sigma=\theta\).

**Proof.** Put \(A=S\cup T\cup\operatorname{supp}(p)\).
First let \(\rho\in\Gamma\) have \(\rho A\) disjoint from
\(A\). We claim that every common extension of \(p,\rho p\)
forces \(\sigma=\rho\sigma\). Given any such \(q\), choose
two injections \(e,e':A\to I\) as follows. The map \(e\)
is the identity on \(S\), the map \(e'\) agrees with \(\rho\)
on \(S\), and on \(A\setminus S\) they agree with each
other and take fresh distinct values outside
\(A\cup\rho A\cup\operatorname{supp}(q)\). Extend the two
maps to permutations, still denoted \(e,e'\). This is
possible since the complements of their countable domains
and images have the same infinite cardinality.

The conditions \(q,ep,e'p\) have a common extension by
coordinatewise amalgamation. The last two agree on the
fresh coordinates, and on the other coordinates are
extended by \(q\). This common extension forces
\[
           \sigma=e\sigma=e\tau=e'\tau=e'\sigma=\rho\sigma.
\]
Here \(T\subseteq A\setminus S\) gives the middle identity.
This proves the claim by density.

For an arbitrary permutation \(\rho\) and \(q\le p,\rho p\),
take a third copy \(\pi A\) disjoint from \(A,\rho A\) and
\(\operatorname{supp}(q)\). Extend \(q\) by \(\pi p\).
Applying the claim first to \(p,\pi p\) and then to
\(\rho p,\pi p\) gives the same equality. It follows that
all the names \(\rho\sigma\) on the cones \(\rho p\)
agree on overlaps. Their amalgam, with the empty set off
the union of those cones, is invariant. Concretely take
the union of the names \((\rho\sigma)\restriction(\rho p)\)
over all \(\rho\), using the usual restriction by taking
all common condition strengthenings in the outer name.
This amalgam is as required. \(\square\)

The same argument with a fixed countable root \(S_*\) gives
a representative supported by \(S_*\) when the two supports
meet in \(S_*\). Take all permutations to fix the root and
perform the duplications on its complement.

**Lemma 2.** An invariant name forced to be a subset of a
fixed ground set has a ground value. Moreover, if
\((\theta_d:d\in K)\) is a ground family of invariant names,
the relation \(d\sim d'\) defined by equality of their
values in the extension is a ground relation, decided at
the top.

**Proof.** Each of these membership or equality statements
is invariant. Conditions forcing opposite results are
impossible, since a permutation moves the support of the
first one off the support of the second. Separation in
the ground using the forcing relation finishes the proof.
\(\square\)

In particular if \(a\) is the value of any one of the
\(\theta_d\)'s then its complete set of codes
\[
             K_a=\{d\in K:\theta_d[G]=a\}
\]
is in the ground. No distinguished code for \(a\) need be
chosen. Distinct such \(a\)'s have distinct nonempty
\(K_a\)'s. In applications one must supply the family of
representations so that \(K_a\) is recoverable in the
intended language. The forcing lemma itself works for
arbitrarily large sets of names.

## 2. The extraction dichotomy

Suppose each index \(i\in I\) produces an object \(y_i\)
with a surjection \(f_{y_i}:\nu\to\lambda\) uniformly
recoverable from it. Here \(\nu=\omega_1^L=\omega_1\).
Assume the objects are distinct. Fix a ground set of
names, each with a designated countable support, and
consider any value \(a\) of one of those names. Let
\(\mathcal E_a\) consist of the sets
\[
                    \{y_i:i\in S\}
\]
where \(S\) is the designated support of a name in the
given list with value \(a\).

**Proposition 3.** At least one of the following holds.

1. A surjection \(\nu\to\lambda\) is uniformly definable
   from \(\mathcal E_a\) and the given maps.
2. The value \(a\) has an invariant representative in
   the ground family consisting of the invariant amalgams
   from Lemma 1, for pairs from the list and conditions
   forcing equality.

**Proof.** If no two members of \(\mathcal E_a\) are
disjoint, one of them meets them all. Apply the countable
transversal lemma. Otherwise choose representing names
for two disjoint supports. By the truth lemma some
condition in the generic forces equality, and Lemma 1
gives the second assertion. This includes the case of
an empty support. \(\square\)

If the presentation of \(\mathcal E_a\) and that of
\(K_a\) for the enlarged list are projective on the
appropriate codes, a low profile in the sense of
[the bounded tests note](bounded-tests-dec14.md) therefore
gives a reduction of \(a\) to the ground label \(K_a\).
For \(\lambda\) a cardinal above \(\nu\) in the layer
bounding the profile, case 1 with the indicated graph
test would contradict that bound. In particular, when
\(a\) is a subset of a prior ground set, it is itself
in the ground by Lemma 2.

## 3. Recognition of countable tuples

There is a useful way to recognize tuples of copies
without distinguishing a global indexing. Suppose \(M\)
is the ground, the extension has countable covering over
\(M\), and the data \(f_{y_i}\) have the following
properties.

* For every countable \(J\subseteq I\) in \(M\) and every
  \(\alpha<\nu\), the function
  \(i\mapsto f_{y_i}(\alpha)\) on \(J\) belongs to \(M\).
* For each such \(J\), at some \(\alpha<\nu\) the
  indicated function is injective on \(J\).

For example these hold for a countably closed product
adding independent collapses by countable partial
functions, with \(\lambda\) infinite. The first property
uses countable closure and the second follows by using a
fresh column in the domain of the collapse functions.

Then the sequences \((y_{i_k}:k<\omega)\) with
\((i_k:k<\omega)\in M\) are precisely those satisfying
\[
       (\forall\alpha<\nu)\quad
              (f_{y_{i_k}}(\alpha):k<\omega)\in M.
\]
Indeed the forward implication is immediate. Conversely
cover the indices by one countable \(J\) in \(M\), and use
a separating column for that \(J\). Inverting its ground
restriction recovers the index sequence in \(M\).
The test involves no actual enumeration of the row.

This argument only addresses the tuple domain. One still
needs a presentation of the name evaluations and of
the earlier parameters, and a construction preserving
the requisite ordinal capture. If finite supports are
sufficient, the tuple domain is simply the set of finite
tuples of distinct points.
