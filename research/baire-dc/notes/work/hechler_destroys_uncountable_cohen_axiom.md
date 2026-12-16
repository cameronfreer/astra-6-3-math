# Hechler forcing destroys the uncountable Cohen axiom

1 November 2026. Author derivation, with author checks only. No independent
review or formal verification. The full consistency repair remains open.

One full ordinary Hechler step forces the failure of
FA_C=MA_{omega_1}(Fn(omega_1,2,<omega)), over every ZFC ground. There is an
explicit family of omega_1 dense open sets with no common filter. Thus
arbitrarily many preliminary Cohen coordinates do not preserve this
axiom through the terminal Hechler step.

There is a stronger relative conclusion. If M subset N have the same
omega_1 and b is full-Hechler generic over N, the family can be coded
already in M[b] and has no common filter even in N[b]. In particular
the old-terminal quotient (R*H_full)/H^M adds no C_{omega_1}-generic
whenever R preserves omega_1. This rules out the uncountable-factor
hypothesis proposed in the preceding note for every Cohen preextension.
It does not give a non-Knaster quotient.

## 1. Conventions

All models in the argument are transitive models of ZFC, with forcing
extensions understood in the usual relative-model sense.

Write C_I=Fn(I,2,<omega), with stronger conditions extending the finite
function. FA_C is the assertion that every family of at most omega_1
dense subsets of C_{omega_1} has a filter meeting it.

Use ordinary Hechler conditions (s,f), where s is a finite sequence of
natural numbers and f belongs to omega^omega. A stronger condition
extends s, increases f, and respects f at the new stem positions.
Finite changes to a bound below its own stem do not affect its Boolean
value. A full Hechler real b over N eventually dominates every member
of (omega^omega)^N.

The combinatorial input about Hechler forcing is its
(omega,omega_1)-semidistributivity: every new uncountable subset of
omega_1 contains an infinite subset from the ground. This is Proposition
5.3 of Chen--Galgon,
[*Antichains, the stick principle, and a matching number*, p. 10](https://www.yorku.ca/chenwb37/papers/antichains1.pdf).
We give a direct proof, so the main conclusion below does not depend
on the ordinary-Hechler rank lemma used elsewhere in the project.

## 2. The infinite ground subset property

**Lemma 1.** Ordinary Hechler forcing has caliber (omega_1,omega).

Given uncountably many conditions, first make their stems equal to s.
Write their bounds as (f_xi:xi<omega_1). Recursively choose nested
uncountable sets U_n of indices and integers k_n such that
f_xi(n)=k_n whenever xi belongs to U_n. Choose distinct xi_n in U_n.
For each m put

    g(m)=max({k_m} union {f_{xi_i}(m):i<m}).

If i>=m, then xi_i belongs to U_i subset U_m and f_{xi_i}(m)=k_m.
The remaining i<m are included in the displayed maximum. Consequently
g bounds every selected f_{xi_i} pointwise. The condition (s,g) is a
common extension of the corresponding infinite family. Repetitions in
an indexed family cause no difficulty.

**Lemma 2.** If b is Hechler generic over N, every uncountable
X subset omega_1 in N[b] contains an infinite a subset X belonging to N.

Work in N with a name X_dot and any p forcing that it is uncountable.
Choose distinct ordinals beta_xi and conditions p_xi<=p forcing
beta_xi in X_dot, for xi<omega_1. Lemma 1 supplies an infinite ground
index set J and one common extension q of all p_xi for xi in J.
Then q forces the infinite ground set {beta_xi:xi in J} into X_dot.
This construction works below every p forcing uncountability, so the
corresponding conditions are dense. It proves the assertion for every
X in the generic extension. Hechler is ccc and preserves omega_1.

## 3. An explicit category cover from the terminal real

Fix in a model M a sequence of bijections

    e_alpha:omega -> alpha,          omega<=alpha<omega_1.

Let M subset N have the same omega_1, and let b be full-Hechler generic
over N. The bijections are also available in N. No CH assumption or
countable-covering hypothesis for M subset N is required.

For n<omega set

    I_b(n)={m:n<=m<=max(n,b(n))}.

For omega<=alpha<omega_1, c<2, and k<omega define, by a code in M[b],

    F_{alpha,c,k}(b) = {x in 2^{omega_1}:
        for every n>=k some m in I_b(n) has x(e_alpha(m))=c}.      (1)

Use the full interpretation of this code in whichever outer model is
being considered. It is an intersection of countably many finite
unions of clopen cylinders, and is therefore closed.

Each F_{alpha,c,k}(b) is nowhere dense. Given a finite condition p,
choose n>=k beyond the finitely many inverse images under e_alpha of
dom(p) intersect alpha. All e_alpha(m) for m in I_b(n) are then outside
dom(p). Extend p by assigning 1-c to those finitely many ordinals.
Its entire cylinder misses F_{alpha,c,k}(b). This argument is absolute
to outer models with the same finite conditions.

**Theorem 3.** The family in (1) covers all of (2^{omega_1})^{N[b]}.

Take x in that space. For some c<2 the color class

    X={xi<omega_1:x(xi)=c}

is uncountable. By Lemma 2 it contains an infinite a belonging to N.
In N choose a countably infinite subset if needed, and then choose an
infinite countable alpha with a subset alpha. This alpha is below the
common omega_1, so e_alpha belongs to M. The set

    A={m:e_alpha(m) in a}

is an infinite member of N. Its return-time function

    r_A(n)=min(A minus n)

belongs to (omega^omega)^N, where A minus n means {m in A:m>=n}.
Choose k so that r_A(n)<=b(n) for n>=k. For such n,
r_A(n) belongs to I_b(n), and x(e_alpha(r_A(n)))=c. Therefore
x belongs to F_{alpha,c,k}(b), as required.

Only the return-time function, not its code in M, is needed for the
domination step. The set a and r_A may belong to N minus M. This is why
full Hechler genericity over N supplies the relative conclusion.
Although a is selected after x, it belongs to N. The universal assertion
that b dominates every N-function therefore applies to r_A. No uniform
choice of a before adding b is required.

## 4. Dense sets witnessing the failure of FA_C

For the same indices define the dense open set

    D_{alpha,c,k}(b)={p in C_{omega_1}: some n>=k satisfies
        p(e_alpha(m))=1-c for every m in I_b(n)}.                (2)

Density is precisely the finite extension argument following (1), and
openness means closure under strengthening. Add the coordinate-decision
dense sets E_xi={p:xi in dom(p)}, for xi<omega_1. The resulting family
has size omega_1 and is an element of M[b].

If a filter in N[b] met all of these dense sets, its union would be a
total x in 2^{omega_1}. Meeting D_{alpha,c,k}(b) forces that union to
miss F_{alpha,c,k}(b). It would therefore miss every member of the
cover in Theorem 3, a contradiction.

**Corollary 4.** Over every ZFC ground N,

    H_full forces not FA_C.                                    (3)

Indeed take M=N. This directly settles the previously open
preservation question. The conclusion is stronger than a counterexample
over one chosen model of FA_C.

If N has continuum greater than omega_1, the full Hechler extension
still satisfies cov(meager)=continuum by Brendle--Judah--Shelah,
[*Combinatorial properties of Hechler forcing*, Theorem 2.5](https://arxiv.org/pdf/math/9211202).
Thus the countable-Cohen axiom can hold while FA_C fails. Formula (3)
does not contradict the retained countable-input quotient theorem.

## 5. No uncountable Cohen generic in the old-terminal quotient

The dense sets (2) are dense already in M[b] and have no common filter
in N[b]. Consequently N[b] contains no C_{omega_1}-generic over M[b].

In forcing terms, let R in M preserve omega_1 and put

    B=RO(R*H_full),       A=RO(H^M).

The old-terminal embedding keeps b. It is complete: an old maximal
Hechler antichain is countable, and the assertion that a condition is
incompatible with every member is analytic in its old real code.
Analytic absoluteness preserves its predensity in the full recomputation.
This is the old-antichain argument retained in
`cohen_preextension_old_hechler_projection.md`, SHA-256
`779D724115A02574EDDC874EC4B5F71AEDC89F4286F78186DE98F041A11CC5CB`.

Apply Theorem 3 with N=M[G_R]. The dense family (2), using the fixed
M-bijections, is a witness in the A-extension which the quotient cannot
solve. Hence

    A forces that B/G_A adds no C_{omega_1}-generic over M[G_A].  (4)

The assertion holds on every nonzero quotient cone. In particular it
holds for R=C_I for every set I, including uncountable I. It rules out
the uncountable-Cohen-factor hypothesis in Section 5 of
`finite_cohen_families_and_uncountable_factor_obstruction.md`, SHA-256
`46CBD34FEB9C0759ED4032E071D1BF81B78A18BF41F253FAD9B474E4B44B49BA`.

No Knaster conclusion follows from (4). For example, the retained
conditional theorem makes these same Cohen-preextension quotients
precaliber omega_1 when M satisfies FA_C. Both statements hold together.
Adding Cohen coordinates after b is a different forcing order and can
restore FA_C; (4) concerns coordinates added before the full terminal
Hechler step, with the terminal factor specified as above.

## 6. The countable marker candidate also fails

For completeness, the proposed marker coding fails the stronger
countable test from the preceding note. This failure has a direct
topological proof that is separate from the uncountable cover.

Suppose (u_i:i<omega) in N visits every nonempty basic open set of a
fixed countably based space X infinitely often. Assume that the basis
is in N. Let b dominate every N-function. For z in omega^omega put

    T_b={z:some j,k<omega satisfy
        for every n>=k some i in I_b(n) has z(i)=j}.              (5)

This is an F_sigma meager set coded by b. For fixed j,k the displayed
condition is closed. To avoid it below any finite sequence, choose a
later n>=k and assign values different from j on the finite interval
I_b(n). This proves nowhere density.

Let F:D->omega^omega be a function in an outer model, with every u_i
in D, such that its first output coordinate is locally constant at
some u_i in the subspace D. For example, F can be continuous on D.
Choose a basic open U containing that input and an integer j such that
F(u)(0)=j for all u in U intersect D. The return-time function

    r_U(n)=min{i>=n:u_i in U}

belongs to N and is eventually bounded by b. It follows that
(F(u_i)(0):i<omega) belongs to T_b. No definability of F in N is
required for this argument: the selected U is one member of the fixed
N-basis and j is an integer. The whole output array is therefore not
product-Cohen over any inner model containing the code for T_b.

Apply this with X=omega times 2^omega and independent Cohen inputs
u_i=(l_i,z_i). They visit every basic open set infinitely often. Set

    A_{l,z}={e(z restricted to n):n>=l},

where e is the fixed ground injection of finite binary strings into
omega. The output F_b(l,z) lists the labels v(n) at successive b-hits
on A_{l,z}, as in the preceding fresh-branch construction. Its domain
consists of inputs with infinitely many hits. Full Hechler genericity
over N puts every u_i in that domain. Finite output prefixes depend on
finitely many input coordinates, so F_b is continuous on its domain.
Equation (5) traps its first output column. Consequently these marker
outputs are not countably jointly Cohen over M[b].

Their finite subtuples can still be Cohen over M[b]. The finite
fresh-branch proof applies to the truncated branch sets: they remain
pairwise almost disjoint, avoid the thinned old rank witnesses, and
have infinitely many occurrences of every label. The countable failure
is therefore compatible with the earlier finite result.

## 7. Consequences for the repair strategy

The FA_C preparation and anchored-core theorem in
`cohen_axiom_preservation_and_anchored_sweet_capture.md`, SHA-256
`7BC14F26FA554844C3EEF584BB94ADA3A97376424280FB77F4A5215CEA994576`,
uses FA_C before the terminal Hechler step and remains valid. The
new result rules out preserving that hypothesis through the step, and
rules out restoring it with unused initial Cohen coordinates in the
same terminal extension. The statement left open in its Section 7 is
now resolved negatively by (3).

A construction using those conditional cores must therefore either
re-establish its required hypothesis after each terminal step, with
the needed complete embeddings proved, or replace FA_C by a structural
quotient argument. Re-establishment cannot be inferred from the
existing one-block theorem. The preservation of local sweet capture
and of new endpoints over earlier parameter bases still requires proof.
These conclusions advance the diagnosis of the construction but do not
prove or refute Shelah's full consistency claim.
