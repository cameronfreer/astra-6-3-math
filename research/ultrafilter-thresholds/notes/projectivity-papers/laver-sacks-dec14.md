# Real degrees after Laver forcing and a tail with the Laver property

All the forcing arguments in this note take place in choice
models. If \(N\) is a ground model, “recovers \(x\) over \(N\)”
will mean that there is a real code \(a\in N\) for a Borel
operation taking the given real to \(x\). In particular any
transitive inner model containing \(a\) and the given real
contains \(x\).

## 1. Statement

Let \(N\subseteq N[s]\subseteq W\), where \(s\) is Sacks generic
over \(N\) and \(W\) has exactly the reals of \(N[s]\).
Let \(\ell\) be Laver generic over \(W\) and suppose
\(M\supseteq W[\ell]\) has the following localization property:
for each \(z\in R^M\) there is a list \((S_n:n<\omega)\)
in \(W[\ell]\) with
\[
      S_n\subseteq 2^{\ell(n)},\quad |S_n|\le 2^n,\quad
                            z\restriction\ell(n)\in S_n .
\]
Use \(R=2^\omega\). This is a special case of the Laver property
for the pair \(W[\ell]\subseteq M\), applied to the sequence of
finite strings \(z\restriction\ell(n)\). Sacks forcing after
the Laver step is one example. The earlier Sacks step may be
omitted.

**Theorem.** If \(z\) is a real of \(M\) outside
\(W\), it recovers \(\ell\) over \(W\). If the first Sacks step
is present, the same \(z\) recovers **both** \(s\) and \(\ell\)
over \(N\). In particular every real of the iteration outside
\(N\) then recovers \(s\) over \(N\).

The intermediate \(W\) permits, for example, a closed collapse
computed over \(N[s]\). Subsequent steps adding no reals also do
not affect the conclusion. There is no assertion that a new real
recovers arbitrary sets of ordinals added by a no-real step.

## 2. A finite system of centers

Recall that a Laver tree is a subtree of \(\omega^{<\omega}\)
with a stem, above which every node has infinitely many immediate
successors. We may restrict to trees whose branches are strictly
increasing above the stem. A pure extension retains the stem.
A name for an element of a fixed finite set can be decided by
a pure extension. Indeed call a node good if some pure extension
of the tree above the node decides the name. Infinitely many
good immediate successors would give infinitely many deciding
the same value, whose trees together witness goodness of the
node. A bad node therefore gives a subtree of bad nodes, contrary
to the density of decisions with possibly longer stem.

Work in \(W\). Suppose a given Laver condition forces that
\(\dot U\) is a nonempty pruned binary tree such that
\[
               |\dot U\cap 2^{\ell(n)}|\le 2^n .
\]
Here pruned means each node extends to arbitrarily long nodes.
No perfectness assumption is used.

Refine any given Laver condition by fusion. At a node \(u\)
above or equal to the stem and of length \(n\), for each immediate
successor \(u^\frown k\) decide by pure extension
\[
               B_{u,k}=\dot U\cap 2^k .
\]
This is a finite decision and \(|B_{u,k}|\le 2^n\).
Thin the successors of \(u\) to an infinite set so that for a
nonempty finite \(V_u\subseteq 2^\omega\), of size at most \(2^n\),
and each \(l<\omega\), all sufficiently large retained \(k\)
satisfy
\[
               B_{u,k}\restriction l=V_u\restriction l .
                                                               \tag{1}
\]
Here restriction of a finite set of strings or reals means
the set of their restrictions. For existence, list the elements
of \(B_{u,k}\) in lexicographic order, padding by repetitions
to length \(2^n\) and padding the individual strings by zeros.
Use compactness of the finite power of Cantor space to take a
convergent subsequence, and take the set of its limit coordinates.

Process successive levels in order. Later pure refinements
preserve the earlier decisions. The resulting Laver tree \(P\)
and the finite sets \(B_{u,k}\) and \(V_u\) are coded by a
single real. For each retained successor \(v=u^\frown k\)
we have
\[
                    V_v\restriction k=B_{u,k}.                   \tag{2}
\]
Indeed at all later decisions below \(v\), the restriction to
length \(k\) is already fixed, and taking the limit preserves it.
Consequently for every fixed \(l\), all sufficiently large
successors \(v\) satisfy \(V_v\restriction l=V_u\restriction l\).
Whenever \(b\) is the generic branch of \(P\) and \(z\in[\dot U]\),
the following membership tests hold:
\[
         z\restriction k\in B_{u,k}
                \quad\text{if }u^\frown k\subset b .             \tag{3}
\]
The construction below applies to **every** pair \(b,z\)
satisfying (3) on the thinned tree.

## 3. Decoding the Laver branch

First work with a single such system of centers. We thin \(P\)
to a Laver subtree \(Q\), adjoining one successor at each
step \(j\ge 1\), with each adjoined node scheduled infinitely
often to acquire successors. The stem is present at step zero.
Use a strictly increasing sequence \(L_j\) of integer lengths,
starting high enough to separate the distinct centers at the
stem. At step \(j\), adjoining a successor \(v=u^\frown k\)
of an already present node, require \(k>L_{j-1}\) and
\[
       B_{u,k}\restriction L_{j-1}
          =V_v\restriction L_{j-1}
          =V_u\restriction L_{j-1}.
\]
This is possible by (1) and (2). Choose \(L_j>L_{j-1}\)
separating the distinct members of the union of \(V_v\) and
the finite sets at its ancestors.

Fix \(b\in[Q]\) and \(z\) satisfying (3). For each node \(u\)
on the branch from the stem onward there is a unique
\(a_u\in V_u\) agreeing with \(z\) through length \(L_{j(u)}\),
where \(j(u)\) is the step at which \(u\) was adjoined. This
follows from the decision at the next node. If the center
changes at \(v=u^\frown k\), its first disagreement with the
old center occurs between \(L_{j(v)-1}\) and \(L_{j(v)}\).

Suppose \(z\) is not one of the countably many centers.
Starting from a known node \(u\), follow the branch conceptually
until the next change of center, say at \(v\). It exists,
since otherwise \(z=a_u\). The first integer \(j\) for which
\(z\restriction L_j\notin V_u\restriction L_j\) is exactly
\(j(v)\). In fact \(z\) still agrees with the old center
through length \(L_{j(v)-1}\), and the new center cannot be
any member of \(V_u\) because \(L_{j(u)}\) separated its members.
The construction at step \(j(v)\) separates the new center
from all of \(V_u\).

The integer \(j(v)\) identifies the particular node \(v\)
globally. It gives all intervening branch entries, including
those at which the center did not change. Starting with the
stem and repeating the computation recovers \(b\) from \(z\)
and the ground real coding the construction. These are Borel
operations, with a default value on unsuccessful inputs.

## 4. Uniform decoding through an earlier Sacks step

We establish the following assertion in \(N[s]\). For every
system of centers \(P,(B_{u,k}),(V_u)\) satisfying (1),(2),
there is a Laver subtree \(Q\subseteq P\) and a real code in
\(N\) such that whenever \(b\in[Q]\) and \(z\) satisfies
(3) and is not a center, that code and \(z\) recover \(b\)
and \(s\). The construction gives the assertion for new
\(b,z\) in further extensions as well.

For this work in \(N\) below a Sacks condition and with a
name for the system. By fusion read its real code continuously
from \(s\) on a perfect set. To see the reading assertion,
at the \(n\)-th finite splitting front refine each of the
finitely many pieces to decide the next bit of the real code,
then split it again. The resulting perfect set has the claimed
continuous reading. Use a coding giving continuous finite data
and continuous lists of the finitely many center reals at
each fixed node, repeating entries or supplying defaults when
necessary. We may thin to a perfect set where the stem is
fixed and all the required countable tests on the system hold
everywhere. The tests are Borel. A Borel set of exceptions
with a perfect subset would give a stronger condition forcing
failure. A countable Borel set of exceptions can be avoided by
a perfect subset. The validity of these Borel tests on a
perfect set is absolute by the wellfounded-tree test for
emptiness of a Borel set.

Write the original perfect set as \(P^*\). Consider the
countably many continuous center functions \(f_i:P^*\to R\)
in the reading. Thin to a perfect \(P'\subseteq P^*\) with
the following properties.

* For distinct \(x,y\in P'\), if \(f_i(x)=f_j(y)\), then
  \(f_i,f_j\) are locally constant on \(P^*\) at \(x,y\)
  respectively.
* On \(P'\) each test \(f_i(x)=f_j(x)\) is locally constant
  as a truth value. Each \(x\in P'\) also has a neighborhood
  in \(P^*\) on which \(f_i\) is constant or on which \(f_i\)
  has no points of local constancy.

For the first property avoid, off the diagonal, the boundaries
in \((P^*)^2\) of the closed equality sets. Equality at an
interior point gives the assertion. For the second avoid
the boundaries of the one-variable equality sets and of
the open sets of local constancy. All the indicated boundaries
are closed nowhere dense. A binary splitting scheme suffices:
at each level shrink all pieces so their individual points
and the ordered pairs from distinct pieces avoid the first
finitely many respective boundaries, requiring diameters
to decrease to zero. The finitely many conditions are dense
open on the finite product of the pieces.

We now perform Sacks fusion while installing the Laver
successors. Each installed Laver node \(u\) has an associated
compact clopen piece \(C_u\) of \(P'\) on which it is valid
and on which each of its finitely many center functions
is either constant or nowhere locally constant on the
original domain \(P^*\). Write
\[
                  K_u=\bigcup_{r\in C_u}V_u(r).
\]
This is compact. For \(r\in C_u\), a center at any other
node evaluated at this same \(r\) that does not belong to
\(V_u(r)\) cannot lie in \(K_u\). Indeed equality with a
center at a distinct \(r'\in C_u\) would force that center
function to be locally constant at \(r'\) on \(P^*\), hence
constant throughout the chosen \(C_u\). It would already give
equality at \(r\).

Start with one nonempty clopen piece for the stem, shrinking
to make the size of its list constant and some fixed \(L_0\)
separate its distinct values pointwise. At Sacks round \(n\)
there are finitely many active clopen pieces of diameter
at most \(2^{-n}\), each lying inside or disjoint from
each previously installed \(C_u\). For every Laver node
present at the start of this round and each active piece
inside \(C_u\), install one successor \(v=u^\frown k\)
at a fresh global integer step \(j\). Shrink that piece
as needed. Choose \(k\) fresh for \(u\), with \(k>L_{j-1}\),
and require
\[
      B_{u,k}(r)\restriction L_{j-1}
          =V_v(r)\restriction L_{j-1}
          =V_u(r)\restriction L_{j-1}.
\]
First choose a point \(r\) of the current piece and use
(1),(2), then use continuity to obtain the same requirements
on a smaller nonempty clopen piece.

Choose \(L_j>L_{j-1}\) separating the distinct values of
\(V_v(r)\) and satisfying the following condition for every
ancestor \(a\) of \(v\):
\[
    w\in V_v(r)\setminus V_a(r)
      \quad\Longrightarrow\quad
    w\restriction L_j\notin K_a\restriction L_j .                 \tag{4}
\]
This is possible at the chosen point by compactness and
the preceding observation about \(K_a\). Shrink again
to preserve the finitely many requirements, using the local
constancy of the pointwise equality tests. Also ensure the
required constancy alternative for each center function at
\(v\). Use this piece as \(C_v\) and record the common
length-\(n\) prefix of its Sacks branches with the step \(j\).
All later refinements are by inclusion. At the end of a round
split every remaining active piece into two smaller disjoint
nonempty clopen pieces with the required smaller diameters.
This completes the recursion.

In the final perfect set each Sacks branch \(s\) determines
a Laver tree \(Q_s\) formed by the nodes with \(s\in C_u\).
Every such node gets a new immediate successor in every
subsequent round, so this is a condition. For \(b\in[Q_s]\)
and \(z\) as above, each center \(a_u\in V_u(s)\) along \(b\)
is determined pointwise by the same prefix requirement as
in Section 3. The decoding procedure does not have to know
\(s\). Given a recovered node \(u\), search for the first
\(j\) for which \(z\restriction L_j\notin K_u\restriction L_j\).
It is exactly the step of the next change of center, by
(4) and the argument of Section 3. This recovers the next
node and also the recorded prefix of \(s\). Infinitely many
changes yield unboundedly long prefixes of \(s\), since
each round contains only finitely many steps. All the compact
trees of prefixes for the \(K_u\)'s and all the step records
are coded by one real in \(N\).

This proves the assertion by density in Sacks forcing, for
an arbitrary name for the system. Its conclusion applies also
in \(W\) to any such system there, since its code is a real
in \(N[s]\). For the selected tree and code the verification
is the same finite-prefix argument in the larger universe.

## 5. Completion of the proof

In \(W[\ell]\), for each pruned tree \(U\) of the width
specified in Section 2, there is a system as in Sections 2–4
whose membership tests hold for all branches of \(U\).
Indeed below any condition forcing the asserted properties
of a name \(\dot U\) the construction yields a stronger
condition with such a system. The set of these conditions
is dense below the given condition, and the membership tests
are statements about the finite levels of \(U\), hence remain
valid for every branch in any further extension.

Given \(z\in R^M\setminus W\), take the list \(S_n\) of
Section 1. In \(W[\ell]\) form the tree of strings whose
restrictions at lengths \(\ell(n)\) not exceeding the length
of the string belong to \(S_n\), then prune to the nodes with
arbitrarily long extensions. This does not remove any initial
segment of \(z\), since the finite tests on the tree are
absolute. The resulting \(U\) has the required width.
All the centers are in \(W\), so \(z\) cannot equal one of
them. The decoding argument proves the theorem for \(z\).

For completeness, if \(s\) was added and \(z\in N[s]\setminus N\),
Sacks fusion reads \(z\) continuously and injectively from \(s\)
on a stronger perfect condition. Below every piece of a finite
front there are refinements giving two incompatible output
prefixes, or else that piece would already decide the whole
real. Use these refinements as the next splitting front and
decide longer output prefixes at each step. The inverse of
the continuous injection on the resulting compact set gives
the required recovery.

## 6. A ccc obstruction

Suppose \(N\subseteq M\) are choice models with the same
\(\nu=\omega_1\), and \(M/N\) has the \(\nu\)-approximation
property. Suppose \(D\subseteq M\) is a ccc ground of \(M\).
The following argument also works if the indicated generic
filter lies in some ccc extension of \(D\) contained in \(M\).
Assume a poset \(Q\) has the same presentation in \(N\) and
\(D\), with a common enumeration \((p_i:i<\nu)\) and a common
array \((q_{i,\xi}:i,\xi<\nu)\) of conditions such that
for each \(i\) the \(q_{i,\xi}\) are pairwise incompatible
extensions of \(p_i\). Suppose \(M\) contains a \(Q\)-generic
filter \(G\) over \(N\).

**Lemma.** Under these hypotheses \(D\) has a real outside \(N\).

**Proof.** Otherwise every subset of \(\nu\) in \(D\) belongs
to \(N\). Indeed all its countable initial segments can be
coded by reals using enumerations in \(D\). The resulting
codes also belong to \(N\) and reconstruct the segments
there. Every countable test in \(N\) is bounded, so
approximation applies.

By ccc, in \(D\) there are countable sets \(b_i\subseteq\nu\)
simultaneously covering the possible indices \(\xi\) such
that \(q_{i,\xi}\in G\). Use a name for the filter and
an antichain deciding the unique index, with a default
when none is present. The list of bounds is coded by a
subset of \(\nu\) in \(D\), so belongs to \(N\). But in
\(N\) the downward closure of the conditions
\(q_{i,\xi}\) with \(\xi\notin b_i\) is dense in \(Q\).
The generic filter must meet it, a contradiction. \(\square\)

The lemma applies, for instance, at an isolated Laver step
over \(N=N_0[s][g]\) where \(g\) adds no reals, \(D\)
contains \(N_0[s]\), and \(M/N\) has approximation. Under
CH in \(N_0[s]\), take the usual Laver trees, and below
each one an antichain of size \(\nu\) as follows. Fix an
almost disjoint family of infinite subsets of \(\omega\).
For each member thin the successors at **every** splitting
node to those with indices in that member, using their
increasing enumeration in the original tree. At any common
node of two thinnings only finitely many successors remain
common, so there is no common Laver subtree even with a
longer stem. Their incompatibility holds also after the no-real
extension. If the suffix after the Laver step has the localization
property of Section 1, the theorem then gives \(\ell\in D\), since the decoder needs only reals
of \(N\), which are in \(D\).

To infer that \(D\) contains all reals of \(N[\ell]\), use
continuous reading of Laver names. At each successive level
decide a further bit by pure extension, giving a code in
\(N\) for a continuous reading on the refined tree. These
refinements are dense, so every such real is recovered from
\(\ell\) and a real of \(N\). A Sacks suffix adds no splitting
real over \(N[\ell]\). In fact if that suffix is the only
remaining real step, every new real computes the Sacks
generic over \(N[\ell]\), and applying the ccc lemma once
more, when approximation over that intermediate model is
available, gives all the reals of \(M\) in \(D\).

This last application has hypotheses about the quotient above
the indicated layer. In a longer iteration with a final
real coding step one must establish its interaction with
recovery and approximation separately.
