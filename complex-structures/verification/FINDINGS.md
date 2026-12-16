# Findings and changes

**CX · first release · 15 December 2026** · [Claims](CLAIMS.md) · [Sources](SOURCES.md) · [Tagged verification](RELEASE.md)

All findings below were raised and resolved during author verification unless identified as a scope instruction. No external referee, model reviewer or formal proof contributed a verdict. There were no received substantive objections from outside the author review. In particular, comments on other projects do not constitute review of this manuscript.

## Version boundaries

The first three identifiers are working texts, not earlier releases. They are identified here to keep prior observations attached to the versions inspected. Only R1 is the submitted manuscript. Values are SHA-256.

| ID | TeX | PDF | Scope at the time |
| --- | --- | --- | --- |
| D0 | `019e106966ca8be49d407d5d140cfbd6b8e6532247f6e47dd5bebd6530242f62` | `0d3d35f31b0a594cd1ebe581656cc1638d49b3671f0e7512893fc77dfed4d434` | Five-page preliminary proof. Cardinal conclusion and a Cantor set of parameters. No Protocol A completion claim. |
| D1 | `351f11bb0a803a2144332006e174c1684ac71d11a594118657e5d7c2e927d98c` | `c0392c4698c7f888e2653c8e453a940a5bde7b2b602dc2b6edfba282c857af7b` | Authorless nine-page draft. New perfect-code conclusion, direct category argument and geometric appendix. No varying compact theorem yet. |
| D2 | `c58cde31e5f659260054f515fc05c14c06c21749969d31792b2ebeb973dfb695` | `2c257157e430014432007db949a49c71ded4d2132744b67e17c6f00d1296d95b` | Twelve-page draft adding the compact-code and torus arguments. Final reference isolated on page 12. |
| R1 | `cba268e180cff70f2fad956e07c347e067028fa3cec1cfef60759be0cff9fd4e` | `cff09494c640537144c4c1a1006615473fe8ee06fa141a046cb582aebde6a482` | Complete eleven-page manuscript. C01–C21 and the final source and artifact checks refer to this text. |

## Findings ledger

### Q01 · D0, extension of an arbitrary target-valued map

**Concern.** A general complex target need not permit extension of maps across a missing ray. Treating a map into such a target as a tuple of holomorphic functions on the entire local complement would be unjustified.

**Disposition.** Resolved by the local comparison already present in D0. For the chosen fixed target, compare two maps by composing one with the inverse of the other, so the target of the comparison is an open subset of the original manifold. On the compact test set the comparison lands in one coordinate chart. Apply the Cauchy integral only to those coordinates near the test set. The identity theorem into the original manifold then gives equality on the connected punctured domain. The actual inverse prevents any missing point from mapping into the target complement. R1 Lemma 5 and Proposition 6 retain this argument. C06–C09 were rechecked with the explicit row-sum bound.

### Q02 · D0, endpoint and transverse order

**Concern.** The extended map might carry the endpoint to a regular point or mix the transverse coordinates in dimension greater than two. A single component estimate would not control inverse distortion.

**Disposition.** The positive-parameter arc is regular real analytic. The inverse graph argument rules out its interior. At the endpoint nonzero derivative implies positive first-order speed. All transverse components vanish on the complex line by their restrictions in one complex variable. The inverse germ preserves the same line. Two-sided distance estimates give the logarithmic comparison regardless of coordinate mixing. This proof was already available in D0. R1 specifies a nontrivial initial segment. Rechecked C05–C09, including both possible strict inequalities of exponents.

### Q03 · D0, excision at infinity and the orbit limit

**Concern.** The tube over an unbounded ray cannot be assumed to have a uniform positive embedded radius. The assertion about approximating diffeomorphisms requires simultaneous control near $A$, along the tube boundary and on every tested compact set.

**Disposition.** D0 used a complete metric, a minimizing ray and a variable tube. For the release we replaced these background invocations by an explicit locally finite ray construction, transverse translations and shrinking in Appendix A. The proper coordinate bounds how many other unit intervals could collide with each interval. The common closed support bound concerns precisely the part away from the backward endpoint and the transverse rim. The ambient variation is a monotone coordinate shear with a stated smallness bound. The maps are self-diffeomorphisms for $s<1$ and an embedding onto the complement at $s=1$. R1 adds the smooth minorant argument and specifies the first segment. Rechecked C01–C06, C09 and C15 including joint regularity and the order of limits.

### Q04 · D0, source qualification and countable sections

**Concern.** An analytic equivalence relation with countable classes should not automatically be treated as Borel. The preliminary exposition also used lecture notes for results requiring qualified published sources under the release standard.

**Disposition.** D0 used category to extract an antichain. D1 and R1 give a proof for the precise closed projection in Lemma 7, including both the category argument and binary selection. For the other branch S03 and S04 supply the two published projection and dichotomy statements, and S02 supplies uniformization. D0's lecture-note citations do not supply any release premise. Checked C07–C09, C13–C17 and C20. No Borelness assertion about the full higher-dimensional noncompact relation remains implicit.

### Q05 · D0, from a Cantor parameter set to a Cantor set of codes

**Concern.** A smooth tensor family does not automatically give a continuous map into an atlas coding with discrete domain indices. The same issue occurs for disconnected manifolds when repeating types.

**Disposition.** This was a strengthening of D0's main statement. In R1 §5 remove relative boundaries for all the compact inclusion tests and split inside the resulting dense open intersections. Each retained chart index is then locally constant. For components remove types of all fixed components before varying one, or use distinct multiplicity patterns by groups. Verified both coding conventions in C10–C11 and C15–C17. The conclusion is a Cantor set of inequivalent representatives. It need not represent every class.

### Q06 · D1, fixed versus varying underlying manifold

**Concern.** The fixed-space proof of Proposition 9 does not by itself establish Borelness on the parameter space of Problem 6.4 in Hjorth–Kechris. An arbitrary encoding of a holomorphic map can have a non-$\sigma$-compact set of names for a single map.

**Disposition.** Added Theorem 10 in D2. Use distance vectors to record the values on dense points, in both directions. Approximation and membership tests use countable predicates. No choice of approximants becomes part of the witness. For fixed codes the complete witness section is a continuous image of the compact exhaustion of inverse pairs. R1 explicitly proves coverage of all compact types by the coding. Checked C12, C18–C20, S03b and F08.

### Q07 · D2, chart convention and boundary tests

**Concern.** The formula for the target of a transition map in the printed Definition 7.6(vii) of Hjorth–Kechris mixes a domain and a range. Also testing chart inclusion just on dense points could miss a boundary point.

**Disposition.** Compared the printed pp. 111, 131 and 132 and used the well-typed overlap in §6. The membership test recovers the regular open domain. The compact inclusion test uses a uniform positive margin on dense points, which persists on the closed polydisk. Both directions of the test for extension of chart data on compact strips are imposed. The strict listed distance bound is retained. See S05c, F08 and C18–C21. No use is made of a projection of unrestricted redundant maps.

### Q08 · D2, additional identifications of the tori

**Concern.** The displayed lattice changes give some identifications, and maps may mix factors. They do not classify all the tori.

**Disposition.** Only invariance under the two periods is used. An arbitrary biholomorphism lifts to an affine map and hence gives conjugacy of the tensors by an integral matrix in the full dimension. Distinctness of the tensors bounds each type fiber independently of the shear subgroup. F09 and C21 verify the sign of the shear, the irrational period, the Borel codings and the Baire argument. No exact degree or equality of the period relation with isomorphism is asserted.

### Q09 · D0–R1, public presentation and source copies

**Scope instruction.** The manuscript must be authorless. D0 had a byline. The TeX byline was removed and the PDF author field set to the empty string in D1. The reader guide and audit identify AI generation. The first preprint under this tag is R1.

**Disposition.** Reflowed D2 to keep all references on one page and rechecked the source links and rendered text. A local Louveau file was the complete 790-page proceedings volume, while the link in the paper gives an eight-page article. The displayed theorem is the same on printed p. 270. The two hashes and both PDF locations are distinguished in S04. The article check concerns Silver's actual conclusion on the code topology. No mathematical repair was needed for this file-identification issue.

## Closure

The final author check covered every announced result and the supporting proofs after the last substantive changes, including consumers whose wording did not change. The records above separate source access, scope extensions and objections to possible shortcuts. No required mathematical, source or computational question is left open for the stated conclusions. Independent review, a formal proof, priority claims and the exact degree in Problem 6.4 are outside this verdict.
