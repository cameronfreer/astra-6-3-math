# Borel terminal masks of a raw cutoff Cohen factor

17 October 2026. Proof submitted for independent review.

Every old Borel mask of the terminal real preserves the Cohen genericity of a preceding raw cutoff Cohen real. This includes masks coding the entire terminal real and masks depending on its half-digit magnitude. The proof does not establish Knasterness of the full quotient by the resulting factor.

## A centered-translation lemma

Work in an arbitrary model M. Let

    L=RO(Cohen_x * H_b^full),

where the Hechler forcing is computed in M[x]. Let h:omega^omega -> 2^omega be an M-coded total Borel map, interpreted by its code in forcing extensions. Put

    y=x XOR h(b).

Then y is Cohen over M, with full support: its Boolean values give a complete embedding of the usual single-Cohen algebra into L.

To prove this, suppose a positive condition forces y into an M-coded closed nowhere dense set K. Strengthen it to the form

    q=(s,(t,dot F)),

with an actual finite Cohen stem s and actual finite Hechler stem t. The lower-bound name dot F is a total Cohen name; it may be chosen arbitrarily outside s. For every finite-support binary real a with a restricted to length(s) equal to zero, translation x -> x XOR a fixes the first condition s. It lifts through the full Hechler iteration by translating bound names and fixing the canonical real b. Denote the resulting automorphism by sigma_a.

The code of h belongs to M, so sigma_a fixes h(b). Therefore

    sigma_a(y)=y XOR a,
    sigma_a(q) forces y XOR a belongs to K.

All these translated conditions have the same two stems s,t. Every finite family of them has a common extension: retain those stems and take the pointwise maximum of their translated bound names. It follows that every finite intersection of the compact sets

    K XOR a,  a finite-support and zero on length(s),

is nonempty. Nonemptiness of each such finite compact intersection is absolute; equivalently, an empty intersection could not contain y in any extension. Compactness in M now gives a point z in their total intersection. Hence K contains

    {z XOR a : a finite-support and zero on length(s)}.

This set is dense in the basic clopen set determined by z restricted to length(s). Closedness puts that whole clopen set inside K, contradicting nowhere density.

Thus no positive condition can put y into any M-coded closed nowhere dense set. Applying this to the countable closed cover of every M-coded meager set proves Cohen genericity.

Full support is separate and also explicit. For any length n, some binary word of length n has positive y-value because these finitely many values join to one. Arbitrary finite-support translations of x lift as above, fix b and h(b), and act transitively on the length-n words of y. Consequently every finite y-word has positive value. Together with genericity, this gives the full complete Cohen embedding.

Only finite-support translations were used. In particular, the argument does not assert that x is Cohen over M[b].

## Application to the actual pure-Hechler algebra

Use the established setting

    A=RO(P_delta),  M=V[G_A],
    I=RO(P_omega1), B=RO(P_omega1*H_b^full),

for countable delta. Choose an A-old countably infinite sequence of distinct tail coordinates gamma_j, and let

    N_gamma=min{N: for every n>=N, d_gamma(n)<=b(n)},
    x(j)=N_(gamma_j) mod 2.

The following reviewed inputs concern these specified embeddings.

* `raw_cutoff_parity_cohen_quotient.md`, SHA-256 `C60726D73896C57B8D100C930FD3FC8FDC84CCE99C6F6F3D3E3D9A6F7B7F8BCF`, proves that x is a full-support Cohen factor over A.
* `cutoff_factor_terminal_hechler_genericity.md`, SHA-256 `68B839B804BD0ABCCE6B481763A1FA894758DB8C4B737CFD492D759348FE05CD`, proves the exact complete factorization

      J_X=<A,x,b>_complete = A*Cohen_x*H_b^full.

Apply the lemma in M. For every A-old total Borel h define

    y=x XOR h(b),  C_y=<y>_complete.

Then C_y is an actual complete single-Cohen factor of B, and

    <A,C_y>_complete = A*Cohen_y

with full support. These statements hold in ZFC and require no dominating-number hypothesis. An A-name for h causes no change: the proof is carried out in the A-extension and the lifted translations fix that model and its interpreted code.

The selected block and the code are captured by a countable initial stage eta. Consequently y belongs to the actual old terminal envelope T_eta. This constructs specified mixed Cohen factors within the scope of the original problem.

The conclusion also applies to every old-terminal real r in M[b] represented by an M-coded Borel function of b: x XOR r is Cohen over M. It does not say that this masked real is Cohen over M[b] or over the full preterminal model.

## Half-digit masks and masks recovering the terminal real

Taking

    h(b)=h_0(floor(b/2))

answers the Cohen-genericity part of the half-digit question for every A-old total Borel h_0. No independence of raw x over I[floor(b/2)] is used.

For a more stringent candidate, let h be an A-old Borel injection from omega^omega into 2^omega with an old Borel inverse on its image. A concrete choice concatenates b(n) ones followed by a zero. Since x XOR y=h(b),

    <A,x,y>_complete = <A,x,b>_complete = J_X.            (1)

Both x and y are Cohen over M. They are not an independent Cohen pair over M. Otherwise their join would be a Cohen extension of M, whereas (1) contains b, which dominates every M-real. Cohen forcing adds no real dominating all M-reals.

The same argument shows that no complete single-Cohen algebra over A can contain both specified factors. This concerns simultaneous containment and independence, not failure of the quotient by either factor separately.

For orientation, the reviewed countable-block gap theorem gives

    J_X forces B/J_X nowhere Knaster

under its exact hypothesis d^(M[x])=omega1; ground CH suffices. Its source is `cutoff_cohen_terminal_gap_corollary.md`, SHA-256 `C0F102A02A8B273E69DD93E90674BFE9C102FB602D9A9A322C8B7F8DF3909009`. This bad further quotient does not imply that B/C_y is non-Knaster. Knasterness need not pass to a further quotient by an arbitrary complete subalgebra. The present note makes no such inference.

## The remaining actual pair obligation

Let pi_(C_y) be the upper Boolean projection in the actual full B. The common-certificate criterion, `common_cohen_pair_certificates.md`, SHA-256 `95B52332FCA06573625B20993DE192A0457935E62DEA6C89E01EEFA3A2A50067`, states the exact remaining question.

For every ground uncountable indexed family (q_alpha) from an actual dense presentation of B and every positive finite y-condition c with

    c <= pi_(C_y)(q_alpha) for every alpha,

must there be a ground uncountable S and one finite y-condition e<=c such that

    e <= pi_(C_y)(q_alpha meet q_beta)
    for every distinct alpha,beta in S?                (2)

A negative answer must supply an actual family failing (2). The translation proof above supplies no such family and proves no instance of (2) for arbitrary B-conditions. It uses centered translates inside the short complete factor J_X. It does not construct automorphisms of the full B extending these translations while retaining compatible presentations of arbitrary earlier-dependent bound names.

The new established result is the actual Cohen embedding for every old Borel terminal mask, including the injective full-terminal candidate (1). The Knaster status of B/C_y for arbitrary such masks, the unrestricted mixed-Cohen quotient theorem, and the full consistency repair remain open.
