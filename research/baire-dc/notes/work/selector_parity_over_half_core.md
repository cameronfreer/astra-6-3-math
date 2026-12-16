# The terminal parity over the mixed half-core

18 October 2026. Author derivation only. The genericity and
atomlessness conclusions are in ZFC. CH is needed only for
the gap application recalled at the end.

The extra parity in the larger selector core is new on every
cone, but it is not Cohen over the selector and half-real
model. An explicit meager F_sigma set in that model contains
the parity. This rules out a factorization using that parity
as an independent Cohen coordinate. It does not rule out a
different Cohen generator for the quotient.

## 1. The actual small envelope

Work in a ZFC ground model M and the specified algebra

    T = RO(H_a*H_b^full)
      = RO((H_a*H_h^full) times Cohen_z),

where `b=2h+z` is the exact half-digit splitting. Define

    r(n)=a(2n)     if z(n)=1,
         a(2n+1)   if z(n)=0,
    u(n)=a(2n+1)   if z(n)=1,
         a(2n)     if z(n)=0,

and put

    W=M[r], U=M[a],
    S_0=<r,h>_complete,
    S=<r,b>_complete=<r,h,z>_complete.

The preceding half-core proof gives that r is Hechler
generic over M, h is full Hechler generic over W, and
S_0 is the specified complete two-Hechler algebra. All
names and embeddings here are the actual ones in T.

## 2. The selector and parity are initially independent

**Lemma.** The specified pair (r,z) is generic for
`H^M times Cohen` over M, with full support. In particular
z is Cohen over W.

**Proof.** Before adjoining h, factor the product as
`Cohen_z*H_a^M`, keeping the Hechler poset fixed after z.
In M[z], use its dense suborder with even-length stems
and bounds satisfying `f(2n)=f(2n+1)` for every n.
Extending a stem to even length and increasing each
pair of bounds to their maximum proves density.

On this suborder interchange the entries of the nth
stem pair exactly when z(n)=0. Leave the paired bound
unchanged. This is an involutive order automorphism
of the fixed poset. It uses only finite portions of z
on each stem and introduces no new bound functions.
The transformed Hechler real is the interleaving of
r and u. The standard even/odd factorization of one
ordinary Hechler real gives the product of two fixed
ground Hechler posets. Thus the transformed iteration
is `Cohen_z*(H_r^M times H_u^M)`, with z retained.
Project to its r and z factors. This proves the
specified complete product and full support.

This assertion uses z's independent Cohen genericity
over M[a]. It does not say that every arbitrary
sequence of pair swaps produces a Hechler generic.

## 3. A Cohen escape function which h bounds

Let `epsilon(n)=r(n) mod 2` and put

    c(n)=z(n) XOR epsilon(n).

Translation by epsilon is a Cohen automorphism in W,
so c is Cohen over W. Define

    g_c(n)=min {k>=n : c(k)=0}.

This function is total and unbounded over W. For any
W-function f and any N, a finite Cohen condition can
be extended to put ones on `[n,max(n,f(n))]` for some
n>=N beyond its stem, followed by a zero. This forces
`g_c(n)>f(n)`. The corresponding dense requirements
for all N show that f does not eventually bound g_c.

However, in U define the infinite set

    D(a)={k : a(2k) is odd and a(2k+1) is even}

and its next-point function

    F_a(n)=min(D(a) minus n).

Here `D(a) minus n` means its members at least n.
Hechler genericity makes D(a) unbounded: beyond any
stem, entries with the required parities can be
chosen above the old bounds. At every k in D(a),
the selection rule gives `epsilon(k)=z(k)`, whatever
the value of z(k). Hence c(k)=0 and

    g_c(n) <= F_a(n) for every n.                     (1)

Full h over U eventually dominates F_a. Consequently

    g_c <=* h.                                       (2)

Thus W[z] has a W-unbounded real which h bounds.
This is compatible with h being Hechler generic over
W. It is incompatible with z being Cohen over W[h]:
in that case c would be Cohen over W[h], and the same
dense-set argument would make g_c unbounded over
W[h], contradicting (2).

## 4. An explicit meager set containing z

For each integer N define, in W[h],

    Z_N={w in 2^omega : for every n>=N there exists
                       k in [n,h(n)] with w(k)=epsilon(k)}.

Each Z_N is closed, since each requirement on a fixed
n concerns finitely many bits. It is nowhere dense.
Given a finite binary stem, choose n at least N and
beyond that stem, and extend it by putting
`w(k)=1-epsilon(k)` throughout `[n,h(n)]`. This gives
a cylinder disjoint from Z_N. If an interval is
empty, Z_N is already empty.

By (1)--(2), z belongs to some Z_N. Therefore

    Z=union over N of Z_N

is a W[h]-coded meager F_sigma set containing the
actual z. This proves non-Cohen genericity with an
explicit witness on the whole forcing, not just on
one chosen cone.

## 5. The parity is new on every cone

**Proposition.** No positive T-condition forces z equal
to an S_0-name for a real. Consequently S_0 forces
S/S_0 atomless, with z new on every nonzero cone.

**Proof.** Suppose a positive condition forces
`z=y_dot`, for an S_0-name y_dot. Refine it to a
condition in the split presentation of T with a
decided even-length a-stem, paired symmetric a-bound,
a decided h-stem and an h-bound name, and a finite
z-stem. Choose n beyond the z-stem and beyond all
pairs in the a-stem.

Let tau interchange a(2n) and a(2n+1). This is a
ground automorphism of the Hechler completion. It
fixes the chosen a-condition because its two bounds
are equal and its stem does not mention that pair.
Lift tau through full H_h by transporting bound
names, keeping h fixed. Combine it with flipping
z(n) to obtain an automorphism sigma of T.

The paired swap and parity flip leave r unchanged.
They also leave h unchanged, so sigma fixes S_0
pointwise. It sends z to the real differing from z
at n. The original condition and its image have
the same a-condition, h-stem and z-stem. Taking the
maximum of their two h-bound names gives a common
extension. Below it, both z and sigma(z) equal
y_dot, a contradiction.

If a quotient cone were atomic, it would add no
sets; on that cone z would equal some S_0-name.
The argument excludes this. The same proof also
shows S_0 is a proper intermediate algebra of S
on every nonzero cone.

## 6. Neither customary reordering is valid

The evidence is sharper than absence of a claimed
factorization. The actual h is not generic over W[z]
for either of the following posets.

**The fixed old H^W.** In W[z], for every N the old
Hechler conditions whose stems witness
`h(n)<g_c(n)` for some n>=N form a dense open set.
Given an old condition (s,f), use g_c's unboundedness
over W to choose such n beyond the stem with
`g_c(n)>f(n)`, and append the value f(n) there.
Equation (2) makes the actual h fail one of these
dense sets. Thus it is not a generic for fixed H^W
over W[z].

**Full H^{W[z]}.** The raw parity z is Cohen over
M[a,h], by the original split presentation of T.
Its next-zero function g_z is therefore unbounded
over M[a,h], and in particular is not eventually
bounded by h. But g_z belongs to W[z]. Thus h does
not dominate all W[z]-functions and cannot be full
Hechler generic over W[z].

These failures concern the named real h and the
specified embeddings. They do not exclude abstract
forcing equivalences using different generators.

## 7. Consequence for the pending gap argument

Under CH, the earlier half-core proof supplies an
unfilled gap G in W[h] which a later preterminal
Hechler real fills in the long ambient algebra B.
The current result does not decide whether adding
z to W[h] already fills G.

The quotient S/S_0 is atomless, and its displayed
generator z is not Cohen over S_0. Neither assertion
decides Knasterness or whether another real makes
S/S_0 forcing-equivalent to Cohen forcing. If S/S_0
is Knaster, G survives there and B/S is nowhere
Knaster. If B/S is Knaster, then S/S_0 must fill G
and be nowhere Knaster.

The larger selector core therefore remains a live
question, with both simple reorderings now excluded
by explicit witnesses. The full consistency repair
remains unresolved.

## Frozen dependencies

* `selector_half_core_gap_relocation.md`:
  `8E12D73385941F153EB3862E0B8FD743DC463B64CD1E8D8F077A1DB606E24741`.
* `selector_analysis.md`:
  `A5D80F4030118B5036EE87C3639FDA3232B9AA06B5327D9776EA1039E13DE3DB`.

The exact digit splitting is the retained even-bound
isomorphism for ordinary Hechler forcing. No new
minimality or classification theorem is assumed.
