# A single parity reference tests every endpoint-tree cover

6 November 2026. Author derivation only. The theorem below removes
the quantifier over reference reals from the current candidate test.
It does not decide the remaining bound question or the mixed
Knaster quotient.

## 1. Setup and the specified product factorization

Let M subset N be as in the current full-terminal-Hechler setting,
and let d be ordinary Hechler generic over N. In particular d is
Hechler generic over M. Fix f in N, with f(n) even and f(n)>n, and
put

    K_f={x: no k has x on [k,f(k))=0 and x(f(k))=1}.

Set

    v(n)=floor(d(n)/2),    p(n)=d(n) mod 2,
    R=M[v],               S=N[v].                    (1)

Here v is the coordinatewise half of d, not its tail minimum.
Then v is ordinary Hechler generic over N, p is Cohen over S, and

    M[d]=R[p],            N[d]=S[p].                 (2)

The same named reals give both equalities. For completeness, use
ordinary Hechler conditions (s,F). Conditions with even-valued
bounds 2H form a dense suborder. The map

    (s,2H) |-> ((floor(s/2),H), s mod 2)

is an order isomorphism onto the dense suborder of Hechler times
Cohen where the two stems have equal length. At a new coordinate,
2a+b>=2H for b in {0,1} holds exactly when a>=H. This is the
factorization used in Section 2 of
[the one-step absorption note](one_step_nonrecovery_by_cohen_absorption.md),
SHA-256 `442691BC19187B77FB24C4D1484754B5DCB7E5E2FF7FFCE6771ABF5302B48DA2`.

For any binary real r, define

    J_f(r)={k:r on [k,f(k))=0 and r(f(k))=1}.

When this set is infinite, put

    q_(f,r)(n)=min{f(k)+1:k>=n and k in J_f(r)}.       (3)

## 2. The equivalence

**Theorem 1.** The following statements are equivalent in N[d].

1. K_f has a meager Borel cover coded in M[d].
2. K_f has a closed nowhere-dense cover coded in R=M[v].
3. The single fixed reference p=d mod 2 has J_f(p) infinite and
   q_(f,p)<=*g for some g in M[d].
4. For every r in M[d] which is Cohen over S=N[v], the set J_f(r)
   is infinite and q_(f,r) has a pointwise bound in R[r].

For 1 implies 2, use (2) and the fixed-forcing local reflection
theorem followed by the endpoint-tree local-to-global implication.
Equivalently, this is Corollary 2 of
[the local-reflection note](local_cover_reflection_and_noncommon_range_quotient.md),
SHA-256 `1232EAE7AABBBAB3F4D007D1EA75C6996C26107E73FA77F918DEADE6B5E3622E`,
applied with the common Cohen forcing. In particular the cover in
statement 2 has a code in R, not just in R[p].

For 2 implies 4, fix an R-coded closed nowhere-dense Z containing
K_f, and let r be as in statement 4. A Cohen real over R avoids
every finite-coordinate translate of Z. Thus Z contains no point
eventually equal to r. Compactness gives, for every n, an integer
h_Z,r(n)>n such that no x in Z agrees with r on
[n,h_Z,r(n)). Take the least such integer. This defines a function
in R[r], since Z is coded in R and the finite closed-tree tests
determine each value. Termination follows from avoidance of the
finite-modification saturation of Z.

We claim, pointwise, that

    q_(f,r)(n)<=h_Z,r(n).                              (4)

Form x by putting ones before n, copying r on [n,h_Z,r(n)), and
putting zeros thereafter. It is outside Z, hence outside K_f.
Any forbidden pattern must start at k>=n, since a smaller start
has bit one. Its endpoint must be below h_Z,r(n), since all later
endpoint bits are zero. Consequently

    k>=n,    f(k)<h_Z,r(n),
    r on [k,f(k))=0,    r(f(k))=1.

Such a k exists for every n, giving both infinitude of J_f(r)
and (4). This also treats n=0, when there are no earlier starts.

Statement 4 implies 3 by taking r=p, which is Cohen over S and
belongs to M[d]. Finally 3 implies 1 by the bounded-hit implication
of Theorem 2 in
[the endpoint-tree capture dichotomy](endpoint_tree_capture_dichotomy.md),
SHA-256 `67C66A0904BA0886CD00361701C2E96A6A3AA753204728158433124A09C1562B`.
Explicitly, after the eventual bound starts, every point of K_f
must differ from p on [n,max(n+1,g(n))). These requirements define
an M[d]-coded closed nowhere-dense cover of K_f.

All cover assertions concern full interpretations of the codes.
The finite tree witnesses used above persist in further extensions.

**Corollary 2.** For the prefix-coded f from the active candidate,
the entire no-capture test is equivalent to

    q_(f,d mod 2) is unbounded over M[d].               (5)

Thus it is unnecessary to prove the corresponding statement
separately for every reference real r in M[d]. If any reference
produces a bounded hit function, parity does too. Conversely, if
the parity hit function is unbounded, no reference produces a
bounded hit function.

The infinitude needed to define q_(f,p) holds independently of a
cover: over S, any finite Cohen condition can be extended with
zeros on [k,f(k)) and a one at f(k), for k above its domain and
any prescribed cutoff.

## 3. The remaining bound must use the Cohen coordinate

**Proposition 3.** The function q_(f,p) is unbounded over all of S=N[v].

Fix a in S, a Cohen condition s, and a cutoff L. Choose
n>=max(L,|s|). Extend s with ones through max(n,a(n)). If
k>=n and f(k)+1<=a(n), then k<=a(n) and the extended condition
makes p(k)=1. Such a k cannot be a forbidden-pattern hit. Hence
the extension forces q_(f,p)(n)>a(n). The case a(n)<n is automatic.
These extensions are dense above every cutoff, proving the claim.

This does not prove (5). A possible bound in M[d]=R[p] is allowed
to read p. Indeed, when a closed R-cover Z exists, the function
h_Z,p in the proof of Theorem 1 is such a bound. Its value at n
is a stopping time which searches a finite prefix of p until the
corresponding closed-tree tail slice of Z is empty. The amount of
input it needs can depend on the bits already read.

Thus the remaining issue is specifically an adaptive bound in
R[p], not a bound from R or from the larger pre-Cohen model S.
The existing finite-lookahead escape result is consistent with
this distinction and does not settle it.

## 4. Every old selection of a digit gives the same test

Let b:omega->omega belong to M, and put

    a(n)=2^(b(n)+1),
    v_b(n)=floor(d(n)/a(n)),
    p_b(n)=floor(d(n)/2^b(n)) mod 2.

The suborder with bounds a(n)H(n) is dense in ordinary Hechler
forcing. Division with remainder gives the same exact product
calculation as in Section 1. The quotient v_b is ordinary
Hechler generic, and the remainder is generic for the countable
forcing of finite initial segments with alphabet size a(n) at
coordinate n. This forcing is atomless. Its selected high digit
p_b is Cohen over N[v_b]. Both bases reconstruct the original d
from the quotient and remainder.

**Corollary 4.** For every b in M, K_f has an M[d]-coded meager
cover if and only if q_(f,p_b) is bounded over M[d]. If the cover
exists, this hit function already has a pointwise bound in the
smaller model M[v_b,p_b].

To prove the forward direction, reflect the cover through the
common countable remainder to M[v_b], then use the escape-time
argument with p_b. The reverse direction is the same bounded-hit
implication as before. The selected digit's hit set is infinite
by Cohen genericity over N[v_b].

This corollary includes every fixed binary digit of d and allows
the digit position to vary with n by an old function. It is an
equivalence of tests, not a proof that any one of them is unbounded
over M[d].

## 5. Scope for the repair

The current endpoint candidate is Cohen over the old terminal
model exactly when the single function in (5) is unbounded there.
A proof of (5) would settle that candidate and refute universal
comparison persistence. A counterexample to (5) would yield an
explicit terminal closed cover and defeat the candidate.

Neither outcome is established here. Even the positive outcome
for the candidate would still leave the actual mixed Knaster
quotient and the full repair to justify. The new reduction makes
the next test precise without changing that larger objective.
