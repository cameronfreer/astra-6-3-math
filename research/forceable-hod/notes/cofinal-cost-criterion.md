# Bounded cost of reaching V=HOD on a cofinal family of grounds

Assume that some forcing extension of V satisfies V=HOD. The following assertions about V are equivalent.

1. Self-HOD grounds are downward cofinal: every ground of V contains a ground of V which is internally self-HOD.
2. For some cardinal δ of V, downward-cofinally many grounds D have a set forcing that achieves V=HOD and has a D-dense set of V-cardinality at most δ.
3. For some ordinal α, downward-cofinally many grounds D have a parameter in V_α^D from which every set of D is ordinal definable in D.

Trivial forcing gives (1) ⇒ (2). For (2) ⇒ (3), choose inside D an ordinal presentation of the forcing on μ, an ordinal of V-cardinality at most δ. Below a condition forcing V=HOD, take an extension in which this holds. For each x in D take an ordinal definition defining x uniquely in the extension, and a condition which forces uniqueness and that the object defined is check x. In D the forcing relation, with the ordinal-coded order and ordinal parameters, now defines x. The extra condition is itself an ordinal. Thus the order relation on μ is a global HOD parameter for D. Since μ<(δ^+)^V, the ranks of all such parameters are uniformly bounded in V.

For (3) ⇒ (1) let M be the mantle and E a starting ground. For every x∈V_α outside M choose a ground omitting x. Uniform ground definability and Collection give a set of choices of ground parameters. Downward set-directedness gives a ground K contained in E and all the chosen grounds. Every ground D below K satisfies V_α^D=V_α^M. The mantle equals generic HOD in every ground in this forcing multiverse, and every ground has the same mantle. Thus every element of this common rank segment lies in HOD^D. Choose a member D of the cofinal family below K. Its global HOD parameter is OD in D and can be eliminated, so D is internally self-HOD.

A consequence applies to all deep grounds at once. For every ambient δ and every initial E there is a ground K⊆E such that every ground D below K has both properties below.

* D has no proper ground W with a W-forcing presentation of D admitting a W-dense set of V-size at most δ. Such a generic would be coded by a subset of an ordinal below (δ^+)^V. D and W agree on all such subsets once K is chosen to have the mantle's rank segment up to (δ^+)^V+ω. The code would therefore be in W.
* If D is not internally self-HOD, no D-forcing admitting a D-dense set of V-size at most δ can achieve V=HOD over D. Its ordinal order code would lie in the common rank segment, and the preceding proof would make D self-HOD.

The first assertion holds without the forceability hypothesis. The second uses the mantle/generic-HOD identification. In particular the universal ZFC question is equivalent to asking whether set-forceability always gives a uniform bound on selfification costs on some downward-cofinal family of grounds. Indeed a failure of cofinality gives a ground whose entire downward cone has no self-HOD member, and forceability holds there as well. For a single V, existence of one self-HOD ground is weaker on its face than the cofinal assertion. These quantifiers are essential.

[Usuba, downward set-directedness](https://arxiv.org/abs/1707.05132). [Hamkins and Yao, Theorems 7 and 16 and Question 20](https://arxiv.org/html/2611.19573v1).
