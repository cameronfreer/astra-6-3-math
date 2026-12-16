# Compact support capture for arbitrary classically sweet successors

18 October 2026. Author derivation and checks only. No separate review
or formal verification has been performed.

Capturing the compact output supports themselves removes the need
to capture a Borel reader or compare the terminal forcing between
models. If I has local sweet capture with Knaster remainders and I
forces Q to be classically sweet, every specified Cohen factor of
RO(I*Q) has a Knaster quotient.

In particular the conclusion holds for P_(omega_1+alpha), for every
countable alpha, with full finite-support Hechler iteration. It also
applies to arbitrary names for classically sweet tails. This does
not assert that local sweet capture survives the successor, or that
topological sweetness alone suffices for the terminal assumption.

## 1. Exact hypotheses

Let I be a complete ccc algebra in M satisfying ZFC. Assume

    every countable X subset I is contained in a complete
    S subset I with a topologically sweet dense presentation,
    and S forces I/S Knaster.                           (1)

This is the project's L_top(I) property. Let I force that Q has
a dense subset D and refining equivalence relations E_n on D
with countably many directed classes, and with this fusion property:

    if p_n E_n p_* for all n, some q strengthens p_*
    and every p_n.                                     (2)

A classical sweetness model has (2), by taking n=0 in its sequence
axiom. These are forced assertions in the actual I-extension. No
Borel coding, projective complexity, or preservation of the class
definitions in smaller models is assumed.

The classical axioms are stated in
[Roslanowski and Shelah, Sweet and sour, Definition 4.1.2, p. 640](https://shelah.logic.at/files/95909/672.pdf).
We use their directed classes and whole-sequence bound; the
extension axiom is not needed for the new argument below.

Let B=RO(I*Q), and fix any specified complete single-Cohen C in B,
with its full-support canonical binary name c. Then

    C forces B/C Knaster.                              (3)

The rest of the note proves this assertion and its applications.

## 2. Build all compact supports in the full initial extension

Work first in N=M[G_I]. View c as the actual Q-name supplied by
iteration factorization. For each n, enumerate the nonempty E_n
classes as (A_(n,j):j<omega), allowing repetitions. Use fixed
I-names for these enumerations. Write theta=(n,j).

For k<omega let S(theta,k) be the set of epsilon in 2^k such that
every condition in A_theta is compatible with the Boolean value
of c restricted to k equal to epsilon. Equivalently, epsilon
remains possible below every condition of that class.

These sets are nonempty. Otherwise, choose a condition excluding
each of the finitely many patterns; directedness gives a common
strengthening in the class excluding all patterns, a contradiction.
The restriction maps S(theta,k+1) -> S(theta,k) are onto. If one
unavoidable pattern had no unavoidable extension, combine the
finitely many excluding conditions for its extensions to exclude
that pattern as well. Restriction of an unavoidable longer pattern
is itself unavoidable.

Consequently the tree with levels S(theta,k) is nonempty and
pruned. Let K_theta be its compact set of branches. Its finite
patterns are exactly S(theta,k). For each theta and k, directedness
also gives r_(theta,k) in A_theta forcing

    c restricted to k belongs to S(theta,k).            (4)

Combine one excluding condition for each pattern outside this set.

All these assertions are made inside N. Two useful consequences
are therefore immediate, without any model-comparison argument:

* If p in A_theta forces c in a closed set Z coded in N,
  then K_theta is contained in Z. Otherwise a finite pattern
  from K_theta with cylinder disjoint from Z remains possible
  below p, contradicting that forcing assertion.
* If K_theta is contained in Z, (4) forces the cylinder of
  c restricted to k to meet Z. This condition can be combined
  with any prescribed member of A_theta inside the same class.

These compact supports need not contain the actual output c.
Only the two stated finite-output implications will be used.

## 3. Capture the support code and extract an old catalog

One real codes the entire table S(theta,k), for theta in omega^2
and k<omega. Choose its I-name in M. The Boolean values of the
bits of this name form a countable subset of I. Apply (1), obtaining
one fixed complete sweet S with Knaster remainder such that the
table has an equivalent S-name.

Write W=M[G_S]. In W, decode the same compact names K_theta.
Their trees are pruned already in W: this assertion is arithmetic
in the coded table and agrees with its interpretation in N.
The full interpretations of these compact codes will be used in
each later model. We do not place Q, D, E_n, the output name c,
or the enumerated classes inside W. Only the compact table needs
to be captured there.

Suppose (3) fails. The retained bad-quotient pair-matrix lemma gives
an M-old regular-open edge matrix, a common Cohen cylinder tau,
and a positive B-condition forcing an uncountable clique at c,
where Cohen forcing alone forces no such clique on tau. Close
the edges and intersect them with tau, obtaining old closed sets
F_(alpha,beta). A Cohen real avoids their old boundaries, so the
two graph assertions persist.

Apply the retained sweet closed-cover extraction theorem to S,
the closed matrix, and its countable family of compact names
K_theta. It supplies one countable catalog (Z_i:i<omega) in M
of closed nowhere-dense sets such that, in W,

    if some uncountable J is a clique simultaneously at
    every point of K_theta, then K_theta subset Z_i
    for some i.                                       (5)

The statement remains applicable to a clique found in N. For
each theta, the graph on omega_1 defined by

    alpha~beta iff K_theta subset F_(alpha,beta)

is the same fixed graph in W and N. Compact containment in a
closed coded set is absolute. The Knaster quotient I/S cannot
add an uncountable clique to a fixed graph that had none.
Thus a clique in N reflects to W, where (5) supplies the cover.

The catalog is fixed in M before the following choices of
terminal witness conditions in N. Capturing the supports after
defining them in the full I-extension is the step that avoids
old-to-full persistence and reader-complexity requirements.

## 4. Condensation of clique witnesses

In N, choose a positive terminal condition p_0 forcing an
uncountable clique at c. Let p strengthen p_0 be arbitrary.
Choose p_alpha in D below p, witnessing membership of distinct
alpha in that clique, for uncountably many indices.

There is an actual member p_* of this indexed family such that
for every n the set

    J_n={alpha: p_alpha E_n p_*}

is uncountable. Indeed, remove every index lying in a class
containing only countably many indices, over all n. There are
only countably many classes in total, so only countably many
indices are removed. Any remaining member gives p_*.

Let theta_n=(n,j_n) name the class of p_*. For distinct alpha,
beta in J_n, directedness supplies a common strengthening in
that same class. It forces c into F_(alpha,beta). Section 2
therefore gives

    K_(theta_n) subset F_(alpha,beta).

Thus J_n is a common uncountable clique across this entire
compact set. The reflection and catalog argument yields i_n
with K_(theta_n) subset Z_(i_n). Choose strictly increasing
k_n with k_n>=i_n. These integer sequences belong to N.

## 5. Whole-sequence fusion gives the contradiction

Since c is Cohen over M, the function

    t_c(m)=least l such that [c restricted to l] misses
                             Z_0 union ... union Z_m    (6)

is total. It is nondecreasing and belongs to M[c]. Fix g in N
intersect omega^omega, and let g_bar be its nondecreasing majorant.

For each n, use (4) with output length g_bar(k_(n+1)), and combine
the resulting condition with p_* inside its E_n class. This gives
q_n E_n p_*, q_n below p_*, forcing

    [c restricted to g_bar(k_(n+1))] meets Z_(i_n),
    hence t_c(k_n)>g_bar(k_(n+1)).                       (7)

Apply (2) to obtain one q strengthening p_* and every q_n.
For k_n<=m<k_(n+1), (6)-(7) give, below q,

    t_c(m)>=t_c(k_n)>g_bar(k_(n+1))>=g(m).

Thus q forces t_c eventually above g. The construction began
below an arbitrary p below p_0. For each fixed g these q are
dense below p_0, so p_0 forces t_c eventually above every
function of N, in particular every function of M.

This contradicts Cohen non-domination: t_c is defined from c and
the catalog in M, so is already in the Cohen extension M[c],
which contains no function dominating M. The eventual inequalities
between these reals are absolute to the larger extension.
This proves (3).

Infinite-subsequence fusion would not suffice for this argument:
it would not preserve the consecutive inequalities needed on
every interval [k_n,k_(n+1)). Whole-sequence fusion is an explicit
terminal hypothesis, not a consequence of topological sweetness.

## 6. Countable full Hechler tails and sweet tail constructions

For I=RO(P_omega1), property (1) follows by capturing countably
many Boolean values in a countable initial prefix. Such prefixes
are topologically sweet and their remaining full iteration is
Knaster, as in the reviewed pure mixed theorem.

In any ZFC model, the full finite-support Hechler iteration P_alpha
is classically sweet for every countable alpha. At successors use
classical sweetness of composition with full Hechler, Proposition
4.1.6(1) of the paper cited in Section 1. At a countable limit,
the finite-support forcing is the union of a countable cofinal
sequence of complete initial stages. Classical sweetness of this
union is stated in
[Shelah, Can you take Solovay's inaccessible away?, concluding remark (4), p. 43](https://shelah.logic.at/files/95333/176.pdf).
Claim 7.10 also supplies the union assertion for extending
sweetness models. These are facts about the actual full iterands
and canonical finite-support embeddings.

Applying (3) internally after I gives

    for every countable alpha and every specified Cohen
    C in RO(P_(omega_1+alpha)), C forces its quotient Knaster. (8)

No Cohen preparation, CH, bound-name coding, or finite-depth
descriptive restriction is used. In particular this proves the
third terminal successor and arbitrary countable terminal blocks,
beyond the earlier two-terminal proof's complexity limit.

More generally, Q may be any I-name forced to have a classical
sweetness model. For example, after the shared initial I one may
perform a countable construction using full Hechler composition,
canonical sweet amalgamation, and appropriate countable direct
limits, retaining the classical sweetness models. The theorem
then applies to every absolute Cohen factor of I*Q, without a
reader restriction.

For a canonical prefix A_beta=RO(P_beta), beta<omega_1, apply
the same theorem inside its extension: the remaining initial
iteration has order type omega_1 and satisfies (1), while the
tail Q remains classically sweet in the full initial extension.
At beta=omega_1, use the sweet Cohen-quotient theorem directly
on Q. Therefore every relative Cohen endpoint over these
canonical prefixes is good in I*Q. When the usual continuum
size bounds hold, the retained equivariant construction extends
all these old relative isomorphisms with a Knaster remainder.

## 7. What this does not settle

The theorem is a successor implication from (1). It does not
prove L_top(I*Q). It therefore does not by itself permit an
unbounded repetition of the argument after arbitrary homogeneity
extensions.

For the actual amalgam with independent long initial vertices,
the separate nondomination argument proves topological sweetness
of its fixed terminal remainder. The inherited Hechler classes
there need not have (2): the combined model is not bounding over
each vertex model. Thus that relative amalgam theorem cannot
be inserted into the present result by dropping the word
classically or by identifying subsequence fusion with (2).

The full consistency repair still requires preservation and
parameter coverage throughout the long construction. The present
proof advances the pure successor and shared-initial sweet-tail
cases and removes one unnecessary descriptive-complexity barrier.

## Exact retained proof inputs

* `topological_sweet_common_clique_closed_cover.md`:
  `033859ACB2F12F1404993F51E62A2CB973857195162F30CBEA18C2589542613A`.
* `coded_pair_graph_bp_obstruction.md`:
  `59EC7CE0D5166E1905F65C76BBA1C8DEFA72701E771B83CB46ED72A8F54B1692`.
* `sweet_base_borel_reader_knaster_transfer.md`, for the actual
  initial L_top property, not its Borel-reader proof:
  `BCD45E4CCC602D9374F7C7CEE1367AEFAF4813671632B3B50D9498EF0DC64460`.

The compact-support capture and the resulting general successor
theorem have author checks only. The separate reviews of the
retained inputs do not constitute a review of this theorem.
