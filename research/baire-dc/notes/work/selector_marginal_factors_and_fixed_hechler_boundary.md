# Selector factors and the boundary of the fixed-Hechler gap argument

1 November 2026. Author derivation only. No independent review or formal
verification. The full selector quotient and the consistency repair
remain open.

The mixed selector has another specified Cohen--Hechler factor. Its
terminal half-real is full Hechler over each of two intermediate
models, but fails even to dominate their joint model. A minimality
theorem also gives an explicit failure of the monotone bounding lemma
when full Hechler is replaced by a fixed old Hechler poset.

Finally, the newer unbounded-scale gap theorem removes CH from the
earlier obstruction for the selector's half-real core. These results
sharpen the direct-core test; they do not decide the extra parity
quotient or assume that its displayed generator is Cohen.

## 1. The specified configuration

Work over any ZFC ground M. In the small envelope put

    T = RO(H_a * H_b^full)
      = RO((H_a * H_h^full) times Cohen_z),
    b = 2h+z,
    r(n) = a(2n)   if z(n)=1,
           a(2n+1) if z(n)=0.

The equality uses the exact ordinary-Hechler half/parity splitting.
Define

    U = M[a],                 N = M[a,z],
    W = M[r],                 epsilon(n) = r(n) mod 2,
    c = z XOR epsilon,
    S_0 = <r,h>_T,            S = <r,h,z>_T = <r,h,c>_T.

Angle brackets denote complete Boolean generation by the digit
values of the indicated reals. The fixed old poset H^U is interpreted
in N with exactly its U-conditions and order.

The retained selector results give:

1. r is full Hechler over M; (r,z) is generic for H^M times Cohen,
   with full support. Thus c is Cohen over W as well.
2. Every W-function is pointwise bounded by a U-function. The bound
   may depend on the function.
3. h is generic over N for fixed H^U, and is full Hechler over W.
   Hence S_0 is the specified full two-Hechler algebra.
4. z is Cohen over U[h], and is not Cohen over W[h]. In particular
   it cannot be treated as an independent Cohen coordinate over S_0.

The precise sources are
[the selector analysis](selector_analysis.md), SHA-256
`A5D80F4030118B5036EE87C3639FDA3232B9AA06B5327D9776EA1039E13DE3DB`,
[the half-core factor](selector_half_core_gap_relocation.md), SHA-256
`8E12D73385941F153EB3862E0B8FD743DC463B64CD1E8D8F077A1DB606E24741`,
and [the parity analysis](selector_parity_over_half_core.md), SHA-256
`4E3C9423C4E44F6C35FC7B3F40AC90C6285D69278D1C55B170DB00E3350DD2E1`.

## 2. A compact set of Cohen reals in M[a]

Define in U the compact set

    K(a) = product_n {1-(a(2n) mod 2), a(2n+1) mod 2}.

The actual c belongs to K(a): when z(n)=1 its value is
1-(a(2n) mod 2), and when z(n)=0 it is a(2n+1) mod 2.

**Lemma 1.** Every branch of K(a), including branches in further
extensions, is Cohen over M. For every M-Cohen name dot f for a
function on omega there is F in U bounding dot f[x] pointwise for
all x in K(a), with the same assertion for outer branches.

**Proof.** Let D be an M-dense open set of finite binary strings.
Start with any Hechler condition for a and extend its stem to even
length 2k. The possible K(a)-prefixes of length k form a finite set Z.
Choose a single finite suffix v such that w concatenated with v
belongs to D for every w in Z. This can be done by treating the
members of Z successively, lengthening the common suffix each time;
openness retains the requirements already met.

For each bit v(i) append a pair of sufficiently large integers to
the a-stem whose parities are respectively 1-v(i) and v(i). Both
choices in the corresponding coordinate of K(a) are now v(i).
The integers can be chosen above the finitely many old lower bounds.
The resulting condition forces every branch of K(a) to meet D, with
the finite witness {w concatenated with v:w in Z}.

These conditions are dense for every D. The witnesses use finite
prefixes and therefore continue to cover outer branches. Apply the
same argument to the deciding dense set for dot f(n), for each n.
Only finitely many values are needed to cover K(a); take their maximum
as F(n), choosing the finite witnesses in U. This gives the uniform
pointwise bound. A name which is total only below a condition can
first be totalized outside that condition.

There are infinitely many coordinates where the two parities of a
are equal, by Hechler genericity. At such coordinates K(a) has both
binary choices, so it is also a perfect compact set. Perfectness is
not needed for the bound argument.

**Corollary 2.** Every function in M[c] is pointwise bounded by a
function in U, and h is full Hechler generic over M[c].

For the genericity assertion apply the retained nonnested-model
transfer lemma. Inside N, close the U-functions and the M[c]-functions
under finite maxima and use these as a common family of Hechler
bounds. Fixed H^U is dense in that common forcing by the pointwise
bound conclusion. Every M[c]-coded countable Hechler maximal
antichain remains predense there by old/full absoluteness and finite
maxima. Thus the same h meets all those antichains.

**Corollary 3.** The specified algebra

    E = <c,h>_T

is a complete copy of RO(Cohen_c*H_h^full), and is classically sweet.
Moreover S=<S_0,E>_T.

Here is the full-support check for the asserted embedding. A prescribed
finite c-prefix has positive value: force the requisite parity pairs
of a. For a Cohen name dot f(c), Lemma 1 supplies a U-bound uniform
over K(a). In the reordered presentation over N, any required finite
h-stem together with that U-bound is a positive fixed H^U-condition.
It refines the named condition (t,dot f(c)). Thus every positive
condition of Cohen followed by full Hechler has positive image.
Genericity, full support, and determination of generic filters by
their reals give the complete embedding and exact range E.

The sweetness assertion uses the usual full-Hechler successor theorem
for a sweet forcing. No goodness of T/E or of S/S_0 follows from it.

## 3. The two full-genericity assertions do not combine

Although h is full Hechler over both W=M[r] and M[c], it does not
dominate all functions of their joint model M[r,c]=M[r,z].

Indeed, let

    g_z(n) = min {k>=n:z(k)=0}.

Since z is Cohen over U[h], this function is total and is not eventually
bounded by any U[h]-function, in particular by h. The usual finite
Cohen extension puts a long block of ones past any proposed cutoff,
then a zero, witnessing this assertion. But g_z belongs to M[r,z].

Thus h is not full Hechler over the joint model. One cannot replace
the actual joint algebra S by a full iteration on r,c,h on the basis
of its two marginal factors. Nor has S been identified with the
canonical amalgam of S_0 and E over <h>. The complete maps of the two
individual factors do not supply such an identification.

## 4. Minimality of the preterminal envelope

**Lemma 4.** N contains no real dominating all W-functions. The same
holds with W replaced by M[c].

Use the published preprint theorem of Goldstern and Goto,
[Two variants of minimality in forcing extensions](https://arxiv.org/pdf/2609.17153v1),
Definition 1.2 and Theorem 3.2: a single Hechler extension is
b-minimal, so it has no function dominating the real-generated
intermediate model of any new real. The arXiv record checked for this
note has only the version of 15 September 2026.

In the present configuration z is Cohen over M[a]. The exact digit
splitting makes v=2a+z a Hechler real over M and gives N=M[v]. Both
r and c are new reals over M in N. Apply that theorem to each one
(using a fixed real coding when r is regarded as a Baire-space real).
This proves the lemma. It asserts nondomination, not that N is
omega^omega-bounding over W.

## 5. A counterexample to the fixed-poset monotone extension

For full nondecreasing Hechler over a current model, the retained
monotone lemma says that a nondecreasing real bounding a current
unbounded family must dominate the whole current model. It is
essential here that the forcing is full in that model.

**Theorem 5.** In the configuration above let

    F = (omega^omega)^W,
    d(n) = min {h(k):k>=n}.

Then F is unbounded in N, whereas d in N[d] is nondecreasing, bounds
every member of F eventually, and does not dominate N. Moreover d
is generic over N for the fixed poset D_nd^U of U-nondecreasing
Hechler conditions.

**Proof.** Unboundedness of F in N is Lemma 4. Since h is full Hechler
over W, it eventually dominates the running maximum of every
W-function. Its tail minimum d therefore eventually dominates every
W-function as well. But d<=h, and the N-function g_z is not eventually
bounded by h. Thus g_z is not eventually bounded by d.

For the fixed-poset genericity assertion use the specified factor in
Palumbo, [Unbounded and dominating reals in Hechler extensions](https://arxiv.org/pdf/1201.2932),
Theorem 4. In U, ordinary H has the factor whose canonical generic
is this tail minimum, and its poset is D_nd^U. Keep both posets and
the old dense maps fixed when moving to N. Regularity between these
fixed old presentations is preserved: the old reductions still
work for every old condition and all its old strengthenings, which
are all the conditions of the fixed posets in N. Hence a fixed-H^U
generic over N induces a fixed-D_nd^U generic over N, with the same
tail-minimum name. We do not recompute either poset in N.

All assertions about F and d concern N[d] already, since F and g_z
are in N and the eventual inequalities are absolute to the further
Cohen remainder which recovers h.

If M satisfies CH, W does too. Replace F by a separated dominating
omega_1-scale in W. It remains unbounded in N by Lemma 4 and is
bounded by d without d dominating N. Thus even the omega_1-family
version of the fixed-poset extension fails under CH. No CH is
needed for the unrestricted-family counterexample.

The general fixed-poset failure also has a simpler instance: for any
U and its Cohen extension N=U[z], the U-functions remain unbounded in
N, while a fixed H^U-generic h over N bounds them and fails to bound
g_z. Lemma 4 is needed here to put the particular selected-model
family (omega^omega)^W into that failure, rather than merely the
old U-functions. With an old U-scale the corresponding gap can
still survive, since z is Cohen over U[h].

This does not refute the full-Hechler monotone lemma or its gap
theorem. Fixed D_nd^U has fewer bounds than full D_nd^N. It also
does not prove that d fills any of the gaps under consideration:
bounding the lower side alone is not interpolation.

## 6. The half-core obstruction no longer needs CH

Return to the long ambient algebra

    B = RO(P_theta*H_b^full),     theta>=2,

where P is the full finite-support Hechler iteration of any set
ordinal length theta and a is its first real. The
same small envelope T embeds completely, with the same a,b,r,h,z,c.

**Theorem 6.** Over every ZFC ground M, S_0 forces B/S_0 to be
nowhere Knaster. Every complete S_0<=_c D<=_c B with D forcing B/D
Knaster must fill the displayed S_0-gap, and S_0 forces D/S_0 to be
nowhere Knaster.

This extends the earlier half-core result by removing CH. Since r
is a full Hechler real over M, W=M[r] has bounding number omega_1.
Use the unbounded-scale theorem in
[Terminal Hechler gaps from an unbounded scale](unbounded_scale_terminal_hechler_gap.md),
SHA-256 `519493EDE7555351F2BA8ED0FD60974CF1EEB90501DCBCA4BD15A20818775559`.
It supplies a separated unbounded W-scale (f_xi:xi<omega_1) and an
unfilled gap in W[h], using the actual d=tailmin(h). The source also
records the Brendle--Judah--Shelah input yielding b^W=omega_1.

For each xi choose a strictly increasing U-function F_xi bounding
f_xi pointwise, using the retained uniform selector bound. Let A
be a strictly increasing running-maximum majorant of the second
preterminal full Hechler real. Then f_xi<*A for every xi. The
preterminal function

    n |-> F_xi(A(F_xi(n))+1)

is nondecreasing and is eventually below h, and hence below d.
If ell_f(k)=min{n:k<=f(n)}, substituting n=ell_(f_xi)(k) gives

    f_xi(A(k)+1)
       <= F_xi(A(F_xi(n))+1) <= d(n)

eventually. Thus A lies strictly below every upper side of the gap,
and strictly above its lower side. It is an interpolator in B.

The gap is unfilled in the exact S_0-model W[h] and is filled on
every B/S_0 cone. Knaster gap preservation proves the first assertion.
For D, any cone still leaving the gap unfilled would contradict its
Knaster remaining quotient B/D, since B fills the gap. Hence D/S_0
already fills it, and no cone of D/S_0 can be Knaster.

## 7. What the direct-selector test still requires

For the full selector S=<r,b>, Theorem 6 now gives the ZFC implication

    S forcing B/S Knaster
       implies S_0 forcing S/S_0 nowhere Knaster
       and S already filling the new W-scale/h gap.

The displayed parity is new and non-Cohen over S_0, so it is not
excluded by that necessary condition. Theorem 5 explains why merely
applying the full-Hechler gap proof to its fixed old presentation
would be invalid. Corollary 3 provides another exact factor within S,
but no regular amalgam or quotient identity for their joint algebra
has been proved.

Thus neither S/S_0 Knaster nor B/S Knaster is concluded. The remaining
test is genuine interpolation in M[r,h,z], or a direct quotient
compatibility argument for that specified algebra. The needed
capturing family of cores and the full inner-model construction have
not been produced.
