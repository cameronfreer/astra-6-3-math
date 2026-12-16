# Which reals can be obtained from arbitrarily high ordinal inputs?

Fix a limit ν>ω. Let A and all other fixed set parameters p belong to L_ν. Let X be any set given by a [finite expression using pairs, unions, bounded separation and products](Boundedly-defined-witnesses.md) from p and an arbitrary finite tuple of ordinals α. Then

    X ∩ A ∈ L_(ν+1).

For a fixed expression, fixed p, and fixed values and positions of the ordinal arguments below ν, varying all the other ordinal arguments gives only finitely many different traces on A. No effective test for membership in a higher constructible level enters this assertion.

To prove it, eliminate the constructed names in y∈X. The result is a pure bounded formula F(y,α,p). Take the structure consisting of L_ν and the interval of ordinals from ν through the largest high argument, including that argument. Use an empty interval when all arguments are low. This structure is transitive, so the truth of F for y∈A is absolute. Its two parts are disjoint. The low part has membership as in L_ν. The high part has the strict order of its ordinals. Across parts, a low object belongs to a high object exactly if the low object is an ordinal. A high object never belongs to a low object. Mixed equality is always false.

Fix which free variables belong to each part. Every formula in this structure is a finite disjunction of expressions P(low variables) ∧ Q(high variables), with P a first-order formula of L_ν and Q a first-order order formula of the high interval. To see this, write the bounded quantifiers as ordinary quantifiers with their membership guards. Each atomic formula reduces as in the preceding paragraph. Finite unions, intersections and complements preserve finite unions of such rectangles, by the distributive laws. For an existential, split the bound variable into its two possible sorts. Project each rectangle in the quantified sort while leaving its other factor alone. Negation gives universal quantification. Ordinality in the low part has its usual bounded definition.

Now hold the high tuple and its interval fixed. Select the disjuncts whose high factors hold. The disjunction of their low factors, along with y∈A, defines X∩A over L_ν with parameters from L_ν. This is exactly the definition of membership in L_(ν+1). Only finitely many subfamilies can be selected, proving the second assertion. The selection in this argument is used to prove the semantic bound; the [ordinal matching proof](Ordinal-witness-transfer.md) supplies the actual moves for a reflection inference.

In particular, taking A=ω, every real obtainable this way is already in L_(ν+1). If ν is countable in L, this is a proper restriction even among constructible reals: that level is countable in L and L has uncountably many reals. The result bounds this particular witness construction. It does not require, or establish, that one of the omitted reals is the unique witness needed by a particular reflection inference.
