# Bounded terminal names in the mixed Cohen quotient problem

17 October 2026. Investigation of the exact question for
\(B=\operatorname{RO}(P_{\omega_1}*\mathbb H_{\rm full})\).

This note proves a restriction on any counterexample. It does not prove the
universal Knaster quotient assertion, and it does not give a counterexample.
The comparison, its sigma-linked strengthening, and the fresh-coordinate projection lemma received independent review within this research session. See `audit_bounded_terminal_names.md`. No formal verification is claimed.

## Statement

Put \(I=\operatorname{RO}(P_{\omega_1})\). Fix a complete single-Cohen
subalgebra \(C\lessdot B\). Choose a countable \(\delta<\omega_1\) such that

\[
C\lessdot T_\delta
=\operatorname{RO}(P_\delta*\mathbb H^{V^{P_\delta}}_{\rm terminal})
\lessdot B.
\]

Such a delta exists by the countable hereditary support capture already proved
in the earlier analysis. For \(\delta\leq\eta<\omega_1\), write
\(A_\eta=\operatorname{RO}(P_\eta)\) and define \(T_\eta\) in the same way.

A normalized terminal condition has the form

\[
q=(p,s,\dot f),\qquad p\in I^+,
\quad s\in\omega^{<\omega},
\quad I\Vdash\dot f\in\omega^\omega.
\]

Let \(U_\eta\subseteq B^+\) be the set of Boolean values represented by
such triples with \(\dot f\) an \(A_\eta\)-name. Membership means that at
least one such representation exists. We identify different triples with the
same positive Boolean value in this definition. The earlier condition \(p\)
is unrestricted; its support need not be bounded by eta. Use total names for
functions, extending a name arbitrarily away from the Boolean condition on
which it was originally given.
For a Cohen generic filter \(G_C\), let

\[
U_\eta[G_C]
=\{q\in U_\eta:\pi_C^B(q)\in G_C\}.
\]

**Theorem.** In \(V[G_C]\), \(U_\eta[G_C]\) has a countable cover by
sets linked in \(B/G_C\). In particular, every uncountable subset has an
uncountable subfamily pairwise compatible in \(B/G_C\).

The theorem restricts the terminal bound names, not the arbitrary preterminal
conditions. It therefore covers more than the old countable envelope
\(T_\eta/G_C\).

## The comparison forcing

Let

\[
S_\eta=I*_{A_\eta}T_\eta
\]

be the canonical regular amalgam over the displayed common complete
subalgebra. In an \(A_\eta\)-extension it is the product

\[
(I/G_{A_\eta})\times\mathbb H^{V[G_{A_\eta}]}.
\tag{1}
\]

The first factor is the remaining full Hechler iteration and is Knaster.
The second factor is the fixed full Hechler forcing of that model. Thus the
product is ccc and both side embeddings are complete. Reordering this product
also gives

\[
S_\eta\simeq
T_\eta*\check{(I/G_{A_\eta})},
\tag{2}
\]

where the check in (2) is relative to \(V[G_{A_\eta}]\). It denotes the fixed
old tail, not a tail recomputed after the terminal Hechler extension.

The natural dense presentation of \(S_\eta\) consists of the triples just
used to define \(U_\eta\). Map each triple to the Boolean value of the
identically written condition of \(B\). Call this map \(j_\eta\). Its
image is \(U_\eta\).

This map preserves order and incompatibility. To check the nontrivial part,
take \((p,s,\dot f)\) and \((q,t,\dot g)\). If their stems are incomparable,
they are incompatible in both posets. If \(s\subseteq t\), compatibility in
either poset is equivalent to the existence of a positive
\(r\leq p,q\) in \(I\) such that

\[
r\Vdash
\forall n\in[|s|,|t|)\quad \dot f(n)\leq t(n).
\tag{3}
\]

When (3) holds, intersect \(p\wedge q\) with the Boolean value of its
displayed finite inequalities. Together with stem \(t\) and bound
\(\max\{\dot f,\dot g\}\), this is the greatest lower bound in both dense
presentations. That maximum is still an \(A_\eta\)-name, so the witness
belongs to the source presentation as well. The reverse stem inclusion is
symmetric. In particular, the map also preserves these exact finite meets.

No regular embedding of the whole completion \(S_\eta\) into \(B\) is
claimed. In general that would contradict the known old-Hechler regularity
obstruction for unbounded extensions.

## Exact old-envelope projections

The map preserves upper projections to the whole old envelope:

\[
\pi_{T_\eta}^{S_\eta}(u)
=\pi_{T_\eta}^{B}(j_\eta u)
\qquad(u\text{ in the dense presentation}).
\tag{4}
\]

Here both copies of \(T_\eta\) are identified by their prescribed complete
embeddings. To verify (4), fix \(t\in T_\eta\). Choose a maximal antichain
of dense \(T_\eta\)-conditions below \(t\). Since \(T_\eta\) embeds
completely into both algebras, \(u\) meets \(t\) exactly when it meets one
member of this antichain. The calculation (3) gives the same answer for every
member in the two ambient forcings. Thus the projections have identical
compatibility with every element of \(T_\eta\), which proves equality.

One can also read (4) explicitly. For \(u=(p,s,\dot f)\), its common
projection is the \(T_\eta\)-condition

\[
\bigl(\pi_{A_\eta}^{I}(p),s,\dot f\bigr).
\tag{5}
\]

Indeed, after the shared base, (1) is a product. Formula (5) is its projection
onto the Hechler side; alternatively the finite test (3) verifies it directly.

Since \(C\lessdot T_\eta\), projection composition gives

\[
\pi_C^{S_\eta}(u)=\pi_C^B(j_\eta u).
\tag{6}
\]

Consequently the comparison map restricts to an order and incompatibility
preserving map on the surviving dense quotient conditions over \(G_C\).
For this quotient assertion, use the exact finite meets just computed and
apply (6) to the meet; original incompatibility preservation alone would not
suffice.
Its image is precisely \(U_\eta[G_C]\).

## Sigma-linkedness of the source quotient

The countable iteration \(P_\eta*\mathbb H\) is sweet. The Cohen quotient
theorem therefore gives

\[
C\Vdash T_\eta/G_C\text{ is sigma-linked}.
\tag{7}
\]

The external input for (7) is Roslanowski and Shelah, *How much sweetness is
there in the universe?*, Theorem 3.7 and Lemma 0.3:
<https://shelah.logic.at/files/95398/856.pdf>.

In \(V[G_{A_\eta}]\), the fixed poset \(I/G_{A_\eta}\) is
sigma-centered. To see this, decide each condition's finitely many Hechler
stems. Choose countably many total stem assignments realizing every finite
pattern on the omega_1 coordinates, using distinct binary reals for the
coordinates. Conditions agreeing with one assignment are centered by taking
maximum bounds at shared coordinates. The full argument is also written in
`work/stem_centered_mixed_investigation.md`.

This fixed centered cover remains a centered cover after forcing the Hechler
factor in (2): its underlying poset, cover, and finite common extensions are
unchanged. This statement concerns the fixed tail, not the recomputed
quotient of B by \(T_\eta\).

Factoring (2) over C yields a sigma-linked forcing followed by a name for a
sigma-centered forcing. Their two-step iteration is sigma-linked. For an
explicit cover, strengthen a two-step condition until its first component
decides a linked-cover label of the second component. Label the strengthened
condition by that integer and by the linked-cover label of its first
component. Any two conditions with the same pair of labels have a common
first-component strengthening, which forces their second components
compatible. Thus

\[
C\Vdash S_\eta/G_C\text{ is sigma-linked}.
\tag{8}
\]

Equations (6) and (8) prove the theorem. Pull the source's countable linked
cover back to the surviving dense presentation and map that cover to its
image. Source common extensions map to common extensions that still survive
over \(G_C\), by (6). Thus compatibility is obtained in the actual target
quotient, not merely in the unquotiented algebra. This strengthening from
Knaster to sigma-linked was independently noted by the persistence-audit
agent.

## A necessary form of any failure

Every Boolean value represented by a normalized condition of \(B\) belongs
to some \(U_\eta\), with
\(\delta\leq\eta<\omega_1\), because the terminal bound name has countable
hereditary support in the preterminal iteration. Therefore these sets form an
increasing cover of the normalized quotient conditions.

Suppose \(B/G_C\) is not Knaster, and choose an uncountable family with no
uncountable linked subfamily. Strengthen its members to normalized conditions
that remain in the quotient. If one normalized condition occurred uncountably
often, the original family would already have an uncountable linked subfamily.
We can therefore retain an uncountable family of distinct normalized
conditions with the same failure.

For every \(\eta<\omega_1\), only countably many members of this refined
family can belong to \(U_\eta[G_C]\). Otherwise the theorem supplies the
forbidden linked subfamily. For every Boolean condition in this increasing
cover, define

\[
\rho(u)=\min\{\eta\geq\delta:u\in U_\eta\}.
\tag{9}
\]

This minimizes over all normalized representations of the same Boolean
condition. It is intrinsic to that condition and to the fixed sequence of
canonical subalgebras, not to an arbitrary choice of a high-support name.
The ranks of the refined counterexample family are unbounded in
\(\omega_1\), and every bounded initial segment of the ranks contains only
countably many family members. A subfamily of size \(\omega_1\) can be
selected with strictly increasing ranks. If one instead fixes a particular
triple \((p,s,\dot f)\), its least name-support stage can be larger than
\(\rho(u)\); that syntactic quantity is not asserted intrinsic.

Thus a counterexample cannot be caused solely by unbounded supports of the
preterminal conditions while the terminal bounds stay in one bounded model.
It must use terminal bound names from cofinally many early stages.

This does not settle the question. An increasing union of \(\omega_1\)
Knaster suborders need not be Knaster. The maps \(S_\eta\to B\) above are
not asserted regular, and their images need not give the forced Knaster
successor quotients required by a finite-support preservation argument.

## Refinement to one fresh canonical bound

The following strengthens the available normal form. The root agent proposed
this refinement; the proof below checks its projection onto the entire old
envelope.

**Lemma.** Suppose \(q=(p,s,\dot f)\) is a normalized condition in
\(T_\eta\), with \(\delta\leq\eta<\omega_1\). Let \(d_\eta\) be
the canonical Hechler real at the fresh preterminal coordinate \(\eta\).
Let \(p'\in P_{\eta+1}\) be \(p\) followed at coordinate eta by
the condition \((\varnothing,\dot f)\), and put

\[
q'=(p',s,d_\eta).
\tag{10}
\]

Then \(q'\leq q\) in \(B\), and

\[
\pi_{T_\eta}^{B}(q')=q,
\qquad
\pi_C^B(q')=\pi_C^B(q).
\tag{11}
\]

Here \(p\) may first be represented by a dense forcing condition; more
generally the same definition works over a positive Boolean coefficient of
\(A_\eta\).

**Proof.** The empty-stem condition at eta forces
\(d_\eta(n)\geq\dot f(n)\) for every n. Thus (10) strengthens q.
It suffices to show that every dense \(t=(a,u,\dot g)\in T_\eta\)
compatible with q remains compatible with q'.

The stems s and u are comparable. If \(s\subseteq u\), their
compatibility gives a positive \(r\leq p,a\) in \(P_\eta\) forcing

\[
\dot f(k)\leq u(k)
\quad (|s|\leq k<|u|).
\tag{12}
\]

Strengthen r to decide the finitely many values \(\dot f(k)\) for
\(k<|u|\). Extend the eta-coordinate stem from empty to length \(|u|\).
For \(|s|\leq k<|u|\), choose its entry in
\([\dot f(k),u(k)]\), which is nonempty by (12). At the other positions
choose any entry at least \(\dot f(k)\). This is a legal extension of the
eta condition. It forces the exact finite inequalities needed to make the
terminal condition with stem s and bound \(d_\eta\) compatible with t.
Use terminal stem u and maximum terminal bound to obtain a common extension.

If \(u\subseteq s\), compatibility of q with t is witnessed by an
earlier strengthening forcing \(\dot g(k)\leq s(k)\) for
\(|u|\leq k<|s|\). These inequalities do not involve \(d_\eta\).
Combine that strengthening with the unchanged eta condition and take the
maximum terminal bound. Again a common extension exists.

Thus every old-envelope condition meeting q also meets q'. Since
\(q'\leq q\), this proves the first equality in (11). The second follows
by projection composition, because \(C\lessdot T_\eta\). \(\square\)

Every prescribed eta beyond the hereditary support of q and the fixed Cohen
name can be used. In particular, a condition that survives in \(B/G_C\)
has such a surviving refinement with terminal bound exactly one canonical
earlier Hechler real. This is stronger than merely noting that the collection
of these refinements is dense in the unquotiented forcing.

Starting with a family of size \(\omega_1\) with no uncountable linked
subfamily, normalize it and recursively choose strictly increasing fresh
eta's for its members. Equation (11) keeps each refined condition in the
quotient. The refined family still has no uncountable linked subfamily,
because it refines the original one. Its eta-coordinate stem is empty, its
eta-coordinate bound is the previous terminal bound, and its terminal bound
is now the simple canonical name \(d_\eta\).

The original dependence has moved into the bound at the new preterminal
coordinate; it has not disappeared. These syntactically fresh eta's need not
be intrinsic minimal ranks in (9). Thus this normalization and the intrinsic
rank obstruction are separate assertions. A conclusion about compatibility
of the whole refined family still requires a new argument.

## Abstract absorption

The proposed shortcut through an abstract isomorphism of the long successor with its preterminal algebra is ruled out under CH. The club-interleaving proof is recorded separately in `no_hechler_absorption_2026-10-17.md`. It uses the earlier terminal-gap theorem and does not settle any single-Cohen quotient.

