# Descending an Fσ witness through a forcing product

Work in a ground model of ZFC, with reals in Cantor space. Represent an Fσ set by a sequence of binary trees whose branch sets cover it. There are two descent arguments with different hypotheses.

## A fixed old trace

Suppose a condition p in a countable forcing forces a sequence of trees (T_n), and for each ground real y, p decides whether y belongs to their union of branch sets. Then the set of ground reals for which p forces membership has an Fσ code in the ground. For q below p let S(n,q) consist of the strings that q forces to belong to T_n. These are ground trees. The desired code lists S(n,q) for all n and q below p. Indeed, for a positive y one can strengthen p to decide a successful index n. Conversely, membership of y in [S(n,q)] implies q forces membership in [T_n], so the decision by p must be positive. This proof also works with a countable dense subset below p. It gives exactly the trace and allows it to be empty.

## A witness shared across two generics

Here the forcing P can have any size. Let a left P-name y denote a real and let a right P-name c denote an Fσ code. Suppose a condition in the product forces y_left to belong to the set given by c_right. Strengthen to a rectangle (p,q) and decide a single successful index j. In the ground let S consist of the finite strings that some extension of p forces to be initial segments of y. The tree S contains the empty string and every node has a successor, since a condition can decide one more bit. Choose its leftmost infinite branch z in the ground.

For each s in S choose a condition below p forcing that prefix. If any extension of q forced s absent from the right tree T_j, those two conditions would form a product condition contradicting the choice of (p,q). Thus q forces every ground prefix of z into T_j, and forces z into [T_j]. In particular, if two copies of a name for a nonempty Fσ set have equal interpretations in the product, some condition forces the set to contain a particular ground real. Applying the argument below any starting condition gives dense local witnesses under the corresponding global product hypothesis.

For a fixed old input x and a Π¹₂ relation Q, it suffices that q forces the right code to be contained in Q_x and that a left witness belongs to the right code in the product. The preceding proof and Shoenfield absoluteness then give Q(x,z) in the ground. Separate exact presentations in the two single extensions give only part of this hypothesis. Their inclusions into Q_x persist by Π¹₂ absoluteness, but the assertion that the right code covers every Q_x-witness has the form Π¹₃. A left witness is generally a new real over the right extension. Establishing coverage for even one such witness would suffice. The argument makes no claim that the property of being Fσ in an ambient analysis alone supplies this coverage.
## Descent of the whole set

Suppose P has a countable dense subset D and P × P forces that both copies of an Fσ name c define the same set in the product extension. Then there is one ground Fσ code b such that P forces c and b to define the same set, including on new reals. There is no need to select names for witnesses in advance.

For each natural number j and each q in D, form the ground tree S(j,q) of strings q forces into T_j. Let b list all these trees. To prove the forward inclusion, start below a left condition forcing a name y into c. By product equality, strengthen in the product to (p,q) forcing y_left into the j-th right tree, with q in D. As in the rectangle argument, every prefix possible for y below p is in S(j,q). Hence p already forces y into [S(j,q)] on the left. The argument works below every proposed countercondition.

Conversely, suppose a left condition forces y into [S(j,q)] and outside c. Pair that condition with q on the right. There y belongs to the right tree, because q forces every node of S(j,q) into T_j. The left nonmembership assertion is arithmetic in y and the interpreted sequence of trees, so it still holds in the product. This contradicts equality.

The countable density assumption can be dropped for the conclusion giving a ground family of closed sets indexed by D × ω. It cannot be dropped for a ground Fσ code in general. Collapse the ground reals to be countable, and let c enumerate their singletons. Its two product interpretations coincide. If a ground Fσ code represented c after forcing, the code would contain every ground real. Its complement is a ground Gδ set, whose nonemptiness is absolute by the tree test for analytic nonemptiness. Thus the code would still contain every real after the collapse, including the new reals, a contradiction.

The approximate-code construction for ground traces is the rank-two instance of Stern's lemma. Carl, Schlicht and Welch give the general translation in Lemma 5.5. Their Proposition 5.9 assumes an absolutely Δ¹₂ definition of the Fσ set. The present witness predicates are Π¹₂ and need not have an absolute definition of the other polarity. [Carl, Schlicht and Welch, sections 5.2–5.3](https://arxiv.org/pdf/2207.08754#page=25)
## Failure for a fixed Π¹₂ witness predicate with Gδ sections

The ground-witness conclusion for arbitrary forcing already fails one Borel class away. Work over L and collapse the cardinality of its reals to ω with finite conditions. For any input x use the same predicate Q(x,y) given by y ∉ L. This is Π¹₂, since membership in L for reals is Σ¹₂. In the extension enumerate the old reals as (r_n). The intersection over n of the open sets 2^ω minus {r_n} gives a nonempty Gδ code for Q_x. Both generics enumerate exactly the same ground set. Thus their Gδ codes still agree on every real in the product extension, and both codes still define Q_x there. No ground real witnesses Q.

This example tests the proposed descent even when x is fixed, both single extensions have exact codes, and the product preserves exactness. A different way to obtain a witness remains available here: a Cohen real over L already suffices. In particular failure of ground-witness descent does not itself obstruct finite-fragment transfer.
