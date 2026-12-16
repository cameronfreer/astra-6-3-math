# Adaptive bounds require unboundedly many candidate prefixes

6 November 2026. Author derivation only. This gives a necessary
condition on the adaptive bounds left by the single-parity reduction.
It does not rule out all adaptive bounds or settle the mixed Knaster
quotient.

## 1. Setup

Use the old injection code:omega^<omega\{empty}->omega from the
endpoint construction. Its values are even, code(w)>2|w|, and
code is injective. In the specific construction,

    code(w)=2^(j(w)+2),    j(w)>=|w| and j(w)>=max(w).

Let eta be Hechler over M, put N=M[eta], and let d be full ordinary
Hechler over N. Write

    a(n)=floor(d(n)/2),    c(n)=d(n) mod 2,
    R=M[a],               S=N[a],
    f_eta(k)=code(eta restricted to (k+1)).

Then c is Cohen over S, M[d]=R[c], and eta does not belong to R.
The last assertion is the no-Cohen case of
[one-step non-recovery](one_step_nonrecovery_by_cohen_absorption.md),
SHA-256 `442691BC19187B77FB24C4D1484754B5DCB7E5E2FF7FFCE6771ABF5302B48DA2`,
applied to the full terminal Hechler real a.

For any x in omega^omega define f_x(k)=code(x restricted to (k+1)).
For a Cohen real z, let

    q_x,z(n)=min{f_x(k)+1:k>=n,
                 z on [k,f_x(k))=0 and z(f_x(k))=1}.

Cohen forcing over a model containing x forces this function total:
above every finite condition and cutoff it can prescribe one more
such zero block followed by a one.

By
[the single-parity theorem](single_parity_reference_for_endpoint_capture.md),
SHA-256 `D0C8A5344BC0A5CBD1E7927F083F26B53FD1B5BAD70584953DCD4A52E50809CD`,
the remaining candidate test is whether q_eta,c has a bound in R[c].

## 2. A forced finite bound must already contain a hit

For a finite binary string t and integers n,m, form the finite set

    C(n,t,m)={w: |w|>n, code(w)<min(m,|t|),
                  t on [|w|-1,code(w))=0,
                  t(code(w))=1}.

This set is finite because code is injective and its values are
bounded here. It is computed from old code and finite data, without
eta. Let B(n,t,m) consist of the members of C(n,t,m) having no
proper initial segment in C(n,t,m). Then B is an antichain and

    union{[w]:w in B(n,t,m)}
       =union{[w]:w in C(n,t,m)}.                       (1)

Here [w] is a cylinder in Baire space.

**Lemma 1.** In any model containing x and code,

    t forces q_x,z(n)<=m
      iff x belongs to union{[w]:w in B(n,t,m)}.        (2)

For the reverse implication, a candidate w which is a prefix of x
records a hit whose endpoint is below m and already decided by t.
Thus it forces q_x,z(n)<=m.

Conversely, suppose t has no such hit. Extend t with zeros through
coordinate m if needed. No new endpoint bit one is introduced below
m, and the old prefix had no hit there. This extension forces
q_x,z(n)>m. Its eventual totality is supplied by Cohen forcing and
does not require a hit below m. Hence t cannot have forced the
opposite inequality. This proves (2), including m=0.

This lemma concerns actual forced bounds. A finite string merely
compatible with a future hit is not enough.

## 3. A compact parameter set determined by the bound name

Let dot G be a total R-Cohen name for a function omega->omega.
Let s be a finite binary string and L an integer. Define in R

    A(dot G,s,L)=intersection over n>=L and all (t,m) with
          t extending s and t forcing dot G(n)=m,
        of union{[w]:w in B(n,t,m)}.                   (3)

All forcing in this definition is over R. The indexing set is
countable. Old deciding antichains remain maximal when the same
Cohen forcing is used over a larger model.

**Theorem 2.** The code (3) is compact. In every larger transitive
model containing R and x,

    x in A(dot G,s,L)
       iff s forces q_x,z(n)<=dot G(n) for all n>=L.   (4)

To prove (4), apply Lemma 1 to every deciding extension of s.
If s forces the inequalities, every deciding extension supplies
the corresponding hit. Conversely, the deciding extensions are
dense and each forces its inequality, so s forces all of them.

The set A is closed because every set in the intersection (3) is
a finite union of clopen cylinders. To check compactness, choose
one deciding pair (t_n,m_n) for every n>=L. For any coordinate i,
take n>=max(L,i). Every prefix in B(n,t_n,m_n) has length greater
than n. Thus the finitely many such prefixes bound all possible
values of x(i) for x in A. The closed set A is contained in a
product of finite sets and is compact. If any selected union is
empty, A is empty and the same conclusion holds.

In the actual setting, if g=dot G[c] bounds q_eta,c eventually,
the forcing theorem over S gives s in the c-generic filter and
an integer L such that eta belongs to A(dot G,s,L). A name for an
actual g can first be totalized over R off a condition in that
filter. Thus the total-name convention loses no possible bound.

Unlike a localization code built from the actual parity real c,
the compact code (3) already belongs to R=M[a].

## 4. Uniformly bounded ambiguity is impossible

For a fixed total name dot G and s, define in R

    b_dotG,s(n)=min{|B(n,t,m)|:
                       t extends s and t forces dot G(n)=m}. (5)

The minimum exists because deciding extensions exist. It measures
the smallest number of incompatible candidate-prefix cylinders
which can occur in a decision of the nth value below s.

**Theorem 3.** If s forces over S that dot G eventually bounds
q_eta,z, with a fixed eventual cutoff L, then

    b_dotG,s(n) tends to infinity.                    (6)

Suppose instead that b_dotG,s(n)<=K for infinitely many n, for
some fixed finite K. This assertion about the R-function (5) is
absolute. In R choose increasing n_i and corresponding deciding
pairs (t_i,m_i) with at most K minimal candidates. Every candidate
has length greater than n_i.

The compact set A=A(dot G,s,L) is contained in each of these
finite unions after discarding any n_i<L. It has at most K points.
Indeed, if it had K+1 distinct points, choose i so large that
their prefixes of length n_i already distinguish them pairwise.
Each candidate cylinder at index i can then contain at most one
of those points, and there are at most K such cylinders.

A finite compact set with a code in R has no new points in an
outer model. For example, R can isolate its finitely many paths
by finite prefixes and recover each unique path; nonemptiness
of any remaining compact subtree is absolute. But (4) puts eta
in A, whereas eta is not in R. This is a contradiction and
proves (6).

Consequently, for every K, all sufficiently late n have the
following property: every extension of s which decides dot G(n)
must contain more than K incompatible minimal candidate prefixes.
This is stronger than requiring one candidate or merely requiring
long input strings. The cutoff can depend on K and s.

## 5. A concrete class of adaptive searches excluded

Every w in C(n,t,m) ends its zero block at a different position
code(w), by injectivity. That position is a transition from zero
to one in t, since code(w)>|w|-1>=n. Therefore

    |B(n,t,m)|<=|C(n,t,m)|
       <=number of zero-to-one transitions in t
                              at positions below min(m,|t|). (7)

If, below a proposed bounding condition s, infinitely many
coordinates of dot G can be decided on strings with at most K
such transitions for one fixed K, then dot G cannot be a bound.
Those strings may be arbitrarily long. Thus this excludes some
adaptive searches not addressed by a uniform finite-lookahead
argument, such as searches admitting decisions after only a
bounded number of completed zero runs.

Counting all possible prefix nodes without removing extensions
would give a weaker criterion. Repeating guesses along one chain
does not increase the number in (5), and cannot evade Theorem 3.

## 6. Limits and the next test

Unboundedly many candidates do not themselves give a contradiction.
A compact set defined by increasingly large finite collections of
prefixes can have a perfect set of branches. The theorem does not
make (3) finite in that case, and non-recovery alone does not exclude
eta from such a compact set.

The remaining adaptive-bound search must therefore handle names
whose every sufficiently late decision has arbitrarily many
incompatible candidate prefixes. Ruling those out would prove the
single-parity test, but no such argument is supplied here.

The endpoint candidate, the arbitrary mixed Cohen-factor Knaster
quotient, and the full repair remain unresolved.
