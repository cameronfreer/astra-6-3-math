# Projective descent through rows of independent copies

Research note, 14 December 2026

The following result is a sufficient criterion, with explicit
hypotheses on the rows. In particular it is not a construction
of a tower satisfying those hypotheses. The argument uses only
finite supports of *definitions*. The forcing itself may use
countable supports.

## 1. The setting

Let \(V\models\mathrm{ZF}\),
\(\nu=\omega_1^L=\omega_1^V\), \(\kappa=(\nu^+)^V\).
Assume a projective interpretation of \(H_\kappa^V\) as in
[the capture note](projective-capture-dec14.md). Let \(S\)
be a fixed parameter in that segment, and let \(C_i\) be a
uniformly projectively presented sequence of individual
\(E_0\)-classes of reals. We need no wellorder of their union.

Suppose that \(Y_j\), \(j\ge1\), are uniformly presented
elements of \(H_\kappa^V\). Put
\[
       K_{j,d}=(S,(Y_i:1\le i\le j),(C_i:i<d)),\qquad
       N_{j,d}=L(K_{j,d}),\qquad
       X_{j,d}=L_\kappa(K_{j,d}).
\]
The hierarchy uses the transitive closure of the indicated
parameters. Additional ground data for row \(j\) may be
included in its preceding parameter. We use \(d\ge j\),
and retain \(d\) when decreasing \(j\).

Here are the row hypotheses for \(j>0\) and \(d\ge j\).

* Over \(M=N_{j-1,d}\), the row comes from the product
  \(Q^I\) with finite or countable supports, where \(I\)
  is an uncountable ordinal of \(M\) and \(Q\in M\cap
  H_\kappa^V\). More precisely, in a common outer world
  with the same ordinals there is an \(M\)-generic for
  this product, and \(Y_j=\{G_i:i\in I\}\) is the set
  of its individual coordinate filters. Assume the
  filters distinct. Only the unordered set need belong
  to \(V\). The poset \(Q\) and its order are uniformly
  projectively given on the indicated codes.
* There are uniformly projective maps \(f_y:\nu\to
  \lambda_{j-1}\) onto for \(y\in Y_j\), where
  \(\nu<\lambda_{j-1}<\kappa\). The ordinals are
  uniformly projectively specified.

One can equally use copies \(y_i\) carrying the filters,
provided their incidence with conditions is recognizable
in the tests, they are equivariantly defined from the
individual generic coordinates, and every additional
element of their transitive closures is definable from
the copy and earlier parameters. The literal filter
version avoids those extra assumptions.

For a transitive parameter base of hereditary size at
most \(\nu\) in \(V\), each level below \(\kappa\) of
its constructible hierarchy, including the construction
and satisfaction tables to that level, is in \(H_\kappa^V\).
Indeed use the externally given wellorder of the base and
the recursion on formulas with finite parameter lists.
The resulting wellorder of any one level is available in
\(V\), regardless of any internal failure of choice.
We also have
\[
                N_{j,d}\cap H_\kappa^V=X_{j,d}.
                                                               \tag{1}
\]
For the nontrivial inclusion, take a sufficiently large
limit level containing the object and the base. Form a
Skolem hull in \(V\) containing pointwise the transitive
closures of both. The hull has size at most \(\nu\) by
the external wellorder just described, used now for the
larger level as well. Include the levels and their
satisfaction predicates in the hull language. Its collapse
fixes the two transitive closures and gives a level of
the same hierarchy: induction through the collapsed
ordinals starts with the fixed base, takes all definable
subsets at a successor using the satisfaction predicates,
and takes unions at limits. Its height is below
\(\kappa\), proving (1).

## 2. A dichotomy for one row

**Proposition 1.** For \(a\in X_{j,d}\), \(j>0\), a fixed
projective procedure gives either

1. an injection from \(\lambda_{j-1}\) to \(\nu\), or
2. a canonical label \(b(a)\in X_{j-1,d}\), injective
   on the domain where this second alternative is used.

All tests here are on \(H_\kappa^V\) codes and do not use
the indexing of \(Y_j\).

**Proof.** Use term descriptions of \(a\) of the form
\[
                      F_e(p,\bar y),
                                                               \tag{2}
\]
where \(p\in X_{j-1,d}\) is a tuple of earlier parameters,
\(\bar y\) is a finite tuple of distinct members of \(Y_j\),
and \(e\) specifies a formula, a level below \(\kappa\)
of the hierarchy with base \(K_{j,d}\), and finitely many
ordinal parameters there. The result is the unique value
in that level, if one exists. These terms suffice by the
definability recursion. The new base elements apart from
the unordered set \(Y_j\) are the individual filters and
members of their transitive closures, the latter already
available as earlier parameters.

Take the ordinary finite sets of entries of the tuples
\(\bar y\) in (2) giving \(a\), over all valid \(p,e\).
If no two are disjoint, use the transversal argument of
[the bounded tests note, Lemma 5](bounded-tests-dec14.md)
to give alternative 1. Its computation uses only the
predicate for the individual tuples, even if the entire
set of descriptions has no code.

Otherwise the two terms give product names supported
by disjoint finite index sets. There is a condition
forcing their equality, by the truth lemma in the
product extension. Term evaluation is absolute there
since the ordinal levels and the base are the same.
[The disjoint-support lemma](disjoint-supports-dec14.md)
gives an invariant name \(\dot a\) with value \(a\).
The proof of that lemma also works over the present
possibly choiceless ground. Only permutations of the
wellordered index set are used, and one can move
countable supports to fresh indices by explicit
enumeration. If the ground has countable cofinality
at its first uncountable ordinal, choose fresh indices
from the complement of the finitely many countable
sets, whose union is countable.

Here is the point that allows intrinsic recognition of
an earlier label. Fix one description (2) of \(a\).
Let \(J\) be the corresponding finite set of indices.
Take a condition in the generic forcing (2) equal to
\(\dot a\). Its restriction to \(J\) already forces
this equality. Otherwise a condition extending that
restriction forces inequality. Move the other
coordinates of the first condition off the support
of the second, fixing \(J\). The terms and the
invariant name are unchanged, while the two resulting
conditions are compatible, a contradiction.

Thus there is a finite tuple of conditions
\(\bar q\in Q^{|\bar y|}\) such that
\[
       \{F_e(p,\bar z):
              \bar z\text{ distinct in } Y_j,\ 
              q_i\in z_i\text{ for each }i,\
              F_e(p,\bar z)\text{ defined}\}=\{a\}.
                                                               \tag{3}
\]
Indeed any such tuple is carried from the original
one by some permutation of the index set, and the
transported condition belongs to the generic.
This proof uses the actual indexing only to establish
(3). The definition of (3) contains no such indexing.

Bound the term codes, ordinal parameters, earlier
parameters and finite conditions by one level
\(L_\delta(K_{j-1,d})\), \(\delta<\kappa\). Require also
the levels being tested in (2) to be below \(\delta\).
Choose the first \(\delta\) for which some instance
of (3) occurs. Such a bound exists by (1) and the
finiteness of the witnesses. Let \(J_a\) consist of
**all** triples \((e,p,\bar q)\) below that bound
satisfying (3).

The set \(J_a\) belongs to \(M\). To verify this at
the chosen ordinal \(\delta\), replace \(a\) by its
invariant name. The equation (3) for each possible
triple is an invariant forcing statement with ground
parameters, and therefore is decided by the top condition
by the disjoint movement of supports. Separation in
\(M\) using the forcing relation gives \(J_a\). It
is also hereditarily of size at most \(\nu\) in \(V\),
by its bound. Thus \(b(a)=(\delta,J_a)\) belongs to
\(X_{j-1,d}\) by (1). A triple in the nonempty \(J_a\)
uniquely determines \(a\), proving injectivity. The
bounded definitions, including minimality of \(\delta\)
and the tests of (3), are projective over the stated
codes. \(\square\)

## 3. Descent to a bounded row

Suppose the ambient small labels under discussion belong
to \(\bigcup_{j\le d<\omega}X_{j,d}\). For each label
choose its first pair \(j,d\) in a fixed enumeration.
This is testable by the level definitions. At a requested
cutoff \(m\), apply Proposition 1 repeatedly until one
gets an injection as in alternative 1 or reaches row
\(\min(j,m)\). Keep the original pair \(j,d\) and the
remaining row index in the output. The successful descent
without a collapse is injective by induction, and the whole
procedure is projective since a finite computation can be
given by one list of \(H_\kappa^V\) codes.

For use in [the low profile criterion](bounded-tests-dec14.md),
include in the unary profile the bits of each collapse
injection returned by this procedure, for **all** cutoffs
\(m\), tagging the relevant ordinals and integers. If the
profile is bounded at \(m\), and the model supplying that
bound still regards each \(\lambda_i\), \(i\ge m\), as
a cardinal above \(\nu\), alternative 1 cannot occur
above the cutoff \(m\). The graph would have a bounded
ordinal code in the profile, contradicting that cardinality.
Thus the low labels inject projectively into the union of
the \(X_{i,d}\) with \(i\le m\), with the extra integer
tags understood.

At \(m=0\), when \(S\) is the ordinal parameter of
[the projective marker calculation](projective-markers-dec14.md),
this is precisely its terminal domain. At \(m>0\) one
still has to justify the marker bound with the fixed
first \(m\) high rows available as additional parameters.
The low profile criterion allows a fixed real parameter
from a later bounded layer to code those rows. It does
not automatically imply preservation of the marker
argument in that expanded language.

Other remaining hypotheses are the actual row generics,
their projective presentation, coverage of the labels by
the directed union, and the requisite capture of ordinal
subsets. None is inferred from the abstract descent.

## 4. Including countable tuples

Here is a version permitting genuinely countable supports in
the hierarchy. Assume the product is taken with countable
supports over an earlier \(M\) satisfying countable choice.
At row \(j\) include in the new base, with \(Y_j\), the set
\[
         T_j=\{(G_{i_k}:k<\omega):(i_k:k<\omega)\in M\}.
\]
Require that this set belongs to \(H_\kappa^V\) and is
uniformly projectively presented. A sufficient recognition
condition is given in Section 3 of
[the disjoint-support note](disjoint-supports-dec14.md).
Use the expanded bases at all subsequent rows.

Suppose also that the tuple domain of \(T_j\) does not
depend on the auxiliary depth \(d\) being used in the
descent. One can weaken this requirement as follows.
Fix a common, permutation-invariant class of allowed index
tuples in the earlier grounds, and require that any two
of its injective tuples of the same length be carried
to one another by an allowed index permutation. The
disjoint movement of supports in Lemma 1 of the earlier
note must also be possible by these permutations. The
full set of earlier-ground index tuples with the full
earlier-ground permutation group satisfies both conditions
at each fixed \(d\).

In (2) allow finite tuples of distinct filters and injective
members of \(T_j\). One such injective tuple suffices to
encode finitely many tuple parameters. Indeed the original
index sequences are available in the ground and can be
interleaved and stripped of repetitions. The maps recovering
the original tuples from the resulting list are in the
earlier ground and have hereditary size at most \(\nu\).
In (3) allow condition lists of corresponding finite or
countable length from the earlier ground. Their graphs are
also in \(H_\kappa^V\). The class of possible parameter
lists is taken from the earlier ground. Restrict the test
to the indicated tuple domain.

The only additional genericity check needed for (3) is
that for a countably supported product condition \(q\)
in the ground,
\[
        q\in G\quad\Longleftrightarrow\quad
                   q_i\in G_i\text{ for every }i.
\]
The forward implication is immediate. Conversely a ground
condition incompatible with \(q\) must have an incompatible
coordinate, since otherwise countable choice in the ground
gives common strengthenings on the union of the supports.
Thus the stated coordinatewise condition excludes every
incompatible member of the generic. The dense set deciding
\(q\) by extension or incompatibility proves the converse.
The supports in Proposition 1 are now countable, exactly
as permitted by the countable transversal argument and
the disjoint-support lemma. All remaining steps are
unchanged.
