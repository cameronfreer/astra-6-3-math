# A tail-intersection obstruction to a global ordinal-set index

28 November 2026. Strategy 5. Direct set-forcing lemma. This is an indexing prototype, not an all-ground counterexample.

## 1. Setup

Work in L. Let kappa be regular with kappa^{<kappa}=kappa, and force with

    P=Fn(kappa times kappa^+,2,<kappa).

Write G for the generic matrix and g_alpha for its alpha-th column, alpha<kappa^+. For beta<kappa put

    A_beta=G restricted to ([beta,kappa) times kappa^+),
    M_beta=L[A_beta],
    N=intersection_(beta<kappa) M_beta.

Every M_beta is an actual set-forcing ground of L[G]. The omitted beta rows form a set forcing, and the product decomposition is literal. The forcing P is <kappa-closed and kappa^+-cc. It preserves the cardinals and, under GCH, has 2^kappa=kappa^+ in its extension.

Every g_alpha belongs to every M_beta. Its tail is read from A_beta, and its initial segment of length beta belongs to L because P adds no sequences of ordinals of length below kappa. This assertion is membership, not uniform availability of all the initial segments as an indexed family.

## 2. Every common ordinal set omits an entire column

Fix any set of ordinals X in N, say X subseteq theta. For each beta<kappa choose an old name tau_beta for X for the tail-beta forcing, and a condition p_beta in G forcing tau_beta=tau_0. The name tau_0 can be any fixed old P-name for X.

The union of the column supports of the p_beta has cardinality at most kappa in the extension. Choose alpha<kappa^+ outside that union. Indeed, all but at most kappa columns can be used here.

Factor P into the alpha-th Cohen factor and the product of the other columns. Put

    K=L[G with column alpha omitted].

Every p_beta lies entirely in the second factor. Its image in the quotient over K is therefore the top condition of the alpha-th factor. Consequently, over K that top condition forces tau_beta=tau_0.

For any bounded subset b of kappa, choose beta with b subseteq beta. The bit-flip automorphism supported on b in column alpha fixes tau_beta, because that name uses only rows at or above beta. Applying the automorphism to the forced equality shows that the top condition forces tau_0 to equal its own transform.

Thus the name for X is invariant, as a forced value, under every bounded bit flip of the alpha-th Cohen factor. Those flips witness weak homogeneity of Add(kappa,1): for two conditions, the coordinates on which their assignments disagree form a bounded set, and flipping those assignments makes the conditions compatible.

For each xi<theta, invariance therefore makes its membership Boolean value either zero or one. Otherwise conditions forcing opposite values could be made compatible by a flip which preserves the value. Separation in K now constructs X from the set of xi whose membership is forced. Hence

    X belongs to K.

But g_alpha is Cohen-generic over K and is not in K. Since L[X] is contained in K,

    g_alpha notin L[X].

It follows that no ordinal-set member X of N constructibly generates N, or even contains all the columns in L[X].

The proof does not assert that a name for X subseteq kappa^+ has support of cardinality below kappa^+. Such a ccc shortcut would be invalid. The small set is the union of the supports of the kappa many CONDITIONS witnessing agreement of the tail names.

## 3. N satisfies ZF but has no well-order of its kappa-subsets

For each fixed beta, all later A_gamma, gamma>=beta, are uniformly obtained by restriction of A_beta. Therefore N is definable inside M_beta, by the same class condition

    x belongs to L[A_gamma] for every gamma in [beta,kappa).

The class L[A_gamma] is absolute between these transitive universes. So these definitions identify the same N in every M_beta.

This gives ZF directly. It is transitive, contains all ordinals, and is closed under the elementary set operations. For any ordinal eta, the set V_eta intersect N is formed in every M_beta by its internal definition of N, and is the same set in all of them; hence it belongs to N. Separation, power set, and replacement for a fixed formula relativized to N are formed in the same way in each M_beta. This proves the requisite axioms in N. No choice function is inferred.

Suppose N had a well-order of P(kappa)^N. All the old L subsets of kappa belong to N, while P(kappa)^N is contained in P(kappa)^{M_0}. The surrounding cardinal-preserving models have 2^kappa=kappa^+, and N has the same cardinals as L: a new N bijection collapsing an old cardinal would also collapse it in M_0. Hence an N enumeration of P(kappa)^N can be indexed by kappa^+.

Code that enumeration by an ordinal set X subseteq kappa^+ using a fixed constructible pairing function. Then every g_alpha belongs to L[X]. This contradicts Section 2. Thus N has no well-order of P(kappa)^N.

One can also form in N the sequence of bounded-difference orbits of the columns. Each such orbit and the whole indexed orbit sequence are determined by every tail A_beta, since the omitted prefixes range over old bounded subsets. What cannot be uniformly selected in N is enough representatives to well-order all its kappa-subsets.

## 4. Relation to the HOD coding source

For kappa=omega, this is the tail matrix used in McAloon's example of a set-forcing extension whose omega-th HOD has no well-order of its reals. Williams' exposition, following Zadrożny Section 6, is at:

https://juliakw.net/2019/12/04/omegath-hod.html

The exposition first codes the successive tails with separated self-encoding forcings, then keeps a diagonal selection of their coding levels to arrange HOD^n=L[B_n]. The source's assertion that an arbitrary X subseteq omega_1 in the Cohen extension has countable column support is insufficient as written. Section 2 gives the needed omitted-column conclusion using the tail representations instead. It is a proof of the tail lemma, not a fresh verification of every coding and preservation claim in that source.

The example matters because a set global generator is compatible with a limit of designated grounds having no global ordinal-set generator and failing Choice. It also marks a sharp difference from our countably distributive diagonal-column limit, where the intersection was itself a ZFC ground.

## 5. All-ground limitation

L remains a self-HOD set ground of L[G], and also of any set-forcing intermediate or extension used in the bounded coding example. The set family of designated nonself grounds does not control all grounds.

More generally, strong downward directedness supplies a ZFC ground below a set family of grounds. A ZF intersection failing Choice does not preclude such a lower ground; it only means that the intersection itself cannot be that ZFC ground. The lemma therefore supplies a genuine nonuniform-index limit, but no counterexample to the original implication.

