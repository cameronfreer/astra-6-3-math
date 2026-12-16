# Reflection for sets and relations constructed from ordinal witnesses

Let U be a strongly critical limit level. Fix a finite tuple p of sets of levels <U. Start with p and a finite tuple of arbitrary ordinals α. Form sets by a specified finite sequence of the following operations, using any earlier parameters in that sequence:

* the unordered pair of two available sets;
* the union of the members of an available set;
* separation from an available set by a pure bounded formula;
* the Cartesian product of two available sets, with Kuratowski ordered pairs.

Call the value of the given expression X. For any pure bounded B(X,p) true of that value, there is a tuple β below U such that **the same expression** evaluated at β,p gives a Y∈L_U satisfying B(Y,p). The statement permits infinite sets and arbitrary finite quantifier alternation. In the repaired ordinary calculus the reflection step applies when the expression for X and its defining equalities are supplied. The proof gives no procedure for finding such an expression for an arbitrary witness.

## Eliminating a constructed parameter from a bounded formula

First consider a new name S computed in one step from older inputs. For any bounded matrix Φ(y) in the old inputs, quantification over S can be expanded as follows. For a pair {a,b}, existential quantification gives Φ(a)∨Φ(b). For a union of members of a, it gives ∃u∈a ∃y∈u Φ(y). For separation by D from a, it gives ∃y∈a (D(y)∧Φ(y)). The universal versions follow by duality. Bound variables are fresh at each expansion.

To eliminate S even where it occurs as an object, use extensionality. For z distinct as a *variable symbol* from S define

    E(z) := (∀y∈S)(y∈z) ∧ (∀y∈z)(∃w∈S)(w=y).

Expand the two quantifiers over S by the preceding rules. S=z and z=S both translate to this bounded formula, z∈S to (∃y∈S)(y=z), and S∈z to (∃y∈z)E(y). S=S is true and S∈S is false by foundation. Translate the matrix of a quantifier recursively before translating its bound. The output is a finite bounded formula in the old inputs. The equivalences hold for every assignment, including assignments with z extensionally equal to S.

For the product a×b use ∃u∈a ∃v∈b Φ(〈u,v〉). To remove the ordered pair in its matrix, use the already established unordered-pair translation three times, for {{u},{u,v}}, then for its constituent pairs. This terminates independently of the product translation. The resulting rule also expands the quantifiers in E for S=a×b. Extensionality gives the same atomic translations. Repeating this calculation in reverse order through the supplied list of operations gives a bounded formula B*(α,p) with no constructed parameters. Its quantifier rank q* is computable from the given formulas and finite list. These expansions have bounded sequent proofs by the membership clauses, equality substitution and the defining equations. A product uses the supplied pair as witness on one side, and opens its two bounded existential factors on the other.

## Choosing the reflected witness

Choose a limit ν strictly above the parameter levels with λ=ν+ω^(q*+1) and λ+ω<U. Mark all the ordinal input positions at once. For an input below ν keep it; for the rest preserve their order, repetitions, and the depth-q* classes of the intervening gaps starting at ν. The [finite list construction](Finite-ordinal-extensions.md) gives replacement inputs βᵢ<λ. The [bounded formula induction](Ordinal-witness-transfer.md) gives B*(α,p) iff B*(β,p). Read the definitional equivalences in the other direction to recover B(Y,p).

All the smaller sets exist below U. In the constructible hierarchy, if the current parameters are in L_d for limit d, the next value of a pair, union, or bounded separation is definable as a subset of L_d, with its parameters there. For the product, each pair of elements belongs to L_(d+2) and the resulting set of pairs is definable over L_(d+2). More generally the same argument works at successor d with transitive L_d, so a finite number of stages suffices for every fixed list. Starting at L_λ therefore keeps every output in L_(λ+ω). For ordinary names take a padded numerical level above the fields of the current inputs for each comprehension. For a product use a further finite allowance for the pair names in its defining membership test. Under the bounded identity, extensionality, and arithmetic-control assumptions of the ordinal proof, the two directions of the translation use bounded cuts. A derivation involving an original high witness can have cuts above U. A comparison between two read-down instances with all fields below U uses only levels below U, given finite padding room there.

For example, an arbitrary fixed bounded formula D(i,j,p) defines a binary relation on a high ordinal α by separation from α×α. One can reflect the resulting relation while preserving a given bounded assertion about it, even when infinitely many pairs satisfy D. The code for D and its parameters are essential. An arbitrary real coding a well-order or a model need not be given by any of these bounded definitions from the available low parameters and ordinal inputs. General stability still requires handling that case.
