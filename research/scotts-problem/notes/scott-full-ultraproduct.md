# A restriction on ultraproduct amalgamation for Scott sets

Work in ZFC. Let S be a proper Scott subset of the reals, and let Mᵢ be PA models with standard systems Sᵢ ⊆ S. For an ultrafilter U on the index set, the full ultraproduct has the following dichotomy.

* If U is countably incomplete, the standard system of the product contains every real.
* If U is countably complete, the standard system of the product consists of the reals r such that {i : r ∈ Sᵢ} belongs to U. In particular, if the product realizes exactly S, then {i : Sᵢ = S} belongs to U.

For the first assertion take a function h into the standard natural numbers with {i : h(i) > n} in U for every n. For each external real r use in coordinate i the ordinary numeral coding the first h(i) bits of r. Each fixed bit is correct on a U-large set. Łoś's theorem gives one product element coding r.

For the second assertion let an element of the product code r. For each n the set of coordinates agreeing on bit n is U-large. Their countable intersection is U-large, so r is a coordinate trace almost everywhere. Conversely choose coordinate representatives wherever r is available and use zero elsewhere. These produce r in the product.

For the last assertion, suppose U-almost every Sᵢ misses some member rᵢ of S and choose one such real on those indices. Countable completeness makes any function into Cantor space constant on a U-large set: decide each bit by U and intersect the resulting countably many sets. Thus one fixed r in S is absent on a U-large set. By the trace formula it is absent in the product. This contradicts realization of S.

Consequently taking a full ultraproduct of local PA models with strictly smaller standard systems cannot be the final amalgamation operation for a prescribed proper S. The first case explains why one must control which functions enter an arithmetic ultrapower. The argument permits an elementary submodel of the full product with restricted traces, as well as a directed union.
