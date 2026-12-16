# Ordinary ultrafilters and histories shorter than the Hartogs number of the reals

This supplement uses the notation and the two independent products of
[the higher finite types](finite-thresholds/higher.tex), the
[simultaneous trace criterion](finite-thresholds/real-case.tex)
and the [upper forcing](finite-thresholds/upper.tex).
Write $R=2^\omega$, $h(R)$ for the least ordinal not injecting into $R$,
and $\ell(R)$ for the least positive ordinal onto which $R$ does not
surject. Dependent choice of a specified length refers to histories
of arbitrary shorter lengths.

**Theorem.** Fix $2\le d<\omega$. Relative to consistency of $\mathrm{ZF}$,
the least $n$ such that adjoining a free ultrafilter on $D_n=V_{\omega+n}$
is $\Pi^{d+1}_2$-conservative is $d+3$ for each of the bases
$$
 \mathrm{ZF}+\mathrm{DC}_{<h(R)},\qquad
 \mathrm{ZF}+\mathrm{DC}_{\aleph_m}\quad(m<\omega).
$$
The lower-bound sentence for every one of these bases is exactly
$\Psi_d$ of the simultaneous trace criterion. In the first base the
upper ultrafilter can be required to be $h(R)$-complete. In the
second, adjoining a **free** ultrafilter is the assertion proved
conservative here.

The restriction $d\ge2$ lets the fixed sorts record every relation on
$R$ of finite arity. The proof for $\mathrm{DC}_{\aleph_m}$ also works
for any fixed absolute ordinal index $\gamma$ in place of $m$,
with the same index in the initial universe and in the inner models
used below. For the parameter-free version one can simply use a
fixed natural number $m$.

## 1. Which lengths must be preserved?

Let $Y=D_{d-1}$ and $U=D_d=\mathcal P(Y)$. Every map from any subset
of $R$ to $R$, every wellorder on a subset of $R$, and every
prewellordering of $R$ can be coded in $U$ by the finite tuple
conventions. In particular transitive inner models with these same
sorts compute $h(R)$ identically. They agree on all cardinal
computations strictly below $h(R)$ as well. For two ordinals below
$h(R)$ choose presentations as wellordered subsets of $R$ and
code graphs between the presentations by relations on $R$.
The ordinal $h(R)$ itself is a cardinal in every model.

Under $\mathrm{DC}_{<h(R)}$ the cardinal $h(R)$ is regular.
Otherwise let $(\alpha_i:i<\delta)$ be cofinal below it with
$\delta<h(R)$. Choice for length $\delta$ gives injections
$\alpha_i\to R$ simultaneously. Sending a point of $h(R)$ to
the first index whose range of arguments contains it and then
to its image injects $h(R)$ into $\delta\times R$, hence into
$R$. This is impossible. The cardinal is uncountable since
$\omega$ injects into $R$.

If $\mu$ is an infinite cardinal then $\mathrm{DC}_\mu$ implies
$\mathrm{DC}_{<\mu^+}$ in the history formulation. Indeed prove
the extension of any legal history to a prescribed longer length
$\alpha<\mu^+$ by induction on $\alpha$. At a limit take a cofinal
sequence of length at most $\mu$. Dependent choice along this
sequence chooses successively longer legal histories through the
prescribed bounds, extending the union of the histories already
chosen. The induction hypothesis gives the necessary extensions
below $\alpha$, and the last union has length $\alpha$.
The shorter instances through $\mu$ follow by padding. Also
$\mu^+$ is regular since $\mathrm{AC}_\mu$ permits simultaneous
choices of injections into $\mu$ along any shorter cofinal list,
contrary to $\mu^+\not\hookrightarrow\mu\times\mu$.

For the fixed $\mu=\aleph_m$ case we may assume $\mu<h(R)$.
If instead $h(R)\le\mu$, dependent choice at $h(R)$ makes $R$
wellorderable. Otherwise every injective history in $R$ of length
below $h(R)$ admits a fresh continuation. The resulting injection
$h(R)\to R$ would be impossible. A wellorder of $R$ suffices to
extend the cofinite filter on $\omega$ to an ultrafilter, by
deciding one subset of $\omega$ at a time while retaining the
finite intersection property. This already gives the asserted
free ultrafilter at every higher finite level.

Thus in the remaining cases take respectively
$$
                  \nu=h(R)\quad\text{or}\quad \nu=\mu^+ .
$$
In each case $\nu$ is regular uncountable, $\nu\le h(R)$, and
$\mathrm{DC}_{<\nu}$ is available. The sorts through $U$ preserve
the value of $\nu$. For the second case this includes the possible
equality $\mu^+=h(R)$.

## 2. Upper bound

Fix a failed $\Pi^{d+1}_2$ sentence with counterexample
$A\subseteq U$ and work first in $M=L(U,A)$. For every positive
$\eta<\nu$ a surjection $Y\to\eta$ exists in $M$ by coding an
injection $\eta\to R$ with its wellordered range. A single such
map, for one fixed $\eta$, codes each $\eta$-sequence of elements
of $U$ as an element of $U$ by pullback on the first coordinate
of $\eta\times Y$. The same map codes all shorter sequences,
marking the domain by a separate tag. The empty sequence is
given its own code. No coherent sequence of maps through $\nu$
is needed.

We give details of the changes to the upper forcing. A nonempty
set in $M$ is the image of $\xi\times U$ for an ordinal $\xi$.
For an allowed continuation rule on histories of length
$<\eta$, take at every legal history the least ordinal index
admitting an allowed continuation. Use $\mathrm{DC}_\eta$ in
the ambient model to choose the inputs in $U$ for these least
indices. The partial input histories lie in $M$ by the preceding
coding, and reconstruct their output histories in $M$ by the
same recursion. Consequently the rule applies at every stage.
The full input history likewise lies in $M$ and gives the
required branch there. This proves $M\models\mathrm{DC}_{<\nu}$,
and the regularity of $\nu$ also holds in this inner model.

Put $\Theta=\ell(U)^M$ and $H=\mathrm{HOD}_{U,A}^M$, using two
fixed parameters. The cardinal $\Theta$ is regular in $M,H$ by
the uniform description argument of the upper forcing.
We have $\nu\le\Theta$ since $U$ surjects onto each positive
ordinal below $\nu$. Use
$$
                 P=\operatorname{Fn}_{<\Theta}
                       (\nu\times\Theta,2)^H .
$$
The proof by meeting $U$-indexed dense families in $H$ is
unchanged. It gives no new subsets of $U$ and no new
$\eta$-sequences of old elements for any $\eta<\nu$, by
pulling the demands for their entries back along $U\to\eta$.
In particular $\nu$ is still regular. For dependent choice in
$M[G]$, reduce a rule to the tree of legal input histories
in $U$ for the least-index recursion, as in the upper forcing.
For each fixed $\eta<\nu$ the entire tree is a subset of $U$
under the preceding coding, and so belongs to $M$. Its histories
are unchanged. A branch supplied by $M$ reconstructs the desired
branch in $M[G]$.

Let $\mathcal L$ be the aggregate of all translated tuples of
columns with lengths strictly below $\nu$ and with instructions
in $H$, as in the upper forcing. Pass to
$W=L(U,A,\mathcal L)$. For each $\eta<\nu$ the descriptions
of an $\eta$-sequence of elements of $W$ can be chosen in
$M[G]$ by choice at length $\eta$. Use least ordinal bounds
on the descriptions to reduce this choice to a set. The
ground instructions form an old sequence, by the preceding
paragraph. Regularity gives one bound $\beta<\nu$ on all
the column supports. The initial tuple of length $\beta$ is
in $W$ and recovers the whole sequence. This proves
$W^{<\nu}\subseteq W$ in $M[G]$. It implies
$W\models\mathrm{DC}_{<\nu}$ by applying closure to every
shorter history in a continuation rule and to its resulting
branch.

The same transposition and bounded translation argument shows
that every subset of the family of column classes is constant
outside a bounded initial family. Each exceptional family has
size below $\nu$ in $W$ by the relevant initial tuple. Conversely
a subset of size below $\nu$ in $W$ has bounded indices in
$M[G]$ by regularity. For any list of length below $\nu$ of
such exceptions their union still has bounded indices in
$M[G]$, hence is small in $W$. Thus the co-small ultrafilter
is $\nu$-complete in $W$. The injection
$\Theta\hookrightarrow\mathcal P(U)$ places its carrier in
$D_{d+3}$ by the same two direct images. Subsets of $U$ have
not changed between $M$ and $W$. The failed sentence survives,
which proves the upper bounds.

## 3. The products for the stronger lower bound

Choose in $L$ a regular cardinal $\tau>\omega_1$ such that
$$
                         |\rho|^\omega<\tau
                               \quad(\rho<\tau,\ \rho>0).
$$
For example $\tau=\omega_2^L$ works. To cover a prescribed
fixed $\aleph_m$ one may instead take
$\tau=\aleph_{m+2}^L$. More generally the second successor of
any infinite cardinal in $L$ works by GCH and regularity of its
first successor. Put $\lambda=\tau^{+(d-2)}$ in $L$, with
$\tau^{+0}=\tau$.

Use the products of the higher finite types, now taking
$P=\operatorname{Fn}_{<\omega}(\tau\times\omega,2)$ and the
$<\lambda$-closed product $Q$ of length $\lambda$ whose
$i$th factor collapses
$2^{\max(\lambda,|Q_i|)}$ to $\lambda$ by partial functions
of size below $\lambda$, where $Q_i$ is the preceding product.
Retain $T=L[H,G]$, with $H$ generic for $Q$ and $G$ generic
for $P$. Let $H_i$ denote the high prefix as before. All
cardinals and cofinalities through $\lambda$ are preserved,
and every real in $T$ has a countable nice $P$-name in $L$.

Use the groups of all constructible bit translations of $P$ and
their subgroups $\Gamma_\alpha$ fixing columns below $\alpha$,
now for $\alpha<\tau$. Form the families of names
$\mathcal N_j$ exactly as in the higher finite types.
Since $\tau^\omega=\tau$ in $L$, the bounds are now
$$
       |\mathcal N_j|^L\le\tau^{+(j-1)}
                            \quad(1\le j\le d-1).
$$
For $j=1$ use the countable nice names. At later stages use
GCH. The terminal bound is $\lambda$, and every earlier bound
is strictly smaller. Define
$Y_j=\{\sigma[G]:\sigma\in\mathcal N_j\}$,
$Y=Y_{d-1}$, $\mathcal N=\mathcal N_{d-1}$, and
$$
 \begin{split}
 \mathcal A_{i,\alpha}
   &=\{\sigma\in\mathcal P(\mathcal N\times P)^{L[H_i]}:
                     \forall\pi\in\Gamma_\alpha\ (\pi\sigma=\sigma)\},\\
 U_{i,\alpha}&=\{\sigma[G]:\sigma\in\mathcal A_{i,\alpha}\},\\
 Z&=(U_{i,\alpha}:i<\lambda,\ \alpha<\tau).
 \end{split}
$$

Include one more aggregate in the relative constructible model,
namely
$$
  \mathscr R=(R_\alpha:\alpha<\tau),\qquad
  R_\alpha=R\cap L[G\restriction\alpha],\qquad
  M=L((Y_j:j\le d-1),Z,\mathscr R).
$$
Here $G\restriction\alpha$ is the sequence of the first $\alpha$
Cohen columns. Each $R_\alpha$ has a translation-invariant
aggregate name using all nice names on those columns, with
individual real names fixed by $\Gamma_\alpha$. The high
motions leave these names unchanged. Consequently every
description in $M$ still has the two bounds of the higher
finite types, a support below some $\alpha<\tau$ for its
individual Cohen names and a high prefix $L[H_i]$ containing
these names. No sequence of indexed Cohen columns has been
placed among the aggregates.

The membership-name argument of the higher finite types
therefore gives in $M$
$$
        D_j=Y_j\quad(j\le d-1),\qquad
        U=\mathcal P(Y)^M=\bigcup_{i<\lambda,\ \alpha<\tau}U_{i,\alpha}.
$$
Indeed a subset of $Y_j$ defined by a supported description
gives the literal $\Gamma_\alpha$-fixed name consisting of the
pairs $(\sigma,p)\in\mathcal N_j\times P$ for which $p$ forces
membership by that description. For $1\le j<d-1$ the name
belongs to $L$ by high closure. At the terminal level weak
homogeneity of the high suffix places it in the prefix
containing the individual parameter names. The new aggregate
$\mathscr R$ is invariant in both arguments. As before a tail
complementation on one fresh column after deciding a membership
test rules out nice choice sets.

## 4. Surjections in place of injections

Here $\lambda$ need not inject into $Y$. Instead define in
$M$ and in $L[G]$ the same surjections
$$
                 s_j:Y_j\longrightarrow\tau^{+(j-1)}
                              \quad(1\le j\le d-1).
$$
For $j=1$ use the least $\alpha$ with $x\in R_{\alpha+1}$.
All reals occur by boundedness of their countable supports.
Column $\alpha$ has rank exactly $\alpha$, since it is Cohen
over the preceding columns. Given $s_j$ with target $\chi$,
map $x\in Y_{j+1}$ to $s_j[x]$ and, if this is constructible,
to its index under a fixed constructible bijection
$\mathcal P(\chi)^L\to\chi^+$. Use zero outside that case.
Every constructible $b\subseteq\chi$ occurs as an image
since $s_j^{-1}[b]$ belongs to $\mathcal P(Y_j)^M=Y_{j+1}$.
All maps use invariant aggregates. In particular $s=s_{d-1}$
is invariant and surjects onto $\lambda$.

As in the higher finite types, choose an enumeration
$(\sigma_\xi:\xi<\lambda)$ of $\mathcal A_{i,\alpha}$ in
$L[H_{i+1}]$. Encode the evaluated list by
$$
 e=\{\langle z,y\rangle_Y:z,y\in Y,\
                                  y\in\sigma_{s(z)}[G]\}.
$$
Its membership name is fixed by $\Gamma_\alpha$, since $s$
and the evaluated list have this invariance. The name is in
$L[H_{i+1}]$, so $e\in U_{i+1,\alpha}\subseteq M$.
Reading any row over the index $\xi$ recovers the corresponding
set, independently of the representative $z$. Equivalently
take all $y$ for which some such $z$ has $\langle z,y\rangle_Y\in e$.
Thus each $U_{i,\alpha}$ is enumerated by $\lambda$ in $M$.

The fixed bases have only ordinal and $U$-parameters in their
transitive constituents apart from the aggregates themselves.
The sequence of pieces can also be recorded as a predicate
on $U$ using pullbacks of its indices under $s$. The
prewellordering for $s$ belongs to $U$ itself. The same
coding includes the family $\mathscr R$. Thus $M=L(U,A_0)$
for one $A_0\subseteq U$, and the trace-table lemma applies
with $s:Y\to\lambda$. We have exactly the same
$\Sigma^{d+1}_2$ witness $\Psi_d$ as for ordinary dependent
choice. The trace theorem excludes a free ultrafilter on
$D_{d+2}$ in every universe satisfying $\Psi_d$.

## 5. Closure and the two ordinal bounds

First every $b\subseteq\rho<\tau$ in $T$ is in $M$. A nice
name in $L[H]$ uses fewer than $\tau$ many conditions, as
each bit uses only countably many. The whole list is in
$L$ by $<\lambda$ closure, and all its columns are bounded
by one $\alpha<\tau$. Consider
$$
                         \{x\in R:s_1(x)\in b\}.
$$
It has a $\Gamma_\alpha$-fixed membership name in $L$ on
$\mathcal N_1\times P$. If $d=2$ the displayed set is
in $U_{0,\alpha}$, and if $d>2$ it is in $Y_2$. Its image
under $s_1$ is $b$, as required.

For $\eta<\tau$ any sequence of ordinals in $T$ of length
$\eta$ has its range covered by a set of size below $\tau$
in $L[H]$, using countable antichains for each entry.
A listing of the cover is in $L$ by high closure. The index
sequence is coded by a subset of an ordinal below $\tau$
via a constructible pairing of two ordinals smaller than
$\tau$. Hence it belongs to $M$ by the preceding paragraph.
Every such sequence of elements of $U$ is contained pointwise
in one $U_{i,\alpha}$ by regularity of $\tau,\lambda$ in $T$.
Its least indices in an enumeration of that piece in $M$
reconstruct the sequence in $M$. Finally any $\eta$-sequence
of elements of $M$ admits in $T$ a list of set-level
descriptions with finitely many ordinal and $U$-parameters
per entry. The list is recovered in $M$ by the two preceding
calculations. Thus
$$
                    M^{<\tau}\subseteq M
                         \quad\text{in }T,\qquad
                    M\models\mathrm{DC}_{<\tau}.
$$

Every $\rho<\tau$ injects into $R$ in $M$ by using the actual
initial sequence of $\rho$ Cohen columns, which belongs to
$M$ by closure. Conversely suppose $f:\tau\to R$ belongs
to $M$. A single supported description of $f$ is fixed by
$\Gamma_\alpha$ for some $\alpha<\tau$. Every value of $f$
then belongs to $L[H,G\restriction\alpha]$. Indeed a condition
forcing the unique description can first be replaced in the
argument by its restriction to the initial columns. Any two
conditions with compatible initial parts can be made compatible
by a constructible translation outside those columns. Thus
opposite decisions on the description or on an output bit
are impossible over compatible initial parts. Projecting
the positive decisions gives the asserted membership.
The nice-name calculation places each such real already in
$L[G\restriction\alpha]$. By the choice of $\tau$, the set
$R_\alpha$ has cardinality below $\tau$ even in $T$, since its
nice names in $L$ number at most
$\max(\omega,|\alpha|)^\omega$. This excludes an injection
from $\tau$. We conclude $h(R)^M=\tau$.

In $M$ each $R_\alpha$ also has size below $\tau$. Its actual
prefix sequence lies in $M$, so the evaluation of the
constructible enumeration of its nice names belongs to $M$.
For any surjection from $R$ onto an ordinal, the image of
each $R_\alpha$ has order type below $\tau$. Send an ordinal
in the target to the first piece whose image contains it
and its position in that ordered image. This injects the target
into $\tau^2$ with the Cartesian meaning of the square. Since
$s_1$ is onto $\tau$, this proves
$$
                     \ell(R)^M=(\tau^+)^M .
$$
In particular $\mathrm{DC}_{h(R)}$ fails in $M$ by the fresh
history argument and the absence of a nice choice set.

This proves the lower bound over both bases. For the fixed
$\aleph_m$ version use the indicated larger $\tau$, so the
preserved cardinal $\aleph_m$ is strictly below $\tau$.
The upper and lower bounds together prove the theorem.

## 6. Limitation of this construction

The same real cover cannot prove an ordinary-ultrafilter
lower bound with $\mathrm{DC}_{<\ell(R)}$. More generally,
if $R$ has any ordinal-indexed cover by wellorderable pieces,
assigning each real its first piece gives a surjection onto
the order type of the set of used indices. This ordinal is
strictly below $\ell(R)$. Choice along it supplies simultaneous
wellorderings of the pieces, and hence a wellorder of $R$.
In the construction above the first omitted length of dependent
choice is exactly $h(R)$.
