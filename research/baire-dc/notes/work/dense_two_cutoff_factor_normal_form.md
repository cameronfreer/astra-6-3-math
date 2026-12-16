# A dense form using two cutoff factors and finite stem requirements

17 October 2026. Research deduction, awaiting independent review.

Every condition of the full Hechler iteration with its terminal
Hechler real has a positive refinement of the form described below.
It is a Boolean meet of an old-terminal condition, finitely many
preterminal stem requirements, one zero-bound canonical condition,
and one condition whose marked bound is a constant finite maximum of
domination cutoffs.

This is a density theorem for those intersections. It is not a
density theorem for the individual cutoff families previously proved
sigma-linked. The intersection retains correlations between its
factors, and its quotient chain condition is not settled here.

## Setting and statement

Let

    I=RO(P_omega1),       B=RO(P_omega1*H_b^full),
    A=RO(P_delta),        T=RO(P_delta*H_b^old),

where delta is countable and all iterations use full Hechler forcing.
Use the retained complete embedding of T into B. Lower bounds
constrain new stem entries, rather than entries already in the stem.

For a finite sequence u write [d_gamma extends u] for the corresponding
Boolean cylinder in I. For a total P_gamma-name H put

    Cut(gamma,H)=least N such that
                 d_gamma(n)>=H(n) for all n>=N.

This is a total name because the full generic at gamma dominates H.

The dense form consists of positive elements

    x = v meet z meet q_eta^0 meet q_beta^D,               (1)

with the following data:

* v=(a,t,0) belongs to T, t is nonempty, and |t|>=t(0);
* z is a finite conjunction of cylinders [d_gamma extends t_gamma],
  where delta<=gamma<eta and |t_gamma|>=t(0);
* delta<eta<beta<omega1, and q_eta^0=(1_I,empty,d_eta);
* D is the maximum of finitely many cutoffs Cut(gamma,H_gamma),
  with targets at least delta and below beta, including a target eta;
* q_beta^D=(p_beta,empty,d_beta), where p_beta has the sole component
  p_beta(beta)=(empty,constant D).

All displayed comparison names are total over the stage before their
target. Their values and hereditary supports need not lie in A.
The coefficient a may be a nonzero Boolean value of A.

**Theorem.** The positive elements of the form (1) are dense in B.
Their surviving images are therefore dense in B/G_C for every
complete C contained in T, including the specified mixed Cohen factor.

## Preparing an arbitrary condition

Start with a nonzero condition of B and refine it to an actual
iteration condition

    r=(p,t,F)

with decided finite terminal stem t. Make t nonempty and put M=t(0).
Extend its stem further if necessary so that |t|>=M. Strengthen its
preterminal component so that every explicit component has a decided
finite stem t_gamma with length at least M:

    p(gamma)=(t_gamma,H_gamma),
    |t_gamma|>=M for gamma in the finite support of p.     (2)

This is a dense normalization for every fixed finite M. One proof is
by induction on the iteration length. At a successor, strengthen the
last iterand condition to have stem length at least M, strengthen the
prefix to decide that finite stem, and then apply the induction
hypothesis to the prefix. At a limit an actual condition has bounded
finite support, so the assertion reduces to an earlier stage.
Strengthening a prefix preserves all decisions already made. This
argument applies after M has been fixed by the terminal stem, and
does not alter that first digit.

Take the displayed H_gamma and F to be total names. If a name was
originally specified only below a prefix, give it a fixed total
default outside that prefix. This does not change r.

Choose eta>delta above the countable hereditary supports needed for
p and F, and choose beta>eta. Such coordinates exist below omega1 by
the retained countable-support capture for real names. In particular,
F is a P_eta-name, and p has no component at eta or beta.

Let a be the A-value of p restricted to delta. Retain as z just the
stem cylinders from (2) at coordinates gamma>=delta. The whole old
prefix is retained in a; it is not replaced by old stem cylinders.

## The comparisons and their cutoffs

For each tail coordinate gamma in the support of p define

    Hhat_gamma(n)=0               if n<|t_gamma|,
                  H_gamma(n)     if n>=|t_gamma|.

For the fresh coordinate eta define

    Fhat(n)=0                    if n<|t|,
             F(n)                if n>=|t|.

Put

    D_gamma=Cut(gamma,Hhat_gamma),
    D_eta=Cut(eta,Fhat),
    D=max({D_eta} union {D_gamma:gamma in supp(p), gamma>=delta}).

The list is finite and nonempty. Each comparison is a total name over
the appropriate predecessor stage. Define q_eta^0 and q_beta^D as in
(1), and use v=(a,t,0). These data specify x.

Resetting the comparisons below the existing stems is essential.
An arbitrary stem need not dominate its own Hechler lower bound.

## Why the intersection refines r

The old-terminal condition v forces b(0)=M. The empty terminal stem
of q_beta^D and its empty marked stem give

    D<=d_beta(0)<=b(0)=M.                                (3)

Hence every cutoff in the finite maximum is at most M.

For each tail component gamma, z fixes the stem t_gamma. For every
n>=|t_gamma|>=M, its cutoff bound from (3) gives

    d_gamma(n)>=Hhat_gamma(n)=H_gamma(n).                 (4)

Together with the old prefix a, these requirements imply membership
in p. Formally, use induction through its finite support and the
Hechler membership test: the generic real extends the condition's
stem and is at least its interpreted bound at every later position.
Earlier prefix membership has already been established when the
next named bound is evaluated. Thus x forces p to belong to the
preterminal generic filter.

The other canonical condition q_eta^0 forces d_eta<=b pointwise.
For n>=|t|>=M, the eta cutoff in (3) gives

    b(n)>=d_eta(n)>=Fhat(n)=F(n).                        (5)

Finally v fixes b to extend t. The same Hechler membership test at
the terminal coordinate, using (5) and membership in p, shows that
x forces r into the generic filter. Equivalently, x<=r in B.

The inequalities at positions below the terminal stem are not
required for membership in r. This is why the comparison Fhat is
reset there.

## Positivity of the proposed refinement

An explicit common extension verifies x>0. Start with p. It already
forces D_gamma=0 for every one of its tail components: its own stem
satisfies the reset zero part, and its bound controls all later
positions.

At eta add the condition

    (0^|t|,Fhat).

It forces d_eta>=Fhat pointwise, hence D_eta=0. Consequently the
resulting prefix forces D=0. At beta add

    (0^|t|,constant D).

This is a strengthening of its empty-stem lower-bound condition in
q_beta^D because that bound is now zero. Both fresh reals have zero
prefix through |t|. Use terminal stem t and terminal bound

    max(F,d_eta,d_beta).

This is a common extension of r, the old condition v, all cylinders
in z, and both canonical conditions. In particular, appending t to
their empty terminal stems is legal because t is nonnegative and
both fresh prefixes are zero. This proves positivity and completes
the density proof.

For a complete subalgebra C, a ground dense subset of B gives a dense
subset of the quotient after retaining the elements that survive.
This follows by taking a ground maximal antichain from the dense set
below a representative and projecting to C. It uses genericity, not
countable completeness of the generic ultrafilter.

## Relation to the positive cutoff theorems

The bound constant D is a total continuous function of finitely many
cutoffs. Its value at the zero input is its coordinatewise global
minimum. Thus an indexed family of the separate q_beta^D conditions,
with one choice per distinct upper marker, is within the positive
class in `continuous_cutoff_transformations.md`. The zero-bound
conditions q_eta^0 are also in that class. When handling an omega1
family of original conditions, the fresh eta and beta can be chosen
successively distinct and increasing, since every stage of that
recursion has only countably many predecessors.

The positive theorem concerns the separate conditions. It does not
say that their correlated intersections (1) are sigma-linked or
Knaster. Here eta is an internal cutoff target of beta. Its upper
bound by b, together with the beta condition, enforces the arbitrary
original comparison F. The finite stem cylinders similarly retain
the earlier forcing information.

Thus the unrestricted mixed quotient problem reduces to controlling
uncountable families of these positive intersections with their
ambient Boolean compatibility. No compatibility preservation from
the factors to the intersections is asserted. The unrestricted
Knaster property and the repair of Shelah's result remain unresolved.
