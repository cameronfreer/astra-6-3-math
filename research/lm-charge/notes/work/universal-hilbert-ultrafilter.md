# A single ultrafilter with norm limits for all Lipschitz Hilbert maps

Work in ZFC. Let D be the countable set of finitely supported rational probability vectors on the positive integers, with the sum norm.

**Theorem.** There exists one ultrafilter p on D such that
\[
 \lim_p\min\operatorname{supp}v=\infty,\qquad
 \lim_p\max_i v_i=0,\qquad
 \lim_p F(v)\text{ exists in norm}
\]
for every Lipschitz map F from D into a Hilbert space. The same p works for all these maps simultaneously.

We use coherent towers (`agent-orthogonal-coherent-towers.md`), [idempotent towers](agent-tags-idempotent-towers.md), the suffix device of serial substitutions (`agent-orthogonal-serial-dense.md`), and mixed dyadic heights from exact centers (`agent-synchronization-exact-centers.md`). The new alphabet allows countably many chronological choices to be used in **one left multiplier**. The whole compactum of scalar Lipschitz readings will be a singleton.

## 1. Step functions and substitution

Write \(\bar S\) for all functions from \(I=[0,1)\) to the positive integers constant on the cells of some finite standard dyadic grid. Use half-open intervals. Let \(S\subset\bar S\) consist of the nonincreasing functions. Give both sets the distance
\[
                d(x,y)=\lambda\{t:x(t)\ne y(t)\}.
\]
Write \(\operatorname{mesh}(x)=\max_j\lambda\{x=j\}\), and \(x>y\) when \(\min x>\max y\). An ordered tuple satisfies \(x_1>\cdots>x_n\).

A law P specifies an ultrafilter \(P_n\) on ordered n-tuples from S for each positive finite n, projective under deletion of any positions. Use integration notation, with weak means for bounded Hilbert fields. Thus \(V_P F=P\|F\|^2-\|PF\|^2\). The conditional variance identity for successive draws follows by inserting intermediate weak means into this formula.

For an actual ordered tuple x replace its distinct levels in decreasing order by one ordered tuple u drawn under P of the corresponding arity. At t use the replacement function evaluated at **the same t**. Denote the result by \(x[u]\). It is again an ordered tuple from S. The replacement law depends only on the ordered partition into levels, never on the names of the levels.

In \(P\star Q\) draw x under P and then apply the replacements under Q. The composite is projective and associative. Omitting a position deletes its whole list of replacements. Replacing u first on all its levels and then restricting it to the intervals where u is used gives the same result in law as restricting first and replacing only the retained levels. All unused levels can be deleted from the final draw with the preceding tuple fixed. The occurrences of any one level that remain use a single replacement. This proves associativity, as both procedures give at t the same three successive lookups.

## 2. The variance class

For bounded nonnegative dyadic step functions \(w_i\) on I put
\[
 d_{w_i}(x,y)=\int_I w_i\,1_{x\ne y}\,d\lambda,\qquad
 M_i=\int_I w_i\,d\lambda.
\]
Let \(\mathcal C\) consist of laws for which every slot has minimum tending to infinity and mesh tending to zero, and such that
\[
                    V_{P_n} F\le 8\sum_i M_i^2                       \tag{1}
\]
for every bounded Hilbert F on \(\bar S^n\) satisfying \(\|\Delta_i F\|\le d_{w_i}(x_i,x'_i)\) for changes of one variable. We take fields defined on the full product here, though the laws are concentrated on ordered tuples.

We repeatedly use the following bounded-differences argument. For independent successive draws, if varying one input can change the conditional weak mean after the later draws by at most c, its contribution to variance is at most \(c^2\). This follows by expanding about any one of the values, and contributions sum by the conditional variance identity. A bound on a set of full ultrafilter measure at the step suffices.

One example V first draws n independent positive integers \(k_i\) along a free ultrafilter, in slot order. Assign slot i the standard grid of depth \(k_i\). Draw actual level names in global reverse order of the cells, using successive independent draws from a free ultrafilter. This gives the required strict order on a full set. Deletion is immediate. Conditional on grids, replacing a single name costs at most the integral of its weight on its cell. The sum of squared costs has outer reading zero by fineness of the grids. Changing one grid changes the conditional mean by at most \(M_i\), since all other grids receive the same joint law of names by deletion. For this last estimate one can freeze coordinate i to a constant function to compare both means to the same vector, at total cost at most \(2M_i\). The sharper \(M_i\) bound follows by taking infimum and supremum in that coordinate of each unit scalar projection of F, then integrating the two bounds in the common marginal. Thus the contribution of the independent grid draws is at most \(\sum M_i^2\). In addition, the smallest name exceeds the maximum grid depth of all slots and any prescribed fixed integer on a full set.

For the composition check, the conditional mean
\[
              G(x)=\mathbb E_{u\sim Q}F(x[u])
\]
has the same weighted bounds. For its definition on \(\bar S^n\), use one level list per slot, each in decreasing order of distinct names, concatenating those lists in slot order without identifying names across slots. When one slot changes use the union of its two level lists, identifying equal names there. The other replacements are identical and the two changed outputs agree wherever the old inputs agreed. Projectivity gives the stated bound. For a fixed ordered x, as a function of all the replacements, \(F(x[u])\) has weights
\[
                      w_{ij}=w_i\,1_{\{x_i=j\}}.
\]
This test is defined also for arbitrary replacement functions in \(\bar S\). Consequently the variance given x is at most \(8\sum_{ij}(\int w_{ij})^2\), with outer reading zero under P by vanishing mesh. The variance of G under P obeys (1). The final minimum and mesh conditions follow from the last draw for each fixed first tuple. This proves closure of \(\mathcal C\) under composition.

## 3. Arbitrary towers

Suppose \(\lambda\) is a nonzero limit ordinal and we have \(P_\alpha,R_{\beta,\alpha}\in\mathcal C\) for \(\alpha<\beta<\lambda\), satisfying
\[
 P_\beta=R_{\beta,\alpha}\star P_\alpha,\qquad
 R_{\gamma,\alpha}=R_{\gamma,\beta}\star R_{\beta,\alpha}.
\]
Construct \(B_\alpha=R_{\lambda,\alpha}\) as follows. For n slots first draw independent pairs \((h_i,k_i)\) in slot order, using an ultrafilter on \(\lambda\times\mathbb N\) with heights cofinal in \(\lambda\) in the sense of containing every end segment, and \(k_i\) tending to infinity. All heights exceed \(\alpha\) on a full set. With these data fixed, use the finite decreasing list of distinct heights followed by \(\alpha\).

At height \(h_i\) activate slot i with an ordered list of \(2^{k_i}\) distinct levels on the equal dyadic cells. Before each jump relabel all the current slots in order to fit new slots at their indicated positions. At the jump from \(\xi\) to \(\eta\) apply \(R_{\xi,\eta}\) to all active levels jointly. At the endpoint \(\alpha\) keep the actual final output with no relabeling.

All intermediate renamings are immaterial since a new substitution only uses the order of distinct levels. Deleting a slot removes its descendants by projectivity, and then removing a now redundant intervening height is justified by coherence. This proves projectivity. Inserting \(\beta\) before the final jump, for heights all above \(\beta\), gives
\[
                         B_\alpha=B_\beta\star R_{\beta,\alpha}.
\]

For (1), with the activation data fixed, conditional continuation means satisfy the original weighted bounds in each active slot. This follows backwards by the union-of-level-lists coupling from §2, inserting further slots identically. Intermediate renaming is implicit in the definition by separate ordered lists. At each jump the contribution is at most eight times the sum of squared weight integrals over the current level intervals. For a slot that already underwent a jump this bound has previous reading zero by diffuseness, since further substitutions never merge levels. For a new slot its sum is at most \(\|w_i\|_\infty M_i 2^{-k_i}\). The total conditional variance thus has outer reading zero. Changing the activation data of i leaves all other slots with the same joint marginal by the deletion calculation, and costs at most \(M_i\) in the conditional mean, as in §2. Hence the pair draws contribute at most \(\sum M_i^2\). The last jump gives the minimum and mesh conditions. This proves \(B_\alpha\in\mathcal C\). The laws \(B_\alpha\star P_\alpha\) coincide by coherence and yield the top stage.

Consequently \(\mathcal C\) has a minimal nonempty left ideal L containing an idempotent e. We include the algebraic proof. If no principal left ideal were minimal, choose a strictly smaller one inside the current one at each successor and use the tower construction at every limit. Indeed when \(\mathcal C d\subsetneq\mathcal C a\), take the next element \(ba\in\mathcal C d\), using juxtaposition for the product. This is impossible for chains with more than \(|\mathcal C|\) successor drops. A minimal principal left ideal L is a minimal left ideal, since \(\mathcal C a=L\) for every \(a\in L\).

For \(a\in L\) right multiplication \(r_a:L\to L\) is onto, since \(La\) is a nonempty left ideal contained in L. To see injectivity, take a tower through a limit \(\lambda\) of cardinality greater than \(|L|^2\) with every successor multiplier equal to a. All its multipliers belong to L, as each is a or ends in a. The maps \(p_\alpha=r_{R_{\lambda,\alpha}}\), \(p_\lambda=\mathrm{id}_L\), are onto, and \(p_\alpha=r_{R_{\beta,\alpha}}\circ p_\beta\) for \(\alpha<\beta\). Their kernel equivalence relations on L are decreasing and drop strictly at every successor if \(r_a\) fails injectivity, an impossibility. Choose \(e\in L\) with \(ea=a\). Then \(e^2a=ea\) gives \(e^2=e\).

## 4. A serial law and its compact space

For ordered slots \(1,\ldots,n\), introduce one new slot at each successive step, starting it with one level on I and applying e jointly to all active levels including the new one. Keep all n slots after the last application. Denote this law by R. It is projective since a deleted slot leaves a redundant application of e on previously active levels, canceled by idempotence. The same identity gives \(R\star e=R\). The variance argument of §3 applies with each newly introduced slot initially a single level. Thus only its introduction contributes to (1), at most \(8M_i^2\). It follows that \(R\in\mathcal C\) and \(R\in L\).

For \(P\in L\) and actual \(x\in S\), let
\[
                      b_P(x)_f=\mathbb E_{u\sim P} f(x[u])
\]
for all bounded real Lipschitz functions f on S. Take the closure of these points in the product of their compact range intervals. This compact space X is independent of \(P\in L\). Indeed \(P'=A\star P\) gives inclusion by taking the A-limit of the points \(b_P(x[v])\). Both factorizations hold in L.

Actual points \(b_R(x)\) with arbitrarily small mesh of x are dense in X. Use \(A\star R\in L\) with any \(A\in\mathcal C\) and the inclusion calculation above. One can also require x to have boundaries at any prescribed finite list of interior dyadic points. Split each crossing level interval at the required points, renaming the levels in order. In comparing the two R-evaluations match every unchanged interval by a common replacement, and give separate positions to the old and new intervals of each split. By deletion this bounds the discrepancy in a coordinate f by its Lipschitz constant times the total length of the split intervals. This tends to zero with the mesh for the fixed finite list.

Fix \(0<a<1\) dyadic and a fixed dyadic partition of \([a,1)\) into consecutive level intervals. Let \(J(x)\) keep the level intervals of x on \([0,a)\), truncating the crossing level if needed, and append this fixed suffix with fresh levels. The map
\[
                        b_R(x)\ \longmapsto\ b_R(J(x))                \tag{2}
\]
is well-defined and extends continuously to X. To prove this, fix a coordinate f and define \(H_b(z)\) for an actual \(z\in S\). Start with \(z|[0,a)\). For each interval of the fixed suffix append a new level there and apply e to every active level, evaluating replacements at the same t on the occupied part. Use f on the final step function and take the iterated reading. The map \(H_b\) is bounded Lipschitz by coupling the union of the two prefix level lists and appending identical later levels, step after step. Its final output cost is at most \(\operatorname{Lip}(f)\,d(z,z')\).

The exact equality \(b_R(J(x))_f=b_R(x)_{H_b}\) follows from the serial order. Indeed the first slots of the R-draw, one per level used in the prefix, have their own serial law by deletion. This law is the one obtained just before introducing the suffix. In all later steps, levels unused by the indicated prefix or suffix intervals can be deleted, by the restriction observation of §1. The coordinate identity proves (2).

## 5. Using all heights inside one substitution

Fix a nonempty open set U of X. Construct \(w^h\in S\) successively for \(h=1,2,\ldots\), with level boundaries including the grid of depth h, each new range strictly above all preceding ranges. Require for every finite partition of I into standard dyadic cells \(I_j\) listed from left to right that
\[
 h_1\ge\cdots\ge h_l\ge1,\quad
 h_j\ge\operatorname{depth}(I_j)
 \quad\Longrightarrow\quad
 b_R(x)\in U,\qquad x|I_j=w^{h_j}|I_j.                              \tag{3}
\]
This x is in S and the literal concatenation of equal-height pieces retains the same levels.

For the first step use density with prescribed boundaries. Suppose the construction has succeeded through height h. In the new instances with maximum \(h+1\), the new height occupies a prefix \([0,a)\). The boundary a is a multiple of \(2^{-h}\) since the frozen suffix is tiled at depths at most h. Each instance is an open constraint on the variable point of X by (2), with the identity used when \(a=1\). There are only finitely many instances. They hold jointly at \(b_R(w^h)\), since the prefix can instead be tiled by cells at depth h of height h. At its boundary with a frozen piece of the same height the two levels are distinct by the grid requirement. Thus this substitution of height h agrees with the earlier requirement up to renaming. Choose an actual point in the intersection with all the grid boundaries of depth \(h+1\). Rename its levels above all earlier ones, possible since the reading is independent of their names. This proves (3).

Define on \(\bar S\) the single map
\[
                     T(y)(t)=w^{y(t)}(t).
\]
It contracts every \(d_w\), by pointwise agreement. It maps S into S, preserves strict ordering between functions, and never increases the mesh on S since distinct heights use disjoint ranges. It preserves escape to infinity. Apply it coordinatewise to the law V of §2, obtaining \(V'\in\mathcal C\). Put \(B=V'\star R\), so \(B\in L\).

For every fixed actual \(x\in S\), \(b_B(x)\in\overline U\). In fact first replace the levels of x under V to get a height function y. Its minimum exceeds any prescribed grid depth of x, and also the greatest depth of the replacement grids, on a full set by the final choice of names in V. Consequently y can be expressed on the common grid with all heights at least that grid depth. Replacing the levels under \(V'\) instead gives exactly \(T(y)\), since both evaluations are at the same t. Thus \(b_R(T(y))\in U\) by (3). Its ultrafilter limit is \(b_B(x)\) by associativity and deletion. Since the closure of the B-readings is X, we have \(X=\overline U\).

Every nonempty open subset of the compact Hausdorff space X is therefore dense. It follows that X is a singleton.

## 6. Hilbert tightness

For every bounded Hilbert field H on \(\bar S\) Lipschitz in d, the weak mean and squared norm reading of \(H(x[u])\) for \(u\sim R\) are independent of \(x\in S\), by the singleton assertion applied to the real scalar projections and squared norm. The variance is bounded by
\[
            8\operatorname{Lip}(H)^2\sum_j\lambda\{x=j\}^2
\]
by (1). Taking arbitrarily fine x shows that this common variance is zero. In particular it is zero for \(R_1\) itself by the constant input.

Finally take p to be the image of \(R_1\) by
\[
             \pi(z)(j)=\lambda\{t:z(t)=j\}.
\]
This map from \(\bar S\) to D is 2-Lipschitz, since the sum of histogram discrepancies is at most twice the disagreement measure. The required tail and mesh conditions hold by construction. Apply the preceding paragraph to \(F\circ\pi\), which is bounded since D has finite diameter. Zero variance implies norm convergence to the weak mean, by expanding the squared distance to that mean. This proves the theorem.

The result holds in a model of choice. It does not make p a predicate that can be retained in a same-reals model of LM. In particular its use for producing a weaker charge with the desired symmetry requires a separate argument.
