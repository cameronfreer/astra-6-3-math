# Constructible cuts for finite-rank determinacy

The [first bad game audit](meadows-first-bad-audit.md) only needs, for each standard pair of finite games, a common constructible cut with enough determinacy and ordinal rankings of well-founded trees. The following proof gives this assuming KP with full Set Induction and
\[
     \text{for each standard }m,\quad
       L\text{ has at least }m+1\text{ infinite initial ordinals}.
     \tag{C}
\]
This condition is read one standard integer at a time. Neither Choice nor Power Set is an additional hypothesis for this cut argument. A separate coding assumption is used to enumerate arbitrary elements of the model in the diagonal argument.

## 1. How to obtain (C)

Any initial ordinal in the ambient model remains initial in its constructible universe. Thus it suffices to find arbitrarily long standard finite chains of distinct infinite ambient cardinals.

Assume Power Set and \(\mathrm{KWP}_s\) for some fixed standard finite \(s\), where every set injects into \(\mathcal P^s(\alpha)\) for some ordinal \(\alpha\). The case \(s=0\) is ordinal-form Choice. For any infinite initial ordinal \(\lambda\), take such an injection
\[
             \mathcal P^{s+1}(\lambda)\hookrightarrow
                       \mathcal P^s(\alpha).
\]
If \(\alpha\) injected into \(\lambda\), iterating direct image of subsets \(s\) times would give an injection
\(\mathcal P^{s+1}(\lambda)\hookrightarrow\mathcal P^s(\lambda)\), contrary to Cantor. The direct-image graphs exist by bounded Separation with the indicated powersets as parameters. Thus there is an initial ordinal above \(\lambda\), for example the least ordinal not injecting into \(\lambda\). Full Set Induction permits this least-ordinal argument without unbounded Separation. Starting at \(\omega\) gives (C).

Ordinal-form Choice and the existence of every standard finite iterated powerset of \(\omega\) also suffice, even without general Power Set. The cardinalities of these sets are then strictly increasing initial ordinals. In this case, take the least ordinal into which each set injects. A subset of an ordinal has an ordinal order type by recursion along that ordinal in KP, so the least such ordinal is equipotent to the set.

## 2. Regular successor cardinals in the inner universe

Now reason in the constructible universe of the auxiliary model. It satisfies KP and \(V=L\). For KP in \(L\) see [Mathias, *The Strength of Mac Lane Set Theory*, proof of Proposition 5.4](https://www.sciencedirect.com/science/article/pii/S0168007200000312). Full Set Induction relativizes to \(L\) by transitivity. There is no use here of an assertion that Power Set holds in \(L\).

We record a few elementary points about KP.

* For an infinite initial ordinal \(\lambda\), finite products and finite sequences of \(\lambda\) have cardinality \(\lambda\). The usual Gödel pairing proof needs only ordinal recursion. Order pairs first by maximum coordinate, then lexicographically. The predecessor order of a pair below \(\lambda\) embeds as an ordered subset of a lexicographic triple product of a smaller ordinal. It therefore has an ordinal type. By induction on infinite cardinals that triple product has cardinality less than \(\lambda\), with the finite case immediate. Hence the predecessor type is below \(\lambda\), giving the injection of pairs. Iteration and coding the length give the finite sequence bound. Ordinal arithmetic and the specified recursions are available in KP.
* For infinite \(\beta\), \(|L_\beta|\leq|\beta|\). One explicit surjection uses finite terms whose nodes specify an earlier level \(\eta<\beta\), a formula number and the terms for the parameters used in a definition over \(L_\eta\). Every element has a term by induction on the stage of first appearance. Finite evaluation tables can be checked using the set hierarchy up to \(\beta\) and the satisfaction relations for its levels. These are available by KP's set satisfaction and \(\Sigma_1\)-Collection. The terms are coded by finite sequences from \(\beta\times\omega\). Taking the least code gives the injection. In particular every constructible set admits an injection into an ordinal.

Let \(\kappa=\lambda^+\) be an existing successor of an infinite cardinal in this inner universe. It is regular there. If \(f:\gamma\to\kappa\) were cofinal with \(\gamma<\kappa\), each \(f(i)\) would inject into \(\lambda\). Bounded Collection gathers a set of witnesses because being such an injection is bounded in its arguments. Well-order that set and choose its first applicable witness at each \(i\), by bounded Separation on the product. Mapping an ordinal to its first covering index and its image under that index's injection would inject \(\kappa\) into \(\gamma\times\lambda\), a contradiction. Thus regularity requires no unrestricted Collection.

## 3. The theory of \(L_\kappa\)

For every such \(\kappa\), \(L_\kappa\) satisfies ZFC without Power Set, with the Collection scheme. We need only standard instances.

For a fixed finite subformula-closed list \(F\), take the least-witness functions over the **set** \(L_\kappa\) for its existential formulas. Use a fixed well-ordering of that set. The graphs are sets by bounded Separation, since all quantifiers in the relativized formulas are bounded by \(L_\kappa\) and the arities are fixed. For each \(\beta<\kappa\), their values on tuples from \(L_\beta\) have stages bounded below \(\kappa\), by regularity and \(|L_\beta|<\kappa\). The map assigning the least higher stage accommodating the values is a set by bounded Separation on \(\kappa^2\), using the set hierarchy below \(\kappa\) as a parameter. Iterate this map through \(\omega\). The supremum \(\delta\) is below \(\kappa\), and \(L_\delta\) agrees with \(L_\kappa\) on \(F\) by the witness criterion. The starting stage may be as high as desired below \(\kappa\).

For Separation with set \(a\) and parameters, reflect the required formula above their stages. The desired subset of \(a\) is definable over \(L_\delta\), hence belongs to \(L_{\delta+1}\). For Collection reflect the corresponding existential formula. The set \(L_\delta\) itself supplies the bound on the witnesses. The basic closure axioms hold at this limit level, and Foundation holds by transitivity and the background induction. Constructibility and the canonical order give Choice. Equivalently, the finite-term coding argument above is available internally after Separation and Collection. This proves the stated fragment.

## 4. The required powersets in the cut

Write \(\lambda_0=\omega,\lambda_1,\ldots,\lambda_{m+1}=\kappa\) for the first \(m+2\) infinite initial ordinals of the inner universe. For \(i<m\), every subset \(y\) of \(L_{\lambda_i+1}\) that belongs to \(L_\kappa\) is already an element of \(L_{\lambda_{i+1}}\).

To see this, work still in the inner universe. Choose \(\eta<\kappa\) above all parameters with \(L_\eta\) satisfying the fixed finite basis for KP with \(\Pi_1\)-Foundation and Infinity, and \(V=L\), by Section 3. In this set structure take an elementary hull of \(y\) and the elements of \(L_{\lambda_i+1}\) pointwise. A finite hull for the indicated finite basis is sufficient. Its size is at most \(\lambda_i\) by finite term coding. It exists by bounded Separation over \(L_\eta\) with the Skolem-function graphs as parameters, since finite evaluation tables lie in a fixed set of finite sequences. It is extensional and collapses in KP, being a substructure of a transitive set with its inherited rank function. See [Mathias, Corollary 3.16 and the condensation argument of Proposition 5.1](https://www.sciencedirect.com/science/article/pii/S0168007200000312).

The collapse fixes every element of \(L_{\lambda_i+1}\), by transitivity of that generating set, and hence fixes \(y\). The image is transitive and satisfies the finite basis and \(V=L\), so it is \(L_{\bar\eta}\). Its cardinality is at most \(\lambda_i\), giving \(\bar\eta<\lambda_{i+1}\). This proves the bound on \(y\).

It follows inductively that \(X_i=(\mathcal P^i(\omega))^{L_\kappa}\) exists and belongs to \(L_{\lambda_i+1}\) for \(i\leq m\). The base \(X_0=\omega\) is immediate. Every \(L_\kappa\)-subset of \(X_i\) lies in \(L_{\lambda_{i+1}}\) by the bound just proved, since \(L_{\lambda_i+1}\) is transitive. Thus
\[
        X_{i+1}=\{y\in L_{\lambda_{i+1}}:y\subseteq X_i\}
           \in L_{\lambda_{i+1}+1}.
\]

Each fixed arithmetic game on bits has some standard finite Borel rank. Choose \(m\) sufficiently large for both games of the stage. Their tree of finite plays is countable and can be coded on \(\omega\). The finite powersets above, together with the closure under ordinary set operations in \(L_\kappa\), supply the finite iterates required in [D. A. Martin, *Determinacy of Infinitely Long Games*, Theorem 2.3.7(a), p. 96](https://www.math.ucla.edu/~dam/D.A._Martin_Determinacy_of_Infinitely_Long_Games.pdf#page=97). The same cut has ordinal ranks for its well-founded trees. Both signs therefore have a common setting for the first bad game argument.

All applications of regularity and all choices of hulls in Sections 2–4 are inside \(L\). An ambient model may regard these cardinals as singular or even countable. What transfers out is the ordinal rank certificate on a fixed arithmetic tree, whose domain and edge relation are absolute between the cut and the ambient universe.
