# Stem-centered decompositions and mixed Cohen quotients

17 October 2026. Research investigation.

The full finite-support Hechler iteration of any ground-model length of cardinality at most the ground continuum is sigma-centered. In particular, P_(omega_1+1) is sigma-centered in ZFC. The argument already appears for the relevant tail in `outputs/sparse_mixed_quotient_knaster_2026-10-17.md`; the direct verification below confirms its applicability to the entire pure iteration.

This does not resolve the mixed Cohen quotient. There is an explicit complete Cohen factor of one Hechler forcing for which two conditions with the same stem become incompatible in the quotient. Their original centered class is closed under taking maxima of bounds. Thus finite-meet closure, fixed stems, and countable continuous dependence of the Cohen real do not suffice to make the original centered cover survive.

## A direct centered cover of the pure iteration

Use the stem-and-tail presentation of ordinary Hechler forcing. A condition (s,f) has a finite stem s and a bound f in omega^omega. A stronger condition extends s, increases the bound, and respects the old bound at newly added stem positions. Conditions with the same stem have a common extension obtained by taking the pointwise maximum of their bounds.

Let lambda be an ordinal with |lambda| at most (2^omega)^V. Fix distinct binary reals r_alpha in V for alpha below lambda. The existence of these reals, including for lambda = omega_1+1, follows from choice and omega_1 <= 2^omega.

Let D_lambda be the dense set of iteration conditions whose stem at every coordinate of their finite support is decided as a ground finite sequence. Density follows by transfinite induction. At a successor stage, strengthen the earlier component to decide the final stem, then strengthen that earlier component into D_alpha. The already decided final stem remains decided. At a limit, the condition has finite support and hence lies in a bounded earlier segment, where the inductive assertion applies. This avoids any assumption that all bound names have finite dependence.

For each integer n and each map v from 2^n into omega^{<omega}, define a total stem assignment

    a_(n,v)(alpha) = v(r_alpha restricted to n).

There are countably many pairs (n,v). Every finite assignment of stems to coordinates is matched by one a_(n,v): first choose n separating the finitely many binary reals, then prescribe v at their distinct length-n prefixes.

Let Z_(n,v) consist of all determined conditions whose coordinate stems agree with a_(n,v) on their support. These sets cover D_lambda. Each is centered. Given finitely many of its conditions, take the finite union of their supports and process those coordinates in increasing order. At a shared coordinate the stems are equal. Under the common prefix already constructed, the finitely many old bound names name functions in omega^omega, so their pointwise maximum gives the new bound. At an unshared coordinate keep its old condition. This constructs a common extension with the same assigned stems.

If a bound name is only forced to be valid below its original prefix, use its original value there and an arbitrary default bound outside that Boolean value. This totalization does not alter the common extension below the prefix being constructed. It does not introduce new stem decisions or coordinates.

The common extension lies in Z_(n,v) as well. Thus the dense cover can be taken to consist of internally directed families, not merely families whose finite subsets have external common extensions. Canonical maximum names give explicit finite common-lower-bound operations on each class. The upward closures of these classes cover the completion's positive part and are centered.

This proves sigma-centeredness of RO(P_lambda). The same proof works for any full finite-support Hechler tail of length at most the continuum of the model in which the tail is computed. It says nothing by itself about a quotient over a factor mixing the initial and final generic reals.

## The natural stem cover can fail in the smallest case

Let b be one ordinary Hechler real. Define a binary real c by

    c(0) = 1 iff b(0) >= 1 and b(1) >= 1,
    c(n+1) = b(n+2) modulo 2, for n in omega.

The map b to c is continuous in the ordinary product topologies. Its first bit uses only two coordinates, and every later bit uses one coordinate.

The real c is Cohen over the ground model. Given any Hechler condition, extend its stem through coordinates 0 and 1, deciding c(0). Any additional finitely many prescribed parity bits can then be realized above the current lower bound. The parity tail meets every old dense open set of finite binary strings. Prefixing the already decided first bit therefore still gives a Cohen real. Both first-bit values and every finite tail pattern are possible from the weakest condition, so this name induces a full complete embedding of the Cohen algebra.

Let f_0 have value 1 at coordinate 0 and zero elsewhere. Let f_1 have value 1 at coordinate 1 and zero elsewhere. Put

    p = (empty stem, f_0),
    q = (empty stem, f_1),
    r = (empty stem, max(f_0,f_1)).

The conditions p and q belong to the same natural stem class, and r is their common maximum-bound extension. In the Boolean completion it represents their meet in the usual separative stem-and-tail presentation.

Write pi_C for the upper Boolean projection to the Cohen algebra generated by c. Then

    pi_C(p) = pi_C(q) = 1,
    pi_C(r) = [c(0)=1].

To check the first equality for p, first-bit value 0 is realized by setting b(0)=1 and b(1)=0; first-bit value 1 is realized by setting both to 1. All later parity patterns remain freely available. The argument for q exchanges coordinates 0 and 1. For r, both values must be at least 1, while all tail parity patterns remain possible. These facts establish the exact projections.

Therefore in any Cohen extension with c(0)=0, both p and q belong to the quotient, but no common extension of them does. Any common extension would lie below their meet r, whose projection is disjoint from the generic first-bit cylinder.

This proves the following failures even for one Hechler coordinate:

1. The upper Cohen projection need not preserve finite meets inside a stem class.
2. The surviving part of a ground centered class need not be linked in the quotient.
3. Closure of that class under finite maximum bounds does not help; the maximum condition itself can leave the quotient.
4. A continuous Cohen name with coordinatewise finite dependence does not prevent this failure.

The example is not a non-Knaster quotient. The quotient is covered by the existing sweet Cohen-quotient theorem. It shows precisely why the original stem cover cannot be used without refinement.

The obstruction persists inside a long iteration if c is defined from its terminal Hechler real by the same formula. Take weakest earlier components and constant terminal bounds f_0,f_1. The projections are the same because every finite terminal stem pattern remains possible. This factor is not genuinely mixed, so failure already occurs before the harder mixed dependence is introduced.

## A finite-meet projection criterion that would suffice

Let B be a complete Boolean algebra, C a complete Cohen subalgebra, and D a ground dense subset of B^+. Suppose each d in D is assigned a positive Cohen certificate a(d) <= pi_C(d) and an integer label l(d). Require that for every finite nonempty F contained in one label class,

    meet_{d in F} a(d) <= pi_C(meet_{d in F} d).

The right side is allowed to be zero; the condition then requires the certificates to have zero common intersection. Under this hypothesis C forces B/C to be sigma-centered.

Here is a proof that includes the needed density. In a C-generic extension define E to consist of the d in D with a(d) in the generic filter. For b in B^+ let a_b be the join of certificates a(d) with d <= b. This join equals pi_C(b). The forward inequality follows from the certificate property. If their Boolean difference were positive, choose a nonzero Cohen condition u below that difference. The Boolean value b meet u is positive, so choose d in D below it. Its certificate is positive and lies below u and below a_b, a contradiction.

A ground maximal antichain refining those certificates then shows that E is dense in B/C. If F is a finite subset of E with one label, the meet of its certificates belongs to the generic filter. The displayed inequality puts pi_C(meet F) in that filter as well. Consequently meet F survives and is a common strengthening in the quotient. The label classes of E give the required countable centered cover.

For sigma-linkedness, require the certificate inequality only for pairs. The same proof gives a sigma-linked quotient, hence a Knaster quotient. This pair version is weaker than the finite version and may be a more realistic target for an arbitrary mixed Cohen factor.

This criterion is an exact reformulation of the corresponding countable cover conclusion, not a new automatic property of Hechler forcing. Conversely, if C forces the quotient sigma-centered, choose for each d a positive Cohen condition deciding a centered-cover label for d. These choices give the certificates and labels above. The same converse holds for sigma-linkedness. One can incorporate the natural stem-assignment label into the chosen label without changing countability.

The advantage of the formulation is that it specifies a ground-model proof obligation. A successful stem-based argument must produce certificates stable under pairwise, or finite, maximum bounds. Merely proving positivity of each individual projection leaves this obligation open. The explicit example above exhibits the first failed pair.

## Relation to the existing sparse-factor proof

The sparse mixed factor already has stronger certificates a_s(p) that depend on the earlier condition p and the terminal stem s, but not on the terminal bound. A known Knaster or sigma-centered quotient of the earlier algebra supplies compatible earlier conditions, and pointwise maximum bounds preserve their certificates. That is why its centered argument works.

For a general mixed Cohen factor of P_(omega_1+1), the present calculation does not construct comparable certificates. The countable support of the target name does not make the new terminal bound names countably supported in one common bounded initial segment. Moreover, the continuous single-coordinate example shows that ordinary finite dependence of the target name is insufficient to make the raw projection stable under maxima.

No counterexample to the universal mixed Cohen Knaster quotient property has been obtained here. The established progress is a direct confirmation of the total sigma-centered decomposition, an explicit obstruction to transferring its natural classes, and an exact certificate condition isolating the missing quotient argument.
