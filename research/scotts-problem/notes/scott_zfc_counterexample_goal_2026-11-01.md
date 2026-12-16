# Scott's problem in ZFC: finite-coordinate random candidate

Started November 1, 2026; updated November 6, 2026, America/Los_Angeles.

Status: active research. No ZFC counterexample is proved. Theorem 66 gives a working realization proof for S_C^kappa when C is a ground arithmetically closed Turing ideal of size at most omega-one. Theorem 69 makes arithmetic closure necessary for that family's Scott property. The full finite-random family remains unresolved when both the ground continuum and the number of coordinates exceed omega-one. Theorem 71 and Corollary 72 cover further Cartesian-product generic families, including ground Sacks products. Sections 79--82 give pseudofinite reformulations and remove arithmetic closure from the completion-change result. Sections 83--85 exclude unrestricted pointwise jump bounds as a way to obtain non-arithmetic Scott families. Sections 86--90 give selected low-degree standard systems and distinguish the complexity of a sampling law from that of its samples. Theorem 98 and Corollary 99 strengthen the positive construction: any prescribed countable ground Scott set C is exactly the ground intersection of an arbitrarily large PA standard system containing a designated random input layer. No arithmetic closure of C is required. Internal counting supplies the law, and a majority argument prevents new ground traces. A separate sampling layer remains uncoded. Sections 94--96 give a stronger obstruction to extending the counting construction: even arbitrarily many auxiliary random coordinates cannot preserve finite-coordinate traces over a ground model saturated for bounded countable types. Such ground models can have countable cofinality. This excludes a sampling law, not arbitrary PA realizers. Both the all-coordinate low-bound question and the original large-ground random candidate remain open. These working deductions await independent review. Earlier status paragraphs may be superseded by later sections. The existing manuscripts are unchanged.

Latest clarification, Sections 97--98: filling the entire old standard cut has an exact ultrafilter-limit description. Standard-system-preserving cut filling is an additional extension property, not a consequence of arbitrary realizability. A one-random extension can code its random real below every old nonstandard number and have exactly the new universe's reals as its standard system, even over the ground models from Proposition 103. All its bits at old nonstandard positions are then zero. Thus the independent-bit hypothesis of Proposition 102 cannot be inferred merely from coding a random real over such a ground model.

Latest obstruction, Sections 99--100: a countable increasing sequence of low c.e. sets can be chosen so that every upper bound computable from 0' and finitely many random coordinates computes 0'. Its generated finite-random ideal satisfies the necessary finite-join lowness condition from Lemma 87 but has no Scott enlargement inside Q_1 that omits 0'. Every finite initial segment can still be included in a countable Scott set under that bound. This rules out extending arbitrary compatible low ideals by repeated low-basis choices. The constructed ideal is not a Scott set, so it is not a Scott Problem counterexample.

Latest strengthening, Sections 101--103: every Scott subset of Q_1 has only low ground reals and omits 0', without any assumption that it contains the original coordinates. The bad ideal can be constructed above any prescribed low ground oracle, including the elementary-diagram code of a countable PA model. Every finite initial segment then has a cofinal elementary realizer over that fixed model under the same bound, together with any prescribed ground-countable set of original coordinates. No PA model under the bound codes the entire sequence. Thus even these actual finite-stage realizers cannot be chosen as one elementary chain. This is a failure of the bounded extension construction; the combined prescribed ideal is not a Scott set.

Latest resumption, Sections 104--106: an iterated Fubini product of free one-variable laws, with a fair binary-digit marginal, produces a continuum-sized independent family already at arity two. A PA ground model coding all ground reals compresses every ground-countable subfamily into one standard trace. Lemma 100 then excludes this joint law from any extension whose standard system is contained in S_fin, without a saturation assumption on the ground model. This restriction is stronger than a failure of separable sampling alone. However, independent complete one-variable types do admit a separable, exchangeable two-variable amalgamation in a two-random extension; its joint law is necessarily not the iterated Fubini law. Thus neither marginal independence nor exchangeability supplies the missing hypothesis for a counterexample.

Latest compatibility test, Sections 107--110: a finite Boolean-intersection test is necessary and sufficient for extending prescribed face maps to the next arity. Independent unary types can have a separable, symmetric pair law with no three-variable extension, even with auxiliary randomness. The example forces an edge in an internally triangle-free graph. The same unary types permit compatible partial maps in every arity that avoid the graph and impose an order with arbitrarily large ground-function gaps. Thus the obstruction depends on the pair choices. A complete compatible sequence of finite-arity homomorphisms would realize the full finite-random family over every ground and with any number of coordinates; no such sequence or obstruction to every realizer is proved here.

Latest descent result, Sections 111--114: when a realizer extends a ground PA model coding all ground reals, every tuple below all old nonstandard integers has its entire type over that ground model in a finite random factor. No saturation of the ground model is needed for this cut hypothesis. The corresponding forcing law is separable and has no nonzero common submeasure with a Fubini law carrying the independent family from Proposition 114. The ordered partial maps from Proposition 119 have coherent probability extensions in all arities, but the explicit extension constructed here has a nonseparable pair law. Thus it does not supply the required finite-coordinate Boolean maps. Neither the ground embedding nor the nonstandard cut-filling hypothesis has been obtained for an arbitrary realizer.

Latest embedding test, Sections 115--117: a normalized realizer admits an internally coded elementary embedding of every countable ground model of true arithmetic, with all its nonstandard elements above any prescribed element of the realizer. Such a coded embedding extends over any larger countable ground elementary extension while preserving this gap. This local extension property does not give closure at countable limits. A fixed countable ground model generated by indiscernibles admits embeddings j_x for which internal codability is equivalent to x belonging to the standard system. If x is missing, all finite-generator restrictions are internally coded but their union is not. Thus the full order of these coded embeddings is not countably closed. A successful construction would need additional constraints or uncoded limits. This does not prove nonrealizability.

Latest forcing test, Sections 118--121: a hypothetical realizer can be normalized to an S-saturated model of true arithmetic of countable cofinality. For a ground source of cofinality omega-one, the unrestricted coded-embedding forcing then collapses omega-one: its generic embedding is cofinal in the target. Restricting all images below one fixed target bound retains the countable extension lemma and avoids that particular argument, but countable distributivity of this bounded forcing is unproved. Also, forcing that adds no reals can destroy the old-ground finite-support approximation principle. Thus preservation of the reals alone does not justify applying the descent theorem to a newly forced embedding.

Latest bounded-target analysis, Sections 122--124: the bounded embedding order is exactly the unrestricted order with target the largest elementary cut below its bound. That cut has the same standard system and remains S-saturated; ambient sequence codes with values in it can be recoded inside it. When the source has ground cofinality omega-one, the forcing still makes the source cofinal in this cut. Separately, an arbitrary hypothetical realizer can be replaced by a cofinal S-saturated extension of any fixed countable ground recursively saturated model of true arithmetic, with all finite-tuple types over that entire base in S. This fixes the countable base in the realization criterion. It does not embed a ground model coding all ground reals. The earlier cofinality-collapse result concerns a source of uncountable cofinality, and does not dispose of the option of choosing a ground source cofinal over the same countable base.

Latest amalgamation test, Sections 125--127: the countable-limit obstruction persists with every source cofinal over one fixed countable ground base. There are ground elementary extensions A prec K_* prec L, with L generated over K_* by one bounded element, and embeddings p_x:K_* -> N such that p_x extends to L inside a normalized realizer N exactly when x belongs to S. All finite-generator restrictions extend. If x is missing, even passing to an elementary extension of N with the same standard system cannot repair this particular map. Amalgamating two copies of N along its two displayed copies of K_* necessarily adds x to the standard system. Thus omitting the internal-code requirement does not restore a general extension lemma. This is a failure for prescribed embeddings, not a proof that S has no realizer or that an appropriate forcing must add reals.

Latest reflection result, Sections 128--130: a hypothetical realizer supplies a coherent family of elementary submodels in smaller random extensions, without a ground CH assumption. For a closed ground elementary submodel H, the reflected standard system is exactly S_{C_H}^{J_H}, where C_H is the set of ground reals in H and J_H is its set of coordinate indices. The ground ideal C_H is elementary in full ground second-order arithmetic. In particular, for cardinals kappa=(2^aleph_0)^W <= lambda <= |I|, realizability of the full finite-coordinate family for I implies realizability in every lambda-coordinate subextension. Thus nonrealizability at such a lambda propagates to the enlarged finite-coordinate families for all larger index sets. The converse implication is not proved, and no nonrealizable instance has yet been found.

Latest cardinal bound, Sections 131--133: the full finite-random realization problem over a fixed W has an exact presentation by a universal infinitary sentence of size kappa=(2^aleph_0)^W, for coordinate cardinals at least kappa. The sentence allows countable case distinctions with a finite-coordinate type reader on each case, so it does not assume a uniform finite support for a name. The standard Hanf bound H=beth_{(2^kappa)^+}, computed in W, now bounds a first failure: if any coordinate cardinal at least kappa gives a counterexample, some such cardinal below H does. Realizability at H implies realizability at every coordinate cardinal at least kappa. This is a bound on the remaining search, not a proof that a counterexample exists. The new coding argument has been self-checked and awaits independent review.

## 1. Objective and the distinction from the previous project

The objective is a relative consistency proof of

\[
\mathsf{ZFC}+\exists\mathcal S\,[\mathcal S\text{ is a Scott set and }
  \neg\exists M\models\mathsf{PA}\ (\operatorname{SSy}(M)=\mathcal S)].
\]

The model in the last quantifier has no definability, saturation, or presentation restriction. Knight--Nadel excludes counterexamples of size at most aleph-one. In any ZFC universe its full power set of omega is realized by compactness. In particular, taking the reals of one of our symmetric inner models that has *all* ambient reals cannot give a counterexample in the ambient ZFC model.

The preceding status turn established this distinction by checking the current papers and historical notes. It did not produce a candidate proof. The present turn starts a separate investigation of proper Scott sets.

## 2. A concrete candidate at aleph-two

Let W satisfy ZFC+GCH, let lambda = omega_2^W, and let

\[
V=W[G],\qquad G\subseteq\mathbb B_\lambda^W
\]

be generic for the measure algebra adding lambda mutually random reals. Write these reals as r_alpha, for alpha < lambda. For finite F contained in lambda, put W_F = W[r_alpha : alpha in F]. Define, as an actual set in V,

\[
\mathcal S_{\rm fin}=\bigcup_{F\in[\lambda]^{<\omega}}
       \mathcal P(\omega)^{W_F}.
\]

The coordinates here are entire random reals, not individual bits. Finite-coordinate dependence is much stronger than the usual countable support of a real name in the full extension.

**Proposition 1.** In V, S_fin is an arithmetically closed Scott set of size lambda = aleph-two. It is a proper subset of P(omega).

**Proof.** Any finite list of members belongs to one W_F. Arithmetic comprehension and the existence of a branch through an infinite binary tree hold in that ZFC model and are absolute in the required directions. Thus S_fin is closed under finite joins, Turing reducibility, arithmetic comprehension, and the Scott-set branch operation.

Each finite random extension W_F satisfies CH. For example, its forcing has a dense presentation of size aleph-one, and there are at most (aleph-one)^(aleph-zero) = aleph-one nice names for reals in W. Consequently the union has size at most lambda. It contains the lambda distinct coordinate reals, giving equality. The ccc preserves lambda; the usual count of countably supported names under GCH also gives continuum = lambda in V.

For properness, fix in W pairwise distinct alpha_n, n < omega, and let z(n) = r_{alpha_n}(0). For every finite F, infinitely many of these bits remain mutually independent over W_F. Hence z is not in W_F. Thus z is an ambient real outside S_fin. Equivalently, the real joining all r_{alpha_n} is outside S_fin, although every individual r_{alpha_n} belongs to it. QED.

**Proposition 2.** S_fin has no nonempty perfect subset in V. Its ordinary Lebesgue inner measure is zero and its ordinary Lebesgue outer measure is one.

**Proof.** A code for a nonempty perfect set P is supported on a ground countable D contained in lambda. In W[G_D] choose a continuous injection f from Cantor space into P, with continuous inverse on its image. Choose a ground countably infinite E disjoint from D and form z from one bit of each coordinate in E, as in Proposition 1. For every finite F, z is not in W[G_{D union F}]. If f(z) were in W_F, the inverse coded in W[G_D] would put z in W[G_{D union F}], a contradiction. Therefore P is not contained in S_fin.

Every positive-measure Borel set contains a nonempty perfect set, so no positive-measure Borel set is contained in S_fin. This proves inner measure zero.

Conversely, let B be a positive-measure Borel set with code in W[G_D], D ground countable. Choose a ground sequence of fresh coordinates outside D. Over W[G_D] this sequence is mutually random, and with probability one at least one of its coordinate reals belongs to B. That real belongs to S_fin. Thus S_fin meets every positive-measure Borel set, which proves outer measure one. QED.

Neither cardinality, absence of perfect subsets, nor nonmeasurability proves nonrealizability. In particular, no such implication is being used here.

There is a further obstruction to an easy positive answer obtained by regarding S_fin as all the reals of an intermediate ZFC model.

**Proposition 2a.** Suppose W = L. There is no transitive inner model U of V satisfying ZFC, containing all ordinals, and having exactly S_fin as its reals.

**Proof.** Any such U contains L. The ccc extension V of L has countable covering for ordinals: every V-countable set of ordinals is contained in an L-countable set of ordinals. To see this, take a name for a countable enumeration; each ordinal value has only countably many possible values, and their union is a countable ground set.

In U choose a bijection e from an ordinal theta onto its real set S_fin. Fix externally a countably infinite set of distinct coordinate indices alpha_n. The set of ordinals

\[
\{e^{-1}(r_{\alpha_n}):n<\omega\}
\]

is V-countable. Cover it by a countable B in L. In U, enumerate B intersect theta and apply e, using a fixed default real at unused entries if necessary. This produces a U-countable sequence of reals whose range contains every r_{alpha_n}. Its join y belongs to U, hence to S_fin.

Choose finite F with y in L[r_alpha : alpha in F]. Each r_{alpha_n} is a standard row of y, so all these coordinate reals belong to that same finite-coordinate extension. This contradicts independence, since some alpha_n is outside F. QED.

The same proof works over an arbitrary W if U is additionally required to contain W. More generally, whenever U is a transitive ZFC inner model and an outer universe has countable covering over U for ordinals, every externally countable family of U-reals is contained in a U-countable family and is therefore contained in L[y] for one U-real y. S_fin fails this property.

This is not an obstruction to PA realization. A PA model does not provide a well-order of its standard system. Proposition 2a only excludes the route that realizes S_fin by applying compactness inside a transitive ZFC inner model with those exact reals.

## 3. Two regularity obstacles

The probability argument in the existing manuscript uses more than a total atomless measure. Its relation-specific Fubini and approximation properties cannot be inferred from real-valued measurability alone.

**Proposition 3.** In ZFC, no atomless probability measure defined on all subsets of a set X admits a product measure on all subsets of X squared satisfying both orders of Fubini for every relation.

**Proof.** Choose a positive-measure subset A of least possible cardinality kappa, and well-order A in type kappa. Every proper initial segment has measure zero by minimality. Normalize the measure on A. For the strict order relation R on A, one family of sections consists of initial segments and has measure zero everywhere; the other consists of final segments and has measure one everywhere. The two iterated integrals are zero and one. A product satisfying both Fubini identities is impossible. The alleged product on X squared would restrict and normalize to such a product on A squared. QED.

This does not rule out the use of real-valued measurability. It says that the needed Fubini identities must be established for the particular relations obtained from the arithmetic structure.

There is a second obstruction. The existing block proof constructs a translation from countably many choices. Even if every input real belongs to S_fin, their join need not belong to S_fin, by Proposition 1. One cannot apply the hypothesis SSy(M) = S_fin to the final translation without a separate argument that it remains in S_fin.

## 4. Exactly what a realizing model would provide

There is a useful uniformity statement that does follow from the standard-system hypothesis. Suppose SSy(M) = S_fin. For each fixed arithmetic formula phi(n,k,a), with a finite tuple a from M, the real

\[
T_{\varphi,\bar a}=
\{\langle n,k\rangle\in\omega:
          M\models\varphi(\bar n,\bar k,\bar a)\}
\]

belongs to S_fin. This is the trace of a single parameter-definable set. Therefore all its standard rows have a common finite coordinate support.

An externally selected sequence a_0,a_1,... of elements of M does not provide such a formula with one finite parameter tuple. In particular, choosing elements coding r_{alpha_n} does not justify combining their standard traces into a member of S_fin. This is the exact place where a proposed uniformization argument would need additional mathematics.

For completeness, the following criterion formulates the global compatibility problem without any assumption about the definability of M or the membership of its complete theory in S.

Use the countable conservative definitional expansion PA^Sk with a Skolem function for every arithmetic formula, choosing its least witness, or zero when no witness exists. For each finite F contained in S, let L_F be this language with constants c_A for A in F.

**Proposition 4.** For an infinite Scott set S, the following are equivalent.

1. S is the standard system of a PA model.
2. There is a family (D_F : F is a finite subset of S) such that:
   - D_F is a complete consistent L_F-theory extending PA^Sk;
   - whenever F is contained in H, D_H restricted to L_F equals D_F;
   - D_F gives c_A the prescribed standard binary digits of A, for A in F;
   - for every closed L_F Skolem term t, the real
     \[
     \{n<\omega:\operatorname{Bit}(t,\bar n)\in D_F\}
     \]
     belongs to S.

**Proof.** From a realizing M, choose one coding element for each A in S and take the complete theories of the corresponding finite expansions. Every displayed term trace is in SSy(M), so all conditions hold.

Conversely, the union of the D_F is consistent by the restriction condition and compactness. Take a model of that union and the Skolem hull of all the c_A. This hull is an elementary arithmetic submodel. Its elements are precisely values of closed terms involving finitely many c_A. The last condition puts all their standard traces in S, while the digit conditions ensure that every A in S is coded. Thus its standard system is exactly S. Its size is |S|. QED.

This criterion does not assert D_F belongs to S for the original realizing model. Even the complete theory of an arbitrary PA model need not belong to its standard system. Proposition 5 below supplies a replacement model for which all the D_F do belong to S. The replacement can change the complete theory, so excluding one prescribed completion still does not settle the problem.

Every countable set of coding requirements has a compatible system of this kind: close that countable set inside S to a countable Scott set, then apply Scott's theorem. One can also fix any completion T of PA that belongs to S for these local constructions. The issue is compatibility across the entire S. Ordinary compactness does not enforce that each resulting infinite trace lies in a prescribed proper S. For S_fin, that set of allowed reals is dense and not closed in Cantor space.

## 5. Literature checks that constrain the search

- Engstrom, *A note on standard systems and ultrafilters*, Theorem 1, gives a sufficient condition using a definable ultrafilter. His discussion after its proof explicitly notes Enayat's example of an arithmetically closed Scott set of size aleph-one with no nonprincipal definable ultrafilter. Knight--Nadel nevertheless realizes it. Thus absence of such an ultrafilter is not a nonrealizability criterion.
  https://engstrom.morot.org/material/ssy_and_ultrafilters_web.pdf
- Schmerl, *Peano models with many generic classes*, Theorem 3.1, constructs coherent extensions for generic classes. Gitman's *Proper and piecewise proper families of reals* explicitly records the consequence that arithmetic closures of mutually Cohen-generic sets are standard systems. The present S_fin includes all ground reals and uses random coordinates. Neither a random analogue nor an arbitrary-ground expansion of that consequence has been assumed.
  https://msp.org/pjm/1973/46-2/pjm-v46-n2-p21-s.pdf
  https://victoriagitman.github.io/files/properscott.pdf
  Schmerl's 1981 *Correction to "Peano models with many generic classes"* must accompany this reference. It identifies a gap in the original proof of Theorem 3.1 and repairs it using the Halpern--Lauchli--Laver--Pincus partition theorem for trees. The corrected proof explicitly uses the countability of the base language. The theorem survives, but the original proof cannot justify a proposed simpler amalgamation argument.
  https://msp.org/pjm/1981/92-1/pjm-v92-n1-p17-s.pdf
- Wang, *On Non-standard Models of Arithmetic with Uncountable Standard Systems*, Theorem 2.1, provides a direct proof of the countable extension step. Its recursion decides traces of successively enumerated internal functions. The countability of that enumeration is precisely what cannot simply be replaced by a recursion of length aleph-one.
  https://arxiv.org/abs/2007.05885

## 6. A reduction to models whose finite tuple types are coded

The earlier warning about the complete theory leaves a question that can be resolved by a standard arithmetized-completeness argument. No special property of S_fin is needed.

**Proposition 5.** Let M be any nonstandard model of PA. There is a recursively saturated N satisfying PA with

\[
\operatorname{SSy}(N)=\operatorname{SSy}(M).
\]

Moreover, the complete type of every finite tuple of N belongs to this standard system. The complete theories of M and N need not be the same.

**Proof.** Put X = Def(M), the family of all parameter-definable subsets of M. Then (M,X) satisfies ACA_0: each arithmetic comprehension or induction instance translates into a first-order instance in M after substituting definitions for its finitely many set parameters.

PA is reflexive. For each externally finite set Delta of PA axioms, PA proves Con(Delta). One obtains this by choosing a standard complexity bound for Delta and using an arithmetical partial satisfaction predicate, together with the usual soundness argument for that finite fragment. Consequently (M,X) satisfies the local consistency scheme Con_PA in Engstrom's notation. This is a scheme with one sentence per standard finite fragment; it is not the single assertion Con(PA).

Apply the arithmetized completeness theorem in the form of Engstrom, Theorem 5, with T = PA. It gives a model N of PA whose underlying domain is M, a satisfaction relation C in X for standard formulas of N, and an X-definable initial embedding j from M into N. Thus C and j are parameter-definable in M. The arithmetic operations of N need not be those of M, and j need not be elementary.

If a belongs to M, its image j(a) has the same standard binary digits in N. This gives SSy(M) contained in SSy(N). For the converse, the standard binary trace of b in N is the standard trace in M of

\[
\{n\in M:C(\ulcorner\operatorname{Bit}(v_0,v_1)\urcorner,
                     \langle b,j(n)\rangle)\}.
\]

This set is definable in M. Here j(n) is necessary because the numeral n in N need not be the domain element n in M. Therefore SSy(N) is contained in SSy(M).

For a fixed finite tuple a from N, choose an effective enumeration (phi_i) of formulas with the appropriate free variables. The set

\[
\{i\in M:C(\ulcorner\varphi_i\urcorner,\bar a)\}
\]

is definable in M. Its standard trace is the complete type of a in N, so that type belongs to SSy(M). This includes Th(N) when the tuple is empty. The same statement holds in the recursive definitional Skolem expansion, by effectively eliminating the added function symbols.

For recursive saturation, let p(v,a) be an externally recursive type finitely satisfiable in N. Enumerate it by a primitive recursive sequence (psi_i), inserting tautologies at stages when a fixed enumerating machine produces no new formula. For every standard k, M satisfies

\[
\exists b\ \forall i<k\ C(\ulcorner\psi_i\urcorner,
                              \langle b,\bar a\rangle).
\]

The displayed property of k is first-order definable in M, including the parameters used to define C. Overspill gives a nonstandard k for which it holds. A witness b then satisfies every standard member of p in N. This proves recursive saturation. QED.

The source theorem is at:
https://engstrom.morot.org/material/ssy_and_ultrafilters_web.pdf

This deduction uses no definable ultrafilter and no assumption that M satisfies the single sentence Con(PA). It also makes no claim that N is an elementary extension of M. These distinctions are needed to avoid circular or stronger hypotheses.

**Corollary 6.** An infinite Scott set S is realizable if and only if it admits the coherent family from Proposition 4 with the stronger requirement D_F in S for every finite F. With this requirement, the explicit condition on standard traces of Skolem terms can be omitted.

**Proof.** For necessity, replace a realizing model using Proposition 5 and choose coding elements for members of S. The complete theories of its finite expansions are the types just shown to lie in S. Fix a computable coding of the finitely many new constants, for example by ordering their distinct real labels lexicographically.

For sufficiency, each Skolem term's binary trace is Turing reducible to D_F. The Scott-set closure properties therefore imply the trace condition in Proposition 4. Apply that proposition. QED.

**Application to S_fin.** If S_fin is realizable, we may choose a realizing model for which every finite tuple's complete type has one finite coordinate support. This is stronger than the formula-by-formula support statement in Section 4: the support now works simultaneously for all arithmetic formulas over the tuple. The complete diagram of the Skolem hull of that tuple has a computable presentation relative to its type, so the entire countable hull can be presented in one finite-coordinate extension.

In particular, some finite E supports the complete theory T of the replacement model. Replacing the base W by W_E does not change S_fin:

\[
\bigcup_{F\in[\lambda]^{<\omega}}\mathcal P(\omega)^{W_F}
=\bigcup_{F\in[\lambda\setminus E]^{<\omega}}
       \mathcal P(\omega)^{W_E[r_\alpha:\alpha\in F]}.
\]

The remaining coordinates are mutually random over W_E. Thus a counterexample argument uniform over such finite-factor grounds may assume that the realizing model's complete theory belongs to the ground. For a general Scott set this does not fix the completion. Proposition 20 below supplies an additional transfer argument for arithmetically closed Scott sets. Applied to S_fin, it permits restricting the search to models of true arithmetic.

This reduction does not code an arbitrary external countable tuple in the model. Recursive saturation realizes recursive types over finitely many parameters; it does not turn an externally chosen sequence of independent coordinate codes into one internally coded sequence.

## 7. Witness compression and second-order elementarity

There is a stronger positive property of the candidate. This also gives a test that a proposed obstruction must pass. The result in this section does not require GCH.

**Proposition 7.** Let W satisfy ZFC, let lambda be uncountable in W, and let V = W[G] be the extension by B_lambda. If J is an uncountable ground subset of lambda, put

\[
\mathcal S(J)=\bigcup_{F\in[J]^{<\omega}}
                 \mathcal P(\omega)^{W_F}.
\]

Then, as two-sorted structures for first-order number and set quantifiers,

\[
(\omega,\mathcal S(J))\prec
(\omega,\mathcal P(\omega)^V).
\]

In particular S_fin is a beta_omega-model, not merely an arithmetically closed Scott set.

**Witness lemma.** Fix finite F contained in J, finitely many real parameters a in W_F, and a first-order set-theoretic formula phi(x,a,w), where w is a finite tuple of ground sets. If V satisfies that some real x satisfies phi, then such an x belongs to W_{F union {beta}} for some beta in J outside F. Ordinal parameters are allowed among w.

**Proof of the witness lemma.** Choose names for a over B_F. By the forcing theorem choose a name tau for a real and p in G such that

\[
p\Vdash\varphi(\dot\tau,\dot{\bar a},\check{\bar w}).
\]

The ccc and the usual Borel presentation give a ground countable set D of whole coordinates, containing F, supporting both p and tau. If D = F there is nothing to prove. Otherwise choose pairwise distinct beta_n in J outside D, with the sequence in W. This is where the ground uncountability of J is used.

View the random algebra as the measure algebra on the bits lambda times omega. For each n, choose a ground permutation pi_n of those bits which fixes F times omega pointwise and maps (D minus F) times omega bijectively onto {beta_n} times omega. It extends to a permutation of all the bits, since lambda is uncountable. The names pi_n(tau) have support F union {beta_n}, and pi_n fixes the names of all parameters in the formula.

Represent p by a Borel set P on the F and D minus F coordinates. For a value u of the F coordinates set

\[
h(u)=\mu_{D\setminus F}(P_u),\qquad
q=[\{u:h(u)>0\}]\in\mathbb B_F.
\]

Ordinary Borel Fubini gives p <= q in the measure algebra. Conditional on the F coordinates, the events pi_n(p) use disjoint fresh random coordinates, each with conditional probability h(u). Hence

\[
\bigvee_{n<\omega}\pi_n(p)=q.
\]

Indeed, when h(u)>0, the probability that the first k such events all fail is (1-h(u))^k, which tends to zero; when h(u)=0, their union has measure zero. This argument uses only ground Borel sets and ordinary product measure.

Since p belongs to G, so does q. Genericity for the ground countable family then gives an n such that pi_n(p) belongs to G. The forcing automorphism lemma yields

\[
V\models\varphi((\pi_n\tau)^G,\bar a,\bar w),
\]

and this witness belongs to W_{F union {beta_n}}. QED.

**Proof of Proposition 7.** Apply the Tarski--Vaught test. Number witnesses are already in omega. For a set-sort existential formula with finitely many parameters from S(J), place those parameters in one W_F. Translate the formula, interpreted in the full second-order structure of V, into a first-order set-theoretic formula. The witness lemma gives a real witness in S(J). This proves elementarity for all formulas of second-order arithmetic, with any finite number of alternating set quantifiers. QED.

These bit permutations need not preserve the entire family S_fin. The proof does not require that invariance: it moves one witness to a statement about the full ambient universe, while fixing its parameters, and ensures that one moved condition belongs to the actual generic filter.

**Consequences.** S(J) satisfies full second-order comprehension and every second-order arithmetic sentence true in the ambient full structure. It also has the same second-order truth with parameters from S(J). Thus a failure of a second-order arithmetic principle cannot distinguish the candidate from the full ambient power set, which is realizable in ZFC. This does not imply that S(J) itself is realizable: the existence of an arbitrary uncountable PA presentation is not asserted by those second-order sentences.

There is also closure under the real that codes full second-order truth with fixed real parameters. If a lies in W_F, the real Th_2^V(a) is uniquely definable in V from a. Homogeneity of the remaining random forcing puts it in W_F. Alternatively, each truth value is decided by the top condition of the tail forcing, and separation in W_F collects those decisions. Therefore Th_2^V(a) belongs to S(J).

The beta_omega terminology and stronger closure questions for standard systems are discussed by Engstrom and Kaye, *Transplendent models: expansions omitting a type*, Sections 3--5:
https://engstrom.morot.org/material/transplendence.pdf
The paper's characterizations of transplendency for countable models are not being used as existence theorems for an uncountable standard system.

## 8. Realizable local instances and the remaining cardinal issue

**Proposition 8.** In the setup of Proposition 1, if J is a ground subset of lambda of cardinality at most aleph-one, then S(J) is a PA standard system in V. For uncountable J it is also elementary in the full second-order structure of V, by Proposition 7.

**Proof.** Each finite-factor real set has size aleph-one and there are at most aleph-one finite subsets of J. Thus S(J) has size aleph-one and is a Scott set. Apply Knight--Nadel, either in V or in W[G_J]. In the latter case the resulting set-sized arithmetic model remains a model with the same standard system in V: its domain and operations do not change, and satisfaction of each standard first-order formula is absolute. QED.

For a ground countable J there is a positive construction without any hypothesis on the ground continuum. Write J as an increasing union of finite F_n. Inside W_{F_0}, choose a PA model M_0 coding all reals of W_{F_0}. Inductively, inside W_{F_{n+1}}, use compactness to extend M_n elementarily and add a coding element for every real of W_{F_{n+1}}. Finite satisfiability follows by prescribing finitely many standard binary digits. The union of this elementary chain has standard system exactly S(J). At each stage the model is an object of the relevant finite-factor extension, so it cannot code reals outside that extension.

There is no class-choice issue in this construction. Let kappa be the ground continuum; every finite random extension has the same continuum kappa, by the count of nice names and kappa^omega = kappa in W. Take M_n on the fixed domain kappa times (n+1). At the next step the compactness theory may also require kappa new distinct elements outside M_n. Downward Lowenheim--Skolem and a relabeling inside W_{F_{n+1}} put the extension on kappa times (n+2) and preserve the old labels. All possible structures lie in a fixed set, so ordinary dependent choice in W[G_J] selects the required sequence.

For lambda = omega_2, let S_alpha = S(alpha) for omega_1 <= alpha < omega_2. Then

\[
\mathcal S_{\rm fin}=\bigcup_{\omega_1\leq\alpha<\omega_2}
\mathcal S_\alpha
\]

is a continuous increasing union of realizable Scott sets of size aleph-one. Every S_alpha is elementary in the full second-order structure, so the inclusions S_alpha into S_beta are elementary as second-order structures. What has not been produced is a corresponding coherent elementary chain of PA realizations. Second-order elementarity of the standard systems does not itself give the needed elementary embeddings between their uncountable realizing models.

In particular, finite coordinate supports, full finite-tuple type coding, absence of perfect subsets, and the failure of external countable-join closure coexist in the provably realizable aleph-one instance of the same construction. A contradiction that uses these properties without an additional cardinal argument would wrongly refute Knight--Nadel. Any successful use of S_fin at aleph-two must address the global compatibility of the aleph-one-sized stages.

## 9. Closure for completions that preserve type omission

The witness lemma also supplies the stronger closure condition from Engstrom and Kaye, Definition 3.4. This removes a possible defect in the candidate beyond second-order elementarity.

**Proposition 9.** Every S(J) from Proposition 7 is a closed Scott set in the sense of Engstrom and Kaye.

Here a theory T together with the requirement to omit a type p is *fully consistent over T_0* if some omega-saturated model of T_0 has an expansion satisfying T and omitting p. The languages are recursive and countable. Closure means that, for T_0, T, p in the Scott set, full consistency can be preserved while completing T by a real in that Scott set.

**Proof.** Put the three real codes T_0, T, p in a finite factor W_F, with F contained in J. Suppose full consistency holds in V, witnessed by an expansion N^+ of an omega-saturated model N of T_0. The complete theory T_c = Th(N^+) is a real. The same expansion witnesses that T_c together with omission of p is fully consistent over T_0.

The assertion about a proposed real T_c is expressible by one first-order formula of set theory with parameters T_0, T, p: it asserts completeness, extension of T, and the existence of a set-sized model with the stated saturation and omission properties. Apply the witness lemma to this formula. It gives such a T_c in W_{F union {beta}} for some beta in J outside F. Thus T_c belongs to S(J). QED.

This is a closure result for reals coding theories. It does not construct an uncountable PA model with standard system S(J). Engstrom and Kaye's Theorem 3.5 assumes the realizing model is countable.

A separate possible shortcut through end extensions is unavailable. Kossak's survey, Section 9, states Schlipf's theorem with *resplendence* as a hypothesis: a resplendent PA model has a resplendent elementary end extension. It also records recursively saturated PA models with no recursively saturated elementary end extension. Proposition 5 gives recursive saturation and cannot by itself justify applying Schlipf's theorem. This does not exclude the possibility of finding a different resplendent realizer for this particular candidate.

Sources:
https://engstrom.morot.org/material/transplendence.pdf
https://arxiv.org/pdf/2208.03156

## 10. A hypothetical realizer reflects to the intermediate extensions

Pointwise information about the reals in a diagram does not, on its own, place the entire diagram in an earlier forcing extension. There is nevertheless a way to obtain such descent on a club: use the forcing names for a presentation and close the stages under their supports. The following strengthens the local compatibility formulation in Section 8.

**Proposition 10.** In the setup of Proposition 1, suppose S_fin is realizable in V. Then there are a club C contained in lambda belonging to W, with every alpha in C at least omega_1, and a continuous elementary chain (M_alpha : alpha in C) such that

\[
\operatorname{dom}(M_\alpha)=\alpha,\qquad
M_\alpha\in W[G_\alpha],\qquad
\operatorname{SSy}(M_\alpha)=\mathcal S(\alpha).
\]

The union of the chain realizes S_fin. The models can also be arranged to be recursively saturated, with every complete finite-tuple type of M_alpha belonging to S(alpha). These assertions about each M_alpha hold in W[G_alpha] as well as in V.

**Proof.** First apply Proposition 5 to a realizer. In the resulting recursively saturated model, choose one coding element for every member of S_fin. Close these elements under the arithmetic Skolem functions and under witnesses for all finitely satisfiable recursive types over finite tuples already chosen. Repeating this closure countably many times gives an elementary submodel M of size lambda which is recursively saturated. Its standard system remains S_fin, and all its complete finite-tuple types remain in S_fin by elementarity. Present M on the ordinal lambda and fix its recursive definitional Skolem expansion.

For the later closure argument, also choose a witness function for each recursive type schema: on a finite parameter tuple it selects a realization if the type is finitely satisfiable, and otherwise returns a fixed default element. For tuples of object variables use finitely many coordinate functions. These are external auxiliary functions, not additional arithmetic definable functions. There are only countably many schemas.

Choose B_lambda-names for this presentation and the auxiliary functions, and p in G forcing their stated properties. All the following choices and bookkeeping take place in W below p. For each finite coordinate set F, enumerate the B_F nice names for reals as

\[
(\dot x_{F,\xi}:\xi<\omega_1).
\]

Repetitions are allowed. Such enumerations exist by ground CH: B_F has size at most omega_1 and the collection of its nice real names also has size at most omega_1. Their evaluations enumerate all reals of W_F. For each F,xi, choose a name dot c_{F,xi} for an ordinal below lambda which p forces to code dot x_{F,xi} in M.

Record the following ground bookkeeping data.

1. For every Skolem function, every auxiliary recursive-type witness function, and every finite tuple a of ordinal labels below lambda, choose a maximal antichain below p deciding its value at a. The antichain is countable. Record its possible ordinal values and the coordinate supports of all its conditions. Also record supports of the Boolean values of the basic relations on each tuple.
2. For every dot c_{F,xi}, choose a countable deciding antichain below p. Record its possible ordinal values and the coordinate supports of its conditions.
3. For every label a, choose a countable maximal antichain below p whose conditions identify the standard binary trace of a with one of the dot x_{F,xi}. This is possible because p forces that the trace belongs to S_fin. Record each such finite F and the supports of the antichain conditions. If M was normalized to have its finite-tuple types in S_fin, do the same for the complete type of every finite tuple of labels.

Each condition in a random algebra has countable ground coordinate support. Consequently the data in items 1 and 3 are countable for any fixed finite tuple. For item 2, the union over all xi below omega_1 has size at most omega_1 for any fixed finite F.

Since lambda = omega_2 is regular, there is a ground club C of ordinals alpha at least omega_1, containing the support of p, closed under all these records: whenever the finitely many input labels or coordinate indices lie below alpha, all recorded labels and coordinate indices lie below alpha. For completeness, bound the records for all inputs below each gamma < lambda by an ordinal h(gamma) < lambda. This is possible because there are at most omega_1 such inputs and at most omega_1 recorded ordinals per input. The limit ordinals alpha with h(gamma) < alpha for every gamma < alpha form the required club, after restricting above the support of p.

For alpha in C, the named Skolem functions map finite tuples from alpha back into alpha. Their restrictions, and the basic relations on alpha, have names over B_alpha: every deciding antichain and its recorded values use only coordinates below alpha. Thus the induced structure M_alpha = M restricted to alpha is an object of W[G_alpha]. Closure under all Skolem functions gives M_alpha elementary in M. A recursive type over a tuple in M_alpha is finitely satisfiable in M_alpha exactly when it is finitely satisfiable in M. Closure under the auxiliary witness functions therefore makes M_alpha recursively saturated. Item 2 ensures that it codes every real of S(alpha), and item 3 ensures that the standard trace of each of its elements lies in S(alpha). This proves the asserted equality of standard systems. The bookkeeping for complete tuple types gives the strengthened type-coding conclusion.

For alpha < beta in C the structures are induced substructures of the same M and both are elementary in M, so M_alpha is elementary in M_beta. At a limit point alpha of C, the union of the earlier domains is alpha and the operations agree; hence the chain is continuous. Its union is M since C is unbounded in lambda.

Finally, satisfaction of standard first-order formulas in a fixed set-sized structure is absolute between these transitive universes. They have the same recursive type schemas, so recursive saturation is absolute as well. The real sets S(alpha) are also unchanged when moving from W[G_alpha] to V, since each is the union of the same finite-factor real sets. The claimed PA, standard-system, recursive-saturation, and finite-tuple-type assertions therefore hold already in W[G_alpha]. QED.

This conclusion uses an ordinal presentation of the whole model and the supports of its forcing names. It does not follow merely from the fact that individual types lie in an intermediate extension. It leaves a more specific target for a negative argument: rule out such a coherent chain of models that are actual objects of their respective random extensions. A positive construction of such a chain would realize the candidate.

## 11. Reducing an extension step to an ultrafilter on a bounded interval

The reflection lemma permits a more concrete formulation of a necessary extension step. The ultrafilter in this formulation is on the definable subsets of a nonstandard finite interval in an existing PA model. It is not an ultrafilter on the Scott set itself.

**Proposition 11.** Let M be a nonstandard PA model, let S be a Scott set with SSy(M) contained in S, let A belong to S, and fix a nonstandard b in M. Put I = [0,2^b)^M and let B_M(I) be the Boolean algebra of subsets of I definable in M with parameters. The following are equivalent.

1. There is an elementary extension N of M with A in SSy(N) contained in S.
2. There is an ultrafilter U on B_M(I) such that:
   - for every standard n, the set {i in I : M satisfies Bit(i,n)} belongs to U exactly when n belongs to A;
   - for every M-definable function f from I into M, the real
     \[
     R_f(U)=\{n<\omega:\{i\in I:M\models\operatorname{Bit}(f(i),\bar n)\}\in U\}
     \]
     belongs to S.

When these conditions hold, N in item 1 can be chosen to be a cofinal elementary extension generated over M by one element c < 2^b. If A is not in SSy(M), U must be nonprincipal.

**Proof.** Given N from item 1, choose a in N coding A, and let c be its remainder modulo the old element 2^b. Since b is nonstandard, this preserves every standard binary digit. Define U by declaring a definable set D in B_M(I) to belong to U if its defining formula holds of c in N. This is independent of the chosen definition: equality of two definable subsets of I is a first-order statement true in M and hence in N. Elementary truth makes U an ultrafilter. For every definable f, R_f(U) is the standard trace of f^N(c), so it belongs to S.

Conversely, form the definable ultrapower of M by U, using all M-definable functions I to M. Los's theorem applies because PA has definable Skolem functions. The constant functions give an elementary embedding of M, and c = [id_I] has standard trace A. Every element is represented by a definable f and has trace R_f(U), proving the required upper bound on the standard system.

Every definable function on the internally finite interval I has an M-bound, by induction and collection in PA. Thus every element of this ultrapower is below an old element, so the extension is cofinal. Definable Skolem functions show that it is generated by c over M. In the first construction this is precisely the Skolem hull of M together with c inside N. A principal U would make c an old element, contrary to A not belonging to SSy(M). QED.

There is a stronger necessary condition when the containing extension N has all its complete finite-tuple types in S, as in Proposition 10. For each finite tuple a from M, the real

\[
q_{\bar a}(U)=
\{\ulcorner\varphi(v,\bar w)\urcorner:
   \{i\in I:M\models\varphi(i,\bar a)\}\in U\}
\]

belongs to S. This follows because it is exactly tp_N(c,a). Conversely, these type-coding requirements imply the trace requirement in Proposition 11: the binary trace of any definable f(c,a) is computable from q_a(U). For a recursively saturated old model M, Proposition 17 below proves the converse directly: each q_a(U) is itself the trace R_f(U) of one M-definable function. Thus the complete-type condition is automatic at the reflected stages in Proposition 10.

**Application to the reflected chain.** For alpha < beta in C and gamma in beta minus alpha, set A = r_gamma and S = S(beta). Both the old Boolean algebra B_{M_alpha}(I) and M_alpha belong to W[G_alpha]. The hypothetical M_beta supplies an ultrafilter U in W[G_beta] as above, with every q_a(U) in S(beta). Thus an obstruction to these particular ultrafilters would rule out the reflected chain. No such obstruction has been proved. The previously noted examples without a definable ultrafilter on a Scott set do not apply to this different Boolean algebra and this relative trace condition.

## 12. Finite-support products give a positive comparison theorem

There is a general positive result for a nearby construction. It is essential to distinguish a Cartesian forcing product from a joint measure algebra.

**Proposition 12.** Let W satisfy ZFC, let Q be a ground forcing notion, let J be an infinite ground index set, and let H be generic for the finite-support Cartesian product P(J,Q). In W[H], the set

\[
\mathcal S^Q_{\rm fin}=
\bigcup_{F\in[J]^{<\omega}}
\mathcal P(\omega)^{W[H_F]}
\]

is the standard system of a model of PA. No assumption on the ground continuum or on |J| is required.

**Proof.** Take the symmetric submodel N obtained using finite coordinate permutations and the normal filter generated by pointwise stabilizers of finite subsets of J. The generalized Cohen-model theorem gives N satisfying ZF+BPI. The applicable statement is Ransom's Corollary 4.2.17, attributed there to Stefanovic; Definition 2.5.2 specifies the finite-support Cartesian product used in the theorem.

The reals of N are exactly S^Q_fin. Every name over finitely many coordinates is hereditarily symmetric, giving one inclusion. For the converse, let a symmetric name for a real be fixed by permutations fixing a finite F pointwise. If p forces one value of a standard bit, then p restricted to F forces the same value. Otherwise a condition forcing the opposite value could be made compatible with a permutation of p by moving the finitely many coordinates of p outside F away from its support. The permutation fixes the real name, giving a contradiction. Hence every bit is determined by H_F and the real belongs to W[H_F].

Inside N, apply the compactness theorem, which follows from BPI, to PA with a constant c_A for every A in P(omega)^N and the axioms prescribing all standard binary digits of c_A. Each finite set of these requirements is satisfiable by assigning standard finite binary codes to the finitely many constants involved. The resulting arithmetic model K is an object of N and codes every real of N. Every standard trace of an element of K is also a real of N, by separation there. Thus SSy(K) = P(omega)^N = S^Q_fin. The same equality holds in the ambient ZFC extension because standard first-order satisfaction in K is absolute. QED.

Primary source for the generalized Cohen-model input:
Brian Ransom, *Characterizations of the Boolean Prime Ideal Theorem in Models Without Choice*, 2026, Definition 2.5.2 and Corollary 4.2.17, printed pages 19 and 90.
https://escholarship.org/content/qt0b35t7sd/qt0b35t7sd.pdf

This eliminates finite-support Cartesian products of arbitrary identical ground forcings as sources of a counterexample of this form. In particular, substituting a finite-support product of ground random posets for B_lambda would produce a realizable family, not settle the current candidate.

**Why the random forcings differ already in two coordinates.** Let Q be the ground random forcing, and let x,y be Q times Q-generic. Then x+y, with addition in the Cantor group, is Cohen over W. To verify this, fix any ground dense open D in Cantor space and any positive-measure Borel conditions A,B for the two coordinates. The convolution

\[
h(t)=\mu(A\cap(B+t))
\]

is continuous, nonnegative, and has integral mu(A)mu(B)>0. Its positive set therefore contains a nonempty open set meeting D, so a positive-measure set of pairs in A times B has sum in D. Since the inverse image of D under addition is open, some basic product cylinder meeting A times B in positive product measure is contained in that inverse image. Restricting A and B to this cylinder gives a stronger Cartesian-product condition forcing x+y in D. These conditions are dense for every ground dense open D, which proves Cohen genericity.

By contrast, if x,y are jointly random for the product probability measure, their sum is random over W, because addition sends product Haar measure to Haar measure. More generally, every measure-algebra forcing is omega-omega bounding: for a name f:omega to omega choose ground g(n) so that the Boolean event f(n)>g(n) has measure less than 2^(-n-1), and apply the Borel--Cantelli lemma. It therefore adds no Cohen real, since a Cohen real computes a function unbounded over all ground functions. This distinguishes the two forcing extensions and prevents applying Proposition 12 to the measure-algebra candidate.

## 13. Next mathematical test

The candidate question is whether S_fin in the omega-two random extension has a system D_F from Corollary 6, with every D_F itself in S_fin. A negative proof must exclude all such coherent coded families. A positive construction would eliminate this candidate and should be recorded as such.

The finite-support restriction from Proposition 5 must be used together with a cardinal-sensitive argument, in view of Proposition 8. Proposition 10 allows us to study a hypothetical coherent chain inside the corresponding intermediate extensions, rather than arbitrary local presentations that may depend on later generics. Proposition 11 reduces the step that codes a fresh random real to a trace-preserving ultrafilter on a ground-stage algebra of definable subsets of a bounded interval. The immediate issue is whether the PA models at these stages admit such ultrafilters in later measure-algebra extensions. Second-order arithmetic closure and closure for fully consistent completions are both present, by Propositions 7 and 9. Merely collecting externally chosen coding elements, assuming Fubini for all sets, or excluding a definable ultrafilter on the Scott set does not settle this relative extension problem.

Proposition 12 eliminates the analogous construction using finite-support Cartesian products of ground posets. A negative proof for the current candidate must use a property of the measure-algebra extension which is absent from that positive comparison, or use another construction entirely.

The existing full-automorphism small-family theorems cannot be applied without checking their invariance premise. The canonical name for S_fin is not fixed by all automorphisms of the random algebra. For example, a ground permutation of lambda times omega can exchange each bit (0,n) with (n+1,0). The transformed first coordinate real is z(n) = r_{n+1}(0), which is outside the original S_fin by Proposition 1, but is in the transformed finite-coordinate family. Block permutations and automorphisms confined to finitely many whole coordinate factors preserve the family; arbitrary bit rearrangements need not.

The goal remains active. No manuscript version has been incremented because no manuscript was edited and no new solution is asserted.

## 14. Why a general compression theorem for random ultrafilters does not settle the extension step

Borodulin-Nadzieja and Cegielka identify a random-forcing name for an ultrafilter on a ground Boolean algebra A with a Boolean homomorphism h from A into the forcing measure algebra. The induced finitely additive measure is the ambient probability composed with h. Their separability criterion characterizes algebras for which every such name is supported on a separable complete subalgebra of the forcing algebra. This is a single random-real subextension, not necessarily a finite set of the originally specified whole coordinates. See Theorems 3.7 and 3.9 of the arXiv version; the published numbering differs.

The algebra in Proposition 11 does not satisfy the hypothesis that all its measures are separable.

**Proposition 13.** Let M be a nonstandard PA model and b a nonstandard element. The Boolean algebra B_M([0,2^b)) carries a finitely additive probability measure with an independent family indexed by [0,b)^M. In particular, this measure is nonseparable whenever [0,b)^M is externally uncountable.

**Proof.** Every parameter-definable subset D of the internally finite interval I = [0,2^b)^M has an internal cardinality |D|_M. PA proves the required bounded coding and counting by induction, also when the defining formula has unbounded quantifiers. Put

\[
\mu(D)=\operatorname{st}\bigl(|D|_M/2^b\bigr),
\]

where standard part means the real determined by the cut among standard rational numbers. Internal counting and preservation of sums by standard part make mu a finitely additive probability measure.

For d < b in M, let E_d = {i in I : M satisfies Bit(i,d)}. For any externally finite list of distinct positions d_1,...,d_k below b, every prescribed assignment of their bits occurs on exactly 2^(b-k) elements of I, as computed in M. Therefore the corresponding Boolean cell has mu-measure 2^(-k). In particular, distinct E_d and E_e have symmetric difference of measure 1/2. An uncountable such family prevents separability in the measure pseudometric. QED.

For the reflected models M_alpha, the index set [0,b)^M_alpha has size aleph-one. Indeed, choose nonstandard c with 2^c <= b. Truncating any code modulo 2^c preserves its standard trace and yields an element below b, so this interval has cardinality at least |SSy(M_alpha)| = aleph-one. The reverse bound follows from |M_alpha| = aleph-one. Thus Proposition 13 applies to the actual old-stage algebras, not merely to an unrelated example.

This does not prove that an ultrafilter satisfying Proposition 11 must induce a nonseparable measure. It rules out applying the cited theorem on the assumption that every measure on the definable algebra is separable. Conversely, the existence of the counting measure does not supply the required finite-coordinate trace control. That condition concerns how a name depends on the specified coordinates, not only the measure-theoretic size of the subextension containing it.

Primary source: Piotr Borodulin-Nadzieja and Katarzyna Cegielka, *On measures induced by forcing names for ultrafilters*, Topology and its Applications 323 (2023), 108278; arXiv:2105.05339, Theorems 3.7 and 3.9 in the preprint.
https://arxiv.org/pdf/2105.05339

The status is unchanged: no PA nonrealizability proof and no positive realization of S_fin have been obtained.

## 15. Local probability laws and a criterion for a uniformly coded extension

The counting measure from Proposition 13 has more local definability than its nonseparability might suggest. The next observation separates these properties.

**Proposition 14.** Let M be a nonstandard PA model, b nonstandard, and mu its internal counting measure on I = [0,2^b). For each finite tuple a, a real coding all the values

\[
\bigl(\mu(\{i\in I:M\models\varphi(i,\bar a,b)\}):
                 \varphi(v,\bar w,z)\text{ an arithmetic formula}\bigr)
\]

is computable from tp_M(a,b). Equivalently, the probability law on complete types of one element of I over the Skolem hull of a,b has a code computable from this type. These probability laws agree under restriction when the parameter tuples are enlarged.

**Proof.** For a formula phi, PA defines the unique internal cardinality k_phi of its solution set in I. For each standard m, the complete type of a,b decides the finitely many comparisons needed to locate 2^m k_phi / 2^b between consecutive standard integers. This computes a dyadic approximation to its standard part with error at most 2^(-m). The transformation of phi and m into these arithmetic queries is effective, so it produces a code for the whole sequence of values, not just separate codes for its entries.

Assign each finite cylinder of formula decisions the measure of the corresponding definable Boolean cell. The resulting consistent cylinder probabilities determine a probability measure on the space of binary formula sequences. A cylinder inconsistent with the elementary diagram of the hull has measure zero, so this measure is concentrated on complete consistent types over that hull. Restriction of parameter tuples preserves each cylinder probability because all of them were computed using the same internal count. QED.

For a normalized M_alpha from Proposition 10, every such probability-law code belongs to S(alpha), hence to a finite-coordinate factor. Thus the existence of coherent probability laws, with their individual codes in the required Scott set, is not itself an obstruction.

Here is a criterion that additionally controls the sampling of those laws. It concerns a stronger form of extension than Proposition 11 and is not asserted to be necessary for arbitrary realizability of S_fin.

Work in V_0 = W[G_J], put S(J) = union over finite F contained in J of P(omega)^{W_F}, and suppose M belongs to V_0, is nonstandard, and has SSy(M) contained in S(J). Fix nonstandard b in M, let A = B_M([0,2^b)), and put

\[
E_n=\{i<2^b:M\models\operatorname{Bit}(i,\bar n)\},\qquad n<\omega.
\]

Let C be the countable Boolean subalgebra generated by the E_n. Distinct finite assignments of their bits are all realized, so C is the usual Cantor algebra. A code for a sequence of real numbers below always means one real coding uniformly accurate rational approximations to the entire sequence.

**Proposition 15.** The following two conditions are equivalent.

1. There is, in V_0, a name for an ultrafilter U on A after adding one random real r, such that the top condition forces E_n in U if and only if r(n)=1. Moreover, for each finite tuple a from M there is a finite F contained in J and a Borel map f_a with code in W_F such that the top condition forces
   \[
   q_{\bar a}(U)=f_{\bar a}(r).
   \]
   Here q_a enumerates the decisions of U on all formulas with parameters a,b, as in Proposition 11. This is a requirement on Borel codes for the names, stronger than merely requiring their evaluated reals to belong to S(J union {gamma}).
2. There is, in V_0, a finitely additive probability measure nu on A satisfying all of the following:
   - each standard bit cylinder of length n has nu-measure 2^(-n);
   - C is dense in the pseudometric d_nu(D,H) = nu(D symmetric-difference H);
   - for every finite tuple a, the table of nu-values of all sets defined by formulas with parameters a,b has a code in S(J).

If these conditions hold and r = r_gamma is a fresh random coordinate over V_0, then M has a cofinal elementary extension N coding r, with SSy(N) contained in S(J union {gamma}). Every complete finite-tuple type in N is also in that Scott set.

**Proof.** Suppose item 1 holds. Define

\[
h(D)=\|D\in\dot U\|,\qquad \nu(D)=\lambda(h(D)),
\]

where the Boolean values lie in the single-real random algebra and lambda is its probability measure. The ultrafilter axioms make h a Boolean homomorphism. Its restriction to C sends E_n to the nth coordinate cylinder. These clopen cylinders are measure-dense in the random algebra, so C is d_nu-dense in A. The standard cylinder values are fair. For a fixed a, a code for f_a in W_F supplies, in W_F, the probabilities of every output bit of f_a and hence one code for the required table. This proves item 2.

Conversely, suppose item 2 holds. The prescribed map from C to the clopen cylinders is an isometry for the probability pseudometrics. Density extends it uniquely to an isometric Boolean homomorphism

\[
h:A\longrightarrow\mathbb B_1.
\]

Explicitly, quotient A by its nu-null ideal and complete it in the measure metric. Since C is dense, this completion is the usual probability algebra of Cantor space. Pulling back the random generic ultrafilter along h gives the required U and the required standard bits.

It remains to check the finite old-coordinate bound, which does not follow from separability alone. Fix a and put a code for its nu-value table in W_F. Enumerate its definable sets as D_0,D_1,... . For each n,k, use this table to choose a clopen combination C_{n,k} of standard digit sets with

\[
\nu(D_n\mathbin\triangle C_{n,k})<2^{-2k-2}.
\]

The table includes these symmetric-difference values, since the relevant sets are still definable from a,b. Density makes the search succeed, and strict inequalities can be recognized from sufficiently accurate rational approximations. Thus the whole sequence of clopen approximants has a code in W_F. Its liminf gives, for each n, a Borel representative of h(D_n); summability of the approximation errors shows equality modulo null sets. The sequence of these representatives defines f_a with a Borel code in W_F. This proves item 1.

Finally, Proposition 11 gives N as the definable ultrapower. Every element of N is f(c,a) for some M-definable function, and its standard trace is computable from q_a(U). The same holds for the complete type of any finite tuple of such elements, by substituting their defining functions into formulas. Therefore all these reals belong to S(J union {gamma}). Cofinality follows from boundedness of definable functions on I. QED.

### What the two available constructions provide

The internal counting measure meets the first and third requirements of item 2, provided M has its finite-tuple types in S(J). It fails the second requirement even on a countable definable subalgebra. For a nonstandard d < b, the digit event E_d is independent of every standard digit cylinder. Its counting distance from every member of C is exactly 1/2. Thus merely sampling the coherent counting laws does not prove Proposition 15's criterion.

Conversely, a measure satisfying the first two requirements always exists in V_0. Extend the canonical homomorphism C to B_1 across all of A using completeness of B_1, then compose with probability. For clarity, the one-element extension step chooses the image of D between the supremum of the images of old elements below D and the infimum of the images of old elements above D. These bounds are compatible. A transfinite recursion extends the homomorphism to A. This gives an ordinary single-random-real ultrafilter with the prescribed standard trace. It gives no reason for its local value tables to have codes in S(J).

When M has its finite-tuple types in S(J), every finite collection of parameter tuples can satisfy all three requirements on its combined definable algebra. To see this, concatenate the tuples with b and take its complete type t, which belongs to some W_F. The elementary diagram of its countable Skolem hull has a presentation computable from t. For each x in Cantor space, the type specifying the standard bits x of a new c < 2^b is finitely satisfiable over that hull. Complete it by successively deciding the enumerated formulas. Whether a finite decision extends consistently with all the bits of x is a closed condition on x, relative to t: test each finite initial bit pattern using the complete diagram. The successive choices therefore define a Borel map x to a complete type, with a code in W_F. Pulling back formula decisions along this map gives the desired homomorphism on this countable algebra, and integration gives the local measure.

These separately chosen Borel completions need not agree on overlapping parameter algebras. A transfinite construction over all parameters can use countably many old-coordinate factors at a limit stage, so the resulting Borel code need not remain in S(J). The new criterion isolates this compatibility requirement in the old universe as a problem about local tables of a finitely additive measure.

The next test is whether such a measure can be constructed for the reflected M_alpha. A positive construction would settle a controlled extension step. A failure of this stronger criterion would not by itself exclude the more general ultrafilters of Proposition 11, which may use many fresh coordinates or have only piecewise finite-coordinate descriptions. No conclusion about realizability of S_fin follows yet.

## 16. Coherent ultrafilters over one countable model

The old models in Proposition 11 have size aleph-one. There is a different normalization that starts with one countable model in a finite-coordinate factor. It replaces one ultrafilter on a large algebra by a coherent family of ultrafilters on countable algebras. This does not construct the family, but removes the size of the individual algebras from the problem.

**Proposition 16.** For an infinite Scott set S, the following are equivalent.

1. S is the standard system of a model of PA.
2. There are a countable nonstandard K satisfying PA, a real t in S coding its elementary diagram, a nonstandard b in K, and, for each finite F contained in S, an ultrafilter U_F on the algebra A_F of K-definable subsets of I^F, where I = [0,2^b)^K, such that:
   - for F contained in H, U_H pulls back to U_F under the coordinate projection from I^H to I^F;
   - for A in F and standard n, the event Bit(x_A,n) belongs to U_F exactly when n belongs to A;
   - U_F has a real code in S, using the enumeration of definable sets supplied by t.

In item 2, K can be chosen to be generated by b in the definitional Skolem expansion. The family gives a realizing model N that is cofinal over K and generated over K by elements c_A < 2^b, for A in S. Every complete finite-tuple type of N belongs to S. N has cardinality |S|.

**Proof of necessity.** Apply Proposition 5 to obtain a realizing model M with all its complete finite-tuple types in S. Choose a nonstandard b in M and let K be its Skolem hull. The type tp_M(b) belongs to S. It computes a presentation of K and its elementary diagram: represent elements by Skolem terms in b, and use the type to decide equality and all formula instances. Choose least term representatives to obtain a countable presentation. Thus this elementary diagram has a code t in S.

For each A in S, choose a code a_A in M and put c_A = a_A modulo 2^b. Then c_A < 2^b and c_A still codes A. Let N be the Skolem hull of K together with all the c_A. It codes every A in S, and elementarity in M gives SSy(N) contained in S. Hence equality holds. Elementarity also preserves its complete finite-tuple types.

The extension is cofinal. An element of N is f(c_{A_1},...,c_{A_m},k), where f is a definable Skolem function and k is a finite tuple from K. PA bounds f on the internally finite box [0,2^b)^m. By elementarity, a bound can be chosen in K. Thus every element of N is below an element of K. There are at most |S| Skolem terms with these parameters, and coding S requires at least |S| elements, giving the cardinality assertion.

For finite F, define U_F by evaluating each K-definable set at the tuple (c_A : A in F) in M. Equal definitions in K stay equal in M, so this is a well-defined ultrafilter and the projection identities hold. The code of U_F is computable from tp_M(b,(c_A : A in F)), since each parameter from K is a Skolem term in b. This type belongs to S. The digit condition follows from the choice of c_A. QED.

**Proof of sufficiency.** Add constants for K and for each c_A, require c_A < 2^b, and require each finite tuple c_F to lie in every definable set selected by U_F. Use the elementary diagram of K. Any finite collection of these requirements involves a single finite H. Its pullbacks have intersection in U_H, hence a nonempty intersection in I^H as computed in K. This supplies a realization of the finite requirements in K. Compactness and the Skolem hull construction now give an elementary extension N of K generated by the c_A.

For any finite tuple of Skolem terms in the c_A and parameters from K, its complete type is computable from t and U_F for one finite F: substitute the terms in each formula and ask whether the resulting K-definable set belongs to U_F. The Scott-set closure properties put this type, and therefore each standard trace, in S. The digit requirements give the reverse inclusion S contained in SSy(N). The same bounding argument proves cofinality and the same count gives |N| = |S|. QED.

To code U_F unambiguously, order the finite set of distinct real labels F lexicographically and enumerate formulas with parameters in the fixed presentation of K. A code records membership for all these formulas, including repeated definitions. The elementary diagram decides when definitions agree and describes the Boolean operations. No uniform code for the entire family (U_F) is required.

**Application to the random candidate.** If S_fin is realizable, t belongs to W_E for some finite E. The countable presentation of K, its distinguished b, and the presentations of all the algebras in each finite arity therefore belong to W_E. Absorb this finite factor into the ground as in Section 6. The remaining question is whether one can exclude, for every such K and b, a coherent family U_F whose individual real codes have finite-coordinate support and whose standard digit traces exhaust S_fin.

This formulation keeps the global compatibility requirement. An ultrafilter on any one countable algebra can be coded by a real, and a random name for it automatically has countable coordinate support. That does not imply finite support in the specified whole-coordinate decomposition, nor does it make independently chosen ultrafilters coherent.

When K is generated by b, the cofinal model N is not recursively saturated. The recursive type asking for an element larger than every standard Skolem term in b is finitely satisfiable, but cofinality of K prevents its realization. Thus one cannot apply Proposition 17 below to the finitely generated base K. The complete-type conclusion in Proposition 16 comes from the normalization and the explicit codes U_F.

## 17. The trace condition already controls complete types at recursively saturated stages

**Proposition 17.** Suppose the old model M in Proposition 11 is recursively saturated. Fix a finite tuple a and enumerate the formulas phi_k(v,a), for standard k. There is an M-definable function f from I to M such that, for every ultrafilter U on B_M(I),

\[
q_{\bar a}(U)=R_f(U).
\]

Consequently, the trace condition in Proposition 11 implies all its complete-type conditions when M is recursively saturated.

**Proof.** Write d = 2^b. Consider the recursive type in h,z saying h > k for every standard k, that z codes an h-by-d binary table, and, for each standard k,

\[
\forall i<d\,
 \bigl(\operatorname{Bit}(z,kd+i)
       \longleftrightarrow\varphi_k(i,\bar a)\bigr).
\]

Each finite part is satisfiable in M. Choose a standard h larger than all row indices mentioned. PA codes the truth sets of the finitely many formulas on the bounded interval, even when these formulas have unbounded quantifiers. Put these sets into the prescribed rows and use zero for the other rows. This bounded coding follows by induction in PA.

Recursive saturation supplies h,z satisfying the whole type. Let f(i) be the integer whose h binary digits are the ith column of this table. PA defines this column extraction as a total function. For every standard k, the definable subsets of I given by Bit(f(i),k) and phi_k(i,a) are equal. An ultrafilter therefore makes the same decision about them. This proves the displayed identity. QED.

This is a direct bounded-coding explanation of why an extra type-preservation hypothesis is unnecessary in the application to Proposition 10. It also agrees with the theorem of Smorynski and Stavi that cofinal elementary extensions preserve recursive saturation: the extension constructed in Proposition 11 is cofinal. That preservation theorem is recorded as Theorem 2.9 in Ali Enayat, *Automorphisms of models of bounded arithmetic*, Fundamenta Mathematicae 192, 2006.
https://www.impan.pl/shop/publication/transaction/download/product/89230

The proposition identifies evaluated real codes. It does not provide the uniformly supported Borel recipes required by Proposition 15.

## 18. The forcing-descent reformulation and its current limit

The virtual-class approach gives another exact formulation, but its general descent theorem does not settle the aleph-two case. The following records that limit so it is not mistaken for an available descent argument.

Call a model S-saturated if all its complete finite-tuple types have codes in S and it realizes every type coded in S that is finitely satisfiable over a finite tuple. Fix a complete consistent extension T of PA with T in S, and let P = Coll(omega,|S|).

**Proposition 18.** There is a P-name tau for a countable S-saturated model of T, and P times P forces the two interpretations of tau to be isomorphic. The following are equivalent:

1. Some S-saturated model of T exists in the original universe.
2. There is a structure N in the original universe such that P forces N is isomorphic to tau.

Consequently, S is realizable by a PA model if and only if item 2 holds for at least one complete consistent T in S.

**Proof.** After the collapse, S is a countable Scott set. Its closure and branch properties remain true because the set S and its members have not changed. The countable Scott-set construction gives a countable S-saturated model of T. Any two countable S-saturated models of the same complete theory are isomorphic by back-and-forth. When extending a finite elementary map, the type of the new tuple belongs to S and is finitely satisfiable over the image tuple, so it can be realized in the other model. These properties are absolute to further forcing extensions. This proves the assertion about P times P.

If an S-saturated model exists in the original universe, take an elementary submodel of size |S| that includes codes for S and is recursively saturated. Such a submodel is obtained by closing the chosen codes under Skolem functions and witnesses for recursive types over finite tuples. Recursive saturation together with standard system S implies S-saturation: for a type coded by an element e, use the recursive type consisting of the implications from the standard bits of e to the corresponding formulas. Finite satisfiability is preserved. The submodel becomes countable after forcing with P and is therefore isomorphic to tau.

Conversely, a ground structure forced isomorphic to tau has the required complete theory, type codes, and S-saturation already in the ground. Each assertion concerns standard first-order satisfaction, members of the fixed set S, and elements of the fixed structure, so it is absolute. Its standard system is S.

Finally, Proposition 5 replaces any PA realizer by a recursively saturated realizer with its complete theory in S. The preceding coding argument makes this replacement S-saturated. This proves the last equivalence without fixing a completion in advance. QED.

Assaf Shani's draft *Borel reducibility and virtual classes*, Section 3.1.3, uses this construction to recover Knight--Nadel. The general descent theorem says that a generically presented structure has a ground copy if the presenting forcing does not make omega_2 countable. The collapse above makes omega_2 countable when |S| = aleph-two, so that theorem gives no conclusion here. Knight, Montalban, and Schweber also construct generically presented structures with no ground copy at this threshold, using a Laskowski--Shelah atomic-model example. Their construction does not supply a PA model with a specified Scott set.

Sources:
https://mypage.concordia.ca/mathstat/ashani/Files/virtual-classes.pdf
https://math.berkeley.edu/~antonio/papers/Computable_structures_in_generic_extensions.pdf

The useful distinction is between a general failure of descent and a failure for all the arithmetic virtual classes attached to one Scott set. Only the latter would give the requested counterexample. No transfer from the known nongrounded structures to these arithmetic classes has been established. For arithmetically closed Scott sets, Proposition 20 below shows that grounding one of these arithmetic classes grounds every class whose complete theory is in S. For S_fin one may therefore fix the class associated with true arithmetic.

There is also a specific reason the designated-type version of the Laskowski--Shelah example does not transfer directly. In their Theorem 0.5, the unavoidable complete type is generated, over their theory T', by the recursive partial type

\[
\{W(x)\}\cup\{x\ne c_n:n<\omega\}.
\]

Its full completion is computable from T'. Indeed, search in parallel for proofs of a formula and its negation from T' and this recursive partial type. Completeness ensures that one search terminates, and consistency prevents both answers. Every Scott set containing T' therefore contains this complete type. An S-saturated model of T' must realize it, so omitting this type cannot be enforced merely by requiring all realized types to belong to S. This is a deduction from the explicit type in their construction, not an assertion about arbitrary atomic-model obstructions.

Primary source: M. C. Laskowski and S. Shelah, *On the existence of atomic models*, Theorem 0.5, printed preprint pages 5--6.
https://shelah.logic.at/files/198558/489.pdf

### Status after this pass

The preceding status-only turn made no mathematical progress. This pass adds the common countable-base criterion, removes a redundant complete-type requirement at the recursively saturated stages, and checks the limit of the general descent theorem. The explicit unavoidable type in the Laskowski--Shelah example cannot be excluded by Scott-set membership. Neither nonrealizability nor realizability of S_fin is proved. The next algebraic test can work with the countable algebras of Proposition 16, but must control their entire coherent family. The goal remains active and the manuscripts are unchanged.

## 19. A filled cut below the nonstandard elements of a finitely generated submodel

Arithmetic closure of the candidate gives a useful strengthening of Proposition 16. The following cut construction will also allow us to change the complete theory of a hypothetical realizer.

**Lemma 19.** Let S be an arithmetically closed Scott set, let M be an S-saturated PA model, and let b be a finite tuple from M. Suppose K = Hull_M(b) is nonstandard. Define

\[
J=\{x\in M:(\forall k\in K\setminus\omega)\ x<k\}.
\]

Then J contains nonstandard elements. Moreover:

1. If a K-definable relation holds in M of every standard finite tuple, it holds of every tuple from J of that arity.
2. If an M-definable total function with parameters from K maps standard tuples to standard numbers, it maps tuples from J into J.
3. Every A in S is coded in M by some element of J.

**Proof.** Enumerate the Skolem terms in b as tau_i(b), and put

\[
B_b=\{i<\omega:\tau_i(b)>n\text{ for every standard }n\}.
\]

The type t = tp_M(b) belongs to S. Membership in B_b is a Pi^0_1 condition relative to t, so arithmetic closure puts B_b in S. The type

\[
\{x>n:n<\omega\}\ \cup\
\{x<\tau_i(b):i\in B_b\}
\]

has a code in S and is finitely satisfiable in M: every finite list of upper bounds consists of nonstandard elements, so a sufficiently large standard number meets the finite requirements. S-saturation realizes the type, giving a nonstandard element of J. Adding any finite list of the prescribed binary digits of A still leaves a standard witness, so the same argument proves item 3.

For item 1, suppose theta, with parameters from K, is true on every standard n-tuple. If K has a counterexample, let d be the least maximum coordinate of a counterexample, as computed in K. PA's least-number principle supplies d. It cannot be standard. Elementarity gives, in M, that every tuple with all coordinates below d satisfies theta. Every tuple from J has this property. If K has no counterexample, elementarity gives that theta holds everywhere in M. This proves item 1.

For item 2, fix an old nonstandard k in K. The assertion f(x_1,...,x_n)<k holds on every standard tuple, because the values there are standard. Item 1 transfers this assertion to J. Varying k proves f[J^n] contained in J. QED.

The cut J is initial and closed under successor, addition, multiplication, exponentiation, and the usual tuple-coding functions, since these functions preserve standard inputs. It is a proper cut because it excludes every old nonstandard element of K. It is not asserted to be elementary in M.

**Consequence for Proposition 16.** For an arithmetically closed S, its coding generators c_A can all be chosen in J. The corresponding ultrafilters factor through standard traces of K-definable sets. Indeed, if a K-definable subset D of a finite power of [0,2^b) has no standard tuple, apply item 1 to its complement to see that c_F does not belong to D. Thus definable sets with equal standard traces receive equal ultrafilter decisions.

In particular, the countable algebras can be taken to be the subsets of omega^n coded in the one countable Scott set SSy(K), under fixed computable tuple coding. The marginal ultrafilters contain the cofinite sets. This remains a condition on a coherent family in all finite dimensions, not just the existence of an ultrafilter on SSy(K).

## 20. Transferring a realization to a prescribed coded theory

**Proposition 20.** Let S be an arithmetically closed Scott set that is the standard system of a PA model. Let A be an infinite countable structure in a recursive language, presented on omega, whose full elementary diagram has a real code d in S. Then there is an S-saturated elementary extension A^* of A.

Consequently, for every complete consistent extension T of PA with T in S, there is an S-saturated model of T with standard system S.

**Proof.** Use Proposition 5 and the coding argument in Proposition 18 to obtain an S-saturated PA model M with standard system S. Choose e in M coding d, and choose a finite tuple b including e and a nonstandard element of M. Let K = Hull_M(b), and form the filled cut J from Lemma 19.

Use the code e to define in M

\[
D_e(i,\bar a)=\operatorname{Bit}
   (e,\langle i,\operatorname{code}(\bar a)\rangle).
\]

Choose the coding of d so that for every standard formula index i and every standard tuple a of indices of elements of A,

\[
M\models D_e(i,\bar a)
\quad\Longleftrightarrow\quad
A\models\varphi_i(\bar a).
\]

This does not assert that e is a satisfaction class on M. Only these standard instances are given by its binary trace.

Define a structure A^* with domain J. Interpret each relation symbol using its corresponding atomic instance of D_e. Interpret a function symbol by the least index y for which its graph instance of D_e holds, with default value zero if there is no such y. For standard inputs, the least such index is the actual value in A, hence is standard. Lemma 19 therefore makes these interpretations total on J. Interpret each constant by its standard index in A.

We claim that for every standard formula phi_i and every tuple a from J,

\[
A^*\models\varphi_i(\bar a)
\quad\Longleftrightarrow\quad
M\models D_e(i,\bar a).                 \tag{*}
\]

For atomic formulas, the required agreements with equality, relation symbols, and the interpreted functions hold on all standard tuples, so Lemma 19 transfers them to J. The same argument gives the clauses for negation and conjunction.

For the existential step, let psi(y,a) be a fixed standard formula and put chi(a) = exists y psi(y,a). Define an M-definable function F_psi by the following rule. If D_e(code(chi),a) is false, return zero. If it is true, return the least y satisfying D_e(code(psi),y,a), or zero if none exists. On every standard input tuple this function returns a standard number: a true existential assertion in A has an actual witness with a standard index, and a false assertion triggers the first default clause. Hence F_psi maps J into J by Lemma 19.

The following two implications hold in M on all standard tuples:

\[
D_e(\ulcorner\psi\urcorner,y,\bar a)
   \ \longrightarrow\ D_e(\ulcorner\chi\urcorner,\bar a),
\]
\[
D_e(\ulcorner\chi\urcorner,\bar a)
   \ \longrightarrow\
D_e(\ulcorner\psi\urcorner,F_\psi(\bar a),\bar a).
\]

Lemma 19 transfers both to J. Together with the induction hypothesis and closure under F_psi, they establish the existential clause in (*). This completes the external induction on standard formulas. In particular, the inclusion of the standard indices gives A elementary in A^*.

For any finite tuple a from J, its complete type in A^* is the standard trace of the M-definable set of formula indices given by D_e(i,a). It therefore belongs to S.

To prove S-saturation, let p(x,a) be a type coded in S and finitely satisfiable in A^*. Translate each member phi(x,a) of p into the arithmetic formula D_e(code(phi),x,a). Add the cut conditions x<tau_i(b), for i in B_b, separately for each object variable if there is more than one. This arithmetic type has a code in S. Each finite part has a witness in J, by finite satisfiability in A^* and (*). S-saturation of M gives a realization. The cut conditions put that realization in J, and (*) makes it realize p in A^*. Thus A^* is S-saturated.

For the final assertion, the Scott-set branch property gives a complete Henkin theory in S extending T. The usual term-model construction gives a countable model A of T whose full elementary diagram is computable from that Henkin theory, hence belongs to S. Apply the first assertion. An S-saturated PA model has standard system exactly S: its finite-tuple types put all its traces in S, and the finitely satisfiable digit type for each member of S gives the reverse inclusion. QED.

The default clause in the definition of F_psi is necessary. If chi is false on a standard input, the raw code e can still have spurious witnesses at nonstandard indices. Returning the least such witness would not preserve standard inputs. Testing D_e(code(chi),a) first avoids this problem.

**Corollary for the random candidate.** The following are equivalent in V:

1. S_fin is the standard system of some PA model.
2. S_fin is the standard system of an S_fin-saturated model of true arithmetic.
3. For every complete consistent T extending PA with T in S_fin, there is an S_fin-saturated model of T with standard system S_fin.

Here true arithmetic belongs to the original ground W, and S_fin is arithmetically closed. Thus a nonrealizability proof may now concentrate on true arithmetic. This corrects the earlier restriction in Section 6, using additional mathematics specific to arithmetic closure.

In the true-arithmetic case one can take A to be the standard natural numbers themselves. The operations of A^* then agree on J with the original arithmetic operations of M, by Lemma 19. Hence the proof supplies an actual proper initial segment J of the normalized M satisfying true arithmetic and having standard system S_fin. This initial segment is not claimed to be elementary in M.

## 21. A fixed standard base for the coherent-family problem

The prescribed-theory transfer removes the remaining choice of a nonstandard base from the ultrafilter criterion.

**Corollary 21.** Let S be an arithmetically closed Scott set containing true arithmetic. For finite F contained in S, let C_F be the countable Boolean algebra of arithmetically definable subsets of omega^F, with standard natural-number parameters. Then S is realizable by a PA model if and only if there is a family of ultrafilters (V_F) on these algebras such that:

1. For F contained in H, V_H pulls back to V_F under coordinate projection.
2. The event Bit(x_A,n) belongs to V_F exactly when n belongs to A, for A in F and standard n.
3. The code of V_F belongs to S for each finite F, using the fixed enumeration of arithmetic formulas.

The family may additionally be required to have nonprincipal one-coordinate marginals.

**Proof.** If S is realizable, Proposition 20 supplies an S-saturated M satisfying true arithmetic with standard system S. For each A choose a nonstandard c_A coding A; its digit type together with x>n for every standard n is coded in S and finitely satisfiable. Evaluate arithmetical sets at the tuples c_F in M. This defines V_F. Two formulas define the same subset of omega^F exactly when their universally quantified equivalence is true in the standard natural numbers, hence true in M. Thus evaluation is well defined on C_F. The resulting ultrafilters are coherent, have the required digits, and are coded by complete finite-tuple types in S. The nonstandardness of the c_A gives nonprincipal marginals.

Conversely, adjoin constants c_A to true arithmetic and require each tuple c_F to satisfy every formula selected by V_F. Any finite list of requirements pulls back to one V_H. Their intersection is nonempty in omega^H, so a standard tuple witnesses consistency with all the finitely many additional sentences of true arithmetic. Compactness supplies a model. Take the elementary Skolem hull of the constants c_A. The standard binary trace of each term is computable from V_F for its finite set of real labels F. Hence the standard system of the hull is contained in S, and the digit conditions give equality. QED.

In particular, for S_fin all the algebras and all their coordinate maps are fixed in the original ground W. No model K, no nonstandard bound, and no choice among completions occurs in this criterion. The unknown family must still cover every real in S_fin, and its individual codes must have finite-coordinate support. Removing this global coherence or code requirement would change the problem.

## 22. Other tests made in this pass

Dow and Guzman's *Ultrafilters in the random real model*, arXiv:2507.08346v2, proves the existence of P-points, including strong P-points, after adding fewer than aleph-omega random reals over CH. In particular, lack of P-points in the full aleph-two random extension cannot be used as an obstruction. Their theorem supplies no asserted finite-coordinate control on the coherent family in Proposition 16.
https://arxiv.org/pdf/2507.08346

The generalized Cohen-model compactness theorem checked earlier still concerns finite-support Cartesian products. No extension of that theorem to the joint random algebra was proved in this pass. Neither was a Borel uniformization theorem for the coherent ultrafilters proved or assumed.

### Current status

The previous goal turn made progress by adding Propositions 16--18. The present pass adds the filled-cut argument and the prescribed-theory transfer. For S_fin it suffices to rule out a realization of true arithmetic. Corollary 21 then fixes the ultrafilter algebras to the arithmetical subsets of standard finite powers of omega. Neither result proves that the required coherent family is impossible. That obstruction remains unresolved, and the goal remains active. The manuscripts are unchanged.

## 23. Ultrafilter limits give a sufficient condition, not an equivalent obstruction

The intervening user-requested status turn made no mathematical progress. This pass checks a related ultrafilter result and a proposed Borel construction against the exact realization criterion.

For a nonprincipal ultrafilter U on the ambient power set of omega and a family S of reals, define

\[
 \delta_U(S)=\bigl\{\{n:\{i:\langle i,n\rangle\in A\}\in U\}:A\in S\bigr\}.
\]

Thus delta_U takes limits of the sequences of reals whose full array codes belong to S. When S is a Turing ideal, constant sequences show S contained in delta_U(S). In that case delta_U(S) = S says precisely that the ultrafilter decisions on every S-coded array form another member of S. It only concerns U restricted to S.

**Lemma 22.** If S is an arithmetically closed Scott set and delta_U(S) = S for some nonprincipal U, then S is the standard system of an elementary extension of the standard natural numbers.

**Proof.** Form the restricted ultrapower with domain the U-equivalence classes of functions f:omega to omega whose graphs belong to S. Arithmetic closure supplies the pointwise arithmetic operations and the least-witness functions needed for Los's theorem: for a fixed arithmetic formula and finitely many such f, its truth set and the graph of its least-witness function are arithmetical in the graphs of those f. Induction on formulas therefore proves that this restricted ultrapower is an elementary extension of the standard natural numbers. The identity function represents a nonstandard element.

For a function f in this domain, the matrix

\[
 A_f=\{\langle i,n\rangle:\operatorname{Bit}(f(i),n)\}
\]

belongs to S. Its U-limit is the standard binary trace of [f], and belongs to S by the fixed-point assumption. Conversely, for A in S the function giving the finite binary code of A restricted to i has graph recursive in A. Its class has standard trace A, since U contains every cofinite set. These two inclusions prove equality of standard systems. QED.

The converse is false even when S is elementary in full second-order arithmetic. This is especially relevant because Proposition 7 gives that stronger closure to S_fin.

**Proposition 23, a deduction from Schweber's theorem and Knight--Nadel.** Relative to ZFC+PD, there is a ZFC universe containing an arithmetically closed Scott set S such that

\[
 (\omega,S)\prec(\omega,\mathcal P(\omega)),\qquad
 S=\operatorname{SSy}(M)\text{ for some }M\models\mathrm{PA},
\]

but delta_U(S) is not S for any nonprincipal ambient ultrafilter U.

**Proof.** First arrange CH without adding reals, by countably closed collapse forcing if necessary. PD is preserved because the reals, projective sets defined from them, and real-coded strategies do not change. Schweber's Theorem 7.6.5 then supplies a countably closed forcing and a generic family S elementary in full second-order arithmetic which is fixed by no delta_U. This forcing also adds no reals and preserves omega-one. Consequently CH still holds, so |S| is at most aleph-one. Knight--Nadel gives a PA model with standard system S. QED.

Schweber's forcing has conditions (M,A), where M is a countable elementary family of reals and A is a countable disjoint forbidden family, ordered by enlarging both coordinates. His diagonal step adjoins a generic real listing M and forbids its ultrafilter limit. The proof appears in *Interactions between computability theory and set theory*, Theorem 7.6.5, printed pages 114--116. The later joint paper states the result as Theorem 6.5.

Primary sources:

- Noah Schweber, thesis, Theorem 7.6.5: https://escholarship.org/content/qt5hn678b1/qt5hn678b1_noSplash_77a92dd8daba4798e366b6566fd49477.pdf
- Uri Andrews, Mingzhong Cai, David Diamondstone and Noah Schweber, *Limit computability and ultrafilters*, Section 6.2: https://cdn.sanity.io/files/eu5f48rd/production/5214a9e1131367c3e32d61cfc6f4687d7fe3cabd.pdf

The diagonal step has a feature absent from our criterion. An ultrafilter assigns an intrinsic decision to each subset of omega. A PA model can have many elements with the same standard binary trace. If a new coding element lists the old reals, its decoded rows need not be the previously chosen coding elements for those reals, and their complete types need not agree. Coherence in Corollary 21 fixes one representative for each real label; it does not identify every other element having that trace with the chosen representative. No argument transferring Schweber's diagonal step to these coherent families has been established.

## 24. An obstruction to a single Borel family of type readers

The following excludes a specific proposed positive construction. Its input is our existing theorem that no Borel quotient presentation of a PA model has full standard system. It does not exclude arbitrary families in Corollary 21.

**Proposition 24.** Let W be a transitive ZFC ground, let V be an outer model with the same natural numbers, and let S be a family of V-reals containing every W-real. There is no sequence of Borel maps with a combined real code in W which, on every ordered finite tuple of distinct members of S, assigns a complete type over true arithmetic, agrees under coordinate restrictions and permutations, and prescribes the standard digits of each labelled coordinate to be that real.

Consequently, for the finite-coordinate random candidate, a coherent family from Corollary 21 cannot be read in this way by a combined Borel code belonging to S_fin.

**Proof.** Suppose there were such maps p_n, and work inside W. Borel evaluation is absolute between W and V on W-reals. Since every W-real belongs to S, the restrictions of these maps to the reals of W satisfy all the stated consistency, coherence, and digit requirements in W.

Use the recursive definitional expansion of arithmetic by its least-witness Skolem functions. Let D be the set of formal closed Skolem terms with finitely many real labels as arguments. A representative can be written as a term index together with its finite list of distinct labels in lexicographic order. Thus D is a countable disjoint union of Borel subsets of finite powers of Cantor space and is a standard Borel space.

For two representatives, merge their label lists and use the corresponding p_n to decide equality of their terms. Use the same procedure to decide the graphs of addition and multiplication and the order relation. These are Borel relations. Coherence and consistency of the types show that the equality relation is an equivalence relation and that all the other relations respect it: each check takes place in one complete type on the finite union of the labels involved.

The quotient is a model of true arithmetic. More explicitly, every finite collection of the prescribed types is consistent, because it is contained in the type on the union of its labels. Compactness gives a realizing model, and its Skolem hull of the labelled generators is exactly the term quotient just defined. The generator labelled A codes A. Hence this Borel quotient presentation has every W-real in its standard system. All standard traces of its elements are W-reals, so its standard system is full in W. This contradicts the Borel obstruction theorem, applied inside W.

For the final assertion, any proposed combined code z in S_fin belongs to some finite-coordinate ground extension W_F. Apply the first part with W_F in place of W, since every real of W_F belongs to S_fin. QED.

The proof above uses the combined code, which need not belong to S_fin merely because each individual code does. Section 34 below removes this limitation: eight arities suffice, so a finite join of reader codes gives the obstruction. Pointwise coherence remains essential. Maps which are coherent only for almost every tuple of independent inputs do not satisfy the proposition. The result also does not cover readers using additional randomness attached to pairs or larger finite sets of labels.

Reference for the Borel obstruction used here: `output/pdf/Elliot_full_standard_systems_revised_v3.tex`, theorem `thm:borel-finite-fragment`, which allows Borel quotient presentations and already excludes a fixed finite fragment of I-Delta-zero with full binary standard system.

## 25. Status of the sampling approach after these checks

The ultrafilter-limit literature gives no counterexample through failure of a single amenable ultrafilter; Proposition 23 shows why that condition is too strong to be necessary. Proposition 24 excludes a positive construction by a pointwise coherent Borel family whose combined code lies in a finite factor.

There remain coherence and coverage requirements in a random sampling construction. The types must agree for every finite collection of labels used in the model. The resulting model must also code all the reals in every finite factor. Lemma 25 below simplifies the coverage requirement: coding all ground reals and all original coordinate reals is enough. Separate requirements for their ground-coded Borel images are unnecessary. Auxiliary coordinates used in sampling must still be covered if they are among the coordinates defining the proposed Scott set.

Petrov's *General removal lemma*, Theorem 1, https://arxiv.org/pdf/1309.3795, does not close this gap. It treats fixed-arity maps and permits a measurable alteration on a null set. Its proof does not supply a Borel alteration, or measurability of restrictions to prescribed null graphs such as x mapped to (x,x+a). Those restrictions occur in the periodic-translation argument in the arithmetic obstruction. No stronger removal or sampling theorem is being assumed here.

This pass adds Lemma 22, Proposition 23, and Proposition 24. It rules out two tempting shortcuts but does not establish either realization or nonrealization of S_fin. The full Scott counterexample goal remains active. The manuscripts are unchanged.

## 26. The ground reals and coordinate reals already generate the candidate

The preceding turn made progress by checking the ultrafilter-limit and Borel-uniformity routes. The present pass removes an unnecessary coverage requirement from the sampling problem.

**Lemma 25, continuous reading.** For every finite F contained in lambda,

\[
 \mathcal P(\omega)^{W_F}
 =\{A:(\exists w\in\mathcal P(\omega)^W)\,
              A\leq_T w\oplus\bigoplus_{\alpha\in F}r_\alpha\}.
\]

Consequently S_fin is exactly the Turing ideal generated by the ground reals and the individual coordinate reals.

**Proof.** The right-to-left inclusion follows because W_F contains the oracles and computes Turing computations correctly. For the other direction, let A in W_F have a ground Borel reading A = f(r_F), where r_F is the finite tuple of coordinate reals, viewed as one Cantor-space real by interleaving.

In W, Lusin's theorem supplies compact sets K_m on which f is continuous, with measure greater than 1-2^(-m-1). Their union is conull. The random tuple r_F therefore belongs to some K_m.

There is a total continuous ground map g extending f restricted to that K_m. To see this directly, for each output bit the two inverse images in K_m are disjoint compact sets. Separate them by a clopen subset of the ambient Cantor space, and let that clopen set decide the corresponding bit of g. A real w in W coding these countably many clopen sets makes g(x) computable from w joined with x. Thus A = g(r_F) is Turing reducible to w joined with r_F. The empty F case is immediate. QED.

This uses ordinary continuous reading of random names. A primary reference for that fact is Farah and Shelah, *Trivial automorphisms*, arXiv:1112.3571v1, Lemma 3.2, which gives the random-forcing case from Lusin's theorem: https://arxiv.org/pdf/1112.3571v1 . The proof above includes the additional Turing-ideal conclusion used here.

**Corollary 26.** In Corollary 21, it is enough to index the coherent types by finite subsets of

\[
 \Gamma=\mathcal P(\omega)^W\ \cup\ \{r_\alpha:\alpha<\lambda\}.
\]

Each type code must still belong to S_fin, and all the coherence and prescribed-digit conditions remain unchanged.

**Proof.** Necessity follows by restricting a family from Corollary 21. Conversely, use compactness and the Skolem hull as in that corollary. Every term trace is computable from the type code of its finite generator tuple and hence belongs to S_fin. The resulting standard system contains Gamma and is a Turing ideal. Lemma 25 therefore supplies the reverse inclusion S_fin contained in that standard system. QED.

In particular, once all ground reals and all original coordinates are coded, ground Borel functions of finite coordinate tuples need no additional generators or type requirements. This corrects the more demanding formulation in Section 25. It does not dispose of auxiliary randomness: a coordinate used only to sample types need not itself be coded merely because its effects occur in those types.

## 27. Amalgamating ultrafilters from jointly random factors

There is a positive amalgamation result for a sufficient-condition approach to realization. It is not a necessary property of arbitrary PA realizers, in view of Proposition 23.

Recall that a P-point U on omega has a pseudointersection in U for every countable family of its members. It is rapid if the increasing enumerations of its members dominate every ground function omega to omega. A rapid P-point has the following thinning property:

\[
 t_n\geq0,\quad\lim_U t_n=0
 \quad\Longrightarrow\quad
 (\exists u\in U)\ \sum_{n\in u}t_n<\infty.          \tag{ST}
\]

Indeed, first use the P-point property to find u_0 in U along which t_n tends ordinarily to zero. Choose g(k) such that n in u_0 and n at least g(k) imply t_n < 2^(-k). Rapidity gives v in U whose increasing enumeration eventually dominates g. The increasing enumeration of u = u_0 intersect v is at least that of v, so the required sum converges.

The CH ground admits such a U. For example, the usual omega-one recursion builds a descending-mod-finite tower deciding all subsets of omega and making each function omega to omega constant or injective on a tower member. At countable limits take an infinite pseudointersection. The generated ultrafilter is selective, hence is a rapid P-point. This existence assumption is available under our ground GCH.

**Proposition 27.** Suppose U is a ground rapid P-point, r_1,...,r_k are jointly random over W, and U_j belongs to W[r_j] and is a nonprincipal ultrafilter on that model's subsets of omega extending U. Then the union of the U_j has the finite intersection property modulo finite sets. In particular, it extends to a nonprincipal ultrafilter in the joint extension.

**Proof.** Work first in W. For a name a for a subset of omega in a random extension, let A_n be the Borel event that n belongs to a. On the ground probability space define

\[
 \nu_a(E)=\lim_U\mu(E\cap A_n).
\]

This is a finitely additive measure dominated by mu. Domination makes it continuous at the empty set for decreasing sequences, so it is countably additive. Let f_a, with 0 at most f_a at most 1, be a ground Borel representative of its Radon--Nikodym derivative.

Put E_a = {x:f_a(x)=0}. Since lim_U mu(E_a intersect A_n)=0, (ST) gives u in U with the sum of these measures over n in u finite. Borel--Cantelli then shows that for almost every x in E_a, the evaluated set a(x) meets u only finitely. The exceptional null set has a code in W. Consequently, at any ground-random x,

\[
 a(x)\text{ meets every member of }U\text{ infinitely}
 \quad\Longrightarrow\quad f_a(x)>0.                \tag{+}
\]

Now take a_j in U_j, with respective names and events A^j_n on the j-th probability space. Define a measure on the product space by

\[
 \rho(E)=\lim_U\mu^k\left(E\cap\prod_{j=1}^k A^j_n\right).
\]

Again rho is countably additive by domination. On a measurable rectangle E_1 times ... times E_k, the ultrafilter limit commutes with the finite product of bounded real sequences. Hence rho agrees there with the product of the nu_{a_j}. Uniqueness of finite product measures gives

\[
 d\rho(x_1,...,x_k)=\prod_{j=1}^k f_{a_j}(x_j)\,d\mu^k.
\]

Let C be the Borel set of tuples for which the intersection of the a_j(x_j) is finite. On C, the indicators of the product events indexed by n tend ordinarily to zero. Dominated convergence gives rho(C)=0. Therefore

\[
 C\cap\{(x_1,...,x_k):f_{a_j}(x_j)>0\text{ for every }j\}
\]

is a ground-coded product-null set. The jointly random tuple avoids it. Each a_j belongs to an ultrafilter extending U, so it meets every old U-member infinitely; (+) applies to each coordinate. Their intersection must therefore be infinite.

For an arbitrary finite collection from the union of the U_j, first intersect the sets belonging to each one U_j. The result just proved applies. Extending the resulting proper filter uses ordinary choice in the joint ZFC extension. QED.

The proof applies also to disjoint finite blocks of original random coordinates, by treating each block as one probability space. It requires joint randomness of the blocks, not just pairwise randomness.

**Provenance and an iteration obstruction.** The measures nu_a and their densities in this proof are the Solovay-measure construction. Borodulin-Nadzieja and Sobota, *There is a P-measure in the random model*, Sections 4.3 and 5.1, give this construction and identify (ST) with semi-selectivity, equivalently being a rapid P-point. The finite-product comparison above is our application of that construction. Their Corollary 5.7 also proves that no P-point in a random extension extends a ground semi-selective ultrafilter. Thus the U_alpha in Corollary 28 below are not P-points, and cannot serve as new bases for another application of Proposition 27. Source: https://arxiv.org/pdf/2204.11694 .

## 28. Simultaneous control on all one-coordinate factors

**Corollary 28.** In the full joint random extension, there is a nonprincipal ultrafilter U^* such that for every original coordinate alpha,

\[
 U^*\cap\mathcal P(\omega)^{W[r_\alpha]}
 \text{ belongs to }W[r_\alpha].
\]

Consequently, if S_1 is the union of the real sets of the one-coordinate factors, then delta_{U^*}(S_1)=S_1.

**Proof.** Fix a rapid P-point U in W. For each alpha choose in W[r_alpha] an ultrafilter U_alpha extending U. Such an extension exists because the old filter remains proper. Every finite list of distinct original coordinates is jointly random, so Proposition 27 shows that the union of all U_alpha has the finite intersection property modulo finite. Extend it to U^* in V.

The restriction of U^* to the alpha-th factor is exactly U_alpha: that ultrafilter already decides every subset of omega in the factor. For an array belonging to that factor, its U^*-limit is therefore computed there using U_alpha, and belongs to the same factor. Constant arrays give the reverse inclusion for delta. QED.

This is not yet Lemma 22's hypothesis for S_fin. The family S_1 need not be closed under joins of reals from different factors. A mixed array in W[r_alpha,r_beta] can have an ultrafilter limit not controlled by either one-coordinate restriction.

One can express the same limitation using ultrapowers. The restricted ultrapower using all functions whose graphs belong to S_fin is an elementary extension of the standard natural numbers, and its standard system is exactly delta_{U^*}(S_fin). For the reverse inclusion in this equality, turn any S_fin-coded array A into the function whose value at i is the finite binary code of the i-th row restricted to its first i bits. Its trace is the U^*-limit of A. Thus the unresolved question for this sufficient-condition approach is exactly whether U^* can be chosen with delta_{U^*}(S_fin)=S_fin.

## 29. Pairwise amalgamation does not give all finite compatibility

There is a direct example showing why Proposition 27 cannot use only pairwise randomness.

**Example 29.** Let r,s be jointly random over W and let t=r xor s. Each of the pairs (r,s), (r,t), and (s,t) is jointly random, because the corresponding coordinate transformations preserve product Haar measure.

Fix a rapid P-point U in W. The random subset r meets every old infinite subset of omega infinitely, and the same holds for s and t. Hence choose ultrafilters

\[
 U_r\in W[r],\quad U_s\in W[s],\quad U_t\in W[t]
\]

extending U and containing r, s, and t respectively. Proposition 27 amalgamates every pair of these ultrafilters. The union of all three is improper, since r intersect s intersect t is empty.

These are three correlated intermediate factors inside a two-coordinate extension, not three independent original coordinates. The example does not rule out a coherent choice: a common extension of U_r and U_s would simply have to exclude t. It rules out inferring global compatibility from pairwise amalgamation alone.

### Status after this pass

Lemma 25 and Corollary 26 simplify the actual realization criterion: ground reals and original coordinate reals suffice as generators. Proposition 27 and Corollary 28 give simultaneous ultrafilter control on all one-coordinate factors, and Example 29 locates a limitation of pairwise amalgamation. Control of mixed arrays remains unproved. No Scott Problem counterexample or realization of S_fin has been obtained. The goal remains active and the manuscripts are unchanged.

## 30. The canonical measure is local, but already nonseparable in one factor

The Solovay-measure construction used above gives an actual coherent system of finitely additive probabilities on the finite factors. It does not provide coherent zero-one decisions.

**Proposition 30.** Fix a nonprincipal ultrafilter U in W. There is a finitely additive probability m on S_fin, vanishing on finite subsets of omega and extending the ground zero-one measure of U, such that its restriction m_F to the subsets of omega in W_F belongs to W_F. These restrictions agree under inclusion of finite factors.

For every nonempty finite F, the pseudometric d(A,B)=m_F(A symmetric-difference B) is nonseparable. Under ground CH its metric quotient has density aleph-one. On S_fin the corresponding metric quotient has density lambda.

**Proof.** Use the Solovay measure on all subsets of omega in V, as constructed in Borodulin-Nadzieja--Sobota, Proposition 4.13, and restrict it to S_fin. We check its locality. If a name for A uses only F, its membership events A_n are pulled back from the F-coordinate probability space. On a rectangle E_F times E_outside, the measure

\[
 \lim_U\mu\bigl((E_F\mathbin\times E_{outside})\cap A_n\bigr)
\]

is mu(E_outside) times the corresponding measure on E_F. Its Radon--Nikodym density is therefore the pullback of the F-coordinate density. Evaluating at the generic tuple gives exactly the Solovay measure constructed in W_F. This proves locality and agreement of the restrictions. The finite-additivity, vanishing on finite sets, and extension of U are the properties of that construction.

For nonseparability, use one original random real r in W_F. Fix in W an injection e from the finite binary strings into omega. For every z in the ground Cantor space put

\[
 A_z=\{n:r(e(z\mathord\upharpoonright n))=1\}.
\]

For finitely many distinct ground z_1,...,z_k and any prescribed bit pattern, the corresponding membership events at index n use distinct bits of r for all sufficiently large n. Those bit positions also eventually avoid any fixed finite set of input bits. Consequently, for every ground Borel E in the random probability space, cylinder approximation gives

\[
 \mu\left(E\cap
    \bigcap_{j=1}^k\{r:r(e(z_j\mathord\upharpoonright n))=\epsilon_j\}
      \right)\longrightarrow 2^{-k}\mu(E).
\]

The ordinary limit is also the U-limit. The associated density is the constant 2^{-k}, so m_F assigns that value to every such Boolean combination of the A_z. In particular d(A_z,A_w)=1/2 when z and w are distinct. The ground continuum remains uncountable after random forcing, giving nonseparability. Under CH the family has size aleph-one, while the whole domain of m_F has size aleph-one, proving the exact density assertion.

Finally, the original coordinate subsets r_alpha themselves have m(r_alpha symmetric-difference r_beta)=1/2 for distinct alpha and beta, by the same finite-cylinder calculation. This supplies lambda separated points. The upper bound is |S_fin|=lambda. QED.

Thus a locally coded probability assignment already exists. Sampling an ultrafilter with exactly this law on a full nontrivial finite factor cannot be done with only a separable random probability algebra: the Boolean-value map would embed its measure pseudometric quotient isometrically into a separable algebra. This statement concerns the specified law. It does not exclude other laws or an arbitrary trace-preserving ultrafilter.

The live problem is still the zero-one coherent family from Corollary 26, or a proof that no such family exists. The single-coordinate ultrafilter construction and the canonical probability assignment have not resolved the mixed-coordinate decisions.

## 31. A mixed array can have any limit while all one-coordinate restrictions stay fixed

The preceding user-requested status turn added no mathematics. This pass tests whether Corollary 28's one-coordinate restrictions might already control mixed arrays. They do not. The failure can be witnessed by one fixed array using only two original coordinates.

**Proposition 31.** Work in the joint random extension from Section 2. Fix a rapid P-point U in W and, for every alpha < lambda, a nonprincipal ultrafilter U_alpha in W[r_alpha] extending U. There is an array A contained in omega times omega, with A in W[r_0,r_1], such that for every z in the ambient Cantor space there is a nonprincipal ultrafilter U_z satisfying

\[
 U_z\cap\mathcal P(\omega)^{W[r_\alpha]}=U_\alpha
 \quad\hbox{for all }\alpha<\lambda,
 \qquad
 \{n:A_n\in U_z\}=z,
\]

where A_n = {i:(i,n) in A}. The array A is independent of z and of the choices of the U_alpha.

Thus even after all the one-coordinate ultrafilters are fixed, the limit of this particular two-coordinate array can be any real in the full extension, including a real outside S_fin.

**Proof.** Fix in W pairwise disjoint finite sets of bit positions B_{i,n}, for n at most i, each of size i+1. Use fixed enumerations of these sets. Put

\[
 A_n(i)=r_0\mathord\upharpoonright B_{i,n}
              \mathbin\cdot
              r_1\mathord\upharpoonright B_{i,n}\pmod 2
 \quad(n\leq i),
\]

and put A_n(i)=0 when n>i. Here the dot is the ordinary binary dot product of two vectors of length i+1. This defines one array computable from r_0 joined with r_1.

We first prove a uniform estimate in W. Let J be a finite set of column indices, let m=|J|, and fix a pattern eta in 2^J. For i at least max J, let P_i^eta be the event, on the product of the two Cantor probability spaces, that the indicated dot products have pattern eta. For any measurable E and F in the respective spaces,

\[
 \left|\mu^2((E\times F)\cap P_i^\eta)
       -2^{-m}\mu(E)\mu(F)\right|
 \leq 2^{-(i+1)/2}.                                      \tag{DP}
\]

The sets E and F may depend on i and on all bits in their respective coordinates. To verify the estimate, expand the indicator of the pattern in the 2^m binary characters. The constant character gives the main term. A nonconstant character indexed by nonempty T contained in J is

\[
 (-1)^{x\cdot y},\qquad
 x,y\in\mathbb F_2^d,\quad d=|T|(i+1),
\]

where x and y list the bits in the blocks indexed by T. Conditional expectations of 1_E and 1_F given these bits are functions u,v from F_2^d to [0,1]. For the matrix H with entries H_{x,y}=(-1)^{x dot y}, one has HH^t=2^d I. Cauchy--Schwarz therefore gives

\[
 \left|2^{-2d}\sum_{x,y}u(x)(-1)^{x\cdot y}v(y)\right|
 \leq 2^{-d/2}.
\]

Summing the nonconstant characters, with their coefficient 2^{-m}, proves (DP). The empty J case has no error and needs no estimate.

Now take a finite set K of original coordinates containing 0 and 1, and choose a_alpha in U_alpha for alpha in K. We may set a_alpha=omega for a coordinate on which no restriction was originally specified. Let D_i^alpha be ground Borel membership events for these names. As in Proposition 27, form the dominated measures

\[
 \nu_\alpha(E)=\lim_U\mu(E\cap D_i^\alpha),
 \qquad d\nu_\alpha=f_\alpha\,d\mu.
\]

Proposition 27's support argument gives f_alpha(r_alpha)>0, since a_alpha meets every ground U-member infinitely.

On the K-coordinate probability space put

\[
 H_i=P_i^\eta\cap\prod_{\alpha\in K}D_i^\alpha,
 \qquad
 \rho(E)=\lim_U\mu^K(E\cap H_i).
\]

Domination by the product probability makes rho countably additive. On a measurable rectangle, apply (DP) to its 0 and 1 coordinates, intersected with the respective D_i^alpha. Independence supplies the factors for the remaining coordinates. The error tends ordinarily to zero, and the ultrafilter limit commutes with the finite product of the other factors. Uniqueness on rectangles consequently gives

\[
 d\rho=2^{-m}\prod_{\alpha\in K}f_\alpha\,d\mu^K.       \tag{D}
\]

Let C be the ground Borel event that only finitely many H_i occur. On C, their indicators tend ordinarily to zero. Dominated convergence gives rho(C)=0. By (D), the part of C on which every f_alpha is positive is product-null and has a code in W. The actual jointly random tuple avoids it. Hence

\[
 \bigcap_{\alpha\in K}a_\alpha
 \ \cap\!
 \bigcap_{n\in J} A_n^{\eta(n)}
 \quad\hbox{is infinite},
\]

where A_n^1=A_n and A_n^0=omega minus A_n.

This holds for every finite pattern and every finite collection of members of the local ultrafilters. For any ambient real z, it follows that

\[
 \bigcup_{\alpha<\lambda}U_\alpha
 \ \cup\ \{A_n^{z(n)}:n<\omega\}
\]

has the finite intersection property modulo finite sets. Extend it to a nonprincipal ultrafilter U_z in the ambient ZFC model. Each U_alpha already decides every subset of omega in its factor, so the displayed restrictions of U_z are exact. The prescribed column decisions give the required limit. QED.

There is no claim that a particular U_z belongs to a finite factor, or that the choices of U_z can be made there uniformly in z. The statement concerns their existence in the ambient extension.

## 32. Rapidity survives, but does not settle the mixed-array question

**Lemma 32.** If an outer model is omega-omega-bounding over W and an ultrafilter V in that outer model extends a rapid ultrafilter U in W, then V is rapid there.

**Proof.** Given an outer function h:omega to omega, take a ground function g eventually dominating h. Rapidity in W supplies u in U whose increasing enumeration eventually dominates g. The same enumeration witnesses the requirement for V and h. Finite initial exceptions can be removed if the chosen definition requires domination at every index. QED.

Joint random forcing is omega-omega-bounding: for a name h:omega to omega, choose g in W so that the Boolean event h(n)>g(n) has measure at most 2^(-n-1). Borel--Cantelli says that only finitely many such events occur at the generic point. In particular every U_z in Proposition 31 is rapid, and every U_alpha is rapid in its one-coordinate extension. Together with the result cited after Proposition 27, those U_alpha are rapid ultrafilters that are not P-points.

The iteration obstruction in Section 27 is therefore specifically the loss of the P-point hypothesis. Rapidity alone has not disappeared. Proposition 31 shows that even rapidity, together with every specified one-coordinate restriction, does not automatically keep mixed-array limits in S_fin.

## 33. The same local restrictions permit the full ambient standard system

**Corollary 33.** Keep the local ultrafilters U_alpha fixed as in Proposition 31. There is a rapid nonprincipal ultrafilter V extending all of them such that

\[
 \delta_V(S_1)=S_1,
 \qquad
 \delta_V(S_{\rm fin})=\mathcal P(\omega)^{W[G]}.
\]

In particular, the restricted ultrapower using S_fin-coded functions can have the full ambient standard system even though every one-coordinate restriction of its ultrafilter belongs to that factor.

**Proof.** In W, partition the original coordinate indices into lambda disjoint pairs (alpha_xi,beta_xi), for xi<lambda. On each pair form the array A^xi from Proposition 31. These arrays are jointly independent modulo the filter generated by all the U_alpha, in the following precise sense: any finite collection of prescribed column bits, on any finite collection of the pair arrays, has infinite intersection with every finite intersection of members of the U_alpha.

To check this claim, work with the finite set of coordinates involved. At row i, apply (DP) separately on each pair having prescribed bits, including the one-coordinate membership events and a test rectangle. The pair coordinate spaces are independent, so the probability is the product of the resulting expressions. If q pairs are involved, the difference from the product of their main terms is at most q times 2^(-(i+1)/2), since all factors lie in [0,1]. After taking the ground U-limit, the dominated measure therefore has density

\[
 2^{-m}\prod_\alpha f_\alpha,
\]

where m is the total number of prescribed bits. This is positive at the generic tuple. The same finite-occurrence argument as in Proposition 31 proves the claim.

The ambient continuum is lambda by Proposition 1. In the ambient extension enumerate all its reals as (z_xi:xi<lambda). Add to the union of the U_alpha the requirement that column n of A^xi belong to the desired ultrafilter exactly when n belongs to z_xi. The preceding claim gives the finite intersection property modulo finite, so these requirements extend to a nonprincipal ultrafilter V. Its one-coordinate restrictions remain exactly the U_alpha, proving the first equality by Corollary 28. Each z_xi is the V-limit of the S_fin-coded array A^xi, proving the second. Lemma 32 gives rapidity.

For the ultrapower assertion directly, let f_xi(i) be the finite binary code of the i-th row of A^xi restricted to its first i columns. Its graph belongs to the two-coordinate extension for xi. The binary standard trace of [f_xi]_V is z_xi, since for any fixed n the relevant bits agree whenever i>n. Arithmetic closure of S_fin supplies Los's theorem for the restricted ultrapower, so this is an elementary extension of the standard natural numbers with full ambient standard system. QED.

The enumeration of ambient reals and the resulting V are chosen in the full extension. No enumeration by a member of S_fin is asserted or needed.

### Status after the mixed-array test

The new result makes the gap in the positive construction explicit. One array in W[r_0,r_1] can acquire an arbitrary ambient real as its ultrafilter limit while all one-coordinate restrictions remain fixed. A successful realization construction must make additional choices on mixed arrays; the existing restrictions do not make those choices for us.

Corollary 33 amplifies this: the same fixed one-coordinate restrictions permit an ultrapower with the full ambient standard system. Thus control on all one-coordinate factors can coexist with the largest possible failure of closure on their generated Turing ideal.

This is not a nonrealizability theorem. For example, Proposition 31 also permits every chosen limit z that belongs to S_fin. It neither rules out simultaneous good choices for all mixed arrays nor excludes a PA realization obtained by a different method. The full coherent-type criterion remains unresolved. The counterexample goal remains active, and the manuscripts are unchanged.

## 34. Eight arities already obstruct Borel choices of arithmetic types

The previous goal turn added results 31--33. The present pass returns to the necessary coherent-type criterion. The one-block category proof in the Elliot manuscript can be carried out using types on at most eight real labels. No Borel model on all formal terms, and no reader code joining every arity, is needed.

**Theorem 34.** There are no Borel maps p_k, for 1 at most k at most 8, on ordered k-tuples of distinct Cantor-space reals with the following properties:

1. Each output is a complete consistent arithmetic type of the labelled tuple, extending a fixed complete theory T containing PA.
2. The maps commute with permutations and restrictions to subtuples.
3. If a tuple has label x at a coordinate, its type contains Bit(c_x,n) exactly when x(n)=1, for every standard n.

Here consistency means that the type is realized in some model of T; no simultaneous realization of the entire family is assumed. The number eight is sufficient for this proof, not asserted to be optimal.

**Proof.** Use the conservative definitional expansion by the least-witness Skolem functions of arithmetic. For a finite set F of at most eight real labels, let p_F denote the corresponding type, with formal constants c_x for x in F. A statement about finitely many such terms is evaluated in the type on the union of its labels. Restriction coherence preserves the statement in every larger permitted type. Such evaluations are Borel: sort the finitely many distinct labels lexicographically, apply the appropriate p_k, and read the relevant formula. Coincident labels are identified before evaluation.

Fix the all-ones real e, and use the term H=c_e. Its prescribed digits make H nonstandard in every type containing e.

For two arithmetic elements a,b let B_{a,b}(m) assert equality of their m-th binary digits. Let Gap(a,b,d) say that the consecutive gaps between B_{a,b}-points below d are nondecreasing. Explicitly, with Next_{a,b}(u,v) saying that u<v are consecutive B_{a,b}-points, use

\[
 \forall u,v,r,s<d\,
 \bigl[(\operatorname{Next}_{a,b}(u,v)\wedge
        \operatorname{Next}_{a,b}(r,s)\wedge v\leq r)
       \longrightarrow v+r\leq s+u\bigr].             \tag{G}
\]

This is downward closed in d. PA defines a function h_G(a,b,H) which returns H if Gap(a,b,H) holds, and otherwise the predecessor of the least failure at or below H. Gap(a,b,0) always holds, so the predecessor exists. If Gap holds at every standard bound and H is nonstandard, h_G is nonstandard, is at most H, and is a good Gap bound.

We will use a category observation which needs only comparisons between two such formal terms. Suppose t(u) and t(v) together involve at most eight labels, their comparison is Borel, and each is a nonstandard good bound for a downward-closed predicate belonging to its own input. The relation

\[
 S(u,v)\quad\Longleftrightarrow\quad p\models t(u)\leq t(v)
\]

and its transpose cover the square of the input space. Indeed, both comparisons take place in the same complete consistent type. Thus S is nonmeager. Its Borel Baire property gives a nonempty basic rectangle on which it is comeager. Kuratowski--Ulam supplies a fixed u_0 whose section is comeager in a nonempty basic open set of inputs v. In the joint local type, downward closure then makes t(u_0) a good bound for those v. No linear order on the union of all the formal terms is assumed. Every use of order and downward closure is within one permitted type.

For j<omega set w_j=0 followed by j ones, and define the continuous map

\[
 \Phi(\eta)=w_0^{\eta(0)+1}w_1^{\eta(1)+1}
                 w_2^{\eta(2)+1}\cdots,
 \qquad \eta\in\omega^\omega.
\]

Its zero gaps are nondecreasing and unbounded. For every input u=(x,eta), the digits prescribed to c_x and c_{x xor Phi(eta)} therefore make Gap true at all standard bounds. Put

\[
 h_G(u)=h_G(c_x,c_{x\mathbin\oplus\Phi(\eta)},H).
\]

Comparing h_G(u) and h_G(v) uses e and at most four other labels, so p_1,...,p_5 suffice for the category observation. Obtain a fixed input u_0=(x_0,eta_0), the formal term M=h_G(u_0), and a nonempty basic rectangle U times R in Cantor space times Baire space such that

\[
 \operatorname{Gap}(c_x,c_{x\mathbin\oplus\Phi(\eta)},M)
 \quad\hbox{holds for comeager }(x,\eta)\in U\times R. \tag{CG}
\]

Choose a standard n at least 1 beyond the coordinates fixed by R. Refine R to fix every coordinate below n. Let a be the resulting concatenation of the stages before n, and put

\[
 z=a\,w_n^\omega,\qquad \ell=|a|,\qquad p=n+1.
\]

The word a and the integers ell,p are fixed standard parameters. Let Per(a_0,a_1,d) say that below d the exclusive-or of the digits of a_0,a_1 equals the internal eventually periodic word with prefix a and period w_n. This is a downward-closed arithmetic predicate. For every x, the prescribed digits of c_x and c_{x xor z} make Per true at every standard bound. The corresponding least-failure function h_P(c_x,c_{x xor z},H) is therefore nonstandard and at most H.

Apply the same comparison observation to these terms on U. It again uses at most five labels in each comparison. We obtain a fixed x_1, the formal term

\[
 K=h_P(c_{x_1},c_{x_1\mathbin\oplus z},H),
\]

and a nonempty basic cylinder U' contained in U such that

\[
 \operatorname{Per}(c_x,c_{x\mathbin\oplus z},K)
 \quad\hbox{holds for comeager }x\in U'.              \tag{CP}
\]

All the fixed terms H,M,K now use only the set E of labels

\[
 E=\{e,x_0,x_0\mathbin\oplus\Phi(\eta_0),
          x_1,x_1\mathbin\oplus z\},\qquad |E|\leq5.
\]

In p_E let N=floor(min(M,K)/2). This is a nonstandard term satisfying N>ell and N+2p<min(M,K). Define the finite-valued Borel map

\[
 g(y)=\langle\operatorname{Bit}(c_{y\mathbin\oplus z},N+j):j<2p\rangle.
\]

It uses at most six labels. Some fiber is comeager in a nonempty basic cylinder V contained in U'. Write C for that fiber restricted to V and d for the length of the prefix defining V.

Choose one sufficiently large standard value of eta(n), and restrict R to the corresponding nonempty cylinder R', so that Phi(eta) and z agree below d whenever eta lies in R'. Put delta_eta=Phi(eta) xor z. Since this vanishes below d, the map

\[
 (x,\eta)\longmapsto(x\mathbin\oplus\delta_\eta,\eta)
\]

is a homeomorphism of V times R'. Thus for comeager (x,eta) in this rectangle, both x and x xor delta_eta lie in C. The definition of g gives equality of the two bit vectors

\[
 \langle\operatorname{Bit}(c_{x\mathbin\oplus z},N+j):j<2p\rangle
 =
 \langle\operatorname{Bit}(c_{x\mathbin\oplus\Phi(\eta)},N+j):j<2p\rangle.
                                                               \tag{BV}
\]

Choose (x,eta) also satisfying (CG) and (CP). All these statements now belong, by restriction coherence, to the one type on

\[
 E\cup\{x,x\mathbin\oplus z,x\mathbin\oplus\Phi(\eta)\},
\]

which has at most eight labels. Realize this type in a model of T. By (CP) and (BV), the agreement set of c_x and c_{x xor Phi(eta)} on [N,N+2p) has exactly two zeros of the periodic xor pattern, at distance p, and no agreement point between them. The offsets from N are standard because p is standard. These are therefore consecutive agreement points in the model.

The standard agreement set is the zero set of Phi(eta). It has an earlier consecutive gap of length n+2=p+1 at stage n+1. Its endpoints are standard, hence below N. Both this earlier pair and the later pair lie below M. They violate (G), contradicting (CG) in the same realized type. QED.

The proof is the one-block category argument from `output/pdf/Elliot_full_standard_systems_revised_v3.tex`, section `sec:borel-finite-fragment`, with comparisons interpreted in local types. Unlike the presentation theorem there, this argument already has Borel access to all arithmetic formula evaluations. It therefore needs no nonstandard truth-table certificate or uniformization of binary-code representatives.

For audit, the largest label sets used are:

| Step | Number of labels |
| --- | ---: |
| Compare two Gap-bound terms | at most 5 |
| Compare two periodic-bound terms | at most 5 |
| Collect all fixed bound parameters | at most 5 |
| Evaluate the finite bit vector g(y) | at most 6 |
| Realize all conclusions for the final contradiction | at most 8 |

The auxiliary input eta is never itself an arithmetic label. Its image Phi(eta) is used to choose another real label, not as an additional coded parameter in the arithmetic type.

## 35. Separately finite-factor Borel readers are now excluded

**Corollary 35.** In the joint random extension, there are no Borel maps p_1,...,p_8 whose individual Borel codes belong to S_fin and whose restrictions to tuples from S_fin have the consistency, pointwise coherence, and prescribed-digit properties of Theorem 34.

**Proof.** Take the finite union F of coordinate supports for the eight Borel codes. All codes belong to W_F, and every real of W_F belongs to S_fin. Evaluate the maps there. Borel evaluation, syntactic consistency, completeness, and the asserted restrictions are absolute between W_F and the full extension. Thus W_F sees eight Borel maps on its full Cantor space satisfying Theorem 34, a contradiction. A code for the common theory is also in W_F, since it is recovered from any one output type. QED.

This strengthens Proposition 24. A proposed pointwise Borel construction cannot evade it by putting the code for each arity in a different finite factor and allowing their countable join to leave S_fin. The first eight codes already lie in a common finite factor.

The limitation is still specific. A PA realizer supplies individual type codes in S_fin, but does not automatically supply Borel maps on the real labels whose codes belong to S_fin. Readers coherent only almost everywhere on independent tuples are also not covered. The category proof evaluates prescribed correlated tuples, such as (x,x xor Phi(eta)), and needs pointwise coherence there. Additional randomness attached to pairs or larger sets of labels is not part of Theorem 34's input.

### Status after the bounded-arity obstruction

The new result closes the countable-combined-code loophole in the Borel-reader route. It does not prove that an arbitrary coherent family from Corollary 26 has such readers, and therefore does not yet exclude a PA realization of S_fin. The next missing implication is a regularity or uniformization consequence of an arbitrary realizing model, or a different obstruction that does not require one. The counterexample goal remains active, and the manuscripts are unchanged.

## 36. One- and two-label Borel choices do exist

**Proposition 36.** For every complete consistent T containing PA there are Borel maps p_1,p_2 satisfying the requirements of Theorem 34 through arity two on the full Cantor space. They can be chosen so that

\[
 p_1(A)\leq_T(A\oplus T)',\qquad
 p_2(A,B)\leq_T(A\oplus B\oplus T)''
 \quad(A\ne B).
\]

Their Borel codes can be constructed from T by a fixed procedure. Consequently, for an arithmetically closed Scott set S containing T, their output types on S-labelled tuples belong to S.

**Proof.** For A, take T together with the prescribed standard digits of one constant c_A. Every finite subset is satisfiable, since any finite binary pattern is realized by a standard integer in every model of T. The set of complete consistent extensions is a nonempty effectively closed subset of Cantor space relative to A joined with T. Its lexicographically least member is computable from (A joined with T)', by deciding which finite strings have arbitrarily long extensions in the corresponding finitely branching tree. Use that member as p_1(A).

For distinct A,B, order the labels lexicographically and take the two corresponding complete one-variable types in separate variables. Their union is consistent with T. Indeed, any finite conjunction from either type has an existential closure belonging to T, by completeness of T; both existential assertions can be satisfied together with separate witnesses. Take the lexicographically least complete extension of this union, and permute variables back to the original input order. This defines p_2, preserves both one-variable restrictions, and commutes with exchanging the labels. The second jump bound follows from the first and the same effectively closed path construction. Both procedures are Borel. QED.

For any fixed T, Theorem 34 puts the least arity at which pointwise Borel choices must fail between three and eight. Theorem 37 below improves the upper bound to six. No exact threshold is claimed. In our setting the positive construction through arity two has ground Borel codes and all its values on S_fin belong to S_fin. The individual one- and two-label types do exist.

This also isolates the remaining distinction from Scott's problem. The obstruction is finite in the number of real labels, but still global in its Borel requirement. An arbitrary realizing model need not give Borel maps assigning those types.

## 37. Universal measurability is already impossible through arity six

The previous goal turn established the bounded-arity Borel obstruction. This pass tests the regularity needed on correlated tuples and improves the arity bound. Arbitrarily large finite samples do not require arbitrarily many labels in one type: a finite minimum can be represented by one of the terms being compared. No common nonstandard parameter is needed, since almost every real label already forces its coding element to be nonstandard.

**Theorem 37.** There are no universally measurable maps p_1,...,p_6 having the complete-type, pointwise coherence, and prescribed-digit properties of Theorem 34 through arity six.

A map to Cantor space is universally measurable here if the inverse image of every Borel set is measurable for the completion of every Borel probability on its standard Borel domain. This property is preserved by composition with Borel maps. In particular it gives measurability on the parameter sections and correlated-input distributions used below. Measurability for the ordinary product probability alone would not give this.

**Proof.** Suppose p_1,...,p_6 form such a pointwise coherent family. Use the Skolem expansion and notation from Theorem 34.

Let D be the space of formal Skolem terms using at most two real labels. A representative consists of a term index and its finitely many labels. It lies in a countable disjoint union of standard Borel spaces. Evaluate comparisons between two representatives in the type on their combined labels. This uses at most four labels. Comparisons are total, and transitivity holds because any three representatives together use at most six labels. We therefore have an actual linear quasiorder on D, even though the union of all these formal terms has not been made into a model of arithmetic. Parameter-free terms are evaluated using T.

Let L be the representatives t for which the local type says n<t for every standard n. This is a universally measurable subspace of D. It is nonempty: c_x belongs to L whenever x has infinitely many ones. Replacing t by floor(t/2) gives a strictly smaller member of L with the same labels. The minimum of finitely many members can be represented by one of them. Thus neither operation enlarges the permitted label set.

All comparisons, fixed-term bit evaluations, and their pullbacks under the Borel substitutions used below are universally measurable. We use ordinary completed product probabilities on Cantor space. Fubini applies to these pullbacks. Integrating a universally measurable relation in one variable gives a universally measurable function of the other variable: for any Borel probability on that variable, apply completed-product Fubini, and note that all sections are measurable by universal measurability. This also makes the cut-membership events below measurable.

**A common bound in probability.** Suppose a Borel map x -> h(x) into the space of representatives gives a member of L and a good bound for a downward-closed arithmetic predicate P_x on a conull set of inputs. Suppose also that comparison and downward closure can be checked in the joint local types. Sample k+1 independent inputs. The k+1 events saying that a specified h-value is the unique strict minimum are disjoint and have equal probability. Each therefore has probability at most 1/(k+1). Fubini gives fixed good inputs x_0,...,x_{k-1} for which

\[
 \mu\{x:h(x)<\min_{i<k}h(x_i)\}\leq\frac1{k+1}.
\]

Choose one representative a=h(x_i) attaining that finite minimum and put b=floor(a/2). Then b lies in L and P_x(b) holds with probability at least 1-1/(k+1). Only a single chosen h(x_i) supplies the labels of b. The probability calculation uses many pairwise comparisons, but each comparison is an evaluation of a type on at most four labels; their simultaneous interpretation uses the already established quasiorder on D, not a type on all sampled labels.

For an eventually periodic real t, let t^infty(m) be its arithmetically defined internal version. The digits prescribed to c_x,c_{x xor t} imply the equality

\[
 \operatorname{Bit}(c_{x\mathbin\oplus t},m)
 =\operatorname{Bit}(c_x,m)\mathbin\oplus t^\infty(m)
\]

at every standard m. For almost every x, both x and x xor t have infinitely many ones, so both code elements are nonstandard. Search for the least failing bit position below min(c_x,c_{x xor t}); if none exists, return that minimum. This defines a good bound h_t(x), which is nonstandard on this conull set. Its representative is a fixed Skolem term in x,x xor t, so the map into the space of representatives is Borel. The common-bound argument shows that, for every epsilon>0, there is b in L such that the displayed equality holds for every m<b with probability greater than 1-epsilon. We call this periodic overspill. Downward closure here is checked in the type on the labels of h_t(x) and b, at most four in all.

**A countable coinitial family of bounds.** Put

\[
 a_n=0\,1^n\,0^\omega,\qquad a_\infty=0\,1^\omega.
\]

Let u_n(x) be the least m>n+1 where the digits of c_x and c_{x xor a_n} differ, or c_x+c_{x xor a_n}+1 if there is no such m. This is a total definable Skolem function. On the conull set C_infty of reals with infinitely many ones, every u_n(x) is a member of L, represented using x,x xor a_n. If a difference exists, its least position must be nonstandard; if none exists, the chosen default is nonstandard. Also, the default is at least the search bound used in periodic overspill. For 0<p<1 define

\[
 I_{n,p}=\{b\in L:\mu\{x:u_n(x)<b\}>p\}.
\]

These are final segments of the quasiorder. Each is proper: periodic overspill for a_n gives b in L with mu(u_n<b) less than p.

For every 0<p<1 their union over n is all of L. To prove this, suppose b_0 misses the union. Apply periodic overspill to a_infty with error delta<(1-p)/3, obtaining b_1 in L. Let b be half a representative attaining min(b_0,b_1). Then b is nonstandard and b+1 lies below both b_0 and b_1. With probability greater than 1-delta, the digits of c_x and c_{x xor a_infty} at b differ. This inference is made in a type containing the labels of b_1, b, x, and x xor a_infty, at most six labels.

The function x -> Bit(c_x,b) is Lebesgue measurable. Translation continuity in measure, since a_n xor a_infty tends to zero, implies that for all sufficiently large n the digits of c_{x xor a_n} and c_{x xor a_infty} at b agree with probability greater than 1-delta. Hence mu(u_n<b+1)>1-2delta>p, contradicting the choice of b_0 and the final-segment property.

Write J_k for the union of I_{n,1/2} with n<=k. This finite union of proper final segments is proper. Choose m_k outside it by taking a representative attaining the minimum of finitely many witnesses. Let p_k=1-2^(-k-3), and choose i_k with m_k in I_{i_k,p_k}. Necessarily i_k>k. With probability greater than p_k one has u_{i_k}(x)<m_k, and hence u_{i_k}(x) outside J_k. Borel--Cantelli implies that for almost every x this holds for all sufficiently large k. Since the J_k cover L, that sequence is eventually below every member of L.

Fix one such x_* in C_infty and thin to a strictly decreasing coinitial sequence N_0,N_1,... in L. Each N_j is still represented using at most two labels. The sequence is coinitial in the genuine quasiorder just constructed; no common realization of all its representatives is asserted.

**The block construction.** Set w_n=0 followed by n ones, p_n=n+1, L_n=2p_n, and epsilon_n=2^(-n-5). Starting with the empty finite word s_0, proceed as follows. Put z_n=s_n w_n^omega. Periodic overspill gives a bound H_n in L with error epsilon_n. Choose successively larger indices r_n, with r_n>=n, such that

\[
 M_n=N_{r_n},\qquad M_n+L_n<H_n.
\]

This follows from coinitiality by first going below half H_n. The finite-valued measurable function

\[
 G_n(x)=\langle\operatorname{Bit}(c_x,M_n+j):j<L_n\rangle
\]

has a finite-cylinder approximation f_n, depending on the first ell_n bits and disagreeing with G_n on a set of measure less than epsilon_n. Choose q_n>=1 with |s_n|+q_n p_n>=ell_n, and put

\[
 s_{n+1}=s_n w_n^{q_n},\qquad s_\omega=\bigcup_n s_n.
\]

Then s_omega and z_n agree below ell_n. Translation invariance and the two cylinder-approximation errors show that G_n(x xor s_omega)=G_n(x xor z_n) outside a set of measure at most 2epsilon_n. Periodic overspill supplies the third error. Outside a set of measure at most 3epsilon_n, the type on the relevant labels therefore gives

\[
 \operatorname{Bit}(c_{x\mathbin\oplus s_\omega},M_n+j)
 =\operatorname{Bit}(c_x,M_n+j)
       \mathbin\oplus z_n^\infty(M_n+j)
 \quad(j<L_n).                                          \tag{MB}
\]

Here it matters to make two local inferences rather than combine all labels at once. First use the type on the labels of H_n, M_n, x, and x xor z_n, at most six, to transfer the periodic identity from H_n to the block beginning at M_n. Restrict this conclusion to the labels of M_n,x,x xor z_n. Then add x xor s_omega and the cylinder-approximation equality. This second inference uses at most five labels. The conclusion (MB) itself uses only the labels of M_n and x,x xor s_omega, at most four.

Choose x for which (MB) holds for all sufficiently large n, using Borel--Cantelli, and such that x and x xor s_omega both have infinitely many ones. The standard agreement set of c_x and c_{x xor s_omega} is the zero set of s_omega, whose gaps are nondecreasing and unbounded. Search for the least failing Gap bound at or below min(c_x,c_{x xor s_omega}); return its predecessor, or that minimum if there is no failure. This gives a nonstandard good bound d in L, using just x,x xor s_omega.

Coinitiality supplies N_k<floor(d/2). For all sufficiently large successful n, M_n<=N_k and M_n+L_n<d. These are comparisons in the quasiorder and hence are true in the local type on the labels of M_n and d. By (MB), the agreement set has two consecutive points at distance n+1 in this block. It also has an earlier standard consecutive gap of length n+2, supplied by the next stage of s_omega. All these facts, and Gap(c_x,c_{x xor s_omega},d), belong to the same type on at most four labels. Realizing that type contradicts Gap. QED.

The underlying measure argument is the one in `output/pdf/Elliot_full_standard_systems_revised_v3.tex`, section `sec:measure-master`. The new steps are to organize terms using at most two labels into a genuine quasiorder using types through arity six, retain a representative attaining each finite minimum, and restrict intermediate conclusions before adding further labels. There is no fixed nonstandard label shared by all terms.

The two largest label sets are the union of three two-label terms when proving transitivity, and the union of two two-label bounds with a pair of coding elements when transferring a periodic comparison. Both have size at most six.

## 38. What a measurable repair would still have to lose

**Corollary 38.** Suppose a pointwise coherent family through arity six has the consistency and digit properties above, and its maps are measurable for the ordinary completed product probabilities. Then at least one map fails to be measurable for some Borel probability singular to the ordinary product probability on its tuple space.

**Proof.** Theorem 37 says that some map is not universally measurable. Choose a Borel probability witnessing this. Its absolutely continuous part cannot witness failure, because the map is measurable for the completed ordinary product measure. Its singular part therefore does, after normalization. QED.

This is the relevant limitation of a removal argument. Petrov's *General removal lemma*, Theorem 1, supplies a measurable repair on the original product space, with the exceptional values chosen by compactness. It does not assert universal measurability or regularity on prescribed null graphs. Its proof fixes the original function on a conull differentiation set and chooses values on the complement. Source: https://arxiv.org/pdf/1309.3795 .

Corollary 38 is conditional on obtaining a repair with all the required digit and coherence properties. No application of Petrov's theorem producing that complete repair is claimed here. If one obtains such a product-measurable repair, Theorem 37 shows that the missing regularity on some singular input distribution is unavoidable.

### Status after the universal-measurability test

This pass strengthens the obstruction from Borel to universally measurable maps and improves the sufficient arity from eight to six. In particular, the separately finite-factor Borel-reader conclusion of Corollary 35 now needs only the first six reader codes, by the same finite-union-of-supports proof. Combined with Proposition 36, the least impossible arity for pointwise Borel choices lies between three and six.

The result also shows why an ordinary measurable null-set repair would not complete the argument. We still have no implication from an arbitrary PA realizer of S_fin to universally measurable type maps, and no proof that an almost-everywhere coherent Borel family can be repaired with that regularity. The ZFC counterexample remains unproved. The goal is active and the manuscripts are unchanged.

## 39. Finite support alone cannot supply the missing regularity

The preceding user-requested status report added no mathematical evidence. This pass tests whether the proposed regularity implication can follow just from the properties already used in the finite-coordinate construction.

**Proposition 39.** Work over a ground W satisfying ZFC+GCH, and add omega-one jointly random reals. In that extension let

\[
 S_{\mathrm{fin}}^{\omega_1}
 =\bigcup_{F\in[\omega_1]^{<\omega}}
       \mathcal P(\omega)^{W[r_\alpha:\alpha\in F]}.
\]

Then this is a proper arithmetically closed Scott set which is the standard system of a PA model. It admits the coherent complete-type family of Corollary 21, with every individual type code in a finite coordinate factor. Nevertheless, it admits no six Borel readers with individual codes in this Scott set and with the pointwise properties in Corollary 35.

**Proof.** The proof of Proposition 1 gives arithmetic closure and the Scott property. The ground reals already have size omega-one, and the whole extension satisfies CH, so the set has size omega-one. Infinitely many fresh coordinates still give a real outside it by the diagonal argument of Proposition 1. Knight--Nadel realizes the Scott set. Corollary 21 then supplies the coherent family with codes in the Scott set. If the six indicated Borel readers existed, the finite union of their coordinate supports would put them in a single finite factor. That factor contains all its own reals in the Scott set, and Theorem 37 applied there gives the same contradiction as Corollary 35. QED.

For Knight--Nadel, see Gitman, *Scott's Problem for Proper Scott Sets*, Theorem 1.3 and its proof through the countable extension lemma: https://victoriagitman.github.io/files/scottset71.pdf .

Thus an implication from individual finite support and coherence to readers with these properties is false without a further hypothesis. The larger cardinality in the omega-two candidate must enter a successful extraction argument. This does not rule out an omega-two-specific extraction, or a regular representation with auxiliary inputs outside the scope of Theorem 37. It also does not assert that every conceivable Borel reader with a code outside the Scott set is impossible.

## 40. Independent digit streams have a coherent random type law

There is a second test of the proposed obstruction. Random finite-type distributions themselves are consistent in every arity, even over a prescribed countable ground model.

**Proposition 40.** Let K be a countable model of PA, including the possibility K=N. There is a Borel probability nu on the space of complete consistent types in variables (c_i : i<omega) over the elementary diagram of K such that:

1. Nu is invariant under every permutation of the variable indices.
2. Restrictions to disjoint sets of indices are independent.
3. The binary traces of the c_i have the joint law of independent fair Cantor-space reals.

All finite-type restrictions of an outcome are therefore consistent and coherent at once. Almost every outcome requires each c_i to be nonstandard and distinct from the other c_j.

**Proof.** Name every element of K in a countable language and let T_K be its complete elementary diagram. The Stone space X of complete types in countably many new variables over T_K is compact metrizable. For each standard m, sample the c_i independently and uniformly from the standard interval [0,2^m) in K, and take their complete type over K. This is a Borel random element of X: each formula uses only finitely many sampled variables. Let nu_m be its law.

Choose a weakly convergent subsequence of (nu_m), with limit nu. Permutation invariance passes to the limit because permutation acts continuously on X. If phi and psi use disjoint sets of the new variables, then

\[
 \nu_m([\varphi]\cap[\psi])
       =\nu_m([\varphi])\nu_m([\psi]).
\]

These formula events are clopen, so the same identity holds for nu. The monotone-class theorem extends independence to the sigma-algebras of the two restrictions. The argument also gives independence for disjoint infinite index sets, whose sigma-algebras are generated by finite restrictions.

For any finite collection of distinct pairs (i,n), all corresponding standard digit positions are below m once m is large enough. Their values under nu_m are independent fair bits. Their joint law therefore remains so under nu. The countable digit array consequently has product fair-coin law. A fair real has infinitely many ones, which forces its coding element to be nonstandard; two independent fair reals are distinct almost surely. Consistency and coherence hold because every outcome belongs to X, not because of a repair on exceptional tuples. QED.

This proof uses only compactness of the type space and weak compactness of its probability measures. It does not assert that the type of a tuple is a measurable function of its prescribed digit streams alone. The probability law can retain randomness that those streams do not determine.

## 41. Borel readers with auxiliary randomness do exist

The preceding law can be represented using finitely many independent random inputs for each finite tuple. This establishes an actual positive result at the almost-everywhere level, rather than leaving auxiliary-noise representations as a possibility.

**Proposition 41.** For a fixed countable K as above there are ground Borel maps Q_k, for every finite k>=1, with inputs

\[
 (x_i,v_i:i<k),\qquad
 (u_E:E\subseteq k,\ |E|\geq2),
\]

all in Cantor space, with the following property. Give every displayed input its independent fair-coin law, and share inputs with the same index when comparing different tuples. Almost surely the outputs are complete consistent types over K, agree under restrictions and permutations, and prescribe x_i as the standard binary trace of the i-th coding element. These properties hold simultaneously on a countable array of indices.

In particular, each k-tuple reader uses only 2^k+k-1 independent real inputs. No assertion is made that its output is determined by x_0,...,x_{k-1} alone, or that coherence holds on every correlated assignment of the inputs.

**Proof.** Apply the Aldous--Hoover--Kallenberg representation to the exchangeable array of finite-type restrictions from Proposition 40. There are Borel maps f_k such that the type of a tuple with index set F is read from independent uniforms U_E for E contained in F. Fair Cantor-space inputs can replace uniforms on [0,1] by the usual probability-space isomorphism modulo null sets.

The empty-set input can be omitted because the array is dissociated. One can also see this directly. For a clopen finite-type event C, let q_C(U_empty) be its conditional probability in a representation with an empty-set input. Two disjoint copies of the event are conditionally independent given that input, while Proposition 40 makes them unconditionally independent. Thus

\[
 \int q_C^2=(\int q_C)^2,
\]

so q_C is almost surely constant. There are countably many such events. Fix an empty-set input for which all their conditional probabilities equal their original probabilities, leaving the same entire type law. All this can be done in the ground.

Let d(u) be the binary trace prescribed by f_1(u). Proposition 40 says that d sends fair measure to fair measure. Disintegrate fair measure along this Borel map, and sample the conditional measures with a second independent fair real. This gives a Borel h(x,v) such that

\[
 h(X,V)\text{ has fair law},\qquad
 d(h(X,V))=X\text{ almost surely},
\]

when X,V are independent fair reals. Substitute h(x_i,v_i) for the singleton input U_{i} in each f_k, leaving all inputs U_E with |E|>=2 independent. The resulting maps are Q_k. This substitution preserves the joint law of every input array, so consistency and coherence retain probability one, while the displayed identity gives the prescribed digits. The input count is 2k+(2^k-k-1). Countably many formulas, arities, and finite tuples suffice for all the simultaneous claims. QED.

The representation theorem used here is stated for arrays of arbitrary finite arity in Ackerman, *Representations of Aut(M)-Invariant Measures*, arXiv:1509.06170v2, Theorem 2.39. Corollary 2.46 gives omission of the empty-set input for dissociated arrays. Source: https://arxiv.org/pdf/1509.06170 . The disintegration and kernel-randomization step concerns standard Borel probability spaces. It is not a pointwise repair theorem.

### Consequence in an uncountable joint random extension

**Corollary 42.** Let K be a countable PA model in W, and let kappa be any infinite ground cardinal. Add jointly independent random reals with index set

\[
 I=(\kappa\times\{x,v\})
       \mathbin{\dot\cup}[\kappa]^{\geq2,<\omega}.
\]

Write x_alpha,v_alpha for the first two sorts of coordinates, and u_E for the remaining coordinates. In the extension there is an elementary extension K prec M of cardinality kappa such that

\[
 \operatorname{SSy}(K)\ \cup\ \{x_\alpha:\alpha<\kappa\}
 \ \subseteq\ \operatorname{SSy}(M)
 \ \subseteq\
 \bigcup_{A\in[I]^{<\omega}}
                 \mathcal P(\omega)^{W[G_A]}.
\]

If K=N, interpret SSy(K) as the traces of its parameter-definable sets, namely the arithmetic sets. The extension M is nonstandard in every case.

**Proof.** Evaluate Q_k on each finite set of designated x-coordinates and its associated auxiliary coordinates. Every assertion about completeness, consistency, prescribed digits, or compatibility on a fixed finite set has a ground-coded Borel null failure set by Proposition 41. Joint random genericity avoids each such set. There is no claim that an uncountable intersection of conull sets is conull; genericity avoids every ground-coded null set separately. Every finite subset of the ground ordinal kappa is itself in W, so this covers all needed tuples in the extension.

We obtain an actual pointwise coherent family (q_F:F finite in kappa). Each q_F is a real in a finite-coordinate extension, because Q_|F| uses only the finitely many coordinates listed in Proposition 41. Compactness realizes the union of these types together with the elementary diagram of K. Take the arithmetic Skolem hull of K and the coding elements c_alpha in such a realization.

This hull is an elementary extension M of K. An element is an arithmetic Skolem term in finitely many c_alpha and finitely many parameters of K. Its standard binary trace is computable from the corresponding q_F, with the fixed ground coding of the countable language. It therefore belongs to the same finite-coordinate extension. Every x_alpha is coded by c_alpha, and elementary extension preserves the standard traces from K. The c_alpha are distinct since their random traces are distinct, giving |M|>=kappa; the size of the hull gives the reverse inequality. QED.

For example, take kappa=omega-two. This constructs a realized Scott set of size omega-two contained in the finite-coordinate candidate for the enlarged coordinate index set I, and containing omega-two of its original independent coordinates. Any prescribed countable family of ground reals can also be included: in W choose a countable PA model K whose standard system contains that family, then apply the corollary.

The upper inclusion is not asserted to be equality. In particular, the construction does not show that M codes the v_alpha or u_E, and a countable K does not supply all ground reals. Although |I|=kappa, a bijection between I and kappa does not remove this distinction: only the designated x-coordinates have been required to be coded. Identifying auxiliary coordinates with designated inputs would introduce dependencies under which Proposition 41 gives no almost-sure coherence assertion.

## 42. The sampling construction has only countably many ground reals

The missing ground-real coverage in Corollary 42 is unavoidable for that construction, not merely an unverified inclusion.

**Proposition 43.** For the particular model M constructed in Corollary 42, there is a countable set A_K in W such that

\[
 \operatorname{SSy}(M)\cap\mathcal P(\omega)^W=A_K.
\]

The set A_K depends on K and the chosen Borel readers, but not on the infinite cardinal kappa. Consequently this M never realizes the full finite-coordinate Scott set, since the latter contains every ground real.

**Proof.** For each finite arity k and each arithmetic Skolem term t with a fixed finite tuple of parameters from K, form the Borel map b_{k,t} which reads from Q_k the standard binary trace of t(c_0,...,c_{k-1}). The coding of K and its language is fixed in W. There are countably many such term patterns. The k=0 patterns are the traces of the elements of K and can be treated as constant maps.

For each pattern let rho_{k,t} be the distribution of b_{k,t} on its finitely many independent fair inputs. Let At(rho_{k,t}) be its set of positive-mass atoms, and put

\[
 A_K=\bigcup_{k,t}\operatorname{At}(\rho_{k,t}).
\]

Each probability has countably many atoms. Thus A_K is a countable set of ground reals belonging to W.

Suppose a in W is the trace of a term of M on a finite tuple of designated generators. This is an evaluation of one b_{k,t} on a ground finite set of generic coordinates. If a were not an atom of rho_{k,t}, the fiber b_{k,t}^{-1}({a}) would be a ground-coded null Borel set. The generic tuple cannot belong to that fiber. This proves that every ground real in SSy(M) belongs to A_K. Genericity is used separately for each ground a and each finite tuple; no uncountable-union null-set argument is used.

Conversely, suppose a is an atom for a pattern with k>=1. Choose in W countably many pairwise disjoint k-element subsets of kappa, and apply the same pattern to each. Their auxiliary input sets are also pairwise disjoint: the readers have no empty-set random input. The resulting trace reals are independent with common law rho_{k,t}. The probability that none equals a is zero. This is again a ground-coded null event, now on countably many coordinates, so joint random genericity excludes it. Some term of M therefore codes a. The k=0 atoms are already coded by the elements of K. This proves the reverse inclusion. QED.

More generally, the upper-inclusion proof applies whenever all standard traces of a model are evaluations of a countable ground family of Borel maps on finite tuples of the original joint random coordinates. Such a model has at most countably many ground reals in its standard system. Uniformity of the readers is essential: an arbitrary PA realizer is not known to admit a countable ground list of these maps. In particular, its omega-one many ground coding elements cannot be silently replaced by one countable ground model.

### Status after these tests

There are now two verified limits on the regularity route. First, the finite-support coherent families occur in a realizable omega-one version of the candidate, so support alone cannot yield the excluded readers. Second, coherent Borel sampling with auxiliary inputs exists in every finite arity and produces actual uncountable PA models with finite-coordinate standard traces. An impossibility argument cannot merely replace pointwise coherence by almost-everywhere coherence while allowing arbitrary auxiliary inputs.

The unresolved question remains the original one: can the entire S_fin be realized? The new positive construction does not establish coverage of the auxiliary coordinates, and Proposition 43 proves that it misses all but countably many ground reals. A successful negative argument must exploit a requirement that the construction does not meet, or use cardinal structure beyond the omega-one case. An argument based on uniform sampling must account for the uncountable ground family rather than treating it as a countable parameter set. The existing manuscripts are unchanged, and the counterexample goal remains active.

## 43. A finite-support approximation principle

The previous turn made progress by adding Propositions 39--43. This pass examines uncountable ground parameter sets. The first observation applies to subsets of any ground set, not just to arithmetic types.

**Lemma 44.** Let W satisfy ZFC and let V=W[G] be a joint random extension with coordinate set I. Define S_fin using finite sets of whole random-real coordinates, as before. Suppose X belongs to W and A is a V-subset of X. Assume that for every W-countable B contained in X, a real coding A intersect B using a ground enumeration of B belongs to S_fin. Then

\[
 A\in W[G_F]\quad\hbox{for some finite }F\subseteq I.
\]

No cardinal-arithmetic hypothesis is needed.

**Proof.** We first record two forcing facts and their roles.

For finite E,F, the reals common to W[G_E] and W[G_F] are exactly those of W[G_{E intersect F}]. To see this, work over the common factor. The remaining finite coordinate tuples are independent randoms. If Borel readers f and g of these separate tuples have equal output, that common output must be an atom of both output distributions: the equality event has measure concentrated on the countable set of common atoms. The exceptional equality event outside those atoms is a ground-coded null set. Its generic avoidance puts the common real in the common factor. The same argument applies over the common factor with its own Borel codes. Consequently every z in S_fin has a least finite support supp(z), obtained by intersecting its possible supports. It is enough to intersect finitely many supports inside any initially chosen finite support.

Second, random forcing has the countable approximation property. Here is the square-ccc proof in the needed form. For a forcing P with P times P ccc and a name dot A for a subset of a ground set X, choose a maximal antichain in the product such that each member either forces the two interpretations of dot A equal or forces disagreement at a specified x in X. The antichain is countable. Let B be the countable set of specified witnesses. The product therefore forces that equality of the two restrictions to B implies equality of the entire sets. If dot A intersect B is forced to be ground, conditions deciding that restriction form a dense set. For any such condition p, the pair (p,p) forces the two entire sets equal. Hence p decides every membership question: otherwise two refinements of p could force opposite answers at some x, contradicting that product equality. Thus p decides dot A to a ground set. This proves the approximation property, after localizing to a condition forcing the approximation hypothesis when necessary. A probability algebra has ccc square, since an antichain of pairs gives pairwise disjoint positive rectangles in the product probability algebra.

Now let z_B code A intersect B for each ground-countable B. Suppose the union of the finite supports supp(z_B) were infinite. In V choose countably many B_j for which the union of these supports is infinite. By ccc countable covering over W, the collection {B_j:j<omega} is contained in a W-countable collection of W-countable subsets of X. Its union B_* is W-countable. Each z_B_j is recoverable from z_B_* and ground enumerations, so

\[
 \operatorname{supp}(z_{B_j})
       \subseteq\operatorname{supp}(z_{B_*}).
\]

This is impossible, since the right-hand support is finite. Thus there is a single finite F containing the supports of all z_B, and A intersect B belongs to W[G_F] for every W-countable B.

Every W[G_F]-countable subset C of X is covered by a W-countable subset B, again by ccc countable covering. Therefore A intersect C = (A intersect B) intersect C belongs to W[G_F]. The remaining random forcing over W[G_F] has the countable approximation property, so A itself belongs to W[G_F]. QED.

The approximation fact used above is also a special case of the square-chain-condition criteria discussed in Jakob, *Slender Trees and the Approximation Property*, arXiv:2401.13446v2: https://arxiv.org/pdf/2401.13446 . The direct proof specifies precisely the version used here.

The lemma requires all ground-countable restrictions. Individual finite-tuple type codes do not supply those restrictions for an arbitrary realizing model. For example, the complete diagram on a ground-countable set of ordinal-labelled elements need not be a real of that model's standard system.

## 44. Types over a saturated ground model descend to finite factors

**Proposition 45.** In the setting of Lemma 44, let K belong to W and suppose W regards K as an omega-one-saturated model of PA. In V let K prec N with SSy(N) contained in S_fin. If a finite tuple c from N is bounded coordinatewise by an element d of K, then

\[
 \operatorname{tp}_N(\bar c/K)\in W[G_F]
 \quad\hbox{for some finite }F\subseteq I.
\]

In particular, the elementary Skolem hull of K and c has a presentation over K in that finite factor. This conclusion does not assume that every complete finite-tuple type of N belongs to SSy(N).

**Proof.** Let X be the ground set of arithmetic formulas in the tuple variables with finitely many parameters from K. Fix a W-countable list

\[
 (\varphi_n(\bar x,\bar a_n):n<\omega)
\]

from X. We show that its truth sequence at c belongs to SSy(N).

In K consider the countable type in h,z requiring h>n for every standard n, requiring z to code an h-by-d^k binary table, and requiring, for each standard n, that its nth row be the truth table of phi_n on [0,d)^k. Here k is the length of c and tuples are identified with row-column indices by the usual bounded arithmetic coding. More explicitly, the nth requirement states, for every tuple x<d,

\[
 \operatorname{Bit}(z,n d^k+\operatorname{idx}(\bar x))
        \longleftrightarrow\varphi_n(\bar x,\bar a_n).
\]

Every finite part is satisfiable in K. Choose a standard h exceeding the finitely many mentioned indices, use PA induction to code the finitely many truth sets on the internally finite domain, and fill other rows arbitrarily. This uses full PA bounded coding for the finitely many formulas, irrespective of their quantifier complexity. The parameter set {d} union the entries of the a_n is W-countable. Saturation in W supplies h,z in K satisfying the type.

In N, extract the column of this table indexed by c. Its standard bits give precisely the truth values phi_n(c,a_n), by elementarity of K in N. This real belongs to SSy(N), hence to S_fin. Thus every ground-countable restriction of tp_N(c/K) has a code in S_fin. Lemma 44 puts the entire type in a finite factor. The arithmetic term model built from K and that type gives the claimed presentation of the hull, fixing K. QED.

If a realizer of S_fin contains such a K, one may truncate all its chosen coding elements modulo one fixed old 2^b, with b nonstandard in K, and take the hull over K. This preserves every required standard trace and makes the resulting extension cofinal over K. Proposition 45 then applies to every finite tuple of these bounded generators.

This is a conditional restriction on realizers containing a saturated ground model. No argument has been given that an arbitrary realizer can be replaced by one containing such a K while preserving its standard system. The countable-structure transfer in Proposition 20 does not establish that uncountable embedding claim.

## 45. One fresh random coordinate over a countable diagram

There is also a positive extension argument over uncountable ground models. It avoids the countable-template limitation of Proposition 43 by allowing the old parameter models themselves to be uncountable.

**Proposition 46.** Work in V_0=W[G_J]. Suppose that in V_0 there is a chain of models and elementary embeddings

\[
 K_0\longrightarrow K_1\longrightarrow K_2\longrightarrow\cdots
\]

with increasing finite F_n contained in J, such that K_n belongs to W[G_F_n] and every transition map into K_m belongs to W[G_F_m]. Let M be its direct limit. Assume K_0 is nonstandard. If r is a fresh random real over V_0, then M has a cofinal elementary extension N coding r, and N is the direct limit of a compatible chain

\[
 L_0\longrightarrow L_1\longrightarrow L_2\longrightarrow\cdots,
 \qquad L_n\in W[G_{F_n}][r].
\]

There are cofinal elementary embeddings K_n to L_n commuting with the transition maps, and all the new maps into L_m belong to W[G_F_m][r]. In particular,

\[
 \operatorname{SSy}(N)\subseteq
 \bigcup_n\mathcal P(\omega)^{W[G_{F_n}][r]}.
\]

**Proof.** Fix a nonstandard b_0 in K_0 and write b_n for its successive images. Let A_n be the Boolean algebra of K_n-definable subsets of [0,2^b_n), using arbitrary parameters from K_n. Elementary embedding induces an injective Boolean homomorphism from A_n to A_m: interpret the same formula with the images of its parameters. This is well defined and injective because equality and nonemptiness of these bounded definable sets are first-order statements.

In W[G_F_0], map the standard-digit Cantor subalgebra of A_0 to the corresponding cylinders in the one-real random algebra B_1. Extend this to a Boolean homomorphism h_0 on all of A_0 by the complete Boolean algebra extension argument from Section 15. Recursively, inside W[G_F_n+1], extend h_n along the embedded copy of A_n to a homomorphism h_n+1 on A_n+1 with values in B_1 as computed in that finite factor. Interpret old measure-algebra elements through the natural embeddings into the larger random algebra. Finite Boolean equations and null equivalence are preserved by these embeddings, so the extension theorem applies. We obtain compatible homomorphisms h_n, each belonging to its own finite factor.

Use r to pull each h_n back to an ultrafilter U_n on A_n. The fresh real is random over each of these factors, and the compatibility of the h_n gives compatibility of the U_n. Let L_n be the definable ultrapower of K_n by U_n. Its distinguished identity element codes r. The bounded domain makes K_n cofinal in L_n, as in Proposition 11.

The elementary maps between the K_n induce elementary maps between the L_n: send the class of a definable function to the class of the same defining formula with its parameter images. Los's theorem and compatibility of the ultrafilters give well-definedness and elementarity. The distinguished identity elements match. These constructions belong to the indicated finite factors together with r.

Pass to direct limits. The commuting squares give M prec N. Every element of N comes from some L_n and is bounded there by the image of an element of K_n, proving cofinality. The common identity element codes r. Every standard trace in N is already a trace in some L_n, hence is a real of W[G_F_n][r]. QED.

No countability of the K_n is assumed. What is countable is the chain of finite factors and the corresponding chain of models. The proof extends homomorphisms successively along this chain. It does not assert a compatible extension over an arbitrary uncountable directed family of parameter algebras.

## 46. The candidate is realizable for omega-one coordinates without CH

The countable-chain extension can be iterated through all countable ordinals. Keeping a directed diagram, instead of identifying all elementary embeddings with literal inclusions, preserves membership of each component in its finite factor.

**Theorem 47.** Let W be any ZFC ground, let kappa be an infinite cardinal with kappa<=omega-one, and let V=W[G] add kappa jointly random reals. Then

\[
 S_{\mathrm{fin}}^{\kappa}
   =\bigcup_{F\in[\kappa]^{<\omega}}
                   \mathcal P(\omega)^{W[G_F]}
\]

is the standard system of a PA model in V. More precisely, if K belongs to W and SSy(K)=P(omega)^W, the realizing model can be chosen to be a cofinal elementary extension of K. Its complete finite-tuple types also belong to S_fin^kappa.

**Proof.** Fix such a K. A ground model with the required standard system exists by compactness: add constants coding every ground real to a completion of PA and take their arithmetic Skolem hull. K is nonstandard. Fix once and for all a nonstandard b in K.

Construct directed diagrams D_alpha, for alpha<=kappa, whose objects are PA models and whose maps are elementary embeddings. Every diagram has the initial object K. Each object i has an attached finite coordinate set F_i contained in alpha, and satisfies:

1. Its model K_i belongs to W[G_F_i].
2. If i<=j in the diagram, F_i is contained in F_j and the specified embedding K_i to K_j belongs to W[G_F_j]. All diagrams commute.
3. The embedding of K into every object is cofinal.
4. Diagrams grow by inclusion, preserving all earlier objects and maps.

For alpha<omega-one the diagram will be countable. Let M_alpha be its direct limit. The initial diagram D_0 consists only of K, with empty support.

Suppose D_alpha has been constructed and alpha<kappa. Since alpha is countable, choose a cofinal increasing sequence i_0<=i_1<=... in D_alpha. A finite diagram can be handled by repetitions. Its objects, supports, and maps satisfy Proposition 46. Apply that proposition to the fresh coordinate r_alpha, using the images of b for the common bounded domains. It supplies a chain of new models L_n in W[G_F_i_n][r_alpha], with commuting elementary embeddings from K_i_n to L_n and between the L_n.

Adjoin these new objects to D_alpha. Put i<=L_n for each old i<=i_n, and use the composite map through K_i_n. Order the L_n increasingly as in their chain. Commutativity follows from the old diagram and the commuting squares in Proposition 46. The resulting diagram D_alpha+1 is countable and directed, with the L_n cofinal in it. Give L_n support F_i_n union {alpha}. All old-to-new and new-to-new maps into L_n belong to this factor, since their constituent data do. Each L_n is cofinal over K_i_n and hence over K, so item 3 persists. The common image of the distinguished identity elements codes r_alpha in the new direct limit.

At a nonzero limit alpha, take the union of the earlier diagrams. It is directed, because any finite collection of objects and maps already occurs at an earlier stage. When alpha<omega-one, it is countable, so the next successor step remains available. The final diagram D_kappa is allowed to have omega-one many objects. All its individual objects still have finite supports.

The construction is adapted to the forcing: D_alpha and the choices needed at stage alpha can be taken in W[G_alpha]. One formal implementation chooses names recursively in W, uses the maximum principle for the cofinal sequences and the Boolean homomorphism extensions, and takes unions of names at limit stages. In each evaluated finite factor the chosen homomorphism is a set of that factor. No choice made using later generic coordinates is required. Equivalently, one may store ground names for the component models, maps, and homomorphisms, along with their finite supports. The finite-factor extension step is exactly Proposition 46.

Let M be the direct limit of the final diagram. It is an elementary extension of K. It is cofinal over K because any element comes from one object K_i, where it is bounded by the image of an old K-element. Every finite tuple of M comes from one diagram object. Its complete type, and every standard trace defined from it, therefore belong to that object's finite random factor. This proves

\[
 \operatorname{SSy}(M)\subseteq S_{\mathrm{fin}}^{\kappa}
\]

and the assertion about finite-tuple types.

For the reverse inclusion, M codes every ground real through its elementary copy of K, and it codes every original r_alpha by the successor construction. Its standard system is a Turing ideal. Lemma 25, whose continuous-reading proof requires no CH, says that the ground reals together with those original random reals generate S_fin^kappa as a Turing ideal. Hence equality holds. QED.

Under ground CH, Knight--Nadel already gave realizability in this range. The present construction also works when the ground continuum is larger than omega-one, and it prescribes a cofinal extension of a given ground K. In that situation the Scott set can have cardinality larger than omega-one. There are no auxiliary random coordinates left to cover: the only new forcing coordinates are the r_alpha used at the successive stages, and all of them are coded.

### Where the omega-two case now differs

The proof reaches the omega-one-coordinate model, but gives no next successor step. Its diagram can require omega-one many components. Proposition 46 extends homomorphisms along a countable cofinal chain of finite-factor models, and there is no such chain covering all omega-one original coordinates. Indeed, a countable collection of finite-factor objects has traces involving only countably many original coordinates, while the model must code all omega-one of them.

This identifies a concrete sufficient next step for a positive resolution of the candidate: extend the compatible Boolean homomorphisms over an omega-one-sized directed diagram while retaining finite-factor codes on each component. Arbitrary complete-Boolean-algebra extension gives a homomorphism in the full old universe, but does not retain those local codes. Extending independently on overlapping components does not establish compatibility.

For a negative resolution, failure of this particular homomorphism construction would still be insufficient, because Proposition 15 is stronger than arbitrary realizability. Proposition 45 gives an additional finite-factor descent condition when a realizer contains a saturated ground model; we have not justified imposing that hypothesis on every realizer.

The main omega-two candidate remains undecided. This pass adds a finite-support approximation lemma, a conditional descent theorem over saturated ground models, and an explicit positive realization through omega-one random coordinates over arbitrary ZFC grounds. The goal remains active, and the manuscripts are unchanged.

## 47. Ultrafilter closure is equivalent to finite-factor descent of restrictions

The intervening status reply added no mathematics. This pass applies Lemma 44 to the ultrafilter method from Section 23. The result concerns that sufficient method; Proposition 23 still prevents treating it as an equivalent criterion for arbitrary PA realizability.

Let W be any ZFC ground, let V=W[G] be a joint random extension with coordinate set I, and retain W_F and S_fin for finite F contained in I. Let U be a nonprincipal ultrafilter on the ambient power set of omega, and put

\[
 U_F=U\cap\mathcal P(\omega)^{W_F}.
\]

Here U_F is a set of reals, not a real code. It is an ultrafilter on the Boolean algebra consisting of the reals of W_F.

**Proposition 48.** The following are equivalent.

1. delta_U(S_fin)=S_fin.
2. For every finite F there is a finite H containing F such that U_F belongs to W_H.
3. For every finite F there is a finite H containing F such that the U-limits of all arrays belonging to W_F are reals of W_H.

Thus the finite set H can be chosen once for an entire factor. It need not depend on the individual array in that factor.

**Proof.** Suppose item 1 holds, and fix F. Work over the ground W_F and regard the remaining random coordinates as the forcing coordinates. Its finite-factor real family is still S_fin, since taking the union over finite E disjoint from F gives the same family as the original definition.

Set X=P(omega)^{W_F} and A=U_F, so X is a ground set for this relative application of Lemma 44. Let B be any W_F-countable subset of X, enumerated in W_F as (B_n:n<omega). The array

\[
 C=\{\langle i,n\rangle:i\in B_n\}
\]

belongs to W_F. Its U-limit is exactly {n:B_n in U}. By item 1 this real belongs to S_fin. It codes the restriction of U_F to B using the chosen enumeration. Lemma 44 therefore puts U_F itself in W_H for some finite H containing F. This proves item 2.

Under item 2, an array C in W_F and the set U_F both belong to W_H. Separation in W_H forms

\[
 \{n:\{i:\langle i,n\rangle\in C\}\in U_F\}.
\]

Every column of C belongs to W_F, so this is its actual U-limit. The same H works for every C in W_F, proving item 3. Item 3 puts the U-limit of every S_fin-coded array in S_fin. Constant arrays give the reverse inclusion, proving item 1. QED.

Equivalently, the ultrafilter method succeeds precisely when there is a coherent family (U_F:F finite in I) of nonprincipal ultrafilters on P(omega)^{W_F}, each U_F belonging to some finite random factor. Coherence means U_E restricted to P(omega)^{W_F} equals U_F whenever F is contained in E. Given such a family, its union is an ultrafilter on S_fin. The Boolean prime ideal theorem in V extends it to an ambient ultrafilter, and Proposition 48 applies. Conversely, an ultrafilter satisfying the proposition supplies this family.

This equivalence allows extra coordinates in H. It does not establish U_F in W_F. Nor does it produce a finite set closed under F -> H(F): an increasing map on finite sets can acquire a new coordinate at every iteration. The approximation argument supplies a finite bound for each fixed domain, not a common finite bound for all domains.

## 48. A direct ultrapower construction for countably many coordinates

There is a positive test of the exact criterion above. It also distinguishes ordinary extension of one ultrafilter from the compatibility problem over overlapping factors.

**Proposition 49.** If I is countable in W, then V contains a nonprincipal ultrafilter U satisfying delta_U(S_fin)=S_fin. No CH assumption is needed.

**Proof.** Choose in W an increasing sequence of finite sets F_n whose union is I. For finite I, allow repetitions and eventually take F_n=I. Inside W_{F_0}, choose a nonprincipal ultrafilter U_0 on its power set of omega. Recursively choose, inside W_{F_{n+1}}, a nonprincipal ultrafilter U_{n+1} extending U_n. This is possible because U_n belongs to that larger factor and its finite intersections remain infinite there. The filter it generates, together with the cofinite sets, is proper, and the Boolean prime ideal theorem extends it.

The union U_* of this chain is a nonprincipal ultrafilter on S_fin. Indeed, every real of S_fin belongs to one W_{F_n}, and all its subsequent decisions agree with U_n. Extend U_* to an ambient nonprincipal ultrafilter U. If an array belongs to W_{F_n}, its U-limit is computed there from the array and U_n, and hence also belongs to W_{F_n}. Thus delta_U(S_fin)=S_fin. QED.

Lemma 22 now realizes S_fin by a restricted ultrapower of the standard natural numbers. This gives more than the bare realization assertion for countably many coordinates: it supplies the particular ultrafilter fixed point tested in Section 23. It does not extend the proof to omega-one coordinates, because their finite factors have no countable cofinal chain. Theorem 47 already realizes that larger case by a different construction, without asserting an ultrafilter fixed point.

## 49. What the ultrafilter method would force at omega-two

Proposition 48 also puts any realization obtained by this method into a directed diagram of finite-factor models.

**Proposition 50.** Suppose U satisfies Proposition 48. Let M_U be the restricted ultrapower from Lemma 22. For finite F, let K_F be the ultrapower using all functions from omega to omega that belong to W_F, with equivalence computed by U_F. Then:

1. Each K_F is an elementary extension of the standard natural numbers and has a presentation in a finite random factor.
2. Inclusion of the function families induces commuting elementary embeddings K_F -> K_E for F contained in E. Their direct limit is M_U.
3. K_empty is cofinal in M_U and has a presentation in some W_H with H finite. Its standard system contains every ground real, and its cardinality is the ground continuum.
4. M_U is S_fin-saturated. If W satisfies CH, its order cofinality is exactly omega-one.

The supports of the presentations can be chosen increasing with F, with each transition map belonging to the finite factor supporting its target.

**Proof.** Choose finite H(F) containing F with U_F in W_{H(F)}, using Proposition 48. The set of W_F-functions, their U_F-equivalence relation, the quotient structure, and its arithmetic operations belong to this factor. For each fixed arithmetic formula, its pointwise truth set and a least-witness function belong to W_F. The usual induction proving Los's theorem therefore applies, although U_F need not belong to W_F itself. It makes K_F an elementary extension of the standard natural numbers.

For F contained in E, send the class of f in K_F to its class in K_E. The two ultrafilters agree on all W_F truth sets. This proves well-definedness, injectivity, and elementarity. The maps commute. Every function used by M_U belongs to some W_F, so the direct limit is M_U.

Replace H(F), if necessary, by

\[
 \widehat H(F)=F\cup\bigcup_{D\subseteq F}H(D).
\]

This is finite and increases with F. The presentations and the quotient maps into K_E then belong to W_{widehat H(E)}.

For cofinality, joint random forcing is omega-omega-bounding over W. In the required form, for a name f choose g in W with the probability of f(n)>g(n) at most 2^{-n-1}. Borel--Cantelli and generic avoidance of the resulting ground null set give f<=*g. Consequently every element [f] of M_U is bounded by [g+1] from K_empty, because U contains the cofinite sets.

By Proposition 48 with F empty, U_empty belongs to a finite factor, and hence so does the quotient presentation of K_empty. Every ground real A is the trace of the class of the ground function coding A restricted to n. Thus SSy(K_empty) contains all ground reals. There are only continuum-many ground functions, giving the upper cardinal bound; the distinct ground traces give the lower bound. The ccc preserves this ground cardinal.

For completeness, the saturation and cofinality assertions in item 4 have the following direct proofs. Given finitely many functions in W_F, the array of the truth values of all standard arithmetic formulas on their values belongs to W_F. Its U-limit is their complete tuple type in M_U, so Proposition 48 puts that type in S_fin. If a finitely satisfiable type p over these parameters has a code in S_fin, enlarge F so that p also belongs to W_F. At input i, let f(i) be the least witness to the longest initial segment of p of length at most i that is satisfiable in the standard natural numbers at the parameter values at i. Use zero if necessary. The function belongs to W_F, by set-theoretic satisfaction for the standard natural numbers. For each fixed length k, Los's theorem puts the inputs at which that initial segment is satisfiable in U; after also requiring i>=k, f witnesses that segment. Hence [f] realizes p.

Finally, take any countable family of ground functions in V. The ccc countable-covering property contains it in a W-countable family of ground functions. A diagonal function in W eventually strictly dominates every function in that family. Thus K_empty has no countable cofinal subset, regardless of whether U_empty belongs to W. Its cofinality equals that of M_U by item 3. Under ground CH its cardinality is omega-one, so that cofinality is exactly omega-one. This proves item 4 as well. QED.

This supplies a necessary structure for the ultrafilter approach at omega-two. It does not supply a saturated ground submodel of an arbitrary realizer. Even K_empty need not be an object of W: its ultrafilter can require extra finite coordinates. The proposition therefore does not remove the hypothesis in Proposition 45.

## 50. Checks on the profile route and the current boundary

The pinned Erdős 501 paper, work/erdos501_pinned/docs/paper/erdos501_random_profiles_rev10.pdf, was read in full. Its Proposition 4.4 homogenizes names for countable sequences of open covers, and Theorem 5.1 uses those covers to obtain Borel profiles. The starting hypothesis is an outer-measure bound for each actual section of the original relation. The proof does not derive such bounds from finite supports or from the existence of arbitrary real-valued labels. No relation supplied by an arbitrary PA realizer has yet been shown to satisfy the needed bounds. This inspection therefore does not close the regularity gap.

A literature check also found Wei Wang's 2026 extension theorem for PA models with a countably infinite interval. Its published abstract states that such models admit the Scott-set-preserving extension step for one prescribed real: https://www.impan.pl/en/publishing-house/journals-and-series/fundamenta-mathematicae/online/116245/some-notes-on-uncountable-models-of-arithmetic . Only the abstract of this new article was accessible, so no stronger preservation conclusion from its proof is being used.

That hypothesis cannot apply to a realizer of the present omega-two candidate. In any nonstandard PA model and for any nonstandard b, choose the internally computed k with 2^k<=b<2^{k+1}. The number k is nonstandard. Reducing any real code modulo 2^k preserves every standard digit and gives a code below b. Hence the trace map from [0,b) onto SSy(M) is surjective. Every nonstandard interval in a realizer of S_fin therefore has cardinality at least omega-two. This is a direct cardinality observation, independent of Wang's proof.

This pass establishes Propositions 48--50 and identifies why neither inspected external route currently supplies the missing implication. The full counterexample objective is unchanged. We have not proved that the omega-two candidate is unrealizable, nor that every possible realizer would give the stronger ultrafilter fixed point. The manuscripts are unchanged and the goal remains active.

## 51. Preserving earlier samples while adding coding elements

The previous turn made progress through Propositions 48--50. This pass returns to actual coherent type families rather than a single ultrafilter. The issue left by Corollary 42 was that its sampling variables were not all coded. The following relative form of exchangeable representation allows those variables to be coded in successive stages.

All probability constructions in this section take place in W. The index set used to construct the probability laws is omega. At the end, the resulting finite-arity Borel maps can be evaluated on random coordinates indexed by any infinite ground cardinal.

We use an iid array (u_E) indexed by nonempty finite subsets E of omega. An entry may be a fixed finite tuple of fair Cantor reals, identified with one fair Cantor real by interleaving. A local representation assigns the data on a finite set F by a Borel function of (u_E:empty != E subset F), with consistent interpretations under relabeling. In particular, it uses no random variable indexed by the empty set. Arrays obtained this way are dissociated, since disjoint finite sets use disjoint input coordinates.

The external representation results needed below are Ackerman, *Representations of Aut(M)-Invariant Measures*, arXiv:1509.06170v2, Theorem 2.39, Corollary 2.46, and Proposition 2.48. The first gives representations for countably many finite arities; the second removes the empty-set input for an ergodic law. The last compares two such representations of the same law by transformations which preserve product measure and use only inputs on subsets of the current tuple, with one additional independent input array. These statements were read in the source, including the unbounded-arity versions: https://arxiv.org/pdf/1509.06170 .

**Lemma 51, relative representation.** Suppose a dissociated exchangeable law for a pair of arrays (X,Y) is given. Suppose X already has a local representation f(u) without an empty-set input. There is a local representation of (X,Y) using (u_E,v_E), where v is an additional independent iid array, whose X-output is the prescribed f(u) almost surely. The representation can be chosen equivariant, so adjoining the actual input arrays u and v to its outputs still gives a dissociated exchangeable array.

**Proof.** Choose an ergodic representation g of (X,Y) and let g_X be its X-projection. The representations f and g_X have the same law. Apply the third clause of Ackerman's Proposition 2.48. It supplies local transformations H(u,v), without an empty-set argument, preserving the uniform distribution in the highest-order pair of inputs and satisfying

\[
 f(u)=g_X(H(u,v))\quad\hbox{almost surely}.
\]

Composing the full g with H supplies the additional data and preserves the prescribed X-output.

Here is the permutation bookkeeping for this application. One can include an iid vertex mark in u_{\{i\}}. Order each finite set by its vertex marks when applying the local transformations, and then restore the original variable labels. Marks are distinct almost surely. Subsets inherit the same ordering, so the transformed latent variable attached to a set E is used consistently in every larger set. For |E|>=2 its ordering depends only on lower-order inputs. Conditional on all lower-order inputs, the highest-order pair (u_E,v_E) is independent and uniform, and the transformation preserves that distribution. Induction on |E| therefore shows that the transformed latent variables form an iid array. For singletons this follows directly from the highest-order preservation property. The comparison identities hold for every ordering of a finite tuple outside a finite union of null sets, so the ordering by marks preserves them almost surely. The same applies to the permutation identities for g. This gives an equivariant version of the composition. Every output on F still uses only inputs on nonempty subsets of F. Consequently the joint array of inputs and outputs is dissociated and exchangeable. QED.

In the applications, X includes the old iid input arrays themselves, as well as the old type data. Thus the lemma fixes their actual values, not merely the distribution of the old types. The vertex marks can be read from the original singleton inputs and require no extra random coordinate.

**Lemma 52, bounded coding extension.** Fix a countable nonstandard PA model K in W and a nonstandard b in K. Suppose a local representation gives a coherent complete type over K for a countable family of generators indexed by finitely many layers of nonempty finite subsets of omega, together with finitely many distinguished generators. Require all these generators to be below 2^b. Include finitely many iid input layers in the joint law. Then, after adding one fresh iid input layer, the representation can be extended to add:

* a generator c_E, below 2^b, coding the latest old input u_E, for every nonempty finite E;
* one distinguished generator d, below 2^b, coding any prescribed ground real z.

All old complete types remain unchanged almost surely. The extended representation is again local, with no empty-set random input.

**Proof.** Use the compact space of complete consistent types over K in the countable list of all generator variables. Include the input arrays, coded in a product of Cantor spaces. Restriction to the old type is continuous. Compatibility with that old type, the bounds, and each required standard digit are closed conditions.

For every consistent old type and every input array, the fiber of possible extensions is nonempty. Realize the old type in an elementary extension of K. Any finite list of new digit requirements has standard finite codes below the nonstandard bound 2^b, independently for each new variable. Compactness then gives all the new generators simultaneously. Thus the old joint law has a probability lift supported on the closed compatibility relation. For example, a Borel selection from its nonempty compact fibers gives such a lift.

Average the lift over permutations of the first m indices. A weak limit of these averages is invariant under every finite permutation and has the prescribed old marginal. The compatibility conditions remain true because their set is closed and invariant. The collection of invariant lifts is a nonempty compact convex set. Choose an extreme point. The old law is ergodic: it is a dissociated local function of the iid input arrays. If the chosen lift were not ergodic, splitting it over a nontrivial invariant event would give two invariant probability measures. Their projections must both equal the old law, by its extremality. They would therefore split the chosen lift inside the same compact convex set, a contradiction. Hence an ergodic lift exists.

Apply Lemma 51 to this lift, taking X to contain all the old input arrays and old type data. Its additional iid array is the fresh input layer. The sampled extension has the required digits for the actual old inputs and preserves every old type. The new distinguished generator contributes a nullary type over K; ergodicity makes that type constant, so it requires no empty-set random input. QED.

The countably many type coordinates here can be encoded as a countable relational language on the index set omega. A relation records the truth of one arithmetic formula on a specified finite pattern of generator labels, with parameters from K. Its arity is the number of index vertices used by that pattern. This is why the unbounded-arity representation theorem, rather than a single fixed-arity version, is used.

## 52. All original random coordinates can be covered

**Theorem 53.** Let W be any ZFC ground and let kappa be an infinite ground cardinal. In the joint random extension adding kappa original whole random reals, every countable nonstandard K in W has a cofinal elementary extension M such that

\[
 \operatorname{SSy}(K)\cup\{r_\alpha:\alpha<\kappa\}
 \subseteq\operatorname{SSy}(M)
 \subseteq S_{\mathrm{fin}}^\kappa.
\]

The model has cardinality kappa, and all its complete finite-tuple types belong to S_fin^kappa. Any prescribed W-countable family of ground reals can also be included in its standard system. There are no auxiliary forcing coordinates left uncoded. For the construction given here, however, the intersection of its standard system with the ground reals is countable in W.

**Proof.** Fix a nonstandard b in K. Reindex the original coordinates by

\[
 I=[\kappa]^{<\omega}\setminus\{\varnothing\}\ \times\omega,
\]

using a bijection in W. Write r_E^n for coordinate (E,n). This changes labels only; it neither joins coordinates nor identifies independent inputs.

First work on the countable vertex set omega in W. At stage n, maintain local complete-type maps q_F^n for the generators c_E^j with nonempty E contained in F and j<n, together with distinguished d_j for j<n. Their inputs are r_D^j for nonempty D contained in F and j<=n. The initial type data, before any generators have been added, is just the elementary diagram of K.

Use Lemma 52 at stage n to add c_E^n coding r_E^n for every E, and, if desired, a distinguished d_n coding a chosen ground real z_n. Use r_D^{n+1} as the fresh sampling layer. All new generators are below 2^b. The old complete types are preserved, and q_F^{n+1} depends on only the finitely many inputs with D contained in F and j<=n+1. The joint law with all input layers remains dissociated and exchangeable, as required for the next application of the lemma.

Evaluate these ground Borel maps on the actual generic coordinates indexed by kappa. For each fixed finite F and stage, failure of consistency, a required digit, restriction compatibility, or preservation of an earlier type is a ground-coded Borel null event involving only finitely many coordinates. Random genericity avoids every such event. Every finite set of ground indices is itself in W, so all the required instances hold. This is generic avoidance of individual null sets, not an assertion that an uncountable intersection is conull.

The resulting types are coherent both in F and in n. Compactness realizes their union over K. Take the arithmetic Skolem hull M of K and all the coding generators. Every finite tuple of M occurs in a type evaluated at one finite F and one finite stage. Its complete type and its standard trace therefore belong to a finite random factor. Conversely, r_E^n is coded by c_E^n at stage n+1, so every original coordinate is covered. The d_n can code any prescribed ground sequence of reals.

Every generator is below 2^b. A Skolem function on any finite box of such generators is bounded in K, by PA and elementarity. Thus K is cofinal in M. The distinct coordinate traces give |M|>=kappa, and the Skolem-hull bound gives equality.

Finally, there are only countably many ground Borel trace readers, indexed by a stage, a finite generator pattern, a Skolem term, and finitely many parameters from the countable K. Let A_K be the union of the positive-mass atoms of their output distributions. This is a W-countable set of ground reals. A reader cannot output a ground real outside its atom set at a generic input, because the corresponding fiber is a ground null Borel set. Conversely, any positive-mass atom is obtained on one of countably many disjoint copies of the finite vertex pattern: their complete input collections are independent, and the event of missing that atom on every copy is a ground null set. Constant patterns are immediate. Hence

\[
 \operatorname{SSy}(M)\cap\mathcal P(\omega)^W=A_K.
\]

This is the same atom argument as Proposition 43, now applied to all finite stages. QED.

The theorem resolves the auxiliary-coordinate coverage issue for the sampling method. It does not realize S_fin: that family contains every ground real, whereas the displayed intersection is countable. At omega-two, coding all original random reals and having all finite tuple types in finite factors are therefore compatible with actual PA realizability. A negative argument cannot rely only on those requirements.

## 53. An exact family with countable ground data

The preceding construction can include the ground codes for its own Borel readers at later stages. This gives a more explicit standard system and an arithmetically closed example.

**Theorem 54.** Let W satisfy ZFC and let D be any W-countable family of ground reals. There is a W-countable arithmetically closed Scott set C containing D such that, for every infinite ground cardinal kappa and every joint random extension with original coordinates (r_alpha:alpha<kappa),

\[
 S_C^\kappa=
 \{A:\exists z\in C\ \exists F\in[\kappa]^{<\omega}
               \ A\leq_T z\oplus\bigoplus_{\alpha\in F}r_\alpha\}
\]

is an arithmetically closed Scott set realized by a PA model of cardinality kappa. Moreover,

\[
 S_C^\kappa\cap\mathcal P(\omega)^W=C.
\]

The same C works for all kappa. The theorem asserts that C can be enlarged from the prescribed D; it does not assert the conclusion for every preassigned countable Scott set C.

**Proof.** Carry out the construction of Theorem 53 on the countable index set in W. Choose z_0 to code an enumeration of D, the elementary diagram of K, and true arithmetic. At stage n, let d_n code z_n. After obtaining the new type maps q^{n+1}, choose z_{n+1} to code all the following ground data:

1. z_n and its Turing jump;
2. continuous-reading codes for the countably many complete-type and term-trace maps from stage n+1;
3. continuous-reading codes for every real-output map arithmetical in z_n and a finite tuple of fair real inputs.

There are only countably many maps in items 2 and 3. Each is a ground Borel map. The Lusin argument of Lemma 25 gives countably many ground compact pieces covering a conull set and continuous extensions agreeing with the map on those pieces. Join their codes into z_{n+1}. On a generic finite input tuple, the output of each map is consequently Turing reducible to z_{n+1} together with that tuple. The index of a suitable piece is a finite integer and may be built into the reduction; no uniform procedure for finding that piece is asserted.

Put

\[
 C=\{A:\exists n\ A\leq_T z_n\}.
\]

This is a W-countable Turing ideal containing D, and it is closed under jump. Such an ideal is a Scott set: the leftmost path through an infinite binary tree is computable from the jump of its code.

Evaluate the final type family at kappa random coordinates and form M as in Theorem 53. Every term trace is an evaluation of one of the readers included at a finite stage. Item 2 puts it in S_C^kappa. Every z_n is coded by d_n, and every original coordinate is coded, so closure of the standard system under Turing reducibility and finite joins gives the opposite inclusion. Therefore SSy(M)=S_C^kappa.

Item 3 proves arithmetic closure. A real arithmetical in z_n and finitely many coordinates is computed by one of its listed Borel maps, hence is reducible to z_{n+1} and the same finite coordinates. This also covers arithmetic definitions from arbitrary finitely many members of S_C^kappa, by first combining their reductions. The Scott property follows again from jump closure. The construction of the z_n and the maps took place on omega, independently of kappa, so the same C works in every stated extension.

To identify the ground intersection, fix ground A,z with A not Turing reducible to z. For any Turing functional Phi, the set of random inputs x with Phi^{z+ x}=A has measure zero. Here is the usual positive-measure argument. If that set had positive measure, some basic cylinder would give it conditional measure greater than one-half. On that cylinder, for each n the event that Phi^{z+x}(n) converges to A(n) has conditional measure greater than one-half. The two possible output events are disjoint and effectively open relative to z. Approximate their measures from below until one exceeds one-half. Its value is A(n), giving a computation of A from z with that finite cylinder built in. This contradicts the choice of A.

The same proof applies to a finite tuple of independent inputs by computable interleaving. The null fiber has a Borel code in W. Thus a finite generic tuple cannot compute a ground A from z_n unless A<=_T z_n. Taking all n, finite coordinate sets, and functional indices gives S_C^kappa intersect P(omega)^W contained in C. The reverse inclusion is immediate. QED.

## 54. What remains after coding the sampling variables

These results strengthen the positive comparison with the main candidate. For any prescribed countable ground family, we can enlarge it to suitable countable ground data C and realize the resulting arithmetically closed family while coding every original random coordinate. The auxiliary variables from the sampling proof are all covered by the next stage. They no longer explain its failure to realize the full S_fin.

The remaining distinction is the uncountable family of ground reals. Theorem 54 does not provide compatible elementary embeddings when C is enlarged. Under ground CH one can form an increasing omega-one sequence of suitable countable C's covering all ground reals, and the corresponding S_C^kappa have union S_fin^kappa, by Lemma 25. Each member of this chain is realizable, even for kappa=omega-two. No coherent elementary chain of their realizing models has been constructed.

There is also a specific obstruction to simply repeating the sampling iteration through omega-one. At its first countable limit, a new local output could depend on every earlier random layer attached to a finite index pattern. That is a countable collection of original whole coordinates, not a finite one. Bundling those inputs into a single real for purposes of the representation theorem does not preserve membership in S_fin. The finite-stage proof above makes no such rebundling.

The main omega-two candidate remains undecided. This pass establishes Lemmas 51--52 and Theorems 53--54 as working proofs, with the cited exchangeable-representation theorems as external inputs. It gives no obstruction to every PA realizer and no ZFC counterexample. The manuscripts are unchanged and the goal remains active.

## 55. A countable block construction avoids the apparent limit obstruction

There is a way to add one ground real to an already constructed sampled model without sampling its entire type over that model in one step. It uses elementary amalgamation over successive elementary submodels. The apparent limit obstruction at the end of Section 54 therefore does not settle the reach of the method.

Fix K and b as above. Call a presentation locally bounded in layers if it has:

* generators c_E^j, for nonempty finite index sets E and j<omega;
* a countable family of distinguished generators, fixed by index permutations;
* all generators bounded by 2^b;
* for each finite list P of distinguished generators and n<omega, coherent Borel readers for the complete type over K of P together with all c_E^j for E contained in a finite F and j<n;
* a finite bound h(P,n) such that these readers use only inputs r_D^m with nonempty D contained in F and m<h(P,n).

The last bound is uniform in the size of F. The readers are equivariant, use no empty-set random input, and are consistent almost surely. Complete types of tuples consisting solely of distinguished generators are therefore ground constants. The construction in Theorem 53, with its finitely many distinguished generators at any finite stage, gives such a presentation after taking its countable union. The full countable family of distinguished generators is permitted in this definition because each reader involves only finitely many of them.

**Lemma 55.** Given such a presentation in W and a ground real z, there is another presentation of the same kind which preserves every old complete type and adds a distinguished generator d<2^b coding z. The old indexed generators c_E^j remain the same. No new forcing coordinates are required.

**Proof.** Work first on vertex set omega. Choose increasing finite lists P_n exhausting the old distinguished generators, with P_0 empty. Let B_n be the block consisting of P_n and all indexed generators c_E^j with j<n. Thus B_0 is empty and the blocks exhaust all old generators. On omega each block is a countable list of variables. Let Q_n denote its entire coherent type array over K.

Choose in W a complete type p(d/K) with d<2^b and the standard digits z. Such a type exists by compactness. This supplies a constant, hence local and ergodic, type array R_0 for d and B_0.

Inductively construct an array R_n for d together with B_n, preserving Q_n and the preceding R_m. Require it to use a fixed finite number of input layers in every finite arity. Suppose R_n is available. The joint array

\[
 (\hbox{the input layers used so far},\ R_n,\ Q_{n+1})
\]

is a local equivariant function of finitely many iid input layers. Choose a bound L for all of those layers. Such a bound exists because R_n has the induction property and Q_{n+1} has the bound h(P_{n+1},n+1), uniform in finite arity. This joint array is dissociated and ergodic.

Its two type arrays agree on B_n almost surely. Every such compatible pair has a common type extension on d together with B_{n+1}. To verify this, realize the types and take arithmetic Skolem hulls. The hull of K and B_n is an elementary submodel of both hulls, and their presentations agree on it because their complete types on B_n agree. The elementary amalgamation theorem gives a common elementary extension over that hull. The resulting type preserves R_n, Q_{n+1}, and d<2^b. This is ordinary amalgamation of two elementary extensions over a model, with no claim about amalgamation over an arbitrary parameter set.

The space of these common extensions is a nonempty compact fiber of the complete-type space. All restriction conditions are closed and invariant under index permutations. The probability-lifting, averaging, and extreme-point argument in Lemma 52 therefore gives an ergodic law for a common extension with the specified joint marginal. Apply Lemma 51, preserving both old arrays and the actual old input layers. Use an input layer whose index is strictly larger than every index used by the displayed joint array as its independent sampling layer. This produces R_{n+1}, again with a finite layer bound uniform in arity.

The sampling layer need not be independent of the entire old model. It is independent of the finite-layer joint array used at this step. Some generators in later B_m may code that layer or have types depending on it. When they are introduced, their prescribed old types are included in Q_m, and the same elementary-amalgamation argument applies. No old type is changed to accommodate the new sampling choices.

Take the union of the R_n. Every finite tuple of old generators together with d is covered by one block B_n. Its complete type is fixed at that stage and retains that finite layer bound. Restricting R_n to a smaller finite tuple gives the required new readers. The countably many consistency, agreement, and equivariance assertions hold simultaneously almost surely on the countable index set. Thus the union is a locally bounded presentation, adds d with the required digits, and preserves the entire old presentation. QED.

This proof never reads a new finite-tuple type from all earlier random layers at once. It fixes that type at a finite block stage. The later stages extend it by elementary amalgamation. The reuse of coordinates which occur in unexamined old blocks is allowed because independence is needed only for the joint array at the current stage, and compatibility with those old blocks is subsequently imposed explicitly.

## 56. The finite-coordinate candidate over a CH ground is realizable

**Theorem 56.** Let W satisfy ZFC+CH, let kappa be any infinite cardinal of W, and let V=W[G] add kappa jointly random whole reals. Then

\[
 S_{\mathrm{fin}}^\kappa
 =\bigcup_{F\in[\kappa]^{<\omega}}
       \mathcal P(\omega)^{W[r_\alpha:\alpha\in F]}
\]

is the standard system of a PA model in V. The model can be chosen as a cofinal elementary extension of any prescribed countable nonstandard K in W. It has cardinality max(omega-one,kappa), and all its complete finite-tuple types belong to S_fin^kappa.

**Proof.** Fix K and a nonstandard b in it. Use the countable construction in Theorem 53 to obtain a locally bounded presentation coding every original random coordinate r_E^n, with every generator below 2^b. The Borel maps of this presentation are constructed in W on the countable vertex set omega.

In W enumerate all ground reals as (a_xi:xi<omega-one). Recursively enlarge the presentation so that a distinguished generator d_xi codes a_xi. At stage xi<omega-one, there are only countably many earlier distinguished generators. Apply Lemma 55 to add d_xi while preserving every old type and every original indexed generator.

At a countable limit stage take the union of the preceding presentations. A finite list P of distinguished generators was already present at some earlier stage, and its complete types with the first n indexed generator families have not changed since then. Their finite bound h(P,n) therefore still applies. This proves that the union meets the hypotheses of Lemma 55. All choices and all Borel maps in this omega-one recursion belong to W. There is no choice using the evaluated generic coordinates.

Take the union of the presentations at the final stage omega-one. Although it now has uncountably many distinguished generators, each finite list of them acquired its permanent readers at an earlier countable stage. Every finite tuple type still depends on only finitely many original coordinates. No further application of Lemma 55 is needed at the final stage.

Reindex the actual kappa original coordinates by nonempty finite subsets of kappa times omega, as in Theorem 53, and evaluate all readers. For each finite tuple of labels, each formula, and each restriction or stage-agreement assertion, the possible failure is a ground-coded Borel null event. Joint random genericity avoids every one of these events. Therefore the evaluated types form an actual consistent coherent family over K on all indexed and distinguished generators.

Use compactness and take its arithmetic Skolem hull M over K. Each finite tuple of M is a tuple of terms in finitely many generators. Its complete type is read from one permanent finite-stage type code and so belongs to a finite random factor. In particular,

\[
 \operatorname{SSy}(M)\subseteq S_{\mathrm{fin}}^\kappa.
\]

Every ground real is coded by its d_xi, and every original random coordinate is coded by its unchanged c_E^n. Lemma 25 states that these reals generate S_fin^kappa as a Turing ideal. Closure of a standard system under Turing reducibility and finite joins therefore gives the reverse inclusion.

All generators are below the old 2^b. PA bounds each Skolem function on a finite box of such generators, with a bound in K. Thus K is cofinal in M. The number of generators gives |M|<=max(omega-one,kappa), while its distinct ground and coordinate traces give the opposite inequality. Random forcing preserves the ground cardinals. QED.

This positive result applies in particular to the original setup W models GCH and kappa=omega-two. Consequently that finite-coordinate family is not a Scott Problem counterexample, according to the proof above.

There is no conflict with Proposition 43 or Theorem 53's countable ground-trace bound. The final construction has omega-one many distinguished ground generators and correspondingly omega-one many Borel term patterns. Their constant outputs cover every ground real. There is also no conflict with Proposition 45: the ground model generated by K and the d_xi is cofinal over the countable K, so it is not omega-one-saturated. An entire type over that uncountable ground model need not descend to one finite factor, even though each finite-tuple type does.

### Revised research status

The original counterexample candidate has a positive realization proof. The proof uses the ergodic representation and comparison theorems cited in Section 51, elementary amalgamation, and an omega-one recursion through the ground reals. It does not require GCH beyond CH. These are working proofs and have not received an independent mathematical review.

No ZFC counterexample to Scott's problem has been established. One remaining variant is the finite-coordinate construction when both the ground continuum and the number of random coordinates exceed omega-one. Theorem 47 handles at most omega-one coordinates over an arbitrary ground, while Theorem 56 handles arbitrary numbers of coordinates over a CH ground. Neither theorem handles the variant with both quantities large. Its nonrealizability has not been shown, and the positive results give reason to audit any further negative proposal closely.

The counterexample goal remains active. The manuscripts have not been changed.

## 57. Audit of the relative sampling and amalgamation steps

The preceding user-requested status turn made no mathematical progress. This pass first checked the two load-bearing steps of Theorem 56 against their actual hypotheses. It found no defect in those steps, with the qualifications below. This is a further self-audit, not independent review.

Ackerman's Proposition 2.48 explicitly allows unbounded finite arities, compares two representations of the same entire array law, and removes the empty-set input when both representations are ergodic. Its third clause supplies a transformation using the original iid array and one fresh iid array. Thus Lemma 51 is not using a comparison theorem restricted to graphs, a fixed maximum arity, or merely finite-dimensional marginal distributions. The statement was re-read together with Definition 2.42 and Corollary 2.46.

The permutation qualification in Lemma 51 matters. The comparison maps are initially written on ordered tuples. Sorting by marks from the original singleton inputs makes the transformed variable attached to a finite set independent of how that set is enumerated. For a set of size at least two, the sorting permutation is determined by proper-subset inputs. Consequently it does not affect the conditional measure-preservation assertion for that set's highest-order input pair. Singletons require no sorting. Induction on set size gives an iid transformed array. Each comparison identity holds simultaneously for the finitely many possible orderings, so it remains valid after choosing the ordering by marks. All subsets inherit the same order. Applying the new recipe to this one consistently defined latent array retains its restriction identities and its law.

The measure-lifting argument also retains the hypotheses it needs. The complete-type space and the Cantor input space are compact metrizable spaces. The constraints on a new extension are closed. The old joint distribution is fixed as a measure, so the graph of an old Borel reader need not itself be closed. Averaging over the finite permutation groups preserves that entire old marginal. Any weak limit remains supported on the closed extension constraints. An extreme invariant lift is ergodic because a nontrivial invariant decomposition would project to a decomposition of the ergodic old marginal. Both projected components would equal that marginal and would contradict extremality within the space of lifts.

In Lemma 55, equality of the complete types on B_n identifies the arithmetic Skolem hulls of K together with B_n. These hulls are elementary submodels, since PA has definable Skolem functions. Elementary amalgamation therefore gives a nonempty common-extension fiber for every compatible pair of old types. This does not require an amalgamation property over arbitrary subsets of models.

The final support check is separate from this model-theoretic argument. At block n, the displayed joint array has a single finite input-layer bound valid in every finite arity. A new layer beyond this bound is independent of that joint array. It may already occur in the types of generators in later blocks. Those later types can still be amalgamated over the common elementary hull when their block is reached. Every finite tuple receives its permanent reader at a finite block. No countable join of original coordinates is substituted for one original coordinate.

Primary source for the representation input: Nathanael Ackerman, *Representations of Aut(M)-Invariant Measures*, arXiv:1509.06170v2, Theorem 2.39, Definition 2.42, Corollary 2.46, and Proposition 2.48. https://arxiv.org/pdf/1509.06170

## 58. Collapsing the ground continuum preserves the family but does not descend a realizer

**Proposition 58.** Let W be any ZFC ground, let G add an infinite ground set I of jointly random reals, and put V=W[G]. There is a further forcing extension V[H] which adds no reals, in which the unchanged family S_fin^I is realizable by the construction of Theorem 56. This alone gives no realization in V.

**Proof.** In W let Q be the countably closed collapse of the ground continuum to omega-one. Work with the product of Q and the joint random algebra B_I. The forcing Q adds no countable sequences of ordinals, so it adds neither countable subsets of I nor Borel codes on such subsets. Thus the joint random algebra computed in W[H] is the same forcing as B_I in W, and G is random generic over W[H]. The ground W[H] satisfies CH.

Easton's lemma says that after a ccc forcing, the ground countably closed Q is countably distributive. Hence Q adds no reals over W[G]. Applying the same lemma to each finite-coordinate random algebra shows

\[
 \mathcal P(\omega)^{W[H][r_\alpha:\alpha\in F]}
 =\mathcal P(\omega)^{W[r_\alpha:\alpha\in F]}
 \quad(F\subseteq I\text{ finite}).
\]

The family in Theorem 56, applied over W[H], is therefore the original S_fin^I as a set of reals. Theorem 56 gives its realizer in V[H]. A PA model is additional higher-rank data; preservation of the reals does not put this model in V. No downward absoluteness theorem for this realization statement has been proved here. QED.

For the preservation lemma see Goldstern, Kellner, Mejia and Shelah, *Controlling cardinal characteristics without adding reals*, Lemma 7.1. https://shelah.logic.at/files/211082/online-ready-1166.pdf

This test does not remove CH from Theorem 56. It isolates another instance of the descent problem discussed in Section 18.

## 59. Fixing the ground Turing ideal in advance

Theorem 54 enlarged the countable ground family to include the sampling codes. To test whether that enlargement is necessary, fix a nonempty arithmetically closed Turing ideal C in W before choosing any sampling maps. Define, in a joint random extension,

\[
 S_C^\kappa=
 \{A:\exists z\in C\ \exists F\in[\kappa]^{<\omega}
       \ A\leq_T z\oplus\bigoplus_{\alpha\in F}r_\alpha\}.
\]

**Proposition 59.** For every such C, the family S_C^kappa is an arithmetically closed Scott set, and

\[
 S_C^\kappa\cap\mathcal P(\omega)^W=C.
\]

For infinite kappa it has cardinality max(|C|,kappa). In particular, a prescribed countable C gives a Scott set of cardinality kappa. No enlargement of C is needed for arithmetic closure.

**Proof.** We first give the randomness fact needed for closure. For a ground real z and a real x random over W,

\[
 (z\oplus x)'\leq_T z'\oplus x.
\]

Let U_e be the z-effectively open set of x for which the e-th oracle computation relative to z+x halts. Using z', for every k and e choose a clopen subset V_{e,k} of U_e with

\[
 \mu(U_e\setminus V_{e,k})<2^{-k-e-2}.
\]

Such choices can be made uniformly from z': enumerate finite clopen approximations from below and use z' to test an upper bound on the remaining measure. Put D_k=union_e(U_e minus V_{e,k}). These are ground-coded open sets with measure at most 2^{-k-1}. Their intersection is null. The generic x therefore lies outside some D_k. For that k, membership of x in every U_e is exactly membership in V_{e,k}. This computes the entire jump from z'+x, with the finite integer k built into the reduction. A finite tuple of independent random coordinates is treated as one fair real by computable interleaving.

The definition of S_C gives closure under Turing reducibility and finite joins. If A is computed from z and a finite generic tuple x, then A' is computed from (z+x)', hence from z'+x. Since z' belongs to C, A' belongs to S_C. Thus S_C is arithmetically closed. A jump-closed Turing ideal is a Scott set, since an infinite binary tree has a path computable from the jump of its code.

For the ground intersection, the positive-measure cone argument from Theorem 54 applies without any special construction of C. If ground A is not computable from ground z, then for each functional Phi the Borel set of x satisfying Phi^{z+x}=A has measure zero. Otherwise some cylinder would give the success set conditional measure greater than one-half. For each output bit, approximate the measures of the two disjoint halting-output events from below, relative to z. The one whose conditional measure exceeds one-half gives that bit of A, a contradiction. Every finite generic tuple avoids this ground null set. Hence a ground member of S_C must already be in C. The reverse inclusion is immediate.

There are at most max(|C|,kappa) choices of a ground oracle, finite coordinate set, and Turing functional. Conversely the family contains C and all kappa distinct random reals. Random forcing preserves the relevant ground cardinals. QED.

## 60. The sampling-code requirement is analytic

Here a countable arithmetically closed ideal C is a beta-model if it has the following external correctness property in W: every nonempty analytic set defined with parameters from C has a member in C. Equivalently, for every tree on omega whose code belongs to C, if W has a path through that tree, C contains a path. This is stronger than the binary-tree condition in the definition of a Scott set.

**Lemma 60.** Suppose C has this beta-model property. Suppose the elementary diagram of a countable nonstandard K, a real z, and a code for the old local representation in Lemma 52 belong to C. Then the new local representation supplied by Lemma 52 can be chosen with its code in C. A single real codes all of its finite-arity readers. The new representation still uses only one additional input layer.

**Proof.** Use codes for measurable Boolean functions consisting of rapidly Cauchy sequences of clopen sets. A bit-reader on a fixed finite product of Cantor spaces is coded by clopen sets A_m satisfying

\[
 \mu(A_m\mathbin\triangle A_{m+1})\leq 2^{-m-3}.
\]

The indicators stabilize almost everywhere, and their eventual limit represents the bit-reader. Every measurable Boolean function has such a code. A single real lists the codes for all output bits and all finite arities. Locality is part of the syntax: the reader at arity n has inputs only for nonempty subsets of its n vertices in the prescribed finite number of layers. Nullary readers have no inputs.

The assertion that a proposed code works is arithmetic in that code and the old data. To check this, first note that the measure of any event involving finitely many output bits and raw input bits is computable from their fast codes, with a known error bound. Approximate all of its output bits by their m-th clopen approximations; the sum of their tail errors bounds the error for the event. Equality almost everywhere is therefore an arithmetic condition on codes.

Restriction compatibility, permutation equivariance, agreement with old readers, the prescribed input digits, and the bounds on generators are countable lists of such equalities or probability-zero conditions. Consistency is also of this form. The elementary diagram of K decides whether each finite conjunction of formulas on generator variables has a realization in an elementary extension of K. Every inconsistent finite assignment of formula bits must have probability zero.

In fact the valid codes form an effectively closed subset of Baire space, relative to the old data. A violation of the fast Cauchy bound has a finite witness. Subject to those bounds, a positive measure for a forbidden event is detected when a finite clopen approximation has measure larger than its known error bound. Thus failures can be enumerated from finite parts of the proposed code. The resulting nonempty class is the path set of a tree on omega coded from the old data. There is no asserted bound, belonging to C, on the sizes of the clopen approximation codes along a path. It is therefore not automatically a compact binary-tree problem to which the Scott property applies.

Consequently the existence of a suitable new code is a Sigma-one-one assertion with parameters in C. Lemma 52 proves it true in W. The beta-model property supplies a witness code in C, and arithmetic absoluteness verifies that it is an actual representation with the required properties. No assertion that C itself proves the representation theorem is needed. QED.

The fast codes also control evaluations at generic inputs. If a bit-code a is evaluated on a finite generic input tuple x, every relevant clopen sequence stabilizes. Its sequence of eventual values is computable from (a+x)'. By Proposition 59 this belongs to S_C when a belongs to C. Thus the use of codes in Lemma 60 gives exactly the finite-coordinate Turing bound needed below.

**Theorem 61.** Let W satisfy ZFC and let C be a prescribed countable arithmetically closed beta-model in W. For every infinite ground cardinal kappa, S_C^kappa is the standard system of a PA model of cardinality kappa in the joint random extension. Every complete finite-tuple type of that model belongs to S_C^kappa. The model can be chosen cofinal over any prescribed countable nonstandard K whose elementary diagram belongs to C.

**Proof.** Fix such a K and a nonstandard b in K. A suitable K exists by the usual Henkin construction inside the Scott set C. In W enumerate C as (z_n:n<omega). This enumeration need not have its code in C.

Run Theorem 53's construction, but at stage n use Lemma 60 to choose the entire new representation code in C. The old representation code, the diagram of K, and z_n form a finite tuple of parameters from C. Hence the beta-model property applies at that stage without requiring a code for the enumeration of C. Add d_n coding z_n, and add c_E^n coding the current layer r_E^n. The next original layer supplies the fresh sampling inputs. The chosen representation code covers all finite arities and still has the fixed finite input-layer bound required by Theorem 53.

Evaluate on the generic coordinates and take the arithmetic Skolem hull M of K and the resulting generators. The generic avoids each ground-coded null failure event. Every finite tuple of generators, and hence every finite tuple of M, has its complete type given by one reader with code in C and finitely many original inputs. The evaluation observation after Lemma 60 and Proposition 59 put that type in S_C. In particular, SSy(M) is contained in S_C.

Every member of C is coded by some d_n, and every original random coordinate is coded by some c_E^n. Closure of standard systems under Turing reduction and finite joins gives the reverse inclusion. The cofinality and cardinality arguments are those of Theorem 53. QED.

This extends Theorem 54 from a suitably enlarged countable ground family to every prescribed countable beta-model C. It does not prove the assertion for every countable arithmetically closed Scott set.

## 62. A specific smaller candidate and the remaining question

Let t=Th(N), and in W fix

\[
 C_0=\{A:\exists n<\omega\ (A\leq_T t^{(n)})\}.
\]

This is the countable ideal of reals arithmetical in true arithmetic. Proposition 59 proves that S_{C_0}^{omega-two} is an arithmetically closed Scott set of size aleph-two, with ground intersection exactly C_0, after adding omega-two jointly random reals over W. One may still take W to satisfy GCH.

Theorem 56 realizes a larger family containing all ground reals. It does not realize this prescribed smaller standard system. Theorem 54 permits enlarging C_0 and therefore also leaves this instance unsettled.

Theorem 61 does not cover C_0. The analytic assertion that there exists a real coding the entire finite-jump hierarchy of t is true in W. Its unique hierarchy has code

\[
 J=\bigoplus_{n<\omega}t^{(n)}.
\]

No member of C_0 computes J: if J were computable from t^{(m)}, then t^{(m+1)} would be computable from t^{(m)}, contradicting strictness of the jump. Thus C_0 fails the beta-model witness property. The same argument shows that S_{C_0} still omits this ground hierarchy code. This omission alone is not a PA obstruction; countable Scott sets with this omission are already realizable.

The next concrete question is whether the relative representations in Lemma 52 can be chosen so that their individual finite-tuple readers have codes arithmetical in t, while coding every original random coordinate. A positive answer would eliminate this smaller candidate too. A negative answer would still need an argument applying to every PA realizer, not just to the sampling construction.

There is relevant but insufficient computability evidence. Ackerman, Avigad, Freer, Roy and Rute's *On the computability of graphons*, especially the summary of results and Theorem 4.4, supplies jump bounds for changing representations of exchangeable graphs. It does not give the relative, unbounded-arity, prescribed-input comparison required here. No inference from the graph case to that stronger assertion has been made. https://www.cfreer.org/papers/AAFRR-comp-graphons.pdf

The current positive boundary is therefore more precise. The original full finite-coordinate candidate over CH has a working realization proof. A prescribed countable beta-model of ground codes also gives a realizable family for any number of random coordinates. The explicit C_0 instance and the original construction over grounds with large continuum remain unresolved. Neither has a nonrealizability proof. No ZFC counterexample has been established, the goal remains active, and the manuscripts are unchanged.

## 63. Finite random extensions preserve analytic truth over the fixed ideal

The restricted families have a further property that helps test the coding question. Here functions from omega to omega are identified with codes for their graphs.

**Proposition 63.** Let C be any ground arithmetically closed Turing ideal. Every function in S_C^kappa is eventually dominated by a function in C. Moreover, for every tree T on omega with code in C,

\[
 [T]\cap S_C^\kappa\ne\varnothing
 \quad\Longleftrightarrow\quad
 [T]\cap C\ne\varnothing.
\]

Consequently (omega,C) and (omega,S_C^kappa) agree on Sigma-one-one statements with parameters from C. Neither structure is asserted to be a beta-model of the full ground or extension.

**Proof.** Suppose f=Phi^{z+x} is total, where z belongs to C and x interleaves finitely many original random coordinates. For n and k let U_{n,k} be the z-effectively open set of inputs y on which Phi^{z+y}(n) halts with value at least k. For fixed n these sets decrease to the empty set as k tends to infinity, so their measures tend to zero. The measures are uniformly computable from z'. We may therefore choose a z'-computable function g with

\[
 \mu(U_{n,g(n)})<2^{-n-2}.
\]

The limsup of these ground open sets is null, by the summable measure bound. Random genericity gives f(n)<g(n) for all sufficiently large n. Since z' belongs to C, so does g. Increasing g at the finitely many exceptional arguments gives a pointwise bound in C as well. If no coordinates occur, f already belongs to C and the assertion is immediate.

Now let f in S_C be a path through a C-coded tree T, and let g in C bound f pointwise. The subtree consisting of the s in T with s(i)<=g(i) for all i<|s| is infinite, finitely branching, and coded in C. The Scott property supplies a path in C. The converse is inclusion. The usual tree normal form for analytic formulas gives the last assertion. Arithmetic closure ensures that any auxiliary witness functions in this normal form can be formed in the relevant ideal. QED.

Applied to Lemma 60, this has a concrete consequence. If an extension-code class is defined from old data in C and has no code in C, then it has no code in S_C either. Allowing the whole representation code to depend on finitely many original random coordinates cannot supply the missing witness. One must still determine whether any extension-code class arising in our PA construction actually lacks a C_0 witness. Even such an example would obstruct that construction only; a proof excluding every PA realizer remains necessary for the main goal.

One broader representation theorem was also checked. Towsner's *An Aldous--Hoover Theorem for Radon Distributions*, Theorem 4.1, permits nonmetrizable output spaces, but its input probability spaces need not be standard Borel or separable. Section 3.1 explains the separable reduction in the usual case. Thus it does not, by itself, represent types over an arbitrary uncountable ground model using finitely many original whole random reals. No CH-free conclusion is drawn from it here. https://arxiv.org/pdf/2306.03057

This pass adds the audit, Propositions 58--59 and 63, Lemma 60, and Theorem 61. The specific C_0 candidate is now verified to be a Scott set with the stated ground intersection and analytic conservation property. Its realization or nonrealization at aleph-two is still open in these notes. The full ZFC counterexample goal remains active.

## 64. An effective relative representation using fresh input bits

The preceding pass made progress through Theorem 61 and Proposition 63. The current pass first tested whether the omitted jump hierarchy could obstruct an arbitrary PA realizer. No such implication was found: even a countable PA model can have standard system C_0. The following positive argument instead addresses the representation-code issue directly.

We retain the countable index set omega when constructing laws. Every output bit has a specified finite set of index vertices, and the array language and these supports are recursively presented. The input array U consists of a fixed finite number of iid fair Cantor layers, indexed by nonempty finite subsets of omega. There is no empty-set input. A code for a local measurable representation lists the fast clopen approximations from Lemma 60 for every output bit and every finite arity.

**Theorem 64, effective relative representation.** Let mu be a dissociated exchangeable law for (U,Y), where U has the stated iid distribution and Y is a countable array of Boolean output coordinates of finite arities. Suppose h computes all finite-cylinder probabilities of mu. There is a local representation

\[
 Y=f(U,V)
\]

with the prescribed joint law mu, where V is one fresh iid Cantor layer. The entire fast-approximation code for f can be chosen computable from h'. Locality means that an output on F uses only U_D and V_D for nonempty D contained in F. The assertions include arbitrary finite arities simultaneously.

**Proof.** Let K_mu be the space of laws nu for (U,V,Y) satisfying:

1. the (U,Y)-marginal is mu;
2. the (U,V)-marginal is the product iid input law;
3. nu is exchangeable and dissociated.

The fresh V is not required to be independent of Y. Independence from Y gives one initial member mu times the iid V law, but the later couplings need not have that extra property.

The space K_mu is nonempty and compact. It is also effectively closed in a computably compact space, relative to h. One can code a probability measure on the countable Cantor product by the probabilities of all basic clopen cylinders. Normalization and additivity are closed linear equations. The two marginal conditions are closed equations with h-computable right-hand sides. Invariance gives further equations. Dissociation is expressed by

\[
 \nu(A\cap B)=\nu(A)\nu(B)
\]

for cylinders on disjoint finite sets of vertices, including nullary data. These are closed polynomial equations. Their conjunction has an effectively closed inverse image in the compact binary space coding all the probabilities. Thus nonemptiness after imposing finitely many additional effective closed probability inequalities can be decided using h'.

We need a density property stronger than weak approximation. Fix nu in K_mu and N<omega. Apply Lemma 51 to nu, preserving the actual iid inputs (U,V). With one further independent layer Z, it gives a local representation

\[
 Y=g(U,V,Z)
\]

of this entire law. For every nonempty finite index set E, split a single fresh fair real v_E into two fair reals v_E^* and z_E as follows. The first N bits of v_E^* are the first N bits of v_E. Interleave the remaining bits of v_E into the remaining bits of v_E^* and all the bits of z_E. Then (v_E^*,z_E) has product fair distribution, independently at different E and independently of U.

Define the new output by g(U,V^*,Z), as a function of (U,V). This gives another member nu_N of K_mu, now with Y a local function of U and V. Moreover, nu_N and nu agree on every event determined by U, Y, and the first N bits of each V_E. In particular, the following finite requirements are preserved exactly, provided N includes all V-bits used by their clopen sets:

\[
 \nu\bigl(Y_j\ne\mathbf 1_A(U,V)\bigr)\leq\epsilon.
\]

The fixed (U,Y)-marginal is unchanged. The actual V remains iid and independent of U. Exchangeability and dissociation follow from the local representation with no empty-set input. These facts verify membership in K_mu; independence of V from Y is neither needed nor claimed.

Now enumerate all pairs (j,m), where j denotes an output bit at its canonical finite tuple and m is an approximation level. At the corresponding step, choose a clopen set A_{j,m} on that bit's permitted local input coordinates and impose

\[
 \nu\bigl(Y_j\ne\mathbf 1_{A_{j,m}}(U,V)\bigr)
       \leq 2^{-m-6}.                         \tag{64.1}
\]

Require the finite list of conditions chosen so far to remain feasible in K_mu. Such a choice always exists. Start with any law satisfying the earlier finite list, apply the preceding bit-splitting construction with N large enough to preserve that list, and approximate its new local measurable bit by a clopen set with error strictly below 2^{-m-6}.

Enumerate the possible clopen sets and use h' to decide feasibility. The preceding argument proves that this search terminates. All choices, across all j and m, are therefore computable from h'.

By compactness, some nu_infinity in K_mu satisfies every condition (64.1). Since its input marginal is the fixed product measure lambda,

\[
 \lambda(A_{j,m}\mathbin\triangle A_{j,m+1})
 \leq 2^{-m-6}+2^{-m-7}<2^{-m-3}.
\]

Thus the chosen clopen sets are valid fast codes. Their indicators stabilize almost everywhere, and their limits agree with Y_j almost surely under nu_infinity. Exchangeability gives the same agreement for each relabeling of the canonical tuple. There are only countably many such instances on omega, so they hold simultaneously almost surely. The resulting local function f has the prescribed joint law mu. Its full code is the h'-computable sequence constructed above. QED.

The proof uses Lemma 51 for existence, not an effective version of that lemma. Effectivity comes from the compact space of couplings and the ability to preserve any finite list of input-bit requirements while inserting the additional sampling layer into unused bits. No original whole coordinates are joined or identified in the final forcing construction. The auxiliary splitting occurs inside the measurable reader for its one fresh whole-real input.

## 65. Coding extensions inside any arithmetically closed Scott set

**Lemma 65.** In Lemma 52, suppose the elementary diagram of K, the old fast representation code, and the real z all belong to an arithmetically closed Scott set C in W. The new representation code can be chosen in C. No beta-model hypothesis is required. The same assertion holds for the common-type extension step in Lemma 55 whenever its old readers have codes in C.

**Proof.** First consider Lemma 52. The space of dissociated invariant probability lifts satisfying the prescribed old marginal, type consistency, the bounds, and the requested standard digits is nonempty by that lemma's compact lifting and ergodic-extreme-point argument. It is an effectively closed subset of a computably compact measure space, relative to the finite join h of the old data. This is the same probability-coordinate coding as in Theorem 64. The elementary diagram of K decides which finite type assignments are inconsistent. The old marginal probabilities are computable from the fast reader code, by approximating each finite list of output bits with its clopen readers and summing the error bounds.

The Scott property therefore supplies a code for one such law in C. Equivalently, one may choose a code computable from h' by following an infinite branch through its compact probability-code tree. Apply Theorem 64 to this law, preserving the actual old input layers. Its code and its jump belong to C, so the new local fast representation code belongs to C. Its law preserves every old type and codes the required old inputs and z. One additional input layer suffices. This argument gives an upper bound of two jumps of the original combined data if a uniform bound is desired.

For Lemma 55, the specified joint law of the current block R_n, the next old block Q_{n+1}, and their finitely many raw input layers is computable from the finite join of their reader codes. The desired common-type relation is effectively closed over the elementary diagram of K. Elementary amalgamation over the common Skolem hull makes its fibers nonempty. The invariant lifting argument again supplies a nonempty compact class of dissociated lifts. Choose its law in C and apply Theorem 64. Thus the next block reader can also be chosen in C. QED.

This answers the code-selection question for C_0 raised in Sections 62--63. Proposition 63 remains valid. The extension-code classes considered here already have witnesses in C_0, so no new analytic witness is being supplied by the random coordinates.

## 66. Realization for any ground arithmetic ideal of size at most omega-one

**Theorem 66.** Let W satisfy ZFC, let C be a nonempty arithmetically closed Turing ideal in W with W-cardinality at most omega-one, and let kappa be any infinite ground cardinal. In the joint random extension by kappa whole reals, the family S_C^kappa from Proposition 59 is the standard system of a PA model M. The model has cardinality max(|C|,kappa), and every complete finite-tuple type of M belongs to S_C^kappa. It can be chosen as a cofinal elementary extension of any prescribed countable nonstandard K in W whose elementary diagram belongs to C.

**Proof for countable C.** Enumerate C externally in W as (z_n:n<omega). Run the construction of Theorem 53, using Lemma 65 at each stage. Every stage's entire representation code belongs to C, every original random input is coded at the next stage, and d_n codes z_n. Every complete finite-tuple type is evaluated from one of these C-coded readers and finitely many original random coordinates. Lemma 60's evaluation argument and Proposition 59 place it in S_C. The standard system contains all of C and all original coordinate reals, so it is exactly S_C. All generators are bounded by the fixed old 2^b, giving cofinality over K. The number of generators and distinct traces gives the cardinality assertion.

**Extension to |C|=omega-one.** Start with the same countable construction, coding every original coordinate, with a fixed recursive real in place of the enumeration of C. Maintain the locally bounded presentations from Section 55 with this additional property: for every finite list P of distinguished generators and n<omega, the entire reader for that block, in all finite arities, has a code in C. The initial presentation has this property because every finite block occurs in one stage of the countable construction.

In W enumerate C as (z_xi:xi<omega-one). At stage xi there are only countably many earlier distinguished generators. To add d_xi coding z_xi, run Lemma 55's block construction. Its initial bounded complete type p(d_xi/K) can be chosen in C by the Scott property. At each finite block, Lemma 65 chooses the new reader in C from the previous block and the next old block. Both have codes in C, and only their finite join is needed. The union over the blocks preserves the additional property: a reader for any finite list of generators is a restriction of one block reader, with finitely many integer indices built into that restriction.

At a countable limit stage, each finite list P already appeared earlier. Its permanent reader and finite input-layer bound persist, with the same code in C. Hence the induction continues through omega-one. At the final union, every finite tuple still has a permanent reader coded in C; no code for the whole uncountable collection is asserted to belong to C.

Evaluate the readers at the actual generic inputs. Each possible failure of a finite consistency or compatibility assertion is a ground-coded null event, so all required instances hold. Form the arithmetic Skolem hull over K. The evaluation argument again gives SSy(M) contained in S_C, while the coding generators give the reverse inclusion. Boundedness and cardinality are as in the countable case. QED.

In particular, Theorem 66 realizes the explicit C_0-based candidate of Section 62, including at kappa=omega-two. It also recovers Theorem 56 by taking C to be all ground reals when W satisfies CH. It removes the beta-model hypothesis from Theorem 61 and permits prescribed ground ideals of size omega-one as well.

## 67. Audit points and remaining counterexample search

The new argument depends on four specific facts.

* The laws used in the feasibility search form a compact effectively closed class. Dissociation is imposed by finite-cylinder polynomial identities; it is not treated as a general ergodicity condition on an arbitrary group action.
* The fresh layer is independent of the old input marginal, but may be correlated with the new output. Requiring independence from the new output would invalidate the approximation construction.
* Each finite list of clopen approximations uses only finitely many bits of the fresh layer. The splitting preserves these bits exactly and leaves the complete old input layers unchanged.
* Complete finite-tuple types use finitely many whole input coordinates. The countable approximation code is a ground real in C; it is not a countable collection of new forcing coordinates.

These points were checked in the proofs above. The results remain working deductions awaiting independent mathematical review.

The small-ground-ideal route has therefore produced another positive theorem, not a ZFC counterexample. The full finite-coordinate family over a ground with continuum greater than omega-one remains outside Theorem 66 when more than omega-one random coordinates are added. Here the ground ideal itself has size greater than omega-one, and Lemma 55 cannot exhaust all earlier distinguished generators in countably many blocks. No replacement for that step, and no obstruction to an arbitrary PA realizer in that case, has been proved.

The counterexample objective is unchanged. This pass adds Theorem 64, Lemma 65, and Theorem 66; it does not establish a negative answer to Scott's problem. The goal remains active and the manuscripts are unchanged.

## 68. Relative binary diagonal avoidance requires a ground jump

The preceding turn was a status report and made no mathematical progress. This pass examined the large-ground case and a possible alternative with a ground Scott set that is not arithmetically closed. The latter alternative has an elementary obstruction: its finite-random Turing closure is not a Scott set at all.

Write DNC_2(a) for the class of total functions f:omega -> {0,1} such that f(n) differs from Phi_n^a(n) whenever the latter converges. If the diagonal computation has a value other than 0 or 1, this imposes no further condition. This class is nonempty and is the path set of an a-computable infinite binary tree, using bounded computation at each tree level.

**Lemma 68.** Let z and w be reals with z <=_T w, and let x and y range independently over fair Cantor space. The variable y can be omitted, or can code finitely many additional independent fair reals. If

\[
 \mu\{(x,y): \Gamma^{w\oplus x\oplus y}
                    \text{ is a member of }\mathrm{DNC}_2(z\oplus x)\}>0
                                                        \tag{68.1}
\]

for a Turing functional Gamma, then z' <=_T w.

**Proof.** Let E be the success set in (68.1). It is Borel. By the density theorem, choose a basic product cylinder B on which E has conditional measure greater than 3/4. The code for B and the index for Gamma will be fixed finite constants in the reduction to w. There is no claim that these constants can be found uniformly from z and w.

There is a computable map e -> j(e) with the following property. The oracle program with index j(e), with oracle z+x and on any input, first simulates Phi_e^z(e). If that computation halts at stage t, the program reads x(t) and returns that bit. Consequently,

\[
 \Phi_e^z(e)\downarrow\text{ at stage }t
 \quad\Longrightarrow\quad
 \Phi_{j(e)}^{z\oplus x}(j(e))=x(t).             \tag{68.2}
\]

For each e, enumerate, using w, the halting cylinders on which Gamma^{w+x+y}(j(e)) returns 0 or 1. The two halting events are disjoint. Their union has conditional measure greater than 3/4 on B, since it contains E intersect B. Therefore a search relative to w finds finite unions of such cylinders O_e^0 and O_e^1 whose union O_e has conditional measure greater than 1/2 on B. Keep the finite computation transcripts used to obtain these cylinders.

Let N_e be larger than every index of an x-bit mentioned in B or in those transcripts. The function e -> N_e is computable from w. Suppose Phi_e^z(e) first halted at some stage t >= N_e. On O_e^v, the output of Gamma is v, and all conditions defining O_e^v intersect B are independent of the unused bit x(t). Hence

\[
 \mu\bigl(O_e^v\cap\{x:x(t)=v\}\mid B\bigr)
       =\tfrac12\mu(O_e^v\mid B).
\]

By (68.2), every point counted on the left is a failure of diagonal avoidance. Summing over v=0,1 gives

\[
 \mu(B\setminus E\mid B)
       \geq\tfrac12\mu(O_e\mid B)>\tfrac14,
\]

contrary to the choice of B. Thus any halting computation Phi_e^z(e) halts before N_e. Since z <=_T w, the oracle w can run that simulation for N_e steps and decide whether it halts. This computes z'. QED.

The proof allows extra independent random coordinates in the computing oracle. The diagonal program uses a sufficiently late bit of the one distinguished coordinate x. The finite approximations to Gamma may read any of the auxiliary coordinates; that does not affect independence of this late x-bit.

**Generic consequence.** Work in a ZFC ground W, with z,w in W and z <=_T w. If a finite jointly random tuple (x,y) over W satisfies

\[
 \exists f\leq_T w\oplus x\oplus y\quad
               f\in\mathrm{DNC}_2(z\oplus x),
\]

then z' <=_T w. For the index of the actual computation, the success event has a Borel code in W. A random generic cannot belong to a ground-coded null event, so Lemma 68 applies. This uses no uniform choice of the functional or the density cylinder.

Conversely, if z' <=_T w, then w+x computes such a function whenever x is random over W, by the generalized-low computation (z+x)' <=_T z'+x from Proposition 59. Thus the ground jump exactly characterizes this relative diagonal-avoidance ability for generic random inputs.

## 69. Arithmetic closure is necessary for the finite-random family

We now allow C to be any nonempty ground Turing ideal, without assuming that it is a Scott set or that it is arithmetically closed. Define S_C^kappa by the same finite-join formula as in Section 59.

**Theorem 69.** Let W satisfy ZFC, let C in W be a nonempty Turing ideal, and let kappa be a nonzero ground cardinal. In the joint random extension by kappa whole reals, the following are equivalent:

1. S_C^kappa is a Scott set.
2. C is closed under Turing jump.
3. S_C^kappa is an arithmetically closed Scott set.

If z belongs to C but z' does not, there is an explicit infinite binary tree in S_C^kappa with no path in S_C^kappa.

**Proof.** Only 1 implies 2 is new. Fix one original random coordinate x=r_alpha, and take z in C. The real a=z+x belongs to S_C. If S_C is a Scott set, it contains a path f through the a-computable binary tree for DNC_2(a).

By definition of S_C, some v in C and some finite coordinate set F satisfy

\[
 f\leq_T v\oplus\bigoplus_{\beta\in F}r_\beta.
\]

Put w=v+z, which belongs to C, and include alpha in F if necessary. Designate r_alpha as x and collect the remaining coordinates of F as y. The generic consequence of Lemma 68 gives z' <=_T w. Downward closure of C yields z' in C. Since z was arbitrary, C is closed under jump.

If C is closed under jump, Proposition 59 shows that S_C is closed under jump as well: a reduction to z and a finite random tuple has its jump reducible to z' and the same tuple. A jump-closed Turing ideal has the Scott property. This proves 2 implies 3; 3 implies 1 is immediate.

For the explicit failure when z' is absent from C, use the tree for DNC_2(z+r_alpha) just considered. A path in S_C would give a v in C and hence z' <=_T v+z, which is impossible. QED.

The generic argument avoids each ground-coded null success event separately. It does not assert that an uncountable union of these null events is null. The ground ideal can have arbitrary cardinality.

**Corollary 69a, combined with the working realization theorem.** If |C|^W <= omega-one and kappa is infinite, then S_C^kappa is the standard system of a PA model if and only if C is arithmetically closed. Necessity follows from Theorem 69 and the Scott property of PA standard systems. Sufficiency is Theorem 66, whose representation and amalgamation inputs still await independent review.

## 70. Consequences for the counterexample search

The new result prevents one tempting change to the candidate. Choosing a countable Scott set C that omits a jump does not give a smaller Scott set after taking its finite-random Turing closure. The explicit tree in Theorem 69 already witnesses failure of the Scott property. Arithmetic closure in Proposition 59 was therefore necessary for this definition of S_C, rather than just a requirement of the later realization proof.

This does not imply that every Scott subfamily of S_fin has an arithmetically closed ground intersection. A member of such a subfamily can have a ground Borel reader whose code is not in the subfamily. Theorem 69 uses the stronger hypothesis that every member is Turing reducible to finitely many random coordinates together with an oracle from the prescribed ground ideal C. No conclusion about arbitrary Scott subfamilies is drawn.

The large-ground case remains open here. For the full family, C=P(omega)^W is already arithmetically closed, so Theorem 69 gives no nonrealizability obstruction. The first unresolved instance still has ground continuum omega-two and omega-two random coordinates. The nonseparability concern examined during this pass also gives no such obstruction: the complete-Boolean-algebra extension argument in Section 45 can give a separable law for one new coding element over an uncountable ground model. Compatibility across all finite-coordinate pieces is the unresolved step.

This pass adds Lemma 68, Theorem 69, and Corollary 69a. The new density proof was checked for extra random inputs, the nonuniform finite cylinder, the effective convergence search, and the distinction between individual null events and their uncountable union. It remains a working deduction, with no claim of bibliographic novelty. No ZFC counterexample is proved, the goal remains active, and the manuscripts are unchanged.

## 71. Realization from finite Cartesian-product genericity

The preceding user-requested status turn added no mathematics. This pass tests the finite-coordinate family in a countable-support Sacks product. Proposition 12 assumed genericity for a finite-support product, so it did not directly cover this case. The following transfer argument supplies the missing step.

**Theorem 71.** Let W be a ZFC ground, let J be an infinite set in W, and let Q in W be a forcing poset with a greatest element. Suppose that, in W, for every q in Q there is a poset isomorphism from Q onto the cone Q below q. Let V be a ZFC outer model containing a family (H_i:i in J) such that, for every finite F contained in J, the product filter H_F is generic over W for the ground Cartesian product Q^F. Then, in V,

\[
 \mathcal S=\bigcup_{F\in[J]^{<\omega}}
                    \mathcal P(\omega)^{W[H_F]}
\]

is the standard system of a PA model. Its complete finite-tuple types may also be required to belong to S. The whole family need not be generic for the finite-support product.

**Proof.** All forcing names in the preparation below belong to W. Write P for the finite-support Cartesian product Q^J. First use P only to prepare coherent real names; do not try to evaluate arbitrary P-names at the given family H.

Consider the generalized Cohen symmetric model N for P, with finite coordinate permutations and finite supports. The BPI theorem used in Proposition 12 implies that N contains a PA model K together with a function c assigning to each real A of N an element c(A) of K with standard binary trace A. Indeed, the compactness construction in Proposition 12 supplies a model in the language with a constant for each such A. Its constant-interpretation function is the required c, so no additional choice function is being assumed.

Choose hereditarily symmetric names for K and c, and a condition p which forces this assertion in the symmetric model. Choose a finite E containing the supports of these two names and the support of p. In particular, p belongs to P_E. The assertions that K is a PA model and that c assigns the prescribed standard digits to any given finite-factor real remain true in the full forcing extension. First-order satisfaction in this set-sized structure is absolute between the symmetric model and that extension.

For each finite F, use the set of canonical P_F-names for reals given by sequences of Boolean values in RO(P_F). These names are forced to be reals by the greatest condition, and their values include every real of every P_F-generic extension. Let Lambda be the ground set of labels (F,sigma) for all these names. Different labels are allowed to have equal values.

Fix a recursive definitional Skolem expansion of PA. For each finite ordered tuple of labels \(\bar\ell\), with associated real names \(\bar\sigma\), form a P-name for

\[
 D_{\bar\ell}
   =\operatorname{tp}_{K}\bigl(c(\sigma_0),\ldots,c(\sigma_{m-1})\bigr).
                                                        \tag{71.1}
\]

Use the canonical Boolean name for the truth value of each formula, intersected with p; outside p, use a fixed default real. This defines a name forced to be a real everywhere, including where K or c does not have the required properties. The name is fixed by every coordinate permutation fixing

\[
 B_{\bar\ell}=E\cup\bigcup_{j<m}F_j
\]

pointwise.

Here is the support fact needed for (71.1). If a Boolean value b in RO(P) is fixed by all finite coordinate permutations fixing a finite B, then b belongs to the canonical complete subalgebra RO(P_B). To see this, suppose r forces b. If r restricted to B did not force b, take s below that restriction forcing its negation. Move the finitely many coordinates of r outside B away from the support of s by a finite permutation fixing B. The moved condition still forces b and is compatible with s, a contradiction. Therefore r restricted to B already forces b. Applying the same argument to the complement of b shows that b is determined in P_B.

Apply this fact to every bit of (71.1). We obtain a canonical P_{B_{bar ell}}-name for D_{bar ell}. Under p these real names satisfy all the following requirements:

* Each D_{bar ell} is a complete consistent type in the fixed Skolem language over PA.
* Restricting, permuting, or repeating entries in a tuple has the corresponding effect on its type.
* For a one-label tuple, the standard digits prescribed by its type are the bits of the real sigma.

Each particular requirement is an arithmetic assertion about finitely many of these real names, or a scheme of such assertions. For example, consistency says that no finite subset has a formal contradiction. All the names in any one instance belong to a common finite factor P_B with E contained in B. Since P is P_B times its remaining-coordinate factor and arithmetic truth about these reals is absolute under further forcing, p already forces this instance in P_B. Thus these prepared requirements can be evaluated using finite-factor genericity alone.

There is still a condition to meet: the given family H need not contain p. Finite-product genericity does not imply that H meets every dense subset of the full finite-support product. Use the cone hypothesis to address this directly. For each i in the support of p, choose in W an isomorphism

\[
 \theta_i:Q\longrightarrow Q\mathord\downarrow p(i).
\]

Replace H_i by the upward closure H'_i of theta_i[H_i], and leave all other H_i unchanged. Each finite product H'_F is W-generic for Q^F, since the product of the relevant isomorphisms maps Q^F onto a cone in Q^F. Moreover,

\[
 p\in H'_E,\qquad W[H'_F]=W[H_F]
              \quad\text{for every finite }F.             \tag{71.2}
\]

The second equality follows because the coordinate isomorphisms and their inverses belong to W. This replacement therefore leaves S unchanged.

Evaluate D_{bar ell} in its finite factor at H'_{B_{bar ell}}. Every requirement just listed holds, because the relevant finite-factor generic contains p. The resulting complete types form a coherent family for constants indexed by Lambda. Any finite set of their sentences lies in one of these consistent finite-tuple types. Compactness in V gives a model of their union; take the Skolem hull of the named constants.

Every element of this hull is a Skolem term in finitely many constants. Its standard binary trace is computable from their complete type D_{bar ell}, so it belongs to W[H'_{B_{bar ell}}] and hence to S. Conversely, every A in S is the value of some finite-factor real name at H', by (71.2), and its corresponding constant has standard trace A. The hull consequently has standard system exactly S. Complete types of arbitrary finite tuples of terms are also computable from the type of the finite list of constants occurring in those terms, which proves the final assertion. QED.

The external input is the generalized Cohen-model BPI theorem, not an assertion that BPI holds in a symmetric model of the actual outer forcing. The precise source was checked again: Brian Ransom, *Characterizations of the Boolean Prime Ideal Theorem in Models Without Choice*, Definition 2.5.2 and Corollary 4.2.17, the latter attributed to Stefanovic.
https://escholarship.org/content/qt0b35t7sd/qt0b35t7sd.pdf

## 72. The finite-coordinate family in a countable-support Sacks product

**Corollary 72.** Let W satisfy ZFC, let J be any infinite ground set, and let G be generic for the countable-support product of J copies of the ground Sacks poset. Let s_i be its coordinate Sacks reals. Then, in W[G],

\[
 \bigcup_{F\in[J]^{<\omega}}
          \mathcal P(\omega)^{W[s_i:i\in F]}
\]

is the standard system of a PA model. No CH assumption on W is needed.

**Proof.** Present Sacks conditions as nonempty perfect closed subsets of Cantor space, ordered by inclusion. For each condition T, choose in W a homeomorphism h_T from Cantor space onto T. The map A to h_T[A] is a poset isomorphism from the Sacks poset onto its cone below T. The inverse maps perfect closed subsets of T to perfect closed subsets of Cantor space.

For every finite F, the countable-support product splits as the Cartesian product of Q^F and the countable-support product on J minus F. Consequently the coordinate filters on F are generic over W for the ground Cartesian product Q^F. They generate the same intermediate model as their coordinate Sacks reals. Apply Theorem 71. QED.

For the standard countable-support product setup, see Stefan Geschke and Sandra Quickert, *On Sacks forcing and the Sacks property*, the discussion of products and coordinate complete embeddings.
https://www.math.uni-hamburg.de/home/geschke/papers/OnSacks_main.pdf

The same proof applies to any other support convention for which all finite coordinate projections are complete and the factors satisfy the cone hypothesis. It makes no assertion about iterations that recompute Sacks forcing at successive stages.

The joint random-algebra candidate is not covered. Already for two coordinates, genericity for the Cartesian product of the ground random poset differs from joint measure-algebra genericity, as shown in Proposition 12. Theorem 71 requires the former. Thus it does not repair the unresolved large-ground random construction.

The proof was checked at four possible failure points: the compactness model includes its constant-interpretation function; only finite-factor real names are evaluated at H'; every use of p takes place in a factor containing E; and the coordinate replacements preserve each finite-factor extension, not merely individual genericity. This remains a working deduction awaiting independent review. It excludes another natural candidate construction, but supplies no obstruction to an arbitrary PA realizer in the remaining random case. No ZFC counterexample is proved and the manuscripts are unchanged.

## 73. A regular Cohen subforcing of the finite-random Boolean algebra

The preceding turn made progress by adding Theorem 71 and Corollary 72. This pass returned to the random candidate. The attempt to obtain countable parameter codes from an arbitrary PA realizer still encounters the limitation recorded after Lemma 44. The following restrictions on ultrafilter constructions can, however, be proved directly.

Let V=W[G] be the joint random extension indexed by an infinite ground set I, let W_F=W[r_i:i in F], and let S=S_fin. Regard each r_i as a subset of omega. Write

\[
 r_i^1=r_i,\qquad r_i^0=\omega\setminus r_i,\qquad
 B_s=\bigcap_{i\in\operatorname{dom}(s)}r_i^{s(i)}
       \quad\bigl(s\in\operatorname{Fn}(I,2,{<}\omega)\bigr).
\]

The empty intersection is omega. The finite-function forcing is ordered by extension.

**Lemma 73.** If a is an infinite subset of omega in W_F, K is a finite subset of I disjoint from F, and eta:K -> 2, then

\[
 a\cap B_\eta\text{ is infinite}.                         \tag{73.1}
\]

In particular, every infinite member a of S is split by r_i for every i outside some finite F.

**Proof.** Over W_F, the coordinates in K are jointly random. Along the infinite set a, their prescribed joint bit pattern has independent probability 2^{-|K|} at each integer. The event that this pattern occurs only finitely often on a is a W_F-coded null Borel set. The generic tuple avoids it. Apply the assertion to the two singleton patterns to obtain splitting. This argument avoids each coded null set individually and uses no assertion about an uncountable union of null sets. QED.

**Theorem 74.** In V, the map

\[
 s\longmapsto [B_s]_{\mathrm{Fin}}
\]

is a regular embedding of Fn(I,2,<omega) into the forcing of infinite members of S modulo finite sets. Consequently its extension embeds the Cohen completion as a complete Boolean subalgebra of RO(S/Fin).

**Proof.** All B_s are infinite by Lemma 73. Extension of finite functions gives inclusion of the corresponding B_s. Incompatible finite functions prescribe opposite bits at some coordinate, so their B_s are disjoint. Compatible functions have B_s intersect B_t=B_{s union t}, which is infinite. Thus the map preserves the order and preserves and reflects incompatibility. It also reflects the order: if s does not extend t, an opposite choice at a coordinate required by t gives an infinite part of B_s outside B_t.

It remains to prove regularity for every maximal antichain A of the Cohen forcing in V, including antichains that do not belong to W. Fix an arbitrary infinite a in S and choose finite F with a in W_F. The finitely many sets B_t, for t:F -> 2, partition omega. Choose t for which a'=a intersect B_t is infinite. By maximality of A, some s in A is compatible with t. The bits of s outside F involve only finitely many fresh coordinates. Lemma 73 gives

\[
 a'\cap B_{s\upharpoonright(I\setminus F)}
       =a'\cap B_s\text{ infinite}.
\]

Hence a is compatible with B_s. The image of A is predense, proving regularity. Notice that only s and t are used in the splitting argument; they are finite ground functions even when A is new. QED.

Equivalently, forcing over V with S/Fin gives a Cohen-generic bit assignment on I by recording which side of each r_i belongs to the generic ultrafilter. This is a statement about a further forcing extension. It does not say that an arbitrary ultrafilter on S already present in V gives a Cohen real.

## 74. Every ultrafilter on S has an unbounded coordinate family

Here an ultrafilter on S means a nonprincipal ultrafilter on this Boolean algebra, containing all cofinite subsets of omega. A pseudointersection of a family is an infinite set almost contained in every member of the family.

**Proposition 75.** Let U be any ultrafilter on S. For each i in I, let A_i be the unique one of r_i and its complement that belongs to U. No infinite subfamily of (A_i:i in I) has a pseudointersection belonging to S.

In particular:

1. No U has the external P-point property that every countable subfamily has a pseudointersection in U.
2. Every base for U, even a base modulo finite sets, has cardinality at least |I|.
3. The directed order (U,superset-mod-finite) has Tukey type at least that of ([I]^{<omega},subset). If |I| is at least the ground continuum, these two Tukey types are equal. The same equality holds for the order by actual reverse inclusion.

**Proof.** Suppose a in S were a pseudointersection of A_i for all i in an infinite D contained in I. Choose finite F with a in W_F, and then choose i in D minus F. Lemma 73 says that r_i splits a. Both a intersect r_i and a minus r_i are infinite, so a cannot be almost contained in A_i, a contradiction. D and the choices of sides need not be ground sets.

For item 1 take any countably infinite D. For item 2 let B be a base modulo finite sets. For each b in B choose finite F_b supporting it. For every i some b in B is almost contained in A_i. The preceding splitting argument forces i in F_b. Therefore I is covered by the finite sets F_b, which implies |B|>=|I|.

For clarity, D <=_Tukey E means that there is a map from D to E taking unbounded subsets to unbounded subsets. Define

\[
 \Phi:[I]^{<\omega}\longrightarrow U,\qquad
 \Phi(F)=\bigcap_{i\in F}A_i.
\]

If X is unbounded in [I]^{<omega}, its union is infinite. A bound for Phi[X] in U under reverse almost inclusion would be a pseudointersection of all A_i with i in that union, which has just been excluded. Thus Phi is a Tukey map. It also works for reverse actual inclusion.

The size of S is max((2^{aleph-zero})^W,|I|). Each finite random factor has the ground continuum many real names, since ((2^{aleph-zero})^W)^{aleph-zero}=(2^{aleph-zero})^W in W, and ccc preserves these cardinals. The ground reals and the distinct coordinate reals give the lower bounds. Thus, if |I| is at least the ground continuum, |U|<=|I|. Every directed set of size at most |I| is Tukey below [I]^{<omega}: any injection into its singleton subsets takes an unbounded set, necessarily infinite, to an unbounded set. Combining the two reductions proves item 3. QED.

The Tukey conclusion uses the usual maximum-type argument; see Dobrinen and Todorcevic, *Tukey types of ultrafilters*, Facts 11--12. The proof above also covers ultrafilters on the subalgebra S and the order modulo finite sets, rather than silently identifying these with ultrafilters on the full power set.
https://cs.du.edu/~ndobrine/ijm_DobrinenTodorcevic_revision2.pdf

**Corollary 76.** No ambient P-point on the full power set of omega has a base contained in S. More precisely, let U* be an ambient P-point, let D be a countably infinite set of original coordinate indices, and choose A_i in U* as above for i in D. Every pseudointersection of these A_i lies outside S.

If D is a ground set and such a pseudointersection a belongs to W[G_J] for a ground coordinate set J, then D is contained in J.

**Proof.** The first assertion follows from Proposition 75 applied to U* intersect S. If B were a base for U* contained in S, the P-point property would give a pseudointersection a in U* of the chosen countable family. Some b in B would be almost contained in a and would be a pseudointersection in S, a contradiction.

For the last assertion, if i in D were outside J, then r_i would be random over W[G_J] and would split the infinite set a. This contradicts a being almost contained in A_i. QED.

## 75. Consequences and limits of the ultrafilter obstruction

The P-point existence theorems for full random extensions cannot be used by taking a P-point with a base consisting of finite-coordinate reals. Corollary 76 proves that such a base is impossible. In particular, the P-points supplied by Dow and Guzman in their random-model theorem must use sets outside S_fin in every base. Their theorem concerns the full power set, so there is no conflict with it.
https://arxiv.org/pdf/2507.08346

These facts do not exclude delta_U(S)=S. That equality controls arrays whose entire codes belong to S. The countable family of original-coordinate sets used in Proposition 75 has no such code: a code for the family would have finite support and would recover a coordinate outside that support. In fact the selected sides A_i also cannot form an S-coded countable sequence, since each original r_i is either its side A_i or its complement. Proposition 49 already supplies a delta-fixed ultrafilter for countably many coordinates, while the obstruction above applies even in that case.

Nor does the regular Cohen embedding make every U on S generic. A maximal antichain in the Cohen subforcing can yield a countable family of subsets of omega whose combined code is outside S. The ultrafilter can avoid that entire antichain without violating finite intersection or the delta-fixed-point condition.

For the first unresolved candidate, with ground continuum and number of coordinates both aleph-two, Proposition 75 says that every ultrafilter on S has maximum Tukey type aleph-two. This is a concrete restriction, but the known positive cases have the same restriction when the number of coordinates is large. It is therefore not a criterion for PA nonrealizability. No theorem requiring a PA realizer to supply a P-point on its standard system has been proved or used here.

This pass adds Lemma 73, Theorem 74, Proposition 75, and Corollary 76. The splitting argument, regularity for new maximal antichains, and distinction between external countable families and S-coded arrays were checked directly. The relative representation input to Theorem 66 was also rechecked against the one-sided clause of Ackerman's Proposition 2.48; that clause retains the given first array and permits a fresh second array, so the check found no new defect there. The large-ground PA realization question remains open, no ZFC counterexample is established, and the manuscripts are unchanged.

## 76. Pseudofinite transfer without arithmetic closure

The preceding completed goal turn made progress, recorded in Sections 73--75. This pass finishes the finite-structure argument identified in the intervening interrupted investigation, then tests whether it makes atomic-model obstructions available.

Here a complete theory T with infinite models is pseudofinite if every finite subset of T has a finite model. As in Section 18, an S-saturated structure has all its complete finite-tuple types in S and realizes every S-coded type that is finitely satisfiable over a finite tuple of parameters.

**Theorem 77.** Suppose S is the standard system of a nonstandard model of PA. Let T in S be a complete pseudofinite theory with infinite models, in a finite language L. Then T has an S-saturated model N of cardinality |S|. N can be chosen so that every infinite definable subset of every finite power of N, and every infinite quotient by a definable equivalence relation on such a subset, has cardinality |S|.

No arithmetic-closure assumption on S is needed. The original PA model need not be recursively saturated.

**Proof.** First take an elementary submodel M of the original PA model containing a coding element for each member of S and one nonstandard element. Downward Lowenheim--Skolem gives

\[
 |M|=|S|,\qquad \operatorname{SSy}(M)=S.
                                                        \tag{77.1}
\]

Fix primitive-recursive codings of finite L-structures and L-formulas. Functions, if present, are coded by their finite tables. Finite-model satisfaction has a primitive-recursive evaluation algorithm, whose structural recursion and Tarski clauses PA proves. Write Sat(a,i,bar b) for this algorithm applied to a structure code a, a formula code i, and a tuple bar b from the coded finite domain. This is an arithmetic predicate on codes for finite structures. It is not a proposed truth predicate for M.

Let (theta_i:i<omega) be a primitive-recursive enumeration of the L-sentences, allowing repetitions, and choose e in M whose standard bits code the corresponding membership decisions for T. For n in M, let R(n) say that there is a finite L-structure code a with domain size d>n such that

\[
 \forall i<n\,
 \bigl(\operatorname{Sat}(a,\ulcorner\theta_i\urcorner,\varnothing)
       \longleftrightarrow\operatorname{Bit}(e,i)\bigr).
                                                        \tag{77.2}
\]

For each standard n, completeness and pseudofiniteness of T give an actual finite structure satisfying these finitely many decisions and having more than n elements. The size requirement belongs to T because T has infinite models. The standard code of this finite structure witnesses R(n) in M. Overspill therefore supplies a nonstandard h for which R(h) holds. Fix witnessing a and d.

Let N be the external L-structure on [0,d)^M given by a's tables. For each standard L-formula phi and each tuple bar b from this domain, induction on phi, using the finite-satisfaction clauses inside M, gives

\[
 N\models\varphi(\bar b)
 \quad\Longleftrightarrow\quad
 M\models\operatorname{Sat}
          (a,\ulcorner\varphi\urcorner,\bar b).
                                                        \tag{77.3}
\]

In the quantifier step both sides range over exactly [0,d)^M. Since h exceeds every standard index, (77.2) and (77.3) imply N models T. For a fixed finite tuple bar b, (77.3) makes its complete type the standard trace of one M-definable set. PA's bounded coding puts that trace in S.

Now let p(x,bar b) be S-coded and finitely satisfiable in N. Use a fixed enumeration (psi_i(x,bar y):i<omega) and let c in M code the set of indices belonging to p. For every standard k, (77.3) and finite satisfiability give

\[
 M\models\exists x<d\ \forall i<k\,
 \bigl(\operatorname{Bit}(c,i)\longrightarrow
       \operatorname{Sat}(a,\ulcorner\psi_i\urcorner,x,\bar b)\bigr).
                                                        \tag{77.4}
\]

Overspill gives a nonstandard k and a witness x. Every standard requirement of p occurs below k, so (77.3) makes x a realization of p in N. Several object variables are handled by a tuple with each entry below d. This proves S-saturation.

For the cardinality assertions, any nonstandard internal finite interval [0,q)^M has at least |S| elements. Indeed, choose a nonstandard b with 2^b<=q. Reducing an arbitrary coding element modulo 2^b preserves its standard binary trace. Thus [0,2^b)^M has elements coding every member of S. Equation (77.1) supplies the reverse cardinal bound.

The domain size d is nonstandard, so |N|=|S|. A definable subset D of N^m is, by (77.3), an M-definable subset of the internally finite set [0,d)^m. PA counts its elements and gives an internal increasing enumeration. If D is externally infinite, its internal count is nonstandard, and the preceding interval argument gives |D|=|S|. For a definable equivalence relation, take the least coded tuple in each class. This is again an internally finite definable set, in external bijection with the quotient, so the same argument applies. QED.

The finite-language restriction keeps the coding explicit. This statement suffices for the proposed test and makes no claim here about arbitrary recursive presentations of infinite languages.

Unlike Proposition 20, Theorem 77 does not transfer arbitrary theories. Its construction uses actual finite witnesses to make M satisfy R(n) at every standard n. External consistency of an arbitrary finite theory would not suffice: M can be wrong about the absence of nonstandard proofs of contradiction. Pseudofiniteness avoids that issue.

## 77. Cardinality and permitted types do not give an obstruction

Theorem 77 suggests looking for a pseudofinite T in S whose models with all finite-tuple types in S have bounded cardinality. The following general fact rules out that test, even without assuming that S is a PA standard system.

**Lemma 78.** Let S be a Scott set and let T in S be a complete theory with infinite models in a recursive language L. There is a single h in S such that, for every infinite cardinal lambda, T has a model N_lambda of cardinality lambda and every complete finite-tuple type realized in N_lambda is Turing reducible to h.

**Proof.** Form a recursive Skolem language L^Sk by adding witnesses for all formulas, iterating the expansion through omega. Then add constants c_0,c_1,... outside L^Sk. Let Gamma contain the Skolem axioms, the assertions that these constants are distinct, and the scheme asserting that they are order indiscernibles for every L^Sk-formula. The formulas in this scheme do not contain the c_i as parameters. In particular, for each such formula phi of arity n and any increasing index tuples i_1<...<i_n and j_1<...<j_n, include

\[
 \varphi(c_{i_1},\ldots,c_{i_n})
 \longleftrightarrow
 \varphi(c_{j_1},\ldots,c_{j_n}).
                                                        \tag{78.1}
\]

T together with Gamma is consistent. To check a finite part, take an infinite model of T and choose interpretations of the Skolem functions. Only finitely many formulas and constants occur in that part. Successive applications of the infinite Ramsey theorem give sufficiently many elements with the same truth values on increasing tuples for those formulas. Use them to interpret the named constants. Compactness proves the consistency assertion.

The theory T together with Gamma is computably axiomatizable relative to T. Effectively add Henkin witness axioms. Its completion tree uses bounded proof tests at each finite level, so the tree is computable from T; it does not require deciding consistency of arbitrary finite theories. The Scott property supplies a path, hence a complete Henkin extension with code h in S. Let A be its term model. For every n the complete L^Sk-type

\[
 q_n=\operatorname{tp}_A(c_0,\ldots,c_{n-1})
                                                        \tag{78.2}
\]

is uniformly computable from h. By (78.1), the q_n are coherent under passage to increasing subtuples.

Given a linear order J of infinite cardinality lambda, use the q_n as an Ehrenfeucht--Mostowski blueprint on distinct generators (a_j:j in J). Every finite part is realized by the corresponding increasing tuple of constants in A. Compactness gives a model; take the L^Sk Skolem hull of the generators and then its L-reduct N_lambda. The generators are distinct, and there are only countably many Skolem terms, so the hull has cardinality exactly lambda. The Skolem axioms make the hull elementary in the expanded model, and its reduct satisfies T.

A finite tuple from the hull has the form

\[
 \bigl(t_1(\bar a),\ldots,t_m(\bar a)\bigr)
                                                        \tag{78.3}
\]

for one finite increasing tuple bar a of generators. Given an L-formula psi in m variables, its truth on (78.3) is the membership decision for psi(t_1,...,t_m) in the corresponding q_n. That decision is computable from h, with the finite list of terms as constants in the reduction. Thus the complete type of every finite tuple is reducible to h. QED.

The model N_lambda need not realize h, or all of S, or even all the complete types in S. In the arithmetic case this construction only gives SSy(N_lambda) contained in S. It does not give equality. Its size can grow without adding any new finite-tuple types.

**Corollary 79.** Let S be a Scott set and let T in S be a complete theory with infinite models in a recursive language. If every complete finite-tuple type of T belonging to S is isolated over T, then T has atomic models of every infinite cardinality. Consequently, a theory with a bounded infinite atomic-model spectrum cannot be used to obstruct PA realizability by arranging that all its S-coded complete types are isolated.

**Proof.** Every finite-tuple type in the model supplied by Lemma 78 belongs to S. Under the hypothesis each such type is isolated, so the model is atomic. Vary lambda. QED.

This is stronger than the specific difficulty with the Laskowski--Shelah designated type recorded in Section 18. It also rules out a version that tries to hide the nonisolated types by choosing a Scott set without arithmetic closure. It does not address arguments about atomicity over an uncountable named parameter set: such an expansion is outside the recursive countable language used in Lemma 78.

The countable Scott-set completion and saturation results used throughout this discussion are reviewed in Fredrik Engstrom, *Expansions, omitting types, and standard systems*, Sections 1.5--1.6. Lemma 78 uses only the completion construction, Ramsey's theorem, and compactness; it does not require resplendence or a claim of originality for these standard methods.
https://engstrom.morot.org/material/docthesis.pdf

## 78. Effect on the remaining candidate

Theorem 77 gives a necessary condition for PA realizability that can be tested using finite structures and does not require arithmetic closure. To yield a counterexample, however, a pseudofinite theory would have to fail to have an S-saturated model. Lemma 78 shows that having a large model whose realized finite-tuple types all belong to S is automatic. A cardinality argument concerning only those two properties cannot succeed.

For the random candidate, the unproved step remains the simultaneous realization of all of S_fin with compatible complete finite-tuple types. None of Theorem 77, Lemma 78, or Corollary 79 establishes or refutes that step. The first unresolved instance still has ground continuum omega-two and omega-two original random coordinates. The known positive cases and the failure of the tested obstructions support treating realizability as the leading possibility, not as a proved result.

The current subjective working estimate is about 80 percent in favor of realizability of this remaining random family. It is not a calibrated probability or a theorem. The estimate rests on the positive results on both smaller-parameter cases, and on the absence of a necessary-condition obstruction specific to the remaining case. A defect in those working positive proofs, or a new consequence of realizing the whole of S_fin, would require revising it.

This pass adds Theorem 77, Lemma 78, and Corollary 79. The checks distinguish internal finite satisfaction from arithmetic truth, use actual finite witnesses before overspill, and keep the requirement to realize all of S separate from containment of realized types in S. The full ZFC counterexample goal remains active; no counterexample is proved and neither manuscript was changed.

## 79. A finite-language theory whose nested domains recover arithmetic

The preceding completed turn made progress by proving the pseudofinite transfer and the limitation on cardinality tests. The interrupted investigation then found the construction below. This pass checks and records it. The purpose is to determine how much of Scott's problem remains inside the pseudofinite version of the question.

Let L_A be the usual finite language of arithmetic, with 0, successor, addition, multiplication, and order. Set

\[
 L_*=L_A\cup\{U,R\},
\]

where U and R are binary relation symbols. Put U_n(x)=U(bar n,x), using the arithmetic numeral for n. These are abbreviations, not additional language symbols.

Fix primitive-recursive codes for arithmetic formulas together with a specified ordered list of their free variables. Use an arithmetic term for an injective pairing function, for example

\[
 P(x,y)=(x+y)^2+x.
\]

Iterating P and including the length gives, for each standard m, an arithmetic term t_m(x_1,...,x_m) coding an m-tuple. Take t_0=0 and use nonzero length tags when m>0. PA proves the required injectivity and separation of the tuple codes. For an arithmetic formula phi with the indicated free-variable list, abbreviate

\[
 \operatorname{Tr}_{\varphi}(\bar x)
   =R(\overline{\ulcorner\varphi\urcorner},t_m(\bar x)).
                                                        \tag{80.1}
\]

Different choices of free-variable list have different formula codes. This permits padding and renaming variables in the truth clauses without an ambiguity about arity. Each expression (80.1) is an atomic L_*-formula.

Let Gamma be the following computably axiomatizable L_*-theory. The indices n, the numerals k, and the formulas in these schemes are all standard syntactic indices.

1. U_0(bar k) holds for every k. Also U_n is contained in U_{n+1}.
2. For each arithmetic function symbol f of positive arity, f maps tuples from U_n into U_{n+1}.
3. On tuples from U_n, Tr_phi agrees with phi when phi is atomic. On those tuples the usual negation and conjunction clauses also hold.
4. If psi(bar x) is exists y phi(bar x,y), include both

\[
 \begin{split}
 &\forall\bar x\in U_n\,
    \bigl(\operatorname{Tr}_{\psi}(\bar x)
       \longrightarrow
       \exists y\in U_{n+1}\,
             \operatorname{Tr}_{\varphi}(\bar x,y)\bigr),\\
 &\forall\bar x,y\in U_n\,
    \bigl(\operatorname{Tr}_{\varphi}(\bar x,y)
       \longrightarrow\operatorname{Tr}_{\psi}(\bar x)\bigr).
 \end{split}                                             \tag{80.2}
\]

5. Tr_sigma holds for every PA axiom sigma, presented as a sentence.

Restricted quantifiers here abbreviate ordinary first-order formulas. For an empty tuple the restriction is vacuous. Other logical connectives are treated as abbreviations for negation, conjunction, and existential quantification.

**Proposition 80.** Gamma has the following properties.

(a) Every finite subset of Gamma has arbitrarily large finite models.

(b) For every N models Gamma, the external union

\[
 J=\bigcup_{n<\omega}U_n^N
                                                        \tag{80.3}
\]

is the domain of an arithmetic substructure satisfying PA. For every standard arithmetic formula phi and every tuple bar a from J,

\[
 J\models\varphi(\bar a)
 \quad\Longleftrightarrow\quad
 N\models\operatorname{Tr}_{\varphi}(\bar a).
                                                        \tag{80.4}
\]

(c) If S is a Scott set and N is S-saturated, then the model J in (b) is nonstandard, is S-saturated, and has standard system exactly S.

**Proof of (a).** Fix a finite subset F of Gamma and a desired lower bound on the model's size. Work temporarily in the standard natural numbers. Only finitely many level indices and arithmetic formulas occur in F. Let m be the largest level index occurring in F, taking m=0 if no level occurs.

Choose finite bounds b_0<...<b_m. First choose b_0 large enough to include the finitely many numerals demanded in U_0 by F. At each step choose b_{i+1} large enough to contain the values of all arithmetic functions on tuples with entries at most b_i. Enlarge it also to contain witnesses for the finitely many existential clauses at level i that occur in F: there are finitely many parameter tuples with entries at most b_i, and for each true existential instance there is a standard witness. False existential instances require nothing. A clause going from level i to level i+1 necessarily has i<m, so this choice is not circular.

Take a finite arithmetic domain [0,d) large enough to include all the b_i, all numeral values occurring in F, and all values of the finitely many terms and their subterms occurring in F on the relevant bounded tuples. In particular, include the tuple-code terms in (80.1). Choose d above the desired cardinality bound as well. Interpret the arithmetic functions by their standard values when those values are below d, and by 0 otherwise. Interpret order by the usual finite order.

For the finitely many rows U_n mentioned in F, put U_n=[0,b_n]; other rows may be empty. At each R-entry required by a formula in F and a relevant tuple, use the truth value of that arithmetic formula in the standard natural numbers. The tuple and formula codes are injective, so these assignments do not conflict. Fill unused entries of R arbitrarily. The choice of d prevents truncation from changing any term evaluation used by the clauses in F.

The atomic and Boolean clauses now hold by standard arithmetic truth. The chosen b_{i+1} give the forward existential witnesses, and the backward existential clauses hold by standard truth. Each PA axiom is true in the standard natural numbers, so its designated R-entry is true. This produces the required finite model. Notice that arithmetic outside the designated levels need not satisfy PA.

**Proof of (b).** The first two schemes make J an arithmetic substructure of N's L_A-reduct: it contains 0 and is closed under successor, addition, and multiplication. Prove (80.4) by external induction on the standard formula phi. Atomic formulas follow from the atomic scheme and the fact that term evaluations agree in the substructure. Negation and conjunction follow from their schemes.

For an existential formula, first put the parameter tuple inside one U_n. A true Tr_psi then has a witness in U_{n+1}, by the first clause of (80.2), and this witness belongs to J. Conversely, if J supplies a witness, choose a level U_k containing both the witness and all parameters. The second clause of (80.2) gives Tr_psi. This proves the existential step. The designated truth of all PA axioms and (80.4) show that J models PA.

**Proof of (c).** For a finite tuple bar a from J, the map from phi to Tr_phi is computable. Equation (80.4) therefore computes tp_J(bar a) from tp_N(bar a). The latter belongs to S, so the former does also. In particular, every standard binary trace coded in J belongs to S.

For the reverse inclusion, fix A in S and use the usual arithmetic formula Bit(x,y). Consider the one-variable type

\[
 \begin{split}
 p_A(x)=\{U_0(x)\}
  &\cup\{\operatorname{Tr}_{\mathrm{Bit}}(x,\bar n):n\in A\}\\
  &\cup\{\neg\operatorname{Tr}_{\mathrm{Bit}}(x,\bar n):n\notin A\}.
 \end{split}                                             \tag{80.5}
\]

Its code is computable from A and hence belongs to S. Every finite part is realized in N by a standard numeral coding the required finite bit pattern. That numeral belongs to U_0, and its bit assertions have the required truth values by (80.4). S-saturation supplies a realization a of all of p_A. Since a belongs to U_0, it belongs to J, where (80.4) says that its standard trace is A. Thus SSy(J)=S. Taking A=omega also forces a nonstandard element, since no standard number has every binary digit equal to 1.

Finally, let p(x,bar a) be an S-coded type finitely satisfiable in J. Choose a standard n with all parameters in U_n. For any finite subset p_0 of p, J satisfies exists x conjunction(p_0)(x,bar a). By (80.4), N satisfies the corresponding Tr-existential statement. The forward clause of (80.2), applied to this conjunction, gives a witness in U_{n+1}. Thus the N-type

\[
 \{U_{n+1}(x)\}\cup
 \{\operatorname{Tr}_{\varphi}(x,\bar a):
                                      \varphi(x,\bar a)\in p\}
                                                        \tag{80.6}
\]

is finitely satisfiable and has a code in S. A realization in N lies in J and realizes p by (80.4). For a tuple of r object variables, successive applications of (80.2) put the witnesses in U_{n+r}; use that fixed level for each component in (80.6). This proves S-saturation of J. QED.

The use of an external union in (80.3) matters. This construction does not interpret PA on a first-order definable domain of a pseudofinite structure. It also does not assert that J is elementary in N's arithmetic reduct. Its S-saturation follows from the uniform witness bound in (80.6), not from a general assertion about unions of definable sets.

For exact equality of the standard system, full S-saturation is more than is used: the only realization requirements are the fixed family (80.5), consisting of quantifier-free formulas. The argument still needs all of those types, one for every A in S. Their simultaneous realization cannot be replaced by finite satisfiability alone. The stronger S-saturation conclusion uses (80.6).

## 80. One fixed complete pseudofinite test theory

**Theorem 81.** There is a fixed complete pseudofinite theory T_* in the finite language L_*, with T_* computable from 0'', such that for every Scott set S containing T_*, the following are equivalent:

1. S is the standard system of a nonstandard model of PA.
2. T_* has an S-saturated model.

If these conditions hold, the model in item 2 can be chosen to have cardinality |S|. In particular, the equivalence applies to every arithmetically closed Scott set.

**Proof.** Fix a computable enumeration of Gamma. By Proposition 80(a), one can compute, for each n, a finite L_*-structure A_n of size greater than n satisfying the first n axioms. Search through finite structure codes and use the finite-model satisfaction algorithm. Proposition 80(a) proves termination; no oracle for arithmetic truth is used by this search.

Enumerate the L_*-sentences as theta_0,theta_1,... . Starting with all indices n, choose successively truth values for these sentences so that infinitely many A_n satisfy all choices made so far. At stage i choose the false value if infinitely many remaining A_n falsify theta_i, and choose the true value otherwise. At least one choice retains infinitely many indices. For any fixed finite list of choices, infinitude of the matching set of indices is a Pi^0_2 property, so 0'' can make these decisions.

Let T_* be the resulting complete set of positive sentence decisions. Every finite part holds in some finite A_n, so T_* is consistent and pseudofinite. Every axiom of Gamma holds in all sufficiently late A_n and therefore belongs to T_*. The same is true of every sentence asserting at least k elements, because |A_n|>n. Thus T_* has only infinite models. The construction gives T_* <=_T 0''.

Suppose item 1 holds. Since T_* belongs to S and is complete, infinite, and pseudofinite in a finite language, Theorem 77 gives an S-saturated model of T_* of size |S|. Conversely, an S-saturated model of T_* is a model of Gamma. Apply Proposition 80(c) to obtain a nonstandard PA model with standard system S.

Every nonempty arithmetically closed Turing ideal contains 0'' and all reals computable from it. Hence it contains T_*, giving the final assertion. QED.

The finite models A_n are not models of PA. They are finite approximations to the truth and level schemes in Gamma. The PA domain appears only as the external union of all standard levels in an infinite model of Gamma. This explains why pseudofiniteness of T_* does not conflict with Proposition 80(b).

**Corollary 82.** For every Scott set S, without an arithmetic-closure assumption, S is a PA standard system if and only if Gamma has an S-saturated model. When these conditions hold, the Gamma-model can be chosen to have cardinality |S|.

**Proof.** Proposition 80(c) gives the reverse direction. For the forward direction, take a nonstandard M models PA of size |S| with standard system S. Choose a primitive-recursive enumeration (gamma_i:i<omega) of the axioms of Gamma, permitting repetitions. Such an enumeration can be obtained from its effective schemes, or by padding the stages of a computable enumeration with tautologies.

For each standard n, Proposition 80(a) gives an actual finite L_*-structure of size greater than n satisfying gamma_i for i<n. Its standard code witnesses, in M, the assertion that such a finite structure exists. Overspill gives a nonstandard h and an internally finite structure satisfying all gamma_i for i<h.

Take the external structure on its internal domain, as in Theorem 77. The same finite-satisfaction calculation shows that this structure satisfies every standard axiom of Gamma, has all finite-tuple types in S, and realizes every S-coded finitely satisfiable type over finite parameters. The interval-cardinality calculation from Theorem 77 gives size |S|. QED.

Corollary 82 makes no claim that the complete theory of this particular Gamma-model is externally pseudofinite. In a nonstandard M, an internally finite structure need not satisfy only sentences having actual finite models. The prescribed complete theory T_* in Theorem 81 is what gives that stronger conclusion there.

## 81. Consequence for the search

Theorem 81 makes the pseudofinite route an exact test for the remaining random candidate. Its ground arithmetic ideal contains 0'', so it contains the fixed theory T_*. Consequently,

\[
 S_{\rm fin}\text{ is a PA standard system}
 \quad\Longleftrightarrow\quad
 T_*\text{ has an }S_{\rm fin}\text{-saturated model}.
                                                        \tag{81.1}
\]

This does not yet make either direction of the open existence question easier. It shows that a general theorem producing S-saturated models of all complete pseudofinite theories would already settle the arithmetically closed case of Scott's problem positively. Conversely, a failure for T_* and a Scott set containing it would be an actual ZFC counterexample, with no definability or presentation restriction on the excluded PA models.

The distinction established in Lemma 78 remains essential. T_* has arbitrarily large models with all finite-tuple types in S whenever T_* belongs to S. To obstruct realizability one must prevent the required simultaneous realizations, such as (80.5), while retaining the Scott property.

This pass also rechecked the general nongrounding example in Knight, Montalban, and Schweber, *Computable structures in generic extensions*, Theorem 3.17. Its contradiction requires atomicity over a distinguished uncountable parameter set. Neither PA realizability nor Theorem 77 supplies that requirement, so that example has not been transferred to a Scott set.
https://math.berkeley.edu/~antonio/papers/Computable_structures_in_generic_extensions.pdf

The new proofs were checked at the following points: tuple codes must stay untruncated in each finite approximation; all forward witness clauses move to a strictly later level; backward witnesses can be moved to a common level; and every bit type is realized inside U_0 rather than outside the extracted arithmetic domain. The completion T_* is selected using 0'', not asserted to be computable. The positive direction for the incomplete Gamma uses actual finite witnesses and overspill, and does not assume that M is correct about all finite satisfiability assertions. No ZFC counterexample or new realization theorem for the large-ground random case is proved. The goal remains active and the manuscripts are unchanged.

## 82. Changing the completion without arithmetic closure

The uniform witness bound in (80.6) strengthens the extraction: J is S-saturated, not merely a model with its finite-tuple types in S. The same finite-approximation argument can also prescribe its complete arithmetic theory. This removes the arithmetic-closure hypothesis from the completion-change conclusion of Proposition 20.

**Theorem 83.** Suppose S is the standard system of some nonstandard model of PA, and let T in S be any complete consistent extension of PA. Then there is an S-saturated model J of T with standard system S and cardinality |S|.

**Proof.** First verify finite satisfiability of

\[
 \Gamma_T=\Gamma\cup
             \{\operatorname{Tr}_{\sigma}:\sigma\in T\}.
                                                        \tag{83.1}
\]

Every finite subset has arbitrarily large finite models. To prove this, fix an arbitrary K models T and a finite subset F of (83.1). Modify the proof of Proposition 80(a) as follows. Instead of finite intervals of the standard natural numbers, choose finite external subsets B_0 subset ... subset B_m of K. Include 0^K and the finitely many elements required by the U_0-numeral axioms in B_0. At each step enlarge B_{i+1} to contain the values of the arithmetic functions on B_i and the K-witnesses for the finitely many existential clauses required at level i.

Take a finite external domain D contained in K that includes B_m, all numeral chains needed in F, and the values in K of all relevant terms and their subterms on the designated tuples. Enlarge D to any prescribed finite size. Interpret each arithmetic function by its value in K when that value lies in D, and by 0^K otherwise. Use K's order. The rows U_n are the corresponding B_n. Give each required R-entry the truth value in K of its designated arithmetic formula. Pairing and numeral codes remain distinct because K models PA, and all relevant term values have been included in D. The clauses of F therefore hold, including the prescribed Tr_sigma for sigma in T. This proves the finite-approximation assertion. The external sets B_i and D need not be initial segments of K.

Now take M models PA of size |S| with standard system S, without making any assumption on its complete theory. Let (theta_i:i<omega) be a primitive-recursive enumeration of arithmetic sentences, and let (gamma_i:i<omega) be a primitive-recursive enumeration of Gamma with repetitions. Choose e in M whose standard bits code {i:theta_i belongs to T}; this real is computable from T and therefore belongs to S. For every standard n there is an actual finite L_*-structure A of size greater than n such that

\[
 \begin{split}
 &A\models\gamma_i &&(i<n),\\
 &A\models\operatorname{Tr}_{\theta_i}
       \quad\Longleftrightarrow\quad
       M\models\operatorname{Bit}(e,i) &&(i<n).
 \end{split}                                             \tag{83.2}
\]

Indeed, K satisfies the corresponding positive and negative sentence decisions. Apply the finite-approximation construction with those decisions included. Since A is an actual finite structure, its standard code witnesses the internal finite-satisfiability assertion (83.2) in M.

Overspill gives a nonstandard h and an internally finite L_*-structure satisfying (83.2) for every i<h. As in Theorem 77, its external structure N has size |S|, every complete finite-tuple type in S, and realizes every S-coded finitely satisfiable type over finite parameters. Hence N is S-saturated. It models Gamma and has exactly the prescribed standard Tr-sentence decisions for T.

Apply Proposition 80 to N. The resulting union J models PA, is S-saturated, and has standard system S. Equation (80.4) and the prescribed Tr-decisions give Th(J)=T. Since J is contained in N and codes every member of S, its cardinality is |S|. QED.

The original M is not assumed to believe Con(T), even for every standard finite subset of T. The proof instead gives M standard finite witnesses for the auxiliary truth assertions (83.2). A finite structure can satisfy those assertions without being a finite model of T itself. This distinction is what avoids the consistency-absoluteness problem discussed after Theorem 77.

Thus, for any Scott set S and any chosen complete T in S extending PA, excluding S-saturated models of that one T suffices to exclude all PA realizers of S. The choice of completion no longer requires S to be arithmetically closed. For the random family, true arithmetic was already available by Proposition 20, so this does not settle a new random case. Its use is in considering other Scott sets, including those without arithmetic closure.

This conclusion concerns changing the completion. It does not claim here to remove every hypothesis from the more general elementary-extension assertion about arbitrary structures in Proposition 20. The latest pass records Proposition 80, Theorem 81, Corollary 82, and Theorem 83. No ZFC counterexample has been found, and the manuscripts remain unchanged.

## 83. Pointwise jump bounds do not produce a non-arithmetic Scott family

The preceding turn was a subjective status estimate and made no mathematical progress. This pass tested whether restricting the finite-random family by a low-degree condition could evade Theorem 69. The obstruction is closure under joins: the Turing jump does not preserve joins. The calculation below identifies the entire ideal generated by the proposed family, not merely one failed pair.

Let W satisfy ZFC, let I be a nonempty ground index set, and work in its joint random extension V=W[G]. For finite F contained in I, let r_F be a fixed computable interleaving of the coordinates in F, with r_empty computable. Let C be a nonempty ground Turing ideal. Define

\[
 \begin{split}
 C^+&=\{d\in\mathcal P(\omega)^W:
                    (\exists z\in C)\ d\le_T z'\},\\
 L_C^I&=\{x\in\mathcal P(\omega)^V:
       (\exists z\in C)(\exists F\in[I]^{<\omega})\
                    x'\le_T(z\oplus r_F)'\},\\
 J_C^I&=\{x\in\mathcal P(\omega)^V:
       (\exists z\in C)(\exists F\in[I]^{<\omega})\
                    x\le_T(z\oplus r_F)'\}.
 \end{split}                                             \tag{84.1}
\]

Here C^+ is a Turing ideal. For example, if d_i <=_T z_i' for i=0,1, then d_0+d_1 <=_T (z_0+z_1)', and z_0+z_1 belongs to C. This uses the inequality in that direction only; it does not assert equality between the jump of a join and the join of the jumps. The cardinality of C^+ is |C|.

**Lemma 84.** For every ground real z and every finite F,

\[
       (z\oplus r_F)'\equiv_T z'\oplus r_F.              \tag{84.2}
\]

**Proof.** The empty-coordinate case is immediate. For nonempty F, regard r_F as one random real r. Let U_e be the z-computably enumerable open set of r for which the eth computation with oracle z+r halts on input e. Write U_e as an increasing union of finite clopen approximations U_{e,s}. Using z', choose s(e) such that

\[
       \mu(U_e\setminus U_{e,s(e)})\le 2^{-e-2}.
                                                               \tag{84.3}
\]

Such a stage exists by continuity of measure. The condition that every later finite approximation differs from U_{e,s} by measure at most 2^{-e-2} is Pi^0_1(z), so z' can find an appropriate s.

The limsup of the exceptional sets in (84.3) is a ground-coded Borel null set, since their measures have finite sum. The random real r avoids it. Hence, for all but finitely many e, r belongs to U_e exactly when it belongs to U_{e,s(e)}. The latter decisions are computable from z'+r. Hardcoding the finitely many exceptional indices and their correct answers computes (z+r)' from z'+r. The reverse reduction holds for every z,r. No uniform choice of the finite exceptional set is asserted. QED.

The argument applies to each ground z and finite F separately. It does not take an uncountable union of null sets and assert that union is null.

**Theorem 85.** In the setting of (84.1):

1. J_C^I is exactly the Turing ideal generated by L_C^I.
2. J_C^I equals S_{C^+}^I, the finite-random Turing family defined in Section 59.
3. The following are equivalent: L_C^I is a Scott set; J_C^I is a Scott set; C^+ is arithmetically closed.
4. When these conditions hold, L_C^I=J_C^I and this family is arithmetically closed. If |C|^W <= omega-one, Theorem 66 gives a working PA realization of it.

**Proof.** First, J_C^I is a Turing ideal. Two witnessing oracles (z_0+r_F)' and (z_1+r_H)' are both computable from ((z_0+z_1)+r_{F union H})'. Also, L_C^I is contained in J_C^I because x <=_T x'.

For the converse inclusion in item 1, fix a=z+r_F. Relativize the low form of Sacks' splitting theorem to a and apply it to a'. There are two sets y_0,y_1 such that

\[
 a\le_T y_i,\qquad y_i'\equiv_T a'\quad(i=0,1),\qquad
                  y_0\oplus y_1\equiv_T a'.              \tag{85.1}
\]

Explicitly, split the a-c.e. set a' into two sets A_0,A_1 that are low relative to a, and put y_i=a+A_i. Both y_i belong to L_C^I by the same witness z,F. Their join computes a'. Thus every real below a' belongs to the Turing ideal generated by L_C^I. Taking all witnesses proves item 1. The splitting witnesses are themselves computable from a', so no additional forcing coordinates are needed.

The low splitting input is Sacks, *On the degrees less than 0'*, Annals of Mathematics 77 (1963), 211--231. Its precise low form is stated as Theorem 1.1 in Ambos-Spies, Downey, Monath, and Ng, *Notes on Sacks' splitting theorem*:
https://homepages.ecs.vuw.ac.nz/~downey/publications/2022_06_01-splitting.pdf
Only its ordinary relativization is used in (85.1).

By Lemma 84,

\[
 J_C^I
 =\{x:(\exists z\in C)(\exists F\in[I]^{<\omega})\
                    x\le_T z'\oplus r_F\}
 =S_{C^+}^I.                                             \tag{85.2}
\]

This proves item 2. Theorem 69, applied to the ground ideal C^+, says that J_C^I is a Scott set if and only if C^+ is arithmetically closed. If L_C^I is a Scott set, it is already a Turing ideal, so item 1 gives L_C^I=J_C^I. This proves one implication in item 3.

Conversely, suppose C^+ is arithmetically closed. If x belongs to J_C^I, choose z,F with x <=_T z'+r_F. Since z'' belongs to C^+, choose w in C with z'' <=_T w'. Lemma 84 gives

\[
 x'\le_T (z'\oplus r_F)'
       \equiv_T z''\oplus r_F
       \le_T w'\oplus r_F
       \equiv_T(w\oplus r_F)'.                           \tag{85.3}
\]

Thus x belongs to L_C^I. Together with the reverse inclusion already proved, L_C^I=J_C^I=S_{C^+}^I. Proposition 59 makes this family arithmetically closed and hence a Scott set. This proves items 3 and 4, except for realization. If |C|^W <= omega-one, then |C^+|^W <= omega-one, and Theorem 66 applies to C^+. QED.

## 84. The computable-ground case and the limit of this exclusion

Take C to be the ideal of computable reals. Then

\[
 \begin{split}
 L_0^I&=\{x:(\exists F\in[I]^{<\omega})\ x'\le_T r_F'\},\\
 J_0^I&=\{x:(\exists F\in[I]^{<\omega})\ x\le_T0'\oplus r_F\}.
 \end{split}                                             \tag{86.1}
\]

**Corollary 86.** L_0^I omits 0' but is not closed under joins. Its Turing ideal closure is J_0^I, which contains 0' but is not a Scott set. More generally, for every fixed finite n,

\[
 Q_n^I=\{x:(\exists F\in[I]^{<\omega})
                       x\le_T0^{(n)}\oplus r_F\}
                                                               \tag{86.2}
\]

is a Turing ideal that is not a Scott set. In this notation J_0^I=Q_1^I. The union of the Q_n^I over finite n is S_Arith^I, where Arith is the countable ideal of ground arithmetic reals, and Theorem 66 gives a working PA realization of that union.

**Proof.** For every finite F, 0'' is not computable from 0'+r_F. This is the usual measure-zero cone argument, which can be verified directly. If one Turing functional computed a fixed real b not computable from a on a positive-measure set of oracles a+r, choose a finite cylinder on which its success probability exceeds three quarters. For each input, enumerate its computations relative to a on that cylinder until one output value has conditional measure greater than one half. The correct value has measure greater than three quarters, while an incorrect value has measure less than one quarter. This procedure computes b from a, a contradiction. Taking the countable union over functionals gives a ground-coded null set. Apply this with a=0' and b=0'', and use generic avoidance. The empty F case follows from strictness of the jump.

By Lemma 84, therefore, 0' does not belong to L_0^I. On the other hand, the ordinary low splitting of 0' gives two low ground reals in L_0^I whose join computes 0'. Thus L_0^I is not closed under joins. The equality of its ideal closure with J_0^I follows from Theorem 85.

For (86.2), the ground ideal below 0^(n) is not arithmetically closed, so Theorem 69 applies. One explicit failed tree is the tree for DNC_2(0^(n)+r_i), for any fixed i in I. Its code belongs to Q_n^I. A path belonging to Q_n^I would be computable from 0^(n) and finitely many random coordinates. Lemma 68, with z=w=0^(n), makes each such success event null, since it would otherwise imply 0^(n+1) <=_T 0^(n). The coordinates may be enlarged to include i before applying the lemma. Every possible ground functional and finite coordinate tuple has its own ground-coded null success event, which the generic avoids.

Finally, the union of the ideals in (86.2) is exactly S_Arith^I by the definition of the arithmetic ideal. Its realization follows from Theorem 66 because Arith is countable. QED.

This closes the proposed pointwise-jump-bound variation. A non-arithmetically closed Scott subfamily of S_fin would need a coordinated choice of members; it cannot be obtained by simply taking all reals satisfying (84.1) for a fixed ground ideal. Nothing here excludes such coordinated subfamilies, and no assertion is made that every Scott enlargement of L_0^I must contain every arithmetic real. The last part of Corollary 86 concerns the specific union in (86.2), not a least Scott closure.

The calculations were checked for the failure of jump preservation under joins, relativization of low splitting, nonuniform finite exceptions in Lemma 84, and avoidance of individual ground null sets rather than an uncountable null union. The Scott-set characterization uses Lemma 68 and Theorem 69; the positive realization conclusions additionally depend on the longer working proof of Theorem 66. This pass adds Lemma 84, Theorem 85, and Corollary 86. It rules out a proposed candidate variation but proves no ZFC counterexample. The full large-ground random case remains open, the goal remains active, and neither manuscript was changed.

## 85. Necessary bounds and countable examples for selected subfamilies

The preceding exclusion does not say that every Scott subfamily of Q_1^I fails. The distinction can be made precise, using the same density argument and the low basis theorem.

**Lemma 87.** Suppose I is infinite, n is finite, S is a Scott set contained in Q_n^I, and r_i belongs to S for every i in I. Let x_0,...,x_m belong to S, and suppose F is a finite set of coordinates such that every x_j is computable from 0^(n)+r_F. Then

\[
       (x_0\oplus\cdots\oplus x_m\oplus r_F)'
                              \le_T0^{(n)}\oplus r_F.   \tag{87.1}
\]

For n=1, the left side is Turing equivalent to r_F', so the whole displayed join is low relative to r_F. Every ground member x of S satisfies x' <=_T 0^(n). In particular, 0^(n) does not belong to S.

**Proof.** Put z=x_0+...+x_m+r_F and w=0^(n)+r_F, and choose i outside F. The real z belongs to S by closure under joins. The tree for DNC_2(z+r_i) has its code in S, so it has a path p in S. Choose a finite H with p <=_T 0^(n)+r_H.

Work over the intermediate ground W_F=W[G_F]. Both z and w belong to W_F, and z <=_T w. The unused coordinates are jointly random over W_F. A computation of p can use w together with the finite tuple indexed by (H union {i}) minus F. If z' were not computable from w, Lemma 68 would make the event that this computation produces a member of DNC_2(z+r_i) a W_F-coded null set. The actual tail generic avoids that set. Consequently z' <=_T w, proving (87.1). This application allows w and z to be new relative to W; they are fixed reals of the intermediate ground W_F.

For n=1, Lemma 84 gives r_F' equivalent to 0'+r_F, and the reverse inequality r_F' <=_T z' follows from r_F <=_T z. If x is a ground member of S, its initial membership in Q_n^I and the measure-zero cone argument from Corollary 86 imply x <=_T 0^(n). Thus (87.1) applies with F empty and yields x' <=_T 0^(n). Strictness of the jump excludes x=0^(n). QED.

The conclusion concerns the jump of the whole finite join. It is stronger than checking the members separately. It does not assert that their jumps belong to S.

**Proposition 88.** For every countable ground set J contained in I, there is, in V, a countable Scott set S such that

\[
 \{r_i:i\in J\}\subseteq S
 \subseteq\{x:(\exists F\in[J]^{<\omega})\
                              x\le_T0'\oplus r_F\},
 \qquad 0'\notin S.                                    \tag{88.1}
\]

In particular, S is not arithmetically closed. It is a PA standard system by Scott's countable realization theorem.

**Proof.** Enumerate J, allowing the finite or empty case. Build finite sets F_k exhausting J and reals a_k such that

\[
 r_{F_k}\le_Ta_k\in W[G_{F_k}],\qquad
 a_k\le_Ta_{k+1},\qquad
                 a_k'\le_T0'\oplus r_{F_k}.             \tag{88.2}
\]

Start with F_0 empty and a_0 computable. At stage k, add the next unused coordinate, if there is one, and call the resulting finite set F_{k+1}. Put b=a_k+r_{F_{k+1}}. If a coordinate was added, apply Lemma 84 over W[G_{F_k}], with a_k as the ground oracle. The new coordinate is random over that intermediate ground, so

\[
       b'\equiv_Ta_k'\oplus r_{F_{k+1}\setminus F_k}
                         \le_T0'\oplus r_{F_{k+1}}.     \tag{88.3}
\]

If no coordinate was added, the same inequality follows directly from (88.2).

Use a fair schedule of all pairs (s,e), each handled after a_s has been constructed. If the eth a_s-computable object is an infinite binary tree T, then T is computable from b. Inside W[G_{F_{k+1}}], apply the relativized low basis theorem to choose a path p through T with (b+p)' <=_T b'. Set a_{k+1}=b+p. If the scheduled object is not an infinite binary tree, set a_{k+1}=b. In both cases (88.2) holds at the next stage. Infinitude and the relevant computations are arithmetic in the existing parameters and hence absolute between the intermediate model and V.

The low basis input is Jockusch and Soare, *Pi^0_1 classes and degrees of theories*, Transactions of the American Mathematical Society 173 (1972), 33--56:
https://doi.org/10.1090/S0002-9947-1972-0316227-0
The precise relative version used here follows by the usual proof. For a nonempty Pi^0_1(b) class, at step e use b' to decide whether the current class has a member on which the eth b+p computation diverges. Nonemptiness of that closed subclass is Pi^0_1(b), since the tree is finitely branching. Keep it if it is nonempty, and otherwise keep the current class, all of whose members converge on that input. Nested compactness gives p, and the recorded decisions compute (b+p)' from b'. This proof takes place in the intermediate model and introduces no additional random coordinates.

Let S be the union of the Turing ideals below the a_k. It is countable and closed under joins because the a_k form an increasing sequence of degrees. Every binary tree with code in S is computable from some a_s and receives a path at a scheduled later stage, so S is a Scott set. It contains every coordinate indexed by J. Equation (88.2) puts every member of S below 0'+r_F for some finite F contained in J.

Finally, if 0' were computable from some a_k, then 0'' would be computable from a_k', hence from 0'+r_{F_k}. The measure-zero cone argument in Corollary 86 rules this out. Thus 0' does not belong to S. Scott's theorem supplies its PA realizer. QED.

Proposition 88 is a countable construction, not a transfinite one. At a countable limit of a proposed omega-one or omega-two construction, no single old a_k need bound the entire preceding ideal. The low basis step above then gives no path that preserves (87.1) with every earlier member. Neither the existence of the analogous uncountable Scott subfamily nor its nonrealizability is proved here. This leaves a distinct question for the counterexample search: can coordinated choices produce a Scott set inside Q_1^I containing omega-two original random reals, and can such a set fail PA realizability? The Scott property must be established before calling it a counterexample candidate.

The final checks distinguished an oracle fixed in W_F from one fixed in W, included r_F in the finite join in (87.1), and kept each low basis construction inside its finite-coordinate model. These two additional deductions do not depend on the long representation proof of Theorem 66. This pass ends with Lemma 87 and Proposition 88 as well as Sections 83--84. No ZFC counterexample is proved. The goal remains active and the manuscripts are unchanged.

## 86. Low codes for coherent probability laws

The preceding turn made progress through Theorem 85, Lemma 87, and Proposition 88. This pass asks whether the selected low-degree subfamilies can be uncountable. The answer below is positive when an additional layer of random coordinates is available for sampling. It supplies PA realizers of particular subfamilies, not a realization theorem for every Scott subfamily under consideration.

**Lemma 89.** Let nu be a Borel probability measure on Cantor space belonging to W. Suppose a ground real h computes the probabilities of all basic clopen cylinders, uniformly to arbitrary precision. If y avoids every W-coded nu-null Borel set, then

\[
                   (h\oplus y)'\equiv_T h'\oplus y.     \tag{89.1}
\]

Every atom of nu is computable from h, with a reduction that may depend on the atom.

**Proof.** For each e, the set O_e of y for which the eth h+y computation halts on input e is h-computably enumerable open. Write it as an increasing union of finite clopen sets O_{e,s}. Using h', choose s(e) such that

\[
             \nu(O_e\setminus O_{e,s(e)})\le 2^{-e-2}.
                                                               \tag{89.2}
\]

The required test is that no later finite clopen approximation has added measure greater than 2^{-e-2}. A strict inequality for a clopen set's h-computable measure is semidecidable in h, so that test is Pi^0_1(h). Continuity of measure guarantees an appropriate stage.

The exceptional sets in (89.2) have finite total measure. Their limsup is a W-coded nu-null Borel set, so y belongs to only finitely many of them. The answers to the jump questions therefore agree, except at finitely many indices, with membership in O_{e,s(e)}. Hardcoding those exceptions gives the forward reduction in (89.1). The reverse reduction is automatic.

For the assertion about atoms, suppose nu({a})>0. Choose a positive rational q<nu({a}) and a finite prefix sigma of a with nu([sigma])<2q. This is possible by first choosing q between nu({a})/2 and nu({a}), then using continuity from above. For each sufficiently long length m, exactly one extension tau of sigma of length m has measure greater than q: it is a restricted to m. The other cylinders have total measure less than q. Approximate the finitely many cylinder measures using h until the unique value greater than q is detected. With sigma and q hardcoded, this computes a from h. QED.

For the next lemma, fix a countable nonstandard K models PA in W, a nonstandard b in K, and a presentation of K on omega whose full elementary diagram has code d. Suppose d is low, so d' is Turing equivalent to 0'. Use the language with names for all elements of K and with further constants c_E for the nonempty finite subsets E of omega. The countably many input reals U_E are independent and fair.

**Lemma 90.** There is a ground real h with d <=_T h and h' equivalent to 0', and a dissociated exchangeable law mu for (U,D), such that h computes all cylinder probabilities of mu and, mu-almost surely, D is a complete consistent theory over the elementary diagram of K satisfying

\[
 c_E<2^b,\qquad
 \operatorname{Bit}(c_E,\bar n)\longleftrightarrow U_E(n)=1
       \quad(E\ne\varnothing,\ n<\omega).               \tag{90.1}
\]

The permutation action moves the vertex labels in E and fixes K. A formula involving the constants c_{E_1},...,c_{E_m} has vertex support E_1 union ... union E_m.

**Proof.** Consider probability laws on the countable Cantor product coding all input bits and all truth decisions of D. Impose normalization, finite additivity, the iid fair input marginal, invariance under finite vertex permutations, and dissociation. Also require probability one for completeness, consistency over the elementary diagram of K, the bounds, and every digit equivalence in (90.1).

These conditions form an effectively closed class relative to d in a compact space of probability codes. Inconsistency of a finite set of decisions is enumerable relative to d. Each forbidden finite pattern is therefore required to have measure zero. The other requirements are closed linear equations, except for dissociation, which has the closed polynomial form mu(A intersect B)=mu(A)mu(B) for cylinders with disjoint finite vertex supports. Binary expansions of all cylinder probabilities give a compact binary coding space; a code computes these probabilities uniformly. Nonunique binary expansions cause no difficulty.

This class is nonempty. For every input array U, the fiber of complete consistent theories satisfying (90.1) is nonempty by compactness. Any finite list of digit requirements is witnessed by standard finite codes below the fixed nonstandard 2^b in K. The compatibility relation is closed with compact fibers, so a Borel selection gives a probability lift of the iid input law. Average that lift over permutations of initial finite vertex sets and take a weak limit. The result is an invariant lift with the same marginal and compatibility conditions.

An extreme point of the compact convex space of invariant lifts is ergodic. Indeed, splitting a nonergodic lift over an invariant event would give two invariant probability laws whose projections both equal the original iid law, since that marginal is ergodic. This would split the extreme point within the same space of lifts. For exchangeable countable arrays of arbitrary finite arities, ergodicity is equivalent to dissociation. This is the version in Ackerman, *Representations of Aut(M)-Invariant Measures*, Corollary 2.46, rechecked in this pass:
https://arxiv.org/pdf/1509.06170
Thus the effectively closed class above is nonempty.

Apply the low basis theorem relative to d to its compact binary code space. If q is the resulting probability code, set h=d+q. Then h' is Turing equivalent to d', hence to 0', and h computes all cylinder probabilities of the chosen law. QED.

The only new effectiveness claim here concerns the code for the law, not a computable sampler. Selecting a low probability code does not make the representation computable in that code. The representation in Theorem 64 uses its jump.

Low presentations of nonstandard PA models exist. One can apply the low basis theorem to the computable compact class of complete consistent theories extending PA with a named element larger than every standard numeral. The effective Henkin construction relative to a complete theory gives a low presentation with a low elementary diagram. Alternatively, one can include deterministic Henkin witness axioms in the original compact class. No prescribed arbitrary ground model is claimed to have such a presentation.

## 87. Arbitrarily large low subfamilies with PA realizers

**Theorem 91.** Let W satisfy ZFC, and let kappa be an infinite ground cardinal. Label kappa jointly random whole reals, using a ground bijection, by

\[
 I_* = ([\kappa]^{<\omega}\setminus\{\varnothing\})
                         \times\{0,1\}.
\]

Write U_E=r_{E,0} and V_E=r_{E,1}. Let K be a countable nonstandard PA model in W with a low elementary diagram. In W[G] there is a cofinal elementary extension M of K such that, writing S=SSy(M),

\[
 \begin{gathered}
 |M|=|S|=\kappa,\qquad
 \{U_E:E\in[\kappa]^{<\omega},\ E\ne\varnothing\}
                                          \subseteq S,\\
 S\subseteq Q_1^{I_*},\qquad 0'\notin S.                \tag{91.1}
 \end{gathered}
\]

There is one low ground real h such that every member of S intersect W is computable from h. For every finite tuple a in M, its complete type over K has a real code P_a satisfying

\[
          P_a'\le_T0'\oplus r_B
          \quad\hbox{for some finite }B\subseteq I_* .  \tag{91.2}
\]

There is no assertion that all V_E belong to S. In particular, the statement does not settle the all-coordinate requirement left open after Proposition 88.

**Proof.** Fix a nonstandard b in K. Work first on the countable vertex set omega and choose the law mu and its low code h by Lemma 90. Apply the working effective relative representation theorem, Theorem 64, with U as the prescribed input array and D as the output array. It gives

\[
                         D=f(U,V),                      \tag{91.3}
\]

where V is one additional independent iid layer. The full fast clopen approximation code is computable from h', hence from 0'. The output on a finite vertex set F depends only on U_E,V_E for nonempty E contained in F.

Let D_F code the complete theory over K in the finitely many constants c_E with nonempty E contained in F. Put

\[
 B_F=\{(E,j):\varnothing\ne E\subseteq F,\ j<2\}.
\]

First verify the effective bound for an entire real D_F, rather than for its bits separately. In (64.1), for output bit l use approximation level l+k. Its error probability is at most 2^{-l-k-6}. Summing over all l,k is finite. Therefore, outside a ground-coded null set, only finitely many of these bit-approximation pairs fail. Some single K_0 exceeds the second indices of all failed pairs, and then every bit l agrees with its clopen approximation at level l+K_0. Hardcoding K_0 gives

\[
                      D_F\le_T0'\oplus r_{B_F}.         \tag{91.4}
\]

This is a nonuniform Turing reduction for each sampled real. It does not assert that a bound on the exceptional pairs can be computed uniformly from the input.

The marginal law mu_F of D_F has h-computable cylinder probabilities. Moreover, the sampled D_F avoids every W-coded mu_F-null Borel set: its preimage under the ground Borel map f_F is a ground-coded null subset of the finite input product. Lemma 89 consequently gives

\[
 D_F'\le_T(h\oplus D_F)'
       \equiv_T h'\oplus D_F
       \le_T0'\oplus r_{B_F}.                           \tag{91.5}
\]

Now evaluate these same finite-arity readers at the actual generic arrays indexed by kappa. Every finite restriction, consistency requirement, and digit condition has a ground-coded null failure set involving only finitely many original coordinates. Genericity avoids each such set. Thus the D_F are coherent complete types over K, with all the digits required in (90.1). Compactness realizes their union in an elementary extension of K. Let M be the arithmetic Skolem hull of K and the generators c_E.

Every finite tuple a in M consists of Skolem terms in finitely many generators and parameters from K. For a suitable finite F, its full type over K is computable from D_F by substitution. Its standard traces are also computable from D_F. Equations (91.4)--(91.5) prove (91.2) and S contained in Q_1^{I_*}. Since each U_E is coded by c_E, S contains the whole input layer. There are kappa distinct U_E, so the lower cardinal bound is kappa; the Skolem hull has size at most kappa.

Each generator lies below 2^b. Every definable Skolem function is bounded on any internally finite box of such generators by an element of K, using PA's induction and elementarity. Hence K is cofinal in M.

Finally, let a be a ground real in S, coded by a fixed Skolem term in generators from F. The map from D_F to the standard trace of this term is a computable continuous coordinate map. Its pushforward law has h-computable cylinder probabilities. If a had measure zero under that law, its preimage would be a ground-coded null set containing the actual finite random input, which is impossible. Thus a is an atom of this h-computable law, and Lemma 89 gives a <=_T h. The real h was fixed before sampling and works for all terms and all finite F. Since h is low, it cannot compute 0': otherwise 0'' <=_T h' equivalent to 0'. Hence S omits 0'. QED.

Theorem 91 gives uncountable Scott subfamilies of Q_1^{I_*}, and even of L_0^{I_*}, that omit 0'. Their finite joins remain within the required jump bounds because they arise from coherent finite-tuple types of one PA model. It therefore refutes any proposed obstruction based only on having arbitrarily many designated mutually random reals, the bound Q_1, and omission of 0'.

Its scope stops short of including every sampling coordinate. Although each D_F satisfies (91.5), the proof does not give

\[
                  (D_F\oplus r_{B_F})'
                           \le_T0'\oplus r_{B_F}.
\]

The distinction matters because the jump does not preserve joins. The h-computable law used in (91.5) is the marginal law of D_F, not necessarily the joint law of D_F with the extra V inputs. Coding the entire auxiliary layer while keeping the same jump bound is not established. It cannot be inferred from the fact that this layer has the same cardinality as the input layer.

The bare existence of large standard systems omitting a prescribed real is not claimed as new. Wang, *On Non-standard Models of Arithmetic with Uncountable Standard Systems*, Theorem 3.1, already constructs large elementary extensions omitting any prescribed countable family outside the original standard system:
https://arxiv.org/pdf/2007.05885
The restriction investigated here additionally preserves a specified generic input layer and bounds all standard traces by 0' together with finitely many actual forcing coordinates.

This pass rechecked the effectively closed class of dissociated laws, the extreme-point argument with fixed iid marginal, the simultaneous bound on all output bits, and the use of the marginal measure in (91.5). It uses Theorem 64 and its relative representation input, so it remains a working deduction awaiting independent review. It adds Lemmas 89--90 and Theorem 91. The original large-ground finite-random family is still unresolved, no Scott set has been proved nonrealizable in ZFC, and the goal remains active. Neither manuscript was changed.

## 88. A deterministic sampling law must compute the ground jump

The preceding turn gave a credence estimate and made no mathematical progress. This pass tests whether the uncoded auxiliary inputs in Theorem 91 can be accommodated by choosing a low code for the entire sampling law. The following obstruction rules out that repair. It concerns codes for probability laws, and does not rule out the required Scott set or a PA realizer.

Call a law of (X,Y) a graph law if Y is almost surely a Borel function of X. Here X is a finite tuple of fair, independent whole reals and Y is one real. A real q computes the law if it computes every clopen-cylinder probability uniformly to arbitrary precision. No code for the Borel function is included in this definition.

**Lemma 92.** If q computes a graph law of (X,Y), then q computes fast clopen approximations to the function giving Y from X. Moreover, for every k there is a total q-computable functional Gamma_k on X such that

\[
       \Pr\bigl(\Gamma_k^{q\oplus X}=Y\bigr)
                                      \geq 1-2^{-k-3}.
                                                        \tag{92.1}
\]

Consequently Y <=_T q+X for almost every sampled pair. If all data belong to W, this conclusion holds at every finite random input generic over W, with a reduction that may depend on the input. Conversely, a q-computable fast clopen representation computes the joint graph law.

**Proof.** For each output bit j and integer k, search through clopen sets A on the input space until

\[
       \nu\{Y(j)\ne\mathbf 1_A(X)\}<2^{-j-k-4}.
                                                        \tag{92.2}
\]

The probability in this test is q-computable, since the event is clopen in the joint variables. Strict inequality is semidecidable in q. The graph hypothesis and density of clopen sets in the input measure guarantee that the search terminates. Put Gamma_k(X)(j)=1_{A_{j,k}}(X). Summing (92.2) over j proves (92.1) for the entire output real, not just for its individual bits. The event that every Gamma_k fails has measure zero, since it is contained in the failure event of each Gamma_k. This event has a ground Borel code when the data do, so a generic input avoids it.

For a fast approximation to one bit, choose errors bounded by 2^{-m-6}; the triangle inequality gives the required summable bounds on successive symmetric differences. Conversely, approximate the finitely many output bits in any joint cylinder by their clopen readers. Their known error bounds bound the error of that cylinder's probability, and its clopen approximation has computable fair-product measure. QED.

The almost-everywhere reduction is nonuniform in the sampled input. In particular, the lemma does not assert one machine computes the Borel function correctly at every random input without an additional finite choice of k.

**Proposition 93.** Let z <=_T q be ground reals. Write X=(x,y), where x is one distinguished fair real and y is a finite tuple of independent fair reals. Suppose q computes a graph law of (X,Y), and a fixed computable functional of Y is almost surely a member of DNC_2(z+x). Then

\[
                              z'\le_T q.                \tag{93.1}
\]

The same conclusion holds if q instead computes a fast clopen code for the sampling function.

**Proof.** Compose the given functional with Gamma_0 from Lemma 92. On a set of measure at least 7/8 it computes the correct Y and hence a member of DNC_2(z+x). Lemma 68, with w=q, gives (93.1). The last assertion follows from the converse in Lemma 92. QED.

Here is the PA instance needed below. Let D be the complete type over the named countable nonstandard K of an element c whose standard digits are x. Fix the named nonstandard b in K. PA defines an element a whose eth bit, for e<b, is the opposite of the binary output of the eth c-oracle program on input e if that program halts within b steps, and is zero otherwise. Bounded coding supplies a<2^b. Every genuinely halting standard oracle computation uses only finitely many standard bits of c and has a standard running time. Thus the standard trace of a belongs to DNC_2(x). This trace is computable from D by asking for the relevant standard bit formulas. The construction is uniform in D and uses one fixed arithmetic definition with the named parameters c,b. Therefore every graph-law code for such a type reader computes 0'.

## 89. The jump cost of the low-law construction is exact

**Corollary 94.** Fix the low-coded law mu from Lemma 90 and the compact class K_mu of couplings (U,V,D) from Theorem 64. Every coupling in K_mu for which D has the stated local deterministic representation from (U,V) has no low probability code. In fact every probability code for it computes 0'. There is such a coupling with a probability code computable from 0'. Its least possible coding degree is therefore exactly 0'.

**Proof.** Restrict a local graph coupling to one vertex. The type of its generator c is a function of the two whole reals U,V at that vertex and codes U. A code for the full law computes the law of this restriction. The PA instance of Proposition 93 gives 0' <=_T q for every code q. A low q cannot satisfy this, since it would imply 0'' <=_T q' equivalent to 0'.

Theorem 64 supplies a local fast reader computable from h'. Lemma 90 made h low, so h' is equivalent to 0'. Lemma 92 computes the associated graph law from this reader. This proves the matching upper bound. QED.

There is a precise compactness warning here. The local graph couplings form a dense effective G_delta subset of K_mu. For an output bit j with permitted input coordinates X_j, the required condition is

\[
 \bigcap_{j,m}\ \bigcup_{A\text{ clopen on }X_j}
       \{\nu:\nu(Y_j\ne\mathbf 1_A)<2^{-m}\}.           \tag{94.1}
\]

Each set inside the union is relatively open and effectively so. Vanishing approximation error is equivalent to the bit being measurable in its permitted inputs, modulo null sets. Applying this to countably many bits gives the local graph property. Density is exactly the input-bit splitting argument in Theorem 64: a graph coupling can preserve every probability involving U,D and any fixed finite initial segment of the V inputs. This also preserves any finite prefix of a probability code, by choosing a code for the new measure with the same digits for the finitely many preserved probabilities.

The compact effectively closed code class has low members by the relative low basis theorem, but its dense effective G_delta subclass of local graph laws has none. Thus one cannot add the graph requirements to that low basis argument just because they are dense. The lower bound is independent of the long representation proof; that proof is used for density and for the matching upper bound.

This sharpens the distinction in Section 87. The law of the output types together with the designated U inputs can have a low code. The law that also records the actual sampling V inputs cannot. It does not follow that 0' belongs to the standard system of a sampled model: a code for the distribution is not automatically coded by any element of that model.

## 90. High sampling-law codes coexist with low sampled models

The last distinction is witnessed by a direct one-coordinate construction, with no exchangeable representation theorem.

**Proposition 95.** There is a Borel map r -> D_r, defined for every real r, such that D_r is a complete consistent Henkin theory of a nonstandard PA model coding r and

\[
          r\le_T D_r,\qquad D_r'\equiv_T r'.            \tag{95.1}
\]

The map is computable uniformly from r'. For fair r, the joint graph law of (r,D_r) has coding degree exactly 0'. If r is random over W, the associated term model M_r satisfies

\[
 r\in\operatorname{SSy}(M_r)
   \subseteq\{a:a\le_T0'\oplus r\},\qquad
                 0'\notin\operatorname{SSy}(M_r).       \tag{95.2}
\]

**Proof.** Uniformly in r, form the nonempty Pi^0_1(r) class of complete consistent Henkin extensions of PA with constants b,c satisfying b>n for every standard n, c<2^b, and Bit(c,n) exactly when r(n)=1. Use the usual computable sequence of fresh Henkin constants and witness axioms. Finite satisfiability of the digit requirements and compactness show that the class is nonempty for every r.

The uniform relative low basis construction selects D_r from this class using r' and ensures (r+D_r)' <=_T r'. At each jump requirement the question is nonemptiness of a Pi^0_1(r) subclass, which r' decides; finite-prefix choices make the selected path unique. Since r is computable from the digit decisions in D_r, (95.1) follows. The resulting map is arithmetical and hence Borel.

For the upper bound on its law, uniformly approximate the total r'-computation of D_r by finite computations using stage-s approximations to r'. For each fixed output bit these clopen approximations converge at every r. For any fixed joint cylinder C, their indicators therefore converge pointwise to 1_C(r,D_r). Dominated convergence gives a computable sequence of rational probabilities converging to the true probability of C. A 0' oracle finds a Cauchy stage to any prescribed accuracy: for a proposed stage s, the condition that every later rational differs from the sth rational by at most a specified rational error is Pi^0_1. This works uniformly over joint cylinders. Thus 0' computes the graph law. Proposition 93 and the PA construction following it give the converse lower bound.

The complete Henkin theory computes a presentation of its term model and all standard traces, and the distinguished c codes r. At a random input, Lemma 84 gives r' equivalent to 0'+r. Equation (95.1) puts every trace below that oracle. If 0' were one of those traces, then 0' <=_T D_r and hence 0'' <=_T D_r' equivalent to 0'+r, contradicting the measure-zero cone argument from Corollary 86. This proves (95.2). QED.

Consequently the graph-law obstruction cannot by itself exclude even these explicit PA realizers with every original input coded. It identifies a failed method for extending Theorem 91: applying low basis to the full deterministic coupling. A successful extension must control the jumps of the sampled finite tuples directly, or use a different argument. In the full large-ground S_fin candidate, 0' is already a ground member, so the lower bound gives no nonrealizability obstruction there either.

The new lower bound uses only the explicit clopen approximation argument and Lemma 68. The low-model example uses the uniform relative low basis theorem and the random jump calculation. The relative representation theorem is needed only for the sharpness and density claims in Corollary 94. No ZFC counterexample is proved, both remaining realization questions are open, and neither manuscript was changed.

## 91. A counting law that preserves the ground standard system

The previous turn made progress through Lemma 92 and Propositions 93--95. This pass tests whether an exact, non-arithmetically closed ground intersection could distinguish a counterexample from the positive examples. Internal counting gives positive examples with any prescribed countable ground Scott set. The counting measure itself appeared in Propositions 13--14; the new point is its control of atoms of term traces.

Fix a countable nonstandard K in W, a nonstandard b in K, and a code d for the full elementary diagram of a presentation of K on omega. Write N=2^b as computed in K. Use the countably many generators c_E from Lemma 90.

**Lemma 96.** There is a dissociated exchangeable law mu_K for (U,D), computable from d, with the conclusions of Lemma 90 except for its assumption that d is low. It is determined by independent internal uniform counting on [0,N)^K. In particular, if d is low, Lemma 90 holds with h=d.

**Proof.** A finite cylinder of truth decisions and digit decisions can be written as an arithmetic condition theta(c_{E_1},...,c_{E_m}) with parameters from K, using the distinct generators mentioned in that cylinder. Assign it probability

\[
 \mu_K([\theta])=
   \operatorname{st}\left(
      \frac{|\{\bar c\in[0,N)^m:K\models\theta(\bar c)\}|_K}
           {N^m}\right).                               \tag{96.1}
\]

PA supplies the internal count for every fixed formula, even if that formula has unbounded quantifiers. Finite additivity and consistency when unused variables are added hold for the internal ratios and pass to their standard parts. The resulting consistent cylinder probabilities define an ordinary Borel probability on the countable Cantor product. Inconsistent finite theory patterns have probability zero, so the law is concentrated on complete consistent types over K. Each generator is below N.

Permuting generators preserves the internal product counts. Cylinders using disjoint generator sets have multiplicative probabilities, since their internal counts multiply. These identities imply exchangeability and dissociation for the vertex supports used in Theorem 64. Any finite list of prescribed standard digits of distinct generators has exactly the fair-product probability internally, because all those digit positions are below b. Thus U has the required iid fair law and gives the standard digits of the generators.

Finally, for any fixed cylinder and standard accuracy 2^{-k}, the elementary diagram decides the finitely many comparisons between 2^k times its internal count and jN^m, for standard j<=2^k. These comparisons give a rational approximation within 2^{-k} of (96.1). This is uniform in the cylinder and k, so d computes the law. QED.

No countably additive uniform measure on the external, countable set [0,N)^K is being asserted. Equation (96.1) defines a measure on the compact space of types, using internal finite counts for its cylinders.

**Lemma 97.** Under mu_K, let nu_t be the distribution of the standard binary trace of an arithmetic Skolem term t in finitely many generators, with parameters from K. Every atom of nu_t belongs to SSy(K).

**Proof.** Suppose a is an atom of mass p>0. Choose a finite prefix sigma of a such that nu_t([sigma])<2p. Let B be the K-definable subset of [0,N)^m on which the trace of t begins with sigma, and let L=|B|_K. Its standard normalized size is positive. For each standard n, the part of B on which Bit(t,n)=a(n) has standard normalized size at least p, strictly greater than half the standard normalized size of B. Hence, already in K, that bit value occurs on strictly more than half of B.

The property that Bit(t,n)=1 on strictly more than half of B is one arithmetic formula in n with parameters from K. By PA's bounded coding, there is an element of K whose bits at n<b express this majority test. At every standard n its bit is a(n), by the preceding strict inequality. It therefore codes a in K. QED.

This is a majority argument related to Wang's Lemma 3.5 in *On Non-standard Models of Arithmetic with Uncountable Standard Systems*. There, a definable majority trace is used to omit a prescribed real outside the old standard system. Here, conditioning on a finite prefix first shows that every positive-mass atom is such an old trace:
https://arxiv.org/pdf/2007.05885

## 92. Arbitrarily large realizers with an exact prescribed ground intersection

**Theorem 98.** Let K,d be as in Lemma 96, let kappa be any infinite ground cardinal, and use the two original random layers U_E,V_E indexed by nonempty finite E contained in kappa, as in Theorem 91. There is a cofinal elementary extension K prec M in W[G] such that, for S=SSy(M),

\[
 \begin{gathered}
 |M|=|S|=\kappa,\qquad \{U_E:E\ne\varnothing\}\subseteq S,\\
 S\cap\mathcal P(\omega)^W=\operatorname{SSy}(K),\\
 S\subseteq\{x:(\exists B\in[I_*]^{<\omega})\
                               x\le_T d'\oplus r_B\}.
 \end{gathered}                                         \tag{98.1}
\]

For each finite tuple a in M, its complete type over K has a code P_a with P_a' <=_T d'+r_B for some finite B. In particular, if d is low, the upper family in (98.1) is Q_1^{I_*}. The conclusion does not assert that all V_E are coded.

**Proof.** Use mu_K in place of the law chosen in Lemma 90. Theorem 64 gives local type readers D=f(U,V) whose full fast approximation code is computable from d'. For a finite vertex set F let D_F be the complete type over K of the generators indexed by nonempty subsets of F, and let B_F contain their U and V input coordinates.

The simultaneous clopen approximation argument in (91.4), or Lemma 92 applied to the graph law computed from those readers, gives

\[
                         D_F\le_T d'\oplus r_{B_F}.
                                                        \tag{98.2}
\]

The marginal law of D_F is d-computable by Lemma 96, and D_F avoids its ground-coded null sets. Lemma 89 therefore gives

\[
 D_F'\le_T(d\oplus D_F)'\equiv_T d'\oplus D_F
                          \le_T d'\oplus r_{B_F}.       \tag{98.3}
\]

As in Theorem 91, generic avoidance of each finite consistency and restriction failure gives a coherent family of types. Realize their union and take the arithmetic Skolem hull M of K and the c_E. All generators are below the old N, so K is cofinal in M. Their distinct U_E traces give the lower cardinal bound, and the hull gives the upper bound. Term substitution into D_F proves the assertions about standard traces and complete types over K.

It remains to prove the exact ground intersection. Every ground real a coded in M is a term trace evaluated on finitely many generic inputs. If its fiber under that ground Borel reader had measure zero, those inputs could not belong to it. Thus a is an atom of the corresponding term-trace distribution. The reader has law mu_K on the relevant type restriction, so Lemma 97 puts a in SSy(K). The reverse inclusion follows from elementarity. Generic avoidance is used separately for every ground a and term; no uncountable union is asserted to be null. QED.

The result improves Theorem 91's ground-intersection bound. Its construction can preserve SSy(K) exactly, rather than merely bound every ground trace by some low h. For arbitrary d it also omits d' itself, since every old standard trace is computable from d and hence d' is not in SSy(K).

**Corollary 99.** For every W-countable Scott set C and every infinite ground cardinal kappa, the two-layer joint random extension contains a PA standard system S of size kappa satisfying

\[
 C=S\cap\mathcal P(\omega)^W,
 \qquad\{U_E:E\ne\varnothing\}\subseteq S\subseteq S_{\rm fin}^{I_*}.
                                                        \tag{99.1}
\]

No arithmetic closure of C is required. The realizer may be chosen recursively saturated and cofinal over a countable ground model with standard system C.

**Proof.** In W choose a countable recursively saturated PA model K with standard system C and a completion of PA belonging to C, by the countable Scott construction. Apply Theorem 98. Cofinal elementary extensions of recursively saturated PA models are recursively saturated, by the Smorynski--Stavi theorem. Thus this M has the additional stated property. QED.

The saturation input was rechecked as Theorem 2.9 of Enayat, *Automorphisms of models of bounded arithmetic*, Fundamenta Mathematicae 192 (2006), which cites Smorynski and Stavi, *Cofinal extension preserves recursive saturation*, Lecture Notes in Mathematics 834 (1980), 338--345:
https://www.impan.pl/shop/en/publication/transaction/download/product/89230

Recursive saturation also makes all complete finite-tuple types over the empty set members of S. For a fixed tuple a, the recursive type in z consisting of Bit(z,n) iff phi_n(a), with phi_n an effective listing, is finitely satisfiable by PA coding and so is realized. This does not put the entire type over the countably many named elements of K into S.

## 93. What this removes from the counterexample search

Corollary 99 shows that cardinality, a prescribed countable non-arithmetic ground intersection, and an arbitrarily large designated jointly random input family are compatible with actual PA realizability. It is an existence theorem for particular S, not a realization theorem for every Scott set with these properties.

There is no conflict with Theorem 69. If C is not arithmetically closed, the S in (99.1) cannot be contained in S_C^{I_*}. Otherwise, for z in C with z' not in C, a path in S through DNC_2(z+U_E) would be computable from some w in C and finitely many original randoms. Lemma 68 would give z' <=_T w+z, contradicting downward closure of C. Consequently some members of the constructed S require ground reader information outside C, even though no ground real outside C is coded in M.

The full large-ground candidate remains outside this construction. Proposition 13 already identifies an obstruction to extending this particular counting law to an uncountable K using separable random inputs: the bit events indexed by [0,b)^K form a family at pairwise measure distance 1/2. For a K with uncountable standard system, that interval is uncountable. The associated counting measure is therefore nonseparable. This does not force every possible type law over K to be nonseparable, and does not exclude arbitrary PA realizers.

The all-coordinate low-bound question also remains open. Theorem 98 uses V_E as sampling inputs and does not show that their traces are coded. The exact preservation of the ground intersection supplies no missing compatibility with those inputs.

The new arguments were checked for internal counting versus an external uniform measure, the strict majority after conditioning on a prefix, computability of the entire cylinder-probability table from d, and the distinction between finite types over the empty set and the full type over K. Lemmas 96--97 are direct counting arguments. Theorem 98 and Corollary 99 additionally depend on the working representation theorem from Section 64 and await independent review. No ZFC counterexample is proved. The goal remains active and the manuscripts are unchanged.

## 94. Uncountably many independent bits have a countable trace outside the family

The preceding user-requested credence turn made no mathematical progress. This pass tests whether the nonseparability problem in Section 93 can be repaired merely by supplying more auxiliary coordinates. The following argument excludes that repair for the counting construction over a suitable uncountable ground model. It does not exclude arbitrary realizers.

All forcing names, index sets, measures, and enumerations in this section belong to W. Let B_I be the joint random algebra on the original whole-real coordinates I, and retain the original definition of S_fin^I. Independence below refers to the probability measure on this algebra, not to an external uniform measure on a PA model.

**Lemma 100.** Suppose D is uncountable and (a_d:d in D) is an independent family of fair Boolean events in B_I. Let dot A be the name for {d:a_d belongs to G}. There is a ground sequence of distinct indices (d_n:n<omega) such that

\[
  1\Vdash_{\mathbb B_I}
  \{n:d_n\in\dot A\}\notin S_{\rm fin}^{I}.          \tag{100.1}
\]

The events a_d may be arbitrary elements of B_I. They need not be original coordinate bits, and I can have any cardinality compatible with the hypothesis.

**Proof.** First observe that the family remains nonseparable below every positive condition q. Let H be the sigma-algebra generated by all a_d and let f be the conditional expectation of 1_q onto H. Finite Boolean combinations of the a_d generate a dense subspace of L^2(H). Approximating f by a sequence of such simple functions shows that f is measurable, modulo null sets, with respect to the events indexed by a countable D_q contained in D. Independence then gives, for distinct d,e outside D_q,

\[
 \mu\bigl(q\wedge(a_d\mathbin\triangle a_e)\bigr)
   =\int f\,1_{a_d\triangle a_e}\,d\mu
   =\tfrac12\mu(q).                                    \tag{100.2}
\]

Thus the restricted events q wedge a_d contain an uncountable family at mutual distance 1/2 for normalized measure below q.

Suppose some positive p forced that every ground-countable restriction of dot A had a real code in S_fin^I. Lemma 44 would imply that p forces dot A to belong to a finite random factor. Strengthen p to a positive q deciding a finite F and a particular ground B_F-name sigma for a subset of D, with q forcing dot A=sigma. This decision is legitimate: nice B_F-names for subsets of the fixed ground set D form a ground set, and the maximum principle followed by a stronger condition chooses one of them.

Let J be a countable coordinate support of q together with F. For every d in D,

\[
       q\wedge a_d
       =q\wedge\|d\in\sigma\|\in\mathbb B_J.
\]

The probability algebra B_J is separable, including when restricted below q. This contradicts (100.2). Consequently no positive condition can force all ground-countable restrictions to lie in S_fin^I.

There is therefore a maximal antichain of conditions q_m, each forcing that dot A restricted to a particular ground-countable B_m is outside S_fin^I. The antichain is countable by the ccc. Put B_* equal to the union of its B_m. If a code for dot A restricted to B_* belonged to a finite factor, each restriction to B_m would belong to that same factor, using the ground enumerations. This contradicts the assertion forced by whichever q_m the generic meets. Enumerating B_* without repetitions proves (100.1). QED.

The fixed countable witness is stronger than the assertion that the entire law is nonseparable. It shows that some real extracted from the independent family must fall outside S_fin, irrespective of how the family is represented in the original random algebra.

## 95. Bounded saturation suffices for type descent and for the counting obstruction

Say explicitly that a ground PA model K is *saturated for bounded countable types in W* if it realizes every W-countable, finitely satisfiable type in a finite tuple of variables, with parameters from K, that bounds each variable by a fixed element of K. This condition does not require K to have uncountable cofinality. Full omega-one saturation implies it, but is not needed below.

**Lemma 101.** Proposition 45 remains valid when its omega-one-saturation hypothesis is replaced by saturation for bounded countable types in W.

**Proof.** Retain the ground list (phi_n(x,a_n):n<omega), the old bound d on the k-tuple x, and the notation of Proposition 45. Fix a nonstandard u in K. The desired table can be specified by the countable type in the single variable z consisting of

\[
 z<2^{u d^k},\qquad
 (\forall\bar x<d)\left[
   \operatorname{Bit}(z,n d^k+\operatorname{idx}(\bar x))
     \leftrightarrow\varphi_n(\bar x,\bar a_n)
 \right]\quad(n<\omega).
\]

Every finite part is satisfiable by PA bounded coding: fill the finitely many prescribed rows and put zeros in the remaining rows below u. The variable z has a fixed old bound. Bounded countable saturation therefore supplies the table. In N, the column indexed by c codes the ground-countable truth list at c. Lemma 44 now puts the entire type tp_N(c/K) in one finite factor, exactly as in Proposition 45. QED.

**Proposition 102.** Suppose K is saturated for bounded countable types in W and b is nonstandard in K. Let dot N and dot c be B_I-names forced to satisfy K prec dot N and dot c<2^b. Suppose the Boolean events

\[
 a_d=\|\dot N\models\operatorname{Bit}(\dot c,d)\|,
          \qquad d\in[0,b)^K,
\]

are independent fair events. Then there is a ground arithmetic Skolem term t, with finitely many fixed parameters from K, such that

\[
 1\Vdash\operatorname{tr}_{\dot N}(t(\dot c))
                      \notin S_{\rm fin}^{I}.          \tag{102.1}
\]

In particular, no such named extension has standard system contained in S_fin^I. This applies to any realization of the internal-counting law for a uniform element below 2^b, even if it uses arbitrarily many auxiliary random coordinates.

**Proof.** Bounded countable saturation realizes, below any old nonstandard 2^v, the digit type of every ground real. Hence SSy(K)=P(omega)^W. Truncating these codes below a suitable old power of two shows that [0,b)^K is uncountable. Lemma 100 supplies a ground sequence of distinct d_n<b for which the corresponding bit real is forced to lie outside S_fin^I.

Choose a nonstandard u in K. The type saying s<b^u and that the nth base-b digit of s is d_n, for each standard n, is bounded and finitely satisfiable. Take its realization s in K. PA supplies a definable function t(c,s,u,b)<2^u whose nth bit, for n<u, is Bit(c,the nth base-b digit of s). Elementarity preserves this identity in N. Its standard trace is exactly the real furnished by Lemma 100, proving (102.1).

For the final assertion, internal uniform counting below 2^b assigns probability 2^{-m} to every assignment of bits at m distinct positions below b. Thus it satisfies the independence hypothesis. No further feature of the counting law is used. QED.

For the simplest representation, assign the bit at position d_n directly to the zeroth bit of a distinct original coordinate. The term t then codes the familiar real n maps to r_{i_n}(0), which is outside every finite factor. Lemma 100 shows that changing the representation of the independent bits cannot remove the obstruction for all ground countable sequences.

## 96. The extra saturation assumption is compatible with countable cofinality

**Proposition 103.** Every countable nonstandard ground model K_0 of PA has, in W, a cofinal elementary extension K of cardinality (2^aleph_0)^W that is saturated for bounded countable types in W. In particular, K can have countable cofinality and still meet the hypothesis of Proposition 102.

**Proof.** Write mu=(2^aleph_0)^W. Since mu^aleph_0=mu, the usual elementary-chain construction gives a ground omega-one-saturated elementary extension L of K_0 of size mu. For completeness, use omega-one rounds, each realizing all at most mu countable types over the model at the start of that round. Any countable set of parameters in the union occurs in some round, which proves saturation.

Take the cofinal hull

\[
 K=\{x\in L:(\exists a\in K_0)\ x<a\}.
\]

This cut is closed under arithmetic Skolem functions. Indeed, PA bounds each such function on any internally finite box with bounds in K_0 by another element of K_0. Hence K_0 prec_cof K prec_end L. Any bounded countable type over K is realized in L, and its old bound puts the realizing tuple in K. Thus K has the asserted bounded saturation. Its standard system is the full ground power set of omega, either by its digit types or by the elementary end extension into L. This gives |K|=mu. The countable K_0 is cofinal in K. QED.

This sharpens the scope of the obstruction. The failure of uniform counting is not explained solely by a ground model having uncountable cofinality. Even a ground model cofinal over the countable base used in our positive constructions can have enough bounded sequence coding to force the unwanted trace.

There are still two missing implications for a Scott Problem counterexample. We have not shown that an arbitrary realizer of S_fin can be made to contain such a ground K while preserving S_fin. Even if it contains K, its elements coding the new random reals need not have independent fair bits at nonstandard positions of K. Proposition 46 provides a different one-coordinate construction through Boolean homomorphisms; it does not prescribe this counting law. Thus Proposition 102 is a proved obstruction to a specified law, not a nonrealizability theorem for S_fin.

The new arguments use Lemma 44, conditional expectation onto the algebra generated by independent events, the ccc, bounded PA coding, and elementary compactness. They do not use Theorem 64 or any exchangeable-representation theorem. The self-audit checked localization below arbitrary positive conditions, the choice of a fixed ground countable witness, the explicit old bound on the table or sequence code, and preservation of cofinality in Proposition 103. Independent review is still pending. No ZFC counterexample is proved, the goal remains active, and neither manuscript was changed.

## 97. Filling the whole old standard cut and ultrafilter limits

The interrupted reading and credence pass added no mathematical result. This pass checks whether the independent-bit hypothesis in Proposition 102 follows from coding a random real. First we identify exactly what a different construction, filling the old standard cut, requires.

Let M be a nonstandard PA model, and write S=SSy(M). If U is a nonprincipal ultrafilter on the Boolean algebra S, define

\[
 \delta_U(S)=\left\{\{n:B_n\in U\}:B\in S\right\},\qquad
 B_n=\{k:\langle k,n\rangle\in B\}.
\]

Here U need only decide the members of S. Extending it to an ultrafilter on the ambient power set does not change this operation. No arithmetic closure of S is assumed.

**Proposition 104.** Every such U gives a cofinal elementary extension N_U of M, generated over M by an element c, such that

\[
 n<c<d\quad(n\in\omega,\ d\in M\setminus\omega),
 \qquad \operatorname{SSy}(N_U)=\delta_U(S).             \tag{104.1}
\]

Conversely, if M prec N and c in N satisfies the inequalities in (104.1), there is a nonprincipal ultrafilter U on S for which

\[
 \operatorname{SSy}(\operatorname{Hull}_N(M\cup\{c\}))
       =\delta_U(S).
\]

The hull is isomorphic over M to the bounded definable ultrapower used in the first construction.

**Proof.** Fix a nonstandard b in M and put I=[0,2^b)^M. The map

\[
 \tau(D)=\{k\in\omega:M\models D(k)\}
\]

from M-definable subsets of I to S is a Boolean homomorphism onto S. Standard traces of parameter-definable sets belong to S by PA coding; conversely a binary code for any A in S defines a set with standard trace A. Pull U back along tau and form the definable ultrapower on I. Los's theorem applies because PA has definable Skolem functions. Every definable function on I has an old bound, so the extension is cofinal and is generated by c=[id_I]. The standard traces of {k:k>n} and {k:k<d} are respectively cofinite and all of omega when n is standard and d is old nonstandard. Thus c satisfies (104.1).

For every M-definable function f:I to M, the array

\[
 B_f=\{\langle k,n\rangle:k,n\in\omega\text{ and }
                          M\models\operatorname{Bit}(f(k),n)\}
\]

belongs to S. Its U-limit is exactly the standard trace of [f]. This proves SSy(N_U) contained in delta_U(S).

For the reverse inclusion, take B in S and an old element a coding it. Fix an old nonstandard u. PA defines a function f on I with f(k)<2^u and

\[
 (\forall n<u)\bigl[
 \operatorname{Bit}(f(k),n)
   \leftrightarrow\operatorname{Bit}(a,\langle k,n\rangle)\bigr].
\]

Bounded coding supplies f even though k ranges over a nonstandard interval. For each standard n, the truth set for the nth bit of f has standard trace B_n. Hence [f] codes the U-limit of B. This proves equality.

For the converse, define A in U when N satisfies D(c), where D is any M-definable set with standard trace A. This is independent of D. If two definitions have the same standard trace, their symmetric difference is either empty or has an old nonstandard least member. Elementarity and the upper bounds on c put c below that difference. The Boolean operations now show that U is an ultrafilter. It is nonprincipal because c exceeds all standard numbers and the same least-element argument applies to each finite standard trace. Evaluation f -> f^N(c) identifies the definable ultrapower with Hull_N(M union {c}). The preceding trace calculation applies. QED.

**Corollary 105.** For a realizable Scott set S, the following are equivalent:

1. Some nonprincipal U on S satisfies delta_U(S)=S.
2. Some PA model with standard system S has a standard-system-preserving elementary extension filling its entire old standard cut.
3. Every PA model with standard system S has such an extension, which can be taken cofinal and generated by one new element.

**Proof.** Proposition 104 gives 1 implies 3 and 2 implies 1; 3 implies 2 uses realizability. For 2 implies 1, the hull's standard system lies between S and the unchanged standard system of the containing extension. QED.

This property forces arithmetic closure. For A in S, the A-computable array whose nth row is {k:Phi_n^A(n) halts within k steps} belongs to S. Its U-limit is A', for every nonprincipal U. Thus delta_U(S)=S implies A' in S. More importantly, arithmetic closure and realizability do not suffice for this extension property: Proposition 23 supplies a relative-consistency counterexample. The filled cut below a finitely generated submodel in Lemma 19 must not be substituted for a cut below all old nonstandard elements of M.

## 98. A random code can have zero bits at every old nonstandard position

**Proposition 106.** Let W be a ZFC ground, let K in W be a PA model with SSy(K)=P(omega)^W, and let r be random over W. In W[r] there is a cofinal elementary extension N of K, generated over K by an element c, such that

\[
 \begin{gathered}
 \operatorname{SSy}(N)=\mathcal P(\omega)^{W[r]},\\
 n<c<d\quad(n\in\omega,\ d\in K\setminus\omega),\\
 N\models\operatorname{Bit}(c,n)\ \Longleftrightarrow\ r(n)=1
          \quad(n\in\omega),\\
 N\models\neg\operatorname{Bit}(c,d)
          \quad(d\in K\setminus\omega).
 \end{gathered}                                         \tag{106.1}
\]

No restriction on the ground continuum or saturation of K is needed. In particular K may be a model from Proposition 103.

**Proof.** Work in W[r]. Add a constant c to the elementary diagram of K. Require c>n for each standard n, c<d for each old nonstandard d, and the standard binary digits specified by r. Every finite part is satisfiable in K: choose a standard natural number larger than the finitely many standard lower bounds and with the prescribed finite binary pattern. Such numbers are unbounded in omega, and every one lies below all the old nonstandard upper bounds.

Compactness gives an elementary extension containing c. Take N to be the Skolem hull of K together with c, performing both constructions inside W[r]. Fix any old nonstandard b. Since c<b, and PA bounds each definable function on the old internally finite interval [0,b), every element of the hull lies below an old K-element. Thus K is cofinal in N.

Because N is a set in W[r], all its standard traces belong to W[r]. Its standard system contains the ground reals through K and contains r through c. Lemma 25 says that these generate P(omega)^{W[r]} as a Turing ideal, proving equality.

Finally c<d for each old nonstandard d. PA proves d<=2^d and Bit(c,d) implies 2^d<=c, so all the indicated nonstandard bits are zero. QED.

The cut-and-digit construction works for any real in any ZFC outer model containing K. Randomness is used only in Lemma 25 to identify the entire standard system with the reals of W[r]. No Boolean homomorphism extension or probability-law representation is needed for Proposition 106.

This directly separates the two hypotheses left open after Proposition 103. Even if a realizer is required to extend a ground K saturated for bounded countable types, an element coding the new random real need not have independent fair bits at old nonstandard positions. Proposition 106 supplies the opposite behavior at all those positions, with the exact full standard system of the one-random extension. Thus the second missing implication cannot be justified by the one-coordinate coding requirement alone.

The argument does not construct a realizer of S_fin for arbitrarily many original coordinates over a large ground. Its standard-system calculation uses every real of W[r]; after infinitely many coordinates the corresponding full real set contains reals excluded from S_fin. Coherence between the different finite factors remains the unresolved step. A counterexample proof still needs an obstruction that applies to arbitrary choices of coding elements and does not assume either the counting law or the extra extension property of Corollary 105.

The self-audit checked both inclusions in the standard-system calculations, independence of the representatives defining U in Proposition 104, the old bound for each definable-ultrapower or Skolem-hull element, finite satisfiability using standard witnesses in Proposition 106, and the zero-bit assertion at old nonstandard positions. These arguments do not use the exchangeable-representation results. Independent review remains pending. No ZFC counterexample is proved, the goal remains active, and the manuscripts are unchanged.

## 99. Low c.e. ideals whose incomplete upper bounds avoid prescribed measures

The preceding pass made progress through Propositions 104--106. This pass examines the all-coordinate question from Section 85. The necessary finite-join bound in Lemma 87 is not enough to justify an extension construction. The obstruction can already be placed in a countable ground sequence of c.e. sets.

Two external computability results are used below. Robinson's low splitting theorem gives, for each low c.e. set A, low c.e. sets B_0,B_1 with

\[
       A\le_T B_0,B_1,\qquad B_0\oplus B_1\equiv_T0'.   \tag{107.1}
\]

For computable A this is the low form of Sacks splitting. The form with a low c.e. lower bound, including lowness of both outputs, is stated explicitly as Theorem 8 in M. M. Arslanov, *Model-Theoretic Properties of Turing Degrees in the Ershov Difference Hierarchy* (2012), and as Theorem 1.2.9 in Ingram Bondin's dissertation. It is not being inferred merely by relativizing Sacks splitting, which would not by itself give absolutely c.e. outputs.

- Arslanov's author-posted article, Theorem 8: https://www.researchgate.net/publication/257846700_Model-theoretic_properties_of_turing_degrees_in_the_Ershov_difference_hierarchy
- Bondin, printed page 13, Theorem 1.2.9: https://etheses.whiterose.ac.uk/id/eprint/22019/1/Ingram%20Bondin%20-%20PhD%20dissertation.pdf
- Robinson's original article: https://annals.math.princeton.edu/1971/93-2/p05

The second input is Day--Reimann, *Independence, relative randomness, and PA degrees*, Corollary 2.1:

\[
 A\text{ c.e.},\ P\text{ of PA degree},\ A\not\le_T P
                 \quad\Longrightarrow\quad0'\le_T A\oplus P.
                                                               \tag{107.2}
\]

Its hypotheses and conclusion were checked directly in the authors' paper, printed page 8: https://arxiv.org/pdf/1207.2533 . No lowness hypothesis on P is required.

**Lemma 107.** For any countable sequence (nu_j:j<omega) of Borel probability measures on Cantor space, there is a Turing-increasing sequence (A_n:n<omega) of low c.e. sets such that, for every j,

\[
 \nu_j\bigl(\{Y:0'\not\le_TY\ \land\
                         (\forall n)\ A_n\le_TY\}\bigr)=0.     \tag{107.3}
\]

A_0 may be any prescribed low c.e. set. The measures and the sequence can all be constructed inside a given ZFC ground. No effective enumeration or effective measure comparisons are asserted. Each A_n is c.e., but the sequence need not be uniformly c.e.

**Proof.** For a real A put

\[
                   E(A)=\{Y:A\le_TY\text{ and }0'\not\le_TY\}.
\]

These are Borel sets. Use a schedule j(n) visiting each natural number infinitely often. At stage n choose B_0,B_1 as in (107.1) above A_n. Both E(B_i) are contained in E(A_n), and they are disjoint: an element of their intersection would compute B_0+B_1 and hence 0'. Therefore one i satisfies

\[
                  \nu_{j(n)}(E(B_i))
                        \le\tfrac12\nu_{j(n)}(E(A_n)).
\]

Set A_{n+1}=B_i. The resulting sequence is increasing in Turing degree and remains low and c.e. For each fixed j the sets E(A_n) decrease, and their nu_j-measures are at least halved at every stage assigned to j. Continuity from above proves (107.3). All choices and Borel measure evaluations are available in ZFC. QED.

The restriction to incomplete upper bounds is essential. The complete degree 0' bounds every A_n. The argument does not assert that their entire upper cone is null under every chosen measure.

## 100. Finite-join lowness does not ensure a Scott enlargement under the random bound

Let (w_j:j<omega) be any ground countable list of reals. For a joint random extension with original coordinate set I define

\[
 \mathcal Q(w,I)=\{Y:(\exists j)(\exists F\in[I]^{<\omega})\
                                      Y\le_Tw_j\oplus r_F\}.
\]

No ideal property of this family is needed in the next theorem. In the main application the list has the single oracle w_0=0', so Q(w,I)=Q_1^I.

**Theorem 108.** In W one can choose a Turing-increasing sequence of low c.e. sets (A_n) such that, in every joint random extension W[G] with any ground coordinate set I,

\[
 Y\in\mathcal Q(w,I),\quad(\forall n)\ A_n\le_TY
                  \quad\Longrightarrow\quad0'\le_TY.          \tag{108.1}
\]

Consequently no Scott set S satisfying

\[
 \{A_n:n<\omega\}\subseteq S\subseteq\mathcal Q(w,I),
                         \qquad0'\notin S                     \tag{108.2}
\]

exists.

**Proof.** In W enumerate the Borel maps obtained by totalizing each Turing functional x -> Phi_e^{w_j+x}: use its output if it is a total binary real, and use the computable zero real otherwise. Their pushforward laws under fair-coin measure form a countable list of ground probability measures. Include also the constant maps arising from total computations Phi_e^{w_j}, to handle empty coordinate supports without a separate assumption on I. Apply Lemma 107 to this list.

For each j,e, the set of inputs on which Phi_e^{w_j+x} is an incomplete real bounding every A_n is a ground-coded Borel null set. Every nonempty finite tuple r_F, interleaved into one real, is random over W and avoids this set. Constant readers handle F empty. This proves (108.1). Each functional and finite tuple is handled by its own ground null set; no uncountable union of null sets is claimed to be null.

Suppose S satisfies (108.2). The Scott property supplies P in S of PA degree, for instance a binary DNC function. For each n, if A_n is not computable from P, (107.2) gives 0' <=_T A_n+P. Closure of S under joins and Turing reducibility would then put 0' in S. Hence P computes every A_n. Since P belongs to Q(w,I), (108.1) again puts 0' in S, a contradiction. QED.

**Corollary 109.** Take w_0=0' in Theorem 108, and set

\[
 \mathcal I=\{x:(\exists n)\ x\le_T A_n\},\qquad
 \mathcal J=\{x:(\exists n)(\exists F\in[I]^{<\omega})\
                                      x\le_T A_n\oplus r_F\}.
                                                               \tag{109.1}
\]

Then I is a countable ground Turing ideal consisting of low sets, and J is a Turing ideal contained in Q_1^I. It contains every original coordinate and omits 0'. It satisfies the full finite-join lowness conclusion of Lemma 87. Nevertheless J has no Scott enlargement inside Q_1^I.

Here the calligraphic I is the Turing ideal; the plain I remains the coordinate index set.

**Proof.** The ideal assertions follow from the increasing degrees of A_n and closure under finite unions of coordinate supports. By Lemma 84,

\[
                      (A_n\oplus r_F)'\equiv_T0'\oplus r_F.
                                                               \tag{109.2}
\]

If 0' belonged to J, (109.2) would make 0'' computable from 0'+r_F for some finite F, contradicting the ground cone-avoidance calculation in Corollary 86.

To verify the exact quantifiers of Lemma 87, suppose x_0,...,x_m are in J and each is computable from 0'+r_F, with this F not necessarily one of their original witnesses in (109.1). For each l choose n_l,H_l with x_l <=_T A_{n_l}+r_{H_l}. Work over W_F. The real x_l belongs to W_F, and the unused coordinates H_l minus F are random over W_F. The measure-zero cone argument therefore gives

\[
                         x_l\le_T A_{n_l}\oplus r_F;
\]

otherwise those unused coordinates would compute a fixed W_F-real not computable from the W_F oracle A_{n_l}+r_F. Choose N bounding all n_l. Equation (109.2) now yields

\[
               (x_0\oplus\cdots\oplus x_m\oplus r_F)'
                                        \le_T0'\oplus r_F.
\]

Theorem 108 excludes a Scott enlargement omitting 0'. If the coordinate set is infinite, any Scott enlargement inside Q_1^I contains all original coordinates and hence omits 0' by Lemma 87. If the coordinate set is finite and an enlargement contains 0', it also contains the finite join r_I and thus the top oracle 0'+r_I for Q_1^I. A Scott set cannot have a greatest Turing degree: its binary DNC tree relative to that degree would have no path computable in the degree. This also covers the empty coordinate set. Thus no Scott enlargement inside Q_1^I exists. QED.

Every finite initial segment A_0,...,A_N can nevertheless be included in a countable Scott set under the same Q_1 bound together with any specified ground-countable family of original coordinates. Repeat the construction of Proposition 88 with initial oracle A_N instead of the computable oracle. Its induction starts because A_N is low, and fresh randomness and the relative low basis theorem preserve the same bounds. Thus the obstruction appears when all the prescribed ground sets are required simultaneously; it is not a failure of any finite initial segment.

This does not answer the original all-coordinate existence question. A Scott family can avoid the prescribed ideal I, and neither I nor J is a Scott set. In particular, the result is not a Scott Problem counterexample. It rules out the proposed unrestricted extension step: passing all finite-join lowness tests does not ensure that a partial ideal can be completed to a Scott set within Q_1, even when arbitrarily many auxiliary original random coordinates are available. A successful construction must impose additional coherence conditions before such a countable limit occurs.

The self-audit checked the absolutely c.e. low-splitting input, disjointness of the incomplete upper-cone events, measure halving under an infinite fair schedule, Borel totalization of partial readers, empty coordinate supports, and the exact hypothesis used from Day--Reimann. It also checked the support reduction in Corollary 109 and the distinction between a Turing ideal and a Scott set. These results do not use the exchangeable-representation theorem. Independent review remains pending. The large-ground full random candidate and the unrestricted all-coordinate Scott-family question remain open. No ZFC counterexample is proved, the goal remains active, and the manuscripts are unchanged.

## 101. Random inputs do not improve a fixed oracle's binary-DNC ability

The preceding turn gave a credence estimate and made no mathematical progress. This pass checked whether the obstruction in Theorem 108 can distinguish Scott sets from PA standard systems. The degree argument already obstructs the Scott property. The following preservation calculation strengthens its scope and allows the obstruction to be placed above an existing countable PA model.

Write DNC_2(z) for the binary functions f such that f(e) differs from Phi_e^z(e) whenever the latter is defined. Say w >> z when w has PA degree relative to z, so in particular z <=_T w and w computes a member of DNC_2(z).

**Lemma 110.** Let z,w be ground reals. If w computes no member of DNC_2(z), then

\[
 \lambda\{x:(\exists e)\ \Phi_e^{w\oplus x}\in\mathrm{DNC}_2(z)\}=0.
                                                               \tag{110.1}
\]

Consequently adjoining finitely many mutually random reals over the ground cannot give w that ability.

**Proof.** Fix a functional e and suppose its success set has positive measure. The set is Borel. Choose a finite cylinder [sigma] on which its conditional success probability exceeds 3/4. For each input k, the conditional probabilities that Phi_e^{w+x}(k) converges to 0 or to 1 are lower semicomputable in w. Their sum exceeds 3/4. Search for one of these two probabilities to exceed 1/3, and output the corresponding bit. The search terminates because one probability exceeds 3/8. If Phi_k^z(k) is a binary value, the probability of outputting that forbidden value is less than 1/4, since every such output is a failure of the DNC condition. Thus the selected bit is never forbidden. This gives a w-computable member of DNC_2(z), a contradiction. The finite cylinder is hard-coded into the computation; no effective way to find it is asserted. Take the countable union over e. Every nonempty finite tuple of original randoms avoids this ground-coded null set, and an empty tuple adds no oracle. QED.

This is the usual density proof of preservation of non-PA degree by sufficiently random inputs, stated here with the two ground oracles distinguished. It uses no sampling representation or uniformization theorem.

For a single ground oracle w put

\[
 \mathcal Q_w^I=\{x:(\exists F\in[I]^{<\omega})\
                                      x\le_Tw\oplus r_F\}.
\]

**Proposition 111.** For any ground coordinate set I:

1. If S is a Scott subset of Q_w^I and z is a ground member of S, then w >> z. In particular, w does not belong to S.
2. Q_w^I contains a Scott set if and only if w has PA degree. When it does, there is already such a Scott set in the ground, consisting of reals computable from w.
3. Every ground member of every Scott subset of Q_1^I is low. No assumption about which original random coordinates belong to S is required.

**Proof.** Ground cone avoidance first gives z <=_T w: otherwise no finite random tuple over the ground could make z computable from w. Choose a path p in S through the binary DNC tree relative to z. Some w+r_F computes p. Lemma 110 implies that w itself computes a member of DNC_2(z). Together with z <=_T w this gives w >> z. Taking z=w is impossible by diagonalization.

For item 2, apply item 1 to the computable real. Conversely, a PA degree w computes a member of the nonempty computably closed class of complete consistent Henkin theories extending PA with a constant larger than every standard numeral. The resulting countable nonstandard term model has elementary diagram computable from w. Its standard system is a countable ground Scott set, and every member is computable from w.

For item 3, item 1 gives z <=_T 0' and 0' >> z. The set 0' is c.e. relative to z. The relativized Arslanov completeness criterion therefore gives z' <=_T 0'. Hence z is low. The use of this criterion is the same as the final step in the proof of Day--Reimann, Theorem 2.2; the c.e. set to which it is applied is 0' relative to z. Here z itself need not be absolutely c.e. QED.

Source for that application of relativized Arslanov: Day and Reimann, *Independence, relative randomness, and PA degrees*, proof of Theorem 2.2, printed page 9, https://arxiv.org/pdf/1207.2533 .

Thus the omission of 0' in Theorem 108 is automatic when the proposed Scott set is contained in Q_1. This also removes the need for the finite/infinite coordinate-set distinction in the last paragraph of the proof of Corollary 109. Proposition 111 does not assert that the ground intersection of a Scott set is itself a Scott set, or that a Scott subset of Q_1 can contain all the original coordinates.

## 102. The bad ideal can extend any prescribed low ground base

**Theorem 112.** Let z be any low ground real. There is a ground Turing-increasing sequence (A_n:n<omega), with A_0=z, such that:

1. Each A_n is c.e. in z and low, and z <=_T A_n.
2. In every joint random extension, with any ground coordinate set I, no Scott subset of Q_1^I contains every A_n.
3. The ideal

\[
 \mathcal J_z^I=\{x:(\exists n)(\exists F\in[I]^{<\omega})\
                                    x\le_T A_n\oplus r_F\}
                                                               \tag{112.1}
\]

contains z and every original coordinate, satisfies the full finite-join lowness condition of Lemma 87, and has no Scott enlargement inside Q_1^I.
4. For each N and each ground-countable D contained in I, there is a countable Scott set S_N in W[G_D] containing z, A_0,...,A_N and every r_i for i in D, with S_N contained in Q_1^D.

In particular, if C is a prescribed countable ground Scott set with a low upper bound z, every S_N and J_z^I contains C.

**Proof.** Relativize Lemma 107 to z. Robinson splitting, in its c.e.-relative-to-z form, splits z' into two sets low over z above any given z-c.e. set low over z. Include z in both outputs. For an increasing sequence starting at z, use the events

\[
                  E_z(A)=\{Y:A\le_TY\text{ and }z'\not\le_TY\}.
\]

The two events furnished by a splitting are disjoint subsets of E_z(A), exactly as before. Apply the measure-halving construction to the countable list of laws of totalized readers Phi_e^{0'+x}, including constant readers. It follows, as in Theorem 108, that

\[
 Y\in\mathcal Q_1^I\ \land\ (\forall n)\ A_n\le_TY
                      \quad\Longrightarrow\quad z'\le_TY.    \tag{112.2}
\]

The entire sequence is chosen in W. Each member is individually c.e. in z; no uniformly z-c.e. enumeration of the sequence is claimed. Since every A_n is low over z and z is low, A_n' is equivalent to z', hence to 0'.

Suppose a Scott subset S of Q_1^I contains every A_n. By Proposition 111, 0' is absent from S. Choose P in S with P >> z. The relativization of Day--Reimann Corollary 2.1 says that, if a z-c.e. A_n is not computable from P, then z' <=_T A_n+P. This would put 0' in S. Thus P bounds every A_n, and (112.2) gives the same contradiction. This proves item 2.

The proof of the finite-join bound for J_z^I in Corollary 109 used the lowness of the A_n, not their absolute c.e. status. It applies unchanged: (A_n+r_F)' is equivalent to 0'+r_F, and ground cone avoidance over W_F reduces any alternative finite support to F before taking the maximum of the finitely many n's. Item 2 excludes every Scott enlargement of this ideal. Finally, repeat Proposition 88 with initial oracle A_N to obtain S_N. The finite-coordinate low-basis construction takes place in W[G_D] and retains the same 0'+r_F bounds. QED.

This strengthens the obstruction beyond partial ideals with no prescribed Scott subfamily. It can contain an existing countable Scott set and a low upper bound for that set. The extension failure remains an obstruction to Scott closure itself, so it still does not supply a Scott Problem counterexample.

## 103. Finite requirements have cofinal realizers over one fixed PA model

**Corollary 113.** Let K be a ground countable nonstandard PA model whose elementary diagram has a low real code z. Apply Theorem 112 to z. Fix a ground-countable coordinate set D contained in I. For every N there is a countable cofinal elementary extension K prec K_N in W[G_D] such that

\[
 \{z,A_0,\ldots,A_N\}\cup\{r_i:i\in D\}
       \subseteq\operatorname{SSy}(K_N)\subseteq\mathcal Q_1^D.
                                                               \tag{113.1}
\]

Nevertheless no PA model whose standard system is contained in Q_1^I codes every A_n. In particular these finite-stage extensions cannot be chosen as an elementary chain K_0 prec K_1 prec ... satisfying (113.1).

**Proof.** Take the countable Scott set S_N from Theorem 112. It contains z and therefore every standard trace from K. We use the following countable construction: if a countable Scott set S contains a code for the elementary diagram of a countable nonstandard K, then K has a countable cofinal elementary extension with standard system exactly S.

Fix a nonstandard b in K and externally enumerate S as (X_m). Inductively choose complete types p_m over K of finite tuples c_0,...,c_{m-1}, with their real codes in S, so that the types restrict coherently and each c_j is below 2^b and codes X_j. At the next step the old complete type, the elementary diagram of K, and the digit requirements for c_m form a consistent theory computably enumerable in p_m+X_m+z. To check finite consistency, choose a standard natural number satisfying the finitely many requested digits of X_m; it is below 2^b and imposes no additional condition on the old tuple. The Scott property supplies a coded completion of this theory, giving p_{m+1} in S.

Compactness realizes the coherent types, and take the Skolem hull of K and all c_m. Every standard trace of a Skolem term is computable from one p_m together with z and hence belongs to S. The designated generators code every X_m, giving equality of standard systems. PA bounds each definable Skolem function on the internally finite box [0,2^b)^m; the bound is in K by elementarity. Thus the hull is cofinal over K. This proves the countable construction and (113.1).

A model coding every A_n under Q_1^I would have a Scott standard system forbidden by Theorem 112. If the K_N formed an elementary chain, its union would be a PA model with standard system the union of their standard systems, still contained in Q_1^I and containing every A_n. This is impossible. The same argument excludes a coherent chain of elementary embeddings with the indicated standard-system bounds. QED.

Such starting models K exist by the low basis theorem applied to a computable Henkin construction for PA with a distinguished nonstandard element. No recursive saturation of K is required in Corollary 113. The obstruction already exists without random coordinates and persists when arbitrarily many original random coordinates are made available under Q_1.

The distinction from the target remains essential. Each finite-stage S_N is an actual Scott set with an actual PA realizer. Their choices cannot be made into the indicated chain, but the ideal generated by all the required A_n is not an actual Scott set under the bound. If the bound is dropped, the countable prescribed data has a countable Scott enlargement and therefore a PA realizer. A counterexample still requires an actual Scott set and an obstruction to every PA realizer of that set.

The self-audit checked the 3/4 versus 1/3 density thresholds, the nonuniform finite cylinder, empty coordinate supports, the use of Arslanov relative to z, and the relativized splitting input. It also checked that the sequence of A_n is not asserted to have an effective joint enumeration, that the positive finite-stage result codes only a prescribed countable coordinate set, and that each cofinal extension preserves its entire chosen Scott set. No exchangeable-representation result is used in these new arguments. Independent review remains pending. No ZFC counterexample is proved; both the large-ground full random candidate and the all-coordinate Scott-subfamily question remain open. The goal remains active and the manuscripts are unchanged.

## 104. A Fubini product produces uncountably many independent events

The user resumed the counterexample goal on November 6. The last saved mathematical pass, Sections 101--103, made progress. The intervening EFA manuscript edit was completed, but made no progress toward a ZFC counterexample. This pass returns to the full random family and tests a proposed way of amalgamating its one-variable coding types.

Work in W. A free finitely additive probability on P(omega) assigns measure zero to every finite set. Let mu and eta be two such probabilities. Assume that the ordinary binary-digit functions on omega have independent fair distributions under mu. This means that every prescription of k distinct standard binary digits has mu-measure 2^{-k}.

For A contained in omega squared, define the iterated Fubini probability

\[
 \nu(A)=\int_m \mu(\{n:(n,m)\in A\})\,d\eta(m).       \tag{114.1}
\]

The integral is the finitely additive integral of a bounded real sequence. It is defined by uniform approximation by finite-valued sequences. No countable additivity or interchange of the two integrals is assumed.

**Proposition 114.** The probability nu has an independent fair family indexed by all ground reals. In particular, the metric Boolean algebra obtained by identifying nu-null symmetric differences has density at least the ground continuum, even if both marginal metric algebras are separable.

**Proof.** For z in 2^omega, put

\[
 p_z(m)=2^m+\sum_{i<m}z(i)2^i,
 \qquad
 A_z=\{(n,m):\operatorname{Bit}(n,p_z(m))=1\}.           \tag{114.2}
\]

Fix distinct z_1,...,z_k and desired bits epsilon_1,...,epsilon_k. For every sufficiently large standard m the positions p_{z_1}(m),...,p_{z_k}(m) are distinct. The mu-measure of the corresponding n-section of the Boolean combination of the A_z's is therefore 2^{-k}. The section-measure sequence differs from that constant at only finitely many m. Since eta is free, (114.1) gives measure 2^{-k} to the Boolean combination. This proves independence and fairness. In particular nu(A_z triangle A_w)=1/2 for z different from w. Disjoint metric balls of radius less than 1/4 give the density lower bound. QED.

The source of the new independent bits is explicit. The second variable chooses a standard position at which distinct ground reals have distinct prefixes; the first variable supplies fair bits at all those positions. The marginal law need not be the internal uniform-counting law from Sections 91--96.

## 105. The Fubini law cannot preserve the finite-random standard system

Let K in W be any PA model with SSy(K)=P(omega)^W. No saturation is assumed. Let B_I be a joint random algebra, with any ground set I of original whole-real coordinates. For a K-definable relation theta(x,y,a), let

\[
 T_{\theta,a}=\{(n,m)\in\omega^2:
                     K\models\theta(\bar n,\bar m,a)\}.
\]

Suppose names dot N, dot x, dot y are forced to give K prec dot N and a pair of elements of dot N. Say that the pair has the standard-trace Fubini law nu if, for every such formula and parameter,

\[
 \lambda_I\bigl(\|\dot N\models
               \theta(\dot x,\dot y,a)\|\bigr)
                       =\nu(T_{\theta,a}).             \tag{115.1}
\]

Here nu is as in Proposition 114. This is an additional hypothesis about the full joint law, not a consequence of independence of the standard digits of x and y.

**Theorem 115.** Under (115.1),

\[
 1\Vdash_{B_I}\operatorname{SSy}(\dot N)
                                  \not\subseteq S_{\rm fin}^I.
                                                               \tag{115.2}
\]

**Proof.** Choose in W a coding element a_z in K for every ground real z. The K-formula

\[
 \varphi_z(x,y)=
 \operatorname{Bit}\bigl(x,2^y+(a_z\bmod 2^y)\bigr)
\]

has standard trace A_z from (114.2). Applying (115.1) to finite Boolean combinations of these formulas and using Proposition 114 shows that

\[
 b_z=\|\dot N\models\varphi_z(\dot x,\dot y)\|
\]

is an uncountable independent fair family in B_I. Lemma 100 supplies a sequence (z_j:j<omega) in W such that

\[
 1\Vdash\{j:b_{z_j}\in G\}\notin S_{\rm fin}^I.        \tag{115.3}
\]

Code the entire sequence into the ground real
Z={pair(j,i):z_j(i)=1}, and choose a_Z in K coding Z. PA defines the row-prefix function

\[
 R(a,j,m)=\sum_{i<m}\operatorname{Bit}(a,\operatorname{pair}(j,i))2^i.
\]

Consider the single formula

\[
 \psi(x,y,a,j)=\operatorname{Bit}(x,2^y+R(a,j,y)).       \tag{115.4}
\]

For each standard j, the standard trace of psi(x,y,a_Z,j) is exactly A_{z_j}. In particular, its symmetric difference with the standard trace of varphi_{z_j} is empty. Apply (115.1) to the symmetric-difference formula. Its Boolean value has measure zero and hence is zero. Thus, simultaneously for all standard j, the two formulas agree at the named pair.

The real {j:dot N models psi(dot x,dot y,a_Z,j)} belongs to SSy(dot N), since it is the standard trace of one parameter-definable set in a PA model. By (115.3) it is outside S_fin^I. This proves (115.2). QED.

This removes the bounded-countable-saturation assumption needed for the different counting-law obstruction in Proposition 102. Coding all ground reals is enough: only the one ground real Z is needed after the sequence from Lemma 100 has been chosen. The theorem also excludes repairing the Fubini construction by adding arbitrarily many auxiliary original random coordinates. It does not exclude other joint laws or arbitrary realizers.

## 106. Independent marginals have a separable amalgamation, but not the Fubini one

The distinction in the last paragraph can be checked by a positive construction. Let h:P(omega)^W -> B_1^W be a Boolean homomorphism killing finite sets and taking the event that the nth binary digit is 1 to the nth coordinate-bit event. Such an h exists: first define it on the algebra of finite modifications of periodic binary-cylinder sets, and then apply the complete-Boolean-algebra extension theorem used in Section 15. Let mu(A)=lambda(h(A)). Its metric algebra is separable and it satisfies the hypothesis on mu in Proposition 114.

**Proposition 116.** For any ground K with SSy(K)=P(omega)^W, a two-random extension W[r,s] contains a cofinal elementary extension N of K generated by a pair x,y such that:

1. x and y code r and s respectively, and both lie above every standard natural number and below every old nonstandard element of K.
2. The complete one-variable types of x and y over K have law mu and are independent. More explicitly, for unary K-formulas with standard traces A and B, the probability that both formulas hold at x and y is mu(A)mu(B).
3. The full joint type law can be chosen exchangeable under swapping x and y, and has a representation in the separable algebra B_2.
4. SSy(N)=P(omega)^{W[r,s]}.

Its joint law is necessarily different from the iterated Fubini product mu tensor mu on the full algebra P(omega squared)^W.

**Proof.** On the algebra of finite unions of rectangles in omega squared, prescribe

\[
 H_0(A\times B)=h(A)\otimes h(B)\in B_2.
\]

Finite partitions in each variable show that this is a well-defined Boolean homomorphism. The complete-Boolean-algebra extension theorem extends it to H:P(omega squared)^W -> B_2. Thus the rectangle marginals remain independent, while the values on arbitrary mixed sets are not prescribed by iterated integration.

Exchangeability can also be retained. Let tau swap the two coordinates, on both the domain and the range, and let q be the event r<lex s. The diagonal has measure zero, so tau(q)=not q. Replace H by

\[
 H_{\rm sym}(A)=
 (q\wedge H(A))\vee
 (\neg q\wedge\tau(H(\tau A))).                         \tag{116.1}
\]

The two disjoint pieces preserve Boolean operations. On every rectangle both pieces give H_0, and tau(H_sym(A))=H_sym(tau A). Hence H_sym is an equivariant extension of the same rectangle map.

Use the actual B_2 generic filter to pull H_sym back to an ultrafilter on the ground algebra P(omega squared). Pull that ultrafilter back again along the standard-trace homomorphism on the K-definable subsets of K squared. It determines a complete pair type over K. Every finite subset has a standard pair witness in K: its selected intersection has nonzero H_sym-image, so its standard trace is nonempty. Compactness realizes the type in W[r,s]. Let N be the Skolem hull of K and the resulting x,y.

The marginal maps give the stated digits. Free marginals put x and y above every standard number; sets of standard pairs bounded coordinatewise by any old nonstandard d have full trace omega squared, so x,y<d. Bounding each definable Skolem function on one old internally finite box proves that K is cofinal in N. Rectangle probabilities and (116.1) prove items 2 and 3.

All traces of N belong to W[r,s]. Conversely its standard system contains every ground real through K and contains r,s through x,y. By the continuous-reading calculation of Lemma 25, those reals generate P(omega)^{W[r,s]} as a Turing ideal. This proves item 4. Proposition 114 shows that the Fubini product has an uncountable separated family, so it cannot equal the separably represented joint law just constructed. QED.

The positive construction covers two generators and can prescribe all one-variable ground predicates, not only standard binary digits. It does not supply compatible choices for all overlapping finite tuples. Extending each arity independently by Boolean injectivity does not establish compatibility of the face maps. The unresolved task for the full random candidate remains that global compatibility problem, or an obstruction to every possible realizer. Theorem 115 rules out one proposed amalgamation rule; Proposition 116 prevents mistaking its Fubini hypothesis for a necessary consequence of independence or symmetry.

A literature check found Wang's 2026 paper, *Some notes on uncountable models of arithmetic*, Fund. Math. 273, 93--100, https://doi.org/10.4064/fm250514-22-11 . The publisher's abstract gives an extension theorem for a model with a countably infinite initial interval. That hypothesis cannot apply to a ground K coding all ground reals: for any nonstandard a, choose nonstandard b with 2^b<=a and truncate every binary code modulo 2^b. This maps [0,a)^K onto SSy(K), so |SSy(K)|<=|[0,a)^K|. The abstract and bibliographic data were verified; the full new article was not retrieved, and no stronger conclusion from it is used here.

The self-audit checked the orientation of the iterated integral, finite exceptional sets of second-variable values, all finite Boolean combinations for independence, equality of standard traces via the symmetric-difference formula, the single ground code Z, and the exact use of Lemma 100. It also checked well-definedness of the rectangle map, equivariance and preservation of marginals in (116.1), standard finite witnesses for the pair type, and the full standard-system calculation. No exchangeable-array representation theorem is used. Independent review remains pending. No Scott Problem counterexample has been proved, the goal remains active, and neither manuscript was changed during this resumed research pass.

## 107. The exact finite-arity compatibility test

The last mathematical goal turn, Sections 104--106, made progress. The intervening version-5 EFA manuscript edit fulfilled a separate request and did not advance the counterexample. This pass checks whether the pair construction can be iterated. All Boolean algebras and maps in the following discussion belong to the ground W.

Write B_F for the measure algebra of independent Cantor inputs indexed by a finite set F. For E contained in F, write j_E^F:B_E -> B_F for the coordinate embedding and pi_E for projection from omega^F to omega^E. Suppose the Boolean homomorphisms

\[
 H_E:\mathcal P(\omega^E)^W\longrightarrow\mathbb B_E^W
\]

are already prescribed on the proper faces of F and agree under further coordinate restriction.

**Proposition 117.** There is a Boolean homomorphism H_F extending these face maps if and only if, for every collection of ground sets A_E contained in omega^E, indexed by the maximal proper faces E of F,

\[
 \bigcap_E\pi_E^{-1}(A_E)=\varnothing
 \quad\Longrightarrow\quad
 \bigwedge_E j_E^F(H_E(A_E))=0.                         \tag{117.1}
\]

If the prescribed face system is equivariant under permutations of F, the extension can be chosen equivariant too. For F={0,1,2}, condition (117.1) is precisely the test on three binary relations on the pairs 01, 02, and 12.

**Proof.** Necessity follows because a homomorphism preserves finite intersections and zero. For sufficiency, consider the subalgebra of P(omega^F) generated by all proper-face cylinders. In any finite Boolean expression, complements can be absorbed into the ground face sets, and multiple conditions on one face can be intersected. Lower-face conditions can be moved to a maximal face, using compatibility. Thus every atom of a finite calculation is an intersection as in (117.1). That condition says that every empty atom has image zero. Consequently the proposed images define a well-defined homomorphism on the cylinder-generated subalgebra. Completeness of B_F and the Boolean homomorphism extension theorem extend it to P(omega^F).

For equivariance, let Gamma be the finite permutation group of F. The events specifying the strict lexicographic order of its raw Cantor inputs partition 1 in B_F; equal inputs have measure zero. Choose one chamber q and put q_sigma=sigma(q). Given any extension H, define

\[
 \widetilde H(A)=
 \bigvee_{\sigma\in\Gamma}
 q_\sigma\wedge\sigma\bigl(H(\sigma^{-1}A)\bigr).        \tag{117.2}
\]

Disjointness of the chambers makes this a Boolean homomorphism. On the cylinder algebra every summand restricts the same prescribed image, since the face system is equivariant. Reindexing the finite join proves equivariance of the extension. QED.

The extension theorem itself therefore leaves a substantive condition to check. Completeness of the target algebra does not imply (117.1).

## 108. Independent unary types can have a nonextendible symmetric pair law

Here is a failure of (117.1) that gives an actual inconsistency over the arithmetic ground model, rather than only a failure of standard finite witnesses.

**Proposition 118.** There is a ground Boolean homomorphism

\[
 h:\mathcal P(\omega)^W\longrightarrow\mathbb B_1^W
\]

which kills finite sets and sends each ordinary binary-digit set to the corresponding input-bit event, with the following property. For every ground PA model K with SSy(K)=P(omega)^W, there is a separable, exchangeable complete pair-type law over K whose unary marginal laws are independent and induced by h, but which is not the common pair marginal of any law of three elements in elementary extensions of K. Adding auxiliary random variables cannot repair this particular pair law.

**Proof.** First construct a locally finite triangle-free graph R on omega. Partition all but finitely many integers into the intervals

\[
 B_k=[2^k,2^{k+1}),\qquad N_k=|B_k|=2^k.
\]

We require that, for every fixed epsilon>0 and all sufficiently large k, any A,B contained in B_k with sizes at least epsilon N_k have an R-edge between them. The sets A and B need not be disjoint.

For completeness, a finite probabilistic construction gives the required graphs. On N vertices take independent edges with probability p=N^{-3/4}, and put t=ceil(N^{9/10}). The expected number of triangles is at most N^{3/4}/6, so the probability of more than t triangles tends to zero. The probability that some two disjoint t-element sets have no edge between them is at most

\[
 4^N(1-p)^{t^2}\leq
 \exp\bigl(N\log4-pt^2\bigr),
\]

which tends to zero because pt^2 is at least N^{21/20}. Choose a graph satisfying both bounds. Delete one vertex from each triangle by removing all edges incident with the chosen vertices; at most t vertices become isolated. Any two sets of size at least 3t still have disjoint t-element subsets outside the deleted vertices, and hence an edge between them. The resulting graph is triangle-free, and 3t/N tends to zero. Use such a graph on each sufficiently large B_k and put no edges between blocks.

Fix a free ground ultrafilter U on the block indices, and define

\[
 d_U(A)=\lim_{k\to U}\frac{|A\cap B_k|}{N_k},\qquad
 \mathcal I=\{A:d_U(A)=0\}.
\]

This is a finitely additive probability and its null ideal. In the quotient P(omega)/I, the ordinary binary-cylinder sets form a copy of the clopen algebra of Cantor space: every cylinder of length m has d_U-measure 2^{-m}. Map this clopen algebra to the corresponding events in B_1. Boolean injectivity extends that map to the whole quotient. Composing with the quotient map gives h. Thus h kills every d_U-null set. We do not assert that lambda composed with h equals d_U; only this inclusion of null ideals is used.

If A times B has no R-edge, the block property implies d_U(A)=0 or d_U(B)=0. Indeed, positive values for both give a common U-large set of blocks on which both relative sizes are bounded away from zero. Consequently

\[
 (A\times B)\cap R=\varnothing
 \quad\Longrightarrow\quad h(A)\otimes h(B)=0.           \tag{118.1}
\]

The rectangle homomorphism from Proposition 116 can therefore be extended to the algebra generated by the rectangles and R with R assigned value 1. To check this, refine any rectangle expression into disjoint rectangular cells. Every cell disjoint from R has image zero by (118.1), which is exactly the extra relation needed when adjoining R with image 1. Boolean injectivity then supplies

\[
 H:\mathcal P(\omega^2)^W\longrightarrow\mathbb B_2^W,
 \qquad H(R)=1.
\]

Symmetrize as in (116.1). Since R is symmetric, its image stays 1, and the independent unary marginals stay h.

It remains to realize the graph as a genuinely triangle-free K-definable relation. Choose a in K coding the ground real R via a fixed arithmetic pairing function, and let E_a(u,v) mean Bit(a,pair(u,v)). For every standard b, its restriction below b is symmetric, irreflexive, and triangle-free. Overspill supplies a nonstandard b in K with all three properties below b. The formula

\[
 R_K(u,v)\quad\longleftrightarrow\quad
 u<b\ \wedge\ v<b\ \wedge\ E_a(u,v)
\]

defines a symmetric, irreflexive, triangle-free graph throughout K and has standard trace R.

Pull back a B_2-generic filter along H and then along the standard-trace map for K-formulas, as in Proposition 116. This gives the claimed complete pair type, realized in a cofinal elementary extension of K inside the two-random extension. Its generators code the two raw randoms. Its marginal types are independent, and it forces R_K(x,y).

Any proposed joint law with this pair marginal on each of the three pairs would force all three R_K-edges with probability one. Their conjunction contradicts the triangle-free sentence true in K and every elementary extension of K. This argument places no restriction on the auxiliary probability space. QED.

The truncation to an internally triangle-free R_K is necessary. A ground triangle-free standard trace, coded arbitrarily inside K, would not by itself exclude triangles at nonstandard vertices.

## 109. The same unary marginals admit compatible partial choices in every arity

The preceding obstruction does not force failure of all pair choices. This can be checked while retaining the same h and the same graph R.

**Proposition 119.** In every finite arity there are compatible, permutation-equivariant homomorphisms on the subalgebras generated by:

- all unary cylinders;
- equalities and comparisons between distinct coordinate indices;
- the graph relations R(x_i,x_j), for distinct coordinate indices;
- the ground separation relations x_i<x_j implies f(x_i)<x_j, for every ground function f:omega -> omega.

These maps agree with h on unary cylinders, assign value zero to graph edges and equalities between distinct coordinate indices, interpret order by the strict lexicographic order of the raw Cantor inputs, and assign value one to every separation relation.

**Proof.** Consider a finite Boolean calculation with nonzero proposed image. On some strict input-order chamber it has nonzero image. Consolidate the unary conditions on each coordinate into a set A_i. Each h(A_i) is nonzero, so every A_i is infinite. All graph literals in this nonzero cell require nonedges, and all separation literals require their displayed implication; a contrary literal has proposed image zero.

Choose standard integers v_i in A_i successively in the order of that chamber. At each step choose v_i in a block later than every previously used block and above the finitely many values f(v_j) required by the calculation. This is possible because an infinite subset of omega is unbounded and meets arbitrarily late finite blocks. The chosen vertices are distinct, have the specified order, have no R-edges, and satisfy every required separation relation. Thus the cell is nonempty. The atom test from Proposition 117 proves well-definedness. The assignments commute with coordinate restrictions and permutations, giving the claimed family in all arities. QED.

Each individual map extends to the full power-set algebra, but these separate extensions are not asserted to be compatible. In particular, neither the graph obstruction in Proposition 118 nor the order requirements yield a counterexample to arbitrary realizability.

## 110. What a complete sequence of face maps would prove

The exact positive implication is useful for keeping the compatibility problem tied to the full candidate.

**Proposition 120.** Suppose W contains Boolean homomorphisms

\[
 H_n:\mathcal P(\omega^n)^W\longrightarrow\mathbb B_n^W
 \qquad(1\leq n<\omega)
\]

that commute with coordinate restriction and permutations. Suppose H_1 kills finite sets and takes each binary-digit set to the corresponding raw input-bit event. Then, for every ground coordinate set I and every ground PA model K with SSy(K)=P(omega)^W, the joint random extension W[G_I] contains a cofinal elementary extension N of K with

\[
 \operatorname{SSy}(N)=
 \bigcup_{F\in[I]^{<\omega}}\mathcal P(\omega)^{W[G_F]}.
                                                               \tag{120.1}
\]

There is no bound here on the ground continuum or on |I|.

**Proof.** If I is empty, take N=K. Otherwise reindexing H_n gives a well-defined map H_F for each nonempty finite F contained in I. In W[G_I], prescribe a type in variables c_i, i in I, over K by declaring a formula theta(c_F,a) true exactly when

\[
 H_F\bigl(\{\bar m\in\omega^F:
                  K\models\theta(\bar m,a)\}\bigr)\in G_F.
                                                               \tag{120.2}
\]

Coordinate compatibility makes these decisions consistent across finite sets F. More explicitly, any finite conjunction selected by (120.2) has nonzero Boolean value under one H_F. Its standard trace is therefore nonempty, so a tuple of standard integers in K witnesses the conjunction. The selected decisions, together with the elementary diagram of K, form a consistent complete type. Compactness realizes it in an elementary extension of K. Take N to be the Skolem hull of K and the c_i.

For every i, the variable c_i is above all standard integers and below every old nonstandard integer; the respective standard traces are cofinite sets and all of omega. It codes r_i by the digit condition on H_1. Bounding each definable Skolem function on an old internally finite box makes K cofinal in N.

An element of N is a Skolem term in finitely many c_i and ground parameters from K. The sequence of Boolean values deciding its standard binary digits belongs to W and lies in B_F for that finite set F. Its binary trace thus belongs to W[G_F]. This proves inclusion of SSy(N) in the right side of (120.1). The reverse inclusion follows from Lemma 25, since SSy(N) contains all ground reals through K and all r_i through the designated generators. QED.

This is a sufficient condition, not a converse. An arbitrary PA realizer need not extend a prescribed ground K or yield a single ground family of equivariant readers. Propositions 117 and 120 identify precisely what the proposed Boolean construction must supply. Proposition 118 shows why arbitrary repeated applications of Boolean injectivity cannot supply it. Proposition 119 shows why that failure does not itself obstruct the Scott set.

Self-audit: the finite graph estimate uses exponent 21/20 in the empty-rectangle bound; deleting at most t vertices leaves the needed disjoint t-element subsets of two 3t-element sets. The quotient construction preserves binary cylinders while only imposing null-ideal inclusion. The graph is made triangle-free on the entire arithmetic domain before the three-variable contradiction is invoked. The equivariant extension uses a partition of unity, not an average of homomorphisms. The realization implication checks every term trace in one finite factor and does not impose a cardinality restriction. Independent mathematical review remains pending. No ZFC counterexample is established, the goal remains active, and no manuscript was changed during this research pass.

## 111. Type descent in the filled standard cut without saturation

The preceding goal turn made progress through Propositions 117--120. This pass tests the finite-coordinate requirement for a complete type over an uncountable ground model, and then checks whether the ordered partial construction has a coherent probability extension.

Let W be a ZFC ground, V=W[G_I] a joint random extension, and S_fin the family determined by finite sets of the original whole-real coordinates. Suppose K is a ground PA model with SSy(K)=P(omega)^W and K prec N in V. Put

\[
 J_K(N)=\{a\in N:(\forall d\in K\setminus\omega)\ a<d\}.
\]

**Theorem 121.** If SSy(N) is contained in S_fin and c is a finite tuple from J_K(N), then

\[
 \operatorname{tp}_N(\bar c/K)\in W[G_F]
 \quad\text{for some finite }F\subseteq I.              \tag{121.1}
\]

The hull of K and c consequently has a presentation over K in that finite factor. No saturation of K is assumed. The hypothesis that c lies below every old nonstandard integer is stronger than merely having an old bound, which was the hypothesis in Proposition 45.

**Proof.** First note that a K-formula theta(x) true of every standard tuple is true at c. If theta has a counterexample in K, PA supplies the least maximum coordinate of any counterexample. This number d belongs to K and is nonstandard. K satisfies theta on all tuples whose coordinates are less than d. Elementarity and c_i<d give theta(c). If K has no counterexample, elementarity suffices directly. Thus formulas with the same standard trace have the same truth value at c.

Now fix any ground-countable list of formulas with ground parameters,

\[
 (\varphi_n(\bar x,\bar a_n):n<\omega).
\]

The set of standard pairs (n,m), with m a tuple, such that K satisfies phi_n(m,a_n) is a ground real under a fixed arithmetic tuple coding. Choose b in K coding this real. For each standard n, the formula

\[
 \psi(n,\bar x,b):=
 \operatorname{Bit}\bigl(b,\langle n,\operatorname{code}(\bar x)\rangle\bigr)
\]

has the same standard trace in x as phi_n(x,a_n). The first paragraph gives

\[
 N\models\varphi_n(\bar c,\bar a_n)
 \quad\Longleftrightarrow\quad N\models\psi(n,\bar c,b)
 \qquad(n\in\omega).
\]

The right side is the standard trace of one parameter-definable set in N, so its real code belongs to SSy(N). This proves that every ground-countable restriction of tp_N(c/K) is coded in S_fin. Apply Lemma 44 to the ground set of all formulas with parameters in K. It gives (121.1). The term model determined by K and the complete type presents the hull in W[G_F], with K fixed. QED.

For a tuple of length m, the first paragraph also defines an ultrafilter U_c on the full ground algebra P(omega^m): a set A belongs to U_c precisely when c satisfies any K-formula with standard trace A. Every A has such a formula because K codes every ground real. The definition is independent of the chosen formula. The type and U_c determine one another by ground maps, so U_c lies in the same kind of finite factor.

If N contains a nonstandard element c in J_K(N), all of its real codes can be moved into J_K(N). This cut is closed under exponentiation: for old nonstandard d, choose old nonstandard e with 2^e<=d, and use c<e. Thus 2^c lies in J_K(N). Replacing any code a by its remainder modulo 2^c preserves every standard binary digit and gives an element below 2^c. This observation still assumes that a nonstandard element of J_K(N) exists; it does not produce one in an arbitrary extension.

## 112. The whole forcing law of such a tuple is separable

Pointwise descent to some finite factor gives a further uniform restriction on a fixed forcing name. It does not give one fixed finite factor for every generic interpretation.

**Corollary 122.** Suppose names for N and c satisfy the hypotheses of Theorem 121 with Boolean value 1. The Boolean-value map

\[
 H:\mathcal P(\omega^m)^W\longrightarrow\mathbb B_I^W,
 \qquad H(A)=\|A\in\dot U_{\bar c}\|
\]

has its range in B_D for some ground-countable D contained in I. In particular its probability law nu(A)=lambda(H(A)) is separable in the metric

\[
 d_\nu(A,B)=\nu(A\mathbin\triangle B).
\]

The same conclusion holds below a condition forcing the hypotheses, with normalized probability on that condition.

**Proof.** Theorem 121 forces U_c to belong to some W[G_F], F finite. Choose a maximal antichain (p_j) such that each p_j specifies a finite F_j and a ground B_F_j-name tau_j with p_j forcing U_c=tau_j. Such conditions are dense: nice names for subsets of the fixed ground set form a set in W. The antichain is countable by the ccc. Each p_j uses a countable set D_j of original coordinates. Put

\[
 D=\bigcup_j(D_j\cup F_j).
\]

For every ground A,

\[
 H(A)=\bigvee_j
 \bigl(p_j\wedge\|A\in\tau_j\|_{\mathbb B_{F_j}}\bigr)
 \in\mathbb B_D.
\]

This single ground-countable D works for the entire Boolean-value map. A countable product of whole Cantor coordinates has a separable probability algebra, so nu is separable. Below a condition, make the same antichain argument there and include that condition's countable support. Restricting and normalizing a separable measure preserves separability. QED.

This conclusion concerns complete types over all of K, not just countable sublanguages. A law can be separable and still use infinitely many original coordinates; that weaker property alone does not imply Theorem 121's finite-factor conclusion.

## 113. Separation from all Fubini components

The next elementary measure calculation strengthens the exclusion of a single exact Fubini law. A finitely additive measure is called separable here when its symmetric-difference pseudometric has a countable dense subset after identifying distance-zero sets.

**Lemma 123.** Let sigma be a finitely additive probability on a Boolean algebra, carrying an uncountable independent fair family (A_z:z in Z). Every nonzero nonnegative finitely additive rho<=sigma is nonseparable. Consequently, if nu is a separable finitely additive probability on the same algebra, no nonzero rho is dominated by both nu and sigma. On a power-set algebra there are sets E_k with

\[
 \nu(E_k)<2^{-k},\qquad
 \sigma(E_k)>1-2^{-k}\qquad(k\geq1).                  \tag{123.1}
\]

**Proof.** Put t=rho(1)>0 and chi_z=2*1_A_z-1. For distinct unordered pairs {z,w}, the simple functions e_{z,w}=chi_z*chi_w are orthonormal under sigma. For any finite set P of such pairs, let a_e=rho(e) and f=sum_{e in P} a_e e. Cauchy--Schwarz for the positive functional rho gives

\[
 \left(\sum_{e\in P}a_e^2\right)^2
 =\rho(f)^2
 \leq t\,\rho(f^2)
 \leq t\,\sigma(f^2)
 =t\sum_{e\in P}a_e^2.
\]

Hence sum_{e in P} a_e^2<=t. Only countably many unordered pairs can have a nonzero a_e. Remove all indices occurring in those pairs. An uncountable family remains, and for two different remaining indices,

\[
 \rho(A_z\mathbin\triangle A_w)
 =\frac{t-\rho(\chi_z\chi_w)}2=\frac t2.
\]

This is an uncountable separated family for rho. If rho<=nu and nu is separable, a countable d_nu-dense family is also d_rho-dense, a contradiction.

For (123.1), on a power-set algebra define

\[
 \rho(B)=\inf_{C\subseteq B}
             \bigl(\nu(C)+\sigma(B\setminus C)\bigr).
\]

Splitting C over two disjoint sets proves finite additivity; choosing near-minimizers proves the reverse inequality. Thus rho is a nonnegative finitely additive measure dominated by both nu and sigma, and must be zero. Applying its defining infimum at the whole space supplies E_k with nu(E_k)+sigma(E_k^c)<2^{-k}. QED.

Apply this to any ground Fubini probability from Proposition 114, with a free fair-binary first marginal and a free second marginal. Its continuum-sized independent family meets the hypothesis of Lemma 123. Therefore every two-variable law in Corollary 122 is separated from that Fubini law as in (123.1). In particular, it cannot have any positive Fubini component. The assertion is made separately for each specified ground Fubini law; no uniform choice of the separating sets for all such laws is required.

## 114. A coherent probability extension of the ordered partial maps

The obstruction is not the absence of coherent probability laws. The partial maps in Proposition 119 have a full extension at that level, even with their prescribed lexicographic order and all the ground-function gap conditions. The construction below does not yield separable laws.

Fix a free fair-binary h as in Proposition 116 and put mu=lambda composed with h. Write beta(a) for the eventually zero binary sequence of a standard integer a. For a permutation pi of {1,...,n}, let sigma_pi be the iterated mu-integral on P(omega^n) that integrates x_pi(n) first, then x_pi(n-1), and finally x_pi(1). Since mu is free, sigma_pi assigns probability one to

\[
 x_{\pi(1)}<\cdots<x_{\pi(n)}.
\]

Let L_pi be the ground set on which the beta(x_pi(i)) occur in this same strict lexicographic order, and set

\[
 \tau_n(A)=\sum_{\pi\in S_n}\sigma_\pi(A\cap L_\pi).
                                                               \tag{124.1}
\]

**Proposition 124.** The tau_n are finitely additive probabilities on the full ground power-set algebras. They are compatible under coordinate restrictions, equivariant under permutations, and independent on events using disjoint coordinate sets. Their one-variable law is mu. They extend the probability assignments of the partial Boolean maps in Proposition 119: natural order agrees with lexicographic order of the binary streams, every ground-function separation condition has probability one, and every edge of the locally finite graph R has probability zero. Nevertheless tau_2 is nonseparable.

**Proof.** Under every sigma_pi, any finite collection of binary digits in distinct coordinates has the usual independent fair law. The event that some two coordinates have the same length-l binary prefix has probability at most binom(n,2)*2^{-l}. Outside that event, L_pi is decided by these finite prefixes. It follows, using finite additivity and this error bound, that sigma_pi(L_pi)=1/n!. Thus (124.1) is a probability. Permutation equivariance follows by reindexing the sum.

Here is the restriction check, which also avoids any countable-additivity assumption about standard subsets of omega^n. Fix a coordinate set F and one relative order alpha on F. For all pi extending alpha, the sigma_pi agree on the algebra generated by arbitrary events on F and finitely many binary-digit tests outside F. The law on F is sigma_alpha; the outside digit tests are independent of it and have their fair probabilities. This follows directly by integrating products of functions on disjoint coordinate sets.

For distinct binary streams, the events L_pi with pi extending alpha partition the event L_alpha on F. Approximate these events by length-l prefix orders. The discrepancy is bounded by the finite-prefix collision probability above, uniformly over the finitely many pi. Letting l tend to infinity gives, for every A on F,

\[
 \sum_{\pi\text{ extending }\alpha}
      \sigma_\pi(A\cap L_\pi)
       =\sigma_\alpha(A\cap L_\alpha).
\]

Summing over alpha proves coordinate compatibility.

For independence, take disjoint coordinate sets F and E and events A and B on them. Fix relative orders alpha and gamma. For all their interleavings pi, integration of the F-variables and E-variables factors, with respective laws sigma_alpha and sigma_gamma. The L_pi partition L_alpha intersect L_gamma up to binary-stream collisions. The same finite-prefix estimate therefore gives

\[
 \sum_{\pi\text{ interleaving }\alpha,\gamma}
   \sigma_\pi(A\cap B\cap L_\pi)
 =\sigma_\alpha(A\cap L_\alpha)
    \sigma_\gamma(B\cap L_\gamma).
\]

Sum over alpha and gamma, and use the restriction result to discard unused coordinates. This proves dissociation.

Each summand in (124.1) has both numerical order pi and binary lexicographic order pi, giving the stated order agreement. For any ground function f, a sigma_pi-almost-sure larger coordinate exceeds f of a smaller coordinate: when the larger coordinate is integrated, the required set is cofinite for each fixed value of the smaller coordinate. Hence every separation implication has probability one. A locally finite graph has finite sections in either variable, so its edge event has sigma_pi-measure zero in either integration order, and therefore tau_n-measure zero.

Finally the unary law together with the binary streams agrees with h. Indeed, approximate h(A) in measure by finite binary-cylinder events; the same approximations have mu-error tending to zero on the ground unary algebra. Independence then determines all joint unary tests, and the order and graph assignments above give exactly the probability law of the partial maps in Proposition 119.

To see why this does not solve the representation problem, use n=2 and one order pi. The measure

\[
 \rho(A)=\sigma_\pi(A\cap L_\pi)
\]

has mass 1/2 and is dominated by both sigma_pi and tau_2. Proposition 114 supplies an uncountable independent fair family for sigma_pi, with coordinates swapped if needed. Lemma 123 makes rho nonseparable. It follows that tau_2 is nonseparable as well. QED.

Thus every arity can be made consistent while keeping the ordered partial construction, but this particular complete extension cannot occur in Corollary 122. The open step is a different extension with the required finite-coordinate realization, or an obstruction to every such extension. More generally, the counterexample still requires an argument about arbitrary PA realizers: no proof here places an arbitrary realizer over a ground K with a nonstandard element of J_K(N).

Self-audit: the descent proof encodes standard truth arrays using fullness of the ground standard system, and uses the cut hypothesis to transfer each row; it does not encode an arbitrary sequence of nonstandard parameters inside K. The forcing-law argument uses a countable antichain and countable supports, not a claimed uniform finite support. Lemma 123 uses only finite simple-function integrals and Cauchy--Schwarz. In Proposition 124, all uses of lexicographic events are justified by finite-prefix collision bounds; no dominated-convergence theorem for finitely additive measures is used. Independence of disjoint coordinate sets follows by summing interleavings with their relative orders fixed. Independent review remains pending. The Scott Problem counterexample is not proved, the goal remains active, and the manuscripts are unchanged by this pass.

## 115. Countable ground embeddings can be coded and placed above a gap

The preceding completed mathematical goal turn added Theorem 121 through Proposition 124 and counts as progress. The intervening manuscript delivery did not advance the counterexample. This pass tests the proposed reduction from an arbitrary realizer to an extension of a ground model. It proves the countable local statement, then identifies a failure at the countable-limit step.

Let W be a transitive ZFC ground inside an ambient ZFC universe V. Suppose S contains P(omega)^W and M is an S-saturated model of true arithmetic with SSy(M)=S. For the finite-random candidate, Proposition 20 supplies such an M from any hypothetical realizer. All ground structures below are countable in W and have fixed enumerations in W.

An embedding j:K -> M is **internally coded**, relative to an enumeration (a_i:i<omega) of K, if one M-finite sequence e of nonstandard length satisfies

\[
 (e)_i=j(a_i)\qquad(i<\omega).
\]

The sequence code is an element of M. This is stronger than saying that the map j exists as a set in V. Changing between ground enumerations preserves this property by the reindexing observation below.

**Theorem 125.** Fix c in M.

1. Every ground-countable K satisfying true arithmetic has an internally coded elementary embedding j:K -> M such that

   \[
   c<j(a)\qquad(a\in K\setminus\omega).                 \tag{125.1}
   \]

2. Suppose K prec L are ground-countable models of true arithmetic, and an internally coded elementary j:K -> M already satisfies (125.1). Then j extends to an internally coded elementary j':L -> M satisfying (125.1) for all nonstandard a in L.

If c is nonstandard, (125.1) puts c in the filled standard cut below the embedded ground model. No saturation of K or L is assumed.

**Proof of item 1.** The complete elementary diagram of the ground enumeration of K is a ground real. So is the set of indices of its nonstandard elements; no computability of that set from the diagram is needed, since all ground reals belong to S.

Use variables e and ell for an internal finite-sequence code and its length. Prescribe ell>n for every standard n, the complete elementary diagram of K on the entries (e)_i, and (e)_i>c whenever a_i is nonstandard. This is an S-coded type over the single parameter c.

To check finite satisfiability, combine the finitely many diagram requirements into a formula theta(v) true of a finite tuple a in K. Let J be the coordinates in this finite requirement for which a_j is nonstandard. For every standard n,

\[
 K\models\exists\bar v\,
       [\theta(\bar v)\wedge\bigwedge_{j\in J}v_j>\bar n].
\]

K satisfies true arithmetic, so the same sentence holds in the standard natural numbers for each n. Consequently the single first-order sentence

\[
 \forall t\,\exists\bar v\,
       [\theta(\bar v)\wedge\bigwedge_{j\in J}v_j>t]
\]

is true in the standard natural numbers and hence in M. Substitute c for t. PA can place this finite tuple at the requested indices of a finite sequence, with enough padding to meet all length requirements. Thus the type is finitely satisfiable. S-saturation realizes it. The complete diagram makes the decoded map an elementary embedding, and its remaining requirements give (125.1).

**Proof of item 2.** Let e code j. The type for a sequence e' enumerating L consists of the complete elementary diagram of L, nonstandard length, the inequalities above c for nonstandard L-elements, and agreement with e at every old element. The ground enumerations and inclusion map K -> L make this another S-coded type over the two parameters e,c.

Consider a finite part. After fixing the finitely many old entries to their j-images, write its diagram conditions as theta(v,a), where a is a finite tuple from K. Let J list the new entries required to exceed c. In K define

\[
 D=\{t:K\models\exists\bar v\,
       [\theta(\bar v,\bar a)\wedge
                    \bigwedge_{j\in J}v_j>t]\}.
\]

Every standard n belongs to D: the actual tuple in L is a witness above n, and K prec L transfers the existential statement. D is downward closed. If D=K, elementarity of j gives a witness in M above c. Otherwise PA gives D a greatest element d. Since D contains every standard number, d is nonstandard. Then j(d)>c by (125.1), and elementarity transfers a witness above j(d), which is also above c. Finite sequence coding again completes the finite requirement. S-saturation realizes the full extension type. QED.

The following observation will also be used below. If e is an internal sequence of nonstandard length and rho:omega -> omega has its graph in S, then S-saturation produces an internal sequence f of nonstandard length such that

\[
 (f)_i=(e)_{\rho(i)}\qquad(i<\omega).                   \tag{125.2}
\]

Indeed, (125.2), together with the length requirements, is an S-coded type over e. Each finite part asks only for an internal sequence containing finitely many specified M-elements. This observation does not assert that M internally recognizes rho as a total function.

Theorem 125 supplies both the ground embedding and the gap for each countable ground model. It does not supply a model coding every ground real: such a model is uncountable in W. Extending the construction to it requires an additional limit argument.

## 116. Internal codability of embeddings can detect missing reals

There is an exact obstruction to treating the preceding local extension property as countable closure.

Choose in W a countable model K_* of true arithmetic generated by a strictly increasing sequence (b_n:n<omega) of order indiscernibles. Such a model exists by Ramsey's theorem and compactness: every finite part of the indiscernibility requirements can be satisfied by a finite sequence of sufficiently large standard integers, after making the finitely many relevant colorings homogeneous. Take the Skolem hull of the resulting sequence. We use the definable least-witness Skolem functions of PA, so this hull is elementary.

Fix a ground enumeration (a_i:i<omega) of K_* with a_{2n}=b_n. Repetitions in the enumeration may be allowed. Its complete elementary diagram is a ground real. Every increasing injection u:omega -> omega induces an elementary embedding of K_* into itself taking b_n to b_{u(n)}: evaluate each Skolem term at the new generators. Order indiscernibility proves both well-definedness and preservation of every formula.

**Proposition 126.** With M,S as in Theorem 125, fix c in M and an internally coded embedding j:K_* -> M satisfying (125.1). For every real x in 2^omega of V, define

\[
 u_x(n)=2n+x(n),\qquad
 j_x(b_n)=j(b_{u_x(n)}),
\]

and extend j_x by Skolem terms. Then

\[
 j_x\text{ is internally coded}
 \quad\Longleftrightarrow\quad x\in S.                 \tag{126.1}
\]

Every j_x is an elementary embedding, and every nonstandard element of its domain has image above c.

**Proof.** u_x is strictly increasing, so the indiscernibility observation gives the elementary self-embedding iota_x of K_* and j_x=j composed with iota_x. An elementary self-embedding fixes the standard numerals and cannot send a nonstandard element to one. Hence the image under j_x of every nonstandard element is above c.

Let e code j. If f codes j_x relative to the same enumeration, then for every standard n,

\[
 x(n)=0\quad\Longleftrightarrow\quad
             (f)_{2n}=(e)_{4n}.                       \tag{126.2}
\]

For x(n)=1 the left entry is j(b_{2n+1}), which is distinct from j(b_{2n}). Thus (126.2) defines the standard trace of the complement of x using the two parameters e,f. In a PA model every such standard trace belongs to the standard system. This proves x in S.

Conversely suppose x in S. Let D be the ground elementary-diagram code for the enumerated K_*. There is a total index map rho_x with

\[
 \iota_x(a_i)=a_{\rho_x(i)},\qquad
                  \rho_x\leq_T D\oplus x.
\]

To compute it, search D for a Skolem-term representation of a_i in finitely many b_n. Replace each b_n by b_{2n+x(n)} and search D for an index of the resulting value. Both searches halt since the generators span K_*. Since S is a Turing ideal and D,x belong to S, rho_x belongs to S. Apply (125.2) to e and rho_x. The resulting internal sequence codes j_x. QED.

No measurability of x -> j_x or of a choice of internal codes is used. The equivalence holds for actual maps and actual sequence codes in the ambient universe.

## 117. The coded-embedding order is not countably closed

**Corollary 127.** Assume S is proper in P(omega)^V. For the fixed ground K_* above, let K_n be the Skolem hull of b_0,...,b_{n-1}. There are compatible internally coded elementary embeddings

\[
 j_n:K_n\longrightarrow M\qquad(n<\omega)
\]

whose images of nonstandard elements all lie above c, but whose union K_* -> M is not internally coded. In particular the order of internally coded partial elementary embeddings, on countable ground elementary submodels of K_*, is not countably closed, even with the gap condition imposed.

**Proof.** Choose x outside S and let j_n=j_x restricted to K_n. This restriction depends only on the finite string x restricted to n. The induced index map from a fixed ground enumeration of K_n into the enumeration of K_* is therefore a ground function. It belongs to S, and (125.2) applied to e codes j_n internally. The maps agree on overlaps and their union is j_x. Proposition 126 says that this union has no internal code.

Any internally coded upper bound with domain a ground elementary submodel of K_* would have to be defined on all of K_*, since the K_n exhaust it. It would equal j_x, a contradiction. The same argument excludes a coded upper bound on a larger ground-countable domain containing K_*, by restricting its code through the ground enumeration map. QED.

For S_fin, an explicit missing x is the real x(n)=r_{i_n}(0), for any ground sequence of pairwise distinct original coordinates i_n. Every finite x restricted to n is ground data, which is exactly why every finite-generator restriction in the proof is coded. The infinite real x is outside every finite random factor.

This establishes a limitation of the proposed arbitrary-realizer reduction, rather than a counterexample. The union j_x exists and is elementary; it is only its internal code that is absent. Other coherent choices can have a coded union: the original coded j is an example of a coherent embedding whose finite-generator restrictions do have that upper bound. Thus the corollary neither rules out a ground embedding nor proves that every attempted chain fails. It rules out deriving countable closure from Theorem 125 alone.

The unresolved step remains uncountable. Theorem 121 needs a ground model coding all ground reals, whereas Theorem 125 supplies the desired embedding and gap only for each countable ground model. A successful reduction must choose compatible maps across that uncountable source without assuming that arbitrary countable unions retain internal codes. Alternatively, a counterexample proof must avoid this ground-model reduction. The probability-law restrictions from Sections 104--114 still do not apply to every possible realizer.

There is now a precise sufficient condition for this reduction. Fix a possibly uncountable ground K satisfying true arithmetic, with SSy(K)=P(omega)^W, and a nonstandard c in M. Order the internally coded elementary embeddings from ground-countable elementary submodels of K into M, satisfying (125.1), by extension. For each a in K, the requirement that a belong to the domain is dense. Indeed, a condition's source lies in a ground-countable elementary submodel containing a, by downward Loewenheim--Skolem in W; Theorem 125(2) extends the condition to that source. A compatible directed family meeting every one of these requirements would have an elementary union j:K -> M with c below its entire nonstandard part. After identifying j[K] with K, Theorem 121 would apply. Density alone does not construct such a family, and Corollary 127 rules out a general countable-closure justification. No converse between this sufficient condition and arbitrary embeddability is asserted.

Self-audit: the local proof uses true arithmetic to move a standard family of finite existence statements to one universally quantified sentence; it does not infer an internal bound from external unboundedness in a general PA model. The extension proof instead uses an old definable initial segment and its greatest element. All types used for saturation have only finitely many M-parameters, even though their formulas range over ground-countable diagrams. The index maps in the finite restrictions are ground functions, while the index map for the union can depend on a missing real. The nonclosure argument distinguishes absence of a sequence code from absence of an embedding. Independent review remains pending. No ZFC Scott Problem counterexample is proved, the goal remains active, and the manuscripts were not changed in this research pass.

## 118. A realizer can be normalized to countable cofinality

The preceding goal turn made progress through Theorem 125, Proposition 126, and Corollary 127. This pass tests the forcing suggested at the end of Section 117. Countable closure already fails, but the forcing could in principle still add no reals. The cofinality calculation below excludes that possibility for its unrestricted form.

**Lemma 128.** Suppose S is the standard system of a model of true arithmetic and the real TA coding true arithmetic belongs to S. There is an S-saturated model M of true arithmetic with standard system S and cofinality omega.

Thus a hypothetical realizer of S_fin can be replaced by one with these properties, using Proposition 20 first. No assertion that the replacement extends the original realizer is needed.

**Proof.** Start with M_0 satisfying true arithmetic and SSy(M_0)=S. Fix a nonstandard b in M_0. Let H be its countable Skolem hull and put

\[
 I=\{x\in M_0:(\exists h\in H)\ x<h\}.
\]

This initial segment is elementary in M_0. To check the Tarski--Vaught criterion, bound a finite parameter tuple from I by h in H. For any fixed definable Skolem function f, PA bounds all values of f on the internally finite box [0,h]^n. Its least such bound is definable from h and hence belongs to H. Therefore f sends that tuple back into I. The countable set H is cofinal in I, and I has no greatest element, so cf(I)=omega.

Also SSy(I)=S. One inclusion follows from elementarity. For the other, reduce any M_0-code modulo 2^b. Its remainder belongs to I and has the same standard binary digits.

Apply the arithmetized completeness theorem to (I,Def(I)), with the target theory TA. This second-order structure satisfies ACA_0. The target theory is coded there because TA belongs to SSy(I). Every standard finite subtheory Delta of TA is consistent, and its arithmetic consistency sentence is true in the standard natural numbers. Since I satisfies true arithmetic, it satisfies every one of these consistency sentences. Thus the local consistency hypothesis of the theorem holds.

The theorem gives a model M of TA on domain I, with its satisfaction relation for standard formulas parameter-definable in I, and a definable initial embedding of I into M. As in Proposition 5, these properties imply

\[
 \operatorname{SSy}(M)=\operatorname{SSy}(I)=S,
\]

put every complete finite-tuple type of M in S, and make M recursively saturated by overspill in I. Recursive saturation then gives S-saturation by coding an S-type with one additional parameter, as in Proposition 18.

It remains to check cofinality, since the arithmetic order on the new domain I may have changed. Write <_M for the new order. It is a parameter-definable linear order in I. For each h in I, induction in I gives a <_M-maximum w_h of the old-order finite interval [0,h]^I. This is ordinary finite maximum selection for a definable linear order; <_M need not agree with I's arithmetic order.

Choose an old-order cofinal sequence (h_n:n<omega) in I. Every element x of the domain belongs to some [0,h_n]^I, so x is at most w_{h_n} in <_M. Hence (w_{h_n}:n<omega) is cofinal in M. A model of PA has no greatest element, so cf(M)=omega. QED.

The external input is Engstrom's arithmetized completeness theorem, Theorem 5 of *A note on standard systems and ultrafilters*. The cofinality check uses definability of the new order, not cofinality of the theorem's initial embedding.
https://engstrom.morot.org/material/ssy_and_ultrafilters_web.pdf

## 119. The unrestricted embedding forcing collapses omega-one

Work in V=W[G], where G is generic for a ccc forcing over W; joint random forcing is the intended case. Let K in W be a model of true arithmetic with

\[
 \operatorname{SSy}(K)=\mathcal P(\omega)^W,
 \qquad \operatorname{cf}^W(K,<)=\omega_1^W.
\]

Such a K can be constructed in W. Start with a model of true arithmetic coding every ground real, obtained by compactness. Build a continuous elementary chain of length omega-one, adding at each successor a new element above the entire preceding model. The union still has the full ground standard system. The added elements are cofinal, while every countable subset is contained in a bounded stage. This proves the stated cofinality. The construction can include any prescribed countable ground elementary source at the start. The ccc preserves this cofinality: every new countable subset of K is covered by a ground-countable subset.

Let M be S-saturated, with P(omega)^W contained in S=SSy(M), and let c in M be nonstandard. Define P(K,M,c) to consist of internally coded elementary embeddings p:A -> M, where A is a ground-countable elementary submodel of K, subject to

\[
 c<p(a)\qquad(a\in A\setminus\omega).
\]

Conditions are ordered by extension. An internal code witnesses membership in the order; different codes for the same map are not different conditions.

**Theorem 129.** If cf(M)=omega, then P(K,M,c) forces omega_1^V to be countable. In particular this forcing is not proper and does not preserve the reals.

**Proof.** Theorem 125 proves nonemptiness and density of the requirements that each a in K belong to the domain. We claim that, for each m in M, it is also dense to have some range element above m.

Fix p:A -> M. Since A is countable in W and K has uncountable cofinality there, choose b in K above all of A. Choose a ground-countable elementary L containing A and b. Prescribe an extension p':L -> M which preserves p, retains the gap above c, and has p'(b)>m. The complete diagram, the old agreement requirements, and the gap form an S-coded type over a code for p together with c,m.

Here is the finite-consistency check for the additional range requirement. Combine the finitely many diagram conditions into theta(v,a), with a a tuple from A; include a coordinate v_b for b. Let J list the coordinates required to exceed c. Define in A the downward-closed set

\[
 D=\left\{t:A\models
   \forall z\,\exists\bar v\,
    [\theta(\bar v,\bar a)\wedge v_b>z
                      \wedge\bigwedge_{j\in J}v_j>t]\right\}.
\]

Every standard n belongs to D. For each z in A, the actual tuple in L witnesses the existential statement: b>z and every selected nonstandard coordinate exceeds n. Elementarity transfers it to A, for every z in A.

If D=A, elementarity of p gives the displayed universal statement in M with t=c. Otherwise D has a greatest element d in A, and d is nonstandard because D contains all standard numbers. The gap gives p(d)>c. Transfer the displayed statement at d, then weaken its lower bound from p(d) to c. In either case, substitute m for z. This supplies the finite witness. S-saturation realizes the extension type, proving the claimed density.

A generic filter therefore gives a total elementary embedding j:K -> M with cofinal range. Let (m_n:n<omega) be a cofinal sequence in the fixed target M, chosen in V. In the extension choose k_n in K with j(k_n)>m_n. These k_n are cofinal in K: for any k, some m_n exceeds j(k), and then k_n>k.

Comparing (k_n) with the ground cofinal omega-one sequence in K gives a countable cofinal sequence in omega_1^W. But omega_1^W=omega_1^V, and every smaller ordinal remains countable. Their countable cofinal union makes omega_1^V itself countable in the extension. Such a collapse necessarily adds a real, for example a code for a well-order of the old omega-one. QED.

By Lemma 128, countable cofinality of the target is a legitimate normalization of a hypothetical realizer. Thus the unrestricted forcing from Section 117 cannot be used, without further work, as a forcing that supplies compatibility while leaving the reals unchanged. This calculation concerns that forcing, not every possible elementary embedding of K into M; an embedding with bounded range need not change either cofinality.

## 120. A fixed range bound preserves the local extension property

There is a direct modification worth separating from the forcing excluded above. Start with an internally coded p_0:A_0 -> M as in Theorem 125, where A_0 is nonstandard. Choose d in M above every value of p_0, for instance above the maximum of an internal sequence coding it. Require all later maps to have their entire ranges below d.

**Lemma 130.** Suppose A prec L are ground-countable elementary submodels of K, A is nonstandard, and p:A -> M is internally coded with

\[
 p[A]\subseteq[0,d)^M,
 \qquad c<p(a)\quad(a\in A\setminus\omega).
\]

Then p extends to an internally coded p':L -> M satisfying the same two bounds. Consequently the bounded version P^d(K,M,c), restricted to extensions of p_0, still has dense requirements for every source element to enter the domain.

**Proof.** Add (e')_i<d for every standard index to the extension type in Theorem 125(2). Consider a finite part, with diagram conjunction theta(v,a) and lower-bound coordinates J. In A put

\[
 D=\{t:A\models\exists\bar v\,
            [\theta(\bar v,\bar a)
                          \wedge\bigwedge_{j\in J}v_j>t]\}.
\]

Again D is downward closed and contains every standard number. It contains a nonstandard t_0: take its greatest element if D is proper, and any nonstandard element of A if D=A. This last choice is the reason for requiring A to be nonstandard.

Choose in A a tuple v witnessing membership of t_0 in D. Its p-image satisfies the required diagram conditions and lies below d coordinatewise. The selected coordinates exceed p(t_0), hence exceed c. Thus every finite part of the new type is satisfiable. Its code belongs to S and it has only the finite parameter tuple consisting of a code for p together with c,d. S-saturation finishes the proof. QED.

This removes the cofinal-range density used in Theorem 129; it does not prove preservation of omega-one or of the reals. The bounded order need not be countably closed. To see this, choose the indiscernible source in Section 116 with order b_*<b_0<b_1<... and fix A_0=Hull(b_*). Choose one internally coded embedding j of this entire countable source, with range below d and its nonstandard part above c, and set p_0=j restricted to A_0. The maps sending b_* to itself and b_n to b_{2n+x(n)} fix A_0. For x outside S, their finite-generator restrictions give a chain in the bounded order with no coded upper bound, by the proof of Proposition 126. A larger ground source K can contain this countable source without changing the argument.

The remaining question about this modification is more precise than countable closure: does it have a suitably restricted order or compatibility principle that supplies a total embedding without losing the approximation properties needed for Theorem 121? No such principle is established here.

## 121. Adding no reals does not preserve the old-ground descent principle

There is a separate issue even if a different embedding forcing adds no reals. Lemma 44 is a statement about all subsets of ground sets in a particular joint random extension. It is not determined by that extension's set of reals.

**Proposition 131.** Let V=W[G_I] be a joint random extension and S_fin its finite-coordinate family. There is a further forcing extension V[H] with the same reals, and a set A contained in kappa=(omega_2)^W, such that

\[
 A\notin V,
 \qquad A\cap B\in W
       \quad\text{for every W-countable }B\subseteq\kappa.
\]

In particular all these restrictions have ground real codes, but A belongs to no original finite factor W[G_F]. In the first test case (2^aleph_0)^W=|I|=omega_2^W, the further extension can retain continuum omega-two and the cardinality of the original coordinate set.

**Proof.** In W let Q=Fn_{<kappa}(kappa,2), ordered by extension. It is <kappa-closed. Since the random algebra is ccc, Easton's lemma makes this same ground order <kappa-distributive in V. Force with it there and let A be the subset of kappa given by its generic union. Thus V[H] adds no reals and preserves kappa.

For each W-countable B, closure of Q in W gives A intersect B in W; equivalently, H is also Q-generic over W and Q adds no countable sequences there. A is nevertheless new over V. For each old A_0 contained in kappa, the conditions disagreeing with A_0 at some coordinate are dense: any ground condition has an unused coordinate, and assigning the opposite bit there still gives a ground condition. Hence the generic union differs from every A_0 in V.

Each ground-countable restriction can be coded using a fixed enumeration in W, so its code belongs to P(omega)^W and therefore to S_fin. Since every old finite factor is contained in V, none contains A.

If (2^aleph_0)^W=|I|=kappa, the random extension has continuum kappa by the usual count of real names. The further forcing adds no reals and preserves kappa, so this equality and |I|=kappa remain true. QED.

For the preservation input see Goldstern, Kellner, Mejia, and Shelah, *Controlling cardinal characteristics without adding reals*, Lemma 7.1.
https://shelah.logic.at/files/211082/online-ready-1166.pdf

One may instead regard the final extension as random over the larger ground W[H]. That does not recover descent to an original finite factor: the new ground already contains A. Easton's lemma applied to every finite random factor shows that its reals are unchanged by adjoining H, just as in Proposition 58. Thus the finite-coordinate family of reals stays the same while the available higher-rank ground objects change.

Self-audit: Lemma 128 uses maxima for the new definable order on old internally finite intervals, not a claim that the initial embedding from arithmetized completeness is cofinal. Theorem 129 proves cofinal-range density separately from domain density and uses a ground source with cofinality omega-one, which the preceding ccc forcing preserves. Lemma 130 requires a nonstandard source for its old nonstandard witness; it does not extend the bounded argument from the standard model alone. Proposition 131 is a failure of preserving the hypotheses of the descent argument under further forcing, not a counterexample to Lemma 44 in its original random extension. These working deductions await independent review. No ZFC Scott Problem counterexample is established, the goal remains active, and the manuscripts are unchanged by this pass.

## 122. The elementary cut determined by an upper bound

The preceding goal turn made progress through Lemma 128 and Theorem 129, with the bounded variant and preservation caution in Lemma 130 and Proposition 131. This pass checks whether that bounded variant changes the underlying extension problem.

Fix a recursive enumeration (f_n:n<omega) of the parameter-free unary definable Skolem functions of PA, using the least witness and the value zero when there is no witness. This includes every parameter-free unary function whose totality and unique definition PA proves. Set

\[
 g_n(x)=x+1+\max_{u\leq x}f_n(u).
\]

These are PA-definable total nondecreasing functions. For d in M define externally

\[
 C_d=\{x\in M:g_n(x)<d\text{ for every standard }n\}.
                                                        \tag{132.1}
\]

This is a countable type over d, not an internal quantification over a satisfaction predicate.

**Lemma 132.** Suppose M is S-saturated with SSy(M)=S, and some nonstandard elementary submodel of M is contained in [0,d)^M. Then:

1. C_d is the largest elementary submodel of M contained in [0,d)^M. It is an initial segment, is nonstandard, and has standard system S.
2. C_d is S-saturated.
3. If an M-internal sequence e has nonstandard length and all its standard-indexed entries lie in C_d, there is a sequence code f in C_d of nonstandard length with (f)_i=(e)_i for every standard i.

**Proof.** Any elementary submodel B contained in [0,d) is closed under each g_n, so B is contained in C_d. In particular C_d is nonstandard under the stated hypothesis. Monotonicity of the g_n makes C_d initial, and g_n(x)>=x+1 gives C_d contained in [0,d).

To prove elementarity, it suffices to check closure under the definable Skolem functions. Let h be one of these functions, of any finite arity, and let a be the maximum of a tuple from C_d. For each n the function

\[
 x\longmapsto\max_{\bar v\in[0,x]^k}g_n(h(\bar v))
\]

is a PA-provably total parameter-free unary function. It occurs among the f_m. Its value at a is therefore less than d, by (132.1). Consequently every g_n(h(bar v)) is less than d at the given tuple. Thus h(bar v) belongs to C_d. Constants can be treated as constant unary functions. This proves closure under Skolem functions and hence elementarity. Since C_d is a nonstandard initial elementary submodel, reduction of any M-code modulo 2^b, for a nonstandard b in C_d, proves SSy(C_d)=SSy(M).

For item 2, let p(x,a) be an S-coded type finitely satisfiable in C_d, with a a finite tuple from C_d. Add the conditions g_n(x)<d for all standard n. The resulting type over the finite M-parameter tuple a,d is still S-coded and finitely satisfiable in M, using witnesses in C_d. S-saturation of M supplies a realization in C_d. The argument works coordinatewise for finitely many variables. Its finite-tuple types belong to S by elementarity.

For item 3, use the type over e,d saying that f is a sequence code, that its length exceeds each standard integer, that (f)_i=(e)_i for each standard i, and that g_n(f)<d for each standard n. This type is recursive over the indicated finite parameters. Every finite part has a witness in C_d: its finitely many specified entries belong to C_d, and that model can put them in a sufficiently long standard finite sequence. Recursive saturation of M realizes the whole type. Its cut conditions put f in C_d, and elementarity makes it the required sequence code there. QED.

The recoding assertion is about standard-indexed entries. It does not assert that C_d contains the original ambient code e or that it contains all entries indexed below e's nonstandard length.

## 123. The bounded forcing has a canonical target

Retain a condition p_0:A_0 -> M from Lemma 130, with A_0 nonstandard, its range below d, and c below its nonstandard part. Lemma 132 applies since p_0[A_0] is an elementary submodel of M. Also c belongs to C_d by initiality.

**Corollary 133.** As orders on actual maps extending p_0,

\[
 P^d(K,M,c)=P(K,C_d,c)\restriction p_0.                 \tag{133.1}
\]

In particular, if K has ground cofinality omega-one as in Theorem 129, this order forces its generic embedding to have cofinal range in C_d. If cf(C_d)=omega, it collapses omega-one. In general it forces

\[
 \operatorname{cf}(K,<)=\operatorname{cf}(C_d,<),        \tag{133.2}
\]

where these cofinalities are computed in the forcing extension.

**Proof.** An elementary image below d lies in C_d by Lemma 132(1). Its enumeration is internally coded in M exactly when it is internally coded in C_d: one direction is immediate by elementarity, and the other is item 3 of that lemma. Embeddings into C_d are elementary into M and conversely for maps with range in C_d. The lower-gap condition is the same in both targets. This proves (133.1).

C_d has the saturation and standard system required in Theorem 129. Its proof of cofinal-range density therefore applies with C_d as target, below any fixed condition. A cofinal increasing embedding makes the two linear orders have the same cofinality in the extension. If C_d already has a countable cofinal sequence, that sequence remains cofinal, and the final collapse argument of Theorem 129 applies. QED.

The upper bound thus changes the target to a particular elementary cut; it does not by itself establish preservation. Nor does Corollary 133 show that every bounded version collapses omega-one. The old cofinality of C_d need not be countable merely because M has countable cofinality.

## 124. A fixed countable ground base for arbitrary realizers

The source in Theorem 129 was chosen with uncountable cofinality. A source of countable cofinality remains available. The following normalization makes this distinction useful and strengthens the countable-base criterion in Proposition 16.

**Theorem 134.** Let S be an arithmetically closed Scott set containing P(omega)^W and suppose S is PA-realizable. Fix any countable ground recursively saturated model A of true arithmetic. There is a cofinal elementary extension N of A such that:

1. SSy(N)=S and N is S-saturated;
2. every complete finite-tuple type over the whole enumerated base A has a code in S;
3. every S-coded type over A and finitely many additional N-parameters that is finitely satisfiable in N and includes a fixed N-bound for its object variables is realized in N.

One can also arrange that N has a nonstandard element c below every nonstandard element of A. In particular cf(N)=omega.

**Proof.** Proposition 20 supplies an S-saturated model M of true arithmetic. Choose a nonstandard c in M. By Theorem 125 embed A elementarily into M, with an internal enumeration code e, and with every nonstandard image above c. Identify A with this image for the proof and set

\[
 N=\{x\in M:(\exists a\in A)\ x<a\}.
\]

The bounding argument in Lemma 128 makes N an elementary initial segment of M. A is cofinal in N. Nonstandardness and binary remainders give SSy(N)=S. Also c belongs to N and retains the required gap property.

A formula over the enumerated A can be translated into a formula over e by replacing its ith named parameter by the ith entry of e. This is an effective syntactic translation. For every finite tuple b from N it computes tp_N(b/A) from tp_M(b,e), which belongs to S. This proves item 2. The same translation turns the type in item 3 into an S-coded type over finitely many M-parameters. Its fixed bound ensures that a realization supplied by M lies in N. Hence item 3 holds.

To prove full S-saturation, consider an S-coded type p(x,b) finitely satisfiable in N, with b finite. Choose a in A above all entries of b. Recursive saturation of A supplies t in A greater than g_n(a) for every standard n, using the functions fixed in Section 122. Every finite conjunction from p that has a witness has its least witness below one of these g_n(a): form the unary bound for that conjunction's definable Skolem function on the finite box below a. The conjunction consequently has a witness below t. Thus p together with x<t is finitely satisfiable in N. Item 3 realizes it. Finitely many object variables can be handled by tuple coding and the same bounds. Finite-tuple types without the base parameters belong to S by item 2. This proves item 1.

Finally A is countable and cofinal in N, and N has no greatest element, so its cofinality is omega. After renaming the structure, A is the prescribed ground model itself. QED.

The ambient code e generally lies outside N. Indeed, no internal sequence in N can enumerate a cofinal subset of N: an internally finite sequence has an N-bound for all its entries. The proof deliberately uses saturation in M for types over the entire A. It does not claim that A has an internal enumeration in N.

For the random candidate, Theorem 134 lets us fix A in the original ground, rather than extract an unspecified countable base from a finite random factor. Fix also any nonstandard b in A. Taking remainders modulo 2^b in N gives the coherent ultrafilter criterion of Proposition 16 on this fixed A and fixed interval [0,2^b)^A. The codes of its ultrafilters belong to S by item 2. Conversely that criterion already constructs a PA realizer by Proposition 16. This is an equivalence for realizability, not a new obstruction to it.

A ground model K coding every ground real can likewise be chosen cofinal over this same A. Add constants d_X for all ground reals X, require d_X<2^b and the standard binary digits X, and use the elementary diagram of A. Every finite part has witnesses in A. Take the Skolem hull of A and these constants in a compactness model. The bounded-generator argument makes A cofinal in K, and K has exactly the full ground standard system. This K therefore has countable cofinality, so Theorem 129's uncountable-source hypothesis does not apply.

For embeddings fixing a coded copy of A in a larger ambient M, cofinality of A in K already bounds every image element by an A-image. The remaining absorption problem is to choose a single coherent embedding of the entire ground K, with the required gap, over this fixed base. Theorem 134 embeds only A; it does not solve that uncountable problem. Its code for A is outside the cofinal target N, so Lemma 132's recoding for the different cut C_d cannot be substituted here.

Self-audit: the functions in (132.1) are externally indexed standard definable functions, and closure under all arities uses their unary finite-box bounds. Sequence recoding preserves standard entries only. The cofinalities in (133.2) are those after forcing, not an assertion that the old cofinalities agree. Theorem 134 keeps the ambient enumeration code outside the cofinal target, uses recursive saturation of the fixed ground base only for the common Skolem bound, and uses saturation of M for the bounded translated types. The remaining uncountable embedding is not inferred from the countable-base normalization. These working deductions await independent review. No ZFC Scott Problem counterexample is proved, the goal remains active, and the manuscripts are unchanged by this pass.

## 125. A bounded ground extension that records an indiscernible sequence

The preceding research pass, Sections 122--124, made progress. The intervening manuscript check and delivery made no additional progress toward the ZFC counterexample. This pass rechecked that normalization and tests whether its cofinal ground base permits arbitrary uncoded maps at limits. The answer to that extension question is negative.

Fix in W a countable recursively saturated model A of true arithmetic, and nonstandard q,d in A, with q>1. Write Digit_q(z,i) for the ith base-q digit, defined by division by q^i and remainder modulo q.

**Lemma 135.** In W there are countable elementary extensions

\[
 A\prec K_*\prec L
\]

and a strictly increasing sequence (b_i:i<omega) in K_* such that:

1. The b_i are nonstandard and less than q, are order indiscernibles over A, and generate K_* over A under the definable Skolem functions.
2. There is z in L with z<q^d and Digit_q(z,i)=b_i for every standard i, and L=Hull(A union {z})=Hull(K_* union {z}).
3. A is cofinal in both K_* and L.

**Proof.** Add constants b_i to the elementary diagram of A. Require n<b_i<q for every standard n, require them to be strictly increasing, and impose order indiscernibility over A. Every finite part is satisfiable in A. Indeed, the interval [n,q)^A is externally infinite for each standard n. Apply the infinite Ramsey theorem successively to the finitely many finite colorings arising from the formulas and A-parameters in that part, then choose sufficiently many points of the resulting homogeneous set. Compactness gives the sequence. Take its Skolem hull over A to obtain K_*.

For each element f(a,b_{i_1},...,b_{i_k}) of that hull, PA supplies a bound for f(a,v_1,...,v_k) on the box [0,q)^k. That bound can be chosen in A by elementarity. Hence A is cofinal in K_*.

Over the elementary diagram of K_*, prescribe z<q^d and Digit_q(z,i)=b_i for each standard i. A finite part with indices at most m is witnessed in K_* by

\[
 z_m=\sum_{i\leq m} b_iq^i<q^{m+1}\leq q^d.
\]

Compactness and a Skolem hull give the required L. Each b_i is definable from A and z by its standard-indexed digit, so this hull is also Hull(A union {z}). Since the only new generator is bounded by the A-element q^d, the same finite-box bound shows that A remains cofinal. All these are countable constructions carried out in W. QED.

For every x in 2^omega of the ambient universe, order indiscernibility defines an elementary self-embedding iota_x of K_* fixing A, with

\[
 \iota_x(b_i)=b_{2i+x(i)}.                              \tag{135.1}
\]

The whole map need not belong to W. Its restriction to
K_n=Hull(A union {b_0,...,b_{n-1}}) depends only on the finite string x restricted to n and is a ground map. The K_n are ground elementary submodels of L, all cofinal over the same A, and their union is K_*.

## 126. Extension across one ground element detects membership in S

**Theorem 136.** Suppose S is an arithmetically closed Scott set containing P(omega)^W and is PA-realizable. For the fixed ground A,K_*,L from Lemma 135, there are an S-saturated realizer N and an elementary embedding j:L -> N such that j[A] is cofinal in N and the following holds for every ambient real x. Put

\[
 p_x=j\circ\iota_x:K_*\longrightarrow N.
\]

Then

\[
 p_x\text{ extends to an elementary map }L\longrightarrow N
 \quad\Longleftrightarrow\quad x\in S.                 \tag{136.1}
\]

Every restriction p_x restricted to K_n extends to an elementary map L -> N. The construction can retain a nonstandard c in N below the image of every nonstandard source element in each of these extensions. If x is not in S, p_x cannot extend to L even in an elementary extension of N having standard system S.

**Proof.** Obtain an S-saturated M of true arithmetic by Proposition 20. Choose nonstandard c in M and use Theorem 125 to obtain an internally coded elementary j:L -> M with c<j(a) for every nonstandard a in L. Let

\[
 N=\{v\in M:(\exists a\in A)\ v<j(a)\}.
\]

Since A is cofinal in L, j[L] is contained in N. The proof of Theorem 134 applies to this coded copy of A: N is an elementary initial segment of M, is S-saturated, has standard system S, and has j[A] cofinal. The element c belongs to N and has the required gap property.

Suppose f:L -> N extends p_x. Since iota_x fixes A, f(q)=j(q) and f(d)=j(d). For every standard i, preservation of the digit equations in Lemma 135 gives

\[
 \operatorname{Digit}_{j(q)}(f(z),i)=j(b_{2i+x(i)}).
\]

The original j(z) supplies the comparison sequence. Thus

\[
 x(i)=1\quad\Longleftrightarrow\quad
 \operatorname{Digit}_{j(q)}(f(z),i)
   =\operatorname{Digit}_{j(q)}(j(z),2i+1).             \tag{136.2}
\]

The b_i are distinct, so this equivalence is exact. Its right side is one arithmetic formula with finitely many N-parameters. Its standard trace belongs to SSy(N), proving x in S. The same argument works in any elementary extension of N: such an extension admitting f must code x. This proves the final assertion as well.

Conversely let x belong to S. Fix ground enumerations of K_* and L and a ground real coding their elementary diagrams, their inclusion, and their Skolem-term presentations over A and the b_i. From this real together with x one computes the index map sending each enumerated element of K_* to its iota_x-image in the enumeration of L. Each computation uses only finitely many bits of x. Reindex the internal M-code for j using (125.2). This yields an internal M-code for p_x. Its nonstandard images exceed c.

Theorem 125(2) now extends p_x to an elementary f:L -> M with the same gap. It fixes j[A]. Since A is cofinal in L, every f(l) is less than some j(a), and hence belongs to N. Elementarity of N in M makes this the extension required in (136.1).

For p_x restricted to K_n, the same index map requires only the finite string x restricted to n. This string is in W, even when x is not in S. Thus the restriction has an internal M-code and the same application of Theorem 125 extends it to L inside N. QED.

The internal code used for the positive direction lies in M. No internal enumeration of the cofinal j[A] in N is claimed. In contrast, j(z) lies in N because z<q^d. It records only the bounded indiscernible sequence, which is enough to decode x in (136.2).

The entire countable tuple (p_x(b_i):i<omega) has the same complete type over j[A] as (j(b_i):i<omega), by order indiscernibility. With the fixed ground enumeration of A, that type has a ground real code. Thus even a ground code for the complete countable-tuple type does not make the particular tuple internally codable or make its embedding extendible. A type code and a code for the actual parameter sequence are different requirements here.

## 127. Consequences for amalgamation and the embedding forcing

**Corollary 137.** If S is proper, choose x outside S in Theorem 136. Two copies of its S-saturated realizer N have elementary embeddings of the same ground K_* such that every elementary amalgam of this diagram codes x. Consequently the class of PA models with standard system contained in S fails elementary amalgamation. The two larger models in the diagram both have standard system exactly S, and the common ground submodel contains a copy of A cofinal in both of them.

**Proof.** Take the maps j restricted to K_* into the first copy of N and p_x into the second. If e_0,e_1 embed the two copies into a PA model P and agree on this diagram, then

\[
 e_0(j(b_i))=e_1(j(b_{2i+x(i)}))
 \qquad(i<\omega).
\]

They agree on j[A], in particular on j(q). Compare the ith base-q digit of e_0(j(z)) with the (2i+1)st digit of e_1(j(z)). Exactly as in (136.2), their equality holds precisely when x(i)=1. Hence x belongs to SSy(P). QED.

This also strengthens the countable-limit example from Corollary 127. The compatible maps p_x restricted to K_n all extend to L, but their union p_x does not extend even across its single extra generator z. Allowing the union as an uncoded condition therefore destroys the density of the requirement that z enter the domain. Enlarging the target while preserving S does not restore that density for this union.

For the finite-random candidate, take x(n)=r_{i_n}(0) along a ground sequence of distinct original coordinates. This x is outside every finite factor, whereas every finite initial string is ground data. Conditional on a hypothetical realizer, Theorem 136 therefore gives this exact obstruction inside the original joint random extension, with no further forcing. The same phenomenon occurs in the smaller cases where S_fin is known to be realizable; it cannot by itself distinguish the unresolved large-ground case.

More formally, no countably closed order of actual partial elementary maps into N can simultaneously contain all these restrictions, order them by extension, and have a dense requirement that its domain contain L. A lower bound for the chain would extend p_x; extending that lower bound to include L would contradict Theorem 136. The same holds for a larger ground source containing L, including a ground model with full ground standard system that is cofinal over A.

This conclusion does not prove that a more selective forcing adds reals or is improper. For the countable source L alone, the order of partial elementary maps that extend to a total elementary map L -> N has a dense set of atoms, namely its total maps. Such a forcing adds no sets, although the displayed descending chain has no lower bound in this presentation. Any argument against a forcing on an uncountable source must use an additional property of that forcing.

The result isolates a real obstruction to a proposed general extension or amalgamation lemma; it is compatible with S being realizable, as assumed throughout its proof. It neither rules out other coherent choices of embeddings nor supplies a ZFC Scott Problem counterexample.

Self-audit: the ground sequence is bounded below q and indiscernible over the whole A, using compactness after finite Ramsey arguments. Its recording element is bounded by q^d, so adjoining it preserves cofinality over A. The positive extension argument uses an internal code in the ambient M and only then places its image in N by cofinality; it does not code A inside N. The negative argument is an arithmetic trace calculation and survives any target extension preserving S. The countable-tuple type can be ground-coded while the actual sequence is not internally coded. The amalgamation class is stated with standard system contained in S because its common countable base need not have standard system equal to S. The forcing conclusion is restricted to the displayed maps, and is not a nonproperness or nonrealizability claim. These working proofs await independent review. The goal remains active and the manuscripts are unchanged.

## 128. Reflection to ground ideals and smaller coordinate sets

The preceding pass made progress through Lemma 135, Theorem 136, and Corollary 137. Its failure of amalgamation also occurs in known realizable cases. This pass instead extracts a necessary diagram from an arbitrary hypothetical realizer. Unlike Proposition 10, the argument does not assume ground CH.

Let W satisfy ZFC, let I be an infinite ground cardinal used as the coordinate set, and put V=W[G_I]. Write kappa=(2^aleph_0)^W and mu=max(kappa,|I|). For a ground arithmetically closed Turing ideal C and a ground J contained in I, use the earlier notation

\[
 S_C^J=\{x:(\exists z\in C)(\exists F\in[J]^{<\omega})\,
                  x\leq_T z\oplus r_F\}.
\]

Here r_F is the interleaving of the original whole coordinates in F. By Lemma 25 the full candidate is S_{P(omega)^W}^I. The sets S_C^J are unchanged as sets of reals when passed from W[G_J] to V: their defining oracles are fixed and Turing computation is absolute.

**Theorem 138.** Suppose the full candidate is realizable in V. There are a condition p in G_I, a sufficiently large regular ground theta, finitely many fixed ground parameters, and a name for a realizer M on mu with the following property. For every H belonging to W with

\[
 H\prec(H_\theta^W,\in)
\]

containing those parameters, put

\[
 C_H=H\cap\mathcal P(\omega)^W,\qquad
 J_H=H\cap I,\qquad B_H=H\cap\mu.
\]

Then C_H is an arithmetically closed Turing ideal; in fact (omega,C_H) is an elementary substructure of full second-order arithmetic in W. The restriction M_H=M restricted to B_H has a B_{J_H}-name. In the full extension it is elementary in M. The condition p belongs to B_{J_H} and forces there that M_H is a PA model with

\[
 \operatorname{SSy}(M_H)=S_{C_H}^{J_H}.                 \tag{138.1}
\]

The realizer M_H and its displayed standard system already exist in W[G_{J_H}]. The models may be chosen S_{C_H}^{J_H}-saturated and cofinal in M, of order cofinality omega. If H is contained in H', their reflected models are nested elementary submodels. Increasing unions of the H's formed in W give the corresponding unions of models.

**Proof.** Normalize a realizer to an S_fin-saturated model of true arithmetic of size mu and order cofinality omega, using Proposition 20 and Theorem 134, or Lemma 128. Present it on mu. Choose a name for the presentation, a name for a countable cofinal sequence, and p forcing these properties. Include the recursive definitional Skolem expansion and external witness functions for all finitely satisfiable recursive types over finite tuples. These are countably many function symbols; the witness functions are auxiliary bookkeeping, not arithmetic definable functions.

Prepare the following choice functions in W below p.

* For each finite tuple of ordinal labels and each Skolem or auxiliary witness function, choose a countable maximal antichain deciding the function value. Record the possible values and the countable coordinate supports of the antichain conditions. Also record supports of the Boolean values of atomic relations, and the possible ordinal values and supports for the chosen cofinal-sequence names.
* For the complete type of each finite tuple of labels, choose a countable maximal antichain deciding its equality to a real name tau supported on a finite F contained in I. This is possible because p forces that the type belongs to S_fin. For each such tau also choose one ground real w_tau coding the continuous readers supplied by Lemma 25, so that every generic evaluation of tau is Turing reducible to w_tau joined with r_F. One real can code all the readers in that proof; the successful reader number is a finite integer built into the reduction.
* For every ground real z, finite F contained in I, and Turing index e, choose the canonical B_F-name y_{z,F,e} which is Phi_e^{z+r_F} when this is a total binary function, and is the zero real otherwise. This name always evaluates to a real of W[G_F]. Choose a name for a label of M coding it, together with a countable deciding antichain, its possible labels, and its coordinate supports.

All these are set-sized ground choice functions. Take theta large enough to contain them and all their values. Require H to contain them, the model name, p, the forcing data and its support function, and the ground structure (omega,P(omega)^W,+,times,in). These form the finite list of fixed parameters in the statement.

If a countable ground set belongs to H, every member of it belongs to H. Indeed, H contains a ground enumeration of that set and every standard natural number. Thus, whenever an input tuple belongs to H, all members of its countable bookkeeping record belong to H. In particular, its recorded ordinal labels lie in B_H, its coordinate indices lie in J_H, and its recorded reader reals lie in C_H. The support of p is contained in J_H as well.

The first group of records makes all the restricted function and relation names names over B_{J_H}, with function values in B_H. Consequently M_H belongs to W[G_{J_H}]. Closure under the arithmetic Skolem functions gives M_H elementary in M. Closure under the auxiliary witness functions makes it recursively saturated. It contains the chosen cofinal sequence of M, hence is cofinal in M and has order cofinality omega.

For a finite tuple a from B_H, the second group of records gives, on the antichain piece selected by the generic, an equality

\[
 \operatorname{tp}_M(a)=\tau[G_F]
           \leq_T w_\tau\oplus r_F
 \quad\text{with }w_\tau\in C_H\text{ and }F\subseteq J_H.
\]

Hence its complete type belongs to S_{C_H}^{J_H}. In particular every standard trace of M_H belongs to that ideal. For the reverse inclusion, let x<=_T z+r_F with z in C_H and F finite in J_H. The finite set F belongs to H, as does the relevant Turing index e. The third group of records then places a label coding the actual real y_{z,F,e}=x in B_H. Thus M_H codes every x in S_{C_H}^{J_H}, proving equality in (138.1).

The ground elementary-submodel argument applied to the named two-sorted structure gives (omega,C_H) elementary in (omega,P(omega)^W). It therefore gives arithmetic closure, and Proposition 59 makes S_{C_H}^{J_H} an arithmetically closed Scott set. Recursive saturation together with the displayed standard system and the complete-type conclusion gives S_{C_H}^{J_H}-saturation, by the finite-parameter coding argument used in Proposition 18.

All restricted names use coordinates in J_H, and the assertions about their fixed first-order structures, recursive types, and Turing-generated standard systems are absolute to further forcing. Thus the realizer assertions hold already in the J_H-extension below p. For H contained in H', both reflected structures are restrictions of the same M and are elementary in it. Finally the domains, operations, and relations commute with increasing unions. QED.

The upper standard-system inclusion uses the reader reals w_tau in H. Merely knowing that tau has finite coordinate support would place its value in the larger full family S_fin^{J_H}, and would not prove the asserted smaller ideal S_{C_H}^{J_H}.

## 129. Nonrealizability propagates to larger coordinate families

**Corollary 139.** Suppose kappa<=lambda<=|I| are infinite ground cardinals and the full finite-coordinate family is realizable in W[G_I]. For every ground J contained in I with |J|=lambda,

\[
 W[G_J]\models
  \text{``}S_{\mathcal P(\omega)^W}^{J}
                   \text{ is PA-realizable.''}         \tag{139.1}
\]

Consequently, if the full lambda-coordinate family is nonrealizable in a random extension of W and lambda is at least the ground continuum, the enlarged full finite-coordinate family is nonrealizable after adding any larger ground number of random coordinates.

**Proof.** First choose H in Theorem 138 of cardinality lambda, containing every ground real and containing lambda many coordinate indices. Downward Loewenheim--Skolem permits this because kappa<=lambda. Then C_H=P(omega)^W and |J_H|=lambda. The theorem gives a condition p in B_{J_H} forcing a realizer of the full J_H-family. A ground bijection between J_H and lambda turns this into a condition in B_lambda forcing the corresponding realization statement.

That statement is decided by the top condition. Here is the required homogeneity argument, including preservation of the designated family. Finite flips of input bits preserve each finite-coordinate intermediate model, and therefore preserve the full finite-coordinate family. They also act weakly homogeneously on the random algebra. Given positive-measure conditions p_0,p_1, choose finite cylinders on a common finite set of bits on which their conditional measures exceed 3/4. A finite flip carries the first cylinder to the second. Within that cylinder, the transformed p_0 and p_1 have positive intersection. Thus such a family-preserving automorphism makes the two conditions compatible.

If one condition forced realizability and another forced its negation, this compatibility would be impossible. Hence the top of B_lambda forces realizability. Relabeling lambda as any ground J of cardinality lambda proves (139.1). The final assertion is the contrapositive, with the same homogeneity observation showing that the realization statement cannot vary between lambda-random generic extensions of W. QED.

One may arrange the closed set J_H in the proof to contain any preassigned lambda-sized ground J. The actual submodel M_H is obtained over this possibly larger set J_H, which still has cardinality lambda. The conclusion for the exact preassigned J uses homogeneity and gives some realizer there; it does not claim that M restricted to J, or another specified restriction of the original M, is that realizer.

The final assertion concerns the enlarged family of reals, which includes the new coordinates. It makes no assertion about preservation of nonrealizability of one fixed old Scott set under arbitrary further forcing. Nor does the corollary prove the converse implication from realizability at lambda to realizability for more coordinates.

The reflection argument and downward implication also apply to a prescribed ground arithmetically closed ideal C. Here use the S-saturated normalization from Proposition 5 and omit the optional countable-cofinality conclusion, which is not needed for the downward implication. Replace C_H by C intersect H, the named ground two-sorted structure by (omega,C), mu by max(|C|,|I|), and the cardinal bound kappa<=lambda by |C|<=lambda. When a tuple type is forced to belong to S_C^I, choose a countable antichain deciding witnesses z in C, finite F, and a Turing index e for that membership. Their ground witnesses z belong to H on the reflected records, so the upper inclusion is directly in S_{C intersect H}^{J_H}. The lower records and the rest of the reflection proof are unchanged. Finite bit flips preserve S_C^I because they preserve Turing reducibility to each finite tuple of coordinate reals together with z.

## 130. The cardinal-sensitive obstruction still needed

Theorem 138 gives a coherent necessary diagram even when neither the ground continuum nor the number of coordinates is omega-one. For example, when both are at least omega-two, choose the H's of size omega-two containing omega-two many ground reals and coordinate indices. Any hypothetical full realizer yields realizers of S_{C_H}^{J_H} in the corresponding smaller random extensions. Each C_H has size omega-two and is elementary in full ground second-order arithmetic. The H's containing the fixed bookkeeping parameters form a club under the usual elementary-hull closure. Their inclusions supply actual elementary embeddings of the reflected models, and their unions supply limits.

This is stronger than finding separate realizers for individual small subfamilies. Conversely, producing a stationary collection of such ground H's for which B_{J_H} forces the corresponding S_{C_H}^{J_H} to be nonrealizable would contradict the theorem and refute realizability of the full family. The reflection proof gives a condition in B_{J_H} forcing the opposite assertion for every H containing its bookkeeping parameters. No such stationary collection, or even a single verified nonrealizable Scott set of this form, has been constructed here.

At ground continuum omega-two, Corollary 139 shows that a counterexample with omega-two coordinates would automatically give counterexamples with every larger ground number of coordinates. Thus increasing the coordinate cardinal is unnecessary for propagating a successful omega-two obstruction. It could still produce an obstruction absent at omega-two; downward reflection of realizability does not exclude that possibility.

Self-audit: the bookkeeping records are ground countable sets, so elementary H contains their members without any assumption that H is closed under countable sequences. The upper inclusion uses ground reader codes; the lower inclusion uses totalized Turing names and their coding labels. The realizer lies in the indicated smaller forcing extension, not merely in the full extension. Cofinality uses an explicitly recorded cofinal sequence of the normalized model. The removal of a forcing condition uses only finite-bit flips, which preserve the original whole-coordinate decomposition. The downward implication requires lambda at least the ground continuum when C_H is required to contain all ground reals. These working proofs await independent review. No ZFC Scott Problem counterexample is proved; the goal remains active and the manuscripts are unchanged.

## 131. An exact infinitary coding of the random realization problem

The preceding mathematical goal pass made progress through Theorem 138 and Corollary 139. The intervening requested revision of the Elliot manuscript did not settle another part of the counterexample problem. This pass gives a cardinal bound on where failure of the full finite-random candidate can first occur. All the coding and cardinal calculations in this section take place in W.

Put kappa=(2^aleph_0)^W. For an infinite ground cardinal lambda, let R_W(lambda) mean that the top condition of B_lambda forces the full family S_fin^lambda to be PA-realizable. The finite-bit-flip argument from Corollary 139 applies at every infinite lambda. Thus R_W(lambda) is equivalent to realizability in any particular lambda-random extension, and its failure means that the top condition forces nonrealizability.

**Lemma 140.** There is a language L_W of cardinality kappa and a universal L_{kappa^+,omega} sentence Phi_W of size kappa such that, for every ground cardinal lambda>=kappa,

\[
 R_W(\lambda)\quad\Longleftrightarrow\quad
 W\models\text{``}\Phi_W\text{ has a model of cardinality }\lambda\text{.''}
                                                        \tag{140.1}
\]

Here universal means a conjunction of universally quantified formulas with infinitary quantifier-free matrices. In particular, the sentence has only finite quantifier blocks. Models of Phi_W form a universal class under substructure, with Loewenheim--Skolem number kappa.

**Proof.** We first describe the data to be encoded. For every n<omega, take all ground total Borel maps f:(2^omega)^n -> 2^omega, with fixed real codes. The n=0 maps are the ground reals. There are kappa such codes altogether. In a lambda-random extension every member of S_fin is f(r_{i_1},...,r_{i_n}) for some such code and finite coordinate tuple. Use the pair (f,(i_1,...,i_n)) as a formal generator label. Distinct formal labels are permitted to code the same real; their model elements need not be equal.

For every finite ordered list of labels, we seek its complete arithmetic type over true arithmetic. Require coherence under restrictions and permutations, equality when the same formal label occurs twice, and the appropriate standard binary digits for each labelled generator. Require also that each type code belong to S_fin. Such a family gives a realizer: compactness realizes the coherent types, and the definable Skolem hull of the generators has exactly S_fin as its standard system. A term's binary trace is Turing reducible to the complete type of its finitely many generators. Conversely, the normalization in Proposition 20 supplies these types from any realizer. This is the labelled version of Corollary 21.

It is important to encode the last requirement with case distinctions. Let D be the ground set of codes for countable lists

\[
 d=((A_m,E_m,g_m):m<\omega),
                                                        \tag{140.2}
\]

where A_m is a Borel subset of (2^omega)^omega, E_m is a finite subset of omega, and g_m:(2^omega)^{E_m} -> 2^omega is total Borel. Such a code supplies a type reader: on the first applicable A_m, output g_m of the coordinates indexed by E_m. Use a fixed default output if no case applies. Validity of the cases, including their disjointness and conull union, will be imposed for the actual equality pattern of the input coordinates. The cardinality of D is kappa, since a countable list of real codes is coded by one real; constant-output codes give the reverse inequality.

The language has two sorts, an index sort I and a data sort D*, with a distinct constant c_d for each d in D. It says

\[
 (\forall u\in D^*)\ \bigvee_{d\in D}u=c_d.
                                                        \tag{140.3}
\]

Thus the data sort is exactly the fixed ground set of codes, with no additional elements. Include an injection from D* to I. This last function serves only to require |I|>=kappa and to make the cardinality of the whole structure equal to |I|.

Fix a finite list of Borel-code labels f_1,...,f_s, of arities n_1,...,n_s, and set q=n_1+...+n_s. Add a function gamma_{f_1,...,f_s}:I^q -> D*, and, for each k<omega, a function

\[
 \rho_{f_1,\ldots,f_s,k}:I^q\longrightarrow I.
                                                        \tag{140.4}
\]

For a q-tuple of indices, gamma chooses its countable case list and the rho functions list all the coordinates used by that list. Arity zero is allowed, so types of finite tuples of ground-real labels have analogous nullary data and coordinate functions. All these symbols together still form a language of size kappa.

We next spell out why the required validity conditions are infinitary quantifier-free conditions. Each individual test uses finitely many gamma values and countably many index terms, namely the relevant rho values together with the original input indices. A test is one of the following: a case list is valid; its output is a complete consistent type over true arithmetic; its digits are the prescribed f-values; two readers agree under a specified restriction or permutation; or repeated formal generators are equal in the type.

List the index terms of this test as t_k(bar x), k<omega. For an equivalence relation E on omega, let Pat_E(bar x) be the countable conjunction asserting

\[
 t_k(\bar x)=t_l(\bar x)\quad\Longleftrightarrow\quad kEl
 \qquad(k,l<\omega).
                                                        \tag{140.5}
\]

Given the finitely many data codes and E, the test is a specific Borel event on the product Cantor space indexed by omega/E. Compute in W whether that event has measure one. This includes testing validity after coordinate identifications; one must not test it only for pairwise distinct input coordinates. There are at most kappa choices of the finite code tuple and E. Take the disjunction, over exactly the choices passing the measure-one test, of the conjunction of Pat_E with the assertions that the gamma values equal those codes. Its universal closure over the finite tuple bar x is the required axiom.

These are genuine L_{kappa^+,omega} formulas. The infinitely many index values occur as terms in countable conjunctions, not as an infinite block of quantified variables. All good-case lists are ground sets of size at most kappa. There are kappa many test schemes, so their conjunction with the sort, constant and injection axioms is a universal sentence Phi_W of size kappa.

Suppose first that R_W(lambda) holds. Choose a name for a true-arithmetic realizer with all complete finite-tuple types in S_fin, and for an element coding each formal generator label. For each finite tuple of these names, choose a countable maximal antichain deciding its complete type to be a real name over a finite coordinate set. The antichain exists because the type is forced to belong to S_fin. Countably many conditions and finite-factor real names have a common countable coordinate support. Enumerate it, code the conditions as the A_m, and use Borel readings of the finite-factor names as the g_m. This gives gamma and rho values as in (140.2)--(140.4). The case partition, type, digit and coherence assertions are forced by the top condition, so all the measure-one tests hold. An arbitrary injection of D into lambda completes a Phi_W-model on index sort lambda.

Conversely, let a Phi_W-model in W have index sort I of cardinality lambda. Add I jointly random reals. For each finite tuple of formal labels, evaluate its case list on the random reals at the listed rho indices. Its actual index-equality pattern is one of the ground patterns in (140.5). The axioms ensure that the corresponding tests fail only on a ground-coded null set. Random genericity avoids each such null set. This assertion is applied to each ground test instance separately; no uncountable intersection is asserted to have measure one.

The resulting type family is therefore coherent and has the required digits. For each tuple, some case m applies, and its type code is the value of g_m on finitely many original coordinates. It belongs to S_fin even though choosing the applicable case may use countably many coordinates. The compactness and Skolem-hull construction above now gives a PA realizer with standard system exactly S_fin. Relabelling I as lambda proves R_W(lambda).

Finally, substructures preserve the universal axioms, including infinitary quantifier-free matrices, and unions of chains preserve them as well. Closing a set A under the kappa finitary symbols, including all data constants, gives a substructure of cardinality at most |A|+kappa. Every model already has at least kappa elements because of its distinct data constants. Thus the universal class has Loewenheim--Skolem number kappa. QED.

The case-list normal form is essential. Replacing it with one fixed finite coordinate support for each whole type name would give a stronger condition than realizability and would invalidate the forward implication. Likewise, there is no uniformity or Borel dependence on the finite index tuple: gamma and rho are arbitrary ground functions. Their purpose is to encode an arbitrary forcing name, not to assume a regular presentation of the PA model.

For a simple support check, take distinct coordinates i_0,i_1,... and another coordinate j. Let N be the location of the first 1 in r_j and let y=r_{i_N}. The top condition forces y in S_fin, but the name y has no fixed finite coordinate support. After including j in any proposed finite support, a positive condition N=m can select i_m outside it, where the output is still a fresh random real. The partition by N=m is precisely the kind of data allowed in (140.2). The validation tables for general readers are set-theoretic ground data; no effective procedure for deciding their measure-one tests is asserted.

## 132. A Hanf bound on the first failing coordinate cardinal

Use the standard Hanf bound for abstract elementary classes: if an AEC of Loewenheim--Skolem number kappa has models of unbounded size below beth_{(2^kappa)^+}, it has arbitrarily large models. This requires no amalgamation, categoricity or tameness hypothesis. One precise reference is Boney and Vasey, *A survey on tame abstract elementary classes*, Corollary 2.0.10, with the notation in 2.0.11:
https://arxiv.org/html/1512.00060

All the following cardinals are computed in W. Put

\[
 H_W=\beth_{(2^\kappa)^+},\qquad \kappa=(2^{\aleph_0})^W.
                                                        \tag{141.1}
\]

**Theorem 141.** The following are equivalent:

1. R_W(lambda) holds for every ground cardinal lambda>=kappa.
2. R_W(H_W) holds.
3. R_W(lambda) holds for unboundedly many ground cardinals lambda<H_W.

**Proof.** Item 1 implies items 2 and 3. If item 2 holds, Lemma 140 gives a Phi_W-model of cardinality H_W. If item 3 holds, the same lemma gives models of unbounded size below H_W. In either case Corollary 2.0.10 applies to the universal class from Lemma 140 and gives arbitrarily large models in W.

For any lambda>=kappa, choose one of cardinality at least lambda and close a set of lambda elements under the language. The resulting substructure has exactly lambda elements and still satisfies Phi_W. By (140.1), R_W(lambda) holds. QED.

In particular, if a first failing coordinate cardinal lambda_*>=kappa exists, then lambda_*<H_W. Otherwise realizability below H_W would be unbounded, and Theorem 141 would rule out failure anywhere at or above kappa.

**Corollary 142.** For the fixed ground W, the following are equivalent:

1. Some full finite-random family with at least kappa original coordinates is not PA-realizable in its joint random extension.
2. Such a family is not realizable for some ground coordinate cardinal lambda with kappa<=lambda<H_W.
3. The H_W-coordinate family is not realizable.

Moreover, if any infinite-coordinate full finite-random family over W is a counterexample, then one with fewer than H_W coordinates is a counterexample.

**Proof.** The equivalence follows by negating Theorem 141 and using Corollary 139: once failure occurs at a cardinal at least kappa, it persists for larger coordinate families. A failure below kappa already satisfies the final bound; otherwise use item 2. QED.

## 133. What the infinitary reduction does and does not settle

The reduction bounds the search for a first failure over a fixed ground. It does not produce one, and H_W is far too large to identify the likely first case. In particular, nothing here decides the candidate with ground continuum and coordinate cardinal both omega-two. The results also make no claim about counterexamples outside the full finite-coordinate random family.

There is a new precise form of the construction problem: find models of the universal class Phi_W at the relevant index cardinal, or prove their absence. Its substructure closure explains the downward reflection of realizability. It does not give extensions of every model or amalgamation of different models. Those additional properties cannot be inferred from the word "universal" and have not been established here.

The two sorts prevent a misleading use of Hanf's theorem. Without the injection of the ground data sort into the index sort, a model of cardinality kappa could have only countably many random-coordinate indices; the data constants alone would account for its size. The injection is harmless for lambda>=kappa and makes the ordinary cardinal spectrum in (140.1) exact. It is why the theorem is stated only for that range. Countable-coordinate positive results do not by themselves give Phi_W a model.

Self-audit: every finite-factor real has a ground Borel name; every normalized finite-tuple type name has a countable antichain of finite-factor readings; their combined data have cardinality kappa. Countably many coordinate choices are represented by finitary function symbols. The equality-pattern clauses include repeated coordinates and repeated formal generator labels. Case selection may use countably many inputs, while the selected output uses finitely many, which is the required actual-value support condition. Coherence tests use only finitely many readers at a time and are ground Borel events. The reconstruction uses separate generic avoidance of each null test, not an uncountable conull intersection. The model class is closed under substructures and unions, so the stated Hanf bound applies without an amalgamation assumption. These are working proofs, self-checked but not independently reviewed. No ZFC Scott Problem counterexample is proved. The full goal remains active, and this pass makes no further manuscript changes.
