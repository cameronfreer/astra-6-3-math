# An uncountable family of Cohen coordinates from linear primitives

Let \(\nu=\omega_1\) and let \(C=x+[\nu]^{<\omega}\) be one class
of subsets of \(\nu\) modulo finite difference. Fix a set of ordinals
\(S\) and use ordinal definitions with this parameter. Suppose \(C\)
is definable and every nonempty definable subset of \(C\) is
uncountable. Write \(H=\mathrm{HOD}_S\), and assume
\(\nu=\omega_1^H\) and \(H\models\mathrm{CH}\). We work in
an ambient choice model for the preservation statements below.

For a character \(\chi:[\nu]^{<\omega}\to\mathbb F_2\) in \(H\),
a definable primitive is a definable function
\(u:C\to\mathbb F_2\) satisfying
\[
                          u(y+F)=u(y)+\chi(F).
\]
Let \(Q\) denote the quotient of the space of such characters by
the subspace admitting definable primitives.

**Proposition.** Suppose \(\dim Q<\omega\).

1. If every Luzin set of \(H\) remains Luzin, then
   \(\mathrm{HOD}_{S,y}\) contains an
   \(\operatorname{Add}(\omega,\omega_1)^H\)-generic over \(H\)
   for every \(y\in C\).
2. If every Sierpiński set of \(H\) remains Sierpiński, then
   \(\mathrm{HOD}_{S,y}\) contains a generic for the random
   algebra on \(2^{\omega_1}\) over \(H\), for every \(y\in C\).

A Luzin set meets each meager set in a countable set. A Sierpiński
set has the corresponding property for null sets. The preservation
hypotheses concern the old sets of points themselves. In fact the
proof only needs preservation against translates of old closed
nowhere dense sets in the first case and translates of old Borel
null sets in the second.

## The matrix

Work in \(H\). Use \(\mathcal J\) for the meager ideal or the null
ideal on countable Cantor products, as appropriate. Construct a
homomorphism
\[
                 \Lambda:[\nu]^{<\omega}\longrightarrow 2^\nu
\]
with the following properties for every countably infinite
\(D\subseteq\nu\) in \(H\).

* The projection \(F\mapsto\Lambda(F)\restriction D\) has countable
  fibers.
* The set of distinct projected values meets each Borel
  \(\mathcal J\)-small set in only countably many points.

By CH there are \(\nu\) pairs \((D,B)\), where \(D\) is as above and
\(B\) has a Borel code for a \(\mathcal J\)-small subset of \(2^D\).
List them, including each pair \((D,\{0\})\). At stage \(\beta<\nu\)
choose \(v_\beta\in2^\nu\) so that for each earlier pair \((D,B)\)
and each \(F\in[\beta]^{<\omega}\),
\[
           \left(v_\beta+\sum_{\alpha\in F}v_\alpha\right)
                       \restriction D\notin B.
\]
Only countably many coordinates are involved and each forbidden
condition gives a meager, respectively null, cylinder on their
union. Their countable union does not cover that product. Make the
choices with the wellorder in \(H\). Set
\(\Lambda(F)=\sum_{\alpha\in F}v_\alpha\).

For any listed pair, a nonempty \(F\) of sufficiently high maximum
misses its forbidden set in the projection, so only countably many
\(F\)'s can hit it. The special case \(B=\{0\}\) bounds the projected
kernel, and every fiber is a coset of that kernel. In particular
the projections have size \(\nu\). A fixed old enumeration of \(D\)
identifies the projected set with a Luzin or Sierpiński set of reals
in \(H\).

## Simultaneous primitives

Take representatives \(\chi_1,\ldots,\chi_l\) for a basis of \(Q\).
The family of tuples of primitives of these characters is nonempty
and finite, with \(2^l\) elements. Each tuple is definable from
\(S,y\) and finitely many bits for any \(y\in C\), by taking the
values at \(y\). Fix one such tuple \(t\). Every nonempty subset
of \(C\) definable with the extra parameter \(t\) is still uncountable.
Otherwise the union of the countable outputs of that definition
over the finite list of possibilities would be a nonempty countable
set definable from the original parameters.

For each coordinate of \(\Lambda\), subtract a linear combination
of the basis representatives so that the difference admits a
definable primitive. Use least definitions to choose these uniformly,
then add back the corresponding combination of members of \(t\).
Collect the primitives to obtain a definable map with parameter \(t\)
\[
                    w:C\to 2^\nu,\qquad
                    w(y+F)=w(y)+\Lambda(F).
\]
Each \(w(y)\) belongs to \(\mathrm{HOD}_{S,y}\).

Suppose now \(w(y)\restriction D\) belongs to a small Borel set
\(B\) coded in \(H\). Interpret the code in the ambient universe.
The set \(p\) of such \(y\)'s is definable with the permitted
parameters, including \(t\), so it is uncountable if nonempty.
Fix \(y\in p\). The translates
\[
            \{\Lambda(y+z)\restriction D:z\in p\}
\]
form an uncountable set by the countable-fiber property. They are
old projected values, since every finite set of ordinals is old.
They lie in the translate \(B+(w(y)\restriction D)\), contradicting
the preservation hypothesis. Thus every \(w(y)\) avoids every
old-coded small Borel cylinder on countably many coordinates.

For the Cohen case, each old maximal antichain of finite partial
binary functions on \(\nu\) is countable by the delta-system
argument. The complement of the union of its cylinders is a closed
nowhere dense set on countably many coordinates. It is avoided
by \(w(y)\), which therefore gives the required generic after
reindexing \(\nu\) by \(\nu\times\omega\).

For the random case, use the measure algebra of the product
sigma-algebra modulo null sets. Its members have representatives
on countably many coordinates, and every old maximal antichain
is countable by finite measure. Evaluation of representatives
at \(w(y)\) is independent of the choice of representative
because old-coded null sets are avoided. The complement of the
union of representatives of a maximal antichain is another such
null set. Thus evaluation gives the required generic. \(\square\)

## Relation to the finite-group argument

Under either preservation hypothesis, failure of the indicated
generic conclusion implies that \(Q\) has infinite dimension.
This is stronger than the existence of two independent characters.
The bounded-versus-unbounded cohomology distinction in
[the central lifting argument](central-lifts-dec14.md) still applies.
The preservation assumptions cannot simply be omitted from the
matrix proof. The translating vector \(w(y)\) itself can be new,
so the old countable-intersection property for old Borel codes
does not apply directly to the translate.
