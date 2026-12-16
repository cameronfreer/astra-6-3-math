# Dimension zero compact sets cannot capture a preterminal dominator

6 November 2026. Author derivation. The accompanying check is by the
same author, not an independent review or formal verification.

The compact capture question from the separated-prefix formulation
has a negative answer. Consequently the prefix-coded endpoint
candidate passes the parity test. It gives an actual mixed Cohen
reader for which the universal comparison-persistence criterion
fails. This does not decide the Knaster quotient of that reader.

## 1. Metric and statement

Give Baire space its usual complete ultrametric

    rho(x,y)=2^(-min{n:x(n)!=y(n)}) for x!=y.

A cylinder [v] has diameter 2^(-|v|). Throughout, compact sets and
analytic sets are given by codes, with their full interpretations
in outer models. Dimension means Hausdorff dimension for this metric.

**Theorem 1.** Let M subset N be transitive ZFC models in the usual
forcing setting. Let y in N intersect omega^omega dominate every
member of M intersect omega^omega. If d is ordinary full Hechler
generic over N, no compact set of Hausdorff dimension zero coded in
M[d] contains y.

No cardinal preparation is used in this theorem. In particular it
applies when y=eta is Hechler generic over M and d is full Hechler
over M[eta].

Ordinary Hechler conditions are (t,f), with t a finite sequence and
f in omega^omega. An extension lengthens t using values at least f
and increases f pointwise. Values of f below |t| impose no condition
on t. This convention makes every pair (t,f) a condition.

## 2. A measure lemma for increasing sections

**Lemma 2.** Suppose R is a closed subset of
omega^omega times omega^omega, upward closed in its second argument:

    R(x,f) and f<=h pointwise imply R(x,h).

If every section R_f={x:R(x,f)} has Hausdorff dimension zero, then
the analytic projection A={x:exists f R(x,f)} also has dimension zero.

Suppose otherwise. Choose s>0 smaller than dim_H(A). Then H^s(A) is
infinite. The compact-subset theorem for analytic metric spaces gives
a compact C subset A with 0<H^s(C)<infinity. Let

    mu(E)=H^s(E intersect C)/H^s(C)

on Borel sets, and use its completion. This is a probability measure
which vanishes on every set of Hausdorff dimension zero.

The universally measurable selection theorem supplies x |-> f_x on
C such that R(x,f_x). For each n choose h(n) so large that

    mu({x in C:f_x(n)>h(n)}) < 2^(-n-2).

The set E={x in C:for all n, f_x(n)<=h(n)} has measure at least 1/2.
Upward closure gives E subset R_h. This contradicts mu(R_h)=0.

The external inputs are the compact-subset theorem, in
[Howroyd, Corollary 11.5, printed page 70](https://discovery.ucl.ac.uk/id/eprint/10102121/1/out.pdf),
applied to the gauge r^s, and measurable selection, in
[Srivastava, Theorems 5.5.2 and 5.5.3, printed pages 198-199](https://eclass.uoa.gr/modules/document/file.php/MATH305/%CE%92%CE%BF%CE%B7%CE%B8%CE%B7%CF%84%CE%B9%CE%BA%CF%8C%20%CF%85%CE%BB%CE%B9%CE%BA%CF%8C/SynolaBorel.pdf).
The first theorem applies to analytic subsets of complete separable
metric spaces, including this Baire ultrametric. No Euclidean-space
assumption or doubling property of the ambient metric is needed.

## 3. An old dimension zero analytic set excludes dominators

**Lemma 3.** If an M-coded analytic set A has dimension zero in M,
there is h in M intersect omega^omega such that every member x of
its full interpretation satisfies x(n)<h(n) infinitely often.

Work first in M. For each j choose a countable cylinder cover V_j of
A with all lengths greater than j and

    sum_{v in V_j} 2^(-|v|) < 2^(-j).

Such covers follow from H^1(A)=0. In this ultrametric, every
non-singleton set of diameter 2^(-l) is contained in a cylinder of
length l. Singletons in a countable cover may be replaced by longer
cylinders with arbitrarily small total additional cost.

Put V=union_j V_j. For each length l there are only finitely many
members of V of that length. Indeed, only j<l contribute, and the
finite cost of each V_j permits only finitely many length-l strings.
Define

    h(n)=1+max({v(n):v in V and |v|=n+1} union {0}).

Every x in A extends members of V of arbitrarily large length, so
x(n)<h(n) for infinitely many n. This includes new members of the
analytic code. To see that point explicitly, the assertion

    A subset intersection_j union_{v in V_j} [v]

is an inclusion of an analytic code in a Borel code. Its failure is
nonemptiness of an M-coded analytic set. If that set is empty in M,
a well-founded-tree rank in M witnesses that it remains empty in
outer models. Thus the old covers cover the full interpretation.

## 4. Closed relations obtained from a terminal compact name

Let dot K be an H^M-name forced to be compact and of dimension zero,
and let dot T be a name for a tree representing it. Choose in M,
for each v in omega^<omega, a countable maximal antichain A_v deciding
v in dot T. Write A_v^- for its negative part.

These antichains remain maximal in H^N. For completeness, Hechler
compatibility is absolute and depends on the two stems and finitely
many values of the bounds. For any fixed old countable maximal
antichain, existence of a condition incompatible with every member
is an analytic assertion about its code. It is false in M, hence
false in N by well-founded-tree absoluteness. This also gives the
specified complete old/full embedding and the same terminal real d.

For a fixed finite stem t define, by an M-code,

    R_t(x,f) iff for every n and every q in A_(x|n)^-,
                         (t,f) is incompatible with q.       (1)

The relation R_t is closed. Each prohibited event consists of a
specified finite prefix x|n and compatibility with one old q.
For fixed stems, the latter depends on finitely many values of f,
so the event is clopen. The complement of (1) is a countable union
of these clopen events. Moreover R_t is upward closed in f because
increasing f strengthens the condition without changing t.

In either M or N, maximality of the old deciding antichains gives

    R_t(x,f) iff (t,f) forces x in [dot T],             (2)

where x is a ground-model parameter for the forcing in that model.
The right side in N uses full H^N. Thus (1) also handles new x and
new f in N; it is not confined to old conditions or old reals.

For old f put p=(t,f), and define the old tree

    U_p={v:p forces v in dot T}.

It is downward closed, and R_(t,f)=[U_p]. Also p forces the full
inclusion [U_p] subset dot K: every node of U_p is forced into dot T.

We now check in M that [U_p] is compact and of dimension zero. If
[U_p] were not compact, some coordinate projection would be
unbounded, since it is closed. An old sequence of its points
witnessing that unbounded projection would still be contained in
dot K below p, contradicting compactness of dot K. Hence [U_p] is
compact in M.

If its dimension were positive in M, choose a rational s>0 with
H^s([U_p])>0. This positivity cannot become H^s=0 in a forcing
extension. For a ground compact code, H^s=0 is equivalent to
arbitrarily cheap finite cylinder covers at arbitrarily small mesh.
All finite covers already belong to M, and whether a finite union
of cylinders covers a compact code is absolute. Thus p could not
force [U_p] into a dimension-zero compact set. This proves
dim_H([U_p])=0 in M.

Apply Lemma 2 inside M to R_t. Its analytic projection

    A_t={x:exists f R_t(x,f)}

has dimension zero there. Lemma 3 supplies an old h_t that excludes
every M-dominator from the full interpretation of A_t.

## 5. Proof of Theorem 1

Suppose a compact dimension-zero code K in M[d] contains y. Choose
an old H^M-name for K and an old condition in the induced generic
filter forcing the required properties. Replace the name by the
empty compact set off this condition. The resulting name dot K is
forced everywhere in H^M to be compact and of dimension zero, and
its actual interpretation is still K.

In N[d] the full interpretation contains y. The truth lemma for
H^N gives a condition (t,f) in the N-generic filter forcing this
membership. Equation (2) gives R_t(y,f), so y belongs to the full
interpretation of A_t. Lemma 3 then gives y(n)<h_t(n) infinitely
often, for an h_t in M. This contradicts domination of M by y.

This is the point where full forcing over N is used: truth supplies
an actual full Hechler condition with ground parameter y, and the
old antichain description recognizes that condition.

## 6. The separated-prefix compact question has a negative answer

Use the fixed old injective code

    code(v)=2^(j(v)+2), with j(v)>=|v| and j(v)>=max(v).

The class F_code consists of compact sets admitting, above every
length n, a finite cylinder cover whose prefix lengths are distinct
and whose successive starts occur after the preceding code endpoint.
This is the class in
[the separated-prefix formulation](separated_prefix_covers_for_the_parity_test.md),
SHA-256 `C4368633067B018BC36A17F17D9B43F2DF348071C257E6C48EE47C5AE9F60AFB`.

Every member of F_code has dimension zero. For s>0, a cover above n
contains at most one string of each length, so its s-cost is at most

    sum_{l>n} 2^(-s*l),

which tends to zero with n. Its mesh also tends to zero.

Let eta be Hechler over M and d full Hechler over M[eta]. Put

    a=floor(d/2), c=d mod 2, R=M[a],
    f_eta(k)=code(eta restricted to k+1).

The exact parity factorization makes a full Hechler over M[eta].
Theorem 1 therefore excludes any R-coded compact member of F_code
containing eta. By Theorem 2 of the separated-prefix formulation,

    q_(f_eta,c) is unbounded over M[d].                (3)

Here q_(f,c)(n) is the least f(k)+1 for k>=n such that c is zero on
[k,f(k)) and one at f(k). It is total by the Cohen genericity of c
over M[eta,a].

By
[the single-parity equivalence](single_parity_reference_for_endpoint_capture.md),
SHA-256 `D0C8A5344BC0A5CBD1E7927F083F26B53FD1B5BAD70584953DCD4A52E50809CD`,
the binary endpoint tree

    K_f={z:no k has z on [k,f(k))=0 and z(f(k))=1}

has no meager cover coded in M[d] when f=f_eta. Furthermore no
M[d]-coded closed nowhere-dense set contains a nonempty relatively
open part of K_f, by
[the endpoint capture dichotomy](endpoint_tree_capture_dichotomy.md),
SHA-256 `67C66A0904BA0886CD00361701C2E96A6A3AA753204728158433124A09C1562B`.

The two compact sets used here are different: the forbidden capture
set is a compact subset of Baire space containing eta; K_f is a
compact nowhere-dense subset of Cantor space. Their connection is
the retained exact equivalence, not an identification of their metrics.

## 7. Consequence for an actual mixed Cohen factor

Use the independent-input construction in Section 7 of
[the finite-modification note](finite_modification_kernel_for_preterminal_tests.md),
SHA-256 `C9C927C595A3FBDF6384091EEBAAC3D51D16C192143203D7F0ACAFD26B24F174`,
with the endpoint function now chosen to be f_eta above.

Explicitly, split the original first Hechler real b into its even
and odd coordinate sequences eta,kappa. They form an H^M times H^M
generic pair. Let d be full Hechler over M[eta,kappa], and write

    B=RO(H_b^M*H_d^full),
    B_0=RO(H_eta^M*H_d^full) <=_c B,
    A=RO(H_d^M) <=_c B_0.

Since kappa is new over M[eta], the fresh-branch construction gives
a Cohen real over M[eta,d] inside B. Normalize its relative Cohen
algebra as in the cited construction, obtaining a generator e and
a complete subalgebra D=<B_0,e> isomorphic over B_0 to B_0*Cohen.
The fresh-branch input is Lemma 3 of
[the first-stage factor note](quotients_over_countably_dense_preterminal_factors.md),
SHA-256 `7B6876B523F0F586480DF9AB393F66D3BD53ECFB672A745B0746EAB4E5642D08`.

Let Psi_f be the canonical M[eta]-homeomorphism of Cantor space
onto K_f, which consumes one input bit at every legal splitting
position and inserts zero where one is forbidden. All endpoints
f(k) are even, so every odd position splits. Define

    z=Psi_(f_eta)(e).

This is K_(f_eta)-Cohen over M[eta,d]. By Section 6 every closed
nowhere-dense test coded in M[d] has a relatively nowhere-dense
intersection with K_(f_eta). Thus z is Cohen over M[d]. It is not
Cohen over M[b], since it lies in the M[eta]-coded nowhere-dense
set K_(f_eta).

The reader has full finite support over A. Given any old terminal
condition q and a binary word v of length m, choose eta(0) so large
that f_eta(k)>m for k<m. The lower bound on j guarantees this
simultaneously for all such k. The word v is then admissible for
K_(f_eta). The first eta-condition together with q is positive in
B_0, and full support of e gives a positive D-extension forcing
v to be a prefix of z. Consequently

    pi_A(||v is a prefix of z||)=1 for every finite v.

Hence F=<A,z> is an actual full-support mixed Cohen factor in the
original two-Hechler algebra, not merely a candidate reader.

## 8. What this changes in the repair

The constructed z fails the preterminal condition PT. Theorem 1 of
[the preterminal comparison test](preterminal_cohen_test_for_comparison_persistence.md),
SHA-256 `D36CE1ED729BF7F314BF5537A970226850D94AEAB5DF03CCB0FDB4393F2C1232`,
therefore makes comparison persistence fail on a whole eventual
tail: for every sufficiently large old bound g, the comparison S_g
does not force the retained z_g to be Cohen over M[d]. The generic
bound version also has no positive initial cone guaranteeing that
persistence, by the same retained note.

Universal comparison persistence cannot prove the arbitrary mixed
quotient theorem, because it is false for this reader. It was a
sufficient condition for the Knaster conclusion, not a necessary
one. No uncountable family witnessing a non-Knaster quotient has
been constructed here, and no Knaster proof for B/G_F follows from
the escape theorem. That actual quotient is the next concrete test.

The full consistency repair remains unresolved.
