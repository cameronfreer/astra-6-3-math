# Bounded Cohen columns in a union of small generic extensions

Research note, 14 December 2026

Write \(U_3\) for the existence of a nonprincipal ultrafilter on
\(\mathcal P(\mathcal P(2^\omega))\). The argument below is a
projective transfer. It allows the set of reals to change. In
particular the strong limit in the statement can have countable
cofinality.

**Theorem.** Suppose \(V\models\mathsf{ZF}\) and \(H\) is an inner
model of \(\mathsf{ZFC}\). Let \(\kappa=\omega_1^V\). Assume

1. \(\kappa\) is a strong limit cardinal of \(H\).
2. Each real in \(V\) belongs to some \(H[G]\subseteq V\) with
   \(G\) generic over \(H\) for a forcing of \(H\)-size \(<\kappa\).

In a forcing extension of \(H\) there is an inner model \(N\) of
\(\mathsf{ZF}+U_3\) with the same second-order arithmetic theory
as \(V\), allowing real parameters in \(H\). The ultrafilter can
be taken to concentrate on an amorphous subset of the double
power set of the reals.

The proof has two parts. The first recalls the small-forcing
semantics of [the countable-cover note](../projective-countable-cover.md),
parts B and C. The second uses bounded changes to assemble the
ultrafilter while keeping the prescribed interpretation of the
real quantifiers.

## 1. The small-forcing interpretation

Replace each existential real quantifier in a fixed formula,
recursively, by
\[
 \exists P\ \exists p\in P\
 \bigl[|P|<\kappa\ \wedge\
 p\Vdash_P\exists y\in2^\omega\,
                  \theta^\star(\check\kappa,y,\check{\vec x})\bigr].
\]
Here \(P\) ranges over forcing notions and \(\theta^\star\)
is the translation of the matrix. Use negation for universal
quantifiers and leave the arithmetic operations and integer
quantification unchanged. At the root evaluate the result in
\(H\).

Indeed let \(W=H[G]\subseteq V\) be any such small extension.
It still sees \(\kappa\) as a strong limit cardinal. Cardinality
follows by downward absoluteness from \(V\). For each
\(\mu<\kappa\), subsets of \(\mu\) in \(W\) are read by names
coded by subsets of \(\mu\times P\) in \(H\), fewer than
\(\kappa\). Thus each small forcing in \(W\) has only countably
many dense sets externally in \(V\), and any condition lies in a
\(W\)-generic filter in \(V\). The resulting extension is again
small over \(H\), by presenting the second forcing on a fixed
ordinal less than \(\kappa\) below a condition in the first
generic. This calculation does not require regularity.

Conversely, any real \(y\in V\) can be included in a further
small extension of \(W\) inside \(V\). Code \(G\) and \(y\)
by one real, using a fixed \(H\)-enumeration of \(P\) and
a real coding its order type. By hypothesis this code belongs
to an extension by a small forcing over \(H\). Its Boolean
completion in \(H\) has size \(<\kappa\), and the intermediate
model theorem gives a quotient of size \(<\kappa\) over \(W\).
Consequently induction on the formula identifies truth in \(V\)
with translated truth in \(W\) for parameters in \(W\). In
particular this works for \(W=H\).

## 2. A different realization of the real quantifiers

Over \(H\) force with the finite-support product, for
\(\alpha<\kappa\), of
\[
  \operatorname{Fn}(\omega,\alpha+1,{<}\omega)
       \times\operatorname{Fn}(\omega\times\omega,2,{<}\omega).
\]
Write \(G\) for the generic, \(W_\beta=H[G\restriction\beta]\)
for the initial extensions and
\[
       R_*=\bigcup_{\beta<\kappa}(2^\omega)^{W_\beta}.
\]
Let \(x_{\alpha,i}\) be the \(i\)-th Cohen real at stage \(\alpha\).
The structure \((\omega,R_*)\) has the same truth predicate
for each fixed formula and parameters from \(H\) as in part 1.
Here one argues by induction at all intermediate worlds
\(W\) which are small forcing extensions of \(H\) contained in
some \(W_\beta\), including \(H\). Each \(W_\beta\) is such a
world since its product has size \(<\kappa\), and a forcing of
size \(<\kappa\) in \(H\) preserves the strong limit cardinal
\(\kappa\). For the latter, preservation of the cardinal follows
from the chain condition at the successor of the size of the
forcing, and the calculation with subset names is as above.

A real in \(R_*\) belongs to a later \(W_\gamma\) containing
the given world \(W\). The quotient over \(W\) is small by
the same intermediate-model argument. Conversely a forcing
of size \(<\kappa\) in \(W\) and its family of dense sets
in \(W\) are both countable in a sufficiently late \(W_\gamma\).
Use their wellorders in \(W\) and the collapse coordinates.
One can build the desired generic through any prescribed
condition in \(W_\gamma\). This proves both steps for real
quantification, also when \(\operatorname{cf}^H(\kappa)=\omega\).

## 3. The columns

In \(H[G]\) define \(c_i(\alpha)=[x_{\alpha,i}]_{E_0}\),
where \(E_0\) denotes equality except at finitely many bits.
These are subsets of \(R_*\). For an arbitrary sequence \(c\)
of length \(\kappa\) of subsets of \(R_*\), code it by
\[
 B(c)=\{\langle w,y\rangle:
 w\in R_* \text{ codes a wellorder of type }\alpha<\kappa,\
                         y\in c(\alpha)\}.
\]
Use the usual recursive pairing on reals. The set \(R_*\) is
closed under pairing and contains a code for every such
\(\alpha\). Hence \(B\) is injective and takes values in
\(\mathcal P(R_*)\).

Put
\[
 A_i=\{ B(c):\exists\beta<\kappa\
        [c\restriction\beta\in W_\beta\ \wedge\
         c\restriction[\beta,\kappa)
           =c_i\restriction[\beta,\kappa)]\},\qquad
 \mathcal A=\{A_i:i<\omega\}.
\]
In this definition the permitted heads may equivalently be
listed by the sets
\((\mathcal P(2^\omega)^\beta)^{W_\beta}\). All these sets
have the usual product names in \(H\). Every head can be
lengthened to any larger bound by retaining the intervening
entries of the given column. Distinct columns have disjoint
classes since different coordinates at any one stage are
forced to be \(E_0\)-inequivalent.

Take \(N=L(R_*,\mathcal A)\) in \(H[G]\), with the transitive
closure of the displayed parameters included at the base.
Thus \(N\) satisfies ZF. Each element has an ordinal definition
in \(N\) from the two parameters and finitely many members
of their transitive closure, by induction on the constructible
hierarchy. Those extra parameters require at most finitely
many \(A_i\), finitely many codes \(B(c)\) of their members,
and finitely many reals of \(R_*\).

## 4. Real preservation and the ultrafilter

For any such finite list choose \(\beta<\kappa\) large enough
for every real and every exceptional head to be in \(W_\beta\).
Over \(W_\beta\), finite flips of Cohen bits in the tail and
finite permutations of domain positions of the tail collapse
coordinates form a weakly homogeneous group. In fact, given
two conditions, move the finitely many occupied collapse
positions of one off those of the other, and flip just the
disagreeing common Cohen positions. This makes the conditions
compatible. These operations preserve \(R_*\), each \(c_i\),
all the allowed sets of heads, and the given parameters.
Consequently every digit of a real defined as above is decided
by the tail maximum, and that real belongs to \(W_\beta\).
For this argument a formula defining a unique real can be
replaced by the bit tests for the unique object satisfying it,
using the empty real as default in case uniqueness fails.
It follows that \(R^N=R_*\).

Finally let \(D\subseteq\mathcal A\) belong to \(N\). Let
\(J\subseteq\omega\) be the finite set of column indices used
by the extra parameters of a definition of \(D\). Suppose
\(i,j\notin J\) and some condition forces opposite answers
to membership in \(D\) for \(A_i,A_j\). Increase \(\beta\)
to include the support of that condition. The automorphism
swapping the two indices on all Cohen coordinates at stages
\(\ge\beta\) fixes the condition and all parameters of the
definition. It interchanges \(A_i,A_j\), because the initial
segments of both columns up to \(\beta\) are in \(W_\beta\)
and permitted heads can be lengthened to \(\beta\). This is
a contradiction. Thus \(D\) is finite or cofinite. The set
\(\mathcal A\) is infinite, as witnessed by arbitrarily large
finite subfamilies in \(N\). Its cofinite filter in \(N\) is
a nonprincipal ultrafilter, which pushes forward by inclusion
to \(\mathcal P(\mathcal P(R^N))\). \(\square\)

In particular the small genericity and strong-limit calculations
in parts A and B of the countable-cover note suffice when the
ambient model has an ordinal-definable countable cover by countable
sets, allowing a fixed set-of-ordinals parameter. This does not
assume such a cover belongs to \(L(R)\). The same transfer works
without a cover whenever the two hypotheses of the theorem hold.
