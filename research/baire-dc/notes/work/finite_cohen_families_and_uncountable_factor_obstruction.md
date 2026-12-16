# Finite Cohen families and the uncountable factor obstruction

1 November 2026. Author derivation and author checks only. The consistency
repair remains open. This note proves an obstruction to one proposed
preservation argument, not a counterexample to the mixed single-Cohen
Knaster theorem or to preservation of FA_C by Hechler forcing.

There can be an omega_1-sequence of reals, every finite subtuple of which
is Cohen generic over the old terminal Hechler model, even though the
entire quotient adds no C_{omega_1}-generic at all. This occurs in the
actual quotient (C_omega*H_full)/H_old. With cov(meager)>omega_1 in the
ground, the quotient also has precaliber omega_1. Thus these finite
genericity and chain-condition facts cannot supply the uncountable
Cohen factor needed by the proposed unused-coordinate argument.

We also isolate the exact stronger test. A single proposed output family
must be jointly Cohen on every ground countable set of coordinates.
Checking finite subfamilies, or constructing a different output family
for each countable set, does not pass that test.

## 1. Conventions and inputs

Work in transitive models of ZFC. Stronger forcing conditions are smaller.
Let C_I=Fn(I,2,<omega). For countably infinite I this is equivalent to
Baire-Cohen forcing omega^{<omega}. We also use finite-support products
of this presentation. FA_C means MA_{omega_1}(C_{omega_1}): every family
of at most omega_1 dense sets in C_{omega_1} has a filter meeting it.

The retained fresh-branch argument is in `bounding_audit.md`, SHA-256
`A2E0120466185A17450638DE47725784D25C9DEC5362E84B5B70A413DCF82BA0`,
with independent review in `independent_bounding_audit.md`, SHA-256
`6012F88A707A33330E5A8756D8FB90E19E83041824E3B616352CD021B20A6F23`.
Its ordinary-Hechler rank input is the finite-partial-function rank
following Main Lemma 1.2 in Brendle--Judah--Shelah,
[*Combinatorial properties of Hechler forcing*, pp. 4-5](https://arxiv.org/pdf/math/9211202).

For a dense old Hechler set E, every finite partial stem has an ordinal
rank. Rank zero means it is an initial-segment stem of a condition in E.
A positive-rank stem t has old witnesses t_k with one larger finite
domain, smaller ranks, and pairwise distinct values at each new position.
We use this stated ordinary-Hechler rank lemma, not a change to tree or
increasing Hechler forcing.

Topological sweetness has a countable topological basis and the following
consequence of its fusion axiom. If p_n converges to p, some condition
stronger than p is stronger than infinitely many p_n. This is Definition
0.2, applied with q=p and the whole space as neighborhood, in
Roslanowski--Shelah,
[*How much sweetness is there in the universe?*, p. 72](https://shelah.logic.at/files/95398/856.pdf).

Countable Cohen forcing followed by full Hechler forcing has a classical
sweet presentation. We use the composition theorem in Roslanowski--Shelah,
[*Sweet and sour*, Proposition 4.1.6(1), p. 641](https://shelah.logic.at/files/95909/672.pdf),
as in the retained project sources.

## 2. Sweet forcing cannot add an uncountable Cohen generic

Say a poset has caliber (omega_1,omega) if every omega_1-indexed family
of conditions has an infinite subfamily with a common stronger condition.
Repeated conditions are allowed in the indexed formulation.

**Lemma 1.** A topologically sweet poset has caliber (omega_1,omega).
The property passes to its completion.

If an indexed family has an infinite repeated value, the assertion is
immediate. Otherwise thin to an uncountable set A of distinct values.
Let (U_n:n<omega) be a basis. The union of those U_n for which U_n
intersects A countably is countable on A. Choose p in A outside that
union. Every neighborhood of p meets A uncountably. Choose distinct
p_n in A, different from p, lying in every U_j containing p with j<=n.
These finite intersections are neighborhoods of p. The sequence
converges to p, so the fusion consequence above gives an infinite
subfamily with a common stronger condition.

For the completion, refine each of an uncountable family of positive
Boolean values by a condition in the dense sweet presentation and apply
the indexed version of the property. This proves the lemma.

**Lemma 2.** If a forcing P has caliber (omega_1,omega), then P forces
that every uncountable subset of omega_1 contains an infinite ground
subset. Consequently P adds no C_{omega_1}-generic over its ground model.

Given p forcing X_dot uncountable, choose distinct ordinals beta_xi and
p_xi<=p forcing beta_xi in X_dot, for xi<omega_1. Caliber gives an
infinite ground index set J and q<=p_xi for every xi in J. Thus q forces
the ground infinite set {beta_xi:xi in J} to be a subset of X_dot.
The construction works below every p forcing uncountability, which
proves the forcing assertion.

For comparison, if y is C_{omega_1}-generic, the set

    X_y={alpha<omega_1:y(alpha)=1}

is unbounded in omega_1. For every infinite ground a subset omega_1,
the set of finite conditions assigning 0 to some member of a is dense.
Hence a is not a subset of X_y. This contradicts the preceding property
if P were to add such a y. Caliber also implies ccc, so omega_1 is
preserved throughout this argument.

**Theorem 3.** Let B have a dense topologically sweet presentation and
let A be any complete subalgebra. Then

    A forces that B/G_A adds no C_{omega_1}-generic
    over M[G_A].                                                (1)

If a quotient condition forced the existence of such a generic, the
corresponding positive B-condition would force a C_{omega_1}-generic
over M as well. All old dense sets remain dense in C_{omega_1}, whose
finite conditions are unchanged. Lemmas 1 and 2 contradict this.
This argument applies on every positive cone. It does not assert that
the quotient itself retains topological sweetness or caliber.

In particular (1) applies to B=RO(C_U*H_full) for every countable U and
to its specified old-Hechler subalgebra A=RO(H^M). The embedding is the
one retaining the terminal real. Its completeness is supplied by the
old-antichain preservation argument in the retained sources.

## 3. The fresh-branch lemma gives finite joint Cohen genericity

Let M subset N, let z_0,...,z_{m-1} be distinct members of
(2^omega)^N minus M, and let b be ordinary full-Hechler generic over N.
Fix in M an injection e:2^{<omega}->omega and v:omega->omega with every
fiber infinite. Put

    A_z={e(z restricted to n):n<omega},
    f_z(e(z restricted to n))=v(n).

Let tau_z(b) list the labels f_z(b(k)) at successive positions k with
b(k) in A_z. It is total because b is Hechler generic over N and A_z
is an infinite set in N.

**Theorem 4.** The finite tuple (tau_{z_i}(b):i<m) is generic for the
finite product of Baire-Cohen forcing over M[b]. No independence
assumption on the input z_i is needed beyond distinctness and freshness.

Here are the additional checks for the finite tuple. For any old
injective sequence (a_k:k in J), with J infinite and old, thin to an
old infinite J' such that a_k avoids every A_{z_i}, for all but finitely
many k in J'. Indeed, existence of a branch y with infinitely many
a_k in A_y is analytic in old parameters. If any branch exists in N,
one exists in M. Thin to its hits; its branch set has finite intersection
with every A_{z_i}. If no such branch exists, each A_{z_i} already has
finitely many hits. This is the analytic absoluteness and branch-thinning
argument checked in the retained independent audit.

Apply that thinning successively to the finitely many new positions
of an old rank witness. All but finitely many remaining witnesses
avoid all the A_{z_i} at new positions. Injectivity at each position
also lets the witnesses satisfy any specified finite set of lower
bounds from N.

Fix an old H^M-name D_dot for a dense open subset of the finite product
of Baire-Cohen forcing. For a tuple of finite strings sigma define
the old dense Hechler set

    E_sigma={p:some tuple u extending sigma satisfies p forces u in D_dot}.

Given a full N-Hechler condition (s,h), let sigma_i be the finite
A_{z_i}-label sequence already produced by s. This finite tuple belongs
to M, although its definition uses the z_i. Among finite partial stems
t extending s, obeying h at new positions, and adding no hits on any
A_{z_i}, choose one of least old E_sigma rank. Positive rank is
impossible by the preceding thinning. Thus t is the initial-segment
stem of an old condition (t,g) forcing u in D_dot for some u extending
sigma. Old Hechler decisions remain valid in the full forcing over N.

Merge g and h. Append the finitely many remaining symbols of u, one
coordinate at a time. To append a symbol for coordinate i, choose a
sufficiently large member of A_{z_i} with that label outside the union
of A_{z_j} for j!=i. Such choices exist because the branch sets are
pairwise almost disjoint and every label fiber is infinite. They can
also exceed the current Hechler lower bound. Thus these appends affect
only the intended coordinate. The resulting condition forces the tuple
to meet D_dot. This works below every full condition and for every old
dense-set name, proving the theorem. A dense set in M[b] whose original
name is forced dense only on a cone can be replaced by the whole product
outside that cone. Thus top-forced dense-set names suffice.

## 4. An actual quotient separating finite genericity from a large factor

Let x be one Cohen real over M. Fix distinct old reals
(r_alpha:alpha<omega_1) in M and, in N=M[x], define

    z_alpha(2n)=x(n),       z_alpha(2n+1)=r_alpha(n).

These z_alpha are pairwise distinct and each is outside M, since its
even coordinates recover x. Let b be full-Hechler generic over N.
For the actual specified quotient

    Q=(C_omega*H_full)/H^M,

Theorem 4 gives in the quotient extension an omega_1-family
(tau_{z_alpha}(b):alpha<omega_1) whose every finite subtuple is Cohen
generic over M[b]. On the other hand Theorem 3 proves that Q adds no
C_{omega_1}-generic over M[b], on any cone. These two assertions hold
together. They concern all possible names for a large generic, not
merely a failure of one chosen family to be generic.

If M additionally satisfies cov(meager)>omega_1, the retained theorem
in `cohen_preextension_old_hechler_projection.md`, SHA-256
`779D724115A02574EDDC874EC4B5F71AEDC89F4286F78186DE98F041A11CC5CB`,
makes Q precaliber omega_1. Thus even that stronger chain condition,
together with the finite joint genericity just proved, does not imply
an uncountable Cohen factor.

There is also an explicit failure for the displayed family. On the
positive old-Hechler cone with first stem value e(empty), every output
tau_z(b) begins with v(0). On any ground countably infinite index set J,
the product-dense set requiring at least one first output different
from v(0) is missed.

More generally, fix in M a cutoff function k:omega_1->omega and replace
tau_{z_alpha}(b) by its tail starting at k(alpha). Some fiber k^{-1}(l)
is uncountable; choose an old countably infinite J in it. A finite
Hechler stem listing every code e(t) for |t|<=l, in increasing order
of |t|, makes every branch output start with v(0),...,v(l). On that
positive cone all the modified outputs on J start with v(l). Hence
this fixed-cutoff modification also fails joint product genericity.

The raw-family and cutoff calculations alone would not rule out another
coding or a different large factor. The no-factor assertion here comes
from Theorem 3. Nor does any of this show that
(C_{omega_1}*H_full)/H^M lacks a large Cohen factor. Its total forcing
contains the original C_{omega_1} and is not topologically sweet.

## 5. The countable test for the proposed reservoir argument

**Lemma 5.** Let W=M[b] be a ccc extension of M, let I belong to M,
and let y in 2^I belong to a further outer model. Then y is C_I-generic
over W if and only if, for every countable J subset I belonging to M,
y restricted to J is C_J-generic over W.

The forward implication is coordinate restriction. Conversely, every
maximal antichain of C_I in W is countable, so the union of its finite
supports is countable in W. Ccc covering puts this union in some
countable J subset I in M. The antichain is maximal in C_J as well.
Genericity of y restricted to J therefore makes y meet the antichain.
Every dense set contains a maximal antichain, which proves the lemma.
The same proof works for families of Baire-Cohen reals, using J times
omega as the set of bit coordinates and a fixed countable coding.

This gives a precise sufficient input for the unused-coordinate route.
Suppose that, over every relevant ZFC ground W, the specified quotient

    (C_{omega_1}*H_full)/H^W

adds a C_{omega_1}-generic over W[b]. Then, for every lambda>omega_1,
C_lambda*H_full forces FA_C over any ZFC ground.

To check the reduction, take a name for omega_1 maximal antichains of
C_{omega_1}. Its countable antichain enumerations use at most omega_1
initial Cohen coordinates S: conditions and their Hechler-bound names
have countable Cohen support. The family is therefore present in the
complete intermediate model W[b], where W=M[G_S]. Choose a disjoint
initial block J of size omega_1. The canonical comparison

    C_S*H_full -> C_{S union J}*H_full -> C_lambda*H_full

consists of complete embeddings retaining b, by old Hechler antichain
preservation. The hypothesized quotient supplies a C_{omega_1}-generic
over W[b] in the middle model. It meets the named family and remains a
witness in the full extension. This is a sufficient reduction, not a
proof of its quotient hypothesis or an equivalence with FA_C preservation.

For a coordinatewise candidate coding, Lemma 5 means that the next
required proof is a countably infinite joint-genericity theorem for
one uniform family of outputs. Theorem 4 does not provide it. One proposed
modification gives each independent input a natural-number starting
marker and ignores branch levels below that marker. No joint-genericity
theorem for that modification is established here. In particular the
proof must control new input coordinates touched when Hechler-bound
names are decided.

Theorem 3 rules out replacing the uncountable initial block by a sweet
core built from countably many initial Cohen coordinates, even when
that core supplies an omega_1-family with the finite genericity property.
The large-block quotient
hypothesis, preservation of FA_C through the intended stages, and the
control of new endpoints over earlier parameter bases remain open.
