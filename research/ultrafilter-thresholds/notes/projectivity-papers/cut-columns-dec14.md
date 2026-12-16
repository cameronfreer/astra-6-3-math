# Why cutting the ordinal columns does not suffice in a sealed tower

Research note, 14 December 2026

In the general upper bound, Cohen columns \(g_i\subseteq\Theta\)
are taken modulo bounded changes. One might pass to a larger
elementary model, put \(\theta\) equal to the old cut of \(\Theta\),
and use the new surjection from the reals onto \(\theta\) to lower
the rank of the restricted columns. There is a difficulty even
when the ordinal definitions of the restrictions in the larger
model use parameters outside the intended smaller hull.

The first two arguments concern columns coded by ordinals.
The third also applies to arbitrary new subsets of the reals
in an elementary extension satisfying \(V=L(R)\).

## 1. The uncountable-cofinality test

Let \(K\prec N\) have the same reals. Work with identified
members of \(K\). Suppose \(\nu=\omega_1,\ \kappa=\nu^+\)
and every ordinal \(<\kappa\) of \(N\) belongs to \(K\).
Assume the two models have the same subsets of \(\nu\).
Fix a sequence \(\kappa_n\nearrow\kappa\) in \(K\).
Suppose \(\theta\) is an ordinal in \(K\) with a bijection
\(e:\kappa\to\theta\) in \(\mathrm{HOD}^K\). For instance
these cardinal bounds hold in the proposed application if
\(\Theta=\kappa^+=(\kappa^+)^{\mathrm{HOD}}\) and
\(\kappa\le\theta<\Theta\).

For \(g\subseteq\theta\) in \(\mathrm{HOD}^N\), the sets
\[
          t_n(g)=\{\xi<\kappa_n:e(\xi)\in g\}
\]
belong to \(\mathrm{HOD}^K\). In fact they are in
\(\mathrm{HOD}^N\) by elementarity and definability.
Using a single \(K\)-injection \(\kappa_n\to\nu\) for a fixed
\(n\) puts \(t_n(g)\) in \(K\) by the common power set.
Now elementarity brings HOD membership down to \(K\).
This reasoning needs no sequence of the injections.

Suppose that \(S\) is a ZF model with \(K=L(R)^S\) in which
the proposed family of classes is present. The column data
are compared with \(N\) on the same underlying ordinals and
the same map \(e\). Assume that each class consists of subsets
of \(\theta\) equal modulo bounded subsets, that different
classes are inequivalent in this sense, and that each has a
representative \(g\) as above. Assume also
\(\operatorname{cf}^S(\theta)>\omega\).

In \(S\) assign to each class the sequence of least
\(\mathrm{HOD}^K\) indices for subsets of \(\kappa_n\)
agreeing with \(t_n(g)\) except on a set with bounded
\(e\)-image in \(\theta\). Use a fixed canonical HOD order,
computed in \(K=L(R)^S\). The definition is independent of
which member of the class is examined, even if only one
representative satisfies the HOD hypothesis. The sequence is
injective on the classes. Equal codes give bounded differences
on each \(e[\kappa_n]\), hence a bounded difference on the union.
This uses uncountable cofinality and the uniquely determined
suprema of the differences.

Consequently the classes cannot form an amorphous set. Indeed
the image of an amorphous set under an ordinal-valued map is
finite. For each coordinate exactly one value occurs cofinitely.
The exceptional finite sets cannot have infinite union inside
an amorphous set, since their increasing finite unions would
then split their union into infinitely many nonempty disjoint
successive differences. Thus an injection into ordinal sequences
is impossible. More generally a countably complete ultrafilter
with all ordinal pushforwards principal cannot be free on these
classes.

## 2. Countable cofinality and covering

The following additional assumption subsumes the tower application.
In \(S\), let \(K=L(R)\), suppose \(\nu=\omega_1^L=\omega_1\),
\(\kappa=(\nu^+)^K\) remains a cardinal in \(S\), and
\(\mathcal P(\nu)^K=\mathcal P(\nu)^S\). Assume there is no
\(0^\#\). Then
\[
             (\mathrm{Ord}^\omega)^S=(\mathrm{Ord}^\omega)^K .
\]
Indeed take \(r:\omega\to\mathrm{Ord}\) in \(S\) and apply
Jensen covering in the choice model \(L[r]\) to
\(\nu\cup\operatorname{ran}(r)\). This gives a constructible
cover \(C\) of size \(\nu\) in \(L[r]\). Its order type is
less than \(\kappa\), since \(\kappa\) is still a cardinal
in \(L[r]\). The set \(C\) lies in \(K\) and there admits
an injection into \(\nu\). Code \(r\) with this injection as
a subset of \(\nu\). The code belongs to \(K\) by hypothesis,
which proves the claim. This is the covering step in the
[finite-rank manuscript](ultrafilter-levels.tex).

Hence if \(\operatorname{cf}^S(\theta)=\omega\) and every
proper initial segment of a column \(g\subseteq\theta\) belongs
to \(\mathrm{HOD}^K\), then \(g\in K\). Take a cofinal
\(\omega\)-sequence in \(\theta\) and the HOD indices of the
corresponding initial segments. Both ordinal sequences are in
\(K\), where their union reconstructs \(g\). For a restricted
old Cohen column each proper initial segment was already in
the original HOD, since the high Cohen forcing decides any
fixed proper initial segment on a dense set.

In fact under the hypotheses of part 1 the same covering
calculation gives \(g\in K\) in either cofinality, provided the
representative itself belongs to \(S\). The sequence of HOD
indices for the exact \(t_n(g)\)'s belongs to \(K\) and
determines \(g\). Thus increasing the HOD definition rank of
the entire restriction above the smaller hull is insufficient.
The smaller records still reconstruct it once covering applies.

## 3. A common-subset theorem

Suppose \(K\prec N\) are models of ZF with the same reals.
Let \(S\) be another ZF model with these reals and with
\(K=L(R)^S\). Identify the common sets with their extensions
on the indicated sorts. Assume

* \(K\) has a sequence \((B_n:n<\omega)\) in
  \(\mathrm{OD}_a^K\) covering the reals, where \(a\) is a
  fixed real and each \(B_n\) admits in \(K\) an injection
  into a common ordinal \(\nu\).
* \(K,N\) have the same subsets of \(\nu\) and the same
  elements of \(\nu\).
* Every sequence of ordinals of length \(\omega\) in \(S\)
  belongs to \(K\).

For every real \(x\) one has
\[
    \mathcal P(R)^S\cap\mathrm{OD}_x^N
                            \ \subseteq\ \mathcal P(R)^K.
\]
In particular, if \(N\models V=L(R)\), then
\[
                \mathcal P(R)^S\cap\mathcal P(R)^N
                               =\mathcal P(R)^K .
\]

**Proof.** Take \(b\) in the indicated intersection. For
each \(n\), fix one injection \(i:B_n\to\nu\) in \(K\).
It still has the same graph in \(N\), since its domain and
codomain have no new elements. In \(N\), \(i[b\cap B_n]\)
is a subset of \(\nu\), hence belongs to \(K\). Its inverse
image puts \(b\cap B_n\) in \(K\). As this set is
\(\mathrm{OD}_{a,x}^N\), elementarity gives
\(b\cap B_n\in\mathrm{OD}_{a,x}^K\). This inference uses
the definability of membership in the OD class. The ordinal
parameters exhibiting it in the two models need not agree.

In \(S\) use the definable inner model \(K=L(R)\) to list
the least ordinal definition indices, in \(K\) over \(a,x\),
of the successive \(b\cap B_n\). Replacement in \(S\) gives
one sequence of ordinals. By hypothesis it belongs to \(K\).
There one can decode the sequence with \(a,x\) and take the
union, recovering \(b\). No sequence of the injections \(i\)
was used. Finally every subset of the reals in a model of
\(V=L(R)\) has an ordinal definition from one real, by the
finite-term description of constructibility over \(R\).
\(\square\)

Thus changing the real surjection used to encode each column
separately inside \(N=L(R)^N\) does not escape the obstruction.
In the sealed tower, a construction relying on genuinely new
subsets of the reals must leave at least one of these assumptions.
