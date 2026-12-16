# Meager covering and arbitrary relative Cohen endpoints

2 November 2026. New author derivation. No independent review or formal
verification. The conclusions below apply to arbitrary relative Cohen
endpoints in the stated configurations, but do not yet prove their
Knaster quotient property.

All models satisfy ZFC. Meager Borel codes are interpreted on all reals
of the ambient model, including reals added after the code was formed.

## 1. A covering lemma between two models

**Theorem 1.** Suppose M subset N and the set of M-reals is nonmeager
in N. Let d be a function eventually dominating every member of
(omega^omega)^N. In any common outer model containing N and M[d],
every meager Borel set coded in N is contained in a meager F_sigma
set coded in M[d]. The inclusion continues to hold in further
extensions with the same codes.

Here d need not be generic. The two hypotheses used are nonmeagerness
of the M-reals in N and eventual domination of the N-functions by d.

**Proof.** It suffices to cover an increasing union of closed nowhere
dense sets F_j whose codes belong to N. Any meager Borel set coded in
N has such a cover in N.

For integers k and j, let D_(k,j) be the set of a in 2^omega for which
there is l>k such that

    [s concatenated with a restricted to [k,l)]
        is disjoint from F_j for every s in 2^k.          (1)

This is open dense in Cantor space, as computed in N. To prove density,
start with any prescribed finite prefix of a, extending it through k
if necessary. Extend its tail successively so that (1) holds for each
of the finitely many s in 2^k. Nowhere denseness supplies each
extension, and later extensions preserve earlier disjointness.

The intersection of the D_(k,j) is comeager in N. Choose an M-real a
in that intersection. In N choose l(k)>k so that (1) holds for j=k.
Define, using only d,

    h(0)=0,
    h(n+1)=max(h(n)+1,d(h(n))).                            (2)

The function h is strictly increasing and belongs to M[d]. Since d
eventually dominates l, for all sufficiently large n,

    h(n+1)>=l(h(n)).                                     (3)

Let

    Z(a,h)={z: for all but finitely many n,
                z restricted to [h(n),h(n+1))
                  differs from a restricted to that interval}.  (4)

This is a meager F_sigma set coded in M[d]. For a fixed cutoff, the
requirement to differ on every later block defines a closed nowhere
dense set. A finite prefix can always be extended to agree with a
on a sufficiently late whole block.

If z belongs to F_j, then for all sufficiently large n both (3) and
h(n)>=j hold. Agreement with a on the nth h-block would imply
agreement through l(h(n)), and hence, by (1), that z is outside
F_(h(n)). This contradicts F_j subset F_(h(n)). Thus z belongs to
Z(a,h), proving the covering.

Disjointness of a basic cylinder from a closed subset of Cantor space
has a finite-tree witness. These witnesses and (3) remain true in
further extensions. The argument therefore covers full interpretations
of the F_j, not just their old points. The same conclusion for the
original meager Borel code follows from absoluteness of inclusion
between Borel codes.

**Corollary 2.** Under the hypotheses of Theorem 1, any real Cohen
over M[d] is Cohen over N.

Indeed, it avoids every M[d]-coded meager Borel set and hence every
N-coded meager Borel set. This conclusion does not require the real
to have a specified form or reader.

## 2. Cohen preextensions meet the nonmeagerness hypothesis

**Lemma 3.** Cohen forcing on any set of coordinates preserves every
ground-model nonmeager set of reals. In particular, the M-reals are
nonmeager in every Cohen extension of M.

For a countable Cohen presentation, suppose a condition forces that
a name (F_j:j<omega) lists closed nowhere dense sets. For each stronger
condition p and each j, let U_(p,j) be the union of basic cylinders
[t] such that some p'<=p forces [t] disjoint from F_j. This is a
ground open dense set: use the forced nowhere denseness inside any
prescribed cylinder, and decide a smaller cylinder and its witness.

There are countably many U_(p,j). A ground nonmeager set X meets their
intersection. For a point x in that intersection and each j, conditions
forcing x outside F_j are dense below the starting condition. Thus
that condition cannot force X covered by the F_j.

For an arbitrary Cohen product, a name for the meager Borel cover
uses only countably many coordinates. Apply the countable case there.
The witnessing nonmembership in the Borel cover remains true after
the remaining coordinates are added.

**Corollary 4.** Let N=M[G] be any Cohen extension, and let d be full
Hechler generic over N. Every real Cohen over M[d] is Cohen over N.
In particular this holds for every relative Cohen endpoint in

    RO(Cohen_I*H_full)/RO(H^M),

with the specified old-Hechler embedding. No assumption on cov(meager)
is needed for this genericity conclusion.

The converse fails. The parity real of d is Cohen over N but belongs
to M[d], so it is not Cohen over M[d].

## 3. A shared Hechler step supplies a nonmeager old set

**Proposition 5.** Suppose M subset N have the same omega_1, and d is
full Hechler generic over N. Then the M[d]-reals are nonmeager in N[d].
In fact M[d] contains a set of size omega_1 which is Luzin in N[d].

Use the Luzin-set conclusion in the remark after Theorem 2.1 of
[Brendle--Judah--Shelah, Combinatorial properties of Hechler forcing](https://arxiv.org/pdf/math/9211202).
Their construction takes an uncountable almost-disjoint family A and
produces the Luzin family {tau_A(d):A in A}. The ordinary-Hechler
paragraph immediately after Main Lemma 1.2 expressly extends the
Section 2 results to ordinary Hechler forcing.

Choose the almost-disjoint family of size omega_1 and its labeling
functions in M. It is still an uncountable almost-disjoint family in N.
Apply the cited result in N. Every resulting real is computed from d
and M-parameters, so the family belongs to M[d]. Its Luzin property is
computed in N[d], which is the larger model required here. If necessary,
transport the family from Baire space to the usual dense G_delta copy
of Baire space in Cantor space; the map has a ground code and preserves
the asserted nonmeagerness and Luzin property.

This uses the stated Luzin conclusion, not an inference that a single
real's failure to be eventually different proves nonmeagerness of a
particular set. The same-ground-cardinal hypothesis keeps the chosen
family uncountable.

## 4. Arbitrary endpoints after finite Hechler blocks

Let M subset N have the same omega_1. Let d_i, i<m, be a finite
sequence, with each d_i full Hechler generic over
N_i=N[d_0,...,d_(i-1)]. Put M_i=M[d_0,...,d_(i-1)]. Old/full Hechler
completeness makes these the corresponding old block models.

**Theorem 6.** If m>=2, every real Cohen over M_m is Cohen over
N_(m-1), the entire model immediately before the final Hechler step.
More strongly, every meager Borel set coded in N_(m-1) has a full
meager Borel cover coded in M_m.

Apply Proposition 5 to M_(m-2) subset N_(m-2) and d_(m-2). Thus the
M_(m-1)-reals are nonmeager in N_(m-1). The final d_(m-1) dominates
all functions of N_(m-1). Theorem 1 and Corollary 2 now apply.

This is an assertion about every relative Cohen endpoint over the
old block. It requires neither the fresh-branch form nor the
branching forcing axiom. It does not prove a quotient chain condition.

## 5. The product factor exposed by preterminal genericity

For one step write B=RO(R*H_full) over M and A=RO(H^M). Suppose the
R-extension satisfies the nonmeagerness hypothesis of Theorem 1.
Let c be any B-name forced Cohen over M[G_A]. Corollary 2 gives

    R forces H_full forces c Cohen over M[G_R].           (5)

Consequently the complete algebra generated inside B by the original
R-factor and c is a copy of R*Cohen with these actual generators.
After normalizing any raw Cohen support over the R-factor, this is
forcing equivalent to the product R times Cohen. In particular its
quotient by the normalized Cohen factor is the fixed old R.

There is a qualification in this formulation. If one wants the product
factor with the original raw output coordinate unchanged, full Cohen
support over R must be checked. Cohen genericity alone can allow a
proper support depending on the R-generic. For example, a first output
bit may be fixed by a preterminal bit. Normalization can depend on R
and need not preserve the original subalgebra generated by c alone.
Thus (5) alone does not justify commuting the original raw C_c with R.

In the R-extension, the quotient of full Hechler forcing by its
specified c-generated Cohen factor is topologically sweet, by the
previously used specified-Cohen quotient theorem. The outstanding
problem is the quotient over the larger factor <A,c>. Genericity over
the preterminal model is useful additional structure; it does not
identify that larger quotient with the known sweet quotient.
