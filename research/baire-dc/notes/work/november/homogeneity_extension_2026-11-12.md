# Fresh targets while preserving all existing automorphisms

12 November 2026. This note proves a further extension theorem and identifies the obstruction to using its new targets as a bridge between two prescribed endpoints. The full Judah–Shelah repair remains open.

Work in a ZFC model. A complete subalgebra A of B is called good here when A forces B/G_A to be Knaster. All quotients and embeddings are the specified complete ones. The base algebras below may have uncountable density and may be moved by existing automorphisms.

## The extension theorem

Let B be a complete ccc Boolean algebra and let a set group Gamma act on B by complete automorphisms. Let J be any set of tasks

    A_j <=_c C_j <=_c B,

where A_j is good in B and C_j/A_j is a specified full-support single Cohen factor. Fix a binary generator c_j for this factor. Then there are a complete extension B <=_c D, extensions of every automorphism in Gamma, and automorphisms t_j of D such that

1. B forces D/G_B Knaster.
2. Each t_j fixes A_j pointwise.
3. The real e_j=t_j(c_j) is Cohen over the entire root B extension. The e_j, jointly, form the standard finite-support family of independent Cohen reals over that extension.
4. Thus B times Add(omega,J) embeds completely into D with its original B-coordinate and its j-th real read as e_j. The extension of Gamma on B is prescribed. Its action on this newly embedded product need not preserve the product or its displayed Cohen coordinates.
5. If B is Knaster, D is Knaster.

The input only requires goodness of A_j. It imposes no goodness assumption on C_j.

To construct D put Lambda=Gamma*F(J), where F(J) is free on the symbols t_j. Use one copy of B at each left coset g Gamma, with maps j_g satisfying

    j_(g gamma)(b)=j_g(gamma(b)).

For every g in Lambda and j in J, identify

    j_g(a)=j_(g t_j)(a)  for a in A_j.

The underlying graph has vertices Lambda/Gamma and these labelled edges. Reduced free-product words show that this is a tree. These are the usual coset-tree normal forms of the existing equivariant-amalgamation construction. The edge algebra at an incidence can be a Gamma-translate of A_j. Its vertex quotient is isomorphic to B/A_j, so it is forced Knaster.

Root the tree at Gamma and attach vertices parent before child. At an attachment the new forcing over the constructed algebra is the fixed quotient of the incoming B-copy by its incident edge algebra. This quotient is Knaster in the edge extension and remains Knaster after the ccc forcing already added there. One can check the latter fact directly. Decide an old-condition value for each member of a proposed new omega-one sequence. Thin the old values to a linked family, then use ccc to force uncountably many of the deciding conditions to enter the generic filter. The surviving values remain linked. The same argument handles repetitions.

Here are the finite normal forms and their projections. For a finite connected subtree T rooted at r, a raw tuple has one Boolean label b_v in each vertex algebra, with omitted labels equal to 1. Recursively, from the leaves inward, set

    R_v = b_v meet the meet over children u of i_e^v(pi_e^u(R_u)).

Here e is the u-v edge, pi_e^u is the upper projection into its incidence algebra at u, and i_e^v is its specified embedding at v, including any twist. The tuple is positive exactly when R_r is nonzero, and R_r is its upper projection to the root. The two-vertex identity follows by factoring the free amalgam through the common edge. Induction by removing leaves proves the displayed formula. In particular it accounts for all simultaneous constraints at a vertex.

For two raw tuples, pass to their finite connected hull, take the meet of their labels at each vertex, and apply the same positivity test. For a connected S contained in T, pruning every branch outside S inward gives the exact upper projection into the S-algebra. Including a smaller tuple pads its other labels by 1. Every positive strengthening of its projected value is compatible with the original tuple. Thus each maximal antichain of the smaller algebra remains predense. An arbitrary Boolean guard g in the S-algebra is handled by refining a positive meet of g with this projection to a raw tuple. A root guard can be met directly with b_r.

These complete finite-subtree inclusions give the genuine finite-support direct limit at every stage of the parent-before-child attachment order. Therefore D/B is a finite-support iteration of forced Knaster posets. It is Knaster, and all vertex copies embed completely. This proves assertions 1 and 5.

Left multiplication by Lambda acts on these normal forms. It respects the incidence identifications and the vertex twisting. The action of gamma at the root is the original action on B. The root edge for j gives j_1(a)=j_(t_j)(a) on A_j, so t_j fixes this specified base pointwise and maps c_j to the corresponding generator in the adjacent copy.

For assertion 3, take first a finite set F of labels. In the star consisting of the root and the distinct vertices t_j Gamma for j in F, forcing over the root B adds the independent fixed quotients

    product_(j in F) (B/G_(A_j)).

Each contains the corresponding quotient C_j/G_(A_j) completely. Over the root extension this is precisely single Cohen forcing. Indeed it is the original Cohen factor from the A_j-extension, and a countable dense Cohen presentation remains complete under an independent ccc extension by B/A_j. The finite product therefore contains the independent Cohen coordinates e_j completely. Every finite star embeds completely in D, and finite-support reductions prove the joint inclusion for all J. This proves assertions 3 and 4.

The different A_j may be different subalgebras of B, and Gamma may move all of them. Every translate remains good. No globally fixed base or countable density of the bases is used. In particular an omega-one-sequence parameter can be retained whenever its chosen capture algebra A_j is good in the current B.

## A product formula when the base is fixed pointwise

There is an especially explicit version when A is fixed pointwise by Gamma and every task has base A. In the A-extension put Q=B/A and let

    D/A = product_(g in F(J))^fs Q_g.

Embed the root B in coordinate 1, and embed an independently adjoined fresh Cohen generator e_j as the c_j-generator in coordinate t_j^(-1). Left translation by t_j sends e_j to the root c_j. Extend an old gamma by acting on coordinate 1 alone and fixing every other coordinate. This fixes all e_j and agrees with gamma on B. Thus no equivariance assumption on the list of hard factors C_j is required for this particular old-group lift. The group generated by these transformations is contained in the corresponding wreath-product action. Coordinate conjugates of Gamma need not act diagonally.

This removes an unnecessary restriction from the sufficient product construction recorded in independent_gaps_and_fresh_endpoints.md. Diagonal action remains another valid option when the task list has the stated equivariance. The general coset-tree theorem above also handles old automorphisms which move A.

## The exact cost in quotient goodness

In the extension theorem, put E_j=<A_j,e_j>. Then

    E_j is good in D  iff  C_j is good in the original B.

For the forward direction, t_j maps C_j onto E_j and fixes A_j. It transports the quotient D/C_j onto D/E_j. Hence goodness of E_j makes C_j good in D. The complete quotient embedding B/C_j <=_c D/C_j gives goodness already in B.

For the reverse direction, use the factorization of D/C_j through B/C_j and D/B. Both factors are Knaster, by the assumed goodness and assertion 1. Their two-step iteration is Knaster. Transport back by t_j.

The forward implication is more general. In any complete extension D of B, any automorphism mapping a specified C onto E forces goodness of C in B whenever E is good in D. Thus a new target which remains good after such an identification can only represent an originally good endpoint. The obstruction is independent of whether D was constructed as a free amalgam.

For a single two-sided line using one initially good end, the same calculation gives an exact criterion. The common endpoint is good in the completed line if and only if both original endpoint quotients are good. Necessity uses the copies of both vertex quotients over this edge. Sufficiency roots every finite interval at the edge and attaches vertices using the two good quotients, then uses the countable increasing union of finite intervals.

Consequently, two applications of an easy-end construction through one target do not preserve the hypothesis for the second application automatically. Replacing the target by another fresh coordinate provides a new individual identification, with the relation between the two target coordinates still requiring proof.

## A prescribed interchange restores the original task

The remaining relation can be stated without any forcing terminology. Suppose D contains the original B and two fresh relative Cohen generators e_0,e_1 over the same base A. Suppose D has automorphisms tau_0,tau_1,sigma, all fixing A, with

    tau_i(c_i)=e_i,  sigma(e_0)=e_1.

Then tau_1^(-1) sigma tau_0 maps c_0 to c_1. If the displayed maps on the factors are the desired specified isomorphisms, their composition is that specified original isomorphism. Thus constructing the two private identifications while preserving the interchange of the private targets solves the original arbitrary-pair homogeneity problem exactly.

The fresh-target theorem does not give this interchange. Its assertion 4 concerns a complete product embedded in D. An automorphism of that subalgebra need not extend to D. Likewise the coordinate-1 lift in the product version extends the old Gamma action on B but does not establish extension of a separately prescribed group on B times all the fresh factors.

This gap can occur for Knaster forcing in general. Use the sigma-centered forest example already proved in nonfree_chang_comparison.md. It has specified Cohen c_0,c_1 and one old ordinal-sequence parameter coding trees T_x. The original forcing adds an uncountable chain in T_(c_0) and a specializing map on T_(c_1). These witnesses persist to every omega-one-preserving complete extension. Such an extension cannot have an automorphism fixing the tree parameter and mapping c_0 to c_1. Otherwise it would carry the uncountable chain witness to T_(c_1), where the specializing map makes that chain countable. Adjoining two fresh Cohen coordinates preserves these facts. Hence the three displayed automorphisms cannot coexist in any ccc complete extension for this example, even though each private identification can be supplied by the theorem above.

This is an obstruction to a universal theorem about all Knaster forcings. The forest example is outside pure Universal Meager iterations. The analogous assertion for the actual mixed Cohen factors remains open.

## Consequences for the full construction

The theorem can be iterated with full UM successors. A previously good base stays good through a Knaster quotient. Full UM is sigma-centered and has a canonical name-transport extension of all previous automorphisms. At true finite-support limits the coherent actions extend to the dense union and its completion. Therefore the private-target scheme is compatible with the existing automorphisms, changing parameter bases, and later full covering steps, as long as the bases used are good in the current vertex. Its difficulty is coverage of the required isomorphisms between two already specified endpoints.

For the consistency target, a sufficient remaining assertion is that the target interchanges needed for the Baire-property argument extend while preserving the private identifications and the captured ordinal-sequence parameter. The general counterexample above prevents treating that assertion as a consequence of ccc, Knaster, private-target supply, or persistent covers alone. Further information about the actual UM or Hechler histories is needed.

The 2026 Homogeneous forcing paper also distinguishes order-index automorphisms from automorphisms carrying arbitrary generic-real names to one another. Its theorem uses the specified saccharine forcing, and the inspected statement does not supply the missing Cohen specialization. This source was already recorded in the project's literature notes. [Shelah, Homogeneous forcing, abstract and Theorem 5.3](https://arxiv.org/html/2603.17949v1)

## Preserving all good bases

Let A <=_c B <=_c D. If A forces B/A Knaster and B forces D/B Knaster, then A forces D/A Knaster. In the A-extension the latter quotient factors as (B/A)*(D/B), a two-step iteration of Knaster forcings. This applies to every good A in the root B, including bases absent from the task list and bases moved by an existing automorphism.

For a genuine finite-support iteration with Knaster successor quotients, every chronological prefix has Knaster quotient in each later stage and in the full completion. This is the finite-support Knaster iteration theorem applied after that prefix. In particular the property persists through the coset-tree extension, a full UM successor, and all the true finite-support limits used below.

## An omega-two construction with copies and full covers

Assume CH in the ZFC ground. There is a complete ccc algebra B_* with a dense set of size omega_2 and an increasing system of complete subalgebras B_alpha for alpha<omega_2 satisfying the following properties.

1. Each B_alpha has size at most omega_1. Every B_alpha forces B_*/B_alpha Knaster.
2. Every B_*-name for an omega_1-sequence of ordinals is a name over some B_alpha.
3. Each B_alpha-extension has a later full UM generic cover. Its meager Borel code covers the full final interpretation of every meager Borel code in that B_alpha-extension.
4. All automorphisms installed during the construction persist to B_*.
5. For beta<=alpha, there is a later-installed automorphism fixing B_beta pointwise which sends the entire next full-UM extension Q_alpha of B_alpha to a canonical independent copy over B_beta. The two copies of Q_alpha generate a complete copy of Q_alpha*_(B_beta)Q_alpha in B_*.
6. Every final quotient over B_beta is weakly homogeneous in the following relative form. If p,q in B_* have compatible projections to B_beta, some installed automorphism fixing B_beta sends p to a condition compatible with q.

Consequently, if p in Q_alpha forces a real c to be Cohen over the B_beta-extension, its image c' under that automorphism is Cohen over the entire Q_alpha-extension below the copied condition p'. This includes cone-local Cohen names. The projection of p' to the original Q_alpha is exactly the image of pi_(B_beta)(p). Thus for every original q<=pi_(B_beta)(p), q and p' are compatible in the enlarged algebra. For globally full-support Cohen c, the image is a full-support Cohen over Q_alpha.

Here is the construction and the cardinal bookkeeping. Start with the trivial algebra B_0 and trivial acting group. Given B_alpha and its group Gamma_alpha, first let

    Q_alpha=RO(B_alpha*UM_full).

Lift the old group by the canonical translation of full-UM names. Every earlier B_beta remains good in Q_alpha. Form the coset tree for Gamma_alpha*F(alpha+1), using B_beta as the edge algebra for label beta on both ends of the edge. This is the identity task on B_beta. Let B_(alpha+1) be its complete amalgam, and retain the action generated by Gamma_alpha and the new stable letters. All attachment quotients are Knaster, as are Q_alpha/B_alpha and B_(alpha+1)/Q_alpha.

The root and its beta-neighbor form the canonical independent amalgam over B_beta as a complete subtree. The beta stable letter fixes this edge algebra pointwise. This proves property 5 directly. Enumerating individual endpoints is unnecessary because copying Q_alpha copies all its names at once. In particular this construction also handles a real which is Cohen only below a condition p. In the B_beta-extension, the root and its neighbor are an independent product of copies of Q_alpha/B_beta. The copied complete Cohen cone below p stays complete after forcing with the independent root coordinate, so the copied real is Cohen over the root. Projection of the copied condition to the root is the old B_beta-projection of p, by the product description.

At a limit lambda take the completion of the genuine finite-support direct limit of the preceding successor quotients. Extend each previously installed automorphism on the dense union by the coherent action obtained at all later stages. Its inverse extends in the same way, so this is a complete automorphism. Take the same direct limit at omega_2 to obtain B_*.

For alpha<omega_2 there are at most omega_1 labels and at most omega_1 group elements. Inductively B_alpha, Q_alpha, the coset tree and the group at the next stage all have size at most omega_1. The successor tree has a dense set of finite normal forms of size at most omega_1. Since its completion is ccc, each Boolean value is a join of a countable antichain from this dense set. CH gives (omega_1)^omega=omega_1, so its completion still has size at most omega_1. The same estimate applies to the union at a proper limit and its completion. The full-UM step satisfies the estimate because there are at most omega_1 nice names for real tree codes over a ccc algebra of size omega_1.

The final dense union has size at most omega_2. Each Boolean value in its ccc completion has a countable antichain representation and hence belongs to some proper stage. For a name of an omega_1-sequence, choose for every entry a countable maximal antichain deciding the ordinal value. All the Boolean coefficients are captured at stages bounded below omega_2, since their total number is at most omega_1. The ordinal labels are arbitrary ground ordinals and require no enumeration by omega_1. This proves property 2. The finite-support Knaster theorem proves property 1 at every stage and at the final limit.

At Q_alpha the generic full UM meager code covers every B_alpha-coded meager Borel set. For each such old code the inclusion is an inclusion of Borel interpretations. Emptiness of the corresponding Borel difference persists under subsequent forcing, and so does the coded closed nowhere-dense decomposition of the cover. This proves property 3. The group construction and the limit extension above prove property 4.

The ambient final continuum is omega_2. The upper bound follows from the dense size omega_2, ccc, CH and the equality (omega_2)^omega=omega_2. For that equality, every countable sequence in omega_2 is bounded and each proper initial segment has size at most omega_1. The lower bound follows because a new real is added at every full UM step. Every family of at most omega_1 real names is captured at a proper stage. A later full UM step adds a dominating real and a Cohen real over that stage. It follows that b=cov(M)=add(M)=omega_2, using add(M)=min(b,cov(M)). The persistent full-prefix covers were proved directly above and do not depend on this cardinal identity.

For property 6, capture p and q in some B_alpha with alpha>=beta. Apply the stable letter which copies Q_alpha over B_beta. In the complete two-vertex subtree, its image of p is compatible with the root q exactly when their B_beta-projections are compatible. The compatibility survives in B_*. This also proves that a Boolean value fixed by every installed automorphism fixing B_beta belongs to B_beta. Indeed let b be such a value. If pi_(B_beta)(b) meets pi_(B_beta)(not b), property 6 supplies a base-fixing automorphism making b and not b compatible, contradicting invariance. Disjointness of these two projections implies that b equals its own B_beta-projection. In particular a statement about B_beta-name parameters in the canonically defined omega_1-Chang model has Boolean value in B_beta.

This is a partial construction theorem for the intended ambient ZFC model. It realizes regular limits, Knaster tails over every chronological parameter base, ordinal-sequence capture, full persistent category covers, coherent installed automorphisms, and weak homogeneity over every chronological prefix. It does not assert that every isomorphism between two already specified Cohen factors extends. The older good-quotient homogeneous-completion and repeated-copy notes contain related constructions with Hechler successors. The present argument specifies the full-UM version and the precise independent-copy property, including local names and moved parameter bases.

## The remaining Baire-property comparison

In the omega_1-Chang model of the final extension, fix an ordinal-sequence parameter captured by B_beta and a defining formula. For every name locally Cohen over that parameter model, project its positive decisions of the formula to the abstract Cohen algebra. Take the join U_+ of all such projections and define U_- from negative decisions. The standard covering argument gives the Baire property once

    U_+ meet U_-=0

has been proved. Full persistent covers make all reals which fail to be Cohen over the parameter model a meager exception.

Property 5 transports each decision to a real Cohen over an arbitrarily late chronological stage, with the same abstract Cohen projection. It transports the captured parameter identically. It does not compare a transported positive decision with a transported negative decision when their real names differ. To force the displayed disjointness, one still needs a common extension identifying those two names, an automorphism giving the specified identification, or an adequate semantic absoluteness theorem. A permutation of the independent-copy coordinates sends the same endpoint reader between copies, and does not identify two different readers inside a copy.

Thus the global construction reduces the missing homogeneity obligation to an exact statement. The two joins U_+ and U_- must be disjoint for every captured parameter and every Chang-model formula. The preceding forest example shows why the structural properties just proved do not establish that statement for arbitrary Knaster iterands. Establishing it for the UM construction, or proving that its arbitrary mixed endpoints have the needed quotient property, remains the task for the full repair.
