# Linear functionals in a prime-restricted Matet extension

Research note, 14 December 2026

Let \(N\) be a ground model of ZFC and \(G\) generic for the forcing
\(\mathbb M_p\) of [the single-prime note](prime-matet-dec14.md).
Write \(x\) for the union of the stems and \(C=[x]_{E_0}\).
Recall that a stronger tail uses successive nonempty finite unions of
earlier blocks, each union containing \(1\bmod p\) earlier blocks.
The stem can acquire an arbitrary finite union. The prime \(q\) below
is distinct from \(p\).

**Theorem 1.** In \(N[G]\), there is an \(\mathbb F_q\)-linear map
\[
                    L:\mathbb F_q^\omega\longrightarrow\mathbb F_q
\]
extending eventual value and definable from \(C\) and a ground
wellordering of the ground reals. In fact one may prescribe an initial
linear functional on any subspace if the subspace and the functional
are definable from these parameters.

In the extension clause, the resulting functional extends the
prescribed one. To impose eventual value as well, the prescription
must agree on the intersection with the eventually constant sequences.
For odd \(p\), taking \(q=2\) gives a definable choice between every
pair of complementary classes modulo finite changes. For \(q=p\)
the first assertion fails even with arbitrary ground parameters, by
applying \(L\) to the sequence of counts of a member of \(C\) modulo
\(p\). This would give the forbidden primitive of signed excess.

## 1. A linear block lemma

Work first in \(N\). Let \(V\) be a countable vector space over
\(\mathbb F_q\), \(1\) a distinguished nonzero vector, and
\(T_i\) partial linear injections on \(V\) fixing \(1\). For a
nonempty finite \(J=\{i_1<\dots<i_k\}\) put
\[
                     T_J=T_{i_k}\cdots T_{i_1}.
\]
Assume that for each fixed \(v\in V\), the vector \(T_Jv\) is defined
for every \(J\) with sufficiently large minimum. We use block
sequences of finite index sets \(B_i\), with \(|B_i|\equiv1\bmod p\).
The induced operators are \(S_i=T_{B_i}\), and \(S_J\) denotes
their analogous product. Refining a sequence means taking successive
unions of \(1\bmod p\) blocks, with arbitrary skips.

**Lemma 2.** There are a linear functional \(\ell:V\to\mathbb F_q\)
with \(\ell(1)=1\) and an infinite block sequence as above such that
at each step \(i\) one can require
\[
                      \ell(S_i v)=\ell(v)\quad(v\in P_i),
                                                               \tag{1}
\]
where the finite-dimensional test space \(P_i\) may be specified
from all preceding choices. One may also require the next block to
start above any bound specified at this step.

**Proof.** Call a subspace \(W\) permissible for the current sequence
if \(1\notin W\) and, for each \(w\in W\), all sufficiently late
finite products \(S_J\) send \(w\) into \(W\). This persists under
refinement and under changing a finite initial portion of the
sequence. Begin with \(W=0\) and the singleton blocks.

First, if some \(v\notin W\) satisfies \(S_i v\in W\) infinitely
often, pass to a subsequence of those \(i\)'s. Thin it further so
all subsequent finite products after any such first choice preserve
the membership of its image in \(W\). This is a diagonal thinning,
using permissibility for each previously selected image. Now enlarge
\(W\) to \(W+\mathbb F_q v\). This is permissible. It cannot contain
\(1\), because a relation \(v=c1+w\) with \(c\ne0\), \(w\in W\)
would make \(S_i v\notin W\) eventually.

Suppose this enlargement is unavailable. After thinning, the
operators induce partial linear injections \(R_i\) on \(V/W\) with
the following property. Writing a bar for the quotient, for each
fixed \(v\in V\) and all sufficiently late finite products,
\[
                       R_J\bar v=\overline{S_Jv}.                \tag{2}
\]
To verify this, choose finite-dimensional spaces \(U_i\) increasing
to \(V\), with \(1\in U_0\). Recursively choose the next operator far
enough that it is defined on \(U_i\) and sends a vector of \(U_i\)
into \(W\) exactly when that vector is already in \(W\). This uses
the finiteness of \(U_i\), permissibility and the unavailability of
the preceding enlargement. Take \(R_i\) on the image of \(U_i\).
Include \(S_i[U_i]\) in \(U_{i+1}\), as well as the next vector of
a fixed enumeration. This proves (2), with the chosen subsequence
relabeled.

Use the compact semigroup of Proposition 3 of the single-prime note
on the partial injections of \(V/W\), taking the intersection of
the tail closures of \((R_J,|J|\bmod p)\) in the graph topology.
All maps in the limit are partial linear injections fixing \(\bar1\).
There is an idempotent \(e\) whose first coordinate is the partial
identity on a subspace \(D\) containing \(\bar1\), with \(eKe\)
a compact group of permutations of \(D\) projecting onto
\(\mathbb Z/p\mathbb Z\). Here compactness follows also directly
from continuity of the sandwich map. Each orbit on \(D\) is finite,
since evaluation at any element is continuous into the discrete
space \(D\).

Choose \((h,1)\in eKe\) such that every \(h\)-orbit in \(D\)
has \(p\)-power length. To see that such a choice exists, start
with any lift of residue one. On any finite collection of its
orbits, take a positive power congruent to one modulo \(p\) and
divisible by all the prime-to-\(p\) parts of their lengths.
Pass to a limit in \(eKe\) along a sequence exhausting \(D\).
The finite restrictions then have the required property.

If \(h\) is nontrivial, enlarge \(W\) to the preimage \(W'\)
of \((h-I)D\). This is a strict enlargement and still excludes
\(1\). Indeed \(h(v)-v=\bar1\) would imply \(h^k(v)=v+k\bar1\),
so that \(q\) divides the length of this orbit, a contradiction.
Refine the block sequence so \(W'\) is permissible. At step \(i\)
approximate \((h,1)\) on the finite collection of \(h\)-orbits
of the images of the first \(i\) elements of \(W'\). Include
also the orbits of the images of all their already protected
finite-product images. Choose the approximating block sufficiently
far out that (2) holds for each of these finitely many actual
vectors. The new product sends them into \(W'\) because \(h\)
preserves \((h-I)D\). Keeping all these images on the list at
subsequent steps ensures permissibility for arbitrary late products.

Repeat each strict enlargement if applicable. At a countable limit
take the union of earlier subspaces and a diagonal sequence whose
tail refines each earlier sequence. Such a sequence is obtained by
choosing along a cofinal list of earlier stages, going far enough
at each step to be a block union of every one of the first finitely
many earlier sequences on that list. Congruence of the cardinalities
ensures these are admissible refinements. Each earlier vector then
has the required tail property in the union. Since \(V\) is countable,
one cannot make strict enlargements through all countable ordinals.
We therefore reach the case of (2) with \(h\) the partial identity
on \(D\).

Now construct a functional on \(V/W\) by finite extensions,
initially sending \(\bar1\) to one. Let \(L_0\) be the current
finite-dimensional domain and \(P\) the image of the prescribed
finite test space at this step. Include the next vector in an
enumeration of \(V/W\) in \(P\). Choose an arbitrarily late
nonempty \(J\) of cardinality \(1\bmod p\) such that \(R_J\) is
defined on \(P\), (2) holds for the actual test vectors, and
\[
             \operatorname{graph}(R_J)\cap(P\times(P+L_0))
                         \ \subseteq\ \{(v,v):v\in P\}.
\]
This is possible by approximating \((h,1)\) on finitely many graph
entries and using (2). In particular \((R_J-I)P\cap L_0=0\).
Extend the functional to vanish on \((R_J-I)P\) and extend it
further to include \(P\) in its domain. Use the union over \(J\)
as the next block. The resulting functional, pulled back to \(V\),
has the asserted properties. \(\square\)

## 2. Compact affine selections

**Proposition 3.** Let \(K\subseteq\mathbb F_q^C\) be a nonempty
compact affine subspace definable in \(N[G]\) from \(C\) and ground
parameters. There is an increasing unbounded sequence
\((m_i:i<\omega)\) of integers and a function
\(b:[\omega]^{<\omega}\to\mathbb F_q\), jointly coded by a
ground real, such that
\[
                      y\longmapsto\lim_i b(y\cap m_i)
\]
is a point of \(K\). Each limit here is eventual constancy.

**Proof.** Work below a condition forcing the hypotheses. As in
Proposition 3 of the single-prime note, fuse a sequence of blocks,
now recording all linear relations on each finite group of
evaluations. More explicitly, let \(m\) be the cutoff just past the
stem and the retained blocks. In the cone with the original stem
and the residual tail, denote its generic tail by \(z\). Decide
by pure extension, for all \(c,c_t\in\mathbb F_q\), whether
\[
              c+\sum_{t\subseteq m}c_t u(t\cup z)=0
                              \qquad\hbox{for every }u\in K .
                                                               \tag{3}
\]
This is a finite set of decisions. Retain one more block, increase
the cutoff past it and repeat. The old decisions remain valid
when the next block is omitted or appended in common, by the
change-of-stem isomorphisms. Consequently the recorded equalities
define a countable vector space \(V\) generated by \(1\) and
formal variables \(e_t\) for all finite \(t\subseteq\omega\),
quotiented by the stated relations. The constant \(1\) is nonzero
by nonemptiness of \(K\). For the next retained block \(a_i\),
the map fixing \(1\) and sending \(e_t\) to \(e_{t\cup a_i}\)
on the span of the previous variables is a partial linear
injection. Every vector is in the domain of all sufficiently
late products, since each new variable obtained by a block is
available before the following block.

Apply Lemma 2. Begin with a cutoff \(m_0\) past the stem. At step
\(i\) protect the span of the \(e_t\) with \(t\subseteq m_i\),
and choose the next block \(b_i'\) of the refined forcing tail
above \(m_i\). Increase \(m_{i+1}\) to a cutoff in the original
fusion just past that block. Thus
\[
                 \ell(e_{t\cup b_i'})=\ell(e_t)
                                  \qquad(t\subseteq m_i).
\]
Set \(b(t)=\ell(e_t)\). In a generic containing the resulting
condition, every \(y\in C\) eventually agrees with the generic
real. At each sufficiently late step, its prefix either acquires
exactly the protected block or is unchanged. Hence the limit exists.

To check membership in \(K\), take finitely many points of \(C\)
and a cutoff \(m_i\) beyond their differences from the generic
and after stabilization of all their values. They now have one
common tail. The table (3) at this cutoff gives all affine
equations on the projection of \(K\) to these points, since the
initial stem can be changed while keeping that tail. The proposed
values satisfy every such equation by linearity and \(\ell(1)=1\).
A finite-dimensional affine subspace is determined by its affine
equations, so these values occur in that projection. Compactness
now gives the full assertion. Such refinements were dense, which
completes the proof. \(\square\)

## 3. Proof of Theorem 1

Every real of \(N[G]\) is the value at \(x\) of a continuous
function coded in \(N\). Indeed, purely decide one more digit on
each assignment to the retained blocks at each stage. This gives
a continuous reading on the fusion chart, extending to all inputs
by the finite tables, with defaults for prefixes outside the chart.

Use the prescribed ground wellordering to list all ground codes
for continuous functions \(g:2^\omega\to\mathbb F_q^\omega\).
Starting with eventual value, or the specified initial functional,
extend the current linear map \(L_0\) on \(D_0\) to the span of
\(D_0\cup g[C]\). Possible values \(u(y)\) on \(g(y)\) form the
compact affine subset of \(\mathbb F_q^C\) determined by
\[
       \sum_{j<k}a_j u(y_j)=L_0\left(\sum_{j<k}a_jg(y_j)\right)
          \quad\text{whenever }\sum_{j<k}a_jg(y_j)\in D_0.
\]
It is nonempty by linear extension in the forcing extension, which
satisfies choice. The prior recursion is definable from \(C\) and
ground parameters. Proposition 3 therefore supplies an admissible
ground code for the next extension. Use the first such code under
the given wellordering. Take unions at limits. The continuous
reading observation gives the entire domain, proving the theorem.
\(\square\)

For an odd \(q\ne p\), this also gives a definable translation-invariant
\(\mathbb F_q\)-valued finitely additive probability on \(C\).
Given \(A\subseteq C\), fix any \(y\in C\) temporarily and apply
\(L\) to
\[
               \left(2^{-n}
                \sum_{z\in C,\ z\restriction[n,\infty)
                                =y\restriction[n,\infty)}1_A(z)
               : n<\omega\right).
\]
The value is independent of \(y\) because different choices change
only finitely many terms. Finite bit flips permute each sufficiently
late averaging set, giving invariance. This is a probability over a
finite field. It has no positivity assertion and it is not an
ultrafilter. Extending the construction uniformly through a tower
without choosing ground wellorderings at all stages is a separate
problem.
