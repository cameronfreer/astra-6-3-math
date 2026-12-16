# Testing a dominating real read through the head-cover complement

Let t be the original full UM head tree and let W(t) be its finite-modification meager cover. In the original head model N=M[t], choose coded mutually inverse continuous maps giving a homeomorphism

    h_t : omega^omega -> X_t = 2^omega minus W(t).

Use these same codes in the bounded-head comparison N'=W[P]. The identities and domain assertions for the two continuous codes persist to this extension. Fix a terminal UM-name d_U which dominates every function of its predecessor model on the nonzero cone under consideration, and put c=h_t(d_U).

The homeomorphism exists in the original head model. The complement X_t is a nonempty dense G_delta in Cantor space, hence Polish and zero-dimensional. Its complement W(t) is also dense, since it contains every original real. A compact subset of X_t cannot contain a nonempty relatively open subset: its ambient closure would then contain an ambient cylinder, including points of W(t). Thus compact subsets of X_t have empty interior. The Alexandrov-Urysohn characterization gives the required homeomorphism; see [Tserunyan, Theorem 5.4](https://www.math.mcgill.ca/atserunyan/Teaching_notes/dst_lectures.pdf). Its coded inverse and range identities persist by the usual absoluteness of emptiness for the Borel failure relations.

Every value of h_t is Cohen over M because X_t avoids all the original meager codes. Thus c is an original Cohen endpoint, after normalizing its nonzero ground support if necessary. On the stated cone the head together with c recovers d_U. The conditional factor there therefore cannot have countable density, since countably dense forcing cannot add a dominator over its ground.

This note gives an exact closed-set test and an explicit terminal dominating real compatible with the adaptive-control obstruction. It does not decide preservation for every h_t and does not claim that c avoids every head-coded compact set of M-Cohen reals.

## The closed inverse test

For a W-coded closed nowhere-dense F, form in N'

    A_F = h_t^{-1}(F).

This is a closed subset of Baire space. In the actual terminal extension,

    c belongs to F if and only if d_U belongs to A_F.

Thus actual loss of W-Cohen genericity for this reader requires an actual terminal condition forcing its specified d_U into such a closed inverse set.

If A_F is nondominating in N', the reader avoids F. Here nondominating means that there is g in N' for which no a in A_F eventually dominates g. This property persists to further forcing for this closed code and this g. A witness a in A_F with g eventually below a would be an analytic witness, so forcing cannot first add one. Since d_U eventually dominates g, it cannot belong to A_F.

Conversely, if a terminal condition forces d_U in A_F while d_U dominates every N'-function, then A_F is a dominating family already in N'. For each g in N', the terminal extension has an a in A_F eventually above g. Analytic nonemptiness reflects this witness to N'. The argument is applied separately to each g.

These implications have different strengths. Nondomination is sufficient for avoidance. Domination of A_F is necessary for a trap and has not been shown sufficient for the specified terminal UM-name d_U.

In particular, a sigma-compact A_F is safe. Each compact subset of Baire space is pointwise bounded, and a countable union of such sets is eventually bounded by one N'-function. This covers the case where F intersect X_t is sigma-compact in N', including the case F is entirely contained in X_t. The difficult inverse sets can be closed and non-sigma-compact even though F is compact in Cantor space.

## Avoidance of all original-head compact interpretations

Let L be any compact subset of Baire space coded in N. Its image h_t[L] is an original head-coded compact set of M-Cohen reals. The theorem `head_compact_supply_2026-11-12.md` says that this image consists of W-Cohen reals in the bounded comparison, including all future points through its compact code. Therefore

    A_F intersect L is empty

for the full interpretation of every such old L in N'. This also persists to the terminal extension.

Consequently every branch of A_F is unbounded over N. If a branch were eventually below some g in N, its finitely many initial values and g would place it in a compact set coded in N. Finite sequences of integers are already in N, so that compact set is among those just excluded.

This restriction does not rule out a dominating closed family in N'. It also does not show that c is outside every old head compact of M-Cohen reals. Such a compact may meet the boundary W(t), and its inverse under h_t can be closed noncompact.

## A closed dominating obstruction already available

Use the fixed g in W from `adaptive_terminal_control_obstruction_2026-11-12.md`, with P forcing infinitely many d_t(n)<g(n), while full H_W forces eventual domination of g. Let

    f(i) = min {n>=i : d_t(n)<g(n)}.

The closed set

    A_f = {a in omega^omega : for all i, a(i)>f(i)}

is a pointwise dominating family in N'. It contains no function eventually bounded by an original-head function. To see the latter, suppose some P-condition forced f eventually below an old head-name b. A full-head strengthening forces d_t(n)>=g(n) above some N. Choose an index i past both eventual cutoffs, decide b(i), and transfer the finitely many old d_t-inequalities on [i,b(i)] to a bounded common extension. That contradicts the defining witness f(i)<=b(i). Thus no old head function eventually bounds f, and no branch of A_f is eventually old-head-bounded.

The terminal UM can force an actual specified dominating real into A_f. Work on the terminal cone whose side contains 0^omega. Let s_i=0^i1 and define b_U(i) to be the least positive k for which some relative length-k extension of s_i has a cylinder disjoint from the terminal body U.

On this cone b_U dominates every predecessor function. Below a condition freezing height n, all s_i with i sufficiently large lie inside the allowed cylinder of 0^omega. Given any predecessor function a, adjoin in each such s_i finitely many branches filling all relative nodes through length a(i). The union of these finite pieces and their limit 0^omega is compact nowhere dense, and it preserves the frozen front. The extension forces b_U(i)>a(i) for every sufficiently large i.

The compact side K_f from the adaptive obstruction fills every relative node of s_i through length f(i). Hence the actual terminal condition with side K_f forces b_U(i)>f(i) for every i. This realizes A_f with an actual UM dominating name on the specified cone. It is still not an endpoint counterexample: no W-closed nowhere-dense F has been produced with h_t^{-1}(F) containing this A_f on a bounded-head cone.

For a fixed t, the closure in Cantor space of h_t[A_f] is compact nowhere dense. The set A_f is closed nowhere dense in Baire space, and its image is closed nowhere dense relative to the dense subspace X_t. Its ambient closure therefore has no interior. This yields an N'-compact side, whose code can depend on the bounded head. A W-coded compact nowhere-dense superset of this image on some P-cone would suffice to trap h_t(b_U) using K_f. Such a local W-bound has not been proved to exist.

The remaining concrete question is whether an old choice of h_t permits that W-bound, or whether all the inverse sets A_F relevant to its terminal reader are nondominating. The inverse-set criterion identifies the distinction without replacing the specified head, terminal name, or Cohen endpoint.

The coordinator reviewed this note. The review checked the analytic nondomination argument, the necessary-only direction for domination, exclusion of all old-head compact interpretations, the finite-transfer proof that f has no old-head eventual bound, and the grafting proof for the actual terminal name b_U. The compact closure of h_t[A_f] is nowhere dense because X_t is dense and its relative closed set h_t[A_f] has empty relative interior. Its code is in W[P], and no W-coded bound or endpoint counterexample has been established.
