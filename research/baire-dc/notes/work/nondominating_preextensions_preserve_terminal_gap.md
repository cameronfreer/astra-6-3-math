# Nondominating preextensions preserve the old terminal gap

17 October 2026. Candidate proof awaiting independent review.

The argument below proves that the canonical terminal gap over an earlier model remains unfilled after a preextension which adds no real dominating that model, followed by full Hechler forcing. Cohen preextensions are an instance. The application is that the full cutoff-parity residual is nowhere Knaster under the stated dominating-number hypothesis. This does not refute Knasterness of a quotient by a single Cohen factor.

## The Hechler input

We use nondecreasing Hechler forcing D_nd and the stem characterization in Palumbo, *Unbounded and dominating reals in Hechler extensions*, Section 4.1, Definition 9 and Lemma 10, [primary source](https://arxiv.org/pdf/1201.2932).

For a name y, a stem t forces a statement when some condition with that stem forces it. It favors a statement when it cannot force its negation. Put phi(t) equal to the least N such that, for every n>=N and every integer i, t forces y(n)>=i; use infinity if there is no such N. A bad stem s has a sequence t_l of a common positive finite length such that t_l(0) tends to infinity and phi(s concatenated with t_l) tends to infinity. If y is forced not to dominate the ground model, some cone has bad stems dense in the sense that every condition has a legal extending bad stem. This is the failure of condition (2) in Lemma 10, localized to the given cone.

These are the only bad-stem facts used below. Palumbo's Theorems 3 and 4 supply, respectively, the dominating-real representation and the specified ordinary/nondecreasing Hechler factorization used later.

## A monotone strengthening of the bad-stem argument

Work in a model N and let y be a D_nd-name forced to be nondecreasing. Suppose a condition forces that y is not dominating over N. There are a stronger condition q and a function g in N with the following property:

    for every f in N with f not <=* g,
    q forces f not <=* y.                              (1)

Choose q with bad stems dense below it as in the preceding input. For each bad stem s choose its fixed-length witnessing sequence t_l. For every k choose an index l_k>=k such that

    phi(s concatenated with t_(l_k))>k.

By the definition of phi, there are an integer n>=k and an integer i such that this concatenated stem favors y(n)<i. Since y is nondecreasing, it also favors y(k)<i. Choose such an integer and denote it by z_s(k). All choices are made in N.

There are only countably many bad stems. Choose g in N that eventually dominates every z_s. Fix f in N with f not <=*g. To verify (1), take any r<=q and any proposed cutoff K. Choose a bad stem s legal above r. Its witness sequences have a common finite length and their first entries tend to infinity. Since these sequences are nondecreasing, for all sufficiently large k the stem s concatenated with t_(l_k) is legal above r. The bound of r imposes only finitely many requirements on these newly appended positions.

Choose such a k>=K with f(k)>g(k)>=z_s(k). Equip the concatenated stem with the bound of r; legality makes this a condition below r. Since its stem favors y(k)<z_s(k), this condition cannot force the negation of that inequality. It therefore has a further extension forcing y(k)<f(k). The further extension may lengthen the stem. Such violations are dense after every K, proving (1).

Consequently, if F is an unbounded family in N and y is forced nondecreasing and above every member of F eventually, then y is forced to dominate all of N. Otherwise a cone forcing non-domination would yield (1), and some member of F would escape its g, a contradiction.

This implication uses monotonicity of y. The step from a favored upper bound at an unspecified n>=k to an upper bound at k is the additional argument beyond the cited bad-stem characterization.

## Preservation after nondecreasing Hechler forcing

Let M subset N be transitive models with the same omega1. Assume that

    M satisfies d=omega1,
    N contains no real eventually dominating all M-reals.       (2)

Let d be nondecreasing Hechler generic over N. Fix in M the separated increasing cofinal scale used in the retained canonical terminal-gap construction. Form its upper functions from d by that construction. Then this old-M gap has no interpolator in N[d].

Suppose otherwise. Its running maximum gives a nondecreasing interpolator y. At the name level, take a total real name and its running maximum so that monotonicity is forced globally, including outside the alleged interpolator cone. The lower scale makes y dominate every M-real on that cone. Since the M-reals remain unbounded in N by (2), the preceding lemma makes y dominate every N-real there. This argument can be applied below any alleged condition forcing an interpolator.

Palumbo's representation theorem now gives nondecreasing unbounded z0,z1 in N such that

    z0 composed with d composed with z1 <=* y.         (3)

The gap's upper inequalities, by the retained inverse calculation, give for every strictly increasing f in M with f>=id

    f composed with y composed with f <=* d.           (4)

Define in N the inverse threshold

    a(n)=min{k:z1(k)>n}.

By (2), choose a strictly increasing f in M, f>=id, with f not <=*a. Hence the set

    X={n:z1(f(n))>n}

is infinite. All these parameters belong to N.

Full nondecreasing Hechler forcing over N forces infinitely many n in X with

    z0(d(z1(f(n))))>d(n).                              (5)

Here is the direct density proof. Given a condition and a cutoff, choose n in X beyond that cutoff and its stem. Put m=z1(f(n))>n. Extend the stem through n, obeying its bound, and call the new value d(n)=v. Then extend through m, still obeying the bound and monotonicity, choosing its last value w so large that z0(w)>v. This forces the desired inequality at n. Such an extension exists because z0 is unbounded. Repeat the density argument for every cutoff.

On the other hand, (3), f>=id, and (4) imply, for all sufficiently large n,

    z0(d(z1(f(n)))) <= y(f(n))
                       <= f(y(f(n))) <= d(n),

contradicting (5). This proves preservation in N[d].

## Ordinary Hechler forcing and Cohen preextensions

Let b be ordinary Hechler generic over N and let

    d(n)=min{b(k):k>=n}.

Palumbo's specified factorization gives that d is nondecreasing Hechler generic over N and N[b] is a Cohen extension of N[d]. The old-M canonical gap is precisely the gap formed from this d. It is a gap in N[d] by the preceding argument. Cohen forcing is Knaster and preserves omega1-gaps, so it remains unfilled in N[b].

Thus (2) implies preservation of the canonical old-M terminal gap after full ordinary Hechler forcing over N. This concerns the specified terminal real b, not a forcing equivalence that substitutes a different Hechler real.

In particular take N to be a Cohen extension of M, including a Cohen product on any fixed set of coordinates. Such an extension adds no real dominating all M-reals. Each real name uses only countably many Cohen coordinates, so the assertion reduces to ordinary Cohen forcing. One direct verification uses its countable dense presentation: for a name h, choose a ground g by deciding h(n) below each finite condition at arbitrarily large assigned n, then put g(n) above that decided value. These decisions are dense witnesses that g is not eventually below h. Cohen forcing preserves omega1 as well. Therefore the canonical M-scale/b gap remains a gap in M[c][b].

## Application to the full cutoff-parity residual

Use the actual full finite-support Hechler iteration with initial algebra A=RO(P_delta), M=V[G_A], and terminal real b. Let c_Gamma record every tail cutoff parity, and let

    W=M[c_Gamma],        J=<A,c_Gamma,b>.

Assume d^M=omega1. The independently reviewed full-factor theorem says that W is a Cohen-product extension of M and b is full Hechler generic over W. The preceding result therefore shows that the canonical old-M terminal gap remains a gap in W[b]=V[G_J].

In the full B-extension the first tail Hechler real d_delta dominates M. Let

    a(n)=n+1+max{d_delta(i):i<=n}.

Every increasing M-real f gives a preterminal function f composed with (a+1) composed with f. Full terminal Hechler forcing makes this function eventually at most b. The retained inverse calculation shows that a is a strict interpolator of the canonical old-M gap. The extra unit yields the strict upper margin, and a dominates every old lower function plus one.

The complete quotient B/J therefore fills that gap on every positive cone. Knaster forcing preserves such gaps. Consequently

    J forces B/J is nowhere Knaster,                  (6)

under d^M=omega1. Ground CH suffices for this hypothesis at a countable full-Hechler initial stage.

The gap in (6) is built from the smaller model M. It is different from the canonical gap built from all of W. The reviewed preservation of that full-W gap is consistent with (6).

Finally, (6) does not refute the mixed single-Cohen quotient theorem. For a target Cohen C0 in the old terminal envelope, J/C0 is sigma-linked, but a non-Knaster further quotient B/J need not make B/C0 non-Knaster. The factorization route that sought Knasterness of this particular full-parity residual would be excluded; the unrestricted mixed Cohen problem and the consistency repair would remain open.

## Retained dependency pins

- The old terminal gap, strict inverse calculation, and Knaster preservation are in the earlier terminal-gap note (not included), [source identifier omitted].
- The full cutoff-parity Cohen product is in `work/full_tail_parity_domination.md`, SHA-256 `D1A002846263A7B3A2FC49DECE86CFFD4CDD99727079C7D2941BFF34943F31F1`.
- The specified terminal genericity is in `work/cutoff_factor_terminal_hechler_genericity.md`, SHA-256 `68B839B804BD0ABCCE6B481763A1FA894758DB8C4B737CFD492D759348FE05CD`.
