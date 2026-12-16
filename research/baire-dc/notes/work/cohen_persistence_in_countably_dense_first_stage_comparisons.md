# Cohen persistence in countably dense first-stage comparisons

2 November 2026. Author derivation and author check only. The mixed
Knaster assertion and the full repair of Shelah's result remain open.

The prepared two-Hechler problem has a sufficient condition stated as
preservation of the specified Cohen reader. A countably dense replacement of the first
Hechler forcing can preserve any prescribed omega_1-sized Boolean
diagram, including selected countable joins. If the reader is still
Cohen over the old terminal extension in a sufficiently large such
replacement, that diagram gives precaliber omega_1 for the original
quotient family. No complete embedding of the replacement into the
original two-step algebra is asserted.

## 1. Setup and retained inputs

Work in a ZFC ground W with

    b^W > omega_1 and cov(M)^W > omega_1.                 (1)

Let H be ordinary Hechler forcing with unrestricted stems. Put

    P=RO(H_a^W),   B=RO(H_a^W * H_d^(W[a])),
    A=RO(H_d^W) <=_c B.

The embedding of A keeps the terminal real d. Let c be a fixed B-name
which is Cohen over W[d], with full support, and let F=<A,c>_complete.
Fix countable maximal B-antichains deciding the bits of c, with their
labels. Fix normalized presentations of their conditions and nice
first-stage names for their terminal bounds. These choices specify the
reader to be reinterpreted below.

For a ground function g define

    R_g={(s,f) in H^W : f<=*g},
    S_g=RO(R_g * H_full).

R_g need not be a countable set. It has the countable dense subset whose
bounds are finite upward modifications of g. It is atomless and hence
forcing equivalent to one Cohen real. The second iterand in S_g is full
Hechler forcing in the R_g-extension. A embeds completely in S_g with
the same d, by the specified old/full Hechler embedding.

We use the following checked inputs.

- [The selected-antichain argument](weaker_hechler_axioms_and_preparation.md),
  Section 1. At most omega_1 maximal H-antichains and specified H-conditions
  have all their bounds eventually below one g. They remain maximal or
  positive, respectively, in R_h for every h>=*g.
  SHA-256 `360E2D2D21C67C9AD6B81CF83DA10D8007DD1937984E2CEBD76DA5AF3B3FDFE5`.
- [Ranked evaluations](ranked_evaluations_two_hechler_quotients.md),
  Sections 1 and 2. A countable H-antichain has countable well-foundedness
  certificates for maximality. Coordinate decisions together with
  ordinal rank decisions preserve those certificates under evaluation.
  SHA-256 `60DD4D5699A1619622ECE82FDB4F6069675B1AECF3E1BEFC20F9D544C6445E80`.
- [Cohen preservation of bounding](cohen_preserves_bounding_above_meager_additivity.md),
  Sections 1 and 3. Under (1), a Cohen real forces b>omega_1, and a
  countable forcing followed by full H has indexed caliber
  (omega_1,omega_1). Consequently every S_g has this strong caliber in W.
  SHA-256 `179D38FA818E2EAC0D721AED3D3A959E6D12CC62F2A6C03EDA0084C1E971E876`.

## 2. Preserving selected two-step antichains

**Lemma 1.** Let C be at most omega_1 normalized B-conditions, and let
K be at most omega_1 countable maximal B-antichains. Include their
conditions in C. There is g_0 such that, for every g>=*g_0:

1. Every condition in C has a valid reinterpretation in S_g.
2. Finite compatibility of conditions from C is preserved and reflected.
3. Every antichain in K remains a maximal antichain in S_g.

The reinterpretations use the fixed nice first-stage names. There is
no assertion about antichains outside K.

**Proof.** Write a normalized condition as (p,s,f_dot), with p a basic
H-condition and s a fixed terminal stem. Include every coordinate
deciding antichain for the nice name f_dot, and include p itself.

For a selected maximal B-antichain (p_i,s_i,f_dot_i), its interpretation
after the first stage is the countable H-array with entry (s_i,f_i) when
p_i belongs to the first generic, and a zero entry otherwise. P forces
this array to be a maximal H-antichain. Indeed, a positive first-stage
condition and a terminal condition witnessing failure would contradict
maximality of the original B-antichain.

Choose P-names for rank functions on the countable trees certifying
maximality of this array. Include deciding antichains for all their
ordinal values, all array coordinates, and its activation bits. Each
ordinal name has countably many possible values since P is ccc. Thus
each certificate can, if desired, use labels in one fixed ground
countable ordinal. No common countable rank bound for all members of K
is required.

All this uses at most omega_1 many H-conditions. Choose g_0 eventually
above their bounds. In R_g for g>=*g_0, the selected first-stage
antichains are still maximal. Their generic decisions evaluate all the
names. A finite violation of a code relation or a strict rank inequality
would be forced by finitely many compatible selected decisions in P,
which is impossible. The evaluated rank functions therefore certify
maximality of each selected terminal array, including in the full
terminal Hechler forcing.

The activation bits also have the correct interpretation. The positive
deciding conditions can be chosen below p_i; the negative deciding
conditions are incompatible with p_i. Both facts persist in R_g.
Consequently the evaluated terminal array describes precisely the
reinterpretations of the original antichain conditions. This proves
items 1 and 3.

For item 2, finitely many terminal stems must form a chain. Let s be the
longest. Compatibility is equivalent to existence of a first-stage
common extension of the p_i which forces the finitely many inequalities

    f_i(n)<=s(n),  |s_i|<=n<|s|.

Choose entries from the selected coordinate-deciding antichains to
witness these inequalities. Their compatibility with the p_i is a
finite compatibility test in H. Every bound in this finite list is
eventually below g. Any common H-extension can therefore be replaced
by one in R_g, retaining a legal common stem and taking a finite maximum
of the bounds. Conversely an R_g common extension is an H common
extension. This proves the equivalence for every finite arity.

In particular, positive original conditions remain positive. The rank
certificates in the preceding paragraphs are needed for maximality;
the finite compatibility calculation alone would not prove item 3.

## 3. Preserving small Boolean diagrams

**Lemma 2.** Suppose D is a Boolean subalgebra of B of size at most
omega_1, and L is at most omega_1 specified countable-join identities
between elements of D which hold in B. There is g_0 such that for every
g>=*g_0 there is an injective Boolean homomorphism

    phi_g:D -> S_g

preserving every identity in L. Specified normalized conditions in D
can be sent to their reinterpretations. The fixed c-bit antichains can
also be retained, giving a total binary name c_g in S_g. Specified old
terminal H-conditions are sent to those same terminal conditions.

**Proof.** For each b in D choose a countable antichain C_b of normalized
conditions whose join is b, with C_0 empty. If b is a specified normalized
condition, choose C_b={b}. For a prescribed c-bit value use the selected
bit-deciding antichain members with the corresponding label. Include
C_b union C_(not b) among the maximal antichains to be preserved. It is
maximal because its original join is 1.

For each designated identity b=join_n b_n, choose a countable maximal
B-antichain whose members lie either below not b or below one b_n.
These alternatives are dense. Add all these antichains and their
conditions to Lemma 1. Define phi_g(b) to be the join in S_g of the
reinterpretations of C_b.

Finite compatibility preservation gives the Boolean laws. For example,
conditions below b are incompatible with all members of C_(not d) when
b<=d. The preserved maximal antichain C_d union C_(not d) then puts their
reinterpretations below phi_g(d). For meets, a member of C_b, a member
of C_d, and a member of C_(not (b meet d)) cannot have a common extension
in B. The same is true in S_g. This proves

    phi_g(b) meet phi_g(d) <= phi_g(b meet d).

The other inequality follows from order preservation. The retained
complement antichains give complements and the unit. A nonzero b has a
positive condition in C_b, whose reinterpretation is positive, so the
homomorphism is injective.

For a designated countable join, its extra maximal antichain shows that
the complement of phi_g(b) together with the phi_g(b_n) has join 1.
Order preservation gives the reverse inclusion. Thus that countable
join is preserved. This proves the lemma.

The lemma preserves specified countable joins, not all countable joins
in D. D may have more than omega_1 countable subsets. Complete embedding
of D's Boolean completion would be a different assertion.

## 4. The quotient transfer calculation

Here is the Boolean argument used to transfer a family. Suppose S is a
complete algebra with strong caliber, phi:D->S is as above, and there is
a complete Boolean homomorphism j:F->S agreeing with phi on D intersect F.
It need not be injective on all of F.

Let a_alpha in F and b_alpha in B, for alpha<omega_1, satisfy

    x_alpha=a_alpha meet b_alpha > 0.

Assume D contains the x_alpha, the a_alpha, and

    p_u=pi_F(meet_(alpha in u) x_alpha)

for every nonempty finite u. Then there are an uncountable ground set J
and a positive h in F such that

    h<=a_alpha for alpha in J,
    h<=p_u for every nonempty finite u subset J.          (2)

To prove this, strong caliber in S supplies one r>0 below phi(x_alpha)
for all alpha in an uncountable J. For each finite u subset J,

    r <= phi(meet_(alpha in u) x_alpha) <= j(p_u).

Also r<=j(a_alpha). The kernel of a complete homomorphism is principal.
Let k be the complement of the join of that kernel. Then j restricted
to F|k is a complete embedding with image j[F]. Project r to this complete
image and take its inverse h in F|k. This h is positive. Projection is
below each displayed j(p_u) and j(a_alpha), so order reflection on F|k
gives (2).

Thus h forces that the x_alpha for alpha in J survive and form a centered
family in B/G_F. This conclusion is precaliber, not strong caliber of
the original quotient. The element r need not be an image of a B-element.

## 5. A sufficient condition for arbitrary endpoints

Choose g_c large enough for the fixed bit presentation of c to be valid
in every S_g with g>=*g_c, as supplied by Lemma 1. Consider the following
property of that reader:

    For every g_0>=*g_c there is g>=*g_0 such that
    S_g forces c_g is Cohen over W[d].                   (CP)

The forcing assertion is on all of S_g. Positive Cohen support on just
one cone of S_g is not the stated hypothesis. Full support as a name
over A is not required in (CP).

**Theorem 3.** Under (1), (CP) implies

    F forces B/G_F has precaliber omega_1.

**Proof.** Work below any F-condition a_0 forcing an omega_1-indexed
family of positive quotient conditions z_dot_alpha. For each alpha
choose a_alpha<=a_0 and an old representative b_alpha such that a_alpha
forces b_alpha survives and refines z_dot_alpha. Then

    x_alpha=a_alpha meet b_alpha > 0.

Form a Boolean algebra D of size at most omega_1 containing these
elements, every finite projection p_u from Section 4, and the bits of
d and c. For every included F-element f choose a countable rectangle
decomposition in F,

    f=join_j (h_j meet c_(v_j)),                         (3)

where h_j is an old terminal H-condition and c_v is the finite c-cylinder.
Add those rectangles and h_j to D, close under finite Boolean operations,
and repeat countably often. The resulting D still has size at most
omega_1. There are at most omega_1 identities (3). Preserve them using
Lemma 2, and retain h_j as the same terminal conditions.

Choose a threshold g_0 for this diagram and then g from (CP). S_g has
strong caliber by the retained Cohen-preextension theorem. Since its
terminal d is H-generic over W and c_g is Cohen over W[d], the pair
(d,c_g) induces a complete Boolean homomorphism j:F->S_g. This follows
by evaluating the specified copy F=RO(H^W*C): every ground maximal
antichain is met by the pair. Possible loss of full support is handled
by the kernel in Section 4.

The retained bits and the identities (3) imply that j agrees with phi_g
on D intersect F. Section 4 now supplies h>0 and an uncountable ground J
satisfying (2). Since h<=a_alpha<=a_0, the original z_dot_alpha have their
chosen representatives below h. Every finite collection of the x_alpha
survives there. Hence h forces an uncountable centered subfamily of the
original named family. This works below every a_0, proving the theorem.

Notice that survival below the original deciding a_alpha is not assumed
to transfer to S_g. Positivity of x_alpha transfers, and the one common
S_g-bound produces a new F-condition below all the required a_alpha.
This avoids assuming preservation of the entire projection map.

## 6. What a counterexample would have to do

The contrapositive is a concrete necessary condition. If the actual
mixed quotient fails precaliber, and in particular if it fails Knaster,
then there is g_0 such that for every g>=*g_0,

    S_g does not force c_g is Cohen over W[d].            (4)

For each such g there is a positive S_g-cone and an old A-name for a
closed nowhere-dense subset K_g of Cantor space such that the cone
forces c_g in K_g[d]. Failure of Cohen genericity gives an old dense
open set of finite strings missed by c_g; its avoided-body set is such
a K_g. Choosing a stronger cone fixes the old A-name involved.

This does not say that S_g forces failure everywhere, or that the same
K_g works for different g. Nor does it prove that (4) is possible for an
actual endpoint. Establishing (CP), refuting it for a suitable reader,
or exploiting the necessary obstruction (4) remains research work.

The condition is insensitive to changing the fixed nice presentation
of the original name c on a sufficiently large tail. For each bit retain
both deciding antichains. Also retain the maximal antichain consisting
of the first presentation's positive part and the second presentation's
negative part. Their original joins are complementary. Lemma 1 makes
the two reinterpreted bit values equal beyond one threshold. Thus (CP)
is not an artifact of choosing one of two equivalent nice presentations.

The earlier bounded-terminal-layer obstruction does not refute this
method. Here the first forcing is replaced and the resulting common
bound lies in S_g. The calculation returns only common F-support for
finite B-meets. It does not return a single B-bound for the uncountable
family or place the family in a bounded terminal layer.

## 7. Every selected omega_1 family of Cohen tests is preserved

**Corollary 4.** Given at most omega_1 old A-names K_i for closed
nowhere-dense subsets of Cantor space, there is g_0 such that every
g>=*g_0 satisfies

    S_g forces c_g not in K_i[d] for every i.             (5)

Let U_i be the complementary dense open set. Code its cylinders by
A-values a_(i,v) so that membership is equivalent to the existence of
a finite prefix v whose code value a_(i,v) belongs to the A-generic.
In B, original Cohen genericity gives the countable identity

    1=join_(v in 2^<omega) (a_(i,v) meet c_v).

Include all these values and identities in Lemma 2. Include a countable
old-H decomposition of each a_(i,v), so its image is its specified
terminal value in S_g. The preserved identities now give (5).
An at most omega_1 family of meager codes can be handled by enumerating
their closed nowhere-dense pieces.

Combining (4) and (5), a bad mixed quotient would require failure
witnesses which cannot all be selected from any one fixed omega_1-sized
family of A-meager codes on a cofinal set of g. If such a family supplied
the witnesses cofinally, choose g above both the bad-family threshold
and its avoidance threshold to obtain a contradiction.

This does not prove (CP). The set of all old A-meager codes need not
have size at most omega_1, and preserving each selected family on its
own tail does not give a single comparison preserving all those codes.

## 8. Effect on the full repair

The theorem supplies a new sufficient condition for the outstanding
prepared mixed quotient. It has not established that condition for an
arbitrary relative Cohen reader. The homogeneity and all-Baire-property
construction therefore still lack the required unrestricted endpoint
coverage. The active objective remains the full consistency repair.
