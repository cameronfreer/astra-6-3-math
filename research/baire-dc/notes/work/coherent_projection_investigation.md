# Old bounds, exact projections, and a cross-stage sigma-linked criterion

17 October 2026. Research investigation.

Fix I = RO(P_(omega_1)), B = RO(I * H_full), and a complete Cohen algebra C contained in the canonical terminal envelope T_delta. Let A_eta = RO(P_eta), for delta <= eta < omega_1. The earlier bounded-terminal theorem gives a sigma-linked surviving suborder U_eta[G_C], where U_eta consists of normalized triples (p,s,f) with arbitrary p in I and an A_eta-name f for the terminal bound.

This note proves three further facts. First, eventual domination by an old bound, rather than membership of the bound name in the old model, suffices for the same sigma-linked reduction. There is an exact Boolean formula for the part of a condition accessible through U_eta. Second, a class with cofinally many canonical terminal bounds is sigma-linked when the lower bounds at their marked coordinates all belong to one fixed earlier model. Third, countability of C alone cannot make the approximation ranks bounded: the ranks are unbounded even on an explicit centered family.

The full arbitrary mixed Cohen quotient remains unresolved.

## 1. The part accessible through old terminal bounds

For a total I-name f for a function, define

    e_eta(f) = || there is g in (omega^omega)^(V[G_(A_eta)]) with f <=* g ||_I.

The old-model quantifier has its usual forcing interpretation. Equivalently, e_eta(f) is the join of ||f <=* g||_I over all total A_eta-names g for functions. Nice names give a ground set over which this join is taken.

For a normalized terminal condition q = (p,s,f), define

    L_eta(q) = join { r : r belongs to U_eta and r <= q }.

All joins here are computed in the fixed complete algebra B.

**Exact formula.**

    L_eta(q) = q meet e_eta(f).

### Necessity

Suppose a normalized r = (p',t,g) in U_eta satisfies r <= q in Boolean order. Projection to I gives p' <= p. Also t extends s. Incomparable stems give incompatible conditions. If t were a proper initial segment of s, an extension of r could choose the next terminal value differently from the required value in s, so r could not lie below q.

Moreover, p' forces f(n) <= g(n) for every n >= length(t). Otherwise strengthen p' to decide a violating n and the relevant values. Extend the terminal stem of r to coordinate n, choosing the value g(n) there and respecting g at the other new positions. This is a legal extension of r that violates q's bound at n, a contradiction. Thus p' forces f <=* g, so p' <= e_eta(f). Every such r lies below q meet e_eta(f), which proves the forward inequality.

This argument uses separative Boolean order and does not assume that a chosen pair of representatives is already related by the literal global-bound order.

### Sufficiency

First suppose p forces f <=* g for one total A_eta-name g. The U_eta conditions below q are predense below q. To verify this, take any normalized v <= q, with its iteration representative strengthened so that it literally extends q. Strengthen its earlier component p_0 to p_1 deciding an integer N beyond which f <= g, and deciding f restricted to N as a finite sequence z. Put

    h(n) = max(g(n),z(n)) for n < N,
    h(n) = g(n) for n >= N.

This is a total A_eta-name, and p_1 forces h >= f pointwise. If t is the terminal stem of v, then r = (p_1,t,h) belongs to U_eta and lies below q. It is compatible with v: use their common earlier component, the same terminal stem t, and the maximum of h and v's terminal bound. Therefore every positive condition below q meets a U_eta condition below q, establishing L_eta(q) = q.

For general e_eta(f), distribute q over its defining join. Each piece q meet ||f <=* g|| has the preceding form. Applying the established equality on each piece proves q meet e_eta(f) <= L_eta(q). This completes the exact formula.

The assertion is predensity of U_eta refinements below the relevant Boolean value, not density below every stronger condition in B. A stronger condition can have a new terminal bound that has no old bound, even when the original q has one.

### One old witness on the entire bounded piece

There is a single total A_eta-name h such that

    e_eta(f) = ||f <=* h||_I.

Indeed, ccc reduces the defining join to a countable subjoin using names g_i. The A_eta-name h(n) = max {g_i(n): i <= n} eventually dominates each g_i. Each Boolean value in that subjoin is therefore below ||f <=* h||. The reverse inequality follows from the definition of e_eta(f).

Thus e_eta(f) is the exact Boolean region on which f has an old eventual bound. On its complement, f is forced unbounded over the entire A_eta-extension.

## 2. Consequences after quotienting by C

Since upper projections to complete subalgebras preserve joins, the exact formula gives

    pi_C(q meet e_eta(f))
      = join { pi_C(r) : r in U_eta, r <= q }.

In a C-generic extension, a surviving q has a surviving U_eta refinement if and only if pi_C(q meet e_eta(f)) belongs to G_C. The reverse direction uses a ground maximal antichain refining the displayed family of projections. It does not use arbitrary completeness of the generic ultrafilter.

In particular, let W_eta consist of normalized q = (p,s,f) for which p forces f <=* g for some total A_eta-name g. Every surviving W_eta condition has a surviving U_eta refinement. Pulling the countable linked cover of U_eta[G_C] upward along a choice of these refinements makes W_eta[G_C] sigma-linked. Its common extensions can be chosen in U_eta[G_C].

This is a semantic enlargement. For example, a terminal bound taking values only in {0,1} may depend on arbitrarily late initial coordinates, but it is bounded by the constant old function 1. Such bounds are covered by W_delta regardless of their name supports.

More generally, define V_eta in the quotient to be all surviving normalized q with pi_C(q meet e_eta(f)) in G_C. The definition is independent of the normalized representation because q meet e_eta(f) equals the representation-free join L_eta(q). This V_eta is precisely the upward closure, among normalized quotient conditions, of U_eta[G_C]. Hence it is sigma-linked as well.

A non-Knaster family of distinct normalized conditions has only countably many members in every V_eta. For each fixed eta, all remaining members can be strengthened by intersecting their earlier components with the complement of e_eta(f); these strengthened conditions still survive the quotient and force their terminal bounds unbounded over V[G_(A_eta)]. This follows because the old-bounded piece has Cohen projection outside the generic filter, while the original condition survives.

The least eta for which q belongs to V_eta is an intrinsic quotient approximation rank. It is no larger than the earlier minimum name-support rank. In any non-Knaster family it is unbounded, and each bounded rank segment contains only countably many family members. The rank depends on the specified filtration and the Cohen generic filter, rather than on an arbitrary displayed bound name.

## 3. A sigma-linked class with cofinally many canonical bounds

The following criterion proves actual compatibility across unboundedly many terminal-name stages. It requires a fixed earlier model for the lower bounds at the marked coordinates, not for the terminal bounds themselves.

Let K_delta consist of conditions

    q = (p,s,d_eta),   eta >= delta,

where p is a finite-support preterminal iteration condition whose coordinate stems have all been decided, and its eta-coordinate is exactly

    p(eta) = (empty stem,f)

for a total A_delta-name f. The marked coordinate eta may be explicitly retained when this condition is the weakest Hechler condition. Other coordinates of p are arbitrary. In particular, p can have coordinates above eta and its other bound names can depend on earlier generics in any allowed way.

**Cross-stage criterion.** K_delta[G_C], with compatibility in B/G_C, is sigma-linked.

### Individual and finite projections

For q as displayed,

    pi_(T_delta)(q) = (p restricted to delta,s,f).

The forward inequality follows because the empty eta-stem forces d_eta >= f pointwise. For the converse, test against an old terminal condition (a,u,g). If s is an initial segment of u, compatibility with the displayed old projection gives an earlier common condition forcing f(k) <= u(k) at the new terminal positions. Decide the finitely many f-values and extend the eta-stem with entries between f(k) and u(k) at those positions. At other required positions use any entry at least f(k). If u is an initial segment of s, only the old inequalities g(k) <= s(k) are relevant. In either case the terminal maximum-bound condition gives a common extension.

This eta-stem strengthening does not invalidate later components of p. Every later bound name remains a valid function under a stronger earlier prefix, and already fixed stems impose no lower-bound requirement on their own old entries. The unrestricted-stem presentation is essential to this observation.

The same proof works simultaneously for finitely many distinct marked coordinates, provided none is constrained by another condition being merged. Suppose the preterminal conditions have compatible agreeing stems on their overlaps, no marked coordinate of one occurs in another's support, and all marked lower bounds f_i are A_delta-names. The meet of the corresponding conditions has T_delta-projection

    (meet of the preterminal restrictions to delta,
     common terminal stem s,
     max of the f_i).

For an old test condition extending s, make the finite interval choices at all marked coordinates, in their iteration order. At each one, its lower bound is still exactly its specified old f_i. All other merged coordinates retain valid names and agreeing stems. Thus the finite projection is the meet of the individual old projections.

### A countable coloring

The mixed-successor agent found the following strengthening of the initial Delta-system proof, and I independently checked it. Fix distinct ground binary reals r_alpha for alpha below omega_1. For a condition with marked coordinate eta, choose an integer n such that r_eta restricted to n differs from r_beta restricted to n for every other beta in the finite support of p. Give it the marker label (n,r_eta restricted to n).

Two conditions with the same marker label have the required noninterference. If their marked coordinates differ, neither marked coordinate can occur in the other's support: otherwise its prefix would both equal and differ from the common marker prefix. If their marked coordinates coincide, both conditions have empty stems there and old A_delta lower bounds. Their maximum is still an old bound, so this case is harmless as well.

Also choose a label from the countable family of total stem assignments that cover all finite stem patterns on omega_1. Such a family was explicitly constructed in the stem-centered investigation. Conditions with the same assignment label agree on stems at every shared preterminal coordinate. Include their terminal stem as another label.

Finally, let u_q be the individual T_delta-projection computed above. In the C-extension choose a countable linked cover of T_delta/C and label q by a linked-cover class containing u_q. This is possible for every surviving q. The tuple of marker label, total stem-assignment label, terminal stem, and old-quotient cover label has only countably many values.

Take two conditions with the same tuple. Their preterminal conditions have a common maximum-bound extension, since all shared stems agree. Distinct marked coordinates are untouched by the other condition; a common marked coordinate acquires the maximum of its two old bounds. The simultaneous finite projection argument therefore gives

    pi_C(q_i meet q_j) = pi_C(u_i meet u_j).

The right side belongs to G_C because u_i and u_j lie in one linked class of T_delta/C. Thus the two original conditions are compatible in B/G_C. The countable label classes are linked, proving the stronger criterion.

This proof uses no coherent sweet topology through omega_1 and no assumption that Knasterness passes to further quotients. The explicit countable coloring replaces the original uncountable Delta-system thinning argument.

The criterion includes fresh canonical refinements of bounded-model terminal conditions when their original terminal bounds lie in A_delta. It does not cover arbitrary fresh refinements: the earlier normalization puts the original bound at the marked coordinate, and that bound may be unbounded over every fixed initial model.

## 4. Why countable Cohen information alone cannot bound the ranks

For alpha >= delta, put

    q_alpha = (1_I, empty terminal stem,d_alpha).

Regard its marked alpha-coordinate as carrying the weakest condition with empty stem and zero bound. The T_delta-projection of q_alpha is 1. More generally, the T_delta-projection of every finite meet of these conditions is 1. To test against an arbitrary old terminal stem, choose all finitely many marked Hechler prefixes to be zero at its positions. Each choice is legal, and their maximum terminal bound is compatible with the old stem. Hence the family {q_alpha: alpha >= delta} is centered in B/G_C for every Cohen generic G_C.

Nevertheless,

    e_eta(d_alpha) = 0 for eta <= alpha,
    e_eta(d_alpha) = 1 for eta >= alpha+1.

The first equality holds because d_alpha is a fresh full Hechler real over the alpha-stage model and is unbounded over every earlier A_eta-model. The second holds because d_alpha belongs to the A_(alpha+1)-extension. Eventual domination between these fixed reals is unchanged by the later forcing.

Consequently, for this centered family,

    pi_C(L_eta(q_alpha)) = 0 for eta <= alpha,
    pi_C(L_eta(q_alpha)) = 1 for eta >= alpha+1.

There are no changing or complicated Cohen projections in this example. Every final projection is 1, while the first stage at which an old-bound refinement survives is alpha+1. Thus the countability of the Cohen forcing cannot by itself give a common stage, even for a centered family. Unbounded approximation ranks are necessary for a bad family but far from sufficient.

A related cutoff obstruction applies to attempts to use eventual domination among the canonical d_alpha. If an uncountable subfamily had one fixed integer N such that d_alpha(n) <= d_beta(n) for all n >= N and all ordered pairs alpha < beta in the subfamily, then its tails would form a pointwise nondecreasing sequence of length omega_1 in omega^omega. Each coordinate stabilizes after only countably many changes, so all coordinates stabilize below one countable index. The tails would eventually be identical along the sequence, contradicting strict eventual domination by every later Hechler real. Therefore the pairwise domination cutoffs are unbounded on every uncountable subfamily.

Pressing down a function of one ordinal does not make this two-variable cutoff uniformly bounded. A proof that requires such a uniform bound would fail even for the displayed centered family.

## 5. Remaining case

The positive cross-stage argument depends on the fact that a marked canonical coordinate retains one old-model lower bound within a countable marker and stem color class. In the general fresh-bound normalization, its lower bound is the original arbitrary terminal name. No fixed A_delta contains or eventually bounds all these lower bounds. Interactions at those lower bounds are exactly what the projection formula records.

No argument here converts countably many Cohen cylinders into coherent linked covers for that remaining case. The exact old-boundedness formula and the marked-coordinate criterion identify provable parts of the quotient without making that unsupported inference.


