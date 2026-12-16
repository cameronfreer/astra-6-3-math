# Random comparisons prove the endpoint tree quotient is Knaster

6 November 2026. Author derivation. No independent review or formal
verification is claimed. This treats the specific mixed factor
constructed in the dimension-zero escape note. The arbitrary mixed
factor theorem and the full consistency repair remain open.

## 1. The actual factor and the stronger preparation

Assume that M satisfies MA_(omega_1)(sigma-linked). Let b be ordinary
Hechler over M, and split its even and odd coordinates as eta,kappa.
They form an H^M times H^M generic pair. Let d be full Hechler over
M[eta,kappa]. Set

    B=RO(H_b^M*H_d^full),
    B_0=RO(H_eta^M*H_d^full) <=_c B,
    A=RO(H_d^M) <=_c B_0.

Use the normalized fresh-branch Cohen generator e over B_0 from
the previous construction. In particular, if u is the raw trace
of d along a binary code of kappa, then

    D=<B_0,e>=<B_0,u> <=_c B,
    D is isomorphic over B_0 to B_0*Cohen_e.

Use the fixed injective old prefix code and put

    f_x(n)=code(x restricted to n+1),
    K_x={z:no n has z on [n,f_x(n))=0 and z(f_x(n))=1},
    z=Psi_(f_eta)(e),
    F=<A,z> <=_c D.

The map Psi is the canonical homeomorphism onto K_x that inserts
zero at a forbidden splitting position and otherwise consumes
the next input bit. The endpoints f_x(n) are even and greater
than n for every x. The map (x,e) |-> Psi_(f_x)(e) is continuous:
a finite output uses only finitely many x-coordinates and input
bits.

[Dimension zero escape](dimension_zero_escape_for_terminal_hechler.md),
SHA-256 `9F518CF786D469940D53AFC2272365B06862AD2C582AF47DD1A3411D6C98EA28`,
establishes that F is a full-support relative Cohen factor over A
and that this reader fails universal comparison persistence.

**Theorem 1.** Under the stated preparation,

    F forces B/G_F has precaliber omega_1.

The preparation here is stronger than b,cov(M)>omega_1. No claim
is made that the proof works under those two inequalities alone.

## 2. Random parameters also escape terminal dimension zero compacts

**Lemma 2.** Let nu be an M-coded Borel probability measure on
Baire space that vanishes on every set of Hausdorff dimension zero.
Let x be nu-random over M and let d be full Hechler over M[x].
Then no compact dimension-zero set coded in M[d] contains x.

The proof of the dimension-zero escape theorem supplies, for each
old terminal compact name and each finite terminal stem t, an
M-coded analytic set A_t of dimension zero with the following
property. If a full Hechler condition with stem t forces a
preterminal point y into that compact name, then y belongs to
the full interpretation of A_t. The derivation of A_t does not
assume that y dominates M. Domination is used only at its final
step to exclude y from A_t.

Here use randomness instead. Each A_t has nu-measure zero and
has an M-coded Borel nu-null envelope, since analytic sets are
measurable for the completed measure. Randomness excludes x from
all these sets. Totalizing a compact name off its supporting old
condition and applying the full Hechler truth lemma gives the
same contradiction as before.

Apply the lemma to a=floor(d/2) as well. The compact formulation
of the parity test then shows that K_x has no meager cover coded
in M[d]. This formulation applies to arbitrary preterminal x:
the construction of its compact A(G,s,L), the separated covers,
and the parity equivalence use only the finite prefix code and
the exact Hechler-times-Cohen factorization. They do not use
that x itself was added by Hechler forcing.

Consequently, if e is Cohen over M[x,d], then

    Psi_(f_x)(e) is Cohen over M[d].                    (1)

Indeed, every M[d]-coded closed nowhere-dense set has a relatively
nowhere-dense intersection with K_x, by the endpoint local-to-global
capture theorem. A K_x-Cohen point avoids all those intersections.

## 3. The random comparison has strong caliber

We use strong caliber to mean indexed caliber (omega_1,omega_1),
with one condition below an uncountable subfamily.

**Lemma 3.** Under MA_(omega_1)(sigma-linked), every separable
probability algebra has strong caliber.

Given positive elements a_alpha, thin so that their measures are
greater than 2 epsilon for some epsilon>0. Let P consist of the
finite subsets w of omega_1 for which

    measure(meet_{alpha in w} a_alpha)>epsilon,

ordered by reverse inclusion. This P is sigma-linked. Its finite
meets lie in a separable measure metric space. Around any such
meet choose a metric ball so small that the intersection of any
two elements in the ball still has measure greater than epsilon.
A countable metric base partitions P into linked classes.

In RO(P), the tail joins of the singleton conditions stabilize
at a positive value, by ccc. Below a condition under that value,
the requirements to include an index above beta are dense for
every beta<omega_1. The forcing axiom supplies a filter meeting
them. Its union I is uncountable, and all finite meets of the
a_alpha, alpha in I, have measure greater than epsilon. Their
complete meet has measure at least epsilon. One way to check
the last assertion is to approximate the infimum of the finite
meet measures by a sequence of finite meets; the resulting
countable intersection realizes the complete meet modulo null
sets. It is the required common positive bound.

Random forcing is omega^omega-bounding. Directly, for a name g,
choose at input n a finite collection of integer decisions with
total measure greater than 1-2^(-n), and let h(n) exceed all the
selected values. The measure of infinitely many failures is zero,
so h is an old eventual bound. It follows that random forcing
preserves b>omega_1: bound each member of a named omega_1-family
by an old function, then use the ground bounding number.

In any model with b>omega_1, full Hechler forcing has strong
caliber, by making stems equal, bounding the omega_1 bounds
eventually, and making their finite exceptions equal on an
uncountable subfamily.

Strong caliber is preserved by two-step iterations. To see this,
start with an uncountable family (p_alpha,q_alpha). A positive
tail-join condition forces uncountably many p_alpha into the
first generic. Apply the forced strong caliber of the second
forcing to the corresponding q_alpha. Choose names for its
uncountable set and common bound. For uncountably many possible
indices alpha, choose a first-stage condition below p_alpha
forcing membership in that set. Strong caliber of the first
forcing gives one condition below an uncountable subfamily of
these witnesses. Together with the named second bound it extends
the corresponding original iteration conditions.

Thus, for any measure nu as in Lemma 2,

    S_nu=RO(Random_nu*H_d^full*Cohen_e)                 (2)

has strong caliber in M. Its probability algebra is separable
because nu is a Borel probability on a Polish space. The final
Cohen forcing is a fixed countable poset, so its product with
the preceding strong-caliber forcing retains strong caliber.

## 4. Preserving a selected two-step Boolean diagram by a measure

Use the abstract presentation

    D=RO(H_eta*H_d^full*Cohen_e).

**Lemma 4.** Let E be a Boolean subalgebra of D of size at most
omega_1 and L at most omega_1 specified countable-join identities
between its elements. After adjoining the prescribed finite
computations of z=Psi_(f_eta)(e), there is a measure nu as in
Lemma 2 and an injective Boolean map

    phi:E -> S_nu

preserving L. Specified old terminal conditions keep their
meaning, and the selected z-prefix values become the actual
prefix values of Psi_(f_x)(e) in S_nu.

Here are the preservation details. Choose countable normalized
antichains representing each selected Boolean element and its
complement, and maximal antichains refining each selected join
identity. Normalized conditions have the form

    (p,s,dot h,t),

where p is first Hechler, s is the terminal Hechler stem, dot h
is a nice first-stage name for its bound, and t is the final
Cohen stem. Choose the antichains for z-prefixes using its finite
continuous computations.

After the first Hechler generic, a selected maximal D-antichain
becomes a countable maximal antichain of H*Cohen. Membership
flags, bound coordinates, and countable well-founded-tree ranks
certifying its maximality can all be decided by selected first
Hechler antichains. There are only omega_1 of these first-stage
antichains. The rank construction is the same as in
[ranked evaluations](ranked_evaluations_two_hechler_quotients.md),
SHA-256 `60DD4D5699A1619622ECE82FDB4F6069675B1AECF3E1BEFC20F9D544C6445E80`.
The extra Cohen stem changes compatibility only by a finite
string test, so the maximality counterexample tree is still
countable and has the same kind of ordinal-rank certificate.

Also retain positivity witnesses. For every selected normalized
condition include its first-stage condition. For every compatible
finite tuple of selected normalized conditions, choose a first
Hechler condition witnessing compatibility of the first parts
and the finitely many terminal-bound inequalities on the longest
terminal stem. Cohen stems must also be comparable. There are
at most omega_1 such positive witnesses.

Apply Corollary 3 of
[Frostman measures for selected antichains](frostman_measures_for_selected_hechler_antichains.md),
SHA-256 `A0556D882B3F4B3B7E113D13F980F4F6E1D21232BFA3722A38D09296FB67D107`,
to these antichains and positive witnesses. The resulting nu
annihilates dimension-zero sets. Its random real evaluates all
selected names consistently. Each finite consistency or rank
inequality follows from compatible original decisions. The
evaluated ranks certify maximality even in full H*Cohen after
the random real. Each selected positive witness has positive
nu-measure, so selected finite compatibilities stay positive.
An originally incompatible tuple cannot become compatible: its
finite integer decisions would give an original compatibility
witness.

Define phi by taking the joins of the reinterpreted representing
antichains. Preserved complements, finite compatibilities, and
the maximal antichains for the join identities give exactly the
injective Boolean map and join preservation, as in the selected
diagram proof of
[the comparison criterion](cohen_persistence_in_countably_dense_first_stage_comparisons.md),
SHA-256 `6F051BEEC9A6F492BB69C41E3E9ABB88B222D6A619FA7E61A02CC6D646994756`.

## 5. The quotient D/F has precaliber omega_1

We give the transfer argument, including possible loss of support
in the comparison. Start with an F-name for an omega_1-family of
positive D/F conditions below an arbitrary a_0>0 in F. For each
index choose an F-condition a_alpha<=a_0 deciding a positive
representative, and choose a positive D-element x_alpha below
that representative and below a_alpha.

For each nonempty finite u subset omega_1 put

    p_u=pi_F(meet_{alpha in u} x_alpha).

Construct a small Boolean diagram containing these values, the
x_alpha, and the a_alpha. For each of its F-elements choose a
countable join representation by old-terminal/z-prefix
rectangles, adjoin those rectangles and identities, and repeat
countably often. Its size remains at most omega_1.

Apply Lemma 4 to obtain nu and phi. By (1), the pair (d,z) in
S_nu is generic for the specified old H*Cohen algebra F over M.
It therefore defines a complete Boolean homomorphism j:F->S_nu.
The retained rectangle identities ensure that j agrees with phi
on all F-elements of the diagram.

Strong caliber of S_nu gives an uncountable ground index set I
and r>0 below phi(x_alpha) for alpha in I. Consequently r is
below j(a_alpha) for all alpha in I and below j(p_u) for every
nonempty finite u subset I.

Let k be the join of the kernel of j. The restriction of j to
F below not k is a complete embedding onto its range. Project r
up to that complete range and pull the projection back to h in
F below not k. Then h>0, h<=a_alpha for every alpha in I, and
h<=p_u for every finite nonempty u subset I. Thus h forces all
the selected x_alpha to survive in D/F and every finite meet
to survive. It forces an uncountable centered subfamily of the
original named family. Since a_0 was arbitrary,

    F forces D/G_F has precaliber omega_1.             (3)

This proof uses random comparisons with (1). It does not restore
the failed Cohen comparison-persistence assertion.

## 6. Old Hechler splitting axioms in a ccc extension

The rest of the actual quotient can also be controlled.

**Lemma 5.** Suppose b^M>omega_1, W is a ccc forcing extension of
M, and cov(M)^W>omega_1. For the fixed old poset R=H^M,

    W satisfies coneFA_(omega_1)(Split(R)).             (4)

Work in W. The old poset and its finite splitting systems remain
sigma-centered: their finite stem types still form a countable
centered cover. Refine any given omega_1 dense sets in a cone of
Split(R) by countable maximal antichains. The old bound functions
in all their leaves form a W-family of size at most omega_1.

Ccc covering places this family inside a family of old functions
of size at most omega_1 belonging to M. For clarity, choose names
enumerating the W-family. Each coordinate has only countably
many possible old values, and their union over omega_1 coordinates
is the required old cover. The assumption on b^M gives a single
g in M eventually above all those functions and the prescribed
starting leaf bounds.

The old countable Hechler poset H_g, with bounds the finite
upward modifications of g, is a subposet of R. The downward
closure of each selected splitting antichain meets Split(H_g)
densely. Given a compatible member, raise the heights by leaf
repetition and take the longer legal stem and a common finite
upward modification of g at each leaf. These are all old
conditions. A starting cone is handled in the same way.

The countable forcing axiom supplied by cov(M)^W>omega_1 now
gives a filter meeting these dense sets in Split(H_g). Its
upward closure solves the original instance. This proves (4).
The argument is the selected-antichain calculation of
[the weaker Hechler axioms note](weaker_hechler_axioms_and_preparation.md),
SHA-256 `360E2D2D21C67C9AD6B81CF83DA10D8007DD1937984E2CEBD76DA5AF3B3FDFE5`,
with ccc covering supplying an old bound g. It does not claim a
forcing axiom for full H^W.

## 7. The remaining quotient B/D

Apply Lemma 5 to W=M[eta]. This extension is ccc. One ordinary
Hechler step gives cov(M)^W=c^M>omega_1. The category conclusion
is Theorem 2.5 of
[Brendle, Judah and Shelah](https://arxiv.org/pdf/math/9211202),
with the ordinary-Hechler version indicated after their Main
Lemma 1.2. The continuum is unchanged by one Hechler step: its
size is c^M, and its nice real names number at most (c^M)^omega=c^M.

In W, the first remaining forcing adding kappa is exactly R=H^M,
not full H^W. It forces kappa new over W, and all its finite
powers are ccc. Its raw fresh-branch trace u in the subsequent
full Hechler real d therefore satisfies the hypotheses of
[the branching evaluation theorem, Theorem 3](branching_forcing_criterion_for_fresh_endpoints.md),
SHA-256 `AEC7F456F4D552EEC91245BD3E1421DB00F59593F1358B8ABDDA364911B0CA36`.
Theorem 3 and (4) give precaliber omega_1 for the full quotient
over W[d,u]. Normalization of the relative Cohen generator
does not change this model: W[d,u]=W[d,e]. Therefore, in the
original notation,

    D forces B/G_D has precaliber omega_1.             (5)

## 8. The actual mixed quotient and the remaining scope

Factor B/G_F through its complete intermediate algebra D/G_F.
By (3) and (5), both successive factors have precaliber omega_1.
Two-step iterations preserve that property: first choose a
condition forcing uncountably many first coordinates into the
generic, select a centered second-stage subfamily, and apply
first-stage precaliber to conditions witnessing membership in
that selected family. Every finite set then has a common
iteration extension. Hence

    F forces B/G_F has precaliber omega_1,

proving Theorem 1 for the actual factor inside B.

The factor which defeats universal Cohen comparison persistence
is therefore Knaster-good under MA_(omega_1)(sigma-linked). It
does not give a counterexample to the quotient property under
that preparation. The new method uses a measure that preserves
the selected diagram and annihilates the particular capture sets
associated with this reader.

No corresponding annihilation theorem is proved here for an
arbitrary mixed Cohen reader. Nor is closure through all later
amalgamations and category-covering stages established. Those
requirements of the full repair remain open.
