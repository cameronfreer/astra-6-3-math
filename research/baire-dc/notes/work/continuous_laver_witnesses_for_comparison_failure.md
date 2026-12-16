# Continuous witnesses for failure of the mixed-reader comparisons

2 November 2026. Author derivation only. The separate check is by the
same author; no independent review or formal verification is claimed.
The arbitrary mixed Knaster quotient and the full repair remain open.

Failure of the comparison criterion has a more uniform necessary form.
Under b>omega_1 it yields a Laver tree of bad bounds, with continuously
chosen failure witnesses whose maximality certificates use one fixed
countable ordinal. This does not contradict the previously proved
avoidance of every fixed omega_1-sized catalog of tests: the continuously
varying catalog can still have size continuum.

## 1. Setup and exact meaning of failure

Work in W satisfying ZFC. Use ordinary Hechler forcing and write

    B=RO(H_a^W*H_d^full),       A=RO(H_d^W),
    R_g={(s,f) in H^W:f<=*g},   S_g=RO(R_g*H_d^full).

The specified A embeddings retain d. Fix a countable code r for a
binary B-name c which is Cohen over W[d], with full support. Write
F=<A,c>_complete. Fix g_c so that for every g>=*g_c the prefix arrays
of c define a total coherent S_g-name c_g, and every rectangle

    h meet ||t is a prefix of c_g||,   h in H_d^W, t in 2^{<omega},

is positive. Such g_c exists by the selected-antichain theorem and
the uniform projection result for the retained condition 1.

For g>=*g_c define

    Bad_r(g) iff S_g does not force c_g Cohen over W[d].       (1)

The prefix code and g_c are included among the real parameters of
this notation. Outside that tail set Bad_r(g) to be false.

The comparison criterion is the assertion that the complement of
Bad_r is cofinal under <=*. Its failure means that there is g_0>=*g_c
such that every g>=*g_0 is bad. Badness only requires one positive
failure cone; it does not mean failure on all of S_g.

## 2. A Borel presentation of S_g, uniformly in g

There is a countable dense family D_g=(d_(g,m):m<omega) in R_g,
whose codes are Borel functions of g. Use all conditions with any
finite stem s, a bound extending s, finitely many subsequent values
at least the corresponding values of g, and bound g thereafter.
Encode the finite values by nonnegative offsets from g. This gives
one fixed countable enumeration scheme. Given (s,f) in R_g, choose
the finite exceptional interval to contain all failures of f<=g
after s, and increase its values to max(f,g). The resulting member
of D_g strengthens (s,f).

Membership in R_g and finite compatibility in R_g are Borel in g
and the condition codes. Finite compatibility agrees with H:
the finite maximum of bounds still belongs to R_g.

A countable array is a maximal R_g-antichain iff its nonzero entries
are valid, distinct and pairwise incompatible, and

    for every m, some array entry is compatible with d_(g,m). (2)

This is a Borel predicate, since both quantifiers in (2) range over
omega. Zero padding is allowed.

Use normalized S_g condition codes p=(m,v,f_dot): the first coordinate
is d_(g,m), v is a terminal stem, and f_dot is a global nice R_g-name
for a bound extending v. Its coordinate arrays satisfy (2). All labels
below |v| equal v. Consequently validity of p is Borel in g,p. All
such codes denote positive conditions. They form a dense presentation.

Finite compatibility is Borel as well. The terminal stems must form
a chain. Pick entries from the named coordinate arrays to decide the
finitely many inequalities needed for their longest stem, and test
joint compatibility with all first coordinates. This is a countable
disjunction of finite Borel tests. The same test works when some first
coordinates are arbitrary R_g conditions, as in the fixed prefix code.

Unlike the full two-Hechler presentation, validity here requires no
well-foundedness certificate: D_g makes maximality of first-stage
antichains a countable test. The real-coded terminal bound still ranges
over all names in the R_g-extension, including the new problematic ones.

## 3. Badness is Sigma^1_2, with a specific rank certificate

Let Q=H_d^W times 2^{<omega}. For q=(h,t) define its rectangle image
j_g(q)=h meet ||t is a prefix of c_g||. For a valid S_g-condition p,
the relation

    Z(g,p,q) iff p meet j_g(q)=0                          (3)

is Borel in all its real codes. Expand the prefix value using the
fixed labeled antichain. Then (3) says that p, the constant terminal
lift of h, and every prefix-antichain member labeled t are jointly
incompatible. Section 2 gives the required finite-compatibility test.

Q has a Borel domain and Borel incompatibility, and is sigma-centered.
For a countable array D=(q_i), MaxAnt_Q(D) is Pi^1_1. Therefore

    Bad_r(g) iff g>=*g_c and there exist p,D such that
       Valid_(S_g)(p), MaxAnt_Q(D), and for every i Z(g,p,q_i)   (4)

is Sigma^1_2. The equivalence is exact: the pair (d,c_g) is Q-generic
precisely when it meets every ground maximal antichain. Positivity of
all rectangles on the chosen tail supplies full support separately.

The only coanalytic requirement inside (4) is maximality of D. Here
is a concrete countable tree certificate. For each finite Hechler stem
s and binary stem t, form the tree of finite approximations to a bound
f extending s such that ((s,f),t) is incompatible with D. At level l,
check the first l entries whose Hechler stems have length at most l.
Each check reads finitely many coordinates. Combine these trees under
one root. Call the resulting tree T(D). Then, for a valid antichain D,

    MaxAnt_Q(D) iff T(D) is well-founded.                 (5)

Every actual incompatible condition gives a branch, and every branch
gives such a condition. The countable union under the root does not
create extra branches between components. Node membership is a finite
test in D, with stem codes given the discrete topology.

For 0<alpha<omega_1 let E_alpha(g,p,D,rho) mean the Borel parts of (4),
that D is a valid antichain, and that rho assigns ordinals below alpha
to all nodes of T(D), strictly decreasing along every tree edge. Use
one fixed real code for the countable order alpha. Define

    A_alpha={g: exists p,D,rho E_alpha(g,p,D,rho)}.        (6)

Each A_alpha is analytic. The sets increase with alpha, and

    Bad_r = union_(0<alpha<omega_1) A_alpha.              (7)

These ranks certify predensity of the failed Q-antichain. They are not
BJS dense-decision ranks and are not ranks of the original reader.

For later uniformization, represent E_alpha as the projection of a
closed set C_alpha in the variables (g,p,D,rho,z), where z supplies
auxiliary witnesses for its Borel requirements. The variables p,D,rho
remain explicit coordinates; they are not replaced by existence claims.

## 4. A necessary continuous family of failures

**Theorem.** Assume b^W>omega_1 and failure of the comparison criterion.
There are a countable ordinal alpha>0, a Laver tree L with a finite
stem, and a continuous map

    g in [L] |-> (p_g,D_g^*,rho_g,z_g)

such that every branch g is bad, p_g forces the pair (d,c_g) to miss
the Q-maximal antichain D_g^*, and rho_g certifies its maximality with
values below alpha. After restricting L to a cone, the first-coordinate
index m of p_g and its terminal stem v are constant. The dense family
D_g of Section 2 and the failure antichain D_g^* are different objects.

**Proof.** We use
[Miller, Hechler and Laver Trees, Theorem 3 and its proof](https://arxiv.org/pdf/1204.5198).
Suppose no A_alpha meets every Hechler tree. Choose thresholds sigma_alpha
whose cofinitely splitting trees avoid A_alpha. Since b>omega_1, one
function on omega^{<omega} eventually dominates all sigma_alpha.
Countably many finite modifications suffice to dominate each everywhere;
one modification dominates an unbounded set of indices alpha. Its tree
misses (7), since that union is increasing. But every Hechler tree has
a branch above g_0, contradicting tail failure.

Thus some A_alpha meets every Hechler tree. Apply Miller's construction
to its closed presentation C_alpha. The construction attaches nested
witness prefixes on successive well-founded fronts. Every branch meets
each front, so these prefixes give a continuous witness map on a Laver
tree. Project its values to (p,D,rho,z). Restriction to one cone fixes
the discrete index m and finite stem v. This proves the theorem.

For precision, a threshold sigma defines the tree whose branches obey
g(n)>sigma(g restricted to n) at every n. Any branch can additionally
be chosen recursively above g_0(n). The eventual domination used in
the proof is on a fixed enumeration of omega^{<omega}. The unbounded
set of indices is obtained because omega_1 is regular and there are
only countably many finite modifications.

The external construction supplies actual witness prefixes for the
chosen closed presentation. Mere inclusion [L] subset A_alpha would
not, by itself, justify the asserted continuous selection.

**Corollary.** Under b^W,cov(M)^W>omega_1, failure of Knaster for the
specified B/F implies existence of the displayed continuous family.
Indeed the comparison criterion would otherwise give precaliber
omega_1, so its failure and the theorem apply.

This is a necessary condition. Existence of a Laver family of bad g's
does not imply that all sufficiently large g are bad, and does not
itself refute the comparison criterion or the Knaster assertion.

## 5. Fixed comparisons are absolute under their own recomputation

For an old fixed g>=*g_c, assertion (4) is absolute between W and any
same-ordinal transitive ZFC extension N, in particular a set-forcing
extension, when R_g and its terminal Hechler stage are fully recomputed
in N. Old prefix antichains remain maximal there:
failure has an analytic witness, using the Borel presentation in
Section 2. Formula (4) is then the same Sigma^1_2 statement with old
real parameters, so Shoenfield absoluteness applies.

Thus a good comparison stays good under full comparison recomputation,
and a bad comparison stays bad. This concerns the fixed parameter g;
it does not identify S_g with the full two-Hechler algebra or assert
regularity of fixed old posets in N. Cofinality over all new g is a
different, higher-quantifier assertion.

**Corollary.** If the reader satisfies the comparison criterion in W,
it still satisfies it after an omega^omega-bounding set-forcing
extension N, with all comparisons fully recomputed there. Given a new
threshold in N, bound it by an old function, then choose an old good g
above that function. Fixed-g absoluteness keeps this comparison good.
No claim of bounding is made for the nonbounding extensions occurring
elsewhere in the repair construction.

## 6. Reduction to a generic comparison bound over an inner model

Assume b^W,cov(M)^W>omega_1. Choose a real z coding r and g_c and put
M=L[z], computed inside W. The defining code assertions restrict
correctly to M. In particular the original reader is a full-support
relative Cohen reader there. This follows either from the explicit
maximal-antichain tests or their Sigma^1_2 failure formulation.

**Theorem.** If some p in H^M satisfies

    M models p forces not Bad_r(dot g),                 (8)

where dot g is the Hechler generic over M, then the comparison criterion
holds in W, and the specified quotient B/F has precaliber omega_1.

**Proof.** Let f be any threshold in W. There are at most omega_1^W
maximal H^M-antichains belonging to M: CH holds in M, every such
antichain is countable there, and all their codes are M-reals. Each
remains predense in H^W by analytic absoluteness. Its downward closure
in H^W is therefore dense.

Apply coneFA(H^W) to these at most omega_1 dense sets and the countably
many stem-length requirements. Start below a W-condition extending p
whose bound also exceeds f and g_c after its stem. The preparation
hypotheses give this forcing axiom by the retained theorem cited below.
The union g of the filter's stems belongs to W, is >=*f,g_c, and induces
an H^M-generic filter containing p. Thus M[g] satisfies not Bad_r(g).

The models M[g] and W have the same ordinals. Fixed-parameter
Sigma^1_2 absoluteness from Section 5 transfers this assertion to W.
Consequently g is a good comparison above the arbitrary f. The retained
comparison theorem now gives the stated quotient conclusion.

**Necessary condition for a counterexample.** If the prepared quotient
fails Knaster, then for every such choice of M=L[z],

    M models H forces Bad_r(dot g).                    (9)

Indeed a positive condition forcing the negation would give the theorem.
The forcing theorem supplies such a condition whenever the Boolean
value of the negation is nonzero.

This reduces a sufficient positive step to one generic-bound question
over M. Its forcing is H_g*R_g(a)*H_d^full, and the relative base after
the first step is M[g,d]. Assertion (9) gives failure on a positive
S_g-cone, not necessarily on every S_g-condition. A generic R_g real a
is not full Hechler over M[g]; replacing this iterand by full H would
again change the question.

## 7. Consequence for the repair strategy

A potential bad quotient cannot require unbounded growth of witness
ranks on every sufficiently rich family of comparison bounds. One
countable ordinal and continuously varying witnesses already occur
on a Laver tree. The outstanding task can therefore be attacked through
this explicit configuration: rule it out for actual mixed Cohen readers,
or use such a configuration to build a bad quotient.

Nothing here puts the varying D_g^* into one omega_1-sized family.
The earlier selected-test avoidance theorem therefore gives no immediate
contradiction. Nor is a Laver tree a condition of ordinary Hechler
forcing: its successors can omit infinitely many values. A direct
appeal to full-recomputation preservation at that point would be invalid.

The global amalgamation and limit obligations remain after the local
quotient question. No conclusion about the full consistency claim is
drawn from this necessary condition.

## Source pins

- [Comparison criterion](cohen_persistence_in_countably_dense_first_stage_comparisons.md):
  `6F051BEEC9A6F492BB69C41E3E9ABB88B222D6A619FA7E61A02CC6D646994756`.
- [Uniform retained projection and new bounds](comparison_source_reflection_and_coordinatewise_obstruction.md):
  `5259CB6AB880EDD999259908B1D4A00B2EBDE4882557E469B646C2EA9C6FCADA`.
- [Rank certificates](ranked_evaluations_two_hechler_quotients.md):
  `60DD4D5699A1619622ECE82FDB4F6069675B1AECF3E1BEFC20F9D544C6445E80`.
- [Relative full-recomputation argument](relative_cohen_factors_under_full_recomputation.md):
  `905C62B2A91D497F3F5275F67534E7645518C740886AEA120630799E546FCA7A`.
- [Hechler forcing axiom](weaker_hechler_axioms_and_preparation.md):
  `360E2D2D21C67C9AD6B81CF83DA10D8007DD1937984E2CEBD76DA5AF3B3FDFE5`.
