# Recovering an old real layer and recording a countable orbit

Working note, 14 December 2026

These lemmas concern the lower-bound approach of
[the sealing note](lower-dec14.md). They are local ZFC forcing results.
The last section lists the separate tasks in a projective application.

## 1. Recovering an old layer

For each \(k<\omega\) let \(\mu_k\) be a member of a strictly increasing
sequence of regular uncountable cardinals, and let \(\lambda\) be a
regular cardinal above their supremum. Choose disjoint stationary sets
\[
             S_{k,0},S_{k,1}\subseteq\mu_k\cap\operatorname{cof}(\omega).
\]
For a real \(x\in2^\omega\) put
\[
 T_x=\left\{X\in[\lambda]^\omega:
       (\forall k<\omega)\ \sup(X\cap\mu_k)\in S_{k,x(k)}\right\}.
\]
The Foreman–Magidor theorem on mutual stationarity at countable
cofinality implies that every \(T_x\) is stationary. One uses the
algebra version with constants for the \(\mu_k\)'s and with closure
under a function for the desired club. See
[Foreman and Magidor, *Mutually stationary sequences of sets*, Acta Math. 186 (2001)](https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/6610-11511_2006_Article_BF02401842.pdf)
or the statement in
[Theorem 3.2 of *Forcing Axioms and Definability of the Nonstationary Ideal*](https://ivv5hpp.uni-muenster.de/u/rds/Forcing_Axioms_and_Definability_of_NS.pdf#page=6).

**Lemma 1.** Suppose \(M\) is a forcing extension of \(L\), the sequence
of cardinals and the partitions are in \(L\), and they have the
indicated regularity and stationarity in \(M\). Suppose
\(W\supseteq M\) is a further ZFC extension preserving
\(\omega_1^M\) and the stationarity of every old \(T_x\), meaning
the same sets of countable subsets formed in \(M\).
If \(z\in W\) is a real and \(L[z]\) contains a surjection
\(f:\omega_1^W\to\lambda\), then
\[
                         \mathbb R^M\subseteq L[z].
\]

Indeed the sets \(f[\xi]\) for \(\xi<\omega_1\) form an increasing
continuous exhaustive chain. Their infinite members give a club in
\([\lambda]^\omega\). For \(x\in M\) choose \(X=f[\xi]\in T_x^M\).
This \(X\) belongs to \(L[z]\), and the displayed rule uniquely
recovers \(x\) from \(X\) there. The argument requires no choice of
a sequence of witnesses as \(x\) varies.

The hypotheses on \(M\) are obtained by placing the block strictly
above the size of the forcing used to reach \(M\), as computed in
\(L\). All the cardinals remain regular and every new club in any
of them contains an old club. For example, bound the possible
values of the least member of a named club above each given ordinal
using a maximal antichain of size less than the regular cardinal,
then take closure points of the bounds.

**Corollary 2.** Suppose in addition that \(z_0,z_1\) are two such
witnesses in independent forcing extensions of \(M\) sitting inside
\(W\). Then the intersection of the real parts of \(L[z]\) over
all such \(z\) in \(W\) is exactly \(\mathbb R^M\). The same holds
if one uses any subfamily containing these two witnesses. Indeed
the two independent extensions intersect in \(M\), and Lemma 1 gives
the reverse inclusion. This observation does not assert that an
arbitrary decomposition into independent factors is compatible
with an ultrafilter separation.

## 2. Preserving older stationary subsets

Here is the version of the mutual stationarity argument needed when
one must preserve stationary sets unrelated to the new block.

**Lemma 3.** Work in ZFC. Suppose \(\rho<\mu_0\) is infinite and
\(A\subseteq[\rho]^\omega\) is stationary. For each \(x\in2^\omega\)
and sufficiently large regular \(\chi\), there are stationarily many
countable elementary submodels \(N\prec H_\chi\) with
\[
                N\cap\rho\in A,\qquad N\cap\lambda\in T_x .
\]
Additional fixed parameters and a prescribed club of models may be
included.

**Proof.** Expand \(H_\chi\) by the parameters, Skolem functions
and a function giving the required closure for the prescribed club.
For each ordinary Skolem term \(t(\vec v,\vec w)\) for this
countable language and every \(k\), add a function
\[
 g_{t,k}(\vec v)=
 \sup\{t(\vec v,\vec b)+1:\vec b\in\rho^{|\vec w|},
                              \ t(\vec v,\vec b)\in\mu_k\}.
\]
It takes values below \(\mu_k\) by regularity. Apply mutual
stationarity to this expanded structure, using a wellordered copy
and closure functions on a large enough regular ordinal if necessary.
Obtain countable \(X\) with the desired suprema. Compute the
ordinary Skolem hull \(Y=\operatorname{Sk}(X\cup\rho)\), adjoining
each ordinal below \(\rho\). The new functions ensure that
\(\sup(Y\cap\mu_k)=\sup(X\cap\mu_k)\) for each \(k\).

For \(a\in[\rho]^\omega\) take the ordinary Skolem hull of \(X\cup a\)
inside \(Y\). The traces on \(\rho\) of these hulls contain a club,
by taking fixed points of the increasing continuous closure operation.
Choose a trace in \(A\). The corresponding countable model contains
\(X\) as a subset and lies in \(Y\), so all its required suprema
are unchanged. This proves the lemma.

## 3. Coding a real class by a club

Let \(C\subseteq2^\omega\) be nonempty. Define \(Q_C\) to consist
of continuous increasing sequences
\[
          (X_\xi:\xi\le\eta),\qquad
          \eta<\omega_1,\qquad X_\xi\in\bigcup_{x\in C}T_x,
\]
ordered by end extension. Strict inclusion is allowed throughout.
Adjoin the empty condition. We use only the members of these sets
as computed in the ground.

**Proposition 4.** The forcing \(Q_C\) adds no new countable sequences
of ordinals and preserves \(\omega_1\). It preserves all stationary
subsets of \([\rho]^\omega\) for \(\rho<\mu_0\), and each \(T_x\)
for \(x\in C\). It adds a club disjoint from every \(T_y\) with
\(y\notin C\), including any real \(y\) added in a further extension
preserving \(\omega_1\). For the last assertion \(T_y\) is computed
by the formula of Section 1 in that further extension.

**Proof.** Let \(N\prec H_\chi\) be countable with
\(N\cap\lambda\in T_x\), \(x\in C\), containing all fixed
parameters and a prescribed condition \(p\). Meet all dense open
sets in \(N\) by successive end extensions in \(N\) below \(p\).
Require also that every point of \(N\cap\lambda\) enter the
chain and that lengths strictly increase. These requirements are
dense by unboundedness of any one of the allowed \(T_x\)'s.
The union, with the new top \(N\cap\lambda\), is a condition
below the entire sequence. For a name for a countable ordinal
sequence use the dense sets deciding its individual entries.
This proves distributivity for countable sequences and hence
preservation of \(\omega_1\).

For a named club on \([\rho]^\omega\) and an old stationary
\(A\) there, choose \(N\) as in Lemma 3. The master condition
forces \(N[G]\cap\rho=N\cap\rho\), which belongs to the named
club by the closure characterization. The same argument with a
fixed \(x\in C\) at \(\lambda\) preserves \(T_x\). In fact it
preserves every old stationary set of countable models which can
be met simultaneously with this requirement.

The generic union is continuous, is exhaustive by the dense sets
for each point, and has length \(\omega_1\). For the last claim,
if a condition forced countable length, distributivity would
make the union a countable union of countable ground sets with
an old ordinal code, which cannot exhaust \(\lambda\).
In any further extension preserving \(\omega_1\) its infinite
members still constitute a club, since the chain is continuous
and exhaustive. The pattern of each of its members is absolute
and lies in \(C\). Distinct reals give disjoint patterns. This
proves the assertion.

In particular \(Q_C\) is not proper when \(C\ne2^\omega\).
Every old \(T_y\) with \(y\notin C\) was stationary, and
ordinary proper forcing preserves such stationary sets. Its
covering property for countable sets of ordinals follows directly
from the fact that it adds no countable ordinal sequences.

**Symmetry.** The poset depends only on the unordered \(C\).
Two conditions may be extended to the same length and to a common
last point. To justify this even for initially different lengths,
in the master construction take one model containing both and
use the dense sets for lengths exceeding every ordinal of
\(N\cap\omega_1\). Their common endpoint is \(N\cap\lambda\) at
index \(N\cap\omega_1\). The cones are then isomorphic by replacing
the initial segment. For \(C=[y]_{E_0}\) the definition is
unchanged by every finite flip of \(y\).

## 4. Approximation over an earlier ground

**Proposition 5.** Suppose \(C\) and the block are in \(M\), with
the hypotheses of Section 1 there. First add a Sacks real, then
use \(Q_C\), this time computing the pattern sets in the Sacks
extension. The two-step forcing has \(\omega_1\)-approximation
and cover over \(M\).

**Proof.** Sacks forcing is proper, has approximation and prevents
a perfect set of old reals, by the elementary splitting arguments in
[the sealing note, Section 2](lower-dec14.md). Write \(W\) for the
Sacks extension. For an arbitrary ordinal \(\tau\) and \(x\in C\),
the family of \(M\)-countable traces \(X\) on a sufficiently large
ordinal \(\nu\) containing \(\lambda,\tau\), with
\(X\cap\lambda\in T_x^M\), is stationary in \(M\) and remains
stationary in \(W\). Thus in \(W\) a countable elementary model \(N\)
can be chosen with all relevant parameters, \(N\cap\tau\) countable
in \(M\), and \(N\cap\lambda\in T_x^M\). This is precisely a model
at which the chain construction in Section 3 works.

If \(p\) forced that a new subset of \(\tau\) had old restrictions
to all \(M\)-countable sets, choose such an \(N\) containing \(p\)
and the name. Build a binary tree of conditions in \(N\) as in
Section 3, deciding opposite bits below \(\tau\) at each split.
Such a split exists by newness and elementarity. Along every branch
meet the dense sets from \(N\) and decide successively all the
entries on a fixed \(M\)-enumeration of \(N\cap\tau\). The
enumeration need not be in \(N\). The master lower bound exists
on every path. The resulting continuous injection of Cantor space
into the bit sequences on this enumeration has only old values,
a contradiction. Cover is immediate from the preceding results.
The same composition with earlier approximation and cover follows
by covering intermediate countable sets by earlier countable sets.

One uses a fresh Sacks step again if a later argument calls for
a ground over which the last step is proper and old reals have
no perfect subset.

## 5. Reading the codes projectively

Here are sufficient hypotheses for translating these facts into
second-order arithmetic. They isolate what must actually be supplied
by the forcing construction.

Suppose that a ZF model has \(\omega_1=\omega_1^L\), and a fixed
projective formula \(\Phi(z,\xi_1,\ldots,\xi_j)\), with a real
parameter \(z\) and real codes for countable ordinals. Assume the
valid codes are projectively recognizable, are invariant under
change of ordinal representatives, and give subsets of
\(\omega_1^j\) in \(L[z]\). Assume that every subset of
\(\omega_1^j\) required below has such a code. It suffices to have
one universal representation for subsets of \(\omega_1\), via
constructible ordinal pairing. We do not infer this representation
merely from membership in some \(L[z]\).

Relations coded this way can give diagrams of structures of size at
most \(\omega_1\), using a subset of \(\omega_1\) modulo an
equivalence relation if necessary. A binary relation on ordinals
below \(\omega_1\) is wellfounded exactly when no descending sequence
is coded by a real. If wellfoundedness fails, recursively choose
the least available next element of a nonempty subset with no
minimal member. The least constructible real codes for the ordinals
in the resulting sequence give one real. This is also sufficient
to handle quotients, by least representatives.

One can certify that a coded extensional wellfounded structure
is a true \(L_\theta\) by supplying diagrams for its constructible
levels, their membership in one another as appropriate and their
first-order satisfaction relations. The Tarski recursion, equality
with the collection of definable subsets at each successor and the
union test at each limit are fixed first-order checks on the
supplied diagrams and the syntax on \(\omega\). The hierarchy
can start from the empty set and include the final segment as a
distinguished domain. Induction in the true wellfounded collapse
verifies the diagrams. Conversely, whenever all required relations
on \(\omega_1\) can be coded, a true \(L_\theta\) with an enumeration
by \(\omega_1\) supplies such a diagram. In particular these tests
have some fixed finite projective complexity.

For clarity, take a sequence
\(\lambda_n=\aleph^L_{\gamma_n}\) with uniformly specified countable
indices, for example \(\gamma_n=\omega\cdot(n+1)+1\). The regular
cardinals of the block may be successor cardinals in \(L\) with
indices in the preceding interval. A code for an order of type
\(\alpha\) qualifies as high at \(n\) if in every certified
\(L_\theta\) in which a coded isomorphism identifies that order
with the predecessors of an ordinal, the ordinal has at least
\(\gamma_n\) infinite cardinals strictly below it. In making this
test compare the external wellorder of the cardinals of the
diagram with \(\gamma_n\), or use an explicitly coded order
embedding of \(\gamma_n\) into that wellorder. One may instead use
the equivalent test of having no coded isomorphism onto a strictly
smaller ordinal. All comparisons are on coded wellorders, so the
test is projective under the stated coverage hypotheses.

If \(\alpha\ge\lambda_n\), no smaller true \(L_\theta\) containing
\(\alpha\) can have lost any true infinite cardinal of \(L\) below
\(\alpha\). If \(\alpha<\lambda_n\), a code for
\(L_{(\lambda_n^+)^L}\) together with the order isomorphism
witnesses failure. This uses the usual constructible condensation
fact that \(H_\chi^L=L_\chi\) for uncountable regular \(\chi\)
of \(L\). In the intended application the next large collapse
and its successors make all these particular diagrams available.
This avoids a spurious high label inferred from the premature
cardinal calculations of a short initial segment.

Similarly one can use the first sufficiently long constructible
levels to identify the \(\mu_k\)'s and the canonical constructible
partitions. For example, require a certified \(L_\theta\) with
a distinguished ordinal correctly identified as \(\lambda_n\)
by the previous test and exclusion of all strictly smaller
qualifying ordinals. Require it also to contain a sufficiently
long true successor level by imposing the analogous test on
\((\lambda_n^+)^L\). The partitions may be the first pairs in
the constructible ordering which have the required properties
there. Every club or stationary-set counterexample below
\(\mu_k\) in \(L\) belongs to this level, so these choices agree
with the original ones.

After \(\lambda\) has been collapsed to \(\omega_1\) fix one
coded surjection \(f:\omega_1\to\lambda\). For any \(x\), the
stationarity of the pattern tested on **all current** countable
subsets is equivalent to stationarity on \(\omega_1\) of
\[
        \{\xi<\omega_1:f[\xi]\in T_x\}.
\]
Use a bijection in place of a surjection if desired. The trace
equivalence follows from continuity and exhaustiveness. In ZF
one may test stationarity by the trace formulation alone. For
two surjections, taking closure points of the maps matching
their least preimage indices gives a club on which their
initial ranges agree. Here \(\omega_1=\omega_1^L\) ensures
regularity. Testing every coded club on \(\omega_1\) therefore
reads the marked class if all those clubs admit codes. In a
symmetric union of stages the same argument works if each such
club belongs to a later stage preserving the positive patterns
and containing a negative club witness where appropriate.

## 6. Scope of the argument

There is no need for the coding relation to be universal in
arbitrary models of the eventual projective implication. The
implication can refer directly to the projectively defined
layers and marker classes, adding the required individual
properties to its antecedent. Universality is needed in the
constructed example to verify those antecedents.

The club method records a chosen \(E_0\)-orbit without using
a distinguished enumeration of all old reals. On its own it
does not imply that an orientation selects a member of that
orbit. That requires, for instance, the low-coded compact
charts of [the orientation draft](ultrafilter-separation.tex).
One must also preserve the failure of a simultaneous choice
and rule out higher ultrafilters. No conclusion at level
three is asserted in this note.

