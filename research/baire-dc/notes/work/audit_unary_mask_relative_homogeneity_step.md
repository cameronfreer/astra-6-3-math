# Independent audit of the relative unary-mask homogeneity step

18 October 2026.

Reviewed source: `unary_mask_relative_homogeneity_step.md`.

Exact source SHA-256:
`2416DA7C6CB3E792D27408113D9BA50398A9D00241750B08396E57FB8795A6F0`.

**Verdict: approved, with no correction requested.** The source proves the stated automorphism-extension theorem for the specified actual factors E_x and E_y over the countable initial base A. Its extension D has a sigma-centered quotient over the actual B and is itself sigma-centered. This is a source-level mathematical audit, not formal verification or an external referee report.

## Relative raw-cutoff calculation

The raw finite extension lemma remains valid below every stronger actual A-prefix. Such a refinement introduces no tail coordinate and preserves the finite selected-marker decisions. Thus every positive rectangle below a_q meet [sigma_q] meets the prepared condition q, giving the asserted exact projection to E_x.

In the E_x-extension, a finite same-label family has all its old prefixes in G_A. A common actual prefix can therefore be chosen in that filter. Identical shared tail stems allow the usual finite union and maximum-bound construction; arbitrary dependencies of the bound names cause no new stem inequality. The merged pattern is the union of the input patterns, so exact projection proves that the common extension survives. The complete-quotient dense-presentation argument then proves sigma-centeredness of the whole quotient. This correctly establishes the relative assertion directly, without passing it down from the absolute quotient by <x>.

## The finite path construction and its direction

The edge identity is

    j_n(f(e))=j_(n+1)(e), e in E_x.

At a new right endpoint, the new vertex is attached by its E_x copy to the old endpoint's E_y copy. Thus the added quotient is B/E_x. At a new left endpoint the new vertex contributes its E_y copy, so the quotient is B/E_y. The direction used in the source is correct.

For a single edge, forcing with the common complete edge followed by the product of the two fixed vertex quotients gives the canonical amalgam and complete embeddings of both vertices. Attaching an endpoint to an old finite path consequently has the presentation: old path, then the fixed new-vertex quotient over the attaching edge.

The association of these presentations does not require the two edge subalgebras of a middle vertex to be independent. For example, for three vertices, transport the two outer projections into the middle vertex. The normal form specified by b_0,b_1,b_2 is positive exactly when

    b_1 meet pi_(E_left)(b_0) meet pi_(E_right)(b_2)>0

in the middle algebra. Computing either outer leaf first gives this same test, using the defining upper-projection identity for an edge element c:

    b meet c>0 iff pi_E(b) meet c>0.

Successive leaf elimination gives the corresponding finite-tree test. This verifies the attachment-order independence used for the finite paths and their inherited normal forms. In particular no independence of E_x and E_y inside a vertex is being assumed.

## Fixed quotients and the countable tail

After the attaching-edge extension, the poset of the new-vertex quotient, its ordering, its countable centered cover, and the witnesses to finite centeredness are fixed. In a further extension, any finite subfamily of this old poset is already an old finite family; its common-extension witness still belongs to the same poset. The cover still covers that fixed domain. Therefore sigma-centeredness persists in the old-path extension.

This is persistence of a fixed quotient presentation. It does not recompute full Hechler forcing in a larger model or assume that a newly computed Boolean completion has the same set of elements. The source keeps this distinction explicit, as required.

Over B_0, attachment in the order 1,-1,2,-2,... is a countable finite-support iteration of these sigma-centered posets. The stated countable centered cover for this iteration is valid: strengthen a condition until its component at each supported coordinate has a decided cover index. Deciding indices may introduce earlier support, but the standard finite descending-coordinate preparation handles this; equivalently, first work in a finite initial segment of the attachment order. There are countably many finite support/index labels. For finitely many conditions with one label, construct a common extension in coordinate order, using the forced centeredness of their components. This proves sigma-centeredness of the tail over B_0.

The actual B is sigma-centered: its dense actual-stem presentation has a countable family of global stem assignments realizing every finite stem pattern on omega1, together with the terminal stem. Same-label conditions merge by finite maximum bounds. The construction of those assignments is the binary-code argument in the retained raw/unary sources. A two-step iteration of sigma-centered forcings is sigma-centered by the same decided-cover-index argument. Hence the total D is sigma-centered as claimed.

## Completeness at the direct union and the automorphism

Every finite path embeds completely into every longer path. A maximal antichain in a finite path is therefore predense in every normal form supported on a longer finite path. Since every finite normal form is supported on some finite path, it remains predense in the direct union and in its Boolean completion D. This establishes the complete root embedding and all the other complete finite-path embeddings; no assertion about a pre-existing external completion at a countable limit is needed.

Translation of vertex indices preserves all edge identities and the finite-path positivity tests. It is consequently an order and compatibility automorphism of the dense finite-normal-form presentation and extends to its Boolean completion. Its inverse is the opposite translation. At the root,

    s(j_0(e))=j_1(e)=j_0(f(e)), e in E_x,

so the direction is f, not its inverse. Since every copy identifies A pointwise, translation fixes A. The argument works for any specified complete isomorphism f:E_x->E_y fixing A; it does not require f to be the canonical bit isomorphism.

## Pins and scope

The following cited hashes were checked against the retained files and match:

* `unary_terminal_mask_quotient.md`:
  `A594E56BD8630BC1EEE7B8D584EA3A0CA71A8D6423457D7545D4BA20905647ED`.
* `raw_cutoff_parity_cohen_quotient.md`:
  `C60726D73896C57B8D100C930FD3FC8FDC84CCE99C6F6F3D3E3D9A6F7B7F8BCF`.
* `asymmetric_homogeneity_obstruction.md`:
  `06444950B6F1CC5456D20E384FBF39E77F1AA940BBCA083A652C4E2A07DE6B48`.

The independent unary quotient audit was also read. Its approved absolute and relative assertions supply the E_y endpoint needed here.

The result is one actual relative homogeneity operation, with a countable initial parameter base and the specified raw and unary-masked factors. It establishes neither quotient closure for new factors nor a global homogeneity schedule, preservation of an existing action, correctness of an external limit construction, or the final category argument. The source's stated limitation to a local repair component is accurate.
