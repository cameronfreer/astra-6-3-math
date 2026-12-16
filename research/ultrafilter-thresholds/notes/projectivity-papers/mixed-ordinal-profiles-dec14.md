# Capturing ordinal profiles in the mixed model

We strengthen [the specialization note](mixed-specialization-dec14.md)
without changing the real quantifier prefix. Put $\nu=\omega_1$,
$\kappa=\nu^+$ and use $H_\kappa$ for sets whose transitive
closure including the set itself injects into $\nu$.

**Proposition.** The static projective predicate of that
note can be strengthened, consistently with dependent choice
and no nice set, so that every model of those conditions
satisfies all of the following.

1. There is a fixed cofinal sequence of length $\nu$ in
   $\kappa$. Every wellorderable family $\mathcal A$ of subsets
   of $\kappa$ has **one** set of ordinals $z\in H_\kappa$
   such that every proper initial segment of every member
   belongs to $L_\kappa[z]$.
2. $\mathcal P(\kappa)$ is a wellordered union of wellorderable
   sets. The pieces can be taken of size $\le\nu$.
3. There is no free ultrafilter on
   $\mathcal P(\mathcal P(\kappa))$.

These statements concern ordinal profiles. They do not
give the corresponding capture for arbitrary subsets of
the reals.

## 1. The clause

For $t\in [\kappa]^{\le\omega}\cap L$ let
$\operatorname{tr}_t(a)$ code $a\cap t$ by its bits on
the increasing enumeration of $t$, using the first constructible
code of its countable order type.

Use the projective interpretation of $H_\kappa$ by the
surjection onto $\mathcal P(\nu)$ from the preceding note.
A rooted wellfounded extensional diagram on a subset of
$\nu$ represents its collapse at the root. Wellfoundedness
is tested by the absence of descending sequences, with
the ordinal indices coded by constructible reals. Isomorphisms
are further diagram codes. A verification including the
level tests is in
[the projective transfer](anonymous-paper/anonymous-transfer.tex).
In particular $L\cap H_\kappa=L_\kappa$ and for $z\in H_\kappa$
a set of ordinals the analogous test gives $L_\kappa[z]$.
Countability in $L$ of a constructible $t\in H_\kappa$ is
tested by a constructible enumeration. The tests are first
used syntactically and justified by the preceding surjectivity
argument, which itself does not require them.

Include in the predicate a table of ordinal presentations
$(\chi_i:i<\nu)$ cofinal in the interpreted ordinals.
It suffices to give the nonempty classes of diagram codes
for each $i$, verifying equality of their represented ordinals.
Include the clause
$$
 \forall i<\nu\ \exists z\in H_\kappa\ (z\subseteq\mathrm{Ord})\
 \forall \alpha<\kappa\ \forall a\subseteq\alpha\quad
 \left[
   (\forall t\in[\alpha]^{\le\omega}\cap L)\
        \operatorname{tr}_t(a)\in R_i
       \quad\Longrightarrow\quad a\in L_\kappa[z]
 \right].                                                        \tag{4}
$$
This is projective. All $a\subseteq\alpha$ for
$\alpha<\kappa$ have diagrams. The conclusion uses
ordinary set-sized relative levels with ordinal indices
below $\kappa$.

For wellorderable $\mathcal A\subseteq\mathcal P(\kappa)$
the family of traces is wellorderable. Use a wellordering
of $\mathcal A$ and the constructible order of the $t$'s,
then the first occurrence of each real. Hence by the
earlier static predicate all those reals are in one $R_i$.
Applying (4) simultaneously to all proper initial segments
proves the first conclusion.

## 2. Verification in the mixed model

At main row $i$ choose in $L$ a regular $\chi_i>\nu$
larger than the size of the preceding two-part
forcing $P_i*S_i$ and all previous $\chi_j$. Use a fixed
set-sized presentation in this count. At the even component
include in each collapse column an independent countably
closed collapse from $\nu$ onto $\chi_i$, again by countable
partial functions. Record its prewellordering of $\nu$
at the corresponding Cohen marker modulo finite changes
and complementation. No element of the mixed argument
uses a bound on the number of possible values of an even
entry. Column factorization still holds, the new coordinate
moves with its column, and the Cohen part remains
independent of all preceding even entries.

Let $\kappa_*=\sup_{i<\nu}\chi_i$. In the resulting
$N=L(R,C)$ each $\chi_i$ has size at most $\nu$, so
$\kappa_*\le\kappa^N$. Conversely a surjection of $\nu$
onto $\kappa_*$ in $N$ would give a prewellordering of
$\nu$ of length $\kappa_*$. Its ordinal pairing code is
a subset of $\nu$, hence belongs to some $W_j$, since
each decoded list value belongs to a bounded stage.
The wellorder type computed there agrees with the actual
one and $\nu$ is unchanged. This would collapse $\chi_j$
in $W_j$, impossible by the choice of $\chi_j$. Thus
$\kappa^N=\kappa_*$. The extra presentation table can be
given by comparing diagram codes with the marked
prewellorderings, using just the invariant data.

Each $W_j$ has the form $L[z_j]$ where $z_j$ is a set of
ordinals bounded by $\chi_j$. Code the two generic filters
using the ground presentation. This code belongs to $N$:
the extra collapse produces a coding of $z_j$ and of the
corresponding order by one subset of $\nu$ in $W_{j+1}$,
and the later lists include all such subsets. Thus
$z_j\in H_\kappa^N$.

Every countable sequence of ordinals in $W_j$ is covered
in range by a countable set in $L$. The main reading
lemma gives this for $M_j$, and ccc gives a countable
cover in $M_j$ of any countable set in its $S_j$-extension.
The two covers compose.

We need a variant of Section 2 of the preceding note.
Over $W_{i+1}$ **no later stage adds a subset of an old
ordinal $\alpha$ all of whose constructible countable
traces are in $R_i$**. To see this take $M=M_{i+1}$,
$S=S_{i+1}$ and $X=R_i$ in that proof, using the
factorization by a countably closed $E$ and a Cohen
product for the remaining main forcing. The splitting
calculation for two $E$-conditions works as written
with a distinguishing ordinal $\xi<\alpha$. At each
split gather the countable set of distinguishing
coordinates supplied by its maximal antichain of
$S$-conditions. Collect these over the countably many
splits of the binary tree. This countable set in $M$
lies inside a countable $t\subseteq\alpha$ in $L$.

During the construction decide old $S$-names for the
bits on the countably many coordinates already used
at a given finite level. On the set of used coordinates
in $M$ take the continuous injection supplied by the
splitting construction. Every path from $M$ gives the
restriction of some member of $R_i$ to those coordinates.
The bookkeeping set need not be in the earlier model,
but the continuous map and the bookkeeping set together
have real codes in $M[S]$ after using the constructible
enumeration of $t$. They omit a common fresh Cohen column
of row $i$. At that column's real the output is determined
by an element of $R_i$ and the bookkeeping set, both
available in the model omitting this column. The inverse
of the continuous injection reconstructs the omitted
column there, a contradiction.

For the final Cohen product in the factorization use the
square argument again. Below a condition forcing a new
subset of $\alpha$, take a countable maximal antichain
of pairs forcing that the two values differ at a given
coordinate. The set of coordinates is covered by a
constructible countable $t$ since the closed forcing
adds no countable sequences and $S$ is ccc. A single
condition deciding the old trace on $t$ contradicts
the antichain by taking its diagonal pair.

Finally every $a\subseteq\alpha<\kappa$ belonging to $N$
belongs to some $W_j$. Its diagram code is a subset of
$\nu$ captured by the lists and the collapse is absolute.
If the premise of (4) holds, the variant just proved
puts $a$ in $W_{i+1}$. The relative level test now puts
$a$ in $L_\kappa[z_{i+1}]$. This proves (4).

## 3. The wellordered cover

Every member of $L_\kappa[z]$ has an ordinal code
$<\kappa$ read uniformly from $z$. Use its level and
finite definition tree with ordinal data, coded by
ordinal pairing closed below any infinite initial ordinal.
Thus every $a\subseteq\kappa$ admits codes of all
$a\cap\chi_i$ from one such $z$ and a sequence in
$\kappa^\nu$, using the first code for each initial segment.
Take a real $y$ coding $z$ by the fixed surjection and
diagram interpretation. The pair $(y,f)$ recovers $a$
without further choices.

For clarity, $\kappa^\nu$ is a wellordered union of
wellorderable sets of size at most $\nu$. For $f$ work in
$L[f]$ using the ordinal code of the graph. Since
$\omega_1^{L[f]}=\omega_1^L$, there is no $0^\#$. Jensen
covering applied to the union of $\nu$ with the range
gives a constructible $D\subseteq\kappa$ containing the
range with $L[f]$-cardinality at most $\nu$. Use the
references in [the real-case proof](finite-thresholds/real-case.tex).
The order type of $D$ is below $\kappa$. Code the order
of $D$ on a subset of $\nu$ and the index of each $f(i)$
in that order by one subset of $\nu$. This is possible
using any one injection of $D$ into $\nu$. By the static
predicate the code is decoded by a real $u$ in some $R_j$.
For fixed $D,j$, all such sequences are a definable image
of a subset of $R_j$, hence wellorderable of size $\le\nu$.
Index the pieces by the constructible ordering of possible
$D$ and by $j$.

Combining with the possible levels of $y$ proves the
second conclusion since products of finitely many
individually wellorderable sets of size $\le\nu$ have
the same bound. Without a nice set all ultrafilters are
countably complete, and $\omega_1^L=\omega_1$ precludes
a countably complete free ultrafilter on any ordinal,
as proved in [the cardinal argument](anonymous-cardinals-dec14.md).
For an ultrafilter on $\mathcal P(\mathcal P(\kappa))$
take its pointwise limit and the first piece of the
cover meeting the disagreement from that limit.
On one fixed such piece use any one wellordering and
the first differing point. The two ordinal pushforwards
must be principal, so disagreement on a large set is
impossible. This proves the third conclusion.
