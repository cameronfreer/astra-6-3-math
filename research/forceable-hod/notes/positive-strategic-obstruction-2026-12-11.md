# The countable trace forcing fails strategic closure at the first limit move

11 December 2026. Part I is general. Part II gives an additional obstruction for the [countable trace construction](trace-assembly-countable-2026-12-11.md), including the forcing before factoring off the limit trace. Its distributivity proof is consistent with the obstruction proved here.

Use the notation and the three requirements on the \(r_s\)'s in that construction. Fix \(n\) with \(\kappa_n>\omega\). In the game of length \(\omega+1\) the two players alternate strengthening conditions for \(\omega\) moves. At stage \(\omega\) the player seeking closure must produce a common lower bound. The result is independent of who starts at the finite stages.

## Part I. Every exact countable limit has a residual obstruction

Let \(B\) be a complete Boolean algebra with a decreasing sequence of atomless complete subalgebras \(A_j\), \(j<\omega\), and suppose

\[
\bigcap_{j<\omega} A_j=\{0,1\}.
\]

**Lemma.** No cone of \(B\) is strategically closed for the game above. Moreover \(B^+\times B^+\) adds a new countable sequence of ordinals, even below any pair of conditions.

**Proof.** Play two games against a proposed strategy on the same cone. At the \(j\)-th opposing move, let the current positive conditions in these plays be \(p,q\). Their least upper projections to \(A_j\) are positive. Choose disjoint positive subconditions of the two projections. This is possible even when the projections coincide, by atomlessness. If \(a_j\in A_j\) is the first subcondition, then \(p\wedge a_j\) and \(q\wedge\neg a_j\) are positive. Make these the two moves. If both plays had positive lower bounds, one would be below \(c=\limsup_j a_j\) and the other below its complement. But the limsup can be calculated on every tail, so \(c\) belongs to every \(A_j\), a contradiction.

Similarly, two product generics \(G,H\) have different traces on each \(A_j\), by the same density argument. Choose \(a_j\in A_j\cap G\) outside \(H\). This sequence cannot be old, since for an old sequence genericity would put its limsup in \(G\) and its complement in \(H\). A ground well-order of \(B\) codes the sequence by ordinals.

**Application to the quotient over the exact intersection.** Suppose instead \(C=\bigcap_j A_j\) is arbitrary. Force with \(C\), and let \(F\) be its generic. The images of the \(A_j\) in the completed quotient \(B/F\) are complete subalgebras in the extension, with trivial intersection. Here are details for the latter point. Every Boolean element of the completed quotient is represented by an old \(b\in B\), by taking the Boolean value in \(B\) that a \(C\)-name for that element belongs to the quotient generic. The projection of its image to the image of \(A_j\) is the image of \(\pi_{A_j}(b)\). Indeed the test for \([b]\le [a]\), for \(a\in A_j\), is that some \(c\in F\) satisfies \(b\wedge c\le a\), equivalently \(\pi_{A_j}(b)\wedge c\le a\). The quotient map preserves joins of old indexed families. If \([x_j]\le[y]\) for all entries of such a family, all \(\pi_C(x_j\wedge\neg y)\) miss \(F\). Their old join, equal to \(\pi_C((\bigvee_j x_j)\wedge\neg y)\), also misses \(F\) by genericity. Since

\[
\pi_C(b)=\bigvee_j\pi_{A_j}(b),
\]

an element belonging to every quotient subalgebra agrees with the image of \(\pi_C(b)\), which is \(0\) or \(1\).

If each quotient subalgebra is atomless, the lemma applies immediately. In fact for strictly nontrivial actual tails one can localize. Suppose a generic of the quotient projects to a nontrivial extension at every \(j\). Let \(e_j\) be the join of the atoms of the \(j\)-th quotient subalgebra, with the join computed there. Each \(e_j\) misses the actual generic. The \(e_j\)'s increase, since the projection of an atom into a complete subalgebra is an atom. Their join therefore belongs to the intersection and is missed by the generic, hence is \(0\). Thus all the quotient subalgebras are atomless in this setting.

In particular, if the earlier tail models are strictly above the exact intersection model, then the forcing over that intersection cannot be made strategically closed by changing its dense presentation. In the countable trace construction, this applies to \(P^n\) by §7 there. It does not by itself apply to \(Q*P^n\), whose intersection algebra contains \(Q\).

**Domination in the square.** In addition suppose \(B\) adds no countable ordinal sequences, and each \(A_j\) adds a new \(x_j\in2^{\kappa_j}\) all of whose bounded initial segments are old. Assume the \(x_j\)'s are given by old \(A_j\)-names forced new. In the product extension their two interpretations differ at each \(j\) by mutual genericity. Let \(d_j\) be their first level of disagreement. Then \(d\) eventually strictly dominates every old \(f\in\prod_j\kappa_j\).

For a fixed old \(f\), consider the vector of initial segments of lengths \(f(j)+1\), taking \(\kappa_j\) infinite cardinals. Each entry and the vector itself are old in a single extension. Its equivalence class modulo finitely many differences is forced to be a fixed old class. Indeed, for each candidate vector the value of eventual equality is computed on every tail and belongs to \(\bigcap_j A_j\). The two product generics therefore agree on these initial segments eventually, as claimed.

### In fact the square adds a Cohen real

**Theorem.** If \(B\) adds no countable ordinal sequences and has decreasing atomless complete subalgebras \(A_j\) with intersection \(\{0,1\}\), then \(B^+\times B^+\) forces that there is a Cohen real over the ground.

**Fresh sets on a subsequence.** Work over the ground \(E\). We first show how, below a suitable cone, to obtain old names \(x_i\) and a cofinal subsequence of the algebras such that

1. \(x_i\) is an ordinal subset in the \(i\)-th projected extension, with every proper initial segment in \(E\).
2. \(x_i\) does not belong to the next projected extension.

For a single generic \(G\), the intersection of \(E[G\cap A_j]\) is \(E\). To see this for a common set of ordinals choose an old membership name at each \(j\). The countable sequence of old names is old, by coding with one old well-order of the appropriate name set. The Boolean limsup for each membership bit lies in every \(A_j\), and therefore in \(\{0,1\}\), and discloses that bit since all the names agree in the actual generic. The usual coding by rank induction gives the arbitrary-set case.

Each projected extension properly extends \(E\) by atomlessness. Choose a subset of the least ordinal admitting a new subset in the first such extension. All its proper initial segments are old. Some later projected extension omits it, by the intersection result. Repeat at that later index. These choices can be made as a sequence in the single extension, using ground definability or equivalently old ordinal-subset names for the intermediate extensions. The subsequence of indices, the ordinals used, and one old name at the appropriate index for each selected set form an old sequence by the hypothesis. Localize to a condition forcing both properties simultaneously. They are set-sized assertions, using the old power sets for freshness and the set of all names for ordinal subsets over the next algebra for omission. The localization can be carried out below any initial condition. The images of the algebras in a cone still have trivial intersection, since if \(b\wedge a_i=y\) for every \(i\) and \(a_i\in A_i\), then \(b\wedge\limsup_i a_i=y\).

**The real.** Reindex after this restriction, taking the common cone as the whole algebra and writing \(A_i\) for its projected subalgebras. With two product generics, define \(r(i)\) to be the lexicographic orientation of the two interpretations of \(x_i\) as binary strings, using their first difference. They differ by mutual genericity since neither is old.

Let \(p,q\) be any two positive conditions. Since both sequences of projections increase to \(1\), for some \(m\) there is a common positive part of \(\pi_{A_m}(p)\) and \(\pi_{A_m}(q)\). We can refine \(p,q\) to decide the first \(m\) signs and have the very same positive projection to \(A_m\). Here are details of the simultaneous decision.

Force temporarily with \(A_m\) on that common part. In the resulting model use two independent copies of the quotient \(B/A_m\) below the surviving \(p,q\). For \(i<m\), each \(x_i\) is new over the \(A_m\)-extension by property 2. Their two versions are therefore different by mutual genericity of these copies. Decide their distinct initial segments through a first difference for every \(i<m\). These are **old segments in \(E\)** by property 1. Accordingly refine the common \(A_m\) condition to decide the finitely many old segments and old representatives of the two quotient conditions supplying them. Intersect the representatives with that common part and with \(p,q\) respectively. Both projections equal that common part, and the two conditions individually force the indicated old segments. In particular they still decide all these signs when their two \(A_m\)-generics are independent.

Now suppose the two current conditions have the same projection \(s>0\) in \(A_i\), for \(i\ge m\). In \(A_i\) below \(s\) choose two refinements with the same positive projection \(t\) to \(A_{i+1}\) and forcing different old initial segments of \(x_i\). The same argument as in the preceding paragraph works, now taking two copies below \(s\) of the quotient of \(A_i\) by \(A_{i+1}\). Assign these two refinements in either order and meet with the current conditions. The projections to \(A_i\) are exactly the assigned refinements, and hence the projections to \(A_{i+1}\) both equal \(t\). This decides the \(i\)-th sign in either desired direction. Repeating finitely often realizes any specified finite extension of the earlier decided prefix. Thus the real meets every old dense open subset of \(2^{<\omega}\).

**Why this holds below arbitrary pairs in the original product.** Given \(p_0,q_0\) before localization, choose a positive common part in some \(A_j\) of their upper projections. Perform the fresh-set localization inside \(A_j\) below that common part, with its tail of algebras. The preceding proof applies to the product of two copies of this localized \(A_j\). Intersect \(p_0,q_0\) with its common cone to lift the result to the full product. Such pairs are dense. The theorem follows.

This rules out any extension of the construction that requires the square of the residual forcing at a countable exact limit to preserve the reals, even if no strategy is requested. The theorem does not assert that the square of the entire iteration over a strictly lower ground adds a real.

## Part II. Failure persists before factoring off the prescribed trace

**Proposition.** In the countable trace construction over \(U\), no nonzero cone of \(Q*P^n\) is strategically closed for this game. Furthermore \(Q\) forces that no nonzero cone of \(P^n\) is strategically closed for the same game. Both assertions hold for the Boolean completions.

## 1. Two different choices at a square endpoint

Suppose the current condition is a certified \((q,p)\) as in §5 of the trace construction. Suppose \(\eta<k\) is a countable-cofinality closure point of the hull club used there, with \(q,p\in N_\eta\). Suppose \(\operatorname{otp}(C_\eta)<\kappa_n\), with either no nonzero accumulation points in \(C_\eta\) or a last one \(\gamma\). In the latter case assume \(q\) has already chosen the prefix of length \(\gamma\). Denote the rectangle of that prefix by \(r_\gamma\), and use the top rectangle as baseline if there is no such \(\gamma\).

Fix a witness \(\alpha<\eta\) along the stem of \(q\) with \(r_\alpha\le^*p\), increasing the witness to \(\gamma\) if necessary. This is legitimate since later rectangles are eventual strengthenings of earlier ones. In the case of a nonempty baseline \(r_\alpha\le^*r_\gamma\). Graft \(r_\alpha\) above a sufficiently late cutoff onto the baseline, so that the graft extends the baseline on the whole tail from \(n\). This is a valid rectangle by the stem and certificate rule. We may also demand \(r_\alpha(i)\le p(i)\) above that cutoff.

Pick a fresh coordinate \(i\) above the cutoff and any predetermined finite bound. Split \(r_\alpha(i)\) into two disjoint nonempty basic restrictions \(t^0,t^1\). Make the following two choices.

* In the grafted rectangle use \(t^0\) at \(i\), calling the resulting tail \(p^*\in B_n\).
* In the actual lower rectangle \(p\) replace its \(i\)-th coordinate by \(t^1\), calling the result \(p'\).

There is a certificate issue in the second operation if the certificate for \(r_\alpha(i)\) exceeds what the stem of \(p(i+1)\) supplies. To avoid it, first graft \(r_\alpha\) onto \(p\) itself above the same sufficiently late cutoff, and make the second replacement in that graft. Thus \(p'\le p\) everywhere and both replacements are valid. In particular \(r_\alpha\le^*p'\) and \(r_\alpha\le^*p^*\). Replacing a tree by a basic piece preserves its certificate and only increases its stem.

By the color-reading lemma of §2 of the trace construction there is a node \(s\) in \(q\) at height \(\eta\) with \(c_\eta(s)=(n,p^*)\). Requirement (3) can be met, since \(p^*\) extends the baseline everywhere from \(n\) onward and \(r_\alpha\le^*p^*\). This is precisely the grafting instance at the end of §3 there. Consequently

\[
 r_s\restriction[n,\omega)\le p^*,\qquad
 r_s(i)\perp p'(i).
\]

Nevertheless \((q\restriction s,p')\) is certified by the earlier witness \(\alpha\). A disagreement on one coordinate does not affect eventual extension. This is the move used below.

## 2. Defeating a proposed strategy for the iteration

Work in \(U\) and fix a purported strategy below some condition, including its entire graph and a certified initial strengthening among the parameters of the elementary hulls. Include a well-order for least choices. By [Rinot, Definition 1.3 and Theorem B](https://papers.assafrinot.com/rinot11.pdf), applied with every unbounded set equal to the hull club, take a \(\delta<k\) with

\[
 \operatorname{otp}(C_\delta)=\omega^2,\qquad
 \eta_j=C_\delta(\omega\cdot j)\quad(1\le j<\omega)
\]

such that all \(\eta_j\)'s are points of that club. They have cofinality \(\omega\) and are cofinal in \(\delta\). By square coherence \(C_{\eta_j}=C_\delta\cap\eta_j\), so the previous nonzero accumulation points of \(C_{\eta_j}\) are exactly the earlier endpoints.

On the \(j\)-th move opposing the strategy, take a certified strengthening of its reply in \(N_{\eta_j}\) and perform §1 at \(\eta_j\), with \(i_j>i_\ell\) for earlier moves \(\ell\). Play \((q_j\restriction s_j,p'_j)\). If the opposing player makes the first move, apply the same procedure to the initial condition. All finite histories used before the current color choice belong to \(N_{\eta_j}\). Indeed, the earlier endpoints are ordinals below \(\eta_j\), and the procedure can take least choices throughout. The opposing player may strengthen the strategy's reply when making the next legal move.

Let \(s_\delta=\bigcup_{1\le j<\omega}s_j\). This is an old prefix since \(U\) agrees with \(L\) on sequences of this length. For every \(j\), requirement (2) at \(\delta\) gives

\[
 r_{s_\delta}(i_j)\le r_{s_j}(i_j)\perp p'_j(i_j),
\]

since \(\omega^2<\kappa_n\le\kappa_{i_j}\).

No lower bound exists. Its upper tree would force the branch to extend \(s_\delta\). Any surviving lower rectangle \(v\) would have a trace witness \(r_\xi\le^*v\) on that branch. A later trace stage past \(\xi,\delta\) is eventually below both \(v\) and \(r_{s_\delta}\). Thus \(v\) cannot extend all the \(p'_j\)'s, because it would disagree with this trace at every sufficiently large \(i_j\). This defeats the strategy.

## 3. The forcing after the upper generic has been chosen

Suppose some \(q_0\in Q\) forces a winning strategy for \(P^n\) below a named condition. In \(U\) include names for the strategy and the cone among the hull parameters. Strengthen \(q_0\) to decide the initial rectangle and certify it. At each opposing move, strengthen the current upper tree to decide the next response as an old rectangle and obtain a certified pair. This can be done in the next hull. Apply §1 in that hull's endpoint exactly as before. The move played in the named game is the old lower rectangle \(p'_j\). The upper tree restriction forces that move legal and preserves all the earlier decisions.

The decreasing sequence of upper trees has a lower bound by \(<k\)-closure of \(Q\). It forces the completed finite-stage play to be a run against the strategy and the upper branch to extend \(s_\delta\). The same incompatibility argument rules out a common lower bound in \(P^n\). Thus no such strategy is forced on any cone.

## 4. Boolean completions and scope

For a strategy in a Boolean completion, on an opposing turn refine its positive Boolean response by a condition of the displayed dense presentation and run the same construction. The conflict above also excludes a positive Boolean lower bound. Indeed refine a proposed bound to a rectangle \(v\) in the quotient setting. Graft a trace from beyond both its witness and \(\delta\) onto \(v\) sufficiently late. The resulting valid extension of \(v\) is incompatible with \(p'_j\) for any sufficiently large \(j\), contradicting the Boolean inequality below that move. In the iteration setting first pass to a certified pair. Its upper component must force every earlier prefix. Otherwise it could itself be strengthened to contradict one of the upper prefix requirements while retaining the certified lower component. The quotient argument then applies.

In particular an earlier assembled limit cannot be reused as a coordinate merely by presenting this forcing as a strategically closed poset. The positive obstruction here is specific to the combination of endpoint coloring and exact coherence along square. It does not rule out using more elaborate simultaneous constructions, and does not resolve the ground question.
