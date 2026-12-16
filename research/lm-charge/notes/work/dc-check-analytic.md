# Analytic review of the marked partition argument

I checked Sections 1–9 of [the approximation argument](dc-approximation.md),
including the dependence on the choice-model compact sets and the
extension lemma in [the finite manuscript](../output/pdf/charge-and-lebesgue-measurability.tex).
I found no analytic or compatibility gap. The conclusions below take
the chart constructors and the counting assertion from
[the diagram argument](dc-diagram.md) as hypotheses. This is an informal
proof check.

## 1. The metric and restriction

Equality at time \(s\) includes both endpoints and the tag of the cell
containing \(s\). In particular the agreement region of two partitions
is the disjoint union of their literally common marked intervals.
Symmetry and the triangle inequality follow pointwise, and any
discrepancy of two finite codes is witnessed on an interval of positive
length. For a weight \(w\) that can vanish, \(d_w\) is a pseudometric,
which suffices for the oscillation bounds.

If a largest cell of \(x\) is missing from \(x'\), its entire length
contributes to \(d(x,x')\). If it is present, the mesh of \(x'\) is at
least that length. Interchanging the inputs proves the mesh bound with
constant one. The histogram of an indicator also has Lipschitz
constant at most one, since the tags can differ only where the marked
cells differ.

For a fixed dyadic-endpoint interval \(J\), restrict a partition to
\(J\) by intersection and discard empty intervals. If \(x[s]=x'[s]\)
for \(s\in J\), the restricted cells there are identical. Consequently
the weighted disagreement of the restrictions is at most
\(d_{w\mathbf1_J}(x,x')\). Concatenating other prescribed pieces
outside \(J\) preserves this inequality because no adjacent cells
merge. This last convention applies even when the two tags coincide.
It gives both the fixed-input replacement estimate and continuity in
the prefix argument. A sequence of restrictions is a restriction to
the intersection, with exactly the same endpoint codes.

For the reverse comparison, match literally common cells of two
inputs and merge their two lists in spatial order. Ordering ties
between unmatched cells arbitrarily is legitimate, since each list
has distinct left endpoints. Concatenation in slot order preserves
the two sublists. Repeated integer tags specify distinct positions
of the joint draw. Projectivity therefore gives both marginals under
this coupling, even when the lists have different lengths. On every
matched cell the two outputs coincide. Integrating the scalar
inequality, or testing a Hilbert-valued difference against unit
vectors, proves the original weighted estimate for conditional means.
The same argument applies inside each parent interval at a later
jump. There is no need to extend a Hilbert-valued map from a subset.

## 2. Variance and exact composition

At fixed first input \(x\), use replacement weights \(w_j\mathbf1_J\)
for the cells \(J\) in slot \(j\). The variance bound for that draw
costs at most
\[
  \sum_{j,J}\left(\int_J w_j\right)^2
   \le \sum_j \|w_j\|_\infty M(w_j)\operatorname{mesh}(x_j).
\]
Each slot marginal has vanishing mesh. Hence this term has zero
outer reading, even though the number of inner slots is unbounded.
The conditional mean satisfies the original weighted bounds, so the
other variance term has the required constant one. In an independent
draw the conditional mean over later draws has diameter at most the
relevant weight integral. Expanding the squared distance about any
value in that range bounds the variance by its squared diameter. This
also proves the smoothing assertion with cost \(D^2\operatorname{mesh}(x)\)
for a \(D\)-Lipschitz map.

For three successive substitutions the list of retained cells at
the last draw is determined by the first two outcomes. It is a
sublist in the same order and retains exactly the same tags.
Deleting the other positions gives the exact law of that last draw
for the smaller list. The interval intersections agree pointwise,
including the endpoints. This gives associativity on the full laws.
It also permits deleting unused descendants in a partially occupied
interval, an operation needed both in the tower and for the fixed
suffix map. No interchange of successive ultrafilter limits occurs.

## 3. Conditional fields and thresholds

The calculation uses weak means in \(L^2(\nu)\) throughout the lower
model. For every fixed pair of parameters the coupling gives an
essential bound for the difference of the sections. Averaging on
basic cylinders respects every such inequality separately. Taking
the limsup gives pointwise Lipschitz versions, each an almost
everywhere version by differentiation. Scalar testing against an
arbitrary \(b\in L^2(\nu)\) identifies the iterated weak reading
in the specified order.

Each actual finite tuple of ordinal-tagged partitions already exists
in the lower model. Each section, old version change and sequence
used at one such tuple has an old real code. The compact sets avoid
each old exceptional code, including at new points in later chart
extensions. Indeed, the emptiness of the intersection of two such
coded Borel sets persists by absoluteness. The maximum over a panel
is a scalar Lipschitz function, and its value at each actual input
persists by testing rational strict bounds. This does not require
the whole alphabet or the whole section family to be countable.

For a product \(P\star Q\), start with a list above the threshold
for \(P\) on the particular occurrence or distinguished edge.
In the upper model, all the first-draw words have all tags above
the threshold for \(Q\) on a full set. The number of first slots
is finite. On that set all inner scalar readings of the indicated
old tests agree. For a field, the first maximum discrepancy in
Section 2 of the approximation argument has inner reading zero,
and the second has outer reading zero. Exceptional first outcomes
can be ignored since the errors are bounded. Thus a single threshold
for the input works regardless of the list length, the field, or
the panels. In the independent product \(V(r_i)\) the original
unary threshold works for every slot.

## 4. The tower with varying tags

After fixing the activation words, the decreasing sequence of
distinct heights and the endpoint determine finitely many jumps
and fresh introductions. In the upper model take the maximum
\(N_h\) of the thresholds of these jump kernels for the occurrence
under consideration. This is done **before** the fresh integer
words are drawn. Each fresh draw has minimum above \(N_h\) on a
full set. For each fixed earlier history, each jump has only finitely
many output words and each marginal is unary, so all new tags are
above \(N_h\) on a full set there too. Clipping never changes a tag.
The first jump is covered because the activation cells receive
fresh integer words before that jump. At subsequent jumps previous
descendants and new introductions both meet the threshold. Only
the input thresholds of the two seed sequences need be chosen
before the activations. They give one threshold for every input
list at this occurrence.

At fixed activations, compare lower continuation means with the
corresponding upper draws on these full histories. For fields
telescope the maxima over the finitely many stages, using the
versions in Section 3 above. The result is zero conditional reading
at each fixed eligible activation tuple. In taking the outer reading
one can use the bounded discrepancy between the original field and
its conditional center. No bound on the length of the telescoping
sum uniform in the activation tuple is needed. The lower conditional
center is itself a Lipschitz field of the activations by the merged
history comparison. Replacing heights at most \(\alpha\) by
\(\alpha+1\) preserves all boundaries and cannot increase
disagreement. This defines the required field on all inputs.

For that comparison, insert the union of the two lists of heights.
Share fresh words at identical activation cells. Interleave other
introductions preserving the two orders, and at each later jump
couple by deleting positions from one combined list. Projected
histories have the required conditional laws. Removing a height
without a retained introduction is valid by the exact composition
identity, since adjacent jumps then act on the same evolving list.
This applies also if a deleted slot has introduced several cells
of a common height. Initial stages without surviving cells can be
ignored. Thus the two-run comparison, projectivity and insertion
of a new endpoint all use exact identities before any scalar
testing. The activation order itself need not be monotone in time.

Each fresh word \(z\) in an original activation interval \(J\)
costs at most \((\int_J w_j)^2\). Its descendants at any later
jump form a partition of \(J\) into intervals of length at most
\(\operatorname{mesh}(z)\), since subsequent replacements only
subdivide. Their squared weight integrals sum to at most
\(\|w_j\|_\infty\operatorname{mesh}(z)\int_J w_j\), with zero
reading at the fresh draw. Summing the fresh costs gives at most
\(\sum_j\|w_j\|_\infty M(w_j)\operatorname{mesh}(h_j)\), also of
zero reading. The only remaining cost is that of the independent
activations, at most \(\sum_j M(w_j)^2\). With serial deterministic
introductions one instead charges the first jump of each slot
once. All earlier descendants have zero prior contribution by
the same mesh estimate.

## 5. Reading a singleton and preserving a chosen patch

In a component with singleton spectrum, the one-cell inputs tagged
\(i\) and \(0\) give the same readings of every scalar Lipschitz
test. On a distinguished edge choose \(i\) above its threshold.
The lower weak profiles for those inputs coincide in \(L^2\) by
testing against each \(b\). Their versions agree on the panel.
In the upper component the maximum discrepancy from this common
profile is itself a scalar Lipschitz test, so the reading at tag
zero equals the reading at the high tag. Both endpoints need the
singleton assertion for this deduction. Section 6 correctly takes
a free limit of high-tag laws at the untreated vertices of the
current rank, where only the lower endpoint has yet been proved
singleton. Each fixed discrepancy then has limit zero by eventual
compatibility and the common lower profile.

For simultaneous density at the exceptional vertex choose the
input tags above the finitely many thresholds in question. The
resulting actual \(x\) is old for each ancestor, so substitution of
\(x\) into an old field is an old test on its finite replacement
list. The old scalar singleton calculation gives the prescribed
weak center. Density with extra grid boundaries is valid because
only the cells crossing those boundaries are changed. In the
tiling induction, a boundary in a tiling piece of index \(j\)
is already present in the corresponding \(w^j\) whenever its depth
is at most \(j\). Thus subdividing a tile never introduces spurious
marked endpoints in the recorded word. In the right-to-left
substitution the witnesses can be demanded to exceed the fixed
grid depth of the input and all earlier chosen indices. This
argument works with different laws for different cells, so every
finite smoothing retains every \(C_b\).

## 6. New vertices and mixing

For a distinguished extension the old list of finitely many
requirements belongs to the lower model, even if selected later.
For each field its map to \(L^2\) is bounded Lipschitz. Norm
convergence permits one old sequence satisfying the old full-set
requests and summably small errors. The panels work for this
sequence by their original construction. For an identified random
real every common random-extension Lipschitz test is an old
observation field evaluated at that real, after restricting a name
to a condition with integer bounds and using cylinder-average
versions. Each old exceptional set is avoided. The prescribed
panels on the two sides need not coincide.

The rectangle argument uses finite private lists selected in the
product, each belonging individually to its own side. Refine the
rectangle to impose their integer bounds and zero readings. The
common-model infima of the private functions are Lipschitz.
If their sum were smaller than the asserted lower bound at an actual
input, separate refinements would realize rational upper bounds
with too small a sum. Thus the same lower bound holds for the
infima, contrary to the zero readings on their own sides and their
agreement on common tests. This proof uses scalar Lipschitz tests
only. Minimum tails can be handled by restricting the displayed
domain of the lower bound, and the mesh is a scalar Lipschitz test.

At a limit truncation every fixed finite list of ancestor occurrences
is contained in a single chain member. The assertions of eventual
retention and sublinear height there persist to the higher model
for each old occurrence. This also handles a finite list selected
using the higher generic, since it is a finite list of old objects.
For each fixed \(k\) the height-plus-one test against \(n/k\) is
eventually satisfied. Hence the largest qualifying \(k\) tends to
infinity, giving the required sublinear height at the limit top.

Mixing the finite-diagram names is Boolean mixing, with each possible
finite diagram carrying the original top algebra. For a retained
ancestor, its selected decorated diagram agrees with the one
evaluated through the specified embedding. Therefore the two mixed
names at that index are a pair of components of the **same** finite
system on that Boolean piece. Its compatibility is forced for all
old tests at once. Eventual retention supplies the required common
threshold for the occurrence, rather than separate thresholds for
individual tests. For a distinguished edge use eventual retention
of the original top operation as well.

In the second hypothesis, initial assignment by original rank is
downward closed in every truncation. Smoothing all assigned vertices
together preserves each already required agreement, even when
some assigned vertices have larger truncated heights than currently
unassigned ones. A new vertex of the current truncated height has
all inputs assigned, and cannot be a missing predecessor of an
already assigned vertex. Its extension can thus be made separately.
On each mixing piece the originally chosen component has undergone
a finite number of smoothings. The tiling constraint is preserved
on its original Boolean condition without requiring the auxiliaries
to be the same on different pieces or indices.

The estimates above justify the passage from finite diagrams to the
eventual hypotheses and then to exact scalar and panel agreement.
In particular no ultrafilter limit of the approximate families is
used to preserve a Hilbert variance bound.
