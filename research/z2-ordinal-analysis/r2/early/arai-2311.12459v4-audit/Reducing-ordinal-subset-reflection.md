# Reducing reflection for sets of ordinals to subsets of low ordinals

Work in a transitive constructible universe or level with the needed bounded separation, with a lower admissible limit level L_U. Assume U has room above each finite set of parameter levels for a limit ν and ν+ω^ω<U. Use pure bounded formulas of set theory and parameters p∈L_U. The following two semantic reflection schemes are equivalent.

1. Every true existential with a witness X consisting of ordinals and satisfying a given bounded formula B(X,p) has such a witness in L_U.
2. For every given κ<U, every true existential with a witness D⊆κ satisfying a given bounded formula C(D,p) has such a witness in L_U.

Include low ordinals and low constructible levels among the allowed set parameters. The reduction works for each individual formula, using finitely many low subset tests and coloured ordinal types. The phrase “consisting of ordinals” itself has a bounded definition. The implication from 1 to 2 uses X⊆κ as a conjunct.

For the converse choose ν above the levels of p, with the indicated room. Bound a given high witness by an ordinal t≥ν and colour the positions below t by membership in X. The [separation translation and coloured interval proof](Coloured-ordinal-witnesses.md) replace B by a finite formula about the structure consisting of L_ν, the high interval, and its top endpoint. In this formula the low part has a unary predicate given by D=X∩ν. Split each quantifier by its sort. As in the [finite disjunction calculation](Low-traces-of-ordinal-witnesses.md), one obtains a disjunction of low and high conditions in pairs

    Pᵢ(L_ν, D, p) ∧ Qᵢ([ν,t), colour).

The distinguished top carries its own fixed marker, which can equivalently be appended before computing the high condition. This splitting applies with both unary predicates present since neither relates objects of different sorts. It uses the pointwise membership test for low objects against high ordinals. The disjunction is finite and depends only on the formula.

For a satisfied pair, condition Pᵢ is a bounded formula of set theory in D,p with the additional low set parameter L_ν. In fact its low first-order quantifiers all range over L_ν and its unary predicate expands to y∈D. Apply 2 with κ=ν. It gives a D'⊆ν in L_U satisfying this particular condition. It need not agree pointwise with X∩ν. The high factor Qᵢ holds for one of the regular representatives of the high interval of sufficient quantifier rank. The [finite type calculation](Computing-coloured-ordinal-types.md) lists such representatives. Attach the corresponding marked interval above ν to D'. The construction in L_U gives a Y there. This Y satisfies the same pair of conditions, so B(Y,p) holds as required.

For parameters with levels <Ω one can take ν<Ω, and then the additional set parameter L_ν also has level <Ω. The low request is exactly of the shape covered by the [separate ordinary subset lemma](Low-subset-witnesses.md) in the revised calculus, when its hypotheses hold and its output bound is below U. The semantic implication above still needs a restricted-calculus proof that the supplied high interval realizes a listed type to serve as a general operator-controlled inference. For arbitrary parameter levels below U, proving the low subset scheme with L_ν among the parameters is itself an outstanding obligation. Neither part can be supplied merely by increasing the height of an ordinal parameter.
