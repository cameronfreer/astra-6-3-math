# Real-quantifier polarity for two bare unary predicates

Consider sentences
$$
 \forall A\subseteq R\ \exists B\subseteq R\
             Qx\ Q'y\ \theta(A,B,x,y),
$$
where $R=2^\omega$, the two displayed inner quantifiers are
over $R$, and the arithmetic matrix may query membership only
at $x,y$. The table gives the least free-ultrafilter rank
giving conservativity, assuming consistency of $\mathrm{ZF}$.

| $QQ'$ | $\mathrm{ZF}$ | $\mathrm{ZF}+\mathrm{DC}$ |
|---|---:|---:|
| $\exists\exists$ | 0 | 0 |
| $\exists\forall$ | 4 | 0 |
| $\forall\exists$ | 4 | 4 |
| $\forall\forall$ | 2 | 2 |

If primitive predicate equality $A=B$ is admitted, only one
entry changes. The last row over $\mathrm{ZF}$ becomes $4$.
All ranks $4$ use the finite-type upper theorem at $d=1$.
The last row is [the binary calculation](finite-thresholds/binary.tex)
and [its primitive equality supplement](binary-equality-dec14.md).

## Positive existential quantification

More generally any such sentence with an arbitrary matrix in
which all real quantifiers are existential in negation normal
form, with number quantifiers of either kind, provable in
$\mathrm{ZFC}$ is provable in $\mathrm{ZF}$.

Given $A$ use predicate constructibility $L[A]$, taking at
each stage definitions over
$(L_\alpha[A],\in,A\cap L_\alpha[A])$. This is deliberately
different from beginning with the transitive closure of $A$.
The ordinary predicate construction gives a model of
$\mathrm{ZFC}$ with a canonical wellorder and containing
$C=A\cap R^{L[A]}$. For the last assertion take a stage
containing every real of the inner model and use the
predicate there. Such a stage exists by bounding the
occurrence levels on the set of reals of the inner model.

Apply the asserted theorem to $C$ in this choice model.
Keep the witnessing $B$ as a subset of the ambient reals.
If primitive equality holds internally, replace $B$ by $A$
instead. If it fails internally, the old disagreement persists.
All predicate bits on old arguments are correct, both models
have the same integers, and existential real witnesses persist
upwards. Induction on the matrix proves the assertion. For
several predicates one may include finitely many real witnesses
to the inequalities of distinct old predicate parameters in
the construction, then preserve the equality pattern of the
output predicates in the same manner.

## An existential followed by a universal

Over bare $\mathrm{ZF}$ the error formula (3) in
[the primitive equality note](binary-equality-dec14.md)
shows that every projective sentence is equivalent to one of
this form, even with the second predicate unused and without
primitive equality. Indeed require every universal truth-table
candidate to have a challenge $x$ surviving all checks at $y$.
The projective lower bound for $\mathsf U_3$ therefore applies.

Over dependent choice take a choice model with all the original
reals and the given $A$ by the countably closed collapse in
the real matrix argument. Fix a witness $x$ and the single bit
$B(x)$ there. For every $y$ the allowed values of $B(y)$
can now be read in the ground, since $A,x,B(x)$ are fixed
and the arithmetic tests are absolute. Choose the least
allowed bit at each point, respecting the fixed answer at
$x$. If primitive equality occurs, either take $B=A$ in
the equal case or also freeze one real of disagreement and
the bit there. Thus $\mathrm{ZFC}$ is conservative for this
prefix over $\mathrm{ZF}+\mathrm{DC}$. The same proof works
for any nonempty finite initial existential real block
followed by one universal real.

## A universal followed by an existential

Use the sharp ternary consequence from
[the real matrix argument](finite-thresholds/matrix.tex).
In fact any finite universal real block
$\forall r_1,\ldots,r_k\ \varphi(A,B,\vec r)$ of this
membership language may be replaced by
$\forall x\exists y$.

Code in $x$ the entire tuple $\vec r$ and guesses
$(a_i,b_i)$ of its membership bits. Evaluate the arithmetic
matrix with these guessed bits, which needs no predicate
queries. Accept invalid codes automatically. If the guessed
test fails, require that $y$ be one of the indicated $r_i$
with actual pair $(A(y),B(y))\ne(a_i,b_i)$. This is arithmetic
in the allowed arguments. A true original matrix admits the
required witness at every code giving a failed guessed test,
and a false original instance has a code with all guesses
correct for which no witness is possible. Thus the threshold
is $4$ over both bases. This reduction works even if no
primitive equality is available.
