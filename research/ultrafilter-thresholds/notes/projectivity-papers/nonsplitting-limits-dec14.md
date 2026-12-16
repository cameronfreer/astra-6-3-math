# Finite cocycles on countable equivalence classes without selectors

Let \(R=2^\omega\), with coordinatewise addition in \(\mathbb F_2\).
Write \(\nu=\omega_1=\omega_1^L\). A fixed real \(S\) may be used in
all ordinal definitions. For a set \(B\subseteq R\), definitions
over \(B\) mean ordinal definitions using \(S\) and finitely many
elements of \(B\). Definitions from a set \(D\) as a single
parameter are indicated by \(\mathrm{OD}_{S,D}\). These definitions
can be indexed by rank-segment satisfaction codes, so their ranges
and comparisons can be used in uniform first-order constructions.

We assume a weak consequence of the Laver property over \(L\).
For successive disjoint blocks of length \((n+1)^2\) partitioning
\(\omega\), every real is covered by a constructible slalom
with at most \(2^n\) possibilities on the \(n\)-th block.

## 1. The local hypotheses

Let \(B\subseteq R\) and nonempty \(Y\subseteq R\) be
\(\mathrm{OD}_S\). Suppose some wellorder of \(B\) is definable
over \(B\). We do not require a wellorder of \(B\) from \(S\) alone.
Let \((E_\alpha:\alpha<\nu)\) be a uniformly
\(\mathrm{OD}_S\) increasing continuous sequence of equivalence
relations on \(Y\) with countable classes, starting with equality
and having union \(Y^2\).

Assume the following.

1. For every \(E_\xi\)-class \(C\) some real in
   \(\mathrm{OD}_{S,C}\) is not definable over \(B\).
2. For every successor class \(D\) of \(E_{\alpha+1}\), some
   wellorder of \(B\) is in \(\mathrm{OD}_{S,D}\).
3. For every countable nonzero limit \(\delta\), every
   \(E_\delta\)-class \(D\), and every \(x\in D\), each subset of
   \(\omega\) in \(\mathrm{OD}_{S,D,x}\) has an infinite homogeneous
   set in \(\mathrm{OD}_{S,D}\).

The third assumption means that the larger collection of reals
adds no splitting real over the smaller one. Replacing almost
homogeneity by exact homogeneity is harmless by removing a finite
set. It suffices, for example, that no real in the universe splits
all infinite constructible subsets of \(\omega\). The slalom
assumption alone does not imply this. Indeed a real dominating
the constructible functions yields a splitting real over \(L\)
by taking alternate intervals between successive iterates of a
strictly increasing dominating function.

**Theorem 1.** There is a uniformly \(\mathrm{OD}_S\) sequence
of binary cocycles on \(Y\) whose classes span an infinite-dimensional
space modulo coboundaries definable over \(B\). For every finite
selection of these cocycles, their joint cocycle into
\(\mathbb F_2^d\) has an \(\mathrm{OD}_S\) lift through any
surjection of a finite group onto \(\mathbb F_2^d\).

We write the cocycle equation multiplicatively as
\(c(z,x)=c(z,y)c(y,x)\). A primitive is a function \(F\)
with \(c(y,x)=F(y)F(x)^{-1}\).

## 2. Primitives on a limit class

Suppose \(K\) is a finite group, \(c_\alpha\) are compatible
\(\mathrm{OD}_S\) cocycles on \(E_\alpha\), and
\(F_\alpha:Y\to K\) are uniformly \(\mathrm{OD}_S\)
primitives on each such equivalence relation. At a countable
limit \(\delta\) let \(c_\delta\) be the union and take the
constructibly least increasing sequence \((\eta_i:i<\omega)\)
cofinal in \(\delta\). For \(x,y\in D\), a single \(E_\delta\)-class,
\[
             F_{\eta_i}(y)F_{\eta_i}(x)^{-1}
                       =c_\delta(y,x)
\]
for all sufficiently large \(i\).

Fix \(x\in D\) temporarily. Assumption 3 yields an infinite
\(A\subseteq\omega\) in \(\mathrm{OD}_{S,D}\) on which
\(F_{\eta_i}(x)\) is constant. For finite groups one applies the
assumption successively to the finitely many cells of the
partition, using the increasing enumeration of the current
infinite set to return to \(\omega\). Such enumerations belong
to \(\mathrm{OD}_{S,D}\). The displayed identity implies eventual
constancy on \(A\) at every \(y\in D\).

We can therefore take the least \(\mathrm{OD}_{S,D}\) definition
of an infinite \(A\) giving eventual constancy at every point of
\(D\). This choice does not involve the temporary \(x\).
Define \(F_\delta(y)\) to be the eventual value on \(A\).
It is a primitive of \(c_\delta\). The procedure is uniform in
the classes and the previous construction.

The same argument applies to a product of countably many finite
groups by using a possibly different infinite set at each
coordinate. No common subsequence for the entire product is
required.

### Two further sufficient conditions at a limit

The no-splitting assumption can be replaced separately at
each limit class \(D\) by either of the following.

* Some earlier \(E_\eta\)-class \(C\subseteq D\) belongs to
  \(\mathrm{OD}_{S,D}\), with \(\eta<\delta\).
* Every pair of complementary \(E_0\)-classes of binary
  sequences which is in \(\mathrm{OD}_{S,D}\) as a pair has
  a member in \(\mathrm{OD}_{S,D}\).

The first condition works for arbitrary finite groups. Indeed,
choose the least successful \(\eta\) and definition of \(C\).
For \(y\in D\) set
\[
                 F_\delta(y)=c_\delta(y,x)F_\eta(x)
                                    \qquad(x\in C).
\]
The right side is independent of \(x\) by compatibility on
\(E_\eta\). Hence this definition does not choose a point in
\(C\).

The second condition suffices for finite \(2\)-groups, which
are all that the application requires. Here \(E_0\) on a
sequence space denotes equality at all but finitely many
indices. For a finite \(2\)-group \(K\), each
\(\mathrm{OD}_{S,D}\) orbit of \(K\) acting by constant left
multiplication on \(K^\omega/E_0\) has an
\(\mathrm{OD}_{S,D}\) member. To see this, use induction
on the group order. In the nontrivial case take an index-two
normal subgroup \(H\) with quotient \(\pi:K\to\mathbb F_2\).
The image of the orbit in \(2^\omega/E_0\) is a complementary
pair. Choose an \(\mathrm{OD}_{S,D}\) member of the pair by
the second condition. Its inverse image inside the original
orbit is an \(H\)-orbit. With a fixed section \(s\) of \(\pi\),
the operation
\[
       [(a_i)_i]\longmapsto [(a_i s(\pi(a_i))^{-1})_i]
\]
maps this \(H\)-orbit bijectively and equivariantly onto an
\(H\)-orbit in \(H^\omega/E_0\). Injectivity on the fiber
holds since the quotient sequences are eventually equal.
The induction hypothesis and the inverse of this bijection
give the desired member. No representative of the chosen
binary equivalence class is required.

Apply this to the orbit containing
\([ (F_{\eta_i}(x))_i]\) for \(x\in D\), which is independent
of \(x\) by eventual agreement of left quotients. The full
orbit is thus \(\mathrm{OD}_{S,D}\). Choose its least
\(\mathrm{OD}_{S,D}\) member \(a\) by definition codes.
The action is free, so there is a unique \(k_y\in K\)
with \([(F_{\eta_i}(y))_i]=k_y a\). Then
\(F_\delta(y)=k_y\) gives the required primitive. Conversely,
any such primitive yields a member of this orbit in
\(\mathrm{OD}_{S,D}\) by multiplying each sequence class on
the left by the inverse of the primitive there. In particular
the existence of a definable member of the specific orbit
encountered in the recursion is an exact local criterion.

If one uses only the second replacement, restrict the finite
lifting assertion throughout to \(2\)-groups. The ultrafilter
conclusion is unchanged. For the second condition it is enough
to test classes having representatives definable from \(S,D\)
and one \(x\in D\), since the successive quotient and
recoding operations above preserve this property.

## 3. Encoding distinctions between children

By assumption 1 choose, uniformly by least definitions,
\[
                  r_\xi(C)\in R\cap\mathrm{OD}_{S,C}
                         \setminus\mathrm{OD}_{B}
\]
for every \(E_\xi\)-class \(C\), where \(\mathrm{OD}_{B}\)
has the over-\(B\) convention of Section 1.

Let \(\mathscr F\) be the set of all finite families of subsets
of \(Y\) that are definable over \(B\) **as families**. Individual
members need not be definable over \(B\). For
\(D\) a class of \(E_{\alpha+1}\), call the \(E_\alpha\)-classes
inside \(D\) its children. For a child \(C\) consider the
function on \((\alpha+1)\times\mathscr F\) with values
\[
      W_C(\xi,\mathcal P)=
        \{r_\xi([y]_{E_\xi}):y\in C\cap\bigcup\mathcal P\}
        \qquad(\xi\le\alpha).
\]
If the set is infinite, replace its value by one special symbol.
Each resulting value has a canonical real code, by sorting finite
sets of reals lexicographically and including a separate tag.

There is a uniformly \(\mathrm{OD}_{S,D}\) assignment of a real
\(b_D(C)\) to each child such that
\[
        b_D(C)=b_D(C')\quad\Longrightarrow\quad W_C=W_{C'}.
\]
Indeed take the least \(\mathrm{OD}_{S,D}\) wellorder of \(B\)
by assumption 2. This wellorders \(\mathscr F\) by least ordinal
definition codes with real parameters ordered by that wellorder.
For each two distinct functions take their first point of
disagreement in the resulting wellorder of the domain. The set
of all these points is countable since \(D\) is countable.
Enumerate it canonically by its induced wellorder and the
constructible enumeration of its countable order type. Code
the values there as one real. The child set itself did not
have to be enumerated definably. The wellorders of \(B\)
used for different \(D\)'s need not be compatible.

## 4. Construction of the cocycles

By assigning infinitely many of the given blocks to each
coordinate in a fixed constructible partition, obtain a sequence
\((\Sigma_{i,m}:i<\nu,\ m<\omega)\) of constructibly coded
closed sets such that every sequence \((z_m:m<\omega)\) of
reals satisfies \(z_m\in\Sigma_{i,m}\) for all \(m\) for some
one \(i\). Explicitly, assign the blocks indexed by an infinite
set \(D_m\) in increasing order to the successive bits of
the \(m\)-th real, using all the allotted positions. Take all
constructible slaloms in their constructible enumeration.
For fixed \(m\), every sum of at most four sets
\(\Sigma_{i,m}\), with repetitions allowed, is contained in a
constructibly coded closed null set: on the blocks indexed by
\(n\in D_m\) use the sum of the corresponding four finite sets.
Its relative size in a block is at most \(2^{4n-(n+1)^2}\).
All closed sets are interpreted on the ambient reals.

Take in \(L\) a sequence \((v_\rho:\rho<\nu)\) of distinct
reals intersecting every constructible closed null set on a
bounded set of indices, by enumerating the null codes and
avoiding the first \(\rho\) at step \(\rho\). This bound is
absolute for each closed code on constructible points.

We construct \(R^\omega\)-valued cocycles \(c_\alpha\) and
primitives \(F_\alpha\) on \(E_\alpha\), starting with zero.
Use Section 2 at limits. At a successor, in each
\(E_{\alpha+1}\)-class \(D\) choose the first \(v_\rho\)
outside all the sets
\[
  F_\alpha(x)_m+F_\alpha(y)_m+
                       \Sigma_{i,m}+\Sigma_{j,m}
   \quad(x,y\in D,\ m<\omega,\ i,j<\alpha).
\]
Such a \(v_\rho\) exists. Each of the two displayed translating
reals lies in some \(\Sigma_{k,m}\), and the sum of all four
sets has a constructible closed null cover. Hence the excluded
indices in this particular constraint are bounded. The constraints
are countably indexed, since \(D\) is countable, and the bounds
are jointly bounded by regularity of \(\nu=\omega_1^L\). This
argument does not require the translating reals to be constructible.
Write \(v_D\) for the result and put
\[
       F_{\alpha+1}(x)_m
        =F_\alpha(x)_m+b_D([x]_{E_\alpha})(m)v_D,\qquad x\in D.
\]
Use its differences for \(c_{\alpha+1}\), which extends
\(c_\alpha\) since each increment is constant on a child.
This completes the recursion. Write \(c=\bigcup_\alpha c_\alpha\).

The following consequence will be used repeatedly. Suppose
\(u:Y\to R^\omega\) is any primitive of \(c\). If
\(u(x)_m,u(y)_m\in\Sigma_{i,m}\) for all \(m\), and \(x,y\)
belong to children of \(D\) at a stage \(\alpha>i\), then
those children have equal codes \(b_D\). Otherwise a bit \(m\)
of disagreement gives
\[
         v_D=F_\alpha(x)_m+F_\alpha(y)_m+u(x)_m+u(y)_m,
\]
contrary to its choice.

## 5. The finite auxiliary parameters

Suppose the classes of all binary coordinates of \(c\) span
a finite-dimensional space modulo primitives definable over
\(B\). Take a basis from among these coordinates. Let \(T\)
be the set of tuples of primitives of its members. This is a
nonempty finite \(\mathrm{OD}_S\) set. Each binary cocycle has
exactly two primitives, obtained by fixing its value at a
chosen point and using the cocycle law.

For each coordinate of \(c\), subtract the required linear
combination of basis members. The difference has a primitive
definable over \(B\). Select them simultaneously by least codes,
using **one** wellorder of \(B\) definable over \(B\) as assumed
in Section 1. Thus this sequence of primitives is itself
definable over \(B\). Adding back the appropriate combinations
from \(t\in T\) gives a family \(u_t:Y\to R^\omega\) of
primitives indexed by \(T\), definable over \(B\) as a family.

For some \(i<\nu\) the finite family
\[
       \mathcal P=\{p_t:t\in T\},\qquad
       p_t=\{y:\forall m\ u_t(y)_m\in\Sigma_{i,m}\},
\]
has nonempty union. It belongs to \(\mathscr F\). Fix any
\(\xi>i\). For each \(\beta\ge\xi\) and \(E_\beta\)-class
\(C\), put
\[
       Z(C)=\{r_\xi([y]_{E_\xi}):y\in C\cap\bigcup\mathcal P\},
       \qquad
       J(C)=\{p\in\mathcal P:p\cap C\ne\varnothing\}.
\]
We claim \(|Z(C)|\le |J(C)|\).

At \(\beta=\xi\) the claim holds since \(Z(C)\) has at most
one element. At a successor \(D\), group its children according
to equal \(b_D\)-codes. Within one group the sets \(Z(C)\) are
identical: they are finite by induction and are explicitly
recorded in \(W_C(\xi,\mathcal P)\). Distinct groups have
disjoint sets of active members of \(\mathcal P\), since two
children meeting the same \(p_t\) have the same code by
Section 4. Each group contributes at most its number of active
members to \(Z(D)\), by applying the induction hypothesis to
any one child of the group. Summing gives the claim, with
only finitely many active groups. At a limit the assertion
follows by continuity, since a finite list refuting the bound
would have occurred in one earlier class.

The union of the equivalence relations is \(Y^2\), so the same
finite bound holds on \(Y\). We have obtained a nonempty finite
set of reals definable over \(B\), all of whose members are
outside \(\mathrm{OD}_{B}\). This is impossible, since each
member of a finite set of reals is specified by its position
in the lexicographic ordering. This proves the dimension assertion.

## 6. Finite lifts

Take the selected joint cocycle \(p\) with values in
\(G=\mathbb F_2^d\) and let \(\pi:K\to G\) be a surjection of
finite groups. Write \(P_\alpha\) for the corresponding
coordinates of \(F_\alpha\), using multiplicative notation.
We recursively construct \(K\)-cocycles \(q_\alpha\) lifting
\(p\restriction E_\alpha\) with primitives \(Q_\alpha\).
Begin with the constant identity and apply Section 2 at limits
to the union of the earlier lifts.

At a successor put
\[
       d(x)=\pi(Q_\alpha(x))^{-1}P_{\alpha+1}(x).
\]
This is constant on each \(E_\alpha\)-class, since the two
functions being compared give the same differences there. Fix a
section \(s:G\to K\) of the surjection and put
\[
                  Q_{\alpha+1}(x)=Q_\alpha(x)s(d(x)).
\]
Its differences give the required lift and extend the earlier
one. Taking the union proves Theorem 1.

## 7. Increasing real parameters

Assume now \(\mathsf{ZF}+V=L(R)\), and let \(B_m\) be an
increasing uniformly \(\mathrm{OD}_S\) exhaustion of \(R\),
with \(S\in B_0\). Suppose the local hypotheses hold for
arbitrarily large \(m\), with \(B=B_m\) and with \(Y\) and
the equivalence relations uniformly \(\mathrm{OD}_S\), or
selectable by least such definitions. The local wellorders
of \(B_m\) need not form a sequence.

**Theorem 2.** There is an inner model of a forcing extension
with the same reals satisfying \(\mathsf{ZF}+U_3\).

**Proof.** For each selected \(m\), take the first two coordinate
cocycles independent modulo primitives definable over \(B_m\),
using a fixed recursive enumeration and the definable
over-\(B_m\) criterion. This choice is uniform from \(S\),
since membership of the class of over-\(B_m\) definitions is
tested by quantifying over the finite real parameters, without
choosing a wellorder of \(B_m\). The wellorder in Section 5
was used only in a contradiction argument.

For each finite two-generated \(2\)-group \(K\) with Frattini
quotient \(\mathbb F_2^2\), lift the chosen pair to \(K\) by
Section 6. Its finite right torsor of frames consists of the
functions \(t:Y\to K\) with \(t(y)=q(y,x)t(x)\). All frames
have the same type over \(B_m\). Otherwise the stabilizer of
the type of a given frame is a proper subgroup of \(K\), hence
lies in the kernel of a nonzero binary character. The type
class of that frame is definable over \(B_m\) because it is a
class in a finite set. The character takes the same value on
the frames in that class at every fixed input, giving a primitive
over \(B_m\) of a nonzero linear combination of the two chosen
cocycles. This contradicts independence.

The frames are coded by subsets of \(R\) using the graphs of
the functions and the fixed finite group codes. A point of
\(Y\) defines every frame by specifying its value there.
Thus the next index \(m'\) can be taken sufficiently large
that all earlier frames are definable over \(B_{m'}\), using
only finitely many points of the relevant earlier domains.
The least such index is uniformly specified. Apply the finite
address construction and symmetric model argument in Sections
3 and 4 of [the torsor note](torsors-dec14.md). In case an
address group is cyclic, replace it by its direct product with
a cyclic group of order two and project the addresses back.
The trivial group can similarly be replaced by \(\mathbb F_2^2\).
This proves the conclusion. \(\square\)

## 8. Eliminating the local wellorders of the parameter set

There is a useful replacement for assumptions 1 and 2 of
Section 1. The key is to allow a whole real parameter family in
the contradiction while keeping the tested locus a single
\(\mathrm{OD}_S\) set. In the following statement \(W\) is an
inner model of \(\mathsf{ZFC}\) with all ordinals, and we write
\(R_* = R\cap W\). Assume \(R_*\) is \(\mathrm{OD}_S\) and
\[
                 R\cap\mathrm{OD}_{B}\subseteq R_*.
\]
Keep the existence of one wellorder of \(B\) definable over \(B\),
and keep assumption 3 at limits. In place of assumptions 1 and 2
require only
\[
    \text{for every successor class }D,\qquad
             (R\cap\mathrm{OD}_{S,D})\setminus R_*
                                  \ne\varnothing.                 \tag{1}
\]
In particular no definable wellorder of \(B\) is required from
the individual classes.

**Theorem 3.** Theorems 1 and 2 still hold under this replacement,
using the same slalom hypothesis. In the application to increasing
bases, only \(R_*\) and the other data used in the local construction
need to be uniformly \(\mathrm{OD}_S\).

**Proof.** For each successor class \(D\) take the real
\(z_D\) given by the least successful definition in (1).
In the child distinction argument of Section 3 consider only
successor \(\xi\le\alpha\) and individual subsets
\(p\subseteq Y\) in \(\mathrm{OD}_S\). To a child \(C\)
assign the function sending \((\xi,p)\) to the unique value
of \(z_{[y]_{E_\xi}}\) for \(y\in p\cap C\), with a special
symbol if the value is absent or not unique. This is a
wellorderable domain by least \(\mathrm{OD}_S\) definitions.
The same countable list of first disagreements gives \(b_D(C)\).

We modify the choice of \(v_D\) in Section 4. For a fixed
\(D\) at step \(\alpha+1\), choose \(\delta<\nu\) above
\(\alpha\) and above slalom indices for all the
\(F_\alpha(x)\), \(x\in D\). This is possible by countability
and regularity, and the least such bound is definable from \(D\)
and the earlier construction. In \(L\) form the countable
family of closed null sets covering sums of at most eight
\(\Sigma_{i,m}\)'s for one common \(m\), all \(m<\omega\)
and all indices \(i<\delta\). Use the sums of the finite
blocks as before, with relative bound \(2^{8n-(n+1)^2}\).

There is a constructible continuous injection \(f:R\to R\)
such that the difference of two distinct values avoids every
one of these closed sets. To construct it, at each finite
stage split each current nonempty clopen piece into two
disjoint smaller nonempty pieces. Refine all the pieces so
that the sums between any two different pieces miss the
first finitely many closed sets of the enumeration, increasing
this number at every stage. This is possible since each
forbidden condition on a pair is closed nowhere dense in the
finite product of the pieces: the addition map is continuous
and open. Require diameters to tend to zero. The resulting
binary scheme gives \(f\), and the finite separation
requirements hold in the ambient universe as well. Use the
least constructible successful code.

Put \(v_D=f(z_D)\). We claim it avoids
\[
     F_\alpha(x)_m+F_\alpha(y)_m+
           \Sigma_{i,m}+\Sigma_{j,m}+ R_*
            \qquad(x,y\in D,\ i,j<\alpha,\ m<\omega).             \tag{2}
\]
Otherwise \(f(z_D)\in r+K\) for some \(r\in R_*\) and a
constructibly coded closed block sum \(K\) of four slalom
sets from the indicated list. There is at most one \(w\)
with \(f(w)\in r+K\), because the difference of two such
values lies in \(K+K\), one of the forbidden eightfold
block sums. This is a closed condition on \(w\) coded in
\(W\). A nonempty closed subset of Cantor space with code
in \(W\) has a point in \(W\), by the finitely branching tree
test. The unique point must therefore belong to \(W\).
This contradicts \(z_D\notin R_*\), proving (2).

Use the new shifts in the formula for \(F_{\alpha+1}\), with
the same limit procedure and finite lifts. Suppose toward a
contradiction that the binary coordinates span only a
finite-dimensional space modulo primitives definable over
\(B\). As in Section 5 there is a finite \(\mathrm{OD}_S\)
set \(T\) of auxiliary tuples and a definition of a joint
primitive using some \(t\in T\) and finitely many parameters
from \(B\). Fix its ordinal definition code, vary all the
permitted real parameters and \(t\in T\), and retain exactly
the functions that really are primitives. This gives a
nonempty \(\mathrm{OD}_S\) family \(\mathcal U\).

Two members \(u,v\in\mathcal U\) differ by a constant array.
That array, coded by a single real, is definable over \(B\)
and two members of \(T\). Varying the two members of \(T\)
while keeping the real parameters fixed gives only a finite
set of reals definable over \(B\). Every member of that
finite set is definable over \(B\) by lexicographic position.
Consequently the constant array belongs to \(W\), in particular
each of its coordinates belongs to \(R_*\).

Choose \(i<\nu\) with
\[
        p=\{x\in Y:\exists u\in\mathcal U\ \forall m\
                           u(x)_m\in\Sigma_{i,m}\}
\]
nonempty. This is a single \(\mathrm{OD}_S\) set. For
\(x,y\in p\), using possibly different primitives at the
two points, we obtain
\[
               c(y,x)_m\in \Sigma_{i,m}+\Sigma_{i,m}+R_*
                     \qquad(m<\omega).
\]
By (2), for \(\alpha>i\) all children of an
\(E_{\alpha+1}\)-class meeting \(p\) have the same code.
Fix a successor \(\xi>i\). Inside any \(E_\beta\)-class
with \(\beta\ge\xi\), the value \(z_{[y]_{E_\xi}}\)
is constant as \(y\) ranges over its intersection with \(p\).
At \(\xi\) this is immediate. At a successor, the common
child code records the unique value for \((\xi,p)\) on each
active child, and at a limit use continuity. Since the union
is \(Y^2\), the value is constant on \(p\). It is then a real
in \(\mathrm{OD}_S\), contrary to (1). This proves Theorem 3.
\(\square\)

In a tower \(B_m=R\cap M_m\), \(M_m=L[x_m]\), with
\(R=\bigcup_m B_m\), the required bound on \(\mathrm{OD}_{B_m}\)
reals always exists. This set of reals is wellorderable by
least definitions and any one wellorder of \(B_m\). Every
wellorderable family of reals is contained in some \(B_k\):
otherwise its first point outside \(B_n\) for each \(n\)
would give a real sequence which belongs to a single stage,
a contradiction. Thus one may take \(W=M_k\) for the least
such \(k\), using the uniform definition of the stages. A
wellorder of \(B_m\) definable over \(B_m\) is supplied by
any one generator \(x_m\). These choices are needed individually,
not as a simultaneous list of generators.

## 9. A version with short lists instead of slaloms

Retain the replacement assumptions of Section 8 and the
limit hypothesis. Suppose in place of the slalom assumption
there is a uniformly \(\mathrm{OD}_S\) family, for \(x\in Y\),
of lists \(e_x:\nu\to R^\omega\) containing all arrays
definable from \(x\) over \(B\). Then the conclusion of
Theorem 3 holds.

Here the forbidden values for \(v_D\) are all sets
\[
         F_\alpha(x)_m+F_\alpha(y)_m+
                e_x(i)_m+e_y(i)_m+R_*
         \qquad(x,y\in D,\ m<\omega,\ i<\alpha).
\]
There are countably many translates of \(R_*\). Fix in \(L\)
an almost disjoint sequence \((A_\gamma:\gamma<\nu)\) of
infinite subsets of \(\omega\), for instance the sets of
finite initial segments of distinct constructible reals.
For each \(\gamma\) place \(z_D\) on \(A_\gamma\) in its
increasing order, with zeros elsewhere, obtaining \(v_\gamma\).
If \(v_\gamma+v_{\gamma'}\in W\) for distinct indices, then
\(W\) recovers \(z_D\) except at finitely many bits using
\(A_\gamma\setminus A_{\gamma'}\), hence recovers \(z_D\)
itself. Thus each forbidden translate hits at most one
candidate, and the least successful \(\gamma\) works.

Use \(p=\{x:\exists u\in\mathcal U\ u(x)=e_x(i)\}\) for one
index \(i\) making this set nonempty. Each \(u(x)\) is
definable from \(x\) over \(B\) since the extra finite
parameters again give only finitely many real values. The
entire propagation argument is unchanged.

## 10. Scope

The third local hypothesis concerns each individual countable
class and the sequences formed at limits. It suffices to require
an infinite homogeneous set for those specific finite-valued
sequences. The first two hypotheses are independent of that
limit argument. For the second, it suffices that every successor
class \(D\) admits an \(\mathrm{OD}_{S,D}\) set of ordinals \(a\)
with \(B\subseteq L[a]\). The canonical wellorder of \(L[a]\)
then orders \(B\). The mutual stationarity coding in
[the stationarity note](stationary-dec14.md) is one potential
way to obtain this inclusion from a collapse computed using
\(D\). None of the local hypotheses is asserted here for all
models of \(\mathsf{ZF}\).
