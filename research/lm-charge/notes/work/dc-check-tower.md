# Referee check of the tower and the idempotent

I checked Sections 2–4 of [the approximation argument](dc-approximation-P0.md)
as of 16:49 UTC on 16 December. **I find no gap in these sections.**
This judgment is conditional on the two input hypotheses stated there
and on the stated rules for old fields and panels. For the tower alone
only hypothesis 1 is needed. In particular that hypothesis must cover
every set-sized nonzero limit ordinal, including ordinals greater than
the inaccessible. It must give a single threshold for all old scalar
tests at one occurrence and a single threshold for all field and panel
tests at one distinguished edge.

The following checks spell out the points most vulnerable to failure.
The last section gives small finite tests of the combinatorics.

## 1. Restriction, deletion and lists with repetitions

An active state consists of finitely many ordered slots, each with
finitely many disjoint occupied marked intervals in spatial order.
Gaps are allowed. Write \(A=(J_t,k_t)_t\) for its list in slot order
with slot membership understood. If \(z=(z_t)_t\) is a list of words,
let \(D_A(z)\) be the state obtained by clipping \(z_t\) to \(J_t\)
in the original time coordinate. Empty intervals disappear. A surviving
interval keeps its tag, even when its new left or right endpoint differs
from the old one. Adjacent intervals remain distinct even when their tags
coincide. Define the transition \(T_P(A)\) by drawing
\(z\sim P_{(k_t)_t}\) and returning \(D_A(z)\). On the empty state use
the unique empty output.

Here are the two equalities used repeatedly in the tower.

* Projecting away a specified sublist of active parents and all their
  descendants gives the transition for the remaining parents.
* The transition \(T_P\) followed by \(T_Q\) has exactly the law
  \(T_{P\star Q}\), even for partial states.

For the second equality fix the first draw \(z\). Of the list of all
cells \(B\) of its words \(z_t\), keep precisely the positions with
\(B\cap J_t\ne\varnothing\). The tag list of \(D_A(z)\) is this
sublist, with the same order and multiplicities. By projectivity the
second draw on the full list, restricted to these positions, has the
required second law. If \(C\) is a final cell, its contribution is
\((C\cap B)\cap J_t=C\cap(B\cap J_t)\), with the tag of \(C\).
The surviving boundaries agree one by one. This proves equality on
all subsets of the output space. Taking the initial state to be whole
slots also proves associativity of the kernel product.

Two tempting changes would break the proof. Identifying equal tags in
a list need not preserve the joint law. Merging two adjacent equally
tagged cells after clipping changes the positions at which the next
kernel is evaluated. Neither change occurs in the proposed definitions.

## 2. Marginals of an interleaved history

All conditional draws in this argument are iterated ultrafilter draws
in the written order. No commutations are needed. For fixed activation
words there are finitely many fresh draws and jump draws. The number
of entries in an individual jump can depend on previous draws.

Here is a useful way to justify marginalization. If a joint step, given
any joint history, projects to the prescribed transition on the first
history, then the conditional reading of every test of that projected
next state is the prescribed reading. This holds for indicators of
arbitrary subsets. Iterate backwards through the finitely many steps,
using identity steps where the projected process does nothing. This
proves the desired marginal law even if the joint law at a step depends
on data later forgotten by the projection. The argument works for
either projection separately.

For deletion of a slot, first fix *all* activation words. At a fresh
draw the rule above applies because each retained introduction has its
own fixed law. At a jump it applies by projection onto the retained
positions. The surviving history now has a jump at every height of the
original schedule, including heights with no retained introductions.
Collapse adjacent jumps there by the second equality of Section 1 and
the exact tower identities. Omit empty initial states. The result
depends only on the retained activations, so the omitted activation
draws can be dropped by the same marginalization argument. This proves
projectivity, including the case where two slots had identical input
tags and used some common activation heights.

For \(\alpha<\beta<\delta\) the finite activation tuple has all heights
above \(\beta\) on a full set. Insert \(\beta\) as a blank height before
the endpoint \(\alpha\). By the same transition identity this gives
\(B_\alpha=B_\beta\star R_{\beta,\alpha}\). The last jump has a finite
number of parents at each history. Every replacement has vanishing mesh
and escaping minimum in its marginal, so both properties pass to the
output. These assertions need a full set for each comparison separately.
No intersection over all endpoints is taken.

## 3. Metric estimates and the use of endpoints

Compare two active states slot by slot. Pair identical marked cells
when desired. These pairs occur in the same order on both lists
because their occupied intervals coincide. Interleave the two lists
identifying exactly the paired positions. One draw on the merged tag
list projects to the two specified laws. Equal numerical tags at
unpaired positions cause no problem. Matched parents yield exactly
matched descendants by clipping, including endpoints. This gives the
joint transitions required by Section 2.

In comparing two replacement words at a fixed parent \(J\), every
point of \(J\) with identical original marked cells still has identical
marked cells after clipping. Its descendants can be kept equal through
all later jumps. Changes there thus cost at most
\(d_{w\mathbf1_J}\) on the replacement. All other occupied intervals
can be matched throughout. For a joint jump the bound is the sum of
these quantities over the changed entries.

In comparing two activation tuples take the union of their height
schedules and insert blank heights on each side as needed. At a common
marked activation cell the height and slot agree, hence so does the
fresh law \(r_{i_j}\). Use one common draw there. The other fresh
draws can be interleaved preserving their internal orders because the
shared cells are in spatial order within each slot. At each subsequent
jump pair the descendants of all these common cells. All other parents
may remain separate. The outputs agree on every common activation cell.
By Section 2 each projection, after collapsing its blanks, has the
correct law. Thus for a coupled pair of final tuples \(y,y'\) and
activations \(h,h'\),
\[
 \{s:y_j[s]\ne y'_j[s]\}\ \subseteq\
 \{s:h_j[s]\ne h'_j[s]\}.
\]
This set inclusion gives the estimate for every permitted nonnegative
weight, even if the weight vanishes on whole subintervals. Replacing
all activation tags at most \(\alpha\) by \(\alpha+1<\delta\) while
retaining boundaries never destroys an exact match. This gives the
required extension of the continuation to the entire activation space.

For a Hilbert continuation use scalar projections of norm at most one.
For fields, write \(g,g'\) for the weak \(L^2\) readings at the two
inputs. If the coupled bound on the difference is \(D\), the same
calculation gives
\[
 \left|\int b(g-g')\,d\nu\right|\le D\|b\|_1
 \quad(b\in L^2).
\]
Testing on the sets where the bound would fail gives
\(\|g-g'\|_\infty\le D\). Cylinder-average limsup versions obey the
pointwise bound because every cylinder average does. Thus the lower
continuation is an old field of exactly the kind required for the next
compatibility step.

## 4. Variance through a variable schedule

Fix the activations first. Let \(Z_s\) be the weak conditional reading
of the final bounded Hilbert test after \(s\) steps of this fixed
schedule, where each joint jump counts as one step. The fixed-schedule
variance equals
\[
 \sum_{s=1}^{q(h)}
 \mathbb E_{<s}\left(\mathbb E_s\|Z_s\|^2-\|Z_{s-1}\|^2\right).
\]
This follows by telescoping bounded scalar readings and using the weak
mean identity for each conditional law. It allows history-dependent
arities. At a fresh draw for \(J\) in slot \(j\) the possible continuation
values have diameter at most \(\int_J w_j\) by Section 3. Its variance
is at most that diameter squared, by comparing with any fixed value
in the range.

At any jump after that fresh draw \(z_J\), its current descendants
\(B\) have disjoint interiors, cover \(J\), and satisfy
\(|B|\le\operatorname{mesh}(z_J)\). Hence the contribution of these
entries to the conditional bound from (2) is at most
\[
 \sum_{B\subseteq J}\left(\int_B w_j\right)^2
 \le \|w_j\|_\infty\operatorname{mesh}(z_J)\int_J w_j .
\]
It has reading zero at the earlier fresh draw. Sum over the finite
set of introductions and jumps for this \(h\). This leaves at most
\(\sum_{j,J\in h_j}(\int_J w_j)^2\) for the fixed-schedule variance.
Its activation reading is zero by vanishing activation mesh. The
conditional mean as a function of the activations has the slot bounds
of Section 3. The independent activation draws therefore contribute at
most \(\sum_j M(w_j)^2\) by the same conditional variance argument.
There is no estimate using a uniform bound on \(q(h)\).

## 5. The quantifiers in the threshold argument

Fix one occurrence or distinguished edge and work in the upper
extension. Let \(N_0\) be the larger threshold of the two unary
sequences \(a_i,r_i\) for this particular comparison. Fix an arbitrary
finite list with every input \(i_j>N_0\). The next choices are in this
order.

1. Fix any actual activation tuple \(h\) above the endpoint. Its finite
   schedule is now known before any fresh draw.
2. Take the maximum \(N_h\) of the thresholds for the finitely many
   multipliers in this schedule, using the same occurrence or edge.
   Each threshold works at every arity and for every old continuation
   test. This maximum may be arbitrarily large as \(h\) varies.
3. At each fresh draw \(r_{i_j}\) require its *output* minimum to exceed
   \(N_h\). This is a full condition for this fixed input \(i_j\),
   regardless of its size relative to \(N_h\). At each jump require
   the same condition on every output word. This is full at each
   history by projectivity and the unary escape property.
4. On these full histories each jump input exceeds its threshold.
   The fresh draws themselves use the original \(i_j>N_0\). This
   establishes the needed comparisons at every step.

For a scalar test one can now telescope the lower conditional readings
along the upper histories. For a field, let \(G_s\) be the lower
continuation field at the history through step \(s\). On every good
prefix the upper reading of
\(\max_K|G_s-G_{s-1}|\) at the next step is zero. The triangle
inequality and the fixed finite schedule give
\(\mathbb E_{\mathrm{upper}\mid h}\max_K|F-G_0(h)|=0\).
Here \(G_0(h)\) is a lower reading at fixed \(h\). It is an old field
in the activation tuple by Section 3. Applying the unary comparisons
to the independent activation variables concludes the calculation.
In particular one integrates the bounded endpoint discrepancy over
the activations after establishing its conditional reading is zero.
The number of terms in the preceding triangle inequality can vary
without bound.

Every actual finite history consists of finite codes with ordinal or
integer entries, so it belongs to the lower model. The thresholds
are used in the upper verification only. The lower continuation fields
are defined from the actual histories and the lower laws, with no
reference to those thresholds. Even for very large \(\delta\), every
old section has an old Borel code and the panel avoids each old null
code. These facts avoid any requirement to count all the tests on
\(X_\delta\) or to take a simultaneous intersection of ultrafilter
conditions over histories.

Exactly the same finite-history calculation proves eventual
compatibility for \(V(r)\), for the product, and for the serial law.
For the product the outer threshold suffices, as the inner input
tags escape. For the serial law the threshold of \(e\) suffices at
every stage, including the newly introduced deterministic tag.

## 6. The algebraic argument

There is a minor point worth making explicit when the semigroup lacks
an identity. A generator \(a\) need not belong to \(Ca\). Given a
strictly smaller principal left ideal \(Cd\subsetneq Ca\), choose
\(x\in Cd\). Then \(x=ba\) for some \(b\in C\), and
\(Cx\subseteq Cd\subsetneq Ca\). This justifies the successor step
without assuming \(d\in Cd\). At a limit the tower identity places
the new principal ideal in every earlier one. More than \(|C|\)
strict drops would require more than \(|C|\) distinct generators.
Thus there is a minimal principal left ideal \(L\). For \(a\in L\),
\(Ca=L\), so every nonempty left ideal contained in \(L\) is \(L\).

Fix \(a\in L\). The nonempty left ideal \(La\subseteq Ca=L\)
equals \(L\). Hence \(r_a(x)=xa\) maps \(L\) onto \(L\). Take the
tower with constant successor multiplier \(a\) through a limit
\(\lambda\) of cardinality greater than \(|L\times L|\). For
\(\alpha+1<\beta\le\lambda\),
\(R_{\beta,\alpha}=R_{\beta,\alpha+1}a\in Ca=L\). The remaining
multipliers equal \(a\). Each \(p_\alpha=r_{R_{\lambda,\alpha}}\)
is therefore onto \(L\), and \(p_\lambda\) is the identity. The
order of composition is
\[
 p_\alpha=r_{R_{\beta,\alpha}}\circ p_\beta,
 \qquad p_\alpha=r_a\circ p_{\alpha+1}.
\]
Write \(K_\alpha=\{(x,y):p_\alpha(x)=p_\alpha(y)\}\).
These relations decrease at all stages. If \(ua=va\) with \(u\ne v\)
in \(L\), take preimages of \(u,v\) under each \(p_{\alpha+1}\).
The resulting pair belongs to \(K_\alpha\setminus K_{\alpha+1}\).
These differences are pairwise disjoint for \(\alpha<\lambda\),
which contradicts the choice of \(\lambda\). Thus \(r_a\) is injective.
Choose \(e\in L\) with \(ea=a\). Then \(e^2a=ea\) and \(e^2\in L\),
so \(e^2=e\).

For the serial law, deleting an initial slot leaves an empty step.
Deleting any later slot leaves two adjacent \(e\)-jumps, which combine
by \(e^2=e\) and Section 1. This includes deletion of the last slot.
An additional terminal jump is absorbed in exactly the same way,
giving \(R\star e=R\in L\). At the jump introducing slot \(j\), its
single new cell costs at most \(M(w_j)^2\). Every later cost for that
slot has reading zero by Section 4 with the first \(e\)-output there
in place of \(z_J\). This proves the required variance estimate.

## 7. Small finite checks

I also ran the following finite enumerations. All passed. They test
the combinatorics used in the proof. Finite words cannot model the
vanishing mesh and escaping tag requirements of the ultrafilters.

* On the grid \(0,1/4,1/2,1\), I took all 18 marked partitions using
  two tags. For each first word, every independent assignment of a
  second word to each cell and each of the six clipping windows, I
  compared substitution followed by clipping with clipping followed
  by substitution on the surviving positions. All 295,704 cases
  agreed, including 243,648 where at least one position disappeared.
* On the four equal subintervals and two tags there are 54 words.
  Among 2,916 pairs of words, 2,906 merged lists contained repeated
  tags. I checked the order and match identities and made 54 choices
  of position-dependent replacement lists per pair. The resulting
  disagreement sets stayed inside the original disagreement sets in
  all 157,464 comparisons.
* On the same grid with three activation heights there are 192 words.
  For all 36,864 pairs I interleaved the two schedules and used
  position-dependent replacements at the fresh and jump stages.
  In 29,424 pairs a blank height occurred on one side. Shared
  activation cells stayed matched in every case.
* I checked all 122 labeled associative multiplication tables of
  sizes one through three. In 53 tables some generator lies outside
  its principal left ideal. The strict-drop construction and the
  minimal-ideal calculations above worked in every table.
