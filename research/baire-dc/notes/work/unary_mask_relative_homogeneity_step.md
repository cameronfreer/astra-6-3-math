# A relative homogeneity step for the unary mixed factor

18 October 2026. Author-complete argument submitted for independent
review. This is one specified operation in the proposed repair, not a
construction of the final symmetric model.

Use the actual full-Hechler setting of
`unary_terminal_mask_quotient.md`, frozen SHA-256
`A594E56BD8630BC1EEE7B8D584EA3A0CA71A8D6423457D7545D4BA20905647ED`.
Thus A=RO(P_delta) for countable delta, B=RO(P_omega1*H_b),
x is the raw-cutoff parity real on an A-old countable sequence of
distinct tail coordinates, and

    y = x XOR (1^{b(0)}0 1^{b(1)}0 ...).

Put E_x=<A,x> and E_y=<A,y>, with complete generation understood.
Both are the specified full-support relative single-Cohen extensions
of A. The unary-mask theorem proves that E_y forces B/E_y to be
sigma-centered. The corresponding assertion for E_x follows from the
raw-cutoff proof, with its old coefficient retained, as verified below.

## The relative raw-cutoff quotient

The raw source is `raw_cutoff_parity_cohen_quotient.md`, SHA-256
`C60726D73896C57B8D100C930FD3FC8FDC84CCE99C6F6F3D3E3D9A6F7B7F8BCF`.
For a raw-prepared condition q=(p,u,F), let a_q be its actual
A-prefix and sigma_q its finite raw parity pattern. Its exact relative
projection is

    pi_(E_x)(q) = a_q meet [sigma_q].                    (1)

The right side bounds q. To check the reverse inequality, refine any
positive part of the right side to a rectangle a meet [tau], where a
is an actual A-condition below a_q and tau extends sigma_q. Replace
q's initial prefix by a. No tail coordinate is added by this operation,
and all previously decided selected-marker indices and stems persist.
The raw finite-extension lemma now supplies an extension forcing tau.
Thus every such rectangle meets q, proving (1).

In an E_x-extension, color surviving raw-prepared conditions by a
countable universal assignment of their tail stems and their terminal
stem u. For finitely many conditions of one color, their A-prefixes
belong to the actual A-generic filter by (1). Choose a common actual
A-prefix in that filter. Over it unite the tail supports and take
maximum bounds at shared coordinates, where the stems match. The
merged condition has the union raw pattern and that common A-prefix.
Equation (1) shows it survives. The surviving prepared conditions are
dense in the complete quotient. Hence

    E_x forces B/E_x is sigma-centered.                 (2)

This verifies the relative statement directly; it does not infer it
from the absolute quotient by <x>.

## Extending a specified relative isomorphism

**Theorem.** Let f:E_x -> E_y be any complete Boolean isomorphism
fixing A pointwise. There is a complete ccc extension B lessdot D and
an automorphism s of D such that

    s restricted to E_x = f;
    s fixes A pointwise;
    B forces D/B is sigma-centered.

The total algebra D is sigma-centered as well. In particular the
canonical relative Cohen isomorphism taking each x-bit to the
corresponding y-bit has such an extension.

Here is the canonical construction. Take copies B_n of B for n in Z,
with maps j_n, and identify their edge subalgebras by

    j_n(f(e)) = j_(n+1)(e)    for e in E_x.              (3)

All copies share the same A, since f fixes A. Form the canonical
finite-support amalgam on this path, and complete its finite normal
forms to D. Use B_0 as the root copy of B.

The canonical construction is the unchanged-base path construction
used in `asymmetric_homogeneity_obstruction.md`, Sections 2 and 3,
SHA-256
`06444950B6F1CC5456D20E384FBF39E77F1AA940BBCA083A652C4E2A07DE6B48`.
Its relevant checks are as follows. For two algebras with an identified
complete edge E, their amalgam is E followed by the product of the
two vertex quotients. Each vertex therefore embeds completely. To
attach a new leaf to a previously constructed finite path, force first
with the old path and then with the fixed quotient of the new vertex
by its attaching edge. Associativity of these unchanged-base
attachments gives the same finite-path normal forms regardless of
attachment order. Their embeddings persist when a longer path is
formed.

Attach vertices in the order 0,1,-1,2,-2,... . The positive-direction
attachments use B/E_x; the negative-direction attachments use B/E_y,
transported through the specified edge isomorphism. Each is a fixed
sigma-centered forcing from the extension by that edge. Its countable
centered cover remains centered in any further extension: its finite
subfamilies and their existing common-extension witnesses are unchanged.
Its cover still covers the fixed poset. Thus every attachment has a
sigma-centered quotient over the entire path constructed so far.

The resulting quotient over B_0 is a countable finite-support
iteration of sigma-centered forcings, and is sigma-centered. One can
see this directly on its dense finite conditions: decide the centered
cover index at each supported coordinate. There are countably many
finite support/index patterns. Finitely many conditions with one
pattern have a common extension, formed in coordinate order by the
forced centeredness at each coordinate. This proves the claim without
recomputing the old vertex quotients in the larger models.

Every finite-path algebra is complete in D. For a maximal antichain
in a finite path, completeness makes it predense in each longer finite
path. Every normal form lies in some such longer path, so the
antichain is predense in their direct union and in its completion.
In particular the root embedding of B is complete. The total algebra
is sigma-centered because B is sigma-centered and its quotient just
proved sigma-centered is an iteration of the stated kind.

Translation n -> n+1 preserves (3), all vertex orders, and finite-path
normal-form compatibility. It therefore gives an automorphism of the
dense amalgam and extends uniquely to its Boolean completion. Its
inverse is the negative translation. For e in E_x, (3) at n=0 says

    s(j_0(e)) = j_1(e) = j_0(f(e)).

This is precisely the required extension on the root. The common A
is fixed pointwise. This completes the construction.

## What this advances and what remains

The construction validates an actual relative homogeneity operation
after the long Hechler iteration and its full terminal Hechler step.
The target factor y mixes the raw cutoffs with an injective code of
the entire terminal real. No abstract specialization algebra has been
substituted for B.

This is a local repair component. It does not prove a quotient theorem
for all Cohen factors, all relative Cohen factors over an arbitrary
parameter base, or new factors created by this amalgamation. The base
here is the specified countable initial stage A. The theorem also does
not supply a global schedule of such operations, correct limit
embeddings for that schedule, or the final category argument. Those
requirements of Shelah's repair remain open.
