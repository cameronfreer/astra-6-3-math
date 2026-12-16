# Finite permutations over arbitrarily many initial markers

Research note, 14 December 2026

Work in the model \(W=L(\mathcal C)\) of
[the paired prime construction](paired-prime-tower-dec14.md).
In particular the primes \(p_i\) are pairwise distinct.
Put \(D_d=\prod_{i<d} C_i\). A definition over \(u\in D_l\)
allows the sequence \(\mathcal C\), the tuple \(u\) and
ordinal parameters. Every member of \(D_l\) can be obtained
from any other by finitely many finite changes. Hence the
class \(\mathscr D_l\) of objects definable over \(u\) is
independent of its choice. These classes increase, and
\[
         W=\bigcup_{d<\omega}\mathscr D_d,
   \qquad \mathscr D_d\cap\mathbb R
             =\mathbb R\cap L[X_0,\ldots,X_{d-1}].
                                                               \tag{1}
\]
The second equality is the continuous reading argument of
Section 3 of the paired prime construction.

For a finite \(F\) definable over \(u\in D_l\), let
\(G_l(F)\) consist of all permutations of \(F\) preserving
the induced relations of all finite arities definable over
\(u\).

**Theorem.** Suppose \(d\ge l\), \(F\in\mathscr D_l\)
is finite and \(F\subseteq\mathscr D_d\). Every Sylow
subgroup of \(G_l(F)\) is cyclic. All its prime divisors
belong to \(\{p_i:l\le i<d\}\). In particular \(G_l(F)\)
is metabelian.

The distinction between a finite set being definable and
all its members being definable is essential here.

## 1. The last coordinate

We first prove that \(G_{d-1}(F)\) is a cyclic
\(p_{d-1}\)-group when \(d>0\), \(F\in\mathscr D_{d-1}\)
and \(F\subseteq\mathscr D_d\).
The empty case is immediate. Fix the earlier representatives
\(u=(X_0,\ldots,X_{d-2})\), and put \(r=d-1\).
There is an enumeration of \(F\) definable over \(u,X_r\)
since its finitely many members are all so definable.
Consequently there is a function, definable over \(u\),
\[
             f:C_r\longrightarrow\operatorname{Enum}(F).
\]
For each input search its finite changes for the first one
making the specified definition an enumeration. The search
succeeds by the choice of the definition. Enumerations are
bijections from \(|F|\) to \(F\).

If \(r=0\), the finite-state argument of Sections 5–7 of
the paired prime construction works with just one displayed
row. Here is the prime restriction in this case. Equality
of enumerations on common continuing tails yields finitely
many states and all sufficiently late transitions act by
permutations on them. Only skip and use matter. On an
infinite subsequence the use permutation is one fixed
\(v\). Group these positions into blocks with lengths one
modulo the required \(p_0\)-power and zero modulo the
prime-to-\(p_0\) part of the order of \(v\). Copy higher
input bits on one position of each block. On the resulting
chart the signed difference in selected block counts,
modulo the stabilizer of the initial state under the
primary component of \(v\), is a well-defined additive
displacement on enumerations, separating distinct ones.
It is definable from the ground chart and finite tables.
Preserving it on the image gives the desired cyclic
\(p_0\)-group bound.

Now assume \(r\ge1\). Write \(K=\operatorname{Sym}(|F|)\)
and compare enumerations by
\[
                     c(y,z)=f(y)^{-1}f(z)\in K .
\]
Fuse the decisions of \(c\) on all pairs of initial choices
which agree on the earlier \(r\) rows, with a common
continuing tail. Only comparisons within one low history
are used. This is legitimate because the representatives
in the parameters agree in each such pair. The comparison
is unchanged by any common subsequent assignment.

For a finite low history \(s\) and top assignments \(a\) on
its selected positions, put \(r_s(a)=c((s,a),(s,0))\),
using the common tail convention. In these expressions
the argument of \(f\) is the top projected real. The low
history records the parameters in the comparison. For a
later low word \(w\) and top bits \(t\), write
\(R_{s,w}(t)=r_{sw}(0,t)\). Inserting the choice with
earlier top bits zero and later top bits \(t\) gives
\[
                    r_{sw}(a,t)=r_s(a)R_{s,w}(t).
                                                               \tag{2}
\]
In particular \(R_{s,wv}(t,b)=R_{s,w}(t)R_{sw,v}(b)\).
The top-zero record on each edge is the identity. This
is the finite transition system in the proof of Lemma 1
of [the dual fibers note](dual-fibers-dec14.md). Equivalently
one can regard the inverse records as left translations on
the finite set \(K\). The group calculations can be made
in \(K\) itself using (2).

For completeness, the one-phase hypothesis \(P^+(r)\)
used there is supplied by induction on \(r\), for every
choice of the high prime distinct from the low ones.
[Reduction to subgroups](dual-minimization-dec14.md)
uses \(P^+(k)\) only for \(1\le k<r\) in normalizing
the bounded test fibers. For \(r=1\) its root argument
needs no inductive hypothesis. The resulting finite
systems meet exactly the assumptions of
[terminal matching](terminal-blocks-dec14.md), which gives
\(P^+(r)\). Fixed baseline words are allowed and are
implemented in (2) with zero top tags. This induction uses
a single high prime at each step.

The construction in Lemma 1 therefore gives a chart, a
\(p_r\)-element \(h\in K\) and, for each low history
\(s\) on the chart, a right factor \(b_s\), such that
the record of the selected new top bits \(a\), relative
to the original top-zero word on its low path, is
\[
                           h^{N(a)} b_s ,
                                                               \tag{3}
\]
where \(N(a)\) counts its ones. Indeed (5) there assigns
on an edge the record \(h_s^\epsilon u_s\) with the next
\(h_{s'}=u_s^{-1}h_su_s\), using here the record rather
than its inverse. Multiplying in (2) gives (3) with \(h\)
the initial record and \(b_s\) the product of the gauges
on the low path. Hence every comparison of two enumerations
on this chart at the same low history lies in \(\langle h\rangle\).

In the generic model take the fiber of the chart at the
actual earlier representatives and intersect the last
coordinate with \(C_r\). The fiber is nonempty and its
definition uses only \(u,\mathcal C\) and the constructible
chart. Any two members of this fiber have a common tail
after finitely many slots, as in the marker calculation.
Thus \(f(y)^{-1}f(z)\in\langle h\rangle\) on that fiber.
Its image under \(f\) is a definable relation of arity
\(|F|\). Each permutation in \(G_r(F)\) must preserve the
image. Conjugating by one enumeration in it therefore puts
the whole group into \(\langle h\rangle\). This proves the
last-coordinate claim.

## 2. Descent on the number of parameters

Fix \(l\) and induct on \(d\ge l\). If \(d=l\), each
singleton in \(F\) is definable over the base and the
group is trivial. Suppose \(d>l\). Put \(G=G_l(F)\)
and \(H=G_{d-1}(F)\). The last-coordinate argument gives
a cyclic \(p_{d-1}\)-group \(H\le G\).

Let \(Y=\prod_{l\le i<d-1}C_i\), allowing the empty
product. Fix one \(w\in Y\). For each permutation of
\(F\) outside \(H\), take a test distinguishing its
action on one fixed enumeration of \(F\). This needs
only finitely many tests, and any shorter tuples involved
can be read at specified positions of the enumeration.
Regard the additional parameter \(w\) in each test as a
variable. Denote the resulting predicates over the base
by \(\phi_j(t,v)\), applied to enumerations \(t\) of
\(F\) and \(v\in Y\). Define
\[
                Q(t)=\big(\{v\in Y:\phi_j(t,v)\}:j<s\big),
       \qquad F'=\{Q(t):t\in\operatorname{Enum}(F)\}.
\]
Then \(F'\in\mathscr D_l\) is finite.

Every member of \(F'\) belongs to \(\mathscr D_{d-1}\).
Indeed \(w\) supplies an enumeration of \(Y\) by finite
changes. Code the elements of \(F'\) as reals by this
enumeration. The resulting finite set of real codes is
definable over \(u,w\), and each individual real is
definable by its position in the lexicographic ordering
of that finite set. Decoding gives the assertion. This
step only uses finiteness, not a simultaneous choice of
the representatives in the successive rows.

The rule \(Q(t)\mapsto Q(\pi t)\) gives an action of
\(G\) on \(F'\), since equality of two \(Q\)-values is
a base test on a pair of enumerations. Likewise every
base test on tuples of members of \(F'\) pulls back to a
base test on enumerations, so the image is a subgroup
of \(G_l(F')\). The kernel is contained in \(H\), by
evaluation at the chosen \(w\) of the distinguishing
tests. Thus its order is a power of \(p_{d-1}\) and it
is cyclic. The image by induction has cyclic Sylow
subgroups with only the earlier primes. Distinctness
of the primes proves the Sylow and prime-divisor claims
for \(G\). The elementary finite group argument after
Proposition 6 of [the single-prime note](prime-matet-dec14.md)
shows that such a group is metabelian. \(\square\)

## 3. Consequence for arbitrary marker labels

The [canonization theorem](marker-canonization-dec14.md)
assigns to any \(a\in W\) an initial tuple \(u\) recoverable
from \(a\) over the marker base, and a finite set \(F\)
definable over \(u\) containing \(a\). All elements with
the same unary type as \(a\) over the marker base recover
that same tuple. Their type class \(T\) is itself
definable over \(u\). For instance, inside \(F\) use
the finite list of tests separating \(a\) from the
other types represented there, with the corresponding
truth values. Each such test can be chosen individually,
since there are only finitely many required.

On \(T\), every test with parameter \(u\) can be read as
a base test by recovering \(u\) from the first entry
of the input tuple. Thus the group of all permutations
of \(T\) preserving the induced base tests is metabelian.
In particular no list of five distinct members can be
end-homogeneous for all base tests, by Lemma 3 of
[the restriction ideal argument](restriction-ideal-dec14.md).
To see the passage from tests to group orbits explicitly,
within the finite set \(T\) take a finite list of relations
excluding the finitely many permutations failing the desired
matching. The table of those relations with distinguished
positions gives a test on the marked tuple. The set \(T\)
itself is available by recovering \(u\) from the first entry.

This is a conclusion about the paired marker model and
the indicated definitions. It does not produce the high
collapse rows, the projective recognition of their
presentations, or the ordinal-capture hypotheses of the
proposed lower bound for \(U_3\).
