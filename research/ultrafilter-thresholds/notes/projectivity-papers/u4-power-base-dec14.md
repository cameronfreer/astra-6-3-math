# A power-set base for the conservative rank-four ultrafilter extension

This note strengthens the upper bound of
[the ultrafilter manuscript](anonymous-sigma4-paper/main.tex). It uses
the affine tree argument from [the countable-cover appendix](../projective-countable-cover.md),
with two changes. The auxiliary choice model need not be constructible,
and a separate high coordinate is assigned to **each representative**
of an anonymous low class. We give the details since a choice of one
representative per class would destroy the symmetry that supplies
the ultrafilter.

**Theorem.** The following theory is projectively conservative
over $\mathrm{ZF}$:
$$
   \mathrm{ZF}+\mathsf U_4+
        \exists\lambda\in\mathrm{Ord}\ 
                         V=L(\mathcal P(\lambda)).
$$
One can require that $\lambda$ be the successor of an uncountable
regular cardinal, and that $\mathsf U_4$ be witnessed by the cofinite
ultrafilter on an amorphous subset of $\mathcal P^3(R)$. The theory
remains conservative with the further assertions $\mathrm{KWP}_2$,
$\mathrm{KWP}_1^*$, $\neg\mathrm{KWP}_1$ and
$\mathrm{SVC}(\mathcal P(\lambda))$ for the same $\lambda$.

Here $R=2^\omega$. The convention for $\mathrm{SVC}(X)$ is that
every nonempty set is a surjective image of $\alpha\times X$ for
some ordinal $\alpha$. The first surjective Kinna–Wagner principle
allows $\mathcal P(\alpha)$ as the surjecting domain, and the $j$th
injective principle uses $\mathcal P^j(\alpha)$ as the target.

The construction preserves the original reals. After passing first
to $V=L(R)$ it also preserves that model's $\mathcal P(R)$. The
passage to $L(R)$ itself need not preserve $\mathcal P(R)$ from
an arbitrary initial universe.

## 1. The low forcing and an auxiliary ground of choice

Pass to $V=L(R)$ and put
$$
 \theta=\Theta^V,\quad H=\mathrm{HOD}^V,\quad
 P=\operatorname{Add}(\theta,\theta)^H,\quad
 D_0=\{d\subseteq\theta:d\in H,\ d\text{ bounded in }\theta\}.
$$
We use partial binary functions with domain of $H$-size below
$\theta$ on $\theta\times\theta$, and order by extension.
The upper-bound argument of the manuscript gives regularity of
$\theta$, an injection $\theta\hookrightarrow\mathcal P(R)$ in
$V$, and no new reals after forcing with $P$.

In fact $P$ adds no subsets of the ground $R$. To decide a name
for such a subset on a cone, let $D(r)$ be the dense open set of
conditions deciding membership of $r$. The family $(D(r):r\in R)$
is definable from ordinals and one real $x_*$. Vary that real to
obtain $D(x,r)$, with the full cone substituted for bad definitions.
Along a descending chain choose the first available extension in
the $H$-order meeting $D(x,r)$ for some still uncovered pair, and
mark all pairs covered by this extension. At limits below $\theta$
use the first lower bound in $H$. The construction is ordinal
definable using parameters in $H$, so every partial chain belongs
to $H$. A run of length $\theta$ would give a surjection of
$R^2$ onto $\theta$ by first coverage, with a default for missed
parameters. Thus a lower bound after fewer than $\theta$ steps
decides the whole subset. The same proof works for functions
$R\to\mathrm{Ord}$, by using the dense sets deciding values.

Fix in $H$ a set of ordinals $E$ coding $P$, its order, and
$D_0$ by a wellfounded extensional diagram. Let
$$
        J\subseteq\operatorname{Fn}(\omega,R,{<}\omega)
$$
be generic over $V$ and write $M=V[J]$. There is a real $z$ coding
the generic enumeration of $R^V$, and $M=L[z]$. Indeed the
enumeration recovers its range $R^V$ and the filter $J$, so
$L[z]$ contains $V$ and $J$. Put
$$
                        K=\mathrm{HOD}_E^M .
$$
Then $K\models\mathrm{ZFC}$ and
$$
              P,D_0\in K,\qquad K\subseteq H\subseteq V.
$$
The first assertion follows by collapsing the coded diagram.
For the inclusion, the collapse is weakly homogeneous by finite
permutations of $\omega$. Every set of ordinals definable in
the extension from $E$ and ordinals is therefore defined already
in the ground by the forcing relation. Every member of $K$ can
be coded by such a set of ordinals using the canonical relative
HOD order on its transitive closure. Since $E\in H$, the collapse
of each resulting code is in $H$. This also permits using $K$ as
a definable class of $V$, with $E$ as parameter, by the homogeneous
forcing definition.

There is a set forcing $T\in K$ and a $K$-generic $t$ with
$M=K[t]$. To see this, in $M$ enumerate the nonempty
$\mathrm{OD}_E$ subsets of its reals by least ordinal definition
codes without repetitions. Code inclusion on their ordinal indices
and the indices of the individual bit tests. The order and these
tests belong to $K$. The indices of sets containing $z$ form a
generic filter on this order. For a dense set in $K$ any nonempty
remainder outside its decoded union would be a nonempty
$\mathrm{OD}_E$ condition with no stronger member of the dense set.
The generic recovers $z$, giving $M=K[t]$.

Only the auxiliary model contains this collapse enumeration.
The final inner model will be taken inside an extension of $V$
from which $J$ is absent.

## 2. A high preparation and the small-forcing comparison

Take a regular uncountable $\rho$ in $K$ larger than $\theta$ and
the $K$-sizes of $P,T,D_0$. We will need
$$
       \rho^{<\rho}=\rho,\qquad \lambda=\rho^+,\qquad
       \diamondsuit(S^\lambda_\rho)
$$
in the prepared choice ground. Both preparations below are set
forcings in the respective choice grounds.

First force with binary initial segments of length less than $\rho$,
ordered by extension, and denote the resulting subset of $\rho$
by $a$. Closure preserves regularity and adds no shorter binary
sequences. Every ground binary sequence of length below $\rho$
occurs as a block of $a$ by density. Thus $2^{<\rho}=\rho$ and
$\rho^{<\rho}=\rho$ by regularity. Compute $\lambda=\rho^+$ now
in $K[a]$. Possible changes to higher ground cardinals in the
first preparation are harmless.

Next force over $K[a]$ by initial segments of length below $\lambda$
of a sequence $(d_\alpha:\alpha\in S^\lambda_\rho)$ with
$d_\alpha\subseteq\alpha$. This poset is $<\lambda$-closed.
Its union $d$ is a diamond sequence. Given names for a subset
of $\lambda$ and a club, extend any condition through $\rho$ steps,
at each step deciding a longer initial segment of the subset,
as well as a point of the club beyond the previous bounds.
Increase the condition lengths, decision bounds and club points
alternately beyond one another. At limits take unions. Their
common supremum $\alpha$ at the end has cofinality $\rho$, is forced
into the club, and the prescribed values below it decide the
subset up to $\alpha$. Assign that subset to $d_\alpha$. This
establishes the required density. Use the notation
$$
                         K_0=K[a,d].
$$
The subscript here denotes the prepared model and is unrelated
to the finite bases of the lower-bound construction.

We record the comparison used at each high step. Initially
$\widehat V=V,\ \widehat K=K$. At a step with a fixed actual
poset $S\in\widehat K$ which is $<\rho$-closed there, suppose
$$
      \widehat K\subseteq\widehat V,\qquad
      \widehat V[J]=\widehat K[t].
$$
Force with $S$ over this common outer model, obtaining $s$.
Then the new pair $\widehat V[s],\widehat K[s]$ has the same
property, and $J,t$ are still generic over the respective new
grounds by the product theorem. Use this for the two preparations
and, below, one further fixed poset over $K_0$. Take the low
$P$-generic $G$ last over the common outer model. By factoring
the products, at **each** preceding step $G$ and the generic for
that step are mutually generic over the preceding common outer
model. All the posets at a step are actual ground sets there.
No regularity of $\rho$ or closure of $S$ in $\widehat V$ is assumed.

At such a step the $S$-generic adds no reals over
$\widehat K[t,G]$. Indeed first force with $S$ over $\widehat K$
and then with $T\times P$, whose size in $\widehat K$ is below
$\rho$. A name for a real in this last forcing can be coded
by a subset of $\omega\times T\times P$ using the conditions
forcing each bit. Closure in $\widehat K$ leaves these codes
unchanged. Since $J$ enumerates $R^V$, the same conclusion holds
for subsets of $R^V$ in the comparison of these two outer models.

Now any subset of $R^V$ in $\widehat V[s,G]$ belongs also to
$\widehat K[t,G]=\widehat V[J,G]$. The intersection calculation for
the mutually generic $J,s$ over $\widehat V[G]$ puts it in
$\widehat V[G]$. For completeness, when a product condition forces
two component names for subsets of a fixed ground set to be equal,
the condition on either side decides each individual membership.
Two contrary decisions would be compatible with a single decision
on the other side. Separation in the common ground gives the
claimed subset. The same reasoning applies to reals. Induction,
starting from §1 for the low extension, proves that the entire
extension of $V$ omitting $J$ has no new reals or subsets of $R^V$.

In all later uses the forcing $T\times P$ over a high choice
extension is small, of size below $\rho$. One elementary consequence
will be useful. A forcing of size below the regular cardinal $\mu$
cannot add a subset of $\mu$ all of whose proper initial segments
are old. In the extension, for every $\alpha<\mu$ some condition
of the generic decides the restriction to $\alpha$ as a ground
object. A single condition works at unboundedly many $\alpha$
by regularity, and its decisions recover the subset in the
ground. This applies also to branches through old binary trees
of height $\mu$ with ground nodes.

## 3. Trees indexed by high columns

Work in $K_0$. Write
$$
 C=2^{<\rho},\quad D=\{b\in2^\rho:\operatorname{supp}(b)
                  \text{ is bounded in }\rho\},\quad
 I=\theta\times D_0,\quad E_*=\theta\times 2 .
$$
Here $D$ is computed in $K_0$ and acts on $C$ by translation.
We identify subsets with characteristic functions and write $\oplus$
for symmetric difference. We have $|C|=|D|=\rho$ and
$|I|,|E_*|<\rho$. The full product $C^I$ is $<\rho$-closed,
has size $\rho$, and preserves $\rho,\lambda$.

**Tree lemma.** There is a family of $C$-names
$(\dot T_e:e\in E_*)$ with the following properties.

1. For $b$ generic by $C$, $T^b_e$ is a normal binary tree of height
   $\lambda$, splitting at each successor, with levels of size at
   most $\rho$. It is closed under unions of increasing chains
   of length below $\rho$. Every level is closed under ternary XOR.
   The difference of any two nodes at the same level, padded with
   zeros above that level, translates the tree onto itself.
2. $T_e^{b\oplus u}=T_e^b$ as actual trees for every $u\in D$.
3. In an extension by $C^I$, consider any list $(b_l,e_l)_{l<\zeta}$
   of length $0<\zeta<\rho$, where each $b_l$ is $C$-generic over
   $K_0$ and the pairs $([b_l]_D,e_l)$ are distinct. The full
   product of the corresponding trees has the $\lambda$-chain
   condition and adds no sequences of ordinals of length below
   $\lambda$.

**Proof.** For clarity, the argument for clause 3 deals with all
such generics in the $C^I$-extension, including generics that are
not columns. At each constructed level $\beta$ and for each $e$,
choose $C$-names $t_{e,\beta,\eta}$, $\eta<\rho$, enumerating the
level with repetitions. The set of nodes will be invariant under
the action of $D$. The enumeration need not be invariant.

Start with the empty sequence. At successors include both extensions
of every node. At limits of cofinality below $\rho$ take all branches
in the $C$-extension through the earlier tree. There are at most
$\rho$ by $\rho^{<\rho}=\rho$ and the cofinality bound, properties
preserved by $C$. At such limits normality follows by constructing
a chain along a cofinal sequence and using closure at shorter
limits. Invariance holds because the shifted arguments give the
same extension and the same earlier tree.

At a limit $\alpha<\lambda$ of cofinality $\rho$, we shall choose
a single $C$-name $h_e$ for a cofinal branch through the earlier
levels for each $e$. Let $G_e^b(\alpha)$ be the group of finite
sums of padded differences of pairs of nodes at common levels
below $\alpha$ in $T_e^b$, padded to length $\alpha$. Set the new
level at $\alpha$ equal to
$$
 \left\{v\oplus\bigoplus_{u\in F}h_e[b\oplus u]:
       v\in G_e^b(\alpha),\quad F\in[D]^{<\omega},
                                      \quad |F|\text{ odd}\right\}.
 \tag{1}
$$
Earlier affine closure and the padded translations ensure these
are branches. There are at most $\rho$ of them. Translation of
$b$ permutes the finite sets $F$ and preserves the level. Every
earlier node extends to this level by translating one branch with
the difference between its restriction and that node. The level
is ternary-closed and invariant under earlier padded differences.
Differences of two new nodes act on the new level by ternary
closure, and on earlier levels by the same property of those
levels. The successor and small-cofinality steps preserve these
properties as well. This proves the structural induction for
any choice of the branch names as stated.

We explain how to choose them to obtain clause 3. In the full
product of fewer than $\rho$ trees one can work with tuples at a
common level since these are dense. Use the diamond sequence to
guess, at $\alpha$ of cofinality $\rho$, a condition $p_*$ of
$C^I$, a list of $C^I$-names $\dot b_l$ and labels $e_l$ as in
clause 3 forced to have the specified properties below $p_*$,
and a name for a maximal antichain restricted to heights below
$\alpha$. The condition and the list of names have codes of
size at most $\rho$, since each bit has a name given by the
conditions forcing it and $|C^I|=\rho$. Genericity over the ground
can be expressed using the ground set of dense subsets of $C$.

For the antichain name use the relation on triples
$(\beta,\vec\eta,p)$ saying that $p\le p_*$ forces
$$
           (t_{e_l,\beta,\eta_l}[\dot b_l]:l<\zeta)
$$
to belong to the antichain. The index lists at a given level are
ground objects by closure. Encode the fixed data and this relation
by a subset of $\lambda$ using a bijection of the disjoint sum of
a $\rho$-sized set and $\lambda\times\rho$ with $\lambda$. At
a club of $\alpha$ the restricted code gives exactly the list and
the part of this relation at $\beta<\alpha$, by closure under
the coding and decoding functions. A guess is used only when the
decoded name is forced below $p_*$ to give a maximal antichain
of the earlier product. Validity depends just on the earlier
levels. For a true maximal antichain there is a club of valid
restriction heights. For each height $\beta$ and each index list
and $p\le p_*$ choose a stronger condition forcing a compatible
antichain member and its height. There are at most $\rho$ choices
at that $\beta$. Take closure points of the supremum of successors
of these heights. Thus every potential maximal antichain is
guessed at a valid stage.

For a valid guess, build each $h_e$ by a $\rho$-step chain of
$C$-names $u_e$ for nodes on increasing common heights below
$\alpha$, arranged cofinal in $\alpha$. Use unions at shorter
limits. Schedule all the following requests.

* A condition $p\le p_*$ in $C^I$.
* For each $l<\zeta$, an odd finite set $F_l\subseteq D$ and
  a formal finite sum $v_l$ of padded differences of earlier
  nodes at argument $\dot b_l$, specified by levels and indices.

There are at most $\rho$ requests. At one request advance to a
height $\gamma$ covering all levels in the formal sums. In the
$C^I$-extension the provisional tuple has coordinates
$$
 (v_l\restriction\gamma)\oplus
                 \bigoplus_{u\in F_l}u_{e_l}[b_l\oplus u].
$$
Strengthen $p$ to put all arguments $b_l\oplus u$ with a fixed
label $e_l$ into pairwise disjoint ground cylinders. Distinctness
follows from the hypothesis on $([b_l]_D,e_l)$ and the use of
distinct shifts within each finite set. There are fewer than
$\rho$ arguments and $C^I$ adds no sequences of ordinals of length
below $\rho$, so such a list of separating prefixes can be fixed
by strengthening. By maximality and normality, strengthen again
to get a height $\gamma'$ strictly between $\gamma$ and $\alpha$
and a name for an extending tuple $(w_l:l<\zeta)$ there above a
member of the guessed antichain.

For each $l$ choose one distinguished $u_l^*\in F_l$. Extend the
other terms $u_{e_l}[b_l\oplus u]$ arbitrarily to nodes $w_{l,u}$
at $\gamma'$. Prescribe the distinguished extension by
$$
    w_{l,u_l^*}=w_l\oplus(v_l\restriction\gamma')
                  \oplus\bigoplus_{u\in F_l\setminus\{u_l^*\}}
                                  w_{l,u}.
$$
It extends the old term and belongs to the right tree by affine
closure, invariance and the padded translations. Even though it was
computed in the product extension, it is a node of the tree from
the single shifted argument $b_l\oplus u_l^*$. Hence each required
node has a level index in its own shifted presentation. Strengthen
once more to fix this whole list of indices by closure.

To obtain the new single-argument $C$-name for each $e$, use on
each assigned cylinder the specified level index interpreted at
the argument, provided the result extends the old node. Outside
the assigned cylinders, or if this extension test fails, use the
first indexed extension of the old node. These are legal names
on all arguments. On the strengthened product condition they give
exactly the prescribed tuple at $\gamma'$. This success persists
under extension. At an invalid guess merely build cofinal branch
names by the same normal extension and limit rules.

After $\rho$ steps the union names give the required $h_e$. For
each formal tuple in (1), conditions forcing extension of an
earlier member of the guessed antichain are dense below $p_*$.
The formal descriptions exhaust the product level since the
lists of indices involved have length below $\rho$. Consequently
the guessed antichain is confined below its sealing level. This
gives the $\lambda$-chain condition since every product level has
size at most $\rho$.

Finally, fewer than $\lambda$ maximal antichains of the common-level
product together are bounded in height by regularity and the chain
condition. Every sufficiently high tuple therefore extends a member
of each. Using antichains deciding entries proves the asserted
distributivity. A single such tree has no cofinal branch, since
the immediate off-branch alternatives would form an antichain of
length $\lambda$. This proves the lemma. $\square$

The names can be presented by their node-bit tables of size at
most $\lambda$ in $K_0$. Fix this presentation. Its coordinates
are $e,\beta,\eta,\gamma,p$ for $\gamma<\beta<\lambda$ and $p\in C$,
with $p$ forcing the indicated bit to be one. All these tables,
the order and elements of $C$, and the list of its ground dense
sets can be treated as fixed parameters in $K_0$. In particular
$2^\rho=\lambda$ in $K_0$, since the diamond sequence guesses every
subset of $\rho$ as a restriction at some later stage.

## 4. The last high forcing and its automorphisms

Over $K_0$ force first by $C^I$, with columns $b_u$ for $u\in I$.
Distinct columns disagree unboundedly by density. Put
$N=K_0[(b_u:u\in I)]$. Over $N$ use the full product of the trees
$T_e^{b_u}$ for $(u,e)\in I\times E_*$, obtaining branches $v_{u,e}$.
Write $Q$ for this two-step forcing in $K_0$ and $q_*$ for the
resulting generic. It has a $<\rho$-closed presentation in $K_0$.
The first step is closed, and in its extension each tree remains
closed since no new sequences of fewer than $\rho$ level and node
indices were added. The second step adds no sequences of ordinals
of length below $\lambda$ by the tree lemma. In particular this
last high forcing preserves $\rho,\lambda$ as regular cardinals.

Take $q_*$ over the common comparison model $K_0[t]=V[a,d,J]$,
and take $G$ for $P$ after it as in §2. In the outer model
$$
              \mathcal U=N[(v_{u,e})_{u,e}][t,G]
                         = V[a,d,J,q_*,G]
$$
we will analyze absence of branches. The inner construction itself
takes place in
$$
                         V'=V[a,d,q_*,G]\subseteq\mathcal U .
$$
By §2, $V'$ has precisely the original reals and sets of reals.

**Absence lemma.** If $b\in\mathcal U$ is $C$-generic over $K_0$,
then $b\in N$. If $([b]_D,e)$ is not one of $([b_u]_D,e')$ with
$e=e'$, the tree $T_e^b$ has no cofinal branch in $\mathcal U$.
For any $r=(u,e)$ put
$$
               \mathcal U^{-r}=N[(v_{u',e'})_{(u',e')\ne r}][t,G].
$$
Then $T_e^{b_u}$ has no cofinal branch in $\mathcal U^{-r}$.

**Proof.** Every proper initial segment of $b$ belongs to $K_0$ by
genericity. The small-forcing observation of §2 at $\rho$ removes
$t,G$, and the distributivity of the tree product puts $b$ in $N$.
For an unrepresented pair, the product of all the tree coordinates
and this one extra tree has the $\lambda$-chain condition in $N$
by clause 3. Thus the old product forces the extra tree to retain
that chain condition. Indeed a forced antichain of length $\lambda$
would give an antichain of that length in the two-step forcing,
equivalent here to the product. A cofinal branch is impossible by
binary splitting. Apply the small-forcing observation at $\lambda$
to remove the possibility of a new branch after $t,G$. The proof
for one deleted coordinate is identical, with the old product
restricted to the other coordinates. All products in this argument
have fewer than $\rho$ coordinates. $\square$

We describe the homogeneity used below. The product $P\times Q$
is taken over $V[a,d]$, with both orders as actual sets of $K_0$.
The low forcing admits every finite permutation $\pi$ of $\theta$
and bounded translations $\epsilon_i\in D_0$ at finitely many
columns. Write the action on column values as
$$
                         g'_{\pi i}=g_i\oplus\epsilon_i .
$$
This action induces the following permutation of the high slots:
$$
          \sigma(i,h)=(\pi i,h\oplus\epsilon_i),\qquad h\in D_0 .
          \tag{2}
$$
In particular $g'_{\pi i}\oplus(h\oplus\epsilon_i)=g_i\oplus h$.
The permutation (2) belongs to $K_0$, since $D_0$ and each of its
members belong to $K$. It lifts to $Q$ by relabeling both steps.

After such a relabeling we may also make the following changes,
fixing all slots at any specified untouched low indices:
$$
 \begin{aligned}
          b'_{\sigma u}&=b_u\oplus w_{\sigma u}, &&w_{\sigma u}\in D,\\
          v'_{\sigma u,e}&=v_{u,e}\oplus
                                  h_{\sigma u,e}(b'_{\sigma u}).
 \end{aligned}
 \tag{3}
$$
The list of instructions in (3) belongs to $K_0$. Each last
term is a $C$-name at the single argument displayed, for a padded
difference of nodes on a common level of that tree. In particular,
for fixed $u$ the entire list of corrections in the last terms
over $e\in E_*$ belongs to $K_0[b_u]=K_0[b'_{\sigma u}]$.

Here is the compatibility property needed from (3). Suppose a
finite permutation and finite translations are to act on the low
coordinates, and fix every index outside a finite set $F$. Given
a condition of $Q$ on a suitable dense presentation, one can
make it compatible with its image under (2) and (3), with (3)
trivial outside the slots at $F$.

To prove this, use the dense presentation in which all the tree
coordinates are at a common level $\beta$ with a fixed ground tuple
of enumeration indices. Common levels are dense by normality, and
a strengthening of the primary condition can decide the level and
the list of indices by $<\rho$-closure. These names use the separate
arguments $b_u$. Compare the primary condition and its relabeling.
In each moved slot flip the differences of their strings on the
overlap. This gives a tuple of bounded translations in $K_0$
making the primary parts compatible. The translations lift to the
second forcing since the trees are invariant, with transported
node names read at the original argument by undoing the primary
flip. For each moved slot and each label $e$, take the padded
difference at height $\beta$ of that transported node and the
old node at the target slot, both interpreted as names at the
single target argument. It acts by a forced automorphism by the
tree lemma and makes the two node requirements agree. One may
work with names modulo forcing equivalence, applying the forced
automorphism to each second-step name and its inverse to recover
the original one. This proves the compatibility assertion.
The computation is performed in $K_0$ on its dense conditions.
It is therefore valid on the same actual order in $V[a,d]$.

## 5. The selected data

Let $g_i\subseteq\theta$ be the $P$-generic columns and put
$$
       y_u=g_i\oplus h\quad(u=(i,h)),\qquad B=\{y_u:u\in I\}.
$$
For each $u$ select only the following array of branches:
$$
                   s_u(\xi)=v_{u,(\xi,y_u(\xi))}
                                 \qquad(\xi<\theta).
$$
We will not keep the sequence of these arrays indexed by $I$.
Define a set $\mathcal C$ of triples $(y,b,w)$ by requiring that,
for some $u\in I$,
$$
 \begin{aligned}
     y&=y_u,\qquad b\in b_u\oplus D,\\
     w&=(w_\xi:\xi<\theta),\qquad
         w_\xi\text{ is a cofinal branch of }
                           T_{(\xi,y(\xi))}^{b},\\
     w\oplus s_u&\in K_0[b,y].
 \end{aligned}
 \tag{4}
$$
Here the last XOR is taken coordinatewise. The model in (4) can be
computed by evaluations of ground names. The primary $b$ is generic
by $C$ and $y$ by the single-column factor of $P$, mutually generic
over $K_0$, by product factorization and the indicated translations.
The single-column factor is the restriction of the actual low order
to that column, transported to the common domain. The order factors
over a column and its complement by union of two compatible partial
functions. These statements require no assertion that $K_0$ computes
the low forcing anew. The interpretation in (4) depends only on
$K_0,b,y$. Both arguments are subsets of ordinals, and the generics
are recovered by the ground conditions contained in them.

Each $(y_u,b_u,s_u)$ belongs to $\mathcal C$. The array correction
clause makes $\mathcal C$ invariant under the combined action
(2)–(3). Indeed the corresponding low representative $y$ does not
change. The orbit of $b_u$ does not change, and $K_0[b,y]$ is the
same, since the high primary translation is in $K_0$. The change to
$s_u$ is obtained by restricting the full list of corrections in
(3) to the labels $(\xi,y(\xi))$. This change belongs to $K_0[b,y]$.
Thus the last requirement in (4) is preserved in both directions.
The tree requirement is unchanged as well.

Form
$$
                     W_*=L(R,a,d,\mathcal C)^{V'}.
$$
The notation denotes the hierarchy starting with the transitive
base of the finite tuple, and $R=R^V$. This definition is available
in $V'$. In particular $K$ is computed over $V=L(R)$ by the
homogeneous forcing definition of §1 and the fixed $E\in V$.
Hence the choice models and tree parameters used to form (4) are
available there. The model $W_*$ contains $V$, and it contains
$K_0$ by evaluating $K$-names from $a,d$. It contains $B$ by
projection from $\mathcal C$.

For an omitted coordinate $r=(u,(\xi,1-y_u(\xi)))$ we have
$$
                         W_*\subseteq\mathcal U^{-r}.
                         \tag{5}
$$
In fact $\mathcal U^{-r}$ has all primary columns, all low data and
all the chosen arrays. It can form (4) there. Any allowed $w$ is
the selected array modified by an element of the corresponding
$K_0[b,y]$, and all those elements are already available. The
branch tests on the fixed binary trees are absolute. The small
collapse in the outer model causes no change of reference ground,
since $R^V$ itself is an available set parameter and $V=L(R^V)$.
Thus $\mathcal C$ is the same set in the deleted model, proving (5).
For each use of (5) only a single specified coordinate is deleted.
There is no assumption that the entire set of selected coordinates
is in $N$.

**Decoding lemma.** In $W_*$ the following definition gives exactly
$B$, and it also does so in $W=L(\mathcal P(\lambda))^{W_*}$:
$$
  y\in 2^\theta,\quad
  \exists b\in 2^\rho\ \exists w\in(2^\lambda)^\theta\
  \left(b\text{ is }C\text{-generic over }K_0\ \land\
        \forall\xi<\theta\ 
          w_\xi\text{ is a cofinal branch of }
                         T_{(\xi,y(\xi))}^{b}\right).
  \tag{6}
$$

**Proof.** The forward witnesses are $b_u,s_u$ at $y_u$. They
belong to $W_*$, and their individual codes as subsets of $\lambda$
belong to $W$ as well. The model $W$ contains $R,a,d$ by coding
and therefore contains $V$ and $K_0$. In particular it contains
the fixed tables for the trees and the ground set of dense subsets
of $C$. This ensures absoluteness of the tests in (6). Coding uses
a fixed pairing in $K_0$ on $\lambda$, or the absolute pairing
ordering ordinal pairs by maximum and then lexicographically. The
latter alone suffices to recover $a,d$ before appealing to $K_0$.

Conversely assume (6) in $W_*$. Then $b\in N$ by the absence lemma.
At the first bit test its orbit must be that of a primary column
$b_u$, again by that lemma. This $u$ is unique, since distinct
primary columns disagree unboundedly. At each $\xi$ the requested
tree is exactly $T_{(\xi,y(\xi))}^{b_u}$. If $y(\xi)\ne y_u(\xi)$,
the corresponding coordinate was omitted. By (5) the asserted
branch would be in the model deleting this coordinate, contradicting
the absence lemma. Thus $y=y_u$. The same implication holds in $W$
by inclusion and absoluteness of the tests. $\square$

## 6. Amorphousness and the power-set base

In $W_*$ and $W$ use the equivalence relation of bounded symmetric
difference on $B$. As distinct low columns disagree unboundedly,
its quotient is
$$
                 A=\{g_i\oplus D_0:i<\theta\}.
$$
The decoding lemma places $A$ itself in $W$, without a simultaneous
choice of the representatives of its elements.

**Lemma.** $A$ is amorphous in $W_*$.

**Proof.** The set $A$ is infinite since it has arbitrarily large
finite subsets. Let $Y\subseteq A$ be in $W_*$. Its definition
over the relative hierarchy uses the fixed bases $R,a,d,\mathcal C$,
ordinals and finitely many individual parameters from their
transitive base. Besides data already in $V[a,d]$, the individual
parameters can be obtained using finitely many actual triples (4),
their entries and ordinal indices. This follows by following the
finite membership paths in the transitive base. A fixed such triple
can be described using its slot $u=(i,h)$, the columns $g_i,b_u$,
the selected array $s_u$, a bounded ground shift for $b$, and a
$K_0$-name for its last correction evaluated at $b,y_u$. Hence
a finite set $F$ of low indices supports this particular definition
in the following sense. All the displayed individual parameters
are fixed when the combined transformations (2)–(3) act trivially
at the low indices in $F$ and on every high slot at those indices.
The aggregate $\mathcal C$ is always fixed by §5. These are
statements about the corresponding names up to forced equality,
not automorphisms of a transitive universe.

Suppose the definition gives opposite membership answers at two
indices $i,j$ outside $F$. Some condition in the generic of
$P\times Q$ over $V[a,d]$ forces this, relativizing the definition
to $W_*$. Use the dense high presentation of §4. Swap the two
low columns, and translate at these two columns to correct the
conflicting bits of the low condition on the overlap. The required
translations belong to $D_0$ since the condition belongs to $H$
and has $H$-size less than $\theta$. Apply the permutation (2)
to the high order and use the corrections (3) only at slots whose
low index is $i$ or $j$. By §4 this makes the high conditions
compatible. The full conditions are now compatible, the two
classes are exchanged and the defining parameters remain fixed.
This is a contradiction. Thus membership is constant outside
finitely many indices. $\square$

Since $W\subseteq W_*$ and $A\in W$, it remains amorphous in $W$.
Finite sets of its elements belong to $W$ by transitivity and finite
set formation. Push its cofinite ultrafilter along
$$
                A\subseteq\mathcal P^2(\theta)
                    \hookrightarrow\mathcal P^3(R)
$$
using the ground injection $\theta\hookrightarrow\mathcal P(R)$.
This witnesses $\mathsf U_4$ in $W$, and the image itself is an
amorphous subset of the displayed target.

The power set of $\lambda$ in $W$ equals the one in $W_*$ by the
transitive-base definition. Thus $W\models V=L(\mathcal P(\lambda))$.
Both $\rho$ and $\lambda$ remain regular cardinals in $\mathcal U$
by §4 and the smallness of $T\times P$. The model $W$ lies between
$K_0$ and $\mathcal U$, so they are regular there and
$\lambda=\rho^+$ there, using also the bijections of $K_0$ below
$\lambda$. The reals and their power set in $W$ agree with $V$
by §2 and $V\subseteq W\subseteq V'$.

Finally $V=L(\mathcal P(\lambda))$ gives
$\mathrm{SVC}(\mathcal P(\lambda))$. Each element is definable from
the base, ordinal data and finitely many individual subsets of
$\lambda$, which can be coded by one such subset. Bounding the
ordinal codes for a fixed set of outputs gives a surjection from
$\alpha\times\mathcal P(\lambda)$ onto any nonempty target set,
using one fixed default if necessary. This domain injects into
$\mathcal P(\beta)$ for sufficiently large $\beta$ by disjoint
tags, giving $\mathrm{KWP}_1^*$. Sending each target element to
the set of all its preimages gives $\mathrm{KWP}_2$. Conversely,
an amorphous set is not linearly orderable. In a linear order on
such a set each point would have either finitely many predecessors
or finitely many successors. The two classes inject into $\omega$
by the corresponding finite counts, contradicting amorphousness.
Every set of subsets of an ordinal is linearly orderable by first
disagreement, so $\mathrm{KWP}_1$ fails.

All passages use set forcing and relativization to definable inner
models. Applied to a proposed proof of a projective sentence, one
uses the finitely many instances of the relevant axiom schemes in
that proof. Thus the preservation of the initial reals gives
projective conservativity without a transitive-model assumption.
$\square$

## 7. Scope

The use of the outer collapse in §1 is confined to comparison. The
model $W_*$ is formed inside $V'$, and the intersection calculation
in §2 is necessary. No claim that every real of the auxiliary
outer model belongs to the original model is made.

The resulting ordinal $\lambda$ can be much larger than $\Theta$.
The argument gives a power-set base and the specified Kinna–Wagner
consequences. It does not claim that every set of sets of ordinals
is $\infty$-analytic, that the final model has choice for all
wellorderable families of countable sets, or that the power set of
the reals from an arbitrary universe preceding the passage to
$L(R)$ is preserved.
