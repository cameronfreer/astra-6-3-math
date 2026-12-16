# Audit of the clock and the $\Pi^1_4$ sentence

This is a separate check of [the proposed clock
argument](sigma4-clock-dec14.md) against the construction in the
[anonymous row manuscript](anonymous-paper/main.tex). The manuscript
uses the unrestricted projective sentence. The clock variant needs
the additional tags specified in §4 of the clock argument. All
that follows uses ordinary two-sorted, prenex projective complexity
over ZF.

## 1. A verification principle

Assume $\omega_1^L=\nu=\omega_1$. For $\xi<\nu$ use arbitrary real
codes for the order type, together with the first constructible code
$w_\xi$ when a distinguished code is needed. No countable choice is
needed to turn a given countable ordinal sequence into a real.
For every sequence $(\xi_n:n<\omega)$ the first codes $w_{\xi_n}$
have a common height bound below $\nu$ in $L$. Indeed their least
heights are ordinals below $\nu$ by condensation in $L$, and
Replacement and regularity give the bound. If $\nu$ were singular,
a countable cofinal sequence would give a countable enumeration of
$\nu$ by these same canonical codes.

Let $D(r)$ be the almost disjoint decoder from the manuscript.
For a countable list of ordinal queries, one real suffices to record
the following extra data.

* Use a countable wellfounded level of $L$ containing the corresponding
  first constructible codes, and the hierarchy and satisfaction
  tables for the whole level. Use a limit height so every earlier
  code in the construction order is present.
* Include isomorphisms of the input wellorders with the claimed
  first codes, and the required ordinal arithmetic and pairing
  calculations.
* Exclude earlier isomorphic codes by excluding all proposed
  isomorphisms with earlier reals in that level.

The validity of this extra data is $\Pi^1_1$. Wellfoundedness of
relations on subsets of the integers is the exclusion of a descending
sequence. The calculation of the hierarchy is arithmetic in the supplied
tables, including the assertion that the next level consists exactly
of the definable subsets at each step. Failure of the last bullet has
a real witness. The data exist for every actual countable list of
queries. One sufficiently large countable level of $L$ as above has
a countable code already in $L$. The isomorphisms of the input
wellorders with their canonical codes, when needed together, are
unique, so are given by Replacement. The almost disjoint decoder is
arithmetic after these codes are supplied.

The same observation applies to a countable calculation of finite
depth in which the next address is itself read as a real in the
preceding table. At each step an invalid order code has an arithmetic
fault or a descending sequence. For valid codes one passes to the
next actual countable list of addresses. A finite number of enlargements
of the common constructible level suffices. Equivalently all relevant
addresses, the computed real bits and their isomorphisms can be
written in one purported computation and checked locally. This
includes reading an almost disjoint table using a real itself represented
in a diagram.

Use these operations to verify the following data by a $\Pi^1_2$
condition on the one real supplying their tables.

1. A wellfounded extensional diagram on a subset of $\nu$ is checked
   by local consistency and exclusion of a real-coded descending
   chain. If not wellfounded, take from a nonempty subset lacking a
   minimal element the successive least eligible predecessors and
   then the canonical codes. **Marking the true $\nu$.** If an
   internal node is to be $\nu$ itself, supply both directions of
   an isomorphism between its predecessors and the entire external
   ordinal-index sort. Check membership, order and the two compositions.
   The same method identifies a specified wellordering of a subset of
   $\nu$ with the predecessors of a designated ordinal node. This
   prevents an internal ordinal from being mistaken for $\nu$.
2. For a total function on the ordinal-index sort store its value on
   $s$ by coding the *digits of a countable wellorder* on addresses
   $(s,n)$ for $n<\omega$. A failure of wellordering has a single
   local witness. A correctly coded value is already an ordinal
   argument, usable directly in subsequent lookups. In particular
   this avoids a requirement of the form $\forall s\exists t$ for
   totality. Partial maps can also have a domain flag. When the
   represented values exist, the least constructible ordinal codes
   are simultaneously available for this construction.
3. Include truth tables for all desired first-order checks on the
   supplied structures, including satisfaction for set levels with
   variable formula indices. For true existential instances include
   a function giving a witness as in item 2. For a false existential
   instance every indicated assignment is challenged separately.
   The Tarski clauses are then local universal checks. Finite assignments
   and syntax are indexed by ordinals below $\nu$. All actual tables
   and witnesses exist when the diagrams do and $D$ is onto, by
   taking least successful ordinal indices. Thus any bounded
   calculation involving explicitly supplied sets can be verified.
   Levels above which tests might quantify are never treated as
   truth about the whole ambient universe.
4. One can require that any marked real in the table be
   nonconstructible. A violation has a countable wellfounded
   constructible-level code witnessing membership, together with
   the countable table calculations reading its bits.

Each bad instance has a real witness and a $\Pi^1_1$ check, with
arithmetic faults included as special cases. Thus the absence of
bad instances is $\Pi^1_2$. Before $D$ is known onto this gives
soundness of an exhibited table, not its existence. Once $D$ is
onto, tables of size at most $\nu$ on these ordinal domains can be
packed by tags into a single $D$-value. When $D$-inputs need to
retain a specific external real, such as the real $\Gamma$ below,
use an ordinary finite tuple of input and table reals instead.

A clause $\forall u(P(u)\to\exists v\,Q(u,v))$ with these tests
is prenex $\Pi^1_4$. The negative premise is $\Sigma^1_2$ and
the existential conclusion is $\Sigma^1_3$. Their disjunction
is $\Sigma^1_3$ by finite padding. When the index is a natural
number, use a universal real coding that one integer and arbitrary
dummy bits. This use avoids collecting witnesses for all natural
numbers into one real.

## 2. The clock check

The following points verify §§2–4 of the proposed argument.

* The canonical index of any countable binary string of $L[x]$
  exists below $\nu$, taking its code as a real of $L[x]$.
  By $\omega_1^{L[x]}=\nu$ and condensation in $L[x]$ that real
  and all earlier reals lie in one level countable in $L[x]$.
  This supplies the countable coded level needed for the universal
  coloring test. Determining whether a countable string of length
  $\delta$ is unlisted uses at most the $\delta^2$ many indices
  in the restrictions to $\delta$ of list entries below $\delta$.
  A fault at one or two nodes has the local witnesses of §1,
  with the additional countable wellfounded levels relative to $x$.
  Thus the stated certificate really is $\Pi^1_2$.
* A list certificate covers every $a\subseteq\nu$ with all countable
  initial segments in $L[x]$, by the club of closure points of the
  first-disagreement map. In particular it covers all
  $\mathcal P(\nu)^{L[x]}$. In the constructed model the original specialization
  at row $i+2$ restricts to this tree for $x\in N_i$. Its
  reindexing needs no common enumerations of the earlier rows.
* The wellorder used at the clock must be recoverable from
  $D(\Gamma)$ alone, including its domain. No nonconstructible
  parameter other than $\Gamma$ can be needed for this decoding.
  Then $L[\Gamma]$ has the same $\nu$, the same order and the
  same ordinal collapse. A constructible injection of $\lambda$
  into some $\rho<\lambda$ would have a graph code on $\nu$
  in $L[\Gamma]$. Since it occurs on the list, its demanded
  witness would be a constructible sequence of graph positions
  yielding nonconstructible membership bits. That is impossible.
* In the actual model, for a true clock $\lambda=\lambda_{j+2}$,
  fix in $L$ a bijection between the set of ordered pairs below
  $\lambda$ and $\lambda$. If a listed injection lacked the
  required witness, the corresponding ordinal graph code would
  have constructible trace on every constructibly countable
  subset of $\lambda$, by using constructible enumerations of
  their inverse images. Finite traces are always constructible.
  The graph code belongs to a finite anonymous stage by tail
  capture. Corollary 7.4 of the original manuscript, with $b=0$,
  places it in $N_1$ if necessary. But the entire outer forcing
  through row 1 has a dense order of size at most $(\lambda_1^+)^L$,
  so it preserves the larger $\lambda$ as a cardinal. Thus each
  such injection has the required witness. Take the least
  constructible witness for each. They are in
  $L_{(\lambda^+)^L}$ by condensation, and this common height
  is below $\kappa$ in the constructed model. All witness,
  membership and nonconstructibility tests fit §1.
* A certified $\lambda$ is therefore a true $L$-cardinal.
  $L_\lambda$ contains all constructible relations on each smaller
  ordinal by condensation in $L$. Its cardinal comparisons and
  stationary-pair computations below $\lambda$ are correct. The
  requirement about the order type of the infinite cardinals
  below $\lambda$ can be imposed on the *supplied structure*
  $L_\lambda$ by an external isomorphism table. It does not
  require this map to belong to $L_\lambda$.
* Adding the prior-base tags to $A_i$ uses only $h_i$ and the
  ground sets $Z_l$ for $l<d$ at row $d$. The product factoring
  and finite string orders still have absolute local tests. The
  automorphisms permute these tags with the coordinate or fix
  them under the binary flips. In particular neither the age of
  a branch in the specialization argument nor any of the size
  estimates changes. Every tuple in $Z_{j+1}$ now has a first
  component from which $K_j$ is recovered, since the associated
  list enumerates the whole previous power set of $\nu$.
* For fixed $j$ two continuous exhaustive chains of countable
  sets on the certified $\lambda_{j+2}$ agree on a club by
  closing under the maps taking each index to the first larger
  index witnessing mutual inclusion. At any common index the
  disjoint stationary pairs give the same pattern and hence the
  same tuple of earlier sets by the new tags. This proves
  uniqueness in every model satisfying the certificate conditions.
  In the construction an actual chain from row $j+2$ supplies
  the certificate because all its patterns are in $Z_{j+1}$.
  For this argument it is unnecessary to infer that a candidate
  $Z_j$ is exactly the set of positive stationary patterns in
  an arbitrary model of the new sentence.

## 3. Checks after the clock

For each certified $K_m$ the certifying real, with any auxiliary
codes joined into it, has $K_m$ in its constructible model. The
wellfounded diagram and its collapse are absolute there. Thus the
clauses giving such bases and a level containing $r,D(r)$ for
each $r$ suffice **before** the surjectivity proof. The resulting
definable increasing $B_m$ cover the reals and are closed under
reading individual rows. Their exhaustion bounds every
wellorderable family of reals in one $B_m$ by the diagonal
argument. Apply this to the canonical real codes of all countable
initial segments of $a\subseteq\nu$. One $L[x]$ contains that
whole stage, so every segment belongs to $L[x]$ individually
and the list for $x$ covers $a$. Each list entry has a $D$-code
by construction. After this step every genuine $H_\kappa$
diagram has a code.

In particular $B_i\in X_i$ by the hull lemma and its external
wellordering of size at most $\nu$. A premise $a\subseteq B_i$
can be witnessed by a single level whose real part includes every
element of $a$. Any earlier-model injection prohibited by clause
4 is an $H_\kappa$-object and would have a witnessing level, so
its absence is a universal certificate implication.

Use literal finite tuples for the terms $e$, with the evaluation
level ordinal as an entry. In a fixed proposed
$L_\delta(K_{j-1})$ the term levels are therefore bounded by the
height of that transitive set, at most $\omega\cdot3+\delta$
for this transitive-base convention. The first successful level
and the complete set of successful triples at that level can be
verified by ordinal-indexed satisfaction tables below this one
bound, and by bounded quantification over the given set $Z_j$.
The incidence predicate uses the local checks of §1 on the
decoded tables. There is no unbounded second search over levels
cofinal in $\kappa$. A level containing the resulting pair gives
the required earlier-model witness.

These checks yield the chart and parity transfer of the draft
without any assertion that the full stationary interpretation of
the original sentence holds in other models of the new sentence.
Cofinality of the $\lambda_j$ follows from capture of
$H_\kappa$-objects and the no-earlier-injection requirement.
Thus the strengthened conclusion about $\mathcal P^2(H_\kappa)$
is a consequence of the new projective sentence itself. Tail
capture of arbitrary sets of ordinals and the delayed approximation
lemma were used only to exhibit a particular model of that sentence.


