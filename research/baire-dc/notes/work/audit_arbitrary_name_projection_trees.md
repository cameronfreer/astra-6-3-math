# Independent audit of arbitrary-name projection trees

17 October 2026. Reviewed source:
`work/arbitrary_name_projection_trees.md`, SHA-256

    452CC9C06DEFF2C523514A4E753D60A333BCDA2B5C5E55CBA7DB99C2BE8B1A66

The final revision changes only the opening review status and replaces
the nonexistent bounded_terminal_names.md reference with the verified
outputs/bounded_terminal_mixed_quotients_2026-10-17.md path. Reversing
exactly those two text replacements recovers the previously audited
source hash 7FC87496CB61B44DBB56EA30C735C529B85234CB43A4439EBE56224422AA6521.
No proof text changed in this revision.

The exact tree and countable branch-join formulas check for arbitrary
earlier names and a fixed, possibly nonempty terminal stem. The proof
uses the retained complete old-terminal embedding. It does not prove
the unrestricted mixed quotient is Knaster.

The tree coefficients use membership in the actual A-generic filter,
not global positivity. This is the correct survival criterion for the
finite preterminal feasibility condition. The tree is empty outside
a_0=pi_A(p), and its branches extend the prescribed terminal stem s.
Coordinatewise upward closure is correctly restricted to positions
after s.

The algebraic pruning identity is valid in all three cases: a proper
prefix of s, a sequence incompatible with s, and an extension of s.
In the last case, totality of the next natural-number value of F gives
the countable join before projection. Upper projection preserves it.
This forces each admitted node to have a child in the A-extension.
It does not assert a positive meet of a decreasing sequence of
I-values. Branches through all admitted nodes can therefore be chosen
as total A-names on a_0, with defaults elsewhere.

The old-test calculation accounts for all terminal-stem relations.
When the old test stem t extends s, only the new interval [|s|,|t|)
must satisfy F. The test's own bound g places no restriction on its
existing stem. The compatibility condition is exactly a meet k_t>0.
When t is properly shorter than s, the missing requirement is instead
g<=s on [|t|,|s|); this is an A-statement, and the coefficient test
a meet a_0 meet z>0 is correct. Incomparable stems are incompatible.
These same tests apply to the old event b in [K_q]. The chosen old
branches provide the sufficiency direction by an ordinary maximum-bound
extension. Hence equality of all old compatibility tests proves the
exact projection identity.

The branch conditions require coefficient a_0. Omitting it would give
spurious support where the tree is empty. Every branch condition lies
below the old projection, and the family is predense there because
the branch chosen through an old test's finite stem fits that stem.
This proves the countable Boolean join. It is not a pointwise claim
that countably many branches dominate every other branch from below,
nor a claim that these old conditions lie below q in the full algebra.

The same-stem finite-meet representation by the preterminal meet and
maximum bound is exact. Thus the tree construction applies to actual
joint projections without imposing restrictions on the names. The
source correctly distinguishes the joint tree from the intersection
of individual trees. The referenced actual canonical example has full
individual feasibility trees but a pair tree requiring a positive
zeroth terminal entry, so that distinction is substantive.

One scope correction was made during review: in the nonempty-stem
case, the terminal real b in the compactness paragraph must extend s.
With that correction, a bounded node at every level is equivalent,
by upward closure after s, to membership of every b-prefix in the
joint tree. Compactness therefore adds no missing inference from
individual feasibility to joint feasibility.

The final source explicitly states the sufficient direction: once
the actual old terminal generic belongs to the joint tree, the actual
joint meet survives the quotient. No additional coherent generic
witness inside A[b] is required. The subsequent fixed-poset example
concerns changing the forcing in the enlarged model. In that fixed
old Hechler poset, appending a stem value above b at a later coordinate
is dense; its generic real cannot be pointwise bounded by b. This
does not contradict survival of q in the actual quotient, which need
not make its earlier generic filter generic for the new dense sets
of that different forcing situation.

The reviewed result gives exact all-name projection codes. The
unproved step is control of joint codes for an uncountable family
over the specified Cohen factor. This audit certifies the representation
and its stated limits, not that synchronization step.
