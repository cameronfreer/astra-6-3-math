# A tower of anonymous collapses with independent binary coordinates

Research note, 14 December 2026

This is a proposed forcing construction for the hypotheses of
[the stage and ordinal tests](projective-delay-dec14.md) and
[the anonymous descent argument](anonymous-reduction-dec14.md).
It uses an independent Cohen real in each high copy. No
individual orbit is assigned a distinguished place in the
anonymous row. In particular the construction uses neither the
finite group calculation for fixed marker classes nor an
iteration of perfect tree coding forcings.

## 1. Sizes and notation

Start in \(L\), put \(\nu=\omega_1^L\), and choose
\[
     \lambda_j=\aleph_{\omega\cdot j+1}^L,\qquad
     \mu_{j,k}=\aleph_{\omega\cdot(j-1)+6+k}^L
                         \quad(j\ge1,\ k<\omega).
\]
Write \(\Lambda=\sup_j\lambda_j\). For each of the
\(\mu_{j,k}\) choose in \(L\) the first pair of disjoint
stationary subsets \(S_{j,k,0},S_{j,k,1}\) of its ordinals
of cofinality \(\omega\), using the canonical constructible
ordering. For a countable \(X\subseteq\lambda_j\), its
pattern is \(z\in2^\omega\) when
\[
        \sup(X\cap\mu_{j,k})\in S_{j,k,z(k)}
                                              \quad(k<\omega).
                                                               \tag{1}
\]
There is at most one such pattern. Some sets have none.

The anonymous models and the real layers are
\[
        K_j=(Z_1,\ldots,Z_j),\qquad N_j=L(K_j),\qquad
        B_j=R\cap N_j,\qquad R=2^\omega .
\]
Here \(N_0=L\) and each \(Z_j\) is a set of reals. Take
\(Z_0=\{0^\omega\}\) just for the first pattern requirement.
The notation \(L(K_j)\) starts with the transitive closure
of the indicated base. A finite-support iteration in a
choice outer world supplies the generics. Its row \(j\)
is precisely the set forcing in \(N_{j-1}\) defined below.
The indexed finite-stage outer model and \(N_j\) are
generally different. Assertions about countability and
preservation in the construction refer to \(N_j\) or to
the **one-step** generic extension of \(N_{j-1}\), unless
an outer model is specified.

We use the following induction hypotheses at a row \(j\).
The model \(M=N_{j-1}\) satisfies ZF with DC and has
\(\omega_1=\nu\). Countable sets of ordinals in it are
covered by sets countable in \(L\). If \(j\ge2\), no
continuous function on Cantor space in \(M\) maps
\(B_{j-2}\) onto \(B_{j-1}\). This is
\((\dagger)_{N_{j-2},M}\) of
[the approximation note](lagged-approximation-dec14.md).
The fresh block in (1) retains its regularity and stationary
partitions through the small preparatory collapse. Section 6
verifies the required size bounds by induction.

## 2. One row

The coordinate indices form \(I=\nu\). The following descriptions
use a product of identical copies. The first two factors have
countable supports. The last three have finite supports. A single
condition has only countably many nontrivial coordinates in all.

### 2.1. A preliminary collapse

Let
\[
     C_i=\operatorname{Fn}_{<\nu}
                   (\nu,\mathcal P(\nu)^M),\qquad i\in I,
\]
with extension of functions as strengthening. The countable-support
product \(C\) is countably closed in \(M\). By DC it adds no new
countable sequences of ground objects. To see this directly, for
a name for such a sequence successively decide its entries on a
descending sequence and take a lower bound. In particular
\(\nu\) is preserved. Each generic union \(h_i\) maps \(\nu\)
onto \(\mathcal P(\nu)^M\), by the dense sets for the individual
arguments and values.

The model \(M[\vec h]\) satisfies ZFC. One such enumeration
wellorders the old reals, hence the transitive closure of
the finite tuple \(K_{j-1}\) of sets of reals. The relative
constructible hierarchy consequently has a definable
wellordering in the extension, using this enumeration as
a parameter. In particular every ground set of names is
wellorderable there. The values of the names occurring in
any one name are therefore wellorderable there. This gives
choice in the extension without assuming it in \(M\).

### 2.2. Recording the preceding row

Let \(Q_i\) consist of countable continuous strictly increasing
chains \((X_\xi:\xi\le\beta)\) of countable subsets of
\(\lambda_j\) whose patterns all belong to \(Z_{j-1}\).
Order them by end extension and include the empty condition.
The order in \(M\) is unchanged in \(M[\vec h]\) since \(C\)
adds no countable sequences of ordinals. The same applies to
its countable-support product \(Q\).

In \(M[\vec h]\), for every \(z\in Z_{j-1}\), the family
of countable sets of pattern \(z\) is stationary, by mutual
stationarity at countable cofinality. See
[the stationary coding calculation, Sections 1–3](stationary-dec14.md)
and the [Foreman–Magidor theorem](https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/6610-11511_2006_Article_BF02401842.pdf).
The same proof supplies the prescribed trace on the block
together with a trace in any prescribed stationary subset
of \(\nu\).

For a countable elementary submodel \(D\) with
\(D\cap\lambda_j\) of an allowed pattern, meet the dense
sets in \(D\) along a descending sequence of product
conditions in \(D\). Require that at every coordinate in
\(I\cap D\) the chains exhaust \(D\cap\lambda_j\) and have
lengths cofinal in \(D\cap\nu\). These are countably many
tasks, and each individual requirement for a point or a
length is dense by the ordinary end-extension argument.
All indices used by a condition in \(D\) are in \(D\).
The union with last point \(D\cap\lambda_j\) at each such
coordinate is a lower bound. It follows that \(Q\) adds
no new countable sequences of ordinals and preserves
stationary subsets of \(\nu\). Each individual positive
pattern remains stationary by choosing that pattern for
the master model. The negative witness is the generic
continuous exhaustive chain at any one coordinate.

We denote these chains by \(\vec X_i=(X^i_\xi:\xi<\nu)\).
Each supplies a canonical surjection \(f_i:\nu\to\lambda_j\):
use the first constructible enumeration of the countable
order type of each nonempty \(X^i_\xi\), followed by the
increasing enumeration of that set, and pair \(\nu\) with
\(\omega\). Empty sets may contribute zero. Thus the
stationarity of a positive pattern can now be tested by
ordinary stationarity on \(\nu\), using the initial ranges
of \(f_i\).

### 2.3. Specialization

For \(j=1\) omit this factor. For \(j\ge2\), let
\[
    T_i=\{t\in(2^{<\nu})^{N_{j-2}}:
           (\forall\xi<\operatorname{lh}(t))\
                                     t\not\subseteq h_i(\xi)\}.
                                                               \tag{2}
\]
In this formula subsets are identified with their binary
functions of length \(\nu\). These are trees with the
inherited order, allowing gaps in their heights. There
is no chain of length \(\nu\) in \(M[\vec h,\vec X]\).
We justify this before performing the specialization.

By the induction hypothesis \((\dagger)_{N_{j-2},M}\)
and countable cover, the closed product \(C\) cannot add a
new subset of any ordinal whose restrictions to countable
sets of \(N_{j-2}\) all belong to \(N_{j-2}\). This is
Lemma 2 of the approximation note. It preserves
\((\dagger)\) because it adds no reals. The product \(Q\)
has the same exclusion property. For this apply the binary
splitting proof of that lemma within a single countable
elementary model as in Section 2.2, with the name and
starting condition in the model. At every node extend
within the model to incorporate the next master tasks
and then split the answers at a new disagreement index,
using elementarity. Every path has the indicated
end-extension lower bound. The countable set of indices
of disagreement is covered by a countable set of \(L\),
since the first step added no countable ordinal sequences.
The continuous recovery of every binary path from such
an old trace contradicts \((\dagger)\) as before.

The union of a chain of length \(\nu\) in (2) would have
all countable initial segments in \(N_{j-2}\), hence all
its restrictions on sets countable there. Indeed each
such set of indices is bounded below \(\nu\). This union
would therefore be in \(M\). But every such branch is
listed by \(h_i\), contradicting (2) above its index.

Now use the finite-condition specializing order \(S_i\)
whose conditions are finite functions from \(T_i\) to
\(\omega\) giving distinct values on comparable distinct
nodes. Its generic union \(s_i\) is total. The finite-support
product \(S\) is the same specializing order on the disjoint
union of the trees. It and its square are ccc, by
[the finite-condition lemma](anonymous-ccc-dec14.md).
In particular this stage has countable approximation for
subsets of ordinals over its immediate ground. One can
alternatively use [Chodounský and Zapletal, Theorem 2.8
and Corollary 3.3](https://arxiv.org/pdf/1409.4596).
The specializations prohibit unlisted branches in any
later universe in which \(\nu\) remains regular.

### 2.4. An individual real code and a free binary coordinate

For each \(i\), encode the following data by a single
subset \(A_i\) of \(\nu\):

* The relation \(\eta\in h_i(\xi)\) for \(\xi,\eta<\nu\).
* The prewellordering induced by \(f_i\) and the table
  \(f_i(\eta)\in X^i_\xi\).
* The graph of \(s_i\), indexing each of its nodes by
  the first \(\xi\) at which \(h_i(\xi)\) is its real code.
  Use a fixed constructible real coding of a countable
  binary string, including a code for its length.

Use constructible pairing and distinct tags. The real codes
in the last item belong to \(M\), so the required indices
exist. For \(j=1\) use an empty last item. The prewellordering
has order type \(\lambda_j\); collapse of its quotient
recovers the actual values of \(f_i\), and then the displayed
table recovers the whole chain. These are one-coordinate
names throughout.

For each \(\eta<\nu\) take the first constructible real
coding a wellorder of a subset of \(\omega\) of type
\(\eta\). Let \(D_\eta\) be the set of codes of its
finite initial segments. These infinite subsets of
\(\omega\) are pairwise almost disjoint. A coding condition consists of a
finite binary string and a finite set of indices below
\(\nu\). Extension lengthens the string and enlarges
the finite set. For each previously listed \(\eta\in A_i\)
it puts no new ones in \(D_\eta\). Its generic real
\(c_i\) satisfies
\[
                   \eta\in A_i\quad\Longleftrightarrow\quad
                                 |c_i\cap D_\eta|<\omega .
                                                               \tag{3}
\]
Indeed list any desired index by extending the finite set.
For every \(\eta\notin A_i\), arbitrarily many further
ones are possible on \(D_\eta\) by almost disjointness.
Allowing all finite lists in the conditions, with the
inactive indices ignored by the order, makes their
domain independent of \(A_i\).

Finally add a Cohen real \(x_i\) independently of all the
preceding data. Take finite supports for the product of
the coding orders and these Cohen orders. Its square is
ccc by the finite delta-system argument, agreeing on
the finitely many root strings. Thus it too has
countable approximation. The new \(c_i\)'s are pairwise
distinct, since two strings on distinct coordinates can
be made incompatible at an unrestricted position, or
by the independent first-factor data they encode.

The filter of every coordinate is determined by
\((c_i,x_i)\). In the two preliminary orders use the
generic function and chain. For \(S_i\) test containment
in the total specialization. For the almost disjoint
order check the string and the finitely many eventual
restraints from that string onward. For the Cohen order
check the finite string. Each of these descriptions is
exact: if a condition passes the test, it is compatible
with every condition in the generic filter, so belongs
to it by the dense set deciding membership. Each test
can be performed from these reals by the indicated
decoding, including the quotient prewellordering.

## 3. Independence and the anonymous model

There is a dense product presentation in \(M\). A condition
assigns to each coordinate a collapse fragment, a club
fragment, a finite specialization, an almost disjoint coding
condition and a Cohen string. The first two parts have
countable support. The last three have finite support.
The collapse and club fragments at \(i\) must force the
legality of the indicated nodes for specialization there.
Use the successive orders, with the strengthened earlier
parts forcing the later comparisons. Names in the
comparisons at \(i\) refer to that index alone.

Indeed all conditions in the last products have finite entries
from fixed ground sets. Specializing nodes are old by (2).
Thus one may decide the actual finite entries by strengthening
the preceding parts, working from the last component backwards.
Each projection then forces the required local tests. A
contrary local extension could be combined with the unchanged
complementary coordinates, first in the ordinary product of
the preliminary parts and then inductively in the dense
presentation through the preceding components. For (2) one
only checks particular old strings against the generic list,
and the final order tests on strings refer to the particular
decoded subset \(A_i\). These local membership and order
tests are absolute to the complementary extension.

A ground list of coordinate conditions with these support
requirements belongs to the generic precisely when all its
entries belong to the coordinate generics. In fact such a
list is then compatible with every generic condition. On
the finitely many coordinates with nontrivial last factors
use common extensions there. On the other countably many
coordinates use simultaneous extension of compatible
preliminary fragments. DC in \(M\) suffices. Apply the
dense set deciding membership of that list.

Put
\[
 Z_j=\big\{\langle(c_{s(k)},x_{s(k)}\mathbin{\triangle}F(k)):
                                    k<\omega\rangle:
        s\in M,\ s:\omega\hookrightarrow I,\quad
        F\in M,\ F:\omega\to[\omega]^{<\omega}\big\},           \tag{4}
\]
using fixed recursive coding by a real. In particular \(Z_j\)
is invariant under every ground permutation of \(I\) and
every ground family of finite flips of the final Cohen
coordinates. These flips act simultaneously, since the
Cohen part of a condition is finite. The \(c_i\)'s do
not use the final Cohen reals. The anonymous extension
is \(N_j=L(K_{j-1},Z_j)\). Every \(c_i\) and \(x_i\)
belongs individually to it by (4).

Write \(W\) for the one-step indexed generic extension of
\(M\) by this row.

**Lemma 1.** \(W\) satisfies ZFC, has \(\omega_1=\nu\)
and countable cover over \(M\) for sets of ground objects.
Every countable sequence in \(W\) of elements of \(N_j\)
belongs to \(N_j\). In particular \(N_j\) has the same
reals as \(W\), satisfies DC and has countable cover
over \(L\) for sets of ordinals.

**Proof.** The first preliminary factor supplies choice.
Both preliminary factors add no countable sequences
of ground objects, and the last two product stages
are ccc. Countable deciding antichains in a choice
ground give countable cover by the possible entries.
Apply this successively to countable subsets of a fixed
old set. The resulting countable list of ground objects
in the preliminary extension belongs to \(M\). These
same facts give preservation of \(\nu\).

Every real of \(W\) belongs to \(N_j\). Work over
\(M[\vec h,\vec X]\). Use countable antichains deciding
the successive digits of a name for the real, with
conditions in the dense finite presentation for the
specialization, coding and Cohen orders. All entries
are in \(M\): they use finite strings, finite sets of
countable ordinals, finite specializing functions on
old nodes and the finitely many indices. The sequence
of the lists with their decisions therefore belongs to
\(M\) by the preliminary distributivity. Cover the union
of these supports by one injective sequence of indices
in \(M\), padding by fresh indices if needed. Its tuple
in (4) with zero changes supplies the corresponding data
in \(N_j\). The coordinate tests of Section 2.4 evaluate
the antichains and recover the real.

A sequence of elements of any ground set in \(W\) now
belongs to \(N_j\), using countable cover and a real of
indices into an old enumeration. For a sequence of
arbitrary elements of \(N_j\), choose in \(W\) term
descriptions over \(K_j\). They use countably many
ordinals, the finitely many specified sets of reals,
and countably many reals and integers. The ordinal list
is available by the ground-set assertion, first bounding
it by an ordinal. The real parameters together form one
real in \(W\), hence in \(N_j\). Evaluating the terms
recovers the sequence. Applying this to a dependent
sequence chosen in \(W\) gives DC. Cover for ordinals
composes with the earlier cover over \(L\). \(\square\)

**Lemma 2.** The pair \(M,N_j\) satisfies
\((\dagger)_{M,N_j}\).

**Proof.** A real code of a continuous function in \(N_j\)
belongs to the model before the final Cohen product
extended by countably many of those Cohen coordinates,
by countable deciding antichains. Choose a Cohen real
at another index. It belongs to \(N_j\) by (4) and
is new over the restricted extension. Every value of
the function at a real in \(M\) is in the restricted
extension. \(\square\)

## 4. Delayed approximation in the actual stages

**Lemma 3.** Suppose \(b\le j-2\). If \(a\subseteq\tau\)
is in \(N_j\) and \(a\cap u\in N_b\) for every
constructible countable \(u\subseteq\tau\), then
\(a\in N_{j-1}\). Consequently \(a\in N_{b+1}\).

**Proof.** Work in the one-step indexed extension \(W\)
of \(M=N_{j-1}\). In every intermediate model,
countable sets of ordinals have constructible countable
covers. Thus the trace of \(a\) on each such set belongs
to that intermediate model, by intersecting the given
trace on a cover with the set. At each of the two ccc
product stages the square is ccc, so countable
approximation puts \(a\) in the model preceding that
stage. This is the splitting pairs argument of
[the finite-condition lemma](anonymous-ccc-dec14.md).
At this point \(a\in M[\vec h,\vec X]\).

The traces on all sets countable in \(N_{j-2}\) belong
to \(N_{j-2}\), again by constructible covering and
\(N_b\subseteq N_{j-2}\). The argument in Section 2.3
for the two preliminary products applies to arbitrary
\(\tau\), so \(a\in M\). Repeat down to
\(N_{b+1}\). \(\square\)

## 5. The terminal model

Take the outer finite-support iteration of the rows and
put
\[
                  V^*=L((Z_j:1\le j<\omega)).
\]
The proof in [the tail calculation](anonymous-tail-dec14.md)
applies to the product presentation above. Each row uses
exactly the poset computed from the previous anonymous
parameters. Its old permutations move either of two
condition supports off the other, fixing (4) as a set.
This remains true when the outer enumeration is present.
Thus one may couple generics below two finite conditions
so that their anonymous sequences agree, and use
identical generics on the remaining tail. That proof gives
\[
       \text{every set of ordinals in } V^*
                       \text{ belongs to some } N_j.          \tag{5}
\]
In particular \(\nu=\omega_1^{V^*}\), since a code of
its countability would already appear at a finite stage.
Its regularity follows from \(\nu=\omega_1^L\).
The reals of \(V^*\) are exhausted by the \(B_j\)'s.
This does not require that the full indexed outer iteration
preserve \(\nu\). A hidden branch in one indexed model can
conflict with a later specialization. The one-step
calculation took place over \(N_{j-1}\), where there was
no such hidden branch.

## 6. Size bounds

For completeness we verify the choice of blocks. The outer
iteration through row \(j\) has a dense presentation of
size at most \((\lambda_j^+)^L\) in \(L\). Induct from the
trivial forcing, using \(\lambda_0=\nu\) as a size bound
index at the initial step. In the outer extension through
row \(j-1\), each preliminary collapse condition admits
a code by a subset of \(\nu\): use the relation for
the indexed partial functions on \(I\times\nu\) with
values in \(\mathcal P(\nu)^M\), and the domain indicator.
Use constructible pairing. In this statement \(I=\nu\)
as an ordinal regardless of its outer cardinality.
In a ground of choice there are at most
\[
                 2^{\nu\cdot(\lambda_{j-1}^+)^L}
                          =(\lambda_{j-1}^{++})^L
\]
nice names on a dense forcing of the inductively bounded
size, with the computation on the left in \(L\).
This counts the names for subsets of \(\nu\) by the
antichains giving their bits. One may always force the
code of an indicated condition to be one of these names
and use the unique decoding. Thus the outer iteration
through the small part still has a dense presentation
of size strictly below \(\mu_{j,0}\).

In particular all the new regulars in (1), and
\(\lambda_j\) itself, retain regularity in this outer
extension. The constructible stationary sets there
remain stationary: for a name for a club, bound the
possible least points above each ordinal using the
small forcing, then take closure points of those bounds.
Regularity and the required stationarity descend to
\(M[\vec h]\). This applies below any initial condition,
or by extending any proposed counterexample in the small
anonymous model to an outer generic. The preliminary
collapse can be factored first in the outer forcing:
it is an ordinary product with \(Q\), and the remaining
finite entries in the dense presentation may be kept
unchanged when the collapse condition is strengthened.

For the full row, a condition in Section 3 admits a
subset-of-\(\lambda_j\) code. The only additional large
data are countably many chains of countable subsets of
\(\lambda_j\); use their actual index, length and element
relations. The finite old nodes in the last components
use their real codes. Counting names once again gives
the bound \((\lambda_j^+)^L\) for the whole iteration
through row \(j\). This proves the induction and shows
also that \(N_{j-1}\) has no injection
\(\lambda_j\to\nu\). Indeed there is none in the indexed
outer stage through \(j-1\).

It follows that
\[
                        (\nu^+)^{V^*}=\Lambda.
\]
Every \(\lambda_j\) admits an injection into \(\nu\)
in \(N_j\) by the surjections of Section 2.2. Conversely
the graph of an injection of \(\Lambda\) into \(\nu\)
in \(V^*\), coded by ordinal pairing, would belong to
some \(N_m\) by (5). Its restriction to \(\lambda_{m+1}\)
is impossible. Write \(\kappa=\Lambda\) below.

## 7. The projective presentation

We verify the clauses of
[the delayed capture note](projective-delay-dec14.md)
in \(V^*\). The verification is allowed to use (5), which
was proved directly from forcing. The implication from
the projective clauses in an arbitrary model does not
use (5).

**Decoding.** For any real \(c\), (3) defines a subset
of \(\nu\) by a fixed projective formula with inputs real
codes of the countable ordinals. The canonical constructible
almost disjoint family can be read by countable wellfounded
levels in \(L\). The least real coding each indicated
countable ordinal appears in such a level together with
all its predecessors in the constructible order. Check
wellorder type against the input code by an actual
isomorphism and exclude all earlier codes with that type.
These are fixed projective tests. Return as
\(D_r\), for \(r\) coding \(c,\xi\), the \(\xi\)-th
section of its tagged \(h\) relation, with a default on
ill-formed input. For every \(a\subseteq\nu\) in \(V^*\)
choose \(N_m\) containing it by (5). At row \(m+1\)
each \(h_i\) lists \(a\). Thus \(D\) maps onto
\(\mathcal P(\nu)^{V^*}\). This gives the projective
interpretation of \(H_\kappa\) in this particular model
before any appeal to the definitions of the stages.

**The cardinal and stationary parameters.** On \(H_\kappa\)
the predicate of being in \(L\) is computed by
\(L_\kappa\), by condensation. For ordinals below
\(\kappa\), a constructible comparison of cardinalities
has hereditary size at most \(\nu\) in \(V^*\), hence
belongs to that segment whenever it exists. Thus all
the displayed \(\lambda_j,\mu_{j,k}\) are identified
there by their indicated indices in the constructible
cardinals. The constructible stationarity tests for
subsets of \(\mu_{j,k}\) are also correct, since all
the constructible club witnesses belong to the segment.
Consequently the constructible choices in (1) are
uniformly available.

**Recovering the rows.** For every \(j\) the set \(Z_{j-1}\)
consists exactly of the reals \(z\) for which pattern (1)
is stationary, tested by the trace on \(\nu\) of any
surjection \(\nu\to\lambda_j\). The graphs of these
surjections and the clubs used in the test are in
\(H_\kappa\). For two surjections \(f,g\), taking closure
points of the maps matching least preimages gives a club
on which \(f[\alpha]=g[\alpha]\). This is valid in ZF
by regularity of \(\nu\). Hence the test is independent
of the surjection.

For positive \(z\) use the master construction at row
\(j\) in the choice model after the preliminary collapse.
It yields the positive stationary trace, preserved by
the ccc factors and hence true in \(N_j\) as well.
Every later row preserves such stationary subsets of
\(\nu\) from the anonymous ground. For the initial closed
collapse use the argument in the next paragraph. For \(Q\)
use the simultaneous trace requirement of Section 2.2.
The remaining factors
are ccc. An alleged club in \(V^*\) killing the stationary
trace would belong to some stage by (5).

More precisely one maintains positivity in the preceding
one-step indexed model \(W\) at each stage. By Lemma 1
all countable sequences of members of its anonymous
submodel belong to that submodel. Thus the next collapse
\(C\) from that submodel is still countably closed in
\(W\). In \(W\), a model of choice, it preserves the
stationary subset in question by the ordinary countable
elementary model argument. For any condition allegedly
forcing a disjoint club over the anonymous model, pass
to a \(W\)-generic for this same order below that
condition. It is also generic over the anonymous model,
and the alleged disjoint club would contradict preservation
in the larger extension. Thus positivity holds after this
collapse in the next local extension, and the following
components preserve it in the ensuing choice models.
This argument uses only the preceding one-step indexed
model, which shares its countable sequences with the
anonymous model in the indicated sense. At the initial
stage start directly in \(L\).

For negative \(z\), even if the real first appears much
later, the particular continuous exhaustive chain at one
coordinate of row \(j\) has every pattern in \(Z_{j-1}\).
It is in \(N_j\), since \(c_i\) recovers it. Its trace
therefore gives a club avoiding the pattern \(z\) in
\(V^*\) by the same closure-point argument. This proves
the stated characterization.

**The stage bases and the tree lists.** Each \(K_j\)
belongs to \(H_\kappa\). In fact \(h_i\) from row \(j+1\)
enumerates all reals of \(N_j\) as part of its range.
It induces an external wellordering of the transitive
base of hereditary size at most \(\nu\). The membership
tables saying which of these reals lie in each of the
finitely many \(Z_l\), \(l\le j\), are subsets of
\(\nu\) after fixed pairing, and belong to \(N_{j+1}\).
A real of row \(j+2\) decodes these tables as a section
of its \(h\) relation. Join the two coordinate reals
and the countable index code into \(z\). Formula (3)
and its countable-ordinal computations are absolute to
\(L[z]\), where \(\omega_1=\nu\). Thus \(K_j\in L[z]\).
This uses a real \(z\) for one \(j\) at a time.

The preceding recognition of individual \(Z_l\) now
defines the full bases on the interpreted codes, by
requiring that the coded sets contain precisely the
reals satisfying the corresponding tests. Membership in
\(N_j\cap H_\kappa=L_\kappa(K_j)\) is therefore projective
by the relative level calculation in the descent argument.
In particular this supplies the fixed projective formula
for \(B_j\). These layers are increasing, closed under
reading individual rows of a real, and exhaustive by (5).

For the list at \(B_n\) take any one coordinate at row
\(n+2\). Its list is \(h_i\), the specialization is
\(s_i\), and (2) is exactly the required tree. A countable
string is in \(N_n\) precisely when its canonical real code
is in \(B_n\). Formula (3) with parameter \(c_i\) reads
the list and the color of each node through its first
index. These fixed formulas on real codes give the list
and specialization clauses, with distinct natural numbers
on comparable nodes. The ordinal cofinality and injection
clauses follow from Section 6, and the delayed trace clause
from Lemma 3. The latter is an additional conclusion when
the descent argument uses only the codes on \(\nu\).

**The individual-coordinate test.** In the notation of
[the anonymous descent proof](anonymous-reduction-dec14.md),
take \(P_j(q,z)\) to perform the tests of Section 2.4 at
each entry of the coded sequence in (4). The ordinal
surjection \(f_c\) comes from collapsing the prewellorder.
All these tests use objects of \(H_\kappa\). In particular
there is no test of genericity. On arbitrary purported
parameters \(q\) use the same finite or countable
comparisons with a default on malformed tuples. The tests
are absolute between the one-step indexed model and the
terminal model on actual parameters. The earlier lists of
conditions used as witnesses have hereditary size at most
\(\nu\) in \(V^*\), since all their ordinals are bounded
by \(\lambda_j\) and their entries are coded by countably
many such ordinals and subsets of \(\nu\). The full
permutation and flip actions are those verified in Section
3. This gives the local forcing hypotheses of the descent
calculation.

Thus the clauses in the two linked arguments have a
simultaneous model, subject to the forcing and transfer
proofs just described. The anonymous descent proof gives
the implication from the clauses to the absence of a
nonprincipal ultrafilter on \(\mathcal P(\mathcal P(R))\).
