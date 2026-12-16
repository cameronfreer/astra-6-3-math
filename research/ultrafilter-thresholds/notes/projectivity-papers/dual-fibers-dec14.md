# Finite fibers of the dual transition system

Research note, 14 December 2026

This is the combinatorial part of the proposed induction on
the number of named marker rows. It isolates exactly the
profinite hypothesis at the preceding arity. All statements
are about countable systems in a ground with choice.

## 1. The induction hypothesis

Fix distinct primes \(p_0,\ldots,p_r\) and put \(q=p_r\),
where \(r\ge1\). The low alphabet is
\[
                 A_r=\{*\}\cup2^{r-1}.
\]
The symbol \(*\) means skip. A use carries the bits in rows
\(1,\ldots,r-1\). A low block is a common nonempty finite set
of parent positions, skipped entirely on \(*\), all used on
every other option. Each parent tag is a prefix-preserving
function of the new low tag. At precision \(n\), require the
number of parents to be one modulo \(p_0^n\), and for each
\(1\le j<r\) require the change in the number of parent
ones in row \(j\), at fixed earlier input bits, to be one
modulo \(p_j^n\) on changing the input bit from zero to
one. This is the virtual block convention. On actual slots
with prescribed cardinality records, one uses the changes
of those records instead of the bit counts.

Write \(P(r)\) for the following **one-phase hypothesis**.
Let \(E_i\) be finite groups with surjections
\(R_{i,a}:E_{i+1}\to E_i\) for every \(a\in A_r\).
Use skips for the inverse limit \(E\), with projections
\(\pi_i\). Suppose \(\chi:E\to\mathbf Z_q\) is onto and
every finite precision of \(\chi\) is preserved by all
sufficiently late uses. There should be a \(q\)-primary
\(z\in E\) with \(\chi(z)=1\), and successive low blocks
of increasing prescribed precisions, such that for each
block and every input tag \(a\), its transfer of \(z\)
through the prescribed earlier level \(k\) is conjugate
to \(\pi_k z\) in \(E_k\). The level \(k\) and lower bound
on the next block may depend on the preceding choices.
Here a transfer uses the specified parent actions and
skips other positions, as in the
[profinite block lemma](profinite-block-dec14.md).

The following variant \(P^+(r)\) suffices everywhere in
this note. Permit fixed baseline words between the chosen
blocks and at positions not used by a variable block,
independent of the input. The element \(z\) is
now a compatible sequence of values along this baseline,
using ordinary skips inside the variable blocks for its
reference path. At any earlier cutoff the conjugacy test
compares the actual use with the reference path through
that cutoff. The fixed intervening words are given zero
top tags in the construction of Lemma 1, and hence act as
the identity in its identified coordinates. Thus all the
proofs below hold with \(P^+(r)\) in place of \(P(r)\).

The three notes prove \(P^+(r)\) by induction.
[Reduction to subgroups](dual-minimization-dec14.md)
uses the normalization below only at arities strictly
less than \(r\). Its root case needs no inductive
hypothesis. The resulting hypotheses of
[terminal matching](terminal-blocks-dec14.md) give
\(P^+(r)\), including \(r=1\) as the starting case.
This proof makes no assertion that the fixed words
can always be omitted.

## 2. Normalizing a single finite permutation system

Consider a succession of slots, with low tag from \(A_r\)
and one further bit at \(r\) whenever a position is used.
Each step maps a finite set of size \(b\) bijectively onto
another finite set of that size. The set at an output may
depend on the entire low history, but for fixed low data
the two top alternatives have the **same target set**.
More precisely the sets form a tree indexed by low histories
and the two maps on an edge are bijections of the same two
sets. Skips have only one map. An edge at a used position
has top change of size one modulo \(q^i\) at position \(i\).
One may first thin so that the available precisions increase
at this rate.

**Lemma 1.** Assume \(P(r)\). After fixed common choices and
passage to legal blocks there are \(q\)-power order permutations
\(h_s\) on the sets at the surviving low histories \(s\).
For the two maps \(T_0,T_1\) at a used slot from \(s\)
to \(s'\), the following hold:
\[
              T_1=T_0 h_s,\qquad T_0 h_s=h_{s'}T_0.
                                                               \tag{1}
\]
The second identity holds also on skipped slots. Equations
(1) persist under all further legal refinements at precisions
above a fixed bound.

**Proof.** Identify each set at a low history with the initial
set using the path whose top bits are all zero. In these
coordinates each top-zero transition, including each skip,
is the identity. Let \(K\) be the symmetric group of the
initial set. For a low history \(s\), a subsequent low word
\(w\), and top bits \(t\) at its used positions, write
\(R_{s,w}(t)\in K\) for the **inverse** of the transition
in these coordinates. Thus in ordinary function composition
\[
              R_{s,wv}(t,u)=R_{s,w}(t)R_{sw,v}(u).
                                                               \tag{2}
\]
Denote by \(\Delta(w,t)\) the top count change from the
all-zero top choice. It is additive on concatenation and
independent of \(s\).

Fix \(c\) above the \(q\)-valuation of \(|K|\). For a finite
list \(L\) of earlier low histories, let \(E_i(L)\) be the
set of records
\[
        \big((R_{s,w}(t))_{s\in L},\
                      \Delta(w,t)\bmod q^{c+i}\big)
                    \in K^L\times\mathbb Z/q^{c+i}
                                                               \tag{3}
\]
obtainable arbitrarily far out on the remaining slots.
This is a finite set. Appending a sufficiently late common
low word to \(L\) can only reduce it, since that word with
zero top choices can be prepended at no cost. First pass
beyond all exceptions to tail attainability in (3). Then
minimize the size by appending a common word with zero
top choices to the fixed data. On the resulting list the
set is unchanged after **every** sufficiently late common
low word. Thus (2) gives closure under products, hence a
subgroup. The phase map is onto since changing only one
late top bit gives phase one.

At step \(i\) use all histories of the previous virtual
low slots, including the intervening common choices, as
the list \(L_i\) after this stabilization. Put
\(E_i=E_i(L_i)\). Make a virtual low slot as follows.
Begin with a fixed sequence of used positions whose lower
tags are **independent** of the input. For every element of
\(E_i\) reserve a successive piece of this sequence realizing
it by varying the top tags on that piece. This is possible
by stabilization, and any unused piece is given zero top tags.
One can therefore implement **any one** specified record on
the slot, with the choice of record to be made later. Add
one further parent position carrying the low input bits
unchanged. Pad with zero-tagged used positions to give
total length one modulo \(p_0^{c+i}\). All parents may be
chosen with precision at least \(c+i\). The other low bit
changes are contributed just by the designated copying
position. At this stage the top tags on the copied and
padding positions are zero. If the starting slots have
actual cardinality records in the lower rows, the common
prefix and padding contribute zero to the sibling changes,
so the same construction gives the virtual counts to the
required precision.

Restriction from \(L_{i+1}\) to the histories making any
one virtual low choice at \(i\), with phase reduction,
maps \(E_{i+1}\) onto \(E_i\). Indeed the projected set
is exactly the tail-attainable set for the corresponding
common extension of \(L_i\). A prescribed projected record
has a lift by finite pigeonhole, and stabilization identifies
that projected set with \(E_i\). These maps satisfy the
hypotheses of \(P(r)\), the common phase being supplied
by (3).

Take the resulting \(z\) and blocks, with precision at
least \(c+n\) at step \(n\). For each low input \(a\ne *\)
write \(u_a\in E_k\) for a conjugator so that the transferred
element at the prescribed earlier level \(k\) is
\[
                      u_a^{-1}(\pi_k z)u_a.
                                                               \tag{4}
\]
Take \(k\) after the previous selected block, and include
all histories to be considered. On the new slot with low
input \(a\), top input \(\epsilon\in\{0,1\}\), implement
the record
\[
                        (\pi_k z)^\epsilon u_a .
                                                               \tag{5}
\]
Indeed lift it to the first used virtual block by the
skipping maps, and realize it on that block's reserved
prefix. All subsequent top bits are zero. The prefix has
fixed lower tags independent of the new input, and its top
tags may depend on \(a\) and \(\epsilon\). Thus assignment
of different conjugators at different low options respects
prefix preservation. The top sibling change is one at the
required precision by the phase of \(z\). Require \(k\ge n\)
or first use the skipping projection through level \(n\)
and lift (5) at this increased common level. To support
additional rows beyond the displayed ones one can copy
their bits at a single used parent and set them to zero
elsewhere. These rows leave (3) unchanged.

At history \(s\) put \(h_s=(\pi_k z)(s)^{-1}\), with the
history coordinates identified via the skipping maps.
The inverse in this definition matches that in (2).
Formula (5) gives the transition \(u_a(s)^{-1}h_s^\epsilon\).
Formula (4) gives
\(h_{s'}=u_a(s)^{-1}h_su_a(s)\). These are (1) in the
identified coordinates, hence also on the actual sets.
Skipped positions and the inserted common choices with
zero top tags preserve this identification.

Finally, across a word with a fixed low history the
transition is its top-zero transition followed on the
input side by \(h_s^b\), where \(b\) is the number of
ones in the top tags. This follows by repeated use of
(1). The signed difference for any two such words equals
the signed top count difference modulo the order of \(h_s\),
by the cutoff \(c\). All further legal sibling choices
have difference one modulo that order if the required
precision is at least \(c\). Common fixed choices also
transport the permutations because both maps in (1)
intertwine them. This proves persistence. \(\square\)

## 3. The recurrent fibers

Let \(Z_i\) be arbitrary finite sets and let each letter
of the preceding alphabet, with its top bit, give an injection
\(Z_i\to Z_{i+1}\). No equality of images at a pair of
siblings is assumed. A word gives the composite injection
denoted \(T_w\). In the intended application the states
include the finite homomorphisms on projected groups,
and a transition is pullback along a surjective group map.

At a cutoff and a state \(z\), count the possible outcomes
under lifts of one common lower word. We allow a mandatory
initial word and then consider arbitrarily long subsequent
lower words. Let \(N(z)\) be the minimum, over mandatory
initial words and later cutoffs, of the supremum of these
numbers, starting at the transported state. This is the
minimum used in the [marker calculation](marker-canonization-dec14.md).

**Lemma 2.** For any finite set of initial states one can
take a common mandatory word so that every one of the
transported states is of one of the following two kinds.

1. It has unboundedly many possible outcomes under variation
   of the top choices at a common lower word, even after
   any further mandatory word.
2. It lies in a finite set \(D\) such that all lifts of
   each subsequent common lower word have exactly the same
   image set of \(D\).

The second-kind states may be included in **one** such
finite set \(D\).

**Proof.** Process the states one at a time. When the
minimum is infinite the first alternative holds and is
preserved by any further common word. Otherwise ensure
that the minimum is attained, append a lower word exhibiting
the maximal number \(N\) of images, and fix any lift of
that word. Put into \(D_z\) all \(N\) image states at
this cutoff. At each subsequent lower word, each lift
maps \(D_z\) injectively onto an \(N\)-element set.
All these sets coincide, since their union has size
at most \(N\) by the original bound applied to the whole
concatenation. This property is preserved by transporting
\(D_z\) on further fixed words. The union of the finitely
many such sets has the same property. \(\square\)

**Corollary 3.** Assuming \(P(r)\), the second-kind states
can be normalized simultaneously to the coherent action
(1) by one \(q\)-power permutation at each surviving low
history. The same is true for a sequence of such finite
requests, by fusion.

**Proof.** The sets \(D\) of Lemma 2 and their common
images form the system of Lemma 1. Whenever two systems
are normalized in succession, the first stays normalized
by persistence after the precision bound is observed.
The two actions agree on their common states: at a used
slot each is forced there by \(T_0 h=T_1\) and injectivity
of \(T_0\). This also gives naturality under every
operation on states commuting with both transitions,
whenever the input and output states are in the normalized
sets. For example multiplication, evaluation of finite
tuple maps, and composition with a fixed homomorphism all
have this property where defined. Increase the precision
bound beyond the order requirements of the first finitely
many requests at each step and retain one protected slot
after each normalization. Subsequent choices on the tail
preserve every earlier requirement. \(\square\)

For the first-kind states the [sunflower argument](sunflower-canonization-dec14.md)
gives arbitrarily many alternatives having pairwise
disjoint images of a prescribed finite collection of those
states. This is an assertion on the current tail. An
arbitrary later thinning may turn an unbounded state into a
bounded one. The corollary preserves the normalized finite
systems. It does not by itself guarantee preservation of
every former escape assertion through a later thinning.
