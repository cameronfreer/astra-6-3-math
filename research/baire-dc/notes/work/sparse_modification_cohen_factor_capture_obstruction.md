# Sparse modification gives a good Cohen factor beyond relative Cohen capture

18 October 2026. Author derivation and checks only. No separate
review or formal verification has been performed.

A ground-Cohen real can be modified using a later dominating real
so that the result is still ground-Cohen, while the original and
modified reals together recover a dominating function. In the
actual long Hechler iteration this gives a good Cohen factor whose
join with the initial forcing cannot be contained in a relative
Cohen extension of that initial forcing.

The construction also gives a good Cohen factor mixing both
vertices of the parity amalgam with the same obstruction. Thus
the proposed coverage by the combined initial forcing plus one
relative Cohen real is false, even allowing any relative Cohen
real in place of one from a moved terminal core. This is a
counterexample to that coverage proposal, not to Knaster quotients
or to the consistency target.

## 1. A sparse modification lemma

Let M be a ground model, let N be a forcing extension containing
a real x in 2^omega that is Cohen over M, and let b in a further
extension dominate every function of N. Define

    B(n)=n+1+max {b(k): k<=n},
    p(0)=B(0),
    p(j+1)=B(p(j)+1),
    P={p(j): j<omega},
    y=x XOR characteristic_function(P).                (1)

Then y is Cohen over M. Also p is strictly increasing, p(n)>=B(n)
for every n, and hence p dominates N. The pair (x,y) recovers P
and its increasing enumeration p.

The growth assertions follow directly from B being strictly
increasing and B(n)>n. For p(n)>=B(n), use p(n-1)+1>=n and
monotonicity of B; the case n=0 is equality.

To prove Cohen genericity, fix any dense open D subset 2^{<omega}
in M. For every n and every sigma in 2^n, the real obtained by
replacing x's first n bits by sigma is Cohen over M: it differs
from x in finitely many places. There is consequently k>=n with

    sigma concatenated with x restricted to [n,k) in D.

Choose f_D(n)>n larger than all the least such k for sigma in
2^n. This is a function in M[x], and therefore in N. Eventually
B(n)>=f_D(n).

For a sufficiently large j, put n=p(j)+1. Then

    p(j+1)=B(n)>=f_D(n).

Between n and p(j+1), no bit of x is modified. Apply the definition
of f_D(n) to sigma=y restricted to n. It gives k<f_D(n)<=p(j+1)
such that y restricted to k belongs to D. This prefix does not
include the next modified coordinate. Thus y meets D. The argument
applies to every dense open D in M, proving the lemma.

This is a statement about actual genericity over M. It does not
claim that y is Cohen over N; indeed N[y] contains the dominator p.

## 2. The specified factor in one long Hechler vertex

Take I=RO(P_omega1), where the iteration has finite support and
each Hechler iterand is full in its preceding model. Let x be
parity of the first initial Hechler real. It is Cohen over M.
Append full Hechler b over I and define y by (1).

The whole algebra B=RO(I*H_b^full) forces y Cohen over M by
Section 1. It also gives y full Cohen support. Given any finite
binary string sigma of length m, choose an initial condition
forcing x restricted to m equal to sigma. At the terminal step,
force b(0)>=m. Then p(0)>m, so no bit below m is changed and
y restricted to m equals sigma.

Consequently y generates a specified complete single-Cohen
subalgebra C_y of B. The reviewed mixed quotient theorem gives

    C_y forces B/C_y Knaster.                          (2)

But <I,C_y>/I adds p, which dominates every function of the
I-extension. Therefore C_y cannot be contained in any complete
L between I and B for which I forces L/I to be a single-Cohen
algebra. A Cohen extension of a ZFC model adds no function
dominating that model.

In particular this factor cannot be represented merely by taking
one Cohen real over the entire initial model and then reading a
function of it and the initial parameters. The obstruction is
about the specified factor and that fixed initial model; (2)
shows its full quotient is nevertheless good.

The input to (2) is `sweet_base_borel_reader_knaster_transfer.md`,
SHA-256
`BCD45E4CCC602D9374F7C7CEE1367AEFAF4813671632B3B50D9498EF0DC64460`.
Its separate agent review is
`audit_sweet_base_borel_reader_knaster_transfer.md`, SHA-256
`64D64BF6AD362CCEAF185201EF8EFEBFE7A4F2B7E18B41B4211B4ECB6FDED36D`.
That review is an input to this argument, not a review of the
new sparse-modification lemma.

## 3. An unbounded family in the combined initial model

For the two-vertex application set R_i=P_omega1 and
R=RO(R_0 times R_1). Let d_alpha^0, alpha<omega_1, be the canonical
Hechler reals in the first initial iteration. Then R forces

    F={d_alpha^0: alpha<omega_1} is unbounded in omega^omega. (3)

Here unbounded means that no one function eventually dominates
every member of F. We verify (3) with the coordinate models fixed.

First, if P forces d unbounded over a model W and Q is a forcing
in W, then P times Q forces d unbounded over W[G_Q]. Suppose a
product condition (a,q) forced d<=*g for a Q-name g. Strengthen
to decide a cutoff N. For each n>=N choose q_n<=q deciding
g(n)=k(n). Since d is a P-name, (a,q_n) forcing d(n)<=k(n) implies
a forces this inequality. Thus a forces d<=*k for a function k
of W, a contradiction. No recomputation of Q is used.

Now fix an R-name g for a function. Countably many countable
deciding antichains show that g is a name over

    P_beta^0 times R_1

for some countable beta<omega_1: bound the finite first-coordinate
supports of all deciding conditions. In the P_beta^0-extension,
d_beta^0 is the next full Hechler real and is unbounded over that
model. Apply the product fact to the fixed R_1. It gives
d_beta^0 not <=*g after P_(beta+1)^0 times R_1. The inequality
between these two reals persists through the remaining first
iteration. This proves (3).

Countable forcing preserves any ground unbounded family F. To
see this, for a countable forcing K and a name g, choose for each
condition q and integer n an extension deciding g(n)=k_q(n).
If q forces f<=*g for an old f, strengthen q to decide a cutoff;
the corresponding k_q eventually bounds f. If K forced g to bound
all of F, these countably many k_q would together bound F. One
diagonal function eventually dominating every k_q would bound F,
a contradiction. Apply the same argument below any condition
alleged to force such a bound. Thus, after R, any further Cohen
extension preserves the unboundedness in (3).

## 4. A good factor mixing both vertices beyond the proposed capture

Let B_i=RO(R_i*H_(b_i)^full), identify their parity factors e,
and form the actual canonical amalgam D=B_0 *_E B_1. Write

    b_i=4h_i+2z_i+e,
    B'_i=RO(R_i*H_(h_i)^full).

The exact repeated half-digit splitting and the unchanged parity
edge give

    D = RO(Cohen_e times Cohen_(z_0) times Cohen_(z_1)
                         times B'_0 times B'_1).        (4)

All B'_i are fixed original-model forcings in (4). This does not
turn a product of Hechler forcings into a full iteration.

Use the initial Cohen x in R_0 and the full terminal h_0 in place
of b in (1), obtaining y and p. Thus y is a full-support Cohen
real in B'_0, and p, recovered from x and y, dominates every
function in M[G_(R_0)]. Let

    v(2n)=y(n),       v(2n+1)=z_1(n),
    J=<v>=<y,z_1>.                                    (5)

The two displayed reals are independent Cohen reals over M, by
(4), so J is a specified single-Cohen factor. The reviewed mixed
theorem gives B'_0/C_y Knaster. Factoring (4) by J gives

    D/J = RO(Cohen_e times Cohen_(z_0)
                   times (B'_0/C_y) times B'_1).         (6)

The first vertex quotient is interpreted in its own y-extension;
B'_1 is the fixed old forcing. Their Knaster properties survive
the further Cohen coordinates, and their product is Knaster.
Hence

    J forces D/J Knaster.                              (7)

This factor is outside both vertices. The z_1 coordinate is
independent of B_0, while y belongs to B'_0 and is independent
of B_1 in (4). Containment in either vertex would put the other
nontrivial independent Cohen coordinate there.

Nevertheless there is no complete L between R and D such that

    J is contained in L and R forces L/R Cohen.         (8)

If such L existed, its generic extension would contain x, y,
and therefore p. The function p dominates every d_alpha^0.
But by Section 3, the family F remains unbounded after R followed
by any single-Cohen forcing. This is a contradiction. Eventual
inequalities between the reals already in the intermediate
extension are absolute to the full D-extension, so the argument
does not infer an intermediate forcing assertion from a new
witness available only in D.

In particular, J cannot be contained in <R,C'> for any specified
full-support Cohen C' over R. This excludes every capturing
algebra used in Sections 2-3 of the private-parameter core
argument, even if arbitrary relative Cohen factors are allowed
instead of images of the old terminal core.

## 5. Consequence for the repair

The private-parameter core theorem proves goodness for all Cohen
factors inside its capturing algebras <R,C'>. The example (5)
proves that these algebras cannot cover all specified Cohen
factors of the actual parity amalgam. The obstruction already
occurs in one vertex, and survives in the genuinely two-vertex
factor (5).

The missing coverage cannot be repaired solely by selecting more
relative Cohen names over the same full initial R, or by moving
the terminal core with additional R-fixing automorphisms. A proof
for arbitrary mixed factors must allow initial-model extensions
which add dominating functions, or use a direct quotient argument
without this relative-Cohen capture requirement.

The example's quotient is Knaster by (7). No bad Cohen quotient
of the actual amalgam has been found here, and no conclusion
about the full consistency repair follows.

The exact half-digit input is the splitting calculation in
`terminal_cohen_core_coverage_obstruction.md`, SHA-256
`59D046D44C014AC78568E9293DDCEC4D539ACDF7317383F574D89F54B4F4450B`.
The sparse-modification construction, the product-family
preservation check, and their amalgam application have author
checks only.
