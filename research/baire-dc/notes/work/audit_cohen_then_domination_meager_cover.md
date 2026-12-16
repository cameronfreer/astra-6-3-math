# Independent audit: Cohen followed by domination covers old meager codes

18 October 2026.

**Reviewed source:** `cohen_then_domination_meager_cover.md`, exact SHA-256 `1F3269C6945EACDC0071CE1BEC8F70DBBA2F8260A07139297E120A207E17FD54`.

**Verdict:** approved without mathematical correction. As throughout the forcing construction, N is understood as a transitive outer model containing M[z]. The asserted persistent inclusion concerns full interpretations of old Borel codes.

1. The recursion g(n+1)=max(g(n)+1,d(g(n))) makes all blocks nonempty and makes g tend to infinity. For each k, the set of reals disagreeing with z on every block from k onward is closed and nowhere dense: a cylinder can be extended to agree with z on any sufficiently late block. The resulting countable union is therefore a meager F_sigma set with an explicit decomposition that remains valid in further extensions.

2. For an old closed nowhere dense F_k and the finitely many strings s of length k, a single tail word can be extended successively to make every cylinder [s concatenated with that word] miss F_k. Extending the common word preserves all earlier avoidance requirements. The old dense open set of such tail words is met by the tail of the Cohen real z. Thus the function f_X(k) exists in M[z], and its values give the uniform avoidance for every possible length-k prefix. That uniformity is what permits x to be a new real.

3. The old Borel inclusion X subset union_k F_k persists to the outer model, so every point x in the full interpretation of X belongs to some interpreted F_K. Since g(n) tends to infinity and d eventually dominates f_X, eventually k=g(n)>=K and the block [g(n),g(n+1)) contains [k,f_X(k)). Agreement with z on the whole block would then put x outside F_k, contradicting x in F_K subset F_k. This proves the claimed inclusion for every new point as well as old points.

4. The function d is required to dominate functions of M[z]. Domination only over M would not justify the comparison with f_X, and the source explicitly preserves this distinction. No common threshold for all old X is required; the cover W(z,d) is fixed while the eventual threshold may depend on X.

5. Each fixed Borel inclusion persists: emptiness of its Borel difference is equivalent to well-foundedness of a coded analytic tree, whose old rank persists to further extensions. This uses no preservation of omega_1. The explicit nowhere dense decomposition independently preserves meagerness of the common cover.

6. Digitwise parity of a full Hechler generic is Cohen over its preceding model: any finite parity extension can be realized by successively choosing sufficiently large new Hechler digits of the requested parity. A later full Hechler stage dominates every function in that preceding model, hence every function of M[z]. Therefore two later full stages, with arbitrary intervening complete extensions, satisfy the lemma's hypotheses. The conclusion does not require commutation or replacement by an old restricted Hechler copy.

The source correctly limits its consequence to the category-covering operation. It does not establish relative Cohen homogeneity, a regular direct limit for a proposed homogeneity construction, or the full repair of Shelah's result.
