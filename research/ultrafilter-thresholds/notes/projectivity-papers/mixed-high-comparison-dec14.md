# A power-set inner model with the opposite third-rank answer

We use the tree and block construction of
[rank preservation with dependent choice](u4-dc-rank-dec14.md)
and the nested pair $M\subset N\subset W$ of
[the same-ordinals construction](mixed-same-ordinals-dec14.md).
The present argument is an application of those proofs. All
assertions are relative to their hypotheses and verifications.

**Theorem.** Relative to $\mathrm{ZF}$ there is a model $N^*$
of $\mathrm{ZF}+\mathrm{DC}$ in which
$$
 M^*=L(\mathcal P(\mathrm{Ord}))
      =L(\mathcal P(\lambda))
$$
for some ordinal $\lambda$, and $M^*$ also satisfies
$\mathrm{ZF}+\mathrm{DC}$. In the following table the
word “analytic” means that every set of sets of ordinals
is $\infty$-analytic.

| theory or principle | $M^*$ | $N^*$ |
|---|---:|---:|
| $\mathsf U_2$ | no | no |
| $\mathsf U_3$ | no | yes |
| analytic | yes | no |
| least surjective Kinna–Wagner rank | 1 | 2 |
| least injective Kinna–Wagner rank | 2 | 3 |

In particular the two models have the same sets of ordinals.
There is a set of reals in the larger model that is not
$\infty$-projective there. One can keep any prescribed initial
rank of the two earlier models unchanged separately. The last
two assertions of the table about $N^*$ require a further
symmetry argument, since the high coding itself supplies
ultrafilters on higher ordinal-power-set domains.

## 1. Choice of a common comparison

Recall that $W=W_\nu$ is a choice model obtained by set
forcing over $L$, that $M=L(R,C)$ and that
$N=L(R,C,F,\mathscr T)$. All three have the same reals
$R=2^\omega$ and the same $\nu=\omega_1^L$. The classes
$M$ and $N$ are closed under the countable sequences of
their elements in $W$, and have the same sets of ordinals
as one another. Let $\xi>\omega+10$ be the desired
preservation rank, increasing it first if necessary.

Use $X=R$ as a transitive base and encode $C$ as a unary
relation $A$ on it, using the tuple convention of the rank
preservation note. The old truth vectors in that construction
are taken in **$M$**, with its fixed parameters $X,A$.
Force with
$$
                  \mathbb J=\operatorname{Fn}_{<\nu}(\nu,R).
$$
This is the same actual forcing in $M,N,W$ since the
countable sequences of old reals and countable ordinals
are the same. Take $J$ generic over $W$. The model
$W[J]$ has the form $L[t]$ for a set-forcing generic $t$
over $L$, by combining the original forcing for $W$ with
the last step.

In the comparison of Sections 1–3 of the rank preservation
note use $K=L$ and this fixed outer choice model $K[t]$.
The use of a collapse to obtain a choice model and then
a Vopěnka forcing to present it over an inner choice
ground is unnecessary here. Choose the regular cardinal
$\rho$ of $K$ above all the bounds there, including
the size of the forcing producing $t$ and an ordinal
enumerating $V_\xi^W$ in $W[J]$. All the old truth-vector
tables are available in $K[t]$ and belong to $M$. Use
the two preparations $a,d$, the high poset $Q$ over
$K_0=L[a,d]$, and its generic $q$. Thus
$$
       \mathcal U=W[J,a,d,q],\qquad \lambda=(\rho^+)^{K_0}.
$$

The proofs in the rank preservation note apply unchanged
to the high construction. The small comparison forcing
is the single ground forcing for $t$. Interchange with
the preparations and the high step uses actual fixed
posets. Each high step adds no ordinal sequences of
length below $\rho$ on the outer side, by recording
decisions of the small forcing as a ground array.
The outer model therefore adds no countable sequences
of elements of fixed old sets over $W$ and the high
steps add no subsets of $V_\xi^W$ over $W[J]$.
The absence of unintended branches and the uniqueness
of the designated branches up to bounded changes are
the assertions of Section 2 there with precisely this
small comparison generic. These facts require no
assumption that $N[J]$ satisfies choice.

Form the same aggregate $\mathscr B$ of corrected primary
tuples and their selected branch arrays with internal
subtuples. In $\mathcal U$ put
$$
 \begin{aligned}
     M^*&=L(R,C,a,d,\mathscr B),\\
     N^*&=L(R,C,F,\mathscr T,a,d,\mathscr B).
 \end{aligned}
$$
Each individual high parameter from the aggregate
and its transitive closure can be described using one
initial block $B[\beta]$, $\beta<\nu$, and ground
instructions from $K_0$. The collapse tuple
$J\restriction\beta$ belongs to $M$. This follows from
its countable length and the old real sort.

## 2. Closure and preservation

Both inner models are closed under countable sequences
in $\mathcal U$. For $M^*$ this is the argument of Section 4
of the rank preservation note. For $N^*$ the extra
parameters from $F,\mathscr T$ are handled by Section 2
of the same-ordinals construction. More explicitly, take
countably many finite relative descriptions in $\mathcal U$.
Their old parameter sequences are in the respective old
model by the two countable-closure observations above.
Their high slots have a common countable bound $\beta$,
and the correction instructions are coded in $K_0$ by
ordinals, so that the sequence of those indices is also
old. Read the high data on $B[\beta]$ and recompute the
descriptions. This gives dependent choice in both models.

For $V=M$ or $V=N$, let $V^*$ denote its displayed
extension. On the side omitting $J$, every subset $x$
of $V_\xi^V$ in $V[a,d,q]$ belongs to $V$. Here is the
minor additional absoluteness check for the larger
comparison ground. At one high step the fixed poset
$S$ lies in the smaller ground $V'$ already reached.
The corresponding larger ground $W'$ includes the
comparison generic $t$. A $V'$-name $\tau$ for the
subset evaluates to some $x\in W'$ by outer preservation.
Some condition in the common $S$-generic forces
$\tau=\check x$ over $W'$. For a fixed $y\in V_\xi^V$,
the atomic forcing relation for $\check y\in\tau$ is
absolute between the two grounds for the same poset
and old names, by its recursive definition. Hence the
condition's membership decisions reconstruct $x$ in $V'$.
Apply this at each step.

The restricted-condition calculation of Section 4 there
now shows that any subset of $V_\xi^V$ in $V^*$ is in
$V[a,d,q]$. The argument uses $\mathbb J\times Q$ over
$V[a,d]$, fixing $J\restriction\beta$ for the chosen
initial block, and moving the omitted collapse positions
by ground permutations with the corresponding high
corrections. All extra parameters in $N$ are ground
parameters for this calculation. This proves
$$
                  V_\xi^{V^*}=V_\xi^V,\qquad
                  \mathcal P(V_\xi^V)^{V^*}=\mathcal P(V_\xi^V)^V.
$$
In particular both low ultrafilter answers are preserved.

## 3. The common ordinal subsets

We first have agreement of $M[a,d]$ and $N[a,d]$ on
ordinal subsets. At either preparation step use a fixed
wellordering of that poset in the smaller ground. A name
in the larger ground for an ordinal subset yields the
table of all pairs of an ordinal and a condition index
for which membership is forced. This table is itself
coded by a set of ordinals, hence belongs to the smaller
ground. Reading the table with the common generic gives
the set in the smaller extension. Iterate this argument.

Let $z\in N^*$ be a subset of an ordinal $\alpha$. Take
a defining formula for $z$ with a fixed relative level,
ground parameters from $N[a,d]$, the aggregate and a
single initial block $B[\beta]$. Put
$u=J\restriction\beta\in M$. In $N[a,d]$, for each
$\eta<\alpha$ and each allowed restricted high condition
$p$ on the slots inside $\beta$, record whether
$(u,p)$ forces that the formula defines a unique set
containing $\eta$. Restriction retains all internal
tree positions, including the hidden labels. Their
syntax and the high conditions have a ground enumeration
in $K_0$. The fixed collapse input $u$ is a parameter,
not a varying position of the table. Consequently the
table is an ordinal-set code and belongs to $M[a,d]$.

Use Section 6.1 of the rank preservation note, only for
the **canonical** block. An ordinal $\eta$ belongs to
$z$ exactly when some condition in that table at
$\eta$ passes the visible test on $B[\beta]$. The
forward direction restricts a condition from the actual
generic. For the reverse implication, on the hidden
labels correct the actual nodes to the table's entries
by the full ground index vectors at the common height.
The corrections vanish at every visible label, so
they preserve the block, the aggregate and the ground
parameters. The corrected generic contains the tested
condition. This step is necessary because the actual
full tree generic is not a parameter of $M^*$.

The visible test uses ground node tables in $K_0$ and
the displayed block, all in $M^*$. Separation there
recovers $z$. Thus $M^*,N^*$ have exactly the same
sets of ordinals.

## 4. The power-set model and analyticity

The proof of Sections 5–6 of the rank preservation note
now applies to $M^*$. The old truth fields were precisely
those of $M=L(X,A)$. The intrinsic block test in $M^*$
uses the same common outer absence and uniqueness proofs
as in Section 1 above. The truth-vector evaluation for
a varying tuple uses only sets in $M[a,d]$ reduced to
$M$ through the two preparations. Thus
$$
      M^*\models
          V=L(\mathcal P(\lambda))
          +\text{every set of sets of ordinals is }
                                     \infty\text{-analytic}.
$$
By Section 3, $\mathcal P(\lambda)$ is the same in
$N^*$, so the two constructions of $L(\mathcal P(\lambda))$
agree. As $M^*$ contains all the ordinal subsets of $N^*$,
it is also $L(\mathcal P(\mathrm{Ord}))^{N^*}$, by
absoluteness of the individual relative levels.

Each hidden color predicate $B_j\in N$ of the earlier
construction belongs to $N^*$ but does not belong to
$M^*$ by rank preservation. Any $\infty$-projective
definition of $B_j$ in $N^*$ would use only an ordinal
code, ordinal subsets as parameters, Boolean operations
and finitely many projections and complements over
ordinal powers. These are absolute to $M^*$ by Section 3,
which contradicts Separation in $M^*$.

## 5. The Kinna–Wagner bounds

For $M^*$ the power-set basis gives
$\mathrm{KWP}_1^*$ and $\mathrm{KWP}_2$. Its former
obstruction to a linear order of $R/E_0$ is preserved
by the low-rank calculation. For $N^*$ the high
parameters in an individual description have ordinal
codes, and the countable sequence of representatives
from the low model remains coded by one subset of $R$.
Bounding ordinal templates on a set of outputs gives
$\mathrm{KWP}_2^*$ and hence $\mathrm{KWP}_3$ as in
the earlier same-ordinals note.

Suppose $\pi:F\to\mathcal P(\mathcal P(\alpha))$ in
$N^*$ were injective. Fix a description with the initial
block, ordinal data, old real inputs and countably many
individual low representatives. As before the representatives
are $B_{j_n}\triangle a_n$ with the sequence of corrections
in $M$. Choose distinct $j,k$ outside the bounded set
of used indices. Take a point $z\subseteq\alpha$
distinguishing $\pi(F_j)$ from $\pi(F_k)$. By Section 3,
$z\in M^*$, so has a description without individual
color representatives. Work in the full forcing over
$L$ and take a condition forcing the definitions and
this distinction.

The high preparations and final high forcing are based on
$L$ with fixed ordinal bounds. Their conditions may be
named in the corresponding $L$ presentations. The
additional collapse condition in $\mathbb J$ is a
countable list of ordinals below $\nu$ and reals from
$W$, hence coded by a real. Strengthen so that it is
given by a fixed name in some bounded row prefix, as
for the other real inputs. This also follows by doing
the preparations and high forcing as a fixed iterated
order in $L$ commuting with the old low forcing and
$\mathbb J$, with the latter defined from the old real
sort. If an individual high condition uses a preparation
name, select its index in the fixed ground presentation
by strengthening.

Choose a cutoff above $j,k$, the bounded prefixes used,
and the support of the low condition. Above the cutoff
swap the two bits $j,k$ of every pattern as in Section 3
of the same-ordinals construction. The low motion fixes
the condition, the old real sort, $C$, $F,\mathscr T$,
and the individual representatives specified in $\pi$.
It preserves the high forcing as a fixed iteration
and $\mathbb J$ as the poset on the unchanged real sort.
Use its lift leaving these generics unchanged. The old
truth tables from $M=L(R,C)$ are unchanged, so the
aggregate and the high block parameters are fixed.
In particular the displayed definition of $z$ is fixed.
But $F_j,F_k$ are interchanged. The forced distinction
is impossible.

Thus $F$ still does not inject into the second power set
of any ordinal. This proves the last lower bounds without
claiming the absence of ultrafilters on all high
ordinal powers in the coded models.
