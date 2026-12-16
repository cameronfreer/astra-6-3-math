# Terminal Hechler gaps from an unbounded scale

1 November 2026. Author derivation only. No independent review or formal
verification of this note. The full repair of Shelah's result remains open.

The terminal-gap construction needs an unbounded omega_1-scale, not a
dominating one. Thus $\mathfrak b=\omega_1$ suffices where the earlier
argument assumed $\mathfrak d=\omega_1$. A preextension that bounds the selected scale makes the
old-terminal Hechler quotient nowhere Knaster. This gives a three-step
Hechler example over every ZFC ground and removes CH from the relative
Cohen counterexample over a suitable sweet parameter base.

All forcing assertions below are over ZFC models. Stronger conditions
are smaller. A gap has no interpolator even for the weak eventual
inequalities. Its displayed sides will in fact be strictly separated.
The conclusions are deductions in this project, with no claim of
publication priority.

## 1. Retained inputs and the specified terminal real

Ordinary Hechler forcing H has conditions (s,h), where s is a finite
sequence of natural numbers and h is a function on omega. Extensions
lengthen s, increase h, and obey the old h at newly appended positions.
Nondecreasing Hechler forcing D_nd additionally requires a nondecreasing
stem. Bounds impose no restriction on entries already in the stem.

For an ordinary H-generic b over N, put

    d(n) = min { b(k) : k >= n }.

Palumbo's Theorem 4 identifies this particular d as D_nd-generic over N
and N[b] as a Cohen extension of N[d]. His Theorem 3 says that a real y
in N[d] dominating N has nondecreasing unbounded z0,z1 in N such that

    z0 composed with d composed with z1 <=* y.             (1)

See [Unbounded and dominating reals in Hechler extensions](https://arxiv.org/pdf/1201.2932).
The representation is used only for d, never directly for ordinary b.

We also use the following retained monotone lemma.

**Monotone lemma.** If U is an unbounded family in N and y in N[d] is
nondecreasing and eventually bounds every member of U, then y dominates
every function in N.

The lemma and its proof are in
[the preservation note](nondominating_preextensions_preserve_terminal_gap.md),
SHA-256 `3C0FA919265CB896D12EDD3EA96B7F315BF272FB22F0FEB9CDB772982ABF5CF3`.
Its [internal audit](audit_nondominating_preextensions_preserve_terminal_gap.md)
has SHA-256 `14D27A2D02683F6C40C8C80089F92159E114AD874DE49685FDC7CD5EE5788EE1`.
That audit is of the retained lemma and note, not of the present extension.

For clarity, the additional ingredient in that lemma is monotonicity.
Below a cone forcing nondomination, the bad-stem argument gives a ground
g such that every ground f not <=* g is forced not <=* y. To obtain g,
a favored upper bound for y(n), at n >= k, is also an upper bound for
y(k). One diagonalizes the resulting functions over the countably many
bad stems. An unbounded U supplies an f escaping g, a contradiction.
The proof handles legal stem extensions and does not identify favoring
with a decision made without lengthening the stem.

## 2. The scale and the gap

Suppose F=(f_xi : xi < omega_1) belongs to N, each f_xi is strictly
increasing, F is unbounded in (omega^omega,<=*) in N, and

    f_xi(n+1) < f_eta(n) eventually whenever xi < eta.      (2)

Such an F exists whenever N satisfies $\mathfrak b=\omega_1$. Start with an unbounded
family of that size. At each countable stage choose a strictly increasing
eventual majorant of its next member and of every shifted previous
function plus one.
The resulting family remains unbounded. Strictly increasing functions
from omega to omega are at least the identity.

For a strictly increasing f define

    ell_f(k) = min { n : k <= f(n) },
    rho_f(t) = max ( { m : f(m) <= t } union {0} ),
    u_f(k)   = rho_f(d(ell_f(k))),
    u_xi    = u_(f_xi).

The convention for rho_f below f(0) affects only initial values. Every
use of an inverse identity below is at sufficiently large arguments.

Each u_f is nondecreasing, unbounded, and dominates every N-function.
Indeed, for a nondecreasing g in N, d eventually dominates
n |-> f(g(f(n))). For n=ell_f(k), monotonicity and k<=f(n) give

    f(g(k)) <= f(g(f(n))) <= d(n),

so g(k)<=u_f(k) eventually. Any function has a nondecreasing majorant.
Applying this also to g+1 gives strict eventual domination.

For xi<eta, (2) gives ell_(f_eta)(k)<=ell_(f_xi)(k) eventually. It
also gives rho_(f_eta)(t)<rho_(f_xi)(t) for all sufficiently large t:
if r=rho_(f_eta)(t), then f_xi(r+1)<f_eta(r)<=t once r is large.
Consequently

    f_xi <* f_eta <* u_eta <* u_xi.                        (3)

This proves that the displayed pair of sequences is a pregap.

## 3. A density calculation

Fix f,z0,z1 in N, with z0,z1 nondecreasing and unbounded, and suppose

    X = { n : z1(f(n)) > n }

is infinite. Nondecreasing Hechler forcing over N forces

    z0(d(z1(f(n)))) > d(n) for infinitely many n in X.    (4)

To prove this, take any condition (s,h) and cutoff K. Choose n in X
with n>=K and n>=length(s); set m=z1(f(n))>n. Extend the stem legally
through n and call the value there v. Continue legally through m,
choosing the value w at m so large that z0(w)>v. This is possible
because z0 is unbounded. There are only finitely many bound and
monotonicity requirements before and at m. The condition with this
new stem and old bound h forces the required inequality at n.

These extensions are dense for each K. The calculation holds for
every such ground triple, including triples chosen from N after
examining a generic extension.

## 4. No interpolator

First work in N[d]. Suppose x interpolates (3), and let y be its
running maximum. Then y still bounds every f_xi eventually and is
eventually bounded by every u_xi. For the latter assertion, u_xi is
nondecreasing and unbounded, so it eventually absorbs the finitely
many earlier exceptional values of x.

The monotone lemma applies to the unbounded family F. Thus y dominates
N, and (1) gives z0,z1 in N. Define the ground function

    v(n) = min { k : z1(k) > n }.

Since F is unbounded in N, some f=f_xi is not <=* v. Therefore
X={n:z1(f(n))>n} is infinite.

On the other hand, y<=*u_f and ell_f(f(n))=n give

    f(y(f(n))) <= d(n) eventually.                        (5)

Here d(n)>=f(0) eventually, so the inverse convention causes no
exception to the conclusion. Since f is at least the identity,
(1) and (5) imply

    z0(d(z1(f(n)))) <= y(f(n)) <= f(y(f(n))) <= d(n)

eventually, contradicting (4). Thus (3) is a gap in N[d].

Knaster forcing preserves this kind of omega_1-gap. A direct proof is
short. For a purported filler name choose p_xi forcing its lower and
upper inequalities past a fixed integer K, after uncountable thinning.
An uncountable linked subfamily I makes f_xi(n)<=u_eta(n) for every
xi,eta in I and n>=K. The natural numbers f_xi(n), xi in I, have a
finite maximum at each such n because any fixed u_eta(n) bounds them.
Their pointwise maximum is a ground interpolator. The unboundedness
of I in omega_1 and (3) extend its eventual inequalities to all indices,
a contradiction.

The Cohen remainder from N[d] to N[b] is Knaster. Hence (3) remains
a gap in N[b]. No transfer of a dominating real out of a Cohen
extension, and no cofinality of F among all N-functions, is needed.

This proves the following slightly relative form as well: if M is a
submodel of N with the same omega_1, F belongs to M and satisfies (2),
and F is still unbounded in N, the F-gap defined using an ordinary
Hechler real over N is unfilled in N[b].

## 5. A preextension bounding the scale fills the gap

Now let the ground be W, with F unbounded and satisfying (2) in W.
Let R be ccc in W and force that F has an eventual bound. Put

    B = RO(R*H_full),
    E = RO(H^W),

where E is the specified old-terminal factor, with the same terminal
real b as B. H_full is computed in the entire R-extension. The
old/full inclusion is complete. This follows from the absoluteness
of predensity for a ground countable Hechler maximal antichain, or
from the retained old-terminal embedding theorem.

In W[R] choose a nondecreasing a with f_xi<*a for every xi. If a0 is
an eventual bound, 1+max_{k<=n}a0(k) works. Full terminal Hechler
forcing makes b dominate, for every xi, the nondecreasing function

    n |-> f_xi(a(f_xi(n))+1).

If a nondecreasing function is eventually below b, it is eventually
below its tail minimum d. At n=ell_(f_xi)(k) we therefore get

    f_xi(a(k)+1) <= f_xi(a(f_xi(n))+1) <= d(n)

eventually. Thus a(k)+1<=u_xi(k) eventually. In the full B-extension,

    f_xi <* a <* u_xi for every xi.                       (6)

The gap is unfilled in W[b] by Section 4, while the top condition of
B forces (6). Every nonzero quotient cone therefore fills it.
The preservation argument in Section 4 proves

    E forces B/E is nowhere Knaster.                     (7)

Only a bound for F was required from R. In particular, if W satisfies
$\mathfrak b=\omega_1$, then any ccc R adding a real dominating all W-functions
satisfies the hypothesis. The two-step full Hechler iteration is an
instance, with R=H.

## 6. An example over every ZFC ground

Brendle, Judah and Shelah prove that one Hechler extension has
non(M)=omega_1 in Theorem 2.5 of
[Combinatorial properties of Hechler forcing](https://arxiv.org/pdf/math/9211202).
Their introduction and Section 1 explain the ordinary-Hechler version.
It follows that $\mathfrak b=\omega_1$ there. For completeness,
$\mathfrak b\leq\operatorname{non}(\mathcal M)$ because
every eventually bounded family in Baire space is meager: it is
contained in the countable union of the closed nowhere dense sets
{x:forall n>=k, x(n)<=g(n)}. The argument transfers between the usual
presentations of the meager ideal.

Start over arbitrary M and take three full steps

    B3 = RO(H_c * H_a * H_b).

In N=M[c], $\mathfrak b=\omega_1$. Applying (7) there gives, for the natural complete
subalgebra

    E3 = RO(H_c * H_b^{M[c]}),

the assertion

    E3 forces B3/E3 is nowhere Knaster.                   (8)

This is the specified fragment retaining the first and third generic
reals and skipping the middle coordinate. There is no CH, MA, or
assumption on cardinal invariants in the original ground M.

## 7. Relative Cohen endpoints and canonical terminal cores

The same example gives a relative single-Cohen counterexample over a
classically sweet parameter base. Set h(n)=floor(b(n)/2) and
z(n)=b(n) mod 2. The exact Hechler splitting over N=M[c] gives

    A3 = RO(H_c * H_h^{M[c]}) <=_c E3 <=_c B3,
    A3 forces E3/A3 is single-Cohen forcing, with generic z.

The splitting preserves the named real coordinates. Both A3 and E3
are full two-step Hechler algebras over M and are classically sweet.
For the sweetness input, Proposition 4.1.6(1) of Roslanowski and
Shelah's [Sweet & sour and other flavours of ccc forcing notions](https://shelah.logic.at/files/95909/672.pdf)
states that composing a sweet forcing with full Hechler preserves
sweetness.
Over the entire preterminal model M[c][a], h is also full Hechler.
The F-gap built from h is unfilled in M[c][h] and filled by B3.
Consequently every complete D with

    A3 <=_c D <=_c B3 and A3 forcing D/A3 Knaster

satisfies D forcing B3/D nowhere Knaster. This includes D=E3.

The same construction occurs in the actual ambient algebra

    B = RO(P_omega1 * H_b^full).

Use P_1 for the common first step and set

    A = RO(P_1 * H_h^{M[P_1]}),
    E = RO(P_1 * H_b^{M[P_1]}).

The remaining initial iteration adds a dominator over M[P_1], so the
preceding conclusions hold for A<=_c E<=_c B as well. In particular,
A forces E/A is single-Cohen and E forces B/E nowhere Knaster.
This removes the CH hypothesis from the existence of such a relative
Cohen counterexample in the original ambient algebra. It changes
the specified parameter base to include a common first Hechler step.

More generally, for every nonzero countable successor alpha, the
canonical terminal core

    T_alpha = RO(P_alpha * H_b^{M[P_alpha]})

forces B/T_alpha nowhere Knaster. Its preterminal model is a full
Hechler extension, hence has $\mathfrak b=\omega_1$, and the remaining initial
iteration adds a dominator over that model. This note makes no new
claim about alpha=0 or about limit alpha without an appropriate
unbounded scale hypothesis.

## 8. What this establishes for the repair

The obstruction is now an actual non-Knaster quotient theorem at
these successor terminal cores. It is stronger than observing that
the sufficient forcing-axiom criterion fails there. An initial
forcing-axiom preparation cannot prevent (8), since its common first
full Hechler step supplies $\mathfrak b=\omega_1$ again.

The positive theorem for absolute single-Cohen factors of
RO(P_omega1*H_full) is unaffected. The endpoints E above include a
Hechler parameter base and are not absolute single-Cohen algebras.
Nor does (8) refute local sweet capture: B3 itself is sweet, and an
arbitrary mixed sweet core in the larger ambient algebra might
already contain an interpolator.

There is a precise constraint on such a repair. If A<=_c S<=_c B and
S forces B/S Knaster, then S must already force the displayed A-gap
filled. Otherwise some S-cone and its Knaster quotient would both
preserve and fill an unfilled gap. Thus A forces S/A nowhere Knaster.
Enlarging A by a Knaster quotient, including any Cohen extension,
cannot produce the required S. Absolute sweetness of S alone does
not contradict this necessary condition on its quotient over A.

The next unresolved issue is a repeatable construction of admissible
parameter bases and mixed cores through the homogeneity steps.
No such construction or proof of the full consistency statement is
claimed here.

Additional retained sources are
the earlier terminal-gap note (not included),
[source identifier omitted],
and [parameter-base obstructions](parameter_base_gap_obstructions.md),
SHA-256 `E8D66F7093ED1007A6102775F179FB105F2E616F6DE888E472B43FDFA24F668F`.
They supply the earlier construction, complete-fragment conventions,
exact half/parity splitting, and the retained sweetness inputs.
