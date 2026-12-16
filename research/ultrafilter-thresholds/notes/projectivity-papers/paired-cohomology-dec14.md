# Additive cocycles after a low representative is named

Research note, 14 December 2026

Use the model \(W=L(\mathcal C)\) of the
[paired-prime construction](paired-prime-tower-dec14.md), with
distinct primes \(p_i\). Write \(x=X_0\), fix \(d\ge1\), and put
\[
                 D=C_1\times\cdots\times C_d .
\]
In this note definability means definability in \(W\) from
\(\mathcal C,x\) and ordinals. It is unchanged by allowing
additional elements of \(L[x]\) as individual parameters.

**Theorem.** Let \(q\) be a prime. Every definable additive
cocycle \(c:D^2\to\mathbb F_q\) has the form
\[
        c(y,z)=b(y)-b(z)+\lambda\,d_j(y,z),\qquad
        d_j(y,z)=|y_j\setminus z_j|-|z_j\setminus y_j|,
                                                               \tag{1}
\]
where \(b:D\to\mathbb F_q\) is definable and \(\lambda\in\mathbb F_q\).
The last term is present only if \(q=p_j\) for \(1\le j\le d\),
and in that case its coefficient is unique. The same conclusion
holds for any \(x\in C_0\).

An additive cocycle here satisfies \(c(y,z)+c(z,u)=c(y,u)\).
The point of the theorem is definability of the primitive, since
any point of \(D\) supplies an unrestricted primitive. The finite
permutation bound in the paired-prime construction by itself
does not prove this assertion. Naming \(x\) leaves only
comparisons with the same low choices.

## 1. Earlier assignments and high changes

Work below a condition forcing the given definition to be a
cocycle. Freeze an initial part so that every remaining slot
has all \(d\) indicated tag levels. As in Section 3 of the
paired-prime construction, fuse decisions of all cocycle values
between assignments to initial slots with the same zeroth
coordinate, using the same later generic choices on both sides.
These are finitely many decisions at each step. For a specified
zeroth-coordinate selection the comparisons can be made by
finite changes of the other coordinates in its cone. Restore
the slots after each strengthening. All comparisons remain
decided when any common later assignment is appended.

Call the resulting slots raw slots. The low history \(\sigma\)
of a finite assignment is the set of selected raw indices.
Different selections give different low outputs. For a raw
index \(k>\max\sigma\) let
\[
                        a_{\sigma,k}^{\,l}
\]
be the value of \(c\) with a tag at \(k\) consisting of just
the bit \(l\) set to one in the first input, and the all-zero
tag in the second input, using common earlier tags and a common
tail. This is independent of the earlier tags. Indeed replacing
one earlier assignment by another with the same low history
contributes two opposite earlier comparisons, since each earlier
comparison was decided before the choice at \(k\). By the
cocycle identity the change from all-zero tags to such single-bit
tags on a finite set of selected slots is the sum of the
corresponding entries. In this sum the history at each slot
contains **all** earlier selected indices, whatever their tags.
The same formulas hold for differences of two such changes.

When \(q=p_j\) for \(1\le j\le d\), put
\[
                v_{\sigma,k}=(1,a_{\sigma,k}^{\,j}).
\]
At sufficiently late slots the first component is exactly
the change in \(j\)-count modulo \(q\).

## 2. Stabilizing the available columns

Suppose first that this \(j\) exists. For a finite list \(P\)
of low histories write \(P+\rho=(\sigma\cup\rho:\sigma\in P)\),
where \(\rho\) is a common finite later low selection. Let \(E(P)\)
consist of the columns
\[
              \left(1,(a_{\sigma\cup\rho,k}^{\,j})_{\sigma\in P}\right)
                                                               \tag{2}
\]
attainable with \(\rho\cup\{k\}\) arbitrarily late, \(k>\max\rho\).
Empty histories and empty \(\rho\) are allowed. This finite
nonempty set is the set of attainable columns on every sufficiently
late tail. In particular \(E(P+\eta)\subseteq E(P)\) for all
sufficiently late common selections \(\eta\). Prepend \(\eta\)
to the later selection in (2) to see this.

There is a common finite selection \(\tau\) after which
\[
                         E(P+\tau+\eta)=E(P+\tau)              \tag{3}
\]
for every sufficiently late \(\eta\). Choose \(\tau\) giving
minimum cardinality among common selections beyond a fixed
initial bound. The preceding inclusion applied at \(P+\tau\)
then proves (3). Gaps introduced by the bounds are skipped.
The selection \(\tau\) will be fixed in the baseline, with zero
tags, independently of the actual earlier history.

Construct a sequence of finite nonempty sets \(B_i\) of raw
indices, called blocks for the moment, separated by fixed
baseline selections as above. A block can be skipped or used
in full at the low coordinate. Leave the individual high tags
within a used block unspecified. Before choosing \(B_i\), list
all histories from the choices on the previous blocks with
the intervening fixed selections. Stabilize the list by (3)
and denote the resulting list by \(P_i\). Choose \(B_i\) beyond
the bound in (3) so that each element of \(E(P_i)\) occurs
at least \(q^{i+1}\) times as the column at a selected index
of \(B_i\), using the whole earlier part of \(B_i\) as the
additional history. This is possible by successively realizing
(2), since (3) holds after every finite initial part already
chosen. Append arbitrarily many spare selected indices, then
pad further so that \(|B_i|\equiv1\bmod p_0^i\). Use only raw
slots having precision at least \(i\) at the relevant levels.
The designated occurrences are unchanged by this padding. The
number of spare positions can be any prescribed finite function
of \(i,d,|P_i|\) and the primes through \(i\).

The next list \(P_{i+1}\) includes the histories of \(P_i\)
both with and without \(B_i\), followed by the next baseline
selection. Projecting \(E(P_{i+1})\) to either of these two
sublists gives exactly \(E(P_i)\). Indeed projection of a
tail-attainable finite list is the whole tail-attainable list
on the indicated coordinates by the finite pigeonhole principle.
Apply (3) to the relevant common selection. All future
selections are beyond its bound.

## 3. A functional for the low choices

At stage \(i\) form the vector space \(V_i\) of functions on
\(E(P_i)\) spanned by the constant \(1\) and its coordinate
functions \(e_\sigma\), \(\sigma\in P_i\), referring to (2).
Pullback by each projection in the preceding paragraph gives a
linear injection \(V_i\to V_{i+1}\). Use the skipping injections
to identify \(V_i\) with subspaces of one countable union \(V\).
Using \(B_i\) gives a partial linear injection \(T_i\) on \(V\)
with domain \(V_i\). Both maps preserve \(1\). Every fixed
vector belongs to the domain of all sufficiently late finite
products.

Apply Lemma 2 of the [linear block note](cross-prime-dec14.md)
at \(p=p_0\), which is distinct from \(q\). Use its version
with successive unions of \(1\bmod p_0^n\) blocks at step \(n\).
For clarity, the proof of that version replaces the finite
count coordinate in the compact semigroup by \(\mathbf Z_{p_0}\),
using the total number of underlying blocks in each union.
At every refinement take the \(n\)-th new union to have total
count \(1\bmod p_0^n\), far enough out that the previous counts
are also one to this precision. The tail closure projects onto
\(\mathbf Z_{p_0}\), since single late blocks approach one
and the projection is a closed semigroup. In the compact group
at a minimal idempotent choose a lift of one and take powers
congruent to one modulo increasing powers of \(p_0\), divisible
by the prime-to-\(p_0\) parts of successive finite orbit lengths.
The limit projects to one and has \(p_0\)-power orbit lengths.
The subspace enlargement, diagonal refinements and final
finite graph tests therefore work unchanged. In particular at
a countable limit choose the \(n\)-th diagonal block far enough
out to have the displayed precision.

We obtain a functional \(\ell:V\to\mathbb F_q\), \(\ell(1)=1\),
and successive finite nonempty sets \(J_n\) of block indices,
\(\min J_n\ge n,\ |J_n|\equiv1\bmod p_0^n\). In the test at
step \(n\) include the coordinate functions for every history
from the earlier chosen unions, skipping all unused blocks.
There are only finitely many. The lemma gives
\(\ell(T_{J_n}v)=\ell(v)\) on this test. By induction, all
histories so obtained, including the skipped choices, have the
same value \(\ell(e_\sigma)=\lambda\), the value on the initial
history. Here \(T_{J_n}\) denotes the product in chronological
order. Fixed intervening selections are already part of the
identifications defining \(V\).

## 4. Realizing the high alternatives

For the next forcing slot at stage \(n\) use every raw index
in the blocks \(B_i\), \(i\in J_n\), when the slot is selected.
The resulting low count is \(1\bmod p_0^n\). Let \(i=\min J_n\).
If \(n\ge j\), the vector
\[
                    (1,(\ell(e_\sigma))_{\sigma\in P_i})
\]
belongs to the linear span of \(E(P_i)\). This is the elementary
duality between the linear relations on a finite list of
functions and the span of its evaluation vectors. Write this
vector as a sum of the columns of \(E(P_i)\) with multiplicities
in \(\{0,\ldots,q-1\}\). The total multiplicity is one modulo
\(q\). By adding a multiple of \(q\) to one multiplicity make
the total one modulo \(q^n\). There are enough designated
occurrences in \(B_i\). On precisely these raw slots copy the
new bit \(j\) to the old bit \(j\), with all other old bits zero.
For each actual earlier history the change in \(c\) is now
\(\lambda\), while the change in \(j\)-count is \(1\bmod q^n\).

Use disjoint spare positions for each remaining tag \(l\le n\),
\(l\ne j\). At a spare position record the vector of changes in
\(c\) for all histories under consideration when just old bit
\(l\) is changed, together with the change in \(j\)-count
modulo \(q\). The latter is included because an earlier tag
can change the \(j\)-output. If \(l>d\), the cocycle change is
zero. There are at most \(q^{|P_i|+1}\) vectors. From equal
vectors choose a number of positions divisible by \(q\) and
congruent to one modulo \(p_l^n\), possible since \(p_l\ne q\).
For example \(q^{|P_i|+1}q p_l^i\) spare positions reserved
for \(l\) suffice. Copy the input bit \(l\) to these positions
and put all other bits there equal to zero. This gives zero
total change in both recorded quantities. Use all-zero tags
elsewhere. At stages \(n<j\) only this spare-position procedure
is needed. Slot precision at all parent positions can always
be required to include \(d\) as well as \(i\).

Each raw index receives at most one varying input bit and it is
copied to the old bit with the same index. Thus the substitutions
preserve prefixes, and the sibling change at level \(l\) is
one modulo \(p_l^n\) regardless of the earlier prefix. This
constructs an actual stronger condition. By Section 1, on its
finite comparisons with the low selection held fixed the value
of \(c-\lambda d_j\) is always zero.

If \(q\) is absent from \(p_1,\ldots,p_d\), dispense with
Sections 2 and 3. At stage \(n\) use a sufficiently long
common low selection of length one modulo \(p_0^n\), and the
spare-position procedure on every \(l\le\min(d,n)\), recording
only \(c\). Copy any bit \(l>d\) to just one spare raw slot,
since its effect on \(c\) vanishes. This works even when
\(q=p_0\). All comparisons on the resulting chart are zero.

## 5. The definable primitive

For a generic containing this refinement, take the constructibly
coded compact chart of its outputs projected to the first
\(d+1\) coordinates. The fiber at \(x\), intersected with
\(D\), is nonempty and definable. Any two of its points are
realized by changing only finitely many projected selections
of the actual generic, since the integer supports are disjoint.
Their low selections are identical by the nonempty low outputs.
The preceding comparisons therefore give zero for the residual
cocycle \(c'\) on this whole fiber. Put \(b(y)=c'(y,z)\) for
any \(z\) in the fiber. This is independent of \(z\), hence
definable from the allowed parameters since the chart code
is constructible. Density gives (1).

A definable primitive for \(d_j\bmod p_j\) is impossible.
Decide its value on the generic tuple and switch the \(j\)-th
bit of a single sufficiently late selected slot. The two cones
preserve \(\mathcal C,x\), while the signed difference is one.
This proves uniqueness. Finally any other member of \(C_0\)
is a fixed finite change of \(X_0\), giving the same class of
definable objects. \(\square\)

The [finite-group version](paired-finite-groups-dec14.md)
gives the corresponding nonabelian statement with one extra
low parameter. Several named low rows require further analysis.
The small definable cover in Section 8 of the paired-prime note
still prevents a lower bound at \(U_3\).
