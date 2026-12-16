# Initial-Cohen-coded Borel readers preserve Knaster quotients

18 October 2026. Author-complete; submitted for independent review.

Let an initial Cohen real a code an arbitrary total Borel reader h_a
of the actual terminal Hechler real b. Suppose the initial remainder
over a is Knaster. If the output h_a(b) is full-support Cohen over the
ground model, its whole quotient is Knaster. No compact continuity
assumption on the reader is needed.

The new step uses nondecreasing Hechler forcing. Closed covers of the
robust supports through each finite depth give a stem-length bound on
how early an output avoidance function can be forced arbitrarily high.
A finite closure argument shows that this function must dominate the
preterminal model. A Cohen extension cannot contain such a function.

The theorem concerns readers whose codes belong to the extension by
one specified initial Cohen factor. It does not show that every mixed
reader in a countable full-Hechler initial extension has such a code.

## Theorem

Work in a ground model M of ZFC. Let C_a be a specified complete Cohen
subalgebra of a complete Boolean algebra I, and assume

    C_a forces R=I/C_a is Knaster.

Let h_a be a C_a-name for a total Borel map omega^omega -> 2^omega.
Append full ordinary Hechler forcing over the entire I-extension and
put

    B=RO(I*H_full),
    c=h_a(b).

Assume B forces that c is Cohen over M, with positive Boolean value
for every Cohen cylinder. Then its specified complete Cohen factor
C_c satisfies

    C_c forces B/C_c is Knaster.                          (T)

The initial and terminal forcings are ccc under these hypotheses.
The remainder and all terminal bound names are arbitrary apart from
the displayed Knaster assumption.

We first prove the theorem with full nondecreasing Hechler forcing
D_nd in place of ordinary Hechler forcing. Conditions of D_nd are
(s,F), where s is a finite nondecreasing integer sequence and F is a
function omega -> omega. Strengthening increases F pointwise and
extends s by entries above the old bound. Bounds themselves need not
be nondecreasing. A stem t is legal below (s,F) if it extends s,
is nondecreasing, and obeys those finitely many bound requirements.

## A stem-length lemma for nondecreasing Hechler forcing

Work temporarily in any model N of ZFC. Let q=(u,f) be a D_nd
condition, L=|u|, and let y be a name for a total function omega ->
omega on this cone. Suppose a strictly increasing function psi in N
has the following property:

    for every legal stem t below q, every n>=psi(|t|),
    and every integer j, there is a bound F>=f such that
    (t,F) forces y(n)>=j.                                 (1)

Then q forces y to dominate every function of N.

Here and below a bound witnessing (1) may always be increased by f;
the legality of t ensures the resulting condition is below q.

Fix a target g in N. For n>=psi(L) let

    l(n)=max{l:psi(l)<=n}.

Construct a finite collection S_n of legal stems of length at most
l(n). Start with u. Whenever t is placed in S_n, choose by (1) a
bound F_(t,n)>=f such that

    (t,F_(t,n)) forces y(n)>=g(n),

and place in S_n every proper legal extension v of t of length at
most l(n) such that

    v(|v|-1)<F_(t,n)(|v|-1).                              (2)

Do this in increasing order of stem length. The construction is
finite. For each possible final coordinate k<l(n), condition (2)
bounds v(k); nondecreasingness then bounds every earlier entry of v.
There are only finitely many such extensions, and only finitely many
levels. Also every t used satisfies psi(|t|)<=n, as required by (1).

Put G_n=max{F_(t,n):t in S_n}. Define h in N by

    h(k)=max({G_n(k):psi(L)<=n<psi(k+1)} union {0}).        (3)

The maximum is finite. Consider a generic d through
(u,max(f,h)), and fix n>=psi(L). Choose a longest prefix t of d
belonging to S_n; at least u belongs to S_n. For k>=l(n),
n<psi(k+1), so d(k)>=h(k)>=F_(t,n)(k). If some k with
|t|<=k<l(n) violated that last inequality, the longer prefix
d|(k+1) would have entered S_n by (2), a contradiction.

Thus d extends t and obeys F_(t,n) at every coordinate after t.
The condition (t,F_(t,n)) belongs to its generic filter. Indeed the
filter of a Hechler generic real consists of the conditions whose
stems and bounds that real obeys: a condition outside the filter has
an incompatible condition in the filter, and two obeyed conditions
are compatible. Consequently y(n)>=g(n).

This proves that (u,max(f,h)) forces y>=*g. Repeat the argument below
every p<=q. Property (1) is inherited below p by increasing each
witness bound by p's bound. Such strengthenings are therefore dense
below q, so q itself forces y>=*g. Since g was arbitrary, the lemma
follows. One strengthening of q for each g, without this density
argument, would not suffice.

## Robust finite outputs, including new full bounds

Work in a model W. Fix a total W-coded Borel reader h for a full
D_nd generic. For a finite nondecreasing stem s and k<omega let
S(s,k) be the set of epsilon in 2^k such that

    below every (s,F) there is an extension forcing
    h(d)|k=epsilon.                                      (4)

This finite set is nonempty. Otherwise finitely many excluding
bounds, combined by a maximum, would exclude every possible output.
There is one W-bound G(s,k) excluding every pattern not in S(s,k).
Restriction from S(s,k+1) onto S(s,k) is surjective: if one
unavoidable pattern had no unavoidable extension, the two excluding
bounds for its extensions would exclude it as well. Hence

    K_s={x in 2^omega: x|k in S(s,k) for every k}          (5)

is a nonempty compact set, with length-k patterns exactly S(s,k).

These finite output facts persist when W is extended and full D_nd
is recomputed there. Here are the details needed for arbitrary new
bounds. Choose a countable W-maximal antichain of D_nd deciding the
finite output. Its conditions and labels have a real code. Existence
of a condition incompatible with all its members is analytic in that
code: compatibility is determined by finite stem comparisons and
bound values. Analytic absoluteness rules out a new such witness.
Thus old D_nd completely embeds in the recomputed full forcing.

Likewise, for a fixed s and label epsilon, existence of a bound F
making (s,F) incompatible with every antichain member carrying that
label is analytic in the same old code. If no old F excludes an
unavoidable label, no new F does so. Old excluding bounds retain
their force. The old/full inclusion preserves the canonical generic
real, and the same Borel code has the same evaluation. Therefore
S(s,k), the compact code K_s, and its interpretation by all new
full bounds are unchanged. This argument uses no countable cover
for the additional forcing.

Two consequences will be used. If a full condition (s,F) forces
h(d) into a closed coded set Z, then K_s is a subset of Z: a
robust finite pattern disjoint from Z would remain possible below
that exact F. Conversely, if K_s is a subset of a closed set Z,
then for every integer j some bound with stem s forces the output
prefix of length j to be the prefix of a point of Z. The bound
G(s,j) above suffices, and it may be increased arbitrarily.

## Finite-depth compact envelopes

For a finite nondecreasing stem u of length L, a finite depth r,
and a finite threshold tuple f(L),...,f(L+r-1), define

    V_theta={v: v is nondecreasing, u is a prefix of v,
                 L<=|v|<=L+r,
                 v(i)>=f(i) for L<=i<|v|},
    K_theta=closure(union{K_v:v in V_theta}).             (6)

The symbol theta records only the indicated finite integer data.
There are countably many such theta. Each K_theta is a nonempty
compact set with a code in W. If the infinite function f is chosen
later, its finite tuples still belong to W, so (6) is still one of
this same countable family of coded envelopes.

The compact envelope in (6) is not asserted to be a countable set.
Its code is used with its full interpretation in later extensions.
Containment in any fixed closed coded set is absolute: it is
equivalent to the containment of every K_v in that set, and compact
containment for the old codes is absolute.

## A countable ground catalog of closed covers

Return to M and the initial Cohen factor. Evaluate the Borel reader
in M[a], and form its robust compact codes K_v(a) and K_theta(a).
Suppose an M-old closed edge matrix (F_(alpha,beta):alpha<beta<omega_1)
has no uncountable clique at a Cohen real over M.

In M[a] let Gamma_theta have an edge between alpha and beta exactly
when

    K_theta(a) is a subset of F_(alpha,beta).             (7)

There is a single M-old countable catalog (E_i:i<omega) of closed
nowhere-dense sets such that, whenever Gamma_theta has an
uncountable clique in M[a], K_theta(a) is contained in one E_i.

To see this, take any finite Cohen condition p forcing such a
clique. Countability of Cohen forcing gives q<=p and an M-old
uncountable set J whose every member q forces into that clique.
Then q forces

    K_theta(a) subset F_J,
    F_J=intersection{F_(alpha,beta):alpha<beta in J}.      (8)

The intersection has an M-old closed code, by a countable
subintersection. It is nowhere dense, since a cylinder in its
interior would force the old uncountable J to be a clique at a
Cohen real. The conditions q forcing containment in some old
closed nowhere-dense set are dense below the clique assertion.
Thus the actual a-generic meets one whenever that assertion holds.

For every qualifying pair (theta,q), choose one such old closed
cover in M. These are countably many choices and give (E_i); append
empty sets if necessary. The catalog is fixed in M. In further
extensions, least indices witnessing containment form internal
sequences. This uses density below the assertion, not one
arbitrarily extracted q.

A Knaster forcing cannot add an uncountable clique to a fixed
graph that previously had none: choose conditions putting
uncountably many distinct vertices into the proposed clique and
thin to pairwise compatible witnesses. Their vertices already
form an uncountable clique. Repeated conditions are harmless.
Therefore if N=M[a][G_R] has a common uncountable clique on every
point of K_theta(a), Gamma_theta already has an uncountable clique
in M[a], and the same old catalog supplies a cover in N.

## Closed envelopes prevent Cohen output

Work in N=M[a][G_R] on a D_nd cone q=(u,f). Suppose c=h_a(d) is
forced to avoid every member of one M-old sequence (E_i) of closed
nowhere-dense sets. Define the total name

    t_c(n)=least j such that [c|j] misses E_0 union ... union E_n.
                                                            (9)

Suppose in N there are indices k_r such that, for every r,

    K_theta(a) subset E_(k_r),                            (10)

where theta is the depth-r envelope above u with thresholds from f.
Then q forces t_c to dominate N.

For any legal stem v of length L+r, (10) gives K_v subset E_(k_r).
For every j and n>=k_r, the robust finite-output argument supplies
a same-stem bound, increased by f, forcing [c|j] to meet E_(k_r).
Thus it forces t_c(n)>j. Choose a strictly increasing psi with
psi(L+r)>=k_r for all r. The stem-length lemma applies to t_c
and proves the claim.

If c were Cohen over M, t_c would belong to M[c]. Cohen forcing
adds no function dominating all M-functions. For completeness,
given a Cohen name t for a total function, enumerate all finite
Cohen conditions as (s_n), repeating each infinitely often.
Strengthen s_n to decide t(n)=j_n, and put g(n)=j_n+1 in M.
Below every condition there are densely arbitrarily late
violations t(n)<g(n). Hence t does not dominate g. Apply this to
(9), which is defined from c and one old catalog. The claimed
domination is impossible. Consequently (10) on a cone is
incompatible with a Cohen output over M.

This argument uses no continuity of h_a. Its replacement for
continuity is the stem-length lemma and the exact finite robust
output information, including persistence under full new bounds.

## The bad quotient gives all the closed envelopes

Suppose (T) fails in the D_nd presentation. The retained pair-matrix
lemma gives an M-old regular-open edge matrix, a Cohen cylinder
[tau], and a positive condition forcing that its graph at c has
an uncountable clique, while Cohen forcing has no uncountable
clique on that domain. Replace every edge by its closure intersected
with [tau]. Each old regular-open boundary is nowhere dense, so
the old Cohen no-clique assertion is preserved. The actual positive
clique is preserved as well. Write F_(alpha,beta) for these closed
edges.

Factor through the initial algebra and work below the corresponding
preterminal projection in N=M[a][G_R]. There is a positive full
D_nd condition q_0 forcing an uncountable clique at c. Choose
uncountably many membership witnesses and thin to one stem:

    q_alpha=(u,F_alpha), alpha in J, L=|u|.

Recursively choose f in N, above q_0's bound and large enough that
(u,f)<=q_0, such that

    J_r={alpha in J: F_alpha(L+i)<=f(L+i) for all i<r}

is uncountable for every r. Each step uses one countable union of
bounded-value classes. No uncountable intersection of all J_r and
no common eventual bound on the F_alpha is required.

For any v in the depth-r legal stem set V_theta and alpha,beta
in J_r, the condition

    (v,max(f,F_alpha,F_beta))

is a legal common extension of their membership witnesses and
forces c in F_(alpha,beta). Robust persistence gives
K_v(a) subset F_(alpha,beta). Closedness therefore gives

    K_theta(a) subset F_(alpha,beta)
    for every distinct alpha,beta in J_r.                (11)

The same uncountable J_r works for the entire envelope. The finite
parameter theta is old even though f may be new. Reflect the clique
through R using Gamma_theta and obtain from the uniform old catalog
an index k_r with K_theta(a) subset E_(k_r). Least-index choices are
internal to N. This is (10) on (u,f), contradicting the Cohen-output
hypothesis by the preceding section. The D_nd theorem follows.

## Passing back to ordinary full Hechler forcing

The needed external input is the uniform generic-real equivalence
between ordinary and nondecreasing Hechler forcing: Palumbo,
*Unbounded and dominating reals in Hechler extensions*, Theorem 4
and its proof, [arXiv:1201.2932](https://arxiv.org/pdf/1201.2932).
That proof composes D_nd equivalent to D_nd*C with D_nd*C equivalent
to D, using Borel operations on generic reals. For plateau coding an
unambiguous inverse convention is

    length=2m-1+e, m=ceil(length/2), e=(length+1) mod 2.

Convert the binary Cohen coordinate to Baire Cohen by zero-separated
runs; enumerate the plateau positions of the reduced nondecreasing
real and add that Baire Cohen coordinate there. The reverse maps use
tail minima and plateau lengths. Totalize the maps on nongeneric
inputs. All codes are parameter-free and the same proof applies in
every preterminal model. Only this uniform Borel equivalence, not a
general preservation claim, is used here.

In particular there is one old Borel generic-real map T from the
D_nd presentation to the ordinary Hechler presentation, inducing
their complete Boolean isomorphism in each such model. Transport
the reader to

    h'_a(d)=h_a(T(d)).

Its code still belongs to M[a]. The output and its specified Cohen
factor are carried to the original c and C_c by that isomorphism.
The D_nd theorem therefore proves (T) for the actual ordinary full
Hechler algebra, including all new bounds in the I-extension.

## Actual application and remaining boundary

For I=RO(P_omega1), every specified complete initial single-Cohen
factor C_a has a sigma-linked, hence Knaster, remainder by the
retained countable-capture and local-sweetness argument. Thus every
full-support Cohen output h_a(b) with its Borel code in M[a] has
a Knaster whole quotient in RO(P_omega1*H_full).

This includes arbitrary Borel readers over that factor, not just
continuous maps extending across unary boundary points, terminal
finite-block permutations, or selected generic homeomorphisms.
The Cohen-output hypothesis is retained: a Borel reader can fail
to produce a Cohen real in the actual full iteration.

The unrestricted mixed problem still permits a reader code in a
countable full-Hechler initial extension which is not known to lie
in any single-Cohen intermediate extension. No reduction of those
codes to the present class is asserted. The theorem does not by
itself complete Shelah's repair.

## Retained inputs

* `coded_pair_graph_bp_obstruction.md`:
  `59EC7CE0D5166E1905F65C76BBA1C8DEFA72701E771B83CB46ED72A8F54B1692`.
  Used only for bad-quotient matrix extraction and the positive
  actual source clique, not for any replication conclusion.
* `all_borel_terminal_mask_quotient.md`:
  `94484BBFF51DAD1F04A51B82E8D8BDBEF1530F4112C610939241CB98859D5483`.
  The finite-output persistence method is repeated explicitly for
  D_nd above, with the same analytic compatibility argument.
* `initial_cohen_terminal_borel_permutation_quotient.md`:
  `2DC97D432C717C3B503C1A5799A1BFB302A723ED4F07AA456D08A8DE7314AE9C`.
  Supplies the optional P_omega1 initial-Cohen remainder assertion.
* Palumbo, Theorem 4, linked above, supplies the uniform Borel
  ordinary/nondecreasing generic-real equivalence. The stem-length
  lemma here is proved directly; its relation to the length-bound
  characterization in that paper does not add another dependency.

The robust-envelope domination argument and its combination with
the initial Cohen catalog are proved above. This is a source-level
proof relative to the stated inputs, not a formal-verification claim.
