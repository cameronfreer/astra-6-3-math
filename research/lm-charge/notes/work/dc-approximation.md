# From finite approximations to exact laws at all chart ranks

This note uses the chart conventions in
[the manuscript](../output/pdf/charge-and-lebesgue-measurability.tex)
and the limit constructor of [the diagram note](dc-diagram.md).
All work on names, ultrafilters, and laws is in the choice ground and
the individual choice extensions.

**Claim.** On the entire set of chart types below the inaccessible,
there is one compatible family of unary ultrafilters with Hilbert norm
limits on the marked partitions defined below. In particular their
histograms give the coherent charge names needed in the diagram note.

There are two changes to the finite-height argument. A finite
approximation may forget some ancestors, but eventually it remembers
each prescribed occurrence. Each cell of a partition now carries an
integer tag telling a substitution which approximation to use. Tags of
the output escape to infinity. Consequently, in a finite calculation,
even when the relevant threshold for agreement is not known until the
calculation has started, the next substitution has inputs above that
threshold on a full set.

## 1. The spaces and the input to the argument

For a nonzero limit ordinal \(\theta\), write \(X_\theta\) for all
finite partitions of \(I=[0,1)\) into nonempty half-open intervals
with dyadic endpoints, with a tag in \(\theta\) on each cell. Use
finite codes. Tags may repeat, and adjacent cells are never merged.
Write \(X=X_\omega\). For \(x\in X_\theta\) let \(c_x(s)\) denote the
entire marked cell containing \(s\), specified by its two endpoints and tag,
and let \(\ell_x(s)\) be just its tag. For a nonnegative real-valued
function \(w\) constant on a finite dyadic grid, put
\[
 d_w(x,y)=\int_I w(s)\mathbf 1_{c_x(s)\ne c_y(s)}\,ds,\qquad
 M(w)=\int_I w,\qquad d=d_1.
\]
Use the sum metric on finite products. The mesh is the largest cell
length, and is Lipschitz for \(d\). Indeed, if a largest cell is
missing from the other word, its full length contributes to the
disagreement. The minimum is the smallest tag.
A one-cell partition and a two-cell partition with the same constant
tag have distance one. This distinction matters because substitution
uses one replacement per cell, even on repeated tags.
A unary law is an ultrafilter with vanishing mesh and minimum above
each prescribed member of \(\theta\) on a full set. Such laws exist
by finite character. Use the weak Hilbert readings, variance identity,
observation fields, and cylinder-average versions in the manuscript.
Hilbert norm limits mean zero variance for every bounded Lipschitz
map into a separable real Hilbert space.

Compatibility has precisely the two requirements of the manuscript
on the indicated spaces. Each old bounded real Lipschitz test has
the same reading along every ancestry embedding. For a distinguished
successor \(d\) of \(c\), any old observation field \(F\) and any
specified compact set \(K\), require
\[
 \mathbb E_{p^d}\max_{t\in K}|F(x,t)-g_{p^c,F}(t)|=0,        \tag{1}
\]
where \(g\) is the old weak reading in \(L^2(\nu)\). Its chosen
bounded Borel version does not matter on \(K\). As in the manuscript,
the maximum is a real Lipschitz test in \(W_d\) and its values persist
to higher models. For \(X_\theta\) uncountable there need be no single
real coding the entire field, but each section has an old Borel code.
The same pointwise interpretation applies to later comparisons of
sections indexed by arbitrary old sets.

Call a sequence \(r_i^v\), \(i\in\omega\), of unary laws **eventually
compatible** if in the upper model for each occurrence \(c\preceq v\)
there is an integer \(N\) such that above \(N\) the scalar condition
holds for all old tests at once. Similarly for each distinguished
edge, require a threshold above which (1) holds for all fields and
panels at once. Thresholds may depend on the occurrence and the
generic. They need not be bounded over different edges.

Substitution works as follows. Given \(x\), list its cells in spatial
order. Supply one replacement word \(u_J\) per cell \(J\), and
intersect its cells with \(J\), keeping their tags and discarding
empty pieces. Concatenate the results, retaining the original time
coordinate. Write \(x[u]\) for this substitution. For a tuple,
concatenate the lists in slot order. Write \(\lambda(x)\) for
the list of tags in this order, with repetitions.

Given unary laws \(p\) on \(X\) and \(r\) on \(X_\theta\), let
\(L(p,r)\) first take \(x\sim p\), then fill its cells by independent
\(r\)-words in order from right to left. Independence throughout
means iterated draws, the first draw outermost.

We will prove the claim using two hypotheses about an arbitrary set
of well-founded charts, each counting the old real codes of all its
proper ancestor occurrences together. The root has no such codes to
count.

1. For every nonzero limit ordinal \(\theta\), eventually compatible
   sequences on \(X_\theta\) exist on all charts.
2. Given an exactly compatible unary family \(r\) on \(X\) on all
   charts through any fixed rank \(k\), there is an eventually
   compatible sequence on all charts whose component at each chart
   of rank at most \(k\), at each index, is obtained from its
   original \(r\) by finitely many operations \(r\mapsto L(p,r)\).
   Zero operations are allowed. This last assertion is local to the
   component extension, and the auxiliary \(p\)'s need not be the
   same at different indices.

Sections 2–6 prove the implication of these hypotheses. Section 7
verifies them by induction for finite-rank systems with finitely many
ancestors per vertex. Section 8 then verifies them for the full system
using only that finite result.

## 2. Projective kernels

A kernel \(P\) in a single model has an ultrafilter \(P_{\mathbf i}\) on
\(X^m\) for each nonempty finite list of integer tags
\(\mathbf i=(i_1,\ldots,i_m)\). Deleting slots gives exactly the law
indexed by the surviving sublist, in the same order. Every one-slot
law \(P_{(i)}\) is unary. There is no requirement that the tags be
distinct. In particular, the law on a repeated tag list can be a
joint law with different words in the different slots.

Take families of these kernels on the given charts, up to forced
equality in every component. For each occurrence and each
distinguished edge impose eventual compatibility with a **single**
threshold that works for all finite lists with minimum tag above
the threshold, all arities and all respective tests. For instance,
for each fixed occurrence the scalar requirement in the upper model is
\[
  \exists N\in\omega\ \forall m\ge1\ \forall\mathbf i\in\omega^m
  \quad \min\mathbf i>N\ \Longrightarrow\
  \forall f\in\operatorname{Lip}_b(X^m)^{W_c}\quad
  \mathbb E_{P^v_{\mathbf i}}f=\mathbb E_{P^c_{\mathbf i}}f .
\]
The right hand side uses the induced occurrence of \(W_c\).
For a distinguished edge use the analogous quantifiers with (1).
Also require
the following variance estimate in each component. For every
bounded Hilbert map \(F\) on \(X^m\) with oscillation in the \(j\)-th
slot at most \(d_{w_j}\),
\[
             \operatorname{Var}_{P_{\mathbf i}}F
                    \le \sum_j M(w_j)^2.                    \tag{2}
\]
Call the resulting set of families \(C\). This is a set in the
ground, using the usual bounded ranks of names for subsets,
ultrafilters and indexed families.

An eventually compatible sequence \(r_i\) gives an element \(V(r)\)
of \(C\) by independent draws from \(r_{i_j}\) in reverse slot order.
Indeed each slot costs at most \(M(w_j)^2\) in the successive
conditional variance identity. Independence permits deletion.
Compatibility follows by finitely many successive conditional means,
as detailed below. The common threshold of the unary sequence works
at every arity. Thus the first hypothesis gives nonemptiness.

Define \(P\star Q\) at \(\mathbf i\) by drawing \(x\sim P_{\mathbf i}\)
and then returning \(x[u]\) for \(u\sim Q_{\lambda(x)}\). This is an
exact associative product of projective kernels. For instance, in a
threefold product the final draw either uses all cells of the
intermediate replacement words or only those meeting the parts
used by the first draw. The retained cells form a sublist determined
by the first two draws, and their tags are unchanged by restriction.
Projectivity deletes the rest. Successive intersections of intervals
give identical endpoint data on the two sides of the identity.
The same reasoning works on partially occupied intervals. No
equality here is taken modulo an initial segment of the tags.

For the comparison of two inputs, within each slot match every cell
whose marked interval is identical in both runs. Merge the ordered
lists, identifying the matched cells, and use one draw on the merged
tag list. For example, sort by left endpoint, with a fixed tie rule
for unmatched pairs. Each of the original lists is a sublist, so
both marginals are correct. On every matched cell the output
partitions, including endpoints, are identical. Thus the conditional
mean has the original slot bounds \(d_{w_j}\), also for weak Hilbert
means by scalar projections. At a fixed input the weight for a
replacement in \(J\) is \(w_j\mathbf 1_J\), since clipping identical
marked cells to a fixed interval preserves their agreement.

The conditional variance under \(Q\) is therefore bounded by
\[
   \sum_{j,J\text{ in }x_j}\left(\int_J w_j\right)^2
      \le\sum_j \|w_j\|_\infty M(w_j)\operatorname{mesh}(x_j).
\]
Its \(P\)-reading is zero, and (2) for \(P\) applies to the conditional
mean. Escape and vanishing mesh follow from the final draw at fixed
input.

Here is the compatibility calculation. In the lower model the
conditional reading of an old scalar test under \(Q\) is an old
Lipschitz function of \(x\). For an old field \(F\) the corresponding
conditional reading \(G(x,\cdot)\) in \(L^2(\nu)\) has pointwise
Lipschitz versions by the cylinder-average argument, since the
coupling gives the slot bounds in \(L^\infty\). Its weak reading
under \(P\) is the old weak reading of the composition, by testing
against arbitrary \(b\in L^2(\nu)\). In the upper model, use a list
above the threshold for \(P\). On a full set for its first draw the
replacement tags are above the threshold of \(Q\). There the inner
scalar means agree, and for (1) the error is bounded by
\[
       \max_K |F(x[u],\cdot)-G(x,\cdot)|
                  +\max_K |G(x,\cdot)-g_{P,G}|.
\]
The first term has inner reading zero and the second has outer
reading zero. All actual finite input codes are old. This proves
closure of \(C\). Applying the same calculation to independently
appended variables proves the assertion for \(V(r)\).

The calculation also gives the usual smoothing lemma for exact
unary families \(p,r\), with any replacement alphabet. It gives
compatibility of \(L(p,r)\). For a bounded \(D\)-Lipschitz Hilbert
test the conditional variance of the independent replacements is at
most \(D^2\operatorname{mesh}(x)\). The conditional mean is
\(D\)-Lipschitz in \(x\). Consequently \(L(p,r)\) has Hilbert norm
limits whenever \(p\) does.

## 3. Extending a tower

Let \(\delta\) be any nonzero limit ordinal. Suppose that members
\(P_\alpha,R_{\beta,\alpha}\) of \(C\) are given below \(\delta\)
with the exact identities
\[
  P_\beta=R_{\beta,\alpha}\star P_\alpha,\qquad
  R_{\gamma,\alpha}=R_{\gamma,\beta}\star R_{\beta,\alpha}.
                                                               \tag{3}
\]
We construct \(B_\alpha=R_{\delta,\alpha}\) in \(C\). Use one
eventually compatible sequence \(a_i\) on \(X_\delta\) and one
such sequence \(r_i\) on \(X\), the same for all endpoints
\(\alpha<\delta\).

In each component for input tags \((i_1,\ldots,i_m)\), draw
independent activation words \(h_j\sim a_{i_j}\) in slot order.
All heights are above \(\alpha\) on a full set. For a fixed such
tuple list the distinct activation heights in decreasing order,
followed by \(\alpha\). At height \(\xi\) each cell \(J\) of \(h_j\)
tagged \(\xi\) is filled by a fresh \(r_{i_j}\)-word restricted to
\(J\). Use separate draws even when several cells have the same
height. Draw in slot order and then spatial order among simultaneous
introductions. Keep all previously active cells. The active list is
ordered by slot and spatial position, allowing gaps. For the jump
from \(\xi\) to the next height \(\eta\), apply \(R_{\xi,\eta}\)
to this list with its current integer tags. Intersect replacements
with the occupied intervals, retaining all new tags. At the endpoint
\(\alpha\) the active cells cover every slot.

**Coherence.** Deleting a slot removes its independent introductions
and the corresponding descendants in each joint draw. A height
without surviving introductions can be removed. Two successive jumps
there compose by restriction and (3), and empty initial steps have
no effect. After fixing all activations the surviving law is thus
independent of the deleted activations, which can be omitted as well.
This proves projectivity. For \(\alpha<\beta<\delta\) all heights
exceed \(\beta\) on a full set, so insertion of the blank height
\(\beta\) gives
\[
                     B_\alpha=B_\beta\star R_{\beta,\alpha}.
                                                               \tag{4}
\]
The final jump gives escape and vanishing mesh.

**Comparisons.** For a continuation after any draw, align the two
descendant lists inside each parent interval by matching identical
marked cells after restriction. An exact match before restriction
is still a match afterward. At each later jump draw on the merged
list, and share all later introductions. Conditional on any joint
history, projectivity gives each marginal. The matched part remains
identical, endpoints included. This proves the continuation
estimates on all replacement words, with weight restricted to the
occupied part. For example it applies if a fresh word occupies a
single activation interval and has many cells there.

To compare two activation tuples, use the union of their height
lists. Within each slot identify every common marked activation
cell and give it one shared fresh word. Other introductions can be
interleaved preserving the separate orders. At subsequent jumps
merge the two active lists respecting matched cells, whose descendants
are still shared. One can keep descendants of unmatched parents
separate throughout. There are no crossings among the shared cells
since they occupy the identical intervals in both runs. Restriction
and removal of blank jumps by (3) give the two marginals. The outputs
agree on every shared activation cell. This gives the original
slot bounds for conditional means as functions of the activations.
To define them off the required tail replace tags at most \(\alpha\)
by \(\alpha+1<\delta\), without removing boundaries. This cannot
increase disagreement.

**Variance.** At fixed activations each fresh draw in \(J\) costs
at most \((\int_J w_j)^2\) in the successive variance identity.
After this draw \(z\), every descendant of this introduction has
length at most \(\operatorname{mesh}(z)\). At every later jump
the sum of the squared weight integrals of these descendants is at
most
\[
          \|w_j\|_\infty\operatorname{mesh}(z)\int_J w_j.
\]
Its reading is zero at the fresh draw. There are finitely many
original cells and jumps at the fixed activations. Thus (2) at
the jumps leaves only the costs of the fresh draws. Their sum is
at most
\(\sum_j\|w_j\|_\infty M(w_j)\operatorname{mesh}(h_j)\), with outer
reading zero. The conditional mean over the independent activations
has variance at most \(\sum_j M(w_j)^2\) by the activation comparison.
This proves (2).

**Compatibility.** For one occurrence, or one distinguished edge,
take the larger threshold of the sequences \(a_i,r_i\). This one
integer suffices for all input lists of \(B_\alpha\) at that edge.
Indeed, first fix actual activations. Now there are only finitely
many kernels \(R_{\xi,\eta}\) used. In the upper model their finitely
many thresholds have a maximum \(N_h\), possibly depending on the
activation tuple. Every fresh word and every output word of every
jump has minimum above \(N_h\) on a full set at that step. Hence all
the input lists to these jumps are above their required thresholds
on a full set of the finite histories. In particular this holds
for the very first jump, thanks to the fresh words.

For scalar tests compute all continuation means in the lower model.
They have the Lipschitz bounds just proved. At every jump the
upper conditional reading of the old next continuation equals the
old current continuation on a full set of histories. The same holds
at the fresh draws, whose indices are the original \(i_j\). Telescope
these identities and then use agreement for the independent
activations. For fields compute the lower continuations in \(L^2\)
and use pointwise Lipschitz versions as in Section 2. Bound the
conditional maximum discrepancy on \(K\) by the sum of the
successive maximum discrepancies, each of reading zero on the
relevant full histories. This argument is finite at fixed \(h\).
Its conditional error is zero and the outer comparison for the
activation words is one further application of (1). Every actual
history is old and each of its old exceptional sets is avoided
on \(K\). No uniform threshold or bound on the number of jumps
over the activation tuples is required.

This proves \(B_\alpha\in C\). By (3) and (4) the value
\(P_\delta=B_\alpha\star P_\alpha\) is independent of \(\alpha\),
as required.

## 4. A minimal ideal and serial introduction

The tower argument gives a minimal nonempty left ideal \(L\) of \(C\)
and an idempotent \(e\in L\). Here are the algebraic details. Write
the product by juxtaposition. If no principal left ideal is minimal,
replace \(a\) by \(ba\) with \(ba\) in a strictly smaller principal
left ideal contained in \(Ca\). Record \(b\) as successor multiplier,
compose longer multipliers, and use Section 3 at limits. More than
\(|C|\) strict drops are impossible. For a minimal principal left
ideal \(L\) one has \(Ca=L\) for every \(a\in L\), which gives
minimality among all nonempty left ideals.

For \(a\in L\), right multiplication \(r_a\) on \(L\) is onto because
\(La\) is a nonempty left ideal in \(L\). Make a tower through a limit
\(\lambda\) of cardinality greater than \(|L\times L|\), always using
successor multiplier \(a\). Every multiplier belongs to \(L\), being
either \(a\) or a left multiple ending in \(a\). The surjections
\(p_\alpha=r_{R_{\lambda,\alpha}}\) and \(p_\lambda=\mathrm{id}\)
obey \(p_\alpha=r_{R_{\beta,\alpha}}\circ p_\beta\) for
\(\alpha<\beta\le\lambda\). Their kernels decrease, strictly at
every successor if \(r_a\) is noninjective. This is impossible.
Taking \(ea=a\) in \(L\) now gives \(e^2=e\) by injectivity.

For input \((i_1,\ldots,i_m)\), construct \(R\) by introducing a
single cell on \(I\) with tag \(i_1\) in the first slot and applying
\(e\). Introduce a single cell with tag \(i_2\) in the next slot and
apply \(e\) to all active cells with their current tags. Continue
left to right. Deleting a slot leaves a blank introduction, and two
consecutive jumps combine by idempotence, or the initial step is
empty. Similarly \(R\star e=R\). The estimates of Section 3 with
deterministic introductions prove (2), since only the first jump
of slot \(j\) can contribute its cost \(M(w_j)^2\). For compatibility
the threshold for \(e\) works throughout, since each new deterministic
tag is above it and previous output tags escape. Thus \(R\in C\)
and \(R=R\star e\in L\).

## 5. Scalar readings and a tiling

In any one component write
\[
 b_P(x)_f=\mathbb E_{u\sim P_{\lambda(x)}} f(x[u]),\qquad x\in X,
\]
for bounded real Lipschitz \(f\) on \(X\). Take the closure of the
points in the product of their coordinate intervals
\([-\|f\|_\infty,\|f\|_\infty]\). For \(P'=A\star P\) the point
\(b_{P'}(x)\) is the ultrafilter limit of \(b_P(x[u])\) by the
restriction calculation. Thus the closure for \(P'\) is contained
in that for \(P\). The two left factorizations for any two members
of \(L\) give the same compact space for all of them, denoted by
\(Y_v\) in \(W_v\). The factorizations are ground identities of
names and apply to all tests in the component.

**Density.** For any \(P\in L\) the points \(b_P(x)\) are still
dense if the minimum tag of \(x\) must be arbitrarily high, its mesh
arbitrarily small, and it must contain any prescribed finite dyadic
grid among its boundaries. First apply the limit calculation to
\(A\star P\in L\) for any \(A\in C\). After this first draw, the
minimum escapes and the mesh vanishes. Realize the draw in a smaller
basic open patch with slack on its finitely many coordinates. Split
any cells crossing a required boundary, retaining their tags. This
changes \(b_P(x)_f\) by at most the Lipschitz constant times the
number of interior grid points times the initial mesh, by the
merged-list comparison. This proves the assertion.

**Appending a suffix.** Fix a dyadic \(0<a<1\) and a fixed marked
partition of \([a,1)\). Let \(J(x)\) clip \(x\) to \([0,a)\) and
append this suffix, retaining its specified tags. There is a
continuous map on \(Y_v\) taking \(b_R(x)\) to \(b_R(J(x))\).
For a coordinate \(f\), start with an arbitrary \(z\) clipped to
\([0,a)\). Introduce each successive suffix cell with its given
tag, applying \(e\) to all active cells after each introduction.
The iterated reading \(H_f(z)\) is Lipschitz by the merged lists,
with constant at most that of \(f\). We have
\[
                  b_R(J(x))_f=b_R(x)_{H_f}.
\]
Indeed the replacements for the cells of \(x\) meeting the prefix
have their own joint \(R\)-law by projectivity. Restricting to the
occupied pieces gives the same law as the initial serial computation
for \(J(x)\), since unused descendants are deleted at each further
jump and clipped tags stay unchanged. The displayed coordinate formula
is continuous on the closure and has image in \(Y_v\).

Now proceed by induction on the original chart rank \(k\). Assume
that \(Y_c\) is a singleton below \(k\). At any such \(c\) use
\(R^c_{(0)}\) as its unary law. These laws are **exactly** compatible
below \(k\). For a given occurrence take a one-cell input with tag
\(i\) above the eventual threshold. The scalar readings for
\(R_{(i)}\) and \(R_{(0)}\) are equal by singleton in each component.
For a distinguished edge (1) holds at the high tag. The old weak
profiles at the two tags coincide by testing against all
\(b\in L^2(\nu)\), and the maximum discrepancy in the upper model
is a Lipschitz scalar test. Hence (1) holds at tag \(0\) as well.

Fix \(v\) of rank \(k\) and a nonempty basic open subset \(U\) of
\(Y_v\). List in \(W_v\) the discrepancies for compatibility of a
unary law with the previous choices. For each proper ancestor \(c\)
and each old scalar test \(f\), use
\(\left|f-\mathbb E_{R^c_{(0)}} f\right|\). If \(v\) is a
distinguished successor use also all maxima in (1) for the designated
predecessor law. The list is countable since \(X\) is countable,
the fields have real codes, and all predecessor occurrences and
their old reals are counted together.

For any nonempty open \(O\subseteq Y_v\) one can find \(w\) with
\(b_R(w)\in O\), obeying any finite list of those discrepancies to
any positive tolerance, with arbitrarily high minimum tag and any
prescribed grid. By density for \(R\star R\) choose \(x\) with
\(b_{R\star R}(x)\in O\), containing the grid and with all its
tags above the finitely many relevant thresholds. Draw
\(w=x[u]\) with \(u\sim R^v_{\lambda(x)}\). The desired open patch
holds on a full set, cuts persist because there is no merging,
and tags escape. For an old scalar requirement,
\[
           b_{R^v}(x)_f=b_{R^c}(x)_f=\mathbb E_{R^c_{(0)}}f .
\]
Use eventual agreement on the chosen list and singleton at \(c\).
For a panel apply (1) at that list to \((u,t)\mapsto F(x[u],t)\).
Its old weak profile is exactly the required one in \(L^2\), by
the same scalar identity for \(w\mapsto\int bF(w,\cdot)\,d\nu\).
The old exceptional set is avoided by the panel. All required
positive tolerances hold on a full set, proving simultaneous density.

A tiling is a finite partition into standard dyadic cells, possibly
at different depths. Construct words \(w^1,w^2,\dots\) with minimum
tags tending to infinity, containing their depth-\(j\) grids and
converging to zero on the discrepancy list. Require in addition that
on any tiling \((I_l)\) with indices in spatial order satisfying
\[
             j_1\ge j_2\ge\cdots\ge1,\qquad
             j_l\ge\operatorname{depth}(I_l),               \tag{5}
\]
the concatenation of the \(w^{j_l}\) clipped to \(I_l\) has its
\(b_R\)-point in \(U\).

At \(j=1\) use simultaneous density. After stage \(j\) there are
only finitely many new tilings and index assignments of maximum
\(j+1\). The new index fills a prefix \([0,a)\). If \(a<1\) this
is a depth-\(j\) boundary because the first remaining cell has
depth at most \(j\). The remaining suffix is already specified.
Thus each demand is open in the \(b_R\)-point of the new word by
the suffix map, or is just membership in \(U\). All hold together
at \(b_R(w^j)\) by retiling the prefix using depth-\(j\) cells
and index \(j\). There is no extra split at \(a\) even if the
suffix starts with the same index, as \(w^j\) has that boundary.
Use simultaneous density in the intersection, requiring the first
\(j+1\) discrepancies below \(1/(j+1)\), the new grid, and a
minimum tag above the earlier ranges. This completes the induction.

## 6. The multiplier and the exact unary output

For \(b\ge1\) let \(C_b\) consist of the actual marked words from
(5) with all indices at least \(b\). Suppose \(r\) contains every
\(C_b\). For any fixed marked input \(y\), independent successive
\(r\)-words on its cells from right to left give an output in
\(C_b\) on a full set. More generally each cell can use a different
law, provided each contains every \(C_b\). Indeed fix a grid depth
\(D\) for \(y\). For the first draw take a witnessing tiling with
indices at least \(\max(b,D)\), and at each further draw take indices
also above all those previously used. Such witnesses can be chosen
by a fixed enumeration, and the demands are full at each history.
To restrict a tiling to the required input cell, split crossing
cells at depth \(D\). The index on each retained piece is still
at least its depth. All new boundaries were already in the
corresponding \(w^j\), so the clipped marked intervals agree
exactly. Concatenation proves the assertion. In particular
\(L(p,r)\) retains all \(C_b\), regardless of \(p\).

If singleton fails at \(v\), some nonzero Boolean condition there
forces a nonempty basic \(U\) whose closure is proper. On it take
the preceding words and let \(r^v\) be their limit along a free
ultrafilter on the indices. The escaping tags, grids and discrepancy
list give a unary law compatible with every earlier occurrence.
The single-cell tiling gives \(C_b\in r^v\) for all \(b\).
Use \(R_{(0)}\) below \(k\). Singleton was assumed only at smaller
ranks, so \(R^u_{(0)}\) need not yet meet the old requirements at
a rank-\(k\) vertex \(u\). At every untreated rank-\(k\) component,
including the complementary condition at \(v\), use the limit of
\(R^u_{(i)}\) along a free ultrafilter on \(i\) in \(W_u\).
Each fixed ancestor and field
is then handled by the eventual threshold and singleton at the
ancestor. All the unary and panel requirements pass to this limit.
There are no strict occurrences between equal ranks. Mixing and the
maximum principle give an exactly compatible initial family \(r\).

Apply hypothesis 2. Its sequence \(r_i\) gives \(A=V(r_i)\in C\).
At the chosen component on the specified condition every \(r_i^v\)
still contains every \(C_b\). For every actual \(x\), the draw
\(x[u]\) with \(u\sim A_{\lambda(x)}\) therefore belongs to \(C_1\)
on a full set. By (5) and the iterated reading formula,
\(b_{A\star R}(x)\in\overline U\). Since \(A\star R\in L\), the
closure of all these points is \(Y_v\), a contradiction. This proves
singleton by well-founded induction, including limit ranks.

Finally in each component the weak mean and the second moment of
any bounded \(D\)-Lipschitz Hilbert test \(F(x[u])\) under
\(R_{\lambda(x)}\) are independent of the marked input \(x\).
Use scalar projections and the squared norm. But (2), with weights
\(D\mathbf 1_J\) on its input cells, gives
\[
       \operatorname{Var}_{R_{\lambda(x)}} F(x[u])
                              \le D^2\sum_{J\text{ in }x}|J|^2 .
\]
The right side tends to zero on finer grids. Taking the one-cell
input with tag \(0\) gives Hilbert norm limits for \(R_{(0)}\).
The high-tag comparison at the start of the induction now gives
exact compatibility on all charts. This proves the asserted
implication from hypotheses 1 and 2.

## 7. Verification at finite height

Use an arbitrary set of finite chart types of bounded finite height
closed under taking the specified ancestors. Allow each of the four
original constructors, and in addition an ordinary single-input
extension by any complete embedding to an algebra whose extension
counts the reals of the input. A finite chart type can carry extra
ground decorations that distinguish occurrences of different original
types. Use all the occurrences and their stipulated embeddings.
Nothing in Sections 1–6 needed new joins to be available outside a
given system.

**Extension step.** An exactly compatible unary family on
\(X_\theta\) with Hilbert norm limits can be extended to any
unassigned top of these types all of whose predecessors are already
assigned. There is no assertion of norm limits at the new top.
For an ordinary one-input extension take any extending ultrafilter.
For a distinguished successor, given finitely many old fields choose
an old sequence of words on any specified finite intersection of old
full sets making all \(L^2\) errors at step \(n\) at most \(2^{-n}\).
Use Hilbert norm limits for the maps to \(L^2(\nu)\). The old
differences converge almost everywhere to zero and thus uniformly
on each panel. This gives the finite intersection property for all
the required positive tolerances.

At a product join the private laws agree on all Lipschitz tests of
the common model. For a relative random join this uses (1) exactly
as in the manuscript. A bounded Lipschitz test in the common random
extension has old Borel section names on a random condition giving
integer bounds, with zero outside it. The cylinder-average versions
make their common Lipschitz bounds pointwise. The random real avoids
all old exceptional codes. On both sides the inherited maximum
bound gives the same old weak reading evaluated at this real.

For completeness, combine any finite list of private discrepancies
on side \(j\) into one bounded nonnegative Lipschitz test \(f_j\)
of reading zero. If they cannot be met jointly on a specified
minimum tail, a rectangle \((q_0,q_1)\) forces
\(f_0(x)+f_1(x)\ge\epsilon>0\) throughout that tail, with private
names and private bounds and zero readings fixed. In the common
model let \(b_j(x)\) be the greatest lower bound forced by \(q_j\)
for \(f_j(x)\). This preserves the Lipschitz bound. Independent
refinements show \(b_0+b_1\ge\epsilon\) on the tail. Each \(b_j\)
has reading zero on its own side and hence on both, a contradiction.
Include the mesh among the tests. The filter of constraints has an
ultrafilter extension, also through the final collapse. All choices
can be made as names. This argument uses only the fixed domain of
actual finite codes, and works on \(X_\theta\) for all the indicated
ordinals.

Prove the exact unary assertion by strong induction on the finite
height bound \(h\). For hypothesis 1 start with any root law on
\(X_\theta\). At each \(j<h\) smooth the entire current family by
the compatible Hilbert family on \(X\) through \(j\) supplied by
induction. Apply the extension step at every type of height \(j+1\).
The result through \(h\) gives a constant sequence in the approximation
index. For hypothesis 2 start with the given family through \(k\)
and perform exactly the steps for \(k\le j<h\). Its constant
sequence has the required preservation property. No step is needed
at \(h=0\). Sections 1–6 now give the exact assertion at \(h\).

This also shows that on any such finite system there exist compatible
unary laws on \(X_\theta\) for arbitrary nonzero limit \(\theta\).
The ordinary one-input extensions will implement the suppressed
portions of the transfinite diagrams.

## 8. Finite approximations of the transfinite charts

Use the system with the original four constructors and the limit
constructor over an increasing chain. The only counting property
needed here is that every \(W_v\) counts its proper ancestor
occurrences and their old real codes together, as proved in the
diagram note. In particular this is countability in the component,
even when the original chain has uncountable ground cofinality.

For each integer \(n\ge1\) we choose in \(W_v\) a finite truncation
\(D_n(v)\) of each original chart \(v\). This means a name by
recursion on the original rank. Its value is a finite diagram of
ground objects, using the same top algebra \(\mathbb B_v\), and at
each retained vertex its original algebra, with all retained
embeddings the original ones. Record the original type at every
retained vertex. Inherited choices are evaluated from their names
via the original embeddings. The truncation satisfies the following.

* Its height is at most \(n\) and
  \(\operatorname{ht}(D_n(v))/n\to0\).
* If an occurrence \(u\) is retained, the entire earlier diagram
  recorded there is exactly the chosen \(D_n(u)\). If in addition
  \(x\preceq u\) originally and both \(x,u\) are retained, then \(x\)
  occurs in this \(D_n(u)\).
* Every fixed original ancestor occurrence is eventually retained.
  At each fixed nonlimit constructor its original top operation is
  eventually retained as well.

To construct these diagrams, use the unchanged root. A fallback
for any other vertex is the ordinary unary extension directly from
the root to its original algebra, of height one. At a nonlimit
constructor use the selected input diagrams and the original top
operation, provided that this has height at most \(n\) and each
required common occurrence \(c\) is retained on both sides. For
a relative random join require also the specified occurrences of
\(d_i\) with their original distinguished operations. If a requirement
fails, use the fallback.

Here the input diagrams have exactly the required intersection.
Indeed any shared retained vertex was originally below the common
chart \(c\). By the second property in the input diagrams it is
in the chosen \(D_n(c)\). Conversely \(D_n(c)\) is the same on
both sides because the two embeddings of the original \(c\) agree.
This proves that the join can be used, including the recorded
relative random embeddings and panels. It also propagates the
second property. If \(u\) is retained on the left and \(x\preceq u\)
retained on the right, then \(x\) was originally shared, so lies
in \(D_n(c)\) by the property on the right. It is thus retained
on the left and belongs to \(D_n(u)\) there. The other cases follow
within an input or have \(u=v\). By induction the finitely many
required occurrences and operations are eventually present and the
maximum of the input heights plus one is \(o(n)\). Thus the
nonlimit operation eventually succeeds and every fixed ancestor
is eventually retained.

At a limit top enumerate its proper ancestor occurrences in \(W_v\),
with repetitions if needed.
For \(k\ge1\) choose an original chain vertex \(u_k\) dominating
the first \(k\) entries, possible by directedness. For each fixed
\(k\), eventually \(D_n(u_k)\) retains the first \(k\) entries and
has height plus one at most \(n/k\). At index \(n\) take the largest
\(k\le n\) satisfying both tests and make the ordinary unary
extension from \(D_n(u_k)\) to \(v\) using the original complete
embedding. Use the fallback if no \(k\) qualifies. The selected
\(k\) tends to infinity. This proves all the assertions. The
eventual assertions about a fixed \(u_k\) are valid even though
its choice can be new in \(W_v\), because the assertion is forced
for every original occurrence and the entire occurrence set is
old. This proof does not demand an enumeration of all the ancestors
in the ground.

The finite diagrams just described belong to a set of possible
decorated finite charts in the ground. Use, for instance, all
permitted finite prunings with the indicated ordinary unary skips
and the original algebra at each top, retaining occurrences and
construction data up to the canonical type identifications. Every
actual finite choice of old objects is old. Only the finite selected
pattern is recorded, so the private enumeration at a limit vertex
is unnecessary in its decoration. Close this set under recorded
ancestors. The only new constructor used here is the
one-input extension of Section 7. A top retained as a product still
has the correct original quotient product because the input algebras
and all embeddings at that operation are unchanged. Apply Section 7
to the subsystem of height at most \(n\).

For hypothesis 1 choose on this finite-height system an exactly
compatible family on \(X_\theta\). At each \(v\) use at index \(n\)
the component of the selected \(D_n(v)\), mixing over its possible
values. This is a \(\mathbb B_v\)-name, since every candidate
component uses that same algebra. More explicitly let
\(b_{v,D}=\|\dot D_n(v)=\check D\|_{\mathbb B_v}\), using original
addresses for the finite pattern. If \(D\) retains an occurrence
\(u\) with induced pattern \(E\), then
\(b_{v,D}\le i_{u,v}(b_{u,E})\) by inheritance, where \(i_{u,v}\)
is the original embedding. On that Boolean piece the two mixed names
are the two deterministic components of a single finite system.
The finite-system argument takes place on the full algebras before
mixing, so it never assumes that a product remains a product upon
conditioning on the selected pattern. Compatibility therefore holds
for all old tests at once. For a distinguished edge the original
top operation is eventually used. Thus the sequence is eventually
compatible. At index zero use arbitrary unary laws, which does
not affect any eventual assertion.

For hypothesis 2 fix the original cutoff \(k\) and the exactly
compatible family through that rank. On **every** possible finite
diagram of height at most \(n\) whose original top rank is at most
\(k\), assign its original unary name. These are a downward closed
collection of types, and are compatible since the embeddings are
original and every retained distinguished operation is original.
They may have widely varying truncated heights. Let \(p\) be a
compatible family with Hilbert norm limits on the entire finite-height
system, obtained from Section 7. In order of truncated heights
\(1,\ldots,n\), smooth *all* currently assigned vertices by
\(L(p,r)\), then use the extension step on every still unassigned
vertex of that truncated height. Every input needed at that step
is assigned. There is no need to leave any of the initial assignments
fixed under smoothing. The result is exactly compatible on this
finite system, and every originally assigned component has undergone
only finitely many smoothings. Mix according to \(D_n(v)\) as above.
For index zero one can copy index one. This gives hypothesis 2,
including its assertion on any Boolean condition carrying the
tiling restrictions from Section 6.

Both hypotheses now hold for the transfinite system. They were
obtained from the finite-height result without taking any limit of
the ultrafilters along the approximation index.

## 9. Charge names

Take the exactly compatible unary family \(p^v=R^v_{(0)}\)
produced in Section 6. In \(W_v\) define
\[
     m_v(A)=\lim_{x\to p^v}\int_I\mathbf1_A(\ell_x(s))\,ds .
\]
The test is bounded and Lipschitz in the marked metric. The minimum
escapes and the individual integrals are probabilities, so the
values define a charge. The scalar agreement just proved is exactly
the required restriction identity for these names. The diagram
theorem then gives \(\mathsf{ZF}+\mathsf{DC}+\mathsf{LM}\) with a
charge from a strongly inaccessible cardinal in the choice ground.

### Prescribing the ground charge

One can also prescribe an arbitrary ground charge \(m_0\) as in the
finite-height manuscript. In the ground take a unary law \(r^0\)
with histogram \(m_0\). For finite requirements use the finite
partition of the integers generated by the listed subsets. Every
atom with positive charge is infinite. Approximate the masses by
dyadic multiples of a common \(2^{-b}\) summing to one, leaving
zero masses zero. On a depth-\(b\) grid use tags from the respective
atoms above the prescribed minimum. Letting \(b\) be sufficiently
large gives the finite intersection property including the mesh
requirements.

Record for every dyadic-endpoint interval \(J\) and bounded old
sequence \(a\) the value
\[
     h(J,a)=\mathbb E_{x\sim r^0}\int_J a(\ell_x(s))\,ds .
\]
Every smoothing \(L(p,r)\) preserves these restricted histograms
of \(r\), by conditioning on the outer word and adding the readings
on the finitely many intersections with \(J\). Apply hypothesis 2
at \(k=0\). It gives an element \(V(r_i)\in C\) with root unary
readings \(h(J,a)\) at every input tag \(i\).

The members \(P\in C\) whose root laws \(P^0_{(i)}\) all have these
restricted histograms form a nonempty left ideal \(D\) in the
original \(C\). Indeed for any \(A\in C\) the final substitution in
\(A\star P\), conditioned on the first draw, adds the values
\(h(J\cap J',a)\) over its cells \(J'\). Every position has the
required marginal regardless of its input tag. Start the descent
of Section 4 with a generator in \(D\). All later generators remain
in \(D\), including at limits by (4) and the formula for \(P_\delta\).
This supplies a minimal left ideal \(L\) of \(C\) contained in \(D\).
All multipliers used in Sections 5–6 still range over the full
semigroup \(C\), including the multiplier changing the root to force
a tiling. The final \(R\) belongs to \(L\) and thus has the prescribed
root histogram.

This refinement can be applied after both hypotheses have been
proved. The finite-height induction proving them requires no
prescription of the root charge.

### The integral identity

The same family gives the integral identity in the manuscript.
For an old bounded sequence of Borel codes \(a_i(t)\), use
\[
              F(x,t)=\int_I a_{\ell_x(s)}(t)\,ds.
\]
This is an observation field of Lipschitz constant at most twice
the common bound. In the old chart its weak reading \(g\) satisfies
\(\int b g\,d\nu=L_{m_c}((\int b a_i\,d\nu)_i)\) by the finite
histogram formula and uniform approximation. In a present
distinguished successor (1) holds for this single final family.
Every later chart containing the successor inherits the scalar
maximum bound. Consequently at every point \(t\) of the conull
panel union in the symmetric model, localization of \(t\) to such
a chart gives \(L_m((a_i(t))_i)=g(t)\). Taking \(b=1\) gives the
integral formula. Simultaneous Borel approximation for sequences
also allows a uniformly bounded sequence of arbitrary functions
in that model, by applying it to all rational level sets at once
and reconstructing bounded Borel functions off the common null set.

## 10. Optional extension to a fixed number of slots

The reverse serial argument from [the induction note](dc-induction.md)
also applies to the tagged kernels. This extension is unnecessary for
Section 9. For \(P\in L\) and \(x\in X^m\), consider
\[
      b_P^m(x)_f=\mathbb E_{u\sim P_{\lambda(x)}} f(x[u])
\]
for bounded Lipschitz \(f\) on \(X^m\). This is independent of the
input tuple, including all its tags.

Induct on \(m\), with the unary case given by Section 6. In the
forward serial kernel \(R\), hold the last input word fixed. Its
successive cells are introduced after all those of the preceding
slots. The continuation from the preceding \(m-1\) outputs is a
bounded Lipschitz test of them by the same restriction and coupling
as in the suffix argument. Thus \(b_R^m\) is independent of its
first \(m-1\) inputs. Construct \(T\) by introducing slots from
right to left and always keeping the active list in ordinary slot
order. Deletion, the variance estimate, and \(T\star e=T\) hold
as before, so \(T\in L\). Now \(b_T^m\) is independent of its last
\(m-1\) inputs. Since \(R=A\star T\) for some \(A\in C\), the
iterated reading for \(b_R^m\) depends only on the first input
through the first output marginal of the initial substitution,
by projectivity. Thus \(b_R^m\) is constant. Every other member
of \(L\) is a left multiple of \(R\), proving the assertion.

Using the fine grids in all slots bounds the now constant variance
of a \(D\)-Lipschitz Hilbert test by \(mD^2 2^{-b}\) at every
depth \(b\). Hence all the laws \(R^v_{(0,\ldots,0)}\) have Hilbert
norm limits. They are projective and exactly compatible at every
arity by the high-tag comparison of Section 5.
