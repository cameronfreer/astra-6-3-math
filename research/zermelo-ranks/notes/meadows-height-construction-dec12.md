# Bi-interpretation at the first two possible heights

Research note, 12 December 2026. This develops the shorter-height argument of [the earlier note](meadows-z-ranks-determinacy.md) for the [transitive-model manuscript](output/pdf/zermelo-ranks/zermelo-ranks.tex). The two height constructions below use the same formulas for all presentations and returns. I give details of the bounded ground computations since unrestricted Boolean name hierarchies would exceed the available bounds. This is a proposed mathematical proof for independent review.

## 1. Statements and conventions

Write \(\mathsf{ZR}\) for Zermelo set theory with full Separation, Foundation and the assertion that every set belongs to a \(V_\alpha\) for which the entire hierarchy through \(\alpha\) exists. Omit Choice. For \(e=1,2\) write \(H_e\) for exhaustion by the levels \(V_{\omega e+n}\), \(n\in\omega\), with all these levels and their initial hierarchies present. In particular \(H_1\) is the intended \(V=V_{\omega+\omega}\). The subscript of this last expression names the height externally. The assertion makes no demand for a set equal to the whole universe.

**Results.**

1. There are countable transitive parameter-free bi-interpretable models of \(\mathsf{ZR}+H_2\) with opposite answers to one sentence \(\Phi\). Height \(\omega\cdot3\) is minimal for a transitive example, even if only the shorter model's height is prescribed.
2. There are countable parameter-free bi-interpretable models of \(\mathsf{ZR}+H_1\) with opposite answers to that same sentence. Both have nonstandard integers.
3. In each case one gets two distinct recursively axiomatizable bi-interpretable extensions of the indicated base in the pure language of membership.

Sections 12–15 give a second version with elementary equivalence, nonisomorphism, depth bounds and failure of every internal finite Kinna–Wagner bound. Sections 16–17 check the variant with countably many models and sharpen both estimates for the least quantifier depth to \(n+O(1)\). The sparse schedule in 16.1 is necessary for the stated depth argument at transitive height.

In the metatheory use \(\mathsf{ZFC}\). First construct set structures by forcing over \(L\). To get (2) the structures in the forcing extensions will satisfy specified fragments of Separation. The actual first-order definitions of their bi-interpretations are fixed as the fragments vary. The only use of compactness is for the conclusion with \(H_1\).

A parameter \(N\) in the external construction is either \(0\) or an integer at least \(3\). Set
\[
 (e,H(m),J(n))=
 \begin{cases}
 (2,m,n)& N=0,\\
 (1,N,N)& N\ge3 .
 \end{cases}
\]
Here \(m,n\) run over the positive integers. In both cases ordinary trees have heights \(H(m)\), and auxiliary trees have \(J(n)\) levels of padding above copies of the corresponding ordinary tree. In the second case the infinitely many \(m\)'s distinguish roots, and the \(n\)'s distinguish replicas of a fixed shape.

Put
\[
 \Delta=\omega(e+1),\qquad
 \Lambda=\beth_{\omega e}^{\,L},\qquad
 D_\xi=V_{\omega+\xi}^{\,L}\quad(\xi<\omega e).
\]
Then \(|D_\xi|^L=\beth_\xi^L\). Give \(D_\xi\) the order transported by the constructibly first bijection \(b_\xi:\beth_\xi^L\longrightarrow D_\xi\). A binary function or subset on that cardinal will be stored on \(D_\xi\), using the same correspondence for its initial segments. The forcing is still performed on actual ordinals in \(L\). For \(e=1\) all domain ranks are \(\omega+j\) for finite \(j\). For \(e=2\) the later ones are \(\omega\cdot2+j\). All ordinal arithmetic in these height calculations is order arithmetic.

There is a useful distinction between a **set to be manipulated in the final universe**, such as a raw function or a label tuple, and a **ground computation**, such as a Boolean completion, a forcing name or an action on names. The former will have actual rank below \(\Delta\). A ground computation needs only hereditary cardinality below \(\Lambda\) in \(L\). It will be used by a canonical low-rank diagram. The ground record for one fixed stage has a common bound on the ranks of all its diagrams. No single such bound is required for all stages.

## 2. Ground computations with small hereditary size

### 2.1. A relative constructibility bound

Suppose \(x\subseteq\eta\), \(\eta<\chi\) and \(\chi\) is an infinite cardinal in \(L[x]\). Write \(\rho=(\chi^+)^{L[x]}\). We use the equality
\[
       H_\rho^{L[x]}=L_\rho[x].
\]
For the forward inclusion, inside \(L[x]\) take a large limit level \(L_\zeta[x]\) containing the desired object. Expand it by the hierarchy map at all smaller levels and the predicate for \(x\). Take an elementary substructure of size at most \(\chi\) containing the transitive closure of the object pointwise, \(x\), and each ordinal at most \(\eta\). Its collapse fixes the object and the predicate. For an ordinal \(\beta\) in the hull the image of the hull's part of \(L_\beta[x]\) is \(L_{\bar\beta}[x]\), by induction. At a successor each defining formula and parameters can be taken in the hull by elementarity. The hull's trace on the old level is elementary in that level, by relativization. Definitions over the collapsed level therefore correspond in both directions. Limits use the hierarchy map. The collapsed height has size at most \(\chi\), hence is below \(\rho\). The reverse inclusion follows from the elementary bounds on the cardinality of a constructible level. The same proof with empty predicate gives \(H_\Lambda^L=L_\Lambda\), taking a hull of size below \(\Lambda\) for each one object. No regularity of \(\Lambda\) is used.

These equalities yield a practical absoluteness principle. For \(a\in H_\Lambda^L\) every ground subset of \(a\) is present there, as is the ground power set of \(a\), since \(\Lambda\) is strong limit in \(L\). The same holds for finite products, relations, functions and finite iterations of these operations. A longer table requires a separate size bound. In particular one cannot simply assume that Replacement holds in \(L_\Lambda\).

### 2.2. Boolean names for \(L_\rho[x]\)

Let \(P\in L\) have a dense presentation of size \(\mu\), where \(\mu<\nu\), \(\eta<\nu\), \(\nu\) is a regular successor and \(\chi=\nu^+\). We will have \(|\operatorname{TC}(P)|^L<\Lambda\), \(\rho=(\chi^+)^L<\Lambda\), and \(2^\mu<\nu\). The forcing preserves the cardinals and regularity at and above \(\nu\). The same cardinals are preserved in \(L[x]\) for any \(x\subseteq\eta\) of a \(P\)-extension, by sandwiching between \(L\) and the extension. In particular the height \(\rho\) in 2.1 is this ground \(\rho\).

For each nice \(P\)-name \(\dot x\) for a subset of \(\eta\), there is an economical ground table for the structure \(L_\rho[\dot x]\). The index set consists of finite terms
\[
                 (\beta,\varphi,t_1,\ldots,t_l)
                      \qquad (\beta<\rho)
\]
where the immediate subterms have smaller ordinal labels than \(\beta\), and \(\varphi\) defines a subset of \(L_\beta[\dot x]\) in the language with the predicate for \(\dot x\). The terms with outer label \(<\beta\) name all elements of \(L_\beta[\dot x]\). At the first step include definitions with no parameters. Repetitions of values are permitted. There are at most \(\rho\) terms. Indeed each is a finite tree over an alphabet of size \(\rho\). Induction gives completeness at successors by the definition of the relative constructible hierarchy and at limits by union.

Here are explicit Boolean instructions. Use the completion \(B\) of \(P\). At \(\beta\), give a term the name whose possible members are the preceding term names, with coefficients equal to the truth values of its defining formula on those names. Compute atomic values by the ordinary membership and equality recursions on names already built, using membership in \(\dot x\) for the predicate. The quantifiers range over the preceding term set, so existential truth is the join in \(B\) of the corresponding values. This is correct in every generic, by the forcing theorem for set-sized joins. At each successor the name just obtained has the intended value. At the end the same instructions give the satisfaction tables for this one set structure for all first-order formula codes. One can also include the actual name for that structure's domain, using all terms with coefficient one.

The union of all the name graphs for a fixed input has hereditary size at most \(\rho+|\operatorname{TC}(B)|\) in cardinal arithmetic. Sharing the preceding term names is essential in this count. All the atomic and satisfaction tables have that same bound, since they use at most finitely many term arguments per entry, natural numbers for formulas and one Boolean value per entry. The construction is a recursion on a prescribed set of terms and formula codes. A verification of its whole graph is one first-order condition. If there are fewer than \(\nu\) nice names for inputs, even the combined table for all these names has hereditary size below \(\Lambda\). All this can be checked in \(H_\Lambda^L\) by 2.1. In particular it never forms the ordinary full hierarchy of \(P\)-names through the ordinal \(\rho\).

For use with parameters one can represent any specified ground constant of hereditary size at most \(\chi\) by its check name and compare it to the terms using the same Boolean recursion. Every such constant belonging to \(L_\rho[x]\) has a term equal to it in the given generic. For a predicate evaluated at a given constant one may take the join over matching terms. The instructions for constructing one level of a tree below \(\chi\), the preceding partial tree, its enumerations and all earlier instructions at that stage will have hereditary size at most \(\chi\) in the appropriate \(L[x]\). For these the bound of 2.1 applies. This explains how the ground forcing tests about individual relative hierarchies will be made absolute.

## 3. The marker trees and the common initial choice of \(N\)

This section records the tree argument with the extra bounds needed in Section 2. Use GCH and diamond on the stationary cofinality-\(\nu\) subset of \(\chi=\nu^+\) in \(L\). For this instance diamond follows from the usual least-counterexample argument. At each such \(\delta\), when possible take the constructibly least pair consisting of a subset of \(\delta\) and a club witnessing failure of guessing by the earlier sequence on that club. Use its first component. A least failure at \(\chi\) collapses, in an elementary hull with intersection \(\delta\) of cofinality \(\nu\) with \(\chi\), to the least failure at \(\delta\). The possible intersections include a club by closure under Skolem functions, taking hulls of initial segments containing \(\nu\). The initial-segment collapse of \(L\) follows as in 2.1. All earlier candidates in the constructible order are present and the test on them is absolute. The original club contains \(\delta\), contrary to its choice. Verification of the resulting diamond sequence uses only subsets of \(\chi\), so is also absolute to \(H_\Lambda^L\).

Let \(P,\mu,\eta,\nu,\chi,\rho\) be as in 2.2 with fewer than \(\nu\) nice names for subsets of \(\eta\). There is one ground list of instructions assigning to each \(x\subseteq\eta\) of a \(P\)-extension a normal binary splitting tree \(T_x\in L[x]\) of height \(\chi\). Any finite synchronized product on distinct inputs is \(\chi\)-Suslin in that extension. At a common level two nodes differ on a set of size less than \(\nu\) in \(L[x]\), and the level is closed under all these changes from \(L[x]\). The instructions use just one input at a time. They do not depend on which inputs will be marked.

Here are details. In the full \(P\)-extension and in each such \(L[x]\) one has \(\nu^{<\nu}=\nu\). In the extension, bound the range of a map of length below \(\nu\) into \(\nu\) by regularity. Names for each bounded range are coded by subsets of a ground set of size below \(\nu\), so GCH in \(L\) gives the bound. In \(L[x]\) a larger cardinality would give a map injecting \(\chi\) into those functions also in the full extension. The cofinality-\(\nu\) levels below \(\chi\) are unchanged.

At successors take both immediate successors. At limit levels of smaller cofinality take all branches of the preceding tree belonging to \(L[x]\). At levels \(\delta\) of cofinality \(\nu\) take one prescribed branch and all modifications of it on fewer than \(\nu\) positions in \(L[x]\). Inductively the levels have size at most \(\nu\). At smaller limits use a cofinal sequence of length below \(\nu\) for this bound and for coherence. At special limits use the definition by modifications. Every earlier node extends to every later level, by following a cofinal sequence with unions at intermediate limits, and at a special level by changing a less-than-\(\nu\) initial disagreement set. Nodes on every nonempty level can be enumerated with repetitions by \(\nu\), using the canonical relative constructible order to choose a surjection. All relevant sets, including the enumerations and sequences of choices, have hereditary size at most \(\chi\) in \(L[x]\).

At a special \(\delta\) read the diamond guess as a condition \(p\), a finite list of nice input names forced distinct by \(p\), and an antichain name forced by \(p\) to be maximal in the synchronized product below \(\delta\). Code nodes by levels and indices in the enumerations just given, and antichain membership by its forcing conditions at these codes. Use a default canonical construction if the guess is unsuitable. For a suitable guess build a branch rule by \(\nu\) many steps in the ground universe with common heights cofinal in \(\delta\), taking unions at limits along that construction. Schedule every \(q\le p\) with a list of names for allowed modifications of the final branches of the named trees. There are at most \(\nu\) possibilities up to equivalence. A name forced to be a small subset of \(\delta\) can be covered below the condition by a ground set of size less than \(\nu\), by choosing a name for an enumeration, using smallness of the forcing to bound its length, and taking the union of possible values. Use nice names inside these covers and \(\nu^{<\nu}=\nu\).

At a scheduled step extend the current candidate heights above the covers. Flip the prescribed bits of the named candidates, extend the tuple to meet the antichain and undo the flips. Strengthen \(q\) to decide the resulting common height and ordinal node codes and to separate the finitely many distinct inputs by disjoint cylinders using finite bit tests. The ground instruction for that step, on each such cylinder, takes the decided index in the individual relative enumeration if it yields a valid extension, and otherwise uses a canonical extension to the same height. It uses a canonical extension outside the cylinders. The instruction works at all inputs and achieves the intended outcome below the chosen strengthening. Scheduling all modifications gives density below \(p\) of the assertion that every tuple on the new level extends a member of the guessed antichain. A maximal antichain in a completed product is bounded this way. Its restriction to levels below \(\delta\) is forced maximal there on a ground club of \(\delta\)'s, obtained by closing under bounds on heights of compatible witnesses for each tuple code. There are at most \(\nu\) codes per level, and \(P\) has size below \(\nu\). Also close under the coding of the guesses, including the tags of the input names. Diamond gives the desired stage. Splitting rules out a cofinal branch by the antichain of siblings along it.

The final instruction list contains common heights, ordinal node indices, finite cylinder tests and the fixed extension and union rules. Its hereditary size is at most \(\chi\). The *verification* of the choices can be larger. Evaluate queries about each input via 2.2 at height \(\rho\), using the preceding list of instructions. For guessed antichains, use names for subsets of the set of synchronized level and node codes below \(\delta\), with the order comparisons given by those Boolean tables. To find an extension below a stronger condition one searches over the same codes. For a modification name use a name for a subset of \(\delta\) on the indicated ground cover and require equality to an allowed small set in the relative term table. All witnesses or counterexamples to the prescribed choices thus use sets bounded by the indicated term tables, the level indices, \(P\), and subsets of their finite products. Using all canonical names for subsets of these code sets instead of just the suitable ones also gives a bound. At every stage the underlying universes of these searches can be fixed in advance. They consist of tables on finite products of the same sets of terms, input names, ordinals below \(\rho\), formulas, and Boolean values. Earlier construction certificates do not have to be inserted as new objects into the alphabets. Each subsequent step queries the earlier instruction list. Thus the history of the verification through \(\chi\) has hereditary size below \(\Lambda\), by the strong limit bound and a fixed finite number of power operations on a set of size below \(\Lambda\). This proves the needed absoluteness of the prescribed least choices. It avoids any use of a forcing relation for an unbounded theory of the universe in \(H_\Lambda^L\).

### 3.1. Marking a list of inputs

In the \(P\)-extension let \(A\) be a set of at most \(\nu\) distinct inputs. Force with the finite-support product of the \(T_x\) for \(x\in A\), ordered by extension.

* Every finite subproduct is \(<\chi\)-distributive. Use its synchronized dense tree and go above the heights of all the members of fewer than \(\chi\) maximal antichains. The whole product is \(\chi\)-cc by the bound on the number of finite supports. This remains true adjoining any one unused input tree. Hence a tree at a previously available input outside \(A\) cannot acquire a branch, since it remains \(\chi\)-cc and is splitting.
* At a used input the new branches are exactly the generic branch and the translates by members of \(([\chi]^{<\nu})^{L[x]}\). Coherence bounds the **order type** of the disagreements below each height by an ordinal less than \(\nu\). If the disagreements were unbounded their first \(\nu\) members would be bounded by regularity of \(\chi\), impossible. The two nodes at a level beyond the differences put the entire difference in \(L[x]\).
* A name for a subset of an old set of size below \(\chi\), fixed by independent flips off finitely many marker slots, has old value. Conditions compatible on those slots can be made compatible elsewhere by flipping the differences of the overlapping nodes. Thus opposite membership decisions project to incompatible conditions on the designated finite subproduct, whose distributivity gives the claim. For a local assertion protect also the finitely many slots of the condition.

### 3.2. A common initial raw forcing and a numerical flag

At every stage use only the raw forcings \(\operatorname{Fn}_{<\mu}^L(\mu,2)\), with full products on the indicated coordinates. There is no separate forcing on the ordinary leaves. In particular take
\[
 \mu_0=\aleph_2^L,\quad P_0^-=
        \left(\operatorname{Fn}_{<\mu_0}^L(\mu_0,2)\right)^\omega,
 \qquad
 (\eta_0,\nu_0,\chi_0,\rho_0)=
       (\aleph_3,\aleph_5,\aleph_6,\aleph_7)^L .
\]
The premarker forcing \(P_0^-\) has size \(\mu_0\) in \(L\) and is \(<\mu_0\)-closed there. It uses the literal coordinates \(\omega\). Compute its tree instructions now, before assigning meanings to the coordinates. There are at most \(2^{\eta_0}=\aleph_4^L\) nice names for inputs. Reserve distinct parameter-free ground inputs \(x_j\subseteq\eta_0\) for integers \(j\), for instance singletons in a separate tag channel. All data inputs below use a disjoint channel.

Use exactly \(x_N\) among these reserved inputs as a marked slot with no raw arguments. Include every \(x_j\) among the potential slots of the ambient forcing. This is the only additional marker needed to identify \(N\). Its test involves the fixed \(P_0^-\), the fixed initial cardinals and the fixed initial prescription. In particular it is independent of the subsequent enumeration of the raw roles, of the chosen normalized name pools, and of which height convention is used. The transport and preservation proof below shows that
\[
       N=\text{the unique integer }j
                        \text{ for which }T_{x_j}\text{ has a branch}
                                                               \tag{3.1}
\]
in the pure models. There is no circular reference to the parameter \(N\) in this preliminary test.

## 4. The factors and the group action

Here are the details of the algebra used in the compressed construction. Externally all coordinates are labeled from designated generic origins. Those labels are absent from the membership language.

Let \(K=(2^\omega)^L\), an additive group over \(\mathbf F_2\), and \(\epsilon:K\to\mathbf F_2\) the limit along the first constructible nonprincipal ultrafilter on \(\omega\). Let \(\mathbf1\) denote the constant one vector. A cofinite assignment of a bit has that parity. In the ambient extensions we apply \(\epsilon\) only to members of \(K\). For a binary raw function \(z:\mu\to2\) give its orbit all translates by
\[
                            W_\mu=([\mu]^{<\mu})^L
\]
under symmetric difference. Specify in \(L\) homomorphisms from \(W_\mu\) to \(\mathbf F_2\) or to \(K\), as appropriate. Each desired projection can be realized on a singleton arbitrarily high in \(\mu\), by assigning values to the independent singleton vectors and extending them to a basis. Here \(|K|^L<\mu\). Orbits on distinct raw coordinates of the same stage are disjoint by density for each ground difference. The orbit with its quotient by a binary kernel supplies a two-element set of halves. A quotient by the kernel of the projection onto \(K\) is a free transitive \(K\)-space, with the projected raw generic as its origin. Its halves are the further quotient by \(\ker\epsilon\). Write \(\bar b\) for the half of a point \(b\).

### 4.1. Initial spaces

Use the raw coordinates of \(P_0^-\) in the following roles, assigned by a fixed arithmetic bijection for each \(N\). **From the start** use transported names in the models. If \(z\) is a raw function on \(\beth_\xi^L\), the name used as a label is the binary graph with possible entries \(\check{(b_\xi(\gamma),v)}\) and coefficients \(\|z(\gamma)=v\|\), for \(\gamma<\beth_\xi^L\) and \(v\in2\). Use the same rule for marker branches and for ground translates. This procedure is equivariant because the action fixes every ground check name. Orbit, half and product names are built from these transported names. The underlying forcing, its formal tuples and its Boolean tests can continue to use the ordinal coordinates.

* For the ordinary tree at \(m\) use \(\omega^{\le H(m)}\), with root \(t_m\). Each ordinary leaf \(\ell\) has its own raw orbit \(B_\ell\) and binary quotient \(Y_\ell\). At a nonleaf put
\[
          B_s=\prod_{l<\omega}Y_{s(l)},\qquad
          Y_s=B_s/\ker\epsilon ,
\]
where \(K\) translates the individual entries by its bits. A point with external vector \(v\) has entries the child halves with bits \(v(l)\). The origin has vector zero. Until the symmetric product calculation is justified these are just names for the \(K\)-translates of the origin.
* Independently at each \(m\) use a raw orbit to give a binary quotient \(T_m\). Call its elements tags. For each tag \(z\) with external bit \(a\) and \(n\ge1\), use another independent raw orbit giving a pair \(D_{m,z,n}\) whose elements have external bits \(d\). For each such element use an auxiliary tree of height \(J(n)+H(m)\). At the terminals of \(J(n)\) padding levels insert copies of the ordinary tree at \(m\). Use raw orbits at all auxiliary leaves and the ordinary product prescription at internal positions. Denote the resulting spaces by \(B_{\gamma,d},Y_{\gamma,d}\), suppressing \(m,z,n\).
* At each pair of auxiliary leaves over an ordinary leaf \(\ell\) specify the sum of the two halves to be the half of \(B_\ell\) with bit equal to their sum. This is a relation on the actual indicated arguments. Within an auxiliary copy this gives a sum of two product points in the ordinary space \(B_s\), by adding their child halves entrywise, and therefore a sum on halves in \(Y_s\). On a padding level the point sum is a sequence of halves in \(Y_{t_m}\), whose ultrafilter limit gives a sum on halves in \(Y_{t_m}\). The induced sums on halves are addition of external bits, by induction. These operations do not order the given pair.

For \(b\in B_{t_m}\) and \(z\in T_m\) let \(P(m,b,z)\) mean that one set \(F\) gives, for every \(n\), a function on the actual pair \(D_{m,z,n}\) choosing a top half on each side, with sum \(\bar b\) at every \(n\). The sentence \(\Phi\) says that there is a selector for all the ordinary root half pairs \(Y_{t_m}\). For \(\theta=0,1\) we will obtain
\[
 P(m,b,z)\ \longleftrightarrow\ 
       \operatorname{bit}(\bar b)=\theta a,\qquad
 M_\theta\models\Phi\ \longleftrightarrow\ \theta=0.             \tag{4.1}
\]
All statements referring to bits in (4.1) are external descriptions of the outcome.

### 4.2. Later spaces and marked relations

At each positive stage perform one comparison task. An ordinary nonleaf \(s\) gets a new raw coordinate and its quotient \(C_s\) onto \(K\). An auxiliary nonleaf position \((m,n,\gamma)\) gets four such coordinates \(C_{\gamma,d}\), over both tags and both pair elements. Every parent comparison precedes its children. The ordinary root precedes each auxiliary comparison in that block and an ordinary source in a copy precedes the corresponding auxiliary comparison. A task has only finitely many transitive prerequisites, so use the first eligible task in a fixed recursive list at each step. A comparison is called visible once its task is performed. In particular the actual product spaces, pairs and tags do not have to grow with these later tasks.

Write \(u_s,v_{\gamma,d}\) for the external vectors of comparison points. When the last argument space appears, mark every true instance of the incidences
\[
\begin{aligned}
 \epsilon u_{t_m}&=a&&\text{at the indicated tag }z\in T_m,\\
 u_s(l)&=\epsilon u_{s(l)},&
 v_{\gamma,d}(l)&=\epsilon v_{\gamma(l),d},\\
 v_{\gamma,0}+v_{\gamma,1}&=u_s&&\text{at a copy over }s,\\
 v_{\gamma,0}+v_{\gamma,1}&=a\mathbf1&&\text{at a padding node},\\
 \epsilon v_{\varnothing,d}&=da&&\text{at an auxiliary top}.
\end{aligned}                                                    \tag{4.2}
\]
On an edge leading to a leaf the right side is zero. These are tests on variable points. They assert no simultaneous assignment of points at distinct positions. Call the last test \(R\).

At stage zero mark membership of representatives in their prescribed raw orbits with their actual indices, together with the leaf sum relation and the one flag input. At a positive stage mark membership in each new raw orbit with the required indices as well as (4.2). Each instance is a role and ground position tags together with a finite tuple of raw functions or translates. Include every representative of a quotient element. When an index is a tag or a pair element include a representative of it, and where two sides occur include the tuples in both orders with their data carried along. The bit of an external origin or side never appears in a public tag.

Encode such arguments injectively on \(\eta_i\), by a fixed constructible coding of finitely many binary functions on domains of size at most \(\mu_i\), with a separate role and integer channel. The inputs are formed on the actual ordinal domains at the forcing step. In the pure structures the corresponding subsets of the transported domains are used. A formal slot consists of this role, public indices, and formal raw sources with their ground changes. After removing duplicates the different slots give distinct input names forced distinct, by disjointness of the orbits and freeness of the translations. Which formal slots are true is decided in the ground by the roles and the bit equations. There are at most \(\mu_i\) slots at each stage. Force with the finite-support product of the marker trees on just the marked slots.

For comparisons within the ambient forcing, take also the list of all potential slots of these arities with arbitrary raw sources of the prescribed stages and arbitrary changes, including false and inconsistent tuples. Close this larger list under permutations of the raw positions at each stage and translations of their functions. As above include all the constant flag inputs at the initial stage. The ambient forcing \(Q\) is the full ground product of all raw stages followed by the finite-support product of marker trees on the potential slots at all stages. This is a set forcing in \(L\) after the stage recursion. For any fixed \(i\), \(P_i\) denotes the finite forcing through \(i\) using the marked lists only. Its projection from \(Q\) is complete. In a dense presentation take ground raw conditions and a finite list of slots with ordinal procedures for nodes in \(L[x]\) at each input. Such a list can be obtained by deciding the finitely many node indices below a stronger raw condition. Subsequent raw stages do not change an earlier tree in \(L[x]\). One can therefore commute later raw stages past the earlier marker products. A strengthening on a projected list lifts by keeping the omitted raw positions and marker procedures. The projections commute as \(i\) increases.

### 4.3. Actions and supports

Allow ground permutations of raw positions within each stage and ground flips in \(W_{\mu_i}\) with no restriction on the number of raw positions affected. These reindex the larger lists of slots. Each marker can also be changed independently by a small flip evaluated at its input \(x\), using a ground rule. For example take an ordinal code for an element of \(L_{\rho_i}[x]\), using the empty change on failure of the type test for a small subset of \(\chi_i\). A convenient code is a term from 2.2. Also allow finite sums, restrictions to initial segments, and differences of node procedures on their common domains. In particular if \(l_\tau\) is the generic branch at a formal slot \(\tau\), then
\[
                 g\dot l_\tau=
                 \dot l_{g\tau}+u_{g,\tau}(\dot x_{g\tau}).          \tag{4.3}
\]
These are Boolean automorphisms, since each actual change is a tree automorphism at the indicated input. They are closed under composition and inversion. Take ground families of rules and identify those forced equal at the indicated slot.

For later use, with any prescribed raw permutations and projections, one may make the image of a raw condition compatible with another raw condition. On overlapping coordinates first make the bits agree and then adjust the projection by a singleton outside both domains. This works on all positions simultaneously by choice in \(L\). At a marker with common image slot correct the overlap of the two procedures by their bit difference on the common initial segment, as a rule on this one input. Hence the corrections work over **every** common old refinement. Protected slots already compatible with unchanged inputs can be left fixed.

Use source-coordinate displacements. Write \(x_\ell\) for the ordinary leaf bit and \(x_s(l)=\epsilon x_{s(l)}\) for the induced ordinary shifts, with \(\epsilon\) the identity on individual bits. Put \(p_m=\epsilon x_{t_m}\). The tag bit shift \(r_m\) and the pair shifts \(\delta_{m,a,n}\) act by \(a\mapsto a+r_m\), \(d\mapsto d+\delta_{m,a,n}\) on all associated positions. There is no other permutation in the stage groups. The two auxiliary leaf shifts at each position over \(\ell\) must sum to \(x_\ell\). Let \(q_{\gamma,d}\) be their induced shifts on auxiliary products. These sum to \(x_s\) in a copy and \(p_m\mathbf1\) in padding.

At every stage, starting with stage zero, require
\[
                           p_m=\theta r_m\quad\text{for all }m.    \tag{4.4}
\]
At visible comparisons the projected shifts \(h_s,k_{\gamma,d}\) must preserve (4.2). Thus \(r_m=\epsilon h_{t_m}\) when the root is visible, the shifts obey the same visible edge equations, and
\[
\begin{aligned}
 H_\gamma&=h_s\text{ in a copy},\qquad
               H_\gamma=r_m\mathbf1\text{ in padding},\\
 k_{\gamma,0}+k_{\gamma,1}&=H_\gamma,\\
 \epsilon k_{\varnothing,d}
          &=d r_m+\delta_{m,a,n}(a+r_m).
\end{aligned}                                                    \tag{4.5}
\]
The last line is the change in the expression \(da\). These conditions preserve all the marked roles and form a group \(G_{\theta,i}\) on \(P_i\). Restriction to an earlier stage preserves its conditions.

A support fixes all currently visible comparison raw origins and the ordinary product origins and raw tags at visible roots. It also fixes the two raw pair origins for any \(m,n\) with a visible auxiliary comparison, over both tags. These are finitely many requirements. In addition allow a finite list of raw origins, individual ordinary or auxiliary product origins, marker origins and whole-function origins of the form
\[
                         F^\theta_{m,a}(n,d)=\theta a d          \tag{4.6}
\]
in the external bits of top halves. A product origin is fixed by zero projected shift, and a raw origin by zero actual change in a fixed position. Protect the raw inputs of a protected marker, and require its additional change forced empty. Include at each active root the ordinary origin and raw tag. An active root is one occurring in any role of the support. Close positions under ancestors, both indices and both sides of an auxiliary requirement, the associated raw pair origins, and ordinary sources and ancestors. When an individual auxiliary position, a pair origin or either whole function is required, add both whole functions for that root. A function requirement does not require its infinitely many entries individually. The closure is finite. Frames below are sets of distinct support slots with this closure, so two occurrences of a slot can never be assigned different values.

The whole-function calculation is the key to normality. Relative to the canonical function at the new tag the difference at the new position \(d+\delta\) is
\[
       \theta a d+\epsilon q_{\varnothing,d}
                    +\theta(a+r_m)(d+\delta).                    \tag{4.7}
\]
Its sum over the two source sides is \(p_m+\theta r_m=0\). It is a common bit at each \(n\), hence gives one ground real. Under a stabilizer of the raw tag the function requirement is equivalent to \(\epsilon q_{\varnothing,d}=\theta a\delta\) on both sides at every \(n\). This leaves the individual pair swaps available. Translated origins in an individual space have the same stabilizer when the space is fixed. Marker translates are fixed on protecting their branch and input. Formula (4.7) proves the analogous statement for the functions. Thus the stabilizers generate normal filters. For literal equivariance use Boolean names for raw bits, and name each quotient point by the set of all named translates in that coset. Use graph names for product origins with their child halves, and graph names with actual pair arguments for (4.6). These names transform by the displayed equations, and are hereditarily symmetric by induction. At a whole function the individual entries can have separate supports.

Write \(W_{\theta,i}\) for the resulting symmetric extension by \(P_i\), inside the one ambient extension by \(Q\). Each is a transitive model of ZF with all ordinals, by the [symmetric extension theorem, Karagila 2.8](https://arxiv.org/pdf/1606.06718). Old hereditarily symmetric names lift to later stages, since old supports can be included in later ones and the groups restrict.

## 5. The ranks and the ground name pools

The cutoffs are successors
\[
               \alpha_i=\omega e+d_i,\qquad
             d_0=1000\text{ if } N=0,\qquad
             d_0=1000(N+1)\text{ if }N\ge3 .
\]
These generous constants assume the ordinary Kuratowski ordered pair and graphs for binary functions. At the first stage all the transported raw and marker functions lie on domains of ranks \(\omega+2\) and \(\omega+6\). A graph costs at most three further ranks above the bound on its arguments and values. Taking an orbit, a quotient by grouping cosets, and the collection of points and their halves costs at most a fixed ten further ranks for each such operation. At an internal node a graph of children and the collections of all points and halves cost at most ten ranks above the child bounds. Even allowing the graphs of the sums and actions and their finite tuples, a bound of \(\omega+100(h+1)\) at height \(h\) suffices for each individual tree, using the maximum of the corresponding ordinary and auxiliary heights. At \(N=0\) the supremum for individual trees is \(\omega\cdot2\). The additional collections across positions, functions on the pairs, whole functions, and their possible sets add only a fixed finite number of ranks. At \(N\ge3\) the maximum height is \(2N\), so the same operations fit the stated \(d_0\). All index tuples of variable finite length of natural numbers are hereditarily finite. No tuple convention should store an ordinal such as \(\mu_i\) itself on a raw label.

Write \(B_i^*\) for the Boolean completion of \(P_i\). For each \(\theta\) build invariant ground pools \(\mathcal N_i^\theta\) of hereditarily symmetric Boolean names. Require each member to be forced to lie below \(\alpha_i\), with values covering \(V_{\alpha_i}^{W_{\theta,i}}\) at every generic. Require the pools to contain lifts of earlier pools and to be closed under immediate subnames. For an invariant preceding pool \(S\) define
\[
     \mathcal P_{\rm names}(S)
       =\{\sigma\subseteq S\times B_i^*:
                     \sigma\text{ is fixed by a permitted stabilizer}\}.
\]
All such names are hereditarily symmetric. Invariance follows from normality. If \(S\) covers a level \(V_\beta\), then this pool covers \(V_{\beta+1}\). For an arbitrary symmetric name \(\sigma\) with hereditarily symmetric subnames the normalization
\[
                \{(\tau,\|\tau\in\sigma\|):\tau\in S\}            \tag{5.1}
\]
is equivariant and has the same value whenever that value is a subset of the covered level. This is a local assertion at the given generic. It gives forced equality for a name known to have its value in that successor level at every generic. The power operation contains the preceding pool if that pool is closed under subnames.

At the initial stage begin with the check names of the hereditarily finite sets at \(V_\omega\). Take powers up to the cutoff, taking the union at \(\omega\cdot2\) when \(N=0\). The initial Boolean completion and ground data have size bounded by a finite-index beth number in \(L\). This follows from 2 and 3 with the fixed first cardinals. At each finite increment above \(\omega\) the pool therefore has hereditary size bounded by another finite-index beth. At \(N=0\) their union has hereditary size at most \(\beth_\omega^L\), and \(d_0\) further powers keep the size below \(\beth_{\omega\cdot2}^L\). At \(N\ge3\) only finitely many powers have been taken, so the size stays below \(\beth_\omega^L\). The verification sequence of these pools obeys the same bounds.

### 5.1. Choosing the next stage

At the end of stage \(i\) retain the ground records for both systems, the marked and potential finite presentations and their Boolean algebras, support tests, action and coding tables, rank cutoffs and actual name pools. The record also includes the earlier records. All of its transitive closure has size below \(\Lambda\) in \(L\). Choose the next \(\mu=\mu_{i+1}\) to be the successor cardinal of the maximum of the size of this transitive closure, \(\rho_i\), and \(\beth_{\omega(e-1)}^L\). Then \(\mu<\Lambda\). At the new stage put
\[
           \eta=\mu^+,\qquad \nu=\eta^{++},\qquad
           \chi=\nu^+,\qquad \rho=\chi^+ .
\]
Use these quantities with subscript \(i+1\). With the raw factor at this task the preceding marked forcing \(P_{i+1}^-=P_i\times\text{raw}\) has dense size \(\mu\). The nice input names have cardinality at most \(2^\eta=\eta^+<\nu\), so Section 3 applies. There are at most \(\mu\) marked and potential slots of this task. The dense marker presentation using ground lists of node procedures and rules has size at most \(\rho\). An instruction at a given input is described by finitely many ordinal or term codes, with the fixed initial tables. The Boolean algebra, automorphisms, supports and the lifted names through the preceding pool are bounded by finitely many further powers of ground data of size at most \(\rho\). The procedure in Section 3 gives the stated bound also for the construction of the trees.

Write \(\rho=\beth_{\omega(e-1)+j}^L\), where \(j\) is finite. Take \(d_{i+1}=\max(d_i+1,j+1000)\). There are only comparisons and marker branches newly introduced at positive stages, so all their individual transported arguments, test inputs, quotients and graphs are below \(\alpha_{i+1}\). For example the largest transported cardinal domain used here has rank at most \(\omega e+j\). The already available actual forests require no fresh iterations at that rank. More elaborate encodings of a whole ground record may require a still later cutoff. They will be needed as elements of the union only.

### 5.2. Preserving the earlier symmetric rank

In checking the recursion of ground records, distinguish the **definition** of the pool from its **coverage proof**. Construct the pool by taking the prescribed power operations and retaining names by the syntactic stabilizer test. Both the group and the action on these particular names are sets of the indicated sizes. No clause of the definition quantifies over all symmetric names, all generics or arbitrary parent universes. Formula (5.1) for an arbitrary symmetric name is used externally to prove coverage. The only normalizations needed in an actual interpretation test are of individual explicitly given ground names for reported entries, as verified in 9.4.

Fix \(\theta\), and abbreviate the old symmetric level by \(A=V_{\alpha_i}^{W_{\theta,i}}\) and the old pool by \(S\). The set \(A\) in the ordinary extension \(L[G_i]\) is covered by the evaluations of the ground \(S\). This gives a surjection from \(S\) onto \(A\). The next raw forcing adds no subsets of \(A\) over that same ordinary extension. To see this first consider a subset of \(S\). Force in the opposite order, placing the ground raw factor before \(P_i\). It is \(<\mu\)-closed in \(L\), and therefore adds no subsets of the ground \(P_i\times S\) and no new nice \(P_i\)-names for subsets of \(S\). This proves the assertion for \(S\) over the same \(G_i\). For \(A\) take the inverse image under the old surjection. The stronger assertion that the entire preceding ordinary rank has small size is not needed.

Induct on the rank of an element of \(V_{\alpha_i}^{W_{\theta,i+1}}\). By induction its members are already in \(A\). Intersect its new name's value with \(A\). In the intermediate ordinary extension before the new marker product, this subset name is fixed by independent flips outside the finitely many supported new marker slots. Each needed flip there is given by a ground rule with an ordinal or term code at its actual input. Section 3.1 applied to this old domain gives a value in the intermediate ordinary extension. The previous paragraph puts it in \(L[G_i]\). Thus on some dense-presentation condition \(p\) in the actual generic the supported name \(\sigma\) equals an old ordinary name \(\tau\).

We need the old **symmetric** model. Retain all old support requirements and all old raw arguments of protected new markers. If a root comparison is newly exposed, protect its raw tag and its ordinary product origin. If an auxiliary comparison is newly exposed, protect both raw pair origins for that \(m,n\), the tag, and the ordinary sources that occur in the closure of the enlarged support. Add any remaining old data from the new support, including full functions. This costs only finitely many old requirements. A transformation \(h\) in this old stabilizer \(U\) lifts to the new stage fixing the new support. Take all new comparison raw actions to be the identity. All old comparison raw origins were already fixed. The freshly required instance of the root equation holds with \(r_m=0\), and the fresh auxiliary indices and shifts in (4.5) are zero. Every new protected marker input is fixed. Correct the other new marker overlaps between \(p\) and its image by the common-input rules. This gives compatibility of the new pieces over every common old refinement. Consequently, for \(p_0=p\restriction i\),
\[
                    p_0\wedge hp_0\Vdash_{P_i}
                                  \tau=h\tau\qquad(h\in U).
\]
Indeed over each such refinement one can force the two equalities to the unchanged \(\sigma\). By completeness of the old embedding there cannot be a conflicting old decision. Now use the name with old subnames \(\gamma\in S\) and coefficients
\[
                 \bigvee_{h\in U}
                         \left(hp_0\wedge\|\gamma\in h\tau\|\right).
\]
It is invariant under \(U\). At the given generic the identity term supplies all members, and the displayed overlap identity precludes extra members. This proves
\[
          V_{\alpha_i}^{W_{\theta,i+1}}
                 =V_{\alpha_i}^{W_{\theta,i}},                   \tag{5.2}
\]
since old names lift. It also completes the rank induction. The argument is local at an arbitrary generic and therefore works at all generics.

Start the next pool with the lifts of the old \(S\) to the new Boolean completion. Invariance follows because the new group restricts to the old one. This lifted pool is closed under subnames and covers the level at \(\alpha_i\) by (5.2). Apply the power operation exactly \(d_{i+1}-d_i\) times. The result has hereditary size below \(\Lambda\). There are only finitely many powers here, even when \(e=2\). In particular we never restart a hierarchy of length \(\omega\) over a forcing of size above \(\beth_\omega^L\). This completes the simultaneous recursion of the records, the cutoffs and the pools. At each step the forcing and filters are specified before forming the new pool. The verification of every fixed initial record is absolute to \(H_\Lambda^L\) by the preceding size checks and Sections 2 and 3.

Put
\[
                    M_\theta=\bigcup_{i<\omega}
                                     V_{\alpha_i}^{W_{\theta,i}} .
\]
These are transitive sets with ordinary \(Q\)-names from the indicated pools. Every initial rank below a cutoff is stable in the union. In particular Power Set holds by going beyond the ranks of the domain and its power set. The same proof gives Pairing, Union, and the actual cumulative hierarchy through any prescribed ordinal below \(\Delta\). A graph of the hierarchy through \(\beta<\Delta\) has rank at most \(\beta+c\) for a fixed finite \(c\), computed in any sufficiently late parent. Infinity, Extensionality and Foundation hold. The ordinal height is exactly \(\Delta\), since the \(d_i\)'s are strictly increasing. This part of the argument does not yet invoke Separation in the rank union.

## 6. Separation, with the finite bound needed for compactness

The following proof uses no pure-language reconstruction of the forcing. Work with the external \(Q\)-name for \(M_\theta\). At visible auxiliary comparisons write
\[
                      k_{\gamma,d}=dH_\gamma+z_\gamma .
\]
The common vector \(z_\gamma\) has the visible edge equations, with zero at leaf edges. This follows because \(H_\gamma\) itself has those equations, using \(\epsilon h_{t_m}=r_m\) at the transition from padding to a copy. At a visible top the required parity of \(z\) is \(\delta_{m,a,n}(a+r_m)\).

For \(r\ge0\) say a \(Q\)-action is admissible at \((i,r)\) if its marked restriction is in \(G_{\theta,i}\) and it has the following bounds through \(i\).

1. \(r_m=0\) at all ordinary roots of height at most \(r+1\).
2. A nonzero bit of a visible \(h_s\) aimed at an invisible internal child requires that child to have height at least \(r+1\).
3. The same holds for a visible \(z_\gamma\), using the entire remaining distance to an actual leaf.
4. When an auxiliary top of height \(H(m)+J(n)\le r+1\) is invisible, require \(\delta_{m,a,n}=0\).

For \(N=0\) the conditions hold on a permitted stabilizer for every \(r\). Protect all visible comparisons as usual, then add the finitely many raw tags and pair origins in (1) and (4). For \(N\ge3\) the same assertion holds for \(r+1<N\), when the two extra lists are empty. In particular the initial presence of all pair origins does not require protecting every pair with a short padding length. The total height in (4) is necessary.

**Extension.** Suppose \(r>0\), \(g\) is admissible at \((i,r)\), and \(j\ge i\). For any dense-presentation condition \(p\) of \(Q\) there is an action \(g'\) admissible at \((j,r-1)\) agreeing with \(g\) through \(i\), including the unmarked slots, such that \(g'p\) and \(gp\) are compatible.

Keep the entire first raw block and all previous actions. For a fresh ordinary comparison use the incoming parity required by its parent, or the already fixed \(r_m\) at a fresh root in either model. For parity zero take zero. For parity one take the vector zero on the children visible by \(j\) and one elsewhere. Only finitely many children are visible. A fresh internal node with parity one has height at least \(r+1\) by (1) or (2), since a fresh parent gives parity zero to each fresh visible child. It has no leaf children. Its remaining hidden children have height at least \(r\), as required for the next step.

Use the already fixed permutations of all auxiliary indices. Choose \(z_\gamma\) with its incoming parity, at a top using \(\delta(a+r_m)\). Apply the same zero or cofinite rule. A demand of one has sufficient total height by (3) or (4). Take \(k_{\gamma,d}=dH_\gamma+z_\gamma\). The visible edges, sums and top tests follow from the equations above. No actual auxiliary leaf actions have to be created here. Realize the projected displacements by matching the raw overlaps with \(gp\), then correct the higher marker overlaps as functions of the common inputs, as in 4.3. Above \(j\) there are no further restrictions because \(Q\) has all potential slots.

**Truth transport.** For any formula \(\psi\) of quantifier depth at most \(r\), any tuple of names \(\vec\sigma\) from \(\mathcal N_i^\theta\), and an admissible \(g\) at \((i,r)\), we have
\[
  p\Vdash_Q M_\theta\models\psi(\vec\sigma)
       \quad\Longleftrightarrow\quad
  gp\Vdash_Q M_\theta\models\psi(g\vec\sigma).                   \tag{6.1}
\]
Induct on formulas simultaneously for the permitted bounds. Atomic truth uses actual membership and equality of the values, and the ordinary automorphism law. The names are forced to give elements of the named union. Conjunction is immediate and negation follows by applying the equivalence to refinements. In the forward existential case pull back a strengthening of \(gp\), strengthen to a dense \(q\) choosing a witness from one stage \(j\ge i\), and apply the extension lemma to \(q\). The induction hypothesis makes \(g'q\) force the matrix with the transformed witness. Compatibility with \(gq\) gives density. In the reverse case strengthen \(gp'\) for \(p'\le p\) to a \(q\) giving a witness at stage \(j\), with \(g^{-1}q\) dense-presented. Apply extension to \(g^{-1}q\), so \(q\) and \(g'g^{-1}q\) have a common strengthening \(v\). Use the induction equivalence for \(g'\) backwards at \((g')^{-1}v\), with the inverse image under \(g'\) of the chosen witness name. It is a name in the stage-\(j\) pool by invariance. This gives a witness below \(p'\). The proof requires no assumption that admissibility is preserved by taking inverses.

If decisions for parameters at \(i\) have compatible marked projections through \(i\), those decisions must agree. Fix all old raw positions and marked slots, correct the old unmarked marker overlaps, and correct the later raw and marker overlaps by a \(Q\)-action. This acts identically on \(P_i\), so (6.1) applies for any permitted depth. The projected decision therefore already decides the assertion by completeness of the projection. Given the domain and parameters for Separation choose a stage \(i\) containing names for all of them. For each \(\gamma\in\mathcal N_i^\theta\) give it the coefficient in the old Boolean algebra equal to the join of projected conditions forcing both membership in the domain and the defining assertion. The value is the desired subset. The coefficients transform equivariantly under the intersection of the allowed stabilizer just described and stabilizers of the parameters and domain, by (6.1). The resulting name is hereditarily symmetric. Its value has rank no greater than that of the domain.

This proves full Separation when \(N=0\), and Separation for **every** formula of quantifier depth \(q\) with \(q+1<N\) when \(N\ge3\). For the latter assertion the extra membership test is atomic. We will only need a fixed finite number of additional Separation instances for the presentation tests. Each is taken after expanding the fixed abbreviations into the pure language. No bound depending on the values of the stage or height arguments enters their formula lengths.

## 7. Diagrams and transport to finite ranks

Here is a precise way to read the ground calculations without using Replacement in the union. It is independent of the value of \(N\) and works before that value is recovered.

### 7.1. The interpreted domain

In \(M=M_\theta\) take pointed extensional well-founded membership diagrams on wellorderable sets, restricted to the part reached downwards from the distinguished point. For definiteness one may require every vertex to be so reached by a finite path. Use pointed isomorphism for equality. A diagram represents a member of another if it is pointed-isomorphic to the downward part at one predecessor of the second root. These are fixed first-order conditions, using functions and paths on the particular domains. Call the interpretation \(\mathcal H\).

For correctness choose \(j\) large enough for any finite list of proposed diagrams and their domain products, relations, finite paths and maps, with some finite rank margin. All such operations on a domain bounded below \(\Delta\) are bounded below \(\Delta\) as well. Finite paths of arbitrary length may be stored as graphs on finite subsets of \(\omega\), with the same fixed rank margin. Passing to a still later cutoff if needed is allowed. By (5.2) the union and \(W_{\theta,j}\) have the same subsets of these domains. Thus if the well-foundedness test in \(M\) holds it holds in the ZF parent, which has the transitive collapse. In particular the diagrams are genuinely well-founded externally. Conversely the external collapse of a valid diagram in that parent is the same collapse in every later parent. An actual equality or membership between two collapses gives the required isomorphism between bounded diagrams in a common parent. Its graph is of bounded rank, hence in \(M\). The restriction to generated parts has the same justification. Therefore externally \(\mathcal H\) is the transitive collection of these collapses with the true membership relation.

Every ordinal below \(\Lambda\) occurs. Indeed in \(L\) each such ordinal and its predecessors can be placed on a subset of an appropriate \(D_\xi\) with the indicated pointer, and the diagram and order have actual rank below \(\Delta\). All ground sets of actual rank below \(\Delta\) belong to \(M\). In the other direction a wellorderable diagram in \(M\) has domain contained in a level covered by some \(\mathcal N_j^\theta\). At a sufficiently large common stage its collapse thus has transitive closure of cardinality less than \(\Lambda\) in \(L[G_j]\). The full forcing through this finite stage has dense size less than \(\Lambda\) in \(L\), so \(\Lambda\) remains a cardinal there. For example names for a surjection from any smaller ordinal would have possible range of cardinality bounded by the product of two smaller infinite cardinals. Thus any ordinal represented by that diagram is below \(\Lambda\). We do not assume that \(\Lambda\) remains a cardinal in the ambient \(Q\)-extension.

There is also a direct bridge to actual low sets. Write \(\operatorname{Realize}(d,v)\) if \(d\) is a diagram admitting a collapse with the actual root value \(v\) by a function in \(M\). One asks for the image of each vertex to be exactly the set of the images of its predecessors. The test is correct whenever the external root value has actual rank below \(\Delta\). The collapse in the parent has its range inside the transitive closure of that value together with the value, so its graph has rank at most a fixed finite amount above the bounds for the diagram and the value. Take a later parent if necessary. This puts the graph and the value in \(M\). The test does not require a single collapse of all the diagrams.

### 7.2. Reading the constructible and relative hierarchies

Inside the interpreted structure \(\mathcal H\) use the formula saying there exists a hierarchy computation through an ordinal with the usual clauses for \(L\), or for \(L[x]\) with predicate \(x\). In the relative case we will use a set of ordinals \(x\subseteq\eta<\Lambda\) belonging to some parent \(W_{\theta,j}\). It is itself represented in \(\mathcal H\), since the transitive closure of \(\{x\}\) lies inside \(\eta\cup\{x\}\), which can be placed on a sufficiently large \(D_\xi\). This placement is done in the parent, and the bounded diagram and its wellordering belong to \(M\).

For every \(\beta<\Lambda\) the hierarchy through \(\beta\), with satisfaction tables for the individual levels, exists in \(L[x]\subseteq W_{\theta,j}\). Its hereditary size in that class is at most
\[
                         |\eta|+|\beta|+\aleph_0
\]
in cardinal arithmetic. One can see this directly from the finite terms of 2.2 without Boolean coefficients. For each initial level the terms and finite tuples of them suffice for satisfaction tables. There are at most \(|\beta|+\aleph_0\) levels and the predicate has size at most \(|\eta|\). The entire computation is consequently representable by a diagram on a subset of one ground \(D_\xi\) of sufficient size. The bijection or injection into this domain can be taken in \(L[x]\) using the ground enumeration of the domain and a wellordering of the computation. The resulting actual diagram and order lie in the union by their finite rank bounds. The empty predicate gives the same conclusion for \(L\).

Conversely the computation is absolute in the transitive collection of collapses. To specify a successor level one can require the satisfaction table on all formula codes and finite tuples of the previous level, and the set of exactly the definable subsets, one for each formula and parameter tuple and no others. The interpreted structure contains all the finite tuples needed here, by the very same placement in a parent or by the preceding term calculation. Its natural numbers are standard in the transitive approximations. The satisfaction clauses thus give precisely the actual truth values by formula induction. Transfinite induction proves uniqueness at all levels. There are no extra ordinals for the computation by 7.1. This proves that the resulting definable classes give exactly \(L_\Lambda\), respectively \(L_\Lambda[x]\). This is an interpretation by fixed formulas, without a truth predicate for the interpreted class or for \(M\). The formula defining constructibility has no parameter \(\Lambda\) or \(N\).

### 7.3. Canonical ground codes and actual domains

For a ground \(u\in L_\Lambda\), within the interpreted constructible class take the least ordinal \(\xi\) for which the transitive closure of \(\{u\}\) injects into the ground \(D_\xi\). Here the least \(\xi\) can equivalently be sought among the ordinals for which \(V_{\omega+\xi}^L\) exists as a set there. Some \(\xi<\omega e\) works by the bound on hereditary size. Every required initial \(V^L\)-sequence exists in \(H_\Lambda^L\) and is correct by 2.1. Use the constructibly first such injection, and form the pointed diagram \(\widehat u\) on its range, including the transported wellorder there. These operations take place in \(L_\Lambda\). Their witnesses have hereditary size below \(\Lambda\). The rank of this particular diagram is at most \(\omega+\xi+c\) for a fixed finite \(c\), so it is an actual element of \(M\).

The pure test saying that an actual diagram \(d\) is this canonical code is unambiguous. First regard \(d\) as a representative of its value \(u\) in \(\mathcal H\). Require \(u\) to be constructible there, compute the designated low diagram for \(u\) in the interpreted constructible class, and use \(\operatorname{Realize}\) on a representative of the latter to check that its actual value is \(d\). This last use of realization is on the *low diagram*, even when \(u\) itself has rank above \(\Delta\). Thus for any ground family with transitive closure of size bounded below \(\Lambda\), the individual canonical codes have a common bounded actual rank. All finite tuples of the codes have a common bound too, using graphs on finite ordinals.

Likewise recover the actual \(D_\xi\) and its transported order by realization of their ground definitions in \(\mathcal H\). There is no need to realize \(b_\xi\) as a set of \(M\). For an actual \(Y\subseteq D_\xi\) the corresponding set of ordinals \(y\subseteq\beth_\xi^L\) in \(\mathcal H\) is specified by
\[
  \beta\in y\quad\longleftrightarrow\quad
   \exists v\in Y\ \operatorname{Realize}(d_\beta,v)
          \qquad(\beta<\beth_\xi^L),
\]
where \(d_\beta\) represents \(b_\xi(\beta)\) in \(\mathcal H\). This is a fixed mixed formula between actual sets and diagrams, hence an ordinary formula of \(M\). Given \(Y\), a parent containing it can take \(b_\xi^{-1}[Y]\) on the actual ordinal there, and place that set of ordinals on a low domain as in 7.2. Conversely if a diagram represents such a \(y\), a sufficiently late parent collapses it and forms \(b_\xi[y]\). The rank of this set is bounded by the rank of \(D_\xi\), independently of how late the original diagram appeared. It lies in \(M\) and in any earlier symmetric stage whose preserved level already contains all such subsets. This argument applies also to binary graphs, partial functions, finite tuples and the input encodings. It proves both directions of transport without a uniform list of actual bijections to the large cardinals.

### 7.4. Exactness of the marker tests

One must not read high cardinals by asking the union for its own initial ordinals. For example the very first raw domain is the actual set \(D_2\) and the very first coding domain is the actual set \(D_6\). The ordinals \(\aleph_2^L,\aleph_6^L\) used to order them are obtained as interpreted objects. All the tests in 7.1–7.3 are formulated before asking for any marker branches. In particular a witness for realization of a low ground domain uses a bounded graph, independently of which markers were added.

For the preliminary flag predicate, compute the fixed data in 3.2 in the interpreted ground class, with no stage parameter yet recovered. For a proposed branch, require a binary function on \(D_6\), and check in \(\mathcal H\) that the transported function on \(\chi_0\) has every proper initial segment in the indicated tree. The flag inputs are ground and use only that common tree prescription. The transported branch has a representative in the first symmetric stage by 7.3 and (5.2). At \(x_N\) the generic branch is supported by its own marker requirement. At any other \(x_j\) the full marked extension of that stage lacks a branch by 3.1. The unmarked slots in the ambient extension therefore create no false positive in \(M\). This proves (3.1). From now on \(N\), the heights and the ground role assignments are uniformly recovered.

For any requested stage compute its finite initial record as in Sections 2 through 5 inside \(L_\Lambda\) as interpreted by diagrams. One first-order formula asks for a finite record starting with the designated data and satisfying all the stipulated recursions through the given stage. The stage argument ranges over standard integers in the approximations. The construction is deterministic by the least constructible choices, and the verifications are absolute by the hereditary-size estimates. It is unnecessary that all initial records together form one set of \(L_\Lambda\).

A proposed input \(y\subseteq\eta_i\) is expressed via its transported argument tuple or a diagram. By 7.3 its transported subset on the prescribed domain is in \(V_{\alpha_i}^M\), so (5.2) puts the transported subset in \(W_{\theta,i}\). That parent contains \(b_\xi\) and can recover the actual ordinal subset \(y\). In the full extension before the marker product of this stage, \(\eta_i\) has size less than \(\chi_i\). Apply 3.1 to a symmetric name for this subset, using its finite marker support. Thus \(y\) belongs already to the ordinary extension by \(P_i^-\). This applies even to a tuple that fails an orbit or fiber condition. Consequently the relative cardinal bounds in 2.2 hold for each actual input. Its tree and node or mask procedures are computed correctly by 7.2 inside the interpreted \(L_{\rho_i}[y]\).

Now require a cofinal branch on the transported \(\chi_i\) domain. Every proposed branch again descends by its rank to \(W_{\theta,i}\) and there transports to an actual function on \(\chi_i\). If the input was unused, no such branch exists even in the full marked extension at that stage. If used, protect the marker and the finitely many raw arguments. This gives its generic branch in the symmetric stage, and every allowed change belongs there since the input is there and its relative constructible hierarchy is available in the parent. By 3.1 these are exactly the branches. This proves that the orbit roles, the sums and the comparison relations are recovered exactly. Taking a quotient of an individual orbit or forming a single finite tuple requires only bounded rank. In particular \(T_m\), the \(D\) fibers and all their actual indices are identified without ordering any pair. The tests use the same formulas for each \(\theta\) and \(N\).

## 8. The two choice computations

A symmetric real at the initial stage is already in the raw extension by the finite-marker argument. The raw forcing is \(<\aleph_2^L\)-closed in \(L\), so the real belongs to \(L\). By (5.2) this remains true in every stage and in the union. Thus the actual products in both structures consist precisely of the \(K\)-translates of their respective origins. The origin of an individual product belongs to each model by its support. Subtracting it from any proposed point gives a real, hence a ground vector. The induction uses just one node at a time. The entire initial family of spaces and sum maps exists in the initial symmetric model. Indeed the displayed orbit families and leaf incidences have invariant names when taken over all actual indices and arguments. The product, half and sum families can then be formed by ordinary ZF recursion in that parent, and the resulting tables have the low rank bounds of Section 5. Formula tests for these recursions may quantify over the tables. No instance of Separation for each separate tree height is required in the union.

When \(\theta=0\), the root origin half selector is fixed by the entire group, by (4.4). When \(\theta=1\), suppose that a supported name in the initial stage gives a selector below a condition. Choose a root absent from its finite support. Strengthen to decide which of its two halves is selected. Give each ordinary leaf of that tree projection one. The induced vector at every nonleaf is the constant one vector, and the root parity is one. Translate its tag by one, reindexing the two tag families. Use zero pair shifts and on each associated auxiliary leaf pair use projected shifts zero and the ordinary leaf shift, respectively. All sums are preserved and (4.4) holds. All higher comparisons are still absent. Correct raw overlaps in every raw position simultaneously and then the finitely many marker overlaps. This fixes the support, gives a compatible image of the deciding condition and moves the selected half, a contradiction. Any selector in the union would be of the bounded first-stage rank, so (5.2) proves the claimed disagreement.

At fixed \(m,z\) the function (4.6) is available, and any other function of the same sum differs by a common bit at each \(n\), hence by a ground real. Every such translation is available. Suppose a function of opposite constant sum were available. It would again occur at the initial stage. For its supported name choose \(n\) away from the finitely many individually protected auxiliary positions, pair origins and marker inputs. Decide the two entries at that \(n\). Interchange the pair elements by setting \(\delta=1\), giving both auxiliary trees the projected shift \(\theta a\) at every leaf and all ordinary leaves zero. Their top halves acquire the same bit \(\theta a\). All prescribed whole functions are fixed by (4.7). Make the condition and its image compatible with the indicated displacements. A pair of entries \((u,v)\) goes to \((v+\theta a,u+\theta a)\). It is fixed exactly if \(u+v=\theta a\), contrary to the chosen sum. This proves (4.1).

## 9. Interpreting arbitrary sets

For clarity the presentation is described with a target \(\theta\), first in its own model and then in the host \(1-\theta\). All projections of raw labels below use the actual transported raw functions in the two models. All the individual raw functions and all the marker branches at true inputs are the same on both sides. Canonical codes for ground data are common by 7.3.

### 9.1. Frames and labels

A stage-\(i\) frame \(S\) consists of the distinct finitely many formal origin slots of a support closed as in 4.3, with their roles. Write \(\operatorname{Fix}_i(S)\) for its pointwise stabilizer. For \(g\in G_{\theta,i}\) its label at the given generic is the list of the values of \(g\) applied to the formal origins. A proposed label specifies its actual tag and pair indices by adding the formal bit \(a\) to the displayed raw tag origin in the quotient, then adding \(d\) to the indicated displayed raw pair origin. It uses one value for each formal slot.

The following are precisely the tests for a possible label in the target.

1. Check each displayed value's orbit or space at these displayed indices. Project the comparison raw origins. Check all visible ordinary and auxiliary edge incidences, the visible root-to-tag identification on the displayed origins, and the visible copy relations. At a padding comparison add the *formal* \(a\mathbf1\) to one of the two points before testing the sum at the displayed tag. At a top add the formal \(da\mathbf1\) before testing \(R\) at the displayed side. These offsets turn the tests into (4.5).
2. Test evaluation of each displayed ordinary product at each displayed child, requiring the child's displayed half. At **every active root**, including roots whose comparison is absent at stage \(i\), test \(P\) on the displayed ordinary root origin and displayed tag origin. This expresses (4.4).
3. Test the analogous auxiliary parent and child evaluations. On a displayed leaf pair check the sum on halves. On a displayed copy position check the sum of the two product points against the displayed ordinary point. In padding require their entrywise sum to be the constant sequence of the displayed ordinary root half.
4. Require the displayed whole function at formal \(a\) to have constant sum the displayed ordinary root half plus \(\theta a\). At each displayed top require its entry at the displayed position corresponding to \(d\) to be the displayed top half plus \(\theta ad\).
5. A marker label must be a branch at the input of the formal slot with the indicated ground changes applied to the displayed raw arguments.

Necessity follows by reading the equations from the formal origins. For sufficiency work externally. Every raw displacement is a ground flip, and every product displacement a ground vector. The comparison conditions give the required visible equations. The displayed raw tags and pair origins specify the relevant permutations. Set the other pair shifts zero, and on roots wholly absent take zero displacements. To complete an ordinary tree, at each displayed node use its vector to prescribe the child parities. At unmentioned children choose a vector of the prescribed parity and propagate down, using a suitable flip at a leaf. Ancestor closure means all recorded descendants are respected.

For a specified whole function at formal \(a\), measure the displayed function relative to the canonical one at its actual tag. Section 8 gives a ground common mask. Therefore for every \(n\) one can prescribe the two top shifts needed to send the old entry \(\theta ad\) to the requested entry at \(d+\delta\). They sum to \(p_m\) by the constant sum test, and agree with displayed top points. If no such function is required choose zero on the first top half and \(p_m\) on the second. Complete the first side by ordinary interpolation. On the other side take its difference from \(x_s\) in a copy, \(p_m\mathbf1\) in padding and \(x_\ell\) at leaves. These differences agree with all specified values by the sum tests and satisfy the edge conditions. Use the given raw displacements at specified slots and choose ground representatives elsewhere. This entire computation uses just finitely many ground data and finitely many ground reals, so yields one ground family of transformations. Finally at each supported marker choose a term code for the requisite difference from its actual generic branch, which belongs to the relative \(L_{\rho_i}[x]\) for that slot's own stage. Only finitely many distinct slots are involved. This proves sufficiency.

The value \((g\sigma)^{G_i}\) of a name fixed by \(\operatorname{Fix}_i(S)\) depends only on this label. Indeed equal raw labels give the same formal image positions and changes, equal product labels the same displacements and equal whole-function labels the same common masks. At a protected marker two rules may agree only at the actual input. If \(g,h\) give equal labels, replace the marker rules of \(h\) on the protected source slots by those of \(g\), getting \(h'\). Their image slots coincide. The pullback generics under \(h,h'\) have identical raw functions and marker branches, which determines the generic in the dense presentation. No marker is an input to another marker. Now \((h')^{-1}g\) fixes the frame literally. This proves independence, without inferring forced equality of rules from equality at a single generic.

### 9.2. Reading the target labels in the host

Leave individual raw functions, marker branches and all quotient points of raw functions unchanged. At a positive-height ordinary position replace a target product point by a pair
\[
                 [b,c]\ \in\ (B_s\times C_s)/K
\]
modulo simultaneous translation by the same \(v\in K\). In external coordinates its target vector is the sum of the two displayed vectors. The same prescription applies at each auxiliary nonleaf with its own comparison. At a leaf use only the first component. This identifies the product spaces bijectively, respects translation and descends to halves. Each given frame has just finitely many positions, so the representatives exist in the host even if their comparisons occur at later stages. No bound is imposed on the comparison stages for all labels of a target rank.

For parent evaluation require the truth values of the actual evaluation and the comparison edge test to coincide. This means that the two bit differences sum to zero. For a copy sum choose representatives for which the comparison components pass the corresponding sum in (4.2), including the comparison component of the ordinary result. Test the actual components for the stated sum. At padding take comparison components with the prescribed sum at the actual tag, and choose the ordinary root comparison component over that same tag. The comparison contributions are now the same constant on both sides of the test, so the test is exactly the actual-component test. All these representatives exist because each sum point has a representative with an arbitrary chosen comparison component. The choices can be made afresh for each individual test.

For a target test \(P(m,[b,c'],z)\) let \(z'\) correspond to \(\overline{c'}\) by the top ordinary comparison identification. Put \(\partial(z,z')=0\) for equality and \(1\) otherwise. Use
\[
\begin{array}{c|c}
\text{target}&\text{host test}\\ \hline
0 & P(m,b,z')\\
1 & P(m,b+\partial(z,z')\mathbf1,z').
\end{array}                                                       \tag{9.1}
\]
For target 0 the host computes equality of the two summands' parities. For target 1 the host computes that the parity of \(b\) is precisely the difference between the tags, giving the required target parity. In particular no actual \(C_{t_m}\) point had to be present when the target name was first formed.

At a whole function use a host function of constant sum at the same actual tag. In external labels the correspondence at the actual side \(d\) is
\[
                   F_{\rm target}(n,d)=F_{\rm host}(n,d)+da,
                      \qquad a=\operatorname{bit}(z).             \tag{9.2}
\]
It matches the canonical functions and respects common translations, by Section 8. To check its target sum use (9.1) on the proposed target half and actual tag. There is only one permitted sum at that tag. To compare an individual entry with a target top half take a representative of the top point whose comparison component passes \(R\) at that very pair element. The comparison parity is \(da\), so it suffices to compare the host entry with the half of the first component, including any formal offset required by test 4. This does not use a set of \(R\) witnesses over all the replicas.

These are fixed formulas for all the frame tests in the host. The remaining offsets in the comparison tests are on actual raw quotient points and do not change. The only use of \(\theta\) is the fixed choice of the translation formula in each direction. All indexing by the integer \(N\) is from (3.1).

### 9.3. Terms and the atomic tests

In either presentation a term consists of a stage \(i\), a canonical code for \(\sigma\in\mathcal N_i^\theta\), the canonical code of a frame \(S\) at \(i\) with \(\operatorname{Fix}_i(S)\) fixing \(\sigma\), and a legal label. The label can be stored as a finite tuple indexed by the constructible enumeration of the frame. In the external verification take the corresponding first-presentation label and any realizing \(g\in G_{\theta,i}\). Its value is \((g\sigma)^{G_i}\). Section 9.1 proves independence. Every target object is attained, by the coverage of the pools and the identity label.

Two terms at stages \(i_0,i_1\) are compared to a common reference at \(j=\max(i_0,i_1)\). Relative tests are performed at the **separate original stages**. Choose \(g_b\in G_{\theta,i_b}\) for \(b=0,1\). A legal reference label for a frame at \(j\) must include the two supporting frames and their images under \(g_b\), including each changed marker slot. Close the resulting frame in the usual way. If the reference is realized by \(h\), the required test says that the supplied label for term \(b\) is that of
\[
                               (h\restriction i_b)g_b .
\]
It is definable from the reference alone. At a raw or product position read the reference at its image slot and add the change specified by \(g_b\). At a whole function use the reference at the image tag and add the common mask (4.7) of \(g_b\). At a marker use the reference at the image slot and add the rule (4.3) evaluated at its displayed input. These are the composition laws. In the second presentation the same comparisons work since differences of points and common translations of functions are preserved. The criterion holds for every realization of that reference.

For equality or membership, denoted by \(\mathrel E\), require jointly these actions, an enlarged reference passing the relative tests, and a dense-presentation condition \(p\in P_j\) with
\[
                    p\Vdash_{P_j}g_0\sigma_0
                                     \mathrel E g_1\sigma_1        \tag{9.3}
\]
using the lifted names. Include all marker slots of \(p\) with their raw arguments in the reference, including any flag slot. Require the raw part of \(p\) to agree with each individually referenced raw function. For a marker of \(p\) require that its node procedure evaluated on the displayed input give an initial segment of the displayed branch. No check on the other raw positions is imposed. This is important because the initial raw condition can specify parts of infinitely many ordinary leaves as well as of the tags and auxiliary coordinates. Formula (9.3) is a ground computation, using ordinary Boolean equality and membership on the indicated names. The tables require only the subnames and the stage Boolean algebra and are absolute by Sections 2 and 5.

If the desired relation holds, use separately chosen realizing actions, a condition in \(G_j\) by the truth lemma and the identity label of the whole enlarged reference. This proves completeness. Conversely take witnesses as described, fix a realization \(h\) of the reference, and let \(G'=h^{-1}G_j\). The values being compared are the evaluations in \(G'\) of the names in (9.3). Each displayed reference origin has its value there. Suppose \(q\in G'\) in the dense presentation forces the opposite relation. Use a transformation \(v\in G_{\theta,j}\) fixing all raw functions individually listed in the reference. On the remaining raw functions make \(q\) agree with \(p\) on their overlaps, correcting each projection to zero outside both domains. All permutations are trivial. This is allowed even on unmentioned ordinary leaves because the projection is zero everywhere. No additional marker flips are needed. The reference slots and marker inputs are fixed, and the function masks are zero. Thus \(v\) fixes the two transformed names, by conjugating the original supports by the \(g_b\)'s.

The raw conditions of \(vq\) and \(p\) are compatible. Every overlapping marker slot is a slot of \(p\) with fixed input. At the actual restricted raw generic of \(G'\) the two node procedures there give initial segments of one branch. The raw product restricted to the finitely many protected input positions has a condition in that generic forcing the comparisons and extending the two raw restrictions. The node procedures depend on those positions alone. Combine this condition with the compatible raw union elsewhere. This gives compatibility of \(vq\) with \(p\), contradicting the opposite decisions. The atomic tests are exact. They provide a parameter-free interpretation of the entire target by the second presentation in the host.

### 9.4. Evaluating one's own terms and reading a double interpretation

For **one fixed stage** \(i\), the first-presentation terms with that stage form a set of \(M_\theta\). Indeed their ground codes have a common actual rank bound by 7.3. All ordinary products and all actual auxiliary products of all roots, the tags, pair orbits and whole functions are bounded at the first cutoff. There are only finitely many subsequent comparison and marker stages through \(i\), with bounded domains. All finite lists of these entries are bounded in rank using graphs on finite ordinals. Thus one can use Separation on a sufficiently high actual level to get the set of terms. Its membership test may mention later comparisons in the final structure. This bound concerns the terms in the first presentation. A single bound on all the second-presentation terms of the same stage is not used.

On the resulting set of terms form the quotient using the equality test and the relation given by the membership test. This uses Power Set and Separation on bounded products. Its external value map is an isomorphism onto \(V_{\alpha_i}^{M_\theta}\). This latter rank itself is a set by going to any strictly later cutoff. To see that the value map is definable in the model, take all partial functions on predecessor-closed subsets of the quotient into this bounding rank satisfying
\[
                         f(u)=\{f(v):v\mathrel E u\}.
\]
These functions form a set by Separation and Power Set. They agree on overlaps and agree with the external value map by well-foundedness. Their union still satisfies the condition. If any point is omitted, take an externally minimal omitted point. By Separation on the bounding rank its set of predecessor values exists. By the external isomorphism this set belongs to the bounding rank. Adjoining it as the value at that point gives a further eligible partial function, a contradiction. This gives a first-order definition of evaluation on the first presentation, agreeing across stages.

For the returns we need a way to identify a specified interpreted component with an actual host object. To test for a ground object used in a term, compare the proposed interpreted element to a term using the **check name of its canonical low code**, which is an actual ground set of bounded rank. A sufficiently high stage contains that check name, or use (5.1) at the last successor of the stage pool. If a ground argument is itself a low set such as an integer, its actual check name can be used. Neither procedure requires the high ground object to be an actual element of \(M_\theta\). Normalization by (5.1) works also for the explicit special names of the following tests. Their unnormalized ground descriptions use only the coordinates, bit coefficients, cosets, finite product and entry names, and the countable whole-function graphs. The transitive closure of the combined initial descriptions is bounded by a finite-index beth, since the descriptions use the fixed raw, quotient and ground real index sets, with one finite product graph per indicated origin or translate and countably many positions. The finitely many subsequent comparison and marker name families through any given stage have hereditary size below \(\Lambda\) by the finite-stage bounds. Thus formation of these particular names and their Boolean normalizations is a ground test of the kind already treated.

For a specified raw or product origin in the interpreted structure take a term using its origin name plus an arbitrary permitted ground translation, with a frame displaying it. Compare this term to the proposed element by the atomic test and report the displayed raw point or the displayed sum point translated by the same change. For a quotient use an individual representative. For (4.6) use the name plus a common ground real translation and report the displayed whole function with that translation. For a marker choose the corresponding formal slot, check its displayed input and use the branch name with a permitted rule, reporting the displayed branch with the rule on that input. Every accepted report has the asserted value by 9.1–9.3. All values admit reports, by taking the actual formal positions and the identity frame with the required ground changes. Thus the reports are unique modulo the indicated equivalences. One may therefore test each individual component without enumerating the interpreted domain.

Finally parse a term of the double interpretation by the interpreted set operations. Read the stage and ground codes by the check terms just described. Its frame is a finite list of distinct positions with the prescribed ground enumeration. The raw arguments and marker branches report back unchanged. A product entry is an interpreted sum point \([b',c']\). Its first component reports as \([b,c]\) and its second as the actual comparison point \(c'\). Use
\[
                        [[b,c],c']\longmapsto b+(c-c').
\]
The two comparison points are in the same space with the same actual indices. A change of either representative cancels since the groups have exponent two. For a whole function use its reported host function. Both occurrences of (9.2) add the identical correction at each actual tag and side, so they cancel. This argument makes no simultaneous choice of comparison representatives for infinitely many entries. The result is the first-presentation label of the original frame. Evaluate the resulting own term by the preceding collapse. Externally the definition gives exactly the composition of the two value isomorphisms. It is a uniform parameter-free definition of each return isomorphism.

## 10. Why the compactness argument is uniform

The test for the flag in (3.1) and the arithmetic definitions of the tree shapes are fixed. The diagram tests quantify over one diagram, one hierarchy computation or one coded relation at a time. The ground record test verifies individual tables by their local clauses and the prescribed least choices. Its stage argument determines the length of a finite sequence while the formula remains fixed. Likewise the forest, sums and quotient recursions are tested on tables. Labels and their closures are tested by quantifying over a finite set with a prescribed enumeration. The interpretation of a selected atomic formula in the target uses (9.3), with Boolean computations for particular names already given. Evaluation in the first presentation uses a bound \(V_{\alpha_i}\) as the target of the partial collapses. All arguments with variable lengths above are given by single quantified set variables and fixed clauses.

There are two different sources of existence in these proofs.

* Whenever a particular diagram, hierarchy, actual product table, term dictionary or raw branch translation was obtained in a ZF parent, the proof gives its actual bounded form in the union. No Separation scheme for each of the individual lengths is needed for these witnesses.
* For the first-presentation evaluation in 9.4, the set of terms of a fixed stage is obtained by Separation on a bounding rank with stage and bound as parameters. The equivalence classes can be selected in a power set of this set by the one formula specifying a class, and their relations by the single atomic test. The eligible partial collapse maps are selected in the power set of the product with the bounding rank. The range of the predecessors at a possible missing vertex is selected by one further fixed formula. These are finitely many fixed Separation instances, including any fixed product and graph operations. An alternative presentation using a single existential isomorphism to the bounding rank requires the same existence argument. The interpreted reports and the final return map are class definitions. The only lists of reports required for one term are finite.

Consequently one can choose a standard \(q_*\) above the pure formula depths of this fixed finite list of Separation instances. Neither \(N\) nor \(i\) is an extra symbol of the final language. Stages enter as arguments and \(N\) is recovered once by the displayed pure formula. In particular no uniform definition of truth for the whole rank union is asserted. For \(N=0\) the argument works using full Separation. For every ordinary \(N>q_*+1\) it gives the same two first-order interpretation and return formulas in the structures with height \(\omega\cdot2\) and the restricted Separation of Section 6.

There is an independent check on this restriction. In a fixed finite approximation, the zero comparison point at every ordinary position of height one is specified by all the unary edge tests to leaves. If one has specified the zero comparison points for height \(l\), the comparison having the prescribed edge incidence against every such child is the zero comparison point at height \(l+1\). In external coordinates this sets every bit to zero. For a fixed standard \(N\) the iterated formula therefore gives all the zero comparisons at the roots of uniform height \(N\), without using a simultaneous table of those points. The marked identification gives the zero tag at each root. In \(M_1\), (4.1) then defines the missing selector on the low family of root halves. Separation for that choice of a formula fails. The length and depth of this recursive definition grow with \(N\), in agreement with the limited Separation just proved. There is no fixed transitive approximation of height \(\omega\cdot2\) asserted to satisfy all of \(\mathsf{ZR}\).

### 10.1. The models

For the height axiom alone the version imposing \(\forall x\,\exists n\in\omega\ (x\in V_{\omega e+n})\) already gives all the required displayed levels in the presence of \(\mathsf{ZR}\). One can in any event keep the initial-hierarchy requirements in the two extensions, since they hold in every approximation. Thus the witnesses below are also witnesses to non-tightness over the exhaustion-only formulation.

At \(N=0\), in the common forcing extension we have two transitive set structures satisfying \(\mathsf{ZR}+H_2\) with opposite answers to \(\Phi\) and the specified bi-interpretations. Take one countable elementary substructure of the two-sorted expansion with the graphs of the two external value maps on all representatives. The restricted graphs identify the internal interpretations with the two substructures. Collapsing the two well-founded extensional membership relations gives countable transitive models still satisfying these same sentences and isomorphism assertions. The existence of such a coded countable pair with these fixed formulas is \(\Sigma^1_2\). One real can give the relations, satisfaction predicates and graphs. Their verification is arithmetic except for well-foundedness of the two relations. By [Shoenfield absoluteness, Miller 20.2](https://people.math.wisc.edu/~awmille1/res/dstfor.pdf), existence descends to \(L\) and holds in the metatheory. The ordinal height after collapse is exactly \(\omega\cdot3\) by \(H_2\) and standardness of the integers.

For \(H_1\) take a two-sorted theory with the two pure membership relations and two extra graph relations. These graphs take representatives of the fixed interpretations to the corresponding elements in the opposite sort. Require totality on those domains, agreement exactly on equivalent representatives, surjectivity, preservation and reflection of membership, and agreement of the composites with the two fixed definable returns. These are finite first-order conditions on the extra relations. Require all of \(\mathsf{ZR}+H_1\) on both sides, \(\Phi\) on the first side and \(\neg\Phi\) on the second. Include the scheme that the unique flag integer on each side is greater than every fixed standard integer.

For any finite fragment choose a standard \(N\) exceeding all its numerical requirements and bigger by at least two than \(q_*\) and the depths of its requested Separation instances. The corresponding forcing construction gives a model of that fragment in the forcing extension of \(L\). Thus the fragment is syntactically consistent already in the metatheory, since a finite proof of contradiction would survive. First-order compactness and downward Löwenheim–Skolem give the required countable model of the whole joint theory. The interpretations and returns in the reducts have no extra symbols. No argument about external well-foundedness of this compactness model is made. Its integers are nonstandard on both sides.

In both cases start with the base theory on each side, the appropriate choice of \(\Phi\) or its negation and finite assertions giving the specified quotient structure and return isomorphism. Simultaneously close the two lists under translation of each listed axiom to the other side. Every axiom is true in its designated model by induction and the lists are computably enumerable. The theories prove the translated axioms and the return isomorphism sentences, hence are distinct bi-interpretable recursively axiomatizable extensions in the pure language.

## 11. Minimality for transitive models

Here is a direct proof of the lower bound which does not require matching all Scott ordinals in arbitrary models. Suppose \(M,N\) are transitive bi-interpretable models of \(\mathsf{ZR}\), and \(M\) has height \(\omega\cdot2\). In the joint structure with the two external value maps, mixed formulas translate to formulas in either sort. Indeed a parameter or variable in the other sort is replaced with a representative in the interpretation, evaluation in that direction is equality modulo the equivalence relation, and evaluation of a term in the opposite direction is the given return formula. In this transitive case the definable returns agree with the composites since a transitive membership structure is rigid. Thus Separation with mixed formulas on a set of either sort is available. One may use finite tuples of representatives throughout, encoding them by single sets.

The two actual \(V_\omega\)'s agree, with a mixed definable matching given by the ordinary finite membership codes and the common integers. To align the integers one can take the graphs matching two finite initial segments by their order, using a representative of the interpreted finite graph on one side. Equivalently use the interpreted natural-number recursion matching zero and successor through the indicated integer, on the interpreted domain modulo equivalence. These witnesses have finite length externally, even if their entries have high rank. For each **separate standard** \(n\) the equality of \(V_{\omega+n}\)'s and a mixed definable matching follow by induction. At a successor match subsets by agreement on the already matched members. Mixed Separation gives the corresponding subset on the other side. The matching is actual identity by transitivity. No single formula uniform in \(n\) is needed here.

Suppose \(N\) is taller, so \(X=V_{\omega\cdot2}^N\) is an \(N\)-set. In \(N\) let \(h(X)\) denote the wellorder of the isomorphism types of wellorders on subsets of \(X\), ordered by proper initial segment. Use equivalence classes of such coded wellorders, formed in a power set. This is a set construction with full Separation. Comparison of two wellorders follows by union of partial initial isomorphisms on their product. Each type has its initial segment isomorphic to the represented order by taking the types of successive predecessor segments. Every nonempty set of types has a least member by looking below one chosen member. Thus \(h(X)\) is a wellorder with no injection into \(X\), since an injection would code a copy of the entire order as one of its own proper initial segments. No identification with a von Neumann ordinal is used.

Take **any** internally wellordered \(N\)-set \(A\). For \(a\in A\) let \(n(a)\) be the least \(n\) with a representative of \(a\) in \(V_{\omega+n}^M\). This is one uniform mixed formula using the interpretation and rank tests. The representatives exist because the levels exhaust \(M\). Put \(A_n=\{a\in A:n(a)=n\}\). For each fixed \(n\), the slice \(A_n\) admits in \(N\) an injection into \(X\). Send \(a\) to the set of **all** its representatives in \(V_{\omega+n}^M\), formed in \(M\) by mixed Separation. This set belongs to the matched level \(V_{\omega+n+1}\). For this one \(n\) use the corresponding mixed matching and Separation on \(A_n\times X\) in \(N\) to obtain the injection as a set. There is no claim that the injections can be collected uniformly.

For each \(a\), its predecessors inside \(A_{n(a)}\) thus have a type \(\tau(a)\) in \(h(X)\). The relation specifying that type is uniform. It asks for an isomorphism of this slice segment to a representative of the given type on a subset of \(X\). The preceding separate argument gives existence for every \(n(a)\), since the integers are standard. Uniqueness follows from comparison of wellorders inside \(N\). Consequently mixed Separation on the bounded product in \(N\) gives the injection
\[
                      A\longrightarrow\omega\times h(X),
                      \qquad a\longmapsto(n(a),\tau(a)).
\]
This is impossible for \(A=h(\omega\times h(X))\). Hence \(N\) also has height \(\omega\cdot2\), and the external union of the finite-level identifications gives equality of the two transitive models.

Infinity, Pairing, Union and Separation in a transitive model ensure the existence of \(\omega\) and every \(\omega+n\). Its ordinal height is a limit by closure under successor. The least possible height is therefore \(\omega\cdot2\), and the next one is \(\omega\cdot3\). This proves the claimed minimality and explains why the compactness step in the first-height result is indispensable.

## 12. A different pair with the same complete theory

The following variant answers the elementary-equivalence part of [the MathOverflow conjecture](https://mathoverflow.net/a/507515). The models in Sections 1–11 witness non-tightness by disagreeing on a sentence. Here we seek two *different* models with the same complete theory and a parameter-free bi-interpretation between them.

**Additional conclusions.** The construction below gives a countable pair for \(H_1\) with nonstandard integers. The models are elementarily equivalent and bi-interpretable, yet there is no external membership isomorphism between them. For \(H_2\) one can take a countable transitive such pair. For every standard \(n\) the two ranks \(V_{\omega+n}\) are uniquely isomorphic by joint definable relations, allowing parameters. In the specified joint language the required quantifier depths grow linearly in \(n\), with a lower bound applying to arbitrary parameters from both structures. One can include the separate forests for failure of every internal finite Kinna–Wagner bound. For those forests see Section 15. The anonymous index introduced here uses one more raw coordinate at the first stage. No extra Suslin-tree forcing at a lower cardinal is needed.

### 12.1. The pair of copies

Continue to use the common first forcing \(P_0^-\) on \(\omega\) from 3.2, with the same cardinal parameters and the same constant flag test. Among those coordinates reserve one raw function \(z_*\) at \(\mu_0=\aleph_2^L\). Let
\[
 Z_*=\{z_*+w:w\in W_{\mu_0}\},\qquad
 E=Z_*/\ker\lambda_*,
\]
where \(\lambda_*:W_{\mu_0}\to\mathbf F_2\) is the ground binary projection from Section 4. Write \(E_u\) for the half with bit \(u\) relative to the actual raw generic \(z_*\). Its bit is used only in external descriptions. The two halves as sets, and the unordered pair of halves, have bounded rank. Every individual raw representative and the pair of halves are available by the ordinary support rules.

Use the remaining countably many initial coordinates for **two** copies of all the positions in 4.1. Call the formal components \(c=0,1\). Perform each later task of 4.2 simultaneously in both components, with the same cardinals. Do not assign different stage numbers or different public headers to the two components. Mark the orbit of \(z_*\) by a role of its own. Add to each marker role inside a component a further raw argument
\[
                    z_*+w_\tau,\qquad \lambda_*(w_\tau)=c .
\]
Use every such representative. All the ordinary and auxiliary raw sources of this role must come from formal component \(c\). The public header and the other arguments are exactly those of the one-copy role. In particular the header omits both \(c\) and any raw coordinate number revealing it. Thus an **actual** component is indexed by an element of \(E\), which can be tested by an orbit representative. The independent forests of Section 15, if present, need no component arguments and are shared. All genuine slots and all potential slots have the same cardinal bounds as before.

Use one ground template for the symmetric models. In formal component \(c\) use the value \(\theta=c\) throughout Sections 4–9. At \(*\) allow only raw flips of projection zero. The stage group never permutes the two formal components. In each component impose its own ordinary and auxiliary equations independently. There are no other link equations between the components. Include the raw origin at \(*\) in **every** frame and, equivalently, in every basic support. In particular a general action in the group can move this origin by a projection-zero flip, while a frame stabilizer fixes the actual raw function. Adding this one support slot preserves all preceding estimates.

Let \(M(G)\) denote the resulting template rank union at the ambient generic \(G\). Fix once in \(L\) a flip \(w_*\) with \(\lambda_*(w_*)=1\). Let \(\sigma\) be the ambient involution changing \(z_*\) by \(w_*\), interchanging corresponding positions of the two copies at **every** stage, and reindexing the markers accordingly with no additional marker flip. It fixes the flags and any shared independent forests. In particular at a component marker the star translation changes from \(w_\tau\) to \(w_\tau+w_*\), with projection changing from \(c\) to \(c+1\). This is just the required change of component for its other raw arguments. The incidences marked in (4.2) do not depend on \(\theta\). Thus \(\sigma\) preserves each marked subforcing, although it need not preserve the symmetric system. The tree rule operates at the transformed input by the same fixed ground prescription, even if the rule was built by a non-equivariant ground enumeration of names. Only the actual input and fixed ground prescription enter the tree evaluation.

Set
\[
             G^\eta=\sigma^\eta G,\qquad M^\eta=M(G^\eta)
                         \qquad(\eta=0,1).                       \tag{12.1}
\]
In particular use the **same** ground syntax, groups, lists of names and cutoffs with two generics. For any name \(\rho\), \(\rho^{G^\eta}=(\sigma^\eta\rho)^G\). The star origin of \(G^\eta\) is \(z_*+\eta w_*\). Formal component \(c\) in \(G^\eta\) lies over the actual half \(E_{c+\eta}\) in \(G\). Its ordinary raw functions, comparisons and auxiliary raw functions have exactly the same values as the corresponding functions over that actual half in \(G\). A new formal name for a marker whose slot has been correspondingly reindexed gives the same actual branch at the same actual input.

The two structures have the same actual raw orbits and halves at every position and the same true marker inputs with the same branches. The product point and comparison origins inside a fixed actual component agree, since \(\sigma\) only permutes their raw sources. The star origin is the sole exception. The tagging of the formal components in the template makes the calculation of Section 8 give
\[
       M^\eta\models \Phi(E_u)\quad\Longleftrightarrow\quad
                   u=\eta .                                     \tag{12.2}
\]
Here \(\Phi(e)\) asks for a selector at all ordinary roots of the component over the actual \(e\in E\). To refute a selector in the weak component, keep the star raw function and the other component fixed. Use the moves of Section 8 on a fresh root of that component. The new star arguments do not interfere with the raw or marker corrections. Likewise one retains the individual whole functions and excludes the opposite ones separately in each component. At an earlier rank the support lift protects the star raw origin, and all later lifting and finite-depth arguments proceed separately on the two copies. A depth stabilizer protects the indicated small positions in both components. The number of required additional positions stays finite. Thus the same finite-fragment or full Separation estimates hold.

### 12.2. Elementary equivalence over ground parameters

Any two dense ambient conditions can be made compatible by an automorphism \(v\) having trivial raw permutations and **zero projected changes at every raw coordinate**, including the star. First match raw overlaps and correct every projection by a fresh singleton, simultaneously in \(L\). Then correct the common image marker slots by independent difference rules. The projected action satisfies all equations at every head. The conjugate \(\sigma v\sigma\) has the same zero-projection property. Both \(v\) and its conjugate therefore preserve the template rank-union name by invariance of the pools. Hence \(v\) preserves the names of both \(M^0\) and \(M^1\) in (12.1). This use of the full group for homogeneity does not require \(v\) to be a member of a particular frame stabilizer.

Consequently the top condition decides each sentence about either model with any specified finite tuple of ground check parameters of bounded actual rank. Otherwise this compatibility would contradict opposite decisions. Applying \(\sigma\) interchanges the two decisions and fixes the check parameters. Thus
\[
         M^0\models\psi(\bar u)\quad\Longleftrightarrow\quad
         M^1\models\psi(\bar u)                                  \tag{12.3}
\]
for each pure formula and each tuple \(\bar u\) of such ground objects. This gives elementary equivalence in every sufficiently large finite approximation and in the transitive \(N=0\) construction. In particular it applies to every point of
\[
                         D=D_2=V_{\omega+2}^{\,L},
\]
the ordered ground domain on which the actual star functions are stored. The order of \(D\) is the common ground order of Section 1. Every point of \(D\) is a ground set by definition, regardless of whether one identifies \(D\) with the entire corresponding rank of a model. In fact the initial raw forcing adds no subsets of \(D_1\), the symmetric marker calculation introduces none, and (5.2) preserves these ranks.

### 12.3. One template for the two presentations

Write \(\varepsilon\) for the index of the host \(M^\varepsilon\) and \(\eta\) for the target. For self-evaluation \(\eta=\varepsilon\), and for interpretation \(\eta=1-\varepsilon\). The following table is useful in verifying that the formulas are parameter-free.
\[
\begin{array}{c|cc}
  &\text{self}&\text{opposite}\\ \hline
 \text{test on displayed star origin }z
    &z\in Z_*,\ \Phi(\bar z)&z\in Z_*,\ \neg\Phi(\bar z)\\
 \text{actual half for target component }c
    &\bar z+c&\bar z+c\\
 \text{target sign in that component}&c&c\\
 \text{host sign at that actual half}&c&1-c .
\end{array}
\]
All tests in this table take place in the host. In particular neither \(\eta\) nor \(\varepsilon\) is an input to the formula. For a displayed star representative satisfying its row of the table,
\[
                      z=z_*+\eta w_*+b,\qquad
                        \lambda_*(b)=0                          \tag{12.4}
\]
in the labels of the original \(G\). Conversely every such representative is possible. The template action on the star has displacement \(b\). Thus the star test gives exactly the extra condition for a template label relative to the generic \(G^\eta\).

Use the same stage-\(i\) template frame \(S\) for either type of presentation. In formal component \(c\) test all ordinary and auxiliary entries at the actual component \(\bar z+c\). In particular each true component marker of formal star translation \(w_\tau\) uses the argument \(z+w_\tau\). Its actual half is \(\bar z+c\), including when \(c=1\). The projection test on \(w_\tau\) belongs to the ground template. On a marker for the star orbit itself any star translation is possible. The converse frame argument of 9.1 chooses the one common star shift \(b\), then interpolates in each component independently. It finally chooses the marker masks at their individual displayed inputs. This yields a single ground action. Equal labels force the same formal star displacement by freeness. The correction of marker masks at a single generic in 9.1 therefore applies verbatim.

All tests on points, sums and functions use Sections 9.1 and 9.2 at the indicated actual component. In the mixed case the two signs there are opposite, so the test on the target orientation uses (9.1) with target \(c\). The identity of the two *actual* point origins inside that component is exactly the fact needed for the vector-sum convention on \(B_s\oplus C_s\). A formal bit \(a\) or \(d\) of a tag or side is internal to the template component. The interchange \(\sigma\) does not complement either of those bits.

### 12.4. Relative actions, including the whole functions

This is the point at which switching a formal component or adding the odd shift twice would give an erroneous test. All relative actions \(g\) of a term and all reference actions \(h\) are actions in the **one template**. They are read in the same generic \(G^\eta\). Their star displacements \(b_g,b_h\) have projection zero. With \(z_h=z_*+\eta w_*+b_h\), the tested star entry for \(hg\) must be exactly
\[
                        z_h+b_g .
\]
The image slot \(g\tau\) of a component marker has formal star translation \(w_\tau+b_g\) and the same formal component \(c\). Its star input under the reference is \(z_h+b_g+w_\tau\). This is the correct input to the \(g\)-mask in the composition test from (4.3). No further application of \(\sigma\) belongs in this test. All other raw or product displacements compose with the same rule as in 9.3, preserving the actual component. A reference may have to include a different marker slot at \(g\tau\). It need not include a whole orbit of slots.

For the whole-function computation, in a specified component and block suppress \(m,n\). Write \(r_g,r_h\) for the two tag shifts and \(\delta_g(a),\delta_h(a+r_g)\) for the source-indexed pair changes in their order of application. Starting at formal \(a,d\), set
\[
 A=a+r_g+r_h,\qquad
 D'=d+\delta_g(a)+\delta_h(a+r_g).
\]
These are the **actual** final tag and side bits. Let \(w_{g,a}\) be the common ground mask of (4.7) with \(\theta=c\). On the target side one has, at the indicated final argument,
\[
 (hg F^c_a)(n,D')=(hF^c_{a+r_g})(n,D')+w_{g,a}(n).
\]
Here the \(F\)'s are in the same template and the arguments are the corresponding actual pair elements. The difference \(w_{g,a}(n)\) is the same on both elements of the pair, so permuting them by \(h\) preserves that difference. Passing to the host in the opposite presentation adds \(AD'\) to **both** sides' function entries by (9.2). These copies cancel. The relative test is therefore simply comparison to the reference function at \(a+r_g\) with the mask \(w_{g,a}\). The comparison at one displayed top, by contrast, uses \(R\) at its actual tag and pair element, together with the formal offset \(cad\) of the frame. Conflating the actual and formal offsets would fail under a tag or pair move.

The atomic test uses the original stage groups of the one template and the original ground name codes. Under a reference \(h\), its external verification takes
\[
                        G'=h^{-1}(G^\eta\restriction P_j).
\]
This is a \(P_j\)-generic since \(\sigma\) preserves \(P_j\). The raw compatibility correction fixes the displayed star coordinate exactly and makes zero-projection corrections on the other unsupported positions. All protected marker inputs, including that star input, are fixed. Section 9.3 now proves that equality and membership have their intended meaning for the target \(M^\eta\). A formal orbit label at the actual component \(E_u\) is realized as an object of the target at template component \(u+\eta\). We have not required \(g\) to extend to a target-stage action at any later frame.

### 12.5. The return test across two formal component numberings

In a term being parsed inside the other interpretation, the stage and ground syntax are read by check names as in 9.4. The canonical diagram for a *formal name* is ground data and returns literally unchanged. It is the origin's **value** that is read through \(G^\eta\). The two operations must be distinguished.

A star point reports as the actual raw function itself, using the star origin and any permitted ground translation as an auxiliary term. A translation of odd parity is allowed in the **name for a translated point**, although a realizing group action on the star always has even parity. This allows reports on both halves. Other raw and marker values are likewise reported by actual arguments and actual inputs. In particular when the inner target numbers an actual component by \(c\), the intermediate structure numbers that same component by \(c+1\). In reporting an intermediate product \(b'\) one must choose the auxiliary term over its actual half of \(E\). One must **not** require equality of its formal component number to that of the inner term. That would report a point of the other copy.

With this convention the comparison components of \([[b,c_1],c_2]\) are in the same actual comparison space. The returned point is \(b+(c_1-c_2)\) as before. The two whole-function corrections use the same actual tag and pair element and have zero sum. For marker reports the formal slot of an auxiliary term may differ between the two templates, but the reported branch is at the given actual input including the actual star argument. Thus every reported entry satisfies the original self-presentation tests. The first-presentation bounded collapse of 9.4 supplies the return. This verifies the agreement of the composite with the pure return formula on all representatives.

We have a single interpretation formula and a single return formula valid in both directions and for all permitted approximations beyond a fixed threshold. The tests for \(\Phi(e)\) used in the star criterion use the previously defined low spaces and do not mention either interpretation. All extra separation requirements in this section are for finitely many fixed formulas, so Section 10 applies unchanged after increasing its threshold.

## 13. A countable elementarily equivalent pair with no external isomorphism

Use the two membership sorts and value relations \(J_{01}(t,y)\), \(J_{10}(u,x)\), where \(t\) is in sort 0 and represents \(y\) of sort 1, and \(u\) is in sort 1 and represents \(x\) of sort 0. Call this the joint language. Include the assertions of Section 10.1 that the graphs have the right kernels, membership, surjectivity and composites. There are no selector predicates in this language. All uses of \(D\), the ground order, the star orbit and \(\Phi(e)\) abbreviate fixed formulas.

Every joint formula translates into either pure sort. For example, to read it in sort 0, replace a variable of sort 1 by a term in sort 0. A \(J_{01}\)-atom becomes the equivalence test on the supplied terms. A \(J_{10}\)-atom becomes the definable return test, since the variable representing its first argument now represents a term for sort 0 inside the interpretation of sort 1. The membership and equality atoms use the ordinary interpretations and the quantifiers have their domain guards. This verification explains the need for the assertion about agreement with the composites. The translation of a parameter-free formula is parameter-free. Joint Separation is consequently available for fixed formulas in the large finite approximations and for every standard formula in the compactness model.

### 13.1. The common domain and a first-order obstruction

Let \(I_0(x,y)\) match the hereditarily finite sets in the two sorts by comparing \(y\) with a term for the check name of the actual \(x\), as in 9.4. The test is uniform. A presentation avoiding the ground names asks for a finite table on the transitive closure of \(\{x\}\) associating to each vertex a representative in the first sort of the corresponding element of the second sort. Require that its interpreted predecessors be exactly the entries for the members of that vertex, up to interpreted equality, and that the last entry represent \(y\). In the transitive approximations either test is exactly equality on the actual hereditarily finite sets. Inductively \(I_{n+1}(x,y)\) requires \(x,y\) to be in their respective \(V_{\omega+n+1}\)'s, with every member of \(x\) matched to a member of \(y\) by \(I_n\) and conversely. On the indicated finite ranks of transitive structures this test holds exactly when the two sets are actually equal. Outside the common portion of the ranks it simply fails.

In particular \(\pi=I_2\restriction(D^0\times D^1)\) is the actual identity on the common ground domain of the star functions. This test is independent of \(N\). Let
\[
                   S(x)\quad\Longleftrightarrow\quad
                         x\in Z_*\ \land\ \Phi(\bar x)
\]
be a pure predicate on individual binary functions. In every approximation \(S\) is inhabited in both sorts. The two sets of functions satisfying it are disjoint halves by (12.2). Ordinary evaluation on the actual ground domains gives the single joint sentence
\[
       \forall x,y\ \left[S^0(x)\land S^1(y)\ \Longrightarrow\
            \exists d,e\,
              \bigl(\pi(d,e)\land x(d)\ne y(e)\bigr)\right].        \tag{13.1}
\]
The bit comparison can be expanded as the two possible cases of the standard zero and one. No statement of external finiteness or smallness of the difference set is being transferred.

### 13.2. The compactness and omission argument

For \(H_1\) include the base theory, the interpretation and return assertions, and the requirements that the flag exceed each standard integer as in 10.1. Replace the former opposite answers to \(\Phi\) by the following scheme and assertions.

* Require equivalence of the two relativizations of every pure sentence. For every pure formula \(\rho(v)\) include
\[
 \forall d\in D^0\ \forall e\in D^1\
          \bigl(\pi(d,e)\longrightarrow
                    (\rho^0(d)\longleftrightarrow\rho^1(e))\bigr).
                                                               \tag{13.2}
\]
  It would suffice to require agreement for those \(\rho\)'s that define a unique point of \(D\).
* Require each \(D\) to be internally wellordered by its specified order and \(\pi\) to be an order isomorphism. Include that \(I_0\) is a membership isomorphism on \(V_\omega\), the existence of an \(S\)-function on each side, and (13.1).
* Include the rank-complexity denials proved in Section 14, and the optional Kinna–Wagner sentence in Section 15 if desired.

Every finite fragment is realized for sufficiently large \(N\) in the forcing constructions. In particular (13.2) holds by (12.3) **for all points of \(D\)**. A forced counterexample at an unspecified point could be strengthened to one at a ground point, since the domain itself is ground. Use compactness and take any complete consistent extension of the joint theory.

Omit the one partial type
\[
 \{d\in D^0\}\ \cup\
 \left\{\neg\left(\rho^0(d)\ \land\
        \forall e\in D^0\bigl(\rho^0(e)\rightarrow e=d\bigr)\right)
                         :\rho\text{ a pure formula in one variable}\right\}.
                                                                    \tag{13.3}
\]
The type asks to omit points of the first ground domain that cannot be singled out by pure parameter-free definitions. To check nonisolation, consider a consistent joint parameter-free formula \(\psi(d)\) which implies \(d\in D^0\). The realization set of \(\psi\) can be formed by Separation on \(D^0\), by the translation just proved. When nonempty it has a least member. Being that member is a joint parameter-free definition and therefore translates to a pure parameter-free definition in the first sort. Thus \(\psi\) is consistent with failure of a requirement of (13.3). This argument works over any completion of the theory.

By the countable omitting types theorem there is a countable model omitting (13.3). Equivalently run a Henkin construction, requiring that each new constant of the first sort be outside \(D^0\) or be its uniquely defined point for some pure formula. To see that this extra requirement is dense, in the current finite conjunction existentially quantify all the other new constants and use the preceding least-point argument on the resulting one-variable formula. The usual consistency decision and existential witness steps can be interleaved with these countably many dense requirements. In the relational language every point of the resulting Henkin model has a name.

In this countable joint model, every external membership isomorphism \(f\) of the first sort onto the second would satisfy \(f(d)=\pi(d)\) for **every** \(d\in D^0\). Indeed each such point is uniquely defined there by a pure formula, and the corresponding point is uniquely defined by the same formula in the second sort by (13.2) and the bijectivity of \(\pi\). Now take an \(S\)-function \(x\) in the first sort. Its image \(f(x)\) is an \(S\)-function in the second. Preservation of the membership definition of function evaluation and of the two bits gives \(x(d)=f(x)(\pi(d))\) for all \(d\), contradicting (13.1). This proves external nonisomorphism, with no definability requirement on \(f\). The omission step concerns only the inputs of the functions. It makes no claim that the generic functions or the elements of a chosen parity half are themselves individually definable.

### 13.3. The transitive variant

At \(N=0\) use the same construction. After the countable-elementary-substructure and collapse procedure, \(\pi\) is still actual identity on the two displayed domains. This follows immediately from the pure finite-level description of \(I_2\) in 13.1 and well-foundedness. In a transitive pair any membership isomorphism would be identity by induction. It would have to preserve \(S\), so (13.1) rules it out. Here no omission of a type is needed. The first-order elementary-equivalence scheme and (13.1) transfer with the graphs under collapse. Include them in the countable-code assertion of 10.1, together with the recursive scheme from Section 14. Satisfaction of these additional schemes is arithmetic in the coded satisfaction predicates, so the same absoluteness argument gives the countable transitive pair in the metatheory.

## 14. Linear growth of the depth of the rank comparisons

Use the two membership relations and the two value relations as the joint relational language, with terms of an interpretation coded by single sets. The depth here is ordinary first-order quantifier depth after expanding abbreviations. Parameters are allowed, including arbitrary finite tuples from **both** models. We do not claim any absolute lower bound in a language enlarged by new primitives for the rank comparisons themselves.

For each standard \(n\), \(I_n\) of 13.1 is an isomorphism on the two \(V_{\omega+n}\)'s in the final pair. For the successor induction, given a subset of the first matched level, separate the subset of the second level consisting of the points matched to its members. Do the same in the reverse direction. Existence follows from joint Separation on the two sets and uniqueness from Extensionality. The maps extend each other, by induction starting with the hereditarily finite matching. Any two joint definable isomorphisms on the same rank, even with parameters, agree. The disagreement set exists by joint Separation. A membership-minimal disagreement is impossible since every member already has the same image under the two maps. For the nonstandard models this uniqueness concerns **joint definable isomorphisms**. It does not presume external well-foundedness of a rank in those models.

The formulas \(I_n\) give an upper bound \(2n+O(1)\) on quantifier depth. At one step the old formula appears under two more quantifiers in each direction. Rank restrictions can use the two levels as parameters, or the usual unary numeral definitions with depth at most \(n+O(1)\) and a fixed hierarchy test. The latter restrictions can be placed in parallel by conjunction. Translation to a host language adds only a fixed amount of depth.

### 14.1. Precise lower bound

First use a **pure host** formula \(\varphi(x,t,\bar p)\) of depth \(r\), with \(t\) a host term for an object of the opposite structure. The graph on the ranks is tested on all representatives of elements of the target rank. A graph defining an isomorphism in the joint language has this property after translation. For the graph-of-a-function coding and the ordinary untagged product values of Section 4 one obtains
\[
      n\ge 4r+13\quad\Longrightarrow\quad
      \text{no parameter instance of }\varphi\text{ defines such an isomorphism}.
                                                                    \tag{14.1}
\]
For a different fixed coding of the points a different constant multiple of \(r+1\) suffices. We first prove (14.1) in the transitive \(N=0\) case and in every sufficiently large standard \(N\) approximation for each fixed \(r,n\). We may work in the template host \(M(G)\) with the opposite target \(M(\sigma G)\). Interchanging the two generics proves the same assertion for the other host.

In the present coding each input to a stage-zero raw function lies in \(D_2\), so has rank at most \(\omega+1\). Its ordered pair with a bit has rank at most \(\omega+3\), and the function graph at most \(\omega+4\). The star component and the ordinary leaf index are attached by the marker relations, not stored inside the value of an ordinary point. A half of a space of such points costs at most one more rank, and the graph of a function on \(\omega\) of such halves at most three further ranks. Thus an ordinary point at height \(h\) has rank at most
\[
                               \omega+4+4h .
\]
In particular for \(h=r+2\) it lies in \(V_{\omega+n}\) under the bound (14.1).

Suppose a condition and a tuple of parameter names give a contrary instance. We can arrange that all the host parameters are names from one finite stage \(i\). Indeed choose the witnesses in a generic and then a condition by the truth lemma for these particular names. There is no bound in advance on \(i\). All names for members of the named rank union can be taken from its displayed pools. In the transitive approximations an isomorphism of the two transitive membership structures at the indicated rank must take each set to itself by well-founded induction. Hence the condition forces identity on the given ranks wherever the alleged isomorphism is defined. This assertion about the full graph is used once to get a positive instance and to ensure functionality. We will transport only the formula \(\varphi\) for that instance.

Choose an ordinary root in a physical component whose comparison has not appeared by \(i\), of height greater than \(h\). For \(N=0\) take a sufficiently large \(m\), and for \(N>0\) take \(N>h\) and any fresh \(m\). Symmetric scheduling means the whole root is still invisible in either copy. Choose a descendant \(s\) of height \(h\) in that root. Let \(x=b_{s,0}\) be its actual ordinary product origin. It is in both ranks and all its actual coordinates are at stage zero.

In the host choose a term \(t\) of **target stage zero** for the same ordinary point. Use the template name of its origin, normalized into the initial pool by (5.1), and an initial frame containing the star, this ordinary point, its ancestors, the associated low origin and raw tag as required. No descendant of \(s\) is displayed. The formal component number in this target frame is the one for the given actual component in \(\sigma G\), so it is complementary to its formal number in \(G\). Take the target identity label, with the displayed star origin \(z_*+w_*\). In the mixed presentation use the ordinary and comparison origins at each displayed ordinary position. The entry at \(s\) is
\[
                              [b_{s,0},c_{s,0}].
\]
The host name of this tuple may require high stages even though its formal target stage is zero. Choose a finite \(j\ge i\) large enough for all the required comparisons, ground codes and the actual host tuple, and take its host name in the pool at \(j\). This is possible by (5.1), which is equivariant and preserves the forced value. The displayed formula for the label shows its legality and value in every common generic. There is no dependent family of arbitrary choices of labels here.

At \(j\) only finitely many children of \(s\) have visible comparisons. Fix an invisible one \(s(k)\). Strengthen the contrary condition to a dense-presentation condition \(p\) forcing \(\varphi(x,t,\bar p)\), writing \(\bar p\) for the parameter names. The following action \(g\) is admissible in the host at \((j,r)\).

* It is the identity through \(i\), including the whole initial raw block, every actual ordinary and auxiliary point, the star, and all the old markers. In particular it fixes the supplied names for the parameters.
* Give the ordinary comparison at this particular \(s\) the vector shift \(h_s=\mathbf e_k\), supported on \(\{k\}\), and give every other ordinary comparison zero. Its parity is zero, so the edge to its parent is undisturbed. Its only nonzero outgoing demand is at the invisible \(s(k)\) of height \(r+1\).
* On the visible auxiliary comparisons use \(k_{\gamma,d}=dH_\gamma\), that is, \(z_\gamma=0\). There are no tag or pair shifts. At a copy above \(s\) this means the appropriate shift on the second side. No affected auxiliary comparison was present by \(i\), since its ordinary source must precede it. The visible equations hold. In particular a visible auxiliary child above \(s(k)\) would require that ordinary child to be visible already. At padding and at tops the prescribed sums and parities are zero.
* On the involved higher raw coordinates realize each prescribed projection by a flip outside the domain of that raw condition in \(p\). This is possible even for \(\mathbf e_k\), by the singleton projections arbitrarily high. All permutations are trivial. Adjust the finitely many common marker overlaps above \(i\) by their common-input rules. This is allowed on the enlarged ambient forcing as well. The actions above \(j\) need no further equations.

This gives \(gp\) compatible with \(p\). The vector \(\mathbf e_k\) meets the full reserve bound for the host formula. By (6.1),
\[
                       gp\Vdash\varphi(x,gt,\bar p).
\]
Here \(g\) fixes the host point \(x\). The modified host term \(gt\) has unchanged ground name, frame, star and ancestors, and entry at \(s\) now equal to
\[
                           [b_{s,0},c_{s,0}+\mathbf e_k].
\]
It represents the **different** target point \(b_{s,0}+\mathbf e_k\).

To check this last assertion at the target stage of the term, use a template transformation at **stage zero of \(\sigma G\)**. In the target's formal component for the given physical root, give every ordinary raw leaf below \(s(k)\) projected bit one. At all other ordinary leaves use zero. The child parity changes by one, the vector at \(s\) changes by \(\mathbf e_k\), and all ancestors remain unchanged since this vector has parity zero. In particular (4.4) still holds with all raw tags fixed. Keep the star and pair coordinates fixed. At every affected auxiliary leaf pair take zero on the first side and the new ordinary shift on the second. Their sums obey the required equations. The raw moves and induced marker reindexings therefore give a legal transformation at the stage of the target name. No displayed descendant prevented this move. It yields exactly the stated lifted label and hence the stated target point by the term-value rule. This verification is uniform over the common generic. One does **not** apply \(g\) as a global automorphism of the opposite model or assert that the target-stage transformation lifts through future comparison stages.

A common strengthening now forces two positive graph instances with the same source point and different target points of the indicated rank, contrary to functionality below \(p\). This proves (14.1).

### 14.2. Parameters, quantifier counts and transfer

For every joint formula of depth \(q\) its translation to the host has depth at most \(q+C\) for a fixed standard \(C\). Each atom uses a fixed equality, membership, evaluation or return test. A quantifier over the opposite sort becomes a single quantifier over term codes with a fixed domain guard. Boolean operations take maxima, so induction gives the bound. Free parameters of the opposite sort are replaced by chosen host representatives and introduce no further quantifiers. Thus for any joint formula \(\psi(x,y,\bar z)\), including arbitrarily many parameters, the condition
\[
                            n\ge4(q+C)+13                        \tag{14.2}
\]
excludes an isomorphism on the ranks defined by this formula. More sharply one can replace \(q+C\) by the actual computable depth of its chosen pure translation. If a fixed convention for a quotient uses a canonical representative, one may first translate its graph back to the original terms by the fixed equivalence and canonical-representative test.

For a fixed standard formula and integer \(n\) the denial of any such parameter instance is a single joint sentence. Add the denials for all indicated pairs of formulas and integers to the compactness theory. One can include the pure host denials (14.1) in both directions as well. In checking a finite list, take \(N\) larger than all the required heights and above the fixed threshold for the term and return tests. The preceding proof then applies simultaneously. The denials hold in the countable model obtained by omission. In the transitive construction the same denials hold for every \(n\) in the original pair and transfer to the countable pair by elementarity and the coded-model argument. Together with the upper bound this proves the asserted linear growth. The quantifier-depth qualification matters here. The argument makes no claim that the number of quantifier alternations in an arbitrary equivalent formulation has the very same bound.

## 15. Including failure of every internal finite Kinna–Wagner bound

Write \(\operatorname{KW}^{\rm wo}_i\) for the assertion that each set injects into \(\mathcal P^i(Z)\) for a wellorderable \(Z\), using an iteration table of length \(i+1\). This convention includes wellordered bases whose order types need not be actual ordinals in the rank union. The assertion to be added to the models of Sections 10 and 13 is the **single sentence**
\[
                              \forall i\in\omega\
                                           \neg\operatorname{KW}^{\rm wo}_i .
\]

At each positive stage \(i\) include a countably infinite family of disjoint trees of height \(i\), with branching \(\omega\). Give each leaf its own fresh raw coordinate at \(\mu_i\) with the binary projection. Mark the raw orbits with the ground leaf indices. Use the same products and parity as in Section 4 at each nonleaf. Write \(X_i\) for the union of the points at the roots of this extra forest. There is no link to any of the comparisons, tags, auxiliary choices or star coordinate. In Section 12 use one shared forest with \(\sigma\) the identity on it. Allow all simultaneous ground shifts of its raw coordinates and their induced reindexing of marker slots. Only finitely many positions in this extra forest are protected by a basic support. A protected leaf requires zero actual raw flip, a nonleaf zero projected vector, and each protected marker requires its raw inputs to be protected. The mandatory fixing of **comparison** raw origins does not extend to the extra leaves.

This modification preserves the stage bounds since the larger raw product still has size \(\mu_i\) in \(L\). Increase the finite cutoff margin at stage \(i\) to cover the \(i\) product levels and all their ordinary tuples, for example by requiring \(\alpha_i>\omega+\xi_i+1000(i+1)\) for \(\mu_i=\beth_{\xi_i}^L\). The old actions in 5.2 can act trivially on the new forest. In Section 6 new raw overlaps there can be corrected with zero projections. In the label tests use actual points and actual parent-child incidence on this forest in both presentations, with ancestor closure and the same interpolation as before. They return unchanged. The same arguments for the first-presentation stage bound apply because only finitely many forests have appeared at a given stage. The normalization and evaluation tests remain fixed formulas. Likewise the action of 14.1 can leave every added position unchanged. Correcting marker overlaps has no effect on the raw points named in that proof.

For completeness, fix \(j\ge i\), and work with ordinary forcing at \(P_j\) and a hereditarily symmetric name \(\tau\) for a member of \(\mathcal P^r(\zeta)\), where \(\zeta\) is an ordinal and \(1\le r\le i\). Membership in this type for a given object is absolute between transitive models containing that object and the ordinal, by finite induction. Given a name with this type only locally, intersect its coefficients with the Boolean value of the type assertion so it names the empty set otherwise. This restriction preserves its supports and hereditary symmetry. For a shift \(g\) of the extra forest alone, using only the induced marker reindexing, write \(\pi_t(g)\) for its displacement vector at a nonleaf \(t\) and its entire raw flip at a leaf. Let \(S_\tau\) be the finite list of support positions in the extra forest, including all raw inputs of its protected markers. The support reduction is
\[
 \left(\forall t\in S_\tau\quad
               \operatorname{ht}(t)<r\Longrightarrow\pi_t(g)=0\right)
                     \quad\Longrightarrow\quad
                      \Vdash g\tau=\tau .                         \tag{15.1}
\]

For \(r=1\) an alleged difference yields a condition \(p\) deciding opposite membership of some ground ordinal in \(\tau,g\tau\). On each unprotected leaf use a shift agreeing with \(g^{-1}\) on its condition domain and correct to binary projection zero at a fresh point. On each protected leaf use the identity, as does \(g^{-1}\). All higher displacements of the new shift are zero. Correct the remaining common marker overlaps between the new image of \(p\) and \(g^{-1}p\) by independent flips. Protected marker slots are fixed with their raw inputs and need no correction. The resulting action fixes \(\tau\) while making these two images compatible, a contradiction. Extra marker flips are permitted in this base step.

Suppose (15.1) holds at \(r\) and that \(g\) vanishes on \(S_\tau\) through height \(r\) for a name of type \(\mathcal P^{r+1}(\zeta)\). From a difference take a dense condition \(p\) forcing opposite membership decisions about a hereditarily symmetric \(\gamma\) of type \(\mathcal P^r(\zeta)\). It can be selected from the member names of the positive side and restricted to that type as above. Begin with \(g^{-1}\). Preserve its exact action on all raw inputs of the finitely many markers in \(p\), on all positions of \(S_\gamma\) below height \(r\) and on the positions of \(S_\tau\) through height \(r\). Correct the remaining positions of \(S_\tau\) in increasing order of height. If the current vector at one such node has a bit to be changed, the corresponding child has height at least \(r\ge1\). That child is neither a protected lower position of \(\gamma\) nor already fixed in \(S_\tau\), since in the latter case its parity would have been zero. Change its parity by choosing cofinitely many of its children whose subtrees avoid the finitely many retained proper descendants and previously fixed positions. Toggle every raw leaf below the chosen children by a fresh odd singleton outside its raw condition domain. This changes the desired parity by the cofinite rule. Distinct child corrections have disjoint subtrees, and all corrections may be made simultaneously in the ground product. There are only finitely many positions of \(S_\tau\) to treat.

The new shift \(h\) fixes \(\tau\), and \(hp=g^{-1}p\) since the marker arguments of \(p\) retain their entire shifts and the raw changes on its condition domains have not changed. There are no additional marker flips this time. By the induction hypothesis \(gh\) fixes \(\gamma\) up to forced equality, so \(h\gamma=g^{-1}\gamma\) up to forced equality. Apply \(h\) to the decision about \(\tau\) and \(g^{-1}\) to the one about \(g\tau\). They contradict each other under this same condition, proving (15.1).

If some parent \(W_{\theta,j}\) contained an injection \(f:X_i\to\mathcal P^i(\zeta)\), take a supported name and a condition forcing the assertion. Here the assertion that every value has the indicated type is absolute by the preceding observation. Choose an extra root untouched by the support of \(f\), and strengthen the condition to decide the image of its origin by a hereditarily symmetric name of the indicated type. Such a name is available from the subnames of the function graph. Choose one child subtree missing all lower support positions of the image name and all raw inputs of the condition's markers. Change its parity by toggling every leaf below it on a fresh position outside the condition domain, including the child itself if it is a leaf. This fixes the condition and function name, and by (15.1) fixes the image name up to forced equality, yet moves the origin to a different point. This contradicts injectivity.

An injection in the union over a wellorderable base and a wellorder of that base would lie in a common sufficiently late parent. Every subset of the domain in that parent occurs in the union by its rank bound. The parent thus sees an actual wellorder and by ZF can transport the injection to an ordinal base, already excluded. The case \(i=0\) is excluded by \(X_1\) and singletons. Every standard finite approximation has all these extra forests and all the individually bounded power tables. Hence it satisfies the one displayed sentence. Including that sentence in the compactness construction gives the denials also for nonstandard internal integers. Its preservation under the elementary substructure and absoluteness argument for the transitive construction is immediate.

## 16. Countably many elementarily equivalent models

The countable version works with a change to the schedule for the transitive case. I give the changes relative to Sections 12–15. The resulting countably infinite family is maximal in cardinality among families of pairwise nonisomorphic models bi-interpretable with one model by parameter-free interpretations in a countable language. Indeed that one model admits only countably many finite tuples of formulas for interpretations.

### 16.1. Rows and the height issue

Use public rows \(k\in\omega\). In each row install its own star coordinate \(z_{k,*}\), two anonymous components over its two halves \(E_{k,u}\), and a full copy of the construction using separate raw sources. For \(N\ge3\) use \(H(k,m)=N\) and \(J(k,n)=N\). For \(N=0\) take
\[
                     H(k,m)=k+m,\qquad J(k,n)=n .
\]
Here \(m,n\ge1\). Equivalently partition the old roots of heights \(1,2,\ldots\) into countably many infinite subsequences and assign one subsequence to each row.

Using height \(m\) independently in every row at \(N=0\) would break the proof of Section 6. For a fixed permitted depth \(r\), it asks for protection of all the raw tags at heights at most \(r+1\) and certain individual pairs at total heights at most \(r+1\). That would mean infinitely many protected origins. With the displayed height rule both
\[
 \{(k,m):H(k,m)\le r+1\},\qquad
 \{(k,m,n):H(k,m)+J(k,n)\le r+1\}
\]
are finite, as needed. At positive \(N\) both lists are empty for all permitted \(r\). Every row still has infinitely many roots, arbitrarily high in the transitive construction. The avoidance arguments of Section 8 apply row by row. The initial rank estimates still hold because in the transitive case each individual product tree has finite height and all these products together fit below the first cutoff \(\omega\cdot2+d_0\).

Retain a countable ground enumeration of all raw coordinates at stage zero. The positive tasks are now indexed by the row as well. At each task perform the corresponding item in the two copies **of the indicated row**, keeping all prerequisites from 4.2. Each item has finitely many prerequisites, so the schedule of length \(\omega\) exists. Only finitely many tasks and rows are involved in visible comparisons by any stage. Every role includes its public row and, within a component, its additional star argument as in 12.1. Never include the component bit or the raw source number identifying it. Use the same one family of independent forests from Section 15, with no row argument or star. The flag is common. All other cardinal and rank estimates apply unchanged.

Use a single ground template with parameter \(c\) on formal component \(c\) of each row. All star shifts are even. Restrict a support or frame to the finitely many rows it uses, adding the actual star raw origin at each such row. Use includes a marker involving that row and a protected star point itself. Perform the old finite closures in each row separately. Every obligatory visible comparison has its row included. Intersections and normality follow as before, since no group action interchanges public rows. Unmentioned star coordinates can be shifted by any even translation. In the atomic test every marker slot of the test condition is included in the reference, so its row and star are protected there. For an unmentioned star in the raw condition the compatibility proof corrects the overlap to projection zero exactly as at an unmentioned ordinary leaf. The analogy applies only to the overlap correction. The star is never moved to another raw coordinate in a template action.

### 16.2. Bit changes, presentations and returns

Put \(B=\bigoplus_\omega\mathbf F_2\), regarded as the standard finite subsets of \(\omega\), with addition by symmetric difference. For \(g\in B\) denote its characteristic bit in row \(k\) by \(g_k\). Apply the involution of 12.1 in the rows with \(g_k=1\), and the identity elsewhere. Call the resulting transformation \(\sigma_g\). It preserves every marked stage and satisfies the group law because the different row changes commute. Work with
\[
                 G^g=\sigma_g G,\qquad M^g=M(G^g).
\]
Only one collection of ground pools, for the single template, must be constructed in choosing all the cardinals. Passing to the conjugate names has no effect on their stage bounds. The relative position of the formal and actual components is
\[
  \text{formal }c\text{ in row }k\text{ of }G^g
                       \quad\longleftrightarrow\quad E_{k,c+g_k}.
\]
At that same actual half the parameter in \(M^h\) is \(c+g_k+h_k\). Thus the test for an origin \(z\) of the \(g\)-target in the \(h\)-host is precisely
\[
         z\in Z_{k,*}\ \land\
         \bigl(\Phi_k(\bar z)\ \longleftrightarrow\ k\notin g+h\bigr).
\]
Here \(\Phi_k\) is the row's root selector predicate in the host. Formula (12.4) becomes \(z=z_{k,*}+g_k w_*+b\), with \(\lambda_*b=0\). In each row belonging to \(g+h\) use the second presentation of 12.3. In all other rows use the first presentation, with direct actual points and functions. The tests deciding which presentation to use refer just to membership of \(k\) in the single finite set \(g+h\). They are fixed formulas with this set as an extra argument. For each fixed standard pair it can be defined by a parameter-free formula.

Relative actions and reference actions still live in the one template read at \(G^g\). Their projected changes at every star have bit zero, including rows changed by \(\sigma_g\). Thus the reference input of a marker at row \(k\) is
\[
                 z_{\text{ref},k}+b_{\text{term},k}+w_\tau ,
\]
using the displacement of the term action and the formal star translation of that marker. The static change \(g_k w_*\) already appears in \(z_{\text{ref},k}\). A second change is incorrect. As in 12.4, each referenced term is compared at its own original stage, so no new comparison constraints are imposed upon it.

Here is an independent check of the whole-function calculation. Let \(a,d\) be the formal tag and side, \(c\) the template sign, \(r,R\) the two tag shifts, and \(s,t\) the two pair flips at the corresponding source tags. Write \(q_d,p_{d+s}\) for the two auxiliary top parity shifts, indexed at their respective sources. Then
\[
 q_0+q_1=cr,\qquad p_0+p_1=cR,\qquad
 A=a+r+R,\qquad D'=d+s+t .
\]
The first transformation's mask
\[
                      w=cad+q_d+c(a+r)(d+s)
\]
is independent of \(d\), since its sum over the two sides is \(ca+cr+c(a+r)=0\). With \(\delta=g_k+h_k\) the common conversion to host terms gives
\[
 \begin{split}
  cad+q_d+p_{d+s}+\delta AD'
     &=c(a+r)(d+s)+p_{d+s}+\delta AD'+w .
 \end{split}
\]
Thus the same relative mask works for both presentations and the actual label has the host sum \((c+\delta)A\). The high comparison offsets also compose, since
\[
  ad+\bigl(dr+s(a+r)\bigr)+\bigl((d+s)R+tA\bigr)=AD' .
\]
These identities give the source-index dependence in full. They check all tag and side permutations, including when the reference moves the image tag. In the return, use the actual half to find the corresponding auxiliary name in the other model, hence change its formal component by \(\delta\). The same factor \(\delta\) is used on the return, and the two \(\delta AD'\) corrections cancel. All first-presentation entries in unchanged rows return identically. As in 12.5, names for translated star points may involve odd translates, even though each realizing group action has even shift.

The only global operations on these finite lists are their assembly into the frame, comparison by the atomic test, and the first-presentation collapse. At a fixed stage the first-presentation terms still have a common rank bound. Even if the frame's rows are arbitrarily large natural numbers, they occur as natural-number indices. The first-stage actual labels have the same common rank bound as in 16.1. All new tests are fixed formulas. In particular, when the mask is used *inside* the interpretation for the return test, the opposite model's copy of the mask is specified by the check name for the given finite set. This is the check-name test for a hereditarily finite ground value, with the mask as input. Hence its quantifier depth has a uniform bound. The finite-fragment threshold for interpretation and return is independent of the number and size of the rows in the mask.

### 16.3. Elementary equivalence and the countable language

For any two full conditions use the simultaneous matching in 12.2 with trivial permutations and zero projections on all raw coordinates. Its conjugate by every \(\sigma_g\) has the same property. The resulting global action preserves every indexed rank-union name. The top condition therefore decides every pure sentence with given ground arguments, and \(\sigma_{g+h}\) interchanges the decisions at \(g,h\). In particular (12.3) holds over the common \(D\) for every pair.

Use the membership sorts for all \(g\in B\) with the binary relations \(J_{0g},J_{g0}\) for \(g\ne0\). Include the interpretation and return assertions separately for each spoke. Write \(J_{00}(t,x)\) for \(t=x\). A joint formula translates to pure sort zero as before. All atoms on a spoke use fixed formulas with \(g\) an extra free argument. The two uses of this translation give different requirements on the treatment of the masks.

* For the omission argument, insert a parameter-free definition of each of the finitely many standard masks in the formula. No depth estimate is needed for this step.
* For the quantitative argument, take those masks as extra parameters. Joint formulas of depth \(q\) translate to formulas in sort zero of depth at most \(q+C\), for one fixed \(C\). The number of free parameters is unrestricted. No quantifier binding a mask is introduced. For the finite-fragment test one may use the actual ground masks in the transitive approximations.

Joint Separation in every sort follows by first translating to zero and then, when needed, along a single further spoke, with representatives of the chosen parameters. For the compactness theory add it explicitly. In checking finite fragments only finitely many fixed formulas are involved.

Let \(\pi_g:D^0\to D^g\) be the matched ground maps of Section 13, with \(\pi_0\) the identity. Require that \(D^g\) be transitive, each \(\pi_g\) preserve membership and the indicated well-order, and (13.2) hold on each spoke. All these assertions hold in the approximations. For each \(g\ne h\) choose \(k\in g+h\) and include (13.1) for the two row predicates \(S_k\) with inputs \(\pi_g(d)\) and \(\pi_h(d)\) for one \(d\in D^0\). This is true because the chosen functions in the two models belong to disjoint halves of the very same row orbit.

At the first height omit just the single type (13.3) on sort zero. The least-point argument is unaffected by countably many spokes because every definition uses only finitely many of them. In the resulting countable model an external isomorphism \(M^g\to M^h\) would send \(\pi_g(d)\) to \(\pi_h(d)\) for each \(d\), by the pure unique definitions and transfer on the two spokes. The selected row contradicts this. Each pair is bi-interpretable without parameters by composition along the spokes. One may additionally include the direct formulas using the standard mask \(g+h\) without introducing new symbols.

At the second height take one countable elementary substructure of the entire joint structure and collapse each membership sort. Since the \(D^g\) are transitive and the \(\pi_g\) are membership isomorphisms on them, the collapsed ground domains coincide and the collapsed maps are actual identities. This uses only the transferred first-order assertions and external well-foundedness. The row obstruction rules out each external isomorphism. A single real codes all these countably many structures, their first-order truth predicates and the spoke graphs. Well-foundedness of all the sorts is a single \(\Pi^1_1\) condition on their code. The remaining countably many requirements, including the recursively indexed schemes of Section 17, are arithmetic in that code. The countable-code absoluteness argument from Section 10 therefore applies simultaneously.

## 17. Sharp depth up to an additive constant

The graph names in Sections 4 and 14 can remain as they are. There is an equivariant family of *additional test points* of much lower rank, whose use improves the lower bound. A separate change to the comparison formula improves the upper bound. Both changes work already for two models. They yield
\[
               n-C_1\ \le\ q_{g,h}(n)\ \le\ n+C_2
                                         \qquad(g\ne h),          \tag{17.1}
\]
where \(q_{g,h}(n)\) is the minimum quantifier depth defining an isomorphism on the indicated ranks in the full joint language of Section 16, allowing any finite tuple of parameters of any sorts, and \(C_1,C_2\) are independent of the pair. The same upper bound is available without parameters.

### 17.1. One rank per ordinary level

Use the raw origin \(z_\ell\) of an ordinary leaf \(\ell\) and define
\[
 U_{\ell,w}=\{d\in D:(z_\ell+w)(d)=1\}
                   \qquad(w\in W_{\mu_0}).
\]
For each nonleaf \(s\) and \(v\in K\) put
\[
 U_{s,v}=\{U_{s(j),w}:j<\omega,\ \epsilon_{s(j)}(w)=v(j)\},
                                                               \tag{17.2}
\]
where for a leaf \(\epsilon_\ell\) is its binary projection on \(W_{\mu_0}\), and for a nonleaf it is \(\epsilon\) on \(K\). This is a set of all the points in the chosen halves, without storing \(j\) or forming an additional pair with the half. The family at each node uses the same index set of translations as the corresponding \(B_s\). Neither the ordinary products nor their label tests are changed.

For all ordinary nodes of a fixed remaining height the values \(U_{s,v}\) are pairwise distinct as \((s,v)\) varies. For leaves this follows from disjointness of the raw orbits, freeness of translation and recovery of a binary function from its set of ones. For distinct parents of a given height, their children are distinct nodes of the preceding height. Their sets in (17.2) are disjoint by induction, and every set in (17.2) is nonempty since each bit is attained. At a single parent, if \(v(j)\ne v'(j)\), a point in the chosen half at this child belongs to precisely one of the two sets. Induction gives the full claim. In particular
\[
                  U_{s,0}\ne U_{s,\mathbf e_j}
\]
for every nonleaf \(s\) and child index \(j\).

At a leaf \(\operatorname{rk}(U_{\ell,w})\le\omega+2\). By (17.2),
\[
        \operatorname{rk}(U_{s,v})\le \omega+2+\operatorname{ht}(s).
                                                               \tag{17.3}
\]
To see that the names behave as required, at a leaf give \(\check d\) coefficient \(\lVert (z_\ell+w)(d)=1\rVert\). At a nonleaf give the indicated child names coefficient one. For every ordinary template action \(a\) the images of these names are, respectively,
\[
 a\dot U_{\ell,w}=\dot U_{\ell,w+b_\ell(a)},\qquad
 a\dot U_{s,v}=\dot U_{s,v+x_s(a)} .
\]
Here \(b_\ell(a)\) is the full raw flip, and \(x_s(a)\) is the ordinary product displacement of Section 4. The second identity follows by reindexing the displayed child names, since the bit by which \(a\) changes the selected child half is exactly \(x_s(a)(j)\). This proves equivariance and hereditary symmetry by induction on the finite height. The ordinary frame fixing \(s\) supports \(\dot U_{s,0}\), with no additional descendants required. Normalize this name into the stage-zero pool by (5.1), preserving both the forced value and equivariance. Interchanging a row's two components simply reindexes the names, so the values agree at a fixed physical position in all the generics.

### 17.2. The lower bound in the full language

Translate a proposed graph on \(M^g,M^h\) of quantifier depth \(q\) into the pure host \(M^0\), with the actual masks and all parameters represented there as in 16.3. Call its translated depth \(r\le q+C\). Put \(l=r+2\). For
\[
                               n\ge r+5                          \tag{17.4}
\]
the points at height \(l\) in (17.3) belong to \(V_{\omega+n}\). In a finite approximation use \(N>l\) above the fixed threshold for interpretations and returns. For \(N=0\) use the sparse schedule of 16.1.

Fix \(k\in g+h\), taking \(g_k=1,\ h_k=0\). One can always arrange this order by reversing the graph, without increasing depth. Choose a condition forcing the alleged graph to be an isomorphism, and decide host representatives of all its parameters in a common stage \(i\). The masks themselves are ground check parameters. Choose a root of row \(k\) whose comparisons have not appeared by \(i\), in a tree of height greater than \(l\), and choose a descendant \(s\) of height \(l\).

In each of the \(g,h\) target templates take a stage-zero term for \(U_{s,0}\) using its normalized name, the appropriate formal component at that physical position and the same frame requirements as in 14.1. Its label still specifies the ordinary **product** origin, which supports the new name. There is no extra coordinate for a child of \(s\). In the host the \(g\)-label at \(s\) is \([b_{s,0},c_{s,0}]\), while the \(h\)-label there is the actual \(b_{s,0}\). In the case \(h=0\) take the actual \(U_{s,0}\) directly. No mixed label is needed in any other row of these initial frames. The host names are bounded at a finite stage \(j\ge i\) at which all the needed comparisons are visible.

Any isomorphism of the transitive ranks is the identity. Strengthen to force the translated formula on these particular representatives, and use the action in 14.1 with an invisible child \(s(a)\) of \(s\). The host action is identity through \(i\), changes \(h_s\) by \(\mathbf e_a\), and uses the residual zero prescription on auxiliary comparisons. Make the condition compatible with its image by the same fresh raw flips and marker corrections. Its sole nonzero ordinary outgoing requirement is at height \(r+1\). All actual products remain fixed. Thus the \(h\)-representative is fixed, as are arbitrary external parameters after their representation in the host. The \(g\)-representative changes by \(\mathbf e_a\) in its displayed sum torsor. The stage-zero realization in 14.1 toggles every ordinary leaf below \(s(a)\), giving exactly this displayed label. By the equivariance in 17.1 the changed \(g\)-term therefore represents \(U_{s,\mathbf e_a}\).

Transport of the pure host formula now forces both graph instances below the common strengthening. They contradict injectivity or functionality because the \(h\)-point is the same and the \(g\)-points are distinct, all within the designated ranks. This proves (17.4) as a sufficient exclusion bound. In particular \(n\ge q+C+5\) rules out the joint formula with **any** parameters, including those supplied from other spokes. The countable denial scheme for all such formulas and ranks transfers by the argument of 14.2. The threshold is recursive using a fixed integer \(C\) bounding the fixed atomic and domain translations with masks supplied as parameters.

### 17.3. One quantifier per comparison step

The earlier upper bound of \(2n+O(1)\) used two quantifiers at each level because witnesses lived in distinct sorts. Use instead a single variable \(z\) of the host sort for a Kuratowski pair of representatives. In the joint language let
\[
 \operatorname{Pair}_{g,h}(z,x,y)\ \equiv\
 \exists u,v\in M^0\,
 \bigl(z=\langle u,v\rangle\land J_{0g}(u,x)\land J_{0h}(v,y)\bigr).
\]
The notation for the sorts abbreviates ordinary sorted quantifiers. This is a fixed-depth test even in the countable language. It uses \(J_{00}\) as equality. Every pair of points is represented by at least one such host code and each valid code determines a unique pair of values. Let \(L(z',z)\) and \(R(z',z)\) assert membership of the left and of the right value of \(z'\) in the corresponding value of \(z\). These are fixed-depth formulas using separate witnesses to the pair tests. Write \(A_n(z)\) for validity of \(z\) with both points in their respective \(V_{\omega+n}\). This has depth at most \(n+C'\), by the unary recursion \(x\in V_{\omega+n+1}\) iff every member of \(x\) belongs to \(V_{\omega+n}\), with the two guards in parallel.

Let \(T_0(z)\) say that the two values are matched by the hereditarily finite isomorphism in 13.1. A uniform way to do this, requiring no mask parameters, is to ask for a common \(d\in V_\omega^{M^0}\) such that the two points are the respective images of \(d\). For a nonzero spoke \(b\), require \(J_{0b}(t,x)\) for some \(t\) whose ground name component is the stage-zero check name of \(d\). The checks for all hereditarily finite sets are in the initial name pool and are retained. The test on the ground component uses Section 7 and the syntax of a term, independently of the chosen label. The relation \(J_{0b}\) itself ensures validity. For spoke zero use equality with \(d\). These tests give the requisite matching in every transitive approximation, and one includes the assertions identifying this test with the hereditarily finite part of \(\pi_b\) in the compactness theory. Thus the depth of \(T_0\) is uniformly bounded even without naming a mask.

Define recursively
\[
      T_{n+1}(z)\ \equiv\
      A_{n+1}(z)\ \land\
      \forall z'\bigl(T_n(z')\longrightarrow
                          (L(z',z)\leftrightarrow R(z',z))\bigr).
                                                               \tag{17.5}
\]
By induction \(T_n\) holds on exactly the host codes of pairs matched by the isomorphism of the two ranks at \(\omega+n\). For the successor, each of the matched pairs on the old ranks has a code \(z'\). Equation (17.5) therefore says exactly that the two subsets have identical membership on all corresponding elements. Joint Separation in both directions supplies the corresponding subset for every given subset, and Extensionality gives uniqueness. The old maps extend one another and the resulting map is an isomorphism of membership, as in Section 14. In these comparisons, uniqueness is among joint definable maps, allowing arbitrary parameters.

The recursive occurrence of \(T_n\) is under **one** quantifier. The formulas unpacking \(z,z'\) occur in other Boolean branches, so their quantifiers do not accumulate under the recursion. The resulting depth of \(T_n\) is at most \(n+C''\). Finally the graph on actual points is
\[
           \exists z\in M^0\,
                  (\operatorname{Pair}_{g,h}(z,x,y)\land T_n(z)).
\]
This proves the upper bound in (17.1) uniformly over the pair of spokes. This refinement and the one-rank names of 17.1 are independent. In particular there is no need to change the construction of the symmetric models to achieve the sharper bounds.
