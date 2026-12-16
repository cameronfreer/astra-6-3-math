# A continuous terminal-selected homeomorphism can destroy Cohen genericity

18 October 2026. Author-complete; submitted for independent review.

The finite-block permutation transfer theorem cannot be extended to
all Borel families of Cantor homeomorphisms without an additional
hypothesis. The counterexample below is a continuous family. Its
output is not Cohen, even when the initial factor itself is Cohen
and its remainder is trivial. It is therefore not a counterexample
to the open conditional assertion where the output is already
assumed to be full-support Cohen.

## The family of homeomorphisms

For m in omega define a permutation pi_m of omega by

    pi_m(k)=2k                  if k<=m,
    pi_m(k)=2(k-m)-1            if m<k<=2m+1,
    pi_m(k)=k                   if k>=2m+2.                     (1)

The first interval maps onto the even numbers through 2m, the
second onto the odd numbers through 2m+1, and the remaining numbers
are fixed. Thus pi_m is a finite permutation. Both it and its
inverse extend to the one-point compactification omega+1 by fixing
infinity.

For x in 2^omega with infinitely many zeros, write its successive
completed runs of ones as

    x=1^{r_x(0)} 0 1^{r_x(1)} 0 1^{r_x(2)} 0 ... .

Zero-length runs are allowed. If x has only N zeros, use the same
finite list of completed runs and then an infinite run of ones.
For b in omega^omega define H_b(x) by replacing the nth completed
run length k by pi_{b(n)}(k). In the finite-zero case transform the
finite completed-run list and retain the final infinite-ones tail.
The finite-zero points are generally moved; they are not fixed
pointwise.

Each H_b is a homeomorphism of Cantor space. Its inverse uses
pi_{b(n)}^{-1} on the successive run lengths. At a point with
infinitely many zeros, any finite output prefix is fixed after
specifying finitely many completed input runs. At a point with
finitely many zeros, sufficiently long finite approximations to
the final infinite run are mapped to arbitrarily long finite runs,
because each pi_{b(n)} is the identity above a finite bound. This
proves continuity at those endpoints as well. The same proof
applies to the inverse.

The family is continuous as a map from omega^omega into the usual
homeomorphism group of Cantor space. Indeed, the first l output
digits use at most l+1 run transformations. If b and b' agree on
their first l+1 entries, then H_b(x) and H_b'(x) agree on their
first l digits for every x. The same statement holds for the
inverses. This gives continuity in the uniform metrics for both
maps and inverses. In particular, (b,x)->H_b(x) is jointly
continuous and the family has an old Borel code.

## The actual full-Hechler calculation

Work in a transitive ground model M. Let I be any ccc forcing with
a specified initial Cohen real a, and let

    B=RO(I*H_b^full).

There is no hypothesis on I/C_a needed for this example. Since a
is Cohen, it has infinitely many zeros. Its run-length function
r_a belongs to the I-extension. The full terminal Hechler real
eventually dominates this particular old function. Consequently
for all sufficiently large n,

    r_{H_b(a)}(n)=pi_{b(n)}(r_a(n))=2r_a(n).                    (2)

For N in omega let K_N consist of all binary reals having no odd
completed run at any index n>=N. This definition permits a final
infinite run. Each K_N is a ground closed nowhere-dense set.
Failure is witnessed by a finite prefix ending with an odd
completed run, so K_N is closed. Every finite binary prefix has
an extension completing an odd run at some index at least N,
so K_N has empty interior.

Equation (2) therefore gives

    B forces H_b(a) belongs to union_N K_N.                     (3)

The union is one fixed ground meager F_sigma set. In particular,
the actual output c=H_b(a) is not Cohen over M.

This applies already to I=Cohen. It also applies inside the actual
pure-Hechler iteration by taking a to be parity of its first
Hechler real and b a subsequent full Hechler real. All the bounds
used in the argument are legitimate old-real bound names there.

## The precise retained-stem obstruction

The failure is visible at one terminal stem, without a statement
about an infinite generic profile. Let u have length L, and take
any legitimate initial condition, together with the terminal bound

    F(n)>=r_a(n) for every n.

The Hechler condition (u,F) is legitimate. Existing stem entries
do not have to satisfy their own bound. Every new generic entry
b(n) at n>=L does satisfy it. Hence this actual condition forces

    H_b(a) belongs to K_L.                                    (4)

There are finite output extensions witnessing an odd completed
run at an index n>=L; every such extension is incompatible with
(4). Producing an odd transformed run at such an index requires
r_a(n)>b(n), by (1). Strengthening the initial Cohen condition
cannot make that inequality compatible with the retained bound
F>=r_a, because F follows the same initial real.

This is the missing output-lifting step in a direct attempt to
reuse the finite-block proof. A finite-block inverse chooses new
input values independently of the arbitrary terminal bound and
then invokes persistence of a finite old output label. Here the
terminal bound can track the new input run itself. The homeomorphism
has unbounded run-length permutations, and the bound eliminates
the required output pattern for every possible initial extension.

For comparison, in the fixed product Cohen_a times H^M, the same
Borel expression H_b(a) is Cohen over M. Commute the product: a is
Cohen over M[b], and H_b is a homeomorphism in that model, so its
image is Cohen there. This fixed product is not a complete
presentation of Cohen_a*H^{M[a]} preserving both a and b.
In particular, the new bound r_a is available in the latter and
does not belong to the fixed old Hechler factor. The comparison
does not contradict preservation of individual M-old Hechler
maximal antichains in a full extension. It would require the
stronger joint product completeness, which is false here.

Thus an auxiliary relation suggested by the old product can have
two Cohen coordinates while still failing to transfer compatibility
to the actual full iteration. An auxiliary forcing must come with
an explicit actual pair-merge and output-lifting proof. Its
countability or its two abstract Cohen projections alone do not
provide that proof. No auxiliary relation is identified here with
the actual joined algebra generated by a,b,c.

## Scope for the mixed-factor problem

This example refutes unrestricted homeomorphism-family genericity
and the unqualified transfer proposal for such families. It does
not refute the conditional proposal

    c=H_b(a) is full-support Cohen and I/C_a is Knaster
        implies B/C_c is Knaster.

It also does not construct any actual bad Cohen quotient. That
conditional problem remains open in this note. A proof would need
to use its output-Cohen hypothesis to obtain a replacement for
the failed lifting step, or to impose another justified structural
condition. The finite-block auxiliary relation is therefore a
useful sufficient mechanism, not yet a representation theorem for
arbitrary mixed Cohen readers.

The comparison is with
`initial_cohen_terminal_borel_permutation_knaster_transfer.md`.
The example and its proofs above do not depend on that theorem.
