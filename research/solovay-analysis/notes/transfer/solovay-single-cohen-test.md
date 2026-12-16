# Testing witness uniformization on a single Cohen real

Assume that the Cohen reals over each L[d] form a comeager set in the analysis, with the usual coded interpretation of constructibility and Π¹₂ absoluteness. Let Q(u,y) be Π¹₂, allowing a fixed real parameter. A Cohen reading is a real code for an oracle computation of u(c) total on a comeager domain. Under the projective countable choice used for towers, the following are equivalent.

1. For every Cohen reading u, there is a Baire-measurable witness reading for Q(u(c),y) on a comeager set of c.
2. For every Cohen reading u, there are a real d containing the reading and the formula parameters, one Cohen real c over L[d] in the domain of u, and a witness y in L[d,c] with Q(u(c),y).

For (1) ⇒ (2), include in d a code for the oracle reading of the uniformizer on a comeager set and codes for the meager exceptions. Every Cohen real over L[d] avoids those exceptions, and evaluation gives a real in L[d,c].

For the converse, fix a reading u and a basic cylinder [s]. Apply (2) to the modified reading t ↦ u(s concatenated with t), explicitly including the original code as part of the modified reading. In L[d,c] choose a Cohen name for the successful y. By Π¹₂ absoluteness, L[d,c] itself verifies success. By the forcing theorem some p on c forces the selected name to work over L[d], and forces the input reading to be defined. For each Cohen real over L[d] through p, evaluate that same name. Its deciding antichains give a Borel reading, and Π¹₂ absoluteness transfers its success back to the analysis. The resulting uniformization works on a comeager subset of the subcylinder [s concatenated with p], using an initial segment p after refining if needed.

This supplies a successful subcylinder inside every cylinder. Choose countably many local codes and error covers, one for each basic cylinder. Their open domains have dense union; on overlaps use the first applicable domain and discard the union of the meager error sets. This gives (1). The choices can be made on the final real-coded local data: correctness of an oracle reading off a coded meager exception is projective for fixed Q.

**What a failure would have to look like.** If (1) fails, there is one reading v for which *every* parameter d containing its code and the fixed parameters, and *every* Cohen c over L[d] in its domain, satisfy: no witness for v(c) lies in L[d,c]. This is stronger than failure to select witnesses in any one preassigned ground. The obstruction reading may be a restriction of the original one to a subcylinder. Witnesses in the full analysis can still exist on every input.

The test applies directly to the common-Cohen tower construction. It leaves two distinct questions: whether totality under the axioms of Solovay analysis implies the matched-pair test, and whether the resulting tower can be realized as the required real coverage for a finite ZF fragment.
