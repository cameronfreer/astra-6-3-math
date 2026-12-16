# A finite calculation for coloured ordinal types

The finite list in [the coloured ordinal witness proof](Coloured-ordinal-witnesses.md) can in fact be calculated from n. Use the following pointed-interval description of the types. At depth zero every interval has the same type. At depth k+1, record the set of triples (left type at k, colour at the chosen point, right type at k), over all choices of a point. Matching triples and then playing independently on the two sides proves by induction that equality of these records is exactly k+1 move equivalence. Truncation to the preceding depth is computed by lowering both components of every triple, with the unique zero-type as base case.

Write + for the operation on types induced by concatenation, using the depth of the operands. At depth k+1 the triples of A+B are (l,c,r+b) from each triple of A and (a+l,c,r) from each triple of B, where a,b denote their depth-k truncations. This computes the operation on finite records by recursion on k. For an ω repetition the depth-k+1 triples are precisely

    (a^j + l, c, r + h)    for (l,c,r) in the record of A and j finite,

where a^j denotes j summands at depth k, the empty sum is the empty-word type, and h is the already computed depth-k type of the ω repetition. Indeed a chosen point is in the j-th copy, and infinitely many copies follow it. The finite set of powers a^j is computed by iterating addition of a until a type repeats. The construction also covers the empty word.

At depth n begin with the empty word and each one-point colour. Close their records under concatenation and ω repetition until no new record occurs. There are only finitely many possible records, so this terminates. Keep one expression giving each new record. The countable-substructure and Ramsey arguments in that proof establish that this algorithm exhausts all realized types, including the types of uncountable coloured ordinals. This calculation constructs the entire list without an oracle. The choice of the record for an externally supplied colour set, or a restricted-calculus proof that a finite split can discard every unrealizable record, is a different obligation.
