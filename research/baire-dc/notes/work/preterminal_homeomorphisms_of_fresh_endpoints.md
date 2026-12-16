# Preterminal homeomorphisms of fresh-branch endpoints

2 November 2026. New author derivation. No independent review or formal
verification. Arbitrary relative Cohen endpoints and the full consistency
repair remain unresolved.

The full fresh-branch quotient theorem extends to homeomorphisms whose
codes belong to the preterminal extension. In particular it permits
XOR with an arbitrary preterminal binary real, including the real which
generates the preterminal forcing.

All orders put stronger conditions below weaker ones. Fix an injection
e:2^{<omega}->omega and a labeling v:omega->2 with both fibers infinite.
For x in 2^omega put

    A_x={e(x restricted to n):n<omega}.

For a Hechler real d, let tau_x(d) list, in position order, the labels
v(n) of visits d(k)=e(x restricted to n). This is the binary version of
the retained fresh-branch output. Both labels occur at arbitrarily
large values in A_x, so any finite binary continuation can be appended
above finitely many Hechler lower bounds.

## 1. Freshness survives a preterminal homeomorphism

**Lemma 1.** Let M subset N be transitive ZFC models, let
x in (2^omega)^N be new over M, and let H be a homeomorphism of Cantor
space coded in N. If d is full Hechler generic over N, then

    c=H(tau_x(d))

is Cohen over M[d]. The same assertion holds below every full Hechler
condition of N. H need not belong to M.

**Proof.** Use the old finite-partial-stem rank and fresh-branch avoidance
lemma from
[the fresh-branch audit](independent_bounding_audit.md).
Their conclusion is that, for any old dense Hechler set and any current
full condition in N, one can reach an old stem in that dense set while
adding no A_x visits. The old bound at the reached condition can then
be merged with the current full bound.

Fix in M an old-Hechler name D for a dense open subset of 2^{<omega}.
For each finite binary word t, the following old Hechler set is dense:

    E_t={p: p forces u in D for some finite u extending t}.

Start with a full N-condition (s,f), and let sigma be the finite binary
word already read from the A_x visits in s. The set H[[sigma]] is a
nonempty open set. Choose a finite t with

    [t] subset H[[sigma]].                                (1)

Although H and x can be new over M, t is a finite binary word and
therefore belongs to M. Apply the old E_t rank and the avoidance lemma.
We reach an old condition (s',g) in E_t without adding any A_x visits.
Let u extend t be the word it forces into D. Merge g and f.

There is a finite extension sigma' of sigma such that

    H[[sigma']] subset [u].                               (2)

Indeed (1) gives a point of [sigma] whose image lies in [u], and
continuity of H gives (2) after taking a sufficiently long prefix of
that point. Append A_x visits whose labels spell sigma' beyond sigma,
choosing every appended value above the merged lower bound. The new
condition forces c to extend u and u to belong to D.

Such extensions are dense below every starting condition. This proves
that c meets each dense open set in M[d]. As in the retained proof,
names which are forced dense only on an old cone are totalized by
using the full binary tree off that cone. The lemma follows.

The rank input is the ordinary-Hechler version of the main rank lemma
in [Brendle--Judah--Shelah, Combinatorial properties of Hechler forcing](https://arxiv.org/pdf/math/9211202),
as checked in the linked audit. The new step here is choosing t inside
H[[sigma]] before doing the old rank descent. No continuity or
genericity claim for H relative to M is needed.

## 2. Evaluating homeomorphism codes on branch filters

A Cantor-space homeomorphism and its inverse have codes consisting of
countably many finite tables. One may choose integers k_n and tables

    F_n:2^(k_n)->2^n

which read the first n output bits, and analogous tables G_n for the
inverse. The integers can be chosen increasing and at least n.
Coherence of these tables, and the equations that their two resulting
maps compose to the identity, are countable collections of finite
tests on the code. Each individual test asks for only finitely many
code entries, even when an entry specifies a further table index.

Suppose an R-name is forced to be such a code. A filter on the fixed
R which meets all its coordinate-deciding antichains evaluates it to
a valid homeomorphism code. Any failed finite test would involve
finitely many selected values. Directedness would put these decisions
under one R-condition, contradicting the forced validity of the code.
The same argument applies to the inverse tables.

Consequently the branch filters H_z obtained from Split(R) in the
retained construction give homeomorphisms h_z, including for new
branches z in outer models. Every finite code entry varies continuously
with z. This observation uses finite certificates for Cantor-space
homeomorphisms; it makes no assertion about arbitrary Borel codes.

## 3. The extended full quotient theorem

Work in W. Let R have ccc finite powers and suppose

    coneFA_omega1(Split(R)).                              (3)

Let dot x be forced by R to be a new binary real over W, and let dot h
be any R-name for a Cantor-space homeomorphism. Put

    B=RO(R*H_d^full),
    A=RO(H^W),
    c=dot h(tau_(dot x)(d)),
    F=<A,c>_B.

**Theorem 2.** F forces that B/G_F has precaliber omega_1.

Lemma 1 gives the relative Cohen property needed to identify F/A.
As with the untransformed output, its raw binary name can have a
proper regular-open support. Rectangles are always chosen inside
that support. No full-support assumption on the raw name is added.

**Proof.** We give the changes to
[the full branching quotient proof](branching_forcing_criterion_for_fresh_endpoints.md),
and spell out why its two selection steps still apply.

Suppose an F-condition forces a bad omega_1-family of positive quotient
conditions. Normalize that starting condition to a rectangle

    r_0=a_0 meet [t_0 initial in c]

inside the raw Cohen support. For each alpha choose a deciding
rectangle r_alpha=a_alpha meet [t_alpha initial in c] below r_0 and a
ground B-condition q_alpha which it forces below the named member.
Strengthen q_alpha meet r_alpha to

    e_alpha=(p_alpha,s_alpha,dot f_alpha).

Include the old Hechler bound of a_alpha in f_alpha and extend its
stem. Refine further so that p_alpha decides a finite table for the
first |t_alpha| bits of dot h. Extend the terminal stem through enough
A_(dot x) visits to supply that table's input, deciding the finitely
many relevant x-bits in p_alpha. Thus the finite table and those stem
visits already force the output prefix t_alpha. This normalization is
possible by continuity of the homeomorphism at the actual input.

Thin the uncountable family so that s_alpha=s and t_alpha=t. Apply
(3) exactly as in the retained proof, now also meeting the countably
many antichains for the homeomorphism and inverse codes. Obtain
branch filters H_z, continuous evaluations X(z) of x and f_alpha(z)
of the bounds, and an uncountable J in W such that

    p_alpha in H_z for all alpha in J and all z.           (4)

The separating requirements make X injective. Section 2 gives valid
homeomorphisms h_z. All the finite prefix assertions built into
e_alpha hold for these evaluations. Hence s already makes
h_z(tau_(X(z))(d)) extend t on every branch whenever d extends s.

Compactness gives old functions g_alpha uniformly bounding f_alpha(z)
for every z. Enlarge them by the relevant old Hechler bounds. The old
conditions b_alpha=(s,g_alpha) strengthen a_alpha. Ccc of A gives an
old condition a_* forcing

    I={alpha in J:b_alpha in G_A} uncountable.             (5)

Now take an auxiliary Cohen branch z over W and then a full Hechler
d over W[z] below a_*. The real X(z) is new over W, since X is a
ground continuous injection on compact Cantor space. The homeomorphism
h_z is coded in W[z]. Lemma 1 gives

    c*=h_z(tau_(X(z))(d)) Cohen over W[d].

The fixed output prefix t and old condition a_0 put this generic pair
inside the original support and below r_0. It therefore induces an
F-generic extension of W below the alleged counterexample condition.

We check finite compatibility in that extension. The selected filter
H_z contains the p_alpha for alpha in I, and its evaluated bounds
are bounded by d past s. Suppose a finite meet of the e_alpha were
killed in B/G_F. Choose a rectangle

    a meet [u initial in c*] in G_F

disjoint from that meet. Continuity of h_z gives an initial segment
sigma of tau_(X(z))(d) whose entire h_z-image lies in [u]. A finite
table of h_z certifies this inclusion. Extend a prefix of d far enough
to include all the finite conditions' stems and enough visits to
spell sigma.

One member of H_z lies below all the p_alpha involved and the finitely
many antichain decisions for this homeomorphism table, the necessary
x-bits, and the bound values on the enlarged stem. Combining it with
that stem and the maximum of the old and named bounds gives an actual
ground B-condition. It extends the finite family and the rectangle,
and forces the output to extend u. This is a contradiction.

Thus every finite subfamily indexed by I is compatible in B/G_F.
The set I belongs to W[d] by (5), not merely to the auxiliary branch
extension. Also r_alpha belongs to G_F for alpha in I. The original
named family has an uncountable centered subfamily in W[d,c*],
contradicting r_0. This proves the theorem.

**Corollary 3.** Under the hypotheses of Theorem 2, for any R-name y
for a binary real the endpoint

    c=tau_x(d) XOR y                                     (6)

has a precaliber-omega_1 full quotient over <A,c>.

Use the preterminal homeomorphism h(w)=w XOR y. The case where y
codes all of the R-generic information is allowed. Neither independence
of x and y nor genericity of y is required.

## 4. What this does not prove

The homeomorphism code must be present before the full Hechler step.
A transformation depending on d can encode additional information and
is outside this argument. More generally, an arbitrary B-name for a
relative Cohen real has not been represented in the displayed form.

The hypotheses on the actual unused-vertex product are supplied by the
same wide branching reservoir as in the retained theorem. The new
[sweetness theorem for that reservoir](sweetness_of_branching_amalgams.md)
continues to apply. These facts extend the class of controlled
endpoints; they do not replace the universal endpoint obligation.
