# Nondomination preserves topological sweetness of fixed Hechler forcing

18 October 2026. Author derivation and checks only. No separate review
or formal verification has been performed.

For a ccc extension W subset N, the inherited finite-bound topology
on the fixed Hechler poset H^W is topologically sweet in N exactly
when N has no real dominating W. This is weaker than the bounding
condition needed for a common strengthening of every term of a
converging sequence.

The distinction has a positive application to actual amalgams.
After combining independent long initial Hechler iterations, their
fixed terminal forcings are topologically sweet in that combined
model. Every relative Cohen endpoint over the combined initial
forcing therefore has a Knaster quotient. The argument covers
arbitrary new readers over that initial model.

## 1. The model-extension criterion

Let W subset N be a forcing extension with the following covering
property: every countable set in N of members of W is contained in
a set countable in W. Ccc forcing extensions have this property.

Use normalized old Hechler conditions (s,F), with s subset F.
Stronger conditions lengthen the stem and increase the bound
pointwise. Give H^W the countable basis that fixes the entire finite
stem and a finite initial segment of F. Isolate the weakest condition.
All conditions, functions, and finite-meet witnesses of H^W remain
the original ones; the sequences tested by sweetness may be new.

The following are equivalent:

1. No function of N eventually dominates every function of W.
2. In N, every sequence of old conditions (s,F_n) converging
   coordinatewise to an old (s,F_*) has an old common strengthening
   of the limit and infinitely many terms.
3. The indicated topology on the fixed H^W is topologically sweet
   in N, including the strengthening and neighborhood clauses.

### Nondomination gives an infinite common bound

First pass to a subsequence, still indexed by n, such that

    F_n restricted to (|s|+n) equals F_* there.           (1)

The subsequence may be selected in N. By covering, all its bounds
are in one W-countable family of old functions. Choose h_0 in W
eventually dominating every member of this family and F_*.

For each n choose t_n so that F_n(k)<=h_0(k) whenever k>=t_n.
Let v_n be the maximum of the finitely many values F_n(k) with
k<t_n, taking zero if t_n=0. The function n |-> v_n belongs to N.
By nondomination choose a in W such that a(n)>v_n for infinitely
many n. Replace a by its nondecreasing majorant.

Above the stem put

    H(k)=max(F_*(k),h_0(k),a(k)),

and set H restricted to |s| equal to s. This is a function in W.
Whenever a(n)>v_n, it bounds F_n at every coordinate: below
|s|+n use (1); at k>=|s|+n but k<t_n use
a(k)>=a(n)>v_n; at k>=t_n use h_0. Thus (s,H) extends the
limit and infinitely many terms. This proves 1 implies 2.

The same construction can preserve any prescribed finite initial
segment of F_*. Start with a subsequence agreeing with F_* through
that segment plus n, and define H to equal F_* on the prescribed
segment. Only later coordinates use the maximum above.

### The full topological sweetness axiom

Let p_n converge to p in H^W. Let q strengthen p, and let U be
a basic neighborhood of q. Eventually the stems of p_n equal
the stem of p. Their finite bound values agree with p's bound
on the stem of q. Hence the coordinatewise maximum with q gives
old conditions q_n strengthening both p_n and q, with q's stem,
and q_n converges coordinatewise to q.

Apply the finite-prefix version of the preceding construction
to a subsequence of q_n, preserving the finite bound prefix
specified by U. The resulting old r is in U, strengthens q,
and strengthens infinitely many p_n. This proves 1 implies 3.
If the limit is the isolated weakest condition, the sequence
is eventually constant and the assertion is immediate.
Assertion 3 implies 2 by taking q=p and any neighborhood of p.

### A dominator prevents even subsequence fusion

Conversely, suppose d in N dominates all W-functions. Use the
fixed nonempty stem s=<0>, the zero limit bound, and the old
finite-support bounds

    F_n(n+1)=d(n)+1,       F_n(k)=0 for k != n+1.

Each individual F_n is in W, although their sequence is new.
They converge coordinatewise to zero. Any old strengthening
has an old bound h; for all sufficiently large n,
d(n)+1>h(n+1). It can therefore strengthen only finitely many
of these conditions. This contradicts 2 and hence 3.

The criterion concerns this specified inherited topology. It
does not exclude another presentation in the dominating case.
It does not assert that H^W is regular inside full H^N.

## 2. Why this does not contradict the whole-sequence obstruction

The earlier result
`frozen_hechler_fusion_and_old_antichain_scope.md`, SHA-256
`6C2FF4CE98553FD9A97368B71E653DAB13E657EED8ACDF6DB0C8979C823C005C`,
characterizes fusion of every term by omega^omega-bounding.
Here an infinite subsequence suffices, and the exact threshold
is absence of a new dominator. A ccc extension can add unbounded
functions without adding a function dominating the old model.
There is no whole-sequence fusion conclusion in that situation.

The topological axiom used here is Definition 0.2 in
[Roslanowski and Shelah, How much sweetness is there in the universe?, p. 72](https://shelah.logic.at/files/95398/856.pdf).
The proof above verifies it directly for new sequences of old
Hechler conditions.

## 3. Independent long initial models do not dominate one another

Let R_i=P_omega1 for i=0,1, let G_0 times G_1 be product generic,
and write

    N_i=M[G_i],       N=M[G_0,G_1].

The Hechler family from coordinate i remains unbounded in N.
Here is the relevant argument, also recorded in Section 3 of
`sparse_modification_cohen_factor_capture_obstruction.md`, SHA-256
`A66723DFEED651D37432705FA60A669A177B59632E74552A7AC674B1D6DCF329`.

A name for a function in the product uses only a bounded
countable part of the first coordinate. Choose beta beyond
that support. The next first-coordinate Hechler real is
unbounded over its prefix model and stays unbounded over
that model with the fixed independent second forcing added.
Indeed, a product condition forcing it bounded by a name from
the other factor would, by deciding that name separately at
each integer, give a bound in the prefix model. Subsequent
first-coordinate forcing does not change this inequality.
Interchange the coordinates for the symmetric assertion.

Thus N contains no function dominating all of N_i, for either
i. The forcing from N_i to N is the fixed other long iteration;
it is ccc there, since its ground Knaster property survives ccc
extensions. Section 1 therefore proves, inside N,

    each fixed F_i=H^{N_i} is topologically sweet.        (2)

The terminal bound still ranges only over N_i. Its topology is
the original finite-bound topology, interpreted on that fixed
set of conditions. The proof did not replace it by H^N.

## 4. The actual amalgam over an independent Cohen edge

Let B_i=RO(R_i*H_i^full). Choose specified complete single-Cohen
E_i in B_i and a specified identification E_0 -> E_1. Assume
that the initial R_i and E_i form their full complete product
inside B_i. Equivalently, the specified edge generator is
full-support Cohen over the entire R_i-extension.

This includes every specified old-terminal Cohen edge and the
private-parameter masks that preserve this independence. It
does not include every absolute Cohen edge: the sparse
modification example fails this stronger relative assertion.

Let D=B_0 *_E B_1. Factoring each vertex over its initial
forcing and the edge, and commuting the fixed countable Cohen
order, gives the exact factorization

    D = RO(R * F),       R=R_0 times R_1,
    F=F_0 *_E F_1                                      (3)

in the R-extension N. Each F_i is the fixed forcing from (2),
and its edge embedding is the one interpreted in N_i.

The countable edge remains a complete subforcing of the completion
of the fixed F_i in N. Its images can be represented by old
Boolean values and their old countable antichains; those antichains
remain predense because F_i has the same conditions and order.
To check the edge's regularity, take an old reduction in the countable
Cohen order for an old F_i-condition. Every Cohen strengthening
of that reduction is still compatible with the condition, since
the conditions and order have not changed. A new maximal
antichain of this same countable Cohen order meets a refinement
of that reduction. Thus the reduction still proves predensity.
This argument concerns fixed posets, not recomputed full Hechler.

By (2) and topological sweetness of canonical amalgamation,
F in (3) is topologically sweet in N. The published amalgamation
input is
[Roslanowski and Shelah, Sweet and sour, Theorem 4.1.5(2), p. 641](https://shelah.logic.at/files/95909/672.pdf).

Consequently

    R forces D/R has a topologically sweet presentation. (4)

Every intermediate complete K with R forces K/R single Cohen
therefore satisfies

    K forces D/K Knaster.                              (5)

In fact this last quotient has a sigma-linked dense presentation.

Apply the specified Cohen-quotient theorem to F inside N. It
allows every N-coded Cohen factor, including readers depending
arbitrarily on both initial generics. No old-core or automorphism
representation of that factor is required.

For the arbitrary embedding into a completion, use the transfer
checked in `audit_countable_hechler_sweetness.md`, SHA-256
`3726C97C3E429373B8A77C080B677BF1DE1E270E114F6DE20AEABD1B3ECCD990`.
The primary quotient result is Theorem 3.7 of the first cited paper.

## 5. Absolute factors captured in these relative endpoints

For the actual R, every countable Boolean family is captured
in a countable product prefix having a sweet presentation and
Knaster remainder. If K/R is Cohen, K is forcing equivalent,
preserving R, to R times one countable Cohen forcing. Capturing
the initial coordinates of countably many rectangles therefore
shows that K has the same local sweet-capture property with
Knaster remainders.

Every specified absolute Cohen C contained in K has a Knaster
quotient in K: capture its bit values in a sweet complete base,
use the sweet Cohen-quotient theorem there, then append the
Knaster remainder. Together with (5), this gives

    C forces D/C Knaster.                              (6)

Thus (6) applies to every absolute Cohen factor contained in
any relative Cohen endpoint over R, not just the previously
constructed moved-core endpoints.

This is still not universal coverage. The sparse modification
factor in the pinned note cannot lie in any such K; its join
with R contains a dominator for a family that every Cohen
extension of R preserves as unbounded. Its quotient is good
by a different argument.

## 6. Consequence and limit for the repair

Assuming the existing group and algebra have size at most the
ground continuum, all relative Cohen isomorphisms over R can
now be extended simultaneously by the retained good-endpoint
construction, with a Knaster remainder. Endpoints are determined
over R by countably many generators, so there are at most the
ground continuum many tasks. This is an unrestricted statement
about endpoints over this specified R in this actual amalgam.

It does not classify all absolute Cohen factors of D, handle an
edge that is not Cohen over its whole initial vertex model, or
prove preservation after subsequent full domination steps.
Topological sweetness in (4) supplies infinite-subsequence
fusion; the stronger whole-sequence fusion remains unavailable
for the fixed factors in general. The full consistency repair
remains open.
