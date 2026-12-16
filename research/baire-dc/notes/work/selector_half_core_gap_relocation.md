# A mixed selector core with a new terminal gap

18 October 2026. Author derivation only. No separate review or
formal verification. The source dependencies and exact scope
are recorded below.

There is a countably generated sweet mixed core in the original
long Hechler algebra which fills the old terminal gap, has
trivial intersection with the entire preterminal algebra, and
nevertheless has a nowhere-Knaster remainder. Its obstruction
is a new terminal gap over the selected-real model.

The proof establishes a full two-step Hechler factor for the
selector together with the terminal half-real. It does not
establish the analogous factorization for the whole terminal
real, whose parity is also used in the selector.

## 1. The specified reals and conclusion

Let M satisfy ZFC+CH. In the full finite-support Hechler
iteration of length omega_1, let a be its first generic real.
Put

    I = RO(P_omega1),
    B = RO(P_omega1*H_b^full),
    h(n) = floor(b(n)/2),
    z(n) = b(n) mod 2,
    r(n) = a(2n)       if z(n)=1,
           a(2n+1)     if z(n)=0.

All generated algebras below use these actual names. Define

    S_0 = <r,h>_complete,
    S   = <r,b>_complete.

Then:

1. S_0 is a complete copy of `RO(H_r*H_h^full)`. It is
   classically sweet and countably completely generated.
2. `S_0 intersect I = {0,1}`.
3. The old M-scale gap at h is filled already in M[r,h].
4. In M[r,h] there is a new unfilled `(omega_1,omega_1)`-gap,
   formed from a scale of M[r] and h. B fills this gap on
   every cone. Consequently S_0 forces B/S_0 nowhere Knaster.

The same conclusions hold when I is the full iteration of
length theta for any `2 <= theta <= omega_1`, with a at its
first coordinate. A second preterminal full Hechler step
supplies the required dominator. Thus the obstruction occurs
already in a three-step full Hechler iteration.

## 2. Uniform bounds for every paired selection

For an ordinary Hechler real a over M, put

    K_a = product over n of {a(2n),a(2n+1)}.

The retained paired-selection lemma says that every branch
x of K_a, including branches in further extensions, is
Hechler generic over M. For every ground Hechler name f_dot
for a real, some `F in M[a]` bounds `f_dot[G_x]` pointwise
for every such branch x.

Here is the argument used by that lemma. For a dense open
set D of Hechler conditions, extend the source a-stem to
even length 2N. There are finitely many selected prefixes
of length N. Starting with a common suffix, handle those
prefixes one at a time, extending that suffix so that the
current prefix reaches a condition in D. Increase a shared
bound at each step. Later suffix extensions respect all
previously chosen bounds. Append the final suffix to a
with each entry duplicated across its pair, and raise both
source bounds to the shared bound. This forces the entire
selection compact set into finitely many Hechler basic sets
from D. The finite witness remains valid for outer branches.

Apply this to the dense set deciding `f_dot(n)`, for each n.
Only finitely many values are needed to cover the compact
set. Their maximum, chosen in M[a], gives F(n). This proves
the uniform pointwise bound.

In particular, for the actual r above, put `W=M[r]` and
`U=M[a]`. Then r is Hechler generic over M, and

    every f in W intersect omega^omega is pointwise
    bounded by some F in U intersect omega^omega.      (1)

A name which is a total real only below a condition can
first be made total outside that condition. Thus (1)
covers every real of W. The two models need not be nested.

## 3. Transfer of Hechler genericity between nonnested models

**Lemma.** Suppose U and W are transitive ZFC models inside
a common model N, with the relevant real collections
available as sets in N. Assume every W-function is bounded
pointwise by a U-function. If h is generic over N for the
fixed poset `H^U`, then h is Hechler generic over W.

**Proof.** In N, close the union of the U-functions and
W-functions under finite pointwise maxima. Call the result
F. Let R be ordinary Hechler forcing restricted to lower
bounds from F, with all finite stems allowed.

The fixed H^U is dense in R. Given a finite maximum of
functions from U and W, dominate each W-term by a U-term
and take their maximum in U. This strengthens the bound
without changing the stem.

Every maximal antichain of H^W belonging to W is countable
in W and remains predense in full H^N. This is the usual
Suslin-ccc absoluteness for Hechler forcing. It is also
predense in R: compatible conditions have a common
extension whose bound is a finite maximum in F. Thus the
R-generic induced by h meets every W-maximal antichain of
H^W. Its restricted filter is the filter determined by the
same real h, proving the assertion.

Only antichains belonging to W are used. The lemma does
not assert that H^W is internally regular in full H^N,
or even internally regular in R with respect to all new
antichains of N.

The absoluteness input is explained in Brendle,
[Templates and iterations, Example 2 and the discussion after Lemma 1.4](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1423-1.pdf),
printed pages 3--5. The restricted common forcing R and
the nonnested-model application are deductions here.

## 4. Applying the transfer to the terminal half-real

First work in the canonical small terminal envelope

    T = RO(H_a*H_b^{M[a]}).

Its specified complete embedding into B retains a and b.
The exact half-digit splitting gives

    T = RO((H_a*H_h^{M[a]}) times Cohen_z).             (2)

Therefore, in `N=M[a,z]`, h is generic for the fixed
poset `H^{M[a]}`. This follows by commuting the independent
Cohen factor in (2). It does not replace that fixed poset
by full Hechler forcing in M[a,z].

The model W=M[r] is contained in N. Equation (1) supplies
the hypothesis of the transfer lemma with U=M[a]. It
follows that h is full Hechler generic over M[r]. Since r
is Hechler generic over M, the pair (r,h) is generic for
the ordinary full two-step iteration.

The induced Boolean map has full support. To see this,
take a first-step condition p for r and a second-step
condition `(t,f_dot[r])`, with the latter name totalized
outside p. The event `p in G_r` has positive value in
`H_a times Cohen_z`. Indeed, any required r-stem and old
lower bound can be realized by duplicating entries and
bounds in a's pairs. In each resulting M[a,z]-extension,
the common forcing R from Section 3 contains the positive
condition `(t,f_dot[r])`, and its dense H^{M[a]} suborder
has a refinement of that condition. Thus the two-step
condition has positive Boolean value in T. No nonzero
condition of the full two-step iteration is killed.

Genericity and full support give the specified complete
embedding of `RO(H_r*H_h^full)` into T with image S_0.
This proves conclusion 1. The usual two-step sweetness
theorem applies. The generic filters are determined by
their reals, so the countably many bit values of r and h
completely generate S_0.

This proof gives no assertion that z is Cohen over M[r,h].
In particular it gives no identification of S/S_0, and
does not imply that b=2h+z is Hechler generic over M[r].

## 5. The mixed core has no preterminal Boolean part

The correct canonical square consisting of the initial
H_a algebra, I, T and B gives

    T intersect I = RO(H_a).                          (3)

This is initial-prefix correctness, a permitted instance
of Brendle's Theorem 2.2(g). The initial set belongs to
the template ideal. No unrestricted correctness assertion
for arbitrary two coordinate fragments is used.

Now take a finite permutation of values at one coordinate
a(k). It is an automorphism tau of RO(H_a). Lift it through
the full later iteration and the full terminal forcing by
transporting names, leaving the later canonical generic
reals fixed. In particular it fixes b, h and z.

Let e be the Boolean value saying that the selector r
does not use a(k). Its projection to RO(H_a) is one.
Paste tau on e and the identity on its complement. This
automorphism fixes r and h, hence fixes S_0 pointwise.
If q belongs to `S_0 intersect RO(H_a)`, then

    e meet (q symmetric-difference tau(q)) = 0.

Since the expression in parentheses belongs to RO(H_a)
and e has full projection there, q=tau(q). Finite value
permutations of all coordinates act weakly homogeneously
on ordinary Hechler forcing: extend two stems to equal
length, permute one to the other, and increase the bounds.
Their invariant Boolean elements are therefore only 0
and 1. Combining this with (3) proves conclusion 2.

## 6. The old gap is filled but the new gap survives

Let `x(n)=max {r(k):k<=n}`. It dominates every M-function.
It is bounded pointwise by the preterminal function

    m(n)=max {a(j):j<=2n+1}.

For every increasing M-function f, full terminal h
eventually dominates `f composed with m composed with f`.
The retained inverse-function gap calculation therefore
makes x an interpolator of the old M-scale gap at h.
Both x and h belong to M[r,h]. This proves conclusion 3.

Now work over W=M[r]. Since r is one Hechler real over
a CH model, W satisfies CH, in particular `d^W=omega_1`.
By Section 4, h is Hechler generic over W. The retained
terminal-gap theorem constructs in W[h] an unfilled gap
G indexed by a suitably separated W-scale `(f_xi)`.

Let d be a nondecreasing majorant of the second
preterminal full Hechler real. It dominates every
function in M[a]. For each xi, the uniform bound (1)
gives a nondecreasing `F_xi in M[a]` such that

    f_xi <= F_xi pointwise.

Then d eventually dominates f_xi, and pointwise

    f_xi composed with d composed with f_xi
      <= F_xi composed with d composed with F_xi.     (4)

The function on the right is preterminal. Full h
eventually dominates it. Applying the inverse-function
calculation to the W-scale shows that d interpolates G.
The calculation only needs (4) and the domination
inequalities. It does not assume that h is Hechler
generic over M[r,d], or commute d with the selector.

Thus S_0 forces G unfilled, whereas B forces G filled
with Boolean value one. Every nonzero cone of B/S_0
fills it. Knaster gap preservation proves conclusion 4.

## 7. Consequences and remaining questions

This example excludes a mixed sweet core even though it
has no nontrivial preterminal intersection and already
contains a filler for the first old-terminal gap. Checking
only that first gap, or only the core's intersection with
I, would miss its obstruction.

Every intermediate enlargement D of S_0 for which S_0
forces D/S_0 Knaster preserves the new gap. Consequently
D forces B/D nowhere Knaster. Conversely, if an enlargement
D has B/D Knaster, D/S_0 must fill this new gap and is
nowhere Knaster. This is the persistence lemma from
`parameter_base_gap_obstructions.md` applied to G.

The original larger selector core S=<r,b> remains open
in this analysis. If S/S_0 is Knaster, the new result
immediately makes B/S nowhere Knaster. If B/S is Knaster,
then S/S_0 must instead fill G and be nowhere Knaster.
The new factorization does not decide between these cases.

The remaining repair still needs suitable capturing bases
and control of their relative Cohen quotients. This note
does not prove or refute local sweet capture for all of B,
and does not complete the consistency repair.

## Frozen source dependencies

* `selector_analysis.md`, including the uniform selection lemma:
  `A5D80F4030118B5036EE87C3639FDA3232B9AA06B5327D9776EA1039E13DE3DB`.
* the earlier terminal-gap note (not included):
  [source identifier omitted].
* `parameter_base_gap_obstructions.md`:
  `E8D66F7093ED1007A6102775F179FB105F2E616F6DE888E472B43FDFA24F668F`.

The terminal digit splitting and classical two-Hechler
sweetness are the retained standard inputs also used in
those sources and the compact-support successor theorem.
