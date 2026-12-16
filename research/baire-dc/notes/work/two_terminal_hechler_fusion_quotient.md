# Two full terminal Hechler steps: finite name data and mixed quotients

18 October 2026. New root derivation. No separate agent review or formal
verification has been performed on this note.

The finite-bound fusion argument extends to two full Hechler steps.
The additional ingredient is convergence of evaluations of nice names:
if their condition codes converge coordinatewise to a valid nice name,
the first Hechler generic makes their values converge coordinatewise.
Finite separated pieces of the nice antichains give directed classes.
Their unavoidable finite outputs persist by Shoenfield absoluteness.

Consequently the proof below gives, in ZFC,

    C forces RO(P_omega1*H_full*H_full)/C is Knaster

for every specified complete single-Cohen factor C. This advances the
previously reviewed one-terminal-step theorem. It does not establish
closure under arbitrary new amalgamation edges or complete the Shelah
consistency repair.

## 1. A dense presentation of two full steps

In any model V of ZFC let H have normalized conditions (s,F), where
F extends s. Stronger means smaller: (t,G)<=(s,F) iff t extends s
and G>=F pointwise. Include a formal zero when coding antichains.
Its domain, incompatibility, and the meet of compatible conditions
are Borel in these codes. Comparable stems are compatible precisely
when the longer stem obeys the shorter condition's bound.

A nice H-name g for a function omega->omega is coded by arrays

    (a_(k,j), m_(k,j)): k,j<omega,

where, for each k, the nonzero a_(k,j) form a maximal antichain
of H, with distinct nonzero entries. Zero entries permit padding.
Its interpretation at k is the label m_(k,j) at the unique selected
nonzero antichain member. Use one canonical zero code, with label zero,
for padding entries.

Use the dense presentation T of H*H whose conditions have the form

    p=(u,F,v,g),

where (u,F) is the first normalized Hechler condition, v is the
second finite stem, and g is a global nice H-name which is forced
to extend v. Require all nonzero labels at k<|v| to equal v(k).
The represented iteration condition is ((u,F),(v,g)). Any original
condition can be put in this form: decide its second stem, totalize
the bound name, and reset its values on that stem. Strengthening
the first condition retains the represented iteration condition.

The validity of a nice name is Pi^1_1. Pairwise incompatibility is
Borel, and maximality of a row says that every H-condition is
compatible with one of its entries. Thus T has a Pi^1_1 domain
inside a fixed real code space.

There is a Borel incompatibility test on the ambient T-code space.
For p=(u,F,v,g) and p'=(u',F',v',g'), first test the first-coordinate
compatibility and comparability of v,v'. If v is an initial segment
of v', compatibility is equivalent to the existence of a tuple
of antichain entries deciding

    g(k)<=v'(k), for |v|<=k<|v'|,

whose finite meet with the two first coordinates is positive.
This is a countable union of Borel tests. The reverse-stem case
uses g'; incomparable second stems are incompatible. This gives
both compatibility and incompatibility Borel extensions on all
codes. It does not require the semantic iteration order to be Borel.

T is sigma-centered: all conditions with a fixed pair (u,v) have
a common strengthening, by taking the first bound's maximum and
the pointwise maximum of the finitely many named second bounds.
All first bounds and nice names range over the entire model V.

## 2. Hechler generics make converging name codes converge

Give condition codes their usual product topology: finite stems,
zero flags and integer labels are discrete; bound functions have
the Baire-space topology. For antichain arrays take the product
over k,j.

**Evaluation lemma.** Suppose in V that nice H-names g_n converge
coordinatewise as codes to a valid nice H-name g_*. Then

    H forces: for every k, g_n(k)=g_*(k) for all sufficiently large n.

Fix k and j with a_(*,k,j) nonzero. For all sufficiently large n,
the corresponding a_(n,k,j) are nonzero, their stems equal the
limit stem s, their labels equal the limit label, and their bound
functions F_n converge coordinatewise to F_*.
For this tail the pointwise supremum

    h_(k,j)(i)=sup_n F_n(i)

is finite at each i and is a function in V. The first Hechler
generic b eventually dominates h_(k,j).

If a_(*,k,j) belongs to its generic filter, b extends s and obeys
F_* at every coordinate. Choose a cutoff beyond which b dominates
h_(k,j). On the finitely many earlier coordinates, F_n eventually
agrees with F_*. Therefore b obeys a_(n,k,j) for all sufficiently
large n. A Hechler generic obeys exactly the conditions in its
filter: the converse follows by meeting the dense set of stronger
bounds and longer stems. Hence these corresponding antichain
members belong to the filter, and their identical labels give
eventual equality at k.

The limit antichain is maximal, so some such j belongs to the
filter for every k. This proves the forced assertion. The proof
uses eventual domination by the first generic, not a change to
the first stem or a uniform ground bound on the named integers.

**Fusion lemma.** Suppose p_n=(u,F_n,v,g_n) converge as codes to
p_*=(u,F_*,v,g_*), with the same pair of stems for every n.
There is one T-condition stronger than p_* and every p_n.

Indeed, F=max(F_*,sup_n F_n) is a genuine function extending u.
The evaluation lemma forces each sequence (g_n(k):n<omega) to be
eventually constant. Thus H forces that

    g(k)=max(g_*(k),sup_n g_n(k))

is finite. Choose a nice name for this function. It extends v
globally, and (u,F,v,g) is the required common strengthening.
This is fusion of the entire sequence, not only a subsequence.

## 3. Countably many directed basic neighborhoods

A finite skeleton fixes the following finite data:

* both stems u,v and a finite initial segment of the first bound;
* finitely many initial rows and entries of the nice-name array;
* each selected entry's zero flag, and for a nonzero entry its
  complete stem, integer label and a finite initial bound segment.

Take the recorded bound segments long enough to include the stems
of all selected entries. Within each selected row require that
every two distinct selected nonzero entries are already forced
incompatible by their recorded finite data. In detail, either
their stems are incomparable or a recorded bound value exceeds
the corresponding value of the longer stem. This condition makes
different selected indices incompatible even when taken from
different codes with that skeleton.

Let U_theta be the valid T-codes extending one such skeleton.
The index set of all finite skeletons is countable and parameter
free. The nonempty U_theta form a basis for the code topology on
T. To refine any neighborhood of a valid code, record enough
entries and long enough bound segments; each finite collection
of actual antichain incompatibilities has finite witnesses.

**Directedness.** Any finite set of codes in U_theta has a common
strengthening whose code is still in U_theta. For two codes, take
the maximum of their first bounds. For each row, refine their two
antichains by pairwise meets and label the refinement by the
maximum of the two integer labels. At every selected nonzero
index j, put the diagonal meet a_j meet a'_j back in position j.
It is positive because the stems agree, and has the same recorded
finite bound segment. Its label is unchanged. Keep selected zero
positions zero. All cross meets between distinct selected indices
are zero by the finite separation requirement. Enumerate the
remaining nonzero pairwise meets in the unprescribed positions,
padding with zeros when needed. They are disjoint from the
diagonal members. The resulting row is a maximal antichain and
codes the pointwise maximum. Repeat for each row. This constructs
the asserted code; finite directedness follows by induction.

For any p_* choose nested basic neighborhoods U_(theta_n) of p_*
which fix both stems and determine increasingly many coordinates
of its code. Every choice q_n in U_(theta_n) converges to p_* and
has those same stems. The fusion lemma supplies one common
strengthening of p_* and every q_n.

This construction repairs the failure of classes indexed only by
the two stems. It records finite antichain data for later bounds;
it never purports to decide an unbounded named integer while
leaving the first stem empty.

## 4. Old/full preservation of the robust supports

Let W be a model and N a forcing extension. Interpret the same
T-presentation and finite skeletons in both. An old maximal
antichain (a_j) remains maximal in T^N: a contrary witness would
satisfy

    exists p [p is a valid positive T-code and all j, p perp a_j].

Validity is Pi^1_1 and incompatibility is Borel, so this is
Sigma^1_2 with a W-real parameter. Shoenfield absoluteness rules
out a new witness. Old incompatibilities and old order relations
are preserved; for order, the first-coordinate Hechler regularity
preserves the forcing assertions between old bound names. Thus
the old T inclusion is regular, and old coded real names retain
their meaning in the full recomputation.

Fix a W-coded T-name c for a binary real, and countable W-antichains
deciding its finite initial segments. For a feasible skeleton theta
and integer k let S(theta,k) consist of those length-k strings
which remain possible below every condition of U_theta^W.

The finite set S(theta,k) is nonempty by directedness: otherwise
combine finitely many excluding conditions in the class. The
restriction maps S(theta,k+1)->S(theta,k) are onto, by the same
argument applied to extensions of a specified unavoidable string.
Hence they define a nonempty compact K_theta in W with exactly
these finite patterns. A finite common strengthening in U_theta
of the excluding conditions forces c|k into S(theta,k).

These pattern sets persist for full new conditions of U_theta^N.
Failure is witnessed by a valid code p satisfying the finite
skeleton requirements and incompatible with all members of the
old deciding antichain bearing one selected string. Again this is
Sigma^1_2. Shoenfield absoluteness returns a witness in W. The
same argument shows that a skeleton nonempty in N is nonempty
in W. In fact, feasibility is absolute from its finite code.
The regular inclusion preserves the old excluding conditions.

It follows in N that:

1. If q in U_theta^N forces c into a closed set Z, then
   K_theta subset Z, using full interpretations of the codes.
2. If K_theta subset Z, for every k there is q in U_theta^W
   forcing the cylinder [c|k] to meet Z.

For (1), a contrary compact point has a finite cylinder disjoint
from Z whose pattern remains possible below q. For (2), use the
finite excluding condition, since every pattern in S(theta,k)
extends to a point of K_theta. No upper bound on the Borel
complexity of c as a function of the generics is assumed.

## 5. Sweet reader base plus Knaster tail

Work in M. Let S be a complete subalgebra of I with a topologically
sweet dense presentation, and suppose S forces I/S Knaster. Let
W=M[G_S], N=M[G_I]. Let rho be an S-name for a real code of a nice
T-name c. Append the full T^N, so both terminal Hechler steps are
computed in their actual preceding models. Suppose the resulting
output c is full-support Cohen over M. Then

    C_c forces RO(I*T_full)/C_c Knaster.                 (1)

Here is the complete transfer argument. If (1) fails, the retained
bad-quotient pair-graph lemma gives an M-old regular-open edge
matrix, a common Cohen cylinder, and a positive source condition
forcing an uncountable clique at c. Close the edges and intersect
them with that cylinder. The resulting closed matrix F_(alpha,beta)
has no uncountable clique at a Cohen real over M: every such real
avoids all the old edge boundaries, and outside the cylinder the
edge sets are empty. The positive source clique persists.

Apply the retained sweet closed-cover extraction to the countable
S-family of compact sets K_theta from Section 4. It gives one
M-old countable catalog (E_i) of closed nowhere-dense sets such
that a common uncountable clique across K_theta implies
K_theta subset E_i for some i. This implication still holds if
the common clique first appears in N: compact-containment edges
are absolute from W to N, and the Knaster forcing I/S cannot add
an uncountable clique to a fixed graph which had none.

Choose in N a terminal condition p_0 forcing the source clique.
For arbitrary p<=p_0 choose uncountably many indexed membership
witnesses p_alpha<=p. In a countable-base space some indexed
member p_* has uncountably many witnesses in every neighborhood:
discard the countably many indices occurring in basis members
with only countably many indices. Choose nested basic neighborhoods
U_(theta_n) of p_* as at the end of Section 3.

For distinct indices whose witnesses lie in U_(theta_n), a common
strengthening inside that class forces c into their closed edge.
Section 4(1) puts the whole K_(theta_n) in that edge. Hence one
uncountable set is a clique simultaneously across K_(theta_n).
Choose i_n with K_(theta_n) subset E_(i_n), and choose increasing
integers k_n>=i_n. All these choices belong to N.

Since c is Cohen over M, the function

    t_c(m)=least j with [c|j] disjoint from E_0 union ... union E_m

is total, nondecreasing, and belongs to M[c]. Fix g in N intersect
omega^omega, and replace it by its nondecreasing majorant g_bar.
For every n, Section 4(2) supplies q_n in U_(theta_n) forcing

    [c|g_bar(k_(n+1))] meets E_(i_n),
    hence t_c(k_n)>g_bar(k_(n+1)).                       (2)

The fusion lemma gives one q stronger than p_* and every q_n.
In particular q<=p. For k_n<=m<k_(n+1), (2) and monotonicity give

    t_c(m)>=t_c(k_n)>g_bar(k_(n+1))>=g(m).

Thus q forces t_c>=*g. The construction works below every p<=p_0,
so p_0 forces this domination for each g in N. In particular it
forces t_c to dominate all M-functions. This contradicts Cohen
non-domination, because t_c was defined from c and an M-catalog.
This proves (1).

One should not replace fusion by a bound for infinitely many q_n:
that would leave uncontrolled gaps between the selected k_n.
The evaluation lemma is what gives a bound for the entire sequence.

## 6. Capture of every actual factor after P_omega1

Let I=RO(P_omega1), with the finite-support iteration of full
ordinary Hechler forcing, and B_2=RO(I*H_full*H_full). Fix an
arbitrary specified complete single-Cohen C in B_2 and an M-fixed
Cohen isomorphism, giving its canonical binary name c.

In the I-extension choose countable maximal T-antichains deciding
each c-bit. Their T-conditions include the nice first-Hechler
antichains coding all second bounds. All these countable arrays,
first bounds, stems and labels are coded by one real rho. The
maximum principle chooses one I-name for this code. Nice-name
capture in P_omega1 places it at a fixed countable stage P_eta.

In W=M[G_eta], the decoded first-Hechler name antichains are
already maximal: a W-condition avoiding a row would remain a
counterexample upstairs, since Hechler incompatibility is absolute.
Thus the decoded T-conditions are valid in W. The T-antichains
deciding the bits are likewise maximal in W by the Borel
incompatibility test, and remain so under full recomputation by
Section 4. They define the original c, with the original specified
factor, in the actual full terminal extension.

The retained countable-Hechler audit gives a topologically sweet
dense presentation for P_eta. Its remainder in P_omega1 is the
actual finite-support full-Hechler tail, which is Knaster.
Section 5 therefore proves

    every specified complete Cohen C in B_2 forces B_2/C Knaster.

No CH, caliber, initial-Cohen reader base, or special embedding
of C is used. All new uncountable quotient families are included.
The same argument proves the general consequence

    L_top(I) implies K_C(RO(I*H_full*H_full)),

with L_top as in the reviewed one-terminal-step theorem: every
countable set of Boolean values of I is captured by a complete
topologically sweet subalgebra having a Knaster remainder.

## 7. Consequences and the remaining repair problem

For every canonical prefix A_alpha=RO(P_alpha), alpha<=omega_1+1,
and every specified intermediate E in B_2 such that A_alpha
forces E/A_alpha single Cohen, E forces B_2/E Knaster.
For alpha<omega_1 apply Section 6 inside the prefix extension.
For alpha=omega_1 use Section 5 with a trivial reader base and
trivial initial tail; for alpha=omega_1+1 use the retained
one-Hechler specified-Cohen theorem.

The retained equivariant homogeneity construction can consequently
extend simultaneously all such isomorphisms already in B_2,
preserving an existing group action and adding a Knaster remainder.
The same count of tasks and size bound by the ground continuum
applies as in the reviewed one-terminal relative-prefix payoff.
This is a corollary conditional on that retained construction;
it makes no assertion about the goodness of new endpoints created
by the homogeneity extension.

Two limitations remain material. First, this note does not prove
that L_top survives either a full-Hechler successor or amalgamation.
Second, iterating the nice-name coding one more time raises its
straightforward projective complexity: a valid first T-condition
is already Pi^1_1, so maximality of a T-antichain is only visibly
Pi^1_2. The old/full exclusion-witness argument would then be
Sigma^1_3, beyond the absoluteness used here. This is a limitation
of the present verification, not a counterexample for three steps.

The next genuine construction task is still preservation of good
relative endpoints and parameter capture through the homogeneity
operations and subsequent category-covering steps. The consistency
conclusion has not been obtained.

## Exact retained inputs and review status

* `topological_sweet_common_clique_closed_cover.md`, SHA-256
  `033859ACB2F12F1404993F51E62A2CB973857195162F30CBEA18C2589542613A`:
  the old countable catalog over a topologically sweet reader base.
* `coded_pair_graph_bp_obstruction.md`, SHA-256
  `59EC7CE0D5166E1905F65C76BBA1C8DEFA72701E771B83CB46ED72A8F54B1692`:
  the bad-quotient pair matrix and its positive source clique.
* `audit_countable_hechler_sweetness.md`, SHA-256
  `3726C97C3E429373B8A77C080B677BF1DE1E270E114F6DE20AEABD1B3ECCD990`:
  the sweetness of all countable initial stages.
* `sweet_base_borel_reader_knaster_transfer.md`, SHA-256
  `BCD45E4CCC602D9374F7C7CEE1367AEFAF4813671632B3B50D9498EF0DC64460`:
  the notation L_top and earlier one-terminal reference theorem.
* `mixed_quotient_relative_prefix_homogeneity.md`, SHA-256
  `BA430FB9E0B263F8CDB856B3DBE2C001D1D4ADDFD67512F3C9F3CAF691355ED2`:
  the retained equivariant payoff and task-counting argument.

The direct ordinary-Hechler note suggested the transfer structure;
Sections 1-6 here give the new presentation, persistence, fusion and
transfer proof explicitly. The older Cohen-product/two-Hechler
note suggested the Pi^1_1-domain/Borel-incompatibility complexity
calculation; the present proof repeats the needed calculation and
does not require its stronger amalgamation assertions.

The new argument has root review only. The previously reviewed
one-terminal theorem remains the independently checked result.
