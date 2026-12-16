# Stress tests with adaptive requests and marked levels

12 December 2026. This supplement to the [referee report](negative-referee-2026-12-12.md) concerns attempts to obtain a Cohen subset by looking at the marked levels, or to defeat the dense families by naming a tree after seeing the preparation. The arguments in Sections 1–3 below use the local construction itself. They also apply with the extra separation task in the appendix of [the draft](hod-ground-D2.tex). The later sections separate what can be shown with just the bounded preparation from what uses the full assembly proof.

## 1. A direct obstruction to any Cohen decoder

Use the notation of the local lemma, with \(\rho=\kappa^+\), the fixed diamond still guessing in \(M\), and \(H\in{}^\rho 2\cap M\). Let \(G\) be generic for \(Q(H)\) over \(M\). Every \(Y\in{}^\kappa 2\cap M[G]\) avoids some dense open subset of the end-extension order \({}^{<\kappa}2\) belonging to **the smaller model \(B\)**. In particular even an arbitrary transformation of the new path using all the data of \(M\) cannot be a \(\kappa\)-Cohen subset over \(B\).

If \(Y\in M\) then \(Y\in B\), and the set of strings disagreeing with \(Y\) somewhere suffices. Otherwise take a condition \(P_0\in G\) forcing newness of the chosen binary name. Make the name a binary function everywhere, by defaulting off the cone. For \(\xi<\kappa\) put

\[
 A_{\xi,j}=\{T:T\text{ decides }\dot Y\restriction(\xi+2)
                          \text{ and forces }\dot Y(\xi)=j\}.
\]

For \(\kappa\le\xi<\rho\) let \(A_{\xi,0}=Q(H)\) and \(A_{\xi,1}=\varnothing\). Closure gives predensity of each union. Below every stronger condition than \(P_0\), some bit admits opposite decisions, and either such decision can be refined to decide the longer segment. Thus these are legitimate data for the existing decision task. The same club of witness closure and tagged diamond argument gives a correctly constructed seed in \(G\) below \(P_0\).

For every split \(t\) of that seed the recorded index \(\xi_t\) is below \(\kappa\), and the two child regions force opposite bits at that index. In addition, each child region forces a definite bit at \(\xi_t+1\). Use the old deciding tree containing the region to read that second bit in \(M\). If \(t'\) is any proper descendant split of \(t\), then

\[
                     \xi_{t'}>\xi_t+1 .
\]

Indeed both decisions at \(t'\) refine the one child of \(t\) containing \(t'\). The former child already determined all of the displayed initial segment. The extra bits of the record, for the two sides of at most \(\kappa\) nodes, are a set in \(B\) by ordinal sequence agreement. The entire seed and the original record are there as well.

Here is a dense open set in \(B\) avoided by \(Y\). On a candidate string follow the seed by the recorded first bits while they are available. Report a violation as soon as the accompanying second bit disagrees with the recorded value for the selected side. The set of strings reporting a violation is open. Given any string \(u\), if no violation has yet occurred, follow the available first bits, taking the prescribed limit splits. If some first bit is known but its second bit is still missing, append a violating bit. Otherwise one reaches an index \(\xi_t\ge |u|\), since the indices increase strictly along a route. Extend \(u\) arbitrarily up to this index, choose a side, and give the wrong accompanying bit. This proves density. The actual generic branch on the seed always supplies the recorded second bit, so \(Y\) avoids this dense set.

This proof works also at \(\kappa=\omega\). It uses only the original test on decision families and the actual old conditions witnessing correct side decisions. It needs neither an additional diamond tag nor an appeal to an abstract minimal-degree theorem.

## 2. What happens to the *next* hit

Let \(E\in M\) be any family of designated strings with at most one string of each length. Suppose that for every \(\delta<\kappa\) it is dense in \(Q(H)\) to extend the stem through some member of \(E\) of length above \(\delta\). This is the premise relevant to the next-hit obstruction. There is a dense set of seeds on each of which the following stronger control holds.

> Every edge between successive splitting nodes contains a hit strictly above its starting split, possibly at its ending split. Given the complete past list of hit heights on this seed, there are at most two possibilities for the next hit height.

For \(\xi<\kappa\), use as \(A_{\xi,j}\) the conditions whose stems decide \(x(\xi)=j\) and already go through a mark of length \(>\xi+1\). Pad the other indices as in Section 1. The unions are dense by hypothesis. At \(\xi=|\operatorname{stem}(T)|\) both answers are possible below \(T\), by basic restriction on the chosen side and then meeting a high mark. The decision task is therefore legitimate with \(P_0\) top. In particular correct seeds are dense, since one starts a seed under every earlier condition at a correct stage.

At a designated split \(t\) of such a seed, the first child piece was already restricted through \(t{}^\frown 0\) before the algorithm found an index admitting opposite answers there. This forces \(\xi_t>|t|\). The algorithm places *both* child regions inside conditions of the corresponding decisions. Each such condition has a mark beyond \(\xi_t+1\) in its stem. The stem on that side of the seed is the next split on that side, so the desired mark is reached on the intervening edge. This is an inclusion of trees, valid even for new paths.

For the assertion about the past, a known positive hit determines the entire prefix of its length, since there is only one mark at that length. Take the last known such string, or the union of the known strings when there is no last one, or the empty string at the beginning. A hit at the union length itself can be checked immediately. From the determined prefix to the next split there is only one continuation. If no new hit occurs there, the two continuations at the split each encounter a hit before they can split again. This gives at most two values. The same bound applies when a specified interval of further misses is also part of the known past, by deleting the incompatible choices. This proves directly why arbitrarily late possible **future** hits do not give arbitrarily late possible **next** hits below such a seed.

This calculation is robust for windows selected in the upper model. Given any list \(\langle E_\nu:\nu<\kappa\rangle\in M\) of families satisfying the same future-density premise, require in \(A_{\xi,j}\) that the stem has already hit each \(E_\nu\), \(\nu\le\xi\), above \(\xi+1\). Fewer than \(\kappa\) dense requirements can be met by literal descent and closure. The ability to take either decision at an old split is preserved. The resulting seed satisfies the edge assertion for \(E_\nu\) at every split of length at least \(\nu\). For a fixed family this gives the next-hit bound once a sufficiently high hit has been reached. If the windows themselves are only defined using the new generic, the no-Cohen argument of Section 1 still applies to any proposed binary output.

## 3. Joint decoders using earlier paths

Assume now the model and cardinal conclusions of Section 9 of the draft. For every regular index \(i\), if \(Y\subseteq\kappa_i\) in \(U_0\) has all proper initial segments in \(K\), then \(Y\in U_i\).

Otherwise continuity gives a first exit at \(j+1\le i\), so \(Y\in U_j\setminus U_{j+1}\) and \(j<i\). In the local representative-index argument applied to this particular \(Y\), the record recovers the full \(x_j\) by querying at most \(\kappa_j\) positions of \(Y\). The list of these positions and the record are in \(K\). Those positions are bounded in \(\kappa_i\) by regularity. Thus \(x_j\) can be recovered in \(K\) itself, a contradiction.

A putative \(\kappa_i\)-Cohen subset over \(K\) has all its proper initial segments in \(K\), by the old dense length requirements. It belongs to \(U_i\) by the preceding paragraph. Apply Section 1 with \(B=K_{i+1}\) and \(M=U_{i+1}\). Its dense open obstruction belongs to \(K\), with the same strings, and rules this out. This includes a decoder using all the lower paths, unrelated cuts and the preparation simultaneously. This third argument is a consequence of the tower. The purely local arguments in Sections 1–2 are available independently of the tower whenever the local hypotheses hold.

## 4. A bounded preparation argument against a diagonal tree

At each cut \(\beta\), put \(\kappa=\kappa_\beta\). In \(K_\beta\), let \(D_\lambda=e_{\lambda+1}\restriction\lambda\) if both \(\lambda,\lambda+1\) are stored heights and the latter has a designated node \(e_{\lambda+1}\). Leave the value undefined otherwise. For every \(z\in{}^\kappa 2\) and club \(C\subseteq\kappa\), there is a \(\lambda\in C\) of cofinality \(\omega\) with \(D_\lambda\) defined and equal to \(z\restriction\lambda\). In particular filling in arbitrary defaults gives a diamond sequence on cofinality \(\omega\).

Here is a separate proof requiring only the bounded preparation through the simultaneous reading lemma. It does not use the tree forcing, its distributivity, or any unbounded-support joint play. It also gives an alternative to the count of at most two collisions when the target is a single profile.

Work in \(L\) with any \(S_\beta\)-condition forcing the hypotheses on the names for \(z,C\). Make a countable sequence \(B_j\) of literal pure checkpoints with full descent on every higher label, freezing the preparation through \(1\) and leaving the trees at \(0,1\) unchanged in every continuing label. Denote the heights by \(h_i^j\) at cuts \(i\le\beta\). Put

\[
       P^j=B_j^\beta(z\restriction h_\beta^j),\qquad
       T_i^j=(P^j)_i \quad (i<\beta\text{ a cut}).
\]

These are names for the values at the actual generic. At each \(j\) make one simultaneous reading as follows.

* At \(\beta\) read \(z\restriction h_\beta^j\) and a point of \(C\) above \(h_\beta^j\).
* At each interior cut \(i\) read the stem of \(T_i^j\) through \(h_i^j\), and its full length.

The values are in the indicated \(H_{\kappa_i}\). Use the bounded reading lemma starting at \(1\), then the pure rule fixing the prefix through \(1\), to raise the next heights strictly above the respective bounds. The bounded reading construction preserves the trees through \(1\) on every continuing input, since its first step freezes them. Use a literal lower bound \(B_*\) appending the intersection levels. The successors above \(1\) have the required countable closure, and the real tree was unchanged. At each cut only a countable list of old programs for that cut, including its own readouts, is needed.

Write \(\lambda_i=\sup_jh_i^j\). At the endpoint \(s_\beta=z\restriction\lambda_\beta\), and \(\lambda_\beta\in C\) has cofinality \(\omega\). At an interior cut let \(s_i\) be the union of its read stem segments. It is a split in \(\bigcap_j T_i^j\), by the strictly interleaved inequalities between the heights and the stem lengths. The labels satisfy

\[
   B_*^i(s_i)=B_*^\beta(s_\beta)\restriction i,\qquad
   (B_*^\beta(s_\beta))_i=\bigcap_j T_i^j .
\]

Append one level at \(\lambda_i+1\) at every cut \(i\le\beta\). Propose

\[
        e_i=\begin{cases}
               s_i{}^\frown 0,&s_i\ne 0^{\lambda_i},\\
               s_i{}^\frown 1,&s_i=0^{\lambda_i}.
             \end{cases}
\]

At a hit use the old label \(B_*^i(s_i)\) restricted at every earlier cut \(j\) through \(e_j\), and at every noncut by the first basic restriction. This is a local construction from the readouts at \(i\), its own old label and the earlier designation outputs. Accept on an arbitrary tested tuple only if the data have the required lengths, the preceding cuts all accepted, the indicated restrictions are legal and aligned, and the following test succeeds. At every earlier cut \(j\) with \(e_j\restriction\lambda_j\) nonzero the corresponding tree of \(B_*^i(s_i)\) must have a node at \(\lambda_j+1\) outside both \(e_j\) and the zero node. If a test fails omit the designation, keeping height \(\lambda_i+1\). On the actual tuple through the intended strengthening, the split at \(s_j\) provides the desired alternative whenever \(s_j\) is nonzero. Alignment follows from the displayed identities and the identical first restriction rule at noncuts. All tests therefore succeed there.

For completeness here is the ordinary filling rule that makes these instructions work on **all** tested tuples. Use the new anchor on input zero. At any ordinary nonzero input at \(i\), take its old label \(P\). At \(j<i\) a collision means that the new zero string and the new designation, when present, cover the level \(\lambda_j+1\) of \(P_j\). If a collision is through a node with nonzero restriction to \(\lambda_j\), it must be through an accepted \(e_j\). There cannot be two such collisions, since the later one would identify \(P\) below it with its tested old label and the extra test would give an alternative at the earlier one. All other collisions have the old zero prefix and hence the old anchor below them.

If there is a last collision, restrict through an available exceptional node there and take its already constructed new label below. Retain the suffix strictly above it. If there are no collisions, retain the whole interval. The additional case occurs when the nonempty collision set has no largest element. Let \(d\le i\) be its supremum. The old prefix below \(d\) is exactly the old anchor, since zero-prefix collisions are cofinal there. Use the new anchor below \(d\) and retain the suffix starting at \(d\). This gives literal descent on the replaced interval in this case. On each retained cut choose deterministically a node outside the exceptions and restrict through it. At every retained noncut take the second basic restriction.

For a retained cut the construction on truncation has exactly the same preceding collisions. In the supremum case this includes the cut \(d\) itself when \(d<i\), since the collisions are cofinal below \(d\) and \(d\) is not a collision. Thus exact alignment holds. The only nontrivial separation case is when \(d=i\) and an ordinary miss shares the preceding flags of a hit. Here the ordinary label is the anchor and the hit label passes through the accepted nonzero \(e_j\)'s at all earlier cuts, cofinally many of them. This yields the required unbounded incompatibility. In all other cases the first and second restrictions at late noncuts give separation. The operation uses only the preceding flags and the current tests. Temporal descent follows from the retained suffix, or from anchor descent when \(d=i\). At a last collision the corresponding prefix already satisfies the public alignment, and the unchanged outgoing certificate is respected by the retained stronger next tree.

This defines a condition literally extending \(B_*\). For the actual generic containing it the proposal at \(\beta\) succeeds, giving the assertion about \(D_{\lambda_\beta}\). Since we started below an arbitrary condition this proves the bounded assertion. Full agreement transfers it to \(K\), including for subsets and clubs defined from the **whole** preparation.

In particular no preparation-dependent \(\kappa\)-perfect tree with closed splits in \(K\) avoids all sufficiently late marks. Given a path through it and any club of requested heights, intersect with the club of split heights on that path. A correct guess there puts the designated successor of that prefix in the tree. This works above an arbitrary prescribed node of the tree as well. The candidate tree is allowed to have been defined by looking at the designation sequence itself. The argument makes no assertion that there were no intervening hits.

## 5. A bounded dependency graph for the evaluation rule

Here is a way to check the suspected self-reference of the lower-output oracle without assuming any of the closure conclusions. In a set forcing extension of \(L\) testing a proposed tuple through a cut \(\gamma\), take vertices

\[
     (i,c,t),\qquad i\le\gamma\text{ a cut},\quad
     c\text{ a ground program at }i,\quad
     t\text{ a node of its expression}.
\]

This is a set. The inputs to the vertex are the values of the immediate children at the same \(i,c\) and the root values of **all** programs at the strictly smaller cut indices. This dependency relation is well-founded. Given a nonempty subset choose its least \(i\), then any code \(c\) occurring there and a minimal node for that expression among the selected nodes of \(c\). There is no need to well-order arbitrary truth predicates.

The other inputs are supplied by the restriction of the tuple to indices below \(i\), ground constants and the tables already fixed at strictly smaller bounded stages. In particular a table at \(j<i\) is supplied by a name over \(S_{j+1}\) and \(j+1<i\), since \(i\) is a cut. The set structure at this vertex is computed in \(L[g\restriction i]\) by a fixed definition. A single well-founded set recursion now supplies the values using set satisfaction. It follows by the same recursion on the induced subgraph that extending the tuple beyond \(i\) leaves all the old vertex values unchanged. The underlying relative constructible models and bounded name valuations are the same. This deals also with an ambient testing extension in which some cardinals have changed, since the structures in which the expressions are evaluated are taken from those specified relative constructible models.

A code could contain its own description as data, or a formula inspecting a putative code for the next program. Neither gives it an edge to the truth values at its own cut. Its only same-cut inputs are the child values in its well-founded expression. The formula measuring satisfaction of a node is used outside the structure being tested. References to a lower code chosen by an \(S_n\)-antichain are harmless, since all lower root values are already vertices below the current one and the relevant \(G_n\) is available. The combined supply of lower outputs has hereditary size at most \(\theta_i\) in the interpretation at \(i\).

For the legality test defining \(S_\gamma\) in \(L\), the earlier bounded orders, their names and the program syntax are a set of parameters. Admissibility of all initial tuples can be required at once by their arithmetic and agreement formulas. The graph construction and uniqueness are one fixed first-order assertion about sets. Its truth in set forcing extensions is tested by the ordinary forcing relation of those set forcings. No current \(S_\gamma\)-generic occurs in this assertion. There is no inference from assumed nonvacuity of test tuples. The lift and lower-bound arguments verify all required implications on whatever tested tuples exist. Only after the agreement proof does the tuple in the actual \(S_\gamma\)-extension enter as a witness. This direction of implication blocks a diagonal use of a purported failure of the test on the eventual generic.

## 6. A direct calculation of residual projections

For a fixed \(n\) work in \(K_n\) and put \(T_d=S_d/G_n\) for \(d\ge n\), with \(T=S/G_n\) on conditions of support reaching \(n\). For an old condition \(q\) of support through \(a\le d\) write

\[
            B_d(q)=\{r\in T_d:r_{\le a}\le q\}.
\]

These sets of stronger restrictions satisfy the exact identity

\[
          B_e(q)=\bigcup_{r\in B_d(q)} B_e(r),
                     \qquad a\le d\le e.
\]

For the nontrivial inclusion take \(r=t_{\le d}\) for \(t\in B_e(q)\). Membership of that restriction in the quotient follows from the fixed lower generic. Translating a name \(\sigma\) with support bounded by \(d\) recursively by replacing each condition in each pair with all members of \(B_d(q)\) gives \(\sigma^d\). Even at support exactly \(d\) include all stronger conditions. The identity gives \((\sigma^d)^e=\sigma^e\) literally by internal induction on names.

The bounded quotient \(T_e\to T_d\) lifts arbitrary prescribed stronger prefixes, so the translated atomic tests are equivalent at every common larger bound by the set forcing theorem. Equivalently, for a generic filter the lower condition is present exactly when some member of its displayed set at the higher bound is present. Directedness and the dense family reaching that bound give both directions. Thus the atomic residual relation for two set names and a condition is computed in any \(T_d\) large enough to cover all three, using all members of \(B_d(q)\) for the condition. A predicate for the preparation generic can be tested there too by additionally bounding the name rank of the proposed member. The support index of a condition is explicitly coded in it, so its rank bounds that index. This is a calculation with bounded set projections before any application of the class theorem for the rectangles.

The passage to fixed formulas uses the usual density clause for an existential. If a definable dense class of rectangles depends on the full preparation, its formula and set parameter names suffice to make the next move. The proper class of its members never has to become one of the objects supplied to a local program. Only a selected rectangle name is used. For the simultaneous read of its bounded small data, the whole-list relation code from Section 5 of the draft can then be chosen on a stronger condition. Accordingly, a diagonal definition over all future preparation supports adds no dependency edge to the graph above.

## 7. A supplementary test with a club of forbidden windows

The following statements are unnecessary for the main construction. They test a stronger form of the attempt to avoid marks. At a cut \(\beta\) put \(\kappa=\kappa_\beta\) and define

\[
 W_\beta=\{\lambda<\kappa:\operatorname{cf}(\lambda)=\omega,\
             \lambda,\lambda+1\text{ are both levels and }
             x_\beta\restriction(\lambda+1)=e_{\lambda+1}\}.
\]

In the local extension \(U_\beta\) this set is stationary. In \(U_{\beta+1}\) the bounded preparation result of Section 4 still holds by agreement through length \(\kappa\). Given a club name for the local forcing, run a descending sequence \(T_\alpha\), \(\alpha<\kappa\), with increasingly long stems and decisions of club points \(c_\alpha>\alpha\). Take proper lower bounds by closure and extend the stems beyond the stage at each move. Their full union is a binary string in \(U_{\beta+1}\). Apply Section 4 to this string and the club of closure points of the stem lengths and the \(c_\alpha\)'s. At a correct \(\lambda\) the union of the earlier stems has length \(\lambda\) and is a split in their literal intersection. Restrict through the guessed designated successor. This forces \(\lambda\) into both the named club and \(W_\beta\).

There is also a joint version after the class forcing theorem has been established, using the assembly in the draft. It avoids any assumption that the quotient at a cut satisfies the chain condition there. Work with \(n=1\) and the residual preparation over \(K_1\). Given a name for a club in \(\kappa\) in the \(\mathbb P^1\)-extension, build the first \(\omega\) ordinary selected checkpoints \(A_j\), with the first controlled top above \(\beta\). In passing to the next checkpoint do two things.

1. Obtain a stronger requested rectangle forcing an ordinal \(c_j\) of the club above \(h_\beta^j\). Use the already proved rectangle forcing relation, so this is a fixed-formula test for the residual preparation.
2. In the activation require \(h_\beta^{j+1}>c_j\) and, at all already controlled cuts \(i\), require \(h_i^{j+1}>|\operatorname{stem}(R_i^j)|\), where \(R^j\) is the selected rectangle. These ordinal bounds are small data at their respective cuts.

At the fresh supremum \(b_*\) of the selected tops, first construct the ordinary mixed intersection levels at cuts below \(b_*\), as in Section 7 of the draft. Let \(R\) be the actual intersection on \([1,b_*)\). At each internal cut \(i\), the union \(s_i\) of the selected nonzero inputs from first control onward is a nonzero split of \(R_i\) of length \(\lambda_i=\sup_j h_i^j\). This uses the interleaving imposed in step 2. The old intersection label at \(i\) on \(s_i\) is exactly \(R\restriction[1,i)\) on the active interval.

Before initializing the fresh supremum, append one simultaneous designation \(e_i=s_i{}^\frown0\) at each of these internal cuts. The local program obtains \(s_i\) from the terminal designated inputs at that cut in the earlier controlled checkpoints. They are supplied by the same mixture of restricted programs used for the mixed limit. All those checkpoints were successor responses, since the run has length \(\omega\). The proposed label is its own old intersection label restricted through the lower \(e_j\)'s and by the first noncut restrictions, with the fixed anchor below \(1\). On additional tuples require that each \(s_i\) be nonzero of the right length and that all earlier proposals be accepted. Test legality and alignment, and require the corresponding old label to have an alternative outside both exceptional nodes at every earlier internal cut. Omit the designation on failure. On the actual tuple the other successor of each \(s_j\) is the required alternative.

In the ordinary case there can be at most one collision. A later collision through a designation precludes any earlier one by the alternative test. A later zero collision forces the old prefix to be the anchor, and no accepted designation can cover the other successor of an old zero string because it has nonzero predecessor. The last-collision or no-collision rule of Section 4 therefore applies directly. It gives a literal extension on the proper restrictions below \(b_*\).

Now initialize \(b_*\) with height zero full and height one carrying the anchor at \(0\) and the refined \(R\) at \(1\). The program uses the same list of earlier selected tops as the ordinary joint limit, followed by the indicated restrictions through the new lower designations and first noncut choices. Check alignment and default to the anchor if necessary. The initial choice at \(b_*\) has no old restriction to extend. Every earlier checkpoint has support strictly below \(b_*\), so the mixed comparisons still hold to all these checkpoints. In particular all the club decisions are retained under the final rectangle and the interval \([h_\beta^j,h_\beta^{j+1})\) contains the corresponding \(c_j\). The ordinal \(\lambda_\beta\) is forced into the club and is now an actual hit at its successor. This proves stationarity in \(U_1\). The last ccc step to \(U_0\) preserves it. The numerous hits here are still subject to the local restrictions of Sections 1–2.

## 8. A second proof of preservation through all lower windows

There is a shorter route to the last conclusion of Section 7, conditional just on the tower calculations in the draft and the local stationarity argument. It also gives an extra chain condition conclusion at a cut. Let \(i\) be a cut and \(\lambda=\kappa_i=\theta_i^+\). Choose \(n<i\) with \(\mu=\operatorname{cf}^K i<\kappa_n\). The actual filter on \(P^n_i\) in \(U_n\) meets a cone which is \(\lambda\)-cc in \(U_i\). No assertion that every condition of the given presentation is on such a cone is needed.

Work with the Boolean completion \(\mathcal B\) in \(U_i\) and its complete tail subalgebras \(\mathcal B_j\), \(n<j<i\). Let \(F\) be the actual Boolean generic giving \(U_n\), and take \(j_\nu\), \(\nu<\mu\), increasing and cofinal in \(i\) in \(K\), beyond \(n\). Given any function \(f:\zeta\to\eta\) in \(U_n\) on ordinals, for each \(j=j_\nu\) there is a function \(A_j\in U_j\) with \(f(\alpha)\in A_j(\alpha)\subseteq\eta\) and \(|A_j(\alpha)|\le\kappa_j\) for every \(\alpha<\zeta\). Indeed the quotient to \(U_n\) over \(U_j\) has size at most \(\kappa_j\). Take all possible values on deciding conditions in a name, using one condition forcing the indicated domain and range if necessary.

As in the continuity proof, in \(U_n\) use a single well-order in \(U_i\) of the candidate Boolean functions on \(\zeta\times\eta\) with values in \(\mathcal B\). At \(j_\nu\) choose the least such \(a_\nu\) with values in \(\mathcal B_{j_\nu}\) whose evaluation by \(F\) gives a cover of \(f\) of width at most \(\kappa_{j_\nu}\). The preceding argument supplies such candidates. The list of indices has length \(\mu<\kappa_n\), hence is in \(K\), so \(\langle a_\nu:\nu<\mu\rangle\in U_i\). Take coordinatewise in \(U_i\)

\[
                b=\bigvee_{\sigma<\mu}
                          \bigwedge_{\sigma\le\nu<\mu}a_\nu .
\]

Every bit of \(b\) belongs to the intersection of the tail subalgebras, hence is zero or one. Let \(A\in U_i\) be given by the one bits. Evaluation of this ground Boolean expression by \(F\) shows that \(A\) covers \(f\), and at each \(\alpha\) it is contained in the union of the evaluated \(A_{j_\nu}(\alpha)\)'s. This union has size at most \(\theta_i\) in \(U_n\). As \(\lambda\) remains a cardinal there, the width of \(A\) was already \(<\lambda\) in \(U_i\). Thus the extension has a uniform pointwise cover in \(U_i\) for every such \(f\).

To get the cone directly, enumerate in \(U_i\) all maximal antichains of \(\mathcal B\) and index its elements by ordinals. In \(U_n\) let \(f\) pick the index of the member of each maximal antichain in \(F\). Apply the preceding paragraph and take \(q\in F\) forcing the single assertion that the generic choices on all these antichains belong to the fixed cover. Every member of an old maximal antichain compatible with \(q\) has to be on its list of fewer than \(\lambda\) possible choices. Otherwise its meet with \(q\) forces a violation. Extending an arbitrary antichain below \(q\) to a maximal antichain in the full algebra now proves the cone is \(\lambda\)-cc. An actual rectangle below \(q\) can be used instead.

Thus \(\lambda\)-stationary sets from \(U_i\) survive to \(U_n\) and then also to \(U_0\) by the final forcing of size \(\le\kappa_n\). In particular \(W_i\) of Section 7 stays stationary. This alternative avoids arranging the extra joint limit in Section 7 if one only wants preservation. It uses as input the regularity and continuity already established in the manuscript.

There is also an approximation counterpart. If \(Y\subseteq\eta\) belongs to \(U_0\) and \(Y\cap a\in U_i\) for every \(a\in U_i\) of \(U_i\)-size \(<\kappa_i\), then \(Y\in U_i\). Otherwise at a first exit \(j+1\le i\) the set of indices queried in the local decoding record belongs to \(K\) and has size at most \(\kappa_j\). The indicated approximation would give \(x_j\in U_i\), a contradiction. This is the unbounded-domain form of Section 3.

## Assessment

I found no diagonal counterexample. The paired-bit argument gives an independent obstruction to a Cohen decoder. The bounded diamond argument explains how a preparation-dependent perfect tree can be reached without supplying its entire code to a program at its own rank. The graph and projection calculations keep arbitrary evaluation of future class formulas outside the local syntax. The supplementary arguments are checks on the proof proposal, not part of the justification required by the manuscript.
