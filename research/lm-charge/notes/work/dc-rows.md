# A product obstruction to integrated compatibility for arbitrary means

This is a counterexample to the general extension step for (W) in
[dc-induction](dc-induction.md) §§3–5. The two private models can be
two copies of a distinguished successor of the root, with an ordinary
join. They agree on every old bounded scalar test. Each obeys (W) on
all its panels for every probability in its own universe. No common
extension of their scalar readings obeys (W) on the inherited panels.
A single new **Dirac** probability on a left panel witnesses failure.

The construction uses arbitrary positive normalized means. It applies
to the word alphabet with escape, vanishing mesh and bounded Lipschitz
tests by §8. The input means need not have Hilbert norm limits. The
example does not decide whether specially selected means or additional
closure assumptions suffice, and gives no contradiction to the
finite-height manuscript.

## 1. The codes

All ground choices in this section are made in a ZFC universe \(V\).
For \(n\ge1\) take \(e_n=2^{-n}\) and recursively define
\[
 H_n=\prod_{m<n}p_m^{-1},\quad d_n=2^{8n}H_n^2,\quad p_n=d_n^{-3},\quad
 \eta_n=2^{-3n}/H_n,\qquad
 D_n=\left\lceil 8/(p_n\eta_n^2)\right\rceil .
\]
Take integers \(L_n\ge2\) so large that
\[
 \frac{d_n D_n}{L_n}<2^{-2n},\qquad
 \frac{1}{p_n L_n}
 \le 2^{-n-4}\min_{1\le i<n}\left(\frac{\eta_i}{L_i}\right)^2 ,
\]
with the empty minimum interpreted as 1. This finite recursion gives
\[
 \Delta_n=\prod_{m>n}\left(1+\frac{p_m^{-1}-1}{L_m}\right)-1,
 \qquad L_n\sqrt{\Delta_n}\le\eta_n.                 \tag{1}
\]
Indeed the sum of the increments after \(n\) is at most
\(2^{-n-4}(\eta_n/L_n)^2\), and \(\exp(s)-1\le2s\) for \(0\le s\le1\).
In particular the analogous \(\Delta_0\) is finite.

Set \(X=\coprod_{n\ge1} X_n\), where an element of \(X_n\) is a
pair \(x=(R,C)\) of lists of length \(d_n\) in \([L_n]\), with
repetitions allowed. Let \(\gamma_n\) be the law of all entries
independently uniform. For \(a\in[L_n]\), let \(\alpha_{n,a}\) be
the same law with one uniformly random row-list position forced to
equal \(a\). Define \(\beta_{n,b}\) similarly using the column list.
Write \(\mathcal A=\prod_n[L_n]\), with its product uniform law
\(\lambda\). The parameters \(A=(a_n)\) and \(B=(b_n)\) of the two
sides will each be random over \(V\). No joint randomness is required.

The observation space \(T=2^\omega\) with fair measure \(\nu\) carries
independent clopen events \(E_{n,a,b}\) of probabilities \(p_n\).
Allocate disjoint successive bit blocks of length \(-\log_2 p_n\) in
lexicographic order and use the event of all ones. The particular
ground field of interest is
\[
 f(x,t)=\mathbf1\{\exists a\in R,\ b\in C:\ t\in E_{n,a,b}\}.
\]
For every \(x\in X_n\), its integral is at most \(d_n^2p_n=1/d_n\).
Fix any free normalized mean \(m\) on the positive integers in \(V\).
Our ground mean on \(X\) is \(\mu h=m_n(\gamma_n h)\). In particular
the weak \(L^2\) reading \(g_{\mu,f}\) is zero by the same integral
estimate and Cauchy–Schwarz.

For a ground field \(F(x,t)\), Borel in \(t\), with \(|F|\le1\),
\[
 \mathbb E_a\|\alpha_{n,a} F-\gamma_n F\|_2^2\le 1/d_n .       \tag{2}
\]
At fixed \(t\), the centered conditional expectations of \(F\) given
the respective row positions are orthogonal, and the sum of their
squared norms is at most the variance of \(F\). The deviation at \(a\)
is the average of these \(d_n\) centered functions evaluated at \(a\).
Cauchy–Schwarz and integration give (2). The same holds for columns.
Consequently for random \(A\) over \(V\) the errors tend to zero for
all old scalar tests and almost everywhere for every old field.

## 2. Imposing marks and a tail estimate

For actual sequences \(A,B\), let \(P_{A,B}\) be the product law on
\(T\) obtained by fixing the bits in every \(E_{n,a_n,b_n}\) to one
and keeping the other bits fair independent. All the required marks
then hold with probability one. This law can be defined from the
sequences in any extension.

Here is a uniform estimate that also works after further forcing.
Fix \(n\ge0\). Let \(P^0\) give the original product distribution on
blocks \(m>n\), independently of any fixed probability on the first
\(n\) blocks. Write \(P^{>n}_{A,B}\) for this law with the marks imposed
only at \(m>n\). For any open \(O\subseteq T\),
\[
 \mathbb E_{A_{>n}}
 \left(\sup_{B_{>n}}P^{>n}_{A,B}(O)-P^0(O)\right)_+
 \le\sqrt{\Delta_n}.                                          \tag{3}
\]
For \(n=0\) we also use
\[
 \mathbb E_A\sup_B P_{A,B}(O)\le
       \sqrt{(1+\Delta_0)\nu(O)}.                               \tag{4}
\]

First take \(O\) clopen, so only finitely many blocks are involved.
Select \(B=B(A)\) to achieve the supremum on these blocks. For any
subset \(D\) of the finite \(A\)-space take the density \(r\) relative
to \(P^0\) of the average of the marked finite-block laws with factor
\(\mathbf1_D(A)\). Its mass is \(\lambda(D)\). In the second moment,
using independent \(A,A'\), each block contributes \(p_m^{-1}\) if
both marked addresses agree and 1 otherwise. Thus
\[
 \|r-\lambda(D)\|_2^2\le
 \mathbb E_{A,A'}\left[\prod_{m>n}
   (1+(p_m^{-1}-1)\mathbf1_{\{a_m=a'_m\}})-1\right]=\Delta_n .
\]
Indeed one can drop the two indicators of \(D\) from the nonnegative
excess and bound agreement of addresses by agreement of row labels.
Take \(D\) where the selected probability exceeds \(P^0(O)\) to get
(3) by Cauchy–Schwarz. Taking all addresses for \(D\) gives (4).
For an open \(O\) exhaust by increasing clopens. Both suprema commute
with the increasing limit and ordinary monotone convergence applies.
In particular the supremum over **all** \(B\) on a fixed open code is
computed by a countable supremum of finite maxima. This formula is
unchanged in any further extension, even for \(B\)'s first appearing
in that extension.

## 3. A sparse list of excluded columns

Fix one old field \(F\) as in (2). For each \(n,a\), use an old open
set \(O_{n,a}\) covering
\(\{t:|\alpha_{n,a}F(t)-\gamma_n F(t)|>e_n\}\), within
\(\eta_n/8\) in measure. By (2) and Markov's inequality the probability
over \(a\) that \(\nu(O_{n,a})>\eta_n/2\) is bounded by
\(8/(3d_n e_n^2\eta_n)\), summable. Thus for random \(A\) the bound
\(\nu(O_{n,a_n})\le\eta_n/2\) holds for all sufficiently large \(n\).

At a good \(a\), put
\[
 J^F_{n,a}=\{b:\nu(O_{n,a}\mid E_{n,a,b})>\eta_n\},
\]
and at any other \(a\) use the empty set. Always \(|J^F_{n,a}|\le D_n\).
Indeed the centered indicators of the events for different \(b\) are
orthogonal with squared norm \(p_n(1-p_n)\). Each exceptional \(b\)
gives an inner product with \(\mathbf1_{O_{n,a}}\) exceeding
\(p_n\eta_n/2\), so Bessel gives the bound.

For the full marked law the following summability holds for every
random \(A\) over \(V\), simultaneously for each old \(F\):
\[
 \sum_n\sup_{B:\ b_n\notin J^F_{n,a_n}}
            P_{A,B}(O_{n,a_n})<\infty .                         \tag{5}
\]
To prove it, condition on \(a=a_n\). Remove the marks on \(m<n\)
at a multiplicative cost at most \(H_n\). For each fixed \(b=b_n\)
apply (3) with \(P^0=\nu(\cdot\mid E_{n,a,b})\).
When \(a\) is good and \(b\) allowed, the baseline is at most
\(\eta_n\). Taking the maximum over the allowed \(b\)'s and summing
the positive errors gives the conditional expectation bound
\[
 H_n(\eta_n+L_n\sqrt{\Delta_n})\le2H_n\eta_n=2^{1-3n}.
\]
The finitely many failures of goodness for random \(A\) contribute
at most 1 each. The estimates apply to Borel functions of \(A\) in
\(V\), using the open code calculation in §2 also for the restriction
to allowed \(b_n\). Thus (5) is absolute in the needed sense.

A second consequence of (4) is that for any old sequence of open
sets \(U_i\) with \(\nu(U_i)\le 2^{-2i}\), for random \(A\) over \(V\)
one has
\[
                     \sup_B P_{A,B}(U_i)\longrightarrow0.        \tag{6}
\]
These conclusions refer separately to each old code. Randomness over
\(V\) is exactly what is needed in applying all the conclusions together.

## 4. The distinguished row panel

In the left collapse extension \(W_A\), the reals of \(V\) are countable,
so choose a sequence \(A\) random over \(V\) by avoiding all old Borel
null codes for \(\lambda\). Enumerate as \(F_1,F_2,\ldots\) the ground
fields bounded by one and form
\[
                  J_n=\bigcup_{j\le n} J^{F_j}_{n,a_n}.
\]
In particular \(|J_n|\le nD_n\), and \(d_n|J_n|/L_n\to0\).
Every complement is nonempty. Call \(B\) allowed if \(b_n\notin J_n\)
for all \(n\).

There is a compact \(K\) of positive fair measure fulfilling the
manuscript's three old-code requirements at a distinguished successor,
with two additional properties:
\[
 \begin{split}
 &\sup_{t\in K}|\alpha_{n,a_n}F(t)-\gamma_n F(t)|\to0
           \quad\text{for each old bounded field }F,\\
 &P_{A,B}(K)\ge\tfrac12\qquad\text{for every allowed }B
            \text{ in every further extension}.                \tag{7}
 \end{split}
\]

To construct it, enumerate the old null codes, old Borel functions
and old sequences converging to zero almost everywhere. For each
requirement, in \(V\) choose a sequence of open exceptional sets
of measures \(\le 2^{-2i}\) whose closed complements accomplish it.
Use regularity, Lusin or Egorov respectively. By (6) for each
requirement one may remove one of its opens at arbitrarily small cost,
both in fair measure and **uniformly** for the marked laws. For each
\(F_j\) additionally remove
\(\bigcup_{n\ge N_j}O^{F_j}_{n,a_n}\) for a sufficiently large
\(N_j\ge j\). By (5) and eventual goodness the two costs, now
restricted to allowed \(B\) for the second, can again be made
arbitrarily small. Assign summable costs totaling less than \(1/2\)
and take the complement. The bounds arise from the countable open
code computations of §2, hence give the claimed quantifier over
future \(B\). Old coded comparisons on the compact set persist by
absoluteness of Borel emptiness.

The budget can be arbitrarily small, so take a countable sequence
of such panels \(K\) with conull union. The same \(J_n\) work for every
one. Borel versions of the zero weak target of \(f\) are zero throughout
each panel because all old null sets are avoided.

In the right collapse extension \(W_B\), choose column labels
\(B\) random over \(V\). Take the usual countable sequence of
compact panels of conull union with the three old-code requirements,
also requiring
\(\sup_{t\in K}|\beta_{n,b_n}F(t)-\gamma_n F(t)|\to0\)
for each old field on each right panel. This uses (2) and Egorov
with the now countable list of almost everywhere convergent sequences.
There is no need for the second part of (7) here.

## 5. The private means

Here are details ensuring the full quantification over probabilities
in each private model. In either collapse extension choose a mean
\(\ell\) on the positive integers extending \(m\) and satisfying
\[
  \ell_n\!\left(\int_K h_n(t)\,d\rho(t)\right)
          =\int_K g_{m,h}(t)\,d\rho(t)                           \tag{8}
\]
for every old uniformly bounded Borel sequence \(h=(h_n)\), every
panel there and every ordinary probability \(\rho\) on it there.
The target is the weak \(L^2(\nu)\) reading in \(V\), defined using
\(m\) on all scalar pairings.

Indeed, for any finite list of old sequences, include any desired
old scalar tests as constant sequences of functions in \(t\).
In \(V\) the vector of targets belongs to the norm-closed convex
hull of the vectors at indices in any tail, in the finite Hilbert
direct sum. Otherwise a separating continuous linear functional
contradicts the defining scalar readings and positivity of \(m\).
Thus in \(V\) there are finite probability vectors on successive
tails with errors \(\le 2^{-i}\) in that norm at step \(i\).
Their averaged functions converge almost everywhere and therefore
uniformly on each panel by its old-sequence property. This realizes
any finite number of equations to arbitrary precision, including
equations using private \(\rho\)'s. Compactness of the space of
positive normalized means in the private ZFC world gives (8) and
the extension of \(m\).

Using the respective choices of \(\ell\), define in the two models
\[
   \mu_A h=\ell^A_n(\alpha_{n,a_n}h),\qquad
   \mu_B h=\ell^B_n(\beta_{n,b_n}h).
\]
By (2) on scalar tests and extension of \(m\), these agree with \(\mu\)
on every old bounded test of \(X\). For any old bounded field \(F\),
(7) and its right analogue permit replacing each private average
inside a panel integral by \(\gamma_n F(t)\) up to errors tending
to zero. Apply (8) to this old sequence, whose weak reading is
\(g_{\mu,F}\) by definition. This proves (W) in each private extension.

## 6. The failure in the ordinary join

The private sets
\[
 U_A=\{(n,R,C):a_n\in R,\ C\cap J_n=\varnothing\},\qquad
 U_B=\{(n,R,C):b_n\in C\}
\]
have private reading one. Indeed \(\alpha_{n,a_n}\) always places
\(a_n\) in the row list, and the excluded column probability is at
most \(d_n|J_n|/L_n\to0\). The right assertion is immediate.
In any joint extension take \(\widehat b_n=b_n\) when \(b_n\notin J_n\)
and otherwise any allowed label, for example the least one. By (7)
there is a \(t\in K\) with all marks \(E_{n,a_n,\widehat b_n}\)
simultaneously. On \(U_A\cap U_B\), necessarily \(b_n\notin J_n\),
so \(f(x,t)=1\) there. Consequently any joint mean extending the two
private scalar readings gives \(f(\cdot,t)\) reading 1. But (W) for
the ground field \(f\) on the left panel with \(\rho=\delta_t\)
would require reading 0.

The argument does not presume that one generic sequence of labels
is random over the other side. The existence of \(t\) follows in
the joint universe from the **left** calculation uniform for all
allowed choices, including the modified sequence \(\widehat B\)
formed there.

## 7. Realization by one chart type and the scalar comparison

Use the trivial root. At its distinguished successor choose the
row construction on one nonzero piece of its collapse algebra and
the column construction on its nonzero complement. Such a split
can be made by the first value of the generic enumeration of the
old reals. Both constructions above hold in every such collapse
extension. Their names can be mixed, and one uses the same mixed
names in every copy of this chart type. In the ordinary join of two
copies of the distinguished successor over the root there is a
nonzero rectangle choosing the two opposite pieces. The conclusion
of §6 holds on this rectangle, including after the final collapse.

For clarity, the obstruction here is specific to the extra condition
(W). There exists a joint extension of the private scalar means in
the ordinary product. Otherwise finite-dimensional separation of
the desired readings from the closed convex hull of evaluations on
\(X\) gives centered bounded private functions \(h_A,h_B\) with
\(h_A(x)+h_B(x)\ge\delta>0\) everywhere. Indeed if all finite
projections were approximable, compactness of means would give a
joint extension. One can use rational separating coefficients by
strict slack and boundedness, so the centered functions belong to
their respective sides. Strengthen to a rectangle forcing the
inequality, bounds and the private centerings. In \(V\), define
\(g_i(x)\) as the supremum of rational lower bounds on \(h_i(x)\)
forced by its coordinate. Independent refinements give
\(g_A+g_B\ge\delta\) pointwise. Yet the private inequalities
\(g_i\le h_i\) and old agreement give \(\mu g_i\le0\). The joint
mean thus obtained extends over a further collapse by the same
finite approximation argument.

## 8. The word space and scope

Enumerate \(X\) in order of the finite blocks \(X_n\). For each
\(x\in X_n\), let \(w_x\) be a decreasing dyadic word on \(2^n\)
new distinct integers in increasing disjoint integer blocks as \(x\)
runs through the enumeration. Use equal intervals of length \(2^{-n}\).
The mesh goes to zero and the minimum escapes in all three pushed
means. Distinct coded words have disagreement distance 1. The scalar
and (W) agreements pass to these pushed means by restricting each
old test or field to the codes.

For the contradiction on the full word space use the old field
\[
 \widetilde f(w,t)=\sup_{x\in X}
                  (1-2d(w,w_x))_+ f(x,t),
\]
which is bounded, \(2\)-Lipschitz and Borel, and agrees with \(f\)
on the codes. For each of the private sets \(U_i\) let \(D_i(w)\)
be the distance to its coded words. The private reading of \(D_i\)
is zero. Wherever both distances are less than \(1/4\), the closest
code is the same for the two sides by separation. Hence at the
chosen \(t\) the field is at least \(1-2D_A(w)\) there.
A joint positive mean retaining the private scalar Lipschitz readings
must therefore read \(\widetilde f(\cdot,t)\) as 1, again impossible.

One may take the independent reverse powers at all three individual
vertices. They are projective, have the manuscript's variance bound
by the conditional diameter argument, and are compatible in (W) by
conditioning on the actual tuples. The obstruction already appears
at arity one of a proposed joint extension. The coded words are not
asserted to be stationary under substitution or to come from the
more specific perturbation of a minimal ideal in §6 of
[dc-induction](dc-induction.md). Additional structure on the allowed
private means remains a possible way around this example.

## 9. Shorter proof for arbitrary preassigned panels

This strengthens the result. The distinguished panels can be fixed
arbitrarily in advance subject to the three old-code requirements.
Neither random choice of labels nor (1) and §§2–4 is necessary.
Keep the codes, means, events and estimate (2) from §1. It suffices
to choose \(d_n=2^n,\ p_n=d_n^{-3}\), then \(L_n\) successively
large enough that
\[
 \frac{d_n\,4^n}{p_n L_n}\prod_{m<n}L_m < 2^{-n}.            \tag{9}
\]
Alternatively add (9) to the earlier finite recursion to use exactly
the same parameters throughout.

### Choosing either private label sequence

For every finite list of old fields \(F_1,\ldots,F_j\) bounded by 1,
choose in \(V\) an old deterministic sequence \(A^j\) of row labels
such that
\[
 \sum_{n}\sum_{i\le j}
      \|\alpha_{n,a^j_n} F_i-\gamma_n F_i\|_2^2<\infty .
\]
Indeed at \(n\) choose a label minimizing the sum over \(i\), bounded
by \(j/d_n\) by (2). Thus the corresponding old sequences of errors
converge to zero almost everywhere. They converge uniformly on every
preassigned panel by the third requirement.

In the private model enumerate all old fields bounded by 1 and all
panels. Apply the preceding paragraph to each initial list of fields.
Each finite list separately belongs to the old universe. Choose
strictly increasing \(N_j\) such that for \(n\ge N_j\) the errors
for \(A^j\) are below \(1/j\) uniformly on each of the first \(j\)
panels, for each of the first \(j\) fields. Set \(a_n=a^j_n\)
for \(N_j\le n<N_{j+1}\), filling the initial head arbitrarily.
This gives the first assertion of (7), and the same proof gives
the column sequence in the other private model. In particular the
conclusion includes all old scalar tests by using fields constant in
the observation variable. The private means in §5 therefore work on
the given panels.

### Defeating a joint extension

In the row model select any preassigned compact panel \(K\) of
positive measure. It exists by countable additivity there. Fix
\(n_0\) with \(\sum_{n\ge n_0}2^{-n}<\nu(K)/2\).
For each \(n\ge n_0\) and every history of columns \(b_m\),
\(n_0\le m<n\), let \(Q\) be fair measure conditioned on the marks
\(E_{m,a_m,b_m}\) of this history. It is defined even for histories
that will eventually be excluded. Exclude a label \(b\) if
\[
          Q(K\mid E_{n,a_n,b}) < Q(K)-2^{-n}.
\]
There are at most \(4^n/p_n\) such labels. Under \(Q\) the
next mark events remain independent and have common probability
\(p_n\). Their centered indicators are orthogonal, and the absolute
inner product of an excluded one with \(\mathbf1_K\) exceeds
\(p_n2^{-n}\). Apply Bessel's inequality.

Let \(J_n\) be the union of these exclusions over all histories,
and \(J_n=\varnothing\) before \(n_0\). By (9) we have
\(d_n|J_n|/L_n<2^{-n}\). For any sequence of allowed columns,
conditioning successively on its marks from \(n_0\) onward leaves
the probability of \(K\) above \(\nu(K)/2\) after each finite
prefix. By compactness there exists \(t\in K\) meeting all those
marks. This holds in every further extension, since finite histories
are old relative to the row model and the compact and clopen
intersection tests are absolute.

Apply §6 to these \(J_n\) and to the modified columns \(\widehat b_n\).
The initial finitely many unmarked blocks have reading zero on both
sides. The contradiction and §§7–8 follow unchanged.
