# Dominating constructibility degrees in towers of Laver extensions

The conclusion below concerns \(U_3\), the existence of a nonprincipal
ultrafilter on \(\mathcal P(\mathcal P(R))\), where \(R=2^\omega\).
The forcing arguments in Sections 1–3 take place in models of choice.
No wellordering of the final set of reals is assumed.

## 1. Recovery through a preceding extension with the Sacks property

Let \(N\subseteq W\subseteq W[\ell]\), where the pair \(N\subseteq W\)
has the Sacks property and \(\ell\) is Laver generic over \(W\).
Here we use the following two consequences of the Sacks property.

* Every function from \(\omega\) to \(\omega\) in \(W\) has a pointwise
  upper bound in \(N\).
* For any sequence of finite sets \(D_n\) in \(N\), every member of
  \(\prod D_n\) in \(W\) is caught by a sequence of subsets of the
  \(D_n\) in \(N\) of respective sizes at most \(2^n\).

Suppose that in an ambient universe, every real \(z\) has some
\((S_n:n<\omega)\in W[\ell]\) with
\[
     S_n\subseteq 2^{\ell(n)},\qquad |S_n|\le 2^n,\qquad
                  z\restriction\ell(n)\in S_n.                  \tag{1}
\]
We use the usual recursive coding of sequences of integers by reals.

**Lemma 1.** For every \(z\notin W\) satisfying (1) and every real
\(x\in W\), both \(\ell\) and \(x\) are Borel functions of \(z\)
with codes in \(N\). The codes may depend on \(x\) and \(z\).

**Proof.** Use the finite systems of centers of
[the Laver fusion argument](laver-sacks-dec14.md), Sections 2 and 5.
For clarity, below an arbitrary Laver condition forcing the width
bound on a name for a nonempty pruned tree \(U\), the construction
there gives a Laver tree \(P\) in \(W\). For each node \(t\) on or
above its stem there is a nonempty \(V_t\subseteq R\) of size at
most \(2^{|t|}\), in \(W\). For each child \(u=t^\frown k\) the
tree above \(u\) decides \(U\cap 2^k=V_u\restriction k\). For
every fixed \(m\), all sufficiently large children have
\(V_u\restriction m=V_t\restriction m\). We shall thin \(P\)
in \(W\) so that the decoder can use a real of \(N\) alone.

Fix a recursive indexing \(e\) of finite sequences by natural
numbers, with \(e(t)\ge |t|\). Put \(h(n)=2^{4(n+1)}\).
In \(W\), given \(n,m\) and a node \(t\) with \(e(t)\le n\),
select a sample of \(h(n)\) distinct children \(u=t^\frown k\)
such that
\[
             k>m,\qquad V_u\restriction m=V_t\restriction m,
\]
and such that the finite sets \(V_u\setminus V_t\) are pairwise
disjoint among the selected children of \(t\). This is possible
by convergence to \(V_t\) on every fixed finite prefix. In fact
each previously selected center outside \(V_t\) is excluded from
all sufficiently late children.

For these samples over all \(t\) with \(e(t)\le n\), form a bound
\(H(n,m)\) on every selected child index \(e(u)\) and on a prefix
length separating all distinct centers of the parents and sampled
children. Take a pointwise majorant in \(N\). Thus in \(N\) there
is a strictly increasing \(g:\omega\to\omega\) with \(g(n)\ge n\)
and
\[
            g(n)>H(n,g(n-1))\qquad(n\ge 1).
\]
Choose \(g(0)\) large enough to separate the centers of the stem
and to exceed its index.

For each \(n\) the finite data
\[
       \big(V_t\restriction g(n): e(t)\le n\big)
\]
belong to a fixed finite set in \(N\), using empty lists at
irrelevant nodes and the size bound \(2^n\) per entry. Localize
this sequence by one slalom in \(N\) of widths \(2^n\).
Let \(P_n\) be the union of all the sets of prefixes appearing
in the \(n\)-th list of the slalom. In particular
\[
   |P_n|\le(n+1)2^{2n}<h(n),\qquad
   v\in V_t,\ e(t)\le n\ \Longrightarrow\
                   v\restriction g(n)\in P_n .                 \tag{2}
\]

Start with the stem present at step zero. In \(W\) install
one child \(u\) of an already present node \(t\) at each
successive selected positive integer \(n\), scheduling every
installed node to receive infinitely many children. The selected
integers increase, and \(n\) must exceed \(g(n')\) for the last
selected integer \(n'\). Require also \(n\ge e(t)\) and that \(n\)
encode \((t,x\restriction |t|)\) by a fixed recursive coding
with infinitely many indices per pair. Use the sample at
\((n,g(n-1))\). Every new center of the chosen child must satisfy
\[
              v\in V_u\setminus V_t
                 \ \Longrightarrow\ v\restriction g(n)\notin P_n.
                                                                  \tag{3}
\]
There is a suitable child. Distinct new centers in the entire
sample have distinct prefixes of length \(g(n)\), and no two
sampled children of \(t\) share a new center. Thus at most
\(|P_n|\) children can fail (3). Taking \(n\) sufficiently large
also makes every sampled child fresh, because its last entry
exceeds \(g(n-1)\). Its index satisfies \(e(u)\le g(n)\).

The installed nodes form a Laver tree. Let \(b\) be a branch
and \(z\) satisfy \(z\restriction k\in V_u\restriction k\)
for each child \(u=t^\frown k\) on the branch. At each node
\(t\) on this branch there is a unique center \(v_t\in V_t\)
agreeing with \(z\) to length \(g(n(t))\), where \(n(t)\)
is the installation step of \(t\). Indeed the next child's
decision gives agreement even through length \(g(n(u)-1)\),
and the required separation was imposed when \(t\) was installed.
If \(v_u\ne v_t\) then \(v_u\notin V_t\), since the two centers
agree through the length separating the centers of \(t\).

Start the decoder at \(r=g(0)\). Search for the first \(n\ge r\)
with \(z\restriction g(n)\notin P_n\). This is precisely the
installation step of the next change of center. Until that step
the old center agrees with \(z\) through length \(g(n-1)\) and
is caught by (2) at every intervening index. At the change (3)
gives failure. The integer \(n\) reveals the parent \(t\) of the
change and \(x\restriction |t|\). Set \(r=g(n)\) and repeat.
The new center is caught from that index onward by (2), and
the next change occurs strictly later. There are infinitely many
changes if \(z\) is not a center, because the tested lengths tend
to infinity. We have then read arbitrarily long prefixes of both
\(b\) and \(x\) from \(z\), using just \(g,(P_n)\) and recursive
conventions. These searches give Borel operations, with defaults
in case of failure.

For the given \(x\in W\) this construction works below every
condition forcing the tree bounds. Apply density to the actual
generic \(\ell\), taking \(U\) to be the pruned tree of (1)
as in Section 5 of the cited note. The tests on its finite
levels are absolute to the ambient universe, and \(z\notin W\)
precludes equality with any center. This proves the lemma.
\(\square\)

## 2. Laver forcing adds no fresh subset of an ordinal of uncountable cofinality

**Lemma 2.** Let \(\lambda\) have uncountable cofinality in \(W\).
If \(A\subseteq\lambda\) in a Laver extension of \(W\) satisfies
\(A\cap\gamma\in W\) for every \(\gamma<\lambda\), then \(A\in W\).

**Proof.** Work below a Laver condition \(P\) forcing that
\(\dot A\subseteq\lambda\) is new. Identify sets with their
characteristic functions. At each node \(t\) on or above the stem
let \(K_t\subseteq 2^\lambda\) consist of those profiles \(a\)
such that for every finite \(F\subseteq\lambda\) some pure
extension at \(t\) forces \(\dot A\restriction F=a\restriction F\).
These are nonempty compact sets. Every finite decision by a
pure extension at \(t\) belongs to a profile in \(K_t\).
Indeed pure finite decision extends that decision on each larger
finite set. Use compactness of \(2^\lambda\) in \(W\). For
the elementary pure decision argument see Section 2 of
[the fusion note](laver-sacks-dec14.md).

Call a node good if, on infinitely many of its distinct immediate
successors, one can choose profiles in their respective compact
sets and pairwise disjoint basic clopen neighborhoods of these
profiles. At a bad node, outside of finitely many successors
the union of the successor compact sets is finite. Otherwise
choose profiles at distinct successors successively, avoiding
previously chosen profiles. From infinitely many distinct points
of \(2^\lambda\) one can select infinitely many with disjoint
basic clopen neighborhoods. At each step split the remaining
infinite family at a coordinate witnessing disagreement, retain
an infinite side and take one point from the other side together
with the corresponding finite cylinder.

At a bad node \(t\), discard finitely many more successors so that
every remaining profile recurs at infinitely many successors.
Such a profile belongs to \(K_t\). For each finite restriction
amalgamate the infinitely many pure extensions deciding it on
the respective successors. Consequently along the retained
successors the compact sets decrease by inclusion.

Starting with the good nodes, close the set of marked nodes
transfinitely under the rule that a node with infinitely many
marked children is marked. The stem must be marked. Otherwise
thin to unmarked nodes, discarding also the finitely many
exceptions at each bad node as above. Below the first level
all surviving profiles then lie in one fixed finite set, and
at all subsequent levels this remains true. The thinned tree
forces \(\dot A\) to belong to that finite set, since any
decision of a finite restriction with a longer stem extends
to a profile there. A condition forcing inequality to every
member of the finite set could be strengthened to decide
finitely many bits witnessing all those inequalities and
to have a longer stem. This contradicts newness.

Using decreasing marking ranks until reaching good nodes,
thin to a tree with a front of good nodes. At each node
of this front retain the infinitely many successors witnessing
goodness and make the indicated finite decisions by pure extensions
at the successors. Repeat the construction on every such successor
tree with its new stem and newly computed compact sets. Each
of these conditions still forces newness. Iterating through
\(\omega\) gives a Laver tree by fusion, since each completed
round preserves the successors already chosen and moves the
next front at least one level farther down each branch.

The countably many finite decisions made in all rounds use
coordinates bounded by some \(\gamma<\lambda\). No stronger
condition can decide \(\dot A\cap\gamma\) to equal a fixed
ground set. Indeed some later front meets its tree above its
stem and the infinitely many retained successors there give
pairwise incompatible finite decisions. Applied below any
condition forcing newness and all initial segments old, this
is a contradiction. \(\square\)

## 3. A ccc obstruction across a bounding prefix

Continue with \(N\subseteq W\subseteq W[\ell]\), and suppose
\(\nu=\omega_1^L\) is the common \(\omega_1\). Here it suffices
that \(W/N\) be bounding. Let \(D\subseteq W[\ell]\) be a
transitive inner model of choice with a ccc generic extension
inside \(W[\ell]\) containing \(\ell\). Assume that \(N,D\)
contain the same particular enumeration
\((c_i:i<\nu)\) of the functions \(\omega\to\omega\) of \(N\).

**Lemma 3.** Some real of \(D\) lies outside \(W\).

**Proof.** Otherwise every subset of \(\nu\) in \(D\) belongs
to \(W\). Indeed each of its proper initial segments has a
real code in \(D\), using constructible enumerations of the
countable ordinals. By assumption these codes are reals of \(W\),
so Lemma 2 applies.

Fix a constructible almost disjoint sequence of infinite sets
\((A_\xi:\xi<\nu)\) on \(\omega\). For each \(i\), at most one
\(\xi\) satisfies
\[
       c_i(\ell(n))\longrightarrow\infty,\qquad
       c_i(\ell(n))\in A_\xi\ \text{eventually}.                \tag{4}
\]
Using a name for \(\ell\) in the indicated ccc extension, \(D\)
has a sequence of countable bounds \(b_i\subseteq\nu\) covering
all the possible successful indices at each \(i\), by taking
antichains deciding the index with a default in case of failure.
The sequence is coded by a subset of \(\nu\) in \(D\), using a
constructible pairing. It therefore belongs to \(W\).

In \(W\), take any Laver tree \(q\), and list its immediate
successor sets above and at the stem as \(S_j\) for \(j<\omega\).
Some strictly increasing \(f\in N\) with \(f(n)>n\) majorizes
\[
         n\longmapsto\max_{j\le n}\min\{k\in S_j:k>n\}.
\]
Color the successive intervals of integers
\((f^r(0),f^{r+1}(0)]\) by a recursive sequence of colors
in which each integer appears infinitely often. This defines
a map \(c_i\in N\), giving 0 any default value. Every color is
taken infinitely often on every \(S_j\). Choose \(\xi\notin b_i\).
At each node of length \(n\) on or above the stem keep an
infinite set of successors of one color in \(A_\xi\) exceeding
\(n\). This forces (4). Thus the set of trees forcing (4) for
some \(i\) and some \(\xi\notin b_i\) is dense in \(W\),
contradicting the definition of the bounds. \(\square\)

## 4. The tower and its intrinsic degrees

Assume \(V=L(R)\) and \(\nu=\omega_1^V=\omega_1^L\).
Suppose the reals arise as the union of the reals of an increasing
tower of transitive choice models with the same ordinals and
\(\omega_1\),
\[
        N_{-1}=L,\qquad
        N_{i-1}\subseteq W_i\subseteq N_i=W_i[\ell_i],
                       \qquad i<\omega .
\]
Here \(\ell_i\) is Laver generic over \(W_i\), the pair
\(N_{i-1}\subseteq W_i\) has the Sacks property, and every
ambient real has the localization (1) at each \(i\).
Assume also that the ambient reals satisfy the constructible
block slalom hypothesis of
[the finite cocycles note](nonsplitting-limits-dec14.md).
The tower can be given externally in a common outer universe.
We do not assume a sequence of the generics in \(V\). In this
formulation the choice models need not be subclasses of \(V\).
Their reals and the indicated constructible inner models suffice.

**Lemma 4.** For every \(i\) and every real \(z\notin W_i\),
\[
                   R\cap N_i\subseteq L[z].
\]
Moreover \(R\cap N_i=R\cap L[\ell_i]\), and these sets and
the degrees \(Y_i=\{x:L[x]=L[\ell_i]\}\) are uniformly
ordinal-definable in \(V\).

**Proof.** Inductively \(L[z]\) already contains every real of
\(N_{i-1}\), trivially for the initial step. By Lemma 1 it then
contains every real of \(W_i\) as well as \(\ell_i\). Every real
in \(N_i\) is continuously readable from \(\ell_i\) with a real code
in \(W_i\) on a suitable Laver condition. To see this, at successive
levels use pure finite decisions of the next bit at all nodes of
that level, keeping earlier levels fixed. The set of conditions
with such a reading is dense. Now apply the result with
\(z=\ell_i\) itself.

For definability put \(B_{-1}=R\cap L\). Given \(B_{i-1}\),
the degree of \(\ell_i\) is the least constructibility degree of a
real \(x\) for which \(L[x]\) contains a function eventually
dominating all functions coded by members of \(B_{i-1}\).
Indeed \(\ell_i\) dominates the \(W_i\)-functions by the elementary
Laver thinning argument, and no real of \(W_i\) can supply
such a function by bounding over \(N_{i-1}\). All reals outside
\(W_i\) compute \(\ell_i\) in the constructibility order just
proved. This defines \(Y_i\), and \(B_i=R\cap N_i\) is the set
of reals constructible from any member of \(Y_i\). The same
description is correct inside \(L[\ell_k]\) for all \(i\le k\),
because it contains the required witnesses and the entire
sets \(B_i\). \(\square\)

## 5. Smooth countable classes without any assumption of ambient sealing

For \(x\in Y_i\), use the canonical \(L[x]\)-enumeration of
its reals, of length \(\nu\). For \(\alpha<\nu\) on \(Y_i\)
let \(E_\alpha\) be the equivalence relation generated by
pairs \(x,y\) such that each occurs before index \(\alpha\)
in the other's enumeration. These relations are continuous
and increasing, begin at equality, and cover \(Y_i^2\).
Every class is countable by finite paths from any one point,
using the constructible enumeration of \(\alpha\).
These definitions agree in \(V\) and in any \(L[\ell_k]\)
with \(k\ge i\), since all finite paths and the entire \(Y_i\)
are the same. In particular each individual class belongs to
\(L[\ell_i]\).

**Lemma 5.** For every \(E_\alpha\)-class \(C\) on \(Y_i\),
all reals of \(N_i\) are ordinal-definable from \(C\) in
\(L[\ell_i]\). Therefore the same holds in \(V\).

**Proof.** Put \(M_i=L[\ell_i]\). This class is definable in \(V\)
from \(i\), since it is \(L[x]\) for any \(x\in Y_i\).
Induct on \(i\), working in \(M_i\) for the induction step.
Put \(D=\mathrm{HOD}_C^{M_i}\), where the subscript allows
the single parameter \(C\), and take hereditary ordinal
definability from that parameter. This inner model satisfies
choice by least definition codes and has \(\omega_1=\nu\).

If \(i>0\), the image of \(C\) under the map sending \(x\) to
the \(L[x]\)-least point of \(Y_{i-1}\) is a nonempty countable
subset of \(Y_{i-1}\) ordinal-definable from \(C\) in \(M_i\).
It lies in one class \(C'\) of some \(E_\beta\) on \(Y_{i-1}\),
by countability and regularity of \(\nu\). Use the least such
\(\beta\). The class \(C'\) is ordinal-definable from \(C\)
in \(M_i\), and belongs to \(M_{i-1}\). By induction all reals
of \(M_{i-1}\) belong to \(D\), since definitions inside
\(M_{i-1}\) can be relativized in \(M_i\), where \(M_{i-1}\)
is definable. In particular \(D\) and \(N_{i-1}\) contain the
same enumeration of the latter's functions \(\omega\to\omega\):
use the canonical \(L[a]\)-enumeration for any \(a\in Y_{i-1}\).
At the first step use the enumeration in \(L\).

Inside \(M_i\) consider the forcing of nonempty
\(\mathrm{OD}_C\) subsets of \(C\) ordered by inclusion,
using ordinal codes of least definitions to present the
forcing in \(D\). The set of such least codes is bounded
by Replacement on the set of definable subsets of \(C\),
and the ordering on codes belongs to \(D\). Incompatibility
is disjointness. The forcing is ccc in \(D\), since a
\(\nu\)-sequence in \(D\) of incompatible codes would
give that many disjoint nonempty subsets of the countable
set \(C\) in \(M_i\). Evaluation at \(x\in C\) is generic
over \(D\). For a dense set of codes in \(D\), the union
of their interpretations covers \(C\), since the
complement would otherwise be a definable condition.
In the extension the bits of \(x\) are recovered by the
codes for the nonempty bit loci, which form a coded sequence
in \(D\). The extension is contained in \(M_i\) and
contains \(L[x]=M_i\), in particular \(\ell_i\).

By Lemma 3 some real \(z\in D\) is outside \(W_i\).
Lemma 4 now gives every real of \(N_i\) in \(L[z]\subseteq D\).
This proves the induction step. Relativization to the definable
class \(M_i\) in \(V\) proves the last assertion. \(\square\)

Thus each countable class can be enumerated uniformly from itself.
One can take its least ordinal-definable member and use that
member's constructible enumeration and a constructible enumeration
of the resulting countable order type.

## 6. Consequence for the ultrafilter problem

**Theorem.** Under the hypotheses of Section 4 there is a
symmetric extension with the same reals satisfying
\(\mathsf{ZF}+U_3\).

**Proof.** Use \(B_m=R\cap N_m\) as the increasing uniformly
definable exhaustion. Each \(B_m\) has a wellorder definable
from an element of \(Y_m\subseteq B_m\). All the reals definable
using ordinal and finitely many \(B_m\)-parameters thus form a
wellorderable family. Every wellorderable family of reals in
\(V\) lies in a single \(B_k\), since otherwise the first
member outside \(B_n\) for each \(n\) would form a sequence
coded by a real in one \(N_k\), which is impossible.

Choose the least \(k\ge m\) giving this bound for the definable
reals just described, and use \(Y=Y_{k+1}\) and the relations of
Section 5. Every class \(C\) has an ordinal-definable member
from \(C\) outside \(B_k\), by Lemma 5. That member also defines
a wellorder of \(B_m\) by its constructible wellorder. For
every \(x\in C\), \(\mathrm{OD}_{C,x}=\mathrm{OD}_C\), so the
homogeneous-set requirement at every limit is immediate. These
are exactly hypotheses 1–3 in Section 1 of
[the finite cocycles note](nonsplitting-limits-dec14.md).
All choices of indices and domains are uniform. Theorems 1
and 2 there give the conclusion. \(\square\)

In particular, this argument does not require a simultaneous
choice of generators or an ambient guarantee that no fresh
subsets of \(\omega_1\) appear over old layers. Lemma 2 is used
only between \(W_i\) and its immediate Laver extension. The
existence of such a tower is an additional hypothesis and does
not follow here from arbitrary \(\mathsf{ZF}\).
