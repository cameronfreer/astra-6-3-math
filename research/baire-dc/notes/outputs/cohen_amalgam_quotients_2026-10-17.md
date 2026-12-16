# Mixed Cohen quotients survive canonical Cohen amalgamation

17 October 2026

The preceding continuation proved that every complete single-Cohen factor of
\(\operatorname{RO}(\operatorname{Add}(\omega,\kappa)*\mathbb H_{\rm full})\)
has a Knaster quotient. This note proves closure under canonical Cohen amalgamation towers. In particular, the conclusion covers new Cohen names mixing several copies of such a block. The attachment on the old side may itself mix earlier vertices.

The proof uses comparison maps preserving finite meets and Cohen projections. It does not require those maps to be complete embeddings. This distinction avoids the known failure of regularity when old Hechler forcing is compared with full Hechler forcing after a nonbounding extension.

These are deductions checked by the primary researcher. They have not received an independent review or formal verification. The universal mixed-factor question for the full Hechler iteration \(P_{\omega_1+1}\), and the original consistency target, remain unresolved.

## 1. Statement of the closure theorem

All assertions are in ZFC. A Cohen algebra means the completion of one countable atomless forcing, with its specified complete embedding. Canonical amalgams have finite-support direct-limit completions at limits.

**Theorem 1.** There is a class \(\mathcal A\) of Knaster complete Boolean algebras with the following properties.

1. For every cardinal \(\kappa\),
   \[
   \operatorname{RO}(\operatorname{Add}(\omega,\kappa)*\mathbb H_{\rm full})
   \in\mathcal A.
   \]
2. If \(B\in\mathcal A\) and \(C\lessdot B\) is a complete Cohen algebra, then
   \[
   C\Vdash B/G_C\text{ is Knaster}.
   \tag{1}
   \]
3. Suppose \(B_0\) and all \(E_\alpha\) belong to \(\mathcal A\), and
   \[
   B_{\alpha+1}=B_\alpha*_{C_\alpha}E_\alpha
   \quad(\alpha<\lambda),
   \tag{2}
   \]
   where every \(C_\alpha\) is Cohen. Then the canonical finite-support limit
   \(B_\lambda\) belongs to \(\mathcal A\), for every set ordinal \(\lambda\).

Thus arbitrary canonical Cohen amalgamation towers of Cohen-Hechler blocks have (1). No CH assumption, countable restriction on the tower, or restriction to names from one vertex is needed.

The proof defines \(\mathcal A\) through countable capture. The capturing algebra is allowed to be larger than its sweet definable part. Requiring that sweet part itself to have a Knaster ambient quotient would return to the stronger local-sweetness condition already obstructed in the earlier analysis.

## 2. Presentations with Borel compatibility and finite meets

We use real-coded presentations \(P\), with a formal zero included for calculations and omitted as a forcing condition. Require the following in every forcing extension of the model containing the presentation code.

- The set of codes, the zero test, and incompatibility are Borel.
- A Borel operation \(m(p,q)\) represents the exact Boolean meet of the two conditions. It is zero exactly when they are incompatible.
- Recomputing the presentation gives a forcing equivalent to a sweet forcing.

Different codes may represent the same Boolean value. The order is the semantic Boolean order. We do **not** require it to be Borel. In particular, the construction below does not assume that equality or inclusion of arbitrary coded Boolean values is Borel.

Every Boolean value has a code as a countable join of conditions, since the forcing is ccc. We use these codes to specify elements of the old completion and its Cohen factors. We keep the dense forcing presentation itself closed only under finite meets. In particular, we do not enlarge an intermediate set of conditions by arbitrary new countable joins when comparing it with a recomputed forcing.

### Basic examples

Let \(K\) be countable Cohen forcing or trivial forcing. The completion of
\(K*\mathbb H_{\rm full}\) has such a presentation.

Use conditions \((U,s,\dot f)\), where \(U\) is a coded nonzero regular open element of the countable Cohen algebra, \(s\in\omega^{<\omega}\), and \(\dot f\) is a nice \(K\)-name for a member of \(\omega^\omega\). Validity of a nice name is arithmetic because maximality of its deciding antichains is tested against the countable set \(K\).

If \(s\subseteq t\), the meet of \((U,s,\dot f)\) and \((V,t,\dot g)\) is represented by
\[
\left(
 U\wedge V\wedge
 \left\|\forall n\in[|s|,|t|)\ \dot f(n)\le t(n)\right\|_K,
 t,\max\{\dot f,\dot g\}
\right).
\tag{4}
\]
Interpret a zero first coordinate as zero. Incomparable stems give zero; reverse the roles for \(t\subseteq s\). Finite integer comparisons between nice names and Boolean operations on regular open subsets of the countable Cohen poset are Borel. Formula (4) is the exact Boolean meet, not merely a selected common extension.

Every recomputation is the full countable-Cohen-then-Hechler forcing of that model. Its sweetness follows from the classical full Hechler iteration and complete-subalgebra results, as explained in the preceding Cohen-block note.

### Absoluteness of old antichains and Cohen names

Let \(M\subseteq N\) be a ground model and forcing extension. Every old countable maximal antichain of \(P^M\) remains maximal in \(P^N\). A failure would be witnessed by a condition incompatible with all its members. This is an analytic existence assertion in the old real codes, and is absolute. The inclusion therefore induces a complete embedding of the old completion into the recomputed completion.

Old semantic order relations between condition codes are also absolute. For example, failure of \(p\le q\) is witnessed by a positive condition compatible with \(p\) and incompatible with \(q\). This again is analytic in the codes.

Suppose an old real-coded name \(\dot c\) induces a complete Cohen factor. Write its deciding maximal antichains and outputs as
\[
(p_{n,j},v_{n,j})_{j<\omega},\qquad v_{n,j}\in2^n.
\]
If recomputation failed to force \(c\) Cohen, there would be a positive \(q\) and a nowhere dense tree \(T\subseteq2^{<\omega}\) such that
\[
\forall n,j\quad v_{n,j}\notin T\ \Longrightarrow\ q\perp p_{n,j}.
\tag{5}
\]
The witness relation is Borel in \(q,T\) and the old parameters. Its existential assertion is analytic and reflects to \(M\), a contradiction. Full support on every nonempty Cohen cylinder is preserved by the old positive conditions witnessing it.

Consequently the old name is Cohen over \(N\) under the recomputed forcing. These arguments require Borel membership and incompatibility; they do not require a Borel forcing relation for arbitrary formulas.

### Computing the Cohen projection

For a positive condition \(p\), let
\[
D_p(w)\quad\Longleftrightarrow\quad
\exists j\ (v_{|w|,j}=w\ \land\ p\not\perp p_{|w|,j}).
\]
This says that \(p\) is compatible with the Boolean value \(\|w\subseteq c\|\). The regular open Cohen projection of \(p\) is coded by
\[
\bigcup\{[v]:\forall w\supseteq v\ D_p(w)\}.
\tag{6}
\]
Indeed, a cylinder belongs to a regular open set exactly when every subcylinder meets that set. Formula (6) is Borel in the condition and the fixed name code. Two Cohen projections overlap exactly when they have a common nonempty cylinder. Thus overlap is Borel as well.

## 3. A comparison lemma for intermediate sets of conditions

**Lemma 2.** Work in \(N\), with \(M\subseteq N\), and a presentation \(P\) as above coded in \(M\). Suppose
\[
P^M\subseteq F\subseteq P^N,
\tag{7}
\]
where \(F\) has the inherited semantic order, contains the formal zero, and is closed under the exact meet operation. Let \(c\) be an old \(P^M\)-name inducing a complete Cohen factor. Then:

1. The old completion \(\operatorname{RO}(P^M)^M\) embeds completely into \(\operatorname{RO}(F)\).
2. \(F\) forces \(c\) Cohen over \(N\), with full support.
3. Cohen projections of conditions of \(F\) agree in \(F\) and \(P^N\).
4. In the Cohen extension, the natural comparison of quotients preserves incompatibility. In particular,
   \[
   C\Vdash F/G_C\text{ is Knaster}.
   \tag{8}
   \]

Also \(F\) itself is Knaster in \(N\).

**Proof.** Meet closure makes compatibility between two members of \(F\) identical to their compatibility in \(P^N\). Every old maximal antichain is maximal in \(P^N\). A condition of \(F\) compatible with a member of that antichain has their positive meet in \(F\). Thus the antichain is maximal in \(F\), proving the first assertion.

The old deciding antichains for \(c\) are consequently valid \(F\)-antichains. If a condition of \(F\) forced \(c\) into a closed nowhere dense set coded in \(N\), it would satisfy (5) in \(P^N\) as well. This contradicts the preceding absoluteness argument. Old witnesses give full support. The complete Cohen factor follows, and (6) gives identical projections.

Write this common projection as \(\pi_C\). For \(p,q\in F/G_C\),
\[
p\text{ and }q\text{ are compatible in }F/G_C
\quad\Longleftrightarrow\quad
\pi_C(m(p,q))\in G_C.
\tag{9}
\]
The right side is the same test in \(P^N/G_C\). It follows that incompatibility is preserved by the comparison. The recomputed forcing is equivalent to a sweet forcing, and its Cohen quotient is topologically sweet by Roslanowski and Shelah's Theorem 3.7. Such a quotient is Knaster. An incompatibility-preserving suborder of a Knaster order is Knaster, proving (8). The same argument before taking a quotient proves that \(F\) is Knaster. \(\square\)

The comparison \(F\to P^N\) need not be regular. The proof used regularity only for the old completion from \(M\), whose maximal antichains have old real codes. It made no assertion that a new maximal antichain of \(F\) remains maximal in \(P^N\).

## 4. Countable amalgams retain the presentation

**Lemma 3.** The presentations of Section 2 are closed under countable ordinal-length canonical amalgamation towers over old coded Cohen factors.

For a single attachment over \(C\), use positive pairs \((p_0,p_1)\) whose Cohen projections overlap. The old name for the edge factor remains Cohen in every recomputation. Formula (6) makes admission Borel. The meet of two pairs is the pair of coordinatewise meets when their projections overlap, and is zero otherwise. It represents the exact Boolean meet in the canonical amalgam. This gives Borel incompatibility and meet.

At a countable limit use the direct union of earlier dense presentations, tagged by stages. To compare two conditions or take their meet, embed them into a common later stage. The embeddings are the canonical ones, such as \(p\mapsto(p,1)\) at a successor. A fixed countable ordinal and all its construction data have a real code. Recursion through that countable code uses countable unions and the preceding Borel operations, so supplies Borel codes for membership, incompatibility, and meet. It does not assert a uniform Borel recursion over all countable ordinals at once. Boolean values outside the dense presentation are specified by countable antichains from it; this is enough to code the next Cohen edge.

In each recomputation the vertices are sweet. Canonical amalgamation preserves sweetness, and the sweetness models can be chosen to extend the preceding model. The coherent countable-union theorem therefore supplies sweetness at every countable limit. These are the classical inputs from Shelah's Section 7. The absoluteness argument in Section 2 then applies to every old coded Cohen name in the resulting presentation, including names spanning several vertices. \(\square\)

We will also use the following consequence of the same calculation. Suppose, in one model, \(F_i\subseteq P_i\) are meet-closed comparisons containing the required old conditions. If they have the same projections to a specified common Cohen factor, their canonical amalgam has a meet-closed comparison into the canonical amalgam of the \(P_i\), with the same incompatibility. Formula (6) proves equality of the next old Cohen projections. Induction gives this assertion for countable towers, even when the next edge spans earlier vertices.

There is a minor order convention to check here. Start with the usual coordinatewise order on admitted pairs. The comparison preserves that order and incompatibility. Replacing the pair order by the inherited semantic order from the larger amalgam does not change the forcing: the inherited order contains the coordinatewise order and is contained in its separative order. For the latter assertion, if \(p\le q\) in the larger amalgam but failed separatively in the smaller one, a smaller-side refinement of \(p\) incompatible with \(q\) would contradict preservation of order and incompatibility. This justifies the inherited-order convention in (16) without asserting regularity or an embedding between the two completions.

## 5. Defining the capturing class

Call \(Q\) a capturing algebra for a countable \(X\subseteq B\) if
\[
Q\lessdot B,\qquad Q\Vdash B/G_Q\text{ Knaster},
\tag{10}
\]
and the following representation exists in the ground model:
\[
Q\cong\operatorname{RO}(R*\dot F).
\tag{11}
\]
Here \(R\) is Knaster, \(P\) is a presentation as in Section 2, and
\[
R\Vdash P^V\subseteq\dot F\subseteq P^{V[G_R]},
\tag{12}
\]
with inherited order and closure under the exact meet operation. Moreover, under (11), \(X\) is contained in the image of the **constant old** completion \(\operatorname{RO}(P^V)^V\). Lemma 2 guarantees that this image is a complete subalgebra of \(Q\).

Define \(\mathcal A\) to consist of the ccc complete algebras for which every countable subset has such a capturing algebra.

**Lemma 4.** Every \(B\in\mathcal A\) is Knaster and satisfies (1).

The first assertion follows from Lemma 2, (11), and (10), by two-step Knaster preservation. For the second, capture countably many generators of \(C\lessdot B\) in the constant old \(P\)-completion inside \(Q\). The corresponding real is a Cohen name for \(P^V\), since that old completion is complete in \(B\). After \(R\), Lemma 2 makes it Cohen over \(V[G_R]\) and gives a Knaster quotient \(F/C\). Therefore
\[
Q\simeq R*\mathbb C*(F/C)
\simeq\mathbb C*R*(F/C),
\tag{13}
\]
with the specified Cohen real unchanged. The interchange uses the fixed countable Cohen poset. In the Cohen extension the fixed old \(R\) is still Knaster, and after \(R\) the last factor is Knaster. Thus \(C\) forces \(Q/C\) Knaster. Composing with (10) proves (1). \(\square\)

Knasterness of a fixed ground poset is preserved by ccc forcing. To recall the relevant argument, decide a name for an uncountable family on uncountably many conditions, then apply ground-model Knasterness to the decided values. Some condition forces uncountably many of the selected deciding conditions into the generic filter. Otherwise ccc would give a ground countable bound on their indices, contradicting the existence of later deciding conditions. The resulting forced subfamily is linked. This argument concerns fixed old posets, not recomputed definable forcings.

**Lemma 5.** Every Cohen-Hechler block belongs to \(\mathcal A\).

Given countably many Boolean values in
\(B=\operatorname{RO}(\mathbb C_\kappa*\mathbb H_{\rm full})\), choose countable deciding antichains and nice names for their terminal bounds. All those data use a countable set \(J\) of initial Cohen coordinates. Let
\[
P=\mathbb C_J*\mathbb H_{\rm full},\qquad
R=\mathbb C_{\kappa\setminus J}.
\]
Use the meet presentation of Section 2. Independent Cohen coordinates commute, giving
\[
B\cong\operatorname{RO}(R*P^{V[G_R]}).
\tag{14}
\]
Take \(Q=B\) and \(F=P^{V[G_R]}\). The countable target lies in the constant old \(P\)-completion, and the quotient in (10) is trivial. This proves the lemma, including \(\kappa=0\). \(\square\)

## 6. Collecting the independent first factors in a countable core

This is the factorization needed for closure. It is distinct from trying to commute full Hechler coordinates.

**Lemma 6.** Consider a countable ordinal-length canonical Cohen amalgamation tower whose vertex algebras have specified representations
\[
Q_i\cong\operatorname{RO}(R_i*F_i).
\tag{15}
\]
Each representation satisfies (12) for a presentation \(P_i\). Suppose every edge on both sides is contained in the canonical tower of the constant old \(P_i\)-completions. Then the whole core tower has a representation (11)-(12). Its constant old part is the canonical tower of the \(P_i\).

**Proof.** Let
\[
R=\prod_i^{\rm FS}R_i.
\]
This is Knaster. In \(V[G_R]\), retain each \(F_i\) as the fixed set of conditions computed in \(V[G_{R_i}]\). Do not recompute its definition using all of \(G_R\). Its condition codes embed into \(P_i^{V[G_R]}\). Borel absoluteness and absoluteness of the old semantic order preserve its meets, order, and incompatibility.

Form the canonical tower \(F\) of these fixed \(F_i\), and the recomputed canonical tower \(P^{V[G_R]}\) of the presentations \(P_i^{V[G_R]}\). Lemma 3 gives the ground presentation \(P\). Its comparison calculation gives
\[
P^V\subseteq F\subseteq P^{V[G_R]},
\tag{16}
\]
with inherited order and exact finite meets. At each attachment, admission uses the same Cohen projections on the small and large sides. At a countable limit, use the union of the preceding comparisons. In (16), both presentations use dense finite normal forms. The specified old Boolean values belong to the old completion and need not themselves be added as condition codes. That old completion embeds completely into the core tower by the unchanged-base regular embedding argument, or by the old-antichain argument in Lemma 2.

It remains to justify that the original tower is \(R*F\), rather than a different forcing with those condition codes. For one attachment, Lemma 2 makes the edge Cohen over each relevant first-factor extension. If the two first factors are \(R_0,R_1\), the canonical amalgam can therefore be written
\[
\mathbb C*
\bigl((R_0*(F_0/C))\times(R_1*(F_1/C))\bigr).
\tag{17}
\]
Each \(R_i\) is the fixed ground poset, independent of the Cohen coordinate. Reorder these first factors, preserving their own generics. The result is
\[
(R_0\times R_1)*
\bigl(F_0^{V[G_{R_0}]}*_{C}F_1^{V[G_{R_1}]}\bigr).
\tag{18}
\]
The second line retains the fixed sets of conditions from the indicated individual extensions. Their projections to \(C\) agree with the recomputed projections by (6), so it is precisely the canonical amalgam used to define \(F\).

Repeat this calculation at each successor. The edge on an earlier tower is an old \(P\)-name, hence remains Cohen after the collected first factors by Lemma 2. This is why the hypothesis permits an edge spanning earlier vertices. At a countable limit the calculations commute with the finite-support embeddings. Dense finite normal forms involve finitely many vertices; conditions deciding those forms yield the same dense order on either side. The collected first forcing is exactly the finite-support product of the \(R_i\). This proves the claimed factorization. \(\square\)

The proof did not transfer arbitrary names along \(F_i\to P_i\). It moved independent first factors through specified Cohen coordinates whose projections were already computed. The distinction is necessary for the later limitation in Section 9.

## 7. Arbitrary-length closure

We now prove part 3 of Theorem 1. The argument retains the same whole edge algebra in the large and small diagrams throughout.

### Establishing chain conditions before selecting cores

By Lemma 4,
\[
C_\alpha\Vdash E_\alpha/G_{C_\alpha}\text{ Knaster}.
\]
The successor quotient in (2) is this fixed quotient interpreted after \(B_\alpha/C_\alpha\). It stays Knaster after that ccc extension. Induction shows that the whole tower is a finite-support iteration of forced Knaster quotients. Every stage is ccc, and every tail \(B_\gamma/B_\beta\) is forced Knaster.

This argument does not first assume closure of \(\mathcal A\) at an intermediate stage. The attachment-side hypothesis alone establishes the needed chain conditions.

### Selecting countably many dependencies

Fix a countable \(X\subseteq B_\lambda\). Dense finite normal forms use conditions from finitely many original vertices. Their density follows by successor refinement: refine the old-side element after intersecting it with the new-side Cohen projection, then refine to a normal form. At limits it follows from the finite-support definition.

Represent the members of \(X\) by countable antichains of such forms. Retain their vertex indices. For each retained attachment, represent countable generators of its old-side edge by countable antichains of earlier finite normal forms and retain their vertices too. Repeat this operation countably many times. The resulting set \(J\) is countable and contains all these dependencies. Each dependency of an attachment is strictly earlier than it.

In every retained vertex collect its required normal-form components and its new-side edge generators. In the initial vertex collect the required initial components. Apply the definition of \(\mathcal A\) separately in each vertex. Obtain capturing algebras \(Q_i\), with Knaster vertex quotients and representations \(R_i*F_i\), whose constant old \(P_i\)-parts contain all collected values.

### The core and its quotient

Start with the capturing algebra in \(B_0\). Keep the core unchanged at skipped stages. At each retained stage attach its \(Q_i\) over the same entire \(C_\alpha\). The dependency selection ensures that the edge is already present in the old core and, more strongly, in its constant old \(P\)-part. Thus Lemma 6 applies to the countably many genuine core attachments.

For completeness, the standard core facts used here have direct proofs. If
\[
C\lessdot S\lessdot B,\qquad C\lessdot T\lessdot E,
\]
then
\[
S*_{C}T\lessdot B*_{C}E.
\tag{19}
\]
A reduction of an admitted pair \((b,e)\) is \((\pi_Sb,\pi_Te)\). Any strengthening in the core remains compatible with the original pair because the whole attachment algebra \(C\) is unchanged. The corresponding square is correct, and the core forces the quotient to be the product of the fixed vertex quotients
\[
(B/S)\times(E/T).
\tag{20}
\]
This is a fact about the canonical free amalgam. Correctness of an arbitrary square alone does not give (20).

The same reduction argument proves the correct-system limit fact needed here. For increasing systems \(S_n\lessdot B_n\) with correct squares, a condition \(b\in B_n\) has the same core projection at every later stage:
\[
\pi_{S_\infty}(b)=\pi_{S_n}(b).
\tag{21}
\]
It follows that \(S_\infty\lessdot B_\infty\). If the individual quotients are Knaster and the core extensions are ccc, the final quotient has a dense countable union of fixed old Knaster quotients. It is Knaster. Sweetness is not needed for this quotient argument; it was used separately for the presentation in Lemma 3.

Apply (19) at retained stages. Skipped-stage squares are tautologically correct. Apply the correct-system limit argument at limits. The final core \(S\) is complete in \(B_\lambda\), contains \(X\), and has the representation in Lemma 6. The construction of the required old parts ensures that \(X\) lies in its constant old \(P\)-completion.

To prove \(S\Vdash B_\lambda/S\) Knaster, compress the tower to its countably many genuine core changes. At a retained successor use (20), the vertex Knaster quotients, and ccc preservation of fixed Knaster posets. Between retained stages, the core stays fixed and one composes its current Knaster quotient with the already established Knaster ambient tail. At a limit of retained indices choose a countable cofinal sequence of checkpoints and use (21). Finally compose with the ambient tail above the supremum of all retained indices. This proves (10).

No step treats an arbitrary uncountable union of Knaster posets as Knaster. The countable compression handles the core changes; genuine iteration tails handle all remaining intervals. We have proved \(B_\lambda\in\mathcal A\), completing Theorem 1. \(\square\)

The same theorem covers canonical graph-tree amalgams of any set size: root the tree and attach vertices parent before child. Their edge quotients satisfy (1).

## 8. Consequence for the repair: homogeneity over one fixed parameter base

The theorem relativizes inside a forcing extension by any ccc complete algebra \(A\). Say that \(B\) has the relative property when
\[
A\lessdot B,\qquad A\Vdash B/G_A\in\mathcal A.
\tag{22}
\]
If \(A\lessdot Q\lessdot B\) and \(A\Vdash Q/G_A\) is single Cohen, then
\[
Q\Vdash B/G_Q\text{ Knaster}.
\tag{23}
\]
Canonical amalgamations over such relative Cohen algebras preserve (22), because after forcing with \(A\) they are precisely the amalgamations of Theorem 1.

Start with
\[
B=\operatorname{RO}(A*\mathbb C_\kappa*\mathbb H_{\rm full}),
\qquad\kappa\ne0.
\]
The reviewed equivariant tree construction extends any isomorphism over \(A\) between relative Cohen subalgebras to an automorphism of a larger ccc algebra. It preserves a specified existing group action and has a Knaster tail. Theorem 1 now shows that the resulting algebra again satisfies (22). Thus the next tasks may include arbitrary new mixed Cohen names in that extension.

Process all maps present in a current stage, preserving earlier automorphisms, and repeat this operation through \(\omega_1\) outer stages. Each inner sweep is a set-length canonical Cohen amalgamation tower. Every final relative Cohen endpoint and isomorphism has a countable code over \(A\), so is captured at a bounded outer stage. It is processed at the next sweep. At limits, take the coherent finite-support unions of the actions. This yields an extension \(D\) in which every isomorphism over this fixed \(A\) between relative single-Cohen subalgebras extends to an automorphism fixing \(A\). Moreover, \(B\Vdash D/B\) is Knaster.

The initial block already supplied a Borel meager set covering every Borel meager set coded in \(V[G_A]\). The earlier explicit Cohen-then-dominating construction proves this, and the inclusion of those Borel sets persists in later extensions. Thus category covering over the chosen parameter model and full relative Cohen homogeneity over that same model can now coexist through the entire amalgamation closure.

This improves the preceding note, which handled only a prescribed set of maps whose endpoints were already in the initial block. New mixed endpoints created during the construction are covered here.

## 9. The remaining obstruction

The fixed parameter base in Section 8 cannot yet be enlarged cofinally through a construction supporting arbitrary \(\omega_1\)-sequence parameters. In particular, no preservation theorem has been proved here for
\[
B\in\mathcal A\quad\Longrightarrow\quad
\operatorname{RO}(B*\mathbb H_{\rm full})\in\mathcal A.
\tag{24}
\]

One missing step is visible in Lemma 2. Its comparison \(F\subseteq P^{V[G_R]}\) preserves compatibility and finite meets, but it need not preserve new maximal antichains of \(F\). A nice \(F\)-name for a function used as a new full Hechler bound therefore need not transport to a valid \(P^{V[G_R]}\)-name. The argument cannot simply append Hechler to both sides of (16). Doing so would reintroduce the regularity error that the comparison method was designed to avoid.

There is also an ambient-quotient issue. From \(Q\Vdash B/Q\) Knaster, one cannot infer that the quotient of \(B*\mathbb H_{\rm full}\) over the natural old terminal extension of \(Q\) is Knaster. The terminal-gap obstruction in the earlier analysis rules out that inference when the intervening forcing adds a dominating real under the stated gap hypotheses. A proof of (24) must address both the names for new bounds and the quotient above the chosen capturing algebra.

Accordingly, the present result settles the amalgamation preservation issue for the class containing Cohen-Hechler blocks. The next repair problem is preservation through new full category-covering stages while retaining the relative quotient property over the older required parameter bases. Proving (24), finding a suitable stronger capturing invariant, or proving a weaker sufficient ccc extension theorem would address that problem.

This note supplies neither a counterexample nor a universal proof for all mixed Cohen factors of \(\operatorname{RO}(P_{\omega_1+1})\). It does not establish
\[
\operatorname{Con}(\mathrm{ZF})\Longrightarrow
\operatorname{Con}(\mathrm{ZF}+\mathrm{DC}_{\omega_1}
+\text{every set of reals has the Baire property}).
\]

## Sources and relation to the earlier analysis

- [Shelah, *Can you take Solovay's inaccessible away?*, Section 7](https://shelah.logic.at/files/95333/176.pdf). Lemma 7.5 gives sweet amalgamation; Claim 7.12 extends a specified old sweetness model; Claim 7.10 supplies coherent countable unions. These are the sweetness inputs in Lemma 3.
- [Roslanowski and Shelah, *How much sweetness is there in the universe?*, Theorem 3.7 and Lemma 0.3](https://shelah.logic.at/files/95398/856.pdf). These supply topological sweetness and Knasterness of the comparison forcing's Cohen quotient in Lemma 2.
- `cohen_block_mixed_quotients_2026-10-17.md` contains the preceding Cohen-Hechler block theorem and explicit category-covering formula.
- the earlier note on amalgamation (not included), Sections 3-7, records the canonical unchanged-base quotient and correct-limit arguments reused in Section 7. The proof above separates those arguments from the old sweet-core requirement.
- `continuation/equivariant_repair.md` contains the earlier independently checked equivariant tree theorem. Its Knaster endpoint hypothesis is supplied here by (23).

The new work in this note is the comparison lemma, the capture representation, its countable factorization through fixed old sets of conditions, and closure under arbitrary canonical Cohen amalgamation towers. The source papers are ingredients, not assertions that this new closure theorem already appears in print.
