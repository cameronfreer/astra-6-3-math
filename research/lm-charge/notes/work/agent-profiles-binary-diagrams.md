# Simultaneous scalar coherence on binary diagrams of forcing extensions

This extends diamond laws (`agent-lifts-diamond-laws.md`) to a set of possible finite histories. It concerns all arities. Section 4 separates the missing uniform-panel step.

## 1. Diagrams

In the choice ground take a set of vertices v in a well-founded relation with a root. At each v fix a forcing and names for the generic filters of its predecessors, specifying complete embeddings. On a transitive chain the embeddings must agree. Require that each nonroot v have one of the following forms.

* v is a forcing extension of an immediate predecessor u.
* v extends the product of the extensions at two immediate predecessors \(u_0,u_1\), over a common predecessor b of those two. This means an actual product of the private quotients over \(W_b\) with the stipulated generic filters in the two coordinate models.

Every earlier vertex below v lies under one of those immediate predecessors. The same vertex may occur below arbitrarily many others. We need no product decomposition involving all vertices at once. In the following proof the choice of immediate predecessors and base at each v is fixed in advance.

At each nonroot v assume that given a real r in \(W_v\), there is an intermediate choice model containing r and the models of the immediate predecessors, with a Cohen real over the intermediate model in \(W_v\). For example append an uncountable Cohen product at each such vertex after its prescribed predecessors are present. In that product a name for one real depends on only countably many coordinates.

Use S, the temporal disagreement metric, and the projective variance class \(\mathcal C\) of [universal Hilbert ultrafilter](universal-hilbert-ultrafilter.md) §§1–2. One can equivalently use a fixed nonzero limit ordinal for the level names, with the conventions of diamond laws. In particular every actual finite input is old.

**Proposition.** One can choose names for projective temporal laws \(P^v\) at all the vertices such that

1. each \(P^v\) belongs to \(\mathcal C\),
2. every \(P^v\) has singleton spectrum at every finite arity, hence is universally Hilbert-tight there,
3. on each arrow the higher law agrees with the lower one on every bounded scalar Lipschitz test in the lower model, at each arity.

The proposition also holds for any larger set of such diagrams fixed simultaneously before the construction. It gives no assertion for an added diagram whose arrows were not present when the names were chosen.

## 2. Seeds and towers

Take as semigroup the vectors on this entire diagram satisfying 1 and 3, with the temporal product performed componentwise. The proof of diamond laws §3 applies once there are coherent one-slot ultrafilters on the activation alphabets. These exist by recursion. At an ordinary extension use any ultrafilter extending the old one. At a binary vertex apply the scalar rectangle lemma in diamond laws §2 to the two one-slot choices. Use clopen agreement at this step if the preceding choices all had that agreement, and ordinary Lipschitz agreement otherwise. Take a further lift over any remaining forcing at the vertex. Keep cofinal minimum and vanishing mesh. For literal minimum escape restrict the infima on the rectangle to the actual tail and extend the resulting Lipschitz functions from that tail. Apply the old functional supported on that tail. Every argument is made below arbitrary forcing conditions, so names can be selected by the maximum principle.

This procedure works on any fixed limit ordinal needed for a tower in the semigroup of names. The independent reverse-slot construction provides the initial vector. The activation tower, its identities, the product agreement of scalar tests, and the weighted variance bound are as in diamond laws §3. All are componentwise or along a single arrow. The composition law passes agreement by using the conditional Lip reading on each actual ordered tuple. In particular no equalities between unrelated upper vertices need to be checked.

Choose an idempotent in a minimal principal left ideal by the coherent-tower theorem. Form its forward serial law R in that ideal. Equality of the compact unary spectra of left multiples in the ideal holds at every vertex simultaneously. Indeed the two left factorizations are identities of names, and the compact set of substitution readings in a component can only decrease on applying a left factor.

## 3. Arbitrarily many simultaneous unary singletons

Prove by induction up the diagram that the unary spectrum of R is a singleton at every vertex. At the root take the usual chronological list of [universal Hilbert ultrafilter §5](universal-hilbert-ultrafilter.md), or the single-slot construction of diamond laws §4, and lift its ultrafilter throughout the remaining vertices by §2. At a given nonroot v assume the result at the immediate predecessors. Work below an arbitrary condition naming a nonempty open patch U in the unary spectrum at v. Take U basic. A single real r suffices for its chronology partial order, using only the countable table of readings on unnamed shapes.

At each preceding vertex w use \(l_w=R^w_1\). In \(W_v\) use an intermediate model containing r and the immediate predecessor models as in §1. The following strengthening of the density calculation of diamond laws §5 is relevant. In choosing a chronological shape one can simultaneously prescribe **any finite list of predecessor slot tests, distributed across both predecessors**, with positive errors at their \(l_w\)-readings, as well as a lower cutoff on names.

Indeed, let O be the current intersection of frozen-suffix patch requirements in the chronological construction. These are open in the unary spectrum by forward seriality, and the preceding shape witnesses their consistency, with U used at the initial step. Since the spectrum of \(R^v\star R^v\) equals that of \(R^v\), there is an actual input x with all the required grid boundaries and with \(b_{R^v\star R^v}(x)\in O\). The grid strengthening follows from the prescribed-boundary argument of diamond laws §4. For \(z=x[u]\) under \(R^v\), the condition \(b_{R^v}(z)\in O\) holds on a full set. For a prescribed scalar test f originating at **either** predecessor w one has
\[
                   b_{R^v}(x)_f=b_{R^w}(x)_f=l_w f.
\]
The first equality uses agreement on the fixed-arity test of replacements at x, and the second uses the inductive unary singleton. The same actual z therefore works for every test in the given finite list, on intersecting finitely many full sets and the prescribed name tail. Its unnamed shape is a legal extension.

The open dense set of lists with a sufficiently late shape allowing a renaming satisfying this finite demand is in the intermediate model. Its density there follows by the preceding calculation and absoluteness, since the input lists and the numerical witnesses to the renaming are finite and all ordinals belong to the intermediate model. The Cohen assumption gives one chronological list meeting all those dense sets. As in diamond laws §5, take a one-slot ultrafilter l at v supported on the tails of that list of shapes with suitable renamings, satisfying all the predecessor scalar readings and the minimum tails. The finite intersection property is exactly the simultaneous density just proved.

At vertices outside the upper cone of v keep \(R_1\) as the one-slot assignment. Within the strict upper cone extend these choices and l in order by §2. The binary rectangle applies there even when only one of the immediate predecessors belongs to the upper cone. Both assignments agree with the chosen value on their designated common base. This yields one global vector A of independent reverse-slot laws. For names restricted to a forcing condition use \(R^v_1\) on its complement before making the higher choices.

The chronology gives \(X_{A^v\star R^v,1}\subseteq\overline U\) below the chosen condition. Equality of spectra in the ideal implies \(\overline U=X_{R^v,1}\), as required. This proves the induction. The higher-arity argument of diamond laws §6 applies at every vertex using the same forward and reverse serial elements of that ideal. Scalar agreement on all input shapes then gives norm tightness by the variance estimate at arbitrarily fine input shapes.

## 4. Scope

If an already available vector D of coherent laws has a compact discrepancy of zero reading on every actual input at a chosen vertex, the left product \(P\star D\) retains that zero reading by conditioning at each actual input. A finite or countable collection of such requirements can be retained this way whenever D satisfies all of them. The scalar proposition alone does not supply D.

In particular at v the chronological primitive l used above can concentrate on a sparse sequence. Its chronological support condition is an auxiliary device inside the semigroup argument. Its own future panel lift does not follow from tightness of the final \(P^v\). The proposition does not establish that coherence on the scalar coordinates of P implies a uniform bound on a compact panel in a larger model. It also does not restrict arbitrary private extensions to laws from one prescribed diagram.

## 5. Adaptive idempotents on a prepared diagram

For the same diagrams one can choose names for the adaptive programs (`adaptive-idempotent.md`) simultaneously. This requires no new large-cardinal hypothesis in the scalar setting. If the private upper nodes and the cofinal names are not fixed by the original diagram, aligned endpoints §3 (`agent-orthogonal-adaptive-alignment.md`) discusses a different way of aligning them.

Use the T alphabets and grafting product of adaptive idempotent. At each vertex use as elementary averaging law the histogram of the coefficient from §§1–3. At every limit ordinal \(\eta\) to be used choose simultaneously, by §2, cofinal ultrafilters \(D_\eta^v\) with clopen agreement on each arrow. Use the pure cofinal rule of adaptive idempotent. For every interval of ground ordinals \(\xi<\eta\), every arrow \(u\to v\), and an old countable metric alphabet X, the output programs \(R^u_{\eta,\xi}, R^v_{\eta,\xi}\) have equal old Lipschitz readings on any two inputs with this equality. At the successor step use successive scalar agreement on the actual payloads, since at a fixed shape and earlier payload history each remaining conditional test on the next payload is a bounded Lipschitz function. This starts at the last payload and works back in finite order. The outer conditional test is then Lipschitz in the coefficient vector by coupling on the union of the two supports. Grafting is a contraction, so the same argument applies on composing programs. At a limit the actual scalar values at each old ordinal agree, and clopen agreement suffices for their cofinal means by finite-valued approximation.

To align the idempotent in every component, bound by a single cardinal \(\chi\) the number of vectors of **names** modulo forced equality for programs, in the ground. Use all countable representative alphabets internally as in adaptive idempotent §2, then a fixed name-set bound in each set forcing and the product bound over the vertex set. This cardinal is chosen before building the intervals. On a ground sequence of \((2^\chi)^+\) successor cuts color each pair by the vector of its interval names. A homogeneous triple gives one vector of programs P with the idempotence equality forced in every component. In each component its representative interval has a successor as upper endpoint, so its output is tight on all bounded Lipschitz Hilbert fields, regardless of the input. All scalar agreements on the arrows follow from the preceding paragraph, including on iterated larger alphabets.

One can instead take the simultaneous coefficient limit rule of aligned endpoints §1 by using the coefficient of §§1–3 on the ordinal alphabet at each limit. The scalar verification at that step is the same as the successor case, now coupling the conditional means at common ordinals. The number of limit alphabets needed is a fixed set in the ground, since the cardinal bound only concerns programs on **countable payload alphabets**.

The scalar assertion alone does not cover an arrow that must preserve the weak observation readings uniformly on new compact panels. For the tree metric this is already necessary at the outermost coefficient. A test may observe its ordered word and ignore all descendants. In the pure limit version no claim about panel lift of the discrete cofinal choices is made either.

