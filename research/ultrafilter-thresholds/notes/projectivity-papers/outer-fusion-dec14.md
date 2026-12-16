# Joint finite fusion of marker names and coding rows

Research note, 14 December 2026

This note supplies the finite-iteration fusion argument for
the high-row construction. It concerns the explicit row
operations below. It does not by itself provide specialization
of the old branch trees.

## 1. The outer forcing and the earlier parameters

Work over \(L\), first forcing with the
[paired markers](paired-prime-tower-dec14.md). Use the
notation \(S,H_j,v_j\) of
[the projective marker calculation](projective-markers-dec14.md).
In particular \(H_j=L[S,v_j]\), and \(S\) is defined from
the marker sequence and ordinals and is fixed by the cone
isomorphisms changing finitely many choices.

Fix a finite length \(t\). The remaining iteration in
the full outer universe is
\[
                            Q_1*\cdots*Q_t .
\]
All filters of previous rows with their actual indexing
are available in this **outer** iteration. They are not
automatically parameters in the intended inner models.

Write \(Y_i\) for the unordered set of the individual
coordinate filters in row \(i\). Write \(T_i\) for its
tuples indexed by countable index sequences of the
intended earlier model \(N_{i-1,i}\), retaining this
exact domain in all later models. For \(d\ge j\) put
\[
       N_{j,d}=L(S,v_d,(Y_i,T_i)_{1\le i\le j}).
\]
This notation is independent of the representatives
of \(v_d\), since tuple changes are finite.
The row \(Q_j\) is the forcing **computed in**
\(N_{j-1,j}\), retained with that same set of conditions
in the outer iteration. Its definition is invariant
under changing marker choices outside the first \(j\)
rows while fixing the indexed earlier filters. For
example, use the tuple of classes \(C_{<j}\) rather
than a particular tuple of representatives in defining
the forcing. The index set can be \(\nu=\omega_1^L\).

Assume the following local hypotheses.

* Each \(N_{j-1,j}\) satisfies enough dependent choice
  for the stated countable-support product and
  \(\omega_1=\nu\). The conditions of \(Q_j\) have the
  dense presentation of the
  [simultaneous coding lemma](synchronized-coding-dec14.md).
  The first factor in each copy has a raw countably
  closed column of bits. Its other components are
  countably closed, with the optional end-extension
  component described below. The second factor of
  each copy is \(J(A)\) from
  [the perfect coding argument](perfect-coding-dec14.md),
  with \(A\) containing the raw bits under the specified
  constructible pairing. A condition in the dense
  presentation already specifies each tree by an actual
  earlier-model real code.
* For an optional end-extension component use the club
  poset from [the stationary coding note](stationary-dec14.md)
  requiring its points to have a pattern in a prescribed
  family containing a fixed constructible dummy pattern
  \(x_*\). The block of cardinals and partitions is chosen
  in \(L\). In the first ground \(L\) require countably
  many elementary submodels with the prescribed parameters
  and dummy-pattern traces on all the finitely many
  relevant blocks, or simply stationarily many such
  models in the usual argument. Mutual stationarity for
  the combined increasing list supplies these traces
  when the blocks are taken on disjoint successive
  intervals of regular cardinals and the requested
  stationary sets have countable cofinality.
* The forcing has the finite restoration and rank-raising
  operations of the coding note within its defining
  model. For the end-extension variant this includes
  the countable distributivity needed for the dense
  presentation. The raw columns are independent of
  the end-extension requirements. An added raw bit may
  strengthen the first step while keeping a tree
  already forced legal.

The assertion about availability of earlier countable
choice can be used inductively: the fusion at length \(t\)
uses that assertion only at lengths below \(t\).

## 2. Compiling parameters into ordinal instructions

An object of \(N_{j-1,j}\) has a finite description
using ordinals, \(S,v_j\), the indicated unordered
parameters, and finitely many elements of their transitive
closures. This follows by the usual definability recursion
for the constructible hierarchy over a transitive base.
One can replace elements of a coordinate filter by
parameters from its earlier ground, and an individual
filter by its ordinal index in the outer model.
An element of \(T_i\) is specified by an actual index
sequence belonging to \(N_{i-1,i}\). Supply a description
of **that sequence** over the earlier model, reducing
the row rank strictly. Thus a condition of \(Q_j\)
can be specified by a finite tuple of ordinals, called
its instruction. Include levels and formula numbers
for each of the set-sized satisfaction tests. Ill-formed
instructions have fixed default values.

In the outer iteration the instruction is evaluated
using actual indexing at the steps explicitly requesting
it. This produces every possible condition in the dense
presentation. Therefore one can always strengthen the
earlier part of a condition to decide such a finite
ordinal instruction for the next component. At a finite
iteration this can be done from the last component
backwards, without disturbing the decisions of the
later instructions. Evaluation in row \(j\) uses only
the first \(j\) representatives, \(S\), and the
indicated earlier parameters and filters.

There is also a countable version of this observation
which removes the hidden indexing from the final
evaluation.

**Lemma 1.** Given a countable list in \(L\) of instructions
for row \(j\), the list of all their evaluations, including
defaults, belongs to \(N_{j-1,j}\). This holds also for a
countable list of finite decision tables referring to
earlier auxiliary choices at indices specified in \(L\).

**Proof.** Induct on the row rank. Take all the subterms
that ask for tuples from \(T_i\) at any one earlier row
\(i\), including subterms in unused alternatives. The
countable list of their index-sequence instructions
is in \(L\). By the induction hypothesis their evaluations
as index sequences form a list in \(N_{i-1,i}\).
Combine these sequences, and the individual indices
specified in the list, into one sequence in that model,
using a fixed enumeration of the countable list, with
defaults for invalid requests. The corresponding actual
tuple of filters is an element of \(T_i\), hence belongs
to \(N_{j-1,j}\). This one table allows every lookup at
row \(i\) without the hidden indexing. Do this at the
finitely many preceding rows and evaluate the remaining
set-sized terms in order. Branch choices are read from
the corresponding generic branches with the recorded
finite fronts, so the same tables suffice for them.
\(\square\)

## 3. Finite restoration

Use a finite protected initial list of marker slots.
In each coding row use a finite set of indices with a
finite number of protected perfect-tree splits at each.
Use the same indices and the same split counts in every
scenario. A scenario consists of the assignments at the
marker slots and the choices of directions on all these
fronts. The actual trees are allowed to depend on earlier
rows. The alphabet of directions is fixed even when
the actual splitting nodes depend on those rows.

We record a bookkeeping convention. The row-\(j\)
condition has an instruction chosen by a finite table
depending only on the protected marker prefixes in
rows \(<j\) and the directions in the auxiliary rows
strictly before \(j\). Its restriction to a scenario
uses the specified cones at row \(j\). The notation
rows \(<j\) here refers to markers \(X_0,\ldots,X_{j-1}\).
To begin, omit enough initial slots for the tag lengths
to exceed \(t\). Then agreement of the projected marker
choices is recognized from the earlier marker outputs:
the root detects selection and the first differing tag
changes the corresponding output in its finite slot.

**Lemma 2.** Given a strengthening below one full scenario,
one can refine further and restore the protected fronts,
preserving the bookkeeping convention. The restriction
to that scenario strengthens the given extension and all
other scenarios have only been strengthened.

**Proof.** First work inside the selected scenario. Put the
strengthening in the dense presentation. At each coding
row make a restored condition there, retaining the improved
first factor and the improved trees outside the protected
front, and inserting the improved cone at each protected
index of that row. Restore the other cones at that
index by raising to common rank before taking the finite
union, as in the simultaneous coding note. Deal with
the rows from last to first, so that the instructions
and the asserted extension and restoration facts for
each later row can be fixed by strengthening the preceding
part. Record a fixed ordinal instruction for each
restored condition. These operations take place in the
defining earlier models. Existence of the instructions
and all the necessary comparisons can be forced below
the chosen scenario.

Now restore the marker slots by the fusion of Section 3
of the paired prime construction. For row \(j\), use the
new instruction at exactly the cells of its table with
the same marker projection through \(j-1\) and the same
earlier auxiliary directions as the original scenario.
Keep the old instruction elsewhere. All the assertions
about this new instruction, its validity and its restoration
hold in those cells. Indeed the earlier restricted
conditions there agree through the required directions
after the restorations, and the intervening marker changes
outside the first \(j\) rows give cone isomorphisms fixing
the definitions, the earlier indexed filters and the
instruction. One can verify this successively in order of
the coding rows. A change in an earlier auxiliary direction
outside the selected cell merely keeps the old instruction
at the next row. Thus the asserted strengthened condition
and its restrictions are obtained. \(\square\)

The scenarios are predense below a restored condition.
At a protected coordinate one can extend into a designated
splitting cone, and there are only finitely many choices
to decide in succession. It follows that finitely many
decisions can be made at every scenario before advancing
the fronts. This includes any fixed finite number of
ordinal-valued names at a stage and comparisons between
different marker assignments on one auxiliary history
when the parameters of the comparison are invariant.

## 4. The limit and the raw columns

The following details concern the simultaneous availability
of all the fusion limits in the respective coding levels.
Choose in \(L\) a countable elementary submodel \(N\)
of a sufficiently large \(L_\theta\) containing the initial
forcing data, names and parameters. Use the dummy traces
of Section 1 when required. The language includes the
finite lists of forcing predicates, term evaluations and
bookkeeping operations needed in the argument. These
are fixed set-sized relations or named sets in the
structure. We can take the underlying collapse of \(N\)
to be \(L_\gamma\). Put \(\delta=N\cap\nu\), so
\(\delta\) is uncountable in \(L_\gamma\) and
\(\gamma<\mu_\delta\) for each coding level under
consideration. In particular all the collapsed data,
including the interpretations of the named relations,
are available in \(L_{\mu_\delta}\).

In \(L_{\mu_\delta}\) choose an enumeration of the
collapsed structure, a cofinal ladder in \(\delta\)
and schedules visiting every required coordinate and
task. For instance use the first such enumerations in
the pure constructible order. All these choices can be
made uniformly from the collapse and \(\delta\) by the
same rule independently of the later predicates \(A\).
The countable construction in \(L\) now uses the first
available witness in this enumeration at each finite
step, operating on the collapsed data. The uncollapsed
conditions and ordinal instructions at each step lie
in \(N\), by elementarity. Only finite pieces of
the enumeration are used at any one step. This permits
the whole record of decisions, in collapsed form, to be
reproduced in each \(L_{\mu_\delta}\).

For row \(j\), prepare an earlier-model real \(r_j\)
with the following entries.

* Use the enumeration to list all potential instruction
  codes in \(N\) for row \(j\), with invalid codes given
  a default value. Include, for each such evaluation and
  each coordinate in \(N\), the real code of its perfect
  tree there, with the top tree for unused coordinates.
* Include the earlier marker bits through \(v_j\), and
  the earlier generic auxiliary branches at all indices
  in \(N\), using the same enumeration. In particular
  all finite front choices needed in the tables are
  recoverable.

This is a real in \(N_{j-1,j}\) by Lemma 1. Each
individual bit is specified by finite earlier-parameter
instructions in \(N\). The enumeration as a whole
need not belong to \(N\). The use of **all** candidate
instructions avoids any dependence on a later choice of
which instructions will actually be used.

At each stage perform the prescribed finite tasks of
Lemma 2 inside the elementary structure. Include the
following additional requirements, by a countable
schedule.

1. Extend the protected marker list and eventually
   protect unboundedly many splits at every auxiliary
   coordinate in \(N\). Before adding a split ensure
   its coordinate is protected uniformly on every
   scenario. Raise the coding ranks at each active
   coordinate cofinally in \(\delta\). Force the
   necessary rank bounds using the decision rules.
2. Ensure that supports of the current conditions are
   enumerated by ordinals in \(N\), by deciding the
   successive entries of a name in \(N\) for an
   enumeration, for each condition recorded at an
   earlier step. Include analogous tasks for countable
   sets in the conditions as needed. In particular
   for a club component on \(\lambda\), exhaust
   \(N\cap\lambda\) in every active column and keep
   all entries within that trace. These are ordinary
   ordinal decisions and extensions of the relevant
   end-extension components.
3. After the other finite tasks decide a bound below
   \(\delta\) for the finitely many current heights of
   the raw columns, on each of the finitely many
   scenarios. A height for the entire support exists
   by countability and regularity in the defining
   earlier model. The bound decisions can be made
   using the preceding part of the iteration alone.
   More explicitly, work backwards in the rows:
   once the actual raw data of row \(j\) are settled,
   decide their bounds by strengthening the earlier
   rows, without changing that row again. Restoring
   earlier fronts and propagating the decisions to
   the cells where the same instruction is used
   preserves the bound. Retain a common ordinal
   larger than the finitely many answers.

Choose a fresh position \(\xi_k<\delta\) above this bound,
above earlier positions and above the next cofinal ladder
entry. Put the bit \(r_j(k)\) at \(\xi_k\) in each
currently active raw column of row \(j\), for every \(j\).
Use the earlier-model instruction for the bit directly.
Appending a raw bit is a fixed operation on a condition
and the bit. It does not require further restrictions on
the earlier generics. Each finite insertion therefore
remains an instruction in \(N\). Do this at every step.

The sequence \((\xi_k:k<\omega)\) is computed by the
deterministic construction on the collapsed ground data.
It belongs to every \(L_{\mu_\delta}\) in use here.
It is harmless that the sequence was chosen **adaptively**
in the pure constructible computation. The whole table
of finite instructions and forcing decisions, rather
than the actual generic choices, determined the next
position. Thus in every coding level \(B_\delta\) at
row \(j\), the raw bits along this sequence give
\(r_j\) modulo a finite change. Each column was activated
at a finite step. As in the
[ladder argument](ladder-payload-dec14.md), it follows
that \(r_j\in B_\delta\).

We verify the lower bound in order of the rows. Use the
marker fusion condition in the first step. In row \(j\)
the earlier generics determine the actual history through
the recorded tables. The resulting sequence of conditions
belongs to \(N_{j-1,j}\) by Lemma 1. The first components
have a lower bound there by closure. For a club component
append \(N\cap\lambda\) as the final point of the increasing
chain. By the scheduled trace tasks this is exactly the
union at the limit. It belongs to the earlier model as
a constructible countable set and has the required
dummy pattern. The support of the resulting condition
is countable there and contained in the prescribed
constructible index list.

Every active intersection tree now belongs to its own
\(B_\delta\). Indeed the actual sequence of tree codes
is obtained from the collapsed instruction tables and
\(r_j\). To compute the finite direction history at
earlier auxiliary rows include also the reals \(r_i\)
for \(i<j\) in \(r_j\), or equivalently include their
tree-code tables and the corresponding earlier branches.
These additions have the same earlier-model and
individual-bit properties by Lemma 1. The recorded
trees determine the splitting nodes; the recorded
branches determine their directions. The rank tasks
are cofinal in \(\delta\), so the local fusion lemma
of [the perfect coding argument](perfect-coding-dec14.md)
gives legality of the intersections. This proves the
existence of an actual lower bound at the next row.
The induction uses only the finite row length.

## 5. Consequences and limits of the argument

Given a name for a countable sequence of ordinals,
schedule decisions of its successive entries. At each step
only finitely many possible entries remain, all in \(N\).
Their union is a countable set in \(L\). This proves
countable covering over \(L\) for the full outer forcing,
and in particular preservation of \(\nu\).

Suppose the name uses only \(\mathcal C,v_d\), ordinal
parameters and the full indexed filters of rows through
\(j\le d\). Use the fusion at that length \(j\).
The output table at each step is constant on scenarios
agreeing on the first \(d\) marker projections and all
auxiliary directions. Indeed a change of the other
initial marker tags fixes the parameters and all the
row conditions and is implemented by the cone
isomorphisms. Thus the sequence is read by the
constructible tables from \(v_d\) and countably many
earlier branches. The required tuples at indices
from \(N\) are present by \(T_i\), since the index
lists are constructible. This places the sequence in
\(N_{j,d}\). The argument permits the name to mention
the **entire indexed filters** even though its eventual
reading only needs countably many entries. The same
finite decision procedure allows a prescribed block of
several integers at each step, before protecting the
next finite list of choices.

The argument also permits further subtrees on the
protected splitting choices, provided their intersection
trees are perfect and given by codes common to the
relevant \(B_\delta\)'s. In particular a constructible
thinning specified by an arithmetic condition on the
collapsed finite comparison tables may be selected by
the countable-tree absoluteness at the end of the
perfect coding note. This additional observation is
needed when applying the marker canonization proof
in the presence of auxiliary choices.

The hypotheses in Section 1 concern the concrete product
and the local dense presentation. A forcing with an extra
operation outside those hypotheses, in particular an
arbitrary specialization poset on the unlisted old
branches, requires an additional argument.
