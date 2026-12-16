# Continuous reader capture and an obstruction to ambient gauge control

6 November 2026, local date. Author derivation. No independent review
or formal verification is claimed. The arbitrary mixed quotient and
the repair of Shelah's result remain open.

For continuous readers with an independent Cohen input, failure of
relative Cohen genericity does give a terminal compact set containing
the first parameter. That part of the proposed reduction is valid.
The resulting compact sets need not be small for any old Hausdorff
gauge. An actual relative Cohen reader, obtained by ignoring half of
the first Hechler coordinates, exhibits this obstruction.

The example concerns unsuitable comparisons, not the nonexistence of
a suitable comparison and not a non-Knaster quotient.

## 1. Compact capture for continuous readers

Let M subset N be transitive ZFC models, x in N intersect omega^omega,
and d be full Hechler over N. Let e be Cohen over N[d]. Suppose that
Phi is an M-coded continuous map

    Phi: omega^omega times omega^omega times 2^omega -> 2^omega,

and set c=Phi(x,d,e). All continuity and compactness statements use
the usual product topologies and full interpretations of codes.

**Proposition 1.** If c is not Cohen over M[d], there is a compact set
K coded in M[d] that contains x. More precisely, K can be taken to be
the intersection of an eventual d-box and a closed failure locus

    C_(Z,s,d)={y: Phi(y,d,[s]) is a subset of Z},            (1)

where Z is a closed nowhere-dense set coded in M[d], and s is a
finite binary word.

Proof. Every meager Borel set is contained in a countable union of
closed nowhere-dense sets. Thus there is such a Z containing c.
The set

    E={z:Phi(x,d,z) in Z}

is closed in 2^omega, has a code in N[d], and contains e. A Cohen real
avoids the boundary of every closed set coded in its ground model,
because that boundary is nowhere dense. Hence e belongs to the
interior of E. Choose s contained in e with [s] subset E. This puts
x in (1).

The locus (1) is closed and has a code in M[d]. Indeed its complement
consists of y for which some z in [s] has Phi(y,d,z) outside Z. It is
the projection of an open subset of the product, hence open. Its
countable rectangle description supplies its open code in M[d].

Since d dominates x, choose n with x(k)<=d(k) for all k>=n and put
u=x restricted to n. The finite sequence u belongs to M. The set

    L_(u,n,d)={y:y restricted to n=u,
                 and y(k)<=d(k) for all k>=n}

is compact and coded in M[d]. Its intersection with C_(Z,s,d) is the
required K. QED.

This compact-capture assertion alone is weak. Every preterminal x
already belongs to some eventual d-box. Its extra content is the
closed failure locus (1), whose metric size must still be controlled
before the gauge escape theorem can be used.

For merely Borel Phi, the proof does not give a closed locus (1).
The inverse image E need not be closed, and a Cohen point in E need
not have a cylinder wholly contained in E. No reduction of arbitrary
Borel readers to Proposition 1 is being asserted.

## 2. A Hechler-null compact with no old small gauge

Give omega^omega the metric rho(x,y)=2^(-first difference), as in
[the gauge comparison note](hausdorff_gauges_for_mixed_comparisons.md),
SHA-256 `C70E44756BC9531256957BAA5F94148A9A6723179D21FA346D1511C1E5C24A89`.
Let d be Hechler over M and define in M[d]

    K_d={x: x(2n)=0 and 0<=x(2n+1)<=d(2n+1)
             for every n}.                                (2)

**Proposition 2.** K_d is a nonempty compact nowhere-dense set. It is
Hechler-null. Nevertheless, for every Hausdorff gauge h coded in M,
K_d is not sigma-finite for H^h in M[d].

Here Hechler-null means that the dense set of Hechler conditions
forcing the generic outside K_d witnesses avoidance; this assertion
also holds for full Hechler forcing in M[d].

Proof. Each coordinate in (2) has finitely many possibilities, so the
product is compact. Fixing every even coordinate to zero makes it
nowhere dense. From any Hechler condition, extend the stem through
a fresh even coordinate and give that coordinate a positive legal
value. The resulting condition forces its generic outside K_d.

Let lambda_d be the product probability on K_d which fixes the even
coordinates and is uniform on {0,...,d(2n+1)} at odd coordinate 2n+1.
Fix an old gauge h. Since d dominates all old functions, for all
sufficiently large m>=1,

    d(2m-1)+1 >= 2^m / h(2^(-(2m+1))).                    (3)

For a cylinder of length l equal to 2m or 2m+1, its lambda_d-measure
is either zero or the reciprocal of the product of its m odd
alphabet sizes. In particular, (3) gives

    lambda_d([v]) <= 2^(-m) h(2^(-(2m+1)))
                  <= 2^(-m) h(2^(-l)).                    (4)

Thus the ratio of cylinder mass to h-cost tends to zero uniformly
as the length tends to infinity. If a set E has finite H^h measure,
cover it at arbitrarily fine mesh by cylinders of bounded total
h-cost. Formula (4) makes its outer lambda_d-measure zero. Countable
unions of such sets also have measure zero, whereas lambda_d(K_d)=1.
Hence K_d cannot be sigma-finite for H^h. The argument applies to
every h in M. QED.

This is a failure of an implication needed by a naive generalization:
Hechler-nullity and terminal compactness do not imply nullity for some
old Hausdorff gauge. The fact that K_d has a nullifying gauge in M[d]
does not supply a gauge from M.

## 3. A genuine relative Cohen reader containing these failure loci

Let x be Hechler over M and write

    eta(n)=x(2n),   xi(n)=x(2n+1).

The pair is generic for the ground product H^M times H^M. Let d be
full Hechler over M[x] and e Cohen over M[x,d]. Put

    D=RO(H_x*H_d^full*Cohen_e),    A=RO(H_d^M).

Use the endpoint reader from
[dimension zero escape](dimension_zero_escape_for_terminal_hechler.md),
SHA-256 `9F518CF786D469940D53AFC2272365B06862AD2C582AF47DD1A3411D6C98EA28`.
For y in omega^omega let

    f_y(k)=code(y restricted to k+1),
    T_y={z: no k has z on [k,f_y(k))=0 and z(f_y(k))=1}.

The fixed code is injective on finite sequences, its values are even,
and code(v)>|v| and code(v)>max(v). Let Psi_y be the canonical
homeomorphism from 2^omega onto T_y. At an output position which
would complete a forbidden pattern it inserts zero; at other
positions it consumes the next input bit. Odd output positions are
always free. The map (y,e) maps to Psi_y(e) is continuous.

Consider the continuous reader

    Phi(x,d,e)=Psi_(x_even)(e),    c=Phi(x,d,e).             (5)

**Proposition 3.** In the actual D-extension, c is Cohen over M[d],
with full relative support over A. For the old closed nowhere-dense
set Z=T_(0^omega), the failure locus C_(Z,empty,d) contains K_d.

Proof. Eta is a ground-model dominator. The retained dimension-zero
escape and parity-capture arguments apply with N=M[x], not just
M[eta], and show that T_eta has no M[d]-coded meager cover and no
local M[d]-coded closed nowhere-dense capture. Since e is Cohen over
M[x,d], Psi_eta(e) is Cohen in T_eta over that model. The absence of
local capture makes it ambient Cohen over M[d], exactly as in the
retained endpoint proof.

For full support, fix an old terminal condition and a finite desired
output word v of length l. Choose eta(0) large enough that f_eta(k)>l
for every k<l. This is possible because all those prefix codes exceed
eta(0). The word v is then allowed by T_eta. The independent Cohen
input realizes it on a positive condition. The first-coordinate
restriction and the old terminal condition are compatible in the
full iteration. Thus every relative Cohen cylinder is positive.

If x_even=0^omega, the range of the reader in its third coordinate is
exactly Z, regardless of d or x_odd. Every point of K_d has this even
subsequence. Hence K_d is contained in the stated failure locus. QED.

This example can be realized as a specified factor inside the original
two-Hechler algebra, not only in a three-step presentation. Split its
first Hechler real b into x and an additional old-product coordinate
kappa. In B=RO(H_b*H_d^full), the algebra B_0=RO(H_x*H_d^full) is
complete. The retained fresh-branch trace along kappa gives a relative
Cohen extension D of B_0 with a normalized generator e. It has the
presentation above and preserves the terminal d. This is the same
independent-input construction used in Section 7 of the retained
dimension-zero note, with x in place of its first coordinate.
Consequently F=<A,c> is an actual mixed Cohen factor in B.

## 4. Gauge-diffuse comparisons can still make this reader fail

The preceding failure locus is not merely large as a set. It supports
bad comparison parameters with all the ambient gauge-avoidance
properties of any chosen bounded family.

**Proposition 4.** Let G be any M-family of gauges whose integer decay
rates are eventually bounded in M. There is an M-coded nonatomic
probability nu on the full x-space such that:

1. every H^h-null set is nu-null, for every h in G;
2. nu is supported on {x:x_even=0^omega};
3. in Random_nu*H_d^full*Cohen_e, the reader (5) is not Cohen over M[d];
4. in that comparison, x belongs to no M[d]-coded compact H^h-null set
   for any h in G.

Proof. Theorem 6 of the gauge note supplies positive nonincreasing
rational capacities a_l tending to zero with

    a_l<=2^(-l)h(2^(-l)) eventually, for every h in G.

Take x_even constantly zero. Give x_odd independent finite uniform
alphabets, chosen so that the product N_m of its first m alphabet
sizes satisfies

    1/N_m<=C a_(2m+1)  for every m>=0,

where C is chosen to handle m=0. Choose subsequent alphabet sizes
recursively, increasing them further if needed. A possible cylinder
of full length 2m or 2m+1 then has mass 1/N_m. Monotonicity of the
capacities gives nu([v])<=C a_|v| at either length. Cylinder covers
prove 1, and the estimate tending to zero gives nonatomicity.

Statement 2 is built into the construction. It implies that the
reader always lies in the old closed nowhere-dense Z=T_(0^omega),
proving 3. The random version of gauge escape, Theorem 5 of the gauge
note, gives 4 for each h in G. QED.

One may also put the comparison parameter in K_d itself on a positive
terminal cone. The finite alphabets just chosen have an old pointwise
bound g on the full x-space. The terminal condition with empty stem
and bound g makes d bound x pointwise, so x belongs to (2).

## 5. What this rules out, and what remains possible

Propositions 1 and 2 identify the precise gap in the automatic compact
reduction. Proposition 4 refutes the assertion that ambient gauge
diffuseness alone makes every actual relative Cohen reader persist
under random substitution. The relevant information here is in the
even projection of x, and the bad measure concentrates that projection
at one old point while putting its metric size in the unused odd
projection.

This does not refute the existence of reader-adapted measures. A
measure whose even projection has the diffusion required by the
original endpoint argument avoids this particular failure. Nor does
Proposition 4 claim to meet an arbitrary previously selected Hechler
diagram. A single maximal antichain witnessing x_even!=0^omega already
excludes all of its bad comparison parameters. Stronger requirements
chosen from the reader may therefore remove this obstruction.

The example is also not a counterexample to the Knaster quotient
property. Its conclusion is limited to a proposed sufficient method.
For arbitrary mixed factors, one still needs a suitable choice of
measure and evaluation requirements, a stronger capture theorem that
accounts for the reader's relevant parameters, or a direct quotient
argument.
