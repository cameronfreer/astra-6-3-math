# Gap obstructions to enlarging the parameter base

18 October 2026. New deductions from the retained terminal-gap
theorem. Author check only; no separate review or formal
verification. No claim of publication priority is made.

The positive theorem for every absolute single-Cohen factor of
`RO(P_omega1*H_full)` does not extend to relative Cohen factors
over arbitrary countably generated sweet parameter bases. There
is an explicit counterexample inside that same algebra under CH.
The same gap argument classifies the canonical coordinate
subiterations of `P_omega1` with Knaster remainders.

These conclusions restrict base selection in the consistency
repair. They do not refute local sweet capture for the whole
algebra, and they do not settle Shelah's consistency statement.

## Conventions and retained inputs

All algebras and embeddings are specified in the ground model M.
Write `A <=_c B` for complete inclusion. A quotient is nowhere
Knaster when none of its nonzero cones is Knaster. Unless stated
otherwise, assume `M |= ZFC+CH`.

`P_theta` is the finite-support iteration of ordinary full Hechler
forcing, recomputed in the entire preceding model at every step.
In a coordinate fragment, full Hechler is instead computed in
that fragment's preceding model. Its natural complete embedding
into the full iteration retains the indicated generic reals.

The following inputs are used.

1. If `W |= d=omega_1`, `R` is ccc and forces a real dominating
   all W-functions, and h is the full terminal Hechler real, then
   `W[h]` has an unfilled `(omega_1,omega_1)`-gap `G_h`. Every
   cone of `(R*H_h^full)/H_h^W` fills it. This is Sections 2--4 of
   the retained terminal-gap proof. Knaster forcing preserves
   these gaps, as proved there directly.
2. The actual splitting `b=2h+z` gives
   `H_b^W = H_h^W times Cohen_z` up to the specified completion
   isomorphism. It holds in every model W. The even-bound dense
   suborder proves it and preserves both named real coordinates.
3. Canonical full Hechler coordinate fragments embed completely.
   This uses Brendle's Theorem 2.2(e) and the classical example
   on printed page 11 of
   [Templates and iterations: Luminy 2002 lecture notes](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1423-1.pdf).
   No unrestricted intersection-correctness assertion is used:
   the additional restriction in Theorem 2.2(g) is retained.
4. Full finite-support Hechler iterations, and their canonical
   initial-segment tails, are Knaster. Under CH, every countable
   such iteration preserves CH.

Input source pins appear at the end. The conclusions below are
deductions from these inputs, not statements attributed to
Brendle's paper.

## 1. Persistence of the obstruction under Knaster enlargement

**Lemma.** Let `A <=_c D <=_c B` be ccc complete Boolean algebras.
Suppose A forces that G is an unfilled `(omega_1,omega_1)`-gap,
and B forces that G has an interpolator. If A forces `D/A` is
Knaster, then D forces `B/D` is nowhere Knaster.

**Proof.** In every A-extension, forcing with `D/A` preserves
the unfilled gap. In the resulting D-extension, the top
condition of `B/D` forces an interpolator, since the top
condition of B already did. Thus every nonzero quotient cone
fills this same unfilled gap. No such cone can be Knaster. The
complete inclusions justify the two factorizations; no
intersection or product description of the embeddings is
required. All algebras are ccc, so the gap retains its length.

There is also a necessary condition in the other direction. If
`A <=_c S <=_c B` and S forces `B/S` is Knaster, then S must
already force G filled. Otherwise, below a nonzero S-condition
forcing G unfilled, the Knaster quotient would both preserve
and fill G. Consequently A forces `S/A` is nowhere Knaster.

This second statement does not say that S cannot be sweet:
sweetness of a total algebra does not make its quotients by
arbitrary complete subalgebras Knaster.

## 2. An actual relative Cohen counterexample

Put

    I = RO(P_omega1),
    B = RO(P_omega1*H_b^full).

In the terminal extension define

    h(n) = floor(b(n)/2),
    z(n) = b(n) mod 2.

The exact splitting over the entire I-model gives, preserving I,

    B = RO((P_omega1*H_h^full) times Cohen_z).          (1)

Inside B take the specified ground-terminal subalgebras

    A = RO(H_h^M),
    E = RO(H_b^M).

The splitting over M identifies

    E = RO(H_h^M times Cohen_z),
    A <=_c E <=_c B.                                  (2)

In particular, A is classically sweet and countably completely
generated, and

    A forces E/A is single-Cohen forcing.             (3)

The word single-Cohen in (3) has full support: the actual parity
real z is Cohen over M[h], and every finite binary pattern is
possible. We have not substituted an atomic/Cohen lottery.

Apply the retained terminal-gap theorem to `P_omega1*H_h^full`
over `H_h^M`. Its hypotheses hold because CH implies
`d^M=omega_1` and `P_omega1` forces a real dominating all
M-functions. We obtain a gap `G_h` which is unfilled in M[h]
and filled by every generic extension for `P_omega1*H_h^full`.
The additional independent Cohen coordinate in (1) does not
remove an interpolator. Thus B forces `G_h` filled.

By (2)--(3), `E/A` is Knaster and preserves the gap. The lemma
now proves

    E forces B/E is nowhere Knaster.                 (4)

In fact, for every specified complete intermediate `E'` with

    A <=_c E' <=_c B
    and A forces E'/A is Knaster,

the same proof gives

    E' forces B/E' is nowhere Knaster.                (5)

Thus *every* relative single-Cohen endpoint over this A fails
the desired quotient conclusion. The concrete endpoint E
shows that this is not a vacuous assertion.

There is no conflict with the positive mixed quotient theorem.
The algebra E is an old Hechler algebra, not an absolute
single-Cohen algebra over M: its real h dominates M. In
contrast, the absolute Cohen algebra generated by z, and every
other absolute single-Cohen factor of B, has a Knaster quotient
by the earlier theorem. The base in the relative assertion is
therefore a substantive hypothesis.

Nor does this contradict the relative-prefix theorem. A is
generated by a terminal half-real; it is not a canonical
initial algebra `RO(P_alpha)`.

## 3. Which canonical coordinate fragments have good quotients?

Let `B_0=RO(P_omega1)`. For `J subseteq omega_1` in M, let
`A_J` be the completion of the canonical full Hechler
subiteration on J, with its natural complete embedding in
`B_0`. An initial segment includes the empty segment and all
of `omega_1`.

**Theorem under CH.**

    A_J forces B_0/A_J Knaster
    if and only if J is an initial segment.

For every J which is not an initial segment,

    A_J forces B_0/A_J nowhere Knaster.               (6)

**Proof.** For an initial segment J, the quotient is the
remaining full iteration, hence Knaster.

Suppose J is not an initial segment. Set

    xi = min(omega_1 minus J),
    eta = min { j in J : j > xi }.

The latter minimum exists precisely because J is not an
initial segment. We have `J intersect eta = xi`. The initial
part of the fragment through its coordinate eta is therefore
the specified algebra

    T = RO(P_xi*H_(d_eta)^{M[P_xi]}).                  (7)

Work first in `W=M[P_xi]`. Because xi is countable, W still
satisfies CH. The ambient interval `R=P_eta/P_xi` contains the
omitted Hechler step at xi and forces a real dominating all
W-functions. At eta the ambient iteration uses full Hechler
over `W[R]`. The gap theorem gives a `W[d_eta]`-coded unfilled
gap G, which `P_(eta+1)/T` fills on every cone.

The algebra T is a canonical initial segment of the *fragment*
`A_J`. Thus T forces `A_J/T` is its own remaining full
Hechler iteration and is Knaster. This preserves G, however
many later coordinates J contains. Meanwhile `B_0` contains
`P_(eta+1)` completely and forces G filled. Apply the lemma
to `T <=_c A_J <=_c B_0` to obtain (6).

The argument uses only nested complete inclusions after T.
It does not identify the ambient quotient with a product of
the omitted and retained coordinates. In particular it also
applies to cofinal J of size `omega_1`.

## 4. Consequence for the consistency repair

The fixed-base homogeneity construction can use the canonical
initial algebras for which all relative Cohen endpoints are
known to be good. It cannot replace them with arbitrary sweet,
countably generated bases: Section 2 supplies an actual
counterexample in the original mixed algebra. Section 3 also
rules out repairing a canonical noninitial coordinate base by
continuing its own full Hechler subiteration, even cofinally.

These are restrictions on proposed proof steps. Local sweet
capture for B would ask for a larger sweet S containing a
given countable family with `B/S` Knaster. When the family
generates A from Section 2, the lemma requires `S/A` to fill
`G_h` and be nowhere Knaster. It does not exclude such an S.
Existence of suitable mixed cores of this kind remains open.

The outstanding issue is still a preserved supply of bases
capturing later `omega_1`-sequence parameters, together with
enough good relative Cohen values over those bases. The full
consistency repair is not proved or disproved here.

## Frozen input versions

* the earlier terminal-gap note (not included):
  [source identifier omitted].
* `terminal_cohen_core_coverage_obstruction.md`:
  `59D046D44C014AC78568E9293DDCEC4D539ACDF7317383F574D89F54B4F4450B`.
* `sweet_base_borel_reader_knaster_transfer.md`:
  `BCD45E4CCC602D9374F7C7CEE1367AEFAF4813671632B3B50D9498EF0DC64460`.
* `mixed_quotient_relative_prefix_homogeneity.md`:
  `BA430FB9E0B263F8CDB856B3DBE2C001D1D4ADDFD67512F3C9F3CAF691355ED2`.
