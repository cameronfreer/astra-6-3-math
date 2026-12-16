# The two lower ranks over dependent choice

Use type zero for natural numbers, type one for reals and type
two for subsets of the reals. Write $R=2^\omega$ and
$\mathsf U_j$ for a free ultrafilter on $V_{\omega+j}$.
In particular $\mathsf U_0,\mathsf U_1,\mathsf U_2$ concern
sets canonically equipotent with $\omega,R,\mathcal P(R)$.

**Theorem.** Over $\mathrm{ZF}+\mathrm{DC}$, $\mathsf U_0$
is projectively conservative. Assuming consistency of $\mathrm{ZF}$,
$\mathsf U_2$ is not $\Pi^2_2$-conservative over this base.
The second conclusion applies also to $\mathsf U_0,\mathsf U_1$.

For the first assertion force with countable partial functions
from $\omega_1$ to $R$. Ordinary dependent choice and closure
show that no reals are added. The generic enumeration can be
coded by a set of ordinals $z$, for instance its bits on
$\omega_1\times\omega$. The model $L[z]$ has the same reals
and satisfies choice, hence $\mathsf U_0$. This proof makes
no claim of preserving all sets of reals.

## 1. The separating sentence

Use a single predicate $A\subseteq R$ as a binary predicate on
reals by recursive pairing. For a real wellorder code $w$
put $A_w=\{r:A(w,r)\}$. Consider the following requirements.

* Every real wellorder code is isomorphic to a constructible
  real wellorder code.
* The $A_w$ depend only on the represented order type. They
  cover $R$, and for each wellorder code $w$ there is a real
  $x$ with $A_w\subseteq L[x]$.
* No $B\subseteq R$ is a nice choice set. Here such a set is
  invariant under finite differences and for every real $r$
  contains exactly one of $r$ and its bitwise complement.

The assertion of the existence of such an $A$ has the form
$$
               \exists A\subseteq R\ \forall B\subseteq R\
                                  \psi(A,B)
$$
with $\psi$ projective. The first clause is exactly
$\omega_1^L=\omega_1$. Isomorphisms of countable orders
are coded by reals. For constructibility or membership in $L[x]$
use a countable wellfounded code of a level with the corresponding
predicate and the finite satisfaction recursions. Conversely
each real in $L[x]$ appears below $\omega_1^{L[x]}$ by
condensation, hence at an ambiently countable level, and such
a level admits the requisite real code. In the first clause
the constructible codes therefore represent precisely the
constructibly countable ordinals.

## 2. Why the sentence excludes free ultrafilters at rank two

Each section is individually wellorderable by one $L[x]$ order,
and the sections form an $\omega_1$-indexed cover. One does
not need a simultaneous choice of the $x$'s. A nonprincipal
ultrafilter on $\omega$ would itself be a nice choice set,
viewed as a set of reals. Thus there is no such ultrafilter.
Every ultrafilter in this universe is countably complete.
Otherwise on a positive set where a countable list of
measure-one requirements fails, the least failed requirement
would push the ultrafilter to a free one on $\omega$.

For clarity, $\omega_1^L=\omega_1$ precludes a countably
complete free ultrafilter on **any** ordinal, as in
[the cardinal argument, §10](anonymous-cardinals-dec14.md).
Trace it on the constructible subsets of its underlying ordinal
and code the trace by a set of ordinals $S$. In $L[S]$ every
countable sequence of trace members has nonempty intersection
by ambient countable completeness. The ultrapower of $L$ by
the trace using constructible functions is a wellfounded,
set-like elementary ultrapower. Its collapse is $L$ and its
embedding is nontrivial by the class of the identity. By
Kunen's theorem $0^\#$ exists in $L[S]$, contradicting
$\omega_1^L=\omega_1^{L[S]}$. The cited argument gives the
set-likeness details and the references to Jech, Chapter 18.

Suppose $D$ is a free ultrafilter on $\mathcal P(R)$ and put
$$
      C=\{r:\{Y\subseteq R:r\in Y\}\in D\}.
$$
Since $D$ is free, $Y\ne C$ for $D$-almost every $Y$. Push
forward by the first ordinal index of a section meeting
$Y\triangle C$, using any default on the exceptional singleton.
The resulting ultrafilter is principal, so one section works
almost everywhere. Using just one wellordering of that section,
push forward by the least differing point there, with a default
on the null set where it fails. This again concentrates on a
fixed point, contrary to the definition of $C$. This proves
the exclusion of $\mathsf U_2$. A free ultrafilter on any
smaller rank would push forward to a free one on that rank
by inclusion.

## 3. A witnessing universe

Over $L$ force with finite partial binary functions on
$\omega_1\times\omega$. Write $G$ for the union, $g_i$ for
column $i$, and $R$ for the reals of the full extension.
The forcing is ccc by the finite $\Delta$-system argument.
It therefore preserves $\omega_1$. Every real is read on a
countable set of columns in $L$, by taking countable maximal
antichains deciding its bits. Consequently the following
relation on reals has the required cover property:
$$
        A(w,r)\quad\longleftrightarrow\quad
        w\text{ is a wellorder code and }
                        r\in L[G\restriction |w|].
$$
Here the restriction takes columns strictly below the ordinal.
For each separate countable ordinal a constructible enumeration
codes the initial array by one real $x$, so the indicated
section is contained in $L[x]$.

Pass to $M=L(R,A)$. It has exactly the full extension's reals,
so the first two requirements are absolute there. It satisfies
dependent choice. Indeed a point of a nonempty set in $M$
is describable there using the two fixed bases, ordinal data
and a single further real, by finite relative definitions.
For a serial relation and given starting point, in the full
choice extension take a sequence of real parameters, at each
step using the least ordinal description admitting some real
which yields an allowed next point. The whole sequence of
real parameters is coded by a real, so lies in $M$. Inside
$M$ reconstruct the points recursively by recomputing the least
ordinal descriptions. This gives a dependent sequence.

If $B$ were a nice choice set in $M$, describe it over a set
level of the relative hierarchy using fixed ordinal data and
one real parameter. That real has a name supported by a
countable ground set of columns, by the ccc calculation. Every
ground bit flip on an individual column fixes the name of the
set $R$ and preserves $A$ up to forced equality. In fact each
initial segment generates precisely the same constructible
model after the flip. Take a fresh column $i$ outside the
parameter support. Some condition forces the defining assertion,
that the output is nice, and a definite answer about $g_i$.
Flip this column at all positions above its finitely assigned
bits. The condition is unchanged, the defining parameters
are unchanged and the transformed column agrees modulo finite
with the complement of $g_i$. Invariance of $B$ under finite
differences would give the same answer for a real and its
complement, a contradiction.

Thus the displayed $\Sigma^2_2$ sentence holds in $M$, and its
negation is the required $\Pi^2_2$ consequence of $\mathsf U_2$.
