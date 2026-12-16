# Real decision, unique witnesses and arrow bounds

**Version and scope.** *Primitive Recursive Schanuel*, v26, TeX SHA-256
18B342ADFE0D81BE0DAF80080DD7069F810B6EB1C8BC9494EAD6EC8E82EF1161.
Numbers below are inclusive source lines. This ledger checks the applications in
4027–4890 and 8894–9224 and the real and size estimates in 9226–9502. It takes
the earlier arithmetic and geometric results at their stated strengths. The
underlying geometric constructions, the arithmetic proof of correction and
the fixed-dimension algorithms have separate checks. The bit bounds here are
proofs about algorithms. No experimental running time, numerical zero test or
separate machine computation is evidence for them.

## Targets and incoming facts

**RD01. Statements and data (151–198, 442–484, 4401–4408, 4556–4584,
4670–4682, 4734–4755, 4868–4877, 9104–9116).** The integer length of a
sentence counts its syntax and binary data. Computation means deterministic
bit time, including writing the output. The language with exponentiation and
arctangent uses exact rational constants for numerical decision. Arbitrary
real parameter values are allowed in the *formulas* returned by the syntactic
transformations. In a restricted language the differential presentations
and the names of **all** the functions and coefficients used are part of
the syntax. Validity is required on interpretations satisfying those
presentations. One need never test consistency of an arbitrary presentation.
The numerical transfer statement fixes a finite language and has two
additional hypotheses, a separation majorant and fast rational approximations.
The algebraic-germ certificate for the rational language needs neither of
these as supplied data. The point algorithm fixes a point for each component
before being asked for accuracy. Its extra argument $p$ counts in unary.
The eleven-arrow bound has an absolute *existential* offset. It is a separate
assertion from the explicit tower algorithm at 3044–3088.

**RD02. Formats and exact algebra (3110–3147, 3265–3330, 4003–4025,
4224–4237, 4811–4825).** Replacing an evaluation by an unknown and its
defining equation preserves its value over any given parameters. Separate
argument coordinates may be tied together by linear equations. In particular
a parameter used as an argument can be copied to an unknown, leaving the
parameter polynomial in the flattened signs. For real $|h|>1$ the sum of
the angles at $h$ and $1/h$ is $\operatorname{sgn}(h)\pi/2$, by tangent
addition and the ranges of the two angles. Use $2\arctan(1)$ for the
positive constant. The reciprocal equation is used only on that case.
Split zero and both strict signs explicitly. Positive denominators may
then be cleared directly and other denominators by a sign split or an
even power. For a rational sentence this gives rational input data for the
regular systems, with
zero and rank degeneracies included by the formal coefficient branches.

The single-variable elimination at 3265–3307 tests the roots of the
product, gaps via its derivative and the two infinite rays. The signature
calculation applies to the square-free algebra on each branch of the gcd
calculation. The three functions $1,x,x^2$ separate counts of signs
$-1,0,1$ by the invertible three-point evaluation matrix, hence their
products do so for the entire list. In particular this works for quantified
assertions with repeated roots, equal endpoints or identically zero
polynomials. In a finite projected set every value must be a root of a
specialized **nonzero** polynomial. Otherwise all signs would persist on
an interval. This argument is used both in the polynomial base of root
counting and in RD07. Rational operations here use integer numerator and
positive denominator. The product length is at most the sum of the input
lengths plus a constant, and sums require only a common denominator and
one more bit beyond the product lengths. No oracle for an exact real
coefficient is called.

**RD03. Analytic and geometric inputs (3148–3191, 3334–3422, 3430–3519,
3527–3659, 3661–3680, 3690–3700, 3888–3901).** The published analytic input ledger,
entries P1–P2, SHA-256 3D97C4A8789CAD26B22E3F51B24A2B2B199D69460B8A1CAFECE13DE714D4089D,
records the source checks for Bierstone–Milman on semianalytic sets and
Gabrielov on local multiplicity. Their uses here have the following scope.

* A sign locus on a compact box is semianalytic in an open analytic
  neighborhood. Local finiteness gives finiteness by a finite cover. The
  missing frontier of a smooth curve there has dimension zero and is
  finite. One applies this before quantifying away any coordinates. The
  same argument applies locally at a finite limit and to signs of
  derivatives after denominator clearing.
* The complex multiplicity input bounds orders through
  $2^{r^2}b^n(\alpha r+nb+1)^r$ with $b,\alpha\ge1$ for chain length $r$
  and differential degree $\alpha$. For arctangent the reciprocal and angle
  consume two members, with $\alpha\le3$. The regularity and closure
  constructions use the input through the chart and arc order lemmas.
  The extensions across faces used in RD17 are analytic on open
  neighborhoods, as required for those local applications.
* The smooth partition keeps the old signs and gives independent
  equations on each piece. A point isolated in the locus must belong to
  a zero-dimensional piece, hence satisfies a square regular system. A
  list for the constant map meets **each connected component**, even
  when an algorithm has no description of a particular component.
  Closure is computed with each parameter fixed and introduces no new
  evaluations. In particular an end shared by several arcs need only be
  listed once, with incidences counted separately.
* Local analytic inversion, the identity principle and the constant
  rank assertion used below are those at 3174–3191. In particular a
  differentiable function whose differential vanishes on a smooth
  piece is constant on each component. It is constant in each small
  coordinate ball by integrating on segments and is therefore locally
  constant. The logarithm estimate at 3690–3700 supplies the integer
  bound on the rows **independently of the coefficients**. Only the
  resulting positive lower bound on the ratio function may depend on
  the coefficients.

**RD04. From arbitrary coefficients to bounded problems (3909–4025,
4197–4211, 4531–4554, 4713–4731).** With $s$ unrestricted exponential
arguments, free their values as positive variables $w_i$. The rows
$dz_i-dw_i/w_i$ cut out the original tangent space. The original square
system restricted to that space is invertible. Imposing $p$ independent
combinations by $x_i=L_i z$, $w^{L_i}=e^{x_i}$ consequently gives a
full rank locus of dimension $l=s-p$ after the $p$ new $x_i$ are
eliminated in the differential. Laurent clearing multiplies each
differential by a nonzero scalar at a zero. The chosen root stays on this
locus. Restrict $|x_i|\le K$ and the other bounded arguments to their
domains. Complete the rows by $l$ coordinate rows indexed by $J$. Adjoin
$\min(w_j,1/w_j)$ and $1/|c z_J|$ where $|c\cdot z_J|\ge1$. These graphs and
compactifications preserve the upper bound $l$ on dimension. The
$l+1$ designated coordinates are in $(0,1]$. In particular the integer
format bound $N$ is obtained **before** taking all nonzero integral $c$
of maximum norm at most $N$. Neither $c$ nor $K$ enters a degree bound.

If $r_N\ge 1/T$ then for one row the absolute logarithmic discrepancy
is at most $\log T\le T$. For the minimizing row put $m=|c\cdot z_J|$.
If $m\ge1$, the negative logarithms are $|z_j|$ and $\log m$. Absorbing
the signs of $z_j$ into the integer row does not change its bound. Either
$m\le e^T$ from the last coordinate alone or
$m\le T+N\log m\le T+N\sqrt m$. In the latter case
$m>\max(2T,4N^2)$ would make both terms on the right strictly smaller
than $m/2$. The stated update also covers $m<1$. A nonzero combination
of the complementary rows is independent of the old rows. A common
$T\ge2$ over all lists and completions thus works for all roots at once.
The final determinant is a nonzero integer, so the cofactor bound needs
no independent separation estimate. At $s=0$ there is no iteration.
Combining with sampling and bounded nonexistence proves the existential
complement for **every** assignment of the free parameters. This
uniformity is used in RD27 and RD34.

## Numerical separation

**RD05. Isolation (151–176, 228–238, 248–285, 2636–2649,
4027–4054).** The ambient norm is the coordinate maximum. Given a
graph point bounded at $H$, take all the isolating polynomials from
$\mathscr A_D(H)$ at once in simultaneous correction. Their zero
values are below the positive threshold, hence the corrected point
satisfies all those equations. It lies in the specified open ball so
is the original point. The same implication for a nonzero test gives
$|P(p)|\ge\exp(-H^{c(D)})$ by contraposition. If that test is constant
on the local solution set the same reasoning applies. Only the
isolated case is used to claim the germ data **at** the original point.
The quantitative dyadic version may use $2^{-2H^{c(D)}}$, since
$e<4$. A binary integer supplied as a box radius can be replaced in
upper bounds by two to its bit length. The time to evaluate a
fixed primitive recursive integer majorant is itself primitive
recursively bounded. Use direct composition and add the costs of
each stage of a primitive recursion by one further recursion.

**RD06. Complex encoding of a regular real sample (4056–4092).**
With $n$ original coordinates, $s$ exponential and $t$ arctangent
arguments, the ambient graph has $a=s+2t$, $b=n+t$ and
$D=1+n+2s+5t$. One extra evaluation adds at most five. The independent
coordinates and extra angles are real free coordinates. Swap each
angle pair on conjugation, fix the real exponential endpoints under
conjugation, and send $U$ to $-\bar U$. This is an allowed involution.
The two identities for the angle follow from
$e^{2i\arctan h}=(1+ih)/(1-ih)$ and its inverse. In the complex disk of
radius $1/4$ about a real argument each factor $h\pm i$ has modulus
at least $3/4$. The primitive of $1/(1+h^2)$ there has derivative
bounded by $16/9$. In radius $1/8$, displacement of both the angle
coordinate and that branch gives difference at most
$(1+16/9)/8<\pi$. The identity forces a difference in $\pi\mathbb Z$,
so only that branch occurs.

If the largest Jacobian entry has upper bound $A\ge1$, a determinant
bound $\delta>0$ gives inverse row norm at most
$n!A^{n-1}/\delta$ for $n>0$. A second derivative bound on this
neighborhood follows by differentiating the finite polynomials and
using $e^{M+1}$ and the reciprocal bounds, including dimension factors
in the operator norms. For radius smaller than half the reciprocal of
the product of the two norm bounds the frozen inverse map contracts
differences by less than $1/2$. Two zeros in that ball would be equal.
The remaining coordinates are determined, including the optional
extra evaluation. For $n=0$ the independent tuple is unique. Increase
the integer $H$ to cover the negative log radius, all equations and
the test, and the graph bounds on $Z$ and $X$. Rational denominators
can be multiplied to give a common denominator for each coefficient
list over $\mathbb Q(i)$, so the joint logarithmic height is controlled
by the sum of the input bit lengths and arithmetic expansion costs.
No bound on a prior isolation radius is required besides the one just
derived.

**RD07. Polynomial base and release (4096–4118, 3527–3576).**
Regular roots in the bounded box form a discrete semialgebraic set,
hence a finite one by RD03. Project the test values by RD02. After
removing powers of the variable from each cleared polynomial, the
reciprocal polynomial of a polynomial with nonzero constant term
bounds the reciprocal magnitudes of all its nonzero roots by
$1+\max |a_i|$ for integer coefficients $a_i$. Indeed beyond this
radius the geometric sum of the lower terms is below the leading
term in absolute value. An empty set needs no tests and the
zero-dimensional constant case is direct.

For the induction take $M\ge2$ integral and enlarge the independent
box to radius $M+1$. Both bounds on $w$ at 4114 contain the lifted
exponential strictly, since $e<4$. The angle lies in $(-2,2)$.
Keep the strict sign of the original nonzero test on the released
curve. This removes no neighborhood of the root. The full wedge
condition holds there by $g_w\ne0$ and original regularity. Its
entries use rational differentials for $g=\log w-z$ or
$g=w-\arctan h$, so no function is reintroduced. The selected
component is an open interval in $g$ containing zero. The interval
is bounded and its ends lie in the finite frontier, including ends
cut out by the new strict sign. Both endpoint values are nonzero
and have opposite signs.

**RD08. Endpoint determinant before restoring one evaluation
(4120–4135).** The formal closure and piece constructions give
regular equations with one fewer function at every endpoint. The
Jacobian includes all chain differentials. Clearing positive powers
of $1+h^2$ and rational denominators gives a polynomial test with one
fewer function. The inductive lower bound on its nonzero numerator
and the upper bound on the clearing factor on the enlarged box give
the required $\delta$. Apply RD06 to this lower-stage system with
the optional evaluation, then RD05 to $w-e^z$ or $w-\arctan h$.
This step does not invoke the gap induction at its current length.
For the exponential,
$$
 |w-e^z|\le \max(w,e^z)|\log w-z|
$$
by integration on the interval from $z$ to $\log w$. The Lipschitz
bound for $g$ in the maximum norm is at most $1+2^{2M+4}$ or $2$.
These inequalities supply a dyadic lower bound $2^{-P_0}$ on the
distance of each end from the root, with the enlarged box and
determinant estimates included.

**RD09. Slices and the positive minimum (4137–4151).** On each side
at least one coordinate realizes that distance bound. Mesh
$2^{-P_0-2}$ has a level strictly between the two corresponding
coordinate values. The numerator length needs at most $P_0+O(M+1)$
bits here, allowing for the released exponential. Continuity
gives a point on the side at this level. The selected coordinate is
nonconstant on the connected analytic curve, so its level is locally
isolated there by the one-variable identity principle. Take a
zero-dimensional piece of the sliced locus. Between the two selected
points there is a compact interval in the parameter $g$, on which the
original test keeps its strict sign. An interior minimum of its
absolute value is critical for the test itself. The condition is
$dF_1\wedge\cdots\wedge dF_n\wedge dP=0$, using the lower-stage
functions. If the test is nonconstant, zeros of its derivative are
locally isolated. Otherwise a slice already gives the bound. The
same slice argument handles a boundary minimum. No dyadic
approximation to the root or choice algorithm for the minimizer
is used.

**RD10. Uniform recurrence (4153–4172).** Majorize all first-stage
formats, box data and endpoint determinants by the same monotone
update on the old data, including the number $m$ of functions.
After the lower-stage bound, one further update supplies the
endpoint separation and the data of **all** possible slices and
critical systems. A second lower-stage bound and the last update
finish the estimate. The recurrence consequently has two uses of
the same lower-stage bound composed with three updates. The update
itself has no recursive calls. The number of iterations of one fixed
majorant is at most $4\cdot2^m-3$, solving $a_0=1$,
$a_m=2a_{m-1}+3$. Thus variable $m$ requires ordinary primitive
recursion. RD33 checks the sharper numerical level.

**RD11. Common integer bounds (4175–4211, 3888–3901).** For fixed
integer data and current integral $K$, the graph of $r_N$ is a
bounded sign set. Negative powers are cleared on positive coordinates,
and min and max use a finite list. Its closure is compact and the
value coordinate has positive minimum if the graph is nonempty,
by the logarithm estimate. On the smooth piece containing a minimizer,
take the critical locus of the value coordinate by tangent minors,
including the zero-dimensional case. On every smooth subpiece of
that locus the coordinate has zero differential. Its value on the
component containing the minimizer is therefore captured by the
constant-map samples of RD03. RD10 bounds the nonzero sample value.
Its dyadic reciprocal upper bound, increased to at least two, is a
valid integer $T$. For an empty graph use two. Take a maximum over
all lists and replace $e^T$ by $2^{2T}$ in the *numerical* update.
There are $s$ steps, with row formats determined as in RD04.
Compactifying the ordinary coordinates before sampling leaves only
the exponential arguments unrestricted. Every compactifying
denominator $v$ has sign $v>0$. Applying the same gap bound to the
final regular sample bounds these denominators away from zero,
all required strict tests, and the determinant by RD08's clearing
argument. This is an existence bound on one successful witness
with all signs simultaneously satisfied.

## Search and verification

**RD12. Certificate and exact checks (4213–4272).** Apply the
existential transformation separately to the sentence and its
negation. A candidate selects a basic sign case including the domain
restrictions, an invariant dyadic center, a dyadic radius in $(0,1]$,
integer polynomials $R_\nu$, a subset $J$, integer relations with
the stated supports and nonzero omitted coefficient, and an invertible
dyadic complex matrix $L$. Check sizes, supports, squareness, symmetry
of the center and nonsingularity of $L$ exactly. In the polynomial
implication on the whole closed polydisk use the disk inequalities
$(\Re x-\Re b)^2+(\Im x-\Im b)^2\le\rho^2$ coordinatewise.
Equations are pairs of rational real equations. Reflection of $R$
uses the signed coordinate permutation and conjugation, hence is
polynomial after the outside conjugation. All $W$ powers there are
nonnegative after cross multiplication. The fixed period occurs as
the **variable** $U$ in these implications. The equation $U=\theta$
is in the analytic square system and never requires a real polynomial
test with transcendental coefficients.

**RD13. Soundness (4231–4237, 4251–4286).** For
$\mathcal F=(R,U-\theta,(W_i-e^{Z_i})_{i\in J})$ the displacement of
$x-L\mathcal F(x)$ from the center is at most
$\rho/3+\rho/2<\rho$ by the segment bound on the induced norm.
The geometric difference estimate makes its iterates Cauchy in the
closed polydisk and gives uniqueness. Invertibility of $L$ makes the
fixed point a zero. At that zero $W_i\ne0$ for every $i$. The two
relations for an omitted $j$ give
$(e^{Z_j}/W_j)^{n_j}=1$, because all other factors in the supported
row already have ratio one and $e^{v\theta}=1$. This also works for
negative $n_j$. For $m=|n_j|=1$ the ratio is one. For $m\ge2$ the
nearest other root is at distance $2\sin(\pi/m)\ge4/m$ by concavity
of sine on $[0,\pi/2]$. The strict test excludes it. Now the *whole*
graph is invariant under the chosen involution, the reflected
polynomial equations hold and the polydisk is invariant. Uniqueness
gives a fixed point even if $J$ is not invariant. The real signs and
$|a|<1$ pick exactly the branch at $|h|\le1$, since
$|\arctan h|\le\pi/4$ and the other shifts differ by multiples of
$\pi$. The selected case is therefore a true witness.

**RD14. Existence of the square system (4288–4303, 248–285).** Start
from RD11 for the true side. Include the equations defining the chosen
regular sample as well as every vanishing test and encoding equation
in $H$. By RD05–06 the germ is obtained at that point $p$. Its
variety $V$ satisfies every isolating equation. The smooth graph
section of dimension $r'-1-|J|$ is locally a singleton, so the
dimension is zero and the full minor of the theorem is square.
Replacing each logarithmic differential by the corresponding graph
row multiplies it by $-W_i$ at $p$. Thus
$|\det d\mathcal F(p)|\ge e^{-B-|J|H}$. The cofactor bound,
$|W_i|\ge e^{-H}$, and the degree and coefficient bounds from
$B\le H^{c(D)}$ bound all derivative and inverse costs used next.
The strict signs have the simultaneous margins of RD11, and
$1-\pi/4>0$ supplies the extra angle margin.

**RD15. A single algebraic sheet and dyadic slack (4305–4337).**
The $Y$-derivative block is diagonal and its inverse norm is at most
$e^B$. Put $s=(10M_1)^{-3}$ with $M_1$ as in the text. For
$|T-T(p)|_\infty\le s^2$ and $|Y-Y(p)|_\infty\le s$ the frozen
$Y$ iteration has derivative norm at most $M_1^2s<1/2$ and center
displacement at most $M_1^2s^2<s/2$. Its unique solution varies
holomorphically on the open $T$ polydisk by local inversion. The
implications of RD12 hold on this sheet by identity from the germ,
including the reflected equations. In the empty block case they
are polynomial identities on a nonempty open set. This deals with
possible other algebraic branches by keeping the eventual *closed*
box strictly inside the two radii.

For $M_2$ as in the text and
$\|L-d\mathcal F(p)^{-1}\|<(100M_2)^{-2}$ one has $\|L\|\le2M_2$.
The error after multiplication by $d\mathcal F(p)$ is below
$1/(10^4M_2)$, so the product is invertible by the geometric
series. If $2\rho<(100M_2)^{-3}$ and the center error is below
$\rho/(100M_2)^3$, then
$$
 \|L\mathcal F(b)\|\le 2M_2^2\rho/(100M_2)^3<\rho/6,\qquad
 \sup\|1-Ld\mathcal F\|\le1/(10^4M_2)+4M_2^2\rho<1/4 .
$$
Round the purely imaginary coordinate and the exchanged pairs
compatibly. Rounding matrix entries to a grid of width less than
the desired induced norm error divided by $2D$ suffices. Take the
radius smaller still to bound the variation by a fixed fraction of
each sign margin and each $|W_i|/|n_j|$ for the residual test
$|e^{Z_j}-W_j|<|W_j|/|n_j|$. The residual vanishes at $p$. All
upper bounds from sums of absolute coefficients on a unit
neighborhood are controlled in advance. Shrinking with these
cruder bounds and rounding the center afresh leaves the displayed
slack and uses only primitive recursively bounded bit lengths.

**RD16. Precision and exhaustion (4339–4378).** For a center argument
of modulus at most $A=\lceil|Z|\rceil$, the stated
$q=10(1+A+p_1)^2$ gives $q+2\ge2A$ and $eA/(q+1)<1/2$.
The successive absolute tail terms are bounded by a geometric
series of ratio $1/2$. Integrating $\log x$ gives
$j!\ge(j/e)^j$, whence the full tail is less than $2^{-p_1}$.
The error after $N=2^{p_1+3}$ terms for $\pi$ is at most
$4/(2N+1)<2^{-p_1}$ by the alternating remainder. This formula
also follows by integrating the finite geometric expansion of
$1/(1+t^2)$ on $[0,1]$ with its signed remainder. For a dyadic
center of common denominator $2^u$ use the Taylor denominator
$2^{uq}q!$, whose bit length is $O(q(u+\log(q+2)))$.
The odd-factor product for the alternating sum has length
$O(N\log(N+2))$. Integer arithmetic by digit operations is
polynomial in these displayed lengths. Even with binary precision
and binary dyadic exponents these bounds are elementary in the
candidate length. Reject inadmissible precision or list encodings.

Use variation bounds on unit balls, with
$2^{2\lceil |Z|+2\rceil}$ an upper bound on the exponential modulus.
Compute the matrix difference at the center **before** estimating
its variation. A complex absolute value is bounded below by the
larger absolute part and above by the sum of the absolute parts,
within factors $\sqrt2$. Apply the upper bound to the resulting
entries before summing rows, leaving strict room by RD15.
The center errors after multiplication are bounded by sums of
entry errors times rational bounds on $L$, with the dimension
factor included. Taking $p_1$ above the binary logarithm of these
factors divided by the remaining positive tolerance suffices. In
particular a large enough precision has a primitive recursive
bound, including for the omitted ratios after clearing $W_j$.
No arbitrary candidate needs an indefinite precision loop. Reject
it if the supplied precision fails to certify strictness. There are
fewer than $2^{b+1}$ binary strings through length $b$. Search
both sides in this order. RD13 excludes all certificates on the
false side and RD14–15 give a bounded certificate on the true one.
The running time is therefore bounded even though the program never
needs the arithmetic threshold.

## Restricted chains and the bounded decision criterion

**RD17. Local hypotheses and box faces (4386–4451, 4518–4529).**
Split each block at its closed cube, using zero off it, and use
independent argument copies before concatenating the chains.
Specializing coordinates to a face preserves the triangular
differentials in the free variables. Inside the closed box, including
its faces, all tests use the specified analytic extensions. There is
no evaluation of a named function in the neighborhood outside its
cube. RD03 applies at finite limits, in particular to the closure
calculation with fixed parameters. At a regular root of a square
system, any $b$ tangent columns to a face are independent. Some
$b$ rows give a nonsingular square restriction. Thus enumerating
all such sublists in each relative open face and filtering by the
full equations and original rank recovers all closed-box roots.
Vertices, empty boxes and fixed coordinates use direct tests or
substitution. This is one same-length layer of open-box calls.
Repeated occurrences of a root are filtered by equality.

**RD18. Release on a circle (4453–4483, 3615–3638).** Put $w=u/v$
on $u^2+v^2=1$, $v>0$. This parametrizes the whole real line
smoothly and bijectively. The $n$ cleared equations and the circle
row together with $\omega$ give full rank in $n+2$ variables.
On $G=u-vf=0$ the identity $G=v(w-f)$ gives $dG=v\omega$ on
the tangent space. Thus all regular crossings have positive
orientation. Only the shorter chain is used for $C$ and its
orientation. At a frontier point $y$, the critical locus of
$R_y$ on $C$ has finitely many values by the smooth partition,
RD03 and constancy on each component. On a small punctured interval
of positive squared radii the map is a local diffeomorphism and
proper. Indeed the inverse image of a compact subinterval cannot
accumulate at a missing frontier point. Its fibers are compact
discrete and thus finite. Local inverse branches extend along the
interval since a finite interior endpoint would have an accumulation
point and a further inverse chart. This gives the arcs and the
transverse sphere count. Distinct incident arcs meet every small
sphere in distinct points. Conversely, a tuple of $k$ distinct points
of one orientation on a common sufficiently small sphere must occupy
$k$ distinct arcs. This proves the diagonal closure criterion with
the endpoint parameter held fixed.

**RD19. Endpoint signs and termination (4485–4529).** At $v=0$ the
value of $G$ is $\pm1$. At a zero end $v>0$, so $w$ is bounded and
the polynomial difference in the last argument is divisible by
$H=w-f$. This gives $dH=\omega+H\sum Q_j dx_j$ with bounded
coefficients. On a short tail each coordinate has finite variation
since the signs of its derivative obtained from the oriented rank
matrix have finitely many components. Hence the integrating factor
$\exp(-\int\sum Q_j\,dx_j)$ converges to a positive finite value.
Its product with $H$ is strictly increasing in the orientation and
tends to zero. Inside a lower zero end $G$ is positive, inside an
upper zero end it is negative. The crossing formula consequently
counts upper ends with $G>0$ minus lower ends with $G\ge0$.
Removing fixed-sign tails leaves a compact curve with boundary.
Local oriented intervals continue to an endpoint or repeat a chart
and close, so each interval contributes the difference of the two
indicators and each circle contributes zero. Only isolated crossings
remain in this compact part. The frontier and sphere systems use one
fewer member, including the new closed rectangle
$[-1,1]\times[0,1]$. At $v=0$ the closure of the open signs
remains available even though the quotient is undefined. The many-copy closure uses
no root-count recursion. Thus lengths descend after at most the
one layer in RD17.

**RD20. Unrestricted arguments and choice (4531–4554).** In RD04
keep all the restricted coordinates in the bounded sets. The
differential rank test uses their analytic extensions even on the
faces. Only the independent exponential rows are added. All
successful regular samples are bounded for fixed input parameters,
using compactification for the other unknowns. By RD17–19 they form
a finite set. Take the first successful disjunct and its first
successful tuple in lexicographic order, resolving a repeated system
index by the fixed list order if the index is also requested.
Recovery by $u/v$ has $v>0$. This rule is a first-order formula,
to which the existential transformation applies. It defines one
output in every nonempty fiber. The stronger assertion about its
auxiliary witnesses uses RD24–25.

**RD21. Scaling and recovering witnesses (4558–4611).** The supplied
majorant $P$ bounds nonzero polynomial tests at every regular square
root on any unit cube in the fixed language, including boundary roots.
First copy arguments shared between unrestricted and restricted slots.
A new equation $u-x=0$ makes the linearized kernel isomorphic to
the old one by eliminating $du$. Scale unrestricted coordinates
by $M\ge1$ integral, using $z=Mt$ and $e^z=(e^t)^M$ on the cube.
This analytic identity preserves the Jacobian rank under invertible
linear scaling. Integer powers and dense expansion have primitive
recursive cost in $M$ and the old lengths. At a zero, clearing a
positive denominator scales the corresponding Jacobian row by that
nonzero factor. For a test one tracks also the upper bound on the
clearing factor. Thus RD11 applies to each critical sample with
bounded coordinates, including samples on faces, with $P$ in
place of RD10. After the row iteration all compactifying $v$ are
bounded away from zero at a successful regular tuple. Complete signs
retain every nonzero test simultaneously. A cleared test divided
back by a product of powers of $0<v\le1$ only increases its absolute
value. Any rational scalar denominator cost was already included
in the gap. This proves both witness bounds of the transfer
statement.

**RD22. Deciding compact problems (4613–4658).** Use RD21 on the
flattened disjunction, after splitting outside cases and weak signs.
Replacing all positive tests by $Q_j\ge\sigma$ for one sufficiently
small dyadic $\sigma>0$ keeps a witness when the disjunction holds
and creates none. On each rescaled closed cube the violation
objective is continuous, and its zero minimum is equivalent to
feasibility. On each fixed sign piece of $Q_j-\sigma$ the objective
is polynomial in coordinates and chain values. Apply the same
critical-locus sample argument as RD11 on the piece containing an
actual minimizer, including lower-dimensional and boundary cases.
This gives a common gap $\gamma>0$ for every positive minimum.

Unit-error approximations on each grid give the integer amplitude
estimate $M$ in the text. At a grid point every true modulus is at
most $M-1$. Bound the gradients by the differential polynomials with
all member moduli bounded by $M$ and coefficient estimates enlarged
by one. The grid sizes tend to zero and $M$ and these gradient
bounds stay bounded by continuity on the fixed compact cubes.
Once gradient bound times mesh is below one, a first exit by any
member on a segment from a nearest grid point would require a
change at least one where integration gives a change less than
one. Thus this terminating preparation provides true bounds. Its
constant cost is for the **fixed** language. There is no asserted
uniform primitive recursive search over arbitrary approximation
programs or arbitrary analytic extensions.

Bound the objective's Lipschitz constant $L_0$ by monomial bounds,
the gradient estimates, and the Lipschitz constant one of the
negative part. Mesh below $\gamma/(8(1+L_0))$ costs at most
$\gamma/8$ in value. Evaluate on that grid with errors less than
$\gamma/8$ by bounding the polynomial sensitivities to all input
values on boxes enlarged by one. The number of points is at most
$(1+2^{u+1})^n$ at mesh $2^{-u}$, with $u$ and the evaluation
precision bounded primitive recursively. The computed minimum is
below $\gamma/4$ in the zero case and above $7\gamma/8$ in the
positive case. The comparison at $\gamma/2$ terminates in the
claimed bit model.

**RD23. Rational specialization (4215–4222, 4661–4666).** On
$[-1,1]$ the exponential and angles are approximated at rational
inputs by the series bounds of RD16, with $|h|\le1$ in the
alternating series. Reciprocal terms for the angle clear with
$1+h^2>0$ and the inverse clearing cost is bounded. RD05–11
therefore imply the bounded separation premise using correction
alone as arithmetic input. The unrestricted angle outside the cube
is handled by the reciprocal identity of RD02, with the inside angle
named by restriction. RD21–22 prove existence of a decision
algorithm from a fixed majorant. The explicit threshold-free
search RD12–16 uses the additional germ assertion.

## Uniqueness, analytic cells and points

**RD24. Unique truth records for bounded tests (4676–4711,
3599–3659, 3661–3679, 4432–4529).** First fix the parameter tuple.
At length zero polynomial elimination determines the exact count
on each system. At higher lengths the shorter lists determine the
frontier points, and incidence counts are quantifier-free by the
diagonal tests. Endpoint signs use the original functions. Sphere
counts in this argument supply a **bound** uniform in the radius,
so no radius witness needs to be chosen. Sorting and filtering
give the new count. There is exactly one strictly lexicographically
ordered list of distinct regular solutions of that length. It
exhausts the system. For a closed box collect all relative-face
lists first. Equality and order on finite tuples are quantifier-free,
including for a zero-dimensional tuple. Predetermine all slots
from the format bounds, impose the count and set unused slots
to zero. Intermediate box limits can use absolute values and
fixed expressions in the given endpoints. For piecewise expressions
disjoint comparisons or a fixed order for ties give unique
auxiliary values. Filtering the full lists of systems from
sampling now gives a unique truth record for bounded existence,
also when no root passes. Boolean operations compute their truth
bit on the joint records. A branch inactive by its bit has all
its auxiliary slots set to zero.

**RD25. Unique real bounds (4713–4731).** At a fixed stage let $r$
be the minimum value on the finite union of the compact graph
closures, with $K$ and all earlier parameters held fixed. If the
union is nonempty then $r>0$ by RD03. No violation of $r_N\ge1/T$
on the original sets implies $T\ge 1/r$ by closure. For $T>2$ the
extra closure test gives equality, because some graph closure
contains $1/T$ and no smaller value is possible. Thus the unique
bound is $\max(2,1/r)$, or two in the all-empty case. Both tests
are bounded with $T$ a parameter. RD24 certifies their truth
values uniquely even when many minimizing points exist. This
uses a real bound, with the original exponential update of RD04.
The cofactor bound can be the maximum of explicit bounds over
the finite final lists, so the last bounded test and every
successive stage have uniquely determined data. Applying the
existential transformation first and these tests last gives
the single pair $(b,y)$ in the theorem.

**RD26. Vertical construction and continuity (4734–4810).**
For any parameter fiber, flatten the existential form and
compactify the ordinary coordinates. Projection back is continuous
on each sign set, including the quotients with positive denominator.
By RD03–04 and the box counts there is a format bound on the total
number of successful samples, hence on the components of all the
sign sets. Their connected images cover the original set, giving
the component bound there. On a line each component is an interval
or point, since omitting a point between two included points
disconnects them. At most twice the component bound suffices for
the finite boundary list. Test every neighborhood for meeting the
set and its complement, and define the ordered boundary vertices by
exhaustive finite first-order lists. Membership on open complementary
intervals is constant by connectedness. Take one simultaneous
lower-dimensional decomposition for the base membership patterns
and the ordered boundary functions. The lifts are graphs and open
strips, including the unbounded strips. Paths lift by continuous
sections and vertical segments. Projection to the successively
free coordinates is a homeomorphism onto an open set by continuous
recovery of the graph coordinates.

At a fixed dimension after the sets step, every lower-dimensional
cell is nowhere dense by induction on the base, or by relative
closedness and empty interior of a graph over an open base.
An open set's boundary has empty interior since every open set
meeting its closure meets the set. This also handles the full
cells and the boundary of the base. Finite unions yield the
boundary assertion for every definable set. For each component
of a definable map, inverse images of rational open intervals
are definable. Off their countably many relative boundaries
the map is continuous, since these intervals form a base.
Every initial open ball in the domain contains a nested sequence
of closed balls of positive radii tending to zero, successively
avoiding those closed nowhere dense boundaries. Completeness
gives a point of continuity. The definable discontinuity set
therefore has empty interior, and its closure also has empty
interior by the boundary assertion. This argument applies in
the free coordinates of each cell.

**RD27. Analytic refinement, components and precision (4811–4890).**
On the domain of each function use the graph with input as
parameter. The choice of RD20 records the selected case and the
whole successful regular tuple. The input occurs polynomially
after RD02. Thus on a fixed case the analytic equations have
invertible Jacobian in the unknowns and are jointly analytic
in input and unknowns near that tuple, including at a face via
local extension. Continuity of the tuple on a cell forces the
same local branch by uniqueness of the implicit solution.
Projection or division by $v>0$ preserves analyticity there.

Refining by all old cells and the discontinuity sets preserves
continuity where obtained. Under inclusion the free indices can
only be lost. If the old cell has a graph in a coordinate, a
subcell cannot have a nonempty vertical interval there. Equal
free indices make the subcell relatively open by the free
coordinate homeomorphism. Thus a subcell contained in the bad
set loses at least one index. The dimension-zero case is
immediate. The depth bound $d+1$ follows. For components use
the graph with an edge when one cell meets the closure of the
other. The two connected cells then have connected union, since
a relative separation would exclude every such limit in the
opposite side. A finite union of cells in one graph component
is relatively closed by the same edge condition, as is its
complement. This proves the component test. Intersection only
of the closures would fail for the two intervals of the punctured
line. Paths of length at most the number of cells suffice, and
the first index in each graph component prevents repetitions.

For rational data discard empty entries by decision. The point
chosen on each remaining component by RD20 is independent of
precision. RD11 on its defining graph gives a bound on its
magnitude since $v$ is bounded below. Double signed powers of
two until an interval $[A,B)$ with integer endpoints contains
the chosen coordinate, using a strict upper comparison. Integer
bisection with equality sent to the lower endpoint gives the
floor, including for negative integers. A further $p$ halvings
give an approximation within $2^{-p}$. The number and bit lengths
of the queried thresholds are bounded by the logarithm of the
magnitude bound plus $p$ and an absolute constant. The graph
formula and comparison can be transformed before any such
threshold is substituted, as used in RD34.

## Counting arrows

**RD28. Level and loop rule (178–198, 8894–8931).**
At level $\mathcal C_j$ the majorant consists of a fixed number
of applications of $x\mapsto2\uparrow^{j+1}x$ at the maximum
of the inputs and a fixed constant. This bounds elementary
estimates at level zero and permits fixed compositions,
products, sums and maxima at every level. If a loop's initial
size and number of passes are bounded by $y$ at level $j$,
and one pass takes $b$ applications at that level, then
$(b+1)y$ applications from one cover the loop. The first
$y$ reach at least $y$, and the rest cover every update.
A fixed number of applications one arrow higher bounds
$(b+1)y$, by first reaching the original input and using
the next application to absorb the fixed number of lower
iterations and the fixed factor. Increase the starting
constant for the finitely many small inputs. One more higher
application executes the bound. The same rule applies to
total list lengths and total time by carrying the accumulated
cost and treating a level's branches together, when the
depth is bounded in advance. It would not justify an
arbitrary loop with a stopping criterion on evolving data.

**RD29. Algebraic and geometric levels (8937–9046, 11003–11182,
22098–22255).** The following checks concern the order and
arity of the size operations, conditional on the respective
geometric constructions. The last column counts arrows per
application, one more than the class index.

| Operation | Iteration charged | Arrows |
|---|---|---:|
| Dense arrays, single elimination step, one lattice pivot | Direct elementary bounds | 1 |
| Elimination, polynomial linear systems, Smith form | Variables on descent and ascent, successive pivots | 2 |
| Algebraic sample, generic projections, triangulation, local module calculations | Coordinate or dimension passes | 3 |
| Paths, maps, resolutions and lifts for a coherent term | Bounded lists or resolution and cochain lengths | 4 |
| Filtration by form degree, presentation, periods | Prescribed degrees and repeated connecting maps | 5 |
| G2–G4 lists and valuations | Word lists, matrix ranks and derivative orders | 6 |
| G5 on a stratum | Original requests and finite expanded diagrams | 7 |
| G5 restart | Dimension of the excluded locus | 8 |
| G6–G8 and R1–R2 processing | Traversal of the resulting list | 8 |

At one lattice pivot, nonzero remainders decrease the positive
pivot and at most its original magnitude many such decreases
are possible. A nondivisible remaining entry can be moved
into the test by adding its row to the cleared pivot row.
A polynomial number of additions and divisions in the
initial magnitudes and dimensions suffices at that pivot.
If $A$ bounds entries including the transformations, one
addition with a multiplier bounded by $A+1$ has new bound
$(A+2)^2$. Iterating this a polynomial number of times in the
magnitudes is elementary even for binary input. The variable
number of successive pivots costs one level. The corresponding
one-variable arithmetic for elimination is elementary by RD02.
On projection and triangulation passes keep factor coefficients,
vertices and roots as variables with their algebraic tests.
Sampling a compatible tuple at the end avoids nesting a sample
loop at every projection dimension. This is valid for size
bounds because all candidate types can be retained with their
conditions, including the product, normalization and
irreducibility tests. For the coherent filtration the
multiple calls in a shorter filtration must be counted.
Batching the columns gives at most $100$ shorter calls and
$100$ further degree operations, bounded by $200^{l+1}$
successive degree operations at length $l$, known before
the loop.

In G4 bound the initial tensor rank before the derivative
loop, then the auxiliary orders $L_*$ before setting the
precision in G5. Expanded divisibility and commutator slots
require no new instance of the forcing construction. Process
the original frame indices in parallel, then the final sums,
intersections and valuation tests. This uses a fixed composition
at seven arrows. The dimension descent uses at most $d+1$
such passes, measured in the original parameter dimension
$d$, including all branches at one depth. It gives the
eight-arrow row. The later chart and cover operations start
from that output, with the leading-coefficient conditions
already included. The G6 coordinate loop and the projection
descent use at most seven arrows per item. G7–G8 and R1–R2
use the earlier calculations on each presentation. The
traversal therefore also costs eight arrows, in succession
with the preceding descent. A new G5 restart within that
traversal would change the estimate.

**RD30. Cuts and propagation (902–925, 9048–9099, 19668–19685, 19851–19868).**
The cut generated by fixed iterates of eight arrows contains
the values of all the estimates with $j\le7$ at inputs in
the cut. The secondary cut in the propagation is generated
by five arrows. For an internal list of length $m$ and
a terminal bound $b$ in the larger cut, the backwards
iteration of six arrows is bounded by
$2\uparrow^7(m+b)$. This follows by spending the first $b$
of the six-arrow applications to reach at least $b$. Each
backwards predecessor exceeds every fixed five-arrow
iterate at the successor, whose starting floor is infinite.
Thus the internal inequality at one index implies the next
by the lower-cut implication at 19680–19685. Internal
induction and variation of $b$ prove the uniform conclusion.
The lower-cut calculation uses the given uniform bounds for
the grid, paths and bands. It does not iterate selection
of geometric seed families or arithmetic embeddings. Fixed
parameter limits, arbitrary replica counts, mesh cardinalities
depending on $k$ and the saturation list are not charged as
cut members. The further numerical decision iterations below
are outside this cut calculation.

**RD31. Real formulas through one complement (9102–9152).**
The cost labels for the formal constructions are justified by
the following stopping data, all chosen before the respective
iterations.

| Operation | Bound on successive stages | Class |
|---|---|---:|
| One chart derivative or the multiplicity bound | Elementary directly, including general differential degree | 0 |
| List of derivatives | Through the preceding order | 1 |
| Smooth partition, 3334–3374 | At most the ambient dimension many rank increases | 2 |
| Rank refinement, 3376–3382 | Repeat only in strictly smaller dimension | 3 |
| Sampling, 3384–3422 | At most the initial dimension many descents | 4 |
| Closure, 3457–3519 | Two extremum calculations, Taylor and elimination | 4 |
| Root bounds, 3640–3658 and 4432–4529 | Descent and ascent, each of depth at most twice the chain length plus two | 5 |
| Logarithmic row bounds, 3703–3869 | Dimension descent, then order and determinant bounds on ascent | 5 |
| Exact count and bounded complement | Assemble signs on root lists and diagonal copies after their bounds are known | 6 |
| One unbounded existential complement | One row per unrestricted exponential argument | 7 |

In the count recursion the formats of the frontier and sphere
systems at each descent are bounded without using the lower counts.
A bound uniform in the sphere radius is sufficient. The descent
and subsequent ascent are successive applications of the loop
rule, each with level-four updates. After those bounds one can
compute the formulas on the same tree with the enlarged lists,
using the diagonal closures without further count calls. In the
logarithm argument the rational separator occurs as a coefficient
in a lower-dimensional frontier calculation. Its format is
uniform in that separator, and the integral bound obtained on
ascent uses only determinants and arc orders. No numerical
maximum of all separator-dependent error constants is required.
The row iteration uses levels at most six at one stage, including
the bounded tests for both conditions on $T$ in RD25.

**RD32. Whole formulas and cells (4003–4025, 4840–4865, 9152–9159).**
Working from the leaves of the original syntax tree costs one
more level, giving $\mathcal C_8$ for existential descriptions.
Appending the uniqueness construction and the graph of the
choice are fixed further compositions at this level. At each
dimension the entire lower-dimensional boundary problem, including
all functions, is passed to a **single** recursive call per
sets-only decomposition. One initial and at most $d+1$ further
decompositions give
$$
 U_d\le(d+2)(U_{d-1}+b)+b
$$
for the number of successive transformations, with $b$ absolute.
After division by $(d+2)!$ the added terms are bounded by
$b/(d+1)!+b/(d+2)!$, a summable sequence. Thus
$U_d=O((d+2)!)$. By RD28 this costs level nine, including the
lists and finite graph paths. The number of cells output at a
given stage affects the total description size passed to the
next transformation, but never controls the recursion depth.

**RD33. Numerical order of operations (9161–9201).** A scalar box
limit, endpoint denominator or dyadic slicing level can be
represented by one real coefficient when bounding the formal
format in RD07–10. Closing, differentiating and taking determinant
tests give at most a level-four format change before descending
to fewer functions. Along any path the number of functions
decreases, even for the second group of smaller calls. The
second group uses the enlarged *value* for a slice as a
coefficient, so no descendants of the first group become its
variables. The resulting dimension estimates including a restored
evaluation are at level five. The rows, $N$, all powers in
$r_N$ and all formats in RD04 can likewise be bounded before any
numerical choice of $T,K$. Include both existential forms of
all threshold comparisons with the threshold a free parameter.
This gives a common dimension $D_0$ at level nine, including
every final use of the germ theorem, before inserting the
arithmetic exponent.

Adjoin the one extra input $c(D_0)$, which bounds $c(D)$ by
monotonicity for all those calls. With that input, powers
$H^{c(D)}$ are covered by elementary operations. The common
update of RD10, now including actual coefficient arithmetic,
uses level four. Its at most $4\cdot2^m$ iterations cost level
five. Closure and critical sampling have lower levels. RD11
therefore uses at most level seven for all successive row
updates, final boxes, strict signs and determinants. In
particular no iteration of the computation of a new arithmetic
exponent at a size depending on the previous exponent is needed.

**RD34. From size to bit time (9203–9224).** The certificate and
precision costs of RD14–16 beyond these sizes are elementary in
the enlarged inputs. Per candidate polynomial elimination
costs at most level one. Exhaustion through the bounded length
multiplies that common per-candidate time by an elementary
factor. For RD27 first bound all threshold lengths and the
number of threshold queries using the graph of the point and
RD11. Each specialized query is then decided on a formula
pair whose formats were included in RD33. Adaptivity of the
threshold values only requires the product of the number of
comparisons and a common time bound for one. The combined bound
is at level nine. Since
$c(D_0)=(2\uparrow^8)^{[c_*(D_0+1)]}\max(D_0,c_*)$
has a level-eight bound in $D_0$ by RD28, the final composition
retains level nine as a function of the original length $L$.
In the iteration defining $2\uparrow^{11}(L+C)$, $L$ steps of
ten arrows from one reach at least $L$. An absolute number
of extra steps covers the fixed starting constants and fixed
number of ten-arrow applications. This proves the bound for
decision and points with $p$ counted in unary. No assertion
of a particular numerical $C$ is needed for this conclusion.

## Explicit exponents for the size estimates

**RD35. A single update and polynomial projection (9226–9305,
4919–4938, 4944–5075).** These estimates are for heights,
dimensions and exponents of mathematical objects. In particular,
on a long input they do not bound the time to read it. Write
$h\ge2$, $v\ge2^{20}$, $Z=h^v$ and $A=(1000v)^{1000}$.
For a size variable measured as a magnitude, height or logarithm
as specified at 9256–9265, a bound $Z^A=h^{vA}$ fits the update
$v\mapsto U(v)=2^{2^A}$. Include all variables of each calculation
before using the monomial count, including value slots.

There are at most $(2Z)^v$ monomials at degree at most $Z$.
A determinant of side $b\le2Z$ has at most
$b!(2Z)^{vb}$ expanded products and degree at most $2Z^2$.
At finite places take the maximum coefficient norm, enlarged
to one, to the power $b$. At infinite places multiply by that
product count. A joint logarithmic height is at most the sum
of the individual heights, and there are at most
$4Z^2(2Z)^v$ coefficients in the matrix. These give the bound
of 9278 with its allowed factor four. Evaluation adds the
degree times the sum of the argument heights and the log
monomial count. For sup norms use log coordinate bounds on
the box. At each projection the derivative list has size at
most $Z(Z+1)$ and each derivative costs at most $\log Z!$
in extra height. All pairs and degree choices, sums of $2Z$
products for a Gram entry and one characteristic determinant
are covered by three such updates. A single projected polynomial
needs at most two old coefficient fields. A lift chooses at
most two roots over its sample field and their midpoint when
needed. The extension degree from the roots is at most $Z^2$
once the selected coefficient fields have been joined. The
number of vertical cells is at most twice the sum of degrees
plus one. For realized sign patterns use this polynomial cell
count on independent value slots at 5093–5097. Counting *all*
formal patterns of a long list by three to its length would
not give the asserted power estimate.

**RD36. Orders, derivatives, fields and regular gaps (9306–9347,
5099–5151, 5170–5229, 6947–6969).** In the real size calculations
$r\le2v$, $n\le v$, $\alpha\le3$ and $b\le Z$. Thus the
base-$Z$ log of the multiplicity bound is at most
$4v^2+v+2v\log_Z(6v+vZ+1)<100v^2$. Increase the parameter
to include this order and the fixed chart field and denominator.
The derivative numerator rule at 5107–5110 adds at most $2Z$
to the degree per step and increases the denominator exponent
by two. The bound $4(Z+1)^2$ covers the degrees through order
$Z$. The repeated numerator occurs linearly in each term, so
the log height increments are additive. For the fixed vector field
and common denominator, there are at most $v+1$ relevant
polynomials each with at most $(2Z)^v$ coefficients. The
placewise product estimate gives the stated
$4(v+1)(2Z)^v Z$ contribution. Dimension, degrees, monomial
counts at degree $4(Z+1)^2$ and the current denominator
exponent add less than $100(v+1)^2\log(2Z)$ per step.
Multiplication by $Z$, division by Taylor factorials and
$(Z+1)^v$ multi-indices are covered by the update. Fixed
ordering of differentiations is legitimate by analytic
commutation. A chart uses at most $v$ selected rows and the
tested polynomial, with field degree bounded by $Z^{v+1}$.
Selecting up to $v$ rows and columns or recording the first
nonzero derivative has only polynomial cost in $Z$ for each
fixed $v$. One never forms the compositum for all possible
branches.

For the linear calculation the monomials through degree equal
to the field degree span, since a stationary span is stable
under all generators. A selected monomial has height at most
$Z^2$, and the trace adds at most $Z$ conjugates. Clearing
rational denominators uses the sum of their heights. The
cofactor calculation is an instance of RD35. Real and imaginary
parts use the conjugate fields and $i$ with only a product of
the relevant field degrees. In the regular-gap argument the
remaining exponential coordinates have radius $H+1$ and the
released value has positive lower bound $2^{-2H-4}$. Upper
and reciprocal logarithms of these bounds are at most
$2H+10$. Other coordinates may be exponentially large but
enter via their logs in polynomial estimates. The complex
radius $1/8$ keeps the angle derivatives bounded as in RD06.
A separating dyadic grid needs at most the sum of the binary
logs of the magnitude and inverse distance, allowing rounding
and a strict interior point as in RD09. Four times the sum
of the corresponding nonnegative natural logs plus ten
covers this cost. The exceptional operation is the arithmetic
gap itself, which may multiply the exponent by $c(d)$ after
$d$ has been fixed.

**RD37. Dimensions before sizes (9349–9386, 5650–5680,
5734–5769, 5807–5869, 5890–5926, 6126–6220).** One needs a
bound independent of $h$, including for temporary sign and
sample calculations. Let $w_0=3v$ and use at most $3v$
levels, since padding cycles through three types. A cut root
uses at most $w+2$ coordinates. Combining two such roots, a
midpoint and one original regular tuple takes at most
$4(w+2)$. The diagonal two in the midpoint equation preserves
rank, also when the two values agree. A frontier step appends
at most two such tuples to the previous set, with no new
sample variables. There are at most $3v+1$ such steps at
one level. This is covered by
$w_{i+1}=200(v+1)(w_i+2)$. Specifying a position by a
cardinality predicate costs one additional quantified
coordinate. Its integer threshold never enters the
projection as a polynomial coefficient. For the sample use
previous records, at most two actual cuts and a midpoint
coordinate per lift. Allowing a factor $100(v+1)^2$ covers
those records. The regular gap adds one coordinate per
released function, thus at most doubles the starting count.
The encoding in RD06 is then covered by $10(N+2)$ for the
respective dimension $N$. The closure tests substitute the
Taylor coefficients before polynomial elimination and only
use the fixed tuples of center, values, parameters, point and
radii. They need no separate variables for all Taylor terms.
Including the stated factor $1000$ for temporary operations,
the total is below
$$
 10^9(v+1)^4[400(v+1)]^{3v+2}<U(v)=d.
$$
The last inequality follows by taking binary logarithms, since
the log of the displayed smaller bound is at most
$100(v+1)^2$ while $\log_2 U(v)=2^{(1000v)^{1000}}$.
Each individual description on a long list has these bounds.
In particular $d$ is available before any invocation of $c(d)$.

**RD38. Number of updates (9388–9434).** With
$p=(10^6d)^{100}$ there are at most $d$ projections and $d$
lifts per polynomial calculation. The $1000(d+1)^2$ budget
allows separate estimates for the derivative list, Gram
entries and determinants, arithmetic counts, root fields
and sample heights, and multiplication of the branch counts.
In an increase of rank use the preceding sign calculation
and a further $1000(d+1)^2$ for the fixed order, pivots,
derivatives and critical conditions. The direct additive
bound in RD36 covers an entire order list in these updates.
There are at most $d$ rank increases, $d+1$ repetitions for
constant rank and $d+1$ descents for sampling. Closure needs
two extremum calculations in succession and one Taylor and
projection calculation. Even $10^7(d+1)^7$ updates for these
nested operations fit $p$. On simultaneous branches take
maxima of sizes and multiply by an upper bound on the number
of children if a combined list is needed. For long formulas
keep different projected descriptions separate, as at
6168–6195. In particular no simultaneous field for the entire
original list occurs in this count.

A regular gap has at most $4\cdot2^d$ successive stages by RD10.
A cylindrical construction has at most $d$ levels with at most
$d+1$ frontier steps per level. Each step combines a bounded
number of lists, label comparisons, closure and sampling. The
return uses the same number of levels before the one regular
gap estimate. Charging $100p^2$ per stage, even
$$
 100p^2\bigl(4\cdot2^d+4(d+1)^2+10\bigr)<2^{p^2}
$$
for the indicated $d$. Each update can use the common
$c(d)$ since the dimensions were bounded in RD37.

**RD39. Conversion to the explicit allowance (3054–3086,
9431–9447).** Put $\Phi(v)=2\uparrow^{11}v$. The comparison
at 3054–3086 with $n=d$ gives
$c(d)\le2\uparrow^{10}(d+3)$, since the initial
$\max(d,c_*)$ is no greater than $\max(2d+1,c_*)$.
For $v\ge2^{20}$ one has $(1000v)^{1000}<2^v$, by taking
binary logs at $2^{20}$ and bounding the derivative of the
left log by $1000/(v\log 2)<1$ thereafter. Hence $d$ is
below three ordinary exponentials from $v$. Also
$p^2+2<2^d$ by the same comparison. Consequently
$2^{p^2+2}+d$ and $2d+3$ are below ten ordinary
exponentials from $v$. Even the first
$\lfloor v/2\rfloor-1$ iterations of ten arrows from one
exceed this tower. Indeed ordinary exponentials already suffice,
using $\lfloor v/2\rfloor-11$ doublings to reach $v$ before
the last ten exponentials. At the next iteration the value $y$
therefore exceeds both $2^{p^2+2}+d$ and $c(d)$.

One further application of ten arrows gives $y$ iterations
of nine arrows from one. The first $\lfloor y/2\rfloor$
reach at least $y$, again by doubling. For $t\ge y$ a
further application dominates $U(t)c(d)$, since even four
ordinary exponentials from $t$ dominate the product of $t$
with three such exponentials, and nine arrows dominate
that fixed tower at these inputs. More than $2^{p^2}$
steps remain. This verifies the common allowance
$\Phi(v)$ for the whole procedure, including the arithmetic
multipliers.

**RD40. Use of the allowance (9232–9254, 9449–9502).** These
checks address the size substitutions in the applications.
The geometric rank, ideal and torus assertions are separate
dependencies.

* At 6419–6454 at most $D$ selected polynomial rows, their
  conjugates and $i$ use a field of degree at most $2H^{2D}$.
  Use a first allowance for the real chart, cleared minors
  and derivative estimates, then one each for the analytic
  cell and the simultaneous avoiding sample at 6456–6491.
  The latter uses $h=H\log(2B)$, which covers the added
  logarithmic heights. The number of excluded linear forms
  does not enter by RD37. With $E\ge\max(10,D,c(D))$,
  $K=H^{E^6}$ and $B=K^{c(D)}$,
  $\log(2B)\le 2E^7\log H$ gives
  $(H\log(2B))^E\le K^{1/8}$ by the displayed inequality
  at 6502–6503. The exponent $E^6c(D)$ costs one further
  allowance. The initial complex partition and the final
  product of exponents in the dimension case cost two more.
* For 6577–6608 the sample and Lipschitz bound may use
  $H_\infty$, with
  $H_\infty\log(2H_\infty)\le H_\infty^3$ for the sample.
  The ambient rank equations and their cleared minors use
  $H$ before substitution. With $c'=c(D,4Eu_0)$,
  if $H^{Ec'}>H_\infty$ the existing bound
  $H_\infty^E$ is below $H^{E^2c'}$. Otherwise
  $(H_\infty^{4E})^{1/(4Eu_0)}=H_\infty^{1/u_0}$
  and the sample-avoidance cutoff $H_\infty$ contains
  both terms of the new bound. This explains why ten
  preliminary allowances suffice for choosing $E$ prior
  to computing $c'$.
* At 6932–7004 and 7034–7064 use polynomial sampling
  followed by the order, derivative and trace estimates in
  RD36. The added derivative equation has size bounded by
  powers of $K+R$ before the rank calculation. The as-yet
  missing row costs $2+\lceil\log(2R_0)\rceil$ for its
  linear test. The two tests of a known row have degree
  at most $1+aM$ and coefficient logs at most $\log(2M)$.
  This ordering keeps the missing norm out of the
  polynomial degree. The rank estimate above and a possible
  preliminary smooth partition keep the composition below
  twenty allowances.
* At 8174–8259 the first polynomial sample has size measured
  with $h=R$ since $R>H^{\beta(a)}$ with $\beta(a)\ge1$.
  Its log moduli are bounded by field degree times height
  via the product formula. The extra ten covers the branch
  margin, with imaginary parts initially at most $\pi$ and
  then at most four on a small patch. The full binomial list
  has degrees at most $aR$. For a later chart only the
  known binomials have degree cost $aM$, and the equations
  of the full list on the logarithms have coefficient
  cost bounded by $\lceil\log(2a(R+1))\rceil$. Thus $h=K$
  of 8222 suffices there, with the same individual-field
  convention. The linear span reduction, chart, sample,
  logarithmic estimate and final products fit twenty
  allowances.

These are successive allowances applied to **output** parameters.
Even after the initial increase by $2^{20}$ and the prescribed
preparatory compositions, $1000$ iterations in
$\mathfrak b(N)=\Phi^{[1000]}(N+2^{20})$ cover the uses
above. The size verification does not infer a uniform exponent
from any search at a single height.

## Findings and limits of this check

* **RD-F1.** A real isolated root alone would not suffice for
  the graph correction. RD06 checks the complex neighborhood
  and the angle branch, RD08 orders the endpoint determinant
  before the extra evaluation, and RD14 uses the full isolating
  equations to obtain a square germ.
* **RD-F2.** The exact implication is for every solution of
  the polynomial list in the polydisk. RD15 verifies the
  single-sheet argument giving that assertion at controlled
  radius. RD16 checks slack for rational enclosures and a
  finite rejection rule at the candidate's precision.
* **RD-F3.** The arbitrary restricted language has conditional
  numerical transfer only. The fixed-language preparation in
  RD22 and the rational specialization in RD23 delimit the
  uniform claim. The syntactic strong completeness and cell
  constructions do not use an arithmetic decision at real
  parameter values.
* **RD-F4.** The numerical arrow count depends on first
  bounding symbolic dimensions and treating thresholds as
  parameters. RD33–34 verify that order. RD35–40 separately
  concern powers in the enumeration estimates. They use
  individual atom bounds and no restriction on the total
  number of atoms.

No unresolved application mismatch was found in the stated
scope at this revision. The conclusions here depend on the
incoming results identified above at their stated strengths.
This is a mathematical application check and does not certify
an implementation or the independent proofs of those inputs.
