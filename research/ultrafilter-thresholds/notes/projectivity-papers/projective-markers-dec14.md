# A projective language for the marker calculation

Research note, 14 December 2026

Work first in \(W=L(\mathcal C)\) from
[the paired prime construction](paired-prime-tower-dec14.md),
inside its full forcing extension \(L[G]\). Write
\(\nu=\omega_1^L\),
\(D_d=\prod_{i<d}C_i\) and \(v_d=(X_i:i<d)\).
Definitions over the base use \(\mathcal C\) and ordinals.
Put
\[
          H=\mathrm{HOD}_{\mathcal C}^{W},\qquad
          H_d=\mathrm{HOD}_{\mathcal C,v_d}^{W},
\]
where the displayed predicates are allowed as single parameters
in hereditary ordinal definability. Arbitrary elements of their
transitive closures are not supplied as parameters.

The whole sequence of classes has no simultaneous choice of
representatives. In particular one cannot simply presume that
a level of \(L(\mathcal C)\) containing the transitive closure
of \(\mathcal C\) is hereditarily wellorderable. We instead
code predicates on one finite product at a time.

## 1. Reading all the finite changes

**Lemma 1.** Every base-definable predicate \(P\subseteq D_d\)
is the trace of a relation given by a constructible real code
of a fixed Borel form on finite tuples of reals. For fixed
\(d\), the form is independent of the original definition
of \(P\).

**Proof.** Enumerate the group of finite bit changes of
the \(d\) coordinates by \((\gamma_i:i<\omega)\), with
the identity first. Read the real
\[
                  z(v_d)(i)=1\quad\Longleftrightarrow\quad
                                  \gamma_i v_d\in P
\]
by the fusion in Section 3 of the paired prime construction.
There is a constructibly coded compact chart \(K\) on the
first \(d\) coordinates containing \(v_d\), and a
constructibly coded continuous function \(g\) on it, giving
this real. Here the reading decisions are made on every
assignment at each protected cutoff. Assignments agreeing
on the first \(d\) rows agree on the digit being read,
since the cone isomorphisms preserve \(\mathcal C\) and
the earlier tuple.

In fact \(g(v)=z(v)\) for **every** \(v\in D_d\cap K\).
To see this, the projected choices at a slot are recovered
from the projected output. The root records use or skip,
and a first differing bit changes the cardinality in its
row. The slots have disjoint finite supports. Thus an input
in \(D_d\cap K\) differs from the actual projected choices
at only finitely many slots. Change those initial choices,
keeping the same generic tail. The corresponding cone
isomorphism preserves the extension and the marker sequence
and hence the definition of \(P\). All the fusion decisions
for the changed assignments remain valid. This proves the
assertion.

For \(y\in D_d\), take the first \(i\) for which
\(\gamma_i y\in K\). There is such an \(i\), since \(v_d\)
lies in the orbit. Then
\[
                      y\in P
            \quad\Longleftrightarrow\quad
                      g(\gamma_i y)(i)=1 ,
\]
using that every bit change is its own inverse. This is the
desired form, with a default false value outside the union
of the translates of \(K\). Only a compact tree code and
continuous reading tables are needed. The case \(d=0\)
uses just the two truth values. \(\square\)

Uniformity in arbitrary ordinal indices is obtained by
taking, at each index, the first constructible code giving
the correct predicate on all of \(D_d\). This choice uses
the original predicate, not a simultaneous choice in the
marker classes.

## 2. One ordinal parameter for all the ordinal information

**Lemma 2.** There is \(S\subseteq\nu\) in \(H\) such that
\[
                        H=L[S],\qquad H_d=L[S,v_d]
                               \quad(d<\omega).
                                                               \tag{1}
\]

**Proof.** The forcing for the paired markers has size at
most \(\nu\) in \(L\), since its conditions are coded by
reals there. The class \(H\) is an intermediate inner
model of ZFC between \(L\) and \(L[G]\). By the
intermediate-model theorem it is the generic extension
by a complete subalgebra of the completion of the given
forcing. That subalgebra has a dense set of size at most
\(\nu\) in \(L\), by projecting an original dense set.
The generic on this dense set is coded by some \(S\subseteq\nu\)
in \(H\), proving the first equality.

The inclusion \(L[S,v_d]\subseteq H_d\) is immediate.
For the other inclusion take \(a\subseteq\beta\) in
\(H_d\), given by a definition \(\varphi(\xi,v_d)\)
with base parameters. For each \(\xi<\beta\) apply
Lemma 1 to the predicate
\[
                  \{v\in D_d:W\models\varphi(\xi,v)\}.
\]
The sequence of first constructible codes belongs to \(H\):
the defining formula is fixed, the ordinal parameters are
allowed, and each of the codes is constructible. Evaluating
these codes at \(v_d\) recovers \(a\) in \(L[S,v_d]\).
The models of choice involved code their individual sets
by sets of ordinals, so this proves (1). \(\square\)

In particular, if \(a\in W\) and its transitive closure
is wellorderable **in \(W\)**, then \(a\in H_d\) for some
\(d\). Choose a wellorder of that transitive closure in
\(W\). The wellorder and \(a\) have definitions using
finitely many markers, by construction of \(W\). The
ordinal positions then give definitions of all the
members of the closure from those same parameters.
Wellorderability only in an outer model does not establish
this conclusion.

## 3. Translation of the finite-arity tests

Suppose \(V\supseteq W\) is a further ZF universe with a
projective interpretation of \(H_\kappa^V\), where
\(\kappa=(\omega_1^+)^V\) and \(\omega_1^V=\nu\).
For example, the interpretation of
[the projective capture note](projective-capture-dec14.md)
suffices. Assume the \(C_i\)'s are uniformly recognizable
by a fixed projective predicate on their individual real
members in \(V\). Their sequence need not have a code in
\(H_\kappa^V\). Supply a code of \(S\) as one extra real
parameter, using only the decoded set in the tests.

Let
\[
           \mathcal X=\bigcup_{d<\omega}
                                 L_\kappa[S,v_d].
\]
All members of \(\mathcal X\) have \(H_\kappa^V\) codes.
Indeed each individual level \(L_\alpha[S,v]\) for
\(\alpha<\kappa\), with \(S\subseteq\nu\), has size at
most \(\max(\nu,|\alpha|)\) in the relative constructible
universe, using the size of the transitive base and the
usual definability recursion. Externally it and its
construction and satisfaction tables inject hereditarily
into \(\nu\). Conversely any real tuple \(v\in D_d\)
can be used at that depth. Finite changes give
\(L[S,v]=L[S,v_d]\), and the initial unions to \(\kappa\)
agree by the hereditary-size calculation, or by translating
definitions to a slightly higher level. In particular one
may use arbitrary \(v\) in a search for a term.

**Proposition 3.** There is a single projective family
of finite-arity tests \(\Phi(\gamma,\bar a)\) on these
codes, with \(\gamma<\kappa\), having the following
property. For any \(\bar a,\bar b\) from \(\mathcal X\)
of equal length, agreement on all the tests implies that
\(\bar a,\bar b\) satisfy the same base-definable predicates
in \(W\).

**Proof.** A term \(\sigma\) in \(d\) marker arguments
specifies a level \(L_\alpha[S,v]\), a formula number and
finitely many ordinal parameters for a definition of an
output tuple in that level. Return the tuple if it is
uniquely specified and use an undefined value otherwise.
One may take the level high enough to contain all the
specified parameters, including \(S,v\). Every tuple
under consideration is the value of some such term:
combine finitely many marker tuples by taking the
largest initial length, and use the canonical relative
constructible order or the definability recursion in a
sufficiently high level below \(\kappa\). All these are
set-sized satisfaction tests on codes in \(H_\kappa^V\).

For an ordinal index coding a term \(\sigma\) and a
constructible code \(c\) of the form in Lemma 1 use
the test
\[
         \Phi((\sigma,c),\bar a)
            \ \longleftrightarrow\
         (\exists v\in D_d)\ 
                   [\,\sigma(v)=\bar a\ \land\ c(v)=1\,].
                                                               \tag{2}
\]
Constructible reals are indexed by ordinals below \(\nu\).
All the finite lists of ordinal parameters admit coding
by ordinals below \(\kappa\). Evaluation of the code uses
only finite changes, compact tree tests and integer
quantification. Formula (2) is therefore one fixed
projective test family, allowing arbitrary finite arities
through finite sequence codes.

Let a base predicate \(R\) be true of \(\bar a\) and choose
\(\sigma(v_d)=\bar a\). In \(W\) the predicate
\[
       P(v)\quad\Longleftrightarrow\quad
                  \sigma(v)\text{ is defined and }R(\sigma(v))
\]
on \(D_d\) is base-definable, since \(S\in H\).
Take its code \(c\) from Lemma 1. Test (2) is true of
\(\bar a\), and every tuple in its range satisfies \(R\)
in \(W\). Indeed the finite products \(D_d\) have the same
members in the two models and the term and code evaluations
are absolute. Agreement on this test forces \(R(\bar b)\).
Use the same argument with the tuples exchanged. \(\square\)

The proposition does not encode truth of \(W\) by a
projective predicate. It replaces each particular positive
instance of a base predicate by an explicit test whose
positive answers imply that predicate.

**Corollary 4.** The family (2) admits no end-homogeneous
list of five distinct members of \(\mathcal X\).

**Proof.** Such a list would be end-homogeneous for all
base predicates of \(W\), by Proposition 3 on the
successive tuples. This contradicts Section 3 of the
[relative permutation theorem](relative-permutations-dec14.md).
\(\square\)

More generally suppose a given domain of labels in \(V\)
has a uniformly projectively defined injection into
\(\mathcal X\) on \(H_\kappa^V\) codes. Pulling (2) back
along it proves the same bound on the domain. In particular,
this is the form needed after repeated use of
[disjoint-support recovery](disjoint-supports-dec14.md).
It remains to construct high rows admitting that recovery
and a suitable interpretation of the required domains.
