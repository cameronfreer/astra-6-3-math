# A density criterion for preserving universal predicates of reals

Write $R=2^\omega$, $\nu=\omega_1$ and
$\Theta=\ell(R)$, the least positive ordinal not a surjective
image of $R$. For $A\subseteq R$ write $\Pi^2_1(A)$ for statements
$$
                 \forall B\subseteq R\ \varphi(A,B)
$$
where $\varphi$ quantifies only over integers and reals.
Finite lists of predicates may be combined using tags.
We allow old real parameters. Write $\mathsf U_n$ for existence
of a free ultrafilter on $V_{\omega+n}$. Thus $\mathsf U_2$
and $\mathsf U_3$ concern $\mathcal P(R)$ and
$\mathcal P(\mathcal P(R))$ up to the usual coding bijections.

**Theorem.** Suppose
$V=L(R,A)\models\mathrm{ZF}+\mathrm{DC}$. Let
$H=\mathrm{HOD}_{R,A}$ with just these fixed set parameters.
Suppose $\lambda<\Theta$ is regular uncountable in $H$ and
there is a uniformly $\mathrm{OD}_{R,A}$ list
$(B_\xi:\xi<\lambda)$ of nonempty subsets of $R$ such that
each nonempty $\mathrm{OD}_{R,A}$ subset of $R$ includes some
$B_\xi$. Then there is a set-forcing extension with an inner
model $W\supseteq V$ with the following properties.

1. $W$ has the same reals as $V$ and agrees with $V$ on every
   $\Pi^2_1(A)$ statement.
2. $W$ satisfies $\mathrm{DC}$ and has a countably complete
   free ultrafilter witnessing $\mathsf U_3$.
3. In $W$ a subset of $\mathcal P(\mathcal P(R))$ is not
   linearly orderable, and each of its subsets is countable
   or cocountable. In particular $\mathrm{DC}_{\omega_1}$
   fails.

One may in addition require $V=L(\mathcal P(\tau))$ for a
successor $\tau$ of an uncountable regular cardinal, that
every set of sets of ordinals be $\infty$-analytic and that
some such set not be $\infty$-Borel.

The density hypothesis holds in a model of $\neg\mathsf U_2$
in which this failure persists to the indicated extension
(§4). In particular the construction gives relative consistency
over $\mathrm{ZF}$ of all the above assertions with
$\neg\mathsf U_2$. It does not establish the hypothesis
for arbitrary $A$ or $\Pi^2_2$ conservativity of $\mathsf U_3$.

## 1. Meeting a family of dense sets

We extend [the density argument](upper-dec14.md) to a full
family of real-indexed requirements. Let $P\in H$ be
$<\lambda$-closed in $H$. Below any $p\in P$, consider a
family $(D_y:y\in R)$ in $V$ of dense open sets on the
cone below $p$.

There is a descending chain $(p_\xi:\xi<\lambda)$ in $H$
below $p$ meeting every $D_y$. Each element of $L(R,A)$
has a definition with the fixed parameters, ordinals and
one real, using finite relative definitions. Vary that
real in a definition of the family, taking the full cone
as default for failed definitions. Pair the two real variables
by a fixed coding to obtain a uniformly $\mathrm{OD}_{R,A}$
family $(D'_z:z\in R)$ covering the original demands.
At stage $\xi$ use the first stronger condition in an
$H$-wellordering that belongs to $D'_z$ for some $z\in B_\xi$.
At limits below $\lambda$ take the first lower bound before
making the next choice. The sequences of conditions belong
to $H$ by the fixed-parameter definition, so closure in $H$
suffices. The entire chain of length $\lambda$ also belongs
to $H$. Consequently the set of $z$ whose demand was missed
is $\mathrm{OD}_{R,A}$. If nonempty it includes a $B_\xi$,
contradicting the step at $\xi$. We assert no common lower
bound at the end.

It follows that $\operatorname{cf}^V(\lambda)>\omega$.
Otherwise fix a strictly increasing cofinal map
$s:\omega\to\lambda$ in $V$. Apply the preceding argument to
$P=(2^{<\lambda})^H$ ordered by end extension and the demands
$$
       D_z=\{q:\exists n\ (s(n)<\operatorname{dom}(q)
                               \ \land\ q(s(n))\ne z(n))\}.
$$
These are dense, even though $s$ need not be in $H$, since
one may extend to any fixed ordinal height below $\lambda$
and set a specified bit. Fill unused places in the union
of the chain by zeros and call the result $g$. The demand
for $z(n)=g(s(n))$ was missed, a contradiction. In
particular $\nu\le\lambda$.

For any countably many dense demands in $V$ encode them as
a repeating $R$-indexed family. The first indices where
they are met have supremum below $\lambda$. A single
condition on the chain meets them all. Thus $P$ adds no
countable sequences of members of any fixed old set, by
taking demands that decide the individual values. This
applies in particular to ordinal sequences and reals.

## 2. Reflection of existential witnesses

Let $p$ force $\varphi(A,\dot Y)$ for a name for a subset
of $R$, where $\varphi$ is as in the theorem. Suppose $P$
is as in §1. There is already a $Y^*\subseteq R$ in $V$
satisfying $\varphi(A,Y^*)$.

In fact use the following demands below $p$, indexed by
finite tuples of reals, integers and syntax positions. Combine
them into one family indexed by $R$.

* For every $r\in R$ decide $r\in\dot Y$.
* For each subformula and each ground tuple for its free
  variables, decide that instance of the subformula.
* Express the quantifiers using negation and existential
  quantifiers. For each existential instance require that
  the condition either force its negation or force the
  instance of its matrix at some particular ground witness.

These are dense. The third family uses that $P$ adds no reals.
After strengthening to force existence, the forcing theorem
permits a further strengthening forcing a ground witness,
because the domain is a fixed ground set. There is no need
for a simultaneous choice of witness names. Use the chain
of §1 and declare $r\in Y^*$ iff a member of that chain
forces $r\in\dot Y$. Every instance has exactly one sign
decided on the chain. Induction on syntax shows the sign
equals its truth at $Y^*$. For an affirmative existential
instance the particular witness is supplied by the third
family. For a negative instance no matrix at a ground witness
can have been affirmed on this descending chain. The domain
is exactly the old domain. This proves the claim.

Consequently $V[G]$ for $G$ generic by $P$ agrees with $V$
on every $\Pi^2_1(A)$ statement. The same holds in each
intermediate inner model containing $V$, by the identical
real sort and downward passage of a universal assertion.
One uses a separate chain for each attempted counterexample.
No forcing axiom for all families at once is claimed.

This also gives dependent choice in $V[G]$. The assertion of
dependent choice for relations on subsets of $R$ is of the
displayed universal form, coding the relation by a predicate
on $R$ and the dependent sequence by one real. Every set
in $V[G]$ is covered by a map from $\eta\times R$ for some
ordinal $\eta$, with a fixed default for invalid inputs
when the set is nonempty. To see this, cover the set of
immediate subnames of a ground name by such a map in $V$,
using finite relative descriptions and a common bound on
the ordinal data. Evaluate at $G$. For an arbitrary serial
relation in $V[G]$, start at an initial point and at each
step use the least ordinal index admitting a real representing
a permissible successor. The valid finite histories of these
real inputs form a serial problem on a subset of $R$, using
the fixed coding of finite tuples. Its solution reconstructs
a solution of the original problem.

## 3. The third-rank witness

Take
$$
 P=\operatorname{Fn}_{<\lambda}(\nu\times\lambda,2)^H,\qquad
 D=\{h\in H:h\subseteq\lambda\text{ bounded}\}.
$$
Both $\lambda$ and $\nu$ are cardinals in $H$, and $\nu$
is regular there. This $P$ has the closure of §1. For
$G$ generic let $g_i\subseteq\lambda$ be its columns.
The ordinals $\lambda,\nu$ still have uncountable cofinality
in $V[G]$, since countable ordinal sequences are unchanged.
Distinct columns disagree unboundedly by density.

Let $\mathscr L$ be all tuples
$$
         (g_{s(j)}\oplus h_j:j<\beta),
        \quad 0<\beta<\nu,\quad
        s\in\operatorname{Inj}^H(\beta,\nu),\quad
        \vec h\in(D^\beta)^H .
$$
Set $W_0=L(R,A,\mathscr L)$ inside $V[G]$. This contains
$V$. The aggregate is invariant under $H$-permutations of
the columns followed by joint bounded shifts in $(D^\nu)^H$.
Every individual parameter from its transitive closure
is obtained from some initial block $(g_i:i<\beta)$ with
$\beta<\nu$ and ground instructions, since each list $s$
has bounded range. This applies also to finite relative
descriptions of arbitrary objects of $W_0$.

In $V[G]$ we have $W_0^\omega\subseteq W_0$. Indeed
dependent choice there gives descriptions of the members of
a sequence. The ordinal data can first be bounded by taking
least ordinal description data for each term. The sequence
of instructions, ordinals and individual real parameters is
old by §1. All the initial blocks used are covered by a
single initial block of length below $\nu$. Recovering the
terms in $W_0$ by set-level satisfaction gives the sequence.
Therefore $W_0$ satisfies dependent choice.

Now put
$$
                     F=\{g_i\oplus D:i<\nu\}.
$$
This family belongs to $W_0$ by its definition on length-one
blocks. Let $Y\subseteq F$ have a definition supported on
an initial block of length $\beta$. If two indices outside
$\beta$ gave opposite membership decisions, take a condition
forcing the two decisions. Transpose the two indices and
correct the overlap disagreements by bounded shifts in $H$,
trivial on the supporting block. The correction belongs to $H$
because both low conditions do and each section of their
domains is bounded. The moved condition is compatible with
the original one, fixes the parameters and interchanges
the two classes. This is a contradiction. The same
transposition of two arguments excludes a strict linear
order on $F$.

The whole family has size $\nu$ in $V[G]$ whereas the classes
inside any such $\beta$ form a countable family in $W_0$.
Consequently every subset in $W_0$ is countable or
cocountable. The cocountable ultrafilter is free and
countably complete by dependent choice. No $\nu$-sequence
of distinct members exists, since its range could be split
into two uncountable pieces. Yet each shorter injective
history can be extended, so $\mathrm{DC}_\nu$ fails.
A fixed surjection of $R$ onto $\lambda$ in $V$ gives an
injection of $\mathcal P(\lambda)$ into $\mathcal P(R)$ by
taking inverse images. The corresponding direct-image map
at the next level embeds $F$ in $\mathcal P(\mathcal P(R))$.
Transport the ultrafilter and family by this map.

This gives the first three conclusions. To obtain also the
assertions about $\infty$-analyticity and the power-set
base, use [the rank theorem](u4-dc-rank-dec14.md) over
$W_0$. It applies because $W_0=L(X)$ for the transitive
closure $X$ of the singleton of the base tuple
$(R,A,\mathscr L)$. Protect a rank above the real sort,
all its relevant power sets, the transported family and
ultrafilter, and all subsets and functions involved in
the family conclusions. The resulting $W$ retains these
properties, satisfies dependent choice and has the
additional assertions. The application is relative to
$W_0$ and uses a further set forcing there.

## 4. A case with no ultrafilter at the second rank

Use the Cohen example in [the lower-rank note](dc-u2-lower-dec14.md)
with a further predicate recording the following whole orbits.
Over $L$ add $\nu=\omega_1^L$ Cohen reals by finite partial
functions on $\nu\times\omega$, and let $z=(z_i:i<\nu)$ be
the resulting array. Use $R$ for all reals of $L[z]$. The
finite $\Delta$-system argument gives the countable chain
condition. Thus $\nu$ remains $\omega_1$, and every real
has a name in $L$ using only a bounded initial segment of
the columns. Indeed countable maximal antichains suffice
to decide its bits.

For each $\alpha<\nu$ put
$$
 \begin{aligned}
   R_\alpha&=R\cap L[z\restriction\alpha],\\
   D_\alpha&=\{(z\restriction\alpha)\oplus e:
                               e\in (2^{\alpha\times\omega})^L\}.
 \end{aligned}
$$
Code both sequences by one predicate $A\subseteq R$. For
$R_\alpha$ use a pair consisting of a wellorder code of
type $\alpha$ and a real. For $D_\alpha$ use the same
wellorder code and the array along that wellorder, represented
by a real. Include all presentations, tagged by the two sorts.
Thus the actual sets $R_\alpha,D_\alpha$ are uniformly
definable from $A$ and $\alpha$. Any constructible flip array
on the full product preserves this predicate. For the first
sequence each initial array generates the same model, and
for the second each orbit is unchanged.

Set $V=L(R,A)$ in $L[z]$. All reals are present and
$\omega_1^V=\omega_1^L$. Dependent choice holds in $V$.
In the outer choice model, choose real parameters successively
for permissible points of a serial relation in $V$, using
the least ordinal description in $V$ admitting a real
witness at each step. The real parameter sequence is coded
by one real in $V$. Recomputing those least data in $V$
recovers the solution.

No nice choice set exists in $V$. Here such a set is
invariant under finite changes and contains exactly one
of each pair of bitwise complements. Otherwise describe one
using $R,A$, ordinal data and a real with a name supported
on a bounded set of columns. Take a fresh column and a
condition forcing a definite answer on that column for
the defined nice set. A constructible flip at this column
on a tail beyond the assigned bits fixes the condition,
the parameters and the defined set, and changes this column
to its complement modulo finite, a contradiction.

The density hypothesis of the theorem holds at $\lambda=\nu$.
For each $\alpha<\nu$ take all nice names $t\in L$ for a
real on the first $\alpha$ columns, given by countable
antichains for its bits. For each finite condition $p$ there
use the locus
$$
                        \{t[h]:h\in D_\alpha,\ p\subseteq h\}.
                     \tag{1}
$$
These loci are nonempty, since a finite flip suffices to
realize $p$. They are uniformly $\mathrm{OD}_{R,A}$ by a
constructible enumeration of the triples $(\alpha,t,p)$
of length $\nu$, using CH in $L$. There are only countably
many conditions on each fixed countable initial segment
in $L$, and its nice names are coded by constructible reals
using a constructible enumeration.

Let $S$ be a nonempty $\mathrm{OD}_{R,A}$ set of reals in
$V$ and take $y\in S$. Choose a nice name for $y$ over
an initial array and fix the ordinal definition of $S$ in
$V$. A condition in the actual generic forces membership
using this name and the interpretation of the definition
in $L(R,A)$. Enlarge $\alpha$ to include all columns of
that condition and the name, using the lifted nice name
on the longer initial product. If $h\in D_\alpha$ extends
$p$, translate the actual generic on this initial segment
by its constructible difference from $h$, leaving other
columns alone. The new generic meets $p$, yields the same
full extension, $R,A$ and $S$, and evaluates the name to
$t[h]$. Thus (1) is included in $S$. This proves density.
The inequality $\nu<\Theta$ holds by the usual real codes
for countable ordinals.

Apply the theorem. Absence of a nice choice set is
$\Pi^2_1$ and persists in $W$. The same real sort and the
old predicate give
$$
              R=\bigcup_{\alpha<\nu}R_\alpha,\qquad
                    |R_\alpha|\le\nu\quad(\alpha<\nu)
                         \quad\text{in }W .
$$
For each separate $\alpha$, a constructible enumeration
of $\alpha$ represents its initial array by a real $x$.
Then $R_\alpha=R\cap L[x]$, so the bound follows from
CH in $L[x]$ and the common $\omega_1$. The wellorderings
of the sections are not being chosen simultaneously.

For completeness, the following direct argument proves
$\neg\mathsf U_2$ in $W$. A free ultrafilter on $\omega$
would itself be a nice choice set. In its absence every
ultrafilter is countably complete by pushing forward along
the first failed member of a sequence of large sets on
the positive set where their intersection fails. Every
ultrafilter on $R$ is therefore principal by the countable
bit tests. Since $\nu$ injects into $R$ by constructible
real codes, every ultrafilter on $\nu$ is principal too.

If every ultrafilter on a set $S$ of ordinals is principal,
the same is true on $\mathcal P(S)$. Given an ultrafilter
there, let $b$ consist of the coordinates whose membership
test is large. If the singleton of $b$ is not large, the
first differing coordinate on its complement gives a free
ultrafilter on $S$. In particular this applies to $\nu$,
hence by injection to $\mathcal P(R_\alpha)$ for each
$\alpha$. An ultrafilter on $\mathcal P(R)$ must concentrate
on one restriction to each $R_\alpha$. These restrictions
agree on overlaps and determine a unique $b\subseteq R$.
If it does not concentrate on $b$ itself, push forward
on the complement by the least $\alpha$ with differing
restriction to obtain a free ultrafilter on $\nu$.
This proves the desired contradiction.

Therefore the theorem realizes a countably complete
$\mathsf U_3$ with $\mathrm{DC}+\neg\mathsf U_2$, even with
the additional requirements there.

## 5. Why preserving the whole old power set would fail

Here is a separate obstruction in any $V=L(R,A)$ for
$A\subseteq R$. There is a family $(Z_\alpha:\alpha<\Theta)$
covering $\mathcal P(R)$ such that every nonempty $Z_\alpha$
is a surjective image of $R$, and $\Theta$ injects into
$\mathcal P(R)$.

For the injection use the first ordinal data admitting
a definition of a surjection $R\to\alpha$ on some real
parameter for each $0<\alpha<\Theta$, keeping $R,A$ fixed.
Varying that parameter as another real input gives an
individual surjection defined uniformly in $\alpha$, using
a default for incorrect parameters. The prewellorderings
on $R$, coded by subsets of $R$, together with a special
empty code give the injection.

For the family use $Z_\alpha=\mathcal P(R)\cap L_\alpha(R,A)$.
For each fixed $\alpha<\Theta$ finite relative definitions
and a surjection of $R$ onto the ordinal indices cover the
level by a surjection from $R$. At the lowest levels use
only the finite base descriptions. To see coverage, take
$Y\subseteq R$ and a sufficiently large reflecting set level
of the hierarchy containing $Y,R,A$. Take an elementary hull
there of all individual reals and $R,A,Y$, of size at most
a surjective image of $R$. Explicitly, each element has an
ordinal template with a real parameter. For each formula
and tuple of parameters already present, add every witness
obtained from the least ordinal template admitting any real
input giving a witness. This is a uniform operation on the
existing parameters and a real. Iterating through the
integers and using the fixed coding of finite tuples of
reals gives the hull and the required surjection. One uses
no countable choice of surjections.

Its collapse fixes all reals and $R,A,Y$. Its ordinal height
$\delta$ is below $\Theta$ by the surjection. For the
condensation step the reflecting level can be chosen to
satisfy that each element belongs to some relative level
and that the relative levels through any one of its
ordinals are given there by the usual recursion with
set-level satisfaction. The transitive collapse has those
same properties by elementarity. Its computations of
$L_\eta(R,A)$ agree with the true ones for $\eta<\delta$,
by induction since it has the same transitive base. Thus
$Y$ belongs to a relative level with index below $\Theta$.

Suppose now an outer model has exactly the same reals and
subsets of $R$ as $V$, and satisfies $\neg\mathsf U_2$.
Then it satisfies $\neg\mathsf U_3$. In fact the same
family still covers, and the old injections of
$\mathcal P(Z_\alpha)$ and $\Theta$ into $\mathcal P(R)$
are available, interpreting the former by inverse images
along the individual old surjections. To be precise, for a
new subset of $Z_\alpha$ its inverse image is a subset of
$R$ and hence old, so the subset itself is old. An ultrafilter
on $\mathcal P(\mathcal P(R))$ must therefore have a
principal restriction to every $Z_\alpha$. These principal
points agree on overlaps. Unless their union is itself a
principal point, the least index of disagreement yields a
free ultrafilter on $\Theta$, again impossible.

In particular the model in §4 necessarily adds some new sets
of reals despite agreeing on all the stated universal predicates
of the old $A$. The distinction between this form of agreement
and full preservation of $\mathcal P(R)$ is essential.
