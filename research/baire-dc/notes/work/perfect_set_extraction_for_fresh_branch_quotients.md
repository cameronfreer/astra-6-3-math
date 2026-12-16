# Perfect-set extraction for the fresh branch quotient

2 November 2026. New author derivation. No independent review or formal
verification. This proves a conditional positive theorem for the specified
concrete subquotient. The full mixed endpoint theorem and Shelah repair
remain open.

## 1. Statement and retained inputs

Let W satisfy ZFC. Over W let

    E = RO(Cohen_y * H_d^full),
    A = RO(H^W) <= E,
    F = <A, tau_y(d)> <= E.

The original y is binary. Fix an injection e:2^{<omega}->omega and a
map v:omega->omega with every fiber infinite, both in W. The value
tau_x(d) lists v(n) at successive positions k where d(k)=e(x|n).
The specified inclusion of A retains the same terminal real d.

**Theorem 1.** If W satisfies cov(M)>omega_1, then

    F forces E/G_F has precaliber omega_1.                  (1)

Here M denotes the meager ideal. In particular the displayed quotient
is Knaster. No category hypothesis is imposed after adding d.

The concrete quotient in (1) is Z_W from
[Fresh branch endpoints through finite Hechler blocks](fresh_branch_endpoints_through_finite_hechler_blocks.md),
SHA-256 `8E37D382037F7EDF0FF906C419B4ED14D855289608F12A176968645E82E042BC`.

The proof uses the exact compact presentation of E/A and the fiber
presentation of E/F in
[Fiber presentation of the fresh branch quotient](fiber_presentation_of_fresh_branch_quotient.md),
SHA-256 `D8ECF6B1CE4C58DE825C06BD48D16D58E58808656BACAA23B50AA466BC365529`.
In particular, for a compact representative q=(p,s,dot f), its compact
set K_d(q) consists exactly of the full evaluation points x extending p
for which s is initial in d and f(x)(n)<=d(n) for n>=|s|. Evaluation is
continuous on a specified W-coded dense G_delta set U_f. For finitely
many such representatives, compatibility after F is equivalent to

    intersection_i K_d(q_i) intersect {x:tau_x(d)=c}
        being nonempty,                                    (2)

where c is the generic endpoint and tau is required to be total.
Nonemptiness in (2) is absolute to further forcing extensions.

We also use the retained fresh branch theorem: if W subset N, x is a
binary real of N outside W, and d is full Hechler generic over N, then
tau_x(d) is Cohen over W[d]. Its source check is
[Independent audit of the fresh-branch argument](independent_bounding_audit.md),
SHA-256 `6012F88A707A33330E5A8756D8FB90E19E83041824E3B616352CD021B20A6F23`.
The input x need not be Cohen over W.

## 2. A perfect set of simultaneous evaluation points

**Lemma 2.** Suppose cov(M)>omega_1. If p is a finite binary string and
(U_alpha:alpha<omega_1) are dense G_delta subsets of Cantor space,
there is a nonempty perfect compact set

    P subset [p] intersect intersection_alpha U_alpha.      (3)

Use the countable forcing of finite binary splitting systems of
cylinders inside [p]. Extension refines every leaf, retains splitting,
and increases the height. For each dense open set appearing in one of
the U_alpha, it is dense to put every leaf inside that open set. Include
the countably many height requirements. The countable-forcing form of
cov(M)>omega_1 supplies a filter meeting these requirements. Its nested
splitting system has a perfect compact limit P satisfying (3).

This is the unary case of the Mycielski--Taylor selection theorem. See
[Dorais, On a theorem of Mycielski and Taylor](https://www.dorais.org/archives/503/)
for the countable-forcing characterization and the finite splitting
system proof. The use here is entirely in W.

## 3. Rectangles in the endpoint algebra

Write U=W[d]. The raw endpoint c=tau_y(d) is forced Cohen over U, but
its name may have restricted support. Let dot b be the A-name for that
support as a nonzero regular open subset of Baire space. Then

    F is equivalent to A * (Cohen restricted to dot b).

There is a dense family in F consisting of rectangles

    r = a meet [t initial in c],

where a is an old Hechler condition and a forces [t] subset dot b.
Below a fixed such rectangle r_0=a_0 meet [t_0 initial in c], its
rectangles can be chosen with a<=a_0 and t extending t_0.

This follows by deciding a basic cylinder inside the relevant named
regular open subset of dot b, then strengthening its A-condition to a
Hechler condition. We retain this support condition throughout. A fresh
branch from a different preextension will give an F-generic pair only
after its raw endpoint is shown to lie in dot b.

## 4. Proof of Theorem 1

Suppose a positive F-condition forces that (dot z_alpha:alpha<omega_1)
is a sequence of positive quotient conditions with no uncountable
centered subfamily. Refine that condition to a rectangle r_0 as above.

For each alpha choose, in W, a rectangle

    r_alpha = a_alpha meet [t_alpha initial in c] <= r_0

and an original compact E-representative q_alpha such that r_alpha
forces q_alpha to survive in E/G_F and to strengthen dot z_alpha.
This uses the dense surviving-ground-representative presentation of
the quotient. Write a_alpha=(v_alpha,g_alpha).

Choose a further compact E-condition

    e_alpha = (p_alpha,s_alpha,dot f_alpha)
        <= q_alpha meet r_alpha.                           (4)

We may require the following explicit properties. The stem s_alpha
extends v_alpha and obeys g_alpha at its newly assigned positions.
The bound f_alpha is at least g_alpha beyond s_alpha. Moreover, for
every binary x extending p_alpha, the visits recorded in the finite
stem s_alpha already give at least |t_alpha| output entries, and their
first |t_alpha| labels equal t_alpha.

To obtain these requirements, first lift below q_alpha meet r_alpha.
Totality of tau lets us extend the terminal stem until the required
number of visits has occurred. A finite Cohen refinement decides the
visit and nonvisit tests through that stem. Increase the bound by
g_alpha and then use compact normalization. All are strengthenings of
an actual E-condition.

Thin to an uncountable index set J in W on which

    p_alpha=p,  s_alpha=s,  t_alpha=t.                       (5)

There are only countably many triples of finite strings. For each
alpha in J take its specified evaluation domain U_(f_alpha). Lemma 2
gives a nonempty perfect compact P in W inside [p] and all these
domains. Each f_alpha is continuous on P, so there is h_alpha in W
bounding f_alpha(x) pointwise for every x in P. Enlarge h_alpha to
bound g_alpha and the bound of a_0 as well. Put

    b_alpha = (s,h_alpha) in A.                             (6)

Then b_alpha<=a_alpha. Whenever b_alpha is in the A-generic filter,
the full interpretation of P is contained in K_d(e_alpha). Indeed,
the stems agree and the bound inequalities hold on every tail
coordinate. The compactness bounds persist from W to its extensions:
a counterexample would be an analytic existence witness in parameters
from W. The resulting P-inclusions therefore hold with the full
interpretation of P in every further extension of W[d].

All b_alpha strengthen one fixed old Hechler condition with stem s
below a_0. By the ccc generic-selection lemma there is a strengthening
a_* of that fixed condition forcing

    I = {alpha in J:b_alpha in G_A} is uncountable.          (7)

For completeness, if no such strengthening existed, ccc would bound
the name I in one countable ground ordinal. Every b_alpha forces its
own index into I, giving a contradiction for a larger index.

Now use an auxiliary forcing over W. First add a Cohen point x of the
perfect space P, then add a full Hechler real d below the old condition
a_* over W[x]. The real x is new over W, so the fresh branch theorem
gives

    c_P = tau_x(d) Cohen over W[d].                         (8)

Also d extends s and x extends p. The finite visit requirement in (4)
and (5) makes c_P extend t, hence t_0. Since a_*<=a_0 and a_0 forces
[t_0] subset dot b, the pair (d,c_P) gives an F-generic extension below
r_0 with the original support interpretation. This is an F-generic
pair, not a claimed original E-generic pair. The auxiliary point x
may lie in a W-coded nowhere dense perfect set.

In this auxiliary extension, I from (7) is uncountable and belongs to
W[d]. For every alpha in I we have b_alpha in G_A, so a_alpha in G_A.
Since c_P extends the common t, also r_alpha belongs to the induced
F-generic filter. In particular q_alpha strengthens dot z_alpha there.

Furthermore,

    x in P intersect {z:tau_z(d)=c_P},
    P subset K_d(e_alpha) for every alpha in I.              (9)

The first intersection in (9) is analytic and has codes in W[d,c_P].
Its nonemptiness therefore reflects to W[d,c_P]. Choose a point x_0
there. The full P-inclusions in (9) hold in this smaller model too.
Thus x_0 witnesses every finite intersection in (2) for the e_alpha,
alpha in I. These conditions form a centered family in E/G_F.
By (4) and the choices of r_alpha, the original dot z_alpha for alpha
in I form a centered family as well.

This contradicts what r_0 forced. The auxiliary forcing is ccc and
preserves omega_1, so I remains uncountable in W[d,c_P]. The contradiction
handles arbitrary quotient names and every starting cone. Theorem 1
follows.

## 5. Why this applies before the first new terminal step

Use the canonical mixed vertices

    E_* = RO(C_x*H_h^full),  A_* = RO(H^M),
    Q_* = E_*/G_(A_*),
    T_J = RO(A_* * product_FS over j in J of Q_*).

For |J|>omega_1, Corollary 4 of
[Wide repetition and cores after a Hechler successor](wide_repetition_and_hechler_successor_cores.md),
SHA-256 `C017E590EC00A9525799F9F886B1349238C6C96E63735C064F34ED42E1C6288A`,
proves that W=M[G_(T_J)] satisfies MA_omega1(Fn(omega_1,2,<omega)).
In particular it satisfies the axiom for countable Cohen forcing, or
equivalently cov(M)>omega_1.

**Corollary 3.** For this W, the concrete quotient Z_W completely
embedded in the one-terminal-step mixed endpoint quotient has
precaliber omega_1, hence is Knaster.

The embedding is the one from the finite-block source: take the XOR
Cohen factor of two unused vertices, append the full terminal Hechler
step, and quotient by the same old terminal algebra and fresh branch
endpoint. Theorem 1 settles this specified subquotient positively.

Consequently this smaller Z_W cannot supply a non-Knaster witness for
the one-step construction over a wide coordinate core. A counterexample
to the larger quotient would have to use conditions beyond this
complete subalgebra. Conversely, Knasterness of a complete subalgebra
does not establish Knasterness of the larger algebra.

For the nested endpoint after two terminal steps, the same result
applies if its intervening ground W=M[G_(T_J)][d_0] satisfies
cov(M)>omega_1. That hypothesis is not verified here. Failure of the
uncountable Cohen axiom after d_0 does not by itself decide this weaker
countable-Cohen axiom, so it cannot be used to assert the hypothesis
either true or false.

## 6. A separate CH limitation for the stronger property

The positive theorem is not an unconditional precaliber theorem.
Under CH in W, the retained old-quotient result says that A forces
Q=E/G_A nowhere precaliber omega_1. See Theorem 3 of
[Centering obstructions for the old Hechler quotient](old_hechler_quotient_centering_obstructions.md),
SHA-256 `5184D51F4F0886D5311D31B4DD856CA7F5CC38C687C9338BEA96B59340156D46`.

**Lemma 4.** If B is nowhere precaliber omega_1 and C<=B has a
countable dense subset, C forces B/G_C nowhere precaliber omega_1.

First, a countably dense forcing followed by a forcing with precaliber
omega_1 has precaliber omega_1. Given omega_1 many iteration conditions,
make their first conditions a fixed p. Below p the second conditions
have a named uncountable centered subfamily. Uncountably many indices
are possible members. Choose a condition forcing each such membership
and thin again to one fixed countable-dense condition p'. It forces
every index in that ground uncountable set into the centered subfamily.
Every finite set of the original iteration conditions now has a common
extension with first coordinate p'.

If a C-condition forced a positive quotient cone to have precaliber,
refine the cone to a surviving ground B-element. The corresponding
positive B-cone factors as a countably dense C-cone followed by that
precaliber quotient cone. The preceding observation would make this
B-cone precaliber, a contradiction. This proves Lemma 4.

Apply the lemma in W[d] to Q and its generated relative Cohen factor.
It follows that under CH in W,

    F forces E/G_F nowhere precaliber omega_1.              (10)

This is compatible with Theorem 1, whose hypothesis fails under CH.
Equation (10) does not prove failure of Knasterness. The remaining
mixed quotient question is about Knaster, not the stronger precaliber
property.

## 7. A sufficient condition for the larger endpoint quotient

The positive subquotient theorem gives a precise route to the full
fresh-branch endpoint quotient. Let R be ccc in W with a specified
complete binary Cohen factor C_x, and put

    B = RO(R*H_d^full),
    E_x = RO(C_x*H_d^full) <= B,
    F_x = <RO(H^W), tau_x(d)> <= E_x.

The inclusion of E_x uses the full Hechler forcing over W[x] and the
same terminal d. Its completeness follows by preservation of old
Hechler maximal antichains through the further R/C_x extension.

**Corollary 5.** Suppose cov(M)>omega_1 in W and

    C_x forces coneFA_omega1(R/G_(C_x)).                    (11)

Then F_x forces B/G_(F_x) Knaster.

Indeed, in W[x] apply the old-Hechler quotient theorem to the ccc
preextension R/G_(C_x), using (11). It gives that E_x forces B/G_(E_x)
to have precaliber omega_1. The old-Hechler theorem is Theorem 1 of
[A forcing axiom criterion for arbitrary old Hechler quotients](forcing_axiom_old_hechler_quotients.md),
SHA-256 `F15A90A45B155DAC33F087C367B73DD5BF264376305B752A74EB88D231C021F6`.
Theorem 1 of the present note gives precaliber omega_1 for E_x/G_(F_x).
Factor B/G_(F_x) through these two quotients and apply preservation of
Knaster under two-step iteration. This proves the corollary.

For the actual mixed construction, R is the fixed product of the
unused Q_*-vertices and x can be their specified two-vertex XOR factor.
Condition (11) is a statement about the preterminal quotient R/C_x.
It has not been deduced from the wide-core forcing axiom for R. A
forcing axiom for R does not automatically give the corresponding
axiom after quotienting R by a Cohen factor.

## 8. Remaining repair requirements

Theorem 1 resolves the concrete one-step subquotient under the category
hypothesis available at the wide preterminal cores. The full quotient
also includes the non-Cohen remainder of the unused vertices. The
perfect-set proof does not supply simultaneous evaluations of names
for that remainder. Nor does it treat every relative Cohen endpoint.

The preservation and homogeneity steps needed to obtain all sets of
reals with the Baire property together with DC_omega1 remain unfinished.
No completion of Shelah's consistency claim follows from this note.
