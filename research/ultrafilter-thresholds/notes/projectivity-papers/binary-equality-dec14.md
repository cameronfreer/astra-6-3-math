# The binary matrix with primitive predicate equality over ZF

Write $R=2^\omega$ and let $\mathsf U_n$ assert a free
ultrafilter on $V_{\omega+n}$. In the bare unary language the
binary matrix has the form
$$
        \forall A\subseteq R\ \exists B\subseteq R\
                    \forall x,y\in R\quad\theta(A,B,x,y).
                         \tag{1}
$$
The matrix is arithmetic in $x,y$ and the bits
$A(x),A(y),B(x),B(y)$. Here we explicitly add **one primitive**
test $A=B$, or equivalently its negation. There are no terms
for real-valued coding functions in membership queries.

**Theorem.** Relative to the consistency of $\mathrm{ZF}$,
the least $n$ giving conservativity for (1) over
$\mathrm{ZF}$ in this language is $4$. The lower bound already
holds if the only equality test is one global requirement
$A\ne B$, and $B$ otherwise occurs only at $x$.
For comparison the
[binary membership argument](finite-thresholds/binary.tex)
gives threshold $2$ without this primitive over $\mathrm{ZF}$
and also gives threshold $2$ with the primitive over
$\mathrm{ZF}+\mathrm{DC}$.

## 1. The primitive expresses every projective sentence

In fact every sentence
$$
                       \forall C\subseteq R\quad\psi(C),
                         \tag{2}
$$
where $\psi$ is projective in the displayed predicate, admits
an equivalent (1) in $\mathrm{ZF}$. Omitting $C$ covers all
ordinary projective sentences.

Take negation, conjunction and existential quantification of
either sort as the logical operations of $\neg\psi$. Use one
tag of $A$ for $C$. Other disjoint tags record proposed truth
values of each of its finitely many subformulas at every
assignment of its free number and real variables. Every table
position is one real, with an arithmetic decoding into the
subformula index, number data and real tuple. For instance
a finite self-delimiting header and interleaved real columns
suffice. Use a fixed padding convention when there are no
real arguments. Every assignment has exactly one position.

Call $A$ correct if the truth clauses hold and the root is
true. By ordinary finite induction there exists such an $A$
exactly when (2) fails. We claim that incorrectness is
equivalent to
$$
                   \exists x\in R\ \forall y\in R\
                      E(x,y,A(x),A(y))
                         \tag{3}
$$
for an arithmetic test $E$. Here are all the tests.

* Finite discrepancies include a false root, a wrong atomic
  answer, a violation of the negation or conjunction table,
  and a false existential parent with some true child.
  Use a separate challenge tag at $x$ giving the offending
  assignments, the offending child when appropriate, and
  the claimed bits at every position involved. For an atom
  involving $C$, include the tagged position for that query
  as well. Check arithmetically from $x$ alone that this
  data describes a discrepancy **if** the claimed bits are
  correct. For each required bit impose the implication
  that if $y$ is its position then $A(y)$ is its claimed
  value. The position equality is arithmetic in $x,y$.
  Universal quantification over $y$ checks all the recorded
  bits. There are only finitely many discrepancy shapes.
* The remaining possible error is a true existential parent
  with all children false. In this case $x$ is the actual
  parent position. Require $A(x)$, and require that whenever
  $y$ is a legal immediate child position at an arbitrary
  value of the quantified variable, $A(y)$ be false. The
  child relation is arithmetic on the two positions. This
  applies equally to number and real quantifiers.

The finite challenge tags are disjoint from parent positions,
and all tests of the branch to use depend on $x$ alone.
Invalid challenges fail. The implications above query $A$
only at the variables themselves. This proves (3) in both
directions, without any choice of witnesses as the assignments
vary.

For each $A$ use the formula
$$
 \exists B\subseteq R\ \forall x,y\in R\
  \left[A\ne B\ \land\
         \bigl(A(x)\ne B(x)\ \longrightarrow\
                              E(x,y,A(x),A(y))\bigr)\right].
                         \tag{4}
$$
At a witness $x$ to (3), flipping exactly the one bit $A(x)$
gives a valid $B$. Conversely inequality of the predicates
gives some real at which their bits differ, and every such
real witnesses (3). Thus (4) says exactly that $A$ is
incorrect. Universal closure in $A$ is equivalent to (2).

Apply this result to the projective consequence of
$\mathrm{ZF}+\mathsf U_3$ which is not a theorem of
$\mathrm{ZF}$, established by
[the projective separation](anonymous-sigma4-paper/main.tex).
This gives the lower bound $4$.

## 2. A same-real extension with a specified predicate

Fix $A\subseteq R$ in a universe of $\mathrm{ZF}$. Pass
first to $D=L(R,A)$. The rank-four upper argument of §2
of the projective separation applies in $D$ with the fixed
bases $R,A$. We give the details to specify the needed
relativization.

Every set of $D$ has a definition over a relative set level
from the fixed bases, ordinal parameters and a single real.
Indeed the extra elements of the transitive base besides
$R,A$ and natural numbers are reals. Write
$\Theta=\ell(R)^D$ and $H=\mathrm{HOD}_{R,A}^D$, with
$R,A$ used as fixed definitional parameters. There is no
requirement that $A$ itself be hereditarily definable.
For each positive $\alpha<\Theta$ take the first ordinal
template for a surjection from $R$ to $\alpha$ with some
real parameter. Allow the parameter to vary over the first
component of $R^2$, using zero as default, and apply the
surjection to the second component. This gives a uniform
family in $D$, so $\Theta$ is regular there and in $H$.
The corresponding prewellorders show that $\Theta$ injects
into $\mathcal P(R)^D$.

Force over $D$ with the wellorderable order
$P=\operatorname{Add}(\Theta,\Theta)^H$. This adds no reals.
For any countable list of dense open sets below a condition,
vary the real parameter of its definition, replacing invalid
instances by the trivial list. To meet the demands so indexed
by $\omega\times R$, use the $H$-wellorder of the order to
take the first extension meeting any as yet unmet demand,
marking every demand thereby met. At limits below $\Theta$
take the first lower bound. All these initial segments are
definable from the fixed bases and parameters in $H$ and
have entries in $H$, hence belong to $H$. Thus closure in
$H$ suffices. If the process continued through $\Theta$,
first-hit stages would give a surjection from
$\omega\times R$ onto $\Theta$. Taking a lower bound at the
actual stopping point meets the original list. Apply this to
all bit decisions for a real name on each cone.

Write $g_i$ for the generic columns and put
$$
  a_i=\{g_i\triangle e:e\subseteq\Theta\text{ bounded},\ e\in H\},
  \qquad F=\{a_i:i<\Theta\}.
$$
In the full extension $D[G]$ use $N=L(R,A,F)$. This model
contains $A$ and has the same reals. Each of its subsets of
$F$ has a definition from the fixed bases, ordinal data,
ground parameters and only finitely many of the classes
and translated columns. Interchanging any two columns outside
those finitely many indices, with bounded translations in
$H$ correcting any conflicting bits of a deciding condition,
shows that their membership must be the same. The motion
fixes the ground predicate $A$. The classes are distinct by
generic disagreement on unbounded coordinates. Thus $F$
is amorphous in $N$, with its free cofinite ultrafilter.
The injection of $\Theta$ into $\mathcal P(R)$ persists as
$D\subseteq N$, so $F\subseteq\mathcal P^2(\Theta)$ injects
into $\mathcal P^3(R)$. This gives $\mathsf U_4$ in $N$.

## 3. Pulling back the binary witness

Suppose $\mathrm{ZF}+\mathsf U_4$ proves (1). In $N$ take
a witness $B$ for the specified $A$. If $B=A$, the equal
case already works in the ground by equality of real sorts
and arithmetic absoluteness.

Otherwise fix an $x_0\in R$ on which $B$ differs from $A$.
This is a ground real. Replace the primitive equality test
by false in all constraints and include the single unary
constraint $B(x_0)\ne A(x_0)$. These are ground binary
constraints on the bits of a subset of the fixed $R$. They
have a solution in $D[G]$. Fix a name and a condition $p$
forcing it to solve them. For each $x$ take the first condition
$q_x\le p$ in a ground wellorder of $P$ deciding the value at
$x$, and use its answer. If any two answers violated their
constraint, $q_x$ would already decide the opposite answer
at $y$ and $q_y$ the opposite answer at $x$. Each would
have to be strictly earlier than the other. The unary
condition also holds, since it was forced by $p$. This
gives a solution in $D$, unequal to $A$, and hence the
desired witness in the original universe. As usual the
argument uses forcing and finite relativization of proofs
over $\mathrm{ZF}$, with no assumption of a transitive model.
$\square$
