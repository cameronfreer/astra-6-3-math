# A symmetric Suslin row with an OD code

28 November 2026. This does not exclude self-HOD grounds.

In L choose an ordinal-definable normal homogeneous omega_1-Suslin tree T. Such trees exist by Jensen's diamond-plus construction; see Krueger's tutorial, slides 68 and 72: https://johnkruegermath.com/Krueger_YSTW.pdf . Normality and level homogeneity imply weak forcing homogeneity.

Add a T-generic branch h, coded as a subset of omega_1. Over L[h] perform the set-sized self-encoding forcing S_alpha of Reitz--Williams Definition 21, for a regular alpha>omega_1. Write G for its generic, E=L[h][G], and let p be Cohen-generic over E. Put V=E[p]. Source for S_alpha and its uniform GCH decoder: https://juliakw.net/research/pubs/inner-mantles/inner-mantles.pdf , Definition 21 and the proof of Theorem 24.

The first S_alpha generic g_0 is Add(alpha,1)-generic over L[h]. Every old subset of omega_1 occurs on some length-omega_1 interval of g_0: extend any condition by writing that subset above its bounded domain. Thus h is OD from g_0 and ordinals. The self-encoding uniformly recovers g_0 and all later generics from the final GCH pattern. Hence h and G are OD in E, and E=HOD^E by evaluating L[h]-names.

Countable Cohen forcing preserves the infinite cardinals and their continuum values. Indeed names for subsets of an infinite cardinal kappa are coded by subsets of kappa times the countable forcing, giving the old upper bound 2^kappa, and ccc preserves that bound as a cardinal. Thus the same local GCH decoder works in V. It follows that E is memberwise contained in HOD^V. Cohen homogeneity gives the reverse inclusion, so

    HOD^V=E,     V=HOD(p),     V != HOD.

In particular h is OD in V while p is not. These are actual set extensions, and E is an explicit self-HOD ground.

View the forcing instead as (T * dot S_alpha) times Cohen over L, and put M=L[p]. The literal old T is still Suslin in M: countable forcing times T is ccc, since an uncountable antichain would have uncountably many pairs with the same Cohen coordinate. Normality and countable levels remain unchanged. Every countable family of T-maximal antichains in M is bounded in height, so a node above their union meets all of them. Thus T is countably distributive in M. Its old automorphisms still witness weak homogeneity. Product genericity gives that h is T-generic over M, while p is Cohen over L[h], so p is not in L[h].

The coder in this reordered presentation is S_alpha COMPUTED IN L[h], not the full coder recomputed in M[h]. Recomputing it there makes its first current-model high Cohen row code p as a bounded block; making that row OD would make p OD. The example therefore isolates the literal-presentation distinction.

There is also a second actual ground D=L[h,p]: over L[h], the old coder and Cohen real are product-generic, so V=D[G] via that old coder. Weak homogeneity of T times Cohen over L gives HOD^D=L. Thus h becomes non-OD on passing to D, whereas it is OD in E and V. The two grounds are incomparable, and E intersect D=L[h]. The lost decoder does not obstruct the other self-HOD ground E.
