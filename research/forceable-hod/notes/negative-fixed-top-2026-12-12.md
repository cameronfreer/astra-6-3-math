# A terminal cut, bounded generics and finite reflection

12 December 2026. I checked the variant in which the preparation ends at a fixed cut \(d\), including that cut, and the last tree order uses just the basic restrictions of the full tree. There are three distinct questions.

* The controlled runs and the set quotients do work with a fixed last cut. This yields the full tower below \(d\) in an ambient set-forcing extension.
* A generic for the whole order through \(d\) need not restrict to a generic for the definable dense classes on bounded supports strictly below \(d\). There is a concrete obstruction. Rank reflection cannot simply be asserted at that boundary.
* When \(d\) is chosen as a countable-cofinality reflection point, one can choose a **particular cone** already meeting every dense reduction needed for a fixed finite fragment. This gives a route with an actual terminal cut and actual rank segments. It reuses the short bounded-rank forcing calculations and the greedy antichain reduction. I recommend the simpler bounded-name interpretation in the revised Section 10 if the only aim is to avoid a general class forcing theorem. The fixed-top argument is useful for establishing exactly where regularity of a cutoff matters.

Throughout, \(\kappa_i,\theta_i,S_i\), the tables, frames and programs have the meaning in the [draft](hod-ground-D2.tex). Assume \(L\) has no inaccessible.

## 1. Fixed-top set forcing

Take any cut \(d\) in \(L\). Force with \(S_d\) and work in \(K_d=L[G_d]\). In \(P^{n,+}_d\), \(n\le d\), use all coordinates in \([n,d]\), with all the public tests at \(n<i\le d\) for cuts \(i\). For \(j<d\) keep the usual certificates. At \(d\) a condition is a full tree restricted through some \(s\in{}^{<\kappa_d}2\), with no outgoing certificate. Thus \(P^{d,+}_d\) is the end-extension forcing on these strings. All orders are sets. They have literal projections by dropping earlier coordinates, with lifts through existing prefixes. The generic path at the top is Cohen over \(K_d\). It will lie above the final rank cutoff used below.

For a successor \(n<d\), in \(K_n\) run the residual set preparation \(S_d/G_n\) with a name for a \(P^{n,+}_d\)-rectangle. Use \(d\) as the top at every selected checkpoint. The type of a checkpoint needs a small modification. At the top keep a name for a **particular input \(s\)** of the current terminal height. It may be a designation, or a limit of the earlier selected inputs. The actual rectangle below \(d\) on \([n,d)\) is the corresponding terminal label there, and at \(d\) use the full tree restricted through \(s\).

At an intervening move expose the public witnesses for all the cuts through \(d\) by the bounded reading lemma. The whole-list selection is performed over \(S_d\) itself. The last requested tree at \(d\) is a basic restriction, possibly nontrivial. In the decomposition of Section 6 take a nonzero path \(y_d\) through it. In the pure rounds require that the next height pass the length of its restricting string as well as the split and the nonzero bit. Consequently the proposed designation extends this restricting string, and the rank-zero restriction through the designation is below the requested last tree. The public test at \(d\) supplies the required eventual comparison of the endpoint label with the request. All remaining pieces are the earlier pieces of the same finite decomposition.

If a former checkpoint exists, control the entire interval \((n,d]\) and restore from the preceding frame. The former actual top input is fixed along the chosen new endpoint path by inclusion of the requested last tree. Thus the new exceptional label at \(d\) has exactly the comparison used for an old cut in Section 6. The proof only needs the former input to have been decided by the former top tree. It need not have been designated. At any other input the ordinary restoration uses the preceding terminal label along that input. No operation for a newly exposed region is needed after the first move.

At a limit of length \(0<\xi<\kappa_n\) use the mixed lower bound at **all** cuts in \((n,d]\), including \(d\). At \(d\) append the ordinary intersection level, without a designation. Let \(s_*\) be the union of the selected top inputs, a name over the residual preparation for a string of length the supremum of their heights. The actual earlier rectangle is the intersection label at this input by direct substitution in (8). The top tree is the full tree restricted through \(s_*\). This is the desired checkpoint for the next move. The old top inputs may be names in \(K_n\). The intersection *program* at \(d\) acts on every input, so it need not contain these names. The actual top input is only a name used to describe the requested rectangle in the run.

This proves the joint lower bound for the fixed-top variant. Ordinary set forcing now gives the short-sequence conclusion for successor starts. At \(d\) it holds by the ordinary closure of end extension. At any intervening cut it follows by the closed step at that cut using agreement one index up. The strict successor quotients and their chain conditions, stationarity preservation at each coding station below \(d\), the intersections at cuts, and the recovery by the bounded arrays all proceed as in Sections 9–10. For a fixed cut below \(d\) the designation-height requirements are met by the same activation, and one activation makes the stems through all cuts up to \(d\) nonzero. In particular, no repeated choice of a fresh top is needed for these arguments.

An important distinction here is that the rank-zero choice at \(d\) does **not** furnish a new local minimality theorem at a terminal step. There is no index \(d+1\) in this construction. Only \(i<d\) is intended to occur as a ground index in the last rank segment.

## 2. Why arbitrary restriction to the bounded order fails

Suppose \(d\) is a limit of cuts. Take the bounded-support order \(P^{0,-}_d\) strictly below \(d\), with all the usual rules at cuts below \(d\). It has a dense open subclass

\[
 \{p:(\exists i<d\text{ a cut})\ \operatorname{stem}(p_i)(0)=1\}.
\]

Indeed above any old bounded support choose a new cut \(i\) and restrict the full tree there through \(1\), using the historical height-zero witness. In the full order, however, take a current preparation frame through \(d\) and its zero input at \(d\). Use its anchor as the earlier rectangle and the basic restriction through that zero input at the top. This is legal by alignment. It imposes the first bit zero at every earlier cut since all those heights are positive. No element of the dense subclass is compatible with this full condition. This rules out a naive claim that every full generic induces the desired bounded generic.

There is a useful positive replacement. Pad the bounded conditions by the full tree at the top. If \(F^+\) is a full generic, set \(F^-=\{p:\operatorname{pad}(p)\in F^+\}\). This is a filter. Given two members use a common full refinement and truncate it beyond both bounded supports, retaining the tree at the truncation coordinate \(m\) and replacing the next tree by the basic restriction through its stem. Take \(m\) a successor and leave tops from \(m+2\) onward. This still gives a legal rectangle, weaker than the full refinement and stronger than the two old conditions.

If \(D\) is a **set of bounded conditions with a common support bound** predense below \(p\) in \(P^{0,-}_d\), then its padding is predense below the padding of \(p\) in \(P^{0,+}_d\). Given a full \(q\) below the padded \(p\), truncate as just described at a successor \(m\) beyond all these supports. Get a common bounded refinement \(t\) of the truncation and a member of \(D\). Keep \(t\) strictly below \(m\), then use \(q_m\) restricted through \(\operatorname{stem}(t_m)\) and \(q\) above \(m\). The node is available since \(t_m\subseteq q_m\). This preserves the last incoming certificate, the old outgoing certificate at \(m\), and all public witnesses at larger cuts by bounded change. The result is below \(q\) and below the selected padded member. Thus if \(p\in F^-\), the filter meets \(D\).

For the preparation there is an identical transfer of **bounded** predense sets by the literal prefix projection. In both cases the common bound is essential. A set of conditions in the ambient universe can have supports cofinal in \(d\).

### Actual failure of Collection on some cones

There is a stronger warning. Even a very good reflection point \(d\) of cofinality \(\omega\) can have a cone in the full terminal preparation on which \(V_d\) fails an instance of Collection. This applies also after the tree forcing.

Choose \(d\) as in Section 3 below, reflecting in particular the fixed definitions of the orders, canonical names, enumerations and stationary families in \(L\). In \(L\) take \(A\) a strictly increasing cofinal \(\omega\)-sequence of cuts below \(d\), identified with its range. For each cut \(i<d\), let \(c_i^0,c_i^1\) be fixed constructible nice names for the two successor entries at \(i+1\) that set the diamond guess at \(\kappa_i\) respectively to \(\varnothing,\{0\}\). Use the shortest initial segment doing so. There is no shooting at \(i+1\). Choose these names by a fixed definition in \(L\). The two entries are forced incompatible over every prefix. In one condition of \(S_d\) use \(c_i^{1_A(i)}\) at all these positions, unrestricted entries at the other successors, and at all cuts the initial height-zero and height-one history with the anchor at both height-one inputs. This works on all tuples.

In the resulting rank segment the following test is uniform in \(i\). Choose the next cut \(b>i+1\), use the stationary pairs at \(b+2\) to read \(G_b\), and ask whether some element of it has precisely \(c_i^1\) in position \(i+1\). The test succeeds exactly when \(i\in A\), by membership of the prescribed projection and incompatibility of the two alternatives. All the constructible codes have rank below \(d\), and their fixed definitions are correct in \(L_d\) by reflection. One can relativize to the constructible sets in \(V_d\), as the construction through any specified stage below \(d\) has rank below \(d\). Stationarity at \(b+2\) is absolute between the full universe and this segment since all subsets of the station have low rank. It is preserved in the required sense by the terminal tower, as in Section 1. Thus \(A\) is a definable cofinal class of order type \(\omega\) in \(V_d\). The formula for its \(j\)-th ordinal, \(j<\omega\), witnesses failure of Collection there.

In particular even a full generic on the *preparation* does not suffice for unrestricted rank reflection. Using bounded names or deliberately building a cone with collection bounds is essential.

## 3. Reflection, old names and ordinary set forcing

Fix a finite target fragment, including the desired first-order statements of the main theorem. Work in \(L\) without an inaccessible. By reflection and closure take
\[
 d=\beth_d,\qquad \operatorname{cf}(d)=\omega,\qquad
 M=V_d^L=L_d
\]
reflecting a sufficiently large fixed finite fragment including all the ground formulas used below. One can require agreement for any fixed finite level of the Lévy hierarchy. Intersect the corresponding closed unbounded class with the fixed points and take the supremum of a strictly increasing countable sequence. For the equality with \(L_d\), each \(V_\alpha^L\), \(\alpha<d\), has size less than \(d\). Use condensation at larger regular cardinals still below \(d\). Also \(\theta_d=d\) and \(\kappa_d=d^+\). In the following argument never assume that an arbitrary set of size \(<d\) in the ambient universe has bounded rank in \(d\).

The order
\[
               S^-=\bigcup_{t<d}S_t
\]
with increasing-support extension is a set in the ambient \(L\) and is the indicated definable class over \(M\). The projected filters of an \(S_d\)-generic give a filter \(G^-\) on \(S^-\). Define
\[
               K^-=\bigcup_{t<d}M[G_t].
\]
The translation of bounded names to a common support in Section 5 shows that this is exactly the collection of values of \(S^-\)-names in \(M\). This assertion also works with an auxiliary ambient generic for the set \(S^-\) in place of the projected \(G^-\). Every name in \(M\) has a common support bound for all its subnames. This follows by Collection in \(M\), or directly by ranks of the codes.

For a full \(S_d\)-generic one has
\[
                        K^-=V_d^{K_d}.
\]
Indeed \(S_d\) preserves GCH and cardinals, so every set of rank below \(d\) in \(K_d\) has a pointed ordinal-relation code of size below \(d\). Choose \(t<d\) with \(\kappa_t\) sufficiently large. Agreement gives the code in \(L[G_t]\), and the collapse there gives the same set. For the small order \(S_t\), \(V_d^{L[G_t]}=M[G_t]\) holds by the hierarchy of names. For a fixed \(\alpha<d\) all names needed for rank \(\alpha\) may be taken from the hierarchy obtained by starting with empty names and taking subsets of pairs of earlier names and conditions for \(\alpha+1\) steps. Its rank is bounded by the rank of \(S_t\) plus a fixed finite multiple of \(\alpha+1\) and a finite margin, still below \(d\). In particular \(K^-\) is transitive of height \(d\). The desired instances of Collection in it still need proof, in view of Section 2.

Here is precisely the forcing convention for the argument. For a transitive set \(N\) of sufficient finite strength and \(R\) a definable order over it, the order \(R^N\) is a set externally. In the ambient forcing language use the single name
\[
  \widehat N_R=\{(\sigma,1):\sigma\in N\text{ is an }R\text{-name}\}.
\]
Use similar names for the predicates needed, such as the filter and the old model. For the orders here, the internal first-order definition for each fixed formula agrees with the ordinary ambient forcing relation for that formula relativized to \(\widehat N_R\). For the preparation the atomic clauses are verified by the bounded projection. For rectangles use the set recursion on prefix codes in Section 8. Equivalence of these atomic clauses with the external ones follows by induction on the ranks of the two names, since both use precisely the conditions in \(R^N\). The witness-density clause for a quantifier over \(\widehat N_R\) ranges over the old \(N\)-names. This gives equivalence for the fixed formulas by finite induction. No uniform truth predicate over \(N\) is required.

Two consequences will be used separately.

1. In an auxiliary genuine ambient \(S^-\)-extension the interpreted model of \(M\)-names satisfies the needed finite prepared theory. Section 5 supplies set reductions and bounded agreement. The residual preparation over \(M[G_k]\) has the same bounded-name interpretation by the bounded projection and ordinary set forcing for \(S_k\). It follows that the bounded-support simultaneous extension and the stopping lemma of Sections 6–8 apply there. All runs feeding that lemma are recursions in the indicated \(M[G_k]\), so their supports are bounded below \(d\). The ambient generic need not preserve \(d\) as a cardinal. One only uses statements in the interpreted models.
2. For a filter which may fail to be ambient generic, the same truth induction works for a prescribed finite list of formulas if it meets their definable decision and witness classes with **every tuple of set parameters**, and the classes needed by the atomic induction. The atomic templates are a finite list uniform in the names. For membership take witnesses to the displayed density clause of Section 8, and for inclusion take decisions and the possible counterexample pair and refinement. For the formula induction include the existential witness cases and the decisions for negation, closing the finite list under subformulas. A requirement dense below \(q\) is turned into a global dense set by adjoining all conditions incompatible with \(q\). If the hypothesis making it dense fails, take the whole forcing instead.

For Separation and Collection include the **uniform families** in the preservation proof of Section 8, over all element names in a given set name and the fixed defining formulas. When a single set of predense reductions for each family is met, the same positive-decision and witness-name construction gives the desired axiom instance. Witness names from a set of decisions may be collected by the old model's fixed instances of Collection, or included in the reduction itself. These requirements are finite in their definitions, with unrestricted set parameters. For example the inclusion of arbitrary tuples of names does not involve varying the defining formula.

## 4. A cone with the required reductions

Use the following notation. Over \(K^-\) let \(P^{i,-}\) be the usual bounded order for indices in \([i,d)\), using its definition over \(K^-\) without the parameter \(d\). For the auxiliary ambient \(S^-\)-generic and for the eventual full preparation, the tables and order tests on every bounded interval have the same interpretation from the corresponding bounded preparation filters. In the full preparation every list of trees on such an interval that belongs to \(K_d\) belongs to \(K^-\), by the rank assertion of Section 3.

### The requirements

Choose the finite list of formulas backwards from the desired fragments in all the final projected interpretations. Include Separation and Collection with the old model and filter predicates for the uniform interpretation of the projected models. For \(P^{i,-}\) take the decision, witness and axiom families of Section 3 with the index \(i\) as a variable. This produces finitely many templates. For \(S^-\) take the families for the necessary prepared theory and the fixed formulas asserting the reductions for the \(P^{i,-}\)-families, including the assertions that specified selected rectangles are legal and descend as required. Also include the ordinary finite instances of recursion and Collection in the prepared theory used in Section 5 below.

There is no need to take a truth predicate for these varying lists. In each direction the list of formulas is fixed first and all parameters are allowed. For \(\gamma<d\), group the \(S^-\)-families whose parameters are in \(V_\gamma^M\). For the \(P^{i,-}\)-families group all \(i<\gamma\), with parameters given by values of \(S^-\)-names in \(V_\gamma^M\). In the auxiliary prepared model this last parameter set is a set, since one name in \(M\) can list the values of those names. Allow tuples and the extra element indices in each family. Omit malformed indices or use the whole order for them. These groupings only use arbitrarily large set parameters in fixed formulas. On the rectangle side pull each dense class back along the projection from \(P^{0,-}\) to \(P^{i,-}\). The inverse image is dense by the literal lifting property. Reductions in \(P^{0,-}\) project to reductions below the projected condition, again by lifting.

Here are the two reduction moves available below a bounded preparation condition \(s\).

* By the preparation reduction of Section 5 of the draft, computed over \(M\), improve \(s\) so that each of the grouped \(S^-\)-classes has a reduction in a single \(M\)-list predense below the improvement. Its supports are jointly bounded below \(d\). The reductions themselves are in \(M\).
* Suppose \(s\) forces in the bounded-name interpretation a specified \(P^{0,-}\)-rectangle \(p\) with full tree at zero. For the second grouping improve \(s\) to force a stronger \(p'\) with **the same tree at zero**, and a list of reductions in \(P^{0,-}\) predense below \(p'\). To see this, in the auxiliary ambient \(S^-\)-extension choose a successor \(m>0\) with \(\kappa_m\) larger than the size of the grouping. Apply the stopping lemma of Section 8 to the pulled-back dense classes below \(p\), intersecting each class with this cone. It leaves the prefix through \(m-1\) unchanged. This argument applies below every \(s\) forcing the hypothesis. Ordinary set forcing for the auxiliary \(S^-\), with quantifiers relativized to the name \(\widehat M_{S^-}\), yields a genuine stronger preparation and *particular names in \(M\)* for \(p'\) and the list. Indeed density of witnesses to an existential over that name is exactly density of choices of one of its displayed members. One does not need a class choice principle. The reductions themselves will be in \(K^-\) when the forced assertion holds there.

Only the stopping lemma for the **bounded-support** order is invoked here. The proof of that lemma uses no forcing theorem for the rectangle order. Its auxiliary hypotheses are statements about the prepared model, the residual preparation and fixed formulas. For instance the negated existence test on attachable prefixes in that proof is one such formula. Thus one may first fix this finite collection of additional preparation requirements and then choose the reflected \(M\).

### Countably many moves

In the ambient \(L\) fix increasing \(\gamma_j\) cofinal in \(d\), \(j<\omega\). Start with a trivial rectangle and preparation. At the beginning of each later stage there is a selected bounded preparation \(s_j\), with a selected top \(b_j<d\), and a name for its actual rectangle on \([1,d)\), padded by the full tree at zero. It is the top-label construction of Section 6 with tops above \(b_j\).

Make the two reduction moves for \(\gamma_j\), keeping the recorded names and lists. Apply simultaneous extension to the resulting request \(p'\) restricted to \([1,d)\), using the old selected \(s_j\) if there is one. Use a new top \(b_{j+1}\) larger than \(\gamma_j\), all previous preparation supports, and the exposed request bound. This gives \(s_{j+1}\) and the next selected rectangle, padded by the full tree at zero again. It is below \(p'\) since the tree at zero was unchanged. The selected actual rectangle is forced below its predecessor. Restoration from the old checkpoint on \([1,i)\) is required at every cut through the old top. Intermediate enlargements during the reductions can be arbitrary.

For this application use **lower preparation index \(k=0\), tree start \(n=1\)**. Here are the changes to the proof in Sections 5–7.

* The base preparation is trivial. The whole-list reading uses a bounded name and simultaneous reading with \(\ell=0\), followed by pure restoration starting at \(1\). No cut is lost between \(0\) and \(1\). In particular this reading need not freeze the diamond entry at \(1\).
* The internal countable pure rounds use the mixed lower bound with \(n=k+1=1\), a permitted case. The successor at \(1\) is countably closed and so are all the higher successor entries. No projection losses occur since the forcing at zero is trivial. The mixed lower entries are literal extensions. The implementation of the locally read data needs no mixtures over a nontrivial base.
* The initial exposure, finite decomposition, intersection of splitting nodes, activation tests and restoration on the remaining inputs use only the tree start \(1\). The labels are filled by the anchor below it. Thus the simultaneous extension has exactly the claimed conclusions. Each individual extension, including its internal countable pure rounds, is carried out **over \(M\)** by the fixed definitions and recursion, so its final support is still bounded below \(d\).

The outer countable sequence of such stages is taken in \(L\), not in \(M\). Its prepared supports and chosen tops are both cofinal in \(d\). This is where the countable cofinality of the reflection point is used.

### Joining at the terminal cut

Take the mixed lower bound at all earlier coordinates, with \(k=0,n=1\). At a cut \(i<d\) start the intersections at the first selected checkpoint controlling \(i\). The earlier unregulated appearances are already in the histories. This gives the prefix of an \(S_d\)-condition below every chosen \(s_j\) on its support. The reason this is a literal comparison is once again the triviality of \(S_0\).

At \(d\) initialize height zero with the full rectangle and height one with the anchor on \(0\). On \(1\) propose the intersection of all the selected actual rectangles from the times their coordinates were reached, with top tree at zero. Supply the list of \(b_j\)'s and the chosen restrictions through \(b_j\) to the program. Each is constructible of hereditary size below \(d\), and the entire countable list has hereditary size at most \(d=\theta_d\). Each selected top input was a designation. Thus its selected rectangle through that top is recovered using only the specified lower outputs. There is no need to supply a cofinal list in a program at a smaller cut. Test legality and alignment and use the anchor as default if these fail. This is a permissible initial program at \(d\), giving a genuine \(s_*\in S_d\). The construction of \(s_*\) at this point does not assume that the actual proposed label passes the tests.

In **any** \(S_d\)-generic through \(s_*\), its bounded filter meets all the required \(S^-\)-families. Every recorded list in \(M\) has bounded support, and the bounded-predensity transfer of Section 2 applies below the respective improvement in the filter. Every parameter tuple is covered at some stage. Consequently the truth induction of Section 3 applies to the fixed formulas, and \(K^-=V_d^{K_d}\) satisfies the required prepared fragment. All recorded assertions about the rectangle reductions and descent hold there. The actual proposed label at \(d\) therefore passes its tests by the same intersection identities as in Section 7 of the draft. In detail, at each earlier cut from the first controlling time on, the actual prefix is its last label on the active interval. Intersecting these continuing labels gives the new last label along the union of the decided inputs. At a coordinate first encountered as a selected top the initial outgoing certificate is empty. At all later times the certificates are compatible along the next descending stem. These facts give exactly the required internal alignment and certification. All the bounded computations agree on the tuple below \(d\), and the list of earlier programs is available to the terminal evaluator.

Let \(R_*\) be this label on \([0,d)\) and the full tree restricted through \(1\) at \(d\). It is a legal full rectangle, below the paddings of all the recorded stronger \(p'\). For any full tree generic \(F^+\) through \(R_*\), the bounded filter meets all the required pulled-back classes. Indeed in \(K^-\) each list is a set, bounded in support by its rank or by Collection there. Its asserted predensity concerns precisely the bounded order, which consists of the same bounded rectangles in \(K^-\) and \(K_d\). Section 2 transfers it to the full order below \(R_*\). Hence the bounded filters \(F_i^-\) at all starts \(i<d\) meet the chosen decision, witness and axiom families. Padding a projected bounded condition by tops gives the same membership test whether one first restricts the filter to bounded supports or first projects to \(i\). Thus all the desired finite fragments hold in the interpretations
\[
       U_i^-=\{\tau^{F_i^-}:\tau\in K^-
                         \text{ is a }P^{i,-}\text{-name}\}.
\]
For the moment this includes the specified Separation and Collection instances, with the predicates. Power Set follows also from the rank calculation below.

## 5. Recovering whole rank segments without regularity

Let \(U_i^+=K_d[F_i^+]\) be the full ambient extension at \(i<d\). On the cone just constructed one has
\[
                            U_i^-=V_d^{U_i^+}.
\]
The left-to-right inclusion is immediate from ranks of names. For the other direction one can avoid any use of the cofinality of \(d\), any estimate on the new beth function, and even any prior use of Collection in \(U_i^-\). The following argument may also be useful for analogous rank calculations in other forcing constructions.

First fix an ordinal \(\mu<d\) and a successor \(m>i\) below \(d\) with \(\mu<\kappa_m\). Every \(Y\subseteq\mu\) in \(U_i^+\) has a positive decision record \(E\) over the quotient on \([i,m)\), as in Section 9. Indeed in \(U_m^+\) use deciding antichains for the \(\mu\) bits of a name. The successor chain condition gives a total of fewer than \(\kappa_m\) entries. The prefix alphabet is old, and the short-sequence assertion at \(m\) brings this list back to \(K_d\). The pairs \((\nu,a)\in E\) have \(\nu<\mu\) and \(a\) in one fixed alphabet of rank below \(d\). Hence \(E\) has rank below \(d\) and belongs to \(K^-\).

Let \(B_{i,m}\) consist of all bounded legal conditions on \([i,d)\) supported through \(m\). This is a set in \(K^-\). We have the test
\[
 \nu\in Y\quad\Longleftrightarrow\quad
 \exists a\,\exists p\in B_{i,m}\cap F_i^-\
      ((\nu,a)\in E\ \land\ p\upharpoonright [i,m)\le a).
\]
In the forward direction take a full filter member whose prefix witnesses membership of \(a\) in the quotient filter. Keep its trees strictly below \(m\), replace its tree at \(m\) by the full tree restricted through its stem, and leave tops thereafter. This weaker rectangle still belongs to the full filter and is padded from \(B_{i,m}\). The incoming certificate remains valid and the new outgoing certificate is empty. The reverse direction is immediate from the prefix filter. This truncation is weaker than the one for testing predensity in Section 2. Here no extension of the old prefix has to be grafted back.

Now in \(K^-\) recursively choose ordinals \(r_\alpha\) for \(\alpha<d\), in the sense that each required initial segment is given by set recursion there. At step \(\alpha\) put \(r=\sup_{\beta<\alpha}r_\beta\), with empty supremum zero. Set
\[
          T=\{\tau\in V_r^{K^-}:\tau\text{ is a }P^{i,-}\text{-name}\}.
\]
Choose a bijection \(\langle\tau_\nu:\nu<\mu\rangle\) onto \(T\), with \(\mu=|T|^{K^-}\), and the least successor \(m>i\) with \(\mu<\kappa_m\). To define the ordinal bound only the cardinal and the least \(m\) are needed. Put
\[
             r_\alpha=\max(r,\operatorname{rank}(B_{i,m}))+10.
\]
This bounds strictly the rank of every subset of \(T\times B_{i,m}\). All the \(r_\alpha\) are below \(d\) because the recursion is in the prepared fragment of \(K^-\). The fixed instances of rank existence, recursion and Collection for this displayed definition were included at the outset. Merely taking external suprema of an arbitrary sequence of bounds would be invalid.

By induction every \(z\in U_i^+\) of rank \(\alpha<d\) has a bounded-order name of rank \(<r_\alpha\) in \(K^-\). Suppose this holds at earlier ranks. Each element of \(z\) is a value of some member of \(T\). In \(U_i^+\) form
\[
                   Y=\{\nu<\mu:\tau_\nu^{F_i^-}\in z\}.
\]
This is ordinary set evaluation in the ambient extension, where \(F_i^-\) is a set. Take its record \(E\in K^-\) and use the following name in \(K^-\).
\[
       \{(\tau_\nu,p):\nu<\mu,\ p\in B_{i,m},\
               \exists a\ ((\nu,a)\in E\ \land\
                         p\upharpoonright [i,m)\le a)\}.
\]
It has the desired rank and evaluates to exactly \(z\) by the preceding test. This includes the empty base case. The equality of rank segments follows. Since \(d\) is a limit ordinal these segments have Power Set.

## 6. What this gives

The complete bounded quotients and the required isomorphisms on local cones have rank below \(d\). The usual small-quotient hierarchy of names, as in Section 3 for \(S_t\), realizes the ground presentations on the rank segments. The local dense-cone argument for HOD is applied inside these segments. Exact intersection at every cut \(m<d\) transfers by restricting the ambient identity to rank \(<d\). For the intersection over all \(i<d\), take \(i\) with \(\kappa_i\) above the relevant ordinal and use the short-sequence conclusion. Rank induction works using \(K^-\) as in the draft. Stationary tests and bounded recovery are all at ranks below \(d\). In particular a local decoder with \(Y\subseteq\xi<d\) can use the bounded list of representatives for the membership values of \(Y\). Such a list from the old models has bounded rank because its indices lie below one fixed local successor cardinal and its entries are ordinals below \(\xi\).

For uniform interpretation of the projected models and for collecting ground parameters use \(U_i^-\) and the expanded instances of Collection just established, as in the definable-class argument of the draft. One must not collect an arbitrary list in \(U_0^+\) and then invoke the length of that list to put it in the rank segment. With this proviso the fixed-fragment classification and forcing argument of the draft applies to \(V_d^{U_0^+}\). For each fixed finite fragment this uses only ambient set forcing, first on the selected cone of \(S_d\) and then below \(R_*\). The auxiliary tests involving \(S^-\) were also ordinary set-forcing calculations on a transitive set. The fixed finite reflection argument therefore has the same consistency bound as the bounded-name version.

The benefit is a literal rank-segment realization for each fragment and a proof that one terminal cut suffices for the runs. The cost is substantial. The cone construction still needs the bounded-order reduction and the fixed-formula calculation over the reflected model. If the goal is only the relative consistency assertion, one can stop earlier with ordinary ambient generics for \(S^-\) and the bounded \(P^{0,-}\) over the interpreted model. That is the shorter argument of the revised Section 10. The cofinal diamond coding of Section 2 shows why simply using the whole terminal order instead would lose an essential part of the proof.
