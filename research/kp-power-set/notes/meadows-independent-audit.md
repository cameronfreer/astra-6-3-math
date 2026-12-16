# Audit of the diagonal game argument

I checked [the 12-page TeX draft](output/pdf/meadows-games/diagonal.tex) against the definitions and proof obligations in Glazer and Meadows, Martin and Mathias. I found no mathematical obstruction to the main implication. My checks below are independent mathematical arguments, with no claim of formal verification. I would make the conventions on arithmetic oracles and partial truth explicit before circulation.

## Which claim the proof resolves

Write \(U\) for an arbitrary axiom set of bounded quantifier complexity in the pure membership language. Suppose KP includes Infinity and the entire Set Induction scheme with parameters. Write \(\mathrm{KPC}\) for KP with every set injectable into an ordinal. The draft supplies a pair of incompatible bi-interpretable deductively closed extensions of
\[
               T=\mathrm{KPC}+\mathrm{Power\ Set}+U
\]
whenever \(T\) is consistent. The very same pair extends \(\mathrm{KP}+U\). Consequently tightness of \(\mathrm{KP}+U\) rules out consistency of \(\mathrm{ZFC}+U\). In particular no instance of the proposed implication about \(V=\mathrm{HOD}\) and the Ground Axiom has both a true tightness hypothesis and a consistent target. This is also sufficient for the application to \(\mathrm{MOST}+\mathrm{Ind}\), since its added axioms have a common finite complexity bound. [Enayat, Definitions 1.3 and 2.1](https://arxiv.org/pdf/1702.07093) give the relevant notion of tightness. [Glazer and Meadows, pp. 5–6, 20–21, 36–37 and 55](https://arxiv.org/pdf/2610.41862) specify the induction and quantifier conventions, the enumeration theorem, the last step recovering objects from ordinal codes and the formulation of \(\mathrm{MOST}+\mathrm{Ind}\).

This conclusion leaves open whether there are tight bounded extensions of KP incompatible with the extra axioms used here. The draft also treats each *fixed* finite Kinna–Wagner level.

## The three uses of syntax

1. For \(U\) the uniform truth predicate \(\mathrm{Tr}_k\) needs correctness only at each standard input separately. For a fixed bound, use the bounded truth predicate on the final bounded matrix and prenex number-of-blocks recursion for the rest. Boolean combinations can first be converted to the next block bound. This requires no code for \(U\). If membership in the chosen syntactic class is expressed by admitting an equivalent normal form, take these normal forms as the input axioms. Deductive closure then gives the originals.
2. The diagram construction uses ordinary prenex blocks with a *quantifier-free* final matrix and an extra predicate for rank comparison. Its internal syntactic manipulations must be justified even on nonstandard formula codes. The bound \(d\) is standard and the rank relation in the diagram is required to agree with its fixed set-theoretic definition. At an arbitrary internal code, the truth operation in the class model is comparison of finite computation tables followed by this fixed number of quantifier blocks. This is a different assertion from external Tarski satisfaction for nonstandard syntax.
3. In the diagonal selection, the syntax code \(z\) is numerical data for a recursive tree. There is no attempt to evaluate an arbitrary formula in the ambient universe by this procedure. Interpretation of the subformulas of the test is done by a candidate truth table over the *number-labelled diagram*. The application to a definable class diagram uses only a standard finite syntactic list.

One convention suffices throughout. Use primitive-recursive bijections with primitive-recursive inverses and PA-provable correctness for finite strings, pairing and single-move strategy coding. Use a primitive-recursive list of the schematic axioms and a provably fair query schedule. For example, at even stages introduce a fresh constant by asking \(\exists y\,(y=y)\). At odd stages ask the query with index given by the first coordinate of the pairing inverse, skipping malformed queries or unavailable parameters. For any internal query and stage the schedule then gives an occurrence above that stage. External fairness of an unspecified recursive schedule alone would not prove this in a nonstandard universe.

## Verifying the internal re-run of the class construction

Let \(W\models T\) be arbitrary. At each finite stage in \(W\) keep the earlier rank vector and the conjunction \(D\) of the matrices accepted so far. Finite-stage histories are unique. Realizability of the conjunction at the prescribed ranks suffices to continue. On a positive step, repeatedly minimize the next ordinal rank among all feasible continuations. Full Set Induction allows a least member of every nonempty definable class of ordinals. Induction on the tuple length gives the finite vector, even at a nonstandard length. No selection of an infinite family of realizing tuples is used.

With \(d\) fixed, finite conjunctions of matrices in \(\Pi_{d-1}\) admit a uniform merge. At each universal block unpack all the coordinates, using default values for unused coordinates. At each existential block the requisite finite tuple can be assembled by induction, one witness at a time. This works for internally finite lists because the predicates tested at that block are fixed partial truth formulas. The merge never requires Choice. Positive steps constrain all later realizations, and negative steps exclude the required witnesses for *all* realizations of the current ranks and conjunction.

For the definable quotient diagram \(N\), define quantifier-free truth on internal codes by evaluation tables in \(W\) with the class atomic diagram as oracle. An internal finite list of atomic entries has a common decision stage, by induction on its length. Thus this evaluation agrees with all sufficiently late realizations. At the next existential block, a positive answer supplies a tuple of representatives. Conversely a tuple witnessing the matrix in the class diagram forces its eventual truth and precludes a negative answer. Universal blocks use complementation. This is an external induction of length \(d\), each step comparing fixed partial truth predicates for *all* the internal inputs.

The assigned ranks are equal on equivalent labels and increase along the interpreted membership relation. Hence any nonempty subclass definable in \(W\) has a member of minimal assigned rank. This transfers every standard Set Induction instance to \(N\). For the remaining KP schemes one can require the bounded satisfaction predicate's compositional clauses, the basic tuple coding facts and one instance each of Separation and Collection for the predicate with its code and assignment as parameters. These are a finite collection of fixed truths of \(W\). Bounded satisfaction has a \(\Delta_1\) definition using a transitive closure and set satisfaction. \(\Delta_1\)-Separation follows by gathering witnesses to either side of its equivalent pair, and \(\Sigma_1\)-Collection by packing the extra witnesses. Correctness in \(N\) for each standard bounded formula follows by external induction on that formula. No uniform truth assertion for the proper class \(N\) is used here.

The image of the numeral constants exhausts the natural numbers of \(N\). If it failed to do so, a natural of least assigned rank outside the image would have an immediate predecessor also outside. After identifying the integers, each tuple of indices in \(W\) yields a tuple in \(N\), by induction in \(W\) on the length using the operation of appending an entry in \(N\). Conversely, tuples in \(N\) give tuples of least representatives in \(W\) by the same induction. The computation-table comparison for nonstandard quantifier-free matrices can now be performed between \(N\) and \(W\), and all \(d\) blocks use the tuple correspondence. This step is essential for restarting the algorithm in \(N\).

The reason no extra block of complexity is needed at a decision step is that the constraints and the proposed matrix are both \(\Pi_{d-1}\). A negative answer has the form
\[
 \neg\exists \bar z,\bar y\,
  \big[D(\bar z)\land \bar z\equiv_R\bar c\land
         \varphi(\bar z,\bar y)\big].
\]
For a positive answer include the extra conjunct \(\bar y<_{R,\mathrm{lex}}\bar b\) inside this same negated existential to test minimality. Rank comparison is atomic. These two formulas are \(\Pi_d\), so eventual truth transfers to the class diagram and then to the internal partial truth test in \(N\). The tuple of the actual new labels realizes the positive case. Induction on stages in \(W\) therefore recovers the same decisions in \(N\), assigning to each label its rank computed *in* \(N\). Equality with the ordinals first assigned in \(W\) is unnecessary.

Ordinal values can be read from these reconstructed ranks. To recover arbitrary objects with ordinal well-orderability, matching a relation on an ordinal against the reconstructed diagram gives an actual set by its original representative. The inverse of the given coding bijection witnesses a collapse, whose uniqueness follows by Set Induction. This argument does not assume that every internally well-founded relation in bare KP has a collapse or that the class diagram itself is a set.

## The first bad pair

Let \(a_n\) be the finite prefix of \(\mathrm{Tr}_k\) computed in the model performing the selection. The recursion appending one true or false bit is available by full induction. This gives each \(a_n\) without having a set of all true inputs. Since the tree \(S(z,n,a,j,r)\) uses only the syntax codes, a proposed diagram, a proposed satisfaction table for the finite tests and number witnesses, the formulas selecting the first bad sign \(b(z)\) and the bits of the least certificate real \(r(z)\) are fixed before specifying the formula for the enumeration. A tree rank is a set mapping nodes to ordinals, strictly decreasing on proper extensions. Only the strategy real needs to be constructible. Select it by minimizing first its stage of constructibility and then an ordinal code of a finite term at that stage. The rank certificate can lie outside \(L\).

Choose the enumeration bound for the formulas \(\mathrm{Tr}_k(i)\), \(b(z)=0\), \(t\in r(z)\), and the uniqueness and typing requirements. The fixed point forms the sign sentences and enumeration formula *after* this choice. Its only use in transferring truth is to specialize those fixed templates to a numerical value. In particular the assertion that the final enumeration works in the original universe was never included in the list. This resolves a possible circularity.

A standard bad pair gives a first bad pair that is standard, because the order has standard finite initial segments below every standard bound. The class model has the same selected sign and the same bits of \(r\) at **every** internal integer. Label \(0\) carries the odd numbers and the doubled bits of \(r\). A numeral \(m\) has label \(2m+2\). Consequently \(\chi(E)(t)=E(4t+2,0)\) really is \(r(t)\).

The test for this one pair mentions only standard formulas. Satisfaction at all integer assignments is a definable class in \(W\) by substituting the fixed definition of the diagram into each formula. Skolem functions for the remaining arithmetic tests are definable by least witnesses with a default outside their required domains. Full induction produces each finite prefix of that assignment as a set. All prefixes pass the recursive tree checks. Their ordinal ranks would give a nonempty definable class of ordinals without a least member, a contradiction. Merely having no *set* branch would not be enough for this step.

## Constructible cuts and determinacy

The preserved assumption on the strategy real is exactly what is needed here. Work for each standard fragment separately, in a single transitive cut of the auxiliary universe for both signs. [Martin, Theorem 2.3.7(a), p. 96](https://www.math.ucla.edu/~dam/D.A._Martin_Determinacy_of_Infinitely_Long_Games.pdf#page=97) gives determinacy for \(\Sigma^0_{i+3}\) games provided the \(i\)-th iterate of the game tree's power set exists over \(\mathrm{ZC}^-+\Sigma_1\)-Replacement. One can choose \(i\) larger than the ranks of both payoffs and their complements. The arithmetic description at *fixed* standard syntax is enough. The tree for the certificate uses the variable-code satisfaction table, whereas the actual payoff uses just those fixed tests.

In the ordinal-choice case take a successor cardinal \(\lambda\) of \(W\) above the necessary finite power sets. The injections of a hypothetical short cofinal sequence's entries into the predecessor cardinal can be chosen from a well-ordered power set by bounded Separation. This proves regularity by the product bound. For reflection into \(L_\lambda\) the entire hierarchy up to \(\lambda\), its satisfaction relation and a well-order of its domain are available as sets. Choosing first witnesses for a fixed subformula-closed list is then bounded, as is finding the next bounding level. A countable iteration yields a reflecting level. This proves the needed Separation and Collection schemes in the cut. A family of subsets of \(A\) lying in the cut is bounded in level of appearance if its ambient power set has size below \(\lambda\), giving the required internal powers. The argument does not need a single set coding all finite iterates.

For the finite Kinna–Wagner variant the following also suffices. Each ambient initial ordinal remains initial in \(L\). Arbitrarily many are obtained by injecting \(\mathcal P^{s+1}(\mu)\) into \(\mathcal P^s(\alpha)\) and using Cantor to rule out an injection \(\alpha\to\mu\). Within \(L\), KP suffices for regularity of existing successor cardinals. Bounded Collection gathers injections and the constructible order selects them. The finite elementary hull used to bound levels need only preserve a finite list ensuring extensionality and correct \(L\)-construction. Alternatively take the full internal Skolem hull of the indicated set model using its supplied satisfaction relation, coding finite terms on its Skolem functions and the generators. Its size is still bounded by the size of the generating set plus \(\aleph_0\). This version avoids specifying the finite basis. The collapse of this hull is available because the hull is a subset of a transitive set and thus has an inherited rank. [Mathias, Corollary 3.16 and proof of Proposition 5.4](https://citeseerx.ist.psu.edu/document?doi=9fe215c966039150c913da056cb99e677ee178a7&repid=rep1&type=pdf) cover the relevant collapse and the KP inner-universe fact. The coding in \(N\) for the finite Kinna–Wagner variant has the claimed depths. A Kuratowski pair of two \(C_s\) objects is \(C_{s+2}\), so the graph relation is \(C_{s+3}\).

If I wins in such a cut, a branch of the recursive tree would be a winning play against that strategy. The absence of a branch there gives an ordinal rank there, since a counterexample to well-foundedness would allow least successive extending nodes. The strategy is constructible, numerical computations are the same and rank inequalities persist in \(W\). The cut may be ill-founded externally. All the reasoning about ranks used in the contradiction is internal to \(W\).

## Replaying the strategies over weak finite fragments

Here is the detail I would add to the draft. Fix the arithmetic oracle formulas for \(B_j\) using **number codes** for all finite strings and computations. At a fixed fragment write \(H=L_\lambda\) for the common determinacy cut. The arithmetic reduct of each \(\mathcal M_{E_j}\), expanded by the diagram predicate \(Q\) on its integers, is isomorphic via the numeral labels to
\[
                (\omega^H,+,\times,\ldots,E_j)
\]
where the last relation uses the agreed pairing convention. This follows directly from the diagram test for \(e\) and the arithmetic operations. Hence the two structures agree on every *fixed arithmetic formula in the oracle language*, including the formulas for \(B_j\), even at nonstandard inputs. All finite computation codes can be supplied in \(H\). There is no need for the fragment model to prove induction for a formula mentioning \(Q\), or to collect the class \(Q\) into a set.

For the common input \(x(2n+j)=\tau_j(n)\), each resulting diagram satisfies \(x_{E_j}=x\) on every integer. Therefore
\[
 B_j(E_j)(n)=x(2q(x\mathbin{\upharpoonright}(n+1))+1-j)
            =E_{1-j}(n).
\]
If an object in the first model has label \(n\), its representative in the double interpretation is the internal numeral with numerical value \(2n+2\). Its *original label* is \(4n+6\). The formula in the draft correctly specifies the numerical value of the representative, so no change to the return map is required.

For each standard fragment the satisfaction claims about the two structures and the isomorphism assertions are fixed first-order statements. Thus they hold outside the auxiliary universe for its actual interpreted structures. A common ultrafilter over the standard fragments transfers both interpretations and both return isomorphisms. For computably enumerable \(T\) the two enumerations of axioms can be closed under the opposite translations simultaneously, with consistency witnessed at all stages by the same paired models.

## The sample consistency argument

In the metatheory, \(H_{\beth_\omega}\) has Power Set and full Separation by hereditary sizes. The standard elementary-substructure collapse over a transitive set of size at most \(\mu<\beth_\omega\) bounds the hereditary size of each witness to a bounded formula by \(\mu\), uniformly over an input set of size at most \(\mu\). This proves bounded Collection there. The least height \(\delta\) of a transitive model of Zermelo plus KP therefore exists. [Mathias, Theorem 5.27](https://citeseerx.ist.psu.edu/document?doi=9fe215c966039150c913da056cb99e677ee178a7&repid=rep1&type=pdf) applied separately at all standard finite levels of Separation gives the corresponding \(L_\delta\). Full induction holds by external transitivity. A transitive model lying in \(L_\delta\) has strictly smaller height, so \(L_\delta\) has no such transitive model, even without the countability restriction.

## A stronger consequence of the same games

The proof gives considerably more than a pair. Fix \(W\models T\) and a standard quantifier bound \(k\) covering \(U\). For each real \(w\) there is a countably infinite family
\[
       (T_i(w):i<\omega)
\]
of pairwise incompatible, mutually bi-interpretable complete theories in the language of membership. Each extends \(T\) and agrees with \(W\) on its entire bounded fragment. Different \(w\)'s give disjoint families. All the interpretations and return maps have fixed formulas, allowing an integer for the target index. The same assertion holds over the fixed finite Kinna–Wagner bases in the draft.

To ensure agreement in both directions on the bounded fragment, cover the Boolean closure of the selected bound by the partial truth predicate, so every false sentence in the fragment has a true negation eventually included.

Use the pairs \((n,j)\) with \(1\le n\) and \(j<n\), ordered by \(n(n-1)/2+j\). Replace the two sign sentences in the joint fixed point by one formula \(\ell(v)\), asserting \(b(z_*)=v\). Use the template \(b(z)=v\) with arbitrary integer arguments before selecting the enumeration formula. At sign \(j<n\), the test uses \(\ell(\underline j)\). The same first bad pair proof applies because the initial segment below each standard pair is standard finite.

For each standard \(n\) choose a common constructible cut deciding all \(n\) games and let \(\tau_j\) be the winning strategies for II there. Fix a primitive-recursive pairing on the integers. Play the following common input in that cut, using \(w\) only through its standard finite prefix of length \(n\).
\[
\begin{aligned}
 x(2\langle j,t\rangle)&=
 \begin{cases}
 \tau_j(t)&j<n,\\
 0&j\ge n,
 \end{cases}\\
 x(2m+1)&=
 \begin{cases}
 w(m)&m<n,\\
 0&m\ge n.
 \end{cases}
\end{aligned}
\]
There is no assumption \(w\in W\). Write \(E_i\) for the resulting diagram in game \(i\). Each \(E_i\) recovers \(x\) by the original formula \(x_E\). For all \(i,j<n\) the following operation, depending only on the target index, satisfies \(B_j(E_i)=E_j\).
\[
 B_j(E)(t)=x_E\!\left(2\left\langle j,
                  q(x_E\mathbin{\upharpoonright}(t+1))\right\rangle\right).
\]
Let \(I_j\) have domain the natural numbers and membership calculated by \(B_j(Q)\). The draft's return map remains correct on every round trip \(I_i(I_j(\mathcal M_{E_i}))\).

Take simultaneous ultraproducts over \(n\), with irrelevant initial factors \(n\le i\) chosen arbitrarily for the \(i\)-th product. Write \(M_i(w)\) for the products. Every statement about a fixed finite list of indices holds eventually. Thus \(M_i(w)\models\ell(\underline i)\) and
\[
           I_j(M_i(w))\cong M_j(w).
\]
Write \(T_i(w)=\mathrm{Th}(M_i(w))\). The sign sentences are incompatible since \(b\) is functional. For every standard \(m\) the first-order sentence \(x_Q(2m+1)=1\) holds in these products iff \(w(m)=1\). Hence two different reals give disjoint families. If \(T\) is computably enumerable, fixing \(w=0\) and simultaneously closing all the source theories under the target translations also gives countably many pairwise incompatible *computably enumerable* bi-interpretable extensions. Their consistency is witnessed by the products. The complete versions need not be computably enumerable.

For any fixed complete theory there are only countably many parameter-free interpretations. Each interpretation determines at most one complete interpreted theory, since the source decides every translated sentence. Thus each bi-interpretability class of completions is at most countable. The families above show that, already among completions realizing a prescribed bounded fragment of \(W\), continuum many such classes have countably infinitely many representatives. The claim here is about the number of classes. There may be other interpretations relating members of different displayed families.

### Optional consequence for self-interpretations

Each countable group \(G\) can act faithfully by parameter-free self-bi-interpretations up to definable isomorphism on a suitable extension of \(T\). Use the left action on \(G\times\omega\) transported to \(\omega\), writing \(\sigma_g\) for the permutation induced by \(g\). Choose an integer indexing of \(G\), and a real \(w\) recording the graphs of these permutations on triples of integers. Put
\[
                          S=\bigcap_i T_i(w).
\]
For \(g\) use its fixed numeral as part of the syntax. Interpret by \(I_j\), where \(j\) is the least output of the graph coded by the odd bits of \(x_Q\) at \((g,b(z_*))\). Give a default output off the intended domain. This is one parameter-free interpretation \(J_g\), with the variable integer \(j\) used in the oracle formula for \(B_j\).

On \(M_i(w)\), the input \(i\) is standard and the true output \(\sigma_g(i)\) is standard. Its graph bit and the finitely many smaller bits are correct, so any other nonstandard graph entries are irrelevant. This gives \(J_g(M_i(w))\cong M_{\sigma_g(i)}(w)\). Every translated axiom of \(S\) is therefore in \(S\). For the identity, \(a\mapsto e^{-1}(a)\) is an isomorphism from the original structure to its single interpretation. The map \(n\mapsto 2n+2\) on the interpreting domain identifies \(J_{gh}\) with \(J_g\) applied after \(J_h\), by the numeral convention in the middle model. These fixed isomorphism assertions hold in every \(M_i(w)\), hence belong to \(S\). In particular \(J_{g^{-1}}\) is an inverse. If \(g\ne h\), choose \(i\) with distinct outputs. The interpreted models on \(M_i(w)\) disagree on a sign sentence, so no isomorphism between these two interpretations is provable in \(S\). This proves faithfulness. Here \(S\) is a possibly non-effective deductively closed extension, depending on \(G\).
