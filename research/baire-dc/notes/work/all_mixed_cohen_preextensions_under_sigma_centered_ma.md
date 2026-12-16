# All mixed endpoints for Cohen preextensions under a forcing axiom

2 November 2026. Author derivation and author check only. No independent
review or formal verification. The full repair of Shelah's result remains
open. Earlier completed notes are unchanged.

Under MA_(omega_1)(sigma-centered), the mixed Cohen-factor question has a
positive answer for a Cohen preextension of any size followed by one full
ordinary Hechler step. The endpoint can be arbitrary. The proof first
handles countably many Cohen coordinates by caliber, then uses countable
support and the retained old-Hechler quotient theorem for the remaining
coordinates. The conclusion is precaliber omega_1, stronger than Knaster.

## 1. Statement with the specified terminal real

Work in a transitive ZFC ground W satisfying

    MA_(omega_1)(sigma-centered).                          (1)

Let I be any ground set, and put

    C_I = Fn(I,2,<omega),
    B_I = RO(C_I * H_full),
    A = RO(H^W) <=_c B_I.                                 (2)

The second iterand is full ordinary Hechler forcing computed in the
entire C_I-extension. The embedding of A keeps the same terminal real d.
It is the specified old/full Hechler embedding, not an abstract change
of the generic coordinates. Using I=kappa times omega gives kappa Cohen
reals. Finite or empty I causes no exception.

**Theorem.** Every countably completely generated complete subalgebra
F of B_I satisfies

    F forces B_I/G_F has precaliber omega_1.                (3)

Here countable complete generation means generation by a countable set
under complete Boolean operations; it does not mean countable density.

In particular, let c be any B_I-name such that

    F = <A,c>_complete

is the specified relative Cohen extension of A. Then (3) holds for this
exact F. No fresh-reader form, continuity assumption, or restriction on
which preterminal coordinates c uses is required.

For countable I there is a stronger conclusion: B_I has indexed caliber
(omega_1,omega_1), and every complete quotient of B_I has that caliber,
without any countable-generation restriction on its factor.

Precaliber means an uncountable subfamily whose every finite subfamily
has a common extension. Indexed caliber (omega_1,omega_1), called strong
caliber below, requires one extension of the entire uncountable
subfamily. Both allow repetitions in the indexed family.

## 2. The countable Cohen calculation

Write p for the least size of a family of infinite subsets of a countable
set with the strong finite intersection property and no infinite
pseudointersection. Hypothesis (1) implies p>omega_1: for such a family
use the sigma-centered forcing of a finite chosen subset together with
finitely many constraints on all future chosen points. Conditions with
the same finite chosen subset are centered. The dense sets adding each
constraint and making the chosen set arbitrarily large give a
pseudointersection by (1).

We need that one Cohen real preserves p>omega_1. This is the fixed-cardinal
version of the preservation argument in Judah--Shelah,
[Theorem 0.10, printed page 3](https://shelah.logic.at/files/95678/335.pdf).
Here is the packet argument, including the point ensuring infiniteness.

Suppose C=2^{<omega} forces (X_dot_alpha:alpha<omega_1) to have the strong
finite intersection property. On the countable set of packets

    w=(k,(s_u,n_u)_(u in 2^k)),  s_u extends u,  n_u>=k,

define

    E_alpha={w: every s_u forces n_u in X_dot_alpha},
    T_m={w:k>=m}.

These sets have the strong finite intersection property: for arbitrarily
large k, strengthen each u to choose an integer in the required finite
intersection. Take an infinite pseudointersection Z. Let Y_dot contain
the n_u whose s_u belongs to the Cohen generic, from packets in Z.
Only finitely many packets violate any E_alpha, so Y_dot is almost
contained in X_dot_alpha. Given a Cohen condition t and N, choose a packet
in Z with k>=max(N,|t|), then u extending t. Its s_u forces n_u>=N into
Y_dot. These witnesses are dense, so Y_dot is forced infinite. The same
argument below any initial Cohen condition handles localized names.

Also p>omega_1 implies b>omega_1. For completeness, replace a proposed
omega_1-family (f_alpha) by nondecreasing functions and apply the
pseudointersection property to

    {(n,m):m>=f_alpha(n)} and {(n,m):n>=k}.

An infinite pseudointersection has only finitely many points on each
bounded set of first coordinates. Select points (n_j,m_j) with strictly
increasing, cofinal n_j. Define g(n)=m_j for the least j with n_j>=n.
For each alpha, all sufficiently late selected points satisfy the first
constraint, so monotonicity gives g(n)>=f_alpha(n) eventually.

Consequently (1) implies

    C forces b>omega_1.                                    (4)

This argument uses the omega_1 version of the hypothesis, not an
unstated full axiom for all families of size less than the continuum.

## 3. From bounding to strong caliber

In any ZFC model with b>omega_1, full Hechler forcing has strong caliber.
Given (s_alpha,f_alpha), thin to a common stem s. Choose g eventually
dominating all remaining f_alpha. Thin further to a common cutoff N and
a common finite value f_alpha restricted to N. Raising g at finitely
many coordinates gives a single g_* pointwise above every retained
f_alpha. Then (s,g_*) extends the entire retained uncountable family.
We use unrestricted Hechler stems, as in the retained notes.

If P is countable and P forces Q has strong caliber, then P*Q has strong
caliber. Thin a ground uncountable family to one first condition p.
Below p choose names q_dot_* and J_dot witnessing a common Q-bound for
an uncountable subset of its second conditions. There are uncountably
many possible indices in J_dot. Choose a witnessing condition r_alpha
below p for each. One r occurs uncountably often, since P is countable.
Then (r,q_dot_*) extends all the corresponding original conditions.
Refining positive Boolean elements to dense conditions transfers this
property to the Boolean completion.

For countable J, C_J is countable (and, when infinite, forcing equivalent
to one Cohen real). Equation (4) and the preceding argument give

    B_J=RO(C_J*H_full) has strong caliber in W.              (5)

Strong caliber passes to every complete quotient, including new quotient
families. The proof is in
[Caliber through arbitrary complete quotients](caliber_through_arbitrary_complete_quotients.md).
Briefly, decide each member of a named quotient family below an
F-condition a_alpha using an old B_J-representative b_alpha, with
a_alpha<=pi_F(b_alpha). Apply strong caliber to a_alpha meet b_alpha.
The projection of their one common positive lower bound forces that
bound to survive below uncountably many of the named members. Thus

    F<=_c B_J implies F forces B_J/G_F has strong caliber.  (6)

There is no claim that Knaster alone passes to arbitrary quotients.

## 4. Forcing axioms for the remaining Cohen coordinates

Hypothesis (1) gives coneFA_omega1(C_K) for every ground set K, even
when C_K is not sigma-centered. Indeed, for a family of omega_1 dense
sets below a condition, choose a countable maximal antichain refining
each dense set. Their supports, together with that condition's support,
use at most omega_1 coordinates L. The antichains remain maximal in
the corresponding cone of C_L.

The poset C_L is sigma-centered when |L|<=omega_1. Inject L into 2^omega.
The countably many assignments obtained from finite binary prefix levels
and maps from those finite levels to 2 realize every finite assignment
on L. For each such total assignment, its finite restrictions form a
centered class. These classes cover C_L. Apply (1) on its relevant cone
and take upward closure in C_K. This supplies the required filter.

The forcing axiom of a fixed ground poset survives an external countable
Cohen forcing. For names D_dot_xi forced dense open in a fixed R and
each Cohen condition s, the ground set

    E_(xi,s)={r: some t<=s forces r in D_dot_xi}

is dense open in R. A ground filter meeting all E_(xi,s) makes the
conditions witnessing that it meets D_dot_xi dense in Cohen forcing,
for each xi. Every Cohen generic therefore makes this same filter meet
the whole named family. Localize on both cones when necessary. This
is the fixed-poset argument in
[Forcing axiom transfer, Section 6](forcing_axiom_transfer_through_old_hechler.md).

In particular, for every countable ground J subset I,

    W[C_J] satisfies coneFA_omega1(C_(I minus J)).          (7)

The poset in (7) is fixed: its finite conditions are unchanged by adding
C_J. We have not asserted preservation for an internal quotient or a
poset recomputed with new conditions.

In W[C_J], apply the retained
[old-Hechler quotient theorem, Theorem 1](forcing_axiom_old_hechler_quotients.md)
to R=C_(I minus J). It gives

    B_J forces B_I/G_(B_J) has precaliber omega_1.          (8)

The specified inclusion B_J<=_c B_I retains C_J and the same terminal
d. To identify (8), first factor C_I as C_J times C_(I minus J). The
smaller terminal forcing is H as computed in W[C_J], and the larger
one is full H after the remaining Cohen coordinates. This is exactly
the old/full quotient to which that theorem applies.

## 5. Countable support captures every factor in the theorem

The inclusions B_J<=_c B_I used above are complete: after C_J, an old
maximal Hechler antichain stays predense in its full recomputation.
The antichain is countable, and existence of a condition incompatible
with all its members is analytic in its old code. Analytic absoluteness
therefore preserves its maximality. See the specified embedding in
[Ground evaluations for the old Hechler quotient](cohen_preextension_old_hechler_projection.md).

Every b in B_I is a countable join of normalized iteration conditions
(p,s,f_dot). Each nice C_I-name f_dot for a function uses only countably
many Cohen coordinates, since C_I is ccc. The condition p has finite
support. Thus b belongs to some B_J with J countable in W. Countably
many Boolean generators can be captured together by one such J.
Completeness of B_J then gives

    F<=_c B_J<=_c B_I.                                    (9)

By (6), F forces B_J/G_F has strong caliber. By (8), the subsequent
quotient B_I/G_(B_J) is forced to have precaliber. In the F-extension,
factor B_I/G_F as these two successive quotients. Precaliber omega_1
is preserved by two-step iterations, so (3) follows.

For clarity about this last preservation fact, given an uncountable
iteration family, the ccc tail-join argument first gives a condition
forcing uncountably many first coordinates into the first generic.
The forced precaliber property of the second forcing selects an
uncountable centered index set. Choose ground witnesses for membership
of uncountably many possible indices. Precaliber of the first forcing
thins those witnesses to a centered uncountable family. Each finite
subfamily has a first-step common bound forcing its second coordinates
into the named centered set, and hence has a second-step common bound.

Finally, A is completely generated by the digit values of d: the
Hechler real determines the old Hechler generic filter. Adjoining the
digit values of c still gives countably many complete generators.
Therefore the mixed factor <A,c> satisfies the theorem. The argument
handles all quotient families appearing after that factor, not only
ground-model families or families using the support of c.

## 6. Scope and use in the repair

This proves the arbitrary mixed-endpoint statement for every Cohen
preextension C_I under (1). The extra hypothesis is essential to the
present proof; this note does not establish its necessity for Knaster.
The fixed-poset forcing axioms supplied by the existing wide preparation
do not supply (1). More specifically, the version in
[A nonmeagerness preparation for the branching bases](luzin_preparation_for_branching_bases.md)
has an omega_1-sized Luzin set, hence a nonmeager set of size omega_1.
Since b<=non(M), that prepared model has b=omega_1 and cannot satisfy
(1). Applying this new theorem to that strategy therefore requires
changing the preparation or weakening the theorem's hypothesis.

There is a general sufficient criterion behind the proof. If every
countably generated complete F<=B is contained in some complete E<=B
such that E has strong caliber and E forces B/E has precaliber omega_1,
then every such F has a precaliber quotient in B. Sections 3 and 5 prove
this criterion. Here E=B_J, with J countable, supplies it exactly.

For arbitrary I, we do not assert strong caliber for B_I. If I is
uncountable, the singleton Cohen conditions demanding distinct bits be
one have no common lower bound even for an infinite subfamily in the
Cohen completion. No nonempty basic open set can fix infinitely many
specified bits. Strong caliber passes to complete subalgebras by
projection, so B_I cannot have strong caliber in this case. Equation
(8), rather than a false global caliber claim, handles the remaining
coordinates.

Nor can (1) simply be replaced here by b>omega_1: one Cohen real can
lower b to omega_1. Miller gives such a model in the final paragraph of
[Cohen forcing preserves being a gamma-set but not the Borel-Hurewicz property](https://people.math.wisc.edu/~awmille1/res/cohen.pdf),
printed page 3. This concerns the preservation step, not a counterexample
to the mixed Knaster conclusion.

The actual repair also requires non-Cohen preforcings, repeated terminal
steps, and limit control. None follows from this theorem. In particular,
a countably generated sweet algebra need not have strong caliber. Two
successive full Hechler steps cannot in general be substituted for E:
the first adds an omega_1-sized Luzin set and makes b=omega_1, after
which full H fails strong caliber. If their total algebra had strong
caliber, its quotient by the first step would have it too, a contradiction.

To see the failure at b=omega_1, take an eventually increasing unbounded
omega_1-scale. The empty-stem conditions with those bounds have no
uncountable subfamily with a common positive Boolean lower bound: any
Hechler condition below that bound would eventually dominate a cofinal
part of the scale. The Luzin input and its relevance to the repair are
recorded in
[Caliber tails preserve a Luzin obstruction](caliber_tails_preserve_luzin_obstruction.md).

Thus the new theorem supplies a class of permissible mixed endpoints
for the homogeneity construction, provided the stronger ground axiom
is available. It does not prove that the construction can remain in
that class. A concrete next case is R=H under (1), with an arbitrary
Cohen endpoint over the specified old terminal H in R*H_full. The old
terminal quotient has precaliber by the retained forcing-axiom theorem;
its further mixed Cohen quotient is not settled here.

## 7. Frozen local inputs

The following files were read and checked without changing them:

    caliber_through_arbitrary_complete_quotients.md
    1E3F28580490BDE3B866C9D90EF3762500CF3B9B46A72216FF5A659E51CA5795

    forcing_axiom_old_hechler_quotients.md
    F15A90A45B155DAC33F087C367B73DD5BF264376305B752A74EB88D231C021F6

    forcing_axiom_transfer_through_old_hechler.md
    F291FEF8D8A69642591B8F6F594C39F8156C686A22CEC512A3205B76DC8A6B42

    cohen_preextension_old_hechler_projection.md
    779D724115A02574EDDC874EC4B5F71AEDC89F4286F78186DE98F041A11CC5CB

    caliber_tails_preserve_luzin_obstruction.md
    74A7E45631F45CC26C0F7BEFB1A8B93DE4F0AF498A77F056438B178BAFF8DCD2

    luzin_preparation_for_branching_bases.md
    6BF9732D961DC3BA55A2BF9E31E3C31392F8C007ACFAE5A23964CF8E3E0B7789
