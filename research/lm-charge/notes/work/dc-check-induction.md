# Independent check of the marked-partition induction

I checked Sections 1–10 of [the approximation note](dc-approximation.md),
including the threshold quantifiers added by 16:59 UTC on 16 December,
against the four constructors and the additional chain constructor in
[the diagram note](dc-diagram.md). I find no gap in the simultaneous
induction, assuming those chart conventions. In particular the
construction keeps the maximum on the compact set inside each
ultrafilter reading. The unresolved weaker-panel join from
[my earlier approach](dc-induction.md) is consequently irrelevant
to this proof.

## 1. Logical dependency order

Write \(A(\mathscr D)\) for existence of an exact compatible unary
family on \(X=X_\omega\) with Hilbert norm limits, where \(\mathscr D\)
is a set of charts closed under the recorded ancestors. Write
\(H_1(\mathscr D)\) and \(H_2(\mathscr D)\) for the two hypotheses of
Section 1 of the approximation note. There are three separate steps.

1. Sections 2–6 show \(H_1(\mathscr D)\land H_2(\mathscr D)
   \Rightarrow A(\mathscr D)\) for any set of well-founded charts
   satisfying the countability premise. Their only induction on the
   original chart ranks is the singleton induction inside a single,
   already fixed semigroup. It uses \(H_2\) as a hypothesis.
2. Section 7 proves \(A\) for every permitted **bounded finite-height**
   system. Strong induction on the finite bound verifies both hypotheses
   using only earlier bounds. It also gives exact compatible unary laws
   without the norm requirement on every \(X_\theta\) at that bound.
3. Section 8 uses these bounded-height results on the finite decorated
   templates to establish \(H_1,H_2\) for the original transfinite
   diagram. Apply step 1 once more to that diagram.

There is no call to \(A\) on the transfinite diagram in step 3.
Nor is there a call to \(A\) on the union of all finite heights.
Each approximation index uses a separately chosen bounded system.
Arbitrary ordinal tower lengths in Section 3 use \(H_1\) for the
activation alphabet only. The kernel semigroup itself is always on
the countable alphabet \(X\).

There is no class-sized choice hidden here. Define \(C\) by its
kernel requirements before choosing any auxiliary sequences. Once
\(H_1\) at \(\omega\) gives nonemptiness, choose an infinite initial
ordinal \(\lambda>|C\times C|\). The two algebraic descents need
only towers through \(\lambda\), so a set-indexed choice of witnesses
to \(H_1\) for limit \(\theta\le\lambda\) suffices. The quantifier
over all \(\theta\) in the hypotheses is a convenient stronger
statement, established separately for each alphabet.

As a check on the direction of dependence, after \(A(\mathscr D)\)
has been proved one could even obtain exact Hilbert laws on every
\(X_\theta\). Draw \(x\) from the exact Hilbert law on \(X\), then
fill \(J\) independently using the \(H_1\) law on \(X_\theta\)
at the index given by its tag. Identical marked cells use the same index,
so the conditional mean is Lipschitz by the ordered union coupling.
The inner variance is bounded by \(D^2\operatorname{mesh}(x)\).
For each fixed occurrence its threshold is passed on a full set
of outer words. This gives exact compatibility by the two-step comparison.
This stronger conclusion is unnecessary at any earlier step.

## 2. The finite bootstrap

Use finite **height**, with any set of types of those heights.
Every individual template is finite. Extra unary extension steps
only require the indicated complete embedding and that the upper
model counts the real codes of its precursor. In particular a skipped
part of the diagram need not be a product of retained subdiagrams.

At bound zero choose any unary ultrafilter on each \(X_\theta\).
For \(H_2\) keep the given unary family unchanged. This uses no
Hilbert controller at bound zero. The implication in step 1 supplies
that controller. At a positive bound \(h\) let \(\mathscr D_{\le j}\)
be the subsystem through \(j<h\). Induction gives the Hilbert
controller on \(X\) on \(\mathscr D_{\le j}\), even when the actual
working family is on \(X_\theta\) for uncountable \(\theta\). The
mixed-alphabet smoothing lemma applies because the outer words are
on \(X\), while the conditional Hilbert mean is a bounded Lipschitz
map on \(X\). The inner independent replacement variance is bounded by
\(D^2\operatorname{mesh}(x)\) regardless of the output alphabet.
It restores norm limits to the entire currently assigned family.
The one-step extension then adds height \(j+1\). This proves \(H_1\)
by starting at the root and \(H_2\) by starting at the supplied cutoff.
Both are constant sequences in the approximation index at this step.

The proof on \(X_\theta\) does not enumerate the old fields. At a
distinguished step only finitely many old fields at once are used.
The chosen approximating sequence of words can be taken inside the
predecessor model. The resulting sequence of Borel sections has an old
real code even if the field on all words has no single real code.
At a relative product, a common random test has Borel sections chosen
in the old model. The pairwise \(L^\infty\) inequalities give simultaneous
pointwise Lipschitz versions by cylinder averages. For every actual old
input the random real avoids its old exceptional code. These statements
do not take an uncountable union of null sets.

At a product, the finite list of demands from each side belongs to that
side, including the centered readings. On a witnessing rectangle fix
private names, bounds and zero readings. Pointwise greatest forced
lower bounds are common-model Lipschitz tests. If their sum fell short
at one actual word, two independent refinements would force the same
shortfall for the private sum. Nonnegativity and the private zero
readings force zero readings for the two lower bounds. Agreement on
common tests then contradicts the positive bound on the minimum tail.
This checks that the extension step used in the bootstrap applies to
the decorated diagrams.

## 3. Finite truncations really can be chosen coherently

The relevant invariant is stronger than merely remembering each
occurrence eventually. At a fixed positive index \(n\), for every
retained occurrence \(u\) in \(D_n(v)\), one needs
\[
   \operatorname{Vert}(D_n(u))
       =\operatorname{Vert}(D_n(v))\cap\{x:x\preceq u\},
\]
with the original arrows and selected data on that subdiagram.
This is set equality after transporting the occurrences to the common
host. In particular the truncation records the induced order among
its retained vertices, even if some intermediate vertices are skipped.

The direct fallback to the root has this property. At a binary join
every originally shared occurrence belongs to the original common
chart \(c\). Once both inputs retain \(c\), each shared retained
vertex must lie in \(D_n(c)\) by the invariant in either input.
Both evaluations of \(D_n(c)\) agree because the embeddings of
\(\mathbb B_c\) into the top agree. Conversely everything in
\(D_n(c)\) is retained in both inputs. This proves the equality
of the actual intersection with the selected common subdiagram.
If \(x\preceq u\) with \(u\) retained on the left and \(x\) retained
on the right, then \(x\) was originally on both sides, hence is in
\(D_n(c)\) on the right and therefore on the left. The invariant on
the left puts it inside \(D_n(u)\). The same argument applies with
the two sides reversed. Equal unlabelled types in different occurrences
do not identify their generic filters.

In a relative join it is important to check the **original operation**
at each \(d_i\), since retaining \(d_i\) only as a fallback could lose
the panel assertion. Section 8 imposes this check. The common algebra,
quotients, embeddings and designated panels then have their original
values. The original top algebra is still the required product
completion followed by its original collapse.

At a limit, take the enumeration of occurrences in \(W_v\) and the
dominating chain vertices \(u_m\) used in the note. For each fixed \(m\),
the first \(m\) entries are retained inside \(D_n(u_m)\) for every
sufficiently large \(n\), and
\[
             \frac{1+\operatorname{ht}(D_n(u_m))}{n}
                         \longrightarrow 0.
\]
Every particular \(u_m\) and finite list of entries consists of old
objects. The assertions for its selected truncations were forced for
every one of these occurrences, and the eventual inequalities about
the resulting sequence persist from \(W_{u_m}\) to \(W_v\).
The enumeration itself may be new. Thus the maximum qualifying
\(m_n\le n\) eventually exceeds every fixed bound. Using
\(1+\operatorname{ht}(D_n(u_{m_n}))\le n/m_n\) proves the sublinear
height estimate and ensures the cap \(n\). It also gives eventual
retention of each fixed occurrence. The order invariant is inherited
inside the selected chain vertex, and the new unary skip adds the
original top. At a nonlimit constructor only finitely many prescribed
occurrences and operations must be present and the maximum of the
input heights plus one is still \(o(n)\). Thus fallback is eventually
unnecessary there.

This diagonal step avoids the invalid inference that merely choosing a
cofinal sequence \(u_n\) would make \(D_n(u_n)\) remember everything.
It works for uncountable ground cofinality. The countability premise
comes from Section 6 of the diagram note. The final-collapse functions
of distinct strict nonroot ancestors are already distinct in the
preliminary extension. Their indexed family is present there by the
ground embeddings. The final collapse therefore counts the ancestor
set together with all its earlier reals. The root can be added separately.

## 4. Mixing the finite assignments

Fix \(n\ge1\). The possible finite decorated templates form a ground
set closed under the retained ancestors. Finite lists of old vertices,
arrows and construction choices cannot be newly added by forcing.
The decoration should retain the original canonical type and the
original occurrence arrows at each step, transported on taking
ancestors. In particular two unary skips with different original
embeddings must remain distinguished. This is the recording convention
already specified in the note.

For \(H_1\), choose the exact assignment for the entire bounded system
of templates through height \(n\). At original type \(v\), all candidates
for \(D_n(v)\) use the same \(\mathbb B_v\). The Boolean values of its
possible values partition \(1\), so the selected ultrafilter is an
ordinary mixed name. For a retained occurrence \(c\preceq v\), its
standalone selection agrees with the subdiagram of the selected
template at \(v\), evaluated along that occurrence. The exact
finite-system assertion is universal over the old tests. Consequently
the integer after which the occurrence is always retained works
simultaneously for all tests. Likewise the threshold for retaining
the original distinguished step works for all fields and all panels.
No common threshold over different occurrences is asserted.

For \(H_2\), let \(k\) be the original cutoff. Initialize all height-
\(\le n\) templates whose **original** top rank is \(\le k\) with
the given original name. This class is downward closed even for
unary skips, because original ranks strictly increase on actual
ancestry arrows. Its compatibility is exact. Let \(p\) be the exact
Hilbert controller produced on the entire height-\(\le n\) system.
For \(j=1,\ldots,n\), smooth every assigned template, including the
initial ones of truncated height bigger than \(j\), then add every
unassigned template of height \(j\). At the start of this round all
strictly lower truncated heights are assigned. No already assigned
template can require an unassigned ancestor by downward closure.
New tops of the same truncated height are incomparable, so the
extension step is legitimate simultaneously. Only the earlier
exact controller on this **finite-height** system is used.

For each initially assigned template \(T\) over \(v\), its final
component is exactly an \(n\)-fold composition of maps
\(s\mapsto L(p^T,s)\) applied to the original \(r^v\). The controller
may depend on \(T\). Mixing over \(D_n(v)\) keeps that assertion
inside \(W_v\) on each piece of the partition. This proves precisely
the local preservation demanded in \(H_2\). Copying index 1 to
index 0 matters here, since the later multiplier must preserve the
tiling sets on **all** input tags, including tag zero.

## 5. Why the tags remove the need for a transfinite law limit

For a kernel at a fixed occurrence, the eventual threshold is common
to all finite input lists and all corresponding old Lipschitz tests.
For a product \(P\star Q\), it suffices to take the threshold for
\(P\) on the original list. Every cell tag of every word in that
first finite draw exceeds the threshold for \(Q\) on a full set.
The inner agreement thus applies to the list of all cells, even
though its length was not known in advance. Independent powers
\(V(r_i)\) use the same threshold as the unary sequence, by successive
conditioning. Both facts hold as well for the compact maxima by the
old weak continuation and the triangle inequality.

The tower step is where a single bound on all kernels below
\(\delta\) would be unjustified. Only the thresholds for the
activation and fresh-word sequences are used to lower-bound the
original input tags. For each fixed finite activation tuple \(h\),
the jumps it determines use finitely many kernels. Take their
threshold maximum \(N_h\) in the upper model at that time. Every
fresh draw and every jump output has all tags above \(N_h\) on a
full set after its earlier history. Occupied subcells retain their
tags. Thus the **first** jump and all later jumps have input lists
above their respective thresholds. The fresh initialization in
Section 3 is essential. No threshold uniform in \(h\) is needed.
Every comparison is on an actual old history, and only after the
finite conditional discrepancy is zero is the outer activation
reading taken.

Associativity and deletion are exact on all tags. For two fixed
substitutions, the used intermediate cells are an ordered sublist
known before the last draw. Intersecting a marked cell with a fixed
interval either removes it or clips its endpoints without changing
its tag. This proves the restriction identity even for repeated
tags. Matched cells have identical marked intervals in both runs,
so their entire outputs agree, including endpoints. The union
comparison on the active lists therefore gives exactly the stated
weighted Lipschitz bounds. Removing a blank jump uses exact tower
coherence and these restriction identities, not eventual agreement.

## 6. The singleton induction and the untested low tags

Once the singleton assertion holds at two comparable vertices, put
\(x_i=\{([0,1),i)\}\). Then for any bounded Lipschitz test \(f\)
in either component,
\[
        b_R(x_i)_f=\mathbb E_{R_{(i)}} f
                  =\mathbb E_{R_{(0)}} f .
\]
For an ancestry arrow choose any integer \(i\) above the threshold
in its upper model and insert the high-tag equality between the two
displayed low-tag equalities. For a distinguished edge, apply the
lower equality to every scalar projection
\(x\mapsto\int b(t)F(x,t)\,d\nu(t)\) with \(b\in L^2\).
The old profiles at tags \(i\) and \(0\) agree in \(L^2\), hence their
old versions agree on \(K\). The maximum error with that target is
a single Lipschitz test in the upper model. Apply the upper singleton
equality to transfer its zero reading to tag zero. A low-tag identity
of ultrafilters on arbitrary sets is neither used nor proved.

At current rank \(k\) singleton is known only at proper ancestors.
This suffices for simultaneous density. Choose \(x\) in the density
argument for \(R\star R\) with all tags above the finitely many
relevant thresholds. The word \(x\) is a finite old code even if
selected using the upper generic. Apply eventual compatibility at
the list \(\lambda(x)\) to the scalar pullback or the old field
\((u,t)\mapsto F(x[u],t)\). The lower singleton gives the correct
tag-zero reading. Since the draw is an ultrafilter, equality of the
scalar reading with the prescribed real gives reading zero for the
absolute error. This last step would need more than linearity for
general means.

The suffix identity is valid even when the cut clips a marked cell.
Restriction changes the endpoints of retained pieces, but every tag
in the retained list survives unchanged. The extra descendants to
discard at each further serial draw are fixed by the preceding
history. The suffix test has the required Lipschitz bound by the
matched-cell coupling. Therefore every new tiling requirement is open
in the prospective prefix point. With maximum index \(j+1\) the
first cell of the remaining suffix has depth at most \(j\), so its
left endpoint is a depth-\(j\) boundary. Retiling the prefix using
the depth-\(j\) grid introduces no new endpoints in \(w^j\). The
common witness for the finite intersection is valid even when the
suffix begins with index \(j\).

For a failure on a nonzero Boolean piece, the chosen tilings define a
unary ultrafilter there. At every untreated component of rank \(k\)
and on the complementary piece take the ultrafilter sum of the
\(R_{(i)}\) along a free ultrafilter in that component. For each
fixed ancestor the target on a scalar test is constant at all high
indices by the **ancestor's** singleton property. Similarly the
old field target is fixed on each panel. The ultrafilter sum preserves
these readings and minimum escape and mesh. Its role is solely to
give a compatible initial family for \(H_2\). No Hilbert norm limit
for that sum is asserted. In particular the proof avoids prematurely
using \(R_{(0)}\) at untreated current-rank vertices.

Taking the arbitrary sums independently in the different component
models is harmless. No two distinct current-rank types are related by
strict ancestry. Mixing and the maximum principle give one ground
family, transported at every occurrence. Each operation in \(H_2\)
preserves the full sets \(C_b\) on the specified Boolean piece.
At a right-to-left draw choose indices for the next witness above
all indices in the previously chosen finite witnesses. For an input
grid of depth \(D\) also require all indices to be at least \(D\).
A dyadic cell crossing an input boundary may be split to depth \(D\)
and all the new cuts were already present in its chosen word. Thus
the new marked endpoints agree exactly. The argument tolerates
different laws on different input cells, as required for
\(A=V(r_i)\).

Each \(b_{A\star R}(x)\) therefore belongs to the prescribed proper
closed set on that piece, for every \(x\), including low-tag inputs.
Since \(A\star R\) and \(R\) are in the same ground minimal left ideal,
their mutual left factorizations are exact names. Their closures agree
also on this Boolean piece. This is the contradiction at rank \(k\),
including when \(k\) is a limit.

## 7. End of the argument

For a bounded \(D\)-Lipschitz Hilbert map \(F\), singleton fixes all
scalar projections of the weak mean and also the reading of
\(\lVert F\rVert^2\), so the variance is constant in the actual
marked input \(x\). Replacement in each cell \(J\) has weight
\(D\mathbf1_J\). On the depth-\(b\) grid the variance estimate is
\(D^2 2^{-b}\), proving that the constant is zero. Use \(x_0\) to
obtain the exact unary controller. Finally
\[
      x\longmapsto\int_I\mathbf1_A(\ell_x(s))\,ds
\]
is \(1\)-Lipschitz for the marked metric, so its reading agrees on
each old subset of the integers. Normalization and finite additivity
are inherited from each actual word and the minimum condition kills
singletons. Thus the conclusion is exactly the coherent charge
assignment required by the diagram theorem.

The optional prescription of a ground charge in Section 9 also passes.
For a fixed initial root law, the readings on **all** dyadic intervals
are preserved by each smoothing, by adding the finitely many intersection
terms with the outer partition. Applying \(H_2\) at the root gives a
kernel with the prescribed interval readings for every tag. Kernels with
these root readings form a left ideal because every marginal of the
rightmost kernel, at every tag, gives the correct reading on its
assigned intersection. Beginning principal-ideal descent there keeps
the generators there, including at limits. Any smaller principal
ideal would be a subset of the same left ideal, so the resulting
minimality is with respect to the full semigroup. This leaves all
the perturbing multipliers available in the singleton proof. It is
important to impose the prescription only after establishing
\(H_1,H_2\), as the note does.

### Additional conclusions in Sections 9 and 10

For the integral identity, the countable sequence of Borel codes
has a single real code, hence reads at one present \(c\). For
\(b\in L^2(\nu)\) each coefficient \(\int b a_i\,d\nu\) has
absolute value bounded by \(\|b\|_2\) times the uniform bound. The
finite sum for each word and uniform approximation by finite-range
coefficient sequences therefore give precisely the claimed weak
identity. For \(t\in G_{c,d}\) take a common upper chart \(v\)
containing \(d\) and reading \(t\). The maximum test is old at \(d\),
and its value as a real function on \(X\) persists at \(v\), so the
absolute error at this \(t\) is bounded by a scalar test of reading
zero at \(v\). The chart histogram agrees with \(L_m\) on bounded
sequences read at \(v\), by uniform approximation from indicators.
Consequently the identity holds off one coded null set. The
simultaneous Borel approximation of the rational strict level sets
in the diagram note suffices for the arbitrary-functions version.

The optional arity induction is also valid. Induct on \(m\) for all
\(P\in L\) at once. With the last word fixed the remainder of the
forward serial process is a Lipschitz continuation on \(X^{m-1}\)
by restriction, since all its new tags and intervals are fixed.
In reverse order the active list must be kept in the original slot
order, as specified, so deletion and \(T\star e=T\) still hold.
Thus \(b_R^m\) depends only on the last word and \(b_T^m\) only on
the first. For \(R=A\star T\), the iterated reading depends only on
the first word, since the relevant marginal of \(A\) is obtained
by deleting every slot for later words. For \(m\ge2\) the two
dependences force constancy. All left multiples have the same
value. This justifies low-tag transfer at every arity by taking one
cell per input word, with the scalar maximum argument unchanged.

For exposition I would retain the two separate rank parameters in
the final proof, the three-step dependency ordering in §1 above,
and the explicit distinction between equality of scalar readings
at low tags and equality of laws as full projective kernels. These
are clarifications. I found no required correction to the argument.
