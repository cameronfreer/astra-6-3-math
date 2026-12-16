# Prime powers in the symmetries of a single bounded layer

This note rules out an attempted lower bound for the ultrafilter
problem in which each bounded layer has only finitely many possible
prime divisors of ambiguity. The result concerns bounded labels in
the ground model. It does not establish an ultrafilter by itself.

## Statement

Fix a real \(a\), write \(\nu=\omega_1^{L[a]}=\omega_1\), and
suppose that \((M_j:j<\omega)\) is an increasing sequence of
inner models uniformly definable from \(a\) and ordinals, each
of the form \(L[x]\) for some real \(x\). Write
\(B_j=\mathbb R\cap M_j\) and suppose
\[
             \mathcal P(\nu)=\bigcup_{j<\omega}\mathcal P(\nu)^{M_j}.
                                                               \tag{1}
\]
No sequence of generators is required. Fix \(j\) with \(a\in B_j\).
Let \(Y\subseteq B_j\) be nonempty, belonging to \(M_j\), and
let \((E_\alpha:\alpha<\nu)\) be a continuous increasing sequence
of equivalence relations on \(Y\), beginning with equality, with
countable classes and union \(Y^2\). Require these data to be
\(\mathrm{OD}_a\).

Suppose that every \(E_\alpha\)-class \(D\) is assigned a real
\(z_\alpha(D)\notin W\) uniformly by ordinal definitions from
\(a,D,\alpha\), where \(W\) is the set of reals in
\(\mathrm{HOD}_a\). Here \(D\) is one parameter, with no
distinguished point. The generator domain and the classes in the
tower application of Section 7 of the finite symmetries manuscript
satisfy this hypothesis at all sufficiently high stages under
strict growth of the second uncountable cardinals and adjacent
\(\nu\)-approximation. The proof there of the existence of
\(z_\alpha(D)\) does not use the assumption about splitting.

For a prime \(p\) write \(G_p=\mathbb Z_p\) for the additive group
of \(p\)-adic integers. Use the following approximation hypothesis
at \(p\). There are uniformly \(\mathrm{OD}_a\) nonempty compact
sets \(K_i\subseteq G_p\) and functions \(g_i:Y\to G_p\), for
\(i<\nu\), such that
\[
 \begin{split}
 &4(K_i-K_i)\text{ is nowhere dense},\\
 &r\in G_p\cap\mathrm{OD}_{a,x}
          \quad\Longrightarrow\quad
            (\exists i<\nu)\ r\in g_i(x)+K_i .
 \end{split}                                                    \tag{2}
\]
The second line is required for some one \(x\in Y\), with all
the displayed functions still uniformly definable on \(Y\).
The witness \(x\) need not be definable. Here \(4A\) is the
fourfold sumset. Points of \(G_p\) are coded
as reals using their digits. Examples of (2) appear below.

For \(\ell\ge j\) put \(X_\ell=\mathcal P(B_\ell)^{M_\ell}\).
The unary type of a label in \(X_\ell\) records membership in
all \(\mathrm{OD}_a\) subsets of \(X_\ell\) in the ambient universe.
Equality of types is uniformly definable, since ordinal definitions
may be given by formulas over rank segments with ordinal parameters.

**Theorem.** There is a single \(\ell\ge j\) such that for every
prime \(p\) satisfying (2) and every \(e<\omega\), some unary
type class in \(X_\ell\) admits a free action of a cyclic group of
order \(p^{e+1}\). These permutations preserve all the induced
finite-arity \(\mathrm{OD}_a\) relations on a suitable finite orbit
when applied simultaneously to its entries. In particular, if
all unary type classes are finite, their cardinalities have
unbounded \(p\)-adic valuations at every such prime. The same
conclusion holds in all larger layers.

The finite-orbit assertion concerns a tuple of mutually translated
labels. We do not assert preservation of relations between
arbitrary labels in the whole type class under simultaneous
translation.

## 1. Fixing the layer before choosing the prime

Fix one generator \(x_j\) of \(M_j\). Every member of \(B_j\)
is ordinal definable from \(x_j\), so the subsets of \(\nu\)
definable from ordinals, \(a\), and finitely many members of
\(B_j\) form a wellorderable family. By (1) this family is
contained in a single \(M_\ell\). Otherwise use a wellorder to
pick, for each \(n\), the first member missing from \(M_n\).
Code this sequence by one subset of \(\nu\), using ordinal
pairing. It belongs to some \(M_n\) by (1), a contradiction.
Increase \(\ell\) if necessary so that \(\ell\ge j\).

Consider any \(D\) equal to \(Y\) or an \(E_\alpha\)-class.
For any ordinal definition over \(a,D\) of an additive cocycle
\[
     c:D^2\longrightarrow\mathbb Z/p^n,\qquad
                c(z,x)=c(z,y)+c(y,x),
\]
call \(t:D\to\mathbb Z/p^n\) a frame if
\(c(y,x)=t(y)-t(x)\). Choosing a point \(x\in D\) and its value
there determines such a frame, and every value is possible.
Every frame graph belongs to \(M_\ell\). Indeed \(D\) is
definable from \(a,x\) and ordinals. The canonical enumeration of
\(Y\) in \(L[x_j]\) has length at most \(\nu\) by CH there.
Using this enumeration, the graph is coded by a subset of \(\nu\)
definable over \(a,x,x_j\) and ordinals. Decode it in \(M_\ell\).
Tag the finitely many possible values by recursive prefixes of
the reals in the domain to view the graph as a member of
\(X_\ell\). This code recovers both \(D\) and the frame.

## 2. Finite quotients

Fix a frame \(t\) on \(D\). Let \(H(t)\) consist of the constants
\(h\in\mathbb Z/p^n\) for which \(t+h\) has the same unary type as
\(t\) over \(a,D\), allowing all ordinal definitions from these
parameters. Since constant translations are definable bijections,
\(H(t)\) is a subgroup. Each of its elements also preserves the
unary type over \(a\) of the tagged graph. If \(h\in H(t)\) has
order \(p^{e+1}\), the corresponding translation acts freely on
the entire unary type class of that graph in \(X_\ell\). Indeed
being a tagged function on a nonempty domain, and having the
same unary type over \(a\) as its translate by \(h\), are themselves
\(\mathrm{OD}_a\) properties. The translate remains a member of
\(M_\ell\) by the elementary tagging operation. Any relation on
a tuple of translates of the original graph pulls back to a
unary predicate on the original graph by listing the constants.
Consequently simultaneous translation preserves every induced
\(\mathrm{OD}_a\) relation on this finite orbit.

Suppose toward a contradiction that for one \(p\) satisfying
(2) there is an \(e\) such that every \(H(t)\) obtained above
has exponent at most \(p^e\). This implies the following, uniformly
in \(D\) and in the definition of the cocycle.

**Lemma.** Every \(\mathrm{OD}_{a,D}\) cocycle
\(c:D^2\to G_p\) has an \(\mathrm{OD}_{a,D}\) primitive.

**Proof.** For \(k\ge1\) reduce \(c\) modulo \(p^{k+e}\). In the
finite set of its frames, partition by equality of unary types
over \(a,D\). Take the first type, ordering distinct types by
their answers to the least ordinal definition code distinguishing
them. This is a definable finite comparison. All frames in the
selected type differ by constants of order dividing \(p^e\)
modulo \(p^{k+e}\), so reduce to a *single* frame modulo \(p^k\).
This gives a uniformly definable frame at every finite precision.
Inductively correct each next frame by a constant so that it
extends the preceding corrected frame. The required difference
at the preceding precision is constant on \(D\), so take its
least integer lift without choosing a point of \(D\). The
inverse limit is the desired primitive. \(\square\)

No claim about definability of a singleton type on an infinite
space of frames is being used. All type comparisons in the lemma
take place on finite sets.

## 3. A cocycle contradicting the lemma

We give the argument to specify the change of coefficient group
in the countable-class construction. Define uniformly
\(\mathrm{OD}_a\) functions \(F_\alpha:Y\to G_p\) so that the
differences \(F_\alpha(y)-F_\alpha(x)\) on \(E_\alpha\) extend
each other. Start with \(F_0=0\). At a limit use the lemma on
each class to take a primitive for the union of earlier
differences, with the uniform choice just constructed.

At a successor in an \(E_{\alpha+1}\)-class \(D\), call its
\(E_\alpha\)-classes children. Enumerate the \(\mathrm{OD}_a\)
subsets of \(Y\) by least definition codes as
\((P_\gamma:\gamma<\tau)\). Give each child \(C\) the table
at indices \((\xi,\gamma)\), \(\xi\le\alpha,\gamma<\tau\),
whose entry is the unique value of
\(z_\xi([x]_{E_\xi})\) on \(C\cap P_\gamma\) if there is
exactly one value, and a special symbol otherwise. Code the
tables by reals \(h_C\) with distinct codes for distinct tables
within \(D\). Namely, retain the first distinguishing index
of each unequal pair of tables. These form a countable set
as an image of a subset of \(D^2\). Enumerate it via the
\(L[a]\) enumeration of its order type and code the entries
at these indices. No child has been selected.

For each child choose a shift \(b_C\) and set
\(F_{\alpha+1}(x)=F_\alpha(x)+b_C\) on \(C\). Require, for
\(x\in C,y\in C'\), \(h_C\ne h_{C'}\), and \(i<\alpha\),
\[
     F_{\alpha+1}(y)-F_{\alpha+1}(x)-g_i(y)+g_i(x)
                                          \notin K_i-K_i.         \tag{3}
\]
To see that the shifts exist, take an \(\mathrm{OD}_a\)
continuous injection \(f:2^\omega\to G_p\) such that every
sum of at most eight distinct values with coefficients from
\(\{-2,-1,1,2\}\) lies outside \(4(K_i-K_i)\) for \(i<\alpha\).
Every such sum map on a finite power of \(G_p\) is continuous
and open, since multiplication by a nonzero integer is open
onto an open subgroup of \(G_p\). Thus the forbidden closed
relations are nowhere dense. Build a binary tree of disjoint
clopen cylinders of shrinking diameter. At each level thin all
the cylinders to avoid the first finitely many relations on
every tuple of distinct cylinders at that level, taking least
available basic refinements. Use the \(L[a]\) enumeration of
\(\alpha\) and increase the set of tests to exhaust them.
Distinct branches eventually occupy distinct cylinders, which
proves the asserted property.

Put \(z=z_{\alpha+1}(D)\) and let \(r_\rho\), \(\rho<\nu\),
be distinct reals uniformly chosen in \(L[a]\). The candidates
are \(b_C^\rho=f(z,h_C,r_\rho)\) using recursive interleaving.
For fixed \(x,y,i\), if two candidates failed (3), subtracting
the two failed tests would express a signed sum of four distinct
values of \(f\) as an element of \(2(K_i-K_i)\), an impossibility.
Since \(D\) and \(\alpha\) are countable, the least successful
\(\rho\) exists. This proves (3). In this argument the use of
the parameter \(z\) as an input of \(f\) is optional. Its
essential role is in the tables.

The union of the differences is now an \(\mathrm{OD}_a\)
cocycle on \(Y^2\). Apply the lemma with \(D=Y\) to obtain an
\(\mathrm{OD}_a\) primitive \(u\). Some \(\mathrm{OD}_a\) set
\[
                   P=\{x\in Y:u(x)\in g_i(x)+K_i\}
\]
is nonempty by (2). For \(\xi>i\) we claim that
\(z_\xi([x]_{E_\xi})\) is constant on the intersection of \(P\)
with every \(E_\alpha\)-class for \(\alpha\ge\xi\). This starts
at \(\xi\). At a successor all children meeting \(P\) have the
same table by (3), since the primitive gives the opposite
inclusion. The entry at \((\xi,\gamma)\) for \(P_\gamma=P\)
records the common value on each such child by induction.
At limits every pair occurs sooner. This proves the claim,
and exhaustion of \(Y^2\) makes the unique value on \(P\)
ordinal definable from \(a\), a contradiction. Thus the finite
subgroups cannot have bounded exponent at any prime satisfying
(2). The proof works unchanged upon increasing \(\ell\).

## 4. Examples of the approximation assumption

If \(\mathrm{HOD}_{a,x}\) satisfies CH for one \(x\in Y\),
its canonical wellorder can be used to choose the least
\(\mathrm{OD}_{a,x}\) enumeration of its reals in length
\(\nu\). The model contains \(L[a]\), so its first uncountable
ordinal is correct. Use \(K_i=\{0\}\) and the corresponding
\(i\)-th values in \(G_p\), with default zero at other points
where no enumeration exists. This gives (2) for every \(p\).

If, for one \(x\in Y\), no real in \(\mathrm{OD}_{a,x}\)
splits all infinite subsets of \(\omega\) in \(L[a]\), choose
\(k\) with \(p^k>9\). Read a \(p\)-adic integer in base \(p^k\).
For each infinite \(A\subseteq\omega\) in \(L[a]\) and each
digit \(d\), take the compact set \(K\) prescribing digit \(d\)
throughout \(A\). Any digit of \(4(K-K)\) on \(A\) is the
reduction of an incoming carry between \(-4\) and \(4\), so
this sum is nowhere dense. Every relevant integer lies in such
a \(K\). To see this, thin an old infinite set to a monochromatic
one, applying the hypothesis to finitely many digit tests and
using the old increasing enumeration at each step. Thus zero
translates of this list suffice.

Alternatively suppose every real is covered by an \(L[a]\)
slalom of width at most \(2^n\) on successive binary blocks of
length \((n+1)^2\). Encode each consecutive block of
\(\lfloor(n+1)^2/\lceil\log_2 p\rceil\rfloor\) base-\(p\)
digits individually in binary, padding to the specified length.
Each slalom gives a compact product \(K\) of allowed \(p\)-adic
digit blocks. Discard the empty products and list the others
in \(L[a]\), with zero translates. On block \(n\), the digits
of any element of \(4(K-K)\) have at most \(9\cdot2^{8n}\)
possibilities, allowing the carry from lower blocks to range
between \(-4\) and \(4\). For large \(n\) this is smaller
than the number of all blocks. The compact sumset has empty
interior. This again gives (2) for every prime.

The argument allows a procyclic ambiguity with arbitrarily
large quotients at each prime. It rules out bounded prime-power
ambiguity, not bounded derived length or bounded generator rank.
