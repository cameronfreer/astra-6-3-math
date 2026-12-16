# Nice choice sets and constructible matchings

Research note, December 14, 2026

This is a simplification of the lightface $\Sigma^1_4$ argument in
[the earlier account](../glazer-thread-conservativity.md), §§11–16.
It is independent of the high anonymous rows. In particular, the
assertions about constructible matchings below do **not** hold in the
anonymous collapse model, which adds Cohen reals.

## 1. A selector on a fixed domain

Write $xE_0y$ if $x\triangle y$ is finite, where reals are subsets of
$\omega$. A nice choice set $D\subseteq 2^\omega$ is constant on
$E_0$-classes and reverses membership under complementation. In ZF
this is equivalent to a $2$-coloring of $2^\omega$ reversing colors
under a change of any one bit. Indeed the map
$$
                    p(x)(r)=|x\cap(r+1)|\bmod 2
$$
takes a single change to complementation modulo finite. Conversely
the inverse map $d(y)(r)=y(r)\oplus y(r-1)$ with $y(-1)=0$ takes a
finite change to an even finite change and complementation to a
change at $0$.

Fix a recursive list $h(m)$ of the finite subsets of $\omega$
visiting every basic clopen infinitely often. Put
$I_j=\{m:h(m)(j)=1\}$ and
$H(F)=\bigoplus_{m\in F}h(m)$ for $F$ finite.
An infinite matching is an infinite list of pairs $(a,b)$ of
distinct integers with all endpoints distinct. Say that $u$
respects the matching if $u(a)=u(b)$ on every edge. Consider

$$
(\mathsf M)\qquad
\text{Every real respects some infinite matching in }L.
$$

A row $t\in\{0,1,*\}^\omega$ has free positions
$S(t)=\{m:t(m)=*\}$, and $[t]$ consists of its binary realizations.
Say $(M,t)$ is separating if no nonempty finite $F\subseteq S(t)$
has $H(F)$ respecting $M$. This is an arithmetic condition.
Define
$$
 Y=\{y:(\forall\text{ infinite matchings }M\in L)
              (\exists t\in L)\ [y\in[t]\text{ and }(M,t)
                                   \text{ is separating}]\}.
$$
The set $Y$ is $E_0$-invariant. A finite change can be transferred
to a finite change of the fixed bits of a witnessing row.

**Proposition.** In ZF, $\mathsf M$ and a nice choice set imply
there is an $E_0$-transversal on $Y$, definable from the nice choice
set alone.

**Proof.** Put
$$
          v_D(y)(j)=\mathbf 1_{\{p(y\cap I_j)\in D\}} .
$$
For any finite $F$,
$$
               v_D(y\triangle F)=v_D(y)\oplus H(F).
$$
Indeed the two parities in coordinate $j$ eventually differ by
$|F\cap I_j|\bmod 2$. For each class contained in $Y$ take the
constructibly first separating pair $(M,t)$ for which some
member $y$ of the class belongs to $[t]$ and $v_D(y)$ respects
$M$. Such a pair exists by applying $\mathsf M$ to $v_D(y)$
and then the defining property of $Y$. Two different hits would
differ by a nonempty finite $F\subseteq S(t)$. Their two output
vectors respect the same matching, so their difference $H(F)$
respects it as well. This is impossible. The unique hit yields
the selector by Replacement. $\square$

The same proof permits any prescribed family of classes in $Y$,
without countability or definability assumptions on the family.

## 2. A sharp projective implication with empty sections allowed

Let $C(i,x)$ be any fixed lightface $\Pi^1_2$ predicate, with
$C_i=\{x:C(i,x)\}$. In ZF plus the existence of a nice choice set,
$$
\begin{split}
  &\mathsf M,\qquad
     (\forall i)\ C_i\subseteq Y,\qquad
     (\forall i)(\forall x,y\in C_i)\ xE_0y\\
  &\hspace{18mm}\Longrightarrow\
     (\exists z\in 2^\omega)(\forall i)(\forall x)
               \bigl(C(i,x)\Rightarrow C(i,z_i)\bigr).
\end{split} \tag{1}
$$
For a nonempty section take the first finite change of the selected
class representative belonging to it, using a fixed enumeration of
finite sets. For an empty section use zero. These are simultaneous
definitions. A fixed computable finite bound on the number of
represented classes at each $i$ can also replace the one-class
assumption. Take the lexicographically least of the finitely many
selected representatives before passing to the first finite change.

Formula (1) is lightface $\Sigma^1_4$ even with the ordinary prenex
convention over ZF. The predicate $M\in L$ on infinite matchings is
$\Sigma^1_2$ and $\mathsf M$ and $Y(y)$ are $\Pi^1_3$. The three
antecedents are therefore $\Pi^1_3$. For the last assertion after the
initial existential real the matrix $\neg C(i,x)\lor C(i,z_i)$ is
$\Pi^1_3$ by padding and finite disjunction. The outer universal
quantifiers do not raise this bound. In particular no family of
existence witnesses indexed by $i$ was packed into a real. The
conclusion is **partial uniformization**, allowing genuinely empty
sections. It implies simultaneous representatives whenever the
sections happen to be nonempty.

## 3. Witnessing failure

Use the diamond construction of [§§12–15 of the earlier
account](../glazer-thread-conservativity.md) with the following
changes. No compact pair-trees, joint capture or highest differing
place argument are required.

At every nonzero countable ordinal $\alpha$ choose an infinite
matching $M_\alpha$ in $L$, enumerating all such matchings over the
stages. For example use index $\beta$ in the constructible order at
stage $\beta+1$ and a fixed matching at limits. This enumeration has
length $\omega_1^L$ since there are uncountably many matchings and
each has only countably many predecessors in $L$.

The old dense-label requirement is that the free labels $h(m)$ at
each row meet every basic open set on every tail. At stage $\alpha$
require that all newly built primary and auxiliary rows $t$,
**before** closing the family under finite modifications, satisfy
$$
                     (M_\alpha,t)\text{ is separating}. \tag{2}
$$
In the fusion this is automatic with one extra rule for selecting
a protected position. When asked to realize a particular finite
prefix of a label, choose an edge $(a,b)\in M_\alpha$ beyond
the prefix and all supports of the finitely many earlier protected
labels of this row. Extend the prefix to require values $1,0$
at $a,b$, respectively. The current old row supplies a fresh
free position realizing that extension. Repeat this at every new
protected position. All other positions are eventually frozen.
The edge picked for the last position of any finite set now
witnesses separation, since every earlier label vanishes on it.
This treats auxiliary rows by exactly the same rule.

For the primary rectangle and a real name to be read, insert
infinitely many requirements of the following form. Let $B$ be
the current finite set of all protected places in the rectangle.
Choose a fresh interval of integers above all preceding tested
intervals, of length strictly larger than $2^{2^{|B|}}$.
Decide the output bits throughout the interval on each of the
$2^{|B|}$ assignments to $B$. To do this restrict to an assignment,
take a certified extension as in §12.2 of the earlier account and
erase the assignments on $B$. Repeating this for all assignments
preserves earlier decisions. Among the column vectors of output bits
on this interval two coincide. Put their two positions into our
matching for this name. The successive pairs form an infinite
matching in $L$. Each of the finite restrictions of the final
rectangle to a then-current assignment forces equality on the
corresponding edge. These restrictions are predense, so the final
condition forces that the name respects the matching.

Keep the exclusion and level-refinement tasks of §§12.4–5 and
the diamond bookkeeping of §§13–14. The added operations use only
finite decisions and the dense-label rule on every current old row.
The tests for $M_\alpha$ in a code for the completed construction
are arithmetic on a countable coded level containing that matching
and its enumeration of predecessors. Require such a witness.
Thus the fixed predicate
$$
                C_i=\bigcap_{\alpha<\omega_1^L}
                                  \bigcup_{t\in P_{i,\alpha}}[t]
$$
remains lightface $\Pi^1_2$. The same guessed decision tables and
predensity proof give $\mathsf M$ in the full extension, and the
exclusion argument gives $C_i=[x_i]_{E_0}$ there for the $i$th
generic real $x_i$. Continuous reading can be retained by interleaving
ordinary finite prefix decisions.

For each $y\in C_i$ and each $M_\alpha$, some finite modification
$t'$ of a row $t$ satisfying (2) has $y\in[t']$. Freeze the finitely
many positions in $S(t')\setminus S(t)$ to their values in $y$.
The resulting row is constructible, contains $y$ and retains
separation since its free set is a subset of $S(t)$. This proves
$C_i\subseteq Y$. In particular the arbitrary finite modifications
used for the flip automorphisms cause no problem.

Pass to the inner model $L((C_i:i<\omega))$. Its reals satisfy
$\mathsf M$ since matching witnesses are constructible, and the
displayed marker classes and their inclusion in $Y$ are unchanged.
A simultaneous sequence of representatives in this inner model
would be definable from the class sequence, ordinals and finitely
many coordinate reals. Choose an unused index $i$, a condition
forcing that definition to be unique, and strengthen it to decide
the finite difference at coordinate $i$ from $x_i$. Flip a free bit
in that coordinate. This fixes the condition and the parameters
and contradicts the decided difference. Thus (1) fails. Starting
with $L$ gives the same relative consistency bound as before.

The proof for the first three ultrafilter ranks in
[the finite-rank note](../ultrafilter-finite-ranks.md) still
applies with this simpler predicate, by appending its finite-layer
condition. No claim about $\Sigma^1_4$ at the fourth rank follows
from this construction.


