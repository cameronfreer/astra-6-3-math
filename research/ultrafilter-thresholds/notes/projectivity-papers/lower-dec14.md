# Sealing an old binary tree without adding a Cohen real

Research note, 14 December 2026

The question concerns projective conservativity over ZF of a nonprincipal
ultrafilter on \(\mathcal P(\mathcal P(2^\omega))\). The forcing arguments
in Sections 1–3 are in ZFC. Section 4 explains separately what the
argument would give in ZF.

## 1. Specialization after a dominating real

**Proposition 1.** Let \(V\subset W\) be forcing worlds of ZFC with the
same \(\omega_1\). Suppose that \(W\) has a real eventually dominating
every member of \((\omega^\omega)^V\). Let \(T\in V\) be a tree of size
\(\omega_1\) with all predecessor sets countable. Suppose that \(T\)
has no uncountable chain in \(W\). In \(W\) there is a proper forcing
adding no new countable sequences of ordinals which adds a strictly
increasing map \(T\to\mathbb Q\).

The proof uses promises, as in
[Switzer, *Specializing Wide Aronszajn Trees without Adding Reals*, §3](https://arxiv.org/pdf/2002.08206).
The hypothesis here concerns domination over the old universe. We do
not assume an embedding into a tree with countable levels.

Fix in \(V\) an enumeration \(e:\omega_1\to T\) without repetitions
and let \(T_\alpha\) be the downward closure of \(e[\alpha]\). Put
\[
 B_\alpha=\min(T\setminus T_\alpha).
\]
For \(t\notin T_\alpha\) write \(\pi_\alpha t\) for the first
predecessor, allowing \(t\) itself, outside \(T_\alpha\). If
\(\alpha\le\beta\) then \(\pi_\alpha\pi_\beta t=\pi_\alpha t\)
whenever the left side is defined.

All remaining definitions are in \(W\). A partial specialization
at \(\alpha\) is a strictly increasing \(f:T_\alpha\to\mathbb Q_{>0}\)
such that
\[
 v_f(u)=\sup(\{0\}\cup\{f(t):t\in T_\alpha,\ t<u\})<\infty
 \qquad(u\in B_\alpha).
\]
A promise consists of a base \(\beta<\omega_1\), a nonempty finite list of positive rationals
\(\vec r=(r_i:i<k)\) and a set \(A\subseteq\omega_1\times T^k\) of
tagged tuples. The function \(f\) keeps this promise if \(\alpha\ge\beta\)
and for every \(\eta\ge\alpha\) and every finite \(E\subset B_\beta\) there is
\((\gamma,\vec t)\in A\) such that \(\gamma\ge\eta\) and
\[
 \forall i<k\quad
 t_i\notin T_\eta,\qquad
 \pi_\beta t_i\notin E,\qquad
 v_f(\pi_\alpha t_i)<r_i.                                      \tag{1}
\]
Equivalently there is an ultrafilter \(D\) on \(A\) concentrating on
arbitrarily large tags and on tuples outside every \(T_\eta\)
coordinatewise, respecting the displayed bounds almost everywhere,
with each projection \((\pi_\beta t_i)_*D\) nonprincipal. The base
\(\beta\) remains fixed when the condition is extended. This follows
from the finite intersection property, using Choice in \(W\).
Projections are understood on their measure-one domains.

Conditions \(p=(\alpha_p,f_p,\Gamma_p)\) consist of an ordinal below
\(\omega_1\), a partial specialization there and countably many
promises it keeps. Increase the height and the set of promises and
extend the function to strengthen.

**Extension.** Suppose \(p\) has height \(\alpha\), and
\(\beta\ge\alpha\). It has an extension of height \(\beta\).
Moreover, finitely many prescribed roots \(u\in B_\alpha\) can be
given arbitrary rational caps \(c(u)>v_{f_p}(u)\). The new values
above each of these roots, including the root if used, can be made
to have supremum strictly below the cap. One may also retain any
specified witnesses \(D\) for the old promises. The same construction
works with one additional ultrafilter on tuples satisfying
the cofinality and bound clauses at \(\alpha\), even if its
projections at \(\alpha\) need not be nonprincipal.

For each old promise choose a witnessing \(D\) unless already specified.
Only countably many roots in \(B_\alpha\) acquire new values. For every
principal projected ultrafilter include its bound among the finite
caps. Enumerate the affected roots without repetition and enumerate
the countable list of requirements \((D,i,r_i)\) with nonprincipal
projections. At the \(m\)-th root \(u\) impose, in addition to any
prescribed caps, all the first \(m\) requirements for which
\(v_{f_p}(u)<r_i\). There is a rational strictly between this supremum
and every imposed bound. Assign values on that root and its new
descendants in an open rational interval lying strictly in between,
with its closure still in between. Every countable tree admits such
a strictly increasing map by taking a linear extension and embedding
it into the rational interval. Distinct roots have incomparable
cones. At unaffected roots nothing changes. Each given old bound
is now respected on a measure-one set, since it can be lost on
at most finitely many roots where it previously held. Finer
projections of a nonprincipal projection remain nonprincipal.
This proves extension.

**Uniform bound for meeting a dense set.** Fix \(p\) and a dense open
set \(D_0\). There is a \(\lambda<\omega_1\) such that whenever
\(\gamma\ge\lambda\), \(\vec t\in B_\gamma^k\), and
\(v_{f_p}(\pi_{\alpha_p}t_i)<r_i\) for finitely many prescribed
rational bounds, there is a \(q\le p\) in \(D_0\) of height at most
\(\gamma\) with
\[
                     v_{f_q}(\pi_{\alpha_q}t_i)<r_i
                     \quad(i<k).                               \tag{2}
\]
The same \(\lambda\) works for all finite arities. Repetitions of
nodes are harmless.

Suppose otherwise. By countability of the rational lists, some
fixed nonempty list witnesses failure at unboundedly many \(\gamma\).
Take the set \(A\) of all bad pairs \((\gamma,\vec t)\) for this list,
and put an ultrafilter on it concentrating on arbitrarily high
\(\gamma\). For each coordinate \(i\), its projection to \(B_\beta\)
is eventually nonprincipal as \(\beta\) increases. Indeed, principal
values at cofinally many \(\beta\)'s would be comparable by the
intersection of two measure-one sets. They would form an uncountable
chain since every point eventually leaves the boundaries.
Choose \(\beta\ge\alpha_p\) beyond these thresholds. Apply extension
to height \(\beta\), retaining these additional coordinate bounds
for this one ultrafilter. The resulting condition can acquire the
promise \((\beta,A,\vec r)\), witnessed by this ultrafilter. Take any
further extension \(q\in D_0\). By (1) its promise gives a tuple
\(\vec t\) witnessing (2) whose bad level \(\gamma\) is at least
\(\alpha_q\). This is a contradiction. The zero-arity assertion
follows by taking any extension in \(D_0\).

**The countable models.** Let \(M\prec H_\chi^W\) be countable,
containing the poset, \(T,e\), the filtration and the other fixed
parameters, with \(\chi\) sufficiently large. Let
\(\delta=M\cap\omega_1\). Then \(T_\delta=T\cap M=e[\delta]\).
Call \(u\in B_\delta\) live if \(u\notin B_\alpha\) for every
\(\alpha<\delta\). For a live \(u\), each \(\pi_\alpha u\)
belongs to \(T_\delta\), hence to \(M\). For any other \(u\),
the predecessors in \(T_\delta\) are already all present at
some \(\alpha<\delta\). Its bound is frozen from then on.

There are countably many families \(K_j\) covering the live roots
such that \(\pi_\alpha[K_j]\) is finite for each \(\alpha<\delta\).
Indeed fix in \(V\) a cofinal increasing sequence \(\alpha_m\) in
\(\delta\) and an enumeration of \(T_\delta\). For each live root
the sequence of indices of its \(\pi_{\alpha_m}\)-projections
belongs to \(V\), since the root itself is old. These functions
are eventually bounded by a single function in \(W\). Group them
into countably many families by a cutoff and the finitely many
earlier values. Each family has finite projections at the
\(\alpha_m\)'s and therefore at every lower level.

During a construction in \(M\) we may protect finitely many
families \(K_j\), or individual live roots, with rational caps.
At the moment of introduction the cap must strictly exceed the
current \(v_f\) at all the relevant projections, possible by
finiteness. To meet any \(D_0\in M\) below a current \(p\in M\),
the uniform bound above has a witness in \(M\). Take
\(\gamma<\delta\) beyond it. Project all protected families and
points to \(B_\gamma\). The resulting finite list belongs to
\(M\), including its rational bounds. Elementarity and (2) give
an extension in \(M\cap D_0\) retaining all the caps. Ordinary
height extensions in \(M\) can likewise retain them by using
the finite list at the current boundary.

**Keeping promises at the limit.** This part is needed because
the ultrafilters used in the extension argument need not be
countably complete. Fix one current promise \((\beta,A,\vec r)\) and
condition \(p\in M\) keeping it. Take in \(M\) a witnessing
ultrafilter \(D\) on its tagged tuples. For each coordinate, if
some boundary projection of \(D\) has no countable support, the
first such level belongs to \(M\) and all subsequent projections
have the same property. By extension in \(M\) we may therefore
first raise the current height to \(\alpha<\delta\), retaining
this particular \(D\) and the active caps, so that the coordinates
fall into three groups.

* For \(i\in I\), the projection to \(B_\delta\) has a countable
  measure-one set.
* For \(i\in J\), the projection to \(B_\alpha\) vanishes on
  every countable set, but the projection to \(B_\beta\) has a
  countable measure-one set.
* For \(i\in K\), even the projection to \(B_\beta\) vanishes on
  every countable set.

For the last two groups, almost surely \(\pi_\alpha t_i\notin
T_\delta\), and then \(\pi_\delta t_i=\pi_\alpha t_i\). No future
work before \(\delta\) can spoil the bound there. Restrict to
tuples satisfying these requirements and all current bounds,
with projections of the first group at \(\delta\) and of the
second group at \(\beta\) in the designated countable sets. Require
also that all projections at \(\beta\) avoid any previously
specified finite set \(F\subset B_\beta\).

There is one fixed list of projections \((u_i:i\in I)\) at \(\delta\)
and \((w_i:i\in J)\) at \(\beta\) in these countable sets, with the
required avoidance at \(\beta\), whose fiber among the
restricted tuples still has the following property. For every
\(\eta\ge\delta\) and finite \(E\subset B_\beta\) it contains
a tuple of tag at least \(\eta\) with all coordinates outside
\(T_\eta\) and all third-group projections at \(\beta\) avoiding \(E\).
Otherwise combine the countably many obstructing height bounds
by supremum and the countably many finite obstacles by union.
The resulting demand holds almost everywhere by the third
group's property, a contradiction.

For each of the finitely many \(u_i\) choose a rational cap
strictly between its current projected value and \(r_i\).
Protect the live ones permanently. For each nonlive one, raise
the current height in \(M\) above its freezing level, at the
same time preserving the old caps and the new ones. Indeed,
if its current projection is in \(M\), give that root the
specified cap on its entire cone during this extension. Otherwise
it is already frozen. This operation takes only finitely many
parameters in \(M\). Consequently all the designated first-group
bounds hold strictly at the limit, even if a cap itself is
attained as a supremum.

Repeat the task infinitely often for this promise, taking \(F\)
to include all earlier designated base projections for it. Thus
the finite sets \(\{\pi_\beta u_i:i\in I\}\cup\{w_i:i\in J\}\)
for the successive tasks are disjoint. The groups may change
from task to task.
For a requested finite obstacle \(E\) in (1) at the limit, some
task has its designated set disjoint from \(E\). Its fiber
property supplies the remaining witnesses.

**Completion.** Starting with any condition in \(M\), interleave
the dense sets in \(M\), heights cofinal in \(\delta\), the
introduction of all families \(K_j\) with finite caps, and
infinitely many tasks for every promise that has appeared.
Each countable set of promises belonging to \(M\) is a subset
of \(M\). At the limit take the union of functions on
\(T_\delta\) and the union of promises. All live roots have
finite upper bounds and the other roots have frozen values.
The preceding argument verifies every promise. The union is
therefore a lower bound. This gives properness and, by meeting
the dense sets deciding each entry of a name for a sequence
of ordinals, adds no new countable sequences of ordinals.
The generic map is total by the height extension argument.
This proves Proposition 1.

## 1a. Relative approximation by the specializing forcing

**Proposition 1a.** In Proposition 1 suppose \(M_0\subseteq W\) is a ground
such that \(W\) is a proper forcing extension of \(M_0\), and no
perfect set in \(W\) consists entirely of reals in \(M_0\). If \(G\) is generic for the
specialization of Proposition 1, every \(A\subseteq\rho\) in \(W[G]\)
such that
\[
 A\cap X\in M_0
 \quad\text{for every } X\in M_0\text{ countable in }M_0
 \text{ with }X\subseteq\rho
\]
already belongs to \(W\). In particular, if \(M_0\subseteq W\) has
the \(\omega_1\)-approximation property then so does
\(M_0\subseteq W[G]\).

**Proof.** Suppose \(p\) forces \(\dot A\subseteq\rho\) to be new over
\(W\) with all the stated restrictions old. All assertions can be
made using set parameters, including the list of allowed restrictions
on the countable sets from \(M_0\).

We use the following obstruction twice. Choose a countable elementary
submodel \(N\prec H_\chi^W\) containing the parameters for the
construction so that \(X=N\cap\rho\) belongs to \(M_0\) and is
countable there. Such models exist since proper forcing preserves
stationarity of the old countable subsets of \(\rho\). Equivalently,
for a name for a Skolem function on the relevant universe take a
ground-model countable elementary submodel containing the name,
and a master condition. The Skolem closure of its old ordinals below
\(\rho\) adds no ordinal below \(\rho\) under this master condition.

A perfect binary tree of stronger conditions in \(N\) deciding
opposite bits of \(\dot A\) at sibling nodes at a position in \(X\),
with a lower bound along each path in \(W\), is impossible if at
the \(n\)-th level we also decide the \(n\)-th bit in a fixed old
enumeration of \(X\). The bit decisions define a continuous injection
from Cantor space into Cantor space, every value of which is an
old real by the corresponding lower bound and the choice of the
enumeration. Its range would be a perfect set of old reals.
The enumeration need not belong to \(N\), since every one of its
values belongs to \(N\).

Here is the uniform splitting version of the dense set lemma. For
any \(p'\le p\) and any dense open \(D_0\), beyond a fixed countable
height every tuple of finite caps admissible for \(p'\) allows two
extensions as in (2) deciding opposite bits somewhere in \(\dot A\).
Otherwise let \(A_*\) be the cofinal family of bad tuples for one
fixed list, as in Proposition 1. Obtain a stronger condition \(p_*\)
of height \(\beta\) with this promise, based at \(\beta\).

At that same height one can now decide arbitrary individual bits
of \(\dot A\) by adding promises alone. Indeed, let \(s\le p_*\)
be of height \(\beta\), and take any \(q\le s\) in \(D_0\) deciding
a given bit. Restrict \(A_*\) to those tuples of tag
\(\gamma\ge\alpha_q\) satisfying the bounds at \(q\). By the
promise at \(q\) this restricted family still satisfies (1) at
the original base \(\beta\), since the obstacles in (1) are always
taken at the base. It can therefore be added as a promise at
\(s\). This already forces the same bit. Otherwise take a further
extension in \(D_0\) forcing the opposite bit, and use its new
promise to find a single bad tuple witnessing that both extensions
satisfy the caps at that tuple, a contradiction.

Choose \(N\) after fixing \(p_*,D_0,A_*\) and the parameters of this
argument. Since no condition forces a ground set, we may choose a bit with
two possible answers at every step. This yields a perfect binary
tree at this single height. We can decide the prescribed additional
bits by the same argument. At the limit along any path the union
of the promises is a condition with the same function, which
contradicts the preceding observation.

For the second application choose \(N\) as above containing all
the parameters. Follow the master-condition construction of
Proposition 1 on a binary tree of conditions in \(N\), meeting
all its dense sets and protecting all its required families along
every path. At each stage meet also a dense set deciding one more
bit of the old enumeration. Use the uniform splitting result and
elementarity to split at a position in \(N\cap\rho\) while retaining
the finitely many projected caps at that step. At finite levels
the finitely many promise schedules are dovetailed, for instance
by assigning each promise introduced at each ancestor infinitely
many later turns on that cone. Along every path the master limit
exists. Again the resulting continuous injection into old reals
is impossible. This proves the assertion.

## 2. Sealing one ground binary tree

**Proposition 2.** In a ZFC universe \(M\) satisfying CH, there is a
proper forcing with the Laver property after which every subset of
\(\omega_1\) whose countable initial segments belong to \(M\) is in a
fixed list of length \(\omega_1\). This remains so in all further
extensions satisfying ZF, preserving \(\omega_1\) and its regularity.
The list consists exactly of the old subsets of \(\omega_1\).
In addition the whole forcing gives \(\omega_1\)-approximation and
cover over \(M\).

Let \(T_0=({}^{<\omega_1}2)^M\). First add a Sacks real. Two standard
fusion arguments are useful here.

* No new cofinal branch through \(T_0\) appears. Otherwise, below a
  condition forcing the branch to be new, recursively split each of
  finitely many perfect conditions into two perfect refinements forcing
  disagreement at some ordinal position. Require incompatible stems
  of increasing lengths by restriction. The fusion along this binary
  scheme is perfect. A single countable initial segment of the
  alleged branch recovers all the choices made by the generic through
  the scheme, and hence the generic real, which is impossible.
* No perfect set in the extension consists entirely of old reals.
  Given a name for a perfect tree, attach to each fusion node a finite
  string forced to belong to that tree. Refine at the node to decide
  two incompatible longer strings extending it in the named tree.
  Split the refined Sacks condition into two perfect subconditions with
  incompatible and sufficiently long stems and assign the two decided
  strings to the children. The resulting fusion forces that one path
  in the named tree computes, with the ground scheme, the Sacks real.

Now use the countably closed collapse of the old power set of
\(\omega_1\) to cardinality \(\omega_1\), computed in the Sacks
extension. This adds no branch to \(T_0\). If there were a name for
a new branch, recursively construct a binary tree of conditions
deciding incompatible initial segments at each split, with common
decision heights per level increasing to a countable limit \(\delta\).
Along each path the lower bound supplied by closure forces the union
of the decisions to lie in \(({}^\delta 2)^M\). This gives, in the
Sacks extension, a continuous injection from Cantor space into the
old level. An old enumeration of \(\delta\) turns the image into a
perfect set of old reals, a contradiction.

Let \(b_\xi\) for \(\xi<\omega_1\) enumerate the old branches after
this collapse. Take the tree \(T\) with inherited order on
\[
  \{t\in T_0:\ \forall\xi<\operatorname{lh}(t)\
                         t\not\subseteq b_\xi\}.
\]
It has no uncountable chain. Any such chain would give a branch
through \(T_0\) distinct from every listed one. It has size at most
\(\omega_1\) by ground CH. Now add a Laver real. The tree remains
without an uncountable chain by the approximation property for Laver
forcing, [Chodounský and Zapletal, *Why Y-c.c.?*, Theorems 4.1(1)
and 4.8](https://arxiv.org/pdf/1409.4596).
Indeed a new branch through \(T_0\) has all its countable restrictions
in the ground of this step, and no old branch can carry the chain.

Add one further Sacks real to ensure again that the old reals
contain no perfect set. This preserves the tree's lack of uncountable
chains by the same Sacks fusion. Apply Proposition 1 to \(T\) over
the universe before these last Laver and Sacks reals, or just
specialize directly if it is countable. In any further model as in
the statement, a branch \(b\) outside the list would have
\(b\restriction\delta\in T\) for club many \(\delta\), by taking
closure points of the function assigning to \(\xi\) the first
disagreement with \(b_\xi\) plus one. This contradicts the increasing
rational map. No Choice is needed for this last argument when
\(\omega_1\) remains regular.

For approximation, the Sacks splitting argument works for a new
subset of an arbitrary ordinal allegedly having all old countable
restrictions old. Laver forcing has approximation by the cited
theorem. At the closed collapse, any new set with all \(M\)-countable
restrictions old would again give a perfect set of old reals by
binary splitting. Use a countable elementary submodel with old
trace as in Proposition 1a, decide all trace bits along the paths
and use closure for the lower bounds. At the specialization stage
use Proposition 1a. Cover follows from properness. At every step,
an old-approximated set has all its restrictions to countable
sets in the intermediate model in that intermediate model, by
covering those countable sets by old ones. This gives the asserted
composition.

Sacks forcing has the Sacks property and Laver forcing the Laver
property. Both countably distributive steps have the
Laver property. Only the following finite composition argument is
needed. For a name for a sequence \(w(n)\) in given finite sets,
choose in the intermediate model finite lists of possibilities with
at most \(a(n)\) elements eventually, for a prescribed diverging
bound. Use the first forcing to bound these lists in turn by
\(b(n)\) possibilities eventually. The union has size at most
\(a(n)b(n)\), which can be chosen below any prescribed diverging
bound eventually. Finitely many exceptions can be decided directly.

The specialization may have a large presentation. If necessary a
further countably closed collapse can reduce the size of any one
set of ground data to \(\omega_1\). The proof does not presume that
all these data are coded by a real. As the specialization adds
no reals, the same perfect-set obstruction permits a further closed
collapse preserving approximation over \(M\).

## 3. The compact charts and thin lists

In the notation of the [separation draft](ultrafilter-separation.tex),
the rectangular fusion construction admits the following modification.
In addition to its current tasks, guess names for lists
\(W_n\subseteq 2^{n^2}\) of size at most \(2^n\). When protecting a new
place in the designated row for a requested prefix \(s\), use a length
\(n^2\) so large that
\[
                     n^2-|s|>2|B|+2n
\]
where \(B\) is the finite set of currently protected places. Decide
the entire finite list \(W_n\) for each assignment on \(B\). For a
pair of assignments avoid all the strings in the last-difference
calculation obtained by taking one string from each of the two
lists. This forbids at most \(2^{2|B|+2n}\) strings in total. The
rest of the protection argument is unchanged. Schedule all list
decisions as well, giving a continuous reading of the lists on the
final rectangle.

For the resulting chart use the projection to \((a_i,v)\) of the
compact set of pairs consisting of a tuple \(a\) in the rectangle
and a real \(v\) satisfying
\(v\restriction n^2\in W_n(a)\) for every \(n\). This projected
compact set is coded in \(L\). The same finite last-difference test
establishes disjointness from every nontrivial translate. Compactness
of the finite constraint system gives the same interpretation in
later extensions, including all new branches of the lists. The extra
tasks are handled by the same diamond bookkeeping since each list
has a code in a fixed finite set depending on \(n\).

Consequently a subsequent forcing with the Laver property preserves
the chart coverage at every old generic row. Indeed, the sequence
\((v\restriction n^2:n<\omega)\) has bounded finite alphabets and
is covered by such ground lists on a dense set of conditions. This
also handles finite changes of that row by translation. This is a
statement about coverage at the old rows. Preservation of the
projective definition of the exact orbits under additional forcing
would require a separate argument.

## 4. A projective condition for capturing subsets of \(\omega_1\)

Assume ZF and \(\omega_1^L=\omega_1\), the latter expressible by
requiring every countable ordinal to have a constructible real code.
In particular \(\omega_1\) is regular, since an unbounded sequence
of countable length would yield a real enumerating \(\omega_1\)
using the least constructible codes.

Suppose projectively given sets of reals \(R_n\) exhaust the reals,
each included in the reals of some \(L[x]\). Require also, for
each real \(x\), some real \(z\) with \(x\in L[z]\) such that
\(L[z]\) contains a list \((b_\xi:\xi<\omega_1)\) of branches through
\(({}^{<\omega_1}2)^{L[x]}\) and a specializing map on the unlisted
nodes of Section 2. One projective way of witnessing these data is
to code their graphs by fixed formulas on real codes of countable
ordinals and binary strings, with parameter \(z\), interpreted
*inside* \(L[z]\). Quantification over its reals is projective by
relativizing real quantifiers to \(u\in L[z]\). Coherence under
choice of ordinal codes, the branch tests, coverage of the required
nodes by the map and strict increase are all checked on reals.
This is a sufficient coding condition, without an assertion that
every abstract list in \(L[z]\) automatically has such codes.

If \(A\subseteq\omega_1\), code its countable initial segments by
reals using the least constructible enumerations. For one \(n\)
unboundedly many codes belong to \(R_n\), since \(\omega_1\) is
regular. Fix one \(x\) witnessing the layer bound. Then every
initial segment belongs to \(L[x]\), so the sealing requirement
puts \(A\) in some \(L[z]\). In particular
\[
            \mathcal P(\omega_1)=
            \bigcup_{n<\omega}\ \bigcup_{z\in R_n}
            \mathcal P(\omega_1)^{L[z]}.
\]
Each inner union is individually wellorderable, since a single
real \(x\) with \(R_n\subseteq L[x]\) suffices. No simultaneous
choice of these parameters is needed.

## 5. Status

The one-step sealing proposition supplies a forcing preserving the
thin-list form of the compact charts. A negative answer at level
three still needs a coherent tower and a projective description
of the resulting layers. The displayed conclusion about subsets
of \(\omega_1\) alone leaves the problem of controlling arbitrary
subsets of the entire real domain. No separation at level three
is claimed here.

The [stationary coding note](stationary-dec14.md) gives further
local results on recovering old real layers and recording a
countable orbit without selecting a representative.

**Subsequent obstruction.** The [two-cocycle argument](torsors-dec14.md)
shows that the proposed route through compact charts, failure of
simultaneous choice and a wellorderable exhaustion admits a same-real
extension satisfying the level-three assertion. Thus the sealing
lemmas cannot complete this particular separation strategy.

