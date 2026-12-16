# Separated prefix covers characterize the remaining parity test

6 November 2026. Author derivation only. This gives an equivalent
compact-set formulation of the candidate test and identifies a limit
of the current width obstructions. It does not settle the mixed
Knaster quotient or complete the consistency repair.

## 1. The class of compact sets

Use the fixed old injective code on nonempty finite Baire sequences,

    code(w)=2^(j(w)+2),  j(w)>=|w|,  j(w)>=max(w).

Call a finite antichain F of nonempty Baire sequences separated if,
when it is enumerated as w_0,...,w_(r-1) in increasing order of
length, its lengths are distinct and

    |w_(i+1)|-1 > code(w_i) for every i<r-1.            (1)

The empty antichain is allowed. Write [F] for the union of the
cylinders [w], w in F. Define a class of compact sets by

    K in F_code iff for every n there is a separated F
       such that min{|w|:w in F}>n and K subset [F].    (2)

For empty F the length condition is vacuous. Thus the empty compact
set belongs to F_code.

The separation condition is precisely what allows one binary string
to put zeros on each interval [|w|-1,code(w)) and a one at code(w).
These intervals, including their endpoints, are disjoint and ordered.

## 2. Recorded hits give separated covers

For a binary string t and integers n,m, retain the finite set

    C(n,t,m)={w: |w|>n, code(w)<min(m,|t|),
                  t on [|w|-1,code(w))=0,
                  t(code(w))=1}.

Let B(n,t,m) be the prefix-minimal members of C(n,t,m).

**Lemma 1.** B(n,t,m) is separated.

First, two different members of C cannot have the same length.
Their zero runs would start at the same coordinate; the smaller
endpoint, which has bit one, would lie inside the other zero run.
Suppose |u|<|v| for two members of C. If code(v)<code(u), then
code(v) lies inside u's zero run, again a contradiction. If
code(u)<code(v) but |v|-1<=code(u), then code(u) lies inside v's
zero run, also a contradiction. Injectivity excludes equality of
the endpoints. Therefore |v|-1>code(u). Removing nonminimal
prefixes preserves this separation and makes the set an antichain.

Conversely, given a separated F with every |w|-1 at least |s|,
one may extend any binary string s to a finite t which records all
these hits: assign the indicated zeros and endpoint ones, and fill
all remaining coordinates arbitrarily. No assignments conflict.

## 3. An equivalent compact-set test

Let eta be Hechler over M, let d be full Hechler over M[eta], and put

    a=floor(d/2), c=d mod 2, R=M[a], W=M[eta,a].

Thus a is full Hechler over M[eta], c is Cohen over W, and M[d]=R[c].
For x in Baire space put f_x(k)=code(x restricted to k+1), and let

    q_x,z(n)=min{f_x(k)+1:k>=n,
                    z on [k,f_x(k))=0, z(f_x(k))=1}.

In a Cohen extension of a model containing x this function is total.

**Theorem 2.** The following are equivalent in the actual setting:

1. q_eta,c is eventually bounded by a function in M[d].
2. Some R-coded compact K in F_code contains eta in its full
   interpretation.

For 1 implies 2, use the compact code K=A(dot G,s,L) from
[the adaptive-prefix construction](adaptive_bounds_require_unbounded_prefix_ambiguity.md),
SHA-256 `D170D4AB6C30BAB56BC0C0D56C97769D9EC465A9A86DB51B25B8D100F3D7CA26`.
It belongs to R and contains eta. For any n choose k>=max(n,L)
and a binary extension t of s deciding dot G(k)=m. By the definition
of A, K is contained in [B(k,t,m)]. Lemma 1 makes this a separated
cover with all lengths greater than n. All these choices and finite
cover checks can be made in R, so K belongs to F_code as computed
there.

For 2 implies 1, fix such a K in R. For each n let D_n be the set
of binary strings t for which there is a separated finite cover F
of K, all |w|>n, whose hits are all recorded by t. This set is open.
It is dense: starting with s, choose a cover as in (2) with all
lengths greater than max(n,|s|), and apply the converse of Lemma 1.

The same D_n is dense over W. Finite covers of a compact code by
open cylinders have the same truth in both models. The actual c
therefore has an initial segment t_n in D_n for each n. In R[c],
choose the first such initial segment in a fixed enumeration and
the first finite cover witnessing its membership. Define

    G(c)(n)=1+max{code(w):w in that cover}.

K is nonempty because it contains eta, so the maximum exists.
Every x in the full interpretation of K has a prefix in that
cover. Its recorded hit proves q_x,c(n)<=G(c)(n). In particular
G(c) bounds q_eta,c pointwise. The selection is definable in R[c]
from K and c, and hence G(c) belongs to M[d].

By
[the single-parity equivalence](single_parity_reference_for_endpoint_capture.md),
SHA-256 `D0C8A5344BC0A5CBD1E7927F083F26B53FD1B5BAD70584953DCD4A52E50809CD`,
these conditions are also equivalent to the original endpoint tree
K_(f_eta) having an M[d]-coded meager cover.

This replaces the quantification over arbitrary adaptive bound
names by one fixed class of compact sets defined using finite
prefixes and their old codes.

## 4. Topological and ideal properties of the class

**Proposition 3.** F_code is a dense G_delta class in the Vietoris
hyperspace of compact subsets of Baire space, with the empty compact
set allowed. It is hereditary under compact subsets. If K is compact
and K is contained in a countable union of members of F_code, then
K itself belongs to F_code.

For the G_delta assertion, for each n take the union, over all
separated finite F with lengths greater than n, of the sets

    {K:K subset [F]}.

Each is Vietoris open, since [F] is open. Their intersection over n
is exactly (2). Every finite compact set satisfies (2): choose
prefixes which distinguish its finitely many points, then lengthen
them successively to meet (1). Finite compact sets are dense in the
hyperspace, proving density of each of the displayed open unions
and of F_code. The empty set is included directly.

Heredity is immediate. For the last assertion, suppose
K subset union_i K_i with every K_i in F_code. Fix n. Choose a
separated cover F_0 of K_0 above n. Choose F_1 covering K_1 with
all lengths greater than one plus every endpoint code in F_0.
Continue, at each step putting the new cover after all preceding
endpoint codes. Empty covers may simply be skipped.

The cylinders of the countable union of these finite covers form
an open cover of K. Compactness gives a finite subcover. Its members
still have the separation property; removing prefixes extending
other members gives a separated antichain, still covering K.
All its lengths exceed n. This proves (2).

Consequently, if I_code is the sigma-ideal of sets covered by
countably many compact members of F_code, its compact members are
exactly F_code. This assertion concerns the ideal so defined; it
does not assert that every arbitrary set with some prefix-cover
property is sigma-compact.

There is also an explicit G_delta envelope for any countable
sequence K_i in F_code. Enumerate the requirements (i,n). Starting
with an empty binary string, at requirement (i,n) choose a separated
cover of K_i with lengths greater than both n and the current string
length, and extend the string to record that cover. Make its length
increase even for an empty K_i. Let r be the union of these strings,
and put

    U(r,n)=union{[w]: |w|>n,
          r on [|w|-1,code(w))=0, r(code(w))=1},
    G_r=intersection_n U(r,n).

Then G_r contains every K_i. Every compact L contained in G_r
belongs to F_code: at each n compactness extracts a finite cover
from U(r,n), and Lemma 1 makes its prefix-minimal members separated.
All this takes place in the model containing the sequence K_i.
The reference r constructed here is not asserted to be Cohen.

The fact that this class is comeager in a hyperspace does not
establish that it contains a compact code capturing eta in R.
That remains the two-model forcing question in Theorem 2.

## 5. Separated covers allow widths unbounded over the old ground

The following construction checks that (2) does not itself give
an old bound on coordinate widths, even locally.

Suppose R contains a function g dominating M. Replace g, if needed,
by max(g(n),n+4) at coordinate n. We construct a perfect compact
K in F_code in R. Begin with m_0=0 and T_0={empty}; T_j will be a
finite set of nodes of the common length m_j.

At stage j form all children

    C_j={v concatenated with k:v in T_j, k<g(m_j)}.

List them as v_0,...,v_(r-1). Give child v_i the filler value i+1.
Choose lengths ell_i and nodes w_i successively:

    ell_0=m_j+1;
    w_i=v_i followed by the filler i+1 up to length ell_i;
    ell_(i+1)=max(m_j+1,code(w_i)+2).

Put m_(j+1)=ell_(r-1)+1 and let T_(j+1) consist of the same children
v_i followed by their respective fillers up to that common length.
Define K to be the compact set of paths through these finite levels.

Every node has at least four children at the next branching level,
so K is nonempty and perfect. The finite antichain {w_i:i<r}
covers K and satisfies (1). Its minimum length is m_j+1, which
tends to infinity, so K belongs to F_code.

At coordinate m_j the set of possible values is exactly
{0,...,g(m_j)-1}. At every coordinate strictly between m_j and
m_(j+1), the r distinct fillers occur. Therefore the coordinate
widths tend to infinity. They are unbounded over M because at the
infinitely many coordinates m_j their value is g(m_j), which
eventually exceeds every prescribed old h(m_j).

The same is true in every nonempty basic section K intersect [s].
Such a section contains all extensions in K of some node at a
sufficiently late T_j. At each later branching coordinate those
extensions realize all g(m_i) children, and at every intervening
coordinate they realize at least g(m_i) distinct fillers.

This is not a compact capture of eta. In this particular construction
all paths have small values at infinitely many of the last filler
coordinates of a stage. Indeed r>=4, the penultimate front node
contains filler r-1, and its code is greater than r. Thus at
n=m_(j+1)-1 we have x(n)<=r<n for every x in K. No path of K
dominates the identity function, whereas eta does.

The construction establishes only the stated limitation: the
separated-cover property, local growth of widths, and widths
unbounded over M are mutually compatible. Those restrictions alone
cannot eliminate the remaining case. The fact that the captured
point is the actual first Hechler real must still be used.

## 6. Exact outstanding statement

The candidate's open question is now:

    Can a full Hechler generic a over M[eta] produce in M[a]
    a compact K in F_code whose full interpretation contains eta?

A positive answer yields the parity bound and the endpoint-tree
cover. A negative answer proves this candidate passes the parity
test. Neither answer alone is asserted here to settle every mixed
Cohen quotient or the global consistency repair.
