# A successor coordinate tests closure of the preceding degree cut

Keep the notation and hull assumptions of the [limit-coordinate reduction](Limit-coordinate-reduction.md). In particular M_d(x) is the scalar Mahlo class at a fixed stage and level; A=C_a(π). Use the completed tail test, or use its hereditary restriction when all required scalar queries are hereditary. Set z=max(1,ζ) and define

    δ(ζ) = 1 when ζ≤1, and δ(ζ)=I^ζ when ζ≥2.

At a successor coordinate k=d+1, with the common base and availability conditions, the exact test is

    π∈M_{d+1}(ζ)
      iff   π∈M_d(δ(ζ)) and
            for every available x with π∈M_d(x), π∈M_d(x+δ(ζ)).       (3)

The first conjunct is the case of an unoccupied d in a test prefix. The universal conjunct may range over all available scalar queries, or only over the legal positive singleton entries; both formulations give the same equivalence. Formula (3) concerns class membership at the point π. It does not assert that any of these tests is decidable from its rank.

## Promotion above a previously satisfied degree

Here is a stronger form of the downward implication, also for nonconsecutive d<k. Suppose π∈M_k(z) and π∈M_d(x), with the parameters in A. Set v=T_{k−d}(z+1). For every available query y,

    y < x+v   implies   π∈M_d(y).                                 (4)

For x=0 the second hypothesis may be dropped by [promotion from the upper coordinate alone](Limit-coordinate-reduction.md). For y≤x, inclusion of the collections of successful tail tests gives the result directly. For larger y proceed by induction on y<x+v. Consider a test f with R_d(f)≤y and an already satisfied lower prefix from g. When R_d(f)≤x use M_d(x) on this same test. Assume therefore x<R_d(f)<x+v.

The open interval (x,x+v) contains no left multiple of the additively principal ordinal v: x+v is the least such multiple strictly above x. Consequently, if e is an occupied coordinate with d<e<k, then R_e(f)<T_{k−e}(z+1). Also a nonempty suffix at k has R_k(f)<z+1. To prove both assertions, suppose one of their bounds fails. If j is the next occupied point above d, the last summand in R_d(f) is the base-I monomial T_{j−d}(R_j(f)). For j≤e use R_j(f)≥T_{e−j}(R_e(f)) and compose the shifts, taking e=k for the second assertion. For j>e insert the empty cutoff at e; the contribution at d equals T_{e−d}(R_e(f)). In either case the last summand is a monomial ≥v and is a left multiple of v. Adding it to f(d) absorbs the remainder of f(d) modulo v. This would put R_d(f) at a left multiple of v, a contradiction.

At d itself any occupied entry f(d) is strictly below R_d(f), hence below y. Monotonicity below x or the induction on y gives π∈M_d(f(d)). At occupied e strictly between d and k, the bound just proved and unshifted downward promotion from k give π∈M_e(f(e)). The suffix at k passes the test against z if nonempty and passes automatically if empty. Use the hypothesis M_k(z) with the satisfied prefix built from g_d and the entries of f in [d,k), and this suffix as tail. This supplies precisely the stationary consequent for g_d*fᵈ required at d. It proves (4). This proof does not require x or y to be legal entries of singleton labels: they occur as scalar queries. In particular with the actual memberships at x and ζ it supplies the promotion part of Proposition 3.21 on arbitrary available scalar inputs up to the displayed strict bound, without a tail restriction on x. [Arai, Proposition 3.21](https://arxiv.org/html/2311.12459v4#S3.Thmtheorem21)

## Proof of the successor test

For k=d+1 one has 0<δ(ζ)<T₁(z+1). The forward direction of (3) follows from (4) and the unoccupied-d case. For the reverse direction take a test at k: its suffix h=fᵏ has R_k(h)≤ζ and its satisfied lower prefix is g_k. Split this prefix as g_d followed by its possible entry x=g(d). If no such entry exists put x=0 as a dummy. At coordinate d use the test t consisting of the positive entry x if present, followed by h. If h is empty, its rank at d is x+1 when x is occupied and zero otherwise. If h is nonempty then ζ≥2 and

    R_d(t) = x+T₁(R_k(h)) ≤ x+I^ζ.

This equality also holds if the first occupied coordinate of h exceeds k, by inserting the unoccupied cutoff k. Thus t passes the test at d against x+δ(ζ). For occupied x its membership at d was a hypothesis of the original satisfied prefix. The corresponding implication in (3) supplies membership at the new scalar; for the unoccupied case use its first conjunct. Applying that membership with prefix g_d yields stationarity for exactly g_k*fᵏ. The construction only needs x to be legal when it was an actual entry of g. This proves both versions of (3).

In the ordinary initial hull or in the two-sorted degree hull, x+δ(ζ) is available whenever x and ζ are. In the hereditary variant it is hereditary as well, since the only shifted evaluation in this expression has argument at least two. The replacement successor clause only uses same-point classes at a smaller coordinate. Together with the limit clause and the original coordinate-zero clause it therefore gives an alternative semantic recursion with the same class and collapse values, by uniqueness in the point and coordinate recursion. Coordinate zero can still ask for stationarity of classes with higher coordinates at *smaller* points; these are already defined in the main induction. The full proof reductions and ordinal calibration remain open.
