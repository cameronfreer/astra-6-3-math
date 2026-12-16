# A quadratic obstruction to avoiding splitting reals

Use the notation of [the finite-petal argument](finite-petals-dec14.md).
Thus \(\nu=\omega_1\), \(C\) is one class of subsets of \(\nu\)
modulo finite difference, and each nonempty definable subset
of \(C\) is uncountable. Definitions allow a fixed set-of-ordinals
parameter \(S\), and \(H=\mathrm{HOD}_S\). Suppose in addition
that \(\nu=\omega_1^H\) and \(H\models\mathrm{CH}\).

**Proposition.** Either a definable binary cocycle on \(C\) has
no definable primitive, or there is a definable map
\(w:C\to2\) with the following property. For every \(x\in C\)
and every sequence \((F_i:i<\omega)\in H\) of distinct finite
subsets of \(\nu\), both values occur infinitely often in
\[
                         (w(x+F_i):i<\omega).
\]
In particular, in the second case the real
\(r_x(n)=w(x+\{n\})\) is splitting over \(H\), for every \(x\).
It belongs to \(\mathrm{HOD}_{S,x}\). Here the latter notation
allows \(x\), a set of ordinals, as an additional parameter.

**Proof.** Work first in \(H\). List all sequences of distinct
finite sets as above in length \(\nu\), by CH. Construct a symmetric
binary matrix \(M\) on \(\nu\) with zero diagonal, choosing its
entries below the diagonal one row at a time. At stage \(\beta\)
consider every sequence \((F_i)\) listed before \(\beta\) for
which every \(F_i\) is contained in \(\beta\), and each finite
\(T\subseteq\beta\). Require both values infinitely often for
\[
                \sum_{\gamma\in\{\beta\}\cup T,\ \delta\in F_i}
                          M(\gamma,\delta)\pmod 2.
\]
There are countably many requirements. Given a finite partial
row, either prescribed value can be obtained at arbitrarily
large \(i\). Choose \(F_i\) using a still undetermined coordinate,
which is possible since a fixed finite set contains only finitely
many finite subsets. All contributions from \(T\) are known.
The remaining entries can be chosen by the usual countable
recursion. Fill the rest of the row by zeros and impose symmetry.
Consequently for any listed sequence and any finite \(D\) whose
maximum is sufficiently large for that sequence, both values
occur infinitely often in \(M(D,F_i)\).

Suppose every definable binary cocycle has a definable primitive.
Use the least such primitives for the linear characters of the
rows of \(M\), then take a definable primitive \(w\) of the
quadratic cocycle constructed in the finite-petal note. Explicitly
the change prescribed along the flip at \(\gamma\) is the
\(\gamma\)-th row primitive. The zero diagonal makes this rule
unchanged under canceling adjacent identical flips, and symmetry
makes it unchanged under interchanging adjacent flips. Integration
along finite paths therefore gives a cocycle. The corresponding
mixed difference of \(w\) is
\[
          w(x)+w(x+D)+w(x+F)+w(x+D+F)=M(D,F).
\]
If the claimed property failed, fix a listed sequence and take
a nonempty definable set \(p\subseteq C\) such that for all
\(x\in p\) the values \(w(x+F_i)\) are a single prescribed bit
from some fixed index onward. By uncountability of \(p\) there
are \(x,y\in p\) with \(D=x+y\) having maximum above any specified
countable bound. The mixed difference formula shows that
\(M(D,F_i)\) is eventually the constant \(w(x)+w(y)\), contrary
to the matrix construction. \(\square\)

The conclusion yields an obstruction whenever the relevant
ambient layer has no splitting real over \(H\). It does not by
itself rule out the second case.

## Arbitrary bounded block lengths

The matrix can be chosen so that in the second case of the
proposition every \(r_x\) satisfies the following stronger conclusion.
For each \(k<\omega\), each sequence in \(H\) of pairwise disjoint
blocks \(B_i\subseteq\omega\) of size at most \(k\), and each
sequence of prescribed binary words \(a_i\) on those blocks in \(H\),
\[
                    r_x\restriction B_i=a_i
                         \quad\text{for infinitely many }i.
\]

Here are details of the additional construction. It suffices to take
a constant positive block size \(k\), by passing to a subsequence.
List all such sequences of blocks in \(H\) in length \(\nu\), for
all \(k\). Write \(m_D\) for the binary sequence
\(n\mapsto M(D,\{n\})\). Arrange that, for any block sequence in the
list, above a bound depending on its index, the following holds.
For all nonempty finite sets \(D_1,\ldots,D_l\) with strictly
increasing maxima above the bound and all words
\(v_1,\ldots,v_l\in 2^k\), there are infinitely many \(i\) such that
\[
                  m_{D_j}\restriction B_i=v_j\quad(1\le j\le l).
\]
Read the blocks in their increasing orders.

At a stage \(\beta>\omega\), consider each earlier block sequence
and all finite lists of sets with maxima below \(\beta\). If the
earlier prescribed words already hold at infinitely many indices,
require that infinitely many of those indices also realize an
arbitrary new word for \(D_l=\{\beta\}\cup T\), \(T\subseteq\beta\)
finite. This is another countable family of requirements, and
choosing a fresh disjoint block among the successful indices
lets one meet each demand. Induction on \(l\) gives the assertion.

Suppose there is a definable primitive \(w\) as in the preceding
proof and the bounded block conclusion fails. There is then a
nonempty definable set \(p\subseteq C\) on which \(w\) is constant
and all the designated patterns are omitted above one fixed
index. We use a finite cube in \(p\). To get one, start with
\(x\in p\). If \(D_1,\ldots,D_j\) have already been chosen and
all their finite sums added to \(x\) are in \(p\), put
\[
                 q=\bigcap_{J\subseteq\{1,\ldots,j\}}
                         \left(p+\sum_{i\in J}D_i\right).
\]
This is a nonempty definable set. It is uncountable, so some
\(y\in q\) has \(D_{j+1}=y+x\) of maximum above all previously
required bounds. The enlarged cube is contained in \(p\). This
argument needs no countably infinite definable sequence of axes.

After \(k\) steps use the additional matrix property with the
\(k\) standard basis vectors for the words \(v_j\). For arbitrarily
late \(i\) these words are simultaneously realized. For any sum
\(D\) of the selected axes one has
\[
                         r_{x+D}=r_x+m_D,
\]
since \(w(x+D)=w(x)\). Thus the vertices of the cube realize every
word on \(B_i\), including the forbidden \(a_i\). This is a
contradiction.

The argument uses the uniform finite bound on the sizes of the
blocks. It supplies no general assertion for a sequence of
unbounded block lengths.

## Finite-dimensional ambiguity

In fact the absence of a real satisfying the bounded block
conclusion implies the existence of arbitrarily many independent
*linear* parity obstructions. Here a parity obstruction is the
class of a definable linear character of the flip group modulo
those with a definable primitive on \(C\).

Suppose to the contrary that this vector space has finite
dimension. Fix a finite list of representatives for a basis.
Choose an actual primitive for each representative as a temporary
parameter, with no definability requirement. There are finitely
many such tuples, since any two primitives of the same cocycle
differ by a constant bit. Now all the row characters of the matrix
have primitives definable with the tuple as a parameter. Indeed
subtract a linear combination of the chosen representatives and
take a least definition of a primitive of the remainder, then add
the corresponding temporary primitives. These choices can be made
uniformly over the finite list of parameters.

Form the quadratic cocycle as above and take one of its two
actual primitives \(w\) as a further temporary parameter. There
are still only finitely many possibilities for the enlarged
tuple, in a definable family. Every nonempty subset of \(C\)
definable with that tuple is still uncountable. Otherwise taking
the union of all countable outcomes of the same definition over
the finitely many possible parameters would contradict the
original uncountability assumption. Thus both the argument with
mixed differences and the construction of finite cubes apply
with the temporary parameters. This gives the bounded block
conclusion. In addition, the auxiliary primitives are individually
definable from any \(x\in C\) and finitely many bits, so the
resulting \(r_x\) still belongs to \(\mathrm{HOD}_{S,x}\).

