# A countable tower with a free ultrafilter and no choice of generators

Research note, 14 December 2026

Here is a limit calculation for the construction of
[synchronized block choices](synchronized-matet-dec14.md). It shows
that compatibility of many neutral levels with one common active
level is a serious obstacle to the proposed lower bound.

**Theorem.** There is a forcing extension of \(L\) with an inner
model \(W\models\mathsf{ZF}\) and a sequence \((C_i:i<\omega)\)
in \(W\) of single \(E_0\)-classes of reals having the following
properties.

1. There is no simultaneous choice of members of the \(C_i\)'s.
2. In the full extension fix the generic representatives \(X_i\in C_i\).
   The reals of \(W\) are precisely
   \[
             \bigcup_{d<\omega}\bigl(\mathbb R\cap
                       L[X_0,\ldots,X_{d-1}]\bigr).
   \]
   These layers are strictly increasing and individually wellorderable
   in \(W\). Any wellorderable set of reals in \(W\) is contained in
   one layer.
3. The ordinal \(\omega_1^L\) remains the first uncountable ordinal.
4. In \(W\) there is a free ultrafilter on \(\omega\), definable from
   \((C_i:i<\omega)\) and just \(X_0\).

Thus separating the real degrees and avoiding independent insertions
does not by itself yield a projective obstruction to an ultrafilter.
The statement makes no projective definability assertion about the
sequence of classes.

## 1. The countable forcing

A stem is a finitely supported sequence of finite subsets of
\(\omega\). At slot \(i\) the options are vectors \(A_i^j\),
\(0\le j\le i\), again of finite support with finite coordinates.
The least nonempty coordinate of \(A_i^j\) is \(j\), and
\[
                        |A_i^0(0)|\equiv1\pmod {i!}.
\]
The unions of the integer supports of the slots are strictly
increasing and above the integer support of the stem. A selection
at a slot is one option or a skip. Words are finite nonempty
selections and their level is the least selected option index.
They are evaluated by taking componentwise unions. A strengthening
can add an arbitrary finite selection to the stem. Its new slot
\(i\) uses one old word of each level \(0\le j\le i\), giving the
corresponding new options, with the cardinality congruence at \(i\).
All indices used in one slot precede those of the next, and follow
the extension of the stem. The order is transitive. The identity
refinement is allowed. A common tail can be used with any earlier
stem. Exchanging stems identifies the extensions and changes only
finitely many coordinates of the generic by finite changes.

Write \(X_i\) for the union of the \(i\)-th stem coordinates in
the generic and \(C_i=[X_i]_{E_0}\). Every \(X_i\) is infinite
by density. Put \(\mathcal C=(C_i:i<\omega)\) and
\(W=L(\mathcal C)\), starting the hierarchy with the transitive
closure of \(\{\mathcal C\}\). We use the usual ZF construction
of this inner model. Any one element is definable in the full
extension from \(\mathcal C\), ordinals and finitely many \(X_i\)'s,
since every point of a class is a finite change of its generic
representative. This follows by induction on the hierarchy using
only finitely many parameters at each definition.

## 2. Pure decisions and properness

**Lemma 1.** Every sentence has a pure decision below any condition.
For every dense open set \(D\) there is a pure extension below
which a countable subset of \(D\) is predense.

**Proof.** The finite-decision fusion in Section 2 of the
[two-level argument](synchronized-matet-dec14.md) applies at each
finite step. At a retained slot \(i\) keep only the options up to
level \(i\) from a sufficiently late chosen old slot. In particular
every finite earlier selection has a cone on the remaining tail.
When deleting a finite initial segment from a tail of growing
arities one must allow the unneeded options to be dropped.
Equivalently all tail calculations can be performed with the
original indices still attached. The precise reindexing convention
and its use in this argument are given below.

The new combinatorial issue is to arrange stability under options
of every positive level. On the space of tail ultrafilters on
words use the product given by ordered concatenation, with the
right factor fixed for continuity. Let \(K_j\) consist of those
concentrating on words of level exactly \(j\), and \(K_{\ge j}\)
of those concentrating on words of level at least \(j\).
These are compact semigroups and \(K_j\) is a two-sided ideal
in \(K_{\ge j}\), by taking the minimum in a product.

Start with the nonempty compact set of tail ultrafilters on words
ending with their only level-zero letter. This set is invariant
under left multiplication by \(K_{\ge1}\). Within it take a minimal
nonempty compact subset \(Z_1\) invariant under \(K_{\ge1}\),
then within \(Z_1\) such a set \(Z_2\) for \(K_{\ge2}\), and so
on. Choose \(u\) in their intersection. For each \(j\ge1\) the
set \(K_j u\) is nonempty, compact, contained in \(Z_j\), and
invariant under \(K_{\ge j}\). Hence \(K_j u=Z_j\), and some
\(v_j\in K_j\) satisfies \(v_j u=u\).

For the deciding event use the open tree argument of the two-level
note with \(u\)-large successors ending in the unique zero letter.
At each new slot \(i\), choose each positive-level word from
\(v_j\), \(1\le j\le i\), preserving all pending requirements
for the finitely many preceding selections. This is possible by
\(v_j u=u\). Choose the level-zero word from \(u\) to complete
the next tree step on every preceding selection and to satisfy
the cardinality congruence. Any generic uses infinitely many
level-zero options, so the open-event argument gives pure decision.

For a dense open set \(D\), at each finite-selection test ask
whether a pure extension at that stem is in \(D\), and record one
such extension when possible. Use the open event of hitting a
recorded stem. The alternative of avoiding it is impossible by
density. The countably many recorded conditions are predense
below the resulting pure condition, because a witnessing initial
segment can always be extended through the end of the word where
it stops. \(\square\)

### Reindexing convention

For growing arities the poset used in this note includes an
integer offset \(k\ge0\) as part of the condition. Slot \(i\)
of its tail has options \(0\le j\le i+k\). Its cardinality
congruence is still modulo \(i!\), independent of the offset.
The initial condition can have offset zero. In an extension the
new offset is arbitrary subject to the availability of the
required options as words of the parent. In particular when
removing \(r\) initial slots one may increase the offset to
\(k+r\), retaining **every** option of the remaining slots. This
makes the full tail past a finite selection a condition without
discarding any unused higher options. A strengthening by new
words is still transitive. If two such descriptions give the
same available slots and stem they may be identified.

In the finite-decision fusion, when testing whether a pure
decision is available at a finite selection, use just this full
remaining tail. After taking any pure extension of it, the next
retained slot can realize all the options required by the original
offset, by skipping far enough. The fused final condition takes
that original offset. Relative to any finite test its tail, with
offset increased by the number of retained slots already passed,
is a strengthening of the tested tail. Consequently the
pure-decision and recorded-density arguments above hold literally.
The same convention applies at every use of tail deletion below.

**Corollary 2.** The forcing is proper.

**Proof.** In a countable elementary submodel containing the
forcing and an initial condition, meet the dense open sets of
the model by fusion. At stage \(i\), for each assignment on the
retained slots in turn, use Lemma 1 to take a pure extension
with a countable predense family from the next dense open set.
By elementarity take both in the countable model. The whole
countable family is contained in the model. Keep these successes
while refining the common tail, then retain another slot. Every
extension of the fusion can be strengthened to decide its finite
initial selection through stage \(i\), so meets the corresponding
predense family compatibly. The fusion is a master condition.
\(\square\)

## 3. The reals of the inner model

**Lemma 3.** A real defined in the full extension from ordinals,
ground parameters, \(\mathcal C\) and \(X_0,\ldots,X_{d-1}\)
belongs to \(L[X_0,\ldots,X_{d-1}]\).

**Proof.** Densely, by pure fusion, decide one bit on every
assignment to the retained slots at each stage. If two assignments
have the same effect on the first \(d\) coordinates, the cones with
their common remaining tail are identified by exchanging the stems.
This preserves all the displayed parameters. Thus their answers
are identical. The ground decision table reads the real by a
continuous function of the first \(d\) reals. For instance the
finitely many possible integer prefixes for a given bit are
separated by a finite cutoff, and arbitrary defaults can be used
on the unused prefixes. \(\square\)

The lemma proves the asserted exhaustion of the reals. If \(X_d\)
were definable from the first \(d\) generics and \(\mathcal C\)
with ground parameters, a condition forcing that definition would
have two stronger cones differing by insertion of one level-\(d\)
option. This would change \(X_d\) while preserving its definition.
The same argument rules out any such definable point of \(C_d\),
since a fixed finite change takes it to \(X_d\). Thus all layers
are strict. In \(W\) a sequence of representatives would be coded
by a single real in some layer, contradicting strictness.
The layers themselves belong to \(W\) uniformly since the model
at a finite stage is independent of the choices from the finitely
many classes. A wellordered set of reals not bounded in the layers
would give a sequence unbounded in them, by taking its first member
outside each layer. Coding this sequence by one real gives the
same contradiction. Properness gives the assertion about
\(\omega_1\).

## 4. Compact choices over the low coordinate

**Lemma 4.** Fix \(d\ge2\). In the full extension let
\[
                 K\subseteq 2^{C_1\times\cdots\times C_{d-1}}
\]
be nonempty compact and definable from \(X_0,\mathcal C\) and
ground parameters. There is a member defined by a fixed formula
from \(X_0,\mathcal C\) and one ground real.

**Proof.** Use the finite tables in Proposition 4 of the two-level
note, replacing a second stem by the tuple of coordinates
\(1,\ldots,d-1\). At a cutoff all tuples of subsets of that cutoff
are included. For every hypothetical first stem test feasibility
separately, using the same formula with that first real as input
and the zero singleton as default if required. All other marker
classes remain common under stem changes. The admissible tables
again form a compact inverse limit \(Z\), and an option gives a
continuous self-map by its substitution on earlier tables followed
by canonical completion. An option of level at least \(d\) acts
trivially on the relevant earlier entries.

For precision, in the space \(Z^Z\times\widehat{\mathbb Z}\)
use the tail closures \(K_j\) of maps and sizes from finite words
of exact level \(j\) and \(K_{\ge j}\) for levels at least \(j\).
As in Proposition 4, products are obtained by first approximating
the left factor by a continuous finite-word map, then the right
factor by a later word. Thus \(K_j\) is a two-sided ideal of
\(K_{\ge j}\) and \(K_0\) projects onto \(\widehat{\mathbb Z}\).
Choose a minimal nonempty compact left ideal \(L\) in \(K_0\).
It is invariant under left multiplication by all the neutral
semigroups. Indeed for \(b\in L\), \(K_0 b=L\), and multiplying
any representation of an element as \(kb\), \(k\in K_0\), on
the left by a neutral element keeps it in \(K_0 b\).
The projection of \(L\) is full.

Inside the compact fiber of \(L\) of residue one, repeat the
nested minimal-set argument of Lemma 1 for the \(K_{\ge j}\),
\(j\ge1\). Obtain an element \(h\in L\) of residue one and
elements \(e_j\in K_j\) with \(e_jh=h\) for all \(j\ge1\).
The element \(h\) belongs to a group in \(L\). Indeed \(Lh\)
is a nonempty compact left ideal in \(L\), hence \(Lh=L\).
The compact subsemigroup \(\{z\in L:zh=h\}\) contains an
idempotent \(e\). Since \(K_0 e=L\), every element of \(L\)
has \(e\) as a right identity. Thus \(h=ehe\) and the usual
left-inverse argument in the minimal left ideal gives the group
\(eK_0e\). On the image of \(e\) the map \(h\) is invertible
and has full image there. Consequently all \(e_j\) act identically
on that image, by \(e_jh=h\).

Choose \(v_0\) in the image of \(e\) and put \(v_k=h^{-k}v_0\).
At step \(i\) approximate each required positive-level \(e_j\)
on the first \(i+1\) of these points through the current cutoff,
and approximate \(h\) on \(v_1,\ldots,v_{i+1}\) with cardinality
one modulo \(i!\). Increase the cutoff beyond all these words.
If \(k_i\) counts the joint options among the first \(i\) slots,
it depends on \(X_0\) and the ground slots only. For
\((y_1,\dots,y_{d-1})\) in the domain of \(K\), use the eventual
value of
\[
                 v_{k_i}(X_0\cap m_i,y_1\cap m_i,\ldots,
                                            y_{d-1}\cap m_i).
\]
This is eventually constant by the finite approximations, since
all the finitely many high inputs eventually agree with the
corresponding actual components. Membership in \(K\) follows
on every finite set of inputs by the recorded feasibility tables
at a common cutoff. The whole code for the evaluation is a
ground real. \(\square\)

## 5. A single ultrafilter through the tower

Use in \(W\) a constructible enumeration of all continuous maps
\(g:(2^\omega)^d\to2^\omega\) with finite \(d\ge2\) coded in \(L\).
Start with the cofinite sets and keep a family with the finite
intersection property. At the stage for \(g\), request simultaneous
decisions of
\[
                       g(X_0,y_1,\ldots,y_{d-1})
                         \qquad(y_i\in C_i).
\]
The possible decisions form a compact set \(K\) on the domain of
Lemma 4. In the full extension it is nonempty by the ultrafilter
extension theorem there. The prior recursion, if successful so
far, is definable from \(X_0,\mathcal C\) and ordinals. Lemma 4
therefore supplies a constructible real code giving a valid list
of decisions by the eventual-value rule. Choose the least such
code in the constructible wellorder.

The full extension and \(W\) agree on each test of a proposed
code. The domain is the same finite product of given classes,
the evaluation is by eventual equality of bits, and failure of
the finite intersection property is witnessed by a finite list.
Thus by induction the recursion succeeds in \(W\) with exactly
the same choices. It never needs a point of any \(C_i\) other than
\(X_0\) as a parameter. Every real of \(W\) was continuously read
from a finite tuple by Lemma 3. The decisions therefore cover
every subset of \(\omega\) in \(W\), and the resulting ultrafilter
is free. This proves the theorem. \(\square\)
