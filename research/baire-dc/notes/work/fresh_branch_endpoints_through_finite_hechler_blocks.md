# Fresh branch endpoints through finite Hechler blocks

2 November 2026. Author derivation only. No independent review or formal
verification. Knasterness of the relative Cohen quotients and the full
consistency repair remain unresolved.

The mixed repeated-copy construction has an explicit family of relative
Cohen endpoints that remain Cohen as the coordinate core grows. They
come from the same two unused vertices and the last terminal Hechler
real. Thus the persistence theorem for bad quotients applies to this
family without an additional unverified genericity premise.

There is also a uniform negative result about a stronger property. For
the wide cores with two unused vertices, followed by one or two full
Hechler steps, every quotient by a relative Cohen endpoint is nowhere
sigma-centered. This does not
contradict the retained precaliber theorem for the quotient by the core,
and it does not establish failure of Knasterness.

## 1. Preexisting new reals stay out of the old finite block

Let M be an inner model of N, both satisfying ZFC. Fix a positive finite
integer m. Over N take a sequence d_0,...,d_(m-1) of full ordinary
Hechler generics, each computed after the preceding generics. Define

    M_i = M[d_j:j<i],       N_i = N[d_j:j<i].

Preservation of old Hechler maximal antichains gives M_i subset N_i
and makes d_i full Hechler generic over M_i as well as over N_i.

**Lemma 1.** For each i<=m,

    N intersect M_i intersect 2^omega = M intersect 2^omega.   (1)

**Proof.** Fix x in N intersect 2^omega outside M. Inductively suppose
x is not in M_i. If x belonged to M_i[d_i], the b-minimality of a
single Hechler extension would give a function

    f in M_i[x] intersect omega^omega

which exceeds d_i infinitely often. But M_i[x] is contained in N_i,
and d_i dominates every function in N_i. This is a contradiction.
Starting at i=0 proves x is outside every M_i, as required.

The external input is
[Goldstern and Goto, Two variants of minimality in forcing extensions, Definition 1.2 and Theorem 3.2](https://arxiv.org/pdf/2609.17153v1),
printed pages 2 and 6. The argument applies their single-step theorem
over the current M_i each time. It does not claim that a finite Hechler
iteration is b-minimal, nor that its first real stays b-minimal after
later steps. The latter issue is separately posed in their Question 6.1.
There is no countable-limit assertion in (1).

## 2. One formula gives a Cohen real over each old finite block

Fix an injection e:2^{<omega}->omega and a map v:omega->omega whose
fibers are all infinite, both in M. For a binary real x put

    A_x = {e(x restricted to n):n<omega},
    l_x(e(x restricted to n)) = v(n).

If a Hechler real d visits A_x infinitely often, enumerate its visiting
positions k_0<k_1<... and put

    tau_x(d)(j) = l_x(d(k_j)).                               (2)

**Proposition 2.** For x in N outside M and every positive finite m,

    tau_x(d_(m-1)) is Baire-Cohen over M_m.                  (3)

Indeed, Lemma 1 makes x a fresh real over M_(m-1), while x belongs to
N_(m-1). Apply the retained fresh-branch theorem to those two models
and the full final Hechler real d_(m-1). That theorem also supplies
infinitely many visits and hence totality of (2).

The exact retained theorem and its independent source check are in
[Independent audit of the fresh-branch argument](independent_bounding_audit.md),
SHA-256 `6012F88A707A33330E5A8756D8FB90E19E83041824E3B616352CD021B20A6F23`.
It uses the ordinary finite-partial-stem rank of Brendle, Judah and
Shelah, not a change to increasing or tree Hechler forcing.

In forcing notation, if R adds a new real x and P_m denotes the full
finite Hechler block, then the specified quotient

    RO(R*P_m^full) / RO(P_m^M)

adds the Cohen real (2) on every positive cone. Both copies retain
the same terminal reals. Proposition 2 is stronger than the one-step
freshness assertion because it verifies freshness before the last
step of the whole old block.
Here and below, R adding a real means that its top condition forces
the chosen name x to be outside the ground model.

The raw real (2) need not have full support as a particular Cohen
name. For example, a fixed early hit may decide its first digit. Its
generated relative algebra is Cohen, and can be normalized to a
full-support Cohen name. We keep this distinction below.

## 3. Two general facts about sigma-centered quotients

Call a complete algebra nowhere sigma-centered if none of its positive
cones has a countable centered dense cover.

**Lemma 3.** If A is a complete subalgebra of B and A is nowhere
sigma-centered, then B is nowhere sigma-centered.

For b>0 in B put a=pi_A(b). The map

    A restricted to a -> B restricted to b,
    u -> u meet b

is a complete embedding. In particular, if 0<u<=a then u meet b is
positive: otherwise b<=not u would imply a<=not u. Countable centered
covers pass to complete subalgebras by projection. Hence a
sigma-centered cone of B would give a sigma-centered cone of A.

**Lemma 4.** If B is nowhere sigma-centered and C is a complete
subalgebra with a countable dense presentation, then C forces B/G_C
nowhere sigma-centered.

Suppose instead that a C-condition forces a positive cone of B/G_C
sigma-centered. Refine that quotient cone to a surviving ground
B-element b, and strengthen the C-condition to decide this choice
and force its cone sigma-centered. The corresponding positive cone
of B factors as the countably dense C-cone followed by that
sigma-centered quotient cone. A finite iteration of sigma-centered
forcings is sigma-centered, a contradiction.

For the last fact, decide the centered-cover index of the second
condition and combine it with a centered-cover index of the first.
Finitely many conditions with these same two indices have a common
first-coordinate extension forcing a common second-coordinate
extension. There are only countably many pairs of indices.

The lemmas apply inside any intermediate forcing model. In Lemma 4
the Cohen instance uses countable forcing density, not merely
countable complete generation.

## 4. The old finite-block quotients are nowhere sigma-centered

Let R be ccc in M and define

    B_m = RO(R*P_m^full),       A_m = RO(P_m^M),
    V_m = B_m/G_(A_m).

All embeddings retain d_0,...,d_(m-1). We use the retained theorem

    H^W forces (Cohen*H_full)/H^W nowhere sigma-centered      (4)

for every ZFC model W, from
[Centering obstructions for the old Hechler quotient](old_hechler_quotient_centering_obstructions.md),
Theorem 2, SHA-256
`5184D51F4F0886D5311D31B4DD856CA7F5CC38C687C9338BEA96B59340156D46`.
That proof uses compact representatives and the same single-Hechler
b-minimality input.

**Theorem 5.** The following assertions hold.

1. If R has a complete Cohen factor, A_1 forces V_1 nowhere
   sigma-centered.
2. If R adds a real, then for every finite m>=2, A_m forces V_m
   nowhere sigma-centered.
3. In either case, every specified relative Cohen endpoint F over A_m
   forces B_m/G_F nowhere sigma-centered.

**Proof of 1.** Extend the specified complete Cohen factor of R by a
full Hechler step. The old/full Hechler inclusion gives a complete
embedding

    E = RO(Cohen*H_full) <= B_1

which contains A_1 with the same terminal real. After A_1 the quotient
E/A_1 is exactly (4). It is a complete subalgebra of V_1. Lemma 3
proves the claim.

**Proof of 2.** Proposition 2, used with m-1, gives a relative Cohen
factor E between A_(m-1) and B_(m-1). Thus

    E/G_(A_(m-1)) is Cohen.

Append the final full Hechler step to E. The resulting algebra
E*H_full embeds completely in B_m and contains A_m. To see the
subquotient, first force with A_(m-1). Put W=M[d_i:i<m-1]. The
subalgebra E is then Cohen over W, and the last real d_(m-1) is full
Hechler over that Cohen extension. Its old Hechler factor over W is
exactly the remaining part of A_m. Therefore

    (E*H_full)/A_m

is the nowhere sigma-centered quotient (4), now with ground W.
Lemma 3 again applies. Completeness when appending the full Hechler
step follows from preservation of old maximal antichains; no product
identification with a fixed Hechler poset is used.

**Proof of 3.** In the A_m-extension, F/A_m is countably dense Cohen
forcing and V_m is nowhere sigma-centered by 1 or 2. Apply Lemma 4
and quotient factorization.

The theorem does not assert that the quotient lacks precaliber
omega_1. Its conclusion concerns sigma-centeredness and its local
failure, which is compatible with the retained precaliber results.

## 5. An explicit family in the mixed repeated-copy construction

Return to the mixed vertex E_*=RO(C_x*H_h^full) and its specified old
factor A_*=RO(H^M). In M[h] put Q=E_*/A_*. Use the canonical algebras

    T_L = RO(A_* * product_FS over i in L of Q_i),
    S_L^m = RO(T_L * P_m^full).

Fix two distinct indices a,b and put K={a,b}. If x_a,x_b are the
original Cohen reals at those vertices, set

    x = x_a XOR x_b,
    r_m = tau_x(d_(m-1)).                                   (5)

The old label data e,v may be chosen once in M. All the names (5)
belong to S_K^m.

For every coordinate set J disjoint from K, x is Cohen over the
T_J-extension. This uses the full-support regular XOR factor of the
fixed Q^2, proved in
[XOR in shared Hechler amalgams](xor_in_shared_hechler_amalgams.md),
SHA-256 `FB4B2CC03AF315102397CB718207490B3B4EC91420EC01B25B756BC86EE03D95`.
Its regularity persists when independent fixed Q-generics are added:
old reductions still witness predensity for new maximal antichains
of the fixed countable Cohen presentation.

**Corollary 6.** In any S_I^m containing these coordinates, for every
J subset I\K and every positive finite m, the same r_m is Cohen over
the S_J^m-extension. Consequently

    F_J^m = <S_J^m,r_m>

is a relative Cohen endpoint. For |J|>omega_1 and m in {1,2}, the
quotient S_I^m/S_J^m has precaliber omega_1, while

    F_J^m forces S_I^m/F_J^m nowhere sigma-centered.         (6)

**Proof.** Apply Proposition 2 with M replaced by the T_J-model and
N by the full T_I-model. The input x is fresh in that comparison.
This proves the assertion for the same formula at every J. Theorem 5
gives (6); for m=1 the tail has the XOR Cohen factor, and for m=2 its
addition of x suffices. The precaliber assertion is exactly the
retained wide-core theorem for
[one](wide_repetition_and_hechler_successor_cores.md) or
[two](ranked_evaluations_two_hechler_quotients.md) terminal steps.

In fact Theorem 5 shows that every relative Cohen endpoint over these
wide cores has a nowhere sigma-centered remainder, not only F_J^m.

## 6. A canonical one-Cohen subquotient suffices for a counterexample

For a ZFC model W define the following specific double quotient. First
force with a Cohen real y and then with a full Hechler real d. Form

    E_W = RO(C_y*H_d^full),
    A_W = RO(H^W),
    F_W = <A_W,tau_y(d)>,
    Z_W = E_W/G_(F_W).                                    (7)

Here y is taken binary, and the old Hechler embedding retains d.
The raw output tau_y(d) is Baire-Cohen over W[d]. Consequently F_W/A_W
is a Cohen algebra, with the support normalization discussed above.

In the one-step mixed construction, set U=M[G_(T_J)] and use the XOR
Cohen real x from the two unused coordinates. Its complete Cohen
factor extends, after full Hechler, to a complete copy of E_U inside
the actual algebra B_1 over U. This copy contains A_1 and the endpoint
generated by r_1=tau_x(d_0). Taking the quotient by that same endpoint
leaves a complete embedding

    Z_U <= B_1/<A_1,r_1>.                                 (8)

Thus failure of Knasterness in Z_U would refute the actual endpoint
property. This is a sufficient condition for failure; no converse
for Knasterness is asserted.

There is a corresponding subquotient in the two-step case. Let

    y = tau_x(d_0),
    s_2 = tau_(code(y))(d_1),                               (9)

where code is a fixed homeomorphism from Baire space onto the
comeager binary subspace of sequences with infinitely many zeros.
For example, concatenate the blocks 1^{y(n)}0. The real y is Cohen
over W=U[d_0], so code(y) is a binary Cohen real there. The full d_1
is Hechler over W[y]. Therefore <A_1,y>*H_full is a complete
subalgebra of B_2 containing A_2 and s_2. After quotienting by
<A_2,s_2>, it gives a complete copy of the construction (7), with
ground W=U[d_0], inside B_2/<A_2,s_2>.

The distinction between (5) and (9) matters: r_2 uses the original
input x, whereas s_2 uses the intervening Cohen output y. Formula
(9) is chosen so that the entire endpoint lies in this smaller
Cohen-then-Hechler subalgebra. The same argument works for every
coordinate core J disjoint from K, so s_2 also remains Cohen under
the enlargements considered below.

By Theorem 5 and Lemma 4, every Z_W in (7) is nowhere sigma-centered.
Its Knasterness is not determined here. The complete embeddings in
(8)-(9) make it a concrete sufficient test for a negative answer in
the actual mixed construction, rather than an analogy with an
unrelated forcing.

## 7. Applying the enlargement obstruction to this family

Fix |J_0|>omega_1 and m in {1,2}. Normalize the raw r_m once over
S_J_0^m to a full-support Cohen name z_m generating the same relative
algebra. This normalization is possible because a name forced Cohen
induces a complete homomorphism from the Cohen algebra. Its kernel is
principal, and its nonzero support cone is again Cohen. Choose a
countable dense isomorphism on that cone in the base extension.

The same normalization works over every S_J^m with J_0 subset J
subset I\K. Here are the two needed checks. The raw r_m is still
Cohen by Corollary 6. The old isomorphism between countable dense
presentations remains regular and maps such a generic to a Cohen
generic. Full support follows from correctness of the square

    S_J_0^m, S_(J_0 union K)^m, S_J^m, S_(J union K)^m:

the S_J^m-projection of each cylinder [s(z_m)] equals its
S_J_0^m-projection, namely 1. Thus the normalized name stays Cohen
with full support, and <S_J^m,z_m>=F_J^m.

The hypotheses of
[Relative Cohen obstructions under core enlargement](relative_cohen_obstructions_under_core_enlargement.md),
Corollary 5, SHA-256
`E78F47C18CB1FC747BC20C61CC28729890F9F42776BB898401EE1A3B14EBDE82`,
are now all verified for this explicit family. If

    S_(J_0 union K)^m/F_J_0^m

fails Knaster on an endpoint cone, then

    S_(J union K)^m/F_J^m

fails Knaster on the same cone for every such enlargement J. In this
family there is no possibility that an enlargement avoids this
conclusion by making the endpoint cease to be Cohen.
The same conclusion holds for the nested output s_2 in (9).

## 8. Remaining quotient test

The concrete test may be made with |J|=omega_2 and K={a,b}, using
the formula (5). Its quotient is nowhere sigma-centered by (6).
That result excludes a countable centered-cover proof, but neither
it nor the persistence statement supplies an uncountable family
without an uncountable linked subfamily. Conversely, no Knaster
extraction argument for this quotient has been established here.
The canonical subquotient (7) is a simpler sufficient place to seek
a bad linked-family witness, with the actual embeddings given in
Section 6.

The fresh-branch family is a test family, not a classification of all
relative Cohen endpoints. A positive answer for it alone would not
complete the universal quotient theorem or the repair of Shelah's
result.
