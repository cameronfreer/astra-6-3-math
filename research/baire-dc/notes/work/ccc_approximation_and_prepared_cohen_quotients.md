# Approximation and prepared Cohen quotients of weak-caliber algebras

7 November 2026. Author derivation only. No independent review or formal
verification. The arbitrary relative mixed Knaster theorem and the full
consistency repair remain open.

The previous tree argument has a stronger consequence. Over a ground
with b>omega_1 in which every branchless tree of size omega_1 is special,
every quotient of a weak-caliber algebra by a countably dense complete
factor has the omega_1-approximation property. In particular this holds
under ground MA_omega1.

The reduction uses a general fact about ccc forcing, proved below:
failure of omega_1-approximation is equivalent to the presence, on a
positive cone, of a complete Suslin-tree subalgebra. Thus it suffices to
exclude the addition of branches through ground Suslin trees. This
reduction also applies to the actual relative mixed quotient, although
the prepared-ground theorem does not automatically apply in M[d].

## 1. Countable supports in a generated ccc algebra

Let B be a complete ccc Boolean algebra in a ZFC model W. Let
(b_xi:xi<mu) be elements of B, and let S be the complete subalgebra
they generate. All completeness and support assertions in this section
are computed in W.

**Lemma 1.** Every s in S is given by a countable Boolean expression
in countably many b_xi, using complements and countable joins.

Let S_sigma be the subalgebra generated using complements and countable
joins. It is a complete subalgebra of B. Indeed, for any X subset
S_sigma, ccc supplies a countable X_0 subset X with

    join_B X = join_B X_0.

To see this, choose a maximal disjoint family of positive elements of
B, each below some member of X. It is countable; choose a member of X
above each of its elements. The join of these chosen members equals
join X by maximality. Consequently join X belongs to S_sigma.

Thus S=S_sigma. Equivalently, consider all values of well-founded
countable expression trees with leaves among the b_xi and Boolean
constants. This family is closed under complement and countable joins,
since a countable union of countable trees is countable. It equals
S_sigma, and each expression uses only countably many indices. QED.

For a generic filter H on S, evaluation of such an expression agrees
with evaluation of its leaves as zero or one according to membership
in H. This holds also at countable joins: genericity meets the maximal
antichain consisting of the complement of the join and a disjoint
refinement of its summands. This is a property of generic filters;
it is not asserted for arbitrary ultrafilters.

If X_H={xi:b_xi in H}, the expressions therefore reconstruct H from
X_H and ground data. In particular,

    W[H]=W[X_H].                                             (1)

Furthermore, every real in W[H] is obtained from X_H restricted to
one W-countable set of indices, using ground countable Boolean
expressions. For a name for a binary real, apply Lemma 1 to its
countably many membership coefficients and take the union of their
supports. This observation includes all reals of W[H], not just
the distinguished generic object.

## 2. An approximation failure gives a no-real intermediate extension

Say that B has omega_1-approximation if every generic extension W[G]
has the following property: whenever X subset mu belongs to W[G] and
X intersect a belongs to W for every W-countable a subset mu, then
X belongs to W.

**Lemma 2.** If a complete ccc B fails omega_1-approximation, some
positive cone of B has a nontrivial complete subalgebra S whose
forcing adds no reals.

Choose p>0 and a name X such that p forces X to be new while all its
restrictions to W-countable subsets of mu are old. Localizing to p
is legitimate: the family of ground countable subsets and the family
of ground subsets of mu are sets and can be used as check parameters
in the forcing assertion. Work in B restricted to p, and set

    b_xi = ||xi belongs to X||,  S=<b_xi:xi<mu>_complete.

For an S-generic H, put X_H={xi:b_xi in H}. Extending H by the quotient
to a B-generic preserves the assertions that X_H is new and that
X_H intersect a is old for each ground countable a. Hence S itself
forces these assertions.

By Lemma 1 every real in W[H] is computed from one such old restriction
by ground countable expressions. Its value is therefore in W. Thus S
adds no reals. But it adds X_H, so S is nontrivial. In fact S is
atomless in this localization: an atom would determine every b_xi,
and hence determine X_H as a ground subset of mu, contrary to the
forced newness. QED.

Conversely, any proper intermediate set-forcing extension W[H] of
W inside W[G] with no new reals witnesses approximation failure.
Choose a new ordinal subset X in W[H]. For ground countable a, a
ground enumeration of a codes X intersect a by a real of W[H]. That
real is old, so X intersect a is old.

## 3. A no-real ccc algebra contains a Suslin-tree subalgebra

**Lemma 3.** Every atomless complete ccc Boolean algebra S which
adds no reals contains a complete subalgebra isomorphic to RO(T)
for a normal Suslin tree T in W.

First S is countably distributive. A name for a countable ordinal
sequence has a ground countable set of possible values, by ccc and
countable deciding antichains. A ground enumeration codes that sequence
by a real. The no-new-reals assumption therefore implies no new
countable ordinal sequences, and in particular gives common refining
maximal antichains for countably many maximal antichains.

Construct refining maximal antichains A_alpha, alpha<omega_1. Put
A_0={1}. At a successor, split every element into two positive
elements. At a countable limit, use the nonzero meets along threads
through the preceding levels. Countable distributivity says their
join is one. They form an antichain, which is countable by ccc.
They refine every previous level.

Regard the elements of all these levels as tree nodes, ordered by
reverse Boolean strength. Each node has a unique predecessor on
each earlier level and has extensions on every later level. Distinct
limit nodes have distinct predecessor threads. Strict successor
splitting makes the levels disjoint. The resulting tree has height
omega_1 and countable levels.

Two tree nodes are compatible in S exactly when they are comparable
in the tree. Thus T has no uncountable antichain. It has no cofinal
ground branch either: the unused positive sibling at each successor
along such a branch would give an uncountable antichain in S.
Consequently T is a normal Suslin tree.

The inclusion T into S is regular. Let D be a maximal antichain of T.
It is countable, so some level A_alpha lies strictly above the heights
of all its nodes. Every t in A_alpha is compatible with a member of D
by maximality. Tree comparability then puts t below that member in
Boolean order. Therefore join_S D=1. This proves regularity and gives
the claimed complete embedding of RO(T) into S. Density in all of S
is neither needed nor asserted. QED.

For completeness, forcing with a normal Suslin tree adds a new cofinal
branch and adds no reals. Given countably many maximal antichains
deciding a real name, all their nodes lie below one countable level.
A node at a higher level decides every digit. The branch is new because
T has no ground cofinal branch.

The refining-antichain construction also appears, for a different
conclusion, in the retained note
[No preterminal sets are recovered after shared Hechler blocks](no_preterminal_sets_recovered_after_shared_blocks.md),
Section 1. Here regularity of the resulting tree inclusion is checked
explicitly; no Knaster assumption is made on S.

## 4. Equivalent tests for ccc approximation

**Theorem 4.** For a complete ccc Boolean algebra B over W, the
following assertions are equivalent, with all positive cones included.

1. B has omega_1-approximation.
2. No B-generic extension has a proper intermediate set-forcing
   extension of W with the same reals as W.
3. No positive cone of B contains a complete copy of RO(T) for a
   ground normal Suslin tree T.
4. B adds no new full cofinal branch through any ground tree of
   height omega_1.

The equivalence of 1 and 2 is Lemma 2 and its converse, using the
intermediate model theorem for the complete-factor formulation.
Lemmas 2 and 3 show that failure of 1 implies failure of 3.
Conversely, a complete Suslin-tree subalgebra gives a proper no-real
intermediate extension, so failure of 3 implies failure of 2.

To prove 1 implies 4, code the ground tree on an ordinal. For a full
cofinal branch b and a ground countable set a of nodes, choose a node
t of b above all their heights. The set b intersect a is precisely
the nodes of a below t. The node t and the tree are ground objects,
so this trace is old. Approximation gives b in W.

Finally 4 implies 3, because a generic for a complete copy of RO(T)
adds a new cofinal branch through T. This proves all equivalences.

In particular, it suffices to test branch addition for normal Suslin
trees with countable levels. Any approximation failure, even one
initially witnessed by a subset of a large ordinal, produces an
approximation failure coded by a subset of omega_1. No claim that
the original witness itself is so coded is needed.

## 5. The prepared-ground quotient theorem

Work in W, and assume:

- b>omega_1;
- every tree of size omega_1, height at most omega_1, and no
  uncountable chain is special.

The second hypothesis concerns trees with possibly uncountable levels.
In the usual notation it is the relevant assertion st>omega_1;
trees of countable height are special directly. Both hypotheses
follow from MA_omega1. The wide-tree specialization input is the
Baumgartner-Malitz-Reinhardt theorem; see
[Switzer, The special tree number, Theorem 2.2 and its following discussion](https://arxiv.org/pdf/2203.04186).
The finite specializing forcing is ccc, and omega_1 dense sets color
all nodes, which gives the stated MA_omega1 instance.

**Theorem 5.** Let Q be a complete Boolean algebra with indexed
caliber (omega_1,omega), and let C be a countably dense complete
subalgebra. Under the two displayed ground hypotheses,

    C forces Q/G_C has omega_1-approximation.                 (2)

This includes every positive quotient cone.

The retained
[tree-counterexample theorem](tree_counterexamples_caliber_and_preterminal_branches.md),
Sections 1 and 2, proves that Q/G_C cannot add a branch through an
Aronszajn tree of W[G_C]. Its proof uses exactly the two hypotheses
above. In brief, lift the purported branch to Q-conditions selecting
nodes at distinct heights, and use countable density of C to obtain
one common individual survival condition. Each fixed C-condition
defines a ground tree order on the indices. Specialize these countably
many tree orders. Their color profiles form an omega_1-family in
omega^omega. A bound from b>omega_1, followed by thinning, makes them
pointwise bounded on an uncountable set. Weak caliber supplies a common
Q-bound for infinitely many selected conditions. A C-condition below
its projection makes their indices a chain in one derived tree, whose
distinct colors would all have to lie in a fixed finite set.

In particular the quotient adds no branch through a normal Suslin
tree of W[G_C]. The quotient is ccc. Apply Theorem 4 in W[G_C] to
obtain (2). No preservation of b or of the tree-specialization
hypothesis by C is assumed: those hypotheses are used in W, whereas
Theorem 4 is a ZFC theorem applied afterward. QED.

## 6. Application and limit for the relative mixed problem

In the actual problem,

    B=RO(H_x^M*H_d^full), A=RO(H_d^M), F=<A,c>,
    W=M[d], Q=B/G_A, C=F/G_A, U=M[d,c].

Theorem 4 applies in U to the ccc mixed quotient B/G_F. Therefore
failure of its approximation property is equivalent to a complete
Suslin-tree subalgebra on some positive cone. A search for an
approximation counterexample can be restricted to that concrete form.
The previously proved preterminal branch restriction then implies
that its generic full branch cannot already belong to M[x]. The tree
is to be presented on a fixed ordinal carrier, as in that restriction.

Theorem 5 cannot currently be applied to Q and C in W: one full
Hechler step gives b^W=omega_1. The ground preparation in M does not
supply the missing hypothesis in W. This remains true even when the
available cone forcing axiom for Q is used.

The general approximation equivalence supplies no converse from
approximation to Knaster. A non-Knaster quotient may have approximation.
Accordingly the result does not establish arbitrary mixed Knaster,
ccc of the required amalgams, or the final category and DC argument.

## 7. Retained source pins

- `tree_counterexamples_caliber_and_preterminal_branches.md`:
  `2AF8BA9BAD3A80399C255755E5D568AAD6DCB863E55EEA7FB05DC400073C1298`.
- `no_preterminal_sets_recovered_after_shared_blocks.md`:
  `26E49644CCF3F3FC45E0E03FB377F30E1744A4BAE6348ED04BF82781435A22F1`.

The ccc approximation reduction and its application above are author
derivations. The external specialization citation supplies only the
stated wide-tree input, not the new quotient conclusion.
