# Caliber tails preserve a Luzin obstruction to the repair

19 October 2026. Author derivation only. No separate review or
formal verification. This is an obstruction to a proposed class
of constructions, not to the consistency result itself.

The caliber successor theorem cannot supply all the remaining
steps after a full Hechler stage. A forcing of caliber omega_1
preserves every old Luzin set. Preservation of a fixed Luzin set
also survives the complete dense direct limits used in finite-
support iterations. Consequently an arbitrary finite-support
iteration of forced caliber-omega_1 successors preserves the
Luzin set produced by that Hechler stage.

The surviving set is coded by an omega_1-sequence and lacks the
Baire property in the intended HOD inner model. Thus this tail
cannot complete the repair, even though the earlier cover
preservation theorems apply to its individual successors.

## 1. Fixed Luzin sets and closed names

Work in a ZFC model N. Let L subset 2^omega be a Luzin set of
size omega_1: its intersection with every meager set is countable.
All forcing algebras below are complete and ccc. To preserve L
as a Luzin set, it suffices to ensure that every new closed
nowhere-dense set meets L countably. Every meager set has a
countable closed nowhere-dense cover, and the ccc preserves
omega_1 and the uncountability of L.

Let B be any forcing algebra and let F be a B-name forced to
be closed nowhere dense. Represent F by its tree T on 2^{<omega}.
For a positive q in B define the ground tree

    T_q={s:q<=||s belongs to T||_B},
    Z_q=[T_q].                                        (1)

It need not be pruned. The following facts suffice:

    q forces Z_q subset F;
    if q forces an old x into F, then x belongs to Z_q;
    Z_q is an N-old closed nowhere-dense set.           (2)

The first two follow by testing all finite prefixes. For the
last, an old cylinder inside Z_q would be forced by q to lie
inside F, contradicting the nowhere-density assertion. All
inclusions are between full codes, including their new points.

## 2. Caliber omega_1 preserves L

Suppose B has caliber omega_1: every uncountable family of
positive conditions has an uncountable subfamily with one
common positive lower bound. This is the common-extension
property, not merely finite or pairwise compatibility.

If a condition p forced F to contain uncountably many points
of L, there would be uncountably many distinct old x_alpha in L
with membership witnesses p_alpha<=p. Caliber gives an old
uncountable index set A and one q<=p_alpha for every alpha in A.
Repeated conditions cause no difficulty: an uncountably repeated
condition is already a common bound; otherwise use distinct ones.

By (2), all x_alpha for alpha in A belong to the old closed
nowhere-dense Z_q. This contradicts the Luzin property in N.
Therefore B preserves L. In particular it cannot put all old
reals, or even L itself, into a meager set.

## 3. Preservation at countable dense unions

**Lemma.** Suppose B has complete subalgebras A_n, n<omega,
whose positive union is forcing-dense, and each A_n preserves
L as a Luzin set. Then B preserves L. The A_n need not be nested.

Suppose otherwise. Choose a B-name F forced closed nowhere
dense, and p>0 forcing L intersect F uncountable. If necessary,
totalize the name to the empty closed set off p so that its
closed nowhere-density assertion holds everywhere.

Choose witnesses q_alpha<=p for uncountably many distinct old
x_alpha in L. By density, choose the witnesses in the union
of the A_n. One A_n contains uncountably many of them. Retain
that indexed family and write A=A_n.

For b in B let

    floor_A(b)=join {a in A:a<=b}=not pi_A(not b),

where pi_A is the least A-element above b. Define an A-name
for a tree T_A by

    ||s belongs to T_A||_A=floor_A(||s belongs to T||_B),
    F_A=[T_A].                                        (3)

This uses the lower Boolean approximation. It is different
from the upper projection used for possible-output hulls in
the compact-cover theorem. Monotonicity makes T_A a tree;
dead ends are allowed. Its full body is closed, and B forces
F_A subset F because every displayed Boolean value is below
the corresponding value for T.

Moreover A forces F_A nowhere dense. If an A-condition forced
a cylinder into F_A, that coded inclusion would persist in B
and put the same cylinder inside F, a contradiction. For each
retained witness q_alpha in A, its assertion x_alpha in F
implies

    q_alpha<=floor_A(||x_alpha restricted to k in T||_B)
    for every k.

Thus q_alpha forces x_alpha in F_A already in A.

Enumerate the retained indices in order type omega_1 and form
their tail joins w_xi in A. All are positive and decreasing.
The ccc makes the sequence eventually constant at a positive
v: otherwise uncountably many strict drops give disjoint
positive differences. Completeness of A in B gives v<=p.

An A-generic containing v includes witnesses from every tail,
by meeting maximal antichains refining those joins. It therefore
contains witnesses for uncountably many distinct x_alpha.
Consequently v forces L intersect F_A uncountable in the
A-extension. This contradicts preservation by A and proves
the lemma.

No Knaster quotient or caliber assumption is used in this
limit lemma. It only uses the stated Luzin preservation,
complete inclusions, ccc, and forcing-density of the union.

## 4. All finite-support limit stages

For a limit of uncountable cofinality, let B be the completion
of a forcing-dense increasing union of complete ccc B_alpha.
Every closed-set name has its tree code in one B_alpha.
Indeed, each of its countably many Boolean values is a
countable join of conditions from the dense union. The ccc
makes these antichains countable, and uncountable cofinality
bounds all their stages. Completeness computes their joins
at the chosen stage.

If F is forced nowhere dense in B, its captured closed code
is also forced nowhere dense at that stage: an interior
cylinder there would remain one later. If B_alpha preserves
L, it forces L intersect F countable. This intersection does
not gain points later, since L is the fixed old set of reals
and membership in the closed code is absolute. Its countability
therefore persists.

At countable cofinality apply Section 3 to a cofinal sequence
of complete initial stages. This case does not assume that
the new closed-set code is captured at a bounded stage.

It follows by induction that a finite-support iteration of
ccc forcings, each forced to preserve this fixed L as a Luzin
set, preserves L at its final stage, for any set-sized length.
Successors are composition, and the preceding arguments cover
both kinds of limit. In particular:

    every finite-support iteration of forced
    caliber-omega_1 successors preserves L.            (4)

The final algebra need not itself have caliber omega_1.
The proof of (4) does not assume that stronger assertion.

## 5. The Hechler stage supplies the obstruction

One full ordinary Hechler step produces an omega_1-sized
Luzin set, with no CH hypothesis. The primary input is
[Brendle--Judah--Shelah, Combinatorial properties of Hechler
forcing, the remark following Main Theorem 2.1, printed p.6](https://arxiv.org/pdf/math/9211202).
An old almost-disjoint family of size omega_1 gives the
stated family of reals. The introduction and the end of
Section 1 include ordinary Hechler forcing in this scope.

The source uses Baire space. Identify it with a dense G_delta
subset of Cantor space by the usual unary homeomorphism allowing
zero-length runs. Meager sets restrict to meager sets in that
dense subspace, so the image is a Luzin set of the same size.

Now work in the model N immediately after this Hechler step.
Any tail as in (4) preserves this L. In particular, such a
tail cannot provide a meager cover of all reals of N. This
is stronger than observing that a second full Hechler step
fails caliber: replacing it by some other caliber forcing,
or by an arbitrarily long finite-support iteration of these
forcings, still cannot meet that category-cover requirement.

## 6. The obstruction belongs to the intended inner model

Let W be the final ZFC extension after such a tail, and put
S=({}^{omega_1}Ord)^W and H=HOD(S), with the convention used
in `good_cohen_definability_reduction.md`.

The omega_1-enumeration of L can be coded by one member of S,
using a fixed bijection omega_1 times omega -> omega_1. Hence
L belongs to H. Every real, and therefore every Borel code,
also belongs to H by the same coding principle.

In W, L has no Baire property. It is not meager, because it
is uncountable and Luzin. If it had the Baire property, a
comeager subset of some nonempty open set would lie in L.
Such a comeager set contains a nowhere-dense perfect set:
use a binary fusion of cylinders avoiding a closed nowhere-
dense cover of its complement and leaving gaps at each step.
That perfect set would be an uncountable meager subset of L,
contradicting the Luzin property.

A Baire-property witness for L inside H would supply an open
code and a countable nowhere-dense cover of the symmetric
difference. These real codes and their interpretations agree
with W, giving a witness there as well. Thus L also has no
Baire property in H.

Therefore a full Hechler stage followed only by successors
of the type in (4) cannot yield the target inner model.

## 7. Cohen amalgamation with caliber attachment algebras

There is a useful extension to the corresponding homogeneity
construction. If B has caliber omega_1 and C is a specified
complete countably dense subalgebra, then

    C forces B/C has caliber omega_1.                  (5)

To verify (5), work below a C-condition forcing an uncountable
indexed quotient family. Refine its members to surviving old
B-elements and decide each on a condition from a countable
dense subset of C. Uncountably many decisions use one common
C-condition t. If b_alpha is its decided value, t<=pi_C(b_alpha),
so b_alpha meet t is positive. Caliber in B gives a positive
b below uncountably many of these meets. Its projection
pi_C(b)>0 is below t and forces b to survive in the quotient
as a common bound of the corresponding uncountable family.
This works below every proposed counterexample condition.

A fixed caliber poset remains caliber after ccc forcing.
For a name for an uncountable family of its old conditions,
choose ground decision conditions. Apply ground caliber to
their decided values, and use the ccc tail-join argument on
the corresponding decisions to force that uncountably many
of them occur. Their old common bound still works. Starting
below any proposed failure proves the assertion.

Consequently, in a canonical amalgam B_old *_C A_new with
a complete Cohen edge and a caliber attachment algebra A_new,
the quotient over B_old is forced caliber. In the C-extension
it is the fixed quotient A_new/C, which has caliber by (5);
the remaining old-side ccc forcing preserves that property.

Thus arbitrary canonical finite-support towers of such
attachments preserve any Luzin set already preserved by their
initial algebra. Restricting the homogeneity attachments to
caliber algebras does not remove the obstruction in Section 6.

## 8. Scope for the active repair

The earlier caliber theorem preserves MC and CC at successors.
The present result shows why that sufficient hypothesis cannot
serve as the sole successor class in the intended repair after
a Hechler stage. The construction must include operations that
destroy these intermediate Luzin obstructions while retaining
the needed quotient control.

This does not refute MC preservation by full Hechler forcing,
general Cohen amalgamation preservation, or Shelah's consistency
claim. Full Hechler successors can destroy old Luzin sets and
fall outside the prohibited class. Those difficult operations
remain available, and their required preservation remains open.

## Related frozen local inputs

All preservation arguments used here are written out above.
The relation to the current strategy uses these unchanged notes:

* `closed_cover_successor_transfer_and_caliber_boundary.md`:
  `BD399842AB88D201C33D8AB0B2614EEB7F356F57C498290CA14410BD37777991`.
* `compact_cover_preservation_at_direct_limits.md`:
  `C8A4E7F176C1CB0E72D4F64B93BC8328DA974BBE0038238AB2FDF8BA4B9CF242`.
* `cohen_reservoir_preserves_graph_cover.md`, earlier parameter-
  coded Luzin obstruction:
  `7437EF2F6436DADF42EE2F1D51FFF1FF4712017BB8B1D59AE53AECD4C5A7CD52`.
