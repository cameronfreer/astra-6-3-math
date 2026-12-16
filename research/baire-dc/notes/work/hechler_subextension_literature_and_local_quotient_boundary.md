# Hechler subextensions and the local mixed-quotient boundary

18 October 2026. Author-complete; submitted for independent review.

The literature does not supply the missing specified-factor Knaster
theorem. Its ZFC Cohen-subreal theorem is weaker than the conditional
countable-density hypothesis already proved sufficient in this project.
This note records the exact distinction, a cone-local version of that
existing sufficient condition, and the verified cardinal-invariant input
for the caliber method. No new counterexample to the actual quotient
property is claimed.

## What the primary sources establish

Page numbers here are printed page numbers.

In [Palumbo's 2013 thesis, *Hechler forcing and its relatives*](https://escholarship.org/content/qt41f4123s/qt41f4123s_noSplash_f1de35921e305ecdfd4d155fbc6c17f1.pdf):

* Theorem 6.1, p.30, assumes a proper class of Woodin cardinals.
  For a new real x in a standard or tree Hechler extension, either
  V[x] contains a V-dominating real or V[x] is a Cohen extension.
* Lemma 6.2, pp.31–32, represents a real-generated ccc intermediate
  extension by an idealized forcing. Theorem 6.3, p.32, uses a
  universally Baire ccc ideal and preservation of nonmeagerness of
  the old reals to obtain Cohen forcing. Universal Baireness is the
  additional regularity used in the Section 6 argument.
* Theorem 8.1, p.37, says every nontrivial tree-Hechler subextension
  contains a Cohen real. The standard-Hechler reduction is on
  pp.36–37; the ZFC proof is on pp.39–43. It produces a Cohen
  decoding inside the intermediate extension, without a
  specified-factor quotient conclusion.

The earlier [Brendle–Löwe preprint, p.8](https://eprints.illc.uva.nl/id/eprint/343/1/PP-2009-13.text.pdf)
states the subextension dichotomy as Conjecture 14. Its Corollary 13
is instead a dichotomy for an individual function: dominating or
not eventually different. The ordinary-Hechler version of the latter
is [Palumbo, *Unbounded and dominating reals in Hechler extensions*,
Corollary 15, p.13](https://arxiv.org/pdf/1201.2932).
These are different statements. No later ZFC proof of the
subextension dichotomy was identified in this bounded search.

## The conditional-density theorem was already available

Let

    I=RO(P_omega1), B=RO(P_omega1*H_full), C=C_c<=B,

where c is full-support Cohen over the original ground M and every
Hechler step is full. Put J=<I,C>_B, with complete generation.
The retained 17 October theorem already proves

    I forces J/I countably forcing-dense
        ==> C forces B/C Knaster.                         (1)

It includes atomic/Cohen mixtures. It also covers every Cohen
factor inside <I,e> when e is Cohen over the entire preterminal
model. Thus this literature check is not a new proof of (1).
Countable complete generation is not countable forcing density.

Here is the exact local form useful in excluding a candidate.
For v>0 in B set a=pi_I(v), p=pi_C(v), and take the complete images

    I_v={i meet v:i in I} <= B|v,
    C_v={z meet v:z in C} <= B|v,
    J_v=<I_v,C_v>_(B|v).                                  (2)

The maps identify I_v with I|a and C_v with C|p. In particular C_v
is a Cohen algebra, even if v does not belong to C.

**Local criterion.** If

    I_v forces J_v/I_v countably forcing-dense,            (3)

then

    p forces (B/C)|[v] Knaster.                           (4)

**Proof.** Write J_v as (I|a)*Q, where Q has a countable dense
presentation named over I|a. Capture a, the countable relation
presenting Q, and countably many antichains presenting a dense
C_v-subalgebra in one countable initial stage P_delta. This is the
same hereditary support capture as in (1); the antichains are now
taken in the displayed presentation of J_v. It gives a complete
short core

    C_v <= S=RO((P_delta|a)*Q) <= J_v.

The short core is sweet, allowing a countable lottery of atoms and
Cohen components for Q. Its C_v quotient is sigma-linked by the
retained countable-stage Cohen-quotient theorem. Equivalently one
may use the complement-branch gluing from the preterminal-value
localization theorem to apply that theorem to a full Cohen algebra
before restricting to a. The remaining fixed full-Hechler tail
commutes with Q, because Q is already a P_delta-name. It remains
Knaster after the countable forcing. Consequently J_v/C_v is
Knaster.

In the I_v extension, (B|v)/I_v is a nonzero Boolean cone of full
Hechler forcing, and J_v/I_v is a countably dense complete
subalgebra of it. A Boolean Hechler cone has a countable maximal
antichain of actual Hechler conditions. Each actual cone is
isomorphic to full Hechler after normalizing its bound, deleting
its finite stem, and subtracting the old tail bound. Thus the
Boolean cone has a sweet presentation as a countable lottery.
On the atomic part of J_v/I_v its remaining forcing is a sweet
cone; on the atomless part use the Cohen-quotient theorem.
It follows that J_v forces (B|v)/J_v Knaster. The two-step
factorization over C_v proves (4). QED.

This proof permits arbitrary preterminal names for the Boolean
cone and terminal bounds. It does not reorder dependent Hechler
coordinates or regard an old Boolean completion as closed under
new joins.

## A necessary local condition for a bad factor

Call v a nowhere-Knaster quotient cone when

    pi_C(v) forces that no positive cone of (B/C)|[v]
    is Knaster.                                          (5)

If C forces a failure of Knaster on a positive Cohen condition,
one can localize to such a v. In the quotient take the complement
of the join of its Knaster cones. The join itself is Knaster:
ccc reduces it to a countable join, and an uncountable family
has uncountably many positive restrictions to one of those
cones. If the complement were zero the whole quotient would be
Knaster. Standard two-step factorization represents a positive
condition in the complement by an element of B.

For a v satisfying (5), every 0<w<=v fails (3), and no positive
w<=v can force c equal to any preterminal real name. The first
assertion is (4). The second is the retained preterminal-value
localization theorem, which supplies a sigma-linked quotient on
each equality cone.

There is also an internal formulation of the first assertion.
For any such w, let I_w,J_w be as in (2). Then I_w forces that
J_w/I_w has no nonzero countably dense cone. Otherwise strengthen
in I_w, choose a named positive countably dense cone, and represent
it by j>0 in J_w. The image of I_w below j is I|pi_I(j), and the
image of J_w below j is exactly J_j: both descriptions use the
same initial and c-bit generators. Its relative quotient is the
chosen countably dense cone, so the local criterion contradicts
(5). In particular these relative quotients are atomless.

Thus an actual nowhere-Knaster candidate must be preterminal-new and
remain outside the conditional countable-density class on every
positive localization. This is a necessary condition, not a
characterization of bad factors.

## Why a Cohen subreal does not finish the proof

Work in N=M[G_I]. If c is N-new, the ZFC result above supplies
some e in N[c] that is Cohen over N. After localizing and choosing
names, this gives complete intermediate algebras

    I <= F=<I,e> <= J=<I,c> <= B,
    I forces F/I Cohen.                                  (6)

The decoding of e may use N parameters. Nothing here places e
in M[c] or gives a complete Cohen subalgebra C_e inside the
specified original C_c. Even when such an inclusion happens to
hold, a further quotient of a Knaster algebra need not be Knaster.

Internally, Hechler/F is sigma-linked by sweetness. This controls
the quotient at F. The step from F to J, and the interaction of
J with C_c over M, are still unproved. Equation (6) cannot replace
the countable-density hypothesis on J/I in (1) or (3).

The existing sparse mixed factor makes this distinction concrete:
it has a good specified quotient but satisfies N[c]=N[b]. Thus
its conditional algebra is full Hechler, contains Cohen factors,
and adds a dominating real. The continuous-unary theorem gives
further good examples on the dominating-subextension side.
Containing a dominating real is therefore not evidence of a bad
specified Cohen quotient. Section 6's large-cardinal dichotomy
would at most classify the residual candidates; it would not
settle that branch, and its extra assumptions cannot be inserted
into the intended Con(ZF) repair.

## The value of b after one ordinary Hechler step

[Brendle–Judah–Shelah, *Combinatorial properties of Hechler forcing*,
Main Theorem 2.1, p.6](https://arxiv.org/pdf/math/9211202)
gives the following: an old almost-disjoint family A of size omega_1
produces reals tau_A(b) such that each new real is eventually
different from at most countably many of them. If one function g
eventually bounded all these reals, g+1 would be eventually
different from all of them. Hence they form an unbounded family,
so b=omega_1 in the extension. The ordinary-Hechler scope is
explicit in the introduction, p.2, and the classical variant at
the end of Section 1, pp.4–5. Theorem 2.5, p.11, records the
associated category values.

[Palumbo's article, p.12](https://arxiv.org/pdf/1201.2932)
also explicitly states b=omega_1 in the standard Hechler extension,
citing that paper. No CH assumption is needed.

This verifies the external input in the new caliber-base theorem.
It limits that sufficient extraction method; it does not refute
Knaster quotients at later Hechler stages.

## Retained local inputs

* `../outputs/mixed_cohen_factors_2026-10-17.md`:
  `3DEBA963A5B50E8E366509381EEF71F8219613CD4C2E6BF0FDE4669080A240E5`.
  Existing global conditional-countable-density proof and sparse
  mixed example. The local criterion above supplies its cone form.
* `preterminal_value_cohen_repair_obstruction.md`:
  `A5B166016A238985E5A3A3E8D8290FBBCCE388CBB241911D8A860E457E0620D4`;
  audit `7DED559B28256E8BE13B496E7A638F251C164AC4D863D0F6A7C6BBFCC1A299A6`.
* `audit_countable_hechler_sweetness.md`:
  `3726C97C3E429373B8A77C080B677BF1DE1E270E114F6DE20AEABD1B3ECCD990`.
* `compact_unary_reader_scope_obstruction.md`:
  `4BE4698E0447C9DB5A669106D328B126AD41703799226D4A2786110C134054CD`.

The unresolved task is still the specified mixed Cohen quotient,
including its relative-base use in the consistency construction.
