# The terminal hole reader is an actual Hechler factor

12 November 2026. This note gives an exact closed-set trapping test for the particular terminal reader used in `dominating_complement_reader_2026-11-12.md`. The proof uses full Universal Meager forcing in its actual predecessor model. It does not replace the terminal order by an unrelated dominating forcing.

Let N be the predecessor model. In full UM^N work on the cone whose compact side contains 0^omega. Write U for the generic compact nowhere-dense body and s_i=0^i1. For any compact nowhere-dense side S containing 0^omega define

    b_S(i) = min {k>=1 : some u in 2^k has [s_i u] disjoint from S}.

Define b_U by the same formula. Every value is a positive integer. Let D_+ be Hechler forcing for positive-integer-valued functions. Its conditions are pairs (v,f), with v a finite sequence of positive integers and f in (omega minus {0})^omega. Use the normalized Hechler order: f(i)=1 for i<|v|, and (v',f') extends (v,f) when v' extends v, v'(i)>=f(i) for |v|<=i<|v'|, and f'(i)>=f(i) for i>=|v'|. This is a partial order representing the usual separative Hechler forcing. Lower bounds at coordinates already fixed by the stem are discarded. It is not being identified with a dense subset of the raw presentation that compares lower functions at every coordinate. Its body is

    [v,f] = {a : a extends v and a(i)>=f(i) for every i>=|v|}.

Subtracting 1 from every coordinate identifies D_+ with ordinary Hechler forcing. The theorem below therefore concerns b_U itself without an implicit change of reader.

## A prepared presentation of UM

Call a triple (n,S,N_0) prepared if (n,S) is a UM condition with 0^omega in S, N_0<=n, and the following two assertions hold.

1. The frozen n-front decides b_U(i)=b_S(i) for each i<N_0.
2. Every binary string of length n extending 0^{N_0} belongs to the n-front of S.

For the first assertion, a missing s_i prefix already decides b_U(i)=1. Otherwise it is enough that a first missing relative node of length b_S(i) occurs by absolute level n. The values cannot decrease when the side is enlarged, and the frozen missing node prevents an increase.

Order prepared triples by UM strengthening together with N'_0>=N_0. The forgetting map gives a forcing-equivalent presentation of the stated UM cone. Here is the required density and lifting check.

Start from any (n,S), with 0^omega in S, and any prescribed lower bound L for the auxiliary integer. Choose N_0>=max(n,L). The whole cylinder [0^{N_0}] is allowed by the old n-front. Choose m>=N_0,n large enough to decide the first N_0 values of b_S from frozen missing nodes. For every length-m string extending 0^{N_0}, adjoin one eventually-zero point through that string. These finitely many new points lie in [0^{N_0}], which is disjoint from each [s_i] for i<N_0. They do not change those first values. Their union with S is compact nowhere dense and respects the old frozen front. Freezing at height m gives a prepared extension. Applying this construction below an arbitrary UM extension of an already prepared condition, with L at least its auxiliary integer, proves the lifting property of the forgetting map. If two prepared triples have compatible UM images, prepare a common UM extension with its auxiliary integer above both given auxiliary integers. This is a common prepared extension. Thus the forgetting map also reflects incompatibility and has dense image, which gives the asserted forcing equivalence.

Define

    pi(n,S,N_0) = (b_S restricted to N_0, f_q),

where f_q(i)=1 for i<N_0 and f_q(i)=b_S(i) for i>=N_0.

This is order preserving. Enlarging S can only increase b_S, and its old first N_0 values were frozen. Increasing N_0 therefore extends the old Hechler stem with values above the old lower bound.

## Exact lifting of every Hechler extension

Fix a prepared triple q=(n,S,N_0), and let (v,g)<=pi(q), where L=|v|>=N_0. We construct a prepared q'<=q with pi(q')<=(v,g).

For every i with N_0<=i<L, enlarge the side inside [s_i] so that its first hole has relative depth exactly v(i). This is possible because v(i)>=b_S(i). Choose a missing relative v(i)-node extending a missing b_S(i)-node. Keep that node missing, and put finitely many eventually-zero points through all relative nodes at depth v(i)-1. In the one parent of the reserved missing node, use its other child. The resulting side has all relative nodes below depth v(i) and still misses the reserved node. The same construction works when v(i)=1.

For every i>=L, perform this construction with the positive depth

    k_i = max(g(i), b_S(i)).

All added points lie in the disjoint cylinders [s_i] for i>=N_0. Together with their sole possible accumulation point 0^omega they form a compact set. Its intersection with any particular [s_i] is finite. Its union with S is nowhere dense: inside each [s_i] it is a finite enlargement of a nowhere-dense set, and arbitrarily small neighborhoods of 0^omega still contain one of these cylinders with a hole.

This enlargement respects the frozen n-front. For N_0<=i<n, the full n-front below 0^{N_0} implies b_S(i)>n-i-1. The reserved hole at depth k_i>=b_S(i) is consequently beyond the frozen front. For i>=n, the entire [s_i] is allowed by the old 0^n cylinder. There are no new points outside [0^{N_0}].

Call the enlarged side R. It has b_R restricted to L equal to v and b_R(i)>=g(i) at every index i>=L. These are exactly the inequalities required in the normalized Hechler order. No inequality between b_R and g below L is needed.

Finally prepare (n,R) at auxiliary integer L. This is permitted even when L<n, because the old frozen front is already full below 0^{N_0}, and L>=N_0 makes the required cylinder [0^L] allowed. Freeze high enough to decide its first L values, and fill the finite front below 0^L as in the preparation argument. This changes none of the first L coordinates and can only increase future values. The resulting q' is the required lift.

The image is dense in D_+. To see this, begin with side {0^omega} at height 0 and auxiliary integer 0. Its projection is the weakest positive-valued Hechler condition. The lifting argument applies to every D_+ condition below it. Thus pi is a projection onto D_+, and the UM generic reader b_U is exactly the associated Hechler generic real. The auxiliary integers are dense above every finite bound, so the projected stems exhaust b_U.

## The exact closed trapping test

Let A be a closed subset of (omega minus {0})^omega coded in N. For every prepared condition q,

    q forces b_U in A if and only if [pi(q)] is a subset of A.

The right side implies the left because q forces b_U in its projected body. The closed-code containment persists to further forcing: a failure is witnessed by a finite prefix meeting [pi(q)] and avoiding A.

Conversely, if a in [pi(q)] is outside A, choose a finite prefix w of a with [w] disjoint from A, length at least the projected stem. It gives a Hechler extension of pi(q). The lifting lemma yields q'<=q forcing b_U to extend w. Therefore q did not force b_U in A.

Consequently some terminal UM condition forces b_U in A if and only if A contains a Hechler body [v,f]. The forward direction first takes a prepared strengthening. The reverse direction uses density of the image and its lifting property.

This is stronger than the necessary domination test in the earlier note. For example,

    A_inc = {a : a(i+1)>a(i) for every i}

is closed and dominating. It contains no Hechler body, since above any finite stem one can choose a coordinate larger than its next coordinate while respecting both lower bounds. Thus the actual terminal reader b_U is forced outside A_inc. The example applies in every predecessor model and does not assume a special compact-side presentation or a bound on the terminal side.

## Application to the complement reader and its precise remaining gap

Take N'=W[P] and retain exactly the old homeomorphism h_t:omega^omega -> X_t from the earlier note, with the unchanged reader c=h_t(b_U). Since b_U is positive-valued, put D=(omega minus {0})^omega and A_F=D intersect h_t^{-1}(F). This is a closed subset of D coded in N'. The restriction h_t|D is a continuous embedding and need not be onto X_t. No reparameterization or new choice of the old endpoint is implicit here. Then

    some actual terminal UM condition forces c in F

is equivalent in N' to

    there are a finite v and a function f in N'
    such that h_t[[v,f]] is a subset of F.

Every terminal side is covered by this equivalence. There is no restriction to continuous compact-side readings, fixed sides, or a particular side added in advance. The equivalence identifies the property the actual reader needs, rather than replacing it by the existence of an arbitrary dominating branch.

In the full two-step forcing, failure of W-Cohen genericity for this reader is therefore equivalent to a P-condition forcing this Hechler-body inclusion for some W-coded closed nowhere-dense F. The function f may be a P-name; the code for F must already be in W. Membership in an arbitrary W-meager Borel set reduces to one of its countably many W-coded closed nowhere-dense pieces by strengthening and deciding the piece.

In particular it is enough for preservation that every inverse A_F contain no Hechler body, even if some such inverse is a dominating family. This strictly broadens the sufficient closed-inverse test proved in the earlier note. No proof that all of the inverse sets satisfy this test is claimed.

The side K_f from the adaptive-control obstruction already forces b_U above its associated lower function, and so realizes a Hechler body. Its image has a compact nowhere-dense closure coded in W[P]. The result here still requires a W-coded F containing such an image. No such F, no old endpoint counterexample, and no mixed non-Knaster quotient have been constructed in this note.


The coordinator independently reviewed and accepted the proof after checking the normalized tail order, monotone auxiliary integers, exact finite-bush realization, compatibility with the frozen front, equivalence of the prepared presentation, and the closed-set forcing test. The review does not assert a fixed W-coded trap or endpoint preservation for every h_t.


