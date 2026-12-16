# Perfect-tree coding after higher cardinal collapses

Research note, 14 December 2026

This is a variant of the Fischer–Friedman coding with perfect
trees, as presented for example in
[Fischer, Friedman and Khomskii, *Measure, category and projective
wellorders*, Section 3](https://www.logic.univie.ac.at/~vfischer/cichon_wellorder_s.pdf#page=8).
The presentation there assumes preservation of cofinalities.
Here higher cardinals may have been collapsed. We use a
slightly different bit test and require the levels of the
coding hierarchy to satisfy an extra constructible condition.
The following proofs concern this variant.

## 1. Coding levels and generic branches

Let \(\nu=\omega_1^L=\omega_1\) and \(A\subseteq\nu\).
We use \(\mathrm{ZF}^-\) with Collection, and include the
wellordering principle in the following transitive models.
Recursively let \(\mu_i\) for \(i<\nu\) be the least
ordinal above both \(i\) and \(\sup_{j<i}\mu_j\) for
which
\[
       L_{\mu_i},\qquad B_i=L_{\mu_i}[A\cap i]
\]
satisfy \(\mathrm{ZF}^-\), the wellordering principle,
and the assertion that every set is countable.
Both models compute the relevant countable ordinals
internally. The levels exist: work in \(L[A\cap i]\),
where \(\omega_1=\nu\), and apply the countable elementary
submodel argument to the two hierarchies at \(\nu\).
Their height-\(\nu\) levels satisfy the indicated theory
by regularity and constructible condensation. Equivalently
use the club of ordinals closed under witnesses for each
of their countably many formulas, including the parameter
\(A\cap i\) in the second hierarchy. The requirement on
the earlier \(\mu_j\)'s only imposes a countable bound.

Each later \(B_i\) contains the earlier \(B_j\)'s together
with the required initial list. Indeed \(A\cap j\) can be
computed from \(A\cap i\), and the indicated satisfaction
tests for the earlier set-sized levels are absolute.
The transfinite recursion through \(i\) is available
by Collection. More explicitly, the earlier levels are
bounded by \(\sup_{j<i}\mu_j<\mu_i\), so the search for
those levels can be made with that ordinal bound.

Write \(\operatorname{Gen}(B,T,x)\) when \(T\in B\) is a
perfect binary tree and \(x\in[T]\) meets every dense set
in \(B\) for the forcing of finite strings in \(T\) ordered
by extension. Define \(x\) to code \(A\) below \(\eta\)
when for every \(i<\eta\),
\[
           i\in A\quad\Longleftrightarrow\quad
               (\exists T\in B_i)\operatorname{Gen}(B_i,T,x).
                                                               \tag{1}
\]
The use of **some** old tree permits us to code a positive
bit inside any given perfect condition. To code a negative
bit we will rule out all the old trees at once.

Two elementary facts will be useful.

* Given a countable transitive \(B\) as above and a perfect
  \(T\in B\), there is a perfect subtree of \(T\) all of
  whose branches are generic through \(T\) over \(B\).
  Enumerate the dense sets of \(B\), and successively
  extend at each node on a finite front to meet the next
  dense set, then split again.
* If \(\mu=\operatorname{Ord}\cap B\), \(x\) is generic
  through some old perfect tree over \(B\), and \(g\) is
  a continuous real-valued function coded in \(B\), then
  \(g(x)\) cannot code a wellordering of \(\omega\) of
  type \(\mu\). The parameter \(x\) belongs to the
  transitive forcing extension \(B[G_x]\), where \(G_x\)
  is the filter of initial segments on that tree. This
  model has the same ordinals and contains \(g(x)\).
  It can compute the order type of any actual wellorder
  on \(\omega\) which it contains, contradicting the
  proposed order type.

For the latter argument, set forcing over these models of
\(\mathrm{ZF}^-\) needs no power set. The forcing relations
for names of bounded rank are obtained by recursion on
pairs of names for atomic formulas and by the ordinary
density clauses for formulas. To see preservation of
Collection, below a condition forcing totality collect
witness names on the set of pairs of a name in the given
domain name and a condition deciding it to be present.
Use conditions admitting a witness and include all
strengthenings in this collection step. Those conditions
are dense below each assertion of presence by totality.
Ground Collection provides a set of names capturing
witnesses on that dense family, whose evaluations suffice
by the truth lemma. Separation uses the forcing relation
on the domain name and the forcing set. The rank of any
evaluated name is bounded by its name rank, so the
height is unchanged. These observations supply the
wellorder recursion used above.

## 2. The conditions

For a perfect tree \(T\in L[A]\), let \(|T|\) be the first
\(i\) with \(T\in B_i\). It exists. In \(L[A]\) take a
countable elementary substructure of a sufficiently high
limit level containing \(T,A,\nu\), with
\(\delta=N\cap\nu\). Its collapse is
\(L_\gamma[A\cap\delta]\) by condensation for the
predicate hierarchy, and \(\delta\) is uncountable in
that collapse. Since \(L_{\mu_\delta}\) already contains
an enumeration of \(\delta\), we have
\(\gamma<\mu_\delta\). The collapse fixes the real
coding \(T\), so \(T\in B_\delta\).

The poset \(J(A)\) consists of the perfect trees \(T\)
in \(L[A]\) all of whose branches code \(A\) below
\(|T|\), ordered by inclusion. Trees and the countable
tests in (1) are absolute to further extensions with
the same countable codes. For any fixed \(i\), (1) is a
Borel assertion on \(x\) once a countable presentation
of \(B_i\) is given. Existence of a violation on a
closed tree is illfoundedness of a tree on \(\omega\).
The wellfounded case has an ordinal ranking already in
\(L[A]\), and the illfounded case has an old witness.
Thus the assertion about all branches is preserved.
Restrictions to nodes are conditions, since their
heights are at most the original height.

Write \(U\le_n T\) when \(U\subseteq T\) preserves the
first \(n\) splitting decisions. We use the standard
perfect-tree fronts indexed by strings of length \(n\)
recording which direction is taken at each of those
splits. A condition with no required split preservation
corresponds to \(n=0\).

**Lemma 1.** For \(T\in J(A)\), \(|T|\le i<\nu\), and
any finite \(n\), there is \(U\le_n T\) of height exactly
\(i\).

**Proof.** Induct on \(i\), allowing arbitrary \(T\) at each
step. The equality case is immediate. For \(i=j+1\),
first obtain a condition \(T'\le_n T\) of height \(j\).
Work in \(B_{j+1}\), which contains an enumeration of
\(B_j\). If \(j\in A\), use the first elementary fact
to refine \(T'\) to a perfect tree of branches all
generic over \(B_j\) through \(T'\), retaining the
designated finite front. If \(j\notin A\), take a real
in \(B_{j+1}\) coding a wellorder of type \(\mu_j\).
On every branch of \(T'\) beyond the front, prescribe
this real at the even-numbered subsequent splits,
leaving every other split free. This gives a perfect
subtree in \(B_{j+1}\). Reading those directions from
a branch is a continuous function on \([T']\) coded
in \(B_j\), extendable to the full space by a fixed
default continuation in the tree. The second elementary
fact rules out genericity over \(B_j\) through every
old perfect tree. Both constructions therefore code
the new bit, retaining the earlier ones.

No branch of the new tree belongs to \(B_j\). For the
positive bit an old branch cannot be generic through
an old perfect tree, since the incompatible nodes form
a dense set in the old model. For the negative bit its
presence would give a code in \(B_j\) of order type
\(\mu_j\). Hence the tree is not in \(B_j\), since
otherwise its leftmost branch would be there. Its
height is \(j+1\).

At a nonzero limit \(i\) with \(|T|<i\), work inside
\(B_i\), taking an increasing sequence of successor
heights below \(i\) cofinal in \(i\), starting above
\(|T|\). Choose successive extensions of these heights,
preserving at least \(n+k\) splits at step \(k\).
One can do so internally using the earlier lists of
coding levels. To spell out absoluteness of the choices,
all branches meet the required positive tests by
explicit generic fronts, and fail the required negative
tests by the explicit even-split coding. Alternatively
the correctness of the branch tests for each candidate
is absolute between \(B_i\) and the ambient universe
by the countable tree argument above: the earlier
coding models are countable in \(B_i\), and this
transitive model with Collection ranks its wellfounded
trees. A candidate of earlier height belongs to
\(B_i\), so the induction hypothesis supplies the
required choices there.

The intersection belongs to \(B_i\), is perfect,
preserves the requested front, and all its branches
code \(A\) below \(i\). At every successor height
strictly above the current one the construction
excluded branches of the preceding coding model.
Require this additional branch exclusion when choosing
the successors just used. The same explicit refinements
provide it. Thus no earlier \(B_j\) can contain the
intersection. Its height is \(i\). \(\square\)

When strengthening individual cones of a finite front,
one may raise each strengthened cone to a common
higher height and take their union. The union is in
the common coding level and every branch codes through
the preceding levels, so it is a condition. This also
permits restoring a front after making a decision on
one of its cones. The refinements to the common height
need not preserve anything beyond the stipulated front.

## 3. Local fusion

**Lemma 2.** Let \(\delta<\nu\) be limit and let
\((T_k:k<\omega)\) be a fusion sequence in \(J(A)\)
whose heights are below and cofinal in \(\delta\).
Suppose that the fusion tree \(T\) belongs to
\(B_\delta\). Then \(T\) is a condition. More generally
any perfect subtree of \(T\) belonging to \(B_\delta\)
is a condition.

**Proof.** Every branch codes the bits through every
height attained by a tree in the sequence. Thus it
codes \(A\) below \(\delta\). Membership in \(B_\delta\)
puts the height at most \(\delta\), which suffices.
\(\square\)

In particular a sufficient test for the hypothesis of
Lemma 2 is that the sequence be computed by a fixed
recursion from parameters in \(B_\delta\), with all
the required witnesses and choices available there.
The [common ladder calculation](ladder-payload-dec14.md)
gives one way to arrange this with several simultaneous
copies. At a single model \(N\prec L_\theta[A]\) with
\(\delta=N\cap\nu\), the collapse
\(L_\gamma[A\cap\delta]\) is an element of \(B_\delta\)
by the same height argument as before. Its dense sets,
conditions and enumeration can therefore be used for
the ordinary properness fusion. At each step meet the
next dense set below each cone of the protected front,
restore the front and raise to a common height below
\(\delta\) exceeding the next term of a cofinal ladder.
Use the enumeration of the collapsed model in
\(B_\delta\) for the choices. The collapsed conditions
are the original real tree codes. Lemma 2 gives a
master condition. This explains the extra requirement
on the constructible levels in the definition of
\(\mu_i\).

If further combinatorial thinning is required, the
following observation is useful. A countable diagram in
\(L_{\mu_\delta}\) for which a proposed solution is a real
satisfying arithmetic constraints has such a solution
in \(L_{\mu_\delta}\) whenever one exists externally.
The existence assertion is analytic in the diagram.
If its tree were wellfounded internally an ordinal
ranking from the transitive model with Collection would
refute the external witness. Thus the tree has an
internal branch. The first constructible solution in
that level belongs to every coding level containing
the diagram whenever the construction is made inside
the pure constructible segment. For a diagram instead
given in several different relative \(B_\delta\)'s,
this observation supplies existence in each of them
but need not supply the **same** solution. One can
use a common tree with a branch chosen canonically
by taking at each step the first successor still
having an infinite branch. Illfoundedness of the
individual subtrees is absolute here in both directions,
so this last rule computes the same branch in all the
models containing the same diagram.

## 4. Projective decoding

If \(G\) is \(J(A)\)-generic, the intersection of the
bodies of its conditions is a single real \(x\):
the dense sets increasing the stem decide arbitrarily
long initial segments. By Lemma 1, (1) for this real
holds through every \(i<\nu\). Thus the real determines
\(A\) by recursion, without \(\nu\) as a real parameter.

For a fixed countable ordinal \(i\) the computation uses
only countable objects. Give a real code for the
recursion through \(i+1\), including the earlier bit
string, the wellfounded diagrams of the levels, the
definability and satisfaction tables certifying those
levels, and the tables for all smaller ordinals needed
to check minimality of each \(\mu_j\). These form a
countable list since the heights are bounded by
\(\mu_i<\nu\). They exist in \(L[A,x]\), and also
in \(L[x]\): the same countable recursion there
has solutions since \(\omega_1^{L[x]}=\nu\), and its
bits are uniquely determined by (1). Verification
of the codes is projective by the usual wellfounded
diagram checks. In particular the assertions about
finite-string genericity are arithmetic in the
countable diagrams. The truth of (1) at each step is
absolute. By induction all valid diagrams give the
same output bit. This yields one fixed projective
relation on \(x\) and real codes of ordinals below
\(\nu\) whose decoded set for a generic real is
exactly \(A\).

The decoding procedure exists on arbitrary input reals.
It need not certify that an input was one of the
intended generics. Recognition of a particular row
requires additional information, for example the
stationary-pattern tests of
[the stationary coding note](stationary-dec14.md).
