# The ordinal test with anonymous stages and delayed approximation

Research note, 14 December 2026

Work in ZF. Put \(\nu=\omega_1\), \(\kappa=\nu^+\) and
\(R=2^\omega\). This note allows the stages of
[the projective capture argument](projective-capture-dec14.md)
to be models without choice. It also permits a single stage
of delay in the approximation condition. All projective
predicates in the hypotheses below are **fixed formulas**,
with the same fixed real parameters throughout.

## 1. Starting the interpretation

Assume \(\nu=\omega_1^L\), and fix a projective decoding
formula \(D(r,\xi)\) on reals and codes of countable
ordinals. Use a default output for invalid inputs, and
require invariance under changes of ordinal code. Write
\(D_r=\{\xi<\nu:D(r,\xi)\}\). At this stage we have not
assumed that every subset of \(\nu\) is in its range.

Use the following clauses.

1. A fixed projective predicate defines increasing sets
   \(B_n\) exhausting \(R\), closed under reading individual
   rows of a real-coded sequence.
2. For every \(n\) there are real parameters giving a
   list \(b_\xi\subseteq\nu\), \(\xi<\nu\), by a prescribed
   projective membership test. Each listed set has the form
   \(D_r\) for some real \(r\). There is also a rational-valued
   function given by a prescribed projective test, taking
   distinct values on comparable distinct nodes of the tree
   \[
     \{t\in2^{<\nu}:
        \operatorname{code}(t)\in B_n,\quad
        (\forall\xi<\operatorname{lh}(t))\
                                   t\not\subseteq b_\xi\}.
   \]
   Use a fixed constructible enumeration of each countable
   domain to code the nodes, for instance the first such
   enumeration in the constructible order.

These clauses are projective. There is no assertion that
the list parameters or the individual \(D\)-codes can be
chosen simultaneously in \(n\) or \(\xi\).

**Lemma 1.** These clauses imply that \(D\) maps the reals
onto \(\mathcal P(\nu)\).

**Proof.** Any wellorderable family of reals lies in one
\(B_n\).
Otherwise choose the first real outside \(B_n\) in the
given wellorder, for every \(n\), and apply exhaustion to
the real coding those choices. The particular row at the
bound is a contradiction.

Apply this observation to the codes of all countable
initial segments of \(a\subseteq\nu\). Alternatively the
following proof needs only that a single stage contains
such codes on a club, as is automatic with the stated
closure. Fix the list at that stage. If \(a\) is absent,
the closure points of the map taking \(\xi\) to one plus
its first disagreement with \(b_\xi\) give an uncountable
chain of nodes in the displayed tree. Here \(\nu\) is
regular since a countable cofinal sequence would give
a countable enumeration of \(\omega_1^L\) using the
constructible enumerations. A chain with pairwise distinct
rational labels of that length is impossible. Thus \(a\)
is listed and has a \(D\)-code. \(\square\)

Consequently \(H_\kappa\), the sets whose transitive closures
including themselves inject into \(\nu\), has the projective
interpretation of Lemma 2 of the capture argument. A list
in clause 2 can itself be supplied by a single \(D\)-code
for a binary relation on \(\nu\). A specializing function
can be supplied by a relation on an enumeration of the
relevant nodes by \(\nu\), with individual nodes given as
countable strings. A code for a transitive diagram of
hereditary size at most \(\nu\) is equally suitable.

There is no circular use of the interpretation. In a proposed
example one may first prove, using its actual finite stages
and the tree lists, that every subset of \(\nu\) has a
\(D\)-code. One may then use this fact to verify the fixed
formula for \(B_n\). In a model of the projective clauses
the formula is simply a syntactic predicate on reals until
Lemma 1 proves surjectivity. No correctness property of its
internal interpretation is needed in that proof.

## 2. The clauses over the interpreted segment

Suppose \(K_j\in H_\kappa\) are specified uniformly by
fixed projective predicates on the codes. Require that the
transitive bases increase, or more generally that
\(K_j\in L(K_{j+1})\). Put \(N_j=L(K_j)\), starting from
the transitive closure of the base. On \(H_\kappa\) the
predicate for membership in \(N_j\) is computed by the
levels below \(\kappa\). Indeed
\[
                     N_j\cap H_\kappa=L_\kappa(K_j)
\]
by the hull argument of Section 1 of
[the row descent note](row-reduction-dec14.md). This uses
the external wellorder of the transitive base for the hull,
without claiming an internal wellorder in \(N_j\).

Make the following further requirements.

3. \(B_j=R\cap N_j\). For every \(j\) there is \(z\in R\)
   such that \(K_j\in L[z]\). Every \(D_r\) belongs to some
   \(N_j\).
4. There is a specified increasing sequence
   \((\lambda_j:j<\omega)\) cofinal in the ordinals of
   \(H_\kappa\). Every such ordinal injects into \(\nu\)
   in some \(N_j\).
5. For every \(b\), every \(j\ge b+2\), every
   \(\alpha<\kappa\) and \(a\subseteq\alpha\) in \(N_j\),
   if \(a\cap c\in N_b\) for every \(c\subseteq\alpha\)
   countable in \(L\), then \(a\in N_{b+1}\).

All these requirements can be stated projectively.
In particular \(L[z]\cap H_\kappa=L_\kappa[z]\) by the
same hull argument, and constitution of the ordinal
sequence in clause 4 is a predicate on the individual
terms, with the assertion of cofinality over the coded
ordinals. For 5 all the sets in the clause lie in
\(H_\kappa\). Countability in \(L\) can be checked
with the corresponding enumeration in \(L\cap H_\kappa\).
The verification of 5 in the proposed grid uses
[Section 4 of the transfer argument](symmetric-grid-dec14.md).
There the countable sets of the earlier indexed model
are covered by constructible countable sets, so the
trace hypothesis in 5 implies the one used there.

Clause 3 implies that for each \(j\), possibly with a
different \(z\) each time,
\[
                    N_j\subseteq L[z]\subseteq N_\ell
                                                        \tag{1}
\]
for some \(\ell\). The second inclusion holds because
the reals are exhausted. In particular \(B_j\) has
cardinality at most \(\nu\) externally, by CH in \(L[z]\).
Every \(H_\kappa\)-object belongs to some \(N_j\). A
diagram for it is given by a subset of \(\nu\), which
belongs to a stage by Lemma 1 and clause 3. The transitive
collapse in that stage gives the same object.

## 3. Capture at the singular cardinal

**Theorem.** Under the preceding clauses
\[
                  \mathcal P(\kappa)=
                        \bigcup_{j<\omega}\mathcal P(\kappa)^{N_j}.
                                                        \tag{2}
\]
Each piece on the right is wellorderable in the ambient
universe, and if there is no free ultrafilter on \(\omega\),
there is none on \(\mathcal P(\mathcal P(\kappa))\).

**Proof.** Every countable sequence \(s\) of ordinals
belongs to a stage. To see this work in \(L[s]\); here
we code a sequence by its graph on ordinals. Its first
uncountable ordinal is \(\omega_1^L\), so \(0^\#\)
does not exist there. Apply
[Jensen covering](https://www.math.cmu.edu/~eschimme/papers/Published/CoveringPropertiesCoreModels.pdf)
to \(\nu\cup\operatorname{ran}(s)\) in this choice
model. There is a constructible cover \(D_0\) with
\(L[s]\)-cardinality \(\nu\), hence with order type
less than \(\kappa\). By clause 4 an injection of
\(D_0\) into \(\nu\) belongs to some stage. The sequence
of resulting countable ordinals is coded by a real,
using constructible enumerations. In a stage containing
that real and the injection one recovers \(s\).

Fix \(a\subseteq\kappa\). For all constructible countable
subsets \(c\) of \(\kappa\), code \(a\cap c\) by a real
using the first constructible enumeration of \(c\).
The codes form a wellorderable family, so lie in one
\(B_b\) by Lemma 1's argument. In particular the traces
are all in \(N_b\). For each \(\alpha<\kappa\), the
set \(a\cap\alpha\) belongs to some stage since it is
in \(H_\kappa\). Clause 5 puts it in \(N_{b+1}\),
enlarging its original stage as needed.

Take (1) for \(j=b+1\). A wellordering in \(L[z]\)
of \(\mathcal P(\kappa)^{L[z]}\) belongs to \(N_\ell\).
By it the sequence \((a\cap\lambda_j:j<\omega)\) is
coded by a countable sequence of ordinals. A stage
containing the wellordering and this sequence recovers
the union \(a\). This proves (2), and (1) also gives
the individual wellorderability asserted in the theorem.

If no free ultrafilter exists on the integers, all
ultrafilters are countably complete. One on \(\kappa\)
concentrates on some \(\lambda_j\), which injects
into \(\nu\), and hence into the reals using
\(\nu=\omega_1^L\). A countably complete ultrafilter on
the reals is principal by testing the individual bits.
If every ultrafilter on a wellordered \(Z\) is principal,
then every ultrafilter on \(\mathcal P(Z)\) is principal:
compare a variable subset to the set of points included
almost everywhere and take the least disagreement on
the assumption of nonprincipality. This would project
to a free ultrafilter on \(Z\). Apply this first to
\(\kappa\). For the second application let
\(Z=\mathcal P(\kappa)\), covered by the countably many
wellorderable pieces in (2). A nonempty disagreement
almost everywhere must hit one fixed piece almost
everywhere by countable completeness. Use a wellorder
of that one piece in the same argument. \(\square\)

For the bounded profile test one can now use the
anonymous \(N_j\)'s. In coding any extra real parameters
from \(B_e\), take its wellorder in a later stage as in
(1); the bound on the resulting profile may be enlarged
to include that stage. The obstruction to a free
ultrafilter on the integers can be supplied by
[the primitive clause](primitive-test-dec14.md), which
requires (2) but does not use the last implication of
the theorem.
