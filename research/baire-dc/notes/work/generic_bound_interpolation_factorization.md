# The actual forcing behind a generic comparison bound

6 November 2026. Author derivation and author check only. No independent
review or formal verification. The arbitrary mixed quotient and the
full repair of Shelah's result remain open.

The generic-bound reduction uses H_g followed by R_g, where
R_g consists of Hechler conditions with bound eventually below g.
This note gives a dense presentation and its exact projection to the
second real a. Both g and a are Hechler generic over the original
model. The quotient over a is sigma-centered, adds a Cohen real, has
no countable dense subset, and adds no dominating real over M[a].
Thus the bounded real g<=*a does not make that quotient bounding.

## 1. A presentation with two stems and one old bound

Work in a transitive ZFC model M. Let g be H^M-generic and, in M[g], put

    R_g={(s,f) in H^(M[g]):f<=*g},
    P=H_g^M * R_g(a).

Use the tail-bound presentation of ordinary Hechler forcing. A condition
(s,f) constrains future values by f; values of f before |s| are ignored.
The order is (t,h)<=(s,f) iff t extends s, t(i)>=f(i) for
|s|<=i<|t|, and h(i)>=f(i) for i>=|t|. Resetting the ignored coordinates
to the stem gives the usual normalized presentation.

Define a forcing J in M. Its conditions are triples

    p=(u,v,f),   |u|=|v|=n,   f in M intersect omega^omega.

Only f restricted to [n,infinity) matters. There is no requirement
u(i)<=v(i) on the already fixed initial segment. Adjoin a formal
weakest condition 1. In particular (empty,empty,0) is a positive
condition, but is not the weakest condition. Put

    (u',v',f') <= (u,v,f)

iff u',v' extend u,v to a common length m, and

    f(i)<=u'(i)<=v'(i) for n<=i<m,
    f'(i)>=f(i) for i>=m.                              (1)

**Lemma 1.** J is a dense presentation of P, retaining both named
reals g=union u and a=union v.

Map (u,v,f) to the iteration condition whose first part is (u,f),
and whose second part has stem v and bound g after n. This second
condition belongs to R_g. The iteration order on these images is
exactly (1).

For density, start with any iteration condition. Decide the second
stem v_0 and a cutoff k beyond which its named bound h is at most g.
Decide the finitely many h(i) for |v_0|<=i<k. Extend the first stem
to a length n at least k and |v_0|. If these decisions have already
lengthened it further, use that larger n. Below k the required values
of h were decided; from k to n, h(i)<=g(i), and g(i) is now decided.
Thus choose a second stem v of length n extending v_0 and respecting
h. Beyond n replace h by g. This strengthens the second condition,
and the first condition has an old bound f. The resulting pair is
the image of (u,v,f). This also explains why deciding bound values
does not create an endless demand to synchronize longer stems.

## 2. The complete projection to a

**Theorem 2.** The map

    pi_a(u,v,f)=(v,f) in H^M                           (2)

is a forcing projection. In particular a is Hechler generic over M,
and its specified copy A_a=RO(H_a^M) is complete in RO(P).

The map preserves order. Given p=(u,v,f) and (t,h)<=(v,f), extend u
to |t| by putting u'(i)=f(i) at the new coordinates. The new values
of t are at least f(i), so q=(u',t,h) satisfies (1) and pi_a(q)=(t,h).
This is the projection lifting property, with equality in the tail
presentation. Map the adjoined weakest condition to the Hechler top;
every Hechler condition has a preimage, so lifting also holds there.

Moreover pi_a(p) is the exact upper Boolean projection of p. It
forces p's constraints on a, and every strengthening of pi_a(p)
lifts below p. Hence there is no smaller element of A_a above p.
The first-coordinate projection pi_g(u,v,f)=(u,f) has the analogous
lifting property, choosing each new v value at least the new u value.

These two projections do not make g and a independent. For example,
the positive condition (empty,empty,0) forces g(n)<=a(n) for every n.
All of P forces g<=*a and infinitely many equalities g(n)=a(n), by
the dense requirements in R_g.

## 3. The quotient over a is sigma-centered

In M[a], let K_a=RO(P)/G_(A_a), using the dense surviving J-conditions.
For p=(u,v,f), exact projection gives

    p survives iff v is a prefix of a and
                   a(i)>=f(i) for every i>=|v|.         (3)

Here membership of a Hechler condition in the generic filter is
equivalent to satisfaction of its stem and tail constraints.

**Theorem 3.** K_a is sigma-centered, with the surviving conditions
partitioned by the pair (u,v).

For finitely many surviving conditions with that same pair of stems,
take the pointwise maximum of their old bounds. The resulting
J-condition is stronger than all of them and still satisfies (3).
There are only countably many stem pairs. This handles finite families
chosen in M[a], since a finite list of old functions and its maximum
belong to M.

The K_a-generic real g dominates every function of M, lies eventually
below a, and agrees with a infinitely often. The forcing adds other
functions definable from g as well; the displayed upper bound on g
does not bound all of those functions over M[a].

## 4. A Cohen factor in K_a

**Theorem 4.** The pair (a,e), where e(n)=g(n) mod 2, is
H^M times 2^{<omega} generic over M, with full support. Consequently
e is Cohen over M[a], on every K_a-cone.

Let D be a ground maximal antichain of H^M times Cohen. Start with
p=(u,v,f), where both stems have length n. In that product use the
condition ((v,f+1),u mod 2). Find a stronger product condition below
some member of D, then synchronize its Hechler and Cohen stems to
one length m. Write it as ((t,h),w). At each n<=i<m choose u'(i)
to be either f(i) or f(i)+1, with parity w(i). Since t(i)>=f(i)+1,
these choices satisfy f(i)<=u'(i)<=t(i). The triple (u',t,h) is below
p and makes (a,e) meet D. Thus every ground maximal antichain is met.

Full support follows directly. For a prescribed product condition
((v,h),w), extend v and w to equal length, choose u with parity w,
and use (u,v,h). Its two initial stems may be arbitrary. Its image
forces a into the given Hechler condition and e to extend w.

The same proof works for any fixed finite modulus k>=2, using the
buffer f+(k-1). Only one modulus is needed for the conclusion here.

Since Cohen forcing adds an unbounded function, M[g,a] is not an
omega^omega-bounding extension of M[a]. For example, the increasing
enumeration of the 1-positions of e is not eventually bounded by any
function in M[a], by the usual finite-string density argument.

## 5. K_a is not countably dense and adds no dominator

**Theorem 5.** In M[a], K_a has no countable dense subset.

Suppose (p_j:j<omega), with p_j=(u_j,v_j,f_j), were a dense family of
surviving J-conditions. If a countable dense subset of the completion
were given instead, first refine each member to such a J-condition.
Since H_a^M is ccc, the countable family of old bounds (f_j) is covered
by a countable family of functions in M. Choose F in M eventually
above that family, and put h=F+1. Then h eventually strictly exceeds
each f_j. The real a eventually dominates h.

Choose N beyond all violations of a>=h and take any u of length N.
The condition q=(u,a restricted to N,h) survives. No p_j is below q
in the Boolean quotient order. To see this, choose
i>=max(N,|u_j|) with f_j(i)<h(i)<=a(i). Extend p_j through i by using
g(k)=f_j(k) at the new coordinates and the actual finite prefix of a
as its second stem. All these finite objects belong to M, and (3)
keeps the extension in the quotient. It forces g(i)<h(i), so it is
incompatible with q. This contradicts density.

The ccc covering assertion used here is about a countable family of
old objects: choose a name for each f_j and a countable deciding
antichain, then collect their old possible values in M. It is not a
bounding assertion for arbitrary new functions.

**Theorem 6.** K_a adds no real dominating all functions of M[a].

In M[g], R_g has a countable atomless dense subset, so
P is forcing equivalent to H*Cohen. Ordinary Hechler absorbs one
additional Cohen real, by its parity product decomposition. Thus
M[g,a] is a single Hechler extension of M, although its Hechler
generator need not be g or a. Goldstern--Goto's b-minimality theorem
says that for every z in that extension and every new real x, some
function in M[x] exceeds z infinitely often. Apply it to a binary
code for a. No z in M[g,a] dominates all functions in M[a]. See
[Definition 1.2 and Theorem 3.2](https://arxiv.org/pdf/2609.17153v1).

The absorption is the explicit parity interleaving recorded in
[the one-step intersection note](one_step_nonrecovery_by_cohen_absorption.md),
SHA-256 `442691BC19187B77FB24C4D1484754B5DCB7E5E2FF7FFCE6771ABF5302B48DA2`.
Theorems 5 and 6 are compatible with the Cohen factor in Theorem 4:
a Cohen extension is nonbounding and does not add a dominating real.

## 6. Appending the full terminal Hechler step

Now put T=RO(P*H_d^full), with d full over M[g,a]. Both

    B_a=RO((H_a*H_d^full)^M),
    B_g=RO((H_g*H_d^full)^M)

embed completely in T, retaining their indicated real coordinates.
Indeed a and g are each Hechler generic over M, and the full d is
Hechler generic over each of M[a] and M[g]. Old countable Hechler
maximal antichains remain predense in the larger terminal forcing.

Over M[a], the exact quotient above B_a is

    (K_a * H_d^full) / H_d^(M[a]),                     (4)

with the specified old terminal embedding. Thus the sigma-centered
first-stage quotient does not remove the old-terminal quotient issue.
Its Cohen factor proves that the fixed-poset regularity shortcut
requires a hypothesis that fails here: fixed old Hechler forcing is
regular in its full recomputation exactly in bounding extensions.
See [the precise criterion](frozen_hechler_fusion_and_old_antichain_scope.md),
SHA-256 `6C2FF4CE98553FD9A97368B71E653DAB13E657EED8ACDF6DB0C8979C823C005C`.

For an original mixed reader c in B_a, the open generic-bound question
is exactly whether, over M[g],

    R_g(a)*H_d^full forces c(a,d) Cohen over M[g,d].     (5)

The interpretation agrees with its original name: the complete copy
of B_a uses the same a,d and the same old deciding antichains. After
g, every original first-stage bound is eventually below g, so those
arrays are valid in R_g as well.

Equivalently, do the images of all maximal antichains under the
rectangle map from B_g*Cohen_c have join 1 in T? Zero images and a
possible kernel are allowed in this formulation. Here the old reader
is Cohen over M[d] inside
B_a, but (5) asks for Cohen genericity over the larger M[g,d]. The two
complete projections of Section 2 do not supply that additional
regularity. No positive or negative answer to (5) is asserted here.

A positive condition forcing (5) in a suitable M=L[z] would imply
precaliber omega_1 for the prepared original quotient by
[the generic-bound reduction](continuous_laver_witnesses_for_comparison_failure.md),
SHA-256 `998C19E08AB70BF01F991EE260D868879615CAD089832492CE27F5E6E56B6A61`.
The new factorization identifies the actual intervening forcing and
excludes using its distinguished upper-bounded real as evidence of
an omega^omega-bounding extension. The arbitrary case and the global
amalgamation and limit requirements remain unresolved.
