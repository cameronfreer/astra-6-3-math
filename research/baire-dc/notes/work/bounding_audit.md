# Independent audit and a sharper terminal-quotient result

17 October 2026. This note audits earlier arguments and gives a new deduction. It does not settle the stated consistency problem.

## Audit findings

The countable-generation proof in chapter 02 is valid as written. The completion-transfer construction uses joins of finitely many witness images, which preserves the upper bound required by the sweetness argument. Injectivity of the canonical Boolean map is unnecessary. The complement-graph proof correctly obtains simultaneous convergence and uses sweetness twice. I found no mathematical gap in these arguments.

The cardinal-invariant proof of nonbounding in chapter 04, sections 9 and 10, also works given the stated full-coordinate capture theorem. The countable-fragment isomorphism must fix the old terminal Hechler algebra. The asserted further-quotient monotonicity is valid for bounding. Its Knaster analogue would be invalid.

One source entry needs correction. The paper at https://arxiv.org/abs/2302.05069 is titled *Shattered Iterations*, rather than *Templates and iterations*. Its Example 3 treats the old/full Hechler diagram. Theorem 2.2 and Lemma 2.4 instead belong to Brendle's 2005 *Templates and iterations: Luminy 2002 lecture notes*, whose correct source is https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1423-1.pdf. Lemma 2.4 states countable capture of conditions and real names. The earlier analysis’s literature register already contains this correct source; some later entries conflate the two papers.

## New deduction, independently checked

The independent review in `work/independent_bounding_audit.md` confirms the argument below. Both reviews use the stated ordinary-Hechler rank lemma in BJS. No claim of publication priority is made.

Let M be a transitive ZFC model, let R in M be ccc and force that a new real exists, and let b be ordinary Hechler generic over M[G_R]. Then the terminal quotient

    RO(R * H_full) / G_b

adds a Cohen real over M[b] on every nonzero cone. Consequently it adds an unbounded real on every cone. In particular the least ordinal alpha for which Q_alpha is nonbounding is 1, since Q_0 is trivial.

This statement needs no scale hypothesis, CH, or long iteration. The explicit witness uses the fresh real before the terminal stage.

### The witness

Fix in M an injection e from 2^{<omega} into omega. For x in 2^omega let

    A_x = {e(x restricted to n) : n in omega}.

Distinct branches give almost-disjoint infinite sets. Fix v: omega -> omega such that each fibre is infinite, and put

    f_x(e(x restricted to n)) = v(n).

For b in omega^omega which hits A_x infinitely often, enumerate the hit positions in increasing order as k_0,k_1,... and set

    tau_x(b)(j) = f_x(b(k_j)).

Full ordinary Hechler forcing over a model containing x forces infinitely many hits and therefore defines tau_x(b). Every prescribed label occurs at arbitrarily large values in A_x, since e is injective and every fibre of v is infinite.

The stronger lemma proved below is

    x in N \ M and b Hechler generic over N
    imply tau_x(b) is Cohen over M[b] in the Baire-space presentation omega^{<omega}.

A Cohen real agrees infinitely often with every intermediate-model function. Applying this to g+1 proves that tau_x(b) is not eventually dominated by g.

### The ordinary Hechler rank input

Use the rank in Brendle, Judah and Shelah, *Combinatorial properties of Hechler forcing*, https://arxiv.org/pdf/math/9211202, printed pages 4-5, after Main Lemma 1.2. The ordinary-forcing version uses finite partial functions t: omega -> omega. For a dense set D of conditions, let Z be the set of initial-segment stems of members of D. Every finite partial t has a countable rank. Rank zero means t belongs to Z. At positive rank, fix a finite domain F strictly containing dom(t) and a sequence t_k on F extending t, with smaller ranks, such that for each i in F \ dom(t), the values t_k(i), k in omega, are pairwise distinct. The authors explicitly say this rank gives the ordinary-Hechler versions of their section 2 results.

### Ground branch thinning

The following elementary claim supplies the extra uniformity over fresh branches.

Suppose J in M is an infinite subset of omega and (z_k) indexed by J is an injective sequence of natural numbers in M. If some y in N intersect 2^omega satisfies

    {k in J : z_k in A_y} is infinite,

then some such y belongs to M.

Indeed, existence of such a y is an analytic statement with parameters in M. Equivalently it asserts that a tree in M, whose nodes code a binary branch together with progressively later hit levels, has an infinite branch. Well-foundedness of a ground tree is absolute between the transitive models. The reverse implication is immediate.

For each finite-coordinate rank witness (t_k), start with J_0=omega. At each new coordinate i, if such a branch exists, choose one y_i in M and restrict J to the infinitely many k with t_k(i) in A_{y_i}. If no branch exists, leave J unchanged. All intermediate sets J remain in M. For every x in N \ M, the final infinite J has

    t_k(i) not in A_x for all new coordinates i and all but finitely many k in J.

In the chosen-branch case this follows from A_x intersect A_{y_i} being finite and coordinatewise injectivity. In the no-branch case it follows from the preceding absoluteness claim. Later thinning preserves the property.

### Proof of the stronger lemma

Fix an old H^M-name U_dot in M which the top condition forces to be a dense open subset of omega^{<omega}. For each finite sigma define in M

    E_sigma = {p in H^M : some finite v extends sigma and p forces v in U_dot}.

Each E_sigma is dense. Indeed, the old forcing forces that U_dot contains an extension of sigma, and a stronger condition decides one such finite extension. Let r_sigma be the ordinary rank for the set of stems of E_sigma, with all rank witnesses chosen in M.

Work in N and fix an arbitrary full Hechler condition (s,h). Let sigma be the finite list of labels f_x(s(i)) for those i<length(s) with s(i) in A_x, in increasing order of i. Although sigma depends on x, it is a finite sequence of natural numbers and therefore belongs to M.

Among all finite partial functions t extending s, whose newly assigned values are at least h at their coordinates and do not belong to A_x, choose one of least ground rank r_sigma(t). This class is nonempty since it contains s.

If t has positive rank, use its ground rank witness (t_k). Apply ground branch thinning to its finitely many new coordinates. Since x is fresh, all but finitely many members of the resulting infinite sequence add no A_x-value. Coordinatewise injectivity also implies that all but finitely many satisfy the finitely many inequalities t_k(i) >= h(i). A remaining t_k belongs to the same class and has smaller rank, a contradiction.

Thus t has rank zero. Its domain is an initial segment and some old condition (t,h_t) forces that a finite v extending sigma belongs to U_dot. Old Hechler embeds completely into full Hechler in N, so this condition still forces the same assertion about the embedded old name. We do not assert that the old set E_sigma remains dense in full Hechler; only its ground ranks and its preserved decisions are used.

The full condition (t,max(h,h_t)) extends (s,h). Its A_x-hit labels remain exactly sigma. Append finitely many elements of A_x whose labels spell the remaining entries of v, each above the required lower bound at its new coordinate. The resulting condition forces that tau_x(b) extends v and v belongs to U_dot.

Thus below every full Hechler condition there is one forcing that tau_x(b) meets U_dot. This holds for every old name U_dot. Every actual dense open subset of omega^{<omega} in M[b] has a name forced to be dense open by the top condition, using a mixture with the entire tree outside a condition in the generic filter if necessary. Therefore tau_x(b) is Cohen over M[b].

The use of finite partial stems is intentional. Rank descent can fill their missing coordinates while avoiding A_x. At rank zero the definition itself ensures that the stem is an initial segment, so the final appending step uses an ordinary Hechler condition.

### Why this gives every cone

Choose an R-name x_dot forced to be a new binary real. The preceding lemma holds in every R-extension and for every full terminal Hechler generic. Therefore the top condition of R*H_full forces that tau_{x_dot}(b) is Cohen over M[b]. Factoring by the old terminal Hechler complete algebra yields

    H^M forces: 1_Q forces tau_{x_dot}(b) is Cohen over M[b].

Every nonzero Q-condition forces the same assertion, so each cone adds a Cohen real and no nonzero cone is bounding. No homogeneity or reflection claim is needed.

The ccc assumption on R ensures the setting agrees with the earlier analysis. The inner/outer-model lemma itself only uses the relevant old/full Hechler inclusion and the fact that x is fresh.

## Scope

This settles both the least-stage bounding question and Cohen-real addition for Q_1. It does not turn nonbounding or Cohen-real addition into non-Knaster. The earlier no-eventually-different-real result is consistent with the new witness: a Cohen real agrees infinitely often with every intermediate real.

The same argument strengthens the earlier analysis’s terminal-successor theorem. Let B=RO(P_{omega_1+1}) and let S be any countably generated complete subalgebra. Capture S in T_delta for a countable delta. Put M=W[G_delta] and N=W[G_{omega_1}]. The omitted initial iteration adds a new binary real x over M, for example a binary code for its first Hechler real. The witness tau_x(b) is Cohen over M[b]=W[G_{T_delta}], hence over the submodel W[G_S]. The top condition of the full forcing asserts this. Therefore S forces that every nonzero cone of B/S adds a Cohen real. Capturing a cone representative and applying bounding monotonicity are unnecessary for this stronger conclusion.

Together with the audited sweetness-to-countable-generation theorem, the same Cohen conclusion holds for every sweet complete core.
