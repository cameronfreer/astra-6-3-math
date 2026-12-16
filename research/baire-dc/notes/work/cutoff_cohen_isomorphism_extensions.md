# Isomorphism extensions for the cutoff Cohen factors

17 October 2026. Author-complete proof awaiting independent review.

The positive cutoff-parity quotient theorem supplies a restricted automorphism-extension theorem with a sigma-centered tail. It applies to the specified factors and their Cohen subfactors. It does not extend an arbitrary Cohen isomorphism in the actual algebra, establish the class L property, or repair the consistency theorem by itself.

## The actual input and its subfactors

Let B=RO(P_omega1*H_b^full). The reviewed theorem in `raw_cutoff_parity_cohen_quotient.md` constructs complete Cohen factors C from the parity of the terminal domination cutoffs at a countable old sequence of distinct coordinates. For each such C,

    C forces B/G_C is sigma-centered.                  (1)

The proof allows arbitrary preterminal and terminal bound names in B. We call only these particular factors, and the subfactors justified next, eligible in this note. This is not a claim that all complete Cohen subalgebras of B have (1).

If C' is a complete Cohen subalgebra of such a C, then C' forces C/G_C' has a countable dense subset, possibly with atoms. The surviving members of a ground countable dense presentation supply a countable dense set in this quotient. In particular it is sigma-centered. The complete factorization

    B/G_C' = (C/G_C') * (B/G_C)

then proves that C' also satisfies (1), with C' in place of C. Two-step iterations of sigma-centered forcings are sigma-centered: refine conditions to decide a centered-cover label for the second component and combine it with a label for the first; finite same-label families have common extensions. No assertion about a general quotient of a sigma-centered algebra is used here.

## The canonical chain

**Theorem.** Let C_0,C_1 be eligible factors in B, and let phi:C_0->C_1 be an isomorphism. There is a complete extension B<=D and an automorphism of D extending phi such that

    B forces D/G_B is sigma-centered.                  (2)

The total D is sigma-centered. Every countable subset of D is contained in a complete sweet subalgebra of D.

For each integer n take a copy B_n of B with embedding j_n. Form the canonical free chain amalgam using the identifications

    j_n(phi(a))=j_(n+1)(a) for a in C_0.                (3)

Construct finite interval amalgams by starting at B_0 and adjoining new copies alternately at the two ends. Each attachment uses the whole specified Cohen algebra on both sides. At the right end the new copy attaches through C_0; at the left end it attaches through C_1. Take the finite-support direct-limit completion of these finite interval amalgams and call it D.

The canonical amalgamation and fixed-quotient facts used here are the retained results in the earlier note on amalgamation (not included), Sections 4 and 8. They identify the quotient at an attachment with the fixed old B/C_i from the relevant C_i-extension. Each has a countable centered cover by (1). Its old cover remains centered after the intervening ccc forcing, since every finite common-extension witness remains a witness. Therefore each attachment quotient is forced sigma-centered.

Consequently D/B_0 is a countable finite-support iteration of forced sigma-centered forcings and is sigma-centered. For completeness, the countable iteration fact can be seen by densely deciding a centered-cover label at each of the finitely many explicit coordinates of a condition. There are only countably many finite supports and finite label assignments. A finite family with the same labels can be combined in increasing coordinate order, using centeredness in the iterand at each step. This proves (2).

The full B is sigma-centered by the retained finite-stem labeling argument for a full Hechler iteration of length omega1+1. Alternatively, the same total stem assignments used in the cutoff quotient proof give its countable centered cover directly. Combining B with (2) shows D is sigma-centered, so all the preceding direct limits are ccc.

Shifting j_n(B) to j_(n+1)(B) preserves every identification (3) and all finite amalgamation relations. It induces an automorphism of the direct-limit completion D. For a in C_0,

    shift(j_0(a))=j_1(a)=j_0(phi(a)),

so this automorphism extends the prescribed phi on the distinguished copy B_0.

## Countable sweet capture

Let Y be a countable subset of D. The ccc just proved allows each member of Y to be represented by a countable antichain of finite vertex normal forms. Collect all their B_n-components, together with the generators of the incident copies of C_0 and C_1, at each vertex. Each vertex receives only countably many requirements.

The retained short-envelope capture for B places these requirements in a complete sweet T_n inside B_n. Form the canonical chain of these T_n using exactly the same edge algebras as in (3). The unchanged-base core amalgamation theorem gives regular embeddings at finite intervals and correct squares between the core and ambient systems. Its direct-limit lemma gives a complete embedding of the core chain into D. Arrange the coherent sweetness models at each attachment as in the retained amalgamation theorem; their countable union has a sweet completion S.

All normal forms used for Y belong to S, and completeness puts Y inside S. This proves the countable sweet capture assertion.

This argument does not show that S forces D/S Knaster. In particular it does not prove D belongs to the class L, whose definition includes that extra tail requirement.

## Consequence and remaining scope

The construction realizes isomorphisms between the specified mixed Cohen factors by automorphisms while retaining a sigma-centered quotient over the original B. This is stronger than merely proving the total extension ccc or proving finite powers of its quotient ccc.

It supplies one verified part of the homogeneity program for the intended repair. The program still requires a theorem covering the necessary arbitrary Cohen factors and the relevant preservation or core properties at subsequent stages. No such generalization is inferred from (1)-(2). The universal mixed Cohen quotient problem and Shelah's consistency target remain unresolved.
