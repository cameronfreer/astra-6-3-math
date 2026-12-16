# A preterminal test for comparison persistence

6 November 2026. Author derivation only. The accompanying check is by
the same author. No independent review or formal verification is claimed.
The arbitrary mixed Knaster quotient and the repair of Shelah's result
remain open.

An original reader that is not Cohen over the entire first Hechler
extension cannot satisfy the comparison-persistence criterion. Its
failure survives on a tail of the countably dense comparisons. In the
generic-bound comparison, one explicit meager set covers every such
failure. This gives a necessary condition for the comparison strategy,
not a necessary condition for Knasterness itself.

## 1. Setup and inputs

Work in a ZFC model M. Put

    P=RO(H_a^M),    B=RO(P*H_d^full),    A=RO(H_d^M).

The specified A embedding retains d. Fix a B-name c for a binary real,
using countable labeled antichains for its prefixes and nice first-stage
names for the terminal bounds. For g in M intersect omega^omega, put

    R_g={(s,f) in H^M:f<=*g},    S_g=RO(R_g*H_d^full).

The name c_g denotes the retained interpretation. Each R_g is atomless
with a countable dense subset, hence is forcing equivalent to Cohen
forcing. The terminal step is full in the actual R_g-extension.

We distinguish the two assertions

    B forces c Cohen over M[a],                         (PT)
    cofinally many g satisfy
        S_g forces c_g Cohen over M[d].                 (CP)

Here cofinality uses eventual domination, after the threshold needed
to interpret the fixed name. Usually c is already assumed Cohen over
M[d] in B. The implication (CP) implies (PT) below does not require
that assumption or full support of the raw output.

The retained inputs are:

- [Selected antichains and Boolean diagrams](cohen_persistence_in_countably_dense_first_stage_comparisons.md),
  SHA-256 `6F051BEEC9A6F492BB69C41E3E9ABB88B222D6A619FA7E61A02CC6D646994756`.
  A countable package needs no cardinal preparation: one function
  eventually bounds its countably many first-stage bounds.
- [Meager covering between two models](meager_covering_for_relative_cohen_endpoints.md),
  SHA-256 `E4988C7BEA35C41EE7DE03B3FA7F2E2BFC1D9C2EA37A1FE26977216DC66796B1`.
  If the M-reals are nonmeager in N and d dominates every N-function,
  each N-coded meager Borel set has a full meager cover coded in M[d].
  A countable forcing extension N of M satisfies the nonmeagerness
  hypothesis.
- [The generic-bound interpolation](generic_bound_interpolation_factorization.md),
  SHA-256 `918993F3A493035BD4AE1E5180F06315EDD4082A74723835FF3E52D350549C2F`.
  In H_g^M*R_g(a), a is Hechler generic over M and g mod 2 is Cohen
  over M[a]. Appending full terminal H retains the complete side B.
- [Cohen followed by domination](cohen_then_domination_meager_cover.md),
  SHA-256 `1F3269C6945EACDC0071CE1BEC8F70DBBA2F8260A07139297E120A207E17FD54`.
  Its explicit block-disagreement cover contains the full interpretation
  of every meager Borel code in the model preceding the Cohen real.

## 2. A preterminal failure survives on a whole comparison tail

**Theorem 1.** If (PT) fails, then there are a positive normalized
condition b in B and a function g_0 in M such that, for every g>=*g_0,
the retained b_g is positive and

    b_g forces c_g is not Cohen over M[a_g].             (1)

Consequently, for every such g,

    S_g does not force c_g Cohen over M[d].              (2)

In particular (CP) implies (PT).

**Proof of (1).** Failure of (PT) supplies a positive condition and a
first-stage name for a closed nowhere-dense set K such that the condition
forces c in K. Indeed, failure of Cohen genericity means missing a dense
open subset of the countable Cohen poset in the first-stage extension.
Its avoided-body tree is closed nowhere dense. Strengthening chooses
one first-stage name for that tree. Normalize the condition as

    b=(p,s,F_dot),

where p forces that K is closed nowhere dense. Outside p, totalize K
as the empty closed set. Choose a first-stage name for a hole map:
for every binary string t it gives an extension v of t outside the
tree of K. This certifies nowhere density by countably many finite
tests. Retain its coordinate antichains and the tree-membership
antichains, together with p and the data for b and c.

For precision, capture can be retained using the selected-diagram
lemma. For each finite binary string t, let

    c_t=||t is a prefix of c|| in B,
    k_t=||t belongs to the tree of K|| in P.

The source identities include

    b meet c_t <= k_t for every t.                     (3)

Include these elements, their finite Boolean relations, and countable
antichain representations of the first-stage k_t. Include the chosen
prefix decompositions defining c_t. This is a countable package, so
one threshold retains it in S_g. Its interpretation agrees with the
actual first-stage tree and with the actual c_g prefixes. The hole-map
certificates remain valid: any failure would be witnessed by finitely
many retained first-stage decisions, whose compatibility is unchanged.

The preserved inequalities (3) say that b_g forces every prefix of c_g
into the interpreted tree K_g. Thus b_g forces c_g in K_g. The tree is
still closed nowhere dense, and injectivity on the selected Boolean
diagram makes b_g positive. This proves (1).

**Proof of (2).** Work in an S_g extension and put N=M[a_g]. Because
R_g has a countable dense subset, the M-reals are nonmeager in N.
The terminal d dominates every function of N. The meager-covering
lemma therefore puts K_g inside an M[d]-coded meager Borel set, with
full interpretations. Below b_g the real c_g lies in that cover, so
it is not Cohen over M[d]. No uniform choice of that cover across g
is asserted or needed. This proves (2) and its stated contrapositive.

The conclusion is failure somewhere below the positive b_g. It is
not a claim that S_g forces failure on every cone.

## 3. Preterminal Cohen genericity itself also persists

**Theorem 2.** If (PT) holds, there is g_1 in M such that, for every
g>=*g_1,

    S_g forces c_g Cohen over M[a_g].                   (4)

Thus the truth or failure of global preterminal Cohen genericity is
eventually stable in these comparisons. This is weaker than persistence
over the old terminal model M[d].

We give the coding argument because the complexity is lower than for
the unresolved mixed assertion. After the first stage, the fixed
two-step name evaluates to a code x for countably many labeled
terminal Hechler antichains deciding the output. Inactive entries are
marked zero. All Hechler conditions in these arrays use full bounds
from the evaluated model.

Validity of these antichains is coanalytic in x. Pairwise incompatibility
is Borel. Failure of maximality is witnessed by a Hechler condition
incompatible with every array entry, which is an analytic condition.
Countably many such validity requirements remain coanalytic.

For a valid x and a finite binary word t, compatibility of a Hechler
condition q with the value ||t is a prefix of c_x|| is Borel in q,x,t.
It means that q and a finite tuple of appropriately labeled entries
from the bit arrays have a common extension. Finite Hechler
compatibility uses only their stems and finitely many bound values;
there are countably many candidate tuples.

Let D be a subset of the countable Cohen poset. The assertion that D
is a maximal antichain is arithmetic in its code. The failure of the
map t -> ||t is a prefix of c_x|| to preserve some maximal Cohen
antichain has the form

    there exist q and D such that
      D is a maximal Cohen antichain, and
      q is incompatible with ||t is a prefix of c_x||
      for every t in D.                               (5)

This is analytic in x. Avoiding (5), together with validity, is
therefore a coanalytic property. For a total real name it is precisely
that full Hechler forcing makes c_x Cohen over its ground model.
Zero images of some cylinders are allowed; full support is not used.

Represent this coanalytic property by well-foundedness of a countable
tree whose membership uses finitely many coordinates of x. Under (PT),
P forces that the evaluated tree is well founded. Choose a P-name for
an ordinal rank function on it. The ccc of P bounds the possible rank
values by one countable ground ordinal: each node's ordinal name has
countably many possible values, and there are countably many nodes.

Retain the first-stage coordinate antichains for x and for this rank,
as well as the antichains needed for the original name interpretation.
One eventual bound handles this countable family. In every later R_g
comparison, a failed rank inequality or tree-code identity would have
a finite witness in compatible retained decisions, contradicting the
original forced certificate. The rank remains a rank into the same
well-founded ordinal. It excludes new infinite branches too.

Thus the evaluated terminal name satisfies the coanalytic property
in M[a_g], including all maximal Cohen antichains of that model. This
proves (4). It is not merely preservation of selected old Cohen tests.

The key distinction is that (5) uses the countable Cohen poset.
The unresolved mixed test uses old terminal Hechler times Cohen;
maximality of an antichain there already has a real quantifier.
The preceding countable rank certificate does not settle that test.

## 4. One explicit cover in the generic-bound comparison

Now let

    J=H_g^M*R_g(a),      T=RO(J*H_d^full),
    B_a=RO((H_a*H_d^full)^M).

Here R_g is computed in M[g]. Put e(n)=g(n) mod 2 and, using d, define

    l(0)=0,
    l(n+1)=max(l(n)+1,d(l(n))),
    I_n=[l(n),l(n+1)),
    W(e,d)={x: for all sufficiently large n,
                   x restricted to I_n != e restricted to I_n}.

**Theorem 3.** T forces that W(e,d) is a meager F_sigma set with code
in M[g,d] containing the full interpretation of every M[a]-coded
meager Borel set.

By the interpolation theorem, e is Cohen over M[a]. The model
M[a,e] is contained in M[g,a], and the full terminal d dominates all
its functions. The explicit Cohen-then-domination cover applies with
ground model M[a], giving exactly W(e,d). Its closed pieces require
block disagreement after a fixed cutoff. Each is nowhere dense,
because any finite word can be extended to agree with e on a later
whole block. This also verifies meagerness in M[g,d].

In particular, if b in B_a forces c into an M[a]-coded meager set,
its complete image in T forces c in W(e,d). This applies to the
condition b from Theorem 1 whenever (PT) fails.

Moreover every positive b in B_a has upper projection 1 onto the
initial H_g algebra. For a normalized condition (p_a,s,F_dot(a))
and any old first g-condition p_g, extend their first stems separately
and combine them into a J-condition. There is no restriction between
the two already fixed stems. Then use the terminal condition
(s,F_dot(a)). This proves compatibility with p_g. A normalized
refinement of arbitrary positive b gives the general assertion.

Consequently, if (PT) fails, H_g forces that its R_g(a)*H_d^full
quotient has a positive condition forcing c into W(e,d). In particular
no positive H_g cone forces persistence for this reader. This statement
concerns the generic-bound sufficient criterion, not Knasterness.

The F_sigma cover does not contradict the preceding side-projection
calculation. That calculation excludes forced capture in one closed
nowhere-dense test below a finite side intersection. Deciding which
closed piece of W(e,d) captures c may require a new full T-condition.
Finite side intersections were proved not to be order dense.

## 5. Where a preterminal failure could be coded

**Proposition 4.** Suppose c is Cohen over M[d] in B. Let E be any
specified complete subalgebra of P with a countable dense subset.
Then c is Cohen over M[G_E]. In particular c avoids the full
interpretation of every meager Borel code in M[G_E].

The E-extension preserves nonmeagerness of the M-reals. This holds
for arbitrary countable dense presentations, including ones with
atoms: the standard proof uses countably many forcing conditions and
countably many named closed pieces. The terminal d dominates every
function of M[G_E], since it is full over M[a]. Apply the two-model
covering lemma to M subset M[G_E]. Each meager code in that model
has a meager cover in M[d], which c avoids.

Thus a closed nowhere-dense code witnessing failure of (PT) for an
actual relative Cohen reader must lie outside every such intermediate
model. Searching for that failure using only a first-stage Cohen
parameter cannot work. Dependence on the full first Hechler extension
is essential for this particular route.

## 6. The necessary test and finite support are not sufficient

There is a simple example inside the type of forcing used by a
comparison. Let e be Cohen over M, let d be full Hechler over M[e],
and put

    x(n)=e(n) xor (d(n) mod 2).

Use the complete old terminal factor A=RO(H_d^M) in
U=RO(Cohen_e*H_d^full).

**Proposition 5.** The forcing U makes x Cohen over M[e]. Every
finite x-pattern has upper A-projection 1. Nevertheless U forces
x not Cohen over M[d].

For the first assertion, digitwise parity of d is Cohen over M[e],
and translation by the fixed real e is a homeomorphism of Cantor
space in that model.

For finite support, start with an arbitrary old terminal condition
(s,f) and a proposed output word t. Extend s to a legal stem w whose
length is at least |t|. Prescribe the first |t| bits of e to be
t xor (w mod 2) on those coordinates. This Cohen condition followed
by the terminal condition (w,f) is positive, lies below (s,f), and
forces t to be a prefix of x. Thus every positive old terminal
condition meets that output cylinder.

For failure of terminal genericity, let p_e(n) enumerate the
1-positions of e in increasing order, starting with n=0. This is a
function of M[e], so d eventually dominates it. For N<omega define
in M[d]

    C_N(d)={z: for every n>=N, at least n+1 of the bits
                          z(0),...,z(d(n)) are 1}.

Each C_N(d) is closed. It is nowhere dense. Given a finite word,
choose n>=N larger than its number of 1-bits and with d(n) beyond
its length, and extend by zeros through d(n). Such n exists since
d eventually dominates the identity. The extension misses C_N(d).

The real e belongs to some C_N(d). Therefore x belongs to the
M[d]-coded meager set

    {z xor (d mod 2): z belongs to union_N C_N(d)}.

It cannot be Cohen over M[d]. This example is not an original mixed
Cohen reader of the required kind. It shows precisely that preterminal
Cohen genericity plus full finite terminal support does not prove the
remaining countable-antichain assertion, even in a countably dense
first-stage comparison.

## 7. Consequences and remaining questions

The comparison method now has an additional necessary test. An
arbitrary original relative Cohen reader must satisfy (PT) before
it can satisfy (CP). A failure of (PT) would refute (CP) on a whole
tail and would also defeat the positive generic-bound-cone criterion.

No such original relative Cohen reader is constructed here. Nor is
it proved that every original relative Cohen reader satisfies (PT).
Even a proof of that assertion would leave the mixed terminal tests
unresolved: Theorem 2 preserves Cohen genericity over M[a_g], whereas
(CP) asks for it over the different model M[d].

Finally, (CP) is a sufficient condition for the prepared Knaster
quotient conclusion. Its failure alone is not a counterexample to
that conclusion. The arbitrary mixed quotient and the global repair
remain open.
