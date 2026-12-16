# Independent audit of the old-terminal finite-power proof

17 October 2026. Reviewed by the symmetry audit agent.

Reviewed file: `work/terminal_finite_power_proof.md`.

SHA-256:
`ABF9D4AD05379A3BDBF95D2639DAB625AAC5E739BCD74A007621604C6625A0FC`.

The author incorporated one requested statement clarification before this
hash was taken: equation (2) is explicitly restricted to finite arithmetic
comparisons of coordinate names, rather than arbitrary formulas about
the larger extension. No change to the mathematical argument was needed.

**Verdict.** The proof establishes the stated finite-power theorem and
its version for different initial forcings with ccc product, using one
common old-terminal Hechler algebra and its generic. It supplies the
previously missing proof-level dependency for the individual powers in
the finite-tree reduction. It retains the established old/full Hechler
completeness theorem as its embedding input. No regularity of the final
comparison map is needed.

## Finite tests and coordinate descent

For a terminal test whose stem extends the source stem, compatibility
is exactly the existence of an earlier extension forcing the finitely
many displayed inequalities. The old test's bound does not constrain
its already fixed stem. Taking the maximum of that bound and the source
bound gives the required common extension. The convention that stems
need not dominate their own bounds is used correctly.

The finite arithmetic inequalities concerning one lifted R-coordinate
descend from a positive product condition to that coordinate. If the
coordinate did not force the inequality, a contrary coordinate
extension could be combined with the other positive coordinates. Its
opposite finite inequality remains true in the product extension. This
proves precisely the descent used later. It should not be read as a
preservation theorem for arbitrary formulas quantifying over the whole
larger extension.

The coordinate map j_i has the claimed exact old-terminal projection.
Its compatibility with every old terminal test is the same as the
original condition's, by the finite test. Old tests with shorter stems
can first be restricted to the relevant source cylinder. This argument
does not assume completeness of the later maximum-bound comparison.

## The maximum-bound projection identity

The upper inequality follows by strengthening all coordinate images.
For the lower inequality, the proof correctly takes an arbitrary
positive old Boolean value below the meet of the individual
projections. Every nonzero old condition below that value is compatible
with each source condition. Refine such a condition to one terminal
stem extending their common stem. Its finitely many entries can then
be met by independent extensions in the separate R coordinates.

Their product and the maximum terminal bound give a common extension
with the target image. Thus every positive old subvalue below the meet
intersects the image projection. This proves equality. Merely testing
an old condition separately compatible with each projection would have
been insufficient; the proof avoids that weaker statement.

## Dense common stems in the quotient

A surviving terminal stem is an initial segment of the one old generic
b. A finite tuple of surviving conditions therefore has comparable
stems. Let t be their longest stem.

For each coordinate, the ground family D_i(t) has Boolean join equal
to q_i meet [t]. A literal normalized common extension witnesses that
join: its earlier component forces the required entries through t,
and replacing its longer terminal stem by t and its bound by the
original bound gives the appropriate weaker member of D_i(t).

The old projection of this join belongs to the generic filter. A
ground maximal antichain refining its projected pieces yields a
surviving member of D_i(t). The argument uses genericity, not countable
or arbitrary completeness of the generic ultrafilter. The finite
sequence t is a ground object even though its choice used the generic.
This establishes quotient density of the common-stem domain.

## Compatibility reflection and ccc

The projection identity puts every image in the target quotient.
Literal order preservation follows from coordinatewise extension,
the finite stem inequalities, and the maximum of the bounds.

Suppose two images have a common extension in the target quotient.
Refining their surviving Boolean meet by a ground antichain gives a
surviving normalized literal common extension v. Its earlier product
condition descends to each coordinate's earlier common extension.
The finite inequalities descend by the arithmetic argument above.
Hence the displayed w_i, with the common terminal stem and the maximum
of the two original coordinate bounds, is a literal extension of both
original coordinate conditions.

It also survives. The target condition v extends j_i(w_i), because
its terminal bound is forced above both lifted coordinate bounds.
The exact projection for j_i therefore puts pi_A(w_i) above pi_A(v),
which belongs to the generic filter. The tuple of w_i is a surviving
common extension of the original tuples.

Thus compatible images imply compatible originals. An uncountable
antichain in the dense source domain would give an uncountable
antichain in the target quotient. The latter is ccc because the full
product R^m and its full Hechler successor are ccc, and the old-terminal
algebra is complete. This proves the theorem.

## Different initial forcings and the boundary

No step uses equality of the initial coordinate forcings. Replacing
R^m by a ccc finite product of different R_i in the same model gives
the heterogeneous corollary, with each finite decision made in its own
coordinate.

All copies must still share the same old-terminal algebra and generic
b. In particular, survival supplies a common terminal stem, and one
old terminal test supplies the same finite values for every coordinate.
The distinct correlated terminal generics in a mixed Cohen-core
amalgam do not satisfy this hypothesis merely because their core
quotients are sweet. The reviewed proof does not claim otherwise.

The proof establishes ccc, not Knasterness, of these quotient products.
It supplies neither a dense nor a regular comparison map; the exact
projection and incompatibility preservation are sufficient for its
stated conclusion. This is an independent mathematical audit within
the project, not formal verification.
