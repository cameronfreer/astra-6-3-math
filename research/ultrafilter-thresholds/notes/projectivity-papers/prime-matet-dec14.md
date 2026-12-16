# A single prime in the finite quotients of an orbit

Research note, 14 December 2026

The argument below separates two issues in the search for a projective
lower bound for a free ultrafilter on \(\mathcal P^2(\mathbb R)\).
There can be a genuine ultrafilter obstruction on a single \(E_0\)-class
even though every finite permutation group detected on that class is
a cyclic group of prime-power order. The prime can vary with the
class. This defeats the particular argument by lifting two independent
finite characters at a common prime.

The construction here is local. In particular it does not give a
projectively specified tower exhausting the reals. Section 7 explains
an obstruction to using countable sets of generators in the proposed
collapse tower. Section 8 shows why the unrestricted iteration of
these forcings fails even before that obstruction is reached.

## 1. The forcing

Work over a ground model \(N\) of ZFC. Fix a prime \(p\).
In the following variant \(\mathbb M_p\) of Matet forcing a condition
is a pair \((s,A)\), where \(s\) is a finite subset of \(\omega\)
and \(A=(a_i:i<\omega)\) is a sequence of nonempty finite subsets
strictly increasing in the block order, above \(s\), satisfying
\[
                         |a_i|\equiv 1\pmod p.
\]
The stem of a stronger condition is \(s\cup\bigcup_{i\in F}a_i\)
for an arbitrary finite \(F\). Its tail consists of successive
finite unions of blocks of \(A\) strictly past \(F\), each new block
again of cardinality \(1\bmod p\). Skips are allowed. A pure extension
has the same stem. Let \(x\) be the union of the generic stems and
\(C=[x]_{E_0}\). Write \([s,A]\) for the compact set of all unions
of \(s\) and an arbitrary subfamily of \(A\).

Replacing one stem by another with the same tail gives an isomorphism
of cones. Corresponding generic extensions are equal and their two
generic reals differ by the prescribed change of stem. In particular
the ground parameters and the set \(C\) are fixed. No assertion that
the real \(x\) determines the whole generic filter is needed.

**Lemma 1.** Every sentence in the forcing language is decided by a
pure extension of any given condition.

**Proof.** Successively retain one block \(b_i\) of the current tail
and refine the tail past it. For each finite set \(F\) of retained
indices with maximum \(i\), test whether a pure extension of the
current tail with stem \(s\cup\bigcup_{j\in F}b_j\) decides the
sentence. If possible take such an extension and retain that tail.
Do the same for the empty set at the start. The choices at each step
are finite. In the resulting sequence \(B\) any tested stem either
has a decision on the whole remaining tail or admits no pure decision
there.

Color an infinite set of indices by the decision at its first finite
initial segment with a decision, leaving it uncolored if there is no
such segment. The two color classes are open. Thin the indices by
the infinite Ramsey theorem for open sets to obtain an infinite
homogeneous set, allowing the uncolored alternative. That alternative
is impossible. A deciding extension on the thinned sequence has a
stem indexed by a finite set \(F\) of its indices. The tail of that
condition witnesses a pure decision for this stem, and \(F\) is an
initial segment of some infinite subset of the thinned sequence.

On the homogeneous sequence, extensions forcing the indicated answer
are dense. Indeed take any stronger condition and consider an infinite
union of its blocks extending its stem. A deciding initial segment in
the original indices may cut through one of the new blocks. Extend
the stem through that entire block if necessary. The resulting
condition still extends the deciding condition on the original
sequence. This proves the lemma. \(\square\)

Two consequences will be useful. First, for a name for a sequence
of members of prescribed finite sets one may decide the \(i\)-th
value separately on each of the \(2^i\) assignments to the first
\(i\) retained blocks by successive pure extensions of the remaining
tail. This gives the Laver localization property. Second, a real
uniquely defined in the extension from ground parameters and \(C\)
is old. Decide one bit at each stage on the remaining tail with the
original stem. The decision holds also for every assignment to the
retained blocks by the isomorphism of cones. The fusion therefore
decides the entire real.

The forcing does add a splitting real. Put
\[
                r=\{n:|x\cap n|\equiv0\pmod p\}.
\]
Given any ground infinite \(D\subseteq\omega\), choose any desired
residue of the count by adding at most \(p-1\) blocks to the stem,
then choose an arbitrarily large \(n\in D\) above that stem and discard
the remaining blocks meeting \(n\). This gives either answer about
membership in \(r\) arbitrarily far out in \(D\).

## 2. A compact covering for \(p\)-adic counts

Put \(d(y,z)=|y\setminus z|-|z\setminus y|\) for \(yE_0z\).
Use the compact metric space \(\mathbf Z_p\) of \(p\)-adic integers,
presented as the inverse limit of the finite rings
\(\mathbb Z/p^m\mathbb Z\). A compact chart is a closed subset
\(K\subseteq 2^\omega\times\mathbf Z_p\), given by a tree code.
Call it separating if
\[
 (y,u),(z,v)\in K,\quad yE_0z,\quad y\ne z
                     \quad\Longrightarrow\quad u-v\ne d(y,z).
\]
For a fixed nonempty finite set of coordinates to be changed, the
failure of this implication on just those coordinates is witnessed
by a branch through a finitely branching tree. Thus separation of a
given chart is absolute to further extensions.

**Proposition 2.** Suppose a further forcing over the
\(\mathbb M_p\)-extension has the Laver property. In the resulting
extension, every \((y,v)\in C\times\mathbf Z_p\) belongs to a
separating compact chart coded in \(N\).

**Proof.** It suffices to treat \(y=x\). A finite change in the first
coordinate is accommodated by changing the second coordinate by the
corresponding signed excess, a ground homeomorphism preserving the
separation condition. For a name for \(v\), fix positive integers
\(m_i\) with
\[
                 p^{m_i-1}>2^{4i+1}.
\]
By localization in the further forcing, after strengthening there
are slaloms in the \(\mathbb M_p\)-extension of width at most \(2^i\)
for \(v\bmod p^{m_i}\). In the one-step case use singletons.

With \(i\) protected blocks, decide the slalom at coordinate \(i\)
by pure extension for each of their \(2^i\) assignments. Let \(s_e\)
be the stem corresponding to the assignment \(e\), and \(L_e\)
the decided set of residues. For the next block \(b_i\) avoid
\[
      \pm\bigl(u-v'-d(s_e,s_{e'})\bigr)\pmod {p^{m_i}}
   \qquad (u\in L_e,\ v'\in L_{e'}).
\]
There are at most \(2^{4i+1}\) exclusions. Every residue congruent
to \(1\bmod p\) is available for the cardinality of the next block.
Indeed infinitely many remaining blocks have one common residue
\(a\bmod p^{m_i}\), a unit congruent to \(1\bmod p\). Take a positive
number \(k\equiv1\bmod p\) of them giving the desired \(ka\).

The compact chart consists of the pairs whose first coordinate lies
in the fusion set \([s,B]\) and whose second coordinate satisfies all
the recorded slalom constraints for the corresponding assignments.
The fusion forces membership. At the last block where two choices
differ, the signed excess of the two first coordinates is the signed
excess on the earlier stems plus or minus the cardinality of this
block. The avoidance test gives separation. \(\square\)

A free ultrafilter \(U\) on \(\omega\) gives
\[
              v_U(y)=\lim_{n\to U}|y\cap n|\in\mathbf Z_p
\]
by taking compatible residues in the finite quotients. On \(C\)
the difference is exactly \(d(y,z)\), so every separating chart
meets the graph in at most one point. If a wellordering of the
available ground chart codes is specified, the first code meeting
the graph singles out a member of \(C\).

In contrast, the signed excess modulo \(p\) has no primitive
definable from ground parameters and \(C\). If a condition forced
such a primitive, strengthen to decide its value at \(x\). The
isomorphism between the cones which omit or add the next block,
with that block removed from the common tail, fixes the primitive
and makes it take the same value at two points with difference
\(1\bmod p\). The same argument rules out a definably chosen member
of \(C\). Hence the obstruction to recovering a representative by
these charts persists even though the finite quotients have the
restriction proved next.

## 3. A dichotomy for arbitrary quotients of the orbit

All definitions here may use ground parameters, ordinals and \(C\).
More generally one can work with additional predicates whose
interpretations are preserved by the changes of stem. Let \(f\) be
any such definable function on \(C\). There is no restriction on the
rank of its values.

**Proposition 3.** There is a chart \([s,B]\) coded in the ground,
meeting \(C\), on which either \(f\) is one-to-one on the members of
\(C\), or equality of its values is described as follows. Write
\(I_y=\{i:b_i\subseteq y\}\) for \(y\in C\cap[s,B]\). There is a
subgroup \(H\le\mathbb Z\) such that
\[
       f(y)=f(z)\quad\Longleftrightarrow\quad
               |I_y\setminus I_z|-|I_z\setminus I_y|\in H.
\]
If \(H\ne\{0\}\) its index can be taken to be a power of \(p\).
The corresponding refinements form a dense family below any condition
forcing the indicated definition to be a function.

**Proof.** Start with a condition \((s,A)\). Fuse as in Lemma 1,
retaining one block at a time. For each pair of subsets \(F,G\)
of the retained indices, decide by pure extension whether
\[
 f\left(s\cup\bigcup_{i\in F}a_i\cup z\right)=
 f\left(s\cup\bigcup_{i\in G}a_i\cup z\right)
\]
for the common generic tail \(z\) beyond the retained blocks.
Here and below \(a_i\) denotes the resulting retained block. Each
pair is first handled as soon as its indices have appeared.
One may use the cone with the original stem \(s\) to decide these
comparisons. Adding identical later blocks on both sides preserves
the answer by the isomorphism of cones. Thus the recorded decisions
give an equivalence relation \(E\) on finite sets of indices with
\[
             F\,E\,G
       \quad\Longleftrightarrow\quad
             (F\cup J)\,E\,(G\cup J)
       \qquad(\max(F\cup G)<\min J).
                                                               \tag{1}
\]
In particular transitivity follows by moving three comparisons to
the same cutoff. In a generic containing the fusion condition the
table computes equality for any two finite modifications inside the
chart. To see this, take a cutoff beyond their differences and a
condition in the generic with stem decided through that cutoff.
Change the initial stem back to \(s\) in the comparison cone, keeping
the remaining generic tail. The parameter \(C\) and the interpreted
function \(f\) are unchanged.

Put \(X=[\omega]^{<\omega}/E\). On the states having some
representative below \(i\) put
\[
                   T_i([F])=[F\cup\{i\}].
\]
These are partial injections by (1). For
\(J=\{i_1<\cdots<i_k\}\) write \(T_J=T_{i_k}\cdots T_{i_1}\).
The space \(\mathcal I(X)\) of partial injections, with maps
identified with their graphs in \(2^{X\times X}\), is compact.
Composition is separately continuous. For a fixed factor, membership
of a given pair in the product graph requires at most one entry of
the varying graph, since the fixed factor is a partial injection.

In \(\mathcal I(X)\times\mathbb Z/p\mathbb Z\) form
\[
        K=\bigcap_n\overline{\{(T_J,|J|\bmod p):
                          J\ne\varnothing,\ \min J\ge n\}}.
\]
This is a nonempty compact semigroup. For a product \(ba\) of two
members, first approximate \(a\) with \(b\) fixed, then approximate
\(b\) by indices past those just used for \(a\). Separate continuity
justifies these approximations on every neighborhood. The projection
onto \(\mathbb Z/p\mathbb Z\) is onto by compactness.

Here are details of the small semigroup argument used to find a
partial permutation. Take a minimal nonempty compact left ideal \(L\)
of \(K\), and within it a minimal nonempty compact subsemigroup \(M\),
using the intersection property for compact chains. For \(a\in M\),
the compact subsemigroup \(aM\) is \(M\), so
\(\{b\in M:ab=a\}\) is a nonempty compact subsemigroup and equals
\(M\). In particular \(M\) contains an idempotent \(e\).
Now \(eKe\) is a group. Indeed \(Ka=L\) for each \(a\in eKe\)
by minimality of \(L\), hence some \(k\in K\) has \(ka=e\), and
\(eke\) is a left inverse in \(eKe\). Applying the same fact to
that inverse gives a two-sided inverse. Since \(e\) projects to
zero, \(eKe\) still projects onto the finite cyclic group.

The first coordinate of \(e\) is the partial identity on some
\(D\subseteq X\). Choose \((h,1)\in eKe\). Its first coordinate
is a permutation of \(D\), undefined off \(D\).

If \(D\ne\varnothing\), choose any \(c\in D\) and pin a finite
representative of \(c\) into the stem. Choose successive finite
sets \(J_i\) past the stem and one another, each of cardinality
\(1\bmod p\), so that \(T_{J_i}\) agrees with \(h\) on
\(\{c,hc,\ldots,h^ic\}\). This is possible by the definition of
\(K\). Retain the unions over \(J_i\) as the new blocks. On this
chart the state reached by selecting \(k\) blocks is exactly
\(h^kc\). The desired subgroup is the stabilizer
\(\{j\in\mathbb Z:h^jc=c\}\). If its positive generator is
\(p^a b\) with \(p\nmid b\), group the new blocks in runs of a fixed
size \(r\) divisible by \(b\) and congruent to \(1\bmod p\).
The resulting stabilizer is \(p^a\mathbb Z\).

If \(D=\varnothing\), the empty partial map with residue \(1\)
belongs to \(K\). After finitely many blocks have been chosen,
let \(Z\) be the finite set of all states reached by any selection
among those blocks. Choose \(J_i\) as before, now requiring
\(\operatorname{graph}(T_{J_i})\cap(Z\times Z)=\varnothing\).
All states in \(Z\) are in its domain because the indices are new.
Thus at the last differing choice the two states are distinct.
Every common continuation preserves distinctness by (1).
The function is one-to-one on the indicated part of the orbit.
\(\square\)

## 4. Finite type classes over one step

Say that two objects have the same type over a family of parameters
if they agree on all definable tests with finitely many parameters
from that family and arbitrary ordinals. Rank-segment satisfaction
suffices to express this when the family is a definable class. The
tests used here include the ground-coded charts and may use \(C\).
Write \(B\) for the ground parameters together with \(C\).

**Corollary 4.** Let \(a=f(y)\) for \(y\in C\) and \(f\) a
\(B\)-definable function on \(C\). Either its type class over \(B\)
is a singleton, or the entire class lies in a finite \(B\)-definable
set \(T\) carrying a \(B\)-definable displacement
\[
                  \Delta:T^2\longrightarrow \mathbb Z/p^e\mathbb Z
\]
which is additive on triples and vanishes precisely on the diagonal.
This holds also for an arbitrary finite tuple in place of \(a\)
when that tuple is the value of a single such function.

**Proof.** By changing the input by a fixed finite set, assume
\(a=f(x)\). Use the dense refinements of Proposition 3 in the
generic, so that \(x\) belongs to the chart. Membership in its
image \(T_0=f[C\cap[s,B']]\) is a test over the indicated parameters.
In the one-to-one case the unique inverse is a real. Two points of
the same type have identical inverse bits, hence coincide.
In the finite cyclic case the signed difference of selected block
counts modulo the stabilizer is a well-defined displacement on
\(T_0\). This proves the assertion with \(T=T_0\) in that case.

In the infinite cyclic case use the exact signed count, denoted
by \(\Delta_0\). For each positive integer \(q\) prime to \(p\),
there is a further ground chart meeting \(C\) whose selected block
counts relative to the original chart all agree modulo \(q\) in the
sense of signed difference. Indeed below any stronger condition thin
its blocks to have constant original block count modulo \(q\), then
group in runs of size divisible by \(q\) and congruent to \(1\bmod p\).
This is dense. The residue of \(\Delta_0(b,d)\) for \(b\in T_0\)
and any \(d\) in the image of this further chart is independent of
the choice of \(d\). Thus it is a test over \(B\). Two points of the
same type have signed difference divisible by all such \(q\), so
are equal. \(\square\)

In particular, given a finite list of distinct such objects, presented
jointly by one function on \(C\), the group of permutations of the list
preserving its complete type is a cyclic \(p\)-group. In the
nonsingleton case apply the corollary to the list as one object.
On its orbit under the group, pairwise displacements are invariant
under simultaneous permutations since they are definable tests on the
original list. Thus displacement from the original list embeds the
group in the indicated cyclic group. In the singleton case the group
is trivial.

## 5. What is needed for iteration

Having only one point of a given full type is weaker than having
an ordinal definition of that point. For example, two different
reals are always separated by a bit test. There is a useful partial
substitute for a finite definable set.

**Lemma 5.** Assume a wellordering of the ground reals is among the
ground parameters. For any \(B\)-definable \(f:C\to X\) and \(a=f(x)\)
there are a \(B\)-definable function \(u\) on a \(B\)-definable
domain \(T_0\) containing \(a\), with values in \(2^\omega\), and
a \(B\)-definable displacement on the pairs in each fiber of \(u\)
as in Corollary 4. In particular each fiber is finite and distinguishable
within that fiber by displacement from one point.

**Proof.** In the cyclic finite case use the constant map. In the
injective case take the inverse. In the infinite cyclic case take
all the residues just constructed. For this last case require a
specified definable wellordering of the ground real parameters,
so the first available ground chart for each \(q\) can be used.
\(\square\)

## 6. A conditional iteration argument

Here is a precise scope for the permutation-group conclusion. Work
in a common ambient structure with a fixed class of base tests and
definable layers \(M_0\subseteq\cdots\subseteq M_n\). The base
includes the members of \(M_0\). For each \(1\le i\le n\) suppose
the following.

1. There is a nonempty base-definable \(Y_i\in M_{i-1}\), countable
   there, such that every parameter in \(M_{i-1}\) can be specified
   by a base definition from some \(y\in Y_i\). Finite lists of
   parameters are allowed as a single parameter.
2. Every real definable from the base and parameters in \(M_{i-1}\)
   belongs to \(M_{i-1}\).
3. Every finite list of distinct objects in \(M_i\) has a cyclic
   \(p_i\)-group of permutations preserving its complete type over
   the base and \(M_{i-1}\).
4. Every object under consideration in \(M_i\), including the
   relevant finite tuples, belongs to a finite set definable from
   the base and parameters in \(M_{i-1}\).

For the induction, the objects under consideration at earlier layers
must include the subsets of \(Y_i\) and their finite tuples occurring
in the proof. Condition 4 is restrictive. It follows on the finite
cyclic part of Proposition 3, and also in Lemma 5 whenever the real
\(u(a)\) is old. It does not follow merely from Corollary 4.

**Proposition 6.** Suppose the primes \(p_i\) are pairwise distinct.
Under hypotheses 1–4, the type class over the base of every object
under consideration is finite within its indicated layer. Every
finite list of distinct such objects has a type-preserving permutation
group whose Sylow subgroups are cyclic, using only the primes up to
that layer. In particular the group is metabelian.

**Proof.** Induct on \(i\), the initial conclusions being immediate
since all members of the base model are parameters. Let \(a\in M_i\).
Using 1 and 4 write \(a\in T(y_0)\), where \(T\) is a base-definable
family of finite sets on \(Y_i\), using the empty set if a proposed
definition fails. For any base predicate \(\phi\), the set
\[
                    D_\phi(a)=\{y\in Y_i:\phi(a,y)\}
\]
belongs to \(M_{i-1}\). Indeed the family of these sets with \(a\)
varying in \(T(y_0)\) is finite and definable with an old parameter.
Take an old enumeration of \(Y_i\) and order the corresponding
finite family of reals lexicographically. Each real in that family
is old by 2.

Apply this to the incidence set \(D(a)=\{y:a\in T(y)\}\). All
points of the same base type give incidence sets of the same base
type in \(M_{i-1}\), of which there are only finitely many by
induction. Each is nonempty and corresponds to only finitely many
points by the definition of \(T\).

For the group claim let \(\bar a\) be a finite list of distinct
objects, and \(G\) its group of permutations preserving the complete
base type. For each permutation failing to preserve the type over
\(M_{i-1}\), choose one distinguishing test and use 1 to write
it as \(\phi_j(\bar a,y_j)\). Let \(Q(\bar a)\) be the tuple
of all \(D_{\phi_j}(\bar a)\). This tuple is old, as shown above.
The group \(G\) acts on the finite orbit
\(\{Q(\bar a_\pi):\pi\in G\}\) by applying the permutations to the
entries of the original list. This action is well-defined and
preserves the base types of all tuples in the orbit, since all
the tests involved pull back to base tests on \(\bar a\).
Its kernel preserves \(Q(\bar a)\), hence preserves the full
type of \(\bar a\) over \(M_{i-1}\). The kernel is therefore
a cyclic \(p_i\)-group by 3. The image has cyclic Sylow subgroups
with the earlier primes by induction. Since the primes are distinct,
every Sylow subgroup of \(G\) is cyclic, as claimed.

Here is an elementary verification of the final assertion. A finite
group \(G\) with cyclic Sylow subgroups is solvable. Indeed let
\(P\) be a Sylow subgroup for its least prime divisor \(p\). The
quotient of \(N_G(P)\) by \(C_G(P)\) has order prime to \(p\) and
dividing \(|\operatorname{Aut}(P)|\), so it is trivial. Two
elements of \(P\) conjugate in \(G\) are equal, since \(P\) and
the conjugate Sylow subgroup containing the image are conjugate
inside the centralizer of the image. Using representatives \(t_D\)
for the cosets \(D\in G/P\), the formula
\[
         g\longmapsto
         \prod_{D\in G/P} t_{gD}^{-1}g t_D
\]
defines a homomorphism into \(P\) by commutativity. On \(P\) this
is the \([G:P]\)-power map, by multiplying around each cycle and
using the conjugacy observation. It is onto, so induction on the
kernel proves solvability.

Let \(F\) be the product of the largest normal prime-power subgroups.
They commute pairwise and are cyclic, so \(F\) is cyclic. If
\(C_G(F)>F\), choose a minimal nontrivial normal subgroup of \(G/F\)
inside \(C_G(F)/F\). By solvability this has prime-power order,
say a power of \(q\). Its inverse image \(D\) has \(F\) central
and \(D=FQ\) for a Sylow \(q\)-subgroup \(Q\) of \(D\).
Then \(Q\) is the unique such subgroup and is normal in \(G\),
contradicting \(Q\le F\). Consequently \(C_G(F)=F\), and \(G/F\)
embeds in the abelian group \(\operatorname{Aut}(F)\). This proves
the proposition. \(\square\)

Under the additional hypotheses of
[the restriction-ideal argument](restriction-ideal-dec14.md), a
uniform metabelian bound on the full projected type classes would
contradict the end-homogeneous lists of length six. The conditional
argument above does not establish these hypotheses in a model of ZF.

## 7. A cardinal obstruction

Suppose \(\nu\) is an infinite initial ordinal, \(\kappa=\nu^+\),
and \(\lambda_i<\kappa\) increase cofinally for \(i<\omega\).
There cannot be a sequence of nonempty sets \(Y_i\), each of
cardinality strictly below \(\nu\), together with a single assignment
\[
              (i,y)\longmapsto f_{i,y}:\nu\twoheadrightarrow\lambda_i
                       \qquad(y\in Y_i).
\]
Indeed for each \(i,\xi\) the set of all \(f_{i,y}(\xi)\), for
\(y\in Y_i\), has increasing order type less than \(\nu\).
Taking its increasing enumeration uniformly at each coordinate
would give a surjection from \(\omega\times\nu\times\nu\) onto
\(\kappa\). This uses no choices among the \(Y_i\)'s.

In particular when \(\nu=\omega_1\) a tuple from finitely many
countable classes cannot by itself specify the required collapses
at all levels of the tower. Some additional source of variation is
necessary. The finite prime-power calculation, the \(p\)-adic
covering and the cardinal obstruction are independent of how such
variation might be arranged.

## 8. Why a later unrestricted Matet class exposes earlier reals

Call a set of pairs of models \(N\subset W\) suitable for the following
argument when it has the stated two properties. For every \(f\in
\omega^\omega\cap W\) some \(g\in\omega^\omega\cap N\) satisfies
\(g(k)>f(k)\) infinitely often. Also, for every sequence in \(W\) of
points in finite sets from a sequence in \(N\), there is a sequence
in \(N\) of slaloms of width \(2^i\) containing the respective points.
These are the absence of a dominating real and the Laver property.

**Lemma 7.** In such an extension, for every sequence \((a_j)\) of
nonempty successive finite blocks of integers in \(W\), there is
\(h:\omega\to2^{<\omega}\) in \(N\) such that for every finite binary
string \(t\), infinitely many whole blocks \(a_j\) have constant
label \(t\) under \(h\).

**Proof.** Take \(f(k)\) large enough that \([k,f(k))\) contains
at least \(2^{2k}\) whole blocks. Choose an increasing ground \(g\)
beating \(f\) infinitely often. In the ground choose
\(n_{i+1}>g(n_i)\) with the \(n_i\)'s strictly increasing. For each
successful \(k\in[n_i,n_{i+1})\), the interval
\([n_i,n_{i+2})\) contains at least \(2^{2n_i}\) whole blocks.
Some parity of \(i\) has infinitely many successful intervals. Keep
only this parity, so the intervals are disjoint.

Use the Laver property on the finite lists of the actual blocks
contained in each interval, with width at most \(2^{n_i}\).
Retain only candidate lists of length at least \(2^{2n_i}\)
consisting of successive nonempty blocks. In each list request
a block for each of the first \(n_i\) binary strings in a fixed
enumeration. The total number of requests in this interval is at
most \(n_i2^{n_i}\le 2^{2n_i}\). They can be served by blocks with
pairwise disjoint convex hulls. Among lists with an outstanding
request take the available block of least right endpoint, use it,
and discard blocks whose hulls meet its hull. Each remaining list
loses at most one block since every such hull contains the chosen
right endpoint. Assign the requested label on each chosen block,
using arbitrary values elsewhere. These choices can all be made
in \(N\). Each actual successful interval realizes all its labels.
\(\square\)

**Lemma 8.** The forcing \(\mathbb M_p\) adds no dominating real.

**Proof.** Let \(\dot f\) name a function from \(\omega\) to
\(\omega\). At stage \(i\), with \(i\) retained blocks, build one
more block which, if selected, decides \(\dot f(i)\) for each of
the finitely many assignments to the preceding blocks. Start with
an empty prospective block \(d\). For each assignment \(e\), take
the corresponding stem with \(d\) appended and the current tail,
and extend to decide \(\dot f(i)\). Append the newly required
finite union to \(d\) and use the new tail in every assignment.
This preserves earlier decisions whenever the enlarged \(d\)
is selected. At the end pad \(d\) with further blocks until it is
nonempty of size \(1\bmod p\). Retain it as a single block.
Bound all the recorded values by a ground integer \(g(i)\) chosen
strictly larger. In the fusion condition the generic selects
infinitely many of the retained blocks, so \(g\) beats \(\dot f\)
infinitely often. \(\square\)

**Proposition 9.** Let \(N\subset W\) be as in Lemma 7. Over \(W\)
force with \(\mathbb M_r\) as computed in \(W\), for any prime \(r\).
Write \(C'\) for the new class modulo finite changes. Every real
\(y\in W\) is definable from \(C'\) and a real in \(N\) by a single
fixed decoding formula.

**Proof.** Below any condition, apply Lemma 7 to its block tail.
Pass to a subsequence whose \(i\)-th block has the constant label
\(y\restriction i\). For every \(z\in C'\), the labels \(h(k)\),
as \(k\) runs increasingly through \(z\), have lengths tending to
infinity and converge in prefixes to \(y\). This determines \(y\)
uniquely from \(h\) and \(C'\). The construction is dense for each
fixed \(y\). \(\square\)

Consequently, if \(M_{i+1}=M_i[G_i]\) by the full \(\mathbb M_{p_i}\)
of \(M_i\) and \(M_0=L\), any model containing the same reals and
the uniformly ordinal-definable classes \(C_i\) can recover all
finite-stage reals by ordinal definitions. For the induction apply
Proposition 9 to \(M_i\subset M_{i+1}\) and the next generic class
\(C_{i+1}\), using Lemmas 1 and 8. The decoding itself uses only
ordinary convergence on a fixed class of reals, so it remains valid
in the ambient model. If these stages exhaust the reals, the reals
are wellorderable by least ordinal definitions. This gives a free
ultrafilter on the integers by the wellordered filter extension
construction. It also yields simultaneous representatives of the
classes, independently of any ultrafilter.

The ability to thin the later tail using arbitrary subsequences
from \(W\) is essential to this proof. It does not apply with a
later forcing frozen to the ground poset.

## 9. All prime powers on one orbit

There is a useful variant of the local example. Let
\(\mathbb M_!\) have the same stems and block tails, now requiring
\[
                         |a_i|\equiv1\pmod {i!}
                                      \qquad(i<\omega).
\]
Use the same extension rule, allowing any successive unions whose
resulting tail satisfies the displayed requirement in its new
indexing. Transitivity is immediate. Deleting blocks preserves the
requirement, since the new index is no larger than the old one.

**Proposition 10.** For this variant the conclusions of Lemmas 1
and 8 and the compact covering of Proposition 2 hold, the latter
for every prime. On the generic class \(C\) the finite permutation
group of any jointly presented tuple as in Corollary 4 is cyclic.
Nevertheless for each positive integer \(m\), all frames for signed
excess modulo \(m\) have the same type over \(C\) and the ground
parameters. In particular cyclic obstructions of arbitrarily large
prime-power order can occur at every prime in one orbit.

**Proof.** At step \(i\) in Lemma 1, skip far enough in the current
tail that the next retained block has cardinality \(1\bmod i!\).
Each resulting tail in a fusion is admissible after the earlier
indices are deleted. In Lemma 8 the prospective block at step \(i\)
can be padded using sufficiently late blocks of size \(1\bmod i!\).
For Proposition 2 choose the exponent \(m_i\) so that
\[
                        p^{m_i-v_p(i!)}>2^{4i+1}.
\]
Use sufficiently late blocks of size \(1\bmod i!p^{m_i}\).
By taking enough such blocks one obtains any residue modulo
\(p^{m_i}\) congruent to one modulo \(p^{v_p(i!)}\) while the
total size is one modulo \(i!\). This gives exactly the required
avoidance.

In Proposition 3 replace \(\mathbb Z/p\mathbb Z\) by the profinite
completion \(\widehat{\mathbb Z}\), and record on \(J\) the total
cardinality \(\sum_{j\in J}|a_j|\). The tail closures still
project onto the whole compact group, since for each fixed modulus
all sufficiently late original blocks have size one modulo that
modulus. Choose \((h,1)\) in the group at the idempotent as before.
At the \(i\)-th approximation require the second coordinate to agree
with one modulo \(i!\), an open condition. Both cases of the
argument now go through. In the case of a finite cycle one does
not discard any prime factors. The displacement gives a cyclic
group of arbitrary finite order as an upper bound.

For the infinite cycle one can still distinguish every pair of
different images by real-valued tests. Write \(B\) for the
original chart giving the integer count and \(d_B\) for the
signed excess of selected \(B\)-blocks. Densely below that chart
there is a further chart \([t,D]\) and a ground irrational number
\(\alpha\) such that if \(k_i\) is the number of original
\(B\)-blocks in the \(i\)-th block of \(D\), then
\[
                         \sum_i\|k_i\alpha\|<\infty,
\]
where the norm denotes distance to the nearest integer.
Indeed at each step one may make \(k_i\) arbitrarily large by
grouping sufficiently many late blocks, while maintaining the
required raw cardinality modulo \(i!\). Inside the previous
nondegenerate closed interval choose a smaller such interval
avoiding the first \(i\) rationals and on which
\(\|k_i\alpha\|<2^{-i}\). For sufficiently large \(k_i\) this
is possible by the mesh of the \(1/k_i\)-grid. Require diameters
tending to zero.

On \(C\cap[t,D]\) take the absolutely convergent sum in the circle
group of \(k_i\alpha\) over all selected blocks. Its differences
are \(\alpha d_B\), so it extends to the entire original orbit
chart by adding the appropriate signed difference from any point
of the new chart. This extension is independent of that point.
It factors through the image of \(f\) there and separates all
different values, by irrationality. Thus the infinite case again
has singleton types.

Finally choose any finite definable coloring on the frames for
signed excess modulo \(m\), and decide the vector of its values
on all translates of the frame normalized at the generic. Insert
or omit a block so late that its size is one modulo \(m\), using
the same tail afterwards. The isomorphism of cones shows the
decided vector is invariant under translation by one. This proves
the last assertion. \(\square\)

The example is local to one class. The full iteration obstruction
in Section 8 still applies. For independent copies one can use the
insertion argument of [the mixed-run note](mixed-runs-dec14.md)
with sufficiently late blocks.
