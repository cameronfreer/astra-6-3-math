# Finite powers of the old-terminal Hechler quotient

17 October 2026. This note reconstructs the retained finite-power assertion from explicit conditions. Independent review is recorded in `audit_terminal_finite_power_proof.md`. No formal verification or publication priority is claimed.

## Statement and conventions

Work in W, a model of ZFC. Let R be a forcing with a largest condition, let m be a positive integer, and suppose the ordinary full product R^m is ccc. Put

\[
 A=\operatorname{RO}(\mathbb H^W),\qquad
 B=\operatorname{RO}(R*\mathbb H^{W[R]}),\qquad
 E_m=\operatorname{RO}(R^m*\mathbb H^{W[R^m]}).
\]

Use the canonical old-terminal complete embeddings of A into B and E_m. The established old/full Hechler completeness theorem is the only special Hechler embedding input used here. Since R^m is ccc, so are R, B, and E_m. Write pi_A for each Boolean projection to this specified A.

**Theorem.** A forces that the m-fold product of Q=B/G_A is ccc. Consequently, if R has ccc finite powers, then A forces that Q has ccc finite powers.

Ordinary Hechler conditions are pairs (s,f), with s a finite sequence of natural numbers and f a real. A stronger condition extends s, increases f pointwise, and gives every new stem entry a value at least the old bound there. No inequality between f and the already fixed stem is required.

A dense set of R*H conditions has the form

\[
 q=(r,s,\dot f),
\]

where s is an actual finite sequence and dot f is an R-name forced by the largest condition to be a real. Any name initially defined only below r can be made total by assigning zero outside r. For the product R^m, dot f_i denotes the lift of an R-name to its i-th coordinate. All quotient posets below use surviving ground conditions and their original forcing order. Their separative completions are the indicated Boolean quotients.

## A finite compatibility test

Let q=(r,s,dot f) and let h=(t,g) be an old Hechler condition with t extending s. Then

\[
 q\text{ is compatible with }h
 \quad\Longleftrightarrow\quad
 \exists r'\le r\quad
 r'\Vdash_R
 \forall k\in[|s|,|t|)\ \dot f(k)\le t(k).       \tag{1}
\]

For the forward direction, take a common extension and read its preterminal condition. Its stem extends t, so its first new entries beyond s are the entries of t and satisfy the old q-bound. For the reverse direction,

\[
 (r',t,\max(\dot f,g))
\]

is a common extension. There is no condition on values of either bound below t.

The same argument applies to R^m. For the finite arithmetic comparisons of i-th-coordinate names used here,

\[
 (r_j)_{j<m}\Vdash_{R^m}\varphi(\dot f_i)
 \quad\Longleftrightarrow\quad
 r_i\Vdash_R\varphi(\dot f),                    \tag{2}
\]

provided all r_j are positive. These comparisons are absolute between the coordinate extension and the full product extension. The reverse implication is the coordinate embedding. For the forward implication, a contrary extension of r_i could be combined with the other coordinates to contradict the product assertion. No such equivalence is asserted for formulas quantifying over all reals of the larger extension.

In particular, the coordinate map

\[
 j_i(r,s,\dot f)=((1,\ldots,r,\ldots,1),s,\dot f_i)
\]

has exact old-terminal projection

\[
 \pi_A^{E_m}(j_i(q))=\pi_A^B(q).               \tag{3}
\]

Indeed it has exactly the same compatibility with every old h by (1), after refining the old test to a stem extending s whenever it is compatible with the cylinder determined by s. This proof of (3) does not require a regularity assertion about the larger comparison map constructed below.

## The exact projection identity

Suppose

\[
 q_i=(r_i,s,\dot f_i^\circ)\quad(i<m)
\]

are normalized conditions of B with one common terminal stem s. In E_m form

\[
 e(\bar q)=
 \left((r_i)_{i<m},s,\max_{i<m}\dot f_i\right), \tag{4}
\]

where dot f_i is the coordinate lift of dot f_i^circ. Then

\[
 \pi_A^{E_m}(e(\bar q))
   =\bigwedge_{i<m}\pi_A^B(q_i).                \tag{5}
\]

For one inequality, e(bar q) strengthens every j_i(q_i), so (3) gives

\[
 \pi_A(e(\bar q))\le\bigwedge_i\pi_A(q_i).
\]

For the other, let a be any positive element of A below the right side. Choose an old Hechler condition h below a. The right side is below the cylinder determined by s, so h can be strengthened to have stem t extending s. This h is compatible with each q_i. By (1), for every i there is r_i'<=r_i forcing all finite inequalities dot f_i^circ(k)<=t(k) for |s|<=k<|t|. These choices are independent in R^m. Therefore

\[
 \left((r_i')_{i<m},t,
       \max\left(g,\max_{i<m}\dot f_i\right)\right)
\]

is a common extension of h and e(bar q). Thus every positive old a below the right side meets pi_A(e(bar q)), proving (5). This argument tests a below the joint meet, not merely a test separately compatible with each projection.

## A dense common-stem domain after fixing the terminal generic

Now work in W[G_A], and let b be the old Hechler generic real. A ground q survives in Q exactly when pi_A(q) belongs to G_A. If q=(r,s,dot f) survives, then s is an initial segment of b, since pi_A(q) is below the cylinder [s].

Given a tuple (q_i) in Q^m, the finitely many stems s_i are therefore compatible. Let t be their longest member. For each i, define in W the family

\[
 \mathcal D_i(t)=
 \{(r',t,\dot f_i):r'\le r_i,
    \ r'\Vdash \dot f_i(k)\le t(k)
       \text{ for }|s_i|\le k<|t|\}.
\]

Its Boolean join in B is q_i meet [t]. To see density, take a normalized literal common extension of q_i and [t]. If its stem v is longer than t, its preterminal condition already forces the required inequalities along t. The member of D_i(t) with that preterminal condition is weaker than this common extension. Conversely every member of D_i(t) strengthens q_i and [t].

Projection commutes with arbitrary joins and with meets by members of A. Consequently

\[
 \bigvee_{d\in\mathcal D_i(t)}\pi_A(d)
   =\pi_A(q_i)\wedge[t]\in G_A.
\]

Genericity for a ground maximal antichain refining this join yields some surviving member of D_i(t). The family is a ground object: t is a finite sequence of integers, even though its selection used G_A. Choose such a member independently for each i. Thus tuples with one common terminal stem form a dense subposet D_m of Q^m.

The same generic maximal-antichain argument will be used when a surviving Boolean meet in E_m must be refined to a surviving normalized literal common extension. This avoids assuming that a generic filter chooses a member of an arbitrary join without passing through a ground antichain.

## The comparison into the ccc target quotient

Define in W[G_A]

\[
 \Phi:D_m\longrightarrow E_m/G_A,
 \qquad \Phi(\bar q)=e(\bar q).
\]

Equation (5) proves that this map lands in the quotient. Every pi_A(q_i) belongs to G_A, so their finite meet does too. This is the generic-survival step. Merely mapping into unquotiented E_m would not suffice.

The map preserves the original forcing order. Coordinatewise strengthening gives a stronger R^m condition, increases the coordinate bound names and therefore their maximum, and ensures that every newly added common stem entry satisfies every old coordinate bound.

It also preserves incompatibility. Suppose Phi(bar q) and Phi(bar q') are compatible in E_m/G_A. Choose a surviving normalized literal common extension

\[
 v=((u_i)_{i<m},t,\dot F).
\]

For each i, put

\[
 w_i=(u_i,t,\max(\dot f_i^\circ,\dot f_i^{\circ\prime})).
\]

The condition u_i strengthens the two original i-th preterminal conditions. The finite stem inequalities forced by v descend to u_i by (2), so w_i strengthens both q_i and q_i'. Also v strengthens j_i(w_i), since its bound F is at least the two lifted coordinate bounds. By (3),

\[
 \pi_A(v)\le\pi_A(j_i(w_i))=\pi_A(w_i).
\]

Since pi_A(v) belongs to G_A, every w_i survives. The tuple (w_i) is a common extension in D_m of bar q and bar q'. Hence compatibility of images implies compatibility of original tuples, as required.

Because R^m and full Hechler are ccc, E_m is ccc. Its quotient by the specified complete A is forced ccc. The order- and incompatibility-preserving map Phi therefore makes D_m ccc, and density makes Q^m ccc. This proves the theorem.

No density, surjectivity, or regularity of Phi has been asserted. The target may contain terminal bound names using several R coordinates jointly, rather than a maximum of separate coordinate names. The proof needs only (5), order preservation, and incompatibility preservation.

## Different initial forcings with one common terminal generic

The proof also yields a heterogeneous version. Suppose R_i, for i<m, are forcings in one model W and their finite product R_*=product_i R_i is ccc. Let

\[
 B_i=\operatorname{RO}(R_i*\mathbb H^{W[R_i]}),
 \qquad Q_i=B_i/G_A,
\]

where every copy of A is the same old-terminal Hechler algebra. Then

\[
 A\Vdash\prod_{i<m}Q_i\text{ is ccc}.           \tag{6}
\]

Use the dense common-stem tuples (r_i,s,dot f_i), map them to

\[
 ((r_i)_{i<m},s,\max_i\dot f_i)
 \in\operatorname{RO}(R_* *\mathbb H^{W[R_*]})/G_A,
\]

and repeat (1)-(5). Each finite decision is made in its own R_i coordinate; none of the arguments requires that these coordinate forcings agree. The target quotient is ccc because R_* is ccc. This corollary permits different initial forcings but still requires one common old-terminal algebra and one generic b. It does not replace the distinct correlated b_i in the actual mixed-core problem.

## What this supplies for the mixed problem

The preceding proof fills the missing proof-level dependency in the earlier finite-tree reduction. If each vertex is B_v=RO(P_omega1*H_terminal), then over its old envelope T_v its fixed terminal quotient Q_v has ccc finite powers. The further core forcing N/T_v is sigma-linked, so every fixed Q_v^k remains ccc in the common core extension N. This individual finite-power conclusion is no longer merely a summary-level input once the present proof is independently checked.

It does not prove that the mixed product of distinct Q_v is ccc. Formula (5) uses two specific facts: all copies have one old-terminal algebra and generic b, and the initial R choices can be made independently after a single old test h supplies one common finite stem. In the mixed core amalgam, the b_v are distinct and correlated with their respective initial core generics through C. The membership condition for a tuple is governed by its projection to the whole core amalgam N. It is not the finite meet of projections to one common old-terminal Hechler algebra.

The established minimum and XOR examples give concrete limits on replacing this missing identity. The minimum of the b_v need not dominate the joint initial model, and an admitted mixed-core rectangle may forbid identifying the terminal reals even on one coordinate. These examples do not rule out every possible comparison; they show that the specific common-terminal proof above cannot simply be applied with renamed variables.

The unrestricted mixed product remains open in this note. A successful extension must produce an actual target quotient and verify survival and incompatibility for its specified, correlated core generic. Individual finite-power ccc alone supplies neither verification.
