# Sources at the first positive-local-stage cap

Retain U, the root s with local stage U, and the initial-segment identifications of [First-stable-boundary.md](First-stable-boundary.md). Put U₁=U and Uₖ₊₁=Uₖ†¹. For each ordinary positive integer k define

    bₖ = F_s(Uₖ),        aₖ = U+bₖ.

Here b₁=s. The following gives a well-order bound on the whole ordinary countable segment below ψ_Ω(aₖ), for every fixed k. Already k=2 permits stages containing proper images at s of variable caps from another native stable base. The local hull at s itself has positive stage. Its named sources up to each Uₖ can be bounded by iterating the zero-stage path construction across finitely many bases.

### The named part of the source hull

Let M=C_U(s), for the two-stage grammar with opaque countable letters X. Its cutoff is M∩U=s. On names the ordinary values below s are precisely D_U(X), and each can be generated from the Ω seed at stage U, by the preceding proof. Inversion of an available name in M gives a finite expansion stopping at named seed entries <s. Replacing these entries with their generations from Ω proves that every named member of M is in C_U(Ω). The converse follows from seed monotonicity. This statement about names uses the effective hull inversion: a semantic hull over an uncountable seed can contain unnamed inputs. Only a finite expansion with canonical named data is needed here.

The fixed ordinals U₁,…,Uₖ belong to M. In the interval (Uⱼ,Uⱼ₊₁) the native cap atoms have base Uⱼ₊₁ and stability level one. There is no 1-stable strictly between consecutive U's. Higher-level caps are 1-stable, the top collapse has limit stable type, and a level-one point has its base as its next 1-stable. Every other strong critical atom in the interval is an image at a cap in the same interval: its open cardinal interval cannot cross either U endpoint. For c in that interval and in M, c>s; its non-seed inversion in M gives ν(c)<U. Its local stage at Uⱼ₊₁ is zero, since a positive local stage is ≥Uⱼ₊₁>U. All its ancestor data belong to M by repeated inversion. The outer stage bound even puts every demand on the path below U, although the construction below only needs the path support bound.

At such a cap c, the strongly critical source atoms ≥Uⱼ₊₁ in C₀(c) are exactly a fixed alphabet Hⱼ₊₁. It consists of the dagger words on zero whose values are ≥Uⱼ₊₁, followed by I. In the canonical predecessor test, any positive stable in the seed is one of U₁,…,Uⱼ, because these are all the 1-stables below c. Each is already a dagger word on zero. At stage zero the only first occurrences of other high strong critical atoms are further daggers or I. Conversely all the specified words and I are available at every seed. The order among the words is the finite Cantor-sum order described in the [first layer](First-cap-lower-bound.md). The corresponding block Jⱼ₊₁ at c has the same order, its least word denoting c and its remaining positions denoting proper images. All of this block belongs to M: c∈M, ν(c)<U, and the fixed sources belong to M. This calculation applies to each finite j, independently of how many cap points populate its interval.

### One induction step in the source order

Use an ordered alphabet Lⱼ(X) bounding the named strong critical members of M up to and including Uⱼ, with an embedding preserving exact X-support on their expanded names. For j=1 take

    L₁(X)=X+1+Σ_{y∈ϑ(E_X)} J+1.

The first added point is Ω, the last is U. All intervening cap blocks below U in M actually have indices below s and are covered by the [first stable calculation](First-stable-boundary.md). This alphabet may contain extra terms.

Form the path dilator Eʲ_X(Y) from the arbitrary-field construction there, using triple entries in

    Γ(Lⱼ(X) + Σ_{y∈Y} Jⱼ₊₁ + Hⱼ₊₁).

Triples contain demand, rank, and the full finite field list, and ranks decrease along the path. A proper extension is smaller than its prefix. Y-support refers only to the *new* block indices. For actual paths at base Uⱼ₊₁, the lower constituents up to Uⱼ are in M by finite inversion at the enclosing stage U, and thus have the specified Lⱼ translations. They all lie below every point of the new layer, so they belong to its local seed in the comparison. Constituents ≥Uⱼ₊₁ of a field at its cap are freely available Hⱼ₊₁ entries. The remaining constituents lie in the intervening blocks. Their indices belong to M; if an image is extracted above Uⱼ>s, its non-seed inversion in M supplies its native index. Thus this alphabet accounts for all numerical data. Whole-path control for the intervening indices follows by induction from the local kernel and from inversion of the parent at the child's outer cutoff, exactly as at U. In particular those indices are below the terminal cap. This does not require field values themselves to be small.

The divergence comparison has the same two cases. Different demands give strictly increasing outer stages at the common parent, and the earlier data can be regenerated when the new-layer indices lie below the opposing cap. At a common demand the field rank comparison applies, including if reverse availability fails. Continuing along the later branch strictly increases its outer stage. These facts give the Bachmann–Howard comparison for the translated traces; old-layer constituents take the role of fixed lower alphabet letters in this comparison. The result embeds the cap indices of the new layer in M in ϑ(Eʲ_X). Restore image offsets and the next constant by putting

    Lⱼ₊₁(X) = Lⱼ(X) + Σ_{y∈ϑ(Eʲ_X)} Jⱼ₊₁ + 1.

Order and exact X-support are preserved. Lower letters that depend on X retain their support through their earlier translations. All numerical fields and demands remain present even if their computed rank loses a constituent. At an image the source word for its position is fixed and the index translation supplies its varying data. Relative to the ordinary C_U(Ω) expansion, a low letter from an earlier cap is itself expanded until X is reached, as required for the boundary test.

For every fixed j the displayed systems are effective in X. If Lⱼ(X) is well-ordered then Eʲ_X(Y) is well-ordered for every well-ordered Y by the Veblen principle and the strict-decrease path argument. The computable Bachmann–Howard principle gives WO(ϑ(Eʲ_X)), hence WO(Lⱼ₊₁(X)). For use as dilators in X, relabel X in the lower letters and through every trace and child. The finite-support proof for this parameter action is given in the [ambient order argument](First-stable-boundary.md); the extra fixed words have empty support. Starting with the established result for L₁ gives a proof in Π¹₁-CA₀ at every fixed finite base in the list.

### Returning through the positive-stage image

For k≥2 the name bₖ is strictly between s and s⁺ and is available at every seed and stage >U+ω, using s and the fixed Uₖ. Its nonconstant source indices occur in *smaller* images when considering the interval below bₖ. A named strong critical atom between s and bₖ must be P(s,z) with z∈M and U<z<Uₖ, by the distinct cardinal intervals and the strictly increasing source comparison. The converse holds for every such source z. The atom s itself represents U. For k=1 the interval of new sources is empty. In particular the ordinary strongly critical alphabet below bₖ embeds naturally in Lₖ(X): use the older translations below s, send s to the point for U when s<bₖ, and translate the source above U for each proper image. Every old atom is below the slot for U. Thus the ordinary names q<bₖ embed in Γ(Lₖ(X)), with all X-support retained in the recursively exposed sources.

Every stage d<aₖ is either <U or U+q with q<bₖ. Here bₖ<U and there is no new named strongly critical atom in [U+1,U·2), so removing one U summand recovers the ordinary q. For admissible stages this gives a support-preserving embedding in the stage dilator

    Tₖ(X)= B(X) + Γ(Lₖ(X)),

where B is the earlier ambient bound for D_U. To check support on the new images, invert P(s,z) in C_d(Ω). The index s has fixed data. Every named source z∈M already has a generation in C_U(Ω), as proved above. Non-seed inversion expands its cap and image data; below s it uses the first-layer translations. The same normalized leaves are retained in Lₖ. Finite exact-support relabelling therefore commutes with this embedding. Restricting to admissible d is sufficient. In fact all U+q in this interval with named q are admitted: if q<s use its stage-U generation, and if s≤q then U+q≥U+s>U+ω. This enables s and its images of the indicated available sources, along with the arithmetic for q.

Finally aₖ itself is admitted and available at every later stage at all seeds, since U, Uₖ and the data of s are fixed. The earlier-stage criterion expresses ψ_Ω(d)<ψ_Ω(aₖ) by d<aₖ and its countable support being below the endpoint. Translate such nodes recursively to ϑ(Tₖ), and all ordinary terms in the countable segment into Γ(ϑ(Tₖ)). The comparators agree by the finite-support test. This ambient order is provably well-ordered in Π¹₁-CA₀. As before, its image suborder can use the inherited comparison, with fixed global program agreement a separate obligation. The bounds strictly increase: bₖ<bₖ₊₁, ordinal addition on the left preserves that inequality, and the fixed data for aₖ are available at aₖ₊₁ in every seed. Also b₂>s+1, since M contains the ordinary interval of arithmetic successors of U and F_s preserves their order. Hence ψ_Ω(a₂) already strictly exceeds the previous endpoint ψ_Ω(U+s+1).

This covers finitely many successive level-one bases within M at a time and leaves the lower bound for arbitrary stages unresolved. In particular a limit 1-stable can have earlier stables in a local seed beyond all finite dagger iterates on zero. The fixed source alphabet argument here does not settle that case. No proof reduction for the upper bound follows from the source-order induction.
