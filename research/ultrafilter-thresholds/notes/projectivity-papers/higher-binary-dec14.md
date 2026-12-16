# Binary matrices at higher types

Throughout $d\ge2$, $Y=D_{d-1}$ and $U=\mathcal P(Y)=D_d$.
A lower formula has quantifiers only through $Y$, with individual
parameters in $U$ read by their membership predicates on $Y$.
The pure binary fragment consists of
$$
       \forall A\subseteq U\ \exists B\subseteq U\
                    \forall x,y\in U\quad\theta(A,B,x,y),
$$
where $\theta$ is lower and has only the four unary queries
$A(x),A(y),B(x),B(y)$. No predicate equality is primitive.
See [the finite-type paper](finite-thresholds/main.tex) for the
numbering and background. The notation $\mathsf U_n$ asserts a
free ultrafilter on $D_n$.

## 1. A lower bound of $d+1$ even with the input predicate omitted

For $d=2$ over bare $\mathrm{ZF}$ there is already a stronger
lower bound $4=d+2$, even without the two universal variables.
Take the separating second-order sentence from Theorem 1.1 of
[the companion manuscript](anonymous-sigma4-paper/main.tex).
It is lower at this type and excludes conservativity of
$\mathsf U_3$.

**Proposition.** Assuming consistency of $\mathrm{ZF}$, the least
conservative $n$ over either $\mathrm{ZF}$ or
$\mathrm{ZF}+\mathrm{DC}$ is at least $d+1$ for the pure binary
fragment. This already holds with no occurrence of $A$.

**Proof.** Set $m=\max(1,d-2)$ and $\lambda=\aleph_m$, and
assume $\aleph_j^L=\aleph_j$ through $m$. This is a lower test by
Lemma arity-indices in [the three-variable supplement](finite-thresholds/higher-matrix.tex).
Take $\Lambda=\Lambda_m\subseteq D_m$ in that lemma, embedded
in $Y$ by singleton coding when needed, with its lower-definable
wellorder of type $\lambda$. A candidate $C\in U$ can code a list
$(Y_i:i\in\Lambda)$ of subsets of $Y$, by tags for pairs from $Y$.
We need
a lower test implying each $Y_i$ is wellorderable, with an
individual witness of type $Y$ for each such $i$.

For $d=2$, require each $Y_i\subseteq L[r]$ for some real $r$,
using the usual projective test of constructibility relative to a
real. For $d>2$, use instead the earlier index sort
$\Lambda_{d-2}\subseteq D_{d-2}$. Require each $Y_i$ to be the
range of a sequence of length $\aleph_{d-2}$, or empty.
A list of elements of $Y=\mathcal P(D_{d-2})$ has a membership
table on $\Lambda_{d-2}\times D_{d-2}$, so its code belongs to
$Y$. In either case require also
coverage of $Y$. Denote this entire test, including the cardinal
agreement, by $P(C)$.

If some $C$ passes and there is no nice choice set, all
ultrafilters are countably complete, and every ultrafilter on
an ordinal is principal by the ordinal lemma of the main
paper. For an ultrafilter on $\mathcal P(Y)$ let $b$ be the
subset of $Y$ whose membership bits are the ultrafilter
decisions. Unless it concentrates on $b$, almost every input
differs from $b$. Push by the least $i$ where a difference
occurs. After fixing that $i$ almost everywhere, choose a
wellordering of this one $Y_i$ and push by the least point of
disagreement there. One point must then differ almost everywhere,
contrary to its defining bit. Consequently $\mathsf U_d$ implies
that if some $C$ passes then a nice choice set exists.

Require of $B$ that, for every passing $C$, its answers at
the arguments tagged by $(C,r)$, $r\in R$, be a nice choice
set. These are binary constraints at $(C,r),(C,s)$ since
matching the shared $C$, testing $P(C)$ and comparing $r,s$
are lower tests obtained from the encoded membership diagrams.
In particular retrieving a lower bit of $C$ does not require
quantification over $U$. Under $\mathsf U_d$ one may use a
single nice set on all the passing slices, or the empty
predicate if none pass.

For $d=2$ take the model of the real-case theorem of the paper,
with $\omega_1^L=\omega_1$, a cover as required, and no nice set.
For $d>2$ take the model of the higher-case theorem at type
$d-1$, where $Y$ is covered by $\aleph_{d-2}^L$ many pieces
enumerable in that length, and $\aleph_j^L=\aleph_j$ for
$j\le d-2$.
In both cases no required $B$ exists and the witnessing
model has dependent choice. $\square$

## 2. Two conditional upper bounds

The wellorderable decision lemma of
[the binary supplement](finite-thresholds/binary.tex) gives the
following criterion. Work in a ground with an old counterexample
$A$. Assume a wellorderable forcing has an extension containing
an inner model $N$ of the desired stronger theory with the same
sorts through $Y$, including all individual members of the old
$U$, and containing $A$. It is immaterial if $U$ grows.
Any successful $B$ in $N$ would solve all the old binary
constraints on restriction, since lower tests on old arguments
are unchanged. A least deciding condition for each argument
would then give a solution already in the ground. This statement
concerns the pure language. With primitive predicate equality
the same proof works provided $U$ does not grow, by first
fixing a disagreement if there is one.

### Simultaneous covers

If there is a surjection $f:\alpha\times Y\to U$ for some ordinal
$\alpha$, the criterion applies at $n=d+2$, with primitive
equality allowed. Pass to $M=L(Y,A,f)$. Every individual object
of the transitive base is definable from the bases, ordinal
data and one $Y$ parameter. In particular $A$ consists of
subsets of $Y$, and these are individually given by the entries
of $f$. The transitive closure of $f$ itself introduces only
ordinal and $Y$ inputs, the values just discussed, and pairing
data. Thus $M$ has the same $Y,U$ and satisfies dependent choice
if the ground does, by coding countable sequences of $Y$ into
one member of $Y$. Apply the upper proof of the main paper at
type $d-1$ with these three bases. It uses only this relative
definition property. The forcing is wellorderable in $M$ and
preserves all subsets of $Y$. The resulting inner model
satisfies $\mathsf U_{d+2}$ and the required base theory.
The retained counterexample has no solution in $M$ and hence
none in the new model by the preceding criterion.

### The specific model of the higher-case theorem

For the model $M$ constructed at type $d$ in
[higher.tex](finite-thresholds/higher.tex) the pure binary
criterion applies already at $n=d+1$. Here use the actual
lower set $Z=D_{d-2}$ of that model, the cardinal
$\lambda=\aleph_{d-1}^L$ of its construction, and the
ambient choice extension $T=L[H,G]$ there. Let
$$
          S=\operatorname{Fn}_{<\lambda}
                (\omega_1^L\times\lambda,2)^L.
$$
This is a wellorderable set of $M$. Over $L[H]$ it remains
the same $<\lambda$-closed forcing, since the high product
adds no shorter sequences. Over $T$ it adds no sequence of
ordinals of length $<\lambda$ by commuting it with the ccc
Cohen forcing. Explicitly, for any such sequence in
$L[H][K][G]$, $K$ generic by $S$, take a Cohen name over
$L[H][K]$ with countable antichains deciding the individual
entries. The ordered list of antichains and their ordinal
decisions is coded by a sequence of ordinals of length
$<\lambda$ and belongs to $L[H]$, proving the assertion.
In $T$, the set $Z$ has size $<\lambda$ by the constructible
name bounds in higher.tex, with the countable case used at
$d=2$. Hence $S$ adds no subset of $Z$ over $T$. To pass
this conclusion to $M$ one needs one more observation.

Fix in $M$ a name for a subset of $Z$ and evaluate it in
$M[K]$ with $K$ generic over $T$. Its value $b$ belongs
to $T$ by the preceding paragraph. Some $p\in K$ forces
equality with $\check b$ over $T$. Thus for each $z\in Z$,
$p$ decides its membership in the name, with the answer
given by $b$. Atomic forcing on fixed names for a common
poset is absolute between the transitive models $M$ and
$T$, by induction on ranks. Computing these decisions in
$M$ recovers $b$ there. Equivalently the same fixed-name
argument proves the conclusion on dense cones for arbitrary
$M$ names. The argument also gives no new countable lists
of ordinals over $M$.

In $T[K]$ the model $M[K]$ is closed under countable
sequences of its elements. Choose a sequence of old names
for any such list, in the ambient choice model. The
sequence of names is in $T$ by the no-new-sequence
calculation, using a wellordering in $T$ of an old set
of possible names containing these entries. For this bound
one can use their supremum of ranks. Since $M$ was closed
under countable sequences in $T$, it belongs to $M$.
Evaluation gives the list in $M[K]$.

Use the anonymous columns in the upper proof, with $S$
in place of its forcing and with $L$ for the source of
the bounded translations, index maps and support instructions.
Use the old bases defining $M$ as extra parameters of the
inner model. The same description, symmetry and closure
arguments apply, since $M[K]$ has dependent choice and
there are no new countable lists of old instructions.
The resulting free ultrafilter lives on a subset of
$\mathcal P^2(\lambda)$, which injects into
$\mathcal P^2(Y)=D_{d+1}$ by the constructible lower
injection of $\lambda$ into $Y$. It preserves $Y$, all
the old members of $U$, and any specified $A\in M$.
Thus this particular countermodel at arity three cannot
also witness a pure binary lower bound excluding
$\mathsf U_{d+1}$.

## 3. The power-set cover criterion

Write $Z=D_{d-2}$, so $Y=\mathcal P(Z)$, and use
$\ell(X)$ for the least positive ordinal not a surjective image
of $X$. The following works for covers which are not equipped
with simultaneous parametrizations of their pieces.

**Theorem.** Suppose that in a model of the base theory an
instance of the pure binary assertion fails at $A\subseteq U$.
Suppose $U=\bigcup_{i<\tau}E_i$ and that there is a regular
uncountable cardinal $\mu$ such that
$$
   \ell\left(Z\times E_{i_0}\times\cdots\times E_{i_{k-1}}\right)
       \le\mu
      \qquad (k<\omega,\ i_0,\ldots,i_{k-1}<\tau).
                                                        \tag{3}
$$
The products may have repetitions. Then there is a forcing
extension of an inner model with a further inner model satisfying
the same base theory and the same failed assertion, together with

* $\mathsf U_{d+1}$ if $\mu<\ell(Y)$,
* $\mathsf U_{d+2}$ if $\mu<\ell(U)$.

With just $\mathrm{ZF}$ one can require an amorphous family,
and with dependent choice a countably complete free ultrafilter
on a family whose subsets are countable or cocountable. It suffices
for $\mu$ to be regular uncountable in $H$ below, provided
$\mu\ge\omega_1$ in the dependent-choice case.

**Proof.** Pass to $M=L(U,A,\vec E)$, together with a fixed
surjection $s:Y\to\mu$ or $s:U\to\mu$ as one more base, as
appropriate. Since a member of $\vec E$ is given by its index
and the arguments of $s$ belong to $U$, all descriptions still
reduce to the fixed bases, ordinals, and one member of $U$.
The same is true for constituents of these bases. The finite-type
upper proof therefore gives dependent choice in $M$ if it holds
originally. Condition (3) descends to $M$, and any successful
binary solution in $M$ would be one in the original model.

Use $H=\mathrm{HOD}_{U,A,\vec E,s}^M$, with all bases fixed
and no individual parameters from them. Put $\nu=\omega$ or
$\omega_1$ as in the finite-type upper proof and use
$$
              P=\operatorname{Fn}_{<\mu}(\nu\times\mu,2)^H .
$$
This is wellorderable in $M$. Every $Z$-indexed family of dense
open demands below a condition $p$ has a single common solution.
Describe the family by fixed bases, ordinals and a parameter
$t\in E_a$. Vary this parameter in $E_a$, substituting the
whole cone for malformed families. As in Lemma finite-flat
of [the upper proof](finite-thresholds/upper.tex), start at $p$
and take the first stronger condition meeting some as yet unmet
demand. Mark all demands it meets. Initial segments of the
recursion of length below $\mu$ belong to $H$, so use the first
available lower bound at limits. Running through $\mu$ steps
would give a surjection $Z\times E_a\to\mu$ in $M$, by first
time of service, contrary to (3). No representatives of served
demands are chosen. Thus $P$ adds no subsets of $Z$ and no
countable sequences of members of any old set. In particular the
sorts through $Y$ do not change.

### Dependent choice in the full extension

Here one cannot assume that a new relation on $U$ belongs to
$M$. We supply the argument. As in the finite-type upper proof,
in $M[G]$ every nonempty set is an image of $\eta\times U$
for some ordinal $\eta$, by evaluating an enumeration of the
immediate subnames of a ground name. It therefore suffices to
obtain a branch through each tree of finite $U$-sequences
containing the empty sequence and extending every node. Indeed
for a serial relation choose an initial point and use the least
ordinal index admitting an input for a successor each time.
The finite histories of successful $U$-inputs form such a tree.

Fix a name for such a tree and a condition $p$ forcing these
properties. Work in $M$ and present the name with input $t\in E_a$.
Vary the input throughout $E_a$, using the canonical full-tree
name when $p$ does not force the required properties for an
indicated name. Write $\dot T_w$ for the resulting name at $w$.

Build, in parallel with a descending chain of conditions,
sets $J_k\subseteq\tau^k$ in $H$ of size less than $\mu$ there.
Use $J_0=\{()\}$ and process each $J_k$ in its $H$-order of
length less than $\mu$. For $I=(i_0,\ldots,i_{k-1})\in J_k$
the demand indices are
$$
       (w,v)\in E_a\times\prod_{n<k}E_{i_n}.
$$
Starting at the current condition take the first pair
$(q,j)\in P\times\tau$ in a fixed $H$-wellorder, with $q$
stronger, serving some still unserved index. It serves $(w,v)$
if either $q$ forces $\check v\notin\dot T_w$ or there exists
$x\in E_j$ such that $q$ forces
$\check{(v^\frown x)}\in\dot T_w$. The notation $v^\frown x$
means appending the one entry $x$. Such a pair is always
possible for an individual index. Decide validity, then in the
positive case strengthen to specify an actual successor from the
old set $U$. The latter step uses density for membership in a
check name. No maximum principle is needed.

Take $q$ as the next condition, mark all indices served by this
pair, and place $I^\frown j$ in $J_{k+1}$. Stop processing $I$
when all indices have been served. There are fewer than $\mu$
steps for this $I$ by (3), as the extra factor $Z$ can simply
be ignored. The objects retained along the construction are
conditions and ordinal indices. All predicates used in choosing
them are definable from the fixed bases and ordinals in $M$,
including the predicate of having already been served. Hence
the construction, up to each stage, gives sequences in $H$.
There use regularity and closure to take lower bounds at limits,
and regularity again to bound the number of steps and the size
of $J_{k+1}$. After all finite levels, fewer than $\mu$ steps
have been taken in $H$, so a final common lower bound $q^*$
exists.

Return to the actual $t$. In $M$ consider pairs $(I,v)$ as above
with $I\in J_k$ and $q^*$ forcing $\check v\in\dot T_t$.
The empty pair is present. Each pair has a simultaneous one-step
extension of both entries by the recorded service instruction,
since the invalid alternative is impossible. Dependent choice
in $M$ now gives an infinite sequence of pairs whose second
entries form a branch forced by $q^*$. This argument works
below any strengthening of $p$, and proves the required
dependent choice in the full extension.

### The inner model and the binary constraints

Use the anonymous classes of the finite-type upper proof at
height $\mu$. Keep all the bases of $M$ and adjoin the same
aggregate of translated column lists of length below $\nu$.
Initial-list supports suffice, since $\nu$ is regular in $H$.
In the dependent-choice case countable sequences in the full
extension of elements of this inner model belong to it. Indeed
the full extension has dependent choice by the preceding
argument, and countable lists of old instructions are old by
the dense-demand argument. A single initial list of columns
covers all supports in such a sequence. Permuting two fresh
columns and translating on the bounded overlap now proves the
same ultrafilter assertion as in the finite-type upper proof.
The family lives on $\mathcal P^2(\mu)$. Taking inverse images
along $s$ and then direct images at the next type embeds this
domain into $D_{d+1}$ or $D_{d+2}$ respectively, since the
ground domain of $s$ remains a subset of the corresponding
sort. Finally the wellorderable decision argument of Section 2
rules out a solution to the old binary constraints. $\square$

**Example.** If $\mu$ is regular uncountable, $\ell(Z)\le\mu$
and each $E_i$ separately injects into some ordinal below
$\mu$, then (3) holds. For a putative surjection of the
product, fix the finitely many required injections. For each
tuple in their ranges the image of $Z$ is bounded in $\mu$,
by regularity and the definition of $\ell(Z)$. The number of
tuples is below $\mu$, again a contradiction. This proof
does not choose a sequence of injections in all the pieces.

## 4. The local density version

Retain the notation of Section 3, letting $\mu$ be regular
uncountable in $M$ with $\ell(Z)\le\mu$. Drop (3). Assume that
for every finite tuple $I$ of indices the product
$$
               T_I=Z\times\prod_{i\in I}E_i
$$
(with multiplicities) has a family of at most $\mu$ nonempty
subsets, uniformly ordinal definable in $M$ from the fixed
bases, such that every nonempty subset of $T_I$ ordinal definable
from these bases includes a member of the family. Use a list
indexed by a subset of $\mu$, with every element, including its
position, defined from the bases and ordinals. Require simultaneous
definability of the lists as $I$ varies. Then the conclusions
of the theorem of Section 3 still hold. In particular it is
unnecessary to meet all demands by a single common condition
for all varying inputs.

**Proof.** Call the members of these lists basic sets.
First consider a family of $Z$-indexed demands with input
parameter in $E_a$. Construct in $H$ a descending chain of
length $\mu$. At the position of each basic set in
$Z\times E_a$ choose the first stronger condition meeting a
demand with index somewhere in this basic set. At limits use
lower bounds in $H$. The completed chain belongs to $H$ by
its definition. Hence the set of indices whose demand is
never met on it is ordinal definable from the fixed bases.
If nonempty it contains a basic set, contrary to its assigned
step. For the actual parameter the first times of service,
as the other input varies in $Z$, are bounded below $\mu$.
Otherwise a cofinal map $Z\to\mu$ followed by taking ranks
in its range would contradict regularity and $\ell(Z)\le\mu$.
One condition therefore suffices for the given family.

For dependent choice work again with $\dot T_w$ for $w\in E_a$.
A request at an index tuple $I$ of length $k$ asks that every
demand $(w,v)$ from Section 3 be served somewhere along the
chain. The basic sets for these demands are obtained by
projecting away $Z$ in the lists for $(a)^\frown I$.
This is a basis, since the inverse image of a nonempty
definable set of demands is nonempty and definable.

Use a single chain of length $\mu$. Initiate the empty-tuple
request at time zero. Each initiated request is processed
at $\mu$ many later positions, one per possible basic-set
index. There is at most one new request per position.
For example, in $H$ choose an injection
$h:\mu\times\mu\to\mu$ with $h(\alpha,\beta)>\alpha$,
by a recursion of length $\mu$ assigning distinct available
values above the first argument. The task at $h(\alpha,\beta)$
is to process basic-set index $\beta$ of the request initiated
at $\alpha$, if both exist. At such a step choose the first
pair $(q,j)$ as in Section 3 serving some index in that basic
set, whether or not already served, and initiate the request
for $I^\frown j$. Use $q$ as the next condition. Unused
positions require no change.

The completed chain with its request list belongs to $H$.
For a given request the set of indices never served with
a recorded next index for this request is definable from
the fixed bases and ordinals. It must be empty by the
basic-set argument. In $M$, for the actual $t$, begin with
the empty request and the empty sequence. Whenever a
sequence of appropriately indexed entries has been forced
valid on the chain, choose a recorded next request and
an actual successor whose validity was forced on the
chain. The invalid alternative is incompatible with
the prior decision. Ground dependent choice gives a
branch with such witnesses at each step. The countably
many positions used are bounded below $\mu$ in $M$.
One condition on the chain forces this branch. This proves
dependent choice as before, and the rest of the proof
of Section 3 is unchanged. $\square$

## 5. A sharp polarity theorem at every finite type

**Theorem.** Assume the consistency of $\mathrm{ZF}$. In the
pure membership binary fragment suppose every positive-type
quantifier in the lower matrix is universal in negation normal
form. Integer quantifiers of both kinds may be interleaved
arbitrarily. For either base theory the least conservative rank is
$$
                     \begin{cases}
                     2 & d=1,2,\\
                     0 & d\ge3.
                     \end{cases}
$$
We use the bare typed language with adjacent membership,
same-sort equality and arithmetic. There are no positive-type
terms besides individual variables. At $d\ge3$ the conclusion
persists with any fixed finite arity and finitely many input
and output predicates.

**Proof.** The case $d=1$ is the binary theorem in
[the paper](finite-thresholds/binary.tex). Suppose $d=2$.
Write $U=D_d$, fix an input $A\subseteq U$ and pass to
$M=L(U,A)$. This contains every sort through $D_d$ and
preserves dependent choice if assumed, by the ground argument
in [the finite upper proof](finite-thresholds/upper.tex).

In $M$ use the wellorderable forcing
$$
             P=\operatorname{Fn}_{<\omega}(\nu\times\omega,2),
                      \qquad \nu=\omega_1^M .
$$
Write $g_i$ for its Cohen reals and put
$F=\{[g_i]_{E_0}:i<\nu\}$, using finite changes. Let $R'$
be all the reals of $M[G]$. In this extension form
$$
                       N=L(R',U,A,F).
$$
Here $U,A$ are the original sets, held as parameters.
In particular each ground argument from $U$ is available
in $N$, and the new sort $D_d^N$ contains $U$ by induction.

We verify the additional parameters in the Cohen argument.
Every member of $N$ is given by a level definition from
the displayed bases, ordinals, a member of $U$ and one
member of $R'$. A class in $F$ can be given by any
representative, and all individual constituents of $U,A$
are in $U$ or are one of the bases. Finite tuples are
coded separately in the two sorts. By the antichain argument
of the binary theorem, every real parameter has a name with
a countable ground support. The old $U$-parameter requires
no support at all. Consequently the interchange of two
columns off that support, followed by finitely many bit
changes, shows that a subset of $F$ in $N$ is countable
or cocountable there. The classes on the exceptional
support are countable in $N$ by a real coding a list of
representatives. Also $\nu$ remains uncountable even
in the full extension. Thus $N$ has $\mathsf U_2$.

If $M$ satisfies dependent choice, the full Cohen extension
does by the countable-antichain mixing proof in the binary
theorem. In $M[G]$ every countable list from an old set
$S$ has range covered by a list from $M$. Indeed, below a
condition forcing that the list takes values in $\check S$,
use the fixed wellordering of $P$ to form, for each entry,
a maximal antichain of conditions deciding the particular
old value. Each antichain has at most $2^m$ elements of
size $m$, so the union of their values can be listed in
$M$ using the three integer indices for position, size
and rank in that finite layer. A fixed default handles
unused positions.

For $S=U$ the ground covering list is coded by one member
of $U$ and the sequence of indices into it by a real of
$R'$. Thus the original list is in $N$. For sequences of
ordinals use the same covering fact at a common ordinal
bound, and note that $M\subseteq N$. Sequences of reals
of $R'$ are themselves coded by reals. Choosing countably
many level descriptions in the full extension, with their
ordinal data bounded in advance by least possible codes,
therefore proves $N^\omega\subseteq N$ in $M[G]$. Hence
$N$ has dependent choice.

Suppose the strengthened theory proves the given sentence.
In $N$ take an output predicate $B$ for $A$. Restrict $B$
to the old $U$. The four top predicate bits at old arguments
are unchanged, and the same is true for every atomic
membership or equality test on old individuals. In the full
extension, the truth of the lower matrix in $N$ implies
its truth over the old sorts at the same old arguments.
Indeed this follows by induction in negation normal form.
At positive types keep only the old instances of a universal
quantifier, and at the integer sort use that the domains
are identical, including when an existential integer follows
earlier universal variables. Thus this restriction of $B$
solves the original binary constraints in the full forcing
extension. The wellorderable decision lemma gives a solution
in $M$ and hence in the ground.

For sharpness at $d=2$ take $c_n=\{n\}\in D_1$.
Associate to $x\in D_2$ the real
$r_x=\{n:c_n\in x\}$. This map has the canonical right
inverse $r\mapsto\{c_n:n\in r\}$. Require equal bits at
$x,y$ whenever $r_x E_0 r_y$, and opposite bits when
$r_x,r_y$ are complementary. This is equivalent to
existence of a nice choice set, by pulling back and by
the specified right inverse.

For clarity, the points $c_n$ need not be function terms.
In the arithmetic test on $r_x,r_y$ first put every bit
occurrence in signed form. Replace either sign of the bit
$n\in r_x$ by
$$
 \forall z\in D_1\ 
   \left[(\forall j\in\omega\ (j\in z\leftrightarrow j=n))
              \ \longrightarrow\ \pm(z\in x)\right].
$$
The antecedent uses only number quantifiers. The binary theorem
cited above gives a nice choice set from $\mathsf U_1$, and its
failure consistently with dependent choice. This finishes $d=2$.

We prove the remaining assertion in a stronger form. Fix
$0\le m\le d-3$ and suppose that in negation normal form all
quantifiers of sorts strictly between $D_m$ and $D_d$ in the
lower matrix are universal. Let $k\ge1$ be the arity of the outer
universal tuple in $D_d$. Write $I$ and $O$ for the finite sets
of possible input and output bit vectors at one argument. Thus
an interpretation of the input predicates is a function
$a:D_d\to I$, and similarly for the output $b:D_d\to O$.
Only queries at the $k$ displayed arguments are permitted.

Suppose the sentence is true in a universe of $\mathrm{ZFC}$.
We first show that in that universe there is a single function
$h:I\to O$ such that $b=h\circ a$ works for every $a$.
Put $\mu=|D_m|$ and $Z=D_{d-2}$. By Cantor's theorem
$|Z|>\mu$. Fix disjoint subsets $P_*,P_i$ of $Z$, each of size
greater than $\mu$, with $i$ in a finite index set of size
$k|I||O|$. Put
$$
      u_i=\{t\subseteq Z: |t\cap P_i|>\mu\}\ \in D_d .
$$
These points are distinct. Assign each input vector to
$k|O|$ of the points and extend this assignment arbitrarily to
an input $a_0$. Take a solution $b_0$. For each $v\in I$
there is an output $h(v)$ occurring at least $k$ times on the
selected points carrying $v$.

Suppose $a$ and $(x_1,\ldots,x_k)$ witness a failure of
$h\circ a$. Choose points $(u_{i_1},\ldots,u_{i_k})$ with
exactly the same equality pattern and the same input and
output vectors under $a_0,b_0$. Expand the true negation of
the matrix in negation normal form. At a conjunction keep
both children, at a disjunction keep a true child, at an
existential quantifier keep a witness, and at a universal
quantifier keep all instances. This gives a finite-depth tree
with at most $\mu$ nodes, since universal quantification is
confined to sorts at most $D_m$. These choices are made in
the universe of $\mathrm{ZFC}$.

Let $L$ consist of the $Z$-individuals in this tree and $T$
of its $D_{d-1}$-individuals. Both sets have size at most
$\mu$. Choose distinct $p_t\in P_*\setminus L$ for $t\in T$.
With each $t$ associate
$$
 t'=(t\cap L)\ \cup\ \{p_t\}\ \cup\
          \bigcup_{j\le k,\ t\in x_j}(P_{i_j}\setminus L),
$$
where the tuple is numbered from $1$. The map $t\mapsto t'$
is injective, agrees with $t$ on all tests from $L$, and
has $t'\in u_{i_j}$ exactly when $t\in x_j$. Replace the
displayed tuple by the chosen points, the members of $T$ by
these images, and keep all lower individuals unchanged.
All signed atomic tests in the tree are preserved. The tree
therefore witnesses failure for $a_0,b_0$, a contradiction.

For $m=0$ this conclusion descends to any $\mathrm{ZF}$
universe whenever the sentence is provable in $\mathrm{ZFC}$.
Indeed, if no $h$ worked, choose one offending input and
tuple for each of the finitely many $h$. In the constructible
model with the old $D_d$ and these finitely many inputs as
bases, collapse the transitive closure of the bases to a
countable set by finite conditions. In the extension a real
codes the resulting enumeration and membership diagram, with
distinguished entries for the bases. Its relativized
constructible universe satisfies choice and contains all old
individuals of the relevant sorts. Each old failure persists
there by induction on the negated matrix. Positive-type
quantifiers in it are existential and the integer domain is
unchanged. The finite set of candidate functions $h$ is
absolute, contradicting the preceding result. Thus already
$\mathrm{ZF}$ proves existence of a single such $h$. This
proves the theorem.

The same argument with $m=1$ gives rank $0$ for $d\ge4$
over $\mathrm{ZF}+\mathrm{DC}$ when only the quantifiers at
types above the reals must be universal. Use countable partial
functions from $\omega_1$ into the transitive closure of the
bases, ordered by extension, in the original universe.
Dependent choice and countable closure ensure that no reals
are added. An ordinal code for the diagram of the resulting
enumeration gives a model of choice containing all the old
individuals and exactly the old reals. This suffices for the
same absoluteness induction on the negated matrix.

