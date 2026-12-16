# Author check of simultaneous measures and finite endpoint products

6 November 2026, local date. This is an author check, not an
independent review or formal verification.

Checked sources:

- [Simultaneous measures](simultaneous_measures_for_dominating_names.md),
  SHA-256 `422D33403ECB72A2E3787435A3BE47203A0AA41C82268AE1D9EC091F84C5D6D6`.
- [Closed null escape and finite products](closed_null_escape_and_finite_endpoint_products.md),
  SHA-256 `840F9163DCF94A392FDC29893847A108D2F2F5867491F6C7B04B899ADB5BBEAB`.

## 1. Joint boundary sets

For finite J, L_p^J is a compact possible-value support. Projection
to fewer coordinates is onto the corresponding support: if a point
were missing, clopen separation of compact sets would give a
neighborhood which p forces the smaller tuple to avoid. This
contradicts membership in that smaller support.

Projection also commutes with the directed intersection over pure
bounds. Fix a point of the smaller K_s^J. Every larger support has
a point above it, and finite intersections of the fibers are nonempty
by taking the maximum of their bounds. Compactness supplies the
joint lift. This is the step needed when a new name is activated;
separate arbitrary choices of boundary points would not suffice.

Suitability of a stem is not asserted to persist under every stem
extension. The allocation proof instead refines through the dense
open set of conditions actually forcing localizations for the
finitely many active names. Such conditions and their extensions
have suitable stems. The single-name localization theorem makes
this dense for every finite list.

For a suitable stem, each active name has a pure-tail cutoff. There
are finitely many names, so all their tail estimates can be imposed
by one maximum bound. Hence each joint boundary point has only
finitely many finite cells, and the set of possible boundary points
is countable. No infinite-product countability is used.

## 2. Allocation, activation, and the limit measure

Joint weighted reflection uses a summable error budget over all
tail rows of the finite active list. What remains after removing
those tails is a finite continuous sum. Its closed superlevel set
contains K_s^J. This verifies the weighted inequality at every
joint boundary point.

The finite linear programs use only finitely supported columns.
The compactness argument bounds each dual coordinate by its total
cost divided by the positive cell capacity. A positive lower
capacity in each row makes that row summable. These are the same
hypotheses as in the single-name argument, with (r,n) replacing n.

For each eligible stem, the dual covers its whole joint boundary
set. Pure forcing gives a same-stem condition with weighted sum
above 1-epsilon. The resulting collection is predense because a
given condition can first extend into the required dense set, and
then use compatibility with the selected condition of that stem.
Thus weighted reflection at the root produces the strict dual-cost
contradiction.

The private capacities sum exactly to the global capacities.
Activating a new reader first refines through its localization
dense set using the old constraints, then lifts the resulting old
boundary points. Only finitely many new cells carry mass, so one
finite rational C_r handles them. Existing constants do not change.

The sigma-centered types include the finite active index set,
constants, and ordered lists of stems, boundary points, and masses.
There are countably many such types. Maximum bounds within one type
leave every boundary set and every load unchanged.

The limit is taken on the abstract finite-branching space of indexed
leaves. Input cylinders need not be disjoint. If two leaf bodies
contain the same input real, their conditions are compatible and
cannot force different digits. At a deciding level, the corresponding
boundary coordinate equals that forced digit. Thus formal cell
loads are exactly the marginal probabilities after pushforward.

As in the pinned single-name proof, compatibility with each other
filter condition and closedness of its finite union of bodies put
the entire compact limit inside every selected antichain requirement.
The descending sequence need not be cofinal in the full filter.

In the global mixture, for a fixed r the denominators in (8) control
C_(l,r) once l>=r. The earlier terms are a finite sum. This verifies
simultaneously finite global constants for all countably many readers.
Neither their independence nor one uniform constant across r follows.

## 3. Closed null escape

For a fixed terminal stem, failure of relation (1) has a finite
witness: a prefix of the parameter and finitely many bound entries
certifying compatibility with a negative tree decision. The relation
is therefore closed and upward in the terminal bound.

An old countable Hechler antichain remains maximal in full Hechler
over the larger model. Otherwise a new condition incompatible with
all its entries would witness nonemptiness of an old analytic set.
Analytic nonemptiness is absolute in this forcing setting. The
relation therefore expresses actual forcing of membership, including
for new parameter points and new bounds.

For an old condition p, U_p consists of the finite nodes whose
membership p forces. The condition forces all these countably many
nodes into the named tree and hence its entire body into the named
closed set. The measure of an old closed tree is absolute, by its
level-cylinder formula. This argument works without compactness.

The probability form of upward projection requires only universally
measurable selection and a countable union bound. If the projection
had positive measure a, choose coordinate bounds with total failure
measure at most a/2. Upwardness gives a positive-measure section,
contradicting the zero measure of every old section. An old Borel
null envelope then excludes the random point. No assertion that
full random genericity survives the terminal forcing is used.

## 4. Continuous lifting and the product estimate

For fixed Z and an input cylinder, the capture set C_(Z,s) is closed.
The finite-level capture condition uses only finitely many bits of
the binary tree coding Z. Its measure is consequently a function
of those finitely many bits. The full capture measure is the
decreasing limit of these values and is Borel in the tree code.
Existence of a nowhere-dense tree with positive capture measure is
therefore analytic. This justifies extending the static null-capture
property to new closed nowhere-dense codes.

If a Cohen input maps into a closed Z, it belongs to the interior
of its closed preimage. A Cohen real avoids the boundary of that
closed preimage, since the boundary is nowhere dense in its ground
model. This supplies a full input cylinder of capture. Closed null
escape for its parameter capture set then proves the lifting theorem.

For a finite endpoint product, use one reference vector outside
every finite-coordinate translate of Z. Compactness of Z gives one
finite block length h(n) working for all coordinates. The bridges
in the endpoint trees exclude earlier constraint violations; zeros
after h(n) exclude later endpoints. Thus at least one coordinate
has a recorded hit within the block.

At a fixed prefix length, at most one word can record a hit against
the given reference coordinate. The marginal cylinder estimate
therefore bounds its union by C_i 2^(-n). The union over finitely
many coordinates is bounded by their finite sum, which tends to
zero. This establishes joint null capture without independence of
the parameters. Independence of the Cohen input coordinates remains
part of the construction.

## 5. Reflection to the actual quotient

The simultaneous measure retains the same first-stage rank
certificates, finite compatibilities, and positive witnesses as the
pinned comparison proof. The finite tuple of named outputs uses
finite computations from its parameter digits and Cohen inputs.
These can be included in that selected diagram.

Actual Cohen genericity of the tuple is proved, rather than inferred
from the individual coordinates. A purported positive failure
condition and the countably many tree-capture inequalities would
remain positive and true in the comparison. The product lifting
theorem excludes that failure there. This is a contradiction.

The same comparison handles the arbitrary quotient-family diagram.
When necessary, preserving countably many zero rectangles makes
the complete comparison homomorphism factor through the actual
relative Cohen support. The retained strong-caliber projection
argument proves D/F_m precaliber. The already checked B/D remainder
is independent of the choice of these readers, so both factors of
the actual B/F_m are included.

## 6. The countable limit

For the common parameter x, every prescribed finite list of output
prefixes can be made free by taking x(0) beyond their lengths.
Together with joint Cohen genericity, this proves that each finite
product has full support over the old terminal algebra.

For countably many outputs, all coordinates avoid the same finite
pattern determined by x(0). Each possible pattern gives a proper
clopen Q_j, and Q_j^omega is nowhere dense because a basic product
condition leaves a fresh coordinate unrestricted. Their countable
union is an explicit old meager set containing the tuple.

The input Cohen coordinates are dense in Cantor space, and a
homeomorphism takes their closure to T_x. This gives the tree code
of T_x from the output sequence. The test real 0^l 1^omega violates
an endpoint constraint exactly when an endpoint equals l: earlier
endpoints see zero, and later zero runs meet a one. Thus the tree
recovers the full endpoint range. The injective prefix code recovers
x from that range, and the inverse homeomorphism then recovers every
Cohen input. Hence complete generation gives exactly D.

The retained domination-transfer theorem rules out D/A being Cohen:
x would then be an M-dominator in M[d][c], but it fails to dominate
x+1 from the preterminal model. This is a contradiction to that
theorem, including its version for a Cohen real not generic over
the larger preterminal model.

The result separates finite complete embeddings from completeness
of their union at a countable limit. It does not exhibit a bad
quotient over a relative Cohen factor, since that limit is not a
relative Cohen factor. The arbitrary mixed case and full repair
are still open.
