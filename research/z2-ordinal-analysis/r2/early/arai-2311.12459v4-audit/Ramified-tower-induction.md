# Evaluating the finite lifts in one coded β-model

The [component programs](Tower-component-programs.md) specify the choices in the coefficient induction. The [base join](Tower-join-at-level-zero.md) verifies the layers above the sum of gap components, subject to the earlier-order and path hypotheses. For embeddings of the permanent alphabet see the [induction on target exponents](Tower-relabel.md) and the [least-cutoff calculation](Tower-selector-naturality.md).

Let T be Σ¹₃-DC+BI and M a countably coded β-model of Π¹₁-CA₀ containing the proposed input real. Such an M exists in T by the [hyperjump construction](Tower-uniformity.md). The question is how to use the [finite lift argument](First-epsilon-after-the-limit.md) when the number of lifts is itself an induction variable. There is a semantic route which requires no sequence of formal proof codes. The following lemma about the lifts and its two induction rules hold in T. Their application to the entire revised notation system still requires the concrete operator checks at the end.

## A single relation for all finite function types

Represent an object of M by its column index. A numerical assignment can carry several such indices, a finite list of permanent alphabets and embeddings, numerical stage names and an operator index. Use equality of the columns when a formula asks for set equality. A mixed predicate on assignments is an ambient real R. A definition by a fixed formula in the language of M augmented by R becomes an arithmetical definition relative to the code of M and R: a quantifier over sets of M ranges over column indices. An index for the column of an output set can be chosen least when needed. Predicates used on objects, as opposed to their presentations, must respect equality of the corresponding columns. Including codes for the distinguished embeddings in the assignment also allows their action to be checked explicitly.

Take a fixed base formula B(v) over M. Take any fixed formula L(R,v) over the same structure with the additional predicate. T constructs a real S such that

    S(0,v)       iff M satisfies B(v)
    S(n+1,v)     iff (M,S_n) satisfies L(S_n,v).

Indeed the first line is arithmetical in M. The second is a single arithmetical recursion along the natural numbers, available by arithmetical transfinite recursion in T. Negative occurrences of R are permitted: the recursion reads only the completed previous row. No row is required to be a column of M. If B and L respect equivalent assignments, induction in T gives the same property of every row. This construction works for variable n inside T. It also works for finitely many mutually defined predicates by tagging their arguments. [Simpson, description of arithmetical transfinite recursion, §I.11](https://sgslogic.net/t20/sosoa/chapter1.pdf)

For the tower, the intended L is the function type itself. In a row-zero assignment (a,x,e), with its environment understood, e supplies the base order operators starting at a and cutoff x. A next-row assertion about (a,x,e) has the following shape. For every admissible extension of the environment, working start b≥a, initial part D, multiplier index l and input index d, if R(b,D,d) in that environment, evaluating e on this call gives an output index c with

    R(b, D + Λ^x · W_l, c).

Include the one-copy case as another tag with multiplier 1, and carry the embeddings and fixed parameters through both occurrences of R. Evaluation and the syntactic environment tests must be fixed predicates, independent of n. This shape has a negative occurrence in the hypothesis R(b,D,d). Replacing the rows by positive inductive closure would change that hypothesis. The evaluation uses no access to R. Only verification of its input and output uses R.

## Two induction rules with an external row

Let R be any ambient real of assignments. Suppose X in M is regarded there as a well-order. For any fixed formula of (M,R), progressiveness on X implies its truth on all of X. T forms the failure set by arithmetical comprehension relative to M and R. If it is nonempty, β-correctness of M makes X an actual well-order in T, so the failure set has a least element. The same argument applies to an order with a formal last point. This proves bar induction for these predicates without adjoining R to the second-order part of M. Comprehension *inside M* for formulas using R would be a different assumption.

In particular fix a permanent alphabet B and X=Γ(B)+1 in M. For each ξ in X consider any permitted higher alphabet C in M, with its specified embedding of the permanent data, and Y_C=Γ(C)+1. Suppose the step at (ξ,C,η) establishes J(ξ,C,η) from

1. J(u,C′,ν) for every u<ξ, every admissible C′ for u, and every ν in its order.
2. J(ξ,C,τ) for τ<η in the particular order Y_C.

Here J may use R. Assume all the displayed X and Y_C are well-orders in M on the admissible well-ordered inputs. Apply the preceding rule on X to the formula asserting J for *every* admissible C and η. In its step fix C and apply the rule on Y_C to J with that C. This proves all instances. Additional working starts, initial parts D and input operator codes can also be universally quantified in the outer assertion, or in the inner assertion when an inner call changes them. The order Y_C need not embed into Y_C′. This proves the nested induction used in the finite-base advance at every row S_n. It is essential here that all permissible extensions of the permanent environment occur in the outer assertion. Proving the assertion separately just along one fixed pair of alphabets would not justify its application after changing the working start.

At a coefficient limit with the earlier exponent supplies already given, use just the inner induction. For a finite descent in the starting base, use the same rule with a finite numerical order. The sets used to perform these inductions belong to T. The recursive order constructions and their evaluations on the input alphabets still have to be total in M on the prescribed domains.

## Removing the terminal proof obligations

There is also a direct extraction at the top of the finite towers. Suppose the base and step verification have supplied **designated** zero and Λ realizers at every row and at the common working start a. The codes are specified by one algorithm in n, whose totality on these calls is part of the verification. Set E₀=Λ and Eₖ₊₁=Λ^Eₖ. Given n, start with the row-n realizer at Λ. At step k<n apply the current row-(n−k) realizer at Eₖ to the designated realizer at D=0 in row n−k−1, with the one-copy multiplier. The displayed function type implies termination and returns a row-(n−k−1) realizer at Eₖ₊₁. Ordinary induction on k up to n with the single predicate S verifies the computation. Equivalently one can carry a finite history of output indices and append its unique next computation. At k=n this is the base property at Eₙ, now uniformly in n inside T. No separate terminal proof schema or sequence of soundness assertions is required.

If the row-zero property includes well-order preservation, apply this with M containing any particular well-ordered input. β-correctness transfers the well-foundedness of the output to T. For a claimed *particular* sequence of operators the codes used here must be the designated evaluations, absolute between M and T. Choosing a new successful operator separately in each model would prove a different conclusion.

## What remains for the common tower operator

The remaining uniform obligation can now be stated at one row. For the actual numerical constructors one needs (i) a fixed base predicate and a verified collection of methods for it and (ii) a step that, given those methods for an arbitrary external R on the admissible assignments, provides the corresponding methods and designated indices for L(R). No comprehension inside M may consult R. One can then induct on n in T using the real S and the numerical method indices, and apply the extraction above. Monotonicity and positivity of the lift, and a provably total search for formal proofs, are unnecessary for this route.

The concrete work left in (ii) concerns the order code and its parameters. In the limit operation a tagged sum must evaluate its component with the extended alphabet appropriate to that tag. On lowering the base, the translated support must retain any alphabet entry inherited through the tag. Finally the predicates used to admit environments must be independent of n and cannot rely on an ordinal interpretation unavailable in M. The numerical least-cutoff calculations and the external identification of the genuine terms are in the [finite-tower argument](First-epsilon-after-the-limit.md). Those calculations do not by themselves verify totality or relabelling of the order programs on arbitrary coded input alphabets. This lemma does not yet give uniform well-foundedness of the unmodified tower union.
