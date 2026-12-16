# Common coding at countable limits of collapse products

Research note, 14 December 2026

At a countable elementary submodel one may need a single
external real available in the local coding levels of
countably many independent copies. The real can include
an enumeration of a collapsed structure which has no
preferred wellorder in the original ground. The following
device does not require the given ladder to guess a club,
or the real to belong to the elementary submodel.

## 1. The elementary submodel calculation

Let \(\nu=\omega_1\) be regular in the ground under
consideration. Let \(P\) be a forcing with raw columns
indexed by \(I\). A condition \(p\) specifies a countable
partial function \(c_p:I\times\nu\to2\), extended by
strengthening the condition. Suppose:

* Every finite assignment compatible with \(c_p\)
  may be appended to \(p\).
* The height of a condition bounds all the ordinals
  in the second coordinates of its raw column data
  and is less than \(\nu\).
* The indicated descending sequences of length \(\omega\)
  have lower bounds preserving their unions.

For instance, include a factor
\(\operatorname{Fn}(\nu,2,{<}\nu)\) at each coordinate
of a countable-support product of countably closed
collapse forcings. The first bullet refers only to
the raw factor. The proof also works for dense sets
of a larger forcing whose refinements have these
properties on the raw factor.

Take a countable elementary substructure \(N\) of a
sufficiently large structure containing the data and
the required parameters. Put \(\delta=N\cap\nu\),
and fix **any** strictly increasing cofinal ladder
\((\delta_k:k<\omega)\) in \(\delta\). Take \(p_0\in P\cap N\).

**Lemma.** For every prescribed real \(r\in2^\omega\)
there is a descending sequence of conditions in \(N\)
beginning with \(p_0\) and meeting all dense sets of \(P\)
in \(N\), whose union on the raw columns satisfies
\[
               c(i,\delta_k)=r(k)
             \quad\text{for all sufficiently large }k
                         \quad(i\in I\cap N).
                                                               \tag{1}
\]
The cutoffs may depend on \(i\).

**Proof.** Enumerate the dense sets in \(N\) and exhaust
\(I\cap N\) by increasing finite sets. At one step let
\(p\in P\cap N\) be current, let \(D\in N\) be the next
dense set, and let \(F\subseteq I\cap N\) be the current
finite set of active columns. Then \(F\in N\).

For \(\alpha<\nu\) define \(f(\alpha)\) to be the
supremum, over all finite assignments on \(F\times\alpha\)
compatible with \(c_p\), of the least possible height
plus one of an extension in \(D\) meeting the assignment.
Each least height exists by the first bullet and density.
There are only countably many assignments, so
\(f(\alpha)<\nu\). The definition uses parameters of
\(N\), hence \(f\in N\).

Choose a limit \(\gamma<\delta\) above the height of \(p\)
and the next prescribed ladder bound such that
\(f[\gamma]\subseteq\gamma\). This is possible by
elementarity, since all ordinals of \(\delta\) are in
\(N\) and the closure points are unbounded in \(\nu\).
Prescribe \(r(k)\) on those \((i,\delta_k)\), \(i\in F\),
\(\delta_k<\gamma\), not already decided by \(p\).
There are finitely many such positions. This particular
finite assignment belongs to \(N\) and is contained
in \(F\times\alpha\) for some \(\alpha<\gamma\).
By the choice of \(\gamma\), an extension in \(D\) meeting
it has height less than \(\gamma\). Choose such an
extension in \(N\), using elementarity.

No later ladder position has been touched by this step.
Consequently a column is correct at every ladder position
beyond the height of the condition at its activation.
The successive ladder bounds are cofinal in \(\delta\).
This proves (1). \(\square\)

If the forcing has the indicated closure, a lower bound
of the sequence is an \(N\)-master condition with (1).
The recursion also admits a fixed choice procedure from
the collapsed structure, a supplied enumeration of it,
the dense-set schedule, \(r\) and the ladder. Take the
first suitable condition under the enumeration at each
step. The fact that \(r\) itself may code that enumeration
causes no circularity. Choose \(r\) before the construction
starts. Only finitely many of its digits appear in any
one assignment in \(N\).

## 2. Application to coding levels

Suppose \(\nu=\omega_1^L\) and use the first constructible
ladder at \(\delta\). In the \(i\)-th copy let \(A_i\subseteq\nu\)
record, among other things, the bits of its raw column by
a fixed constructible pairing closed below \(\delta\).
Suppose \(B_i=L_{\mu_i}[A_i\cap\delta]\) is a transitive
model of sufficient set theory containing this ladder.
For \(i\in I\cap N\), that model can read the sequence
of actual raw bits on the ladder. Hence it contains
\(r\), since the sequence differs from \(r\) only
finitely and every finite change is available there.
The finite exceptional sets need not be definable in
the same way for different \(i\). Membership of the
same prescribed real in all the models suffices.

For example, \(r\) may give a real code of the whole
countable collapsed structure, an enumeration of all its
relevant names and conditions, and any fixed finite or
countable list of additional external parameters chosen
before the run. Each \(B_i\) then contains the corresponding
objects whenever its theory suffices for the wellfounded
collapse. The same deterministic construction of the
master sequence can be reproduced in each \(B_i\).

This is a statement about local membership at the limit
of a fusion. There is no uniform global decoding of the
chosen payload from a single generic copy. The proof does
not assign an actual index sequence to the anonymous
members of the row.
