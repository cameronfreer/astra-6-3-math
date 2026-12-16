# Tightness of Kelley–Morse theory with Global Choice

*Independent working note, 14 December 2026. Proposed proof for audit.*

## 1. Statement

Let \(\mathsf{KM}\) be the two-sorted theory with ZF in the set sort, replacement for images of sets by class functions, and unrestricted class comprehension with parameters. Write \(\mathsf{KMC}\) for its extension by Global Choice. We allow interpretations of each sort by tuples of either sort modulo definable equivalence relations, and isomorphisms by saturated definable relations inducing bijections of the quotients. These are the conventions of [Enayat, Remarks 2.5 and 2.6](https://arxiv.org/pdf/2602.15081#page=5).

**Proposed theorem.** Suppose \(\mathsf{KM}\) is consistent. There are bi-interpretable computably enumerable extensions of \(\mathsf{KMC}\) with opposite answers to the set sentence \(V=L\). The interpretations and the return isomorphisms are parameter-free. If \(\mathsf{KM}\) has a \(\beta\)-model, the two extensions have countable transitive \(\beta\)-models of the same ordinal height that witness this bi-interpretability.

Consequently both \(\mathsf{KMC}\) and \(\mathsf{KM}\) would fail to be tight. [Enayat, Theorem 2.7](https://arxiv.org/pdf/2602.15081#page=5) proves solidity after adding set-indexed class choice. The models constructed here fail even countable class choice. In particular the general concept of an interpretation is essential.

There is a useful obstruction in the presence of set choice. Once the two ordinal orders have a definable identification, one can transfer subsets of ordinals using class comprehension and then transfer arbitrary sets using well-founded codes. The construction below hides the identification of the ordinals. An element of the interpreted model is given by a branch through a single tree. Many branches represent the same element. The tree itself has no index indicating which element a branch represents.

The two set universes will be \(V_\kappa^L\) and \(V_\kappa^{L[c]}\) as computed in countable grounds. The forcing adding \(c\) is closed above all the finite beth numbers. Over each set universe we use classes belonging to extensions by finite tuples of branches. The tuple of branches supporting a class can always be enlarged. The two sides communicate through finite diagrams. At each fixed quantifier depth, the possible extension types of a diagram form a small common set in the two grounds. This allows comprehension on one side with the type on the other side as a fixed parameter.

We first give the proof over countable transitive grounds. Section 10 deals with arbitrary countable grounds and explains the consistency assumptions. Section 12 treats countable class choice. Section 13 gives the fixed set universe variant and a rank bound for any pair of transitive models. The arguments here are independent of the height and product construction for the choiceless set models in the companion note.

For comparison, [Gitman, Hamkins and Johnstone, Theorems 19 and 20](https://arxiv.org/pdf/2601.23165#page=12) use families of trees to witness failures of class choice. For the property of remaining Suslin off finitely many generic branches at \(\omega_1\), see [Fuchs and Hamkins, Definition 2.2 and Theorem 2.5](https://arxiv.org/pdf/math/0602482#page=6). Lemma 3.1 below requires this kind of separation simultaneously at raw trees and at trees whose inputs are generically chosen raw branches. We give the construction because we also need definability and amalgamation at these dependent coordinates.

## 2. The two grounds

Let \(\mathsf{ZFC}^-\) mean ZFC without Power Set, with full Separation and Collection, and with well-orderability of every set. Assume for now that \(D\) is a countable transitive model of this theory with \(V=L\), with a largest cardinal \(\kappa\) which is its least inaccessible. Here inaccessibility includes regularity, existence of \(V_\kappa\), and existence of the power set of every member of \(V_\kappa\) as a member of \(V_\kappa\). In particular
\[
                         V_\kappa^D=L_\kappa^D\models\mathsf{ZFC}.
\]
All size and stationarity statements about \(\kappa\) are internal to the indicated model.

Set \(\lambda=(\beth_\omega^+)^D\) and take \(c\) generic over \(D\) for the forcing of partial binary functions on \(\lambda\) of size less than \(\lambda\), ordered by extension. Identify \(c\) with the subset of \(\lambda\) so obtained. Put
\[
 D_0=D,\qquad D_1=D[c],\qquad
 c_0=\varnothing,\quad c_1=c,\qquad
 M_i=V_\kappa^{D_i}.
\]
The forcing has size less than \(\kappa\), is \(<\lambda\)-closed and preserves the inaccessibility of \(\kappa\). The two models have the same sets of hereditary size at most \(\beth_n\) for every finite \(n\). Each \(M_i\) satisfies ZFC and \(V=L[c_i]\). Indeed the small forcing adds no set of rank below \(\kappa\) which cannot be obtained from a name in \(L_\kappa\), by the usual recursion on ranks of names. The first set model satisfies \(V=L\) and the second does not.

We shall use the following facts about set forcings in these weak grounds. A poset of size at most \(\kappa\) satisfying the \(\kappa\)-chain condition has a set Boolean completion, since all its regular opens are generated by antichains of size below \(\kappa\). All subsets of \(\kappa\) of size below \(\kappa\) are bounded, and their collection is a set by \(V_\kappa\) and regularity. The ordinary forcing theorem for each fixed formula and preservation of \(\mathsf{ZFC}^-\) follow by set recursion on names, Separation and Collection. If only a dense family of cones has the chain condition, one can work below a condition in one of those cones. Section 10 gives more details.

## 3. Trees with no additional branches in local extensions

We need one raw tree \(R\) and a system of marker trees. A marker specification consists of an ordinal \(e<\kappa\) including a type code, and an ordered list of at most two raw branches. The arity is part of the type. A list may repeat an argument. Inputs of arity zero are allowed.

**Lemma 3.1.** There is a fixed constructible prescription in \(D\) with the following properties.

1. \(R\) is a normal binary tree of height \(\kappa\), with both successors at each node. Given \(e\) and a tuple \(\vec z\) of raw branches, the tree \(T_{e,\vec z}\) has the same properties. Its level at \(\alpha<\kappa\) is determined in \(D\) from \(e\) and the raw nodes \(\vec z\restriction\alpha\). In particular this rule specifies initial pieces before any whole raw branches are available. Every level has size less than \(\kappa\).
2. Take finitely many raw coordinates and finitely many marker coordinates. Each marker has an index \(e\) and its ordered list of arguments refers to raw coordinates in this system. Distinct coordinates may specify the very same tree. A synchronized condition gives nodes of the same height at every coordinate. At a marker the tree is evaluated at the indicated raw nodes. Order conditions by simultaneous end extension. Below any condition separating the coordinates, the synchronized forcing has the \(\kappa\)-chain condition in \(D\) and \(D[c]\). Separating means that distinct raw coordinates have different nodes, and two different marker coordinates with the same \(e\) and the same ordered list of raw coordinates have different nodes.
3. Separating conditions are dense. The forcing on a nonempty system adds no sequences of ordinals of length less than \(\kappa\) in either ground, and the same holds vacuously for the empty system.

The distinction between the whole forcing and a separating cone matters. For instance the product of two copies of a splitting tree admits an antichain of size \(\kappa\) obtained by splitting off the diagonal at different heights.

*Proof.* Work in \(D\). Take a stationary nonreflecting subset \(S\) of the strong limit cardinals below \(\kappa\) of cofinality \(\omega\). Here nonreflection is required at ordinals of uncountable cofinality below \(\kappa\). To see this directly, use Jensen's definable global square on the singular ordinals of \(L_\kappa\), in the form recorded by [Fuchs, *Aronszajn tree preservation and bounded forcing axioms*, p. 12](https://arxiv.org/pdf/2001.03105#page=12). This gives a set sequence in \(D\). Press down the order type of the square club on the stationary strong limits of cofinality \(\omega\). An accumulation point \(\nu<\kappa\) of the resulting stationary constant-order-type set, of uncountable cofinality, is a singular strong limit by minimality of \(\kappa\). The accumulation points of the square club at \(\nu\) meet the stationary set in at most one point by coherence. This gives the desired avoiding club after deleting a bounded part. At countable cofinalities we can use cofinal sequences of successors. Pressing down here uses only a set-indexed choice of clubs, available by Collection.

Use the constructibly least such \(S\) and a fixed \(\diamondsuit_\kappa(S)\) sequence in \(D\). For this application of Jensen's diamond, at each \(\delta\in S\) choose the least constructible pair of a subset of \(\delta\) and a club in \(\delta\) witnessing failure of the previous guesses there, if such a pair exists. Use the first component as the guess. If the recursion fails to guess at \(\kappa\), take the least counterexample pair and a sufficiently large \(L_\zeta\) containing it, the sequence and the parameters. Collapse an elementary substructure with intersection with \(\kappa\) an ordinal \(\delta\in S\), using the club of closure points for the Skolem functions. By condensation the collapse is a constructible level. The collapsed pair is genuinely least, since all earlier candidates already occur in the level and their tests are absolute. Its first component must have been the guess at \(\delta\), and the counterexample club contains \(\delta\), a contradiction. No set of all subsets of \(\kappa\) is used.

Split every node at successor levels. At a limit outside \(S\), admit every branch in \(D\) through the earlier levels of the given tree and input. Apply the same unrestricted rule at a marker at \(\delta\in S\) if \(e\ge\delta\). We describe the restricted levels at \(\delta\in S\) simultaneously for \(R\) and all \(e<\delta\). Inductively all earlier nodes extend to any prescribed earlier height, also for a marker along any given extension of its raw inputs. To reach a limit at which all branches are admitted, one follows a club avoiding \(S\), taking unions at its limit points. At a restricted limit the construction will preserve this extension property explicitly.

At \(\delta\), the diamond guess can specify a finite coordinate system, a separating condition \(p\) on it, and a purported maximal antichain \(A\) below \(p\) in the synchronized tree of heights below \(\delta\). Require all indices \(e\) and the height of \(p\) below \(\delta\). For sealing require in addition
\[
 \begin{gathered}
 \text{for all }\gamma,\rho<\delta\text{ there is }\tau\in(\gamma,\delta)
 \text{ above the height of }p,\quad
 \operatorname{cf}(\tau)>\max(\rho,\omega),\\
 A\restriction\tau\text{ is maximal below }p
                  \text{ in the system below }\tau.
 \end{gathered}                                                     \tag{3.1}
\]
All these conditions concern the earlier construction. If the guess fails, omit the antichain requirements but carry out the other tasks below.

The candidates at this level have the following labels.

* For each earlier raw node \(s\), a raw candidate \(u_s\) extending \(s\). Distinct labels are required to give distinct final candidates.
* For every \(e<\delta\), tuple of raw candidate labels \(\vec s\) of its arity and earlier binary node \(t\), a marker candidate \(v_{e,\vec s,t}\) if \(t\) is a node of the marker tree along the designated raw candidates. It must extend \(t\).

Introduce candidates as they are requested, keeping the current ones at a common increasing height. To introduce a raw candidate first pass to a height above its label and extend the label there. To introduce a marker candidate first introduce its raw labels and pass above the height of \(t\). The required test on \(t\) is now permanent. If valid, extend \(t\) along the current raw candidates. Whenever the raw candidates are extended, the previously introduced marker candidates can be extended along the new raw prefixes by normality. Make all choices by the constructible order.

Schedule every introduction and the separation of every pair of raw labels. For a separation task split the two paths if still necessary. Also, for a suitable guess, schedule every assignment of raw and marker candidate labels to the guessed coordinates respecting the indicated arguments. Use distinct labels on different raw coordinates and on different copies of an identical marker specification. Introduce these candidates, and go above the height of \(p\). If valid and the tuple extends \(p\), extend the synchronized tuple to meet \(A\). This is one simultaneous extension. It prescribes extensions of distinct chosen raw candidates and of distinct chosen marker candidates along those raw extensions. All remaining candidates can be extended independently. A tuple failing the validity or stem test cannot pass the test later.

Here is the scheduling detail at singular \(\delta\). Fix an increasing sequence \(\beta_n\) cofinal in \(\delta\). In batch \(n\) handle all tasks with label heights and indices below \(\beta_n\). There are fewer than \(\delta\) such tasks by the strong limit property. Choose \(\tau<\delta\) as in (3.1) above the current height, the label bound and the stem, with cofinality greater than the batch size. In the absence of an antichain requirement any such high-cofinality \(\tau\) suffices. Carry out the batch along a club in \(\tau\) avoiding \(S\), using maximality below \(\tau\) for the sealing steps. At limit positions take unions. These are legal since the supremum is below \(\tau\) and belongs to the avoiding club. There is no proper nonzero limit of batches. Their final union at \(\delta\) gives the required candidates.

The raw level consists of the \(u_s\). At each tuple of these nodes, the marker level consists of the corresponding \(v_{e,\vec s,t}\), with duplicate nodes removed. The raw labels of a tuple are unique by the separation tasks. This makes the marker rule a function of the actual input. The introduction tasks give normality for every input. Every synchronized tuple at this level below \(p\) extends a member of the guessed antichain, since its distinct nodes at copies of one specification must come from distinct labels.

Finally, for any actual maximal antichain below a separating stem there is a club of restriction points \(\tau<\kappa\) at which its restriction is maximal below that stem. At each height below \(\kappa\) there are fewer than \(\kappa\) many tuples. Bound the heights of compatible antichain elements and common extensions and close under the resulting function, also closing under the coding and decoding maps for the antichain. Call the resulting club \(C\). For \(\gamma,\rho<\kappa\) choose a point of \(C\) above \(\gamma\) and the fixed data, of cofinality greater than \(\max(\rho,\omega)\). Such points exist by regularity and inaccessibility. A correct diamond guess in \(C\) closed under this additional function satisfies (3.1). The antichain is then bounded by sealing. This proves the chain condition on separating cones.

The small forcing adding \(c\) preserves that chain condition. Indeed any purported antichain of length \(\kappa\) in a fixed ground cone would have \(\kappa\) many of its entries decided by one condition, since the small forcing has size below \(\kappa\). The coordinate templates and nodes are ground objects. Separating conditions are dense by splitting first the raw and then the duplicate marker coordinates. Below such a condition, to meet fewer than \(\kappa\) dense open sets choose a height above the chosen maximal antichains in them. Every extension to that height meets all the dense sets. This proves distributivity. \(\square\)

**Lemma 3.2 (projections and branches).** Any subsystem closed under the raw inputs of its markers is a complete projection by restriction. Two extensions of a common closed subsystem using disjoint new slots amalgamate over its generic by the product of their respective quotient forcings. In the extension by a finite system the only cofinal branches through \(R\) are its designated raw branches. For a marker specified at any tuple of these branches, its only cofinal branches are the designated copies at that input.

*Proof.* To lift an extension of a restriction, extend all remaining raw nodes to the required height, and then extend the remaining markers along the new inputs. This proves completeness of the projection. Explicitly, if \(A\) is closed under inputs and \(G_A\) is its generic, a quotient condition at height \(\nu\) prescribes the new raw nodes and new marker nodes, using the unique old prefixes supplied by \(G_A\) at \(\nu\). These conditions give a dense presentation of the quotient. In one direction join the specified new nodes to the old prefixes. In the other direction remove the old prefixes from a synchronized condition whose restriction lies in the generic. Since all levels are ground levels, these operations are inverse in the quotient.

For two systems \(B,C\) over \(A\) with disjoint new coordinates, no marker in one system has a new argument in the other. The dense presentation for the quotient of \(B\cup C\) is consequently the suborder of the product of the two quotient presentations in which both heights agree. This is dense by extending the shorter tuple along its own raw arguments. Even if a new marker on each side of this amalgamation happens to have the same specification, they are separate copies. They are allowed to agree at a condition and can be split later. There is no requirement of separation in defining the product or the projections.

Suppose there is another raw branch. Strengthen a separating condition to fix an initial segment of the alleged new branch different from the corresponding segments of all the old raw branches. Adjoin one further raw slot through this segment. The resulting synchronized forcing below that condition is a separating cone, hence \(\kappa\)-cc. In the previous extension the new factor is the tree above the specified segment, which has the alleged branch and thus an antichain of size \(\kappa\) by splitting off that branch. This contradicts the chain condition for the iteration. The same argument adds a fresh marker slot, separating it from the earlier copies with the same input. The other marker slots have distinct specifications, so require no extra separations. This proves both assertions. \(\square\)

The facts just proved concern each finite system separately. We shall only take unions of **collections of classes** from such extensions. There is no regularity assumption on \(\kappa\) in a universe containing the whole countable construction.

## 4. Paired frames

A *frame* consists of a finite system of the preceding kind on each side \(i=0,1\), with a generic tuple of branches over \(D_i\) at its slots. There is no joint genericity requirement between the sides. Write \(F_i\) for the slots on side \(i\), \(G_i^F\) for their generic and
\[
                   W_i(F)=D_i[G_i^F].
\]
At raw slot \(v\) on side \(i\) write \(z_v\) for its branch, viewed as a subset of \(\kappa\), and consequently as a subset of \(M_i\). Within \(W_i(F)\) all sets of rank less than \(\kappa\) are still the members of \(M_i\) by Lemma 3.1.

Every raw slot \(v\) on side \(i\) has a declared sort, set or class, and a value \(d_v\) on side \(1-i\). For the set sort this value is a member of \(M_{1-i}\). For the class sort it is a subset of \(M_{1-i}\) belonging to \(W_{1-i}(F)\). Values are tagged by sort. They need not be distinct. These assignments are external data on the paired frame. In particular we do not give either set universe a function assigning to a branch its value.

The marker types below are assigned disjoint indices \(e<\kappa\) by a fixed ordinal coding. On side \(i\), to index a set \(x\in M_i\) use its ordinal number in the canonical well-order of \(L_\kappa[c_i]\), of order type \(\kappa\). Each marker carries a branch through its tree at the indicated raw input. The list specifies which markers are permitted.

| Marker on side \(i\) | Criterion for permission |
| --- | --- |
| \(B(\alpha)\), no raw input | \(\alpha<\lambda\) and \(\alpha\in c_i\) |
| \(S(v)\) or \(C(v)\) | \(v\) has the indicated set or class sort |
| \(E(v,w)\) | \(v,w\) have the same sort and \(d_v=d_w\) |
| \(I(v,w)\) | \(v\) has set sort and \(d_v\in d_w\) |
| \(J(x,v)\) | \(v\) has class sort and for some raw slot \(w\) of set sort on side \(1-i\), \(d_v=z_w\) and \(d_w=x\) |

Only the ordinal arguments \(\alpha\) and the indices for \(x\) enter \(e\), besides the type. For example \(J(x,v)\) uses the raw input \(z_v\) and the low index for \(x\). The index carries no information about the value of \(v\). The equality \(d_v=z_w\) in this test is an equality of subsets of \(M_{1-i}\).

A frame is *legal* when all its marker slots pass their permission tests. It need not contain all permitted markers. A legal extension keeps all existing slots, arguments, branches and values. It may introduce new raw slots, new values for these slots and new markers. Every finite enlargement has to be generic over the two respective grounds, including at the old slots. In a restriction the retained slots must be closed under marker inputs, the retained values on each side must belong to the restricted local extension, and all retained markers must still be permitted. Such a restriction is a subframe.

Two details will be useful.

* A new raw slot may be assigned any value of its declared sort in the enlarged opposite extension. One can first choose the two generic tuples and then make the assignments. Even if two class values are each other's raw branches, these assignments are simply two equalities of subsets of the corresponding set models.
* Permission of a fixed marker on existing raw arguments is preserved on further extension. This includes preservation of a negative \(J\)-test. If \(d_v\) is a raw branch, it was already one of the raw slots in the opposite extension by Lemma 3.2. Different raw slots have different branches, and its assigned value cannot change.

## 5. Local records and their types

A finite *shape* specifies the raw and marker slots on the two sides, the sorts, marker types and the ordered raw input lists. It also allows a finite list of distinguished variables with assigned sides and sorts. A shape includes neither the ordinals in the markers nor any actual set, class or condition. An extension of a shape marks the old slots and variables explicitly, and leaves their shape unchanged. All this information can be coded by natural numbers. Slots may always be renumbered for this purpose.

A local record on side \(i\), for a given shape, contains the following.

1. It specifies the ordinal indices of the markers on that side, the local generic tuple, and any local low arguments \(x\) and \(\alpha\) of those markers.
2. It specifies the values \(d_v\) of the raw slots \(v\) on the **other** side. These are the values belonging to the local extension.
3. It specifies the actual values of all distinguished variables on side \(i\). A set value lies in \(M_i\) and a class value is a subset of \(M_i\) in the local extension.

A local record need not by itself certify permission of any marker. A pair of records on the same shape specifies a legal frame exactly when the marker tests pass. We call the resulting data, including the variable values, a paired record.

The atomic diagram of a local record includes the shape and the truth values of all instances of the following finite tests on its listed objects. Use equality within a sort and membership with set input on the listed set and class values, including the distinguished variables, all local \(d_v\), the low arguments, and the local raw branches regarded as classes. Include the local \(B\)-tests. In particular one tests both equality of an assigned class with a particular local raw branch and equality of a low \(J\)-argument with a specified set value. All marker permissions can be read from the two atomic diagrams. For the \(J\)-test run through the finitely many potential slots \(w\) of the shape. One diagram tests \(d_v=z_w\), the other tests \(d_w=x\). All ordinary atomic formulas in the distinguished variables of one side can also be read off.

For a local record \(a\) on side \(i\) define its type \(t_r(a)\) by recursion on \(r<\omega\). Put \(t_0(a)\) equal to its atomic diagram. A *possible local extension* to a specified enlarged shape is calculated in the current local extension \(W_i(F)\) as follows.

* Keep the old assignments and choose the new local marker arguments and hence their ordinal indices. Use the quotient forcing of Lemma 3.2 for the new local slots over the old branches. Distinct copies of an identical marker specification are allowed. The forcing adds the corresponding new generic tuple. If no slots are added on this side, use trivial forcing.
* In that further extension take any allowed local set or class values for the new distinguished variables on this side and for the new opposite raw slots. The old values must remain fixed. No new condition of marker permission is imposed in this one-sided calculation.
* A type \(t\) is possible if, for some choice of the local marker arguments, some condition of the quotient forces the existence of such further data with the specified type. This is the ordinary forcing test over the current local universe.

Let
\[
 t_{r+1}(a)=
 \left(t_r(a),\
   \{(\sigma,t):\ \sigma\text{ is an enlarged shape with its inclusion, and }
         t\text{ is a possible }r\text{-type there}\}\right).                 \tag{5.1}
\]
The definitions are for fixed \(r\). In particular the forcing test in the last bullet for (5.1) uses the already constructed formula at depth \(r\). It quantifies over values in the further extension, with the local set universe \(M_i\) and the ground tree prescriptions as set parameters. The relevant parameters are preserved on passing to the further extension.

**Lemma 5.1 (common bound).** There are sets \(T_r\in D\) of size at most \(\beth_r\) in \(D\) such that every local type of depth \(r\) belongs to \(T_r\). The type of a record is computable by a fixed formula in its local extension. Here \(T_0\) may be taken to be a set of natural numbers.

*Proof.* List all possible atomic diagrams by natural numbers and form
\[
                T_{r+1}=T_r\times\mathcal P(\omega\times T_r)
\]
in \(D\), including the codes for enlarged shapes in the first coordinate inside the power set. The forcing adding \(c\) has added no subsets of the indicated small domains, and neither has any finite local forcing by Lemma 3.1. Thus these spaces have their full intended power sets at each step in each local universe. The recursion (5.1) is a Separation on this small domain. It uses a fixed forcing formula at each step, with no satisfaction predicate for a proper class structure. This proves the assertion. \(\square\)

For a paired record, call two proposed extension types *compatible* if their enlarged shapes agree, including the inclusions of the old shapes, and their atomic diagrams jointly pass all marker tests. This is a test on the two small codes. The critical restriction on its meaning is that the local parts of an extension may be chosen independently. In particular we compare no ordinal index on one side with an ordinal index on the other.

More explicitly, the only shared labels used by the compatibility test are the slot numbers and the syntactic positions of the variables. For \(E\) and \(I\) the input slots name values on just one side. At a \(J\)-slot on side \(i\), the two records supply the bit lists
\[
       \bigl[\,d_w=x\,\bigr]_{w},\qquad
       \bigl[\,d_v=z_w\,\bigr]_{w},
\]
respectively, over opposite raw set slots \(w\) of the shape. The test is whether the two lists have a common one. One record may use the actual index for \(x\) to compute extensions of its own marker forcing. The other record sees only the occurrence of a \(J\)-slot and its input slot number. This distinction also applies when \(x\) equals one of the distinguished free variables.

**Lemma 5.2 (amalgamation).** Suppose \(F\) is a legal subframe of a legal frame \(B\), with distinguished variable values from \(F\). Suppose a compatible pair of possible local \(r\)-types over the two records of \(F\) is given. Then there is a legal extension \(B'\) of \(B\) with a subframe \(F'\) extending \(F\), and values for the additional variables in \(F'\), realizing those types. The new slots of \(F'\) can be taken disjoint from \(B\).

*Proof.* On each side choose the local marker arguments and a quotient condition witnessing possibility over \(W_i(F)\). Copy the new slots to fresh slots, regardless of any coincidence of their specifications with slots of \(B\). The quotient for these fresh slots over \(F\) is a set poset of \(W_i(F)\). Choose through the indicated condition a filter generic over the countable larger \(W_i(B)\) for that poset. This can be done because the new slots have arguments only in \(F\) and their own new raw slots. The poset is the same set when viewed in the larger model. By the product assertion in Lemma 3.2 the combined tuple is generic over \(D_i\). Its restriction to \(F\) and the fresh slots is the desired extension of the local generic of \(F\).

In detail, write \(P_i\) for the quotient adding the old extra slots of \(B\) over \(F\), and \(Q_i\) for that adding the fresh slots over \(F\). Both belong to \(W_i(F)\). We already have a \(P_i\)-generic \(H_i\). A \(Q_i\)-generic \(K_i\) over \(W_i(F)[H_i]\) through any specified nonzero \(Q_i\)-condition gives a product generic \((H_i,K_i)\). By Lemma 3.2 its local projections are precisely \(W_i(B)=W_i(F)[H_i]\) and \(W_i(F')=W_i(F)[K_i]\). One forces the type statement in the latter, leaving the former only the role of ensuring simultaneous genericity.

In that restricted extension take values witnessing the forced local type. In particular the new opposite raw assignments are chosen in the restricted local extension, not merely in the larger combined extension. Do this on both sides. Their compatibility gives every permission required on \(F'\), including all the \(J\)-tests. The old permissions on \(B\) persist. There are no new markers with arguments mixing the two disjoint sets of fresh slots outside \(F\). The union is consequently a legal frame \(B'\) and \(F'\) is its required subframe. \(\square\)

Conversely a paired record extension in a larger frame always gives a compatible pair of possible types over a subframe. Its projections are quotient generics by Lemma 3.2. Use the truth lemma on each of them for the fixed formula defining the smaller-depth type, with that type supplied by Lemma 5.1.

## 6. Building the two class domains

Externally construct an increasing sequence of legal frames, starting with the empty frame. Meet the following requirements.

1. For every side \(i\), every \(x\in M_i\) and every \(X\subseteq M_i\) belonging to some local extension already obtained, put a raw slot on side \(1-i\) for \(x\) and one for \(X\), with their proper sorts.
2. Include every permitted marker at every tuple of actual raw slots and every relevant low argument.
3. For every legal subframe of any stage with any distinguished variable values from its two local extensions, every standard \(r\), and every compatible pair of possible local \(r\)-types on an enlarged shape, realize the pair on some extending subframe, preserving the values of the old variables.

These are countably many requests at any stage, by countability of the grounds and the individual generic extensions. Enumerate the requests at each stage and use a diagonal enumeration of the stage and request numbers. A request from an earlier stage remains legitimate. In the first two cases add fresh generic slots by the relevant quotient and keep the old data fixed. In the third case apply Lemma 5.2. If no new slots are required the requested variable values may simply be taken in the old extension.

Let \(\mathcal A_i\) consist of all subsets of \(M_i\) in any of the resulting local extensions on side \(i\). Put \(\mathcal M_i=(M_i,\mathcal A_i)\). Every tuple of parameters in either structure is present at some common frame. Any branch through \(R\) belonging to \(\mathcal A_i\) is exactly one raw slot of that side, by Lemma 3.2 and separation. For a proposed marker at actual inputs, a branch in \(\mathcal A_i\) is equivalent to the presence of that marker. Indeed take a stage containing its proposed branch and all its input slots and apply Lemma 3.2. Its presence is in turn equivalent to permission, by the second requirement and permanence of the tests.

## 7. Comprehension

**Lemma 7.1.** Fix either side \(i\) and a formula \(\varphi\) of its two-sorted language of quantifier depth at most \(r\). For any paired record on any legal subframe of any stage, with its free variables assigned there on side \(i\), truth of \(\varphi\) in the final structure \(\mathcal M_i\) is determined by the pair of local \(r\)-types. The decision procedure on the codes is definable in the common ground for each fixed formula.

*Proof.* Atomic formulas are read directly. Boolean operations use the first coordinate in (5.1) to lower depth as necessary. For an existential formula, inspect all common enlarged shapes adding a distinguished variable on side \(i\) of the required sort and allowing any additional finite slots. Look for a pair of possible \((r-1)\)-types listed by (5.1) that is compatible and that passes the inductive test on the matrix. This search takes place in the common small type spaces.

An actual witness occurs at a stage extending the given subframe. That extension supplies such possible types by the converse following Lemma 5.2. Conversely the third requirement of Section 6 gives an extending subframe with exactly the chosen types, and the induction hypothesis on that subframe gives the desired truth of the matrix. This proves the assertion. \(\square\)

**Proposition 7.2.** Both \(\mathcal M_i\) satisfy \(\mathsf{KMC}\).

*Proof.* Fix parameters for a comprehension instance \(\varphi(y,\vec a)\) on side \(i\), with \(y\) a set variable, and take a frame containing the parameters. Use the same shape for every \(y\in M_i\), reserving a distinguished variable for \(y\) on side \(i\). In the local record on side \(1-i\) there is no value for this variable. Its type \(t\) at the prescribed depth is independent of \(y\). This remains true of its extension list, since permission of markers is tested only when combining the two types. In particular no comparison with \(y\) on the opposite side was made in compiling that list.

This use of independence does not entail that a particular future witness can be chosen independently of \(y\). For example a witness might require a return mark at \(y\). The two lists of (5.1) describe all individual possibilities before the joint test. The local calculation on side \(i\) can test whether a later low argument is \(y\), and the compatible pair selected by the truth procedure can vary with \(y\). Only the list on side \(1-i\) is fixed.

By Lemma 5.1, \(t\) belongs to \(D\), and thus is available in \(W_i(F)\). In \(W_i(F)\) compute the local type of the record with \(y\) inserted, and apply the decision procedure of Lemma 7.1 to the resulting pair. Separation on \(M_i\) gives the required class in \(W_i(F)\) and hence in \(\mathcal A_i\). This proves full class comprehension.

Each individual class is a set of a local extension in which \(\kappa\) is regular and \(M_i=V_\kappa\). If the class is a function on a member of \(M_i\), its range is bounded in rank there and belongs to \(M_i\). This proves set replacement for class functions. The other elementary class axioms follow from the definition and comprehension. The canonical constructible well-order relative to \(c_i\) supplies Global Choice, and its graph is a class already at the empty frame. \(\square\)

In the transitive case these are \(\beta\)-models. If a class relation in \(\mathcal A_i\) is internally well-founded, it is well-founded in a local extension containing it. Otherwise a descending sequence in that extension would have its entries in a bounded rank by regularity of \(\kappa\). Such a sequence of elements of \(M_i\) would itself belong to \(M_i\), a contradiction. The set rank of the whole relation in the local extension witnesses genuine well-foundedness.

## 8. Interpreting the other side

We give fixed parameter-free definitions for the trees and the marker tests. The issue is that the diamond sequence and the ground tree tables are too large to belong to the set universe.

**Lemma 8.1.** Each \(\mathcal M_i\) has a parameter-free interpretation of \(D\) by class diagrams, with the ordinals below \(\kappa\), the ordinal \(\kappa\), and constructible subclasses of \(\kappa\) identifiable by their actual counterparts.

*Proof.* Code finite-arity relations on ordinals by classes, using an ordinal pairing. A class relation on a subclass of the ordinals is well-founded in a local extension containing it if and only if all its bounded restrictions are well-founded in the set model. Indeed a descending sequence in that extension is bounded in \(\kappa\). Conversely a rank of a bounded restriction is absolute to the larger structure. The bounded restrictions are sets by amenability. This test is therefore a fixed formula in \(\mathcal M_i\), and the result of the test persists on enlarging the local frame.

To test whether a given class of ordinals belongs to the constructible ground, ask for a well-founded extensional diagram on ordinals presenting a level \(L_\xi\) with a point for \(\kappa\) and a point for the proposed subset. Require a correspondence between the predecessors of the first point and the ordinals of the model in their order, and compare the membership bits at the second point. To spell out the level requirement, use a well-ordered index domain with a last point, a table of levels on the diagram and satisfaction tables on each level for formulas and finite assignments. The first level is empty. At successors require exactly the subsets defined on the previous level by its satisfaction table, with parameters. At limits take unions. The truth tables are checked by the first-order syntactic recursion, and the well-order of the levels is tested by the same bounded-restriction criterion. This uses a fixed finite list of classes.

Every proposed witness tuple belongs to one local extension. There its well-foundedness and truth-table recursions give the true constructible level by induction. Constructibility in that extension means membership in \(D\). Conversely every constructible subset of \(\kappa\) occurs in some such level in \(D\). The level and its tables can be coded on \(\kappa\) there since every ground set has hereditary size at most \(\kappa\). Their codes belong to \(\mathcal A_i\).

Use well-founded extensional pointed diagrams whose codes pass this constructibility test. Restrict a diagram to the downward closure of its distinguished point. Isomorphism gives equality and isomorphism to an immediate pointed subdiagram gives membership. All requisite isomorphisms of constructible diagrams are themselves constructible by the uniqueness of the collapse. The collapses are exactly the elements of \(D\). An ordinal point can be compared with the corresponding ordinal order, including the whole order of type \(\kappa\), and a ground subclass of \(\kappa\) with its actual bits by these correspondences. This proves the lemma. \(\square\)

In particular one recovers the prescribed \(R\) and the rule of Lemma 3.1. All choices in that prescription are fixed by the constructible order. Each evaluation at a bounded raw prefix uses actual nodes from \(D\). Checking that a class is a branch therefore gives a uniform formula, by checking each bounded initial segment. The same procedure first tests existence of branches at \(B(\alpha)\), recovering exactly \(c_i\) as a subset of \(\lambda\) by Section 6. With that parameter now defined, the canonical enumeration for the \(J\)-indices is available in the set model. Thus all the marker tests have fixed definitions.

In \(\mathcal M_i\) represent the sets and classes of \(\mathcal M_{1-i}\) by the raw branches with a marker of type \(S\) or \(C\), respectively. Here and below a marker is tested by existence of a class branch through the corresponding tree. Represent equality by \(E\) and membership by \(I\). By Section 6 these formulas express exactly the declared sorts, equality of assigned values and membership of assigned values. The assignments \(z_v\mapsto d_v\) are onto by the first requirement there. They induce external isomorphisms from the interpreted quotients to the opposite structures.

A representative for a set in the double interpretation on side \(i\) is a raw branch \(z_v\) on side \(i\) whose value \(d_v\) is a class on side \(1-i\), itself a raw branch \(z_w\) representing a set. In any frame containing \(v\), that branch must be one of its opposite raw slots by Lemma 3.2. Thus the formula
\[
                     J(x,v)
\]
on the actual branch \(z_v\) says exactly that its twice-evaluated value is \(x\). It is saturated for the double interpreted equality, including different opposite branches representing the same \(x\).

For a class \(X\) on side \(i\) and representative \(u\) of a class in the double interpretation, use
\[
 \forall x\ \Bigl(x\in X\ \longleftrightarrow\
          \exists v\,\bigl(J(x,v)\land I^{**}(v,u)\bigr)\Bigr),
\]
where \(I^{**}\) denotes membership under that double interpretation and \(v\) ranges over set representatives there. By extensionality this is equality with the twice-evaluated class. These two formulas give the definable inverse graphs to the composites of the evaluation isomorphisms. They supply both required return maps without any choice of representatives.

One sees the failure of countable class choice directly. For each natural number \(n\), a raw branch representing the opposite von Neumann integer \(n\) can be specified by a single formula with parameter \(n\). Ask for a class with \(n+1\) sections listing successive interpreted finite ordinals from zero through that branch, verifying successor in the interpreted structure. Such finite joins exist in a common frame. A class providing one such branch for every \(n\) would belong to one finite local extension. Its sections would include infinitely many different raw branches there, contrary to Lemma 3.2. The internal finite-list reading of this argument for nonstandard grounds is given in Section 10.

## 9. Distinct theories

On the first side the set universe satisfies \(V=L\). On the second side the set \(c\) is nonconstructible by genericity and \(V\ne L\). For each side begin an axiom list with \(\mathsf{KMC}\), the appropriate answer to \(V=L\), and the fixed sentences asserting the domain, quotient and isomorphism conditions for the two interpretations and return maps. One may include failure of countable class choice. At the next step add on each side the translations of the axioms already listed on the other. Continue through \(\omega\) steps.

All these sentences hold in the two constructed structures by induction. The lists are computably enumerable, and their deductive closures are bi-interpretable by the fixed formulas. They are distinct by the set sentence \(V=L\).

## 10. Weak and nonstandard grounds

We give the consistency reduction and the modifications for ill-founded models. The transitive argument above only requires a countable transitive model of the weak first-order theory in Section 2.

### Obtaining the ground

Apply Marek and Mostowski's inner model theorem to the constructible inner model of any model of \(\mathsf{KM}\). It gives a class collection satisfying Kelley–Morse, Global Choice and Class Collection over that inner model. Unroll it to a model \(W\) of \(\mathsf{ZFC}^-\) with a largest inaccessible cardinal \(\eta\) and \(V_\eta=L_\eta\). See [Williams, Definition 7](https://arxiv.org/pdf/1709.03955#page=5), [Definition 17 and the subsequent account of unrolling](https://arxiv.org/pdf/1709.03955#page=10), and [Theorem 18](https://arxiv.org/pdf/1709.03955#page=11). In the \(\beta\)-model case one can take \(W\) well-founded, by [the proof of Theorem 46](https://arxiv.org/pdf/1709.03955#page=24). Take a countable elementary substructure and collapse it in the well-founded case. Otherwise take a countable model and continue to use its own ordinals.

Within \(W\), \(L^W\) satisfies \(\mathsf{ZFC}^-\). To see Collection, collect witnesses to the relativized formula in \(W\) and bound their constructibility levels. For Separation reflect the fixed list of subformulas to a level containing the parameters, by iterating least sufficient witness bounds through \(\omega\), using Collection at each step. The separated set belongs to the next level. The set satisfaction relations and constructible levels used here only require set recursion and Collection. Since \(V_\eta^W=L_\eta^W\), \(\eta\) is still inaccessible in this inner model.

In \(L^W\) let \(\kappa\) be the least inaccessible. If there is no larger cardinal take \(D=L^W\). Otherwise let \(\xi=\kappa^+\) there and take \(D=L_\xi^W\). The latter is \(H_\xi\) there by condensation for set levels, using the collapse of a hull containing any specified transitive closure of size at most \(\kappa\) pointwise. The cardinal \(\xi\) is regular by Collection and well-orderability. Choosing and collecting one witness for each of at most \(\kappa\) arguments proves Collection for \(H_\xi\). Thus in either case \(D\) has exactly the properties used in Section 2, with possible ill-foundedness in the consistency case.

### The local forcing convention

We use the Boolean quotient of the ground names by a filter generic over the countable ground. Below a separating condition the completions exist by Section 2. For a specified formula the atomic Boolean values use recursion on the transitive closures of the names. The attained Boolean values for an existential instance form a subset of the Boolean algebra by Separation and their join gives the existential value. Collection supplies a set of names attaining these values. Genericity and induction on each external formula give the truth lemma. The same reasoning works below a dense family of such cones, with the forcing relation expressed by quantifying over refinements lying in these cones.

The forcing proof of Collection takes for each subname of a name for the domain a set of possible witnessing names as just described and combines these ranges by Collection. Separation restricts membership coefficients. Ground well-orders of the domains of names give well-orders of their evaluations by the least representative. Pairing and Union are set operations on names and Foundation follows by rank induction. The name rank bounds the rank of its value by a check ordinal. A name for an ordinal is locally equal to a specified check ordinal by this bound and the Boolean membership recursion. These are internal inductions, so every generic quotient has the original ordinals in the sense of the check embedding. We identify ground objects with their check copies. The constructible hierarchy is unchanged level by level. For a ground set the old set of its finite lists remains the set of all finite lists of its elements, by induction from the empty list and append. The old satisfaction table of a set structure thus remains a satisfaction table even for internal formula codes. Induction on the constructible levels gives the assertion, also relative to a fixed parameter in the ground. In particular the constructible universe of each local extension is \(D\). These level and name inductions take place via the forcing relation inside the ground, not by external induction along an ill-founded order.

All the tree and projection arguments of Section 3 take place internally. The tables at earlier heights are sets, and bounded node and level computations are in \(V_\kappa^D\). The prescription through height \(\kappa\) uses a set recursion in \(D\). For quotient forcing over previous slots, restrict to a stem separating the entire enlarged tuple. Its quotient below this stem has the chain condition by the factorization and the chain condition of the combined cone. In particular all the forcing tests in (5.1) can be performed in the current local universe. The quotient for fresh slots mentions the fixed \(R,T\), old raw branches and chosen marker indices. Its nodes are bounded ground nodes. It is the same set in a further finite local extension, exactly as required for amalgamation. The restriction and product assertions may also be read on generic filters by the usual dense-set proof of the product lemma.

### The external construction with internally finite lists

For all statements about slots, shapes, labels and diagrams use *internally finite* lists. The two grounds and all the local extensions have the same natural numbers, their finite syntactic codes, and all subsets of the type spaces appearing at each standard \(r\). This follows by the two distributivity bounds of Sections 2–3. A shape is a single natural number of the common model. An atomic diagram of that shape is also such a number. Its permission tests are finite computations in this common arithmetic. A local list of assignments must be a coded list in the specified local extension.

Every stage in the external chain now uses one internally finite shape. At a later stage keep the old slot lists by their coded inclusions. To take a subframe use internally coded sublists on each side, requiring the restricted lists of assignments to be present as lists in the restricted local universe. This condition is automatic for the previously chosen stages. The combined frame of Lemma 5.2 is formed by appending the two internally finite fresh lists, and the old and new required lists exist in their respective projected extensions. Shape compatibility and possibility are evaluated on the common internal codes. All possible requests at one stage are still countable externally. A real external witness in the sense of a member of the resulting countable structure appears at a stage, hence on an internally finite extension of the given subframe. Conversely every pair of possible extension types read by the common arithmetic is included in the enumeration. The depth induction of Lemma 7.1 is only over standard formulas. In particular it requires no truth predicate for the final structure inside any of the models.

Class elements in the final structure can be taken as the subsets of the common external domain \(M_i\) obtained from the local membership relations. The check embeddings of the local stages identify all their old elements and memberships. Two old classes that have exactly the same members in \(M_i\) agree in a common later extension by Extensionality. Amenability, the diagram test of Lemma 8.1, and its induction on truth tables are internal to a local extension containing the finitely many relevant classes. The rank tests use the common set model and thus still recover exactly \(D\).

For failure of \(\mathsf{CC}_\omega\), make the following explicit addition to the bookkeeping of Section 6 in the nonstandard case. For each internal integer \(n\), insert together a tuple of \(n+1\) fresh raw slots assigned the opposite integers \(0,\ldots,n\). Its branch tuple has a tagged join in that local extension, so the existence statement for the \(n\)-th representative with its preceding list holds. This insertion is a special case of the allowed internally finite extension. The interpreted finite list starts with zero and satisfies successor at every step. To see that such a list must be correct even at nonstandard lengths, one can use the following additional observation.

Suppose a class \(Y\) of a local extension has its first \(n+1\) sections all branches through \(R\). In that local extension the sequence of their slot indices is an internally finite list, by Lemma 3.2 and uniqueness. This list of natural numbers is in the common ground, so the corresponding opposite assignments form an internally finite list in the opposite local universe. If the interpreted assertions say that they begin at zero and follow successor, induction there identifies them with the indicated integers. In fact, for the contradiction to a putative full choice sequence it suffices to use pairwise distinctness obtained in this way for arbitrarily large internal \(n\). One can alternatively require the chosen class to code the entire list of \(n+1\) *pairwise inequivalent* set representatives, instead of only its last entry. The displayed existence assertion then asks for the whole list. A single class coding such lists for every \(n\) would belong to a fixed local extension with an internally finite number \(k\) of raw slots. Taking \(n=k\) contradicts the finite pigeonhole principle there, since inequivalent representatives are different raw branches. This latter formulation avoids any use of correctness of the numeral correspondence.

These verifications give countable models for the two theories whenever \(\mathsf{KM}\) is consistent, and the transitive argument applies if the given model is a \(\beta\)-model. \(\square\)

## 11. Points for independent verification

The claim is provisional. The following checks isolate the parts of the argument which carry its force.

1. The special-level construction must handle *multiple copies of a marker with identical arguments*. The chain condition is used only below separating stems. The extra-coordinate argument forbids every unlisted branch in a finite extension.
2. The \(J\)-test has two local equality checks involving one common **slot number**. It does not compare ordinal labels or class names across the two sides. The existential test is stable because a preexisting class which is a raw branch already occurs as a slot.
3. At a fixed shape the marker permissions enter only when combining the two extension codes. If permission were imposed while constructing the opposite code with access to a varying native variable, the proof of comprehension would fail.
4. Possibility in (5.1) is computed in a projected local extension. Amalgamation realizes the requested data in another such projected extension using fresh slots. Taking the type of the larger combined extension instead would change the assertion.
5. With nonstandard integers the shapes and their atomic diagrams use the entire common internal arithmetic, whereas the quantifier-depth induction and the countable chain are external. The required choices of internally finite tuples occur in the appropriate local forcing extension.

## 12. Countable class choice with Global Choice

**Proposed further theorem.** If \(\mathsf{KM}\) is consistent, then \(\mathsf{KMC}+\mathsf{CC}_\omega\) admits bi-interpretable computably enumerable extensions with opposite answers to \(V=L\). Both can include failure of \(\mathsf{CC}_{\omega_1}\). Existence of a \(\beta\)-model of \(\mathsf{KM}\) suffices for countable transitive \(\beta\)-models witnessing the assertion.

The following is a separate variant. The assertion in Sections 1–11 that the models fail countable class choice concerns the finite systems only. For the new variant use systems of internally countable size. The surrounding assembly of the structures is still an external countable chain. Countably many witnesses drawn from different stages of that chain need not lie in one stage. A simultaneous extension argument is needed.

### Countable systems of trees

Take \(\chi=\omega_1^D\) and in Lemma 3.1 use a nonreflecting stationary set of strong limits below \(\kappa\) of cofinality \(\chi\). The same square and pressing down argument applies. An individual marker takes finitely many raw arguments as before. Allow countably many raw and marker slots in a synchronized system, and require separations for every distinct pair of the appropriate kind.

At \(\delta\in S\) the requirements concerning candidate introduction and pairwise separation are unchanged. For an antichain guess on a countable template we must now handle every countable list of candidate labels for the coordinates, with the indicated input constraints. Each list has a common bound below \(\delta\) on all its ordinal indices and node heights, since \(\operatorname{cf}(\delta)=\omega_1\). For any fixed bound \(\beta<\delta\), there are at most \(2^{|\beta|+\aleph_0}\) lists with that bound, allowing the fixed countable template. This is below \(\delta\).

Use \(\chi\) batches along a sequence cofinal in \(\delta\). Carry out each batch below a point \(\tau\) from (3.1) of cofinality greater than the batch size and \(\chi\), above the current and label heights. A task can introduce its countably many new raw and marker candidates at once, first extending past the required labels. Its simultaneous extension to meet the guessed antichain proceeds as before, since the coordinates are assigned distinct raw labels and distinct marker labels at copies of the same input. Each unmentioned marker candidate can be extended along its new raw input. At a proper limit of batches the height supremum has cofinality at most \(\omega\), hence is outside \(S\), and the unions are legal. The final unions at \(\delta\) give the designated level. The closure-point argument on the completed system works since the number of countable tuples at any fixed height below \(\kappa\) is less than \(\kappa\). All these countable templates have ground codes, including the lists of ordinal indices.

Separating conditions are dense. One can distinguish countably many raw paths by a further block of length \(\omega\), and likewise for each collection of duplicate marker inputs, since all new proper limit heights of countable cofinality admit unions. Below a separating stem the chain condition and the common-height distributivity argument of Lemma 3.1 hold verbatim. The projections of Lemma 3.2 still work. For absence of an extra branch one now bounds countably many divergence heights by regularity of \(\kappa\). More generally countably many disjoint enlargements of a common system, each referring only to its own and the common raw arguments, have as quotient the full product of their quotients, up to the dense common-height presentation. The heights of countably many conditions have supremum below \(\kappa\).

Include one additional marker role \(U(\xi)\) of arity zero for every \(\xi<\chi\), always permitted. This uses an ordinal index in a distinct reserved type. As with \(B(\alpha)\) its argument is a local low value and its test is recorded locally.

### Countable records

Use slot lists indexed by subsets of \(\omega\). Shapes, inclusions of shapes and local atomic diagrams can now be coded by reals. The potentially large ordinals for marker arguments remain local values, outside the shape. In the test of \(J(x,v)\), one checks for a common slot number among the allowed countable list. Both records supply their corresponding equalities in the atomic diagrams. A tuple of assigned values is required to exist as a tuple in the local extension where it belongs. This condition is required also in taking a subframe.

In (5.1) start with \(T_0=\mathcal P(\omega)\) and use
\[
                       T_{r+1}=T_r\times\mathcal P(T_0\times T_r).
\]
Then \(|T_r|\leq\beth_{r+1}\) in \(D\). The spaces and all countable lists of their elements are common to the two grounds and their local extensions, by the same distributivity bounds. The computation of one-sided extension types, compatibility, and the proof of Lemma 5.2 go through with the new shapes. The ordinary extension requirements of Section 6 therefore still prove the truth calculation of Lemma 7.1, comprehension and the two interpretations.

### Simultaneous extension requirement

Use in addition the following bookkeeping. Over each subframe \(F\), consider a countable list of pairs of locally possible and jointly compatible extension types at a fixed depth \(r\). The old distinguished variable values may vary with \(n\), provided that each side has the list of its old data in \(W_i(F)\). Require the list of extension shapes and type pairs to belong to \(D\). Demand realizations on extensions \(F_n\) of \(F\) disjoint outside \(F\), all lying in a single later frame and with the list of their distinguished values in the corresponding larger local extension.

To prove that this requirement can be met, let \(B\) be the current frame containing \(F\). On each side work first in \(W_i(F)\). For each \(n\) take local low arguments, a quotient condition and names for the new data forcing the requested \(r\)-type. These choices are possible by the definition and the truth lemma, strengthening the condition when needed to fix the names. Use Collection and Choice there to take the entire list. The ordinal index lists determining the auxiliary forcing templates belong to \(D\), since even the combined list is countable.

Index the new coordinates disjointly, allowing fresh copies even of identical marker specifications. The tuple of the chosen quotient conditions gives a condition in the product described above. Take a generic through it over the larger \(W_i(B)\), using the countable combined quotient for the fresh slots over \(F\). Just as in Lemma 5.2, this produces a generic combined extension, and each projection to \(F_n\) over \(F\) is a quotient generic. Evaluate the chosen lists of names on these respective projections. Each value belongs to its projected local extension, and the entire evaluation list belongs to the combined local extension. The calculations of the requested types are made separately in these projections. Compatibility supplies every required permission on each \(F_n\). There is no extra marker joining different fresh lists, so the union with \(B\) is legal. This proves the simultaneous requirement.

There are only countably many such requests externally, since the two lists of old data and the list of type pairs have to belong to the specified countable models. They may be included in the same enumeration of requirements as before.

### Deriving choice

Fix an instance
\[
 \forall n\in\omega\ \exists X\ \varphi(n,X,\vec a)
\]
on one side \(i\), and a frame \(F\) containing the parameters. Use the records of Proposition 7.2 with \(n\) as the varying native set parameter, at depth \(r+1\) where \(r\) is the depth of \(\varphi\). The opposite type is constant. The native list of types as \(n\) varies belongs to \(W_i(F)\) by Replacement, hence to \(D\) by the common type bounds. The truth calculation now gives, for every \(n\), a compatible pair of possible extension types at depth \(r\) with a distinguished class witness passing the test for \(\varphi\). The entire search is on the common codes. Use the ground well-order to choose the list of such pairs in \(D\).

Apply the simultaneous extension requirement. The projected witnesses \(X_n\) satisfy the matrix in the final structure by Lemma 7.1, and their entire list belongs to one local extension. The tagged join \(\{(n,x):x\in X_n\}\) there is a subset of \(M_i\), hence belongs to the class domain. This proves \(\mathsf{CC}_\omega\) for arbitrary two-sorted formulas with parameters.

On the other hand the permitted \(U(\xi)\) markers give a branch individually at each \(\xi<\chi\). If a single class coded a choice of such branches, in its local extension each of its sections would be a branch of the corresponding tree. By the extra-coordinate assertion that extension would have to contain a marker slot for every \(\xi<\chi\). This contradicts the internal countability of its slot list and preservation of \(\chi=\omega_1\). This proves failure of \(\mathsf{CC}_{\omega_1}\).

For nonstandard grounds use internally countable lists throughout, with the shape and diagram tests performed on the common real codes. The simultaneous construction uses the internal sequence of names and a single generic through the combined condition. The external enumeration only schedules these coded requests. The forcing, diagram and truth arguments of Section 10 then apply with these modifications. This completes the proposed further theorem. \(\square\)

## 13. Two variants and the first possible rank of disagreement

**Corollary 13.1.** The construction also proposes non-tightness of
\[
  \mathsf{KMC}+\mathsf{CC}_\omega+V=L,
\]
where \(V=L\) is in the set language.

*Proof.* Take \(D_0=D_1=D\) and \(c_0=\varnothing,\ c_1=\{0\}\). In both models use the canonical \(L\)-order to index the low arguments of \(J\). The condition on the type spaces is immediate. The two models have the very same set universe. A class branch through the tree for \(B(0)\) exists exactly on side one, by Section 6. The tree is defined without using the bits of \(c_i\). Use this opposing sentence in the two axiom lists of Section 9. \(\square\)

**Proposition 13.2.** Any two transitive mutually interpretable models of \(\mathsf{KM}\) have the same \(V_{\omega+\omega}\).

*Proof.* In one model define the correspondence between its integers and representatives of interpreted integers using a list of representatives from zero through the prescribed numeral, with each term the interpreted successor of the preceding one. All integers are standard and a finite tuple of classes can be coded by one class. The external identification with the other transitive model must take these interpreted numerals to the true numerals. Using the canonical Ackermann codes of hereditarily finite sets gives a uniform correspondence for \(V_\omega\).

Suppose the correspondence has been defined through \(V_{\omega+n}\), for a fixed external \(n\). Given a representative of an interpreted subset of this rank, form by comprehension its trace on the corresponding actual elements of \(V_{\omega+n}\). This is a set by amenability. Thus all such subsets in the other model occur here. Using the converse interpretation gives the reverse inclusion. Equality of the trace with a prescribed set also defines the correspondence at the next rank. Induct on standard \(n\) and take the union externally. This argument uses a separate formula at each \(n\). \(\square\)

**Proposed sharpness.** Under the \(\beta\)-model hypothesis there are transitive bi-interpretable models of \(\mathsf{KMC}+\mathsf{CC}_\omega\) disagreeing already at \(V_{\omega+\omega+1}\), with different set theories.

*Proof.* Let \(D\) be the countable transitive ground of Section 2. In \(D\) put \(\rho_n=\aleph_{n+1}\) and take the full support product
\[
           P=\prod_{n<\omega}\operatorname{Add}(\rho_n,1)
\]
with conditions of size less than \(\rho_n\) in the \(n\)-th factor. Its size is at most \(\aleph_{\omega+1}^D\) by GCH in \(D\). We construct two \(P\)-generics \(G,H\) over \(D\), regarded as sequences of subsets, such that
\[
   H_n=G_n\mathbin{\triangle}d_n\quad(d_n\in D)
              \text{ for every }n,\qquad H\notin D[G].
\]
The sequence of the \(d_n\) need not belong to \(D\).

Enumerate the dense open subsets of \(P\) in \(D\) and the possible ground names for the bit graph of \(H\). At step \(n\), maintain a pair of conditions with their first \(n\) coordinates matched by the fixed bit changes there, including agreement of their domains. Meet the next dense set on each side in turn, copying each extension on these old coordinates with the changes. Pick a bit at coordinate \(n\) not in the second condition. Strengthen the first condition to decide its value in the next name, understood as the membership decision at that bit. Copy any required changes on the old coordinates and give the new bit in the second condition the opposite value. Extend both \(n\)-th conditions to have equal domains, using the union of their domains, and freeze their difference there, zero elsewhere, as the next \(d_n\in D\). This proves the two assertions by genericity and diagonalization.

For every \(n\) the finite initial extensions by coordinates \(k<n\) coincide. Each contains all the subsets of \(\aleph_n^D\) in its corresponding full extension. To see this, force with the tail first. It is \(<\aleph_{n+1}^D\)-closed. The remaining initial product has size at most \(\aleph_n^D\), so a nice name for any subset of \(\aleph_n^D\) is coded by a subset of a ground set of size at most \(\aleph_n^D\), already in \(D\). This proves the assertion. In particular all the finite ranks \(V_{\omega+n}\) in the two extensions agree. Explicitly start with the common enumeration of the hereditarily finite sets by integers. Given a common enumeration of \(V_{\omega+n}\) by \(\aleph_n^D\) from the initial extension, enumerate its subsets by the above nice names, of which there are at most \(\aleph_{n+1}^D\) in \(D\). This gives the next common enumeration.

On the other hand in \(D\) take injections \(j_n:\rho_n\to V_{\omega+n+1}^D\). Then
\[
                        \{(n,j_n(\alpha)):\alpha\in H_n\}
\]
is a subset of the common \(V_{\omega+\omega}\) belonging to \(D[H]\) but not \(D[G]\), since it recovers \(H\).

For an explicit disagreement in set theory, one may further collapse \(\aleph_{\omega+3}^D\) to \(\aleph_{\omega+2}^D\) on the second side by partial functions of size less than \(\aleph_{\omega+2}^D\). Prior to this collapse both cardinals are preserved by smallness of \(P\). The collapse adds no subsets at the finite ranks in question. The new second ground and \(D[G]\) therefore differ on whether the ordinal \(\aleph_{\omega+3}^L\) is a cardinal. All forcing here has size less than \(\kappa\).

Use these two countable grounds in the frame construction. Let \(c_i\) be a bounded subset of \(\kappa\) coding the corresponding generics, and allow \(B(\alpha)\) for all \(\alpha<\kappa\). In the construction of the trees continue to use \(D\). The two new grounds have its same countable lists of ordinals because the product and the extra collapse add none. The separating cones remain \(\kappa\)-cc by smallness. In Lemma 5.1 the common spaces \(T_r\) and their countable lists need only be in both grounds. They are, since each fixed such space and the requisite lists are coded at a fixed finite rank above \(\omega\). Their native power sets there agree. For simultaneous choice in Section 12 take a well-order of the required finite-rank space from either ground. It too belongs to the common finite-rank region. Thus selection of a countable list of compatible codes can be made in both. The bookkeeping ranges over these common codes. All the frame, interpretation and comprehension arguments therefore apply to the stated set universes. \(\square\)

## 14. Other regular support bounds

**Proposed generalization of Section 12.** Let \(\chi<\kappa\) be any infinite regular cardinal of the ground. The same construction gives parameter-free bi-interpretable models of \(\mathsf{KMC}\) with different answers to \(V=L\), with class choice for every well-ordered length of cardinality less than \(\chi\), and with failure of class choice at \(\chi\). In this assertion a fixed model of the ground theory and a specified \(\chi\) in it are understood. The interpretation formulas need no parameter naming that cardinal.

*Proof.* Use \(\lambda=(\beth_\omega(\chi)^+)^D\), where \(\beth_0(\chi)=\chi\), and take the same small forcing at \(\lambda\). The low forcing and all local extensions preserve \(\chi\). Use systems of size less than \(\chi\) and the marker family \(U(\xi)\) for \(\xi<\chi\). In Lemma 3.1 take special heights of cofinality \(\chi\). For bounded labels below \(\beta<\delta\) the number of tasks is at most \(2^{|\beta|+\chi}<\delta\). Take \(\chi\) batches. At every proper limit of batches the supremum has cofinality less than \(\chi\), so unions are legal. Coordinates in a system of length \(\nu<\chi\) can be separated by a block of length less than \(\chi\) allowing \(\nu\) different binary strings, since no new limit inside such a block is special. At a fixed height the number of tuples is still below \(\kappa\). To exclude an additional branch take the supremum of fewer than \(\chi\) separation heights, still below \(\kappa\). The same common-height arguments apply to fewer than \(\chi\) many disjoint enlargements with total size less than \(\chi\).

Use lists of length less than \(\chi\) for slots and assignments. Shapes, inclusions and atomic diagrams are coded by subsets of \(\chi\), since the actual low marker indices remain private to their respective local records. Put \(T_0=\mathcal P(\chi)\), with the recursion of Section 12 above it. Then \(|T_r|\leq\beth_{r+1}(\chi)\). The \(T_r\) and the lists of fewer than \(\chi\) elements of each \(T_r\) are common sets by closure of the forcing adding \(c\) and distributivity of the local products.

For each \(\nu<\chi\) apply the simultaneous requirement to lists of length \(\nu\). The union of their fresh slots has size less than \(\chi\) by regularity. In each projected old extension, Collection and Choice provide a \(\nu\)-list of local arguments, quotient conditions and names forcing the corresponding witness types. The product condition exists by the size bound and the common-height argument. A generic through it over the current larger frame realizes the types in their separate projections and yields the \(\nu\)-list of evaluations in the combined extension. This applies also to names for classes. As in Section 12, the list of required types for an instance of choice over \(\nu\) is in the common ground. Including all these coded requests in the enumeration proves the scheme simultaneously for every \(\nu<\chi\), as computed in the models. A bijection in the set universe with any well-ordered index set of size less than \(\chi\) gives the general instance. The \(U\)-trees give the failure at \(\chi\) since one local extension has fewer than \(\chi\) slots.

Finally the following characterization recovers \(\chi\) before any of the tree prescriptions of Section 3 are interpreted. Take the least ordinal \(\xi\) for which a single class codes a family of \(\xi\) binary trees of height the ordinals, each with a class branch, but with no class coding a branch at every coordinate. For shorter lengths this is ruled out by the established choice scheme. At \(\chi\) take the family of trees for the \(U(\xi)\)-markers. Its entire table belongs to the ground, since all its trees have zero raw inputs. It is a class of the empty local extension, and provides the required failure. This proves the parameter-free characterization. \(\square\)
