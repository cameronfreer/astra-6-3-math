# Approximation and tree obstructions for the actual mixed Cohen quotient

17 October 2026. Proof reconstruction awaiting independent review.

The actual quotient of the long pure full-Hechler iteration by an arbitrary complete single-Cohen factor has the omega_1-approximation property. Consequently it adds no cofinal branch through an old omega_1-tree. These assertions already appeared at summary level in the earlier examples and counterexamples (not included), Section 3. This note supplies their proof from the reviewed old-terminal finite-power theorem and a published approximation lemma. It does not establish Knasterness.

## Setting and retained inputs

In V let P_omega1 be the finite-support iteration of full ordinary Hechler forcing, and put

    B = RO(P_omega1 * H_b^full).

For countable delta let

    A_delta = RO(P_delta),
    T_delta = RO(P_delta * H_b^{V[P_delta]}).

These are the specified complete subalgebras of B; the terminal embedding fixes b. Let C be a complete single-Cohen subalgebra of T_delta. The retained countable-envelope capture theorem puts every complete single-Cohen subalgebra of B inside such a T_delta. The argument below only uses the displayed containment, so its scope does not depend on a choice of Cohen presentation.

We use two established inputs.

1. T_delta is topologically sweet, and its actual quotient by C is topologically sweet and sigma-linked. This is the countable-stage sweetness theorem and the Cohen-quotient theorem of Roslanowski and Shelah, recorded in the earlier note on amalgamation (not included), Section 10, and in the retained Cohen-symmetry source. In particular the quotient has ccc square.
2. In a model M, if R has ccc square and H^M is the specified old-terminal complete factor of R*H^full, then H^M forces that the square of (R*H^full)/H^M is ccc. This is the reviewed theorem in `terminal_finite_power_proof.md`, applied with m=2.

The second input compares into an actual quotient of R^2*H^full. It does not assert regularity of R times H^M inside R*H^full.

The exact retained pins are:

| Input | SHA-256 |
| --- | --- |
| `terminal_finite_power_proof.md` | `ABF9D4AD05379A3BDBF95D2639DAB625AAC5E739BCD74A007621604C6625A0FC` |
| `audit_terminal_finite_power_proof.md` | `C919008481FB84E0E993700194639D871880C34E8EB023EC5DF168B91AFA6257` |
| `../outputs/cohen_symmetry_and_hechler_successors_2026-10-17.md` | `9169DA21C0B1A7663234BB34261D9904B137026B6380713DD1ACA2E9E409D2AC` |
| the earlier note on amalgamation (not included) | [source identifier omitted] |
| the earlier examples and counterexamples (not included) | [source identifier omitted] |

## The approximation lemmas

For models U contained in W with the same ordinals, omega_1-approximation means that whenever X is a subset of an ordinal mu in W and X intersect a belongs to U for every U-countable a contained in mu, then X belongs to U. Countable covering means that every W-countable set of U-ordinals is contained in a U-countable set.

**Lemma 1.** If a forcing P has ccc square, then it has omega_1-approximation, including on each positive cone.

This is the omega_1 case of [Spencer Unger, *Fragility and Indestructibility II*, Lemma 1.6, printed pages 4-5](https://www.math.toronto.edu/sunger/Indestructible2.pdf). Its hypothesis is precisely that P times P is kappa-cc for regular kappa. No closure assumption is present; Lemma 1.3 of that paper is not needed here.

Here is the short argument. Suppose p forces a new X whose old countable restrictions are old. At stage alpha less than omega_1, let a_alpha collect the coordinates chosen earlier. Choose r_alpha below p deciding X intersect a_alpha. Since r_alpha cannot decide X completely, choose xi_alpha and two extensions p_alpha^0,p_alpha^1 forcing opposite membership of xi_alpha. Necessarily xi_alpha is outside a_alpha. For beta less than alpha, both later conditions agree about xi_beta, while the two earlier conditions disagree. Thus the pairs (p_alpha^0,p_alpha^1) form an uncountable antichain in P times P, a contradiction. The same argument applies below p.

**Lemma 2.** Suppose U is contained in V_1, which is contained in V_2, and all three models have the same omega_1. If U to V_1 has omega_1-approximation and countable covering, and V_1 to V_2 has omega_1-approximation, then U to V_2 has omega_1-approximation.

Let X contained in mu belong to V_2, and suppose its intersections with U-countable subsets of mu belong to U. For a V_1-countable a contained in mu, covering supplies a U-countable b contained in mu with a contained in b. Then

    X intersect a = (X intersect b) intersect a

belongs to V_1. Approximation for V_1 to V_2 puts X in V_1. Approximation for U to V_1 then puts X in U.

Every ccc forcing has countable covering. For a name enumerating a countable set of ordinals, take countable deciding antichains for its entries. The union of their possible values is a ground countable cover.

## The actual quotient theorem

**Theorem 3.** C forces that B/G_C has omega_1-approximation. The conclusion holds on every positive quotient cone and requires no CH hypothesis.

Work in U=V[G_C]. The complete inclusions C contained in T_delta contained in B give the actual two-step factorization

    B/G_C = (T_delta/G_C) * (B/G_T_delta).             (1)

The first factor is sigma-linked. Its square is sigma-linked and hence ccc, so Lemma 1 gives approximation. Its ccc also gives countable covering.

For the second factor, work first in M=V[G_A_delta]. The remaining preterminal forcing R is the finite-support full-Hechler tail from delta to omega_1. It is Knaster, as a finite-support iteration of forced sigma-centered forcings, and R times R is ccc. The actual factorizations over A_delta identify

    T_delta/G_A_delta = H^M,
    B/G_A_delta = R * H^full.

The reviewed old-terminal theorem therefore gives, in V[G_T_delta],

    (B/G_T_delta) times (B/G_T_delta) is ccc.           (2)

This is a statement about the same second quotient appearing in (1). Lemma 1 gives its approximation property. Apply Lemma 2 to

    V[G_C] contained in V[G_T_delta] contained in V[G_B].

This proves the theorem. A generic extension through any positive quotient condition is still an extension by this quotient, so the property also holds on every cone.

The proof uses a sequential factorization and one old terminal generic. It does not claim that the square of B/G_C is ccc. It does not combine two distinct terminal generics over a correlated Cohen core.

## Old trees and forcing that adds no reals

**Corollary 4.** In V[G_C], forcing with B/G_C adds no new cofinal branch through any old tree of height omega_1. In particular it adds no branch through an old Aronszajn or Suslin tree. The tree may itself be new over V.

Let L be such a branch in the further extension, considered with its downward closure. For any old countable set a of tree nodes, the heights of its nodes are bounded below omega_1. Choose a node t in L above those heights. The node t is an element of the old tree and is therefore old. Membership in L for nodes in a is exactly membership in the predecessor chain of t. Thus L intersect a is old. Code the tree's underlying set by an ordinal and use Theorem 3 to conclude that L is old.

The same approximation argument shows that there is no proper intermediate forcing extension between V[G_C] and V[G_B] that adds no reals. Indeed, if such an intermediate model contained a new subset X of an ordinal, then every old countable restriction of X would be coded by a real of that intermediate model and hence would be old. Theorem 3 would make X old. If all ordinal subsets are old, the intermediate model is the old model.

This rules out a complete embedding, on any positive cone, of an old forcing which produces a proper extension with no new reals. It is stronger than checking particular real names, and it uses the actual Hechler tail structure in (2).

## A tree-shaped compatibility pattern is impossible

**Corollary 5.** Work in W=V[G_C]. Let T be an Aronszajn tree in W. There cannot be a W-family of positive conditions p_alpha in B/G_C and nodes t_alpha in T, for alpha less than omega_1, such that their heights are unbounded and

    p_alpha compatible with p_beta
        implies t_alpha and t_beta are comparable in T.      (3)

Suppose such a family existed. In a quotient generic extension, the nodes associated with conditions in the generic filter form a chain, by (3). Some positive cone forces their heights unbounded. Otherwise the top condition would force a bound on these heights. The quotient is ccc, so a name for such a bound has only countably many possible ordinal values, giving a single ground bound theta. But a positive p_alpha whose associated height exceeds theta forces its own membership in the generic filter, a contradiction. On the unbounded-selection cone, the downward closure of the selected chain is a cofinal branch through T. Corollary 4 forbids this.

No assertion that the generic selects every node, or that the selected chain is maximal, occurs in this proof.

Here is a ground Boolean formulation. Let dot T be a C-name for an Aronszajn tree, and let dot t_alpha be nodes whose heights are forced unbounded. Suppose q_alpha belongs to B, all projections pi_C(q_alpha) equal one fixed positive c, and, below c,

    pi_C(q_alpha meet q_beta)
        <= ||dot t_alpha and dot t_beta are comparable||_C.  (4)

After a C-generic containing c, every q_alpha survives and (4) gives (3). Therefore such a family does not exist. Exact equality of pair projections is unnecessary.

For example, the Cohen-then-Suslin-tree quotient construction described in [Kenta Tsukuura, *The extent of saturation of induced ideals*, Proposition 3.9](https://arxiv.org/pdf/2201.02364) cannot be realized as a complete quotient subalgebra here while retaining its tree-node compatibility and its Cohen factor. An actual copy would supply (3), since compatible tree-forcing nodes are comparable. The obstruction is branch preservation, not a claim that every abstract Knaster Cohen extension has this preservation property.

## What remains possible

These results reconstruct the approximation and branch assertions in the earlier examples and counterexamples (not included). They do not prove that B/G_C is Knaster, and they do not exclude specialization of an old Suslin tree. Specialization produces a coloring rather than a cofinal branch; its same-color compatibility pattern has the opposite orientation from (3).

The reviewed `local_sweet_preservation_counterexample.md` already shows that an abstract Suslin-tree specialization algebra can have omega_1-approximation, ccc finite powers, local Cohen capture and the stated gap-preservation properties while failing Knaster. That algebra has not been embedded into the actual pure-Hechler quotient. Thus the branch-forcing route is closed by this proof, while an actual specialization or another branch-free non-Knaster pattern remains a separate problem.

The main arbitrary mixed single-Cohen quotient question and the full repair remain open.
