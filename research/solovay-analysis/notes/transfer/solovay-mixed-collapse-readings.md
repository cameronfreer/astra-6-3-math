# Mixing ordinal bounds with Baire readings on collapse coordinates

Fix a Π¹₂ relation Q(x,y) and a total projective function F(x,z), with a real parameter allowed. Assume Solovay analysis. Suppose each x satisfies at least one of the following conditions.

1. The set of z for which Q(x,F(x,z)) is nonmeager.
2. There is a countable ordinal δ such that for every real w coding an ordinal ≥δ, some y∈L[x,w] satisfies Q(x,y).

There is a symmetric model of ZF, interpreted as a class of the coded HC universe, in which ∀x∃y Q(x,y). Its reals include any prescribed old real b. The two conditions may differ between inputs. A fixed finite fragment Δ can be reflected as in the countable-section construction. We use the finite-coordinate generic repair argument in `solovay-transfer-diagram.md`.

## A category lemma

In a fixed perfect Polish coordinate space, suppose a projectively described family of meager sets comes with a projectively presented increasing hierarchy of indices. Every initial stage contains only countably many indices and the stages range over the coded countable ordinals. The union U is meager. Otherwise its entries have a projective comparison by least stage, giving a projective total prewellorder on nonmeager U. Each weak initial segment is meager by countable choice on the component meager covers. By BP and Kuratowski–Ulam the relation is meager on the ambient square; so is its transpose. Their union is U², which is nonmeager since U has BP. This argument works with additional real parameters.

## A ground containing the names for the readings

Use tagged coordinates, one family of Cohen coordinates and one family of finite-condition collapses Coll(ω,α) for infinite ordinals α. For a finite support J, let X_J be the product of the corresponding spaces of infinite sequences with the discrete coordinate alphabets. They are Polish because the ordinals are countable in the ambient analysis. Basic open sets and compatibility have intrinsic ordinal codes. For a nice real name τ on J, give it a total ambient Borel reading, for instance using its Boolean digit values on generic tuples and value 0 for a digit outside its positive regular open. Given a fresh Cohen slot i, the map

    (s,z) ↦ F(τ(s),z)

is projectively Baire measurable. For each output digit take the unique regular open set agreeing with its positive set modulo meager. Represent this open by all basic cylinders it contains. The collection of digit codes is a single hereditarily countable forcing name. This operation is independent of the enumerations used to see the alphabets as Polish spaces. Its discrepancy set E in X_{J∪{i}} is projective and meager.

Construct a ground K containing b, closed under this name operation for all its eligible finite supports and nice names. Use the countable transitive levels and Def operation of `solovay-countable-witness-sections.md`, adjoining the unique output name for each input tuple at a level. The forcing name is a set of ordinals and finite conditions and hence belongs to HC. The projective stage comparison argument gives K⊨ZF; the construction has all HC ordinals. Nice real names may be obtained by the forcing relation for each output digit, without selecting antichains. All applications of F and category computations take place in the original analysis; K need not compute their definitions correctly.

## Arranging simultaneously for unknown future supports

For all names and supports in K take the reading discrepancies as basic bad sets, and also the failures to meet each ground dense set in a finite product. Each is a meager projective subset E of some X_J. The data (J,τ,i), or (J,D), are ranked by stage in the projective hierarchy constructing K. Thus the bad sets have countably many indices in each bounded stage, even though the final product cutoff is still unknown.

For each finite I declare a tuple s∈X_I good if for every such E on J⊇I its section E_s is meager in X_{J\I}; when J=I this means s∉E. Almost every s is good. Indeed for each particular E the exceptional sections are meager by Kuratowski–Ulam, and the category lemma combines them across all future data. More importantly, given *any* good s and new coordinate i, almost every g_i makes (s,g_i) good: for J⊇I∪{i} first use goodness to know E_s is meager and apply Kuratowski–Ulam to E_s, then the category lemma with parameter s. A tuple already on any countable set of coordinates, all of whose finite projections are good, can therefore be extended at one more coordinate on a comeager set of possible values. This follows by intersecting the countably many requirements for its finite subfamilies.

## Deciding lengths and witnesses

As in `solovay-ordinal-basis-enlargement.md`, fill increasing countable cutoffs, including all intervening coordinates of both tags. At each round enumerate the reals in the finite subextensions assigned so far. The collection of names needed is a countable family of K-sets in the ambient HC. If the first condition holds for an input x, assign a new Cohen slot deliberately inside its nonmeager success set, meeting the comeager goodness constraint for all previous supports. Eventual goodness makes F(x,g_i) equal to the reading of a K-name on a finite support, so this witness belongs to a finite subextension. If the second condition holds, choose a bound for x; dominate all such bounds for the current list with a fresh collapse ordinal. An intrinsic real code of its generic surjection supplies a wellorder code w. Every real of L[x,w] belongs to the joint finite subextension containing x and w. Projective DC makes these countable choices and the successive rounds simultaneously. Slots assigned specifically to first-case inputs can use fresh tags above the previous cutoff; the resulting countable set of used ordinal indices is bounded and the intervening slots can then be filled. Newly introduced real inputs are handled next round.

At the supremum κ the full indexed product is a set in K. Its set of dense subsets in K is countable in the ambient HC, so the finite-coordinate repair can be carried out there by DC. The new global generic has the same finite subextensions. Its finite-support symmetric model has exactly the reals from those subextensions. All selected witnesses thus survive even if the coordinate values change under repair. Π¹₂ facts for the admitted parameters are preserved by downward tree-rank absoluteness. The conclusion quantifies over all the new inputs because every real in the symmetric model had finite support.

The proof uses neither a countable enumeration of all grounds in the final model nor a claim that Baire regularity holds there for an added predicate. Its assumption is on a projective function and the witness sections in the starting analysis model. An arbitrary nonempty null and meager section can fail both conditions.
