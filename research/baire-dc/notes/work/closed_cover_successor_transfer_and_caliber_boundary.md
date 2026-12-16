# Cover transfer at successors and the caliber boundary

19 October 2026. Author derivation only. No separate review or
formal verification. The full consistency repair remains open.

The compact closed-cover property suffices in place of local
sweet capture in the existing sweet-successor proof. Its output
is the meager-cover property, so this implication alone is not
an invariant that can be iterated. A different hypothesis,
caliber omega_1 of the successor, preserves either cover
property without loss. Full Hechler forcing does not retain
that hypothesis after an earlier full Hechler step.

## 1. Definitions and assertions

All assertions are over a ZFC ground M. Use the definitions from
`compact_cover_preservation_at_direct_limits.md`. An admissible
matrix F consists of M-old closed Cantor sets F_(alpha,beta)
whose membership graph has no uncountable clique at a Cohen
generic real. For a compact name K, d_K is the Boolean value
that one uncountable set of indices is a clique at every point
of K.

CC(I) says that below d_K, conditions forcing K into one M-old
closed nowhere-dense set are dense. MC(I) says that one M-old
meager F_sigma code covers K throughout the d_K-region.
K_C(B) means every specified complete single-Cohen subalgebra
of B forces its quotient Knaster. The retained equivalence is

    MC(B) iff K_C(B times C).                           (1)

Here and below products and iterations are completed. Compact
and Borel codes are interpreted fully in every extension.

**Sweet-successor transfer.** If CC(I), and I forces Q to have
a dense presentation with countably many refining directed
E_n-classes and whole-sequence fusion, then

    K_C(I*Q) and MC(I*Q).                              (2)

Whole-sequence fusion means: if q_n E_n q_* for every n, some
q strengthens q_* and every q_n. Classical sweetness supplies
these hypotheses; topological sweetness alone is not substituted.

**Caliber-successor preservation.** If I forces Q has caliber
omega_1, then

    CC(I) implies CC(I*Q),
    MC(I) implies MC(I*Q).                            (3)

The caliber assumption means that every uncountable set of
conditions has an uncountable subset with one common stronger
condition. It is stronger than pairwise compatibility and
implies the ccc. Indexed families with repetitions are included
by separating the case of an uncountably repeated condition.

## 2. Proof of sweet-successor transfer

Fix a specified full-support Cohen name c in I*Q and suppose
its quotient is not Knaster. The retained pair-matrix argument
gives an admissible old closed matrix F and a positive condition
forcing an uncountable clique at c.

In N=M[G_I], form the compact supports of c for all the E_n
classes, exactly as in Section 2 of
`compact_support_capture_for_sweet_successors.md`. A binary
string belongs to the support tree for a class when its value
as an initial segment of c is possible below every member of
that class. Directedness gives a nonempty pruned finite-level
tree. Write K_theta for its compact body. Two facts hold:

* If one member of the class forces c into a closed set F,
  then K_theta subset F.
* For each finite length l, some member of the class forces
  c restricted to l to be a pattern in K_theta. It can be
  combined with any other member inside the same class.

There are only countably many compact support names, and all
of them are I-names chosen in M. Apply CC(I) directly to these
names and the old matrix. Countable maximal antichains, one
for each name, provide a single M-old countable catalog (Z_i)
of closed nowhere-dense sets such that N satisfies

    if K_theta has a common uncountable clique,
    then K_theta subset Z_i for some i.                (4)

No sweet subalgebra of I is chosen here. There is no intermediate
model to which the clique must be reflected: (4) applies in the
full initial extension N where the supports were defined.

Below any terminal condition forcing the bad clique, choose
uncountably many indexed membership witnesses p_alpha in the
dense presentation. Some actual member p_* has uncountably
many witnesses in its E_n-class for every n. This follows by
discarding indices in classes containing only countably many
witnesses; there are countably many classes altogether.

Two witnesses in one such class have a common strengthening
in that class. It forces c into their old closed edge. The
first support fact therefore makes their whole class support
a subset of that edge. Thus for each n the corresponding
K_(theta_n) has a common uncountable clique in N. Choose i_n
with K_(theta_n) subset Z_(i_n) using (4), and choose strictly
increasing integers k_n>=i_n.

Because c is Cohen over M, the function

    t_c(m)=least l such that [c restricted to l] misses
                         Z_0 union ... union Z_m

is total, nondecreasing, and belongs to M[c]. For each g in
N intersect omega^omega, let g_bar be a nondecreasing majorant.
The second support fact gives q_n E_n p_* below p_* forcing

    t_c(k_n)>g_bar(k_(n+1)).                           (5)

Indeed, force the initial segment of length g_bar(k_(n+1))
to be a support pattern; its cylinder meets Z_(i_n).
Whole-sequence fusion gives one condition forcing all of (5).
For k_n<=m<k_(n+1), monotonicity yields t_c(m)>g(m).

The argument starts below an arbitrary condition in the bad
clique region. For each g it is therefore dense to force this
eventual domination. On that positive region t_c dominates
every function of N, and hence every function of M. This
contradicts Cohen non-domination, since t_c belongs to M[c].
It proves K_C(I*Q).

To obtain MC, use the same argument for Q times C in N.
On the dense presentation D times 2^{<omega}, define

    (q,s) E'_n (r,t) iff q E_n r and s=t.

These are countably many refining directed classes, and
whole-sequence fusion follows from that of Q while keeping
the Cohen coordinate fixed. Hence K_C((I*Q) times C), and
(1) gives MC(I*Q).

This proof proves the stated implication from CC. It makes
no claim that the resulting algebra has CC.

## 3. Proof of caliber-successor preservation

Fix F and an I*Q-name K. Start below an arbitrary positive
condition forcing the common-clique assertion and refine it
to an iteration condition (a_0,r_0). In N=M[G_I] containing
a_0, the condition r_0 forces the assertion. Choose membership
witnesses r_alpha<=r_0 for uncountably many distinct indices.
Caliber yields an uncountable A and one r<=r_alpha for every
alpha in A. Both A and r belong to N. In particular r<=r_0.

For any r in Q define, in N, the possible-meeting tree

    T_r={s: some u<=r forces K intersects [s]},
    H_r=[T_r].

This is a pruned tree when nonempty, with compact body.
The condition r forces K subset H_r. If r forces K subset F
for a closed set F coded in N, no node of T_r can have its
cylinder disjoint from F, so H_r subset F already in N.

For the r chosen above, every pair from A is forced into
the clique. Consequently

    H_r subset F_(alpha,beta) for all distinct alpha,beta in A.

Thus H_r has a common uncountable clique in N. The forcing
maximum principle chooses I-names for r,A,H_r so that a_0
forces all these statements. This permits application of
CC(I) or MC(I) to this compact I-name; it is not a post hoc
application to an unnamed object from one generic extension.

If CC(I), refine a_0 to a positive a and choose an M-old
closed nowhere-dense Z with a forcing H_r subset Z. The
condition (a,r) is below the original iteration condition
and forces K subset Z. Coded inclusion persists to the
quotient extension. This proves the required density for CC.

If MC(I), its old F_sigma cover for H_r on the common-clique
region gives an iteration condition below the original one
forcing K into an old meager F_sigma set. Choose a countable
maximal antichain of these extracting conditions below d_K.
The union of their old covers is one M-old meager F_sigma
cover for K on the entire d_K-region. This proves MC.

Unlike Section 2, this proof preserves whichever property is
assumed. Countably dense forcings have caliber omega_1, so
the theorem includes arbitrary named countably dense successors
for both properties.

## 4. The exact Hechler caliber boundary

For full ordinary Hechler forcing H in a ZFC model,

    H has caliber omega_1 iff b>omega_1.               (6)

For the forward sufficient direction, start with omega_1
conditions and thin to a common finite stem s. If b>omega_1,
their bound functions have a common eventual bound g. Thin
again to an uncountable family with one uniform cutoff and
one common finite bound prefix below that cutoff. An adjusted
g then bounds this family pointwise and agrees with s on the
stem. The condition (s,g) strengthens every member.

Conversely, if b=omega_1, build a <=*-increasing unbounded
sequence (f_alpha:alpha<omega_1). Every uncountable subfamily
is cofinal in the sequence and remains unbounded. The Hechler
conditions (empty stem,f_alpha) therefore have no uncountable
subfamily with a common extension: the bound of such an
extension would eventually bound that subfamily, a contradiction.
Passing to the Boolean completion does not change this argument,
since any positive Boolean common bound has a forcing condition
below it.

The sufficient direction is also recorded in
[Roslanowski--Shelah, How much sweetness is there in the universe?,
Proposition 1.8(2)](https://shelah.logic.at/files/182646/856.pdf).

One full ordinary Hechler step forces b=omega_1.
[Brendle--Judah--Shelah, Combinatorial properties of Hechler
forcing, Main Theorem 2.1](https://arxiv.org/pdf/math/9211202)
supplies an omega_1-sized family such that any real in the
extension is eventually different from at most countably many
members. A bound g for the family would make g+1 eventually
different from all of it, which is impossible. The paper's
introduction and end of Section 1 include ordinary Hechler
forcing in the theorem's scope. This input was already checked
in `hechler_subextension_literature_and_local_quotient_boundary.md`.

Thus even a preparation with b>omega_1 does not make (3)
available for two successive full Hechler steps. This limits
the caliber method; it is not a counterexample to CC or MC
preservation by those steps. Finite Hechler iterations remain
covered by the existing sweetness arguments.

## 5. Consequence for the repair strategy

The verified implications now distinguish the two tasks:

    CC at the initial stage + a sweet successor => MC at the end;
    CC or MC + a caliber-omega_1 successor => the same property;
    countable dense direct limits preserve CC and MC;
    uncountable-cofinality dense limits with Knaster tails
    preserve CC and MC.

Section 2 removes the need to select sweet cores in that
successor implication. It does not close an induction: the
strong hypothesis is not recovered as the conclusion.
Section 3 gives an induction-preserving successor hypothesis,
but Section 4 shows why it cannot handle repeated full Hechler
steps in the intended construction. Neither theorem proves
general Cohen-amalgamation preservation or the required
relative parameter-base closure.

The next central question is consequently preservation of MC
by the actual full Hechler/amalgamation operations, or a valid
way to preserve CC through them. A further special case without
such closure would not by itself complete the repair.

## Frozen local inputs

* `compact_cover_preservation_at_direct_limits.md`:
  `C8A4E7F176C1CB0E72D4F64B93BC8328DA974BBE0038238AB2FDF8BA4B9CF242`.
* `compact_meager_capture_and_cohen_quotients.md`:
  `F0E5736A4A30C50F06E5CC552F5FAD09EBA3E6EA873486CE07D171FC72D0E599`.
* `compact_support_capture_for_sweet_successors.md`:
  `E806C15C51BACDCDF59AD46D5E41A994151DC197E81A5A8BC36B2E285B8E33EB`.
* `coded_pair_graph_bp_obstruction.md`:
  `59EC7CE0D5166E1905F65C76BBA1C8DEFA72701E771B83CB46ED72A8F54B1692`.
