# Repeated prime powers force independent finite symmetries

A single all-primes Matet orbit can have cyclic finite ambiguity
at every prime. The following argument treats repetitions of such
an orbit. It uses neither independence of insertions nor a bound
on the exponent at which a given row first becomes ambiguous.

Work in \(\mathsf{ZF}+V=L(\mathbb R)\). Fix an ordinal definable
increasing exhaustion \((B_m:m<\omega)\) of the reals by individually
wellorderable sets. A fixed real parameter may be allowed in all
definitions, and definitions over \(B_m\) also allow ordinals and
finitely many members of \(B_m\). Let \((C_i:i<\omega)\) be a
uniformly ordinal definable sequence of single \(E_0\)-classes in
\(2^\omega\). The same argument works if the sequence and all
the auxiliary data are definable using one fixed real. Set
\[
       d_i(y,x)=|y\setminus x|-|x\setminus y|\qquad(x,y\in C_i).
\]
Fix a prime \(p\).

## 1. Two hypotheses

We use the following obstruction at all bases.

**(A)** For every \(m\) there are \(i,k\), \(k>0\), such that
\(d_i\bmod p^k\) has no primitive definable over \(B_m\).

Here a primitive is a map \(u:C_i\to\mathbb Z/p^k\) with
\(u(y)-u(x)=d_i(y,x)\bmod p^k\). We do not assume a common
bound on \(k\).

For the second hypothesis, call an action on a finite set \(T\)
type preserving over \(B_0\) if simultaneous action on a tuple
preserves all predicates definable over \(B_0\) on that tuple.
In the following condition a label is a subset of the reals.

**(B)** For each \(m\) there is a finite \(r_m\) such that if
\(T\) is a finite set of labels definable over \(B_0\), each
individual label in \(T\) is definable over \(B_m\), and
\(\mathbb F_p^r\) acts freely and transitively on \(T\) by
type-preserving permutations over \(B_0\), then \(r\le r_m\).

Condition (B) is relative to *one fixed initial base*. It is
enough to check it for the finite sets of primitive graphs and
their tuple codes appearing below. The labels themselves need not
be elements of a prescribed constructible layer.

**Theorem.** Under (A) and (B) there is a same-real symmetric
extension satisfying \(U_3\). More generally (A) alone implies
the following alternative. Either such an extension exists or
for one \(m\) there are finite sets as in (B) of arbitrarily
large elementary abelian \(p\)-rank.

## 2. Why the all-primes chart argument gives (A)

Suppose that the classes have no simultaneous representatives.
Suppose also that one wellorderable family of compact charts
in \(2^\omega\times\mathbb Z_p\) covers every
\(C_i\times\mathbb Z_p\), and that each chart is separating:
two distinct \(E_0\)-equivalent first coordinates in it cannot
have second-coordinate difference equal to their signed excess.
Then (A) holds.

Indeed, if all the finite primitives were available over one
\(B_m\), fix just one wellorder of \(B_m\). Using least ordinal
definition codes and this order for the finitely many parameters,
choose a primitive at every \(i,k\). Definitions can be compared
using rank-segment satisfaction. Correct successive primitives
by constant translations for compatibility modulo lower powers,
taking the least lift of each required constant. One obtains
simultaneously maps \(u_i:C_i\to\mathbb Z_p\) with the indicated
differences. With one wellorder of the chart family, the first
chart meeting the graph of \(u_i\) singles out a unique first
coordinate. This gives simultaneous representatives.

Section 9 of [the Matet note](prime-matet-dec14.md) gives such
charts at every prime for one all-primes orbit, including
appropriate later localization. For a sequence the common
wellorderable family is a separate hypothesis. Charts available
only over varying earlier grounds do not by themselves provide
that family.

## 3. A countable divisible group

Let \(P=\mathbb Z[1/p]/\mathbb Z\) be the Prüfer \(p\)-group
and put \(\Lambda=\bigoplus_{i<\omega}P\), with its canonical
countable coding. To \(\lambda\in\Lambda\) associate the
\(P\)-valued cocycle
\[
        c_\lambda(y,x)=\sum_{i<l}\lambda_i d_i(y_i,x_i)
                 \quad\text{on }D_l=\prod_{i<l} C_i ,
\]
where \(l\) is large enough for its finite support. A primitive
on a longer product for this cocycle is constant as the extra
coordinates vary. It therefore descends to the shorter product
by a definition not requiring any of the extra parameters.
Conversely one can pull a primitive back to a longer product.

Let \(\Lambda_m\) consist of those \(\lambda\) admitting a
\(P\)-valued primitive over \(B_m\). These are increasing
subgroups, since sums can be taken on a common product. They
exhaust \(\Lambda\). Indeed every finite set of coordinates
admits a tuple of representatives in some \(B_m\), and that
single tuple gives primitives for every coefficient vector
supported on those coordinates. By (A), each \(\Lambda_m\)
is proper. To verify this last point, a \(P\)-valued primitive
for \(p^{-k}d_i\) would be constant after multiplication by
\(p^k\). Subtract a fixed \(p^k\)-th root of that constant in
the countable group \(P\) to obtain a primitive with values in
\(P[p^k]\cong\mathbb Z/p^k\).

Put \(A=\Lambda/\Lambda_0\). This is a divisible \(p\)-group.
For every finite set of indices \(F\) the image \(A_F\) of
the corresponding direct summand is divisible and is a proper
subgroup of \(A\), since the summand is contained in some
\(\Lambda_m\) and that \(\Lambda_m\) is proper.

**Lemma 1.** \(A[p]\) has infinite dimension over \(\mathbb F_p\).

**Proof.** Given \(F\), take a coordinate whose image is not
contained in \(A_F\). Multiplying an element of that image by
a suitable power of \(p\) gives \(b\notin A_F\) with
\(pb\in A_F\). Choose \(h\in A_F\) with \(ph=pb\) by divisibility.
Then \(b-h\) belongs to \(A[p]\setminus A_F\). Since any finite
tuple in \(A[p]\) is contained in some \(A_F\), this proves the
claim. \(\square\)

## 4. Removing the varying exponents

For \(b\in A[p]\), choose its first representative \(\lambda\)
in the countable coding of \(\Lambda\). We have
\(p\lambda\in\Lambda_0\). Fix *once* a wellorder of \(B_0\),
and use it to choose for every such \(\lambda\) a primitive
\(w_\lambda\) over \(B_0\) for \(c_{p\lambda}\). The selected
primitive itself is definable over \(B_0\); the wellorder is
used only to select its definition. Choose the first \(p\)-th
root \(u_\lambda(x)\) of \(w_\lambda(x)\) in the fixed coding
of \(P\). The cocycle
\[
       q_b(y,x)=c_\lambda(y,x)-u_\lambda(y)+u_\lambda(x)
                                                        \tag{1}
\]
takes values in \(P[p]\cong\mathbb F_p\). Crucially the choice
of all these reductions uses a single initial wellorder,
independent of subsequent bases.

Write \(A_m=\Lambda_m/\Lambda_0\). For any finite list
\(b_j\in A[p]\) and coefficients \(a_j\in\mathbb F_p\),
\[
   \sum_j a_j q_{b_j}\text{ has a primitive over }B_m
       \quad\Longleftrightarrow\quad
   \sum_j a_j b_j\in A_m[p].                                  \tag{2}
\]
In this statement the cocycles are pulled back to one common
finite product. Use integer representatives of the coefficients.
Adding back the corrections from (1) proves the forward
implication. Conversely, subtracting the corrections from a
primitive gives a \(P\)-valued primitive with differences in
\(P[p]\). Subtract a constant, as in Section 3, to put its
values in \(P[p]\). All corrections are individually definable
over \(B_0\).

**Lemma 2.** If (B) holds then \(\dim A_m[p]\le r_m\).

**Proof.** Take \(r\) independent elements of \(A_m[p]\)
and form the joint \(\mathbb F_p^r\)-valued cocycle from (1).
Its frame set \(T\), with each graph encoded by a subset of
the reals, is finite and definable over \(B_0\). Every frame
is definable over \(B_m\), since each coordinate has a primitive
there by (2) and the other possibilities are constant translates.

Translations preserve the relation of having the same type over
\(B_0\). Thus the type class of a frame \(t\) is \(t+H\) for a
subspace \(H\le\mathbb F_p^r\). Since \(T\) is finite, this
class is definable over \(B_0\) by finitely many predicates
separating it from the other points. If \(H\) were proper, a
nonzero linear functional vanishing on \(H\) would give a
primitive over \(B_0\) for a nonzero linear combination of
the cocycles. Indeed application of the functional to a frame
is independent of the selected member of \(t+H\). This
contradicts (2) and independence. So all frames have one type.
Every tuple of frames is a tuple of fixed translations of
one frame. A test on that tuple pulls back to a unary test on
the frame, proving that the simultaneous translations preserve
all tuple types. Condition (B) gives \(r\le r_m\). \(\square\)

## 5. Finite group lifts

If for every \(m\) the dimension of \(A_m[p]\) is finite,
Lemma 1 supplies two elements of \(A[p]\) independent modulo
\(A_m[p]\). Choose the first pair in the countable coding.
By (2) their cocycles on a common finite product have no
nonzero linear combination with a primitive over \(B_m\).
The pair and its reductions are uniform in \(m\) using only
the single wellorder of \(B_0\). This wellorder is definable
from ordinals and a single real in \(L(\mathbb R)\). Start
the forcing rows sufficiently late to have that parameter
available over every base in use.

Sections 2–4 of [the torsor note](torsors-dec14.md) now apply
over \(\mathbb F_p\). Interleaving a finite product of the
\(E_0\)-classes gives one \(E_0\)-class. Lift the two cocycles
by the ordered product of their prefix differences into any
finite two-generated \(p\)-group. Its maximal subgroups have
index \(p\), so the same character argument gives a single
type for the whole frame torsor. In the finite-support
argument use truncated polynomials over \(\mathbb F_p\);
the leading nonzero degree of \((1+X)^n-1\), for \(n\ne0\),
is \(p^{v_p(n)}\), with coefficient \(n/p^{v_p(n)}\bmod p\).
Use a cyclic shift of \(p\)-power order for the two-generator
compression. The forced model has the same reals and an
amorphous subset of \(\mathcal P^2(\mathbb R)\), as claimed.

## 6. Checking the rank hypothesis

For example (B) follows if for each \(m\) every such
type-preserving finite group admits a normal series of length
bounded by a fixed \(r_m\) with cyclic factors. Indeed intersect
that series with the acting elementary abelian group. Each
resulting factor has dimension at most one. A uniform cyclic
bound at each of finitely many successive steps would suffice
provided the corresponding series has actually been established.

There is also a way to use the hypothesis on a selected domain
of codes. Suppose \(Y_m\) is an \(\mathrm{OD}_{B_0}\) domain
of finite tuples of reals and each label definable over \(B_m\)
has a presentation by an ordinal definition on \(Y_m\), with
parameters over \(B_0\). Fix a transitive finite \(T\) in (B)
and choose one such presentation \(f\) for one of its members.
Restrict its domain to the points giving values in \(T\).
Its image is a nonempty subset of \(T\) definable over \(B_0\),
so the image is \(T\) by transitivity. The disjoint nonempty
fibers \(f^{-1}(t)\) have the same simultaneous type symmetries,
since all tests pull back. Thus a bound on finite orbits of these
fibers is enough. If \(Y_m\) is countable in the \(m\)-th layer
and all reals definable over that layer are old, those fibers
belong to the layer by taking their traces on an old enumeration.

The argument requires one fixed prime through arbitrarily high
unresolved stages. A tower with each prime present only at a
bounded set of stages is outside (A); the distinct-prime problem
requires a separate analysis.

## 7. Two further conclusions

**No fixed derived length.** Under (A) alone, at each *fixed*
base \(B_e\), every finite two-generated \(p\)-group occurs as
a group of simultaneous type-preserving translations on some
finite set of labels definable over \(B_e\). To see this,
restart Sections 3 and 4 with \(e\) in place of zero.
Lemma 1 gives two independent elements over that base. For this
single pair the two reductions (1) are individually definable
over \(B_e\). The finite group lift in Section 5 gives the
claimed translations. The labels have some common later base
because one tuple of representatives defines every frame.
In particular a derived-length bound uniform over all later
layers cannot hold. Indeed finite two-generated \(p\)-groups
have unbounded derived length. One can see this from residual
\(p\)-finiteness of free groups by mapping a nonidentity word
of each derived subgroup to a finite \(p\)-group, or by embedding
the relevant finite groups in the two-generated approximation
used in the support construction.

**Descent from low approximations.** Here is another sufficient
condition for \(U_3\) under (A), independent of (B). Suppose
that for arbitrarily large \(m\) there is a uniformly ordinal
definable nonempty \(Y_m\subseteq\mathbb R\) with at least
one member in \(B_m\). Assume that for every \(i,k\) for which
\(d_i\bmod p^k\) has a primitive over \(B_m\), the finite set
of its primitives has a presentation
\[
       y\longmapsto w_y\qquad (y\in Y_m)
\]
by ordinal definitions. It suffices to have one such value at
each \(y\), without surjectivity. Ask in addition that the
constant differences
\[
              a(y',y)=w_{y'}(d)-w_y(d)\pmod {p^k}
                       \quad (d\in C_i)
\]
have ordinal definable approximations \(A_n:Y_m\to\mathbb Z/p^k\)
with \(A_n(y')-A_n(y)=a(y',y)\) eventually for each pair.
These data must be uniform at the stages used. They may be
chosen by least successful ordinal definitions whenever they
exist. For the trivial group at \(k=0\) take everything zero.

Fix \(m\) and an \(i\) as in (A) and take the first exponent
\(k+1\) witnessing failure for this \(i\). Use the presentation
at \(k\). The cocycle \(a\) has a lift
\(\tilde a:Y_m^2\to\mathbb Z/p^{k+1}\) with approximations.
Indeed lift \(A_0\) by the standard residue section, then lift
each increment \(A_{n+1}(y)-A_n(y)\) by that section and add
it to the preceding lift. On any pair the increments eventually
agree exactly, so the differences of the lifts stabilize and
give the required cocycle. Denote the approximations by
\(\tilde A_n\).

Let \(w_y^*(d)\) be the least nonnegative lift of \(w_y(d)\)
and form the following cocycle on \(Y_m\times C_i\):
\[
 b((y',d'),(y,d))=
  \frac{d_i(d',d)+\tilde a(y',y)-w_{y'}^*(d')+w_y^*(d)}
       {p^k}\pmod p.                                          \tag{3}
\]
The numerator vanishes modulo \(p^k\), so the quotient is
well-defined. A primitive for (3) over \(B_m\), restricted to
one fixed \(y\in B_m\cap Y_m\), would give a primitive of
\(d_i\bmod p^{k+1}\) over \(B_m\) by multiplying by \(p^k\)
and adding \(w_y^*\). This is impossible.

The cocycle (3) also has ordinal definable approximations.
Take \(\lfloor r_n(y,d)/p^k\rfloor\bmod p\), where \(r_n\)
is the least nonnegative residue of
\[
             |d\cap n|+\tilde A_n(y)-w_y^*(d)\pmod {p^{k+1}}.
\]
On any pair the residues below \(p^k\) eventually coincide,
so the differences of these approximations are eventually
exactly (3).

Take two rows successively, raising the base after the first
to include the two coordinates of one of its domain points.
The two pullbacks to the product have no nonzero combination
with a primitive over the first base, by restriction to a point
of the first domain or by descent along an unused coordinate.
Their approximations allow all finite \(p\)-group lifts used
in Section 5: start by lifting the initial pair of values, then
add each increment by right multiplication by its chosen lift.
For every pair of points the right factors eventually coincide,
giving a stabilized left quotient. This proves \(U_3\) in a
same-real symmetric extension.

The presentation hypothesis holds, for example, when the low
layers are generated by finite products of uniformly given
\(E_0\)-classes and their points give the allowed parameters.
One searches through finite changes for the first one where
a fixed successful definition of a primitive applies. For an
arbitrary countable-class chain, the existence of the
approximations to \(a\) is not automatic.
