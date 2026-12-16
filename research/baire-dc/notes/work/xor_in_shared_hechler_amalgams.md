# XOR in shared Hechler amalgams and the selector obstruction

1 November 2026. Author derivation only. No independent review or formal
verification. The unrestricted relative Knaster quotient question and the
full consistency repair remain open.

Two Cohen--Hechler algebras amalgamated over their specified old terminal
Hechler factor have a useful extra property: the XOR of their Cohen reals
is Cohen over that terminal factor. This distinguishes the canonical
amalgam from two natural ambient realizations of its vertices. In
particular, the actual joint selector algebra is not that amalgam with
the indicated vertex embeddings.

## 1. Setting and exact inputs

Work over a ground model M of ZFC. Write C=2^{<omega}, with longer
strings stronger, and let H be ordinary Hechler forcing with unrestricted
finite stems. Set

    A = RO(H^M),
    E_i = RO(C_{x_i} * H_h^full)    for i=0,1.

The specified embeddings A<=E_i keep the same terminal real h. Let
G_A be M-generic, and in M[h] put Q_i=E_i/G_A. The canonical amalgam is

    D = RO(A * (Q_0 times Q_1)).                              (1)

Its vertex maps are the usual complete maps from E_0 and E_1.

We use the projection formula from
[Ground evaluations for the old Hechler quotient](cohen_preextension_old_hechler_projection.md),
SHA-256 `779D724115A02574EDDC874EC4B5F71AEDC89F4286F78186DE98F041A11CC5CB`.
A dense ground condition in E_i is q=(p,t,dot f). Here dot f is a
global Cohen name for a function on omega. There is a ground dense
G_delta domain U_f on which its evaluation f is coordinatewise
continuous. In M[h], q survives in Q_i exactly when there is a ground
point a in [p] intersect U_f such that

    t is an initial segment of h,
    f(a)(n)<=h(n) for every n>=|t|.                            (2)

Define the full evaluation set in M[h] by

    Ehat_h(q) = {x in [p] intersect U_f :
                  t is an initial segment of h and
                  f(x)(n)<=h(n) for every n>=|t|}.

The same nonemptiness criterion holds with Ehat in place of ground
points, including after intersecting with a finite Cohen cylinder. This
is proved in
[Compact presentations and shared old-Hechler amalgams](compact_old_hechler_quotients_and_shared_amalgams.md),
SHA-256 `04ABB66B58146C4C576D9F0BA8916990FF98D7CC816AFD59EC50716EEBF20FC5`.
That source also gives a dense compact presentation and proves that D
has precaliber omega_1 in M. The new argument below does not infer
Knasterness of Q_i from that fact.

## 2. A continuous section inside two dense G_delta sets

**Lemma 1.** Let U_0,U_1 be dense G_delta subsets of Cantor space. For
binary strings p_0,p_1 of the same length there are continuous maps

    sigma_i : [p_0 XOR p_1] -> [p_i] intersect U_i

such that sigma_0(v) XOR sigma_1(v)=v for every v in their domain.
If the data belong to M, the maps have codes in M, and the assertion
holds for the interpretations of those codes in forcing extensions.

**Proof.** Write U_i as the intersection of open dense sets G_{i,n}.
Construct successive finite clopen partitions of V=[p_0 XOR p_1].
On each cell store a pair of equal-length strings s_0,s_1 extending
the initial p_i, with the cell contained in [s_0 XOR s_1]. Refinement
must extend the stored strings, increase their lengths, and put their
cylinders inside G_{i,n} at stage n.

For a point v in a current cell, choose

    x in [s_0] intersect G_{0,n} intersect (v XOR G_{1,n}).

This is possible because the two open sets are dense. Then x XOR v
extends s_1 and belongs to G_{1,n}. For a sufficiently large common
length L, let t_0=x restricted to L and t_1=(x XOR v) restricted to L.
Their cylinders lie in the required G_{i,n}. For every v' with
v' restricted to L=v restricted to L, the cell requirement for the
same pair t_0,t_1 holds. These neighborhoods cover the current compact
cell. Take a finite subcover and a disjoint clopen refinement, storing
the chosen pair on each new cell. We may require lengths at least n.

For each v, the unions of its successive stored strings define the
sigma_i(v). Locally constant finite approximations with lengths tending
uniformly to infinity prove continuity. The cylinder requirements give
membership in every G_{i,n}, and the paired prefixes give the XOR
identity. All stage requirements have finite clopen witnesses. These
same witnesses verify the assertions for new points in extensions.

## 3. An open cylinder in every sum of two positive evaluation sets

**Lemma 2.** Work in M[h]. If q_i survives in Q_i for i=0,1, then

    Ehat_h(q_0) XOR Ehat_h(q_1)

contains a nonempty open cylinder. In fact there are compact sets P_i
with codes in M, contained in Ehat_h(q_i), whose XOR sum contains such
a cylinder. Each compact set is interpreted in the current universe.

**Proof.** Write q_i=(p_i,t_i,dot f_i), and choose ground witnesses a_i
as in (2). For every k choose equal-length prefixes p_{i,k} of a_i,
extending p_i, so that on U_{f_i} intersect [p_{i,k}],

    f_i(x) restricted to k = f_i(a_i) restricted to k.           (3)

Coordinatewise continuity gives these prefixes. Apply Lemma 1 to get
maps sigma_{i,k} on V_k=[p_{0,k} XOR p_{1,k}]. Put

    P_{i,k} = range(sigma_{i,k}),
    g_k(n) = max { f_i(x)(n) : i<2 and x in P_{i,k} }.

The maximum is finite. Each f_i restricted to P_{i,k} is continuous
on a compact space. Finite clopen covers witness its bound, so the
bound also holds on the full interpretation of P_{i,k} in M[h]. After
the ground points a_i have been fixed, all these objects and the whole
sequence of choices can be chosen in M without using h. Hence

    g(n)=max {g_k(n):k<=n}

belongs to M. Choose k at least both |t_i| and a cutoff beyond which
h(n)>=g(n). For n>=k, all x in P_{i,k} satisfy

    f_i(x)(n)<=g_k(n)<=g(n)<=h(n).

For |t_i|<=n<k, the same inequality follows from (3) and the witness
a_i. Thus P_{i,k} is contained in Ehat_h(q_i). Lemma 1 gives

    V_k subset P_{0,k} XOR P_{1,k},

as required. For conditions in the dense compact presentation, this
says that the sum of every two nonempty represented compact sets has
nonempty interior. It does not assert that those two sets intersect.

## 4. The specified XOR is Cohen over the terminal factor

**Theorem 3.** In M[h], Q_0 times Q_1 forces that x_0 XOR x_1 is Cohen
over M[h]. Every finite XOR prefix has positive Boolean value. Thus D
has the specified complete factor

    A * C_{x_0 XOR x_1}.                                       (4)

**Proof.** Let W in M[h] be a dense open set of finite binary strings,
and start with a pair of surviving normalized ground conditions
(q_0,q_1). By Lemma 2 choose a cylinder V contained in their evaluation
sum. Choose a finite string w in W with [w] subset V, making |w| at
least the lengths of the finite Cohen components already used in q_i.
Pick x_i in Ehat_h(q_i) whose XOR belongs to [w]. Strengthen the Cohen
component of q_i by x_i restricted to |w|, keeping t_i and dot f_i.

The strengthened triples are ground conditions: finite strings are
ground objects even when selected in M[h]. Their evaluation sets
contain the chosen x_i, so both conditions survive by the full
evaluation criterion. The product condition forces the XOR to extend
w. Such refinements are dense for each W, proving Cohen genericity.

For full support, take empty terminal stems and the constant zero
bound. Prescribe any two finite Cohen prefixes with the desired XOR.
Both conditions survive for every h, by (2). Hence each XOR cylinder
has positive value over every A-generic h. This proves (4), including
the indicated identity on A.

Let g_x(n)=min{k>=n:x(k)=0} when x has infinitely many zeros. If x is
Cohen over M[h], then g_x is total and

    g_x is not <=* h.                                         (5)

For every N, extend a Cohen string by a block of ones on
[n,max(n,h(n))], with n>=N beyond its current length, and then a zero.
This is the dense requirement witnessing (5).

## 5. The common full-terminal realization is not regular

Put P=RO((C_{x_0} times C_{x_1})*H_h^full), with h full over the joint
Cohen extension. Both E_i embed completely into P over the same A.
The compact-presentation source proves that the natural map from
finite amalgam normal forms in D to their meets in P preserves and
reflects finite compatibility.

**Corollary 4.** That map is not regular. There is no complete embedding
of D into P that agrees with both indicated vertex embeddings.

Indeed D forces (5) for x=x_0 XOR x_1 by Theorem 3. In P this x is
already in the joint preterminal model, is Cohen over M, and its
next-zero function is dominated by the full terminal h. Thus P forces
g_x<=*h. A complete embedding preserving the vertices would preserve
the countable Boolean operations computing this arithmetic assertion
about x_0,x_1,h, which is impossible.

This strengthens the earlier warning that compatibility reflection
does not establish completeness. It supplies an explicit sentence
on which the canonical amalgam and the ambient realization disagree.

## 6. Application to the actual selector

Use the retained selector configuration

    T = RO(H_a * H_b^full)
      = RO((H_a * H_h^full) times C_z),
    b=2h+z,
    r(n)=a(2n) if z(n)=1, and a(2n+1) otherwise,
    c=z XOR (r mod 2),
    S_0=<r,h>_T,  E=<c,h>_T,  S=<r,h,z>_T=<S_0,E>_T.

All brackets denote complete generation. The specified complete
factors S_0=RO(H_r*H_h^full) and E=RO(C_c*H_h^full) are proved in
[Selector factors and the boundary of the fixed-Hechler gap argument](selector_marginal_factors_and_fixed_hechler_boundary.md),
SHA-256 `D221E2820B90FDF6D095BCDEA4C13E8B278452B7444AD7525964A1B81316AF53`.
Let A=<h> be their common specified old Hechler factor. This notation
does not assume that their intersection is exactly A.

Define a second digit of r by

    y(n)=floor(r(n)/2) mod 2.

Both fibers of k -> floor(k/2) mod 2 are unbounded. Appending large
integers realizing any requested finite bit extension shows that y
is full-support Cohen over M. Since h is full Hechler over M[r], it
is full Hechler over M[y]. Old countable Hechler maximal antichains
from M[y] remain predense in the full poset of M[r]. Every condition
of C_y*H_h^full has positive image: first force its finite y-prefix
using r, and then use its named bound as an M[r]-bound with the
prescribed finite h-stem. Consequently

    E_y=<y,h> <= S_0

is a complete Cohen--Hechler factor, again with this same A.

Consider the canonical amalgam

    D_sel = S_0 *_{A} E
          = RO(A * ((S_0/G_A) times (E/G_A))).                 (6)

The complete inclusion E_y<=S_0 induces, with A unchanged, a complete
inclusion E_y*_{A}E <= D_sel. This follows by taking the complete
quotient inclusion over A and then its product with E/G_A. Therefore
Theorem 3 gives

    D_sel forces w=c XOR y is Cohen over M[h],
    and hence g_w is not <=* h.                               (7)

The actual selector has the opposite behavior. Set

    theta(k)=(k mod 2) XOR (floor(k/2) mod 2).

The residues 0,3 modulo 4 give theta=0, and the residues 1,2 give
theta=1. Thus both fibers are unbounded. In M[a] the set

    L={n:theta(a(2n))=1 and theta(a(2n+1))=0}

is infinite: beyond any finite Hechler stem and any proposed cutoff,
append a pair above the old bounds in the indicated fibers. Put
F(n)=min(L minus n), where L minus n means its elements at least n.
Then F belongs to M[a]. For n in L, the selector identity gives

    w(n)=z(n) XOR theta(r(n))=0,

whether z(n)=0 or z(n)=1. Since h is full Hechler over M[a],

    g_w(n)<=F(n) for all n, and F<=*h.

Consequently the actual T, and its complete subalgebra S, force

    g_w<=*h.                                                  (8)

The next-zero function is total because L is infinite. Notice that
this proof of (8) needs no assertion that h is full Hechler over
M[r,c], which is false in this configuration.

**Corollary 5.** There is no complete embedding D_sel->S, or D_sel->T,
agreeing with the specified maps on both S_0 and E.

Such an embedding would preserve y,c,h and thus the countable Boolean
operations computing (7), contradicting (8). In particular, the two
known complete factors cannot be combined to identify S with their
canonical amalgam over <h>.

## 7. Consequence for the repair strategy

The canonical amalgam itself exists. The sweetness of its two vertices
also makes it sweet by Roslanowski--Shelah,
[*Sweet & sour and other flavours of ccc forcing notions*, Theorem 4.1.5(1)](https://shelah.logic.at/files/95909/672.pdf).
That theorem does not assert that a preassigned ambient realization of
the two vertices contains their canonical amalgam by a complete map.
Corollaries 4 and 5 show explicit failures of that additional assertion.

Thus this supplies a check that any proposed repair using overlapping
cores must pass. Pairwise complete embeddings and even the finite
compatibility calculation from Corollary 4 do not suffice. One must
also establish preservation of maximal antichains for the joint map,
or work with a different, justified construction.

The argument does not determine whether Q_i is Knaster. It also leaves
S/S_0 and the remainder of the full selector core in the long ambient
iteration undecided. In particular, failure of this prescribed
amalgam embedding is not a counterexample to the absolute single-Cohen
Knaster theorem or to the desired consistency statement.
