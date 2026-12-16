# A reaping family suffices in an approximation tower

We prove a conditional upper bound at level three. Throughout
\(R=2^\omega\) and \(U_3\) is the assertion that there is a free
ultrafilter on \(\mathcal P(\mathcal P(R))\). The two ingredients
are a uniformly available reaping family and high real values
attached to countable equivalence classes. The same reaping family
is used at countable limits and to rule out a primitive for a
real-valued cocycle.

The proof builds on the class signatures and limit construction in
[the relative no-splitting argument](nonsplitting-limits-dec14.md).
The present version needs neither a Laver property nor any lists
covering all externally definable reals at an individual generator.

## 1. Statement

Assume \(\mathsf{ZF}+V=L(R)\) and let
\(\nu=\omega_1^L=\omega_1\). In particular \(\nu\) is regular,
using the constructible enumerations of countable ordinals.
Allow one fixed real \(S\) in ordinal definitions and abbreviate
\(\mathrm{OD}_S\) by “definable.” Let \(B_m\), for \(m<\omega\),
be a definable increasing exhaustion of \(R\) with \(S\in B_0\).
Definitions over \(B_m\) use ordinals and finitely many individual
real parameters in \(B_m\).

Suppose the following hold.

1. For each \(m\) some \(v_m\in B_m\) makes every member of
   \(B_m\) ordinal-definable from \(v_m\). No sequence of the
   \(v_m\)'s is assumed.
2. There is a definable sequence \((A_i:i<\nu)\) of infinite
   subsets of \(\omega\) such that for every \(r\in R\), some
   \(r\restriction A_i\) is eventually constant. We allow
   repetitions and close the family under finite deletions and
   composition of increasing enumerations.
3. For arbitrarily large \(m\) there is a definable additive
   subgroup \(W\subseteq R\), with coordinatewise binary addition,
   containing all reals definable over \(B_m\). It is closed under
   constructible operations on reals with parameters from \(W\).
   For example it may be the reals of a transitive inner
   model of ZFC. There are also definable data
   \[
       Y\subseteq R,\quad Y\ne\varnothing,\qquad
       (E_\alpha:\alpha<\nu),\qquad
       (z_\alpha:\alpha<\nu).
   \]
   The \(E_\alpha\)'s form a continuous increasing chain of
   equivalence relations on \(Y\) with countable classes,
   starting at equality and with union \(Y^2\).
   For each \(E_\alpha\)-class \(C\),
   \[
                          z_\alpha(C)\in R\setminus W.
   \]
   These are functions of the class itself, with no chosen point
   of the class.

The closure in 2 costs nothing. Code finite lists of indices by
ordinals below \(\nu\), and use the resulting enumeration of
the closure. This ensures that every finite coloring of
\(\omega\) is constant on a member of the family. Indeed first
decide on an infinite set whether the color is the first one.
If necessary pull back the remaining coloring by the increasing
enumeration and repeat finitely. All \(A_i\)'s are in \(W\)
by definability.

**Theorem 1.** Under 1–3 there is a same-real inner model of
a set-forcing extension satisfying ZF and \(U_3\).

Choices between definable data can always be made by least
rank-segment definitions with ordinal parameters and \(S\).
In particular a single uniform list of successful witnesses to
3 can be used. The reaping assertion is automatic when no real
splits all infinite constructible subsets of \(\omega\).

## 2. Real-valued cocycles on the chain

Fix \(m,W,Y,E,z\) as in 3. We construct definable functions
\(F_\alpha:Y\to R\) such that the cocycles
\[
             c_\alpha(y,x)=F_\alpha(y)+F_\alpha(x)
                 \qquad (y\mathrel{E_\alpha}x)
\]
are compatible. Start with \(F_0=0\). At a countable nonzero
limit \(\delta\), use a fixed constructible cofinal sequence
\((\eta_l:l<\omega)\) in \(\delta\). For an \(E_\delta\)-class
\(D\) and bit \(k\), take the least \(i\) such that, for
every \(x\in D\),
\[
                  (F_{\eta_l}(x)(k):l\in A_i)
                  \text{ is eventually constant.}
\]
To prove existence choose any one \(x\in D\) and apply 2.
For each \(y\in D\) the two sequences have an eventually
constant difference, since \(x,y\) are already equivalent at
some earlier stage. The same \(i\) therefore works for every
\(y\), with cutoffs allowed to vary. Use the limiting bit to
define \(F_\delta(x)(k)\). These choices are made separately
for the different bits. This gives compatibility at the limit
and requires no selection of a point from \(D\).

It remains to describe the successor rule. It will have
the form
\[
                F_{\alpha+1}(x)=F_\alpha(x)+a_C
                \qquad(C=[x]_{E_\alpha}),
\]
so compatibility is automatic. The resulting full cocycle
\(c\) is the union of the partial cocycles.

## 3. Coding the children of a class

List all definable subsets of \(Y\) as \((p_\gamma:\gamma<\tau)\)
using least definition codes. This list is available in ZF by
the rank-segment characterization of ordinal definability.

Fix an \(E_{\alpha+1}\)-class \(D\) and call the \(E_\alpha\)-classes
inside \(D\) its children. The signature of a child \(C\) at
\((\xi,\gamma)\in(\alpha+1)\times\tau\) is the unique value of
\[
                      z_\xi([y]_{E_\xi}),\qquad y\in C\cap p_\gamma,
\]
if there is exactly one such value, and a fixed symbol outside
\(R\) otherwise.

The children can be assigned real codes \(h_C\) uniformly from
the data and \(D\), with equal codes exactly for equal signatures
on all pairs. Indeed, for each pair of different signatures take
the least distinguishing coordinate in a fixed ordinal order.
The set of these coordinates is countable, being an image of
a subset of \(D^2\). Enumerate it using its order type and a
constructible enumeration of that countable ordinal. The values
on this enumeration, with flags for the extra symbol, give the
real code. If there are no distinctions use a constant code.
No enumeration of the children is used in defining the shifts.

## 4. The shifts

Our requirement is that whenever \(x\in C\subseteq D\),
\(y\in C'\subseteq D\), and \(h_C\ne h_{C'}\), then for every
\(i<\alpha\),
\[
             c_{\alpha+1}(y,x)\restriction A_i\notin W.       \tag{1}
\]
For restrictions of reals here and below, set the other bits
to zero. This convention preserves membership in \(W\) under
the indicated restrictions.

For \(i<\alpha\) and \(j<\omega\) choose pairwise disjoint
infinite blocks \(B_{i,j}\subseteq A_i\). This is possible
uniformly, by a constructible schedule repeating each pair
infinitely often and taking the least still unused point of the
indicated \(A_i\) at each finite step. Inside each \(B_{i,j}\)
use an almost disjoint family
\((B_{i,j,\rho}:\rho<\nu)\) of infinite subsets. Use, for
example, the sets of finite prefixes of distinct constructible
reals transferred by the increasing enumeration of the block.
All blocks, subblocks and their enumerations are definable from
\(S\) and ordinals and hence belong to \(W\).

Set \(z=z_{\alpha+1}(D)\). For a candidate \(\rho<\nu\), let
\(a_C^\rho\) repeat the bits of \(z\) on each \(B_{i,j,\rho}\)
with \(h_C(j)=1\), using an enumeration which repeats each bit
infinitely often on that subblock. Use zero elsewhere. The
disjointness of the blocks \(B_{i,j}\) makes this a single real.

For fixed \(x,y,i\) as in (1), at most one \(\rho\) fails the
requirement
\[
       (F_\alpha(y)+F_\alpha(x)+a_C^\rho+a_{C'}^\rho)
                      \restriction A_i\notin W.
\]
If \(\rho,\sigma\) both failed, addition would put
\[
       (a_C^\rho+a_{C'}^\rho+a_C^\sigma+a_{C'}^\sigma)
                      \restriction A_i
\]
in \(W\). Choose \(j\) with \(h_C(j)\ne h_{C'}(j)\). On
\(B_{i,j,\rho}\setminus B_{i,j,\sigma}\) this last real repeats
the bits of \(z\). At most finitely many positions have been
removed, so each bit is recoverable using the specified old
enumerations. It follows that \(z\in W\), a contradiction.

Since \(D\) and \(\alpha\) are countable, only countably many
candidates are forbidden. Take the least other \(\rho\) and
use \(a_C=a_C^\rho\) for every child of \(D\). The argument
works separately in each \(D\). This proves (1) without any
assumption that the old cocycle values \(F_\alpha(x)\) belong
to a prescribed list of reals.

## 5. Ruling out a primitive

Let \(P\) be any nonempty finite definable set of auxiliary
parameters. We claim that \(c\) has no primitive \(u:Y\to R\)
definable over \(B_m\) together with one \(t\in P\). A primitive
means \(u(y)+u(x)=c(y,x)\) for all \(x,y\).

Otherwise fix the ordinal definition, including its ordinal
parameters, and vary the finite tuple \(r\) of real parameters
from \(B_m\) and \(t\in P\). Write \(u_{r,t}\) for the outcomes
of that definition which are primitives. For any two such
outcomes the sum is a constant real. That real lies in \(W\).
In fact, fixing \(r,r'\), the finitely many possible constants
from the choices \(t,t'\) form a finite set of reals definable
over \(B_m\). Each is individually definable over \(B_m\) by
its lexicographic rank in this finite set.

Choose one outcome and one \(x\in Y\). By 2 there are an index
\(i\) and a bit \(b\) such that this outcome at \(x\) has value
\(b\) everywhere on \(A_i\). Define
\[
    p=\{y\in Y:\text{some valid }u_{r,t}
                         \text{ is constantly }b\text{ on }A_i
                         \text{ at }y\}.
\]
This is a nonempty definable subset of \(Y\) in the original
fixed base \(S\). For any \(x,y\in p\), possibly using different
outcomes at the two points, we have
\[
                           c(y,x)\restriction A_i\in W.        \tag{2}
\]
Indeed the difference between the two primitives is a constant
in \(W\), and their designated values agree there.

Fix \(\xi>i\). For every \(\alpha\ge\xi\), on the intersection
of \(p\) with each \(E_\alpha\)-class, the function
\(y\mapsto z_\xi([y]_{E_\xi})\) takes at most one value.
This is immediate at \(\xi\). At a successor, all children
meeting \(p\) have the same signature by (1) and (2).
By induction the signature entry at \((\xi,\gamma)\), where
\(p=p_\gamma\), is the unique actual value on each nonempty
intersection. Thus those values agree across the children.
At a limit, every pair under consideration already occurs at
an earlier stage. This proves the assertion by induction.

As the equivalence relations exhaust \(Y^2\), there is just one
value on \(p\). It is definable from \(S\) and ordinals, so is
in \(W\). This contradicts the defining range of \(z_\xi\).
The claim follows.

## 6. Independent parities and finite frames

At least one bit \(p_0\) of \(c\) has no primitive definable
over \(B_m\). Otherwise use a single \(v_m\) from 1, take
the least ordinal definition over \(v_m\) for each coordinate
primitive and combine them. This contradicts Section 5 with
a dummy parameter. Choose the first bad coordinate, a choice
using \(B_m\) as a definable set and no chosen \(v_m\).

The two actual primitives of \(p_0\) form a finite definable set
\(P\). They exist since \(Y\ne\varnothing\), and each is the
complement of the other. Fix one temporarily. By Section 5 and
the same combination argument some second coordinate \(p_1\)
has no primitive even over this additional parameter. Choose
the least such coordinate. This choice does not depend on the
temporary primitive since either one defines the other.
Then \(p_0,p_1\) are independent modulo the binary coboundaries
definable over \(B_m\). A primitive of \(p_0+p_1\) would give
one of \(p_1\) with the temporary parameter.

Let \(K\) be a finite two-generated \(2\)-group with Frattini
quotient \(\pi:K\to\mathbb F_2^2\). The two selected coordinates
of \(F_\alpha\) give a trivialization \(P_\alpha\) of the pair
on \(E_\alpha\). Construct \(Q_\alpha:Y\to K\) projecting to
\(P_\alpha\) such that
\(Q_\alpha(y)Q_\alpha(x)^{-1}\) is coherent on the chain. Use
\(Q_0=1\). At a successor,
\(P_\alpha(x)^{-1}P_{\alpha+1}(x)\) is constant on each child.
Right multiply \(Q_\alpha(x)\) by its lift under a fixed section
of \(\pi\). This preserves the old cocycle.

At a limit use the argument of Section 2 for the finite
\(K\)-valued sequences \(Q_{\eta_l}(x)\) in place of individual
bits. The least suitable \(A_i\) gives a limit \(Q'(x)\), since
the left quotient between any two such sequences on the class is
eventually constant. The function
\(\pi(Q'(x))^{-1}P_\delta(x)\) is constant on each limit class
by coherence. Right multiply by its lift to obtain \(Q_\delta\)
with the exact required projection. Thus the resulting full
\(K\)-cocycle \(q\) projects to \((p_0,p_1)\). This construction
uses the explicit \(P_\alpha\)'s and works without selectors
on the classes.

The finite right \(K\)-torsor of frames
\[
         \mathcal T=\{t:Y\to K:t(y)=q(y,x)t(x)
                                      \text{ for every }x,y\in Y\}
\]
has one type over \(B_m\). For if a frame has a proper type
class, that class is definable over \(B_m\) by finiteness and
is a coset under the right translation action. A maximal subgroup
containing the corresponding proper subgroup has index two.
The associated nonzero binary character is constant on evaluation
of the frames in that type class at each \(x\), yielding a
primitive over \(B_m\) of a nonzero combination of \(p_0,p_1\).
This is impossible.

Each frame is coded by a subset of \(R\) and is definable from
one \(x\in Y\), its value there and the fixed parameters. Choose
the increasing base indices so each contains a real of every
earlier \(Y\). This is a least-integer search using no sequence
of actual points. Sections 3 and 4 of
[the finite torsor construction](torsors-dec14.md) now apply.
Cyclic address groups can be enlarged by one cyclic group of
order two, and a trivial group can be enlarged to
\(\mathbb F_2^2\), keeping the original addresses by projection.
This proves Theorem 1. \(\square\)

## 7. The tower consequence

Suppose \(M_j=L[x_j]\) are nested, uniformly definable from
ordinals and a fixed real, and their reals \(B_j\) exhaust \(R\).
Only the layers need be given simultaneously. Suppose

* \(\nu=\omega_1^L=\omega_1\), and the \(\omega_2^{M_j}\)'s
  are strictly increasing.
* \(M_{j-1}\subset M_j\) has the \(\omega_1\)-approximation
  property.
* No real splits all the infinite subsets of \(\omega\) of some
  fixed \(M_{m_*}\).

Then the conclusion of Theorem 1 holds. Increasing the starting
index, include a generator of \(M_{m_*}\) and the fixed
definitional parameter in \(S\) and in all the \(B_m\)'s. CH
in that layer gives the required reaping sequence. For each
\(m\) the reals definable over \(B_m\) are contained in some
one \(B_j\). Otherwise use a generator \(v_m\) and least
definitions over \(v_m\) to choose one such real outside each
successive layer. The resulting sequence is coded by one real,
which itself lies in some layer, giving a contradiction.
Take \(W=B_j\) and choose \(k>j\). In \(M=M_k\) let \(Y\) be the set of reals
generating \(M\) over \(L\). For each \(y\in Y\), enumerate
\(Y\) canonically in \(L[y]\) in length \(\nu\), writing \(e_y\)
for the enumeration. Generate \(E_\alpha\) by the first \(\alpha\)
partial bijections in a fixed ordinal enumeration of
\[
         y\longmapsto z\quad\Longleftrightarrow\quad
              e_y(\xi)=z,\quad e_z(\eta)=y.
\]
The classes are countable, the chain is continuous by finiteness
of paths, and its union is total.

For each class \(C\), work inside \(M\) and form \(D=\mathrm{HOD}_C^M\)
using \(C\) as one parameter. This model has the true \(\nu\).
The Vopěnka forcing on ordinal codes for the nonempty
\(\mathrm{OD}_C^M\) subsets of \(C\) is ccc in \(D\), since an
antichain decodes to disjoint nonempty subsets of a countable
set in \(M\). Evaluation at any point of \(C\) is generic, as
every maximal antichain in \(D\) covers \(C\) by definability
of the omitted part. The digit tests recover the point. Thus
the generic extension is exactly \(M\), since that point
generates \(M\) over \(L\).

By ccc preservation, \(D\) already has a wellorder of \(\nu\)
of order type \(\omega_2^{M_{k-1}}\), which has size \(\nu\)
in \(M\). Code one by a subset of \(\nu\) in \(D\). The code
is outside \(M_{k-1}\), so by approximation some countable
initial segment is outside \(M_{k-1}\). Indeed every countable
test set of ordinals below \(\nu\) in \(M_{k-1}\) is bounded.
Using a constructible enumeration of the countable initial
segment gives a real in \(D\setminus B_{k-1}\). Hence the least
\(\mathrm{OD}_C^M\) real outside \(W=B_j\) exists. The operation
choosing it is definable in the ambient model from the layer,
\(C\) and \(W\), all available uniformly. Its value supplies
\(z_\alpha(C)\). This verifies hypothesis 3.

Thus a tower of the displayed kind cannot separate \(U_3\)
by its projective theory if even one fixed earlier layer is
unsplit by every real. The proof leaves open towers in which
each layer has a splitting real in some later layer.
