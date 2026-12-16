# Audit of bounded terminal names

17 October 2026. Independent review within this research session.

I reviewed `work/mixed_successor_investigation.md`. The comparison argument is correct. It proves a stronger conclusion than the draft states: for every fixed eta, U_eta[G_C] is sigma-linked, with common extensions available inside U_eta[G_C]. The proof does not show that the increasing union over omega_1 is Knaster.

This review uses the countable-envelope capture and the sweet Cohen-quotient theorem as existing inputs. It does not independently reprove those inputs or the universal mixed Cohen quotient assertion.

## The source presentation and total names

In V[G_(A_eta)], S_eta is the product of the fixed old tail I/A_eta and ordinary Hechler forcing of that model. Dense product conditions have a tail condition and one old Hechler condition. Returning to the ground model gives the proposed triples (p,s,f), where p is an arbitrary positive element of I, the finite stem is decided, and f is an A_eta-name for a function.

Names can be made total without changing the represented condition. If an A_eta-name f is known to be a function only under the Boolean value pi_(A_eta)(p), replace it outside that value by the zero function. This uses an A_eta-name, since the statement that f is a function is itself an A_eta-statement. For a general target condition, first totalize its I-name under p. Countable support capture can then be applied to this total I-name. The stage at which it becomes an A_eta-name may depend on the totalization, which is why the draft correctly defines rank by minimizing over all normalized representations.

The source conditions need not all have preterminal support below eta. Their earlier components are arbitrary I-conditions. The product presentation and the compatibility calculation remain valid with these arbitrary components.

## Compatibility, meets, and projections

The source and target compatibility tests are the same. Comparable terminal stems reduce compatibility to finitely many inequalities involving the bound attached to the shorter stem. The Boolean value of those inequalities is an A_eta-value. Intersecting it with the two earlier I-components gives the earlier component of a common extension. The pointwise maximum of the two bounds is still an A_eta-name. Incomparable stems remain incompatible.

The resulting triple represents the Boolean meet in both ambient algebras. The stem-and-tail convention matters here: already specified stem values are unrestricted, while extensions obey bounds at new positions. No resetting of a global bound is used.

The antichain proof of equality of the T_eta-projections is valid. A maximal antichain of old T_eta-conditions below t still has join t in each ambient completion because the two displayed T_eta embeddings are complete. A condition meets t exactly when it meets one member of that antichain. The shared finite compatibility test therefore gives the same answer in both algebras. Equality of all these tests determines the upper projection.

The explicit projection formula also checks out:

    pi_(T_eta)(p,s,f) = (pi_(A_eta)(p),s,f).

The right-hand condition has the correct projection to the shared base. A proposed old terminal condition is compatible with it exactly when its base component meets pi_(A_eta)(p) and the A_eta-value of the finite stem inequalities. For an A_eta-value a, p meet a is positive exactly when pi_(A_eta)(p) meet a is positive. This proves the formula directly.

Composition with the complete projection from T_eta to C gives equality of the two Cohen projections. Applied to the computed meet, this proves preservation and reflection of quotient compatibility on surviving triples. It is stronger than preservation of original incompatibility and is the correct fact to use here.

The map should continue to be described only on the dense triple presentation. No extension to a regular embedding of the completions is justified. Duplicate source or target Boolean representatives cause no difficulty. A countable linked cover of the source triples transfers directly to their images. Even for the original Knaster argument, an uncountable family whose source Boolean representatives collapse to countably many values has an uncountable fiber, and equality of the quotient compatibility tests makes that fiber linked in the target.

## The stronger sigma-linked conclusion

In V[G_(A_eta)], the tail I/A_eta is a full finite-support Hechler iteration of length at most omega_1. The explicit countable stem-assignment argument in `work/stem_centered_mixed_investigation.md` makes it sigma-centered, since omega_1 is at most the continuum of that model. This claim concerns the actual full tail there.

When this tail is held fixed and a terminal Hechler real is added, the same countable centered cover still works. Every finite subset of an old centered class has its old common extension. Thus preservation here is immediate and does not need a theorem about recomputed tails. The fixed tail is forced sigma-centered by T_eta.

The old envelope T_eta is topologically sweet. Its quotient by C has a topologically sweet dense presentation by the established Cohen-quotient theorem. Such a presentation is sigma-linked: the local finite compatibility property gives each point a neighborhood whose pairs are compatible, and a countable base yields a countable linked cover. Passing from a dense presentation to the full quotient preserves sigma-linkedness by taking upward closures of its linked classes.

Two-step iterations of sigma-linked forcings are sigma-linked. Choose countable linked covers of the first forcing and a name for such a cover of the second forcing. Densely decide a cover index for the second component. Label a determined iteration condition by that index and the cover index of its first component. Two conditions with the same label have compatible first components. Their common strengthening forces the second components to belong to the same linked class, so it forces a common extension of them. A name for that extension gives compatibility in the iteration. The pair of integer labels is countable.

Now use the actual factorization

    S_eta = T_eta * (fixed old I/A_eta).

After factoring T_eta over C, the first quotient is sigma-linked and the second factor is forced sigma-centered, hence sigma-linked. The preceding iteration argument proves

    C forces S_eta/C is sigma-linked.

Restrict its linked cover to the surviving dense triples and map the classes into U_eta[G_C]. If two image conditions belong to one such class, their source conditions are compatible in S_eta/C. Equality of the Cohen projections of their meet shows that the explicit maximum-bound meet survives in the target. This meet belongs to U_eta because its terminal bound is still an A_eta-name. Therefore each image class is linked in U_eta[G_C] itself.

This gives the precise strengthening

    C forces U_eta[G_C] is sigma-linked as an inherited suborder of B/G_C.

It is not merely an external compatibility assertion. It does not say U_eta[G_C] is a regular suborder.

## Cover, ranks, and remaining limit

Every normalized terminal condition belongs to some U_eta because its total bound name has countable hereditary support in the preterminal iteration. The sets are increasing. Their surviving parts cover a dense subset of the full Cohen quotient; density uses the ordinary generic-filter antichain argument for a ground dense presentation.

If a non-Knaster family is strengthened to normalized surviving conditions, any uncountable repetition of one strengthening already gives an uncountable linked subfamily of the original family. Otherwise retain uncountably many distinct strengthened conditions. No U_eta can contain uncountably many of them because U_eta[G_C] is sigma-linked. The intrinsic minimum rank used in the draft therefore has countable bounded fibers on this family and is unbounded in omega_1. Selecting a strictly increasing rank sequence of length omega_1 is justified by regularity of omega_1.

These conclusions isolate a real remaining case: terminal bounds must range over cofinally many stages even when arbitrary earlier conditions are already allowed at each fixed stage. The increasing union of the U_eta has not been shown to have regular transitions, Knaster quotients between transitions, or a coherent countable linked cover. The sigma-linked strengthening does not fill that gap.

The theorem and its stronger fixed-stage conclusion are suitable for promotion to the research output with this scope. The full mixed successor theorem remains open.

## Additional audit: one fresh canonical terminal bound

I also checked the later section "Refinement to one fresh canonical bound". Its lemma is correct, including equality of the projection onto the entire old envelope.

Take a normalized q = (p,s,f) in T_eta. Append the eta-coordinate condition with empty stem and lower bound f, and replace the terminal bound by the new canonical real d_eta. The eta condition forces d_eta >= f pointwise. Hence the resulting q' strengthens q, including the global bound comparison in the chosen presentation.

For the reverse projection inequality, let an old-envelope condition t = (a,u,g) meet q. If s is an initial segment of u, an earlier common strengthening forces f(k) <= u(k) at all new terminal stem positions. Decide the finitely many needed f-values and prescribe d_eta(k) between f(k) and u(k) at these positions. At the other finitely many positions prescribe any value at least f(k). This extends the previously empty eta stem legally. The resulting earlier condition forces that u respects d_eta at the new terminal positions, so terminal stem u and bound max(d_eta,g) give a common extension of q' and t.

If u is an initial segment of s, the finite compatibility inequalities concern g(k) <= s(k). They do not constrain d_eta, and the unchanged eta condition can be combined with the earlier witness. Terminal stem s and the maximum bound again suffice.

Thus q' has exactly the same old-envelope compatibility tests as q. Since q' <= q, their upper T_eta-projections are equal to q. Projection composition gives equality of their C-projections. In particular this preserves survival in a specified C-generic quotient, not just density before quotienting.

Any eta beyond a bound for the original condition's hereditary support and the fixed Cohen name is available. A family of size omega_1 can therefore be refined using recursively increasing fresh eta's. An uncountable linked subfamily of the refinements would give one among the original conditions. The argument correctly keeps the original dependence in the eta-coordinate bound f. It does not show that these fresh syntactic coordinates are intrinsic minimum ranks, and it does not prove that the resulting family is Knaster.

Verdict: the fresh-canonical-bound normalization is valid and can be included as an independently reviewed strengthening of the restriction on possible counterexamples.
