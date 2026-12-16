# Finite cocycles on a paired-prime tower

Research note, 14 December 2026

We give the finite-group version of
[the additive calculation](paired-cohomology-dec14.md).
The algebraic input is the flagged version of the
[profinite block lemma](profinite-block-dec14.md). Its application
requires simultaneous realization on every earlier low history.
We verify this, including the conjugations in the conclusion of
that lemma.

Use \(W,\mathcal C,(p_i)\) from the
[paired-prime construction](paired-prime-tower-dec14.md).
Fix \(x\in C_0\). Definable means definable in \(W\) from
\(\mathcal C,x\) and ordinals. Let \(K\) be a finite group
on a specified finite set of integers. Put
\[
                   D=C_1\times\cdots\times C_d,\qquad
       d_l(y,z)=|y_l\setminus z_l|-|z_l\setminus y_l|.
\]

**Theorem.** Every definable \(K\)-valued cocycle \(c\) on
\(D^2\), in the convention \(c(y,z)c(z,t)=c(y,t)\), has the
form
\[
          c(y,z)=b(y)\left(\prod_{l=1}^d h_l^{d_l(y,z)}\right)
                                                        b(z)^{-1}, \tag{1}
\]
where \(b:D\to K\) is definable and the \(h_l\) are pairwise
commuting elements of \(p_l\)-power orders.

We assume \(d\ge1\). It suffices to work with the actual generic
\(x=X_0\), since changing finitely many bits does not change
definability. Choose \(m\ge d+1\) so that \(p_l^m\) is divisible
by every \(p_l\)-power order in \(K\), for each \(l\le d\).
All charts below are allowed the offset \(m\) of Section 2
of the paired-prime construction.

## 1. Comparing high words on common low histories

Work below a condition forcing the given definition to be a
cocycle. As in Section 1 of the additive note, freeze an initial
segment if necessary and fuse all comparisons between finite
assignments with the same selected indices, on a common future
tail. A decision persists under appending any common later
assignment. Call the resulting slots raw slots. A low history
\(\sigma\) records the finite set of selected raw indices.

For tags \(a\) on \(\sigma\), let \(r_\sigma(a)\in K\) be
the comparison of this assignment with the all-zero tags on
the same support, in this order. Default all unused tag bits
to zero. The comparison of two assignments on \(\sigma\) is
\(r_\sigma(a)r_\sigma(b)^{-1}\). For a subsequent finite support
\(w\) and tags \(u\) there define
\[
                   R_{\sigma,w}(u)=r_{\sigma\cup w}(0,u).
\]
By inserting the assignment with zero earlier tags and common
later tags in the cocycle law we obtain
\[
                 r_{\sigma\cup w}(a,u)=r_\sigma(a)R_{\sigma,w}(u).
                                                               \tag{2}
\]
In particular for consecutive supports \(w,v\),
\[
      R_{\sigma,w\cup v}(u,t)
                      = R_{\sigma,w}(u)R_{\sigma\cup w,v}(t).
                                                               \tag{3}
\]
The first factor in (3) is the identity for zero tags, though
the low history for the next factor still changes.

Put \(A=\prod_{l=1}^d\mathbf Z_{p_l}\) and
\(A_i=\prod_{l=1}^d\mathbb Z/p_l^{m+i}\). For \(w,u\) as
above, record also \(\Delta_i(w,u)\in A_i\), the vector of
changes in the cardinalities of the first \(d\) high outputs
from the all-zero tags on \(w\), at the indicated precisions.
These coordinates add under concatenation. They are independent
of the earlier history.

## 2. Stabilization

For a finite list \(P\) of low histories let \(E_i(P)\) consist
of the elements of \(K^P\times A_i\) of the form
\[
            \left((R_{\sigma,w}(u))_{\sigma\in P},\Delta_i(w,u)\right)
                                                               \tag{4}
\]
attainable arbitrarily far out on the raw slots. For each
\(1\le l\le d\) define \(J_{l,i}(P)\) by considering **pairs**
of these records on the same raw support \(w\), with the two tag
assignments agreeing through bit \(l-1\) at each index of \(w\).
Use the same tail condition for the pair. Each of the sets is
finite. Beyond a fixed common cutoff, all attainable records
belong to these sets.

As before write \(P+\tau\) for the histories with the common
later selection \(\tau\) appended. For \(\tau\) sufficiently
late,
\[
             E_i(P+\tau)\subseteq E_i(P),\qquad
             J_{l,i}(P+\tau)\subseteq J_{l,i}(P).
\]
Indeed prepend zero tags on \(\tau\) and use (3).
Choose \(\tau\) minimizing the sum of cardinalities beyond
an initial bound and incorporate it with zero tags in the
fixed baseline. For \(P'=P+\tau\), then, the sets for
\(P'+\eta\) equal those for \(P'\) for **every** sufficiently
late further common selection \(\eta\). All subsequent
operations will start beyond that bound.

For the stabilized list \(P'\) the sets \(E_i(P')\) and
\(J_{l,i}(P')\) are groups. To multiply two records, realize
the first arbitrarily late and the second at the updated list,
where it is still available. Equation (3) computes the product.
Nonempty finite subsemigroups of groups are subgroups. The
pair groups contain the full diagonal. Thus
\[
                  D_{l,i}(P')=\{h:(1,h)\in J_{l,i}(P')\}
\]
are descending normal subgroups of \(E_i(P')\), with zero
phase projection below \(l\). They project onto the \(l\)-th
phase group. Indeed change just bit \(l\) of a single late
raw slot from zero to one, with the first tag entirely zero.
Its \(l\)-th change is one to the required precision.
Passing to a repeated finite record proves the assertion.
Finally \(D_{1,i}(P')=E_i(P')\), by comparing every word
with zero tags on the same support.

## 3. Simultaneous realization

Inductively choose successive blocks \(B_i\) of raw indices.
At step \(i\) the list of all previous histories consists of
the choices to skip or use each previous block, together with
the fixed intervening selections. Stabilize at precision \(m+i\)
as in Section 2, giving a list \(P_i\). Abbreviate its groups
by \(E_i,J_{l,i},D_{l,i}\). The list includes one history for
every subset of the previous block positions.

At this step one can realize *any* desired finite ordered list
of demands on disjoint successive pieces of \(B_i\), where each
demand is either an element of \(E_i\) or an element of one of
the \(J_{l,i}\). In fact, use (4) or its pair version once for
each demand. The current list after all previously used pieces
has the same available records by stabilization. Use zero tags
on any piece at which no change is desired. Equation (3) shows
that the prescribed effects multiply in their specified order.
In making \(B_i\), reserve \(2^{d+1}+2\) successive rounds,
in each of which every element of each of the finitely many
sets is realized on its own piece. Thus a demand list of at
most this length can be chosen **after** the block has been
fixed, using one round per demand. Pad by unused positions so
that \(|B_i|\equiv1\bmod p_0^{m+i}\). Throughout use raw slots
of precision at least \(m+i\).

There are two surjections from \(E_{i+1}\) to \(E_i\), namely
restrict to the histories skipping \(B_i\) or to those using
\(B_i\), and reduce the precision. The corresponding restrictions
on \(J_{l,i+1}\) are onto \(J_{l,i}\). Indeed projection of any
finite set of such arbitrarily late records gives exactly the
set of arbitrarily late records on the projected coordinates,
by the finite pigeonhole principle. Now use the stability of
the groups on \(P_i\) under the new common baseline and either
selection. The maps on \(D_{l,i+1}\) are also onto \(D_{l,i}\):
lift the pair \((1,h)\) to a pair \((a,b)\) and multiply on
the left by \((a^{-1},a^{-1})\).

Form \(E=\lim_{\leftarrow}E_i\) along the skipping maps and
\(D_l=\lim_{\leftarrow}D_{l,i}\). These are profinite groups
with \(D_l\) normal in \(E\). They have the indicated phase
projections to \(A\) by compactness. The full group projects
onto \(A\), since the phase factors have distinct primes.
Each \(D_l\) projects onto \(\mathbf Z_{p_l}\). All the
surjections just constructed respect phases at the displayed
precisions.

## 4. Coherent selections

Apply the flagged profinite block lemma to these data and
the low prime \(p_0\). Obtain \(z\in E\) with all phase
coordinates one and its \(p_l\)-primary component \(h_l^*\)
in \(D_l\), for \(1\le l\le d\). Discard any other primary
components, an operation commuting with projections and
conjugation. At each \(n\) prescribe a cutoff \(i_n\ge n\)
after the preceding chosen blocks. The lemma gives a finite
nonempty set \(J_n\) of positions at or beyond \(i_n\), with
\(|J_n|\equiv1\bmod p_0^{m+n}\), and \(u_n\in E_{i_n}\) such
that the image of \(z\) under using precisely \(J_n\), projected
back to \(E_{i_n}\), is
\[
                           u_n^{-1}z_{i_n}u_n.                 \tag{5}
\]
Here \(z_{i_n}\) is the ordinary skipping projection. One may
use the precision \(m+n\) by discarding the first \(m\) output
blocks of the lemma. All unchosen blocks are skipped.

We produce one forcing slot from the union of \(B_i\) for
\(i\in J_n\). Its low cardinality is one modulo \(p_0^{m+n}\).
Write \(h_{l,i_n}^*\) for the projection of \(h_l^*\).
On the histories at cutoff \(i_n\), prescribe for the selected
option with input tag \(t\) the effect
\[
                \left(\prod_{l=1}^d(h_{l,i_n}^*)^{t_l}\right)u_n .
                                                               \tag{6}
\]
To realize it, go to the first used block \(B_i\). Earlier
unused positions are skipped. For each prefix \(s\) of length
\(l\le d\) ending in a one, lift the pair
\((1,h_{l,i_n}^*)\) to \(J_{l,i}\) with first member one,
using the surjections on \(D_l\). On its reserved piece of
\(B_i\) use the second tags exactly for inputs extending \(s\),
and the first tags elsewhere. This is prefix preserving because
the two assignments agree at every bit below \(l\).
Use one more piece to implement a lift of the common \(u_n\).
All remaining raw slots of the selected support receive zero
tags. At most \(2^d\) demands have been made. This realizes
(6) by (3).

For levels \(d<l\le m+n\) copy the input bit to bit \(l\)
on just one raw slot, with all other bits at that level zero.
These further choices leave (6) unchanged, because its records
only use the first \(d\) high outputs. They give the required
sibling difference at every remaining level independently of
the earlier prefix. At \(l\le d\) the sibling difference is
one modulo \(p_l^{m+n}\) by (6), since the phase of \(h_l^*\)
is one at \(l\) and zero elsewhere. This verifies the slot
requirements and gives an actual stronger condition.

## 5. The gauge calculation

For a history \(\sigma\) let \(z(\sigma)\in K\) and
\(h_l^*(\sigma)\in K\) be the corresponding coordinates of
the inverse-limit elements. These are unchanged under future
skips, including the intervening baseline selections with zero
tags. For a selected slot write \(u(\sigma)\in K\) for the
corresponding entry of \(u_n\). Equation (5) gives
\[
             h_l^*(\sigma+w)=u(\sigma)^{-1}
                                    h_l^*(\sigma)u(\sigma)
\]
on appending its low support \(w\), since primary components
commute with conjugation. Put \(h_l=h_l^*(\sigma_0)\) for the
initial history \(\sigma_0\). For a finite prefix of the new
slots let \(P_\sigma\) be the product of the successive gauges
\(u(\sigma')\) at its selected positions, in chronological
order with their respective preceding histories. It depends
only on the low choices. We have
\[
                    h_l^*(\sigma)=P_\sigma^{-1}h_lP_\sigma .
\]
Equation (2) and (6) now show that the total displacement
relative to the raw all-zero high tags on this support is
\[
                   \left(\prod_{l=1}^d h_l^{N_l}\right)P_\sigma ,
\]
where \(N_l\) counts the selected new slots with bit \(l\)
equal to one. The \(h_l\) commute. On comparing two choices
with the same low support the right gauges cancel. The
difference of the \(N_l\)'s agrees with the signed difference
of \(l\)-counts modulo the order of \(h_l\), by the phase
coordinates in (6) and the lower bound \(m\) on precision.

In the actual generic take the fiber at \(x\) of the compact
chart on the first \(d+1\) coordinates, intersected with \(D\).
This nonempty set is definable by the ground chart code.
As in the additive note, any two members are obtained by
finitely many changes of the projected choices on this chart
and have identical low selections. On the fiber, therefore,
\(c(y,z)=H(y,z)=\prod_l h_l^{d_l(y,z)}\). For arbitrary
\(y\in D\) put
\[
                        b(y)=c(y,t)H(t,y)
\]
with \(t\) any member of the fiber. The value is independent
of \(t\) by the two cocycle identities. This gives (1).
The refinements were dense, which proves the assertion. \(\square\)

**Corollary.** Every finite definable set has cyclic group
of permutations preserving all definable relations of finite
arity. All prime factors of its order occur among
\(p_1,p_2,\ldots\).

**Proof.** For a nonempty such set \(F\) of size \(r\), choose
a definable map \(f:D\to\operatorname{Enum}(F)\) for a large
enough \(d\), as in Section 5 of the paired-prime construction.
The enumeration \(f(y)\) is a bijection from \(r\) to \(F\).
Use (1) for \(c(y,z)=f(y)^{-1}f(z)\) and replace the enumeration
by \(g(y)=f(y)b(y)\). Then \(g(y)^{-1}g(z)\) always belongs
to the cyclic group generated by the commuting \(h_l\), whose
orders are pairwise coprime. The image of \(g\) is a definable
relation of arity \(r\). Fix any \(y\). Each permutation
preserving all the relations sends \(g(y)\) to some \(g(z)\),
so conjugating the permutation by \(g(y)\) puts it in this
cyclic group. The empty case is immediate. \(\square\)

This concerns a single extra low representative. It neither
rules out new finite ambiguities over more parameters nor removes
the small-cover obstruction to a lower bound at \(U_3\).
