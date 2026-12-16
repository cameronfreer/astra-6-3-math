# Central lifting on an orbit of finite modifications at ω₁

Let \(\nu=\omega_1\) and let \(T\) be an ordinal-definable class
of subsets of \(\nu\) modulo finite symmetric difference. Thus
\(T=a+[\nu]^{<\omega}\). Throughout, one fixed additional parameter
\(S\) is allowed in ordinal definitions. Write \(T_\alpha\) for
the set of restrictions of members of \(T\) to \(\alpha\). These
are countable for \(\alpha<\nu\). There is no hypothesis that
they have simultaneously definable points.

## 1. Bounded cohomology

For a nonempty set \(X\) definable with the permitted parameters
write \(H(X)\) for the vector space over \(\mathbb F_2\) of
definable binary cocycles on \(X^2\) modulo the cocycles
\(\partial f(y,x)=f(y)+f(x)\) with \(f:X\to\mathbb F_2\)
definable. All statements below use ordinary ordinal definitions
and rank-segment codes, so the relevant choices can be made by
least definitions.

A definable surjection \(X\to Z\) induces an injection
\(H(Z)\to H(X)\). Indeed a primitive of a pulled-back cocycle
is constant on every fiber and hence descends definably. In
particular the \(H(T_\alpha)\) form an increasing system and
inject into \(H(T)\). Write
\[
                  H_{\mathrm b}=\bigcup_{\alpha<\nu} H(T_\alpha)
                               \subseteq H(T).
\]

Assume \(d=\dim H_{\mathrm b}<\omega\). Choose \(\gamma<\nu\)
so that \(H(T_\gamma)\) accounts for this dimension, choose
representatives \(q_1,\ldots,q_d\) of a basis there and let
\(t_1,\ldots,t_d\) be arbitrary primitives. Their tuple ranges
over a finite set of \(2^d\) possibilities. All these tuples
have the same type over the fixed base. In fact an equivalence
class under all definable tests is definable, by finiteness, and
is a coset of a subgroup of the translation group
\(\mathbb F_2^d\). A proper subgroup would yield a nonzero linear
functional constant on that class, giving a definable primitive
of a nontrivial linear combination of the \(q_i\)'s. After the
tuple is adjoined as a parameter, every old binary cocycle on
any \(T_\alpha\), \(\alpha\ge\gamma\), has a primitive definable
from the enlarged parameters.

**Lemma 1.** Bounded cohomology still has finite dimension after
adjoining these parameters.

**Proof.** It suffices to check adjoining one primitive \(t\) of
a nontrivial class on \(T_\gamma\). If a chosen primitive is
already definable it can be omitted. In the nontrivial case
\(t\) and \(t+1\) have the same type over the old base. The
substitution of the second parameter for the first in definitions
is therefore a well-defined involution on the enlarged definable
functions. Denote it by \(u\mapsto u'\). A function fixed by
this involution is definable over the old base, by quantifying
over the two possible primitives.

For \(\alpha\ge\gamma\) the trace
\[
                  [u]\longmapsto [u+u']
\]
maps enlarged cohomology on \(T_\alpha\) to old cohomology
there. The trace of a coboundary is an old coboundary. If
\(u+u'=\partial f\) with \(f\) old, write
\(\widehat t(z)=t(z\restriction\gamma)\). Then
\(u+\partial(\widehat t f)\) is invariant and hence old.
The kernel is therefore contained in the image of old cohomology.
The original nonzero class is killed in this image, so the new
dimension is at most \(2d-1\). The bound is uniform in
\(\alpha\). Iterating finitely proves the lemma. \(\square\)

A second observation will allow the finite extensions of parameters
without losing independence. Say a parameter tuple is recoverable
from \(T_\gamma\) if, at each \(z\in T_\gamma\), the tuple lies
in a finite list definable from \(z\) with an ordering definable
from \(z\). For the tuples used here, list all possibilities by
their values at the appropriate restrictions of \(z\), at each
step using the earlier entries to define the next list.

**Lemma 2.** Suppose a binary cocycle \(p\) on \(T\) is definable
over the original base. Adjoin a finite uniform family of parameter
tuples of one type over that base, recoverable from some
\(T_\gamma\) as above. If \(p\) has a definable primitive over
one of those tuples, then \([p]\in H_{\mathrm b}\) over the
original base.

**Proof.** The definition of the primitive works with every
allowed tuple, since all have the same type. For each
\(x\in T\) use the first tuple in the list determined by
\(x\restriction\gamma\) and evaluate the corresponding primitive
at \(x\). The resulting function \(f\) is definable over the
original base. If \(x,y\) have the same restriction to \(\gamma\),
the same tuple was used for both, so \(p+\partial f\) vanishes
on each fiber. The cocycle law implies it factors through
\(T_\gamma\), as required. \(\square\)

## 2. A central extension at all countable stages

For a finite group \(G\), a coherent family consists of definable
\(G\)-valued cocycles \(p_\alpha\) on \(T_\alpha\), for
\(\alpha_0\le\alpha<\nu\), satisfying
\[
 p_\beta(y,x)=p_\alpha(y\restriction\alpha,x\restriction\alpha)
 \qquad(\alpha<\beta,\ y\restriction[\alpha,\beta)
                             =x\restriction[\alpha,\beta)).
\]
At a limit this rule determines the cocycle from earlier ones,
since all differences are finite. It also determines the full
cocycle \(p\) on \(T\).

Assume that for every such \(\alpha\) the cocycle \(p_\alpha\)
has a definable trivialization \(F_\alpha:T_\alpha\to G\)
with
\[
                   p_\alpha(y,x)=F_\alpha(y)F_\alpha(x)^{-1}.
\]
The choices may be made by least definitions and need not
be coherent.

**Lemma 3.** If \(\pi:K\to G\) is a surjection with central
kernel of order two, the coherent family lifts to a definable
coherent \(K\)-valued family.

**Proof.** Fix a section of the finite groups as sets. At the
first stage use the pointwise lift of \(F_{\alpha_0}\) to
define the lifted cocycle. Suppose \(b_\alpha\) has already
been constructed and write \(\widetilde F_\alpha\) for the
pointwise lift. Then
\[
       d_\alpha(y,x)=b_\alpha(y,x)
             (\widetilde F_\alpha(y)\widetilde F_\alpha(x)^{-1})^{-1}
\]
takes values in the central kernel and is a cocycle by centrality.
Identify \(T_{\alpha+1}\) with \(T_\alpha\times 2\). There is a
function \(h:2\to G\) such that
\[
             F_{\alpha+1}(x,i)=F_\alpha(x)h(i).
\]
Indeed coherence implies that \(F_\alpha(x)^{-1}F_{\alpha+1}(x,i)\)
is independent of \(x\). Lift \(h\) pointwise and put
\(B(x,i)=\widetilde F_\alpha(x)\widetilde h(i)\). Define
\[
          b_{\alpha+1}((y,j),(x,i))
               =d_\alpha(y,x)B(y,j)B(x,i)^{-1}.
\]
Centrality gives the cocycle law, and setting \(i=j\) gives the
old \(b_\alpha\) exactly. At limits take the unique coherent
extension. This proves the lemma. \(\square\)

After a lift, to make the \(b_\alpha\)'s themselves trivializable
for a further central lift, compare each with the pointwise lift
of \(F_\alpha\) as above. The resulting \(d_\alpha\)'s are
binary cocycles on the bounded orbits. Adjoin a basis tuple
as in Section 1 for the current enlarged base and start the
next lift on a sufficiently late tail. This provides simultaneous
definable primitives for all the needed \(d_\alpha\)'s on that
tail. Lemma 1 permits any finite number of such steps. At each
adjoining, take *all* the indicated choices as fibers over
the preceding possibilities. The entire resulting finite family
of auxiliary tuples has one type over the original base by
induction. To check a test, first eliminate the last chosen tuple
by existential quantification over its one-type fiber.

## 3. From high linear parities to finite groups

**Proposition.** Suppose \(H_{\mathrm b}\) has finite dimension.
Let two definable linear characters of the finite flip group
induce parities \(p_0,p_1\) whose classes are independent modulo
\(H_{\mathrm b}\). Let \(K\) be a finite two-generated \(2\)-group
whose Frattini quotient is \(\mathbb F_2^2\). There is a finite
definable family of one type over the original base, consisting of
pairs \((t,b)\), where \(t\) is an auxiliary tuple and \(b\) is
a frame for a \(K\)-valued cocycle on \(T\) definable from \(t\).
For each fixed \(t\) the frames form a right \(K\)-torsor.
Every pair is definable from any one point of \(T\), ordinals
and the fixed base.

**Proof.** The pair of linear parities has a coherent family on
the bounded orbits, by using the two character sums on each
finite difference. Adjoining a basis tuple makes these initial
cocycles trivializable on a tail. Factor \(K\) over its Frattini
quotient by successive central extensions of order two. This is
possible since every nontrivial normal subgroup of a finite
\(2\)-group meets its center in a nonidentity element, as follows
by the conjugation action and counting orbits modulo two.
Apply Lemma 3 successively as described above. The full
\(K\)-cocycle projects to \((p_0,p_1)\).

For one auxiliary tuple the frames are all indistinguishable
over the enlarged base. Indeed the argument of Lemma 3 in
[the torsor construction](torsors-dec14.md) gives otherwise a
nontrivial character of \(K\) whose projection has a definable
primitive over that tuple. This contradicts Lemma 2 and the
assumed independence modulo \(H_{\mathrm b}\). Eliminate the
auxiliary tuple choices successively as before. Finally a point
\(x\in T\) lists all auxiliary choices by their values at the
relevant initial restrictions of \(x\), and the last frame is
specified by its value at \(x\). \(\square\)

If some bounded orbit already has two independent binary
cocycles, it suffices to use that countable orbit directly.
Indeed with \(\omega_1^L=\nu\), a constructible enumeration
of the underlying countable ordinal identifies an infinite such
orbit with one \(E_0\)-class. A finite orbit has definable points
and no nontrivial cohomology. Thus in the intended applications
one either already has the countable-orbit construction or
the low dimensions are bounded by one.

Combined with [the splitting argument](splitting-dec14.md),
this proposition gives the finite groups whenever such an orbit
has no definable countable nonempty subset and the relevant
universe has no splitting real over the indicated HOD satisfying
CH. To use the resulting rows in the symmetric construction,
one must also verify uniformity over the increasing earlier
bases, and that \(T\) and its frames are represented at the
required rank. For instance, a fixed definable surjection
\(R\to T\) suffices for representing a frame by a subset of \(R\).
A proof for a single fixed base does not itself give uniform
selection over varying real-parameter bases.

