# Focused audit: persistence of unavoidable Borel mask outputs

18 October 2026. Independent review of the forcing-absoluteness core.

Reviewed source: `all_borel_terminal_mask_quotient.md`.

Frozen SHA-256:
`94484BBFF51DAD1F04A51B82E8D8BDBEF1530F4112C610939241CB98859D5483`.

**Verdict:** the persistence lemma in the section on finite mask outputs
is correct for arbitrary forcing extensions of the old model. It does
not require preservation of omega1, genericity of h(b), or completeness
of the old Boolean algebra under new joins. Its application after the
actual preterminal forcing is valid. This audit addresses that core
and its immediate finite-pattern consequences; the entire quotient
proof has a separate review.

## Why the witness assertion is analytic

Fix the old model M, a finite terminal stem u, and an old countable
family of ordinary Hechler conditions (s_n,f_n). One real in M codes
this family. Compatibility of (u,F) with (s_n,f_n) is arithmetic in
F and that code.

More explicitly, incomparable stems give incompatibility immediately.
If s_n extends u, compatibility requires only

    s_n(i)>=F(i), for |u|<=i<|s_n|.

If u extends s_n, it requires only

    u(i)>=f_n(i), for |s_n|<=i<|u|.

After these tests, the longer stem with the maximum bound is a common
extension. Equal stems always pass. Existing stem entries impose no
new requirement on their own bounds in this presentation.

Consequently the assertion that some F makes (u,F) incompatible with
every member of a designated old subfamily is analytic in the old
real code. The universal quantifier over the countable family is a
quantifier over natural numbers, not over reals. An explicit analytic
coding can supply, for each longer old stem, a finite position witnessing
the failed inequality. All remaining incompatibility tests are fixed
arithmetic tests.

Analytic nonemptiness is absolute here even when cardinals collapse.
Represent the assertion by an old tree on a countable alphabet. If M
had no branch, it would have an ordinal-valued rank witnessing that
the tree is well founded. The same rank remains a rank in a forcing
extension, so the extension cannot add a branch. Conversely an old
branch persists. This argument uses preservation of ordinals and the
rank function, not equality of the models' omega1.

## Transporting the correct Borel event

First apply that absoluteness argument to a whole old maximal Hechler
antichain. It is countable in M because Hechler forcing is sigma-centered.
A new condition incompatible with all its members would yield an old
such condition, contradicting old maximality. Thus every old maximal
antichain remains predense in the full Hechler forcing of N. Order and
incompatibility of old conditions are also preserved by the arithmetic
compatibility test.

This establishes the regular old/full forcing inclusion before using
any Borel labels. A full Hechler generic over N consequently induces an
old Hechler generic over M. The two canonical reals agree: old maximal
antichains refining the dense set of conditions with stem length at
least n are still met, for every n, and their stems are initial
segments of the full generic real.

Evaluation of an old Borel code on a real shared by these two extensions
is absolute. It is determined by recursion along the old well-founded
code, using basic open membership, complements, and countable unions.
Therefore an old condition forcing h(b) restricted to D to equal a
particular epsilon still forces that same concrete event in the full
forcing. This is the required semantic transport; preserving merely
an abstract old forcing name would not suffice.

No statement that h(b) is Cohen, independent, or generic for any other
forcing is involved.

## Persistence and finite consequences

Choose in M a countable maximal antichain deciding h(b) restricted to
the finite D. Let A_epsilon be the subfamily carrying the output
epsilon. By the transport just proved, a condition (u,F) in the full
forcing permits epsilon exactly when it is compatible with some member
of A_epsilon. A new F excluding epsilon would therefore witness the
analytic avoidance statement for A_epsilon. It would give an old F
excluding epsilon as well. This contradicts epsilon belonging to
S(u,D), whose definition requires compatibility below every old bound.

The finite set S(u,D) is nonempty. Any finite collection of old
same-stem bounds has their pointwise maximum as a common stronger
bound, and the total Borel map must have some output pattern below
that condition. Thus the corresponding finite output sets have the
finite intersection property; their common ambient set 2^D is finite.

For every pattern outside S choose one old excluding bound. Their
finite maximum G(u,D) excludes all such patterns simultaneously.
This exclusion persists in the full forcing by the transported
deciding antichain. Projective consistency under restriction to a
smaller finite D follows by the same finite-maximum argument: if all
extensions of a persistent smaller pattern were excluded, a single
maximum bound would exclude that smaller pattern itself.

Finally, in the project application M=V[G_A] and the full preterminal
model N is a forcing extension of M. Every arbitrary terminal bound
name evaluates to a function F in N, so the persistence statement
applies to that function. Since it applies to every such evaluation,
the preterminal condition forces positive terminal compatibility with
the chosen persistent pattern. The forcing theorem supplies a positive
condition in the actual two-step iteration realizing it. This does
not require the evaluated F to be old, continuously read, or supported
only on explicit coordinates.
