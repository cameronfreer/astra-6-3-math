# Infinite Cohen certificates constrain mixed quotient counterexamples

6 November 2026, local date. Author derivation only. This excludes a
class of candidate counterexamples to the arbitrary mixed quotient
theorem. It does not prove that theorem or repair the full consistency
result.

The two-Hechler algebra has indexed caliber (omega_1,omega). This
forces an infinite common Cohen certificate inside every uncountable
part of a proposed quotient family. In particular, a binary
first-difference matrix cannot be its obstruction, even when the
indexing reals and the candidate family belong to the old terminal
extension. For first differences of Baire-space reals, any such
matrix requires a strongly unbounded family of labels in that model.

## 1. An infinite certificate before the Cohen extension

Work in a ZFC model W. Let Q be a complete Boolean algebra with
indexed caliber (omega_1,omega): every omega_1-indexed positive
family has an infinite set of indices with one common positive
Boolean lower bound. Let C<=Q be a complete Cohen subalgebra, with
upper projection pi_C and a fixed countable dense set D in C^+.

Consider a family (q_alpha:alpha<omega_1) and c_0>0 in C such that

    c_0<=pi_C(q_alpha) for every alpha.                 (1)

**Lemma 1.** For every uncountable S subset omega_1 in W, there are
an infinite I subset S in W, b>0 in Q, and t in D such that

    b<=c_0 and b<=q_alpha for every alpha in I,
    t<=pi_C(b)<=c_0.                                   (2)

Consequently t forces that the entire ground infinite subfamily
indexed by I has the common positive quotient bound [b]. In
particular, for every nonempty finite u subset I,

    t<=pi_C(meet_(alpha in u) q_alpha).                 (3)

For each alpha in S, condition (1) makes c_0 meet q_alpha positive.
Apply caliber to this family to obtain b and I, and choose a dense
C-condition t below the positive pi_C(b). This proves (2), and
monotonicity of projection proves (3). The quotient interpretation
uses t<=pi_C(b), which forces b to survive. QED.

The infinite set I is chosen in W, before forcing with C. This is
stronger than merely finding a new infinite linked set after C.
No preservation of countable meets by pi_C is asserted or needed.

## 2. An obstruction test for upper bounds on the pair matrix

Let (a_(alpha,beta):alpha!=beta<omega_1) be a symmetric matrix in C,
and assume

    pi_C(q_alpha meet q_beta)<=a_(alpha,beta).          (4)

For t in D below c_0 define a graph E_t on omega_1 by

    {alpha,beta} in E_t iff t<=a_(alpha,beta).          (5)

**Corollary 2.** Every uncountable S subset omega_1 contains an
infinite clique in at least one E_t, for some t<=c_0.

Use I and t from Lemma 1. Equation (3) for pairs and (4) put every
pair from I into E_t. Thus a proposed upper-bound matrix is already
impossible if each E_t has only finite cliques. There need not be
a uniform finite bound on clique sizes, and equality in (4) is not
required.

This is a necessary condition on candidate matrices. It is not the
uncountable common pair certificate required for Knaster. The
equivalence for that stronger requirement is recorded in
[the common Cohen certificate theorem](common_cohen_pair_certificates.md),
SHA-256 `95B52332FCA06573625B20993DE192A0457935E62DEA6C89E01EEFA3A2A50067`.

## 3. Binary first differences cannot supply the matrix

Let (r_alpha:alpha<omega_1) be pairwise distinct binary reals in W.
For alpha!=beta let

    Delta(alpha,beta)=min{n:r_alpha(n)!=r_beta(n)}.

Let z be the specified Cohen generator of C. For each pair choose
an arbitrary epsilon_(alpha,beta) in {0,1}, symmetrically, in W.

**Theorem 3.** No family as in (1) can satisfy

    pi_C(q_alpha meet q_beta)
       <= ||z(Delta(alpha,beta))=epsilon_(alpha,beta)||_C
       for all distinct alpha,beta.                   (6)

Use the dense presentation by initial-segment Cohen conditions.
For a string t, if its Boolean value is below the right side of
(6), then Delta(alpha,beta)<|t|. Otherwise t has an extension
giving the opposite bit at Delta(alpha,beta). Hence every E_t
clique has pairwise distinct prefixes r_alpha restricted to |t|.
There are only 2^|t| such prefixes, so it is finite. Corollary 2
gives a contradiction. QED.

The choices of signs do not affect the argument. Nor does replacing
the binary path space by any tree having only finitely many nodes
on each level. The result concerns upper bounds on the actual pair
projections, not an asserted embedding of a finite-clique forcing.

## 4. Baire first differences require strongly unbounded labels

Now let the pairwise distinct r_alpha belong to omega^omega, with
the same definition of Delta and the same proposed inequality (6).
An E_t clique can now be infinite, because a level of omega^{<omega}
is countable rather than finite. Nevertheless compact families
still give the obstruction.

**Theorem 4.** If (1) and (6) hold for these Baire-space labels,
then for every g in (omega^omega)^W,

    {alpha:r_alpha<=*g} is countable.                  (7)

In particular the label family is strongly unbounded, and
b^W=omega_1.

Suppose the set in (7) were uncountable. Thin it to an uncountable
S and fix N and s in omega^N such that, for all alpha in S,

    r_alpha restricted to N=s,
    r_alpha(n)<=g(n) for every n>=N.

All these labels belong to the compact set

    K={r:s is a prefix of r and r(n)<=g(n) for n>=N}.

For each k, only finitely many length-k prefixes occur in K.
For t a finite Cohen string, every E_t clique inside S therefore
has at most that finite number of length-|t| prefixes. This
contradicts Corollary 2 applied to S. It proves (7).

Condition (7) makes the omega_1-sized family unbounded; countable
families of functions are bounded in ZFC. Thus b^W=omega_1. QED.

Equivalently, the distinct label family meets every compact subset
of Baire space in only countably many points. One direction follows
by bounding a compact set coordinatewise. For the other, a set
{r:r<=*g} is a countable union of compact sets obtained by fixing
a cutoff and the finite prefix below it.

This is only a necessary condition. No realization of (6) by such
a strongly unbounded label family is proved here.

## 5. Changing to Baire labels does not fix the finite clique forcing

There is a further obstruction to using the standard abstract
construction itself. Let X={r_alpha:alpha<omega_1} be any set of
distinct reals in 2^omega or omega^omega. After Cohen z, let P_z
consist of finite F subset omega_1 such that

    z(Delta(alpha,beta))=1 for distinct alpha,beta in F,

ordered by reverse inclusion. Let E=RO(Cohen*P_z), and let x_alpha
be the Boolean value that alpha belongs to the generic clique.
The dense prepared conditions are (s,F), where s decides all
the finitely many pair bits for F to be one.

**Proposition 5.** E fails indexed caliber (omega_1,omega), for
either binary or Baire labels. In particular, even a strongly
unbounded Baire label family does not make this finite-clique
completion eligible as a complete subalgebra of Q from Lemma 1.

Remove from X the points having a countable neighborhood in X.
Only countably many points are removed, since there is a countable
base. The remaining set X_* is uncountable and every neighborhood
of each of its points still meets X_* uncountably. Let Gamma be
its set of indices.

We claim that if a prepared (s,F) is below x_alpha for alpha in
Gamma, then alpha belongs to F. Suppose otherwise. Its compatibility
with x_alpha implies that every already decided bit at
Delta(alpha,gamma), gamma in F, is one. Choose L>|s| larger than
all these finitely many differences. Choose beta in Gamma outside
F union {alpha} with r_beta restricted to L equal to r_alpha
restricted to L. Put k=Delta(alpha,beta), so k>=L. For gamma in F,

    Delta(beta,gamma)=Delta(alpha,gamma)<L.

Extend s by setting all the latter pair bits to one and the bit
at k to zero. This gives a valid stronger condition with finite
clique F union {beta}, but it is incompatible with x_alpha. That
contradicts the assumed Boolean inequality and proves the claim.

Consequently no prepared condition bounds infinitely many of the
x_alpha, alpha in Gamma. Since every positive Boolean value has
a prepared refinement, these values witness failure of caliber.
They are distinct: setting their mutual difference bit to zero
permits one singleton while excluding the other. QED.

Caliber passes to complete subalgebras by projecting a common
positive lower bound upward. Thus Proposition 5 rules out a complete
embedding of E in Q. It does not rule out every possible Baire
first-difference upper-bound matrix in a different algebra; that
more general situation has only the necessary condition in
Theorem 4.

## 6. Application to the arbitrary relative Cohen factor

Let M be the original ground and let

    B=RO(H_x^M*H_d^full),
    A=RO(H_d^M)<=B,
    F=<A,z><=B,

where F/A is the specified relative Cohen factor. Work in
W=M[d]. The quotient Q=B/G_A has indexed caliber (omega_1,omega).
Indeed the countable full-Hechler iteration is topologically sweet
by the retained
[countable-Hechler audit](audit_countable_hechler_sweetness.md),
SHA-256 `3726C97C3E429373B8A77C080B677BF1DE1E270E114F6DE20AEABD1B3ECCD990`.
Its caliber passes through the arbitrary complete factor A by
[the quotient caliber lemma](caliber_through_arbitrary_complete_quotients.md),
SHA-256 `1E3F28580490BDE3B866C9D90EF3762500CF3B9B46A72216FF5A659E51CA5795`.

Take C=F/G_A in W and apply Lemma 1 and Theorems 3 and 4 there.
The q_alpha and the r_alpha may be newly chosen in M[d]. They are
not required to be original-ground conditions or reals. Thus the
binary first-difference obstruction is excluded for the actual
relative problem, not just for an absolute Cohen factor of B.

Under the preparation b^M>omega_1, Baire-space labels chosen from
the original ground are excluded as well, even if the sequence of
these labels is new in M[d]. To see this, the ccc covering property
places any omega_1-sequence of old reals in an old set of size at
most omega_1. Explicitly, choose for each index a countable maximal
A-antichain deciding its old real value and take the union of all
possible values. In M this union has a common eventual bound g.
The same g remains a bound in W, contradicting (7).

Consequently a remaining Baire first-difference candidate would
have to use a strongly unbounded family newly generated by the
terminal extension. The numerical requirement b^W=omega_1 does
not itself eliminate that possibility: a single Hechler extension
has that value, by
[Brendle, Judah and Shelah, Combinatorial properties of Hechler forcing, Section 2](https://arxiv.org/pdf/math/9211202).

## 7. Translation into the ground evaluation test

For normalized old representatives, the exact projection theorem
identifies each Cohen pair projection with the interior of the
closure of its countable evaluated-output set X_(alpha,beta).
See
[exact mixed projections](exact_mixed_projections_from_ground_evaluations.md),
SHA-256 `81876E2F7C5747B5EC81C963A7216A0A1B690560A2D9BD8C6B0B3B8845C1F953`.

It follows from Lemma 1 that every uncountable part of a family
with common individual survival contains an infinite I and one
output cylinder [t] such that every X_(alpha,beta), alpha,beta in I,
is dense in [t]. The same is true for the evaluated sets of all
nonempty finite meets from I. The witnesses for different finite
meets or smaller cylinders may be different ground filters.

Knaster requires an uncountable I with the pair version of this
property. Neither the caliber argument nor the exact projection
formula supplies that enlargement. The new restriction on a
counterexample is that every uncountable part must already have
an infinite common certificate, and it cannot have one of the
finite-clique matrices above.

Weak caliber is not being promoted to Knaster. The retained
[small-b old-terminal example](combined_chain_conditions_do_not_imply_knaster.md)
has weak caliber, ccc finite powers, and a real-generated quotient,
yet is non-Knaster. The prepared arbitrary mixed case still needs
an additional argument.
