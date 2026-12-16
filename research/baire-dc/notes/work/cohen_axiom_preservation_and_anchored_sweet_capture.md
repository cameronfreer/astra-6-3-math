# Cohen-axiom preservation and anchored sweet capture

1 November 2026. Author derivation only, with author checks. No independent
review or formal verification. The full consistency repair remains open.

The conditional old-Hechler quotient theorem can be used to obtain actual
sweet cores with Knaster remainders, rather than only a Knaster conclusion
for one quotient. Its hypothesis is preserved by arbitrary Cohen forcing
and can be arranged by a preliminary Cohen extension. This yields local
classical sweet capture for arbitrary shared-old-Hechler amalgams, with
specified automorphism twists allowed. It also permits subsequent Cohen
amalgamation towers and a further sweet successor block.

The argument does not prove preservation of the hypothesis by Hechler
forcing or by the homogeneity construction. It does not prove that every
new Cohen endpoint over an earlier parameter base is good.

## 1. Hypotheses and pinned inputs

Work in a transitive model M of ZFC. Write C_I=Fn(I,2,<omega), and write
FA_C for the following precise statement:

    Every family of at most omega_1 dense subsets of C_{omega_1}
    has a filter meeting all of them.                            (1)

This is MA_{omega_1}(C_{omega_1}). Coordinate embeddings give the same
assertion for C_I when |I|<=omega_1, and restriction gives the version
below any specified finite condition. The countable-forcing assertion
MA_{omega_1}(C_omega), equivalent to cov(meager)>omega_1, is weaker.

The retained quotient input is
`cohen_preextension_old_hechler_projection.md`, SHA-256
`779D724115A02574EDDC874EC4B5F71AEDC89F4286F78186DE98F041A11CC5CB`:

    If W satisfies FA_C, H^W is the specified old terminal factor
    of C_I*H_full, and h is its generic, then

        W[h] satisfies (C_I*H_full)/H^W has precaliber omega_1.   (2)

The embedding retains the terminal Hechler real. The hypothesis is in W,
not an assertion that FA_C survives into W[h]. For countable I, the
retained result requires only cov(meager)^W>omega_1.

We use L_cl(B) for the local classical sweet-capture property: every
countable subset of the complete ccc algebra B lies in a complete
subalgebra S with a classically sweet presentation and S forces B/S
Knaster. The corresponding topological property is L_top(B).

Two other pinned inputs are:

- `local_sweet_capture_through_cohen_amalgamation.md`, SHA-256
  `6DAC5E0331C8A726ACFB538EF9658E5E1F4BA912EF4C5A7F7D5E92D8B9BE2DB0`:
  canonical single-Cohen amalgamation towers preserve L_cl and L_top.
- `compact_support_capture_for_sweet_successors.md`, SHA-256
  `E806C15C51BACDCDF59AD46D5E41A994151DC197E81A5A8BC36B2E285B8E33EB`:
  L_top(I) and an I-name for a classically sweet forcing Q imply that
  every specified absolute single-Cohen factor of I*Q has a Knaster
  quotient. The first input also permits an I-name forced to have L_cl.

## 2. FA_C is preserved by every Cohen extension

For any ground index set K,

    M satisfies FA_C implies C_K forces FA_C.                    (3)

Here is a direct proof, including new families of dense requirements.
It suffices to consider a C_K-name for a family (A_alpha:alpha<omega_1)
of maximal antichains in C_{omega_1}. Every such antichain is countable.
For each alpha, use a name enumerating it. By ccc and nice-name support,
there are ground countable sets

    K_alpha subset K,       U_alpha subset omega_1

such that the enumeration is a C_{K_alpha}-name, all its possible
members have domain in U_alpha, and it is forced to be a maximal
antichain of C_{U_alpha}. A name for a finite condition has countably
many possible values, and its deciding antichains use countably many
Cohen coordinates; taking a countable union gives these sets.

In M define the open subset

    V_alpha = union { [p] times [q] :
                     p in C_{K_alpha}, q in C_{U_alpha},
                     p forces q in A_alpha }

of 2^{K_alpha} times 2^{U_alpha}. It is dense. Given a rectangle
[p] times [t], maximality of A_alpha gives a refinement p' of p
deciding some q in A_alpha compatible with t. The rectangle
[p'] times [t union q] is contained in V_alpha.

For every p in C_{K_alpha} put

    O_{alpha,p} = {x in 2^{U_alpha} :
                  some y in [p] satisfies (y,x) in V_alpha}.

Projection of an open set is open; density of V_alpha makes every
O_{alpha,p} dense. Pull each O_{alpha,p} back to 2^{omega_1}. It
defines a dense set of finite conditions whose cylinders are
contained in that open set. There are at most omega_1 such dense
sets altogether. Apply FA_C, also including the coordinate-decision
dense sets, to obtain in M a total x in 2^{omega_1} lying in all
these pullbacks.

For this fixed x, the vertical section

    {y in 2^{K_alpha}: (y,x restricted to U_alpha) in V_alpha}

is open and meets every cylinder [p], hence is dense. A generic
C_{K_alpha}-point belongs to it. Membership gives a q in A_alpha
extended by x. Thus C_K forces that the filter of finite restrictions
of this same ground x meets every A_alpha. This proves (3).

An arbitrary named family of dense sets can be refined by named
maximal antichains. If the names are initially given only below a
condition, work in that Cohen cone or mix with trivial requirements
outside it. This covers the forcing assertion, not just top-forced
instances chosen in advance.

The proof with U_alpha subset omega proves separately that
cov(meager)>omega_1 is preserved by arbitrary Cohen extensions.
It does not identify that weaker hypothesis with FA_C.

## 3. A preliminary Cohen extension supplies FA_C

If K has cardinality greater than omega_1, then C_K forces FA_C
over any ZFC ground model.

Given a named family of omega_1 maximal C_{omega_1}-antichains,
their countable enumerations together use at most omega_1 ground
Cohen coordinates. Call their union S. Choose a ground set
J subset K minus S of cardinality omega_1. In the final extension,
the J-coordinates are C_J-generic over the S-coordinate model.
Identify J with omega_1. Their generic point meets every maximal
antichain in the named family, all of which are in that smaller
model. The point remains a witness in the full extension.

No regularity assumption on |K| is needed; the unused coordinates
are chosen outside a set of size at most omega_1. In particular,
adding omega_2 Cohen coordinates is a ZFC consistency preparation
for the hypothesis in the following sections.

## 4. Every Cohen-Hechler vertex has anchored classical sweet cores

Assume M satisfies FA_C. Let

    B_I = RO(C_I*H_full),       A=RO(H^M),

with the specified terminal embedding of A into B_I. Then every
countable X subset B_I is contained in a complete S subset B_I such
that

    A subset S,
    S has a classically sweet presentation,
    S forces B_I/S has precaliber omega_1.                       (4)

In particular L_cl(B_I) holds, and the cores can always retain the
entire old-Hechler factor A.

For each element of X choose a countable antichain of normalized
conditions (p,t,f_dot) whose join is that element. Each bound name
uses countably many Cohen coordinates. Let U subset I be the
countable union of all these supports and all the finite p-domains.
Take

    S = RO(C_U*H_full),

embedded in B_I using the U-coordinates and the same terminal real.
All relevant conditions are in S. Completeness of this embedding
then puts their joins, hence X, in S. It also contains A.

To check completeness and its quotient, first force C_U and put
W=M[G_U]. The full comparison is

    H^W -> C_{I minus U}*H_full,

again keeping the terminal real. Every W-coded maximal Hechler
antichain remains predense in the full recomputation. This is the
old-antichain argument in the retained source; it yields the
complete embedding in this two-step forcing. It does not assert
regularity of the fixed old Hechler poset in the later model for
new antichains.

By (3), W satisfies FA_C. Apply (2) in W. After the old Hechler
generic is added, its quotient has precaliber omega_1. By factoring
over C_U first, this is precisely B_I/S with its specified embedding.
Finally, C_U is countable and classically sweet, and composition
with full Hechler is classically sweet, proving (4).

The published sweetness input is Roslanowski--Shelah,
[*Sweet and sour*, Proposition 4.1.6(1), p. 641](https://shelah.logic.at/files/95909/672.pdf).

## 5. Arbitrary shared-old-Hechler amalgams have local classical capture

Still assume FA_C in M. Let (I_j:j in J) be an arbitrary set-sized
family, let B_j=RO(C_{I_j}*H_full), and let i_j:A->B_j be its
canonical old-Hechler embedding, optionally precomposed with any
specified automorphism of A. Form the actual canonical amalgam

    T = RO(A * product^{FS}_{j in J}(B_j/i_j[G_A])).              (5)

Then

    A forces T/A has precaliber omega_1,
    T satisfies L_cl,
    the witnessing sweet cores may all contain A.               (6)

There is no countability restriction on J or the I_j. Twists are
allowed because each i_j[A] is still the specified old-Hechler
subalgebra of B_j. No assertion is made about an arbitrary different
copy of A inside a vertex.

The first assertion follows from (2) at every vertex and preservation
of precaliber omega_1 by finite-support products. Precomposition with
an automorphism transports the forced assertion. The finite-support
product proof thins supports to a Delta-system, then thins finitely
many root coordinates to centered families. Disjoint petals cause
no additional compatibility requirement. Thus T is ccc.

Fix a countable X subset T. Express its members as joins of countable
antichains of finite normal forms. Only countably many vertices occur;
call this set J_0. In each j in J_0 collect the countably many vertex
components, and choose S_j subset B_j as in (4). In particular S_j
contains the whole image i_j[A]. Form the canonical core

    S = RO(A * product^{FS}_{j in J_0}(S_j/i_j[G_A])).             (7)

This embeds completely into T. One can check this after forcing A:
each retained coordinate is a complete subforcing of its ambient
coordinate, and an omitted coordinate is replaced by its weakest
condition. The finite-support product of these embeddings is
complete. The original normal forms and their joins lie in S, so
X subset S.

The core S is classically sweet. Enumerate J_0, start with the
classically sweet A, and attach the S_j one at a time over the
specified A. The classical amalgamation theorem provides extending
sweetness models at each step. Their countable coherent union is
sweet and dense in (7): finite normal forms have finite vertex
support. At a limit the equivalence class of an old condition gains
no new members, so its sequence and extension axioms are already
verified in an earlier model.

The relevant published statements are Theorem 4.1.5(1) and Definition
4.1.4(1) in the cited *Sweet and sour*, p. 641. The amalgamation
theorem allows an arbitrary common complete base with specified
embeddings; it does not require that base to be Cohen.

It remains to check the quotient, not just the inclusion. In the
S-extension it has the exact finite-support product presentation

    T/S = product^{FS}_{j in J} R_j,

    R_j = B_j/G_{S_j}       if j in J_0,
    R_j = B_j/i_j[G_A]      if j not in J_0.                       (8)

The factors are fixed quotients from their respective core extensions,
interpreted in the combined S-extension. For retained coordinates (4)
gives precaliber omega_1; for omitted coordinates (2) gives it.

A fixed precaliber-omega_1 poset keeps that property after ccc forcing.
For a name for an uncountable sequence, choose conditions deciding
its members, thin their ground values to a centered family, and use
ccc to find a condition forcing uncountably many of the deciding
conditions into the generic. Finite common extensions of the selected
values remain witnesses. This also handles repeated values by an
uncountable fiber. Each intervening core extension here is ccc, so
every R_j in (8) is still precaliber omega_1. The product is therefore
precaliber omega_1, and in particular Knaster. This proves (6), with
the stronger precaliber conclusion for the core remainder.

For J empty the assertion reduces to the classically sweet A. Empty
or finite coordinate sets in individual vertices cause no exception.

This proof uses actual complete core embeddings and quotient products.
It makes no comparison with a fully recomputed shared terminal forcing.
The two-Cohen obstruction to that comparison from
`shared_terminal_amalgam_exact_quotient.md`, SHA-256
`B036FAD8408996E80A81FB7F78B2648649910D7216E2349379943BFCF96124D8`,
remains valid even in a ground satisfying FA_C.

## 6. A further homogeneity-and-successor block is now justified

Starting with any T in (5), perform any set-sized canonical tower
of single-Cohen amalgamations, with attachment algebras satisfying
L_cl, and with the canonical finite-support direct limits. Denote
its completion by D. The retained tower theorem gives

    L_cl(D), and all earlier tower tails are Knaster.             (9)

Let Q be any D-name forced to have L_cl, in particular any countable
full Hechler block or any classically sweet forcing. Then

    every specified absolute single-Cohen C subset RO(D*Q)
    forces (D*Q)/C Knaster.                                    (10)

Indeed, L_cl(D) implies L_top(D), so the retained successor theorem
applies. No reader restriction or assumption that C is Cohen over
the full D-model is present. Two full Hechler steps can be used for
the persistent meager-cover operation already proved in the project.

For D itself, the same universal absolute Cohen-quotient assertion
already follows from local sweet capture. Thus the conditional
old-Hechler result now supports actual sweet cores and a subsequent
full successor block, rather than only individual old-factor tails.

## 7. The preservation gap that remains

Equation (10) does not assert L_cl(D*Q) or L_top(D*Q). It therefore
cannot be iterated without a new argument. Nor do (6) and (10) imply
universal goodness of E=A*C over the old A: an absolute single-Cohen
factor C and the larger relative endpoint E are different factors.

One tempting shortcut is now excluded by a precise distinction.
Brendle--Judah--Shelah prove that one full Hechler extension satisfies
cov(meager)=continuum; see
[*Combinatorial properties of Hechler forcing*, Theorem 2.5](https://arxiv.org/pdf/math/9211202).
Thus, when the continuum is greater than omega_1, that extension
meets the weaker hypothesis for the countable-I version of (2).
The result supplies no FA_C assertion.

This distinction is substantive: Fuchino--Shelah--Soukup,
[*On a theorem of Shapiro*, introduction, p. 3](https://arxiv.org/pdf/math/9405215),
record the consistency of MA(countable)+not-CH with failure of
MA(Fn(omega_1,2)). Consequently the Hechler covering-number theorem
alone cannot supply the uncountable-Cohen axiom needed in Section 4.
No claim is made here that Hechler preserves or destroys FA_C itself.

For the full repair, the next missing input remains a repeatable
preservation theorem through the full successor and homogeneity
stages, with the needed earlier parameter bases retained. The new
preparation and core theorem establishes one larger valid segment
of that construction; it does not close that final requirement.
