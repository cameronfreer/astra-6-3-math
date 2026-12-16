# Referee check of finite truncations and marked kernels

I read [dc-approximation.md](dc-approximation-P0.md), SHA-256
67F2A6CE810FD72796B58BC2119699A5BD48DD2014DE0C2385C83D19CAEE5B50,
and checked the chart hypotheses against [dc-diagram.md](dc-diagram-P0.md),
SHA-256 E62DD8FE2E37637CF09CAD021903632B09DE337AC5FFDD4F5F552904FD79F635.
The references to §§1–9 below are to the approximation note.

**Verdict.** I find the truncation argument valid. In particular I
find no missing extension theorem at an infinite rank. The finite
systems must use the full original Boolean top algebras even where
a predecessor list has been shortened. The choice of a finite
system of names is made before mixing over the new truncation codes.
The choices and uniformities needed for that order of operations
are detailed here. This is a check of the analytic approximation
argument, not a new audit of the entire symmetric forcing proof.

## 1. What can be decided after passing to the top

For an original type \(v\) let \(A(v)\) be its ground set of
vertex occurrences, including its top. Write \(v|u\) for the
original standalone type of occurrence \(u\), and remember the
identification of this type's vertices with the occurrences below
\(u\) in \(v\). This is a relation on occurrences. Distinct copies
of one type in one host need not induce the same generic.

In \(W_v\), the set \(A(v)\) and the reals of all its proper
predecessors together are countable. The premise used from §6
of the diagram note has the following justification. Each strict
nonroot ancestor carries the Cohen function read from its own
final collapse. Any pair of distinct such functions is different
already before the final collapse at \(v\). For comparable vertices
this follows from Cohen unboundedness at the later vertex. For
vertices separated in a binary join, the function of one side
is unbounded over the common earlier chart by induction. It stays
unbounded over the common random extension since a random name
for an integer function has a ground eventual upper bound by
summable exceptional probabilities. In the ordinary product of
quotient posets, domination by a right function starting at a fixed
integer would, on a rectangle, imply domination on the left by the
ground sequence of possible right values picked one at a time below
the right condition. This is impossible. At a limit the two
ancestors already occur together in a chain member. The map from
nonroot predecessor occurrences to these distinct functions is in
the preliminary model, by the given names and embeddings. Its
reals are counted by the final collapse. The root is a single extra
occurrence.

There is no assertion of a ground enumeration of \(A(v)\).
In particular an original limit chain of uncountable ground
cofinality is allowed. Each finite tuple of members of a fixed
ground set is still a ground object. A name for an enumeration
at the top, as well as names for each of the diagrams below,
can be chosen by the ordinary maximum principle in the choice
ground. This is done once per type, using transported names at
its occurrences. All these choices form sets.

## 2. A precise truncation invariant

For each \(n\ge1\), in \(W_v\) represent the pruning by a finite
subset \(T_n(v)\subseteq A(v)\) containing the root and top,
with the indicated constructor data and full original embeddings.
For \(u\in T_n(v)\) require
\[
 T_n(v)\cap\{x:x\preceq u\}
    =\iota_{u,v}\bigl(T_n(v|u)\bigr),                         \tag{a}
\]
including equality of the recorded operations on the right.
Here \(\iota_{u,v}\) transports addresses, and the right hand side
uses the name at the induced generic at \(u\). The assertion does
not require the same choice at two distinct occurrences of \(v|u\).

The floor case is the root or the single skip from the root to
the original top. The skip is legitimate because this is a complete
embedding, and a nonroot top counts the ground reals. Keep a flag
distinguishing the skip from the original operation even if the two
ends agree. A single-input operation using its chosen predecessor,
or a skip to a limit from just one chain member, plainly preserves
(a). At a binary operation check that both selected input diagrams
contain the original common occurrence \(c\). For a relative random
join check also both \(d_i\)'s with their original distinguished
operations. The lower names at \(c\) have identical evaluations on
both sides because the embeddings of the full algebra of \(c\) into
the top agree. Every shared retained occurrence was originally below
\(c\) and belongs to its selected diagram by (a) in either input.
Conversely the selected diagram at \(c\) belongs to both inputs.
This proves exact intersection. For \(u\) retained in the left input
and \(x\preceq u\) retained on the right, \(x\) also occurs originally
on the left. Thus \(x\preceq c\), hence \(x\) is retained at \(c\)
and on the left, and (a) there places \(x\) below the retained \(u\).
The calculation is symmetric and handles equal input types, shared
vertices and an input equal to \(c\).

The old quotient product is preserved, including the two embeddings
over \(\mathbb B_c*\dot{\mathbb D}_c\) in the random case. In fact
the lower algebras of \(c,d_i,a_i\), the names for panels at \(d_i\),
and the algebra at the new top are exactly the originals. In
particular there is no attempt to recover an embedding from only a
projection onto selected coordinates. The construction does not
require a new factorization of the random algebra.

## 3. Height control and eventual coverage

Induct over the original well-founded ranks. The height bound
\(h_n(v)\le n\) follows by the explicit acceptance test and the
one-edge fallback. For each ordinary successor or join there are
only finitely many required occurrences and flags. Each requirement
is eventually satisfied by induction in the appropriate input.
The maximum input height plus one divided by \(n\) tends to zero,
so the cap eventually permits the operation. Each original ancestor
then persists by choosing an input containing it. The same argument
works for a successor of a vertex of limit rank.

At a limit take one enumeration of the strict occurrences in
\(W_v\). For each \(j\ge1\) fix **before varying \(n\)** one
chain member \(u_j\) dominating the first \(j\) occurrences. The
finite segment and the chosen chain member are ground objects.
The eventual statements at \(u_j\) hold for its actual induced
generic. More explicitly, for each original occurrence the complete
embedding preserves the assertion that, for all sufficiently large
integers, a particular old vertex is retained. The assertion is
absolute on the evaluated sequence of finite sets. These assertions
hold simultaneously for every pair in the ground set of such pairs.
Thus even for the selected \(u_j\), there is in \(W_v\) an integer
\(N_j\) after which the first \(j\) entries are retained and
\(j(h_n(u_j)+1)\le n\). There is no need to find these integers in
advance in any lower model.

The largest successful \(j(n)\le n\) is at least \(j\) for
\(n\ge\max(j,N_j)\). In particular it tends to infinity, even if
it is not monotone. The retained diagram therefore eventually
contains each entry, and \(h_n(v)/n\le1/j(n)\) after the fallback
ceases. Taking an arbitrary chain member anew at every test without
checking it, or changing the enumeration with \(n\), would not
justify this estimate. The schedule in §8 uses the correct order.

## 4. The ground system of all candidates and the mixed names

For fixed \(n\), take the **set of finite diagrams**, with possibly
many members, of heights at most \(n\). One concrete decoration is to
code each diagram rooted at \(v\) using the original type \(v\), a
finite subset of its original occurrence addresses, and, at every
retained vertex, a flag for the original operation or a skip, with
its input addresses. Take only legally constructed diagrams satisfying
the induced order in (a). At a retained lower root \(u\) recode the
restricted diagram in its standalone \(v|u\) addresses. Remember the
full embeddings, the random embeddings and panel names wherever
required. These are ground data and restrictions compose by the
canonical address maps. This yields a system closed under its recorded
predecessors. There are no generic parameters in the decoration.
In particular an occurrence should not be permanently decorated by
the identity of a larger host when used as a standalone type. Such a
convention could break the equality of the two laws at that occurrence.
The standalone convention is the canonical type identification of §8.

Let \(q_E\) be one name at each such decorated type in an exactly
compatible family. If \(E\) is rooted at \(v\) this is a
\(\mathbb B_v\)-name. Mix them to a single name \(q_n^v\) on the
antichain
\[
 \{\|D_n(v)=\check E\|_{\mathbb B_v}: E\text{ rooted at }v\}
       \setminus\{0\}.
\]
Its join is one since the candidate set exhausts the possible
finite values. This remains valid if the antichain is large. For
an occurrence \(u\) retained in \(E\), the event \(D_n(v)=E\)
implies on the embedded algebra that the lower mixed name uses
the recoded \(E|u\), by (a). Thus on this event the selected pair
has exact agreement on **all** lower bounded scalar Lipschitz
tests. The same holds for all old fields and all panels on retention
of a distinguished operation. The exact agreement for the selected
candidate was forced on the whole algebra before making the case
distinction, so conditional selection causes no bias in these
equalities.

Consequently for each fixed occurrence in the upper model there is
an integer threshold for all subsequent \(n\) and **all tests at
once**. The threshold comes from eventual retention alone and may
depend on the generic. Different occurrences need not have a
common threshold. At a distinguished successor, the integer for
retaining its original operation gives the simultaneous threshold
for (1). Index zero can duplicate index one in both constructions.

## 5. The arbitrary initial family in hypothesis 2

Fix an original rank bound \(k\) and any exactly compatible family
\(r\) on all original vertices through \(k\), with no norm-limit
assumption. At each candidate with original top of rank at most
\(k\) assign the corresponding original name. This is a downward
closed subsystem, since every retained proper ancestor has strictly
smaller original rank. Its scalar comparisons are old comparisons,
including along all unary skips. Every panel requirement in this
subsystem is attached to an original distinguished operation. Thus
the initial assignment is exactly compatible, even if some initial
candidates have truncated height \(n\).

Take a single compatible Hilbert family \(p\) on **all** candidates
of height at most \(n\), obtained already by the finite-height result
in §7. Before each round \(j=1,\ldots,n\) smooth the whole assigned
subsystem by \(L(p,r)\). Compatibility is preserved and every
assigned component gains norm limits. Initially all roots are
assigned. Before extending at \(j\), all vertices of height below
\(j\) have been assigned, so every unassigned candidate of height
\(j\) has its required inputs. None can be a missing ancestor of an
already assigned vertex by downward closure. No two new candidates
of this height have a strict ancestry between them. Hence all can be
extended independently, preserving exact compatibility. The last new
tops need no norm limits.

Every initial candidate has undergone \(n\) smoothings with its
corresponding outer law, including at rounds where it had no unassigned
neighbors. The preservation assertion needed by §6 is componentwise,
so it holds after mixing, also on a prescribed Boolean condition
carrying a particular sequence of tiling sets. The argument needs
neither consistency of the smoothing families for different \(n\)
nor norm limits for any originally supplied \(r\). For hypothesis 1
one instead uses the exact finite-height family on \(X_\theta\)
without a prescribed initial segment and applies the same mixture.

## 6. Finite-height theorem used here

The finite systems can have a set of many types at each height.
The proof uses only finitely many ancestors **per type** and the
count of their old reals after passing to that top. The semigroup and
the tower in §§1–6 require no ambient availability of joins other
than the operations recorded in the chosen system. At height \(h\)
the two hypotheses are verified using the induction conclusion on
the systems through \(j<h\). Starting either with arbitrary root
laws on \(X_\theta\) or with the supplied exact family through \(k\)
on \(X\), first smooth all laws assigned through \(j\), then extend
to \(j+1\). Constant sequences meet the eventual quantifiers. At
\(h=0\) use the given values directly. This finite induction invokes
no conclusion about truncations.

I checked the following points in the extension step.

* Across a skip the upper ultrafilter can contain the old one as
  a filter base on the same underlying \(X_\theta\). All actual finite
  codes are old because ordinals are unchanged. The old finite
  intersection property, all minimum tails and every particular mesh
  condition therefore persist. At a distinguished successor the old
  Hilbert limits supply the summably accurate approximations for any
  fixed finite list of fields while meeting a prescribed old full
  set. Only a countable old sequence of sections is used for a given
  approximation, even if \(\theta\) is large.
* At a relative join work over \(W_c[t]\). For a Lipschitz test there,
  restrict a name to a condition forcing integer bounds on the norm
  and the Lipschitz constant. Use zero elsewhere. For every actual input
  take the old representative, and use the indicated cylinder versions
  to enforce all Lipschitz bounds pointwise. The random \(t\) avoids
  each individual old exceptional code, with no measure assertion
  about their union. The maximum on \(K_{c,d_i,j}\) is a bounded
  Lipschitz scalar test in the distinguished successor, and its
  values on actual words persist by absoluteness of coded comparisons.
  It therefore has zero reading in the private input above \(d_i\).
  Choose any such panel containing the induced \(t\). This gives the
  same reading on both sides at the common test. For an ordinary join
  use the old scalar compatibility over \(W_c\) directly.
* In a product of the two quotient posets, failure to obtain a common
  word gives a finite private list from each side, a tail ordinal and
  a rational gap. Even if these are discovered later, the individual
  lists are private objects. All actual words are already in the
  common model. On a witnessing rectangle in the product generic,
  the greatest forced lower bound functions are therefore tests of
  this common model. Independent refinements prove the same gap
  for their sum. Each is nonnegative and bounded above by the
  corresponding private zero-discrepancy test on that rectangle.
  Agreement on the common model contradicts the gap. This handles
  the mesh test as well as all the old scalar comparisons. A
  resulting ultrafilter can be extended again at the final collapse.
* The large alphabets \(X_\theta\) are required for the auxiliary
  tower activation, but the singleton induction itself and its
  countable list use \(X=X_\omega\). In particular the count of
  predecessor real codes never has to count all functions on a
  genuinely uncountable \(X_\theta\). At any given use the auxiliary
  ordinals are sets of the ground. A bound on the ranks of all
  auxiliary alphabets by the inaccessible is unnecessary.

## 7. Checking the downstream use of the thresholds

I also checked the following implications in §§2–6, since they
determine whether the quantifiers just obtained suffice.

* In \(V(r)\) deletion simply omits independent draws. A uniform
  threshold in a unary sequence works simultaneously at every finite
  arity. For \(P\star Q\), use a high list for \(P\) and then
  minimum escape of all its finitely many slot outputs for the
  threshold of \(Q\). No uniformity of that escape over the original
  lists is needed.
* In §3 the thresholds of \(a_i,r_i\) are required before the
  activations. After any actual activation tuple the finite list of
  jumps is fixed. Each of their thresholds works for every arity
  and continuation test. The maximum of this finite list suffices
  for all histories at these jumps, including lists of unbounded
  possible length. Each fresh word has output minimum above this
  maximum on a full set. Every jump output has the same property.
  Thus the first jump as well as all later ones use high input tags
  on a full set. At each fixed activation tuple the sum of conditional
  maximum errors has reading zero. One then takes just the outer
  comparison of the activation field. This does not bound the
  number of jumps independently of the tuple.
* Exact equality of the entire marked cell, endpoints included,
  implies agreement after replacement by matched words and after
  clipping. Restrictions commute with substitution by deleting
  unused cells and retaining the tags of every nonempty piece. This
  is why a jump can be replaced by two jumps at an intermediate
  height. The active intervals on a single slot may be disconnected,
  but matching identical cells preserves spatial order at later
  introductions. For the variance estimate a descendant of a fresh
  \(z\) in \(J\) occupies at most \(\operatorname{mesh}(z)\);
  the bound by \(\|w\|_\infty\operatorname{mesh}(z)\int_J w\)
  is uniform over subsequent histories. The fresh draws themselves
  cost at most the sum of squared weights of the activation cells,
  which vanishes under the activation laws. These estimates justify
  the tower kernel without an extra variance term.
* The semigroup argument uses exact projective identities of names
  at **all** tags. Only comparisons along ancestry edges are eventual.
  In the left-ideal argument a strict drop inside \(Ca\) can use
  a generator \(ba\in Ca\) by taking any member of the smaller
  principal ideal. The tower gives the decreasing kernels of the
  surjective right multiplication maps as stated. At a limit
  endpoint \(\lambda\), each \(R_{\lambda,\alpha}\) is a left
  multiple of \(a\) by factoring through \(\alpha+1\). The serial
  insertion also has its original deterministic slot tag above
  threshold for the first jump of that slot. Later descendants escape.
* The suffix map on \(b_R\)-points needs \(R\) serial. Truncating the
  prefix deletes exactly the unused descendants at each later jump.
  The order of the tag list is unchanged. Splitting one crossing
  cell to insert a required grid changes the comparison only within
  that cell. The same remark for a finite grid gives the mesh times
  number of interior grid points estimate. When passing from the
  first \(j\) tilings to the next, the earlier witness \(w^j\) need
  not have the new finer boundaries. It meets the suffix-map
  constraints by retiling the prefix at depth \(j\), and it is the
  actual new witness that must have the finer grid. Thus no extra
  intervals are silently merged.
* Before the rank-\(k\) singleton step, equality at tag zero follows
  only **below** \(k\). At an untreated vertex of rank \(k\), taking a
  free ultrafilter limit over tags is legitimate because each fixed
  lower test has the same reading at every sufficiently large tag.
  For a panel its weak target is fixed by singleton in the lower
  component, and the corresponding maximum discrepancy is an upper
  scalar test. This establishes exact compatibility there without
  assuming that tag zero at the current rank already works. At the
  exceptional vertex the discrepancy list, grid and open patch
  argument give the alternative law. The finite smoothings in §5
  of this check preserve all the tiling sets by §6 of the
  approximation note. The contradiction with the common compact
  spectrum uses the whole eventual sequence as one multiplier.
  There is no purported pointwise limit of Boolean values producing
  new names.

After singleton at every rank the same high-tag argument yields
exact scalar and panel compatibility at tag zero. Fine grids give
vanishing Hilbert variance at tag zero using the weighted bound.
The histogram test is Lipschitz because a change of tag is a
change of marked cell. Thus §9 supplies the indicated compatible
charge names. None of these steps uses an extension of arbitrary
integrated means as in [dc-rows](dc-rows.md).
