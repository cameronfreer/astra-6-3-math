# Wide repetition and cores after a Hechler successor

1 November 2026. Author derivation only. No independent review or formal
verification. The full consistency repair remains open.

For a canonical amalgam of copies of one sweet algebra, more than
omega_1 independent copies supply a forcing axiom for the fixed remaining
product. This gives complete cores with Knaster remainders after a full
Hechler step. If the vertex algebra is countably generated, the cores can
be omega_2-generated. This proves KCap_omega2 for that successor, rather
than the stronger relative Cohen-endpoint property required for a repair.

## 1. The forcing axiom supplied by a wide fixed product

All models satisfy ZFC. Conditions are ordered with stronger conditions
smaller. Products have finite support. Posets from an earlier model keep
their underlying sets and orders in later models.

Write coneFA_omega1(R) for the assertion that, for every r in R and every
family of at most omega_1 dense open subsets of R below r, there is a
filter on that cone meeting the entire family. The quantification over
families takes place in the model in which the assertion is made.

**Theorem 1.** In N let P be a poset with a weakest condition, all of
whose finite powers are ccc. Let J be a set of size greater than omega_1.
For every ground set L,

    P^J forces coneFA_omega1(P^L).                         (1)

The P^L on the right is the fixed finite-support product from N.

**Proof.** Every finite-support power of P is ccc by the finite-root
Delta-system argument. In particular P^J times P^L is ccc. Hence in
W=N[G_J] the fixed R=P^L is ccc.

Fix r in R and dense open sets D_xi below r for xi<omega_1 in W. Choose
countable maximal antichains A_xi in R below r with A_xi subset D_xi.
Take P^J-names for enumerations of these antichains. For each of their
omega_1 many entries, a countable deciding antichain lists all possible
values, each a ground condition in R. Consequently there are ground sets

    J_0 subset J,          L_0 subset L,
    |J_0| <= omega_1,      |L_0| <= omega_1,

such that all the enumeration names use only J_0-coordinates and every
possible value is supported in L_0. Include supp(r) in L_0. If the names
were chosen below one condition of G_J, include its support in J_0 and
totalize the names outside that condition.

Thus each actual A_xi belongs to N[G_(J_0)] and is contained in P^(L_0)
below r. It is maximal in that cone there. Indeed both the full product
P^L and its coordinate subproduct are fixed posets; compatibility of two
conditions in the subproduct is the same in either product. Maximality
of the captured antichain is therefore absolute between these models.
The original D_xi need not belong to the smaller model.

Choose in N pairwise disjoint sets K_n subset J\J_0 for n<omega and
bijections e_n:L_0 -> K_n. If L_0 is empty the conclusion is immediate.
There is room for these sets because |J|>omega_1. Pull the K_n-coordinate
generic filter back along e_n and call the resulting P^(L_0)-generic
filter H_n. It is generic over N[G_(J_0)].

At least one H_n contains r. To see this, in the forcing on the remaining
coordinates consider the requirement that for some n its condition
strengthens the copy e_n(r). This is dense: a condition has finite
support, so an unused K_n allows those finitely many assignments.

For such an n, H_n meets every A_xi. More explicitly, the downward
closure of A_xi is dense below r. Adding the conditions incompatible
with r makes it dense in the whole subproduct. Genericity and r in H_n
therefore give a member of A_xi in H_n. The upward closure in R of
H_n restricted to the cone below r is a filter containing r and meeting
all the D_xi. It belongs to W. This proves (1).

The proof uses omega_1 many coordinates to capture the requirements and
fresh coordinates to meet them. It does not assume MA in N. The simpler
countable-copy centering device used in the preceding project note is
standard; see, for example, the proof of Proposition 3.4 in
[Bagaria, The relative strengths of fragments of Martin's axiom](https://diposit.ub.edu/bitstreams/6c6103b3-c1cd-49c3-ae87-d2961804eb28/download).
The proof above gives the precise fixed-product and cone version used here.

## 2. Applying the axiom before a full Hechler step

Work in M. Let E be a complete Boolean algebra with a classically sweet
dense presentation, and let A be a specified complete subalgebra of E.
In the A-extension let Q=E/G_A. For a nonempty ground set I define

    T_I = RO(A * product^{FS}_{i in I} Q_i),

with all vertices copies of E over the same specified A. The canonical
coordinate subalgebras are denoted T_J. The preceding result
[Countable repetition gives good sweet cores](countable_repetition_gives_good_sweet_cores.md),
SHA-256 `545DD170A65778E72A6F1E47E835D37B028626C030E363965CA11C0F0919E4FC`,
establishes ccc of these algebras and ccc of all finite powers of Q in
the A-extension. That result uses the published sweet amalgamation
theorem with the specified embeddings.

It follows from Theorem 1, applied in the A-extension, that for every
J subset I of size greater than omega_1,

    T_J forces coneFA_omega1(T_I/G_(T_J)).                  (2)

Here the quotient is the fixed product Q^(I\J). Theorem 1 applies to
the actual new families of dense sets in the T_J-extension.

Now append a full ordinary Hechler real d, and put

    B = RO(T_I * H_d^full),
    S_J = RO(T_J * H_d^full).                              (3)

The full forcing in S_J is computed in the T_J-extension. Its embedding
in B uses the same terminal real d. It is the specified old-Hechler
embedding after the remaining product, not a re-embedding of d.

We use Theorem 1 of
[A forcing axiom criterion for arbitrary old Hechler quotients](forcing_axiom_old_hechler_quotients.md),
SHA-256 `F15A90A45B155DAC33F087C367B73DD5BF264376305B752A74EB88D231C021F6`.
For a ccc R satisfying coneFA_omega1 in U, it proves

    H^U forces (R*H_full)/H^U has precaliber omega_1.       (4)

Its projection formula evaluates names using one ground filter meeting
omega_1 many deciding requirements. It also verifies completeness of
the old-Hechler embedding. The forcing axiom is used in U, before its
Hechler extension.

**Theorem 2.** For J subset I of size greater than omega_1, S_J is a
complete subalgebra of B with its embedding from (3), and

    S_J forces B/G_(S_J) has precaliber omega_1.            (5)

**Proof.** In U=M[G_(T_J)] set R=T_I/G_(T_J). This is ccc and satisfies
the cone axiom by (2). Over U, the relevant diagram is exactly

    H_d^U  completely embeds in  R*H_d^full.

Apply (4) in U, then factor back through T_J. This gives both the
specified complete embedding in (3) and (5). In particular no forcing
axiom is asserted after adjoining d.

## 3. A bound on the number of generators of the cores

Recall that KCap_kappa(B) means that every X subset B of size at most
kappa is contained in a complete subalgebra S, generated as a complete
algebra by at most kappa elements, such that S forces B/G_S Knaster.
Complete generation is different from forcing density.

**Corollary 3.** Suppose in addition that E is countably generated as
a complete algebra. For every infinite cardinal kappa>omega_1,

    KCap_kappa(RO(T_I*H_full)) holds.                      (6)

In particular the successor has KCap_omega2.

**Proof.** Fix X subset B of size at most kappa. If |I|<=kappa, the
whole B is at most kappa-generated, so take S=B. Otherwise represent
each x in X by a countable antichain of normalized conditions of
T_I*H_full. For each bound name collect all Boolean coefficients of
countable antichains deciding its values. Express those coefficients,
and the initial T_I-components, by countable antichains of finite
normal forms in T_I. Their vertex indices form a set of size at most
kappa. Choose a J of size exactly kappa containing those indices.

Every collected bound is a T_J-name, and the relevant normalized
conditions belong to S_J. Completeness preserves their joins, so
X subset S_J. The union of countable generating sets for the E-vertices
in J completely generates T_J. It includes A through any one vertex.
Adding the Boolean values of the integer coordinates of d completely
generates S_J over T_J: the generic Hechler filter is determined by d
and the preceding generic filter. Thus S_J has at most kappa complete
generators. Equation (5) proves that its remainder is Knaster.

In the mixed case E=RO(C_x*H_h^full) and A=RO(H^M), E is countably
generated by the two generic reals. The corollary therefore applies to
the canonical shared-h amalgam followed by a new full Hechler real d.
It concerns that actual full successor, not an ambient replacement
of the canonical amalgam by a joint Cohen preextension.

## 4. A restored Cohen axiom and the small-core limitation under CH

Continue with this mixed E and A. The retained result
[XOR in shared Hechler amalgams](xor_in_shared_hechler_amalgams.md),
SHA-256 `FB4B2CC03AF315102397CB718207490B3B4EC91420EC01B25B756BC86EE03D95`,
proves in N=M[h] that Q^2 has a specified full-support Cohen factor,
whose real is the XOR of its two vertex Cohen reals.

This regular embedding of the fixed countable Cohen forcing persists
after further forcing when the target remains the fixed old Q^2.
For every old target condition there is an old Cohen reduction: all
stronger Cohen conditions are compatible with that target condition.
The same reduction witnesses predensity for any newly formed maximal
Cohen antichain. Finite-support products of these reductions show that
the fixed Q^(2 times omega_1) has a regular C_omega1 subforcing in such
extensions as well.

**Corollary 4.** If |J|>omega_1, T_J forces

    FA_C = MA_omega1(Fn(omega_1,2,<omega)).                 (7)

Apply Theorem 1 to P=Q and L=2 times omega_1 in N. Transfer the forcing
axiom to the indicated regular Cohen subforcing. Explicitly, for a
dense set D in that Cohen forcing, the target conditions below some
image of a member of D form a dense set. A filter meeting these target
sets selects a finitely compatible collection of Cohen conditions.
Their finite unions generate a Cohen filter meeting all the given D.
This verifies the transfer even for new dense families.

Thus the failure of FA_C just after the old Hechler real h is not
permanent. These further canonical product generics restore it. A
subsequent full Hechler real d again destroys FA_C, by the retained
[Hechler destruction theorem](hechler_destroys_uncountable_cohen_axiom.md),
SHA-256 `1F518ABB6F6D2C55986BA9DB0849A9C8379B25922BE1400F2659CD1198376280`.
This is compatible with (5), which used the axiom before adjoining d.

There is also a precise limitation on applying the same criterion to
the small coordinate cores. Assume M satisfies CH and |J|<=omega_1.
Then T_J has a dense subset of size at most omega_1 and is ccc. Indeed
each E-vertex and A has such a presentation under CH, and finite normal
forms give that size bound for the amalgam. Counting nice names gives
CH in M[G_(T_J)].

If I\J contains at least two coordinates, its fixed quotient Q^(I\J)
still has the regular Cohen factor from one pair. It cannot satisfy
coneFA_omega1 there. Otherwise the transfer just given would imply
MA_omega1 for the countable Cohen forcing, contrary to CH. For the last
contradiction, enumerate all reals by omega_1 and require a Cohen filter
to decide every coordinate and differ from each enumerated real.
Each is a dense requirement, and no such filter exists in that model.

This proves failure of the forcing-axiom hypothesis at those small
coordinate cores. It does not prove that their Hechler quotients fail
Knaster, and it does not refute KCap_omega1 by another construction.

## 5. The remaining endpoint question reduces to countably many extra coordinates

Fix J subset I with |J|>omega_1 and use B and S_J from (3). Let F be a
specified complete subalgebra of B containing S_J such that S_J forces
F/G_(S_J) to be single-Cohen forcing.

**Lemma 5.** There is a countable K subset I\J such that

    F is a complete subalgebra of S_(J union K),

and the assertion that F forces B/G_F Knaster is equivalent to the
assertion that F forces S_(J union K)/G_F Knaster.

**Proof.** Choose countably many Boolean values that completely generate
F over S_J, for example the values of the bits of its relative Cohen
real. A name for the isomorphism with Cohen forcing can be chosen in M
by the forcing maximum principle. Each chosen Boolean value in B has a
countable support of vertex indices, by the same antichain and bound-name
capture used in Corollary 3. Collect the indices outside J into K.
Then S_(J union K) contains the chosen generators and all of S_J, and
completeness gives the displayed inclusion.

Theorem 2 makes B/G_(S_(J union K)) Knaster in the S_(J union K)-extension.
In the F-extension, factor B/G_F through S_(J union K)/G_F. If that first
quotient is Knaster, two-step composition gives the result for B/G_F.
Conversely it is a complete subforcing of B/G_F, so Knasterness of the
larger quotient implies Knasterness of the smaller one. This proves the
equivalence, also below any condition of F.

Thus the remaining test has an explicit form. In U=M[G_(T_J)] let
R=Q^K for countable K, and put

    V = (R*H_d^full)/H_d^U    in U[d].

Theorem 2 makes V precaliber omega_1. To settle all the relative Cohen
endpoints at S_J it suffices to show that every specified complete
single-Cohen factor of each such V has a Knaster quotient. Precaliber
alone has not supplied that further conclusion here. The smallness of K
does not make its fixed forcing R a countable poset or a sweet forcing.

## 6. What this advances in the consistency construction

Theorems 1 and 2 discharge the old-Hechler quotient criterion for a
specific family of canonical mixed constructions. Corollary 3 gives
cores of a fixed size bound with good remainders after their full
Hechler successor. This is a genuine successor result for KCap_omega2.

The selected S_J need not be sweet, and (5) does not imply that every
relative Cohen endpoint above S_J has a Knaster remainder. No closure
of these cores under a second full Hechler step is proved. The existing
tree-capture theorem can use KCap_kappa only when its endpoint quotient
hypotheses have separately been established; see
[Small Knaster-tail cores in canonical tree amalgams](small_knaster_core_tree_capture.md),
SHA-256 `2570D2064B91EE55536F9764BDEF795B4DD37E57FC4FBAFEDB776F41BBCDF7B3`.

Accordingly (6) cannot replace the stronger endpoint invariant in the
Shelah repair. Nor does the larger generator bound settle the original
omega_1-base requirement. Lemma 5 isolates the relative endpoint problem
to countably many extra coordinates. An operation that can be repeated
while preserving this endpoint control is also needed. The consistency
conclusion is still unproved.
