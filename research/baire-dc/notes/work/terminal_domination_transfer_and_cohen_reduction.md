# Terminal domination and removal of a common Cohen remainder

6 November 2026. Author derivation only. The arbitrary mixed Knaster
quotient and the full repair remain unresolved.

Two reductions apply to the current problem. A common Cohen remainder
cannot create a new meager cover of a pre-existing Borel set in the
smaller model. Also, every real of the old terminal extension which
dominates the original ground already dominates the entire preterminal
model. The second assertion remains true after adjoining a relative
Cohen real to the old terminal model.

## 1. Countable forcing and two-model meager covers

Let R subset S be transitive ZFC models, let Q in R be a countable
forcing as computed in R, and use exactly the same fixed poset Q
over S. Let G be Q-generic over S. Let K be an S-coded Borel set.
All inclusions concern full interpretations of the codes.

**Theorem 1.** If K has an R[G]-coded meager Borel cover in S[G],
then K already has an R-coded meager Borel cover in S.

Choose R-names for closed nowhere-dense sets Z_n covering the proposed
cover. After restricting to a condition of G which forces these
properties in R, totalize the names as empty off that condition.
Choose p in G which, as a condition over S, forces K subset union_n Z_n.
Every condition of Q, including p, belongs to R.

Choose pruned closed-tree codes T_n for Z_n. For t<=p and n<omega
define in R the tree

    U_(t,n)={s in 2^<omega: t forces s in T_n},
    F_(t,n)=[U_(t,n)].

The forcing relation for membership of a fixed finite string in an
old tree name is the same over R and S. It refers to the same poset
and old name; equivalently, its deciding antichains are unchanged.
Each F_(t,n) is closed nowhere dense in R. The condition t forces
its full interpretation to be contained in Z_n. If it contained a
cylinder, t would force that cylinder into the nowhere-dense Z_n.

Fix x in K as evaluated in S. Since p forces x into union_n Z_n,
there are t<=p and n such that, over S, t forces x in Z_n. Every
finite prefix of x is an old finite object, so the preceding
agreement of the forcing relations puts x in F_(t,n).

The union of all F_(t,n), t<=p and n<omega, is an R-coded meager
Borel set, because Q is countable in R. It covers K in S. Inclusion
of Borel codes is absolute to further forcing extensions, so it
also covers K's full interpretation in S[G]. This proves the theorem.

The argument does not require the points of K to belong to R, and
does not replace the full Borel set by its old points. It does require
a common fixed countable poset. It does not apply directly to full
Hechler forcing recomputed over S.

## 2. Application to the specified ordinary Hechler real

Let N be a ccc extension of M, and let d be full ordinary Hechler
generic over N. Put

    u(n)=min{d(k):k>=n}.

We use the specified factorization from
[Palumbo, Theorems 3 and 4 and their proofs](https://arxiv.org/pdf/1201.2932).
The real u is nondecreasing Hechler generic over N. There is a
countably presented Cohen remainder c, with the same reconstruction
over either base, such that

    N[d]=N[u][c],    M[d]=M[u][c],
    c is Cohen over N[u].                             (1)

Concretely, use the values d(n)-u(n) on the plateau positions
{n:u(n)=u(n+1)}, enumerated in the shared model M[u]. The reconstruction
retains the original d; it does not substitute an unrelated generic.

**Corollary 2.** For every N-coded Borel K,

    K has an M[d]-coded meager cover
        iff K has an M[u]-coded meager cover.          (2)

Apply Theorem 1 with R=M[u], S=N[u] and the shared Cohen remainder.
The converse follows by persistence of Borel-code inclusions.

In particular (2) applies to the endpoint tree K_f in
[the capture dichotomy](endpoint_tree_capture_dichotomy.md),
SHA-256 `67C66A0904BA0886CD00361701C2E96A6A3AA753204728158433124A09C1562B`.
In each model that dichotomy turns a meager cover into a closed
nowhere-dense cover. The original candidate's cover question is
therefore exactly the question over the smaller terminal model M[u].

This does not remove all Cohen information from u. No intersection
claim for an infinite sequence of further factorizations is made.

## 3. Lower bounds for dominators after countable forcing

Let V be a ccc forcing extension of M, and let Q be any forcing
countable in V. Let y be a Q-name for a function, and suppose a
condition p forces y to dominate every member of (omega^omega)^M.

**Lemma 3.** Densely below p there is a condition t and a function
z in V which dominates M and such that t forces z<=y pointwise.

For each t<=p define in V

    z_t(n)=min{m: some q<=t forces y(n)=m}.

This minimum exists because y is forced total, and t forces z_t<=y.
If no t below some p'<=p made z_t dominate M, choose for every
t<=p' an f_t in M with f_t not <=*z_t. There are countably many t.
The ccc covering property for M subset V puts these f_t in a
countable set belonging to M. Choose F in M dominating that set.

The condition p' forces F<=*y. Choose t<=p' and N such that t
forces F(n)<=y(n) for all n>=N. Then z_t(n)>=F(n) on that tail,
contradicting f_t not <=*z_t. The same argument works below every
p'<=p, proving density.

The ccc covering step concerns a countable family of old functions.
It does not assert that V adds no unbounded functions.

## 4. All old-ground dominators dominate the preterminal model

Keep N and d from Section 2.

**Theorem 4.** Every y in M[d] which dominates M also dominates N.

First suppose y belongs to M[u]. Palumbo's representation theorem
for the nondecreasing generic gives nondecreasing unbounded z_0,z_1
in M such that

    z_0 composed with u composed with z_1 <=* y.       (3)

The left side dominates N because u does. Explicitly, for a in N
let b(n) be the least j with z_0(j)>a(n), and put

    H(k)=max({b(n):z_1(n)<=k} union {0}).

The set in this maximum is finite, and H belongs to N. Eventually
u(k)>=H(k). Substituting k=z_1(n), which tends to infinity, shows
z_0(u(z_1(n)))>a(n) eventually. This proves the assertion in M[u].

Now take y in M[d]=M[u][c]. In the shared Cohen presentation, apply
Lemma 3 with V=M[u]. On a condition in the actual generic filter,
y is above a function z in M[u] dominating M. The preceding
paragraph makes z dominate N, hence y does too.

The representation theorem is used only for the nondecreasing u.
Its direct analogue for the unrestricted ordinary generic d is
false, as Palumbo notes in Section 4.1. The countable-forcing lemma
is the step that passes from M[u] to M[d].

**Corollary 5.** If e is Cohen over M[d], every M-dominating function
in M[d,e] also dominates N. This does not require e to be Cohen
over N[d].

Apply Lemma 3 with V=M[d], a ccc extension of M, and then Theorem 4.
Thus the conclusion applies to the actual mixed Cohen factor
F=<M[d],e> even when e belongs to N[d]. In particular no M-dominator
in this factor is eventually bounded by a function in N; indeed
it is eventually strictly above each prescribed N-function.

## 5. Scope for the repair

Corollary 2 removes the shared Cohen remainder from the endpoint-tree
cover test. Theorems 4 and 5 give a uniform restriction on potential
dominators in the old terminal model and every actual mixed Cohen
factor. These are statements about all such dominators, not selected
reader formulas.

They do not yet exclude the sparse compact localization from the
preceding note. A compact set can contain a new branch without its
coordinatewise lower bound dominating M. Nor does the domination
restriction alone prove that the mixed quotient is Knaster.
