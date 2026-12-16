# Detecting parity obstructions on one orbit

Let \(C\subseteq 2^\omega\) be a single \(E_0\)-class. Use a fixed
collection of permitted parameters closed under taking finite tuples,
together with ordinal parameters, and assume that \(C\) is definable
with these parameters. In applications the collection is a fixed
wellorderable layer \(B_m\) of real parameters. Write
\(\mathscr V\subseteq\mathcal P(C)\) for the Boolean algebra of
definable subsets. Regard its elements also as functions to
\(\mathbb F_2\). Statements involving definable sequences refer to
one definition for the sequence, with fixed permitted parameters.

The following tests are designed for the hypotheses of
[the finite-group construction](torsors-dec14.md). They concern
one orbit and do not provide a uniform sequence of orbits.

## 1. Return sets

Let \(G=[\omega]^{<\omega}\) with symmetric difference, acting by
finite flips on \(C\). For nonempty \(p\in\mathscr V\) put
\[
 D_p=\{g\in G:p\cap(g+p)\ne\varnothing\},\qquad
 V_p=\operatorname{span}_{\mathbb F_2}D_p .
\]
For nonempty \(p,q\) take \(h\) with
\(r=p\cap(h+q)\ne\varnothing\), possible by transitivity.
Since the shifts commute, \(D_r\subseteq D_p\cap D_q\).
Consequently both families form filter bases. If \(C\) contains
no definable real, every nonempty \(p\) is infinite by the
lexicographic order on finite sets of reals. So \(D_p\) is infinite
and \(V_p\) is infinite-dimensional.

Let \(A\subseteq\omega\) be definable, and put
\(\chi_A(g)=|g\cap A|\pmod2\).
Then the parity \(c_A(x,y)=\chi_A(x\triangle y)\) has a definable
primitive if and only if some \(V_p\subseteq\ker(\chi_A)\).
Indeed a nonempty level set of the primitive supplies \(p\).
Conversely, on any \(g+p\) assign value \(\chi_A(g)\). The kernel
condition gives agreement on overlaps, and these translates cover
\(C\). Thus the linear parities alone detect failure of the return
filter to contain a definable subspace of finite codimension.

More generally, for any definable binary cocycle \(c\), a definable
primitive exists exactly when there is a nonempty \(p\in\mathscr V\)
with \(c\restriction p^2=0\). If so, \(u(x)\) is the unique value
of \(c(x,y)\) as \(y\) ranges over \(p\). This construction does
not require choosing any \(y\) definably.

## 2. An inverse-limit criterion

Let \(\mathscr V_n\) consist of the functions in \(\mathscr V\)
invariant under the first \(n\) coordinate flips. Thus
\(\mathscr V_0=\mathscr V\) and
\(\bigcap_n\mathscr V_n\) consists of the two constants.
Every definable binary cocycle has a definable primitive if and
only if, whenever \((v_n:n<\omega)\) is a definable sequence of
members of \(\mathscr V\) with
\[
                    v_{n+1}+v_n\in\mathscr V_n ,
\]
there is \(v\in\mathscr V\) with
\(v+v_n\in\mathscr V_n\) for every \(n\).

In fact, given the sequence, set \(c(x,y)=v_n(x)+v_n(y)\)
for any \(n\) above all differences between \(x\) and \(y\).
Compatibility gives the cocycle law and independence of \(n\).
A primitive is precisely the required \(v\). Conversely, for a
cocycle take \(v_n(x)=c(x,x^{[n]})\), where \(x^{[n]}\) has
the first \(n\) digits replaced by zeros. The cocycle law gives
the required compatibility. Thus a failure of additive
completeness for these cosets produces the desired parity.

## 3. Two sufficient conditions

For a fixed real parameter \(s\), take all definitions to be
ordinal definitions over \(s\). In the choice model
\(\mathrm{HOD}_s\), use ordinal codes for \(\mathscr V\) and for
its action by \(G\). Suppose \(C\) contains no real definable
over \(s\). Either of the following additional assumptions yields
two linearly independent nontrivial parity classes over \(s\).

* The coded Boolean algebra has a countable order-dense family.
* It has an invariant probability charge with separable measure
  metric, computed on its codes in \(\mathrm{HOD}_s\).

For the first assertion work in \(\mathrm{HOD}_s\) and list a
countable dense family of nonzero elements \(p_j\). The set of
\(A\in 2^\omega\) with \(V_{p_j}\subseteq\ker(\chi_A)\)
is closed and nowhere dense by infinite dimensionality.
The union of these sets contains every \(A\) with a definable
primitive by Section 1. It is a meager subgroup. First choose
one point outside it, then a second point outside both the
subgroup and its translate by the first point.

For the second assertion take a primitive \(v_A\) whenever it
exists. For \(A\ne B\), some shift changes \(v_A+v_B\) by one.
Invariance forces the charge of this difference set to be \(1/2\).
Hence the different primitives have mutual distance \(1/2\), so
the space of characters with a primitive is countable by
separability. Again there are two linearly independent characters
modulo the subgroup. No countable additivity is needed in this
argument.

In the first case the union is exactly the subgroup, since every
\(p_j\) is itself an eligible witness. The assumptions in this
section are stronger than the countable chain condition. In
particular, the fact that the underlying orbit \(C\) is countable
in the ambient universe does not put an enumeration of it in
\(\mathrm{HOD}_s\).

## 4. An obstruction to extending a filter

Suppose that \(M=L[x]\) with \(x\in C\) and that all the following
data are taken in \(M\), with definability referring to one fixed
base. Let \(\mathcal F\) be a definable proper filter on a set
\(D\), and let \(y\mapsto A_y\subseteq D\), for \(y\in C\), be a
definable family. Deciding the entire family while preserving the
finite intersection property amounts to choosing a point in
\[
 K=\{z\in 2^C:\mathcal F\cup
      \{A_y^{z(y)}:y\in C\}\text{ has the finite intersection property}\},
\]
where \(A^1=A\), \(A^0=D\setminus A\). This is a nonempty compact
space in \(M\), by choice there and the finite witnesses to
failure. A definable point gives a definable filter extension.

If \(K\) is scattered, its last nonempty Cantor–Bendixson
derivative is a nonempty definable finite set. This reduces a
possible obstruction to a finite choice problem. In particular,
if that last derivative has two members which cannot be
distinguished definably, there is a binary cocycle on \(C\)
without a definable primitive. To see this, enumerate \(C\) from
each \(y\in C\) by the fixed enumeration of the finite flips.
Order the two candidates lexicographically in this enumeration.
Take \(c(y,y')=1\) when their two orders disagree, and zero
otherwise. A definable primitive would consistently identify one
candidate independently of the enumeration.

For arbitrary \(K\), each member \(z\) canonically determines
an \(E_0\)-class of binary codes. From \(y\in C\) list the
values of \(z\) on the \(2^n\)-element set of points differing
from \(y\) only below \(n\), in lexicographic order. Concatenate
these lists for all \(n\). Changing \(y\) changes only finitely
many lists, and different \(z\)'s give different classes.
This coding alone does not select a point from a perfect \(K\).

### The perfect case as a countable group cocycle

If \(K\subseteq 2^C\) is nonempty and perfect, one can describe
the remaining obstruction concretely. From \(y\in C\) enumerate
\(C\) by first listing \(y\) and then, for each \(n\), listing in
lexicographic order the new points of the \((n+1)\)-st finite
block over the \(n\)-th. For \(y,z\in C\), these enumerations
differ only by a permutation of a finite initial segment.

This enumeration gives a canonical homeomorphism
\(h_y:2^\omega\to K\). Process the coordinates in the indicated
order, entering the forced value if the current cylinder in \(K\)
allows only one answer and consuming one input bit if both
answers are possible. Compactness supplies the output, and
perfection ensures that every branch consumes infinitely many
bits. Each output coordinate depends on finitely many input bits,
and recording the genuine splits recovers the input.

For \(y,z\in C\) the map \(h_z^{-1}h_y\) is a member of
Thompson's group \(V\), the group of finite bijective binary
prefix replacements. Indeed after a common initial segment of
coordinates has been processed in both orders, the feasible
partial assignments are the same. Each such assignment corresponds
to one prefix in each input space, and all further coordinates
are processed identically. These maps form a countable-group-valued
cocycle. A definable point in \(K\) is equivalent to a definable
section of its Cantor-space action. Moreover the image under
\(h_y\) of the eventually zero rays is a countable dense subset
of \(K\) independent of \(y\), since prefix replacements preserve
those rays.

## 5. Lifting a finite torsor past the prime quotient case

There is a useful strengthening of the finite-group input of
[the torsor argument](torsors-dec14.md). The prime below may
depend on the row. A finite group with a noncyclic Sylow subgroup
suffices, provided it is realized as a single definable torsor of
indistinguishable points trivialized by one \(E_0\)-class.

**Finite group lemma.** Suppose \(G\) is finite and a Sylow
\(p\)-subgroup \(S\) of \(G\) is noncyclic. For every finite
two-generated \(p\)-group \(K\) there are a finite group \(E\)
and an epimorphism \(E\to G\) such that no proper subgroup of
\(E\) maps onto \(G\), and some subgroup of \(E\) maps onto
\(K\).

**Proof.** Take a finitely generated free group \(F\) mapping
onto \(G\), with kernel \(N\), and put \(D=F^{-1}(S)\), using
the specified homomorphism. Both \(D\) and \(N\) are free of
finite rank by the finite-index subgroup theorem for free
groups. Intersect the kernels of all homomorphisms from \(D\)
to finite \(p\)-groups of size at most
\(\max(p,|K|)\), and call the intersection \(D_0\).
The group \(U=D/D_0\) is a finite \(p\)-group. The subgroup
\(D_0\) is fully invariant, and \(D_0\subseteq D^p[D,D]\) by
including maps to the cyclic group of order \(p\).

Choose a characteristic subgroup \(N_0\le N\) of \(p\)-power
index with \(N_0\subseteq N\cap D_0\). For example intersect
the kernels of all homomorphisms of \(N\) into \(U\). This works
by finite generation, since the restriction of \(D\to U\) is
one such homomorphism. Then \(N_0\) is normal in \(F\).
Choose an inclusion-minimal subgroup \(E\) of \(F/N_0\) mapping
onto \(G\). The subgroup \(E\cap(D/N_0)\) maps onto \(S\).
Take \(a,b\) in this subgroup whose images in \(S/\Phi(S)\)
are linearly independent. Here \(\Phi(S)=S^p[S,S]\), and
the required independence is possible since \(S\) is noncyclic.
These elementary Frattini facts follow from the fact that
maximal subgroups of finite \(p\)-groups are normal of index
\(p\), and from the generating criterion obtained by passing
to the intersection of the maximal subgroups.

The images of \(a,b\) in \(U/\Phi(U)\) are independent as well,
because that vector space is canonically \(D/(D^p[D,D])\)
and maps onto \(S/\Phi(S)\). Complete them to a vector-space
basis. Sending the images of a free basis of \(D\) to the
corresponding lifts in \(U\) defines an endomorphism of \(U\)
by full invariance of \(D_0\). It is onto by the generating
criterion, and hence is an automorphism. It follows that
\(\langle a,b\rangle\) maps onto \(K\), by applying the inverse
automorphism in \(U\) and mapping the first two free generators
to the two prescribed generators of \(K\). \(\square\)

To apply this lemma, let \(T\) be a definable right \(G\)-torsor
whose points have the same type over the earlier layer. Suppose
that there is a definable map \(u:C\to T\) on one \(E_0\)-class.
Define \(d(y,x)\) by \(u(y)d(y,x)=u(x)\). This is a cocycle,
and the \(G\)-torsor of its frames is canonically identified
with \(T\), by representing \(t\) by the function \(v\) such
that \(u(x)v(x)=t\).

Lift \(d\) through \(E\to G\) using any fixed set-theoretic
section on the finite group. More explicitly, start at
\(F_0(x)=1\) and at step \(i\) multiply on the left by the
chosen lift of \(d(x^{[i+1]},x^{[i]})\). The formula
\(c(y,x)=F_i(y)^{-1}F_i(x)\) for sufficiently large \(i\)
defines the lift. Let \(\widetilde T\) be its finite frame
torsor. Its map to \(T\) is surjective and equivariant.

Each class of indistinguishable frames of \(\widetilde T\)
is definable over the earlier layer by finitely many separating
formulas. Such a class is a coset of a subgroup \(J\le E\).
Its image is nonempty and definable in \(T\), hence is all
of \(T\). Thus \(J\) maps onto \(G\) and \(J=E\). This proves
indistinguishability of all lifted frames.

In the address construction of the torsor argument one can
use the finite \(p\)-group construction separately for each
prime \(p\). The power-of-two length in its cyclic wreath
product is replaced by a power of \(p\), and the truncated
polynomial argument uses \(\mathbb F_p\) and
\(p^{v_p(|e_i|)}\) in place of its binary analogues. The
nonzero leading coefficient is the \(p\)-prime part of the
exponent modulo \(p\). The requests, the free group, and
the limiting subgroup \(H\) do not depend on the prime.
For the row homomorphism \(\rho_n:\Gamma\to K\), choose
lifts of its free generators into the subgroup of \(E\)
mapping onto \(K\). Take the row subgroup to be the image
of \(H_n\) under these lifts. Membership in \(H_n\) still
implies coset equality and nonmembership tested in \(K\)
still gives separation in \(E\). Thus the same support proof
works with the lifted frame torsors.

Finally, a finite definable obstruction in \(2^C\) itself supplies
a finite torsor. Enumerate its elements in all possible orders,
choose one class of indistinguishable enumerations definably
over the earlier layer, and use its stabilizer for the right
action of the finite permutation group. This class is a torsor
for that stabilizer. Ordering its elements from \(x\in C\) by
lexicographic comparisons in the enumeration of \(C\) from \(x\)
gives the map \(u\) above. If this construction is needed
uniformly in the row index, definable choices of symmetry
groups and of classes must be checked. For an ordinal-definable
finite input, the classes can be compared using their least
separating definitions when only ordinal parameters are allowed.
For arbitrary earlier real parameters uniform choice of a
single class is an additional issue.

## 6. Uniformity for obstructions of bounded finite size

There is a uniformity argument when the sizes in the preceding
paragraph have a common finite bound. Suppose \(V=L(R)\), and
\((B_m:m<\omega)\) is a uniformly ordinal-definable increasing
exhaustion of \(R\) by individually wellorderable pieces. Let
\(C_n\) be uniformly ordinal-definable single \(E_0\)-classes and
\(Z_n\subseteq 2^{C_n}\) uniformly ordinal-definable nonempty
finite sets with \(|Z_n|\le d<\omega\). Assume that for every
\(m\), arbitrarily late \(Z_n\) have no member definable from
ordinals and finitely many real parameters in \(B_m\).

**Proposition.** There is a same-real symmetric extension
satisfying \(U_3\).

**Proof.** For each \(n,m\), partition the enumerations of
\(Z_n\) without repetition into types over \(B_m\), allowing
ordinal parameters. This is a definable relation by the
rank-segment characterization of ordinal definability. All
classes have the same size \(d_{n,m}\) by right translation
of the enumerations by permutations. These sizes are positive,
at most \(d!\), and nonincreasing in \(m\).

First choose an increasing subsequence with
\(d_{n_i,i}\ge2\). This is possible by hypothesis, since a
singleton type would give a definable enumeration. Thin further
so that for each fixed \(m\) the values \(d_{n_i,m}\) are
eventually constant in \(i\). The thinning can be done
ordinal-definably by successive choices of the least infinitely
recurring value and a diagonal subsequence. The eventual values
are all at least two and nonincreasing in \(m\), so they stabilize
from some \(m_0\) onward at a value \(d_*\ge2\).

Fix one wellordering \(W\) of \(B_{m_0}\). For each remaining
row choose one type class over \(B_{m_0}\) using the least
definition in the order on definition codes supplied by \(W\).
Such a definition exists because these sets are finite. Denote
the chosen class by \(T_i\) and its permutation stabilizer by
\(G_i\). Then \(T_i\) is a right \(G_i\)-torsor and
\(|G_i|=d_*\) after discarding finitely many rows. For every
fixed \(m\ge m_0\), all sufficiently late \(T_i\)'s still consist
of a single type over \(B_m\). Indeed the finer partition has
the same class size. The list of chosen classes is definable
from \(W\), which itself is ordinal-definable from a single real
parameter in some \(B_j\). Include this \(j\) in every subsequent
base bound. In particular the extra fixed parameter causes no
additional split on the late rows.

Choose a prime \(p\) dividing \(d_*\), and form successive
pairs of sufficiently separated rows. At each step take one
row of a single type over the current base, increase the base
bound to include an element of its \(C_n\), and then take a
second row of a single type over the larger base. Any member
of the first torsor is definable from this element of \(C_n\),
the fixed parameters and an integer, by the ordering of the
torsor used in Section 5. Consequently the product torsor has
a single type over the original base. End by increasing the
base again to include an element of the second class, and
increase it strictly from pair to pair. These bounds and row
indices can be chosen by least-integer searches. No simultaneous
choice of class members is being made.

The product group has a noncyclic Sylow \(p\)-subgroup, and the
product of the two \(E_0\)-classes is a single \(E_0\)-class
by interleaving. Section 5 now gives the required finite lifts
row by row. The fixed parameter \(W\) is allowed throughout
the same-real proof because it is already definable over every
base used there. Apply the finite-support construction of
[the torsor note](torsors-dec14.md). \(\square\)
