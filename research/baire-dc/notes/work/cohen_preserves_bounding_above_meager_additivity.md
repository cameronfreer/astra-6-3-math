# Cohen preservation of bounding and the mixed quotient consequence

2 November 2026. Author derivation and author check only. No independent
review or formal verification. The general mixed Cohen-factor question
and the repair of Shelah's result remain open. Earlier notes are unchanged.

The countable Cohen-preextension theorem needs only

    b > omega_1 and cov(M) > omega_1.                       (1)

Here M denotes the meager ideal on a Polish space of reals. Equivalently,
by add(M)=min(b,cov(M)), the hypothesis is add(M)>omega_1. A direct
forcing argument proves that one Cohen real preserves b>omega_1 under
(1). This replaces the use of p>omega_1 in the earlier proof.

For an arbitrary number of preliminary Cohen coordinates, the retained
argument works under b>omega_1 together with the fixed Cohen axiom
FA_C=MA_(omega_1)(Fn(omega_1,2,<omega)). We do not assert here that this
conjunction is strictly weaker than MA_(omega_1)(sigma-centered).

## 1. A direct preservation lemma

Work in a transitive ZFC model W. Let C=2^{<omega}, ordered by extension,
and let lambda be an infinite cardinal with

    lambda < min(b,cov(M)) in W.

**Lemma 1.** C forces that every lambda-indexed family in omega^omega
is eventually bounded.

Fix C-names (f_dot_alpha:alpha<lambda) for total members of omega^omega.
Names initially defined only below one condition can be totalized on
its Boolean complement, so this suffices below every starting condition.
All choices in the next three paragraphs take place in W.

Enumerate C as (p_i:i<omega). For each alpha,n choose a maximal antichain
A_(alpha,n) deciding f_dot_alpha(n). Its cylinders form a dense open
subset U_(alpha,n) of 2^omega. There are at most lambda such open sets.
Since lambda<cov(M), their intersection meets every nonempty cylinder.
Indeed, a failure in [p_i] would give a cover of that copy of Cantor
space by at most lambda nowhere dense sets.

For every i choose a real x_i in [p_i] belonging to all U_(alpha,n).
Put t^i_m=x_i restricted to |p_i|+m. For each alpha,n,i let

    k_alpha(n,i) = least m such that t^i_m decides f_dot_alpha(n),
    v_alpha(n,i) = the integer decided there,
    h_alpha(n,i) = max(k_alpha(n,i),v_alpha(n,i)).

The first number exists because x_i meets the chosen antichain. Its
value and all later decisions along x_i agree. No x_i is claimed to
be Cohen generic over W; it meets just the selected family of open sets.

Fix a bijection between omega and omega times omega. Since lambda<b,
there is g:omega times omega -> omega such that for every alpha,

    h_alpha(n,i) <= g(n,i) for all but finitely many pairs (n,i).  (2)

Define ground Cohen conditions

    r_(n,i) = t^i_(g(n,i)).

For each n the set {r_(n,i):i<omega} is dense in C. Given p_i, its
corresponding r_(n,i) extends it. This assertion concerns density;
the set need not itself be closed under further strengthening.

Now let G be C-generic over W. For every n choose the least i_n with
r_(n,i_n) in G, and define in W[G]

    H(n) = g(n,i_n).

Fix alpha. The exceptional set of pairs in (2) is finite. Therefore
for all sufficiently large n the pair (n,i_n) is not exceptional,
regardless of how large or variable i_n is. For every such n,
r_(n,i_n) extends t^(i_n)_(k_alpha(n,i_n)), so it decides

    f_dot_alpha(n) = v_alpha(n,i_n) <= g(n,i_n) = H(n).

As that condition belongs to G, f_alpha[G]<=*H. The same H bounds every
member of the named family. This proves the lemma. C preserves cardinals,
so the index lambda has its intended size in the extension.

In particular,

    b,cov(M)>omega_1 implies C forces b>omega_1.             (3)

The conclusion is about new families as well as old ones. It does not
claim that C is omega^omega-bounding or that g alone bounds the values.
The final bound H uses the generic choices i_n.

## 2. Relation to a published preservation theorem

There is a second route to (3). Under (1), every ground set of at most
omega_1 reals is Hurewicz and Rothberger. Miller, Tsaban, and Zdomskyy
prove that a Hurewicz space with G_delta points remains Hurewicz after
one Cohen real exactly when it is Rothberger. See
[Theorem 5.2, arXiv v4, printed pages 16 to 19](https://arxiv.org/pdf/1310.8622).

Code the omega_1 many names by reals listing their deciding antichains
and integer labels. At a fixed Cohen generic, evaluation is continuous
on this ground set of codes: finitely many matching antichain entries
decide a finite output prefix. The preserved Hurewicz property bounds
its continuous image in omega^omega. This supplies a separate route
to the same lemma, but the direct proof in Section 1 uses no external
selection-principle preservation theorem.

## 3. Countable Cohen preextensions and all complete factors

For a ground set I put

    C_I = Fn(I,2,<omega),
    B_I = RO(C_I * H_full).

H_full is ordinary Hechler forcing computed after the entire Cohen
preextension. Strong caliber means indexed caliber (omega_1,omega_1):
every omega_1-indexed positive family has an uncountable set of indices
with one common positive lower bound.

**Theorem 2.** Suppose (1) holds and I is countable. Then B_I has strong
caliber, and every complete subalgebra F<=_c B_I forces that B_I/G_F has
strong caliber. In particular every such quotient is Knaster.

If I is infinite, C_I is equivalent to one Cohen real. If I is finite,
it is finite atomic forcing. Thus Lemma 1, or the ground hypothesis in
the atomic case, gives C_I forces b>omega_1.

Full H has strong caliber when b>omega_1. Thin an uncountable family
(s_alpha,f_alpha) to a fixed stem s. Bound its functions eventually,
then thin to one eventual cutoff and one finite initial segment of
the functions. A finite correction of the eventual bound now bounds
all remaining functions pointwise. The condition with stem s and this
corrected function extends that entire uncountable subfamily.

A countable forcing followed by a forcing forced to have strong
caliber has strong caliber. Thin to one first condition, choose a name
for an uncountable set and its second-step common bound, and select
membership witnesses for uncountably many possible indices. A single
first condition occurs uncountably often among these witnesses. Paired
with the named second-step bound, it is the required common extension.

Finally, strong caliber passes through arbitrary complete quotients,
including families newly named over F. For each index decide a surviving
old representative b_alpha below some a_alpha in F and apply strong
caliber in B_I to a_alpha meet b_alpha. The projection of the resulting
common positive bound forces it to survive below all the selected
representatives. The full proof is in
[Caliber through arbitrary complete quotients](caliber_through_arbitrary_complete_quotients.md).
This proves Theorem 2 without any generation restriction on F.

Let A=RO(H^W)<=_c B_I be the specified old-terminal embedding retaining
the same Hechler real d. Theorem 2 applies to F=<A,c> for every relative
Cohen endpoint c, with no restriction on its reader. It actually applies
to complete factors of B_I that are not relative Cohen extensions.

## 4. Arbitrarily many preliminary Cohen coordinates

**Theorem 3.** Suppose W satisfies

    b>omega_1 and FA_C.                                    (4)

Let I be any ground set. Every countably completely generated complete
F<=_c B_I forces that B_I/G_F has precaliber omega_1, hence is Knaster.
In particular this holds for every specified mixed factor <H^W,c>.

FA_C gives the cone forcing axiom at omega_1 for every C_K. For each
given family of dense sets, choose countable maximal antichains refining
them. Their union uses at most omega_1 coordinates. Apply FA_C on those
coordinates, using homogeneity for cones, and extend the resulting
filter to C_K. In particular the countable-coordinate case gives
cov(M)>omega_1. Thus (4) supplies (1).

Every countably completely generated F<=_c B_I is contained in B_J
for some countable J subset I in W. Each Boolean generator is a countable
join of normalized iteration conditions. Each name for a Hechler bound
uses countably many Cohen coordinates. The union of these supports is
countable. The inclusions B_J<=_c B_I are the specified complete
inclusions with the same terminal d, so complete generation captures F.

By Theorem 2, F forces B_J/G_F has strong caliber. In W[C_J], the
fixed-poset cone axiom for C_(I minus J) still holds. To check this
preservation, for each countable Cohen condition s and each named dense
open set D_dot_xi of a fixed ground poset R use the ground dense set

    E_(xi,s)={r in R: some t<=s forces r in D_dot_xi}.

A ground filter meeting these omega_1 many sets is forced to meet
every D_dot_xi. The conditions witnessing that fact are dense in Cohen
forcing. This concerns an external countable forcing and a fixed R.

Apply the retained
[old-Hechler quotient theorem](forcing_axiom_old_hechler_quotients.md)
inside W[C_J], with R=C_(I minus J). It gives

    B_J forces B_I/G_(B_J) has precaliber omega_1.

In the F-extension factor B_I/G_F through B_J/G_F. The first quotient
has strong caliber and the second is forced to have precaliber.
Two-step preservation of precaliber finishes the proof. These are the
same support, embedding, and iteration arguments detailed in
[the earlier mixed Cohen-preextension theorem](all_mixed_cohen_preextensions_under_sigma_centered_ma.md),
Sections 3 to 5. Their ground assumptions have now been isolated as (4).

The factor <H^W,c> is countably completely generated by the digits of
d and c. Thus this statement covers the arbitrary mixed endpoint,
including all quotient families whose supports go beyond the support
of that endpoint.

## 5. Consequences and remaining gap

Theorem 2 removes the sigma-centered forcing axiom from the countable
Cohen-preextension case. The direct proof needs eventual bounding and
the countable-Cohen dense-set axiom, both at omega_1. This avoids using
p>omega_1 for that case. Theorem 3 isolates an additional fixed-poset
axiom for the uncaptured Cohen coordinates. No strict separation of
(4) from MA_(omega_1)(sigma-centered) is proved here.

The distinction matters because
[cofinal restoration of the full sigma-centered axiom](cofinal_sigma_centered_ma_obstruction.md)
is incompatible with the proposed same-real all-BP model over L in the
specified ccc construction. The new proof does not require that axiom
for its countable cores. It does not prove that the construction can
maintain (1), (4), or suitable cores at every required stage.

There are three concrete limits. First, the present Luzin preparation
has b=omega_1, so even (1) is unavailable there. Second, the actual
preforcings in the wide construction need not be Cohen. Third, replacing
the preforcing by full H yields a two-Hechler algebra which is nowhere
strong-caliber, even over a ground satisfying (1). The stronger property
used in Theorem 2 is therefore unavailable in that next case; see
[the mixed Hechler boundary](strong_caliber_factor_law_and_mixed_hechler_boundary.md).
This failure alone is not a failure of Knaster.

The unresolved task remains an uncountable compatibility argument for
arbitrary relative Cohen endpoints over the specified old terminal H
when the preforcing is H or a general prepared quotient product. No
counterexample in that prepared setting and no full consistency repair
is claimed by this note.

## 6. Frozen local inputs

    all_mixed_cohen_preextensions_under_sigma_centered_ma.md
    5252E2CF400B4CDDD9E4688F4EAE8B9F8AFE2D140D8E5EE8F50AB518F456B220

    caliber_through_arbitrary_complete_quotients.md
    1E3F28580490BDE3B866C9D90EF3762500CF3B9B46A72216FF5A659E51CA5795

    forcing_axiom_old_hechler_quotients.md
    F15A90A45B155DAC33F087C367B73DD5BF264376305B752A74EB88D231C021F6

    forcing_axiom_transfer_through_old_hechler.md
    F291FEF8D8A69642591B8F6F594C39F8156C686A22CEC512A3205B76DC8A6B42

    cofinal_sigma_centered_ma_obstruction.md
    D04B337747191CFCA39883D03BBA0D911A28EFF7AB9F02CD3888AD39BBD9008C

    strong_caliber_factor_law_and_mixed_hechler_boundary.md
    E42D0B6F1077AB50C8DB21F3261A38AAE1F0354C95F8051C3FE94B1126F251FD
