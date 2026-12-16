# A valid Cohen endpoint with collapsing branch evaluations

2 November 2026. Author derivation only. No independent review or formal
verification. This is a counterexample to an automatic evaluation-map
claim, not to the mixed Knaster quotient property.

## 1. Construction

Let W satisfy cov(M)>omega_1. Start with any specified family of at
most omega_1 dense open subsets of binary Cohen forcing. Identify them
with dense open subsets of Cantor space. There is an old nonempty
nowhere-dense perfect compact set P contained in their intersection.
The finite splitting-system construction in
[Perfect-set extraction, Lemma 2](perfect_set_extraction_for_fresh_branch_quotients.md)
gives a perfect compact subset; requiring gaps in the splitting system
also makes it nowhere dense. Fix its pruned tree T and a homeomorphism
X:2^omega->P in W.

For a Cohen real x over W, let

    N(x)=least n such that x restricted to n is not in T.

Since P is closed nowhere dense, N(x) is finite. Let d be full Hechler
over W[x], and let tau_x(d) be the binary fresh-branch output from
[the retained fresh-branch lemma](independent_bounding_audit.md). Define

    c = 0^(N(x)) concatenated with tau_x(d).                (1)

Then c is Cohen over W[d]. Indeed tau_x(d) is Cohen over that model,
and the preimage of any old meager set under each fixed finite-prefix
map is meager. Avoiding all countably many such preimages proves the
assertion even though N(x) depends on x.

Consequently, with B=RO(C_x*H_full) and A=RO(H^W), the actual factor
F=<A,c> is relative Cohen on the support of its raw name. Under the
assumed category hypothesis its full quotient even has precaliber
omega_1, by
[Preterminal regular Cohen readers, Section 3](preterminal_regular_cohen_readers.md):
the reader in (1) is the finite-prefix reader with the preterminal
integer parameter N(x).

## 2. A valid nice-name presentation on the perfect set

Choose an R=C_x-name eta for a nice H-name representing (1). For its
m-th bit, whenever N(x)>m the bit is zero, and its nice-name row may
be the singleton top H-condition with label zero. The assertion
N(x)>m is decided by finitely many bits of x near every point of P.
On the complementary Cohen conditions use any nice-name row for
the appropriate bit of tau_x(d).

Thus along P, every coordinate of the name code can be evaluated
locally by an actual Cohen condition, and the resulting rows are
genuine maximal H-antichains representing the constant zero real.
Their maximality rank certificates can also be chosen locally to be
the fixed certificates for these rows.

Even injectivity of the evaluated name codes can be retained. Extend
each bit of X^{-1}:P->2^omega to a clopen bit function on the ambient
Cantor space, and call the resulting continuous map rho. This is
possible because a clopen subset of the closed zero-dimensional P
extends to an ambient clopen subset.

On the region N(x)>m, use one of two distinct maximal rows according
to rho(x)(m):

    row 0: the singleton top H-condition, labeled zero;
    row 1: the conditions deciding d(0)=k, k<omega,
           all labeled zero.

These rows represent the same constant bit but have different codes.
Use their fixed rank certificates on these finite cases. For x=X(z),
the sequence of chosen rows recovers z. Hence the map from z to the
evaluated nice-name code is continuous and injective, while every
evaluated name still represents 0^omega.

## 3. The branch filters meet the stated requirements

The splitting system defining P gives a filter G on Split(C_x).
Its branch filters are the finite-prefix filters of X(z). They meet
the initially specified dense open sets. Indeed P is compact and is
contained in each such open set, so some finite level of the splitting
system puts all leaves inside that set.

They also meet all the coordinate and rank decisions just described.
For each individual decision and each point of P, a finite prefix
decides the correct local row case and its coordinate. Compactness
again gives a finite level deciding it on every branch. The original
real x and the evaluated name codes both separate the branches.

Nevertheless, for every old Hechler generic d, the continuous map
obtained from these evaluated rows is

    F_d(z)=0^omega   for every z in 2^omega.                (2)

It fails the image-closure criterion of
[Selected open requirements, Section 8](selected_open_requirements_for_arbitrary_endpoints.md)
on every nonempty parameter cylinder. The entire domain is available;
this is not a failure of name validity or totality.

One can also include the finite-projection boundary requirements for
an omega_1-indexed family from the old factor A. In an A-extension,
each such old-factor condition has image either zero or one, so its
relative Cohen projection is either empty or the entire space. The
boundaries are empty and those requirements impose no restriction on
(2). This observation concerns that chosen family, not every possible
family of mixed conditions.

## 4. What the example does and does not show

The original endpoint is relative Cohen and its quotient is good
under the stated hypothesis. The collapsing evaluations are not
actual R-generics. Thus the example disproves the assertion that every
valid continuous, even code-injective, branch evaluation of a relative
Cohen endpoint must preserve category.

The specified dense open family was chosen before P and the endpoint.
The example does not claim to defeat arbitrary additional requirements
chosen after inspecting this endpoint. In particular, the dense Cohen
set deciding N(x) excludes P. Including that one requirement prevents
this collapse. The regular-reader proof does include the corresponding
finite parameter certificate.

This identifies the distinction needed for the general argument:
certificates that the evaluated H-name is valid do not automatically
certify its relative Cohen behavior. A suitable choice of branch
system or additional certificates may still prove the image-closure
criterion. No counterexample to existence of such a choice, or to the
actual mixed quotient theorem, has been obtained here.
