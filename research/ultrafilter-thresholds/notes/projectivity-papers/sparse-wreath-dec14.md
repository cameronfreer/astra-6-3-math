# A finite symmetry criterion from sparse changes of the high coordinate

The low coordinate need not permit any particular insertions.
The criterion uses approximations to its cocycle and a condition
on changes of the high coordinate. It allows different primes on
the two coordinates. The finite group calculation keeps the whole
projected frame set homogeneous, so that there is no choice of an
individual type class at each row.

Work in \(\mathsf{ZF}+V=L(\mathbb R)\), with a uniformly ordinal
definable increasing exhaustion \(B_m\) of the reals. Definitions
over \(B_m\) use ordinals and finitely many members of \(B_m\).
One fixed real parameter can be included by discarding an initial
segment. A cocycle \(u:C^2\to P\) in a finite group satisfies
\(u(z,x)=u(z,y)u(y,x)\). A frame is a function \(s:C\to P\)
with \(s(y)s(x)^{-1}=u(y,x)\). Frames form a right \(P\)-torsor.
Say this torsor has one type over \(B_m\) if no subset definable
over \(B_m\) distinguishes two of its points.

## 1. The hypotheses

For arbitrarily large \(m\) suppose the following data are
available uniformly by ordinal definitions, with the relevant
indices likewise ordinal definable.

* \(C,D\subseteq\mathbb R\) are nonempty and \(C\subseteq B_{m'}\)
  for some \(m'\ge m\).
* A finite group \(P\) acts as the frame group of a cocycle
  \(u:C^2\to P\) whose frames have one type over \(B_m\).
  There are maps \(U_i:C\to P\), \(i<\omega\), such that
  \(U_i(c')U_i(c)^{-1}=u(c',c)\) eventually for every pair.
* A prime \(q\) does not divide \(|P|\). Maps
  \(t_i:D\to\mathbb F_q\) have \(t_i(d')=t_i(d)\) eventually
  for each pair. Write
  \[
       v(d',d)=\sum_{i<\omega}\bigl(t_i(d')-t_i(d)\bigr).
  \]
  For every nonempty subset \(A\subseteq D\) definable over
  \(B_{m'}\) there are \(d,d'\in A\) with
  \[
     v(d',d)\ne0,\qquad
     |\{i:t_i(d')\ne t_i(d)\}|<|P|.                              \tag{1}
  \]

**Theorem.** Under these hypotheses there is a same-real
symmetric extension satisfying \(U_3\).

For example, on one \(E_0\)-class the approximations to *any*
low cocycle are \(U_i(c)=u(c,c^{[i]})\), where \(c^{[i]}\)
zeroes the first \(i\) bits. In the high coordinate one can
take \(t_i(d)=d(i)\bmod q\) when the stated bounded changes
exist. For general high cocycles obtained by telescoping,
the relevant bound is on differences of the increments, which
may be more numerous than differences of the original bits.

The proof works under the weaker requirement that for every
\(c\in C\) and \(A\) as above, a pair in \(A\) has nonzero
total \(v(d',d)\) and the vector
\[
       \sum_i (t_i(d')-t_i(d))\,e_{U_i(c)}
                          \quad\text{in }\mathbb F_q[P]           \tag{2}
\]
is nonconstant. Here \(e_z\) is the unit vector at \(z\in P\).
Condition (1) implies this since fewer than \(|P|\) coordinates
can be hit. In particular the increments can be grouped into
arbitrarily long segments on which the lower approximations are
constant, provided the same nonconstancy test holds.

## 2. Finite free groups in a bounded variety

For integers \(r\ge1\), \(N\ge q\), let \(K(r,N)\) be the
quotient of the free group on \(r\) letters by the intersection
of the kernels of all homomorphisms to finite \(q\)-groups of
order at most \(N\). Only finitely many multiplication tables
and tuples need be used. This is a finite \(q\)-group, and any
assignment of its letters to elements of \(K(s,N)\) extends
to a homomorphism. Indeed this can be checked on each of the
defining projections of \(K(s,N)\).

The Frattini quotient of \(K(r,N)\) is \(\mathbb F_q^r\)
on the indicated letters, since all maps to the group of order
\(q\) occur. We use the elementary fact that a subgroup mapping
onto the Frattini quotient of a finite \(q\)-group equals the
whole group. For otherwise it lies in a maximal subgroup, and
maximal subgroups are normal of index \(q\) by the normalizer
property of finite \(q\)-groups.

**Lemma 1.** Every action of \(P\) on \(\mathbb F_q^r\) by
linear maps lifts to an action on \(K(r,N)\) by automorphisms
if \(q\nmid |P|\).

**Proof.** The homomorphism from the automorphism group to
\(\operatorname{GL}_r(\mathbb F_q)\) is onto. Lift the images
of the generators arbitrarily and use the substitution property
and the Frattini calculation. The resulting endomorphism is
surjective, hence an automorphism. Its kernel at the level of
automorphism groups, namely those automorphisms acting trivially
on the quotient, is a \(q\)-group. It acts freely on the set of
ordered lifts of the fixed basis, whose cardinality is a power
of \(q\).

Pulling back this homomorphism along the given action gives an
extension of \(P\) by a finite \(q\)-group \(N_0\). For completeness
it splits by induction on \(|N_0|\). If \(N_0\ne1\), the subgroup
\(A\) of central elements of \(N_0\) of exponent dividing \(q\)
is nontrivial, characteristic and elementary abelian. Apply
induction modulo \(A\) and take the preimage of a complement.
It remains to split an extension by \(A\). With the action on
\(A\) induced by conjugation, the defect of a section is a
two-cocycle \(f(g,h)\) in additive notation. Put
\(b(g)=|P|^{-1}\sum_{k\in P} f(g,k)\). Summing the cocycle
identity gives \(f(g,h)=b(g)+gb(h)-b(gh)\). Correct the section
by \(-b\) to obtain a homomorphism. \(\square\)

## 3. The ordered products

Fix a row and \(N\ge q\). Put \(K=K(|P|,N)\), with letters
\(g_z\) indexed by \(z\in P\). Let \(P\) act by left translation
on the indices. For \(c\in C,d\in D\), form the elements
\[
       Q_n(c,d)=\left(\prod_{i<n}g_{U_i(c)}^{t_i(d)},\
                                                   U_n(c)\right)
                   \in K\rtimes P,
\]
where factors are written from left to right in increasing order,
and field elements in exponents use the standard representatives.
For \(x=(c,d)\), \(y=(c',d')\), the quotients
\(Q_n(y)Q_n(x)^{-1}\) are eventually constant. Indeed eventually
the \(P\)-quotient is \(u(c',c)\), and the next factor of the
first product for \(y\) is exactly the translate by this element
of the next factor for \(x\). Thus the added factors cancel in
the quotient. Write \(\Gamma(y,x)\) for the limit. It is a
cocycle by taking a common large stage for each triple.

Its set \(T\) of frames is a right \(K\rtimes P\)-torsor.
For \(t\in T\) put
\[
       H_t=\{h\in K\rtimes P:t h\text{ and }t
                               \text{ have one type over }B_m\}.
\]
The relation of having the same type is invariant under right
translations, so \(H_t\) is a subgroup,
\(H_{tg}=g^{-1}H_tg\), and the type class of \(t\) is \(tH_t\).
Each particular type class is definable over \(B_m\) without
using \(t\) as a parameter. Finitely many separating predicates
exclude all the other points of \(T\) outside that class.

The projection of a joint frame to \(P\) is independent of the
second coordinate and is a frame for \(u\). The projection of
one type class is a nonempty subset definable over \(B_m\),
so it is the whole low torsor. Thus \(H_t\) projects onto \(P\).

Consider the image \(W\) of \(H_t\cap K\) in
\(K/\Phi(K)=\mathbb F_q[P]\). It is \(P\)-invariant, since
\(H_t\) projects onto \(P\) and inner automorphisms of \(K\)
act trivially on the quotient. Consequently the conjugacy rule
above makes \(W\) independent of the frame \(t\).

**Lemma 2.** \(\dim W\ge2\).

**Proof.** Fix \(c\in C\). For \(d\in D\) let \(t_d\) be the
frame normalized to the identity at \((c,d)\). The preimage of
any one type class meeting this list is a nonempty subset of
\(D\) definable over \(B_{m'}\), by the preceding finite
definability observation and the availability of \(c\).
Choose a pair \(d,d'\) there satisfying (1), or the weaker
condition on (2). The two frames differ by right translation by
\(\Gamma((c,d),(c,d'))\), which belongs to \(H_{t_d}\cap K\).
Its Frattini image is the negative of (2). Thus \(W\) contains
a vector with nonzero sum of coordinates which is not constant.
If \(W\) were a line, every translate of the vector would be a
scalar multiple, and preservation of its nonzero sum would
force that scalar to be one. A translation-invariant vector
is constant, a contradiction. \(\square\)

## 4. A uniform quotient with one type

Set \(r=\dim W\) and pick an ordered basis in a fixed finite
table order. Choose a \(P\)-equivariant linear retraction
\(A:\mathbb F_q[P]\to W\) by averaging any retraction over
\(P\). Transfer the action on \(W\) to \(\mathbb F_q^r\) and
lift it to \(K'=K(r,N)\) by Lemma 1. Choose \(b\in K'\)
mapping to \(A(e_1)\), where \(1\) is the identity of \(P\).
There is an equivariant homomorphism \(K\to K'\) given by
\[
                             g_z\longmapsto z\cdot b.
\]
It induces \(A\) on Frattini quotients and is surjective. It
extends to a homomorphism \(\psi:K\rtimes P\to K'\rtimes P\)
acting identically on \(P\).

For every \(t\in T\), the image of \(H_t\cap K\) maps onto the
Frattini quotient of \(K'\), so it is \(K'\). Since \(H_t\)
projects onto \(P\), we get \(\psi(H_t)=K'\rtimes P\).
The torsor of frames of \(\psi\Gamma\) therefore has one type
over \(B_m\). In fact the pointwise image of \(tH_t\) is that
whole torsor, and a distinguishing definition would pull back to
one on \(tH_t\).

The construction of this quotient does not choose a type class
or a frame. The subspace \(W\) is uniquely determined. All
subsequent choices take place on finite multiplication and linear
tables, where a first successful table is uniform. Thus the
resulting torsor is available by the starting ordinal definitions.

## 5. Passage to \(U_3\)

Use the finite supports and the free group \(\Lambda\) on
countably many letters from Section 3 of
[the torsor argument](torsors-dec14.md). Its limiting subgroup
and transposition requirements are independent of the prime.
The finite separation there works row by row with each row's
prime \(q\), using truncated noncommutative polynomials over
\(\mathbb F_q\). For a nonzero exponent \(k\), the first
nonconstant term of \((1+X)^k\) is in degree \(q^{v_q(k)}\)
with nonzero coefficient \(k/q^{v_q(k)}\bmod q\).
The cyclic shift used to compress finitely many generators
into two is taken of \(q\)-power order. Thus at row \(n\)
the required finite address group \(J_n\) is two-generated
and a \(q\)-group.

Take \(N\ge\max(q,|J_n|)\) in the preceding construction.
Since \(r\ge2\), there is a surjection \(K'\to J_n\) sending
the first two letters to the ordered generators and all others
to the identity. Lift the homomorphism \(\Lambda\to J_n\)
arbitrarily on its free generators to \(K'\). Use the inverse
image in \(K'\) of the row subgroup from the torsor argument.
All coset comparisons are then unchanged. The lifted
homomorphism takes values in \(K'\le K'\rtimes P\). The full
finite row group \(K'\rtimes P\) still acts freely and
transitively on the projected frames, as needed for finite
prefix changes.

Each frame is a subset of the reals by recursive tuple and
finite-group coding. A single pair \((c,d)\) and the frame
value there define it. Choose the next successful base large
enough to contain such a pair coordinate by coordinate, using
the least possible index. Earlier frames are then definable over
that base without a simultaneous choice of pairs. The
same-real forcing and symmetric supports of Section 4 of the
torsor argument now apply verbatim. This proves the theorem.

## 6. What remains when the rank is one

Assume only that the high cocycle \(v\) has no primitive over
\(B_{m'}\). Every nonempty subset of \(D\) definable over that
base realizes a pair with \(v\ne0\), since a constant residue
there gives a primitive on all of \(D\). If \(W\) has dimension
one, its vectors are constant, by the same nonzero-sum argument.
For each \(c\) there is then a finite partition of \(D\) by sets
definable over \(B_{m'}\), obtained from the types of \(t_d\),
such that within each cell
\[
      \sum_i(t_i(d')-t_i(d))e_{U_i(c)}
             = |P|^{-1}v(d',d)\sum_{z\in P}e_z .                \tag{4}
\]
Thus every change of nonzero total within a cell must hit
every low phase with exactly the same residue. The conclusion
applies separately after every ordinal definable rescheduling
of the low approximations tending to infinity. It does not show
that the same partition of \(D\) works for all reschedulings.
This is a genuine limitation for block forcings in which a
single late change can contain arbitrarily many grouped letters.
