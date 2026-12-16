# Ground evaluations for the old Hechler quotient

1 November 2026. New proof, with author verification only. No independent
review or formal verification. The full Shelah repair remains open.

This note concerns the specified complete old-Hechler factor in a Cohen
preextension followed by full ordinary Hechler forcing. It proves an exact
Boolean projection formula and, under an explicit ground-model hypothesis,
precaliber omega_1 for its quotient. It does not prove the unconditional
Knaster statement.

## The specified embedding

Work in a ground model M of ZFC. Let

    C_I = Fn(I,2,<omega),
    B = RO(C_I * H_full),
    A = RO(H^M).

The set I is arbitrary. Replacing I by kappa times omega gives the usual
presentation of kappa Cohen reals. The embedding A <= B keeps the terminal
Hechler real b unchanged. Bounds in H_full are taken from the entire
C_I-extension; bounds in the dense presentation H^M of A belong to M.

Use unrestricted Hechler stems. A condition is (s,h), with s in omega^{<omega}
and h in omega^omega. A stronger condition extends the stem, increases the
bound, and obeys the old bound at newly appended stem positions. Values of a
bound below its own stem do not affect its separative Boolean value.

The specified embedding is complete. For clarity, an old maximal antichain
of H^M is countable. The existence of a Hechler condition incompatible with
all its members is analytic in its old real code, since Hechler
incompatibility is arithmetic. Analytic existence is absolute between M
and its Cohen extension. Thus the old antichain remains predense in the
full Hechler forcing there. This proves completeness of the embedding
in the two-step iteration. It does not assert that all antichains of the
fixed set H^M that are new in the Cohen extension are predense.

Write pi for the complete Boolean projection from B to A. Identify forcing
conditions with their positive Boolean values. A dense presentation of B
consists of triples

    q = (p,t,f_dot),

where p belongs to C_I, t is a fixed finite Hechler stem, and f_dot is a
global nice C_I-name for a member of omega^omega.

For each n choose a maximal antichain deciding f_dot(n). Let U_f be the
intersection, over n, of the unions of its deciding cylinders in 2^I.
It is a ground-coded dense G_delta set. For x in U_f there is a unique
evaluation f(x) in omega^omega. Each coordinate of this evaluation is
locally constant on U_f. Every such name and set uses countably many
coordinates of I. A ground point x gives f(x) in M.

If p forces a statement about finitely many values of f_dot, the statement
holds for every x in [p] intersect U_f. This follows directly by taking a
finite common refinement of the deciding cylinders. No genericity of x
over M is asserted or needed.

## The projection formula

For q=(p,t,f_dot), the following join is calculated in the old complete
algebra A, in M:

    pi(q) = sup { (t,f(x)) : x in M intersect [p] intersect U_f }.       (1)

First fix one of the displayed x. Every old Hechler condition r=(s,g)
stronger than (t,f(x)) is compatible in B with q. Choose a finite Cohen
condition p_x extending p, satisfied by x, which decides f_dot on the
finite interval from |t| through |s|-1 according to f(x). Then

    (p_x,s,max(g,f_dot))

is a common extension. Hence (t,f(x)) <= pi(q).

For the reverse inequality, take an old Hechler r=(s,g) below pi(q).
Its image in B is compatible with q. Normalize a common extension to
(p',v,k_dot), with p' extending p. Then v extends both s and t, obeys g
at the positions from |s| through |v|-1, and p' forces

    f_dot(n) <= v(n) for |t| <= n < |v|.

Choose a ground x in [p'] intersect U_f. Such a point exists: only
countably many coordinates occur in the relevant antichains, and their
dense open cylinders can be met by a countable construction in M. The old
Hechler condition

    (v,max(g,f(x)))

is stronger than r and than (t,f(x)). Thus the right side of (1) is dense
below pi(q), proving equality.

There is an exact finite-family version. For q_i=(p_i,t_i,f_i_dot), i<m,
put U = intersection_{i<m} U_{f_i}. Then

    pi(inf_{i<m} q_i)
      = sup { inf_{i<m} (t_i,f_i(x)) :
                  x in M intersect U intersect intersection_{i<m}[p_i] }.  (2)

A zero meet on the right is allowed. To prove its lower bound, take an
old Hechler condition below all the evaluated conditions. Finitely many
deciding cylinders around x make it compatible in B with all q_i at
once. For the upper bound, normalize a common B-extension of all q_i
and an old condition below their projected meet. Choose x in its Cohen
cylinder and in U, and increase its old bound by the finite maximum of
the f_i(x). This is exactly the preceding density argument, with finitely
many names. If the original finite meet is zero, the lower-bound argument
already makes the right side zero.

Let G_A be M-generic and let b be its Hechler real. A ground Hechler
condition (t,h) belongs to G_A exactly when

    t is an initial segment of b, and
    h(n) <= b(n) for every n >= |t|.                              (3)

For the reverse direction in this familiar filter characterization, a
condition satisfying (3) is compatible with every member of G_A. The
generic filter meets the dense set of conditions below it or incompatible
with it, so must contain it.

For a ground q define, in M[b],

    E_b(q) = { x in M intersect [p] intersect U_f :
                  t is an initial segment of b and
                  f(x)(n) <= b(n) for every n >= |t| }.

Equations (1)--(3) give

    q survives in B/G_A                  iff E_b(q) is nonempty;
    q_0,...,q_{m-1} are compatible there  iff intersection_{i<m} E_b(q_i)
                                               is nonempty.       (4)

The generic filter meets a ground join precisely when it contains a
member of a ground family whose join it is. One proves this using a
maximal antichain refining that family. This is the justification for
passing from (2) to the existential assertion in (4); arbitrary
completeness of the generic ultrafilter is not being assumed.

The witness in (4) can depend on the finite family. Equation (4) does
not provide a common point for an arbitrary centered family or a
countable centered cover of the quotient.

## A generic-selection fact

We will use the following elementary ccc fact twice. Suppose P is ccc,
r belongs to P, and (r_alpha:alpha<omega_1) is a ground family of
conditions below r. Some strengthening of r forces that

    {alpha : r_alpha belongs to G_P}

is uncountable. Otherwise r would force this set countable. The ccc
would bound it in one ground countable ordinal, contradicting the fact
that every r_alpha forces its own index into the set. The same fact
holds for any ground uncountable subset of omega_1 as index set.

## A conditional precaliber theorem

Assume M satisfies MA_{omega_1}(C_{omega_1}), by which we mean that
every family of at most omega_1 dense subsets of Fn(omega_1,2,<omega)
has a filter meeting them. Then

    A forces B/G_A has precaliber omega_1, for every ground set I.   (5)

Here precaliber omega_1 means that every family of omega_1 positive
conditions has an uncountable subfamily every finite subset of which
has a common extension. In particular (5) implies Knaster.

It suffices to prove the assertion below any old Hechler condition r_0
for any A-name for a sequence (a_alpha:alpha<omega_1) of positive
quotient conditions. By the dense presentation of the quotient, for
each alpha choose r_alpha <= r_0 and a ground normalized
q_alpha=(p_alpha,t_alpha,f_alpha_dot) such that r_alpha forces
q_alpha to survive and to strengthen a_alpha. In particular
r_alpha <= pi(q_alpha).

Normalize a B-common extension of r_alpha and q_alpha. This gives a
finite Cohen p'_alpha extending p_alpha and a finite Hechler stem
s_alpha extending the stem of r_alpha and t_alpha, such that p'_alpha
forces

    f_alpha_dot(n) <= s_alpha(n) for |t_alpha| <= n < |s_alpha|.     (6)

Let g_alpha be the bound of r_alpha. The stem s_alpha obeys g_alpha
at its new positions. Thin to a ground uncountable index set J on
which s_alpha=s and t_alpha=t are fixed. No assertion about the
supports of the full names f_alpha_dot is used in this thinning.

There is a ground x in 2^I such that

    x belongs to every U_{f_alpha}, alpha in J,
    J_x = {alpha in J : x extends p'_alpha} is uncountable.        (7)

To see this, let S be the union of the supports of those names and
the p'_alpha. It has size at most omega_1. Apply the generic-selection
fact to C_S and the family (p'_alpha:alpha in J). Some p_* forces
uncountably many of these conditions into the Cohen filter. Below
p_*, the set of conditions extending some p'_alpha with alpha>beta
is dense for each beta<omega_1. Include these omega_1 dense sets,
as well as the countably many deciding dense sets for each
f_alpha_dot, in an application of the stated forcing axiom to
C_S below p_*.

The axiom for C_{omega_1} implies this version: use the complete
coordinate embedding for S, restrict below p_*, and pull the dense
sets back to that cone. If S is finite the assertion is immediate.
Extend the union of the resulting filter to a total x on I. This
proves (7), including all required evaluations.

For alpha in J_x define the old Hechler condition

    e_alpha = (s,max(g_alpha,f_alpha(x))).                        (8)

It strengthens r_alpha. It also strengthens (t,f_alpha(x)), by (6)
and (7). Apply the generic-selection fact in H^M to (8). A condition
below r_0 forces uncountably many e_alpha into G_A.

In such a generic extension, their associated q_alpha all have the
same witness x in E_b(q_alpha). Equation (4) shows that they are
centered in B/G_A. They strengthen the corresponding a_alpha, so
the latter form a centered family too. Since the argument works
below every starting condition, it proves (5).

This proof does not invoke a general preservation of the forcing
axiom by Hechler forcing. The axiom is used only in M to select x.

## The countable Cohen case

If I is countable, the weaker ground hypothesis

    cov(M_meager) > omega_1                                      (9)

suffices for the same conclusion. The notation in (9) denotes the
covering number of the meager ideal, not the ground model M.

Indeed, after fixing s and t above, thin J once more so that the
finite Cohen condition p'_alpha is a fixed p'. There are only
countably many such conditions. The complements of the U_{f_alpha}
are meager. Hypothesis (9) supplies a ground x in [p'] lying in
every U_{f_alpha}, alpha in J. A nonempty open Cohen cylinder is
homeomorphic to Cantor space after discarding its fixed coordinates.
Now (8) and the Hechler generic-selection argument finish the proof.
Finite I is atomic and needs no covering-number hypothesis.

## Under CH one common ground evaluation need not exist

The simultaneous selection used above has a concrete limitation. Suppose
M satisfies CH and I=omega. Enumerate all of (2^omega)^M without
repetitions as (x_alpha:alpha<omega_1). For each nonzero countable alpha,
choose e_alpha:omega->alpha which takes every value infinitely often.
Define the Cohen name

    f_alpha(c)(n) = min { k : c(k) differs from x_{e_alpha(n)}(k) }.

For alpha=0 use the constant zero function. The natural deciding
antichains give

    U_{f_alpha} = 2^omega minus {x_beta:beta<alpha}.

In particular h_alpha=f_alpha(x_alpha) belongs to M. In M[b] choose
N_alpha so that b(n)>=h_alpha(n) whenever n>=N_alpha, and put

    q_alpha = (empty, b restricted to N_alpha, f_alpha_dot).

Each q_alpha is a ground condition, although the choice of its finite
stem depends on b. It survives in B/G_A, since x_alpha belongs to
E_b(q_alpha). But a fixed ground x_delta belongs to E_b(q_alpha) only
if alpha<=delta. Thus no ground evaluation point witnesses even an
uncountable subfamily of these conditions.

This is not merely repetition of one quotient condition with different
reader codes. Work in M[b], and thin to an uncountable J on which
N_alpha=N is fixed. For alpha<beta in J, choose n>=N with
e_beta(n)=alpha. The function f_alpha is defined and coordinatewise
continuous at x_alpha. Choose a finite Cohen cylinder p around x_alpha
which decides f_alpha through n according to h_alpha and forces
f_beta(n)>b(n). The latter requirement just asks for agreement with
x_alpha through position b(n). All these finite objects belong to M.

The ground B-condition

    q' = (p, b restricted to n+1, f_alpha_dot)

is below q_alpha: every newly appended stem value obeys h_alpha.
It is incompatible with q_beta because its terminal value at n
is below f_beta(n). It nevertheless survives the quotient, as
x_alpha belongs to E_b(q'). Thus q_alpha is not below q_beta even
in B/G_A. The family indexed by J consists of distinct positive
quotient conditions.

This example rules out an unconditional argument that first thins
to one common ground evaluation point. It does not prove failure
of Knaster or precaliber: finite compatible families can have
different evaluation witnesses, as (4) explicitly allows.

## What this establishes for the repair

The retained mixed-single-Cohen theorem factors over a specified
Cohen algebra. The factor A in this note is instead the whole old
Hechler algebra. The two quotient questions are different. The old
terminal-gap counterexample needs a dominating preextension and
does not decide this Cohen-preextension case.

Equations (1) and (2) give a direct way to analyze arbitrary bounds
in the actual quotient, with no replacement of full Hechler by a
fixed old forcing. Under the displayed ground hypotheses, (5)
settles that quotient positively, with precaliber omega_1.

The unrestricted Knaster claim is still open here. The proof uses
an omega_1-sized simultaneous selection in (7), or (9) in the
countable case. Ordinary countable Baire category does not justify
either step without its hypothesis. We have not shown that the
repair's evolving parameter models satisfy these hypotheses, or
that the hypotheses persist through the full Hechler and
homogeneity stages. Thus (5) is not yet an iteration theorem or a
completion of the consistency argument.

For comparison, the published arbitrary-base sweet amalgamation
theorem gives ccc finite powers of an appropriate sweet quotient.
It does not supply Knaster. See Roslanowski and Shelah,
[*Sweet & sour and other flavours of ccc forcing notions*,
Theorem 4.1.5](https://shelah.logic.at/files/95909/672.pdf), printed
page 641. The existing file `bounded_full_parity_residual_finite_powers.md`
records quotients whose finite powers are ccc but which are nowhere
Knaster under its scale hypothesis.

## Related retained sources

These sources locate the result within the project. The projection
and conditional precaliber proofs above are given directly.

* `outputs/cohen_block_mixed_quotients_2026-10-17.md` proves the
  different universal single-Cohen-factor theorem for B.
* `work/nondominating_preextensions_preserve_terminal_gap.md` shows
  why the retained canonical gap obstruction does not furnish a
  counterexample to the quotient analyzed here.
* `outputs/atomic_local_homogeneity_progress_2026-11-01.md` states
  the still-missing preservation over earlier parameter bases.
