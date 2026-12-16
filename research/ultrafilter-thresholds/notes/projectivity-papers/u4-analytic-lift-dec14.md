# The projection argument and a strict first level

We use the model and the finite-support test from
[the construction with the extra markers](u4-analytic-base-dec14.md).
For the underlying tree construction and correction rules see
[the power-set note](u4-power-base-dec14.md) and
[the block version](power-base-choice-dec14.md).
Here $V=L(R)$ is the starting ground, $V_p=V[a,d]$ the model
after the two preparations, and $W$ the final model. In particular
$$
                    R^V=R^{V_p}=R^W .
$$
Statements about the outer generic extension, which also contains
a collapse enumeration of these reals, will explicitly refer to
that extension.

An $\infty$-Borel test is a wellfounded Boolean expression on
a wellorderable set of nodes with coordinate membership tests
at the leaves. Intersections and unions indexed by a wellorderable
set, and complements, are allowed. A set of sets of ordinals is
$\infty$-analytic when, on some domain $\mathcal P(\gamma)$, it
is the projection of such a test with an additional coordinate
in $\mathcal P(\tau)$ for some ordinal $\tau$. This formulation
takes the projections inside the model under discussion.

**Theorem.** In $W$ every set of sets of ordinals is
$\infty$-analytic. There is a set $B\subseteq\mathcal P(\theta)$
with no $\infty$-Borel code in $W$. Thus every such set and
its complement have a one-projection definition in $W$, and
$\Delta^\infty_0\subsetneq\Delta^\infty_1$ there.

The key to a *single* projection is that an arbitrary set-sized
list of requests for ground truth, with the same real input, uses
just one extra marker. The actual list of answers is available
as one ordinal-indexed component of that marker.

## 1. Ground tables

Let $(Z_\zeta:\zeta<\delta)$ be the fixed enumeration of the
ordinal-definable subsets of $R$ in the original $V=L(R)$. Here
ordinal definitions use no real parameters, and the enumeration
is by first ordinal definition codes. Let $\langle\cdot,\cdot\rangle$
denote a fixed recursive pairing of reals.

**Lemma.** Let $\beta$ be any ordinal and $D\subseteq\beta\times R$
belong to $V_p$. There is a real $x_*$ and a family of
$\infty$-Borel expressions $(F_i:i<\beta)$, jointly coded in
$W$, such that for every $u\in R$
$$
             (i,u)\in D\quad\Longleftrightarrow\quad
                F_i\bigl((1_{Z_\zeta}(\langle x_*,u\rangle))
                                 _{\zeta<\delta}\bigr)=1 .
             \tag{1}
$$
The right side is a test on a supplied bit vector. It does not
require the sequence of sets $Z_\zeta$ as a Borel code.

**Proof.** First suppose $D\in V$. Use a definition of $D$ in
$V=L(R)$ from ordinals and one real $x_*$. Write the defining
predicate as $\varphi(i,u,x_*)$, leaving its fixed ordinal
parameters implicit. For each $i$ the set
$$
           \{\langle v,u\rangle:\varphi(i,u,v)\}
$$
is ordinal-definable, so is $Z_{f(i)}$ for a uniquely determined
index $f(i)<\delta$. The function $f:\beta\to\delta$ belongs to
$V$ and can be coded by ordinals. Take $F_i$ to be the projection
to coordinate $f(i)$. It is important here that a *single* real
defines the entire relation $D$.

The conclusion passes through one wellorderable forcing that
preserves the reals. If a relation in the extension is given by
a name, enumerate the forcing in the preceding model by ordinals
$(p_\xi:\xi<\eta)$. Use there the single relation on
$(\beta\times\eta)\times R$ given by
$$
                p_\xi\Vdash(\check i,\check u)\in\dot D .
$$
The first factor is wellorderable and can be recoded by an ordinal.
Apply the earlier conclusion to this *one* relation and take for
the output at $i$ the union of the predicates for $(i,\xi)$ over
the indices of conditions in the actual generic. These indices
form a set of ordinals. The truth lemma gives (1), with the same
single real for the entire enlarged input relation. This reasoning
requires that the generic indices used in the code be in $W$.
It applies to both preparation steps, whose actual filters are
recovered from $a,d$ and whose orders are wellorderable in the
respective preceding models. Taking the steps backwards to reduce
the relation and then evaluating forwards proves the lemma.
$\square$

The construction provides an aggregate $\mathcal C_J$ of blocks
whose value field is
$$
              A(r)=r\mathbin{{}^\frown}
                         (1_{Z_\zeta}(r):\zeta<\delta)
                             \qquad(r\in R).
$$
Take the first field to have length $\omega$ and the second length
$\delta$, with disjoint ordinal tags as necessary. For each $r$
there exists such a block in $W$, because the outer generic
enumeration lists every ground real. Every legal block with first
field $r$ has exactly these remaining bits, by the omitted-coordinate
argument. **No sequence choosing these blocks is required.**
Thus one witness block for $\langle x_*,u\rangle$ supplies
simultaneously every input bit needed on the right of (1).

## 2. What is checked by ordinal Boolean operations

For later use, all of the following are $\infty$-Borel tests on
the displayed data.

* Membership of a proposed low block in $\mathcal C_L$ or a
  proposed extra marker in $\mathcal C_J$, using the intrinsic
  block tests in the construction.
* Admissibility of a finite tuple of blocks. The low classes
  at different low indices must be distinct, and the primary
  $D$-orbits at different marker indices must be distinct.
* Agreement with the visible data of a prescribed condition on
  these indices, including the values assigned to the finitely
  many collapse entries.
* The projections, pairings and equality tests on all value fields.

Here the block tests are applied literally as tests on arrays
of subsets of ordinals. To justify the pointclass assertion,
the genericity test is an intersection over the ground dense
sets and, for a fixed dense set, a union over its conditions of
the corresponding agreement tests. These index sets are
wellorderable in $K_0$. The node at a given level and index in
a tree at argument $b$ is evaluated using the ground table of
conditions forcing each bit. The bit test is a union over those
conditions of prefix agreement with $b$. Branchhood is checked
level by level. Joint primary restrictions are compared with
the enumerated old restrictions. The full-index clause quantifies
over the **ground** set of full index vectors for a given level,
a wellorderable set. On the selected labels, agreement with the
node indicated by the vector is again checked bitwise. Selection
of a label takes one input bit together with the fixed tags.
The disjointness conditions are tests against the ground sets
of shifts, or tests of unbounded disagreement. The same rules
apply to the restrictions of a forcing condition. For a marker
one uses its displayed value field to read all selected labels.
This test never uses a predicate of the form “$r\in Z_\zeta$”
as an additional leaf.

All these ground tables and their wellorderings belong to $W$.
Ordinal indices, fixed arrays and lists can be included as data
of a single wellorderable Boolean syntax tree by disjoint tags.
An assertion that the displayed value field has first part a
given combinatorial joining of finitely many input reals is an
ordinary coordinate test with countable Boolean operations.

## 3. A single forcing table for all possible terms

Fix $Y\subseteq\mathcal P(\gamma)$ in $W$. Use its construction
as the relative hierarchy over $R,a,d,\mathcal C_L,\mathcal C_J$.
Fix a definition of $Y$ using ordinal data, ground parameters and
a finite tuple of actual low and marker blocks at supports
$S_0,T_0$. These actual blocks are fixed parameters for the
Boolean code below, each coded by a subset of a fixed ordinal.
Here and below $S$ denotes low indices and $T$ denotes marker
indices, not the poset denoted by $T$ in the comparison argument.

Each $x\in Y$ also has a description of this kind. We use the
following presentations.

1. A finite support $S\supseteq S_0,\ T\supseteq T_0$.
2. A formula over a set level of the relative hierarchy,
   ordinal parameters and finitely many of the displayed blocks
   as inputs, with unique output when defined.
3. One real parameter $r$ combining any further finite real
   parameters.

In these presentations we may use fixed ground instructions
for recovering a particular translate of a block or an individual
entry of its transitive closure. These are coded by ordinals,
since the lists of shifts, node indices and allowed corrections
are ground objects of $K_0$. Two parameters over the same
underlying row use one actual row and two instructions. The
same convention works for the markers. Alternatively one may
include evaluation of these instructions as part of the term.
Besides the fixed common bases, no additional variable ground
parameters are needed. A parameter of $V_p$ can be recovered
from a ground forcing name for the two preparation steps,
hence from ordinals and a real in $V=L(R)$ together with $a,d$.
All descriptions can use satisfaction for specified set levels
with unique output. These give a single definable evaluation
operation with the syntax as data, with no class truth predicate.

Use $e$ for all the preceding data other than the input blocks
and real $r$. There is a wellorderable set $\mathcal E$ of such
codes sufficient to represent every member of $Y$. Indeed the
ordinal, instruction and support data have a canonical set-like
wellordering. For each $x\in Y$ take the first code admitting
some real and admissible blocks which give $x$, with the fixed
inputs for $Y$ retained. Replacement bounds these codes. The
choice uses no sequence of real witnesses. For this bounding
argument we can just as well take all shapes up to an ordinal
bound, including all finite supports. Such a set of shapes can
be fixed in $V_p$, since the ordinal bound is an ordinal there,
and the table of permitted instructions belongs to that model.
Write $X_e$ for the partial output using the proposed inputs.

We apply the following property proved in §3 of
[the construction](u4-analytic-base-dec14.md). On an admissible
tuple of low and marker blocks, a formula of the indicated kind
holds of that tuple in $W$ precisely when there is a supported
condition forcing the formula on the corresponding canonical
names over $V_p$, and the proposed tuple meets that condition's
visible requirements. The low part has support in $S$, the
collapse part may be required to have domain exactly $T$, and
the high part has slots in $(S\times D_0)\sqcup T$ with the full
label lists at those slots. In particular this applies to the
following formulas, evaluated using the proposed inputs also
for their shared part at $S_0,T_0$:
$$
\begin{aligned}
  \chi_* &:\quad
         X_e\text{ is defined},\quad X_e\subseteq\gamma,\quad
                      X_e\in Y,\\
  \chi_\eta &:\quad
         X_e\text{ is defined and }\eta\in X_e
                                      \quad(\eta<\gamma).
\end{aligned}
$$
The tests use the fixed description of $Y$, **not its value**
as a new ground parameter.

For a given $e$ use dense supported conditions with the collapse
values temporarily omitted. Their remaining data $p$ are from
a wellorderable set in $V_p$, since the actual low order and the
high presentation are wellorderable there. The omitted values
are the finitely many first real fields at the marker indices
in $T$. Join these in increasing index order with the real $r$
to obtain one real $u$. The data $e,u$ recover the real parameter
and all the omitted collapse values. In $V_p$ form the single
relation
$$
 D((e,p,\iota),u)\quad\Longleftrightarrow\quad
 \text{the condition given by }p\text{ and these collapse values
     forces }\chi_\iota ,
 \qquad \iota\in\{*\}\sqcup\gamma .
 \tag{2}
$$
Use the ordinary forcing relation over $V_p$ for the actual product
with the collapse, low and high factors. In particular $p$ specifies
the whole required list of high labels, whether or not a label
will be selected. The remaining variable inputs in the formula
being forced are the actual canonical block names and ground real
parameters from $u$. The first coordinate of $D$ is wellorderable,
and all of (2) is one set in $V_p$. Recoding that coordinate by
an ordinal puts it in the form of §1. There is no need to
wellorder any set of real parameters, or to take a Boolean sum
over the collapse forcing itself.

## 4. Projection

Apply (1) to the table (2), and fix the resulting real $x_*$
and jointly coded expressions $F_{e,p,\iota}$. Given the proposed
block inputs and $r$, form $u$ as in §3. In addition to the
proposed blocks, supply a single marker $M\in\mathcal C_J$ whose
first real field is $\langle x_*,u\rangle$. Write $H_M$ for its
remaining $\delta$ bits in the value field. This marker need not
be disjoint from the proposed tuple. It has no role in the terms
or the forcing statements.

For each $e,\iota$ form the Boolean test
$$
 Q_{e,\iota}=
 \bigvee_p \bigl(\text{the visible requirements of $p$ hold}
                                  \ \land\ F_{e,p,\iota}(H_M)\bigr).
 \tag{3}
$$
Here $p$ ranges over the wellorderable set of supported conditions
with the collapse values omitted as in §3. The values themselves
are recovered from the marked tuple, so the collapse requirements
are enforced by the definition of $u$. By (1), (2) and the forcing
test, for every admissible tuple and correct marker the value of
(3) is exactly the truth of $\chi_\iota$ in $W$ on those inputs.

For $x\subseteq\gamma$, take the union over $e\in\mathcal E$ of
the following tests on $x$ and the proposed witnesses.

* The real, blocks and marker have the required shapes. The tuple
  is admissible and agrees with the fixed inputs at $S_0,T_0$.
* The marker is legal and its first real field is
  $\langle x_*,u\rangle$ as prescribed.
* The following Boolean condition holds:
  $$
               Q_{e,*}\ \land\
               \bigwedge_{\eta<\gamma}
                \bigl(\eta\in x\ \longleftrightarrow\
                                              Q_{e,\eta}\bigr).
              \tag{4}
  $$

The finite lists of variable blocks and the extra marker, together
with $r$, admit a common bound for their coding as one subset of
an ordinal $\tau$. For instance use countably many disjoint tagged
blocks of length $\lambda$ and read the required finite sublist
at each code $e$. All fixed parameters in the tests are coded by
ordinals. The families of subexpressions above have jointly
wellorderable syntax. Indeed (1) provides one table of ordinal
indices and two stages of unions over ordinal sets, and the tests
of §2 use fixed ground lists and coordinate operations. Copies of
a subtree can be tagged by its position in these lists. This
constructs a single wellfounded Boolean expression. The complement
occurrences in (4) apply to the test on a supplied marker, and
never to an existential assertion about the existence of markers.

If $x\in Y$, take one description and an actual tuple representing
it, including the fixed support of $Y$. Use the real from that
description and one marker for $\langle x_*,u\rangle$. They pass
the tests by the forcing equivalence. Conversely, a passing tuple
gives the actual defined output of the term in $W$. By $Q_{e,*}$
it belongs to $Y$ and is a subset of $\gamma$. By the last part
of (4) this output is exactly $x$. Thus $Y$ is the projection of
the stated $\infty$-Borel test. There was no choice of witnesses
for a family of sections or bits. This proves the first assertion
of the theorem.

## 5. A set with no Boolean code

Let $B$ be the projection of the low aggregate to its first
coordinates. In the construction
$$
              B=\{g_i\oplus h:i<\theta,\ h\in D_0\},
$$
where $D_0$ consists of the bounded subsets of $\theta$ in
$\mathrm{HOD}^V$. The definition of $B$ already exemplifies a
one-projection test by §2.

Suppose a code $c$ in $W$ were $\infty$-Borel for $B$. Using a
wellordering of its node set in $W$, recode it by one bounded
set of ordinals. Use a finite support $S,T$ for a description
of this ordinal set with the fixed bases and canonical block
names.

We justify that the ordinal code has a name supported on the
literal columns at $S,T$, independent of the aggregate outside
these columns. For each bit of the ordinal code, use the
restricted **actual** product conditions forcing that the
description is defined and contains that bit. Such a name exists
in $V_p$ by the forcing relation, taking just conditions having
no requirements away from the specified rows and slots. Indeed,
whenever the bit is present, take a condition in the actual
generic forcing it and restrict it as in the proof of the forcing
test in §3 of the construction. The restricted condition remains
in the generic and still forces that bit. Conversely every such
condition in the generic is truthful there. Thus this name gives
the actual code and is fixed by a change to an unused low column
alone. This verification does not require that the change preserve
the two aggregates.

Fix $i\notin S$, and let $d_\alpha=[\alpha,\theta)$ for
$\alpha<\theta$. In $W$ all the following evaluations are true:
$$
               c(g_i)=1,\qquad
               c(g_i\oplus d_\alpha)=0\quad(\alpha<\theta).
 \tag{5}
$$
Indeed the tail is unbounded. For every $j\ne i$ the changed
column disagrees with $g_j$ unboundedly by density. At any fixed
tail and any lower bound on the position of a disagreement,
one has two unused bits at a sufficiently high common position.
These dense requirements are all ground requirements. The
individual changed columns belong to $W$ since the original
column and each ordinal tail do.

A wellfounded Boolean expression with a wellorderable set of nodes
evaluates absolutely in the full outer extension on any of these
inputs. The rank function of its nodes in $W$ witnesses
wellfoundedness there, and the truth assignment is unique by
induction over that rank. Consequently a condition in the full
product over $V_p$ forces (5) with the restricted name for $c$,
including all the ordinal tails simultaneously. Its low part has
bounded domain in column $i$. Choose $\alpha<\theta$ above that
domain. Flipping column $i$ on $d_\alpha$ is an automorphism of
the low order, since this unbounded tail belongs to the original
$H$ and the domains of the conditions do not change. Extend by
the identity on both other factors. It fixes the chosen condition
and the restricted code name while exchanging $g_i$ with
$g_i\oplus d_\alpha$. This contradicts (5). In particular this last
automorphism need not preserve the selected blocks or act on the
inner model. It is used only after transferring (5) to the
outer extension. This proves the second assertion. $\square$

## 6. Consequences and scope

The construction can start from the real structure of any model
of $\mathrm{ZF}$, first passing to $L(R)$. Taking the one-projection
assertion in its internal sense, it gives projective conservativity
over $\mathrm{ZF}$ of the simultaneous assertions

* $\mathsf U_4$ witnessed on an amorphous subset of
  $\mathcal P^3(R)$,
* $V=L(\mathcal P(\lambda))$ for some ordinal $\lambda$ which
  is the successor of an uncountable regular cardinal,
* $\mathrm{SVC}(\mathcal P(\lambda))$, $\mathrm{KWP}_2$,
  $\mathrm{KWP}_1^*$ and $\neg\mathrm{KWP}_1$,
* every set of sets of ordinals is $\infty$-analytic and some
  set of sets of ordinals is not $\infty$-Borel.

Starting from the anonymous-row model of $\Psi$, the resulting
model also satisfies $\Psi$ and the assertion that every
wellorderable family of countable sets has wellorderable union.
In particular no ultrafilter at any lower finite level is free
there. The last assertion about wellorderability is a consistency
conclusion for this choice of initial model. The general
projective conservativity conclusion uses only the listed
assertions.
