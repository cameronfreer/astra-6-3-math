# Closed null escape and finite products of endpoint factors

6 November 2026, local date. Author derivation, without independent
review or formal verification.

A random parameter escapes every closed null set coded in the old
terminal Hechler extension. This gives a lifting theorem for continuous
Cohen readers and proves the prepared Knaster quotient theorem for
finite tuples of endpoint outputs with arbitrarily dependent dominating
parameters. Countably many such outputs behave differently: in an
explicit example they recover the entire intermediate algebra.

## 1. Closed null escape

Let X be Baire space, Cantor space, or a finite product of these spaces,
and let nu be an M-coded Borel probability on X.

**Theorem 1.** Suppose M subset N are transitive models in the forcing
setting, x in N is nu-random over M, and d is full ordinary Hechler
generic over N. Then x belongs to no closed nu-null set coded in M[d].
Consequently it belongs to no F_sigma nu-null set coded there.

Nullity always refers to the full interpretation of the old measure.
The theorem does not claim that x is random over M[d].

Proof. Take an old Hechler name for a closed nu-null set [T]. If
necessary restrict to an old condition in the induced generic and
make the name empty off that condition. It is now forced everywhere
to be closed and null. For each finite node v choose a countable old
maximal antichain deciding v in T, with negative part A_v^-.

For a terminal stem t define

    R_t(z,f) iff for every n and q in A_(z|n)^-,
                         (t,f) is incompatible with q.    (1)

Use simultaneous finite levels for a finite product X. The relation
is closed: any failure has a finite prefix and a finite compatibility
witness. It is upward in f. Old countable Hechler antichains remain
maximal in full Hechler forcing over N, since a condition missing
one would be an analytic witness already available in M. Thus (1)
is equivalent to (t,f) forcing z in [T], including for new z,f.

For an old f, let p=(t,f). The section R_(t,f) is the body of the
old tree U_p={v:p forces v in T}. The condition p forces its full
interpretation into [T]. Its nu-measure is therefore zero already
in M. Indeed the measure of an old closed tree is the infimum of
the measures of its countable unions of level cylinders, and these
are old real numbers with the same values after forcing.

The probability version of upward projection now gives

    nu({z:exists f R_t(z,f)})=0.                           (2)

For completeness, if this analytic projection had measure a>0,
choose a universally measurable witness f_z. For each n choose g(n)
with nu({z:f_z(n)>g(n)})<a 2^(-n-2), measuring within the projection.
A set of measure at least a/2 then has f_z<=g pointwise. Upwardness
puts it in R_(t,g), a contradiction. This is the same selection
argument as the probability form of Lemma 1 in
[the gauge note](hausdorff_gauges_for_mixed_comparisons.md),
SHA-256 `C70E44756BC9531256957BAA5F94148A9A6723179D21FA346D1511C1E5C24A89`.

The analytic null projection has an old Borel null envelope, so x
avoids it. If x belonged to [T] after full Hechler forcing, the truth
lemma over N would give some (t,f) with R_t(x,f), contradicting (2).
Countably many closed pieces give the F_sigma assertion. QED.

Unlike the earlier gauge escape statements, this needs no metric
smallness beyond nullity for the specified measure, and the closed
set need not be compact.

## 2. Lifting a continuous reader through the terminal step

Fix an M-coded continuous map Phi:X times 2^omega -> 2^omega. For a
closed nowhere-dense Z and a finite binary word s put

    C_(Z,s)={z:Phi(z,[s]) subset Z}.                       (3)

This is closed, since its complement is the projection of an open
set. Assume that in M

    nu(C_(Z,s))=0 for every closed nowhere-dense Z and s.  (4)

Condition (4) is equivalent to Random_nu*Cohen making Phi(x,e)
Cohen over M. A positive-measure capture set gives a positive
condition forcing failure. Conversely, if Phi(x,e) lies in Z, the
closed preimage of Z contains the Cohen real e and therefore has
nonempty interior containing e. This yields (3) for some s.

**Theorem 2.** Under (4), if x is nu-random over M, N contains x,
d is full Hechler over N, and e is Cohen over N[d], then Phi(x,e)
is Cohen over M[d].

First, (4) persists to forcing extensions. Code Z by a pruned binary
tree T. The set in (3) is the decreasing intersection of the sets
requiring every output through level n to lie in T. For fixed n its
measure depends on finitely many bits of T. Thus its measure is a
Borel function of T. Being a pruned nowhere-dense binary tree is
also Borel. Existence of a T violating (4) is an analytic nonemptiness
assertion with old parameters, so a new witness would imply an old
one. Hence every M[d]-coded C_(Z,s) is nu-null.

By Theorem 1, x avoids all these closed sets. If Phi(x,e) belonged
to an M[d]-coded closed nowhere-dense Z, Cohen genericity over N[d]
would put a cylinder [s] inside its closed preimage and give
x in C_(Z,s), a contradiction. QED.

There is a version allowing a terminal-dependent continuous map
Phi(z,d,e). It suffices to assume that old Hechler forcing on d makes
Random_nu*Cohen send this map to a Cohen real over M[d]. Then the
sets C_(d,Z,s) are closed and nu-null in M[d], and Theorem 1 gives
the same conclusion with the random parameter placed before the
full terminal Hechler step. This is a sufficient criterion, not a
claim that every actual mixed reader admits such a measure.

## 3. Finite products have null capture sets

Use the fixed old injective prefix code, with code(w)>|w| and
code(w)>max(w), even-valued. For y in Baire space put

    f_y(k)=code(y restricted to k+1),
    T_y={z:no k has z on [k,f_y(k))=0 and z(f_y(k))=1}.

Let Psi_y be the canonical homeomorphism of Cantor space onto T_y.
Fix a positive integer m and a probability lambda on (omega^omega)^m
whose marginals satisfy, for finite words v of positive length,

    lambda_i([v]) <= C_i 2^(-|v|),   i<m.                 (5)

No independence of these marginals is assumed. Consider the
continuous product map

    Phi((y_i),(e_i))=(Psi_(y_i)(e_i):i<m).                (6)

Identify each finite Cantor product with Cantor space when applying
Theorem 2.

**Lemma 3.** For every closed nowhere-dense Z in (2^omega)^m and
every nonempty basic product cylinder U in the input (e_i)-space,

    lambda({(y_i):Phi((y_i),U) subset Z})=0.              (7)

Proof. Choose r=(r_i:i<m) outside all finite-coordinate translates
of Z. Compactness supplies h(n)>n such that Z has no point agreeing
with every r_i on [n,h(n)). This is the finite-product form of
Lemma 1 in
[the endpoint capture note](endpoint_tree_capture_dichotomy.md).

If the local product range for (y_i) is contained in Z, choose in
each coordinate a bridged prefix ending in 1 whose continuation by
ones lies in the corresponding local part of T_(y_i). Such prefixes
exist by the bridge argument in that same note. For all sufficiently
large n, continue these prefixes by ones to n, then by r_i on
[n,h(n)), and by zeros afterward. The resulting vector avoids Z.
Consequently at least one coordinate violates its endpoint constraint.
That violation must have a start k>=n and an endpoint f_(y_i)(k)<h(n).

Let U_i(n) be the union of the cylinders [w] with |w|>n,
code(w)<h(n), and

    r_i on [|w|-1,code(w))=0,   r_i(code(w))=1.

There is at most one such w of any given length, because its code
would have to be the first 1-position of r_i after that fixed start.
Hence (5) gives lambda_i(U_i(n))<=C_i 2^(-n). Every captured tuple
belongs, for some N, to

    intersection_(n>=N) union_(i<m) {y:y_i in U_i(n)}.

The measure of this set is at most inf_(n>=N) sum_(i<m) C_i 2^(-n),
which is zero. A countable union over N proves (7). QED.

Theorem 2 now shows that a lambda-random parameter tuple, followed
by full Hechler over any model containing it and an independent
finite tuple of Cohen inputs, produces a tuple jointly Cohen over
the old terminal model.

## 4. The actual finite mixed quotient

Assume MA_(omega_1)(sigma-linked). Use the actual two-Hechler algebra
B, the intermediate B_0=RO(H_x*H_d^full), and the normalized fresh
branch generator e giving D=<B_0,e>, exactly as in
[the random comparison proof](random_comparisons_for_endpoint_tree_quotients.md),
SHA-256 `CBEB5554C5DFE872DA241D4C5F5807FAFBB35C8B8CB52BEF3C60571BF3A0B204`.
Let A=RO(H_d^M). Split e by an old homeomorphism into a sequence of
Cohen coordinates (e_i:i<omega), jointly generic over B_0.

For i<m let dot y_i be any H_x-name forced to dominate M and put

    c_i=Psi_(y_i)(e_i),   F_m=<A,c_0,...,c_(m-1)>.

**Theorem 4.** The finite tuple (c_i:i<m) is Cohen over M[d], with
possibly restricted support. F_m is a relative Cohen factor of B
over A, and F_m forces B/F_m to have precaliber omega_1.

Use
[the simultaneous measure theorem](simultaneous_measures_for_dominating_names.md)
with b_(i,n)=2^(-n-1). For any selected Boolean diagram of size at
most omega_1 it gives an input probability nu preserving the required
antichains and positive witnesses. The joint evaluated law lambda
of the finitely many Y_i satisfies (5). The parameter tuple is
lambda-random when the input is nu-random. Lemma 3 and Theorem 2
therefore make the evaluated output tuple Cohen over M[d] in the
random comparison.

This also proves Cohen genericity in the original D. If it failed,
choose a positive b forcing the tuple into an old-terminal name Z
for a closed nowhere-dense set. Retain b, the tuple's prefix values,
the tree-membership values for Z, and all inequalities saying that
b forces each prefix into that tree. This is a countable selected
diagram. Its image preserves positivity of b and those inequalities,
contradicting Cohen genericity in the comparison just proved.

For the quotient, use the selected diagram for an arbitrary named
omega_1-family, including its finite-meet projections to F_m. The
same measure and lifting argument supplies the required complete
comparison homomorphism. If the original tuple has restricted
support, include the countably many zero rectangles covering the
kernel of A*Cohen -> F_m. The comparison then factors through the
actual F_m, as in Section 6 of
[the arbitrary-parameter proof](evaluation_measures_for_arbitrary_dominating_names.md),
SHA-256 `B8183C9D7BC8C255ED595A6CC744D79F0FF4EC3AEDC72D15DD0E28C0AB415BCE`.

The strong-caliber comparison and upper-projection argument yield
precaliber for D/F_m. The retained fresh-branch theorem gives
precaliber for B/D independently of these readers. Their composition
proves the assertion for the whole B/F_m. QED.

This proves joint genericity, not merely individual genericity of
the coordinates. It permits identical parameters y_i=x as well as
arbitrary dependence between distinct dominating parameters.

## 5. A countable limit recovers the intermediate algebra

Take y_i=x for every i<omega and c_i=Psi_x(e_i). Let F_m be as above
and put F_infinity=<A,c_i:i<omega>, with complete generation in B.

**Theorem 5.** Every finite F_m is the full-support relative Cohen
product A*Cohen^m and forces B/F_m precaliber. But

    F_infinity=D,                                      (8)

and D is not a relative Cohen extension of A.

For full finite support, given an old terminal condition and finitely
many output words, force x(0) larger than all their lengths. Every
relevant endpoint code then exceeds those lengths. The words can
be realized freely by the corresponding independent e_i. Thus no
nonzero rectangle in the finite product has zero image. Theorem 4
supplies its completeness and the quotient assertion.

The countable tuple itself is not product-Cohen, even over M. For
j<omega put l_j=code((j)) and let Q_j be the proper clopen set of
binary reals which do not begin with l_j zeros followed by a 1.
Every c_i lies in Q_(x(0)). Hence

    (c_i:i<omega) belongs to union_j (Q_j)^omega.        (9)

Each (Q_j)^omega is closed nowhere dense in the countable product:
a basic open restriction leaves a fresh coordinate free to lie
outside Q_j. Formula (9) is an old meager set.

There is a stronger recovery statement. The sequence (e_i) is dense
in Cantor space, since the Cohen product meets the dense requirement
that some fresh coordinate enter any given cylinder. Therefore
the closure of {c_i:i<omega} is exactly T_x. Its tree code is
definable from the sequence (c_i).

For l<omega let r_l be l zeros followed by ones forever. Directly
from the forbidden-pattern definition,

    r_l not in T_x iff l belongs to range(f_x).          (10)

An endpoint below l has output bit zero. An endpoint above l has
an earlier 1 in its proposed zero run. Thus only equality can cause
a violation. The old inverse prefix code applied to range(f_x)
recovers every initial segment of x, and hence x itself. Knowing x,
invert Psi_x on each c_i to recover every e_i and then e. Together
with A these generate D. This proves (8).

Finally, if D/A were Cohen, M[d,(c_i)] would be M[d][c] for a real
Cohen over M[d]. It contains the M-dominator x. Corollary 5 of
[terminal domination transfer](terminal_domination_transfer_and_cohen_reduction.md),
SHA-256 `DC93837E1583645ABC98855A04992D8FD0136A395DF46B84B841F33FA1E8FE9F`,
says that every such dominator in M[d][c] dominates the whole
preterminal model M[b]. But x+1 belongs to M[b] and is not eventually
below x. This contradiction shows that D/A is not Cohen.

The finite product embeddings are compatible with their standard
coordinate inclusions. Their union nevertheless fails to embed the
countable Cohen product completely, as (9) explicitly witnesses.
Complete generation at the limit adds the recovered parameter.

## 6. Consequence for the repair

Finite tuples now form a proved class of actual mixed Cohen factors
with Knaster quotients under the stated preparation. The closed-null
lifting theorem also gives a sufficient test for other continuous
readers with an independent Cohen input.

The countable-limit example rules out an automatic passage from all
finite relative Cohen products to their completely generated limit.
It is not a non-Knaster quotient over a relative Cohen factor: the
limit in (8) is no longer such a factor. Arbitrary mixed Cohen readers
and the global closure required for Shelah's repair remain unresolved.
