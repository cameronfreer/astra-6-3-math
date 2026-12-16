# Relative freshness and enlarged preterminal factors

2 November 2026. Author derivation and author check only. No independent
review or formal verification. The arbitrary mixed quotient and the
full consistency repair remain open.

The comparisons preserve more than a countably dense first-stage factor.
They also preserve the assertion that a specified first-stage real is
new over that factor. This permits adjoining a fresh-branch Cohen reader
to the entire intermediate algebra from the preceding theorem. Every
complete subalgebra of the enlarged algebra still has a precaliber
omega_1 quotient in the original two-Hechler algebra.

## 1. Setup and retained inputs

Work in a ZFC ground W. Put

    P=RO(H_a^W),             B=RO(P*H_d^full),
    A=RO(H_d^W),
    R_g={(s,f) in H^W:f<=*g}, S_g=RO(R_g*H_full).

Let E<=_c P be a specified complete algebra with a countable dense
subset, and put T_E=RO(E*H_d^full), with the same terminal real d.

By Lemma 2 of
[Quotients over countably dense preterminal factors](quotients_over_countably_dense_preterminal_factors.md),
SHA-256 `7B6876B523F0F586480DF9AB393F66D3BD53ECFB672A745B0746EAB4E5642D08`,
there is a threshold g_E such that for every g>=*g_E a complete embedding
j_g:E->RO(R_g) satisfies

    pi_(j_g[E])(r)=j_g(pi_E(r)) for every basic r in R_g. (1)

The specified old/full embedding also gives J_g:T_E->S_g completely,
retaining E and d. Write Q_g=RO(R_g).

For the quotient conclusions we assume

    b^W>omega_1 and cov(M)^W>omega_1.                    (2)

Then S_g has strong caliber, meaning indexed caliber
(omega_1,omega_1). We use the selected-diagram theorem and the transfer
calculation for complete homomorphisms with possible kernels in
[Cohen persistence in countably dense first-stage comparisons](cohen_persistence_in_countably_dense_first_stage_comparisons.md),
SHA-256 `6F051BEEC9A6F492BB69C41E3E9ABB88B222D6A619FA7E61A02CC6D646994756`.

## 2. Uniform reflection of first-stage closed tests

Fix a P-name x in 2^omega or omega^omega, using prefixes in the
corresponding alphabet. Choose countable basic H-antichains C_s
representing each value ||s is a prefix of x||, with the corresponding
complement antichains. Include a fixed nice bit presentation. There is
a threshold g_x above their bounds and g_E. In every R_g for g>=*g_x
these antichains remain maximal, are consistent with the bit
presentation, and define a real x_g.

**Lemma 1.** For every g>=*g_x, every basic r in R_g, and every finite
string s in that alphabet,

    pi_(j_g[E])^(Q_g)(r meet ||s is a prefix of x_g||)
       = j_g(pi_E^P(r meet ||s is a prefix of x||)).      (3)

Consequently, for every E-name K for a closed subset of that space,

    r forces in Q_g that x_g belongs to K
       iff r forces in P that x belongs to K.           (4)

The Q_g interpretation of K uses j_g. One threshold works for all
E-names K, not merely a selected family of codes.

**Proof.** Expand r meet ||s is a prefix of x|| as the join of
r meet q for q in C_s. A nonzero meet of two basic H-conditions is
represented by their longer legal stem and the maximum of their bounds.
Both bounds are <=*g, so this meet is again represented in R_g.
Equation (1) applies to every such meet. Upper Boolean projection
preserves arbitrary joins. Taking these countable joins on both sides
therefore proves (3).

Code K by an E-name for a downward-closed tree, and let b_s in E
be its Boolean value that s belongs to the tree. The assertion that
r forces membership in K is equivalent to

    r meet ||s is a prefix of x|| meet (not b_s)=0
    for every finite s.

Intersecting with an E-element can be tested after projection to E.
Equation (3) makes every one of these zero tests identical in P and
Q_g. This proves (4), without a separate threshold depending on K.

The lemma concerns shared basic conditions r in R_g. It does not assert
that arbitrary P-conditions have been retained in Q_g, or that every
Borel truth has the same forcing value in the two algebras.

## 3. Relative newness and atomlessness

**Corollary 2.** If P forces x not to belong to W[G_E], then for every
g>=*g_x, Q_g forces x_g not to belong to W[G_E].

If this failed, choose a basic r in R_g and an E-name y for a real such
that r forces x_g=y. Apply (4) to the E-name for the singleton {y}.
The same basic condition in P would force x=y, a contradiction. A
failure of newness has such a fixed-name witness after strengthening.

The same argument gives another consequence. If P forces x Cohen over
W[G_E], then Q_g forces x_g Cohen over W[G_E] on the same tail. A
positive failure would put x_g into an E-coded closed nowhere-dense
set; (4) would give the same failure in P. Closed nowhere density of
the code is preserved by the complete embedding of E.

**Corollary 3.** On a sufficiently large tail, E forces Q_g/G_E to be
atomless and countably dense, hence forcing equivalent to Cohen forcing.

For this apply Corollary 2 to the canonical first real a. A forcing
with a countable dense subset adds no real dominating all ground
functions, whereas a dominates all of W. Thus P forces a outside
W[G_E]. Its coordinate presentations use basic stem conditions, so
they can be included in the fixed threshold.

The real a_g determines the R_g-generic filter. An atom in Q_g/G_E on
a positive cone would therefore put a_g in W[G_E] on that cone,
contrary to Corollary 2. A countable dense subset of R_g gives a
countable dense subset of its quotient after removing the conditions
that do not survive. This proves the corollary.

## 4. A fresh Cohen reader over the entire intermediate algebra

Assume x is binary and P forces it new over W[G_E]. Fix an old injection
v:2^<omega->omega and put, in the first-stage extension,

    X_x={v(x restricted to n):n<omega},
    label(v(x restricted to n))=n mod 2.

Let z=tau_x(d) be the sequence of labels at d's visits to X_x.
We may also fix any P-name U for a certified regular Cohen reader and
put

    c=eta_U(z).                                         (5)

The identity reader is allowed. Here a certified regular Cohen reader
is a Cohen name for a Cohen real together with the countable finite
certificates specified in
[Preterminal regular Cohen readers](preterminal_regular_cohen_readers.md),
SHA-256 `D2EFEDF840A10C63463C731D41C212B40865FAF4AA13D09F58DE43228330E684`.
Its code and certificates may belong to the entire first-stage model;
they need not belong to the E-extension.

Lemma 1 of that note, applied with smaller model W[G_E] and larger
model W[a], gives

    B forces c Cohen over W[G_E][d].                     (6)

Preserve the countably many first-stage deciding antichains for U and
its certificates, as well as those for x. All sufficiently large R_g
then evaluate U to a valid reader U_g. Every failed certificate relation
would have a finite counterexample witnessed by compatible original
decisions in H, contrary to the original forced validity.

By Corollary 2, x_g is new over W[G_E]. Apply the same relative-genericity
lemma to W[G_E] subset W[G_(R_g)] and the full terminal real. It gives

    S_g forces c_g=eta_(U_g)(tau_(x_g)(d))
          Cohen over W[G_E][d].                          (7)

These assertions concern all of S_g, not just a positive cone.

The semantic c_g agrees on a tail with a fixed nice presentation of c.
For each output prefix choose maximal B-antichains whose members have
finite witnesses: their terminal stems already spell an input visit
word sigma, their first conditions decide the necessary x-bits, and
they decide membership of sigma in the reader's corresponding output
open set. Such refinements are dense. Retain their maximality with the
selected-antichain lemma of the comparison criterion. Their labels
then give exactly (7) in the whole comparison forcing.

## 5. The enlarged quotient theorem

Let

    D=<T_E,c>_complete in B,

with c as in (5). Raw c need not have full support over T_E.

**Theorem 4.** Under (2), for every complete subalgebra F<=_c D,

    F forces B/G_F has precaliber omega_1.               (8)

In particular the conclusion holds over D itself.

We first construct complete homomorphisms from D into the comparisons.
Let L=RO(T_E*C) be the abstract iteration with one Cohen real w over
T_E. By (6), evaluation w=c gives a complete Boolean homomorphism

    theta:L -> B

whose range is D and whose restriction to T_E is the identity. Let k
be the complement of the join of its kernel. Then theta restricted
to L|k is an isomorphism onto D, and theta(k)=1.

By (7), evaluation w=c_g gives a complete homomorphism

    theta_g:L -> S_g,

whose restriction to T_E is the specified J_g. It remains to check
that this map kills the original kernel. This is a substantive support
check; genericity of c_g alone would not imply it.

Choose a countable dense Boolean subalgebra K of E. The algebra L is
ccc and completely generated by K, the coordinates of d, and the bits
of w. Every L-element therefore has a countable Boolean expression in
these generators. For T_E this was verified by dense-condition
decompositions in the preceding note; adjoining the countable Cohen
forcing adds the finite w-cylinders to those decompositions.

Choose such an expression for k. Its image under theta has value 1
in B. Retain all its subexpressions and designated countable joins in
the small-diagram comparison lemma, together with the already fixed
presentations of K, d, and c. Agreement on those generators and
induction through the expression give, on a sufficiently large tail,

    theta_g(k)=1.                                       (9)

Thus theta_g kills the kernel of theta and descends to a unital
complete homomorphism

    H_g:D -> S_g,  H_g restricted to T_E=J_g,
                   H_g(c-bit)=corresponding c_g-bit.     (10)

The map H_g can have its own kernel. We do not claim that it is an
embedding on all of D.

Now fix an arbitrary named omega_1-family in B/G_F below an F-condition.
Choose its old B-representatives and deciding F-conditions, and include
the F-projections of all finite meets in a Boolean diagram, exactly as
in the retained quotient-transfer calculation. For every selected
F-element use its countable Boolean expression in K, d, and c, and
retain all subexpressions and their joins. Include the support check
(9) as well.

There are at most omega_1 such data. For sufficiently large g, the
injective small-diagram map phi_g agrees with H_g on every selected
F-element. Strong caliber of S_g supplies one lower bound for an
uncountable subfamily of the images of the positive representatives.
Project this bound to the complete image H_g[F]. Restricting F to the
support of H_g on F makes that map injective, so the projection has a
positive inverse in F.

This inverse lies below the original deciding F-conditions and every
selected finite-meet projection on that uncountable family. It forces
the original family to have an uncountable centered subfamily. This
works below every starting F-condition and proves (8).

As before, strong caliber is used in S_g. The result for the original
quotient is precaliber, and includes families newly named over F.

## 6. Combining the previously separate endpoint classes

Suppose c_0 is any specified T_E-name which B forces Cohen over W[d],
and c is as in (5). Then c is Cohen over W[G_E][d], hence over
W[d,c_0]. The algebra

    F=<A,c_0,c>_complete

is a complete subalgebra of D. Theorem 4 proves its exact quotient has
precaliber omega_1. Its extension over A is a two-step countably dense
atomless extension, so it admits a full-support relative Cohen
generator over A. Normalizing that generator leaves the factor and
its quotient unchanged.

Thus a reader coded over a first-stage Cohen factor can be combined
with a fresh-branch reader whose parameters use the entire first
Hechler extension. Arbitrary complete subfactors of this combined
algebra are covered as well.

For a concrete source of the relative freshness hypothesis, take
x=j(a) for an old injective binary code j of the first dominating real.
It is new over every E with a countable dense subset. The preceding
note showed that the corresponding raw fresh factor is contained in
none of the algebras T_E. Theorem 4 now handles the enlarged algebra
generated by T_E and this reader together.

## 7. What the theorem does not yet settle

There is no proof that an arbitrary relative Cohen endpoint of B lies
in one of the algebras D(E,x,U) above. Nor is the Knaster property
established for all remaining endpoints or refuted by an actual
prepared two-Hechler counterexample.

The closed-test reflection in Section 2 is a first-stage statement.
An arbitrary condition of S_g can have a new terminal bound name from
the R_g-extension. That condition need not come from an original
B-condition, so the reflection argument cannot simply be applied to
closed tests on an arbitrary mixed reader. This remains the obstruction
to extending the method directly to the universal case.

The unrestricted endpoint coverage required by the all-Baire-property
construction is still missing. The full Shelah repair remains open.
