# Independent audit of Cohen symmetry and finite Hechler closure

17 October 2026

Audited file: `outputs/cohen_symmetry_and_hechler_successors_2026-10-17.md`.

SHA-256 of the audited version: `E2062D14FBDBE2240E807E895F83052A8C410BA7EECA09CBEA28FB457ED46E42`.

## Scope and verdict

I independently checked Lemmas 1, 2, and 4, Theorem 3, the coherent countable union argument in Section 4, and Theorem 5. I reconstructed the main arguments and checked the exact statements of the cited preservation theorems. I looked for failures of full support, preservation of regular embeddings, and inadvertent replacement of a fixed forcing by its recomputation.

No mathematical error or counterexample was found within this scope. The proofs pass an ordinary mathematical audit, with the interpretation and presentation details stated below. This is not formal verification. I did not audit Theorem 6's entire automorphism construction, the subsequent persistent homogeneity note, the first uncountable limit, or the full consistency claim.

## Lemma 1

The ground-point covering statement is correct.

For a countable forcing and a name for a closed nowhere dense set, the ground set

\[
E_p=\{x:p\Vdash\check x\in\dot F\}
\]

is closed in the ground Polish space. Sequential closure suffices in that space. If it contained the old points of a basic open set, the condition would force that the new closed set contains that basic open set: old points are still dense in its new interpretation. This contradicts nowhere density. Taking the union over the countable forcing and the countable closed cover proves the assertion.

For a Cohen product, a real coding the closed cover has countable coordinate support. Nowhere density of these closed-set codes and membership of each fixed old point are absolute between the intermediate Cohen extension and the final extension. Thus the reduction to countable forcing is legitimate.

The conclusion is only about old points. The note keeps that restriction and uses precisely that restriction later.

## Lemma 2

The homeomorphism argument is correct, including its use of ground homeomorphisms after a Cohen extension.

The name for a compact set can be read as a Borel map into the compact hyperspace, with the empty compact set allowed. A Borel map is continuous on a suitable comeager subspace. The assertion that its values are nowhere dense also holds on a comeager set because the original name is forced to have that property.

For two compact nowhere dense sets in Cantor space, one can move the first off the second by an arbitrarily small homeomorphism. In a finite partition into sufficiently small nonempty clopen cells, choose a proper clopen neighborhood of the first set's part and a proper nonempty clopen subset avoiding the second set's part. Map the former onto the latter and map their complements onto one another. Empty parts cause no problem. The resulting map and its inverse preserve the partition cells. This proves the claimed density of the disjointness relation, as well as the required control of both directions of the homeomorphism.

The projection argument gives a comeager relation on pairs of homeomorphisms. Lemma 1 gives a ground comeager relation whose old pairs satisfy it. The stated fusion then produces a perfect ground family with the pairwise property. The homeomorphism group has no isolated points, so all fusion splittings can be made. Cohen forcing preserves the ground \(\omega_1\), leaving an uncountable subfamily in the extension.

For each pair, Cohen genericity of the fixed factor makes the corresponding compact sets disjoint. Applying the chosen automorphisms to a purported positive counterexample gives an uncountable antichain. No compatibility or group-action coherence among the chosen automorphisms is needed.

The separate full-support argument is valid and necessary. Every nonempty ground basic clopen set has finitely many ground homeomorphic images covering Cantor space. Hence its Boolean value meets every positive value in the fixed Cohen factor. Once the pair is forced to be product generic, positivity on these rectangles makes the induced complete homomorphism injective, because rectangles form a dense subset of the product Cohen algebra.

## Theorem 3

The finite induction is valid. At step \(i\), the automorphisms descend through the earlier factors because they fix those factors pointwise. The intermediate universe is still a Cohen-product extension of the original ground, exactly as required by Lemma 2.

A name for a nowhere dense set over the next whole Cohen product has countable coordinate support. A countable set of ground coordinates in the intermediate ccc extension is covered by a countable ground set. Lemma 2 applied to that ground set rules out the alleged failure of genericity. Positivity of product rectangles is checked through the same countable-support reduction. Empty coordinate sets should simply be omitted; no homeomorphism hypothesis is needed for a trivial factor.

The last inference uses full product support to commute the specified Cohen factor with the collected Cohen product. The remaining quotient is Knaster by the topologically sweet Cohen-quotient theorem. The fixed Cohen product remains Knaster after one Cohen real, and two-step iterations of Knaster forcing are Knaster.

An interpretation should be made explicit in any polished version: after forcing with \(R\), the phrase “the Cohen factor \(C\)” means the complete embedding induced by the same countable clopen Cohen conditions into the new completion. It does not claim that the ground set \(\operatorname{RO}(\mathbb C)^V\) remains a complete Boolean algebra in the extension. The proof supplies the required regular embedding of the countable Cohen poset and hence its new completion.

The proof is finite. It gives no inference from independence over all finite partial products to independence over a countable collection of separate reservoirs.

## Lemma 4 and the countable union argument

The open-slice proof is valid. In the product topology on \(P\times\mathbb C\), with \(\mathbb C\) discrete, a convergent sequence is eventually constant in its second coordinate. The topological sweetness axiom for the first coordinate therefore verifies topological sweetness of the product.

The quotient over the second coordinate has underlying poset \(P\times G_{\mathbb C}\) and the inherited topology. The open slice \(P\times\{1\}\) has the old topology on \(P\). To verify the sweetness axiom for a sequence in that slice, choose the neighborhood of the requested strengthening inside the slice. The quotient theorem's witness then also lies in the slice. Thus the old poset with the old basis is sweet in the Cohen extension, even for new sequences of its old conditions.

For an arbitrary Cohen product, the sequence of old conditions has countable coordinate support by ccc deciding antichains. One can replace an arbitrary neighborhood by an old basic neighborhood before localizing. Convergence with respect to a fixed countable basis, the ordering statements, and infinitude of the selected subsequence remain absolute in the remaining extension.

The coherent countable union argument also works. Each earlier stage is open in every later stage and has the same relative topology. The union of the bases therefore induces exactly those topologies on the stages. A convergent sequence is eventually in the stage containing its limit. Move to a later stage containing the requested strengthening, restrict its neighborhood to that stage, and apply its sweetness axiom. For a countable finite-support iteration, the union of the coherent dense presentations is dense in the limit forcing.

## Theorem 5

The support argument at lines 148–157 is valid. If a ccc complete Boolean algebra is completely generated by a family, the union of its complete subalgebras generated by countable subfamilies is closed under countable joins. Every arbitrary join reduces to a countable subjoin in a ccc algebra, so this union is the entire algebra. Full Hechler forcing is completely generated over the preceding algebra by its generic real. Its generic filter is recovered from that real and the interpreted old bound functions.

An automorphism of the preceding algebra lifts through full Hechler forcing by transporting the bound names. It fixes the canonical Hechler real because it does not alter the finite stems. This holds for complete-algebra automorphisms induced by arbitrary homeomorphisms, even when those homeomorphisms do not permute the standard finite Cohen conditions. Such lifts can therefore fix all the selected target and edge generators. Fixed-edge automorphisms extend through a canonical amalgam.

The induction needs the representation assertion for every choice of retained countable leaf-coordinate sets satisfying the support requirements. The proof does establish that stronger assertion. Stating this quantifier explicitly would make the induction easier to check.

At an amalgamation node, ccc is established first from the child quotient assertions. Thus use of ccc in the support argument at that node is not circular. The child representations supply complete collected first factors; Theorem 3 then makes the edge Cohen independent of each collected factor.

The reordering in equation (12) is valid with the fixed-poset convention in the note. In each child, factor first as

\[
R_i*\mathbb C*Q_i.
\]

Independence allows \(R_i\) and \(\mathbb C\) to commute. In the common Cohen extension the canonical amalgam is the product of the two child quotients. Collect the independent \(R_0,R_1\), and then move their product before the common Cohen forcing. The remaining factors \(Q_i\) are interpreted from their own \(V[R_i,c]\), without adding conditions computed in the other child's extension. This is exactly the quotient of the amalgam of the two fixed remainders in the right-hand side of (12).

The countable Cohen embeddings into the fixed remainders remain regular in the combined extension. For each fixed remainder condition, choose an old Cohen reduction. Every stronger Cohen condition is an old finite condition, and its compatibility with the remainder condition has the same witness in the fixed remainder. Any new maximal antichain of the countable Cohen forcing has a member compatible with the reduction. Refine within the Cohen forcing and use the same reduction property to obtain compatibility with that member. This proves the new antichain is predense in the fixed remainder.

This argument preserves the countable Cohen suborder and its extension to the new completion. It does not assert regularity of arbitrary old complete Boolean algebras in a larger completion, nor regularity of an old Hechler forcing inside its full recomputation. Consequently, it does not conflict with the earlier zero-regular-component obstruction.

Lemma 4 makes the fixed remainders topologically sweet after the other Cohen block. The published amalgamation theorem now applies to those remainders. The full Hechler successor is handled by ordinary iteration associativity and the published composition theorem; no comparison map for newly introduced bound names is used. This establishes the finite expression theorem as stated.

## Source checks and limits of this audit

I checked [Roslanowski and Shelah, *How much sweetness is there in the universe?*](https://shelah.logic.at/files/95398/856.pdf), Definition 0.2, Lemma 0.3, and Theorem 3.7. Theorem 3.7 gives the inherited topology on the quotient by a complete standard Cohen subforcing, exactly as used in Lemma 4. Lemma 0.3 gives countably many linked neighborhoods, which imply Knasterness.

I also checked [Roslanowski and Shelah, *Sweet & sour and other flavours of ccc forcing notions*](https://shelah.logic.at/files/95909/672.pdf), Definition 4.1.4(2), Theorem 4.1.5(2), Proposition 4.1.6(2), and Theorem 4.2.4. They provide the stated topological amalgamation and composition results, including coherent extension of the old topology on an open earlier presentation.

The accepted scope is the finite expression class and its countable Hechler leaves. No uncountable construction or repair of the full \(\mathrm{DC}_{\omega_1}\) consistency result follows from this audit.
