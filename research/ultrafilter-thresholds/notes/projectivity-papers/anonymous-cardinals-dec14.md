# Cardinal consequences of the anonymous-row sentence

This note uses the strengthened transfer proof in
[the manuscript](anonymous-sigma4-paper/main.tex) and the
[clock presentation](sigma4-clock-dec14.md). Unless explicitly
qualified, all theorems below hold in **every model of
$\mathrm{ZF}+\Psi$**, with the ordinary projective sentence $\Psi$.
They also hold for the earlier unrestricted-complexity $\Phi$ with
the corresponding stages. No assertion about a generic tail is
used in these deductions.

Write $R=2^\omega$, $\nu=\omega_1=\omega_1^L$,
$\kappa=\nu^+=\omega_2$ and $\theta=\kappa^+=\omega_3$.
For a nonempty set $X$ write
$$
 h(X)=\min\{\alpha:\alpha\not\hookrightarrow X\},\qquad
 \ell(X)=\min\{\alpha>0:\text{there is no surjection }X\to\alpha\}.
$$
Thus $h$ is the Hartogs number and $\ell$ the Lindenbaum number.
In particular $h(X)\le\ell(X)$.

**Theorem.** The exact values are
$$
\begin{array}{c|cc}
 X&h(X)&\ell(X)\\ \hline
 R,\ \mathcal P(\nu)&\kappa&\theta\\
 H_\kappa&\theta&\theta\\
 \kappa^\omega,\ H_\kappa^\omega,\ \mathcal P(\kappa),\
 \mathcal P(R),\ \mathcal P(H_\kappa),\ H_\theta
     &\theta^+&\theta^+ .
\end{array}
$$
In particular $\Theta=\theta$ and $\theta=(\kappa^+)^L$ is regular.
Every set in the third line is a countable union of wellorderable
sets, each of cardinality at most $\theta$. For each of the domains
in the table and for its power set every ultrafilter is principal.

## 1. Facts about the stages

We recall the data needed for the proof.

* $\lambda_j=\aleph_{\omega j+1}^L$ for $j\ge1$,
  $\kappa=\sup_{j\ge1}\lambda_j=\aleph_{\omega^2}^L$.
  We have $N_j=L(K_j)$ increasing, with $N_0=L$,
  $X_j=N_j\cap H_\kappa=L_\kappa(K_j)$ and
  $B_j=R\cap N_j$. There is an injection
  $\lambda_j\hookrightarrow\nu$ in $N_j$ and none in $N_{j-1}$.
* The decoder gives a surjection $D:R\to\mathcal P(\nu)$.
  Coded transitive diagrams therefore give $R\twoheadrightarrow H_\kappa$.
  Defaults can be used on invalid diagrams. Each $H_\kappa$-object
  is in some $N_j$, and for each $j$ there are $z\in R$ and a
  finite $t\ge j$ with $N_j\subseteq L[z]\subseteq N_t$.
  Every countable sequence of ordinals belongs to some $N_j$,
  by Jensen covering in the constructible model of that sequence.
* The $B_j$ increase, are closed under reading the rows of a real
  and exhaust $R$. Each wellorderable family of reals belongs
  pointwise to a single $B_j$, by the diagonal argument using
  one wellordering of that family. Each $B_j$ has size at most
  $\nu$ by the preceding inclusions and CH in $L[z]$.
* For each $(a_n:n<\omega)\in H_\kappa^\omega$ a definable
  record $p\subseteq\nu$ determines a finite cutoff
  $m=\min\{d:p\in N_d\}$. For that cutoff, the sequence
  of pairs $(d_n,y_n)$ in the manuscript consists of elements
  of $X_m$. The $d_n$ are the original stages, the $y_n$
  the labels at cutoff $m$. The pair of $m$ and this sequence
  determines all the $a_n$ by the injectivity of each chart label
  $b_j$. For each individual sequence its sequence of pairs belongs
  to a finite stage $N_t$. Indeed $X_m$ has an injection into
  $\kappa$ in a finite stage, and the resulting ordinal sequence
  belongs to a stage. We may always increase $t$ to include $m$.
  The pieces indexed by $m,t$ need no simultaneous choice of
  those injections.
* No nice choice set exists, so every ultrafilter is countably
  complete, and every ultrafilter on $\kappa^\omega$ is principal
  by the ordinal coordinate tests in the manuscript.

## 2. Correctness and regularity of the successor

Since $\kappa$ is a cardinal in $V$, it remains a cardinal in
every inner model, and it has cofinality $\omega$ already in $L$.
Let $\theta_0=(\kappa^+)^L$. We claim that $\theta_0$ cannot
have cofinality less than $\kappa$ in $V$. Otherwise take a
cofinal map $f:\rho\to\theta_0$ with $\rho<\kappa$, and work in
$L[f]$, coding its graph by ordinals. This choice model has
$\omega_1^{L[f]}=\omega_1^L$, so $0^\#$ does not exist there.
Apply Jensen covering to $\nu\cup\operatorname{ran}(f)$.
This uncountable set has cardinality less than $\kappa$ in
$L[f]$. Its constructible cover has that same cardinality there.
The cover therefore has constructible cardinality less than
$\kappa$, since otherwise a constructible injection of $\kappa$
into it would persist in $L[f]$. Its intersection with
$\theta_0$ contradicts regularity of $\theta_0$ in $L$.
For the two invoked results see Jech,
[*Set Theory*, Chapter 18](https://fa.ewi.tudelft.nl/~hart/onderwijs/set_theory/Jech/18-large_cardinals_and_L.pdf),
Corollary 18.3 and Theorem 18.30.

The cofinality of an ordinal is regular in ZF, so it cannot be
the singular $\kappa$ either. Since $\theta_0\le\theta$, this forces
$\theta_0=\theta$ and $\operatorname{cf}(\theta)=\theta$. It follows
also that $(\kappa^+)^{L[z]}=\theta$ for every $z\in R$, by the
two bounding inner models.

## 3. Reals and $\mathcal P(\nu)$

The first constructible codes give $\nu\hookrightarrow R$.
The uniform bound on wellorderable families of reals rules out
$\kappa\hookrightarrow R$. The same bound on cardinalities
holds for wellorderable families of subsets of $\nu$, as follows.
If such a family were not contained in one $N_j$, take its first
element outside $N_j$ for each $j$ in a fixed wellordering. The
resulting sequence of subsets of $\nu$ combines into one subset
of $\nu$ by ordinal pairing. That code belongs to some $N_m$,
which then contains the element chosen outside $N_m$, a contradiction.

For each $j$, choose $N_j\subseteq L[z]\subseteq N_t$ for this
$j$ alone. The absence of $\lambda_{t+1}\hookrightarrow\nu$
in $N_t$ implies
$$
            (\nu^+)^{L[z]}\le\lambda_{t+1}<\kappa.
$$
By GCH in $L[z]$, its set of subsets of $\nu$ has this cardinality
there, hence has cardinality at most $\nu$ in the ambient model.
This proves $h(R)=h(\mathcal P(\nu))=\kappa$.

The decoder and the inclusions $R\subseteq\mathcal P(\nu)\subseteq
H_\kappa$ give mutual surjections between the three domains.
There is a surjection $R\to\kappa$ since $\kappa\subseteq H_\kappa$.
If $f:R\to\alpha$ is onto, each $f[B_j]$ has order type
less than $\kappa$ by its size bound. Send each $\beta<\alpha$
to the least $j$ with $\beta\in f[B_j]$ and the position of
$\beta$ in that set. This injects $\alpha$ into
$\omega\times\kappa$, so $\alpha<\theta$. Thus all three
Lindenbaum numbers equal $\theta$. The ordinal inclusion
$\kappa\subseteq H_\kappa$ gives $h(H_\kappa)=\theta$.

## 4. The pieces and the strict upper bound

For each fixed $m,t$ as in §1 with $m\le t$, take the sequences
in $H_\kappa^\omega$ for which the least cutoff is $m$ and the
corresponding sequence of pairs belongs to $N_t$. The sequence
of pairs determines the input and consists of members of $X_m$.
Choose $z$ with $N_t\subseteq L[z]$ for this one piece. Inside
$L[z]$ the transitive base of $K_m$ has size at most $\nu$, since
it consists of finitely many sets of reals and their members,
with finite tuple data, and CH holds there. Hence $X_m$ has size
at most $\kappa$ there by its finite descriptions. The sequences
of pairs therefore form a subfamily of a wellorderable set of
$L[z]$ of cardinality at most
$$
       (\kappa^\omega)^{L[z]}
             \ \le\ (2^\kappa)^{L[z]}=\theta.
$$
The piece is thus wellorderable in $V$ of size at most $\theta$,
and injects into $\kappa^\omega$ by the injection of $X_m$.
No membership of the piece itself in $L[z]$ is asserted.

This gives a **uniform surjection**
$$
                      R\times\theta\twoheadrightarrow H_\kappa^\omega.
$$
Indeed for each $z$, use the first wellordering in $L[z]$ to
select a surjection of $\theta$ onto $H_\theta^{L[z]}$. Such a
surjection exists there because wellfounded extensional relations
on subsets of $\kappa$ represent all those objects and GCH holds.
For the preceding piece the ordered pair of the cutoff $m$ and the
sequence of pairs belongs to $H_\theta^{L[z]}$. Its transitive
closure has size at most $\kappa$ there, since $X_m$ is transitive
and has that size bound there. Decode the unique input of a valid
label in $V$, with a fixed default on nonlabels. This proves
surjectivity. There is no choice of one $z$ for each piece in
this map.

The remaining sets in the last line of the table inherit the
piece bounds and the uniform surjection.

* Restrict to $\kappa^\omega\subseteq H_\kappa^\omega$.
* Write $H_\kappa=\bigcup_{m,j} L_{\lambda_j}(K_m)$ where
  $m<\omega$ and $1\le j<\omega$. Each displayed level is itself
  in $H_\kappa$. Intersections with these levels inject
  $\mathcal P(H_\kappa)$ into $H_\kappa^\omega$. Take inverse
  images of the pieces and invert the injection on its image,
  with a default elsewhere, for the surjection. The same applies
  to $\mathcal P(\kappa)$ and $\mathcal P(R)$ by inclusion.
* $H_\theta$ is a surjective image of $\mathcal P(\kappa)$ via
  wellfounded extensional diagrams using ordinal pairing. For each
  one of the pieces of $\mathcal P(\kappa)$, fix a wellordering of
  that piece and use the least preimage of a point of its image.
  The image is therefore wellorderable, has size at most $\theta$,
  and injects into $\kappa^\omega$. These image pieces are specified
  without making a sequence of choices of preimages or wellorderings.

The uniform surjection matters for the strict upper bound. A countable
union of sets of size at most $\theta$ alone would only put the order
types of their separate ordinal images below $\theta^+$, with no
simultaneous enumeration of the pieces by $\theta$. Instead, for
a surjection $g:R\times\theta\to\beta$ each slice
$g[R\times\{\xi\}]$ has order type **strictly below** $\theta$ by §3.
Assign to each ordinal below $\beta$ its first slice and position
in that slice. This injects $\beta$ into $\theta\times\theta$.
Consequently every Lindenbaum number in the last line is at most
$\theta^+$.

For the reverse bounds $\theta$ injects into $\kappa^\omega$
already in $L$ by König's theorem, $\operatorname{cf}^L(\kappa)=\omega$
and $(\kappa^+)^L=\theta$. Similarly $\theta$ injects in $L$
into $\mathcal P(\kappa)$, hence into $\mathcal P(H_\kappa)$.
Taking preimages under one surjection $R\twoheadrightarrow\kappa$
gives the injection into $\mathcal P(R)$ as well. Finally
$\theta\subseteq H_\theta$. This proves all Hartogs lower bounds
and therefore equality for all entries. In particular
$\mathcal P(H_\kappa)$ and $\mathcal P(R)$ are actually equipotent
by their two inclusions after pullback under $R\twoheadrightarrow
H_\kappa$ and Cantor--Bernstein.

For the ultrafilter assertion all the indicated domains are
countable unions of wellorderable sets injecting into $\kappa^\omega$.
For $H_\kappa$ use the displayed countable levels, and for $R$ and
$\mathcal P(\nu)$ take subsets. A countably complete ultrafilter on
such a domain concentrates on one piece and its pushforward to
$\kappa^\omega$ is principal. For a free ultrafilter on the power
set, compare the variable subset with the set of points included
almost everywhere. Some one piece meets the difference almost
everywhere. The first point of disagreement in a wellordering of
this one piece would give a free ultrafilter on it. This proves
the theorem.

## 5. What the reals determine

There is a parameter-free definable injection
$$
               H_\kappa^\omega\ \longrightarrow\
                     \bigcup_{z\in R} H_\theta^{L[z]}
                     \ \subseteq H_\theta.
$$
It is the map sending the input to its least cutoff and sequence
of pairs, without any information about $t,z$. Hence
$\mathcal P(H_\kappa)$ has such an injection too. All the outputs
are hereditarily wellorderable.

There is a further absoluteness consequence. In every $\Psi$-model,
$$
 \mathcal P(H_\kappa)^V=\mathcal P(H_\kappa)^{L(R)},\qquad
                  H_\theta^V=H_\theta^{L(R)}.
$$
To see this, $\Psi$ is projective and hence holds in $L(R)$.
The same reals yield the same $\nu$ and the same $D$-diagrams,
including their transitive collapses. The clock sequence has the
same values by projectivity of its certificates, their uniqueness
and absoluteness of the represented diagrams. In particular
$\kappa=\sup_j\lambda_j$ is the same, and so are $H_\kappa$, each
$K_j$ and $X_j$, and $\theta=(\kappa^+)^L$. All the finite-stage
chart evaluations agree, since they use satisfaction in common
relative levels at fixed ordinals, the same tuples and the same
incidence tests.

For any sequence of elements of $H_\kappa$ in $V$, its cutoff and
sequence of pairs belong to a single $L[z]\subseteq L(R)$. Invert
that data in $L(R)$ one entry at a time. Each individual preimage
already belongs to the common $X_j$ in question, and the inverse
is unique on the image by the chart argument. Thus the whole input
sequence belongs to $L(R)$ by Replacement. In particular a subset
of $H_\kappa$ is recovered in $L(R)$ by taking the union of its
sequence of intersections with the displayed levels. The second
equality now follows by collapsing wellfounded extensional diagrams
on subsets of $\kappa$. This also proves that any two such universes
with the same ordinals and reals agree through this segment.

No capture of *all* sets of ordinals by finite stages was used here.
That is a theorem of the actual forcing construction. Belonging to
$L(R)$ as just proved is weaker than belonging to some particular
finite anonymous stage.

## 6. Wellorderable families of countable sets

The following sharper distinction uses only the projective transfer
assertions. The family below need not itself belong to $L(R)$.

**Theorem.** In $\mathrm{ZF}+\Psi$, for every ordinal $\tau$ and
family $(A_\xi:\xi<\tau)$ of countable sets of members of $L(R)$,
the union is wellorderable. Consequently every such family of
nonempty countable sets has a choice function and simultaneous
enumerations. The statement applies in particular to countable
sets of arbitrary elements of $H_\theta$.

**Proof.** First let each $A_\xi\subseteq H_\kappa$. For each
$a\in\bigcup_\xi A_\xi$ start at the first $d(a)$ with $a\in X_{d(a)}$
and follow the canonical descent of the manuscript until reaching
zero or a first intersecting label. At a positive halt $j$ the
intersecting label $y(a)$ has a canonically associated injection
$g_j(y(a)):\lambda_j\to\nu$.

Fix any occurring positive halt $j$. Take the least $\xi$ contributing
one. For the nonempty countable set $F$ of elements of this $A_\xi$
which halt at $j$, put
$$
          h(\eta)=\sup_{a\in F}g_j(y(a))(\eta)
                                     \qquad(\eta<\lambda_j).
$$
By regularity and countability $h(\eta)<\nu$. For each $\alpha<\nu$
the set of $\eta$ with $h(\eta)\le\alpha$ is countable, since it
is contained in the inverse image of $\alpha+1$ under any one of
the indicated injections. Pair $h(\eta)$ with the position of
$\eta$ in its fiber. This yields an injection $\lambda_j\to\nu$
uniformly in $j$ and the original family. No choice of an injection
from each countable set is involved.

If the occurring positive halts were unbounded in $\omega$, the
resulting injections would combine into $\kappa\hookrightarrow\nu$.
For each $\eta<\kappa$ use the first occurring $j$ with
$\eta<\lambda_j$ and tag the corresponding value by $j$. Thus
all halts are bounded by a fixed $m$. The map taking $a$ to the
pair of $d(a)$ and its label at cutoff $m$, retaining $a$ if
$d(a)\le m$, now injects the union into $X_m$, hence into
$\kappa$. This proves the first case.

Next let $A_\xi\subseteq H_\kappa^\omega$. For each $(\xi,n)$
take the countable set of $n$th coordinates of members of
$A_\xi$. The preceding case supplies **one** injection into
$\kappa$ for the union of all these coordinate sets, since the
pairs $(\xi,n)$ are wellorderable. We may therefore replace the
original sets by countable sets $S_\xi\subseteq\kappa^\omega$.
For one such set $S$ put $C_S=\bigcup_{s\in S}\operatorname{ran}(s)$.
It is countable using an enumeration of this single $S$. Its order
type is below $\nu$. The first constructible code of that order
type and the increasing bijection onto $C_S$ give a canonical
injection $C_S\to\omega$. Thus each $s\in S$ has a real code
injective on $S$, uniformly from $S$ itself. The countable sets
of real codes obtained from the $S_\xi$ have wellorderable union
by the first case. Order each original point by its first index
of occurrence and then by its real code at that index. This
wellorders their union.

This proves the assertion also for countable sets of elements of
$\mathcal P(R)$, since $\mathcal P(R)$ injects into $H_\kappa^\omega$
by §4. Finally every element $x$ of $L(R)$ is definable there from
ordinals and a real. Use rank-segment satisfaction and the canonical
wellordering of such definition codes to take the first code $e_x$
that works with some real. Let $U_x$ be the set of all reals for
which this code gives $x$ uniquely. The map
$$
                      x\longmapsto (e_x,U_x)
$$
is injective, with $e_x$ in a wellorderable class of finite ordinal
codes and $U_x\in\mathcal P(R)$. For the family in the theorem the
sets $\{U_x:x\in A_\xi\}$ are countable. Their union is wellorderable
by the preceding case, and the used ordinal codes form a wellorderable
set. This proves the claim.

Choosing the first element of each nonempty set in a common
wellordering gives a choice function. For simultaneous enumerations
use the first constructible codes of the countable order types of
the induced wellorderings, with repetitions on finite nonempty sets.
The final assertion follows from §5. $\square$

In particular every countable union of countable sets of reals
is countable. The same applies to countable sets of arbitrary
$L(R)$-objects. A serial relation on a set of such objects with
countable successor sets admits a dependent sequence starting at
any prescribed point. Indeed the points reachable in $n$ steps
are countable by induction, and their union is countable. Use one
wellordering of the union to choose successive points.

In the constructed model $V^*=L(\mathbf Z)$ we have $V^*=L(R)$,
since the stage sequence is definable from the real structure and
the reals exhaust the finite stages. Thus in that model the theorem
applies to **all** wellorderable families of countable sets.
In arbitrary models of $\Psi$ the unrestricted conclusion holds
internally in $L(R)$, which itself satisfies $\Psi$. The argument
does not claim it for ambient sets outside $L(R)$.

## 7. Sharp failure one cardinal higher

In every $\Psi$-model, the row sets $Z_j$, $j\ge1$, are nonempty
wellorderable sets of size at most $\nu$. Their membership predicate
is uniformly lightface $\Delta^1_3$ under the clock presentation.
For membership, exhibit a certificate for $K_j$ including a witness
of membership. For nonmembership exhibit such a certificate
including the negative test. These are existential $\Pi^1_2$
certificates. Existence and uniqueness of the decoded base give
complementary definitions. For a supplied certificate the membership
test can equally be checked against its designated set node by the
universal real comparison tables. In particular no simultaneous
sequence of certificates is implicit here.

There is **no** infinite $J\subseteq\omega\setminus\{0\}$ with a
family $(F_j:j\in J)$ of nonempty countable sets satisfying
$F_j\subseteq Z_j$. Each $z\in Z_j$ has a first component $c$
canonically giving $f_c:\nu\twoheadrightarrow\lambda_j$. Take
least preimages to obtain injections $\lambda_j\to\nu$. For
each $F_j$ the supremum and fiber calculation of §6 gives one
canonical such injection. The injections over $J$ would combine
to inject $\kappa$ into $\nu$. This proves the assertion. In
particular only finitely many $Z_j$ are countable, since otherwise
we could use those $Z_j$ themselves for $F_j$.

If an exact cardinality $\nu$ at *every* index is desired, replace
$Z_j$ by $Z_j\times R^L$ using recursive pairing. Membership is
still uniformly $\Delta^1_3$ in the model, each of these sets has
cardinality exactly $\nu$, and projection of a purported countable
subselection contradicts the preceding paragraph.

There is also a uniformly lightface $\Pi^1_2$ family of nonempty
sections with no infinite partial choice of nonempty countable
subsets if one drops the size bound. Use the sets of certificates
for $K_j$. Every certificate yields an injection
$\lambda_j\to\nu$ via the wellorder in its clock block, without
choosing a tuple from $Z_j$. Apply the same argument. Thus even
strong choice for countable sets is compatible here with a sharp
failure for the next wellorderable cardinality.

For the original unrestricted-complexity $\Phi$ the abstract
cardinal and countable-set arguments still apply. The stated
low pointclasses for the failures use the additional clock
presentation of $\Psi$.

## 8. Where ambient countable choice can fail

**Theorem.** In every $\Psi$-model, every wellorderable family of
countable sets whose elements are arbitrary subsets of $L(R)$ has
wellorderable union. In particular the elements may be sets of
ordinals of unbounded size, or arbitrary members of $\mathcal P^2(R)$.

**Proof.** Use the ordinal codes from the end of §6 as an ordered
index class for maps $f_e:R\to L(R)$. On input $r$, return the
unique output of the corresponding definition over $L(R)$ using
$r$, with default $\varnothing$. These are uniform definable maps
using satisfaction for set structures. Every object of $L(R)$ is
in the range of some $f_e$.

For one countable set $\sigma$ of subsets of $L(R)$, let $C_\sigma$
be the set of the least indices $e$ with
$$
                   f_e^{-1}[x]\ne f_e^{-1}[y]
$$
as $x,y$ range over distinct members of $\sigma$. This set is
countable, and its increasing enumeration and the first constructible
real coding its order type give a canonical injection
$i_\sigma:C_\sigma\to\omega$. The code
$$
          \bigcup_{e\in C_\sigma}
                 \{i_\sigma(e)\}\times f_e^{-1}[x]
$$
is a subset of $\omega\times R$, hence can be identified with a
subset of $R$. This assignment is injective on $\sigma$. For a
wellorderable family of such sets, the union of their sets of codes
is wellorderable by §6. Order the original elements by first index
of occurrence and then by their codes there. This proves the
theorem. $\square$

For sets of ordinals alone, it suffices to use the countable set
$\{\min(x\triangle y):x\ne y\in\sigma\}$ of first disagreements and
code the traces on it by reals. There is a sharp distinction at the
next power set.

**Proposition.** Relative to consistency of $\mathrm{ZF}$ there is
a model of $\mathrm{ZF}+\Psi+\mathsf U_4$ with a countable sequence
of pairs of elements of $\mathcal P^2(\theta)\cap H_{\theta^+}$
having no choice function on any infinite set of indices. The same
failure holds for pairs of elements of $\mathcal P^3(R)$.
In contrast the original
model $V^*=L(R)$ satisfies $\Psi$ and the conclusion of §6 without
a restriction on the members of the countable sets.

**Proof.** Start in $V^*$, where $\Theta=\theta$, and write
$H=\mathrm{HOD}^{V^*}$. Apply the upper-bound forcing of the manuscript
with its set of columns reindexed in $H$ by
$$
                  I=\theta\ \sqcup\ (\omega\times 2).
$$
Write $g_i\subseteq\theta$ for the resulting columns and put
$$
\begin{aligned}
  a_i&=\{g_i\triangle d:d\in H,\ d\subseteq\theta\text{ bounded}\},\\
  A&=\{a_i:i\text{ in the first block}\},\\
  P_n&=\{a_{(n,0)},a_{(n,1)}\},\qquad \vec P=(P_n:n<\omega).
\end{aligned}
$$
Distinct columns disagree unboundedly, so the classes $a_i$ are
pairwise distinct. Work in $W=L(R,A,\vec P)$. The forcing and the
inner model leave the reals unchanged by the distributivity lemma
of the manuscript. Thus $W\models\Psi$, and its $\theta$ is the
same ordinal by §§1–2.

Every member of $W$ is definable there from the displayed bases,
ordinals, ground parameters and finitely many of the classes or
translated columns. The remaining transitive-base parameters,
including the individual pairs, are definable from the indicated
data. Hence there is a finite set of indices sufficient for any
one such definition.

For a subset of $A$ take such a definition. Two indices outside
its support in the first block cannot receive opposite answers.
Otherwise a condition forces opposite answers. Exchange these
columns and correct any conflicts on the overlap of the transformed
condition and the original by translating bits in the two columns.
These translations are bounded sets belonging to $H$ since the
condition has $H$-size below $\theta$. The resulting automorphism
preserves the names of the bases up to forced equality, fixes the
given parameters, exchanges the two class names and yields two
compatible conditions, a contradiction. Therefore $A$ is amorphous
in $W$. Push its cofinite ultrafilter along
$$
                 A\subseteq\mathcal P^2(\theta)
                     \hookrightarrow \mathcal P^3(R),
$$
using $\theta\hookrightarrow\mathcal P(R)$ from §4. This gives
$\mathsf U_4$ in $W$.

If a partial choice function for $\vec P$ with infinite domain
belonged to $W$, take a finite support for its definition. Pick
one index $n$ in its domain with neither $(n,0)$ nor $(n,1)$
in that support. A condition forces one of the two possible
values at $n$. The same exchange and correction on this pair
preserves the entire ordered sequence of pairs and the defining
parameters while forcing the other value compatibly. This is
impossible.

Finally, the bounded subsets of $\theta$ in $H$ inject into
$\theta\times\mathcal P(\kappa)^H$. Use the first constructible
injection of each $\beta<\theta$ into $\kappa$, available since
$\theta=(\kappa^+)^L$, and tag by the least bound. The second
factor is wellorderable and has size at most $\theta$ in $V^*$
by §4. This bound persists in $W$ since $V^*=L(R)\subseteq W$.
Each $a_i$ therefore has size at most $\theta$ in $W$, by taking
one representative $g_i\in a_i$ for that individual class. The
transitive closure has the same upper bound, as every member
of $a_i$ is a subset of $\theta$. Thus $a_i\in H_{\theta^+}$.
The injection used for $A$ also carries the sequence of pairs to
pairs of elements of $\mathcal P^3(R)$. $\square$

The distinction is visible even for models having the same
ordinals and reals. One cannot promote the unconditional result
of §6 to unrestricted ambient countable choice for pairs by a
projective assertion true of these reals.

## 9. Exact cardinal comparisons and hereditary wellorderability

There are equalities
$$
         |H_\theta|=|\mathcal P(R)|=|\mathcal P(H_\kappa)|
                    =|H_\kappa^\omega|.
$$
For each domain $X$ in this display, take the uniform surjection
$F:R\times\theta\to X$ of §4. To each $x\in X$ assign the least
$\eta$ with $x\in F[R\times\{\eta\}]$, together with the nonempty
set of $r$ with $F(r,\eta)=x$. This gives
$$
                 X\hookrightarrow\theta\times\mathcal P(R)
                              \hookrightarrow\mathcal P(R),
$$
using §4 and disjoint tags. The reverse injections follow from
§§4–5. In particular the proof does not need to choose one function
enumerating each of countably many pieces.

The first strict inequality below follows by Cantor's theorem, and
the remaining strict inequality follows from the failure of the
orientation principle.
$$
       |R|<|\mathcal P(R)|,\qquad
       |\kappa^\omega|\ \le\ |\mathcal P(\kappa)|\
                                      <\ |\mathcal P(R)|.
$$
Indeed the graph coding gives the first weak inequality, and
pullback under a surjection $R\to\kappa$ gives the last injection.
A family of subsets of any ordinal is linearly orderable by first
disagreement. But even $[R]^\omega$ cannot be linearly ordered,
since comparing $[x]_{E_0}$ with $[\omega\setminus x]_{E_0}$ would
give an orientation. The two classes are distinct countably
infinite sets.

Write $\mathrm{HWO}$ for the class of sets with wellorderable
transitive closure. The injection from the end of §6 followed
by the injection of §5 gives a parameter-free definable class
injection
$$
                            L(R)\hookrightarrow\mathrm{HWO}.
$$
Finite ordinal definition data are hereditarily wellorderable,
and the other component belongs to $H_\theta$. In contrast, even
the set $[R]^\omega\subseteq H_{\omega_1}$ does not inject into any
$\mathcal P(\alpha)$.

In particular the model $V^*=L(R)$ has a definable class injection
$V\hookrightarrow\mathrm{HWO}$, and the first injective Kinna–Wagner
principle fails there. Every set $X$ nevertheless injects into
$\mathcal P^2(\alpha)$ for some ordinal $\alpha$, by the pair
$(e_x,U_x)$ of §6, tagging the ordinal code separately from the
reals. Moreover every nonempty $X$ is a surjective image of
$\alpha\times R$ for some $\alpha$, by evaluating all the indicated
definitions with a fixed default in $X$. This verifies the first
surjective Kinna–Wagner principle too, since $\alpha\times R$
injects into $\mathcal P(\alpha+\omega)$ after increasing $\alpha$
if necessary.

## 10. Ultrafilters on arbitrary wellorderable unions

The ordinal argument can be extended beyond the cardinals computed
above.

**Lemma.** If $\omega_1=\omega_1^L$ then there is no countably
complete free ultrafilter on an ordinal.

**Proof.** Suppose $U$ is such an ultrafilter on $\gamma$.
Take its trace $D$ on $\mathcal P(\gamma)^L$, and code that
trace by a set of ordinals $S$ via the constructible wellordering.
Work in the choice model $L[S]$. The trace is an ultrafilter
on the constructible algebra, and every countable sequence of
members of $D$ in this model has nonempty intersection. Indeed
the same sequence is present in the ambient universe, and the
intersection is a subset of the ordinal $\gamma$ computed identically.

Form the ultrapower of $L$ by $D$ using the functions of $L$.
The constructible wellordering supplies the witnesses for Łoś's
theorem. The ultrapower is set-like, since representatives below
a fixed $[f]$ can be taken in a single constructible rank by
replacing their values outside the relevant large set. It is
wellfounded, since a descending sequence of representatives in
$L[S]$ would yield a descending membership chain on a common
index by countable intersection. Its collapse has all ordinals
and satisfies $V=L$, hence is $L$. The resulting embedding
$j:L\to L$ is nontrivial, since the class of the identity belongs
to $j(\gamma)$ and differs from all constant classes indexed below
$\gamma$. By Kunen's theorem $0^\#$ exists in $L[S]$, contradicting
$\omega_1^{L[S]}=\omega_1^L$. See Jech,
[*Set Theory*, Chapter 18, Theorem 18.20 and Corollary 18.3](https://fa.ewi.tudelft.nl/~hart/onderwijs/set_theory/Jech/18-large_cardinals_and_L.pdf#page=13).
$\square$

**Theorem.** Suppose $\omega_1=\omega_1^L$ and there is no free
ultrafilter on $\omega$. Let $X$ be the union of an ordinal-indexed
family of wellorderable sets. Then every ultrafilter on $X$, and
every ultrafilter on $\mathcal P(X)$, is principal.

**Proof.** Every ultrafilter is countably complete since otherwise
the first failed test in a countable sequence yields a free
pushforward onto $\omega$. Let $X=\bigcup_{\xi<\gamma}X_\xi$ be
as stated. For an ultrafilter on $X$ push forward by first index
of occurrence. The lemma gives concentration on a single piece.
Choosing one wellordering of this piece and applying the lemma
again gives principality.

For an ultrafilter $U$ on $\mathcal P(X)$ put
$$
           Y=\{x\in X:\{B\subseteq X:x\in B\}\in U\}.
$$
If $U$ were free, almost every $B$ would differ from $Y$. Send
such a $B$ to the first index $\xi$ with
$(B\triangle Y)\cap X_\xi\ne\varnothing$. By the lemma a single
index works almost everywhere. Choosing a wellordering at this
one index, send $B$ to the least witness of disagreement in that
wellordering. A fixed witness occurs only on a null set by the
definition of $Y$, contradicting the first part. Maps can be
extended by arbitrary defaults on the null exceptional sets.
$\square$

In any $\Psi$-model, for every $X\subseteq L(R)$ the conclusion
applies to $X$ and $\mathcal P(X)$. The injection from §6 puts $X$
inside a product of a wellorderable set with $\mathcal P(R)$,
which is a countable union of wellorderable sets. The same reasoning
applies to any $X$ admitting a surjection $\alpha\times R\to X$,
by the first-slice argument in §9 with $\alpha$ replacing $\theta$.
In the original model $V^*=L(R)$ there are therefore **no free
ultrafilters on any set**. In §8's model with the very same reals
the first free ultrafilter among the specified finite ranks occurs
at rank $\omega+4$.

## 11. The upper model can retain choice for countable sets

The block of pairs in §8 matters. Omitting it gives the following
stronger compatibility result.

**Theorem.** Relative to consistency of $\mathrm{ZF}$ there is a model
of $\mathrm{ZF}+\Psi+\mathsf U_4$ in which the union of every
wellorderable family of countable sets is wellorderable. In
particular the unrestricted ambient assertion of §6 holds in this
model, and the model contains an amorphous set.

**Proof.** Work over $V^*=L(R)$ with $H=\mathrm{HOD}^{V^*}$ and
$\mathbb P=\operatorname{Add}(\theta,\theta)^H$ as in the
upper-bound theorem. Use only the single block of $\theta$ columns,
and put $W=L(R,A)$ in the generic extension. Then $W\models
\Psi+\mathsf U_4$, the reals are unchanged and $A$ is amorphous
in $W$.

Every object of $W$ has a description over $W$ using $R,A$,
ordinals, ground parameters and a finite tuple of columns $g_i$.
A particular class $a_i$ can be recovered as the unique class in
$A$ containing $g_i$, and a translated column uses in addition its
ground translation. Descriptions can use set-level satisfaction
and a unique output. Consequently their translations under
permutations of the columns and bounded ground flips are simply
the same descriptions on the transformed columns. Throughout,
a flip means translation by a bounded subset of $\theta$ in $H$,
and the automorphisms used belong to the ground. A condition $p$
has column support of $H$-size less than $\theta$.

Let $(X_\xi:\xi<\tau)$ in $W$ be a family of countable sets and
fix a finite set $s$ of indices for a description of the whole
family. We will show that every member of the union has a
description using just the columns in $s$, with arbitrary ground
parameters still allowed.

Fix one nonempty $X_\xi$ and describe an enumeration in $W$ with
additional finite support $t$ disjoint from $s$. A condition
$p$ of the generic forces that this description enumerates the
set at $\xi$ in the given family. There is a second such
enumeration whose additional support $t'$ is disjoint from $t$.
Indeed below $p$ the conditions extending some $\pi p$ are dense,
where $\pi$ fixes $s$ pointwise and moves
$(\operatorname{supp}(p)\cup t)\setminus s$ off itself. Given
$q\le p$, choose such a permutation moving this set also off the
support of $q$ and off $s$. This is possible in $H$, and then
$q$ and $\pi p$ agree on the common columns $s$. The generic meets
this dense requirement. Since the family's description is unchanged,
the transformed description supplies the second enumeration.

Each $x\in X_\xi$ now has two descriptions $u,v$ using supports
$s\cup t$ and $s\cup t'$ by taking appropriate entries of the
enumerations. Let $r$ in the generic force that these descriptions
are defined and have equal values. Write $B=s\cup t$ and
$r_0=r\restriction B$, restricting to the displayed columns.
For any automorphism $\pi$ fixing $s$ pointwise without flips
there, we claim that
$$
                 q\le r_0,\pi r_0\quad\Longrightarrow\quad
                        q\Vdash u=\pi u .
$$
In this formula equality includes existence and uniqueness of the
outputs. It may be read directly as a formula about the two
definitions, without choosing names for arbitrary objects in ZF.

To prove the claim put $D=B\cup t'\cup\operatorname{supp}(r)$.
Send $D\setminus B$ injectively to fresh columns disjoint from
$D,\pi[D]$ and the support of $q$. Use the same movement there
and no flips there for two automorphisms $e,e'$. On $B$ use the
identity for $e$ and the action of $\pi$ for $e'$. These prescriptions
extend to automorphisms in $H$ since the indicated sets are
$H$-small. The conditions $q,er,e'r$ have a common extension.
On the fresh columns the latter two agree, and all other
requirements are already in $q$. This common extension forces
$$
                    u=eu=ev=e'v=e'u=\pi u .
$$
The middle equality holds since $e,e'$ agree on $s\cup t'$.
Applying this argument to every strengthening of $q$ proves the
claim by density.

Finally, inside $W$ let the columns of $t$ in the description $u$
vary over tuples of representatives from pairwise distinct members
of $A$ outside the classes at $s$. Keep the columns in $s$ fixed.
Require that the resulting tuple obey the bits of $r_0$, in the
original coordinate order. The actual tuple qualifies. Every
qualifying tuple is produced by a ground permutation and finitely
many bounded ground flips fixing $s$. Indeed each representative
belongs to a unique class and differs from its original column by
such a flip. The finite data belong to $H$. For the corresponding
$\pi$, both $r_0$ and $\pi r_0$ belong to the generic, since
agreement with all the bits of a ground condition suffices for
membership. To see the last assertion, the conditions extending
that condition or incompatible with it are dense, and disagreement
on a common bit is the only possible incompatibility. By the claim
the resulting description always gives $x$. This singleton test
is a description of $x$ in $W$ with only the columns in $s$ and
the additional ground condition $r_0$.

No simultaneous choice of these descriptions has been made.
Every ground parameter lies in $L(R)^W=V^*$ and thus can itself
be specified from ordinals and one real. Fixing $A$ and the
columns at $s$ as common parameters, the least-definition argument
in §6 therefore injects the entire union into
$\alpha\times\mathcal P(R)$ for some ordinal $\alpha$.

For each $X_\xi$, the set of second coordinates of the images of
its members is countable. These sets are indexed by $\tau$ and
consist of subsets of $R$, hence of members of $L(R)$ by §5.
Their union is wellorderable by §6 within $W$. The product with
$\alpha$ is wellorderable, proving the theorem. $\square$

The proof of the common-support assertion used only individual
wellorderability of the $X_\xi$, since an ordinal-indexed listing
could replace each enumeration. Countability was needed in the
last paragraph. The failure for $\nu$-sized sets in §7 persists
in this same model.



