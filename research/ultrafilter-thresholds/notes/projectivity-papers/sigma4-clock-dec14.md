# Reducing the anonymous-row separator to $\Sigma^1_4$

This supplements the December 14 draft in `anonymous-paper`. Use its notation,
including $\nu=\omega_1$, $\kappa=\nu^+$, the hierarchy $L_\alpha(K)$,
the public rows $Z_i$, and the almost disjoint decoding $D$.
All real parameters in the construction of the sentence below are
quantified variables.

**Claim.** There is a lightface $\Pi^1_4$ sentence $\Psi$ consistent
relative to ZF, such that ZF proves
$$
   \Psi\ \Longrightarrow\
   \text{there is no free ultrafilter on }\mathcal P^2(H_\kappa).
$$
Consequently $\neg\Psi$ is a $\Sigma^1_4$ separating consequence of
$U_3$ and of each $U_i$ for $i<3$.

## 1. Certificates

Require $\omega_1^L=\nu$ as in the draft. This is $\Pi^1_3$, using a
countable wellfounded constructible level and an isomorphism for each
input countable wellorder. We explain all later coding under this
requirement. In particular $\nu$ is regular, by use of the first
constructible real codes of the countable ordinals.

Call a witness a *certificate* when it is given by one real subject to
a $\Pi^1_2$ verification, with any indicated additional real parameters.
We use finite tuples, or finite tuples of variable natural number length,
coded together. Assertions of the form
$$
   \forall u\, [P(u)\ \Longrightarrow\ \exists v\,Q(u,v)]
$$
are $\Pi^1_4$ when $P,Q$ are $\Pi^1_2$. The disjunction of the failure
of $P$ and the existential conclusion is $\Sigma^1_3$. We use this
also with arbitrary inputs and with natural number indices.

Here are details of certificate verification in ZF.

* Use real codes for countable ordinals. Tables on finite powers of $\nu$
  are given as tagged parts of a single $D$-value, or jointly by finitely
  many such values. One can check any specified fixed first-order
  calculation on a structure of size at most $\nu$ by including tables
  of truth values for the subformulas on all assignments, with an
  ordinal index of a witness at each true existential instance.
  Store the index at an input $s$ by the bits of a real coding a
  wellorder, using addresses $(s,n)$ for $n<\omega$. Verify that this
  real codes a wellorder by excluding descending sequences. It can
  then be used directly as a countable ordinal argument. A mere
  relation on ordinal indices would leave the totality of the witness
  function to be checked. When forming these tables use the first
  constructible codes of the least successful indices.
  A false existential instance requires that all proposed witnesses
  fail. The resulting checks are universal in ordinal indices. The
  same applies to satisfaction for a set structure by Tarski recursion
  on syntax, indexing finite assignments by ordinals below $\nu$.
  Existence of all required tables when $D$ is onto uses the least
  successful ordinal index. Before surjectivity we use only soundness
  of certificates that are given.
* The tables can include transitive diagrams, auxiliary levels, maps
  and satisfaction predicates. Verify wellfoundedness by excluding a
  descending sequence, coded by a real. As in the draft, this suffices
  even without DC by taking least ordinal indices. Verify extensionality
  and the other first-order requirements as above. Joint certificates
  for objects from different diagrams can include maps into one common
  diagram, checked as isomorphisms onto downward closed parts. Thus a
  fixed bounded test about the represented objects is sound. Include
  the usual Def, union and satisfaction tables when certifying constructible
  or relative constructible levels. If $D$ is onto, all the needed data
  for levels of height below $\kappa$ on a base in $H_\kappa$ have
  hereditary size at most $\nu$, by the finite-description argument in
  the draft.
* For precision on pointclass complexity, a table read at given ordinal
  arguments uses the first constructible codes of countable ordinals and
  their tagged pairings. Supply a countable wellfounded $L$-level containing
  all these canonical codes, with the construction order, isomorphisms
  to the input order codes and the pairing calculations. The code is
  checked by a $\Pi^1_1$ test. In particular, failure of minimality of
  a proposed first code has an isomorphism witness from an earlier real.
  Such auxiliary codes exist for every countable collection of queried
  ordinal addresses known from the inputs. The addresses are bounded
  below $\nu$ by regularity. One sufficiently high countable level of
  $L$ contains all the canonical codes, and isomorphisms of wellorders
  are unique. This applies also to the countably many digits of a real
  from a table, to a countably long initial segment, and to an almost
  disjoint table decoded from such a real at specified addresses.
  Equivalently, for a universal local check quantify universally over
  the auxiliary codes too and require the arithmetic check whenever
  the codes pass the $\Pi^1_1$ verification. This has complexity
  $\Pi^1_2$. This argument avoids closure assumptions about arbitrary
  countable families of existential real witnesses in ZF.
* One may also require uniformly for each marked real in such a table
  that it is nonconstructible. Exclude each countable wellfounded
  constructible level containing the real, with its digits read by
  the preceding rule. This is still a universal test with a $\Pi^1_1$
  antecedent and arithmetic conclusion. By condensation in $L$ it
  excludes every constructible real.

## 2. A list certificate relative to one real

For a real $x$ require a certificate of a list $h:\nu\to\mathcal P(\nu)$
and of a specializing map into $\omega$ on
$$
 T(x,h)=\{t\in(2^{<\nu})^{L[x]}:
              \forall\xi<\operatorname{lh}(t)\quad
                                      t\not\subseteq h(\xi)\}.
$$
Use one ordinal index for each node, namely the index of its real code
in the canonical construction order of the reals of $L[x]$. These indices
are below $\nu$ by condensation in $L[x]$ and $\omega_1^{L[x]}=\nu$.

To verify the coloring, quantify universally over one or two purported
nodes given by real codes, with countable wellfounded $L_\beta[x]$
certificates containing the codes and all earlier reals, and isomorphisms
giving the indices. Use the construction order in which the reals of
each level form an initial segment. Include the certificates of the
first constructible codes for the lengths. With such data the unlisted
test reads only countably many positions of $h$, since the length is
countable. The arithmetic tests require a unique integer color on
each node and different colors on comparable distinct nodes. Section 1
therefore gives $\Pi^1_2$ verification. Every actual node has the
required countable auxiliary certificates.

The list covers every $a\subseteq\nu$ whose countable initial segments
belong to $L[x]$. Indeed if $a$ is omitted, take the club of closure
points of the function giving one plus the first disagreement with each
entry. The initial segments there would form an uncountable chain.
In particular all of $\mathcal P(\nu)^{L[x]}$ is listed. Require the
list as a table for which each entry has a $D$-code, by taking
$h=h_c$ as in the draft, with a separate table for the coloring.

In the intended model $V^*$ each $x$ lies in some $N_i$. Take $h$
and the specializing map from row $i+2$ and restrict to the tree on
$L[x]$-nodes, which are $N_i$-nodes. Reindex the coloring as above.
All tables have real codes by the actual surjectivity of $D$ in $V^*$.

## 3. Certifying a true constructible cardinal

Let $\Gamma$ be a real whose $D$-value codes a wellorder of a subset
of $\nu$ of type $\lambda>\nu$. Include the diagram and its collapse
in a certificate. Use a list certificate from Section 2 for $x=\Gamma$.
Read each entry of its list as a possible graph on $\lambda^2$ by the
wellorder in $\Gamma$ and the fixed ordinal pairing. For each entry
which is the graph $g$ of a total injection of $\lambda$ into a bounded
part of $\lambda$, require a witness
$$
       e:\omega\to\lambda^2,\qquad
       e\in L,\qquad \{k<\omega:e(k)\in g\}\notin L.             \tag{1}
$$
Here bounded means contained in some $\rho<\lambda$. A common
diagram of a constructible level can witness constructibility of all
these enumerations. Its height need not equal $\lambda$. The truth
tables determine exactly which entries trigger the requirement, with
a witness index on each such entry. The last part of (1) is checked
on the corresponding reals as in Section 1. All verification is
$\Pi^1_2$.

Any certified $\lambda$ is an actual $L$-cardinal. Otherwise there
is such an injection in $L$. The code of its graph on $\nu$ using
$\Gamma$ is in $L[\Gamma]$, since almost disjoint decoding and the
collapse of the wellorder are absolute there. It occurs in the list,
contradicting (1).

Conversely, in $V^*$ the ordinals $\lambda_{j+2}$ for $j\ge1$ admit
certificates. Each has a $D$-coded wellorder and the required list.
If a listed injection has no witness (1), every one of its restrictions
to constructibly countable sets of graph positions belongs to $L$.
Code the graph as a subset of an ordinal by constructible pairing.
By finite-stage capture and the delayed approximation corollary of
the row construction with $b=0$, the graph belongs to $N_1$. This
is impossible. The outer forcing through row 1 has a dense presentation
of size at most $(\lambda_1^+)^L$, and hence preserves $\lambda_{j+2}$
as a cardinal. For each injection take the least constructible
enumeration witnessing (1). All such enumerations lie in
$L_{(\lambda^+)^L}$ by condensation, and this height is below
$\kappa$ in $V^*$. Their joint table therefore exists with a real code.

For a certified cardinal $\lambda$ the diagram $L_\lambda$ computes
the $L$-cardinals below $\lambda$ correctly. Indeed all constructible
maps between smaller ordinals occur there by condensation. Require
that the order type of the infinite cardinals below $\lambda$ be
$\omega\cdot(j+2)+1$. This fixes $\lambda=\lambda_{j+2}$ uniquely.
The same argument puts all constructible subsets, clubs and relevant
cofinality witnesses at $\mu_{j+2,k}$ in $L_\lambda$. Consequently
its first stationary pairs are the actual first pairs in the draft.
All these assertions now use the satisfaction tables of one given
level.

## 4. Certifying the bases by agreement on a club

Make one change to the construction in the draft. At row $d\ge1$
include in $A_i$ additional tags for
$$
             h_i(\xi)\in Z_l\qquad(1\le l<d,\ \xi<\nu).
$$
These are tests on the local list and ground parameters. They have
the same absoluteness under product projection as the original tags.
No forcing order needs a new kind of condition. The decoding of a
coordinate real $c_i$ now recovers the whole previous $K_{d-1}$,
since $h_i$ lists all ground reals. The other tags, the flips and
index permutations, the size bounds, specialization and the delay
argument are unchanged.

A certificate for $K_j$ gives the true cardinal and block of
Section 3 and a continuous increasing exhaustive chain
$(X_\xi:\xi<\nu)$ of countable subsets of $\lambda_{j+2}$. Require
that every $X_\xi$ has a pattern at this block, read by the stationary
pairs computed in $L_{\lambda_{j+2}}$. Decode that real as a tuple
of pairs as in the draft. Require the first component of the first
pair, using the new tags and its own list $h_c$, to decode exactly the
proposed $K_j$. Take the image of the tagged entries at $l$ to obtain
the proposed $Z_l$, requiring these entries to be reals. All these are
first-order checks with the tables of Section 1. Countability of each
set in the chain can be witnessed by its enumeration, or by boundedness
of its indices in the wellorder domain in $\nu$.

There is at most one certified $K_j$ in any model under consideration.
Two continuous exhaustive chains of countable sets on the same
ordinal coincide on a club, by taking closure points of the least
indices giving mutual inclusion. At a common point the disjoint pairs
give the same real pattern, which deterministically decodes the same
base. No assertion of stationarity in the ambient universe occurs in
this verification. In $V^*$ take an actual chain from row $j+2$.
Every pattern belongs to $Z_{j+1}$, and its first coordinate real
recovers exactly $K_j$. The chain is decoded in $N_{j+2}$ and the
tables are available in $V^*$.

## 5. The sentence and its consequences

Conjoin the following assertions.

1. $\omega_1^L=\nu$, and for every real $x$ there is a list certificate
   as in Section 2.
2. For every $n$ there are mutually coherent certificates of
   $K_1,\ldots,K_n$ with $K_i=(Z_1,\ldots,Z_i)$ and all the $Z_i$
   nonempty sets of reals. Set $K_0=\varnothing$.
3. For each real $r$ there is a certified base $K_m$ and a diagram of
   a level $L_\alpha(K_m)$ containing both $r$ and $D(r)$.

Each is $\Pi^1_4$ or simpler. By uniqueness the $K_m$ form a definable
sequence with increasing inner models $N_m=L(K_m)$. Every certified
base lies in some $L[x]$, since the certifying real codes its
wellfounded diagram by absolute almost disjoint decoding. Thus
$B_m=\mathbb R\cap N_m$ is wellorderable of size at most $\nu$, by
CH in $L[x]$. The $B_m$ cover all reals by clause 3 and are closed
under reading the rows of a real-coded sequence. As in the draft,
any wellorderable family of reals therefore lies in some $B_m$.
Apply this to the canonical real codes of the countable initial
segments of any $a\subseteq\nu$. For an $x$ with $K_m\in L[x]$ all
these segments belong to $L[x]$. Clause 1 and Section 2 give a
$D$-code for $a$. This proves surjectivity without assuming it in
any of the certificate existence arguments in the arbitrary model.

Consequently all of $H_\kappa$ is now represented. Every object in it
belongs to some $X_m=L_\kappa(K_m)$ by clause 3, collapsing a diagram
in the model containing it and using the hull lemma of the draft.
Also each $B_m$ belongs to $X_m$, by the same hull lemma applied to
the set of all reals of $N_m$.

Append the following clauses using certificates for the indicated
data.

4. For each $j\ge1$ require that $\lambda_j$ does not inject into
   $\nu$ in $N_{j-1}$, and that each tuple of $Z_j$ has distinct
   first components carrying the prescribed surjections onto
   $\lambda_j$. Read $\lambda_j$ in the certified block for $K_j$.
   The prohibition is the nonexistence of a certified level with
   such an injection. Any actual injection there belongs to $H_\kappa$
   and hence to a level below $\kappa$. The positive checks can all
   be made in one table over the given $Z_j$, including the collapse
   maps for the first-component prewellorderings. These also give the
   actual injections in $N_j$.
5. Require the description and three local descent assertions in the
   draft, with these same bases and the same predicate $P_j(q,z)$.

For clarity, clause 5 uses only universal implications between
certificates. For $a\in X_j$ the universal input gives a witnessing
level. A description has an existential witness consisting of its
parameters, levels and evaluation tables. For each further implication
the input includes two disjoint descriptions. In the case
$a\subseteq B_i$ include a witness $a\subseteq\mathbb R\cap
L_\beta(K_i)$, which exists whenever needed because $B_i\in X_i$.
The flip and the membership conclusions have direct certificates.
For the conclusion about $b_j(a)$ supply the proposed $\delta$ and
the structure $L_\delta(K_{j-1})$, together with all the relative
levels on $K_j$ used by terms from that structure. These levels have
a common bound below $\kappa$, since ordinal parameters in the
transitive $L_\delta(K_{j-1})$ are bounded by $\omega\cdot3+\delta$
under the finite-base convention. A larger fixed countable initial
summand works equally well. Success of a triple now quantifies only
over the given $Z_j$ and these diagrams. Require the first successful
level, the complete table of its successful triples and a level over
$K_{j-1}$ witnessing membership of the resulting pair. This is an
existential certificate even if $\kappa$ is singular. The universal
antecedents and existential conclusions in clause 5 thus fit Section 1.

Finally, $\sup_j\lambda_j=\kappa$. Otherwise an injection of that
supremum into $\nu$ belongs to some $N_m$ and contradicts clause 4
at $m+1$. The stage lemma, cutoff, parity, wellorderable pieces and
ultrafilter argument of the draft now apply literally, independently
of the new way the bases were identified. Conversely in the modified
$V^*$ all the certificates exist by the preceding arguments, and the
local assertions follow from the same disjoint-support proof. This
proves the claim.
