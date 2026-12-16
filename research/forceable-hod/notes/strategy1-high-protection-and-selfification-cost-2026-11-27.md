# High protection, HOD descent, and the cost of selfification

Date: 2026-11-27. Strategy 1. It does not settle the original all-ground question or the HOD of the limit model.

## 1. Old sets cannot become OD under a HOD presentation

Let M satisfy ZFC and let P belong to HOD^M. If g is M-generic for P, then

    OD^(M[g]) intersect M is a subclass of OD^M.

For x in M that is uniquely defined in M[g] by phi and ordinal parameters, choose p in g forcing phi(check x) and its uniqueness. Both P and p are OD in M. In M, x is the unique y such that p forces phi(check y). The forcing theorem gives a definition from the displayed OD parameters and ordinals. No homogeneity assumption is used. The assertion concerns old sets, not all of HOD^(M[g]).

More generally, if a forcing on the ordinal mu has order code q and makes its extension self-HOD, then M=HOD_q. For each old x the same proof uses an ordinal condition i<mu and q. Code the order as a subset of mu using the canonical constructible pairing when mu is an infinite cardinal; finite presentations can be replaced by countable ones.

Let rho(M) be the least ordinal carrying a non-OD subset, if M is nonself. Then rho(M) is an M-cardinal. Otherwise take an M-cardinal nu<rho(M) and a wellorder of nu of type rho(M). Its code is a subset of nu and hence OD by minimality. Its unique collapse is an OD bijection. Pulling an arbitrary subset of rho(M) back to nu would make it OD, a contradiction.

Consequently no forcing of M-density less than rho(M) can make M self-HOD: its ordinal order code has hereditary OD and the first paragraph applies.

## 2. Ambient size bounds and deep cones of grounds

Assume V is forceably self-HOD, so its mantle equals its generic HOD (Hamkins-Yao, Theorem 16). Fix an ambient V-cardinal delta. Suppose D is a ground and some D-forcing with a dense presentation of V-size at most delta makes its extension self-HOD. Choose in D a cardinal mu and a bijection between mu and that dense presentation. In V this remains an injection from mu into a set of size at most delta, so

    mu < (delta^+)^V.

Section 1 supplies D=HOD_q with q a subset of mu. The rank of q is bounded by the fixed V-ordinal (delta^+)^V+omega; no ground-cardinal agreement is assumed.

The previously checked rank-agreement argument says that for every ordinal alpha and starting ground E there is a ground K contained in E such that V_alpha^K equals V_alpha of the mantle, and the same equality holds in every ground below K. Thus sufficiently far down, any q of the displayed bounded rank belongs to the mantle and is OD in D. Such D is self-HOD.

It follows that a downward-cofinal family of grounds with uniformly V-bounded selfifying density yields downward-cofinally many self-HOD grounds. Conversely, in an all-ground counterexample, for every ambient delta there is a deep cone of grounds in which every selfifying presentation has V-size greater than delta. Mere forceability has not been shown to supply a cofinal uniform bound.

## 3. Combining the omega tower with a fresh high subset

Use the checked finite-column construction D_k with HOD^(D_k)=D_(k+1), and write D_0=L[G] for its full old product. Let chi be regular in L, greater than the size of the full old Boolean completion and every reserved GCH coding block. Let h be generic for old Add^L(chi,1) over D_0, and set V=D_0[h].

The old full product has size less than chi. The standard small-forcing/closed-forcing commutation lemma makes old Add^L(chi,1) less-than-chi distributive over D_0, so all the coding patterns remain unchanged. They still uniformly decode the entire lower product filter, proving D_1 is contained in HOD^V. Conversely old Add^L(chi,1) is ordinal-definable and weakly homogeneous in D_0, and therefore HOD^V is contained in HOD^(D_0)=D_1. Hence

    HOD^V=D_1, and HOD^omega(V)=intersection_k D_k=D_infinity.

The earlier bounded-density realization theorem applies with M=D_0. The grounds of V with presentation density less than chi are precisely N[h] for ZFC intermediate models L subseteq N subseteq D_0; all are nonself by old Add homogeneity. Any further forcing of density less than chi has a literal ordinal presentation in D_0. Commute it with the old Add forcing: h remains outside the intervening model and is non-OD by homogeneity. Thus no such forcing makes V self-HOD.

The total forcing from D_k to V has density exactly chi, even though the internal quotients between finite D_k have uniformly bounded size below chi: the upper bound is the composition, and the lower bound follows from fresh h and its constructible bounded prefixes.

## 4. Local costs of the standalone models

D_k has no new ordinal subsets below lambda_k over L. A putative proper ground of density less than lambda_k has its generic coded on an ordinal below lambda_k, hence in L and in the ground, contradiction. Any upward forcing of density below lambda_k has an ordinal order code in L. Since D_k is nonself, Section 1 prevents that forcing from making it self-HOD. Choose lambda_0 uncountable if these initial cutoff claims are intended to be nonvacuous.

The independently checked limit algebra gives D_infinity as an actual ZFC ground and shows that it has no new ordinal sequences of length at most lambda=sup_k lambda_k. It follows unconditionally that D_infinity has no proper ground of density below lambda^+. If D_infinity is nonself, then Section 1 also prevents selfification by density below lambda^+. Its presentation over L has density lambda^+, so any non-OD ordinal subset, if one exists, can be witnessed at lambda^+. The existence of such a non-OD subset remains open in this construction.

Primary source for mantle=generic HOD and the original open question: Hamkins and Yao, The contingent HOD dichotomy, Theorem 16 and Question 20, https://arxiv.org/html/2611.19573 .
