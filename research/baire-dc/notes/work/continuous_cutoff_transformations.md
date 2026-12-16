# Continuous transformations of arbitrary domination cutoffs

17 October 2026. Author-complete research proof, awaiting independent
review. This extends the displayed cutoff family without asserting
a dense form for arbitrary lower-bound names.

An old total continuous transformation of the cutoff tuple is allowed
provided its value at zero is a coordinatewise global minimum. The
transformation need not be monotone. Its zero-input continuity gives
finite exceptional target sets, possibly depending on the old generic.
Exact joint projection trees then supply old bounds for the quotient
comparison.

## Setting and theorem

Use the finite-support iteration of full Hechler forcing and put

    I=RO(P_omega1),       A=RO(P_delta),
    B=RO(P_omega1*H_b^full),
    T=RO(P_delta*H_b^old),

where delta is countable. Use the retained complete embedding T into B.
A lower bound constrains newly appended Hechler stem entries, not its
own existing stem.

Let C be a complete subalgebra of T such that

    C forces T/G_C is sigma-linked.                     (1)

In particular the retained single-Cohen quotient result supplies (1)
for the specified mixed Cohen factors. This source does not assert
(1) for every complete C.

Let J be a ground subset of (delta,omega1). For beta in J choose a
ground map e_beta:omega->[delta,beta), with repetitions permitted,
and arbitrary total P_(e_beta(j))-names H_beta,j for functions in
omega^omega. Let X_beta be the total P_beta-name defined by

    X_beta(j)=least N such that for every m>=N,
                 d_(e_beta(j))(m)>=H_beta,j(m).

The full Hechler real at each target eventually dominates its comparison
function, so every input cutoff is defined.

For each beta let Phi_beta be an A-name for a code of a total continuous
map from omega^omega to omega^omega. Its code is interpreted in the
later extensions. Put

    a_beta=Phi_beta(0),        F_beta=Phi_beta(X_beta).

Assume the code has the coordinatewise minimum property

    Phi_beta(x)(m)>=a_beta(m) for every x and every m.    (2)

This condition is imposed on the old code and holds for its later
interpretations. Old total continuous codes and (2) can equivalently
be read using their usual absolute neighborhood-code properties.

Define

    p_beta(beta)=(empty,F_beta),
    q_beta=(p_beta,empty,d_beta),
    E_beta=(1_A,empty,a_beta) in T.

There are no other explicit components of p_beta. All original marked
and terminal stems are empty.

**Theorem.** For every beta, pi_T(q_beta)=E_beta. Under (1), C forces
that the surviving members of {q_beta:beta in J} form a sigma-linked
family in B/G_C.

The comparisons H_beta,j may have arbitrary earlier dependence and
need not have old eventual bounds. The minimum condition (2) does
not require that Phi_beta preserve coordinatewise order.

## Finite moduli at the zero tuple

In the A-extension choose, for each beta and finite L, the least
natural number n_beta(L) such that

    x restricted to n_beta(L)=0
      implies Phi_beta(x) restricted to L
                 =a_beta restricted to L.               (3)

Continuity at zero gives such a number. These least numbers are
nondecreasing in L, and n_beta(0)=0. Thus

    D_beta(L)={j:j<n_beta(L)}

is an increasing family of finite A-named input sets. One could instead
use any increasing finite neighborhood sets with property (3).

Write

    S_beta(L)=J intersect {e_beta(j):j in D_beta(L)}.

This is an A-name for a finite subset of J intersect beta. For alpha<beta
in J let r(alpha,beta) be the least m such that alpha belongs to
S_beta(m+1), or infinity if there is no such m. Then

    {alpha in J intersect beta:r(alpha,beta)<L}=S_beta(L), (4)

and the sublevel sets of the rank are finite in the A-extension.
The ranks and these finite sets need not be ground constants.

## Exact individual projection

By (2), q_beta forces pointwise

    a_beta<=F_beta<=d_beta<=b.

Consequently pi_T(q_beta)<=E_beta.

Conversely, take a normalized positive old terminal test
w=(a,u,g)<=E_beta, and put L=length(u). Its old coefficient a forces
a_beta restricted to L<=u. Refine that coefficient to decide the
finite set D_beta(L) and the necessary finite baseline values. For
each j in the decided set put an empty-stem lower bound H_beta,j at
e_beta(j). Combine repeated targets by finite maxima.

All these coordinates lie in [delta,beta), so they do not alter the
old test and are different from beta. Their stems remain empty even
though the bounds are arbitrary earlier names. They force the tested
input cutoffs to zero, so (3) forces F_beta restricted to L=a_beta
restricted to L. Give beta stem u with bound F_beta. This legally
extends its original empty-stem component. Finally use terminal stem
u and bound max(g,d_beta).

This is a common actual extension of the refined old test and q_beta.
The same construction works below every nonzero refinement of w.
Every positive old test below E_beta therefore meets q_beta, proving

    pi_T(q_beta)=E_beta.                                 (5)

## Feasible joint prefixes

For alpha<beta let K_alpha,beta be the exact joint feasibility tree
of

    q_alpha meet q_beta
      =(p_alpha meet p_beta,empty,max(d_alpha,d_beta)).

The preterminal meet has A-projection one, since its two original
marked stems are empty. The independently reviewed theorem in
`arbitrary_name_projection_trees.md` therefore gives a nonempty
pruned upward-closed A-name tree and

    pi_T(q_alpha meet q_beta)
       =||b belongs to [K_alpha,beta]||_T.               (6)

Put c_alpha,beta=max(a_alpha,a_beta). For each finite L, A forces

    r(alpha,beta)>=L implies
       c_alpha,beta restricted to L belongs to K_alpha,beta.       (7)

To verify (7), work below any old coefficient forcing the rank
inequality. Refine it to decide the finite input sets D_alpha(L),
D_beta(L), and the two finite baseline prefixes. Impose all requested
comparison bounds at their targets with empty stems. No target is
alpha or beta. Targets queried for alpha are below alpha, and the
rank inequality excludes alpha from the targets queried for beta.

These bounds make all the needed cutoff inputs zero. Hence the two
transformed lower bounds equal their baseline prefixes through L.
Give both markers the decided stem c_alpha,beta restricted to L,
retaining their original bounds. Both extensions are legal. Auxiliary
targets keep empty stems throughout. A comparison at a target above
alpha may depend on d_alpha; no value decision for that comparison
is required, and its empty stem causes no conflict. The construction
thus gives the actual joint witness for (7).

In the A-extension choose a branch f_alpha,beta of K_alpha,beta
extending c_alpha,beta restricted to r when r is finite. When r is
infinity, use c_alpha,beta itself, which is a branch by (7). These
choices give total A-names and satisfy

    f_alpha,beta(m)=c_alpha,beta(m) whenever m<r(alpha,beta).       (8)

They are branches of the joint trees, not separate individual trees.

## Old diagonal bounds and proxies

Define in the A-extension

    h_beta(m)=max({a_beta(m)} union
                {f_alpha,beta(m):alpha in J intersect beta,
                                      r(alpha,beta)<=m}).        (9)

The second set is finite by (4), so (9) is a total A-name. No ground
bound on the size of that finite set is needed.

For each actual finite sequence s of length N put

    z_beta_s=||a_beta restricted to N<=s||_A,
    v_beta,s=(z_beta_s,s,h_beta) in T.                    (10)

Here the three entries of the condition in (10) are the coefficient
z_beta_s, the stem s, and the bound h_beta. A zero coefficient means
the zero Boolean value. Each proxy is below E_beta, since h_beta>=a_beta
and its coefficient supplies the baseline comparison on its own stem.
Moreover

    join_s v_beta,s=E_beta.                              (11)

For an old test below E_beta, its coefficient forces its own stem
above the baseline. The proxy using that stem is compatible with
the test by maximizing the old bounds. This proves predensity below
E_beta and hence (11).

To decide the finite exceptional set, refine each proxy by the old
Boolean values

    ||S_beta(N)=D||_A,        D in [J intersect beta]^<omega.       (12)

There are countably many possible D because beta is a countable
ordinal. Their join is one. These refinements of all proxies still
have join E_beta. They leave the stem s and bound h_beta unchanged.

Suppose two such refined proxies w_alpha,w_beta have the same stem
s of length N, and the coefficient of w_beta forces alpha not in
S_beta(N). Then

    w_alpha meet w_beta<=pi_T(q_alpha meet q_beta).       (13)

Indeed that coefficient forces r(alpha,beta)>=N. On the common stem,
both coefficients force s>=max(a_alpha,a_beta), which equals the
joint branch before r by (8). At positions m>=N with m<r, both proxy
bounds together dominate max(a_alpha,a_beta), and therefore dominate
f_alpha,beta(m). At positions m>=r when r is finite, (9) makes h_beta
dominate the branch. If r is infinity, the middle case covers every
position after the stem. The meet thus forces b>=f_alpha,beta
pointwise. Upward closure of the joint tree and (6) give (13).

All the comparisons in this paragraph are made under the selected old
coefficients. The ranks may still vary there; the three cases cover
each possible value. There is no step treating an A-named rank as an
already decided ground natural number.

## A countable linked cover

Work in V[G_C]. By (5), the surviving indices are exactly those with
pi_C(E_beta) in G_C. For each such beta, (11)-(12) and a ground maximal
antichain argument give a surviving refined proxy w_beta, with actual
stem s_beta, such that its coefficient decides

    S_beta(length(s_beta))=D_beta^*.

This selection uses Boolean predensity, not countable completeness
of the generic ultrafilter. The finite set D_beta^* consists of ground
indices below beta.

By (1), choose a countable linked cover of T/G_C and give each selected
proxy one cover label. Independently color the surviving indices in
increasing ordinal order by natural numbers, at beta avoiding the
colors of surviving indices in D_beta^*. Only finitely many colors
are excluded.

Label beta by its finite stem, its old quotient cover label, and its
finite-exception color. These form a countable set of labels. If
alpha<beta have the same label, their old proxies have the same stem
and a surviving meet in T/G_C. The color choice ensures alpha is not
in D_beta^*, so (13) applies. Projecting (13) further to C shows that
the actual pair q_alpha meet q_beta survives. Thus each label class
is linked, proving the theorem.

This argument uses a linked cover of T/G_C. It gives sigma-linkedness,
and does not assert centeredness or the same conclusion for arbitrary
complete C without assumption (1).

## The minimum hypothesis and its limit

Condition (2) admits total continuous maps which are not monotone.
For example

    Phi(x)(m)=x(0)+x(x(0)+m+1)

is total continuous, has zero as its minimum output, and reads its
second input position adaptively. Increasing x(0) can change that
position and decrease an output, so coordinatewise monotonicity is
not required by the theorem.

The zero baseline can fail to describe the whole individual projection
without (2). Take delta<=gamma<beta, let X(0) be the cutoff after which
d_gamma>=1, and define the total continuous map

    Phi(x)(0)=1 if x(0)=0, and Phi(x)(0)=0 otherwise;
    Phi(x)(m)=0 for m>0.

Its zero baseline is a(0)=1 and a(m)=0 for m>0. But the condition at
gamma with stem (0) and constant bound 1 forces X(0)=1, hence F=0.
It can be added over every old terminal test because gamma>=delta.
Extending the marked stem below that test's terminal stem then shows
pi_T(q)=1. In contrast, (empty,a) is the proper event b(0)>=1.

Thus baseline proxies can omit surviving conditions when the baseline
is not a global minimum. This example does not refute sigma-linkedness
for general continuous transformations; it refutes using (11) to
cover all their surviving conditions without another argument. The
unrestricted mixed quotient and the original consistency repair
remain open.
