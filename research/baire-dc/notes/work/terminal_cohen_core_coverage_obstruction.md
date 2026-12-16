# Two good terminal Cohen factors that cannot share a good Cohen core

17 October 2026. Author-complete proof submitted for independent review.

The joint cores from `terminal_modulated_cutoff_cohen_factors.md` do not cover all specified terminal Cohen factors. An explicit factor escapes every one of those cores, even when their countable initial stage and selected cutoff block vary. The escaping factor itself has a sigma-centered full quotient. This is a failure of the proposed coverage strategy, not a counterexample to the arbitrary mixed-Cohen quotient theorem.

## Setting and the two factors

Let

    I=RO(P_omega1),
    B=RO(P_omega1*H_b^full),
    T_0=RO(H_b^V).

The specified old-terminal algebra T_0 is a complete subalgebra of B. Define

    d(n)=floor(b(n)/2),
    z(n)=b(n) mod 2.

Fix a ground continuous injection h:omega^omega -> 2^omega with a Borel inverse on its image. For example, h(d) is the concatenation of the finite blocks consisting of d(n) ones followed by a zero. Put

    c=z XOR h(d),
    Z=<z>_complete,
    C=<c>_complete.

Both Z and C lie inside the actual T_0. All joins below mean complete generated subalgebras with these specified embeddings.

## The exact half-digit splitting

In any model U, the even-bound conditions (s,2F) form a dense suborder of ordinary Hechler forcing H_b^U. The map

    (s,2F) |-> ((floor(s/2),F), s mod 2)

is an order isomorphism onto the dense suborder of H_d^U times 2^{<omega} in which the two stems have equal length. The inverse sends the stems (v,t) to 2v+t and uses bound 2F.

For a newly appended entry, the required equivalence is exact:

    b(n)>=2F(n) iff floor(b(n)/2)>=F(n).

The bound-order and stem-extension requirements are also preserved in both directions. Equal stem lengths are dense in the product by extending the shorter stem. This proves the specified splitting, including full support, without an old-to-full Hechler product comparison.

Apply it first over U=V[G_I]. Then d is full Hechler generic over U, and z is Cohen over U[d]. Translation by the real h(d) is an automorphism of Cohen forcing in U[d], so c is also Cohen over U[d]. The actual factorization can therefore be written either as

    B = I*H_d^full*Cohen_z

or as

    B = I*H_d^full*Cohen_c.                            (1)

The final forcing in each line is the fixed countable Cohen order. Every finite final pattern is possible below every condition of I*H_d, as follows either from the product splitting or from translation of its Cohen coordinate. Thus commuting this fixed final coordinate gives the actual quotient identification, not only an abstract isomorphism of the marginal factor.

The forcing P_omega1*H_d^full is sigma-centered. One can use the usual countable total-stem labels for the preterminal iteration and the decided final Hechler stem, then merge any finite same-label family by taking maximum bounds. Its ground centered cover remains centered after Cohen forcing. Consequently

    Z forces B/Z sigma-centered,
    C forces B/C sigma-centered.                      (2)

In particular C and Z are complete single-Cohen factors. The proof concerns their full quotients, with arbitrary bound names.

## Their join recovers the full old terminal algebra

Both factors are contained in T_0. Conversely, z and c recover h(d)=z XOR c, hence d, and then

    b(n)=2d(n)+z(n).

Since b completely generates T_0, this gives the exact equality

    C join Z = T_0.                                   (3)

The same half-digit splitting over the original ground model also identifies T_0/C with the fixed old Hechler forcing H_d^V. Thus T_0/C is sigma-centered, although it has no countable dense presentation.

No complete single-Cohen algebra can contain both C and Z. Such an algebra would contain b by (3), and its extension would therefore contain a function eventually dominating every original-ground-model function. Cohen forcing adds no such function.

For completeness, the last fact follows from a countable-condition diagonal argument. Given a name for a function, enumerate the Cohen conditions. Assign infinitely many distinct argument positions to each condition, decide the named value at those positions below extensions, and put a ground function above the decided values. Below every condition and after every cutoff there is then an extension witnessing that the ground function exceeds the named function. This excludes a new dominator.

Thus even the class of complete single-Cohen factors with sigma-centered B-quotient is not directed under containment in another single-Cohen factor.

## Failure of coverage by every reviewed joint core

For any countable eta, put A_eta=RO(P_eta). Let x be the raw-cutoff parity real for any A_eta-old countable sequence of distinct coordinates at or above eta. The reviewed joint theorem gives

    E_(eta,x)=<A_eta,x,z>_complete,
    E_(eta,x) = A_eta*Add(omega,1),
    E_(eta,x) forces B/E_(eta,x) sigma-centered.        (4)

Here the Cohen extension in (4) uses the specified joint pair (x,z), with its two countable coordinates identified with one. Its source is `terminal_modulated_cutoff_cohen_factors.md`, SHA-256 `561EE2960BC02EE1745C4C4E78CE16EAEB4D4166CDFE78FB701229214B458C4F`.

Suppose C were contained in some E_(eta,x). That core already contains Z, so (3) would put b in E_(eta,x). But b is full Hechler generic over the full preterminal model, and hence eventually dominates every function in V[G_(A_eta)]. By (4), V[G_(E_(eta,x))] is a Cohen extension of V[G_(A_eta)], which cannot contain such a dominator. This contradiction proves

    C is not contained in E_(eta,x)
    for every countable eta and every allowed block x. (5)

The argument allows arbitrary countable initial enlargement and arbitrary allowed selected blocks. More generally, it excludes any complete core inside B containing A_eta and Z whose quotient over A_eta adds no A_eta-dominating real. No change of the embedding of C is allowed or made.

## Scope of the obstruction

The factor C in (5) is terminal-only and already satisfies the positive conclusion (2). Hence failing to cover it says nothing negative about B/C. It shows that containment in the reviewed cores with their common terminal-parity factor Z cannot establish the unrestricted theorem.

There is also a precise warning about retaining both factors. Under the retained ground hypothesis d=omega1, the canonical old terminal-gap theorem gives B/T_0 nowhere Knaster. Its source is the earlier terminal-gap note (not included), [source identifier omitted], Section 4. In the present notation, (3) makes this the further quotient B/(C join Z), although both separate quotients in (2), and T_0/C, are sigma-centered. This is a further-quotient failure and is not a non-Knaster quotient by a single Cohen factor.

The unrestricted mixed-Cohen Knaster question and the consistency repair remain open. The result closes this particular universal-containment route; it does not exclude good cores with a different specified terminal factor or a direct proof for arbitrary C.
