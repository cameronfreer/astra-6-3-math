# The nonprincipal ultrafilter question in Glazer’s April 2025 thread

This note concerns the [conservativity question](https://x.com/ElliotGlazer/status/1911932837051466068) and the [proposed tree test](https://x.com/ElliotGlazer/status/1911933611990999195). Work in ZF unless indicated. A projective sentence here is a sentence of second-order arithmetic, with the usual coding of sequences by reals. The two tasks are to find a projective consequence of a free ultrafilter on \(\omega\) unprovable in ZF, or to show that all its projective consequences are already theorems of ZF. The former task does not require the particular numerical bound on the complexity of the coding in the tweet.

## 1. Exact transcription of the test in second-order arithmetic

Write \(xE_0y\) for finite symmetric difference on \(2^\omega\) and set
\[
      xQy\ \longleftrightarrow\ xE_0 y\ \lor\
                                     xE_0(\omega\setminus y).
\]
On a set \(X\subseteq 2^\omega\) closed under finite changes and complements, a choice for \(Q\) is a subset \(D\subseteq X\) constant in membership on \(E_0\) classes and satisfying
\[
                x\in D\quad\longleftrightarrow\quad
                     \omega\setminus x\notin D\qquad(x\in X).
\]
There is no requirement of closure under intersections in this definition.

Take a rooted tree \(T\subseteq(2^\omega)^{<\omega}\), and for every \(r\in T\) a countable such set \(X_r\) and a map \(F_r\) from the choices on \(X_r\) to immediate successors of \(r\). Suppose the data have a simultaneous projective definition. Then the assertion that every such system has an infinite branch is projective at each *fixed* bound on the code complexity, including the proposed \(\Sigma^1_{10}\) bound. Use universal predicates at that bound for \(T\), the relation \(x\in X_r\), and the graph of the map on codes. A code for a choice consists of a list of \(X_r\) with a bit on each occurrence, permitting repetitions and an empty marker. Require exact coverage by the list, the two displayed compatibility requirements, and independence of the output from the presentation of the marked set. The local quantifiers over lists and function values, and the final quantifier over branches, are all real quantifiers. The complexity of the whole implication need not be \(\Sigma^1_{10}\).

If \(U\) is a free ultrafilter on \(\omega\), let \(D_r=U\cap X_r\). This is an actual choice on \(X_r\). For any one \(r\) a code exists by countability. The value \(F_r(D_r)\) is unique independently of the code. Consequently the successor map is a set function by Separation and Replacement, and recursion on \(\omega\) gives a branch. There was no choice of presentations along the branch. The same proof uses just a simultaneous \(Q\)-choice on the union of the sections. For a single descending chain of countable sections there is no automatic sequence of their enumerations.

## 2. A constraint on any negative example

There is an intrinsic fair probability on choices on a given countable \(X\). Enumerate the represented \(Q\)-classes without repetition using some enumeration of \(X\), choose the first representative of each under this enumeration, and assign one fair independent bit per class. For infinitely many classes this is the standard probability on \(2^\omega\), for finitely many the uniform distribution on a finite cube. Any two enumerations give probability spaces related by a coordinate permutation and coordinate-wise flips. The transformations preserve cylinder lengths, Borel probability and its completion. Statements below involving a single fiber can equivalently be made with compatible inner and outer fair contents through open covers and closed subsets.

**Atom criterion.** Suppose at every \(r\) some successor fiber of \(F_r\) contains a closed subset of strictly positive fair measure. Then \(T\) has a branch in ZF.

For the proof assign to each successor the supremum of the measures of closed subsets of its fiber. These numbers do not depend on the enumeration. Their sum on every finite family of distinct successors is at most one, by finite approximation and additivity on disjoint closed sets. Thus if one of them is positive, the maximum is positive and the set of maximizers is finite and nonempty. Choose the lexicographically least maximizing successor, using the appended real. This is a single-valued definition independent of all local enumerations. Recursion gives the branch. The proof does not require a common family of closed witnesses.

Under countable choice for reals this applies in particular if at every node the set of possible outputs is countable and all the fibers are Lebesgue measurable. In that case, fix any one local enumeration of the outputs and apply countable subadditivity to rule out a cover by null fibers, then use inner regularity on a positive fiber. One can work with real codes for open covers throughout. The countable choice qualification matters in this corollary because even countable unions of countable sets of reals need not be null in bare ZF. It is unnecessary if at a node one is given a countable Borel partition with a simultaneous sequence of Borel codes and the corresponding positive closed-subset conclusion.

Hence a branchless system forces a node at which **every** fiber has inner measure zero. With countable choice and countable images this requires a nonmeasurable fiber. The criterion alone does not address a map whose push-forward is nonatomic on uncountably many possible successor reals.

## 3. Running parity and a countable separation lemma

Here is a way to extract an invariant new real from arbitrary \(Q\)-choices if their decisions admit a suitable presentation. It does not require the finite intersection property. The presentation requirement is substantive.

Let \(C\) be a single \(E_0\) class, and \(\mathcal I\subseteq 2^\omega\) a family of characters. For \(y\in C\), \(I\in\mathcal I\), put
\[
        s_I(y)(k)=|y\cap I\cap(k+1)|\pmod 2 .
\]
Take \(X\) to be the closure of these reals under complements and finite changes. For a choice \(D\subseteq X\) write \(b_I(y)=1\) if \(s_I(y)\in D\), zero otherwise. Then for any finite \(F\subset\omega\)
\[
               b_I(y\mathbin\triangle F)
                   = b_I(y)\oplus (|F\cap I|\bmod 2).             \tag{1}
\]
After the last point of \(F\), the two running parities differ by precisely the stated amount. This calculation is uniform, including the case of finite \(I\).

Let \(R_0\subset 2^\omega\) contain all the reals of some transitive model of ZFC with the true integers. For the next lemma take \(\mathcal I=R_0\) and suppose \(C\cap R_0=\varnothing\). Use the following elementary closure property of \(R_0\), which holds when it is exactly the reals of such a model. For each real in \(R_0\) coding a sequence \((D_n:n<\omega)\) of sets of finite subsets of \(\omega\) with arbitrarily high nonempty supports, some \(I\in R_0\) has odd intersection with one member of each \(D_n\). Here arbitrarily high means that for every \(k\) there is a nonempty \(F\in D_n\) with \(\min F>k\). Successively take the least such \(F_n\) above all previously used supports and put just \(\min F_n\) into \(I\). In fact closure under arithmetic definitions suffices.

Suppose a nonempty \(A\subseteq C\) and a sequence \((A_n:n<\omega)\) of subsets of \(A\) are available by one definition from the data and \(D\). Require that for every \(I\in\mathcal I\) at least one nonempty \(A_n\) has \(b_I\) constant there. Empty \(A_n\)'s are allowed. Then the same data define a real outside \(R_0\).

Indeed, if some \(A_n\) is nonempty finite, use the lexicographically least point in the first such set. Otherwise for each nonempty \(A_n\) form
\[
     D_n=\{F\in[\omega]^{<\omega}:\exists y\in A_n\
                              (y\mathbin\triangle F\in A_n)\}.
\]
These sets have arbitrarily high nonempty supports, since infinitely many points cannot have pairwise different \(k\)-bit prefixes. For empty \(A_n\)'s use all finite subsets. The simultaneous code of the \(D_n\)'s must be outside \(R_0\). Otherwise take \(I\in R_0\) splitting them as above. No nonempty \(A_n\) can have \(b_I\) constant, by (1). This proves the claim.

The existence of a countable list in the ambient model is insufficient. If \(C\) is nonempty, one can always enumerate its points after choosing any member. What matters is having the list by an invariant definition, so that the extracted real is a function of the choice and of the prescribed fixed data. The lemma also applies to a list of sets of pairs \((y,d)\) with auxiliary witnesses \(d\), by projecting the sets to their first coordinates.

### 3.1. A sufficient topological presentation

For fixed data consider a domain \(P\subseteq 2^\omega\) with a surjection \(a:P\to A\subseteq C\). Require the projections \(a[P\cap[s]]\), \(s\in 2^{<\omega}\), to have a simultaneous definition as above. If for every \(I\) the bit \(b_I(a(d))\) is constant on some nonempty relative cylinder in \(P\), the lemma applies. It is enough that for every \(I\) this function have a relative continuity point, allowed to depend on \(I\).

For example take \(R_0=\mathbb R^L\). Suppose that for the given \(D\) there is a countable forcing \(\mathbb P\in L\), a filter \(G\) generic over \(L\), and \(y\in C\) such that \(D,y\in L[G]\). Then a real outside \(L\) can be defined uniformly from \(C,D\). Choose the constructibly least triple consisting of the forcing and names \(\dot y,\dot v\) admitting such a realization with \(\dot y[G]\in C\) and \(\dot v[G]\) the bit function \(I\mapsto b_I(\dot y[G])\) on \(R_0\). The names can be taken to be nice names for subsets of \(\omega\) and \(R_0\) respectively. Use a fixed constructible enumeration of the forcing. For each condition take the set of first coordinates of all realizing pairs \((y,G)\) whose filter contains that condition. For a given \(I\) one realizing generic meets the dense set deciding \(I\in\dot v\), so some nonempty such projection has that bit constant. Section 3 now gives the desired real. Everything in this paragraph is a set-theoretic definition, with no projective complexity bound asserted for the selection of a forcing name.

### 3.2. A precise mismatch with the countable-section problem

In the last example the character family consists of **all** constructible reals and the \(s_I(y)\) need not form a countable set in a Cohen extension. Collapsing \(\omega_1^L\) makes the character family countable, but it no longer follows that an arbitrary choice is in a generic extension of \(L\) by a countable forcing. A code enumerating \(R_0\) in the larger model is also not a fixed input one can choose simultaneously at every level of a branch. These two observations prevent using 3.1 as a proof of nonconservativity.

## 4. A forcing test that defeats the simplest parity construction

Section 3 depends on obtaining a common invariant network. The dependence can be seen even if one asks the choices to respect every finite Boolean relation realized by the queried running parities. This is a statement about a particular proposed construction, not conservativity.

Take ground \(L\). Inside \(L\) choose representatives \(\mathcal B\) for a vector-space basis of \(\mathcal P(\omega)/\mathrm{Fin}\) over \(\mathbb F_2\), with addition symmetric difference. Ground \(\mathcal I=\mathcal P(\omega)^L\) has size \(\omega_1^L\). Force with
\[
              \mathbb P=\mathrm{Fn}(\omega,2)\times
                             \mathrm{Fn}(\mathcal B,2)
\]
using finite functions, and write \(r\) and \(v\) for the two generic objects. For any old \(I\), uniquely write
\[
            I=D_I\ \triangle\ \mathop{\triangle}_{B\in H_I} B,
                 \qquad D_I\text{ finite},\quad H_I\subseteq\mathcal B
                                              \text{ finite}.
\]
For \(y=r\triangle F\in C=[r]_{E_0}\) set
\[
           b_I(y)=
          \bigoplus_{B\in H_I}v(B)\ \oplus\
             (|D_I\cap r|\bmod 2)\ \oplus\ (|I\cap F|\bmod 2).     \tag{2}
\]
This has exactly the covariance (1). The entire function \(b\) and \(C\) are invariant under the following ground automorphisms indexed by finite \(E\subseteq\omega\):
\[
           r\mapsto r\triangle E,\qquad
           v(B)\mapsto v(B)\oplus (|B\cap E|\bmod 2).
\]
Indeed the correction to the first two terms in (2) is \(|I\cap E|\bmod 2\), which cancels the change to the last term for any fixed \(y\in C\).

These automorphisms act weakly homogeneously. For any two conditions first flip as required on the common first-coordinate domain. To correct all discrepancies in the common second-coordinate domain \(B_1,\ldots,B_k\), use a finite additional \(E\) beyond that first domain. The vectors
\[
                 (\mathbf 1_{m\in B_j}:1\le j\le k)
\]
span \(\mathbb F_2^k\) on every tail of \(\omega\). Otherwise a nonzero linear functional vanishing on one tail gives a nontrivial finite sum of \(B_j\)'s equal to zero modulo finite, contradicting the basis property. Thus the additional flips can be made as claimed. It follows by invariance and the forcing theorem that any real definable from \(C,b\) and old parameters in this extension is constructible. Indeed any proposed disagreement about a bit of the uniquely defined real could be translated to compatible conditions. The same argument applies if we add in product with \(\mathbb P\) a weakly homogeneous ground forcing, using the product group.

For each finite list of distinct basis members \(B_1,\ldots,B_k\), every binary pattern of their running parities \(s_{B_j}(r)\) occurs on infinitely many integers. To see this extend the Cohen condition beyond its domain, setting finitely many new bits to correct the current parity vector using the tail spanning property, and arrange the end of this finite segment past any given integer. These are ground dense conditions. It follows that the requirements that the ultrafilter contain \(s_I(y)\) exactly when \(b_I(y)=1\), for all \(y\in C\) and old \(I\), are finitely consistent with the cofinite filter. Indeed each finite test reduces modulo finite to a finite set of basis decisions with prescribed bits \(v(B_j)\). We may thus define the selected \(E_0\) classes on all queried \(Q\)-classes by (2), with no conflict. Even a free ultrafilter extending these choices exists in the full extension, by choice there. We only claim invariance for its specified decisions, not for any full extension of them.

Now take the product also with \(\mathrm{Coll}(\omega,\omega_1^L)\). The queried section \(X\) consisting of finite modifications and complements of all the \(s_I(y)\)'s is countable in the full extension. The choice \(D\) given by (2) is a subset of this countable section and is definable from \(C,b\). Every real defined from \(C,D\), the ground data and ordinals is still in \(L\). Thus no uniformly definable map on these data can be guaranteed to return a nonconstructible real for *every* choice, even if the choices are restricted to those extending to a free ultrafilter. In particular the hypotheses of §3.1 do not follow merely from the final countability of the character family.

This does not show that \(C\) is projective in that extension. In fact the ambient product is homogeneous and \(C\) is an extra parameter here. The proof rules out a proposed intrinsic decoder from the orbit and the running-parity decisions alone. If later coding to single out the orbit changes the theory of the reals with those parameters, that extra coding must be analyzed separately.

## 5. A free ultrafilter with the Feferman–Lévy real domain

**Theorem.** Work over a ground model \(M\) of ZFC. Let \((\kappa_n:n<\omega)\) be a sequence of ground cardinals such that
\[
        \kappa_0\ge 2^{\aleph_0},\qquad
        \kappa_{n+1}\ge 2^{\kappa_n}.                               \tag{3}
\]
Use the finite-support product of \(C_{\kappa_n}=\kappa_n^{<\omega}\), ordered by end extension. In its generic extension let \(R_n\) be the set of reals of the extension by coordinates \(0,\ldots,n\), and set \(R_*=\bigcup_n R_n\). There is an inner model \(W\) of ZF in this same full extension such that
\[
     \mathbb R^W=R_*,\qquad
     (R_n:n<\omega)\in W,\qquad
     W\models\mathsf{UF}(\omega).                                   \tag{4}
\]
Here reals are identified with subsets of \(\omega\) and \(\mathsf{UF}(\omega)\) asserts the existence of a free ultrafilter on \(\omega\). Each \(R_n\) is countable in \(W\). The proof is a set-forcing argument over ZFC. It needs no large cardinal and no regularity of the individual \(\kappa_n\).

In particular over \(L\) one may use \(\kappa_n=\aleph_{n+1}^L\). If an initial countable Cohen collapse is included in the presentation of the product, work over the extension by that first coordinate, which still satisfies CH in this example. Its reals are included in \(R_0\). Every projective sentence with parameters in \(R_*\) has exactly the same truth value in \(W\) as in any ZF model with this real domain in the full extension, including the usual Feferman–Lévy symmetric model. In fact the structures of second-order arithmetic are identical.

The assertion in (4) is about a new inner model. It does not assert membership of the ultrafilter in the particular symmetric model originally used to obtain \(R_*\).

### 5.1. The one-step forcing

Temporarily work in an arbitrary ZFC ground \(V\). Let \(U\) be a free ultrafilter on \(\omega\) in \(V\), and \(\rho\) an infinite ordinal with \(|U|\le|\rho|\). After forcing with \(C_\rho\) the old family \(U\) is countable. Define
\[
    Q(U)=\{A\subseteq\omega:(\forall E\in U)\ |A\cap E|=\aleph_0\},
    \qquad A\le B\ \longleftrightarrow\ A\subseteq^*B.               \tag{5}
\]
All subsets of \(\omega\) in the collapse extension are considered here. This is a preorder. We may use its separative quotient and Boolean completion when discussing isomorphisms.

In the collapse extension \(Q(U)\) is countably closed. Given a descending sequence \(A_j\), enumerate the old \(U\) as \((E_j:j<\omega)\), repeating each element infinitely often. Choose strictly increasing integers
\[
             k_j\in E_j\cap\bigcap_{i\le j}A_i.
\]
These intersections are infinite since \(A_j\) is almost contained in every earlier \(A_i\). The range of the \(k_j\)'s is a positive lower bound. Thus \(Q(U)\) adds no reals. Given a generic \(H\) for it, put
\[
             U'=\{X\subseteq\omega:(\exists A\in H)\ A\subseteq^*X\}.
                                                                         \tag{6}
\]
For every \(X\) in the collapse extension and every positive \(A\), one of \(A\cap X,A\setminus X\) is positive. Otherwise two witnesses in the old \(U\) have intersection almost disjoint from \(A\). Also \(A\cap E\) is positive for every old \(E\in U\). These density statements and directedness give a free ultrafilter \(U'\supseteq U\) on **all** the reals after both steps.

### 5.2. Matching two collapse cones

Let \(p,q\in C_\rho\) and let \((D_j:j<\omega)\) be a ground sequence of open dense subsets of
\(C_\rho\!\downarrow p\times C_\rho\!\downarrow q\).
There is a ground isomorphism between the complete Boolean algebras of the two cones such that generics paired by this isomorphism meet every \(D_j\) jointly.

Build matched trees of strings starting with the pair \(p,q\). At a matched pair \(s,t\) on level \(j\), choose maximal antichains below \(s\) and \(t\), paired bijectively, with every matched pair in \(D_j\) and both components properly extending their respective parents. To do this let \(\lambda=|\rho|\) and enumerate the disjoint union of the two sets of extensions, with their sides marked, in order type \(\lambda\). If the currently considered extension is compatible with an already chosen child on its side, do nothing. Otherwise match it with an extension on the opposite side whose first digit beyond the parent is fresh among all children chosen on that side. There have been fewer than \(\lambda\) choices at every proper stage, including for singular \(\lambda\). Refine both components to proper extensions lying jointly in \(D_j\), using density and openness. The resulting antichains are maximal by the enumeration.

Do this at all matched nodes for \(\omega\) levels. Each level is predense below the relevant root. The union of the levels on either side is dense since the lengths grow by at least one per level. A sufficiently long node compatible with a given string extends it. The matching preserves order and incompatibility on these dense suborders, inducing the required Boolean isomorphism. A paired generic meets a matched pair on every level. The generics need not be mutually generic.

### 5.3. Cone homogeneity preserving the distinguished name

Take two conditions of \(C_\rho*\dot Q(U)\), written \((p,\dot A),(q,\dot B)\). If \(s\le p\), define in \(V\)
\[
          S_s=\{k:(\exists s'\le s)\ s'\Vdash k\in\dot A\}.
\]
Then \(S_s\in U\). Otherwise \(s\) forces \(\dot A\) disjoint from the old member \(\omega\setminus S_s\) of \(U\). Likewise \(T_t\in U\) for \(t\le q\) and \(\dot B\). For any \(E\in U\) and \(m<\omega\), one can pick \(k\ge m\) in \(S_s\cap T_t\cap E\) and refine each string separately to force \(k\) in its own name.

Fix a ground surjection \(e:\rho\twoheadrightarrow U\). For \(i,m<\omega\), require that the left string \(s\) have length \(>i\), and that for some \(k\ge m\) in \(e(s(i))\) the left and right strings separately force \(k\in\dot A\) and \(k\in\dot B\). These are countably many dense open conditions on the product, by first extending the left string past \(i\) and using the preceding paragraph. Apply §5.2, and denote the resulting Boolean isomorphism from left to right by \(\pi\). In the paired extensions the left collapse generic enumerates all of \(\rho\), so the common intersection meets every old \(E\in U\) infinitely often.

Here is the passage from this intersection to a two-step isomorphism. The paired collapse extensions are the same universe because \(\pi\) and its inverse are ground maps. Their actual second posets are identical, being given by (5) in that universe from the same old \(U\). Translate Boolean names along \(\pi\), and on the left put
\[
               \dot D=\dot A\cap\pi^{-1}(\dot B).
\]
The left cone forces \(\dot D\in Q(U)\) by the countably many tests just arranged. Thus \((p,\dot D)\) and \((q,\pi(\dot D))\) strengthen the original two conditions. The isomorphism of their two-step Boolean cones is obtained by lifting \(\pi\) with the identity on the common interpreted poset below \(D\). Explicitly, translating the second-coordinate names along \(\pi\) preserves forcing of their membership, order and compatibility in (5), and inverse translation gives the inverse map on the completions. The matched generic filters for the second poset coincide, including their upward closures to the whole poset. Consequently the two canonical names (6) agree under this isomorphism, in the sense of forced equality. So do the names of the real sets of the two-step models. Compatibility alone would not suffice for this last step.

## 6. Absorbing the auxiliary forcings while preserving every real layer

**Absorption lemma.** In ZFC, for any infinite cardinal \(\lambda\) and forcing \(Q\) having a dense suborder of size at most \(\lambda\),
\[
                      Q*\check C_\lambda\simeq C_\lambda .             \tag{7}
\]
The collapse on the left uses the ordinal \(\lambda\) of the model **before** \(Q\). The equality of the finite-string posets before and after \(Q\) is absolute. No assumption that \(\lambda\) remains a cardinal after \(Q\) is needed.

Indeed, pass to a dense product \(P\) of cardinality \(\lambda\), using the dense suborder of \(Q\) and strings on \(\lambda\), and add a top if necessary. Every cone has an antichain of size \(\lambda\) by extending the string by one digit. The generic collapse gives a name \(\dot f\) for a surjection \(\omega\twoheadrightarrow\check P\). Split each node at level \(j\) of a tree of conditions into a maximal antichain of size \(\lambda\) below it. Require each child to decide \(\dot f(j)=a\) and either extend \(a\) or be incompatible with \(a\). These requirements are dense. First split into \(\lambda\) incompatible extensions, refine each to meet the requirements, then complete to a maximal antichain within the dense set. The resulting tree is a copy of \(\lambda^{<\omega}\) with the extension order. It is dense since given \(a\in P\) one may strengthen \(a\) to force \(\dot f(j)=a\) for some \(j\), and a compatible member of level \(j+1\) must extend \(a\). This proof also applies to singular \(\lambda\).

### 6.1. Iterating the construction

Choose in \(M\) any free ultrafilter \(U_{-1}\) on \(\omega\), and put \(M_{-1}=M\). Iterate with finite support, writing
\[
    N_n=M_{n-1}[g_n],\qquad M_n=N_n[H_n],
\]
where \(g_n\) is generic for \(C_{\kappa_n}\) and \(H_n\) for \(Q_n=Q(U_{n-1})\) as computed in \(N_n\). Let \(U_n\) be given by (6) at that step. We verify inductively the following facts.

* The forcing through \(N_n\) is equivalent over \(M\) to the product of the first \(n+1\) collapses. The equivalences preserve all earlier \(N_i\).
* The cardinality of the reals in \(N_n\) is at most \(\kappa_{n+1}\), and \(\kappa_{n+1}\) is still a cardinal there.
* The forcing \(Q_n\) is countably closed and adds no reals. Thus \(R_n=\mathbb R^{N_n}=\mathbb R^{M_n}\), and \(U_n\) is an ultrafilter on this entire domain extending its predecessor.

Initially \(N_0\) is just a collapse extension, and \(U_{-1}\) has size at most \(\kappa_0\). Whenever the first assertion holds, the finite product has a dense set of size \(\kappa_n\) in the ground. It preserves all cardinals \(\ge\kappa_n^+\) by the chain condition. Its names for subsets of \(\omega\) may be taken from a family of ground size \(\le 2^{\kappa_n}\), by using one antichain or Boolean truth value per bit. This gives the second assertion by (3). The third assertion follows from §5.1 because the old ultrafilter has size at most \(|\kappa_n|\) in \(M_{n-1}\). At \(n>0\) this last inequality follows from the injection of \(R_{n-1}\) into \(\kappa_n\) already in \(N_{n-1}\) and the absence of new reals in \(M_{n-1}\). It is valid even if \(Q_{n-1}\) has collapsed the cardinal \(\kappa_n\).

For the next step work in \(N_n\), where \(\kappa_{n+1}\) is a cardinal and \(Q_n\) has size at most \(\kappa_{n+1}\). Apply (7) to \(Q_n*\check C_{\kappa_{n+1}}\). This gives the first assertion at \(n+1\) by replacing this block only, leaving the previous initial segments unchanged. The induction is complete.

To make explicit the generic identification at the limit, bracket the forcing as
\[
      C_{\kappa_0}*(Q_0*C_{\kappa_1})*(Q_1*C_{\kappa_2})*\cdots .
\]
Use names for the isomorphisms in (7) by the maximum principle in the respective ZFC models. Each new Boolean isomorphism extends the old one on the complete subalgebra through the previous bracket. The unions of the Boolean completions of finite initial segments, taken via these complete embeddings, are dense in the Boolean completions of the two finite-support limits, since every finite-support condition belongs to a finite initial segment. Thus the coherent isomorphisms extend to the limits. In either direction of the resulting generic correspondence, \(N_n\) is the ordinary extension through the \(n\)-th collapse, so every \(R_n\) is as in the statement of the theorem.

## 7. Symmetry and the inner model

In the full extension by the iteration, put
\[
  \vec R=(R_n:n<\omega),\qquad R_*=\bigcup_nR_n,\qquad U_*=\bigcup_n U_n .
\]
The last set gives a coherent ultrafilter on the real domain \(R_*\). We do not claim that it decides all reals of the full extension.

### 7.1. The tail assertion

Fix \(n\) and work over \(M_n\). Any two conditions in the tail have strengthenings whose Boolean cones are isomorphic preserving the names of \(\vec R,R_*,U_*\) up to forced equality, and fixing all parameters from \(M_n\).

Indeed take a common finite endpoint for the two supports. Work inductively through this finite segment. Given matched cones through a stage, identify the two intermediate extensions via the cone isomorphism. They have the same old ultrafilter by the induction hypothesis. Transport the next two conditions to this common extension and apply §5.3 there. By the forcing theorem and the maximum principle take names for the two refinements and their isomorphism over the already matched cones. Pulling back on the two sides gives refinements through the next stage and an isomorphism extending the old one, preserving all real layers so far and the newest ultrafilter. The induction starts with the identity on the base \(M_n\).

After the chosen endpoint there are no support requirements left on either side. The next posets are defined identically from the same interpreted parameters, so lift by the identity on these posets, taking no new refinements. At the limit extend the coherent maps by density of the finite initial segments as in §6.1. This preserves the names of all \(R_i,U_i\) and their stated combinations. Therefore no two conditions can force opposite truth values for a tail statement whose parameters are in \(M_n\) together with \(\vec R,R_*,U_*\).

### 7.2. No new real and a countable cover

Let \(A=\operatorname{tc}(\{\vec R,R_*,U_*\})\), including the displayed objects, and in the full extension take
\[
                       W=\mathrm{HOD}_{A}.
\]
Here the convention is hereditary definability from ordinals and finitely many **elements** of the transitive set \(A\), with \(A\) itself also allowed. This is the usual inner model of ZF. Equivalently for (4) one may use the constructible closure \(L(A)\), which contains \(A\) and its elements and is included in this hereditary definability class.

Each finite tuple of such parameters is definable from \(\vec R,R_*,U_*\) and parameters in some single \(M_n\). For \(R_i\) use \(\vec R\) and \(i\), and for individual reals use the stage containing them. The remaining objects in the transitive closure come from elementary tuple coding or are natural numbers. If a real is definable in the full extension using this tuple and ordinals, each of its bits is therefore decided by the tail over \(M_n\) by §7.1. Separation using the forcing relation in \(M_n\) recovers the real there. Conversely every real in \(R_*\) belongs to \(W\) by construction. Thus \(\mathbb R^W=R_*\).

The coherence of the \(U_n\)'s now gives \(W\models\) “\(U_*\) is a free ultrafilter on \(\omega\)”. For any finite Boolean test all sets involved occur together at one finite stage, and the real domain of \(W\) is exhausted by these stages. Finally \(R_i\) is counted by the next collapse. An enumeration of this nonempty set of reals is coded by one real in \(R_{i+1}\), hence belongs to \(W\). This holds separately at every \(i\). The sequence \(\vec R\) itself belongs to \(W\), as required. A simultaneous sequence of enumerations would contradict Cantor's theorem and is not produced. This finishes (4).

## 8. Consequences and comparison with the literature

### 8.1. Removing the inaccessible from a consistency question

Eleftherios Tachtsis derives the consistency of \(\mathsf{ZF}+\mathsf{UF}(\omega)+\aleph_1\nleq 2^{\aleph_0}\) from a strongly inaccessible cardinal. The paragraph preceding Definition 5.12 asks whether one can dispense with large cardinals. See [Tachtsis, *On free ultrafilters on \(\omega\) with well-orderable bases in ZF*, Theorems 4.1, 5.11 and 5.13](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/on-free-ultrafilters-on-omega-with-wellorderable-bases-in-mathsf-zf/B6BC8DDE55EE586AE76A29479F01521F).

Theorem (4) gives the stronger relative consistency
\[
  \operatorname{Con}(\mathsf{ZF})\ \Longrightarrow\
  \operatorname{Con}\bigl(\mathsf{ZF}+\mathsf{UF}(\omega)
                +\text{“}\mathbb R\text{ is a countable union of countable sets”}\bigr).
                                                                         \tag{8}
\]
For the starting consistency strength use \(L\). Here is the elementary point about \(\aleph_1\) in (8). If \(Y\subseteq\mathbb R\) is well-ordered, then the subsets \(Y\cap R_n\) are countable well-ordered sets. Merely knowing their order types separately countable would not give simultaneous enumerations in ZF. In our situation there is a direct argument for the desired conclusion using tail homogeneity.

Suppose \(f:\omega_1^W\to\mathbb R^W\) is an injection in \(W\). The set \(f\) has one definition from the allowed parameters, so by §7.1 the entire sequence of bits of its values is in one \(M_n\). Thus the range is contained in \(R_n\), countable in \(W\), which is impossible. This same argument shows every well-orderable set of reals in \(W\) is countable there. The more general implication in bare ZF appears in [Tachtsis, Theorem 4.1](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/B6BC8DDE55EE586AE76A29479F01521F/S0022481224000719a.pdf/on_free_ultrafilters_on_omega_with_wellorderable_bases_in_mathsf_zf.pdf#page=7).

Consequently no free ultrafilter in \(W\) can have a well-orderable base. Indeed a countable base is impossible in ZF, by taking finite intersections of an enumeration and recursively choosing two fresh integers from each such intersection to obtain a set splitting every base member.

### 8.2. The original symmetric model has the opposite answer

[Tachtsis, §6, Question (3)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/B6BC8DDE55EE586AE76A29479F01521F/S0022481224000719a.pdf/on_free_ultrafilters_on_omega_with_wellorderable_bases_in_mathsf_zf.pdf#page=24) asks about \(\mathsf{UF}(\omega)\) in the Feferman–Lévy model itself. The following argument works both with all row-preserving permutations of the collapse domains and with the subgroup of finite permutations. For these presentations see [Nyikos, discussion following Theorem 7](https://people.math.sc.edu/nyikos/Hardy.pdf#page=7) and [Miller, online appendix on the Feferman–Lévy model](https://people.math.wisc.edu/~awmille1/res/longbor.pdf#page=32).

Use finite partial functions on \(\omega\times\omega\), with values in the appropriate row cardinal. The filter of subgroups is generated by the subgroups fixing all rows below \(m\) pointwise, for \(m<\omega\). In particular a symmetric name has a support bound \(m\) beyond which every transposition of domain places in a single row fixes the name. Every real computed from one row is in the symmetric model. The whole real domain is the union of the real layers, since beyond any finite support bound the group acts weakly homogeneously by moving finite domains apart.

Suppose \(\dot U\) is a hereditarily symmetric name for a free ultrafilter in this symmetric model, forced to be one by some condition in the symmetric forcing relation. Choose a row \(i\) beyond the support bound for \(\dot U\), write \(g\) for its generic function, and take the real
\[
                  X(k)=\bigoplus_{j\le k}\mathbf 1_{\{g(2j)=0\}} .
\]
Strengthen the condition to \(p\) deciding \(X\in\dot U\). Choose an even place \(2a\) and an odd place \(2b+1\) of row \(i\) omitted by the finite domain of \(p\). The transposition \(\pi\) of those places fixes both \(p\) and \(\dot U\). By symmetry \(p\) forces the same membership verdict for \(\pi X\). Now strengthen \(p\) by assigning values \(0,1\) at those two places respectively. The two running parities differ exactly from index \(a\) onward. This gives the opposite verdict for a free ultrafilter, a contradiction.

One can equally use the ordinary forcing theorem here, working with the name for the ultrafilter on the union of the finite real layers. That domain is invariant under every row transposition, and being a free ultrafilter on the specified domain is absolute between the symmetric and full extensions. The argument in fact rules out even a simultaneous \(Q\)-choice on the whole domain in this symmetric model.

Combining §§5–7 with this calculation yields two inner models of the same full generic extension with identical second-order arithmetic and opposite answers to \(\mathsf{UF}(\omega)\). The ordinary model's symmetry group includes the transpositions just used. The model from §7 uses the smaller class of comparisons preserving (6), for which those transpositions are not available.

### 8.3. Implication for the projective test

Every projective instance of the branch assertion from §1, with arbitrary real parameters, holds already in the ordinary Feferman–Lévy real domain. For if the hypotheses hold there, use the identical real structure in \(W\) and apply §1. A branch is a real code, hence belongs to the original domain too. The argument applies to every projective consequence of \(\mathsf{ZF}+\mathsf{UF}(\omega)\) on this real domain. It leaves open whether an arbitrary real structure arising in a model of ZF has a companion satisfying \(\mathsf{UF}(\omega)\), or whether the projective theories of the two axiomatic systems coincide.

## 9. Transfer from arbitrary ordinal-definable covers

We use [the companion argument, A–F](projective-countable-cover.md) on the impossibility of projective countable covers. Say for this section that a cover is ordinal definable with parameters if it is definable using ordinals, a fixed set of ordinals \(S\), and a real \(p\). A cover consists of a single sequence of countable sets of reals with union all reals. Countability is computed in the ambient model. For this argument it is the sequence of sections that is definable, with no requirement on their enumerations.

**Transfer theorem.** Suppose \(V\models\mathsf{ZF}\) has such a cover. Fix any finite tuple of real parameters \(\vec r\). There is a forcing construction over a ZFC inner model of \(V\) giving a ZF model with a free ultrafilter and the same projective theory with parameters \(\vec r\). More precisely, for each fixed projective formula holding at \(\vec r\) in \(V\), the forcing over that inner model makes the same formula hold in its companion \(W\) of §7. In particular no projective separation of \(\mathsf{ZF}\) from \(\mathsf{ZF}+\mathsf{UF}(\omega)\) can be witnessed by a countermodel with an ordinal-definable cover in this sense.

Let \(H=\mathrm{HOD}_{S,p,\vec r}^V\), \(\kappa=\omega_1^V\). Parts A–C of the companion argument give the following facts.

1. In \(H\), \(\kappa\) is a strong limit cardinal of cofinality \(\omega\).
2. Each real of \(V\) is in some \(H[G]\subseteq V\) for a forcing in \(H\) of \(H\)-size \(<\kappa\).
3. Replace each existential real quantifier, working recursively from the inside, by the assertion that there exists a forcing of size \(<\kappa\) and a condition forcing that some real satisfies the translated matrix. Keep the ordinal \(\kappa\) fixed through all steps. With this translation, for each projective formula \(\psi\),
\[
                         V\models\psi(\vec r)
       \quad\Longleftrightarrow\quad H\models\psi^\star(\kappa,\vec r).
                                                                         \tag{9}
\]
The two facts about the worlds in this translation are that every new real can be put into a further small extension of any given world, and that every small forcing condition in any world can be realized by a generic already in the ambient universe.

In \(H\) choose \((\kappa_n)\) as in (3), cofinal in \(\kappa\) with every term strictly below it. Apply §§5–7 over \(H\).

### 9.1. Checking the same translation in the companion

Work in the full generic extension of \(H\), where the ordinary finite-collapse extensions are \(N_n\) as in §6.1. The structure of reals in \(W\) has domain \(\bigcup_n\mathbb R^{N_n}\). Use as worlds all small generic extensions \(H[G]\) contained in some \(N_n\), allowing \(H\) itself. No inclusion between \(H\) and \(W\) as classes is needed.

Given a world \(H[G]\subseteq N_n\) and any \(y\in\mathbb R^W\), take \(m\ge n\) so that \(y\in N_m\). This is a further world. By the intermediate model theorem the step from \(H[G]\) to \(N_m\) has a presentation of size below \(\kappa\), since the Boolean completion of the finite product over \(H\) has \(H\)-size below \(\kappa\). See part B of the companion argument for the quotient calculation.

Conversely, let \(P\) have size \(<\kappa\) in \(H[G]\subseteq N_n\), and let \(q\) be any condition. Both the poset and the set of all its dense subsets in \(H[G]\) have wellorderings of length \(<\kappa\) there, by preservation of strong limit under small forcing. These wellorderings belong to \(N_n\). Choose a later finite stage \(N_m\) counting their lengths, and in \(N_m\) construct a filter \(J\) through \(q\) meeting each of the listed dense sets. Then \(H[G][J]\subseteq N_m\) is a further world, since a two-step iteration of these small forcings has a small presentation by fixing the size of the second forcing below a condition, as in part B. In particular every real of this world belongs to \(\mathbb R^W\).

Thus the identical induction applies with the real structure of \(W\) in place of that of \(V\), giving
\[
                         W\models\psi(\vec r)
           \quad\Longleftrightarrow\quad H\models\psi^\star(\kappa,\vec r).
                                                                         \tag{10}
\]
All uses of satisfaction in (9)–(10) may be made formula by formula. This is a relative consistency transfer, with no assumption that the full product generic over \(H\) can be found inside \(V\). For each proposed projective counterexample apply (9) to its negation and use the forcing theorem over \(H\) for (10).

### 9.2. Why the ultrafilter cannot be coded too low

In a universe with an ordinal-definable cover in the sense above, every subset \(Y\) of the reals belonging to \(L(T,\mathbb R)\) for some set of ordinals \(T\) has the Baire property. Indeed use the Boolean evaluation of [part F of the companion argument](projective-countable-cover.md), adding \(T\) and the finitely many real parameters of the term for \(Y\) to the definition of \(H\). For the Cohen algebra take the Boolean truth value of “the generic real belongs to \(Y\)”. Every Cohen generic over \(H\) in the universe satisfies this equivalence. The set of dense subsets of Cohen forcing in \(H\) has a single enumeration in the universe by strong limit and countability below \(\kappa\). The generics therefore include a coded comeager set. On them the truth value agrees with the open set of strings below it, as required.

In particular a free ultrafilter cannot belong to any such \(L(T,\mathbb R)\). For a direct proof fix a Cohen condition deciding the Boolean value, take a generic extending it, and complement all bits beyond that condition. The new real is another generic over \(H\) extending the same condition, with the opposite ultrafilter verdict. The conclusion applies also to a global \(Q\)-choice.

## 10. Simultaneously definable cover and ultrafilter

The following strengthens the definability example in the [companion appendix, §§1–3](projective-countable-cover.md). The high trees, their indexing convention, and the deletion and automorphism lemmas are those proved there.

**Claim.** Relative to ZF it is consistent that \(V=L(\mathcal P(\lambda))\) for an ordinal \(\lambda\) and that both a partition of \(\mathbb R\) into countably many countable sets and a free ultrafilter on \(\omega\) have parameter-free definitions. Both relations can be \(\Delta^\infty_1\), with constructible codes for the projections and their complements. In this model neither relation by itself admits an \(\infty\)-Borel code. For the second assertion apply §9.2, and for the first use part F of the companion argument.

The new issue is that the low collapse isomorphisms of §5.3 act on Boolean cones and do not preserve a particular enumeration of the old reals. We use the freedom in the cardinality of the high index set to avoid needing such an enumeration.

### 10.1. Redundant ground labels

Work over \(L\) with \(\delta=\aleph_\omega^L,\ \kappa=\delta^{+L},\ \lambda=\kappa^{+L}\). The low forcing is the iteration of §§5–7 with \(\kappa_j=\aleph_{j+1}^L\) and a canonically chosen initial ultrafilter in \(L\). It has a dense presentation of size \(\delta\) by (7). Let \(B_n\) be the Boolean completion of its initial segment through \(M_{n-1}\), using \(B_0=2\). Write \(S_n=\mathbb R^{M_{n-1}}\), and \(S_*=\bigcup_n S_n\).

Every \(B_n\) has cardinality \(<\delta\) in \(L\). For \(n>0\) the finite segment through \(N_{n-1}\) has density at most \(\kappa_{n-1}\), and the additional \(Q_{n-1}\) has size at most \(\kappa_n\) there. A name for an enumeration by \(\kappa_n\) gives a dense presentation of the two-step forcing of size at most \(\kappa_n\), by deciding an index for the last component. The size of the completion is bounded by \(2^{\kappa_n}<\delta\) in \(L\). In particular \(|B_n^\omega|^L<\delta\).

Use the index set
\[
                I=\bigcup_{n<\omega}\{n\}\times B_n^\omega\times\delta .
\]
For \(i=(n,t,\zeta)\) put \(x_i=t[G_{<n}]\) using \(t\) as a Boolean sequence of bit values. Thus all reals in \(S_n\) are read, with \(\delta\) redundant copies of every name. For each \(x\in S_*\) write
\[
     m(x)=\min\{n:x\in S_n\},\qquad
     d(x)=\mathbf 1_{\{x\in U_*\}} .
\]
For \(x=x_i\) both tags are known by \(M_{n-1}\), since \(U_{n-1}\) decides \(x\) and future ultrafilters extend it.

Run the independent high block of the companion appendix on \(I\), of size \(\delta<\kappa\), using channel labels \(e=(m,d,k,a)\) with \(m,k\in\omega,\ d,a<2\). With its notation \(b_i,v_{i,e}\), select at \(i\) exactly the channels
\[
                 u_i(k)=v_{i,(m(x_i),d(x_i),k,x_i(k))}.
\]
Use the aggregate \(\mathcal W\) of tuples \((n,m,d,x,b,w)\) as in that appendix, §3.1. Namely \(i=(n,t,\zeta)\) must exist with \(x=x_i,\ (m,d)=(m(x),d(x))\), \(b\) a ground bounded translate of \(b_i\), and \(w_k\) branches of the indicated trees at \(b\) such that \(w\oplus u_i\in L[b,x]\). The indices \(t,\zeta\) do not occur in the tuple. The model is the hereditary definability model over the transitive closure of the two aggregates \(S_*,\mathcal W\) inside the full product extension.

### 10.2. The head comparison in the ground model

A head of length \(l\) consists of the low forcing through \(M_{l-1}\) and all high coordinates whose first label is \(<l\). The high forcing factors into head and tail by the dense presentation argument of the companion appendix, §3.2. Its head adds no reals beyond \(S_l\) when combined with the low head, since it is \(<\kappa\)-closed over \(L\) and the low head has density \(<\kappa\). Every individual element of the transitive parameter set apart from the two aggregates belongs to a head, by the restriction \(w\oplus u_i\in L[b,x]\).

Compare two ground product conditions having compatible head projections. First restrict both to a common stronger head. Over this same low head use §7.1, taking Boolean names in \(L\) for the comparisons in the intermediate low model. This gives refinements and ground isomorphisms of the corresponding finite low cones
\[
                    \pi_n:B_n\!\downarrow a_n
                                    \longrightarrow B_n\!\downarrow b_n'
                         \quad(n\ge l)
\]
that agree on the common initial data and pair the full extensions. Here \(a_n,b_n'\) denote the matched conditions at that stage, unrelated to the high Cohen sets. For \(n=l\) use the identity on the common low head. For clarity, the recursive matching in §7.1 makes no further changes to previously matched conditions when the next stage is handled. The refinements needed at that stage and their isomorphism are names over the entire previously matched cone. Thus the maps on earlier Boolean algebras remain the restrictions of the new ones. Ground names exist by the maximum principle. One must use ground maps in the next step, since an arbitrary newly added permutation of the labels need not act on the high forcing.

For each \(n\ge l\) choose in \(L\) a permutation of that row of labels so that every matched pair \((n,t,\zeta),(n,t',\zeta')\) satisfies
\[
                       t'(j)\wedge b_n'
                            =\pi_n(t(j)\wedge a_n)
                         \quad (j<\omega).                          \tag{11}
\]
Each possible bit sequence on either restricted algebra has exactly \(\delta\) labels restricting to it. Indeed it has a total lift and there are \(\delta\) repetitions, with only \(\delta\) labels altogether. This proves the existence of the matching in the ground. Use the identity below \(l\). In the paired extensions (11) gives identical actual reals. Their two tags agree as well by preservation of all finite layers and ultrafilters.

Permute the high tail labels accordingly, and then apply the high translations and tree automorphisms from the companion appendix, §2.3, to obtain compatibility with the second high tail condition. The bounded Cohen translations preserve the trees. For each \(i\), the XOR change of the selected sequence belongs to \(L[b_i,x_i]\), since the instructions for the entire channel list at that index are in \(L\) and the two tags are integers. Thus the two aggregates correspond in both directions. This produces a comparison of the original conditions after refinement, over the identity of the common head, preserving the aggregates. On the high side, where the map initially gives compatibility, one restricts to a common strengthening and its inverse image.

It follows that a real defined from the two aggregates and finitely many individual parameters belongs to a head containing those individual parameters. One may see this directly in the ground Boolean algebra by using head names for the parameters. If two conditions force opposite bits, their head projections are incompatible by the preceding comparison. Hence the joins in the head algebra of the projections forcing the two respective values are disjoint, and their join is one. They compute the real in the head extension, using the formula “there is a unique defined real and its \(j\)-th bit is one” if the definition is only partially functional. This avoids assuming that the high forcing in an intermediate model admits arbitrary new permutations of its labels. The real domain of the hereditary definability model is therefore exactly \(S_*\).

### 10.3. Decoding both tags

Omitting one unselected high branch coordinate leaves the aggregate \(\mathcal W\) unchanged as an available parameter, since the selection is computed from the low generic alone. All individual elements of its transitive closure are available as well. As in the companion appendix, §3.3, the remaining single tree is weakly homogeneous over this deletion model. No subset of an ordinal in the hereditary definability model can supply the omitted branch. The independent low forcing has density \(\delta<\kappa\), so the absence of unrepresented branches and of new Cohen arguments is exactly the small-forcing case of the companion appendix, §2.4.

Consequently in this model
\[
  \exists b\in 2^\kappa\ \exists w\in(2^\lambda)^\omega\
     \left[b\text{ is Cohen over }L\ \wedge\
     \forall k\ \big(w_k\text{ is a cofinal branch of }
              T_{(m,d,k,x(k))}^{b}\big)\right]                     \tag{12}
\]
holds precisely for \(m=m(x),\,d=d(x)\). A single bit identifies a unique primary class. All other bits then have to be the selected channels at that same class, fixing both tags and all of \(x\). In the forward construction the selected whole tuple is a permitted parameter. Thus the model has both the partition by first occurrence and the ultrafilter \(U_*\) read at \(d=1\). Countability of each section is witnessed by a real in a later \(S_j\). The complementary predicates use the other values of the unique tags. The constructible \(\infty\)-Borel matrices and the final passage to \(L(\mathcal P(\lambda))\) are as in the companion appendix, §3.4, since the pair of witnesses in (12) is coded by one subset of \(\lambda\). This proves the claim.

The countable cover obtained here cannot be a projective parameter and the ultrafilter cannot be used as an oracle in a projective definition. The conclusion concerns ordinal codes of larger width.

## 11. A projective separation by compact partial transversals

**Theorem.** Relative to the consistency of ZF, adding the assertion that there is a free ultrafilter on \(\omega\) is **not** conservative for sentences of second-order arithmetic. The separating sentence below has a lightface \(\Sigma^1_4\) presentation. Even a simultaneous choice of one \(E_0\) side from each \(Q\)-class, in the sense of §1, suffices for the positive implication.

Sections 11–16 give a separate argument. It does not use the high forcings or the ultrafilter construction of §§5–10. It combines the running parities of §3 with a modification of the invariant Jensen and Silver tree method. The relevant background includes [Kanovei and Lyubetsky on projectively definable \(E_0\) classes](https://arxiv.org/abs/1705.02975) and [their finite-support product construction of a countable definable set](https://arxiv.org/abs/1408.3901). We give the construction because we need an additional separation property on every product rectangle, with a countable **full-support** product.

### 11.1. The fixed compact test

Fix a recursive sequence \(h(m)\in 2^\omega\) visiting every nonempty basic open subset of \(2^\omega\) infinitely often. For example list every finite binary string padded with zeros, with infinite repetitions. Let
\[
       I_j=\{m:h(m)(j)=1\},\qquad
       H(F)=\bigoplus_{m\in F}h(m)\quad(F\in[\omega]^{<\omega}).
\]
On \(2^\omega\times 2^\omega\) use the free action
\[
                 \sigma_F(y,v)=(y\triangle F,v\oplus H(F)).
\]
Call a binary pair-tree \(K\) admissible if \(K\in L\) and
\[
           [K]\cap\sigma_F[K]=\varnothing
                  \quad\text{for every nonempty finite }F.            \tag{13}
\]
The closed sets in (13) are interpreted using the current reals. For each fixed \(F\), disjointness is equivalent to disjointness on some finite level of the two trees by finite branching. Therefore the test apart from \(K\in L\) is arithmetic, and is absolute for a fixed ground tree. In particular the test does not require that all branches be constructible.

For any uniformly defined sequence \(C_i\subseteq 2^\omega\), consider the following three hypotheses:
\[
\begin{array}{ll}
{\rm (a)} &\forall i\ \exists y\ (y\in C_i),\\[2pt]
{\rm (b)} &\forall i\ \forall y,y'\in C_i\ (yE_0y'),\\[2pt]
{\rm (c)} &\forall i\ \forall y\in C_i\ \forall v\in 2^\omega\
       \exists K\ \bigl(K\text{ admissible and }(y,v)\in[K]\bigr).
\end{array}                                                        \tag{14}
\]
The conclusion is
\[
             \exists z\in 2^\omega\ \forall i\ (z_i\in C_i),          \tag{15}
\]
using a fixed recursive pairing of integers to read the \(i\)-th real column of \(z\).

**Positive implication.** ZF plus \(\mathsf{UF}(\omega)\) proves (14) implies (15). For a free ultrafilter \(U\) define
\[
 v_U(y)(j)=\mathbf 1_{\{s_{I_j}(y)\in U\}},\qquad
       s_{I_j}(y)(k)=|y\cap I_j\cap(k+1)|\pmod 2 .
\]
By (1),
\[
                      v_U(y\triangle F)=v_U(y)\oplus H(F).
                                                                         \tag{16}
\]
For each \(i\) take the least admissible \(K\) in the constructible wellorder of the real codes such that \((y,v_U(y))\in[K]\) for some \(y\in C_i\). It exists by (a) and (c). There is exactly one such \(y\) for that \(K\), by (b), (16) and (13). Replacement now supplies the entire sequence of these unique values. This is the only use of the ultrafilter, and any simultaneous orientation as in §1 has the same covariance (16).

This also gives a tree test of the form proposed in Glazer's thread. At a node of length \(i\) of the tree of finite choices, take \(X_i\) to be the closure under finite changes and complements of
\(\{s_{I_j}(y):j<\omega,\ y\in C_i\}\).
It is countable since \(C_i\) is contained in one \(E_0\) class. A local orientation defines \(v(y)\) for \(y\in C_i\), and the same least-chart rule yields the successor. The graph on codes for local orientations is projective for the classes below, since a comparison with earlier constructible tree codes uses real quantification. The orientation can be different at different nodes.

### 11.2. Complexity

Suppose \(y\in C_i\) has a fixed lightface \(\Pi^1_2\) definition, as constructed below. Then (14)(b) is \(\Pi^1_3\) and (c) is \(\Pi^1_3\), since \(K\in L\) is \(\Sigma^1_2\). Clause (15) is \(\Sigma^1_3\). Clause (a) can be written \(\Pi^1_4\) by letting a universally quantified real encode \(i\). The implication is consequently a lightface \(\Sigma^1_4\) sentence. It would be invalid here to combine all the existential witnesses in (a) into one real to reduce the complexity. Their simultaneous existence is precisely the conclusion in question.

## 12. A rectangular fusion calculation

Work inside \(L\) for the construction. A row is a string \(t\in\{0,1,*\}^{\omega}\) with free set \(S(t)=\{m:t(m)=*\}\) satisfying
\[
        \forall s\in 2^{<\omega}\ \forall a<\omega\
        \exists m\in S(t)\ (m>a\ \land\ h(m)\supseteq s).            \tag{17}
\]
Write \([t]\) for its compact set of binary realizations. A stronger row assigns some of its free bits and retains (17). A finite modification may change, fix or free finitely many bits. A rectangle \(r=(r_i:i<\omega)\) consists of one row at every coordinate, and \([r]=\prod_i[r_i]\).

We will work at a countable stage with countable row families \(P_i^-\) closed under finite modifications and a nonempty countable collection
\(\mathcal A\subseteq\prod_i P_i^-\) closed under replacing a single coordinate by any row from its family. This includes closure under any finite list of such replacements. It is not necessary that \(\mathcal A\) include every countable tuple of old rows.

### 12.1. The data for reading or exclusion

Suppose \(p\in\mathcal A\), \(i<\omega\), and we are given certificates
\[
                 \operatorname{dec}(r,k,a)
              \quad(r\in\mathcal A,\ k<\omega,\ a<2).
\]
The intended meaning is that \(r\) forces bit \(k\) of one named real to equal \(a\). Require that for each \(r\in\mathcal A\) below \(p\) and each \(d<\omega\), some \(s\le r\) in \(\mathcal A\) has certificates for all bits \(k<d\). Require uniqueness of the certified value and its persistence to stronger members of \(\mathcal A\). For an optional exclusion request require in addition
\[
  \forall r\in\mathcal A\ (r\le p\ \Rightarrow\
    \forall a<\omega\ \exists s\in\mathcal A\ \exists k>a\
         (s\le r,\ s_i(k)\ne *,\
                   \operatorname{dec}(s,k,1-s_i(k)))) .           \tag{18}
\]
This is the information needed if the real is forced not to be \(E_0\)-equivalent to the \(i\)-th generic. Each requirement has a test on countable data only.

The fusion will give a rectangle \(q\le p\) with new rows, and a continuous map \(\Phi:[q]\to 2^\omega\) given by finite clopen tables. For each bit, a finite list of restrictions of \(q\) by assigning free bits covers \([q]\), and each restriction extends a member of \(\mathcal A\) with the corresponding certificate. The key additional requirement is
\[
\begin{split}
 a,b\in[q],\quad a_i\triangle b_i=F\ne\varnothing
       \text{ finite}\quad\Longrightarrow\quad
                 \Phi(a)\oplus\Phi(b)\ne H(F).                    \tag{19}
\end{split}
\]
There is no condition on the relation between \(a_j,b_j\) at any \(j\ne i\).

### 12.2. Protected places

The current approximation is a rectangle \(r\le p\) in \(\mathcal A\) with a finite set \(B\) of protected places \((j,k)\), all free in \(r\). Later approximations must keep them free. For each assignment \(\epsilon:B\to2\), write \(r^\epsilon\) for the rectangle fixing those places accordingly. If a task gives \(s\in\mathcal A\) below \(r^\epsilon\), replace \(r\) by the rectangle obtained from \(s\) by erasing the assignments on \(B\). This still refines the old \(r\), still belongs to \(\mathcal A\), and restricting it back to \(\epsilon\) gives \(s\). For any earlier assignment the corresponding restriction has only been strengthened. Thus one can process all finitely many assignments successively and preserve their successes. In particular one can decide any finite initial segment of the output separately on every current assignment.

At every step one may freeze any additional finite set of unprotected places. Arrange that for every \(j,k\), the place \((j,k)\) is eventually either protected or frozen. A protected place stays protected, and a frozen place stays fixed. At a limit of these \(\omega\) steps let \(q\) consist of all frozen values, with the protected places free. Repeatedly schedule in every row a new protected place with label \(h(m)\) extending a prescribed finite string, running through all strings infinitely often, each time beyond all previous protected places of that row. This ensures (17) for each \(q_j\). Besides these instructions ensure that output prefixes of every length are decided on all assignments at some step. These decisions define \(\Phi\) and the asserted finite tables. Only the rule for protecting a place in the distinguished row \(i\) needs care.

### 12.3. The last differing place

At a step for a new free place in row \(i\), let \(s\in2^{<\omega}\) be the scheduled label prefix. With \(B\) the currently protected set, choose \(d>|s|\) so large that
\[
                          2^{d-|s|}>2^{2|B|}.
\]
Before choosing the new place, use §12.2 to decide the first \(d\) output bits on every assignment. Write \(v_\epsilon\) for the decided string. For each ordered pair of assignments \(\epsilon,\epsilon'\) put
\[
    F_{\epsilon,\epsilon'}=\{k:(i,k)\in B,\
                                     \epsilon(i,k)\ne\epsilon'(i,k)\}.
\]
Choose a length-\(d\) extension \(u\) of \(s\) different from every string
\[
          v_\epsilon\oplus v_{\epsilon'}\oplus
                    \big(H(F_{\epsilon,\epsilon'})\restriction d\big).
                                                                         \tag{20}
\]
There are at most \(2^{2|B|}\) forbidden strings. By (17) on the **refined** row, take a fresh free \(m\) beyond all earlier protected places of row \(i\) with \(h(m)\supseteq u\), and protect \((i,m)\). These are the only instructions adding protected places in that row.

For the proof of (19), take the largest \(m\in F\). At the step where it was protected, the two inputs induce assignments \(\epsilon,\epsilon'\) on \(B\). All earlier free places of row \(i\) in the final rectangle had already been protected, since new protected places in that row are strictly increasing. Thus \(F=F_{\epsilon,\epsilon'}\cup\{m\}\). Equality of the output difference with \(H(F)\) would violate (20). The other rows can vary arbitrarily, including at places protected after \(m\), since the two initial output strings were forced by the earlier assignments. This argument also holds for new inputs to the ground compact rectangle in any outer model.

The compact image
\[
                         \{(a_i,\Phi(a)):a\in[q]\}                  \tag{21}
\]
therefore has an admissible tree code \(K\in L\). One can form its tree of possible finite prefixes from the finite clopen tables. An input in an outer model still produces a branch, since each finite test on its input bits is realized also by a ground input. Condition (13) for the tree is absolute by its arithmetic finite-level test.

### 12.4. Excluding additional reals

When (18) is requested, require the output to differ infinitely often from **every** realization of the primary row \(q_i\). For each integer \(a\), process all assignments on the current protected places as in §12.2. Apply (18) at a cutoff larger than \(a\) and larger than every currently protected place in row \(i\). For a given assignment the resulting place \(k\) is fixed in \(s_i\), and it stays fixed after erasing the protected assignments. It is therefore permanently frozen to that same value in the primary row. On the relevant assignment the certified output bit is its opposite. After the finitely many assignments have been handled, every generic output differs above \(a\) from every branch of the primary row. Repeating this for all \(a\) excludes hits also on every finite modification. Merely disagreeing with the generic input at already protected places would be insufficient.

We may simultaneously build countably many auxiliary rows in each family, one starting below each old row, using their own protected places, freezes and scheduled prefixes (17). To exclude a hit on a particular auxiliary row \(t\) in row family \(i\), schedule for each integer \(a\) the following operation. For each assignment of the primary rectangle's current protected places choose a fresh free place \(k>a\) of the auxiliary row, outside its protected places. Decide the output bit \(k\) on that assignment by §12.2 and freeze the auxiliary place to the opposite value. Use a different fresh place as necessary for each assignment. Thus every generic output differs above \(a\) from every branch of this auxiliary row. Later steps retain these frozen discrepancies. Repeating the instructions yields exclusion of the auxiliary rows and all their finite modifications. No auxiliary row is an additional input to \(\Phi\).

### 12.5. Preserving earlier levels

Suppose for each row family \(j\) we have countably many earlier levels \(P_{j,\beta}\), each closed under finite modifications, with the following property. Every old row \(t\in P_j^-\) has an old refinement below some member of \(P_{j,\beta}\), for each such \(\beta\). During the fusion schedule this task for each new primary or auxiliary row and every earlier level of that family. For each assignment of its current protected places refine its restriction to an old row below some member of that level, then erase the protected assignments. On the primary rectangle use closure of \(\mathcal A\) under a replacement of that row. On auxiliary rows use the identical one-row operation. The consequence is a finite set of places of the new row such that every assignment to them yields a row below some member of the old level.

This last property passes to finite modifications of the new row. For any added free places where the old row was frozen, also split on them, and in the chosen covering old row modify the finitely many affected bits to match the new restriction. Closure of that old level under finite modifications suffices. All the instructions of §§12.2–5 are countably many, with finitely many substeps apiece, and can be interleaved.

## 13. Building the forcing in \(L\)

We give the bookkeeping explicitly, in particular because the full countable product of countable families need not be countable.

### 13.1. The guessing sequence and the coding convention

Use the following usual construction of diamond in \(L\). At every nonzero countable limit ordinal \(\alpha\), take the \(<_L\)-least pair \((D_\alpha,E_\alpha)\) of subsets of \(\alpha\) such that \(E_\alpha\) is club in \(\alpha\) and
\[
                 D_\alpha\cap\beta\ne D_\beta
       \quad\text{for every nonzero limit }\beta\in E_\alpha .
\]
A candidate always exists at these stages. Take an increasing cofinal sequence of successors of order type \(\omega\), which has no limit point below \(\alpha\). This detail allows positive verification of all least choices, without a search for nonexistent witnesses. Set \(D_\alpha=\varnothing\) at other stages. Use the canonical constructible wellorder with earlier levels first.

For completeness, if a subset of \(\omega_1\) were missed on a club of nonzero limits, choose the least pair \((D,E)\) satisfying exactly the displayed test at \(\omega_1\). This allows \(E\) also to contain successor ordinals. In a sufficiently large \(L_\theta\) take a countable elementary substructure containing the recursion, \(\omega_1,D,E\). Write \(\alpha\) for its intersection with \(\omega_1\). By elementarity \(E\cap\alpha\) is unbounded in \(\alpha\), hence \(\alpha\in E\). In the transitive collapse, a constructible level by condensation, the pair \((D\cap\alpha,E\cap\alpha)\) is least at \(\alpha\) for the displayed test. The earlier guesses there are the true ones below \(\alpha\). The test is bounded and the level contains all predecessors of the chosen pair in \(<_L\). Thus \(D\cap\alpha=D_\alpha\), a contradiction.

A subset of \(\omega_1\) can record a sequence of real records indexed by \(\xi<\omega_1\), by using the column \(\omega\cdot\xi+n\) for bit \(n\). At nonzero countable limits \(\alpha\) with \(\omega\cdot\alpha=\alpha\), its initial segment gives exactly the records indexed below \(\alpha\). These closure points form a club. The records may describe rectangles (one real each), the certificates for their output bits, a designated starting rectangle, the distinguished coordinate \(i\), and a flag asking for (18). All nonordinal components use recursive coding by integers. There is no need to define in the construction a global order of the eventual forcing.

### 13.2. The stages

For each \(j<\omega\), start with \(P_{j,0}\) consisting of all finite modifications of the completely free row. At \(0<\alpha<\omega_1^L\) put \(P_j^-=\bigcup_{\beta<\alpha}P_{j,\beta}\). Each row family so far is countable in \(L\). At an eligible guessing stage decode \(D_\alpha\) as in §13.1. Accept only if the resulting countable data \((\mathcal A,p,i,\operatorname{dec})\), with the optional flag, satisfy the hypotheses of §§12–12.1. Every test uses the actual decoded data and the prior row families. In particular check that *every* coordinate of a decoded rectangle belongs to its old row family, and check closure of \(\mathcal A\) under replacement of one coordinate by any old row.

For a valid guess build the primary rectangle and the auxiliary rows of §12. For an invalid or absent guess build just the auxiliary rows with (17) and §12.5. Let \(P_{j,\alpha}\) be all the rows produced in family \(j\) at this stage and their finite modifications. They are countable, and each has (17). All choices can be made deterministically, using \(<_L\)-least enumerations of the countable data and first available choices in these enumerations. Detailed scheduling can use a fixed recursive listing with infinite repetitions of the required integer tasks. For §12.2 scan the finitely many assignments in binary order. At each step unprotected places in the initial square of the current step number can be frozen to zero wherever still free. For the new split in §12.3 take the least possible integer parameters and lexicographically first available prefix in (20). These instructions are applied to the ordinary coded strings, without quantifying over the future forcing relation.

Here is the induction ensuring §12.5 is always applicable. Each new level has a row refining each older row in its family, by the auxiliary construction. Conversely each row of the new level, including its finite modifications, has a finite splitting into pieces below members of each prescribed older level, by §12.5. Such pieces are themselves rows of the new level. These two facts give the required refinement into any level already built from any row already built, according to which of their stages is earlier.

Finally put
\[
          P_j=\bigcup_{\alpha<\omega_1^L}P_{j,\alpha},
          \qquad \mathbb P=\prod_{j<\omega}P_j                       \tag{22}
\]
with full support and coordinatewise refinement. Each \(P_j\) is closed under finite modifications. In particular a finite restriction of any rectangle to free places is a condition, and flipping any finite set of bits in one row is an automorphism, fixing a condition whose flipped places were all free.

### 13.3. The sequence of marker sets is lightface \(\Pi^1_2\)

In any outer model under consideration define
\[
          C_i=\bigcap_{\alpha<\omega_1^L}
                     \bigcup_{t\in P_{i,\alpha}}[t].                \tag{23}
\]
Each occurrence of a row here means a ground string with a test on the current real. We spell out why \(x\notin C_i\) is \(\Sigma^1_2\).

Use a real coding a wellfounded countable constructible level \(L_\xi\), an ordinal \(\alpha\) with a surjection from \(\omega\) onto \(\alpha+1\) in that level, and a completed construction through \(\alpha\) in that level, with all intermediate enumerations and witnesses present. Require \(x\notin[t]\) for all rows in the indicated family at \(\alpha\). This final relation on the code and \(x\) is arithmetic. The usual countable-level check uses wellfoundedness of the coded relation and arithmetic checks on a coded hierarchy and its satisfaction tables, which can be included in the witness real. One may require a limit level with all preceding constructible levels available, verifying successors by first-order definitions over the preceding set structure and unions at limits. The tables on a countable coded structure obey the arithmetic Tarski clauses. The same kind of verification gives \(K\in L\) for a real \(K\).

In verifying the construction use the canonical coherent constructible order, given by first level of appearance and the canonical ordering of formula and parameter codes over earlier levels. A limit \(L_\xi\) containing an object contains all its predecessors for this order. The diamond test at a stage is bounded on the chosen pair, ordinal and earlier sequence. The tests for valid guessed data concern only the displayed old sets, finite changes and ordinary countable lists, hence are absolute. The existence of an enumeration of any needed countable set is verified by the displayed enumeration itself. Selection of the least such enumeration is absolute since all earlier candidates are in the level and the test of a candidate is bounded. All refinements and fusions can then be checked on countable tables, including the limit union of the frozen assignments. In particular no check says that some formula is forced by the eventual product, and a missing witness in a small level does not license treating a valid guess as invalid.

It follows by induction on the supplied stages that every such certificate gives the true ground lists. Conversely every countable initial construction in \(L\) and its enumeration data belong to a countable constructible level there by \(H_{\omega_1}^L=L_{\omega_1}^L\). Hence a certificate exists whenever some level excludes \(x\). The argument proves (23) with the same definition in all the inner and outer models used below. It does not require them to compute countability of arbitrary ordinals as \(L\) does.

## 14. Why the guesses handle all real names

In an extension by (22), let \(x_i\) be the real whose bits are decided by the generic rows in position \(i\). A finite restriction at that row is always permitted, so conditions deciding any given bit are dense and every condition forces that \(x_i\) realizes its row.

**Capture lemma.** For any \(\mathbb P\)-name \(\dot v\) for a real below \(p\in\mathbb P\), and any \(i<\omega\), some \(q\le p\) forces that \((x_i,\dot v)\) lies on an admissible ground tree \(K\). If \(p\) forces \(\dot v\not E_0 x_i\), one can also arrange that for some \(\alpha<\omega_1^L\),
\[
                  q\Vdash\dot v\notin\bigcup_{t\in P_{i,\alpha}}[t].
                                                                         \tag{24}
\]

In \(L\), code the entire forcing by a listing \((r_\xi:\xi<\omega_1)\), allowing repetitions. This uses CH in \(L\), since even a full rectangle is coded by one real. In the record for \(r_\xi\) give its actual bit decisions for \(\dot v\), using ordinary forcing below \(p\). Use empty certificates outside the cone. Mark the starting condition \(p\) and the coordinate \(i\), setting the exclusion flag if requested.

There is a club of limits \(\alpha<\omega_1\) at which the initial records give valid data with \(\mathcal A=\{r_\xi:\xi<\alpha\}\). Here are the closure requirements.

* The index of \(p\) is included. For each \(\xi<\alpha\) every coordinate of \(r_\xi\) appeared in a level below \(\alpha\).
* Whenever \(\xi,\beta<\alpha\), replacing one coordinate of \(r_\xi\) by any row at level \(\beta\) in the corresponding family gives a rectangle already indexed below \(\alpha\). There are only countably many such requirements for fixed \(\xi,\beta\), including all row indices \(j<\omega\).
* For each \(\xi<\alpha\) with \(r_\xi\le p\), and each integer, a refinement certifying the corresponding initial output segment occurs below \(\alpha\). If the flag is set, also include a witness to (18) for each cutoff. Such witnesses exist in the final forcing because there is a forced discrepancy beyond the cutoff. First decide a particular discrepant place and its output bit, then fix the input bit at that place.

For each one or two indices the supremum of the required indices plus one is countable in \(L\). Taking closure points gives the club. Uniqueness and persistence of the certificates hold by the forcing theorem. Intersect this club with the coding closure club of §13.1 and choose a correct diamond guess there. Thus we have dealt with the possible uncountability of the full product of the old row families. The stage uses just the countably many listed rectangles and is closed under the specific finite operations the fusion needs.

At this stage the primary rectangle \(q\) produced by §12 is a condition of the final product and extends \(p\). At each finite decision step, restricting \(q\) to the assignments of the then protected places gives a finite predense list below \(q\). Indeed any stronger rectangle can be finitely restricted to a compatible assignment. Each such restriction is below a rectangle that genuinely forced the displayed output bits in the final forcing. Hence \(q\) forces \(\dot v=\Phi((x_j)_j)\), and (21) proves capture. If the flag was set, every branch of every new row in family \(i\) disagrees infinitely often with the output. For the primary and each auxiliary row separately, at each integer cutoff the same predensity of restrictions forces a disagreement at a permanently frozen place above that cutoff. This excludes all the finite modifications as well, giving (24).

### 14.1. Identifying the classes in the full extension

Every \(x_i\) belongs to \(C_i\). For a fixed level \(\alpha\), any condition has a refinement in its \(i\)-th row below some member of \(P_{i,\alpha}\), by §13.2. This is dense for each level. Finite modifications preserve the union at each level. Thus \([x_i]_{E_0}\subseteq C_i\). Conversely a name forced to lie in \(C_i\) but outside \([x_i]_{E_0}\) below some condition contradicts (24). Therefore
\[
                        C_i=[x_i]_{E_0}.                            \tag{25}
\]

By capture, every real \(v\) in the full generic extension lies in some admissible pair \((x_i,v)\in[K]\), for every \(i\). Indeed if a condition forced failure for a real name, the lemma would give a contradictory strengthening. For \(y=x_i\triangle F\) use the assertion on \((x_i,v\oplus H(F))\), and translate the resulting tree by \(\sigma_F\). The translated tree is constructible and admissible because the action commutes. Thus (14) holds for all reals of the full extension.

## 15. Removing the simultaneous representatives

In the full extension \(L[G]\) of (22), let \(\vec C=(C_i:i<\omega)\), and take
\[
         \mathcal N=\mathrm{HOD}^{L[G]}_{\operatorname{tc}(\{\vec C\})}
\]
with the parameter convention of §7.2. This is an inner model of ZF containing each \(x_i\) and the whole sequence of orbits. The marker formula (23) computes the same \(C_i\) there, since the levels are constructible, their rows are the same, and every element of the orbit is in \(\mathcal N\). The chart property in (14) descends for arbitrary \(v\in\mathbb R^{\mathcal N}\). Its witness is a constructible real code, and (13) and branch membership are absolute. This does not require a characterization of all reals in \(\mathcal N\) in terms of their supports.

Suppose a simultaneous choice \(z\) as in (15) belongs to \(\mathcal N\). Then \(z\) is uniquely definable in \(L[G]\) from ordinals, \(\vec C\), and finitely many \(x_j\)'s. Indeed the other members of the allowed transitive parameter set are obtained from the sequence, individual finite modifications of the coordinate reals, and ordinary integer and tuple coding. Fix an index \(i\) outside that finite list. By the forcing theorem there are \(p\in G\) and a fixed finite \(F\) such that \(p\) forces that the indicated definition has a unique real value and its \(i\)-th real column is \(x_i\triangle F\).

Choose a free place \(k\in S(p_i)\). Flipping its bit in row \(i\) is a ground automorphism fixing the entire condition \(p\), every listed parameter real, and the name of \(\vec C\) up to forced equality. For the last assertion one can use (25), since a single flip preserves each orbit. The automorphism sends \(x_i\) to \(x_i\triangle\{k\}\). Applying symmetry to the forced statement makes the same unique column equal to \(x_i\triangle F\triangle\{k\}\), a contradiction.

Hence \(\mathcal N\) satisfies (14) and refutes (15). The ground construction is over \(L\) and involves only sets. As a relative consistency argument it therefore starts from \(\operatorname{Con}(\mathsf{ZF})\). Together with §11 this proves the claimed failure of projective conservativity.

## 16. Complexity of the proposed tree test

For the specific tree version take the nodes to be all finite choices \(s\) with \(s(j)\in C_j\) for \(j<|s|\). Its definition is \(\Pi^1_2\). Use the sections \(X_i\) and the least-chart successor from §11.1 at level \(i\). In \(\mathcal N\) each \(C_i\) is a full nonempty \(E_0\) class. With any one \(y\in C_i\) as reference, the section \(X_i\) is exactly the finite variants and complements of \(s_{I_j}(y)\) for \(j<\omega\). This description does not depend on the reference, by the running-parity identity. Its membership relation is \(\Sigma^1_3\) by existentially quantifying the reference real.

For a proposed successor \(y\), require \(y\in C_i\), a code for an orientation enumerating the section exactly, and a constructible admissible chart containing the corresponding pair \((y,v(y))\). The test that the code enumerates the section correctly and is an orientation is arithmetic given \(y\), using the preceding description. To check minimality use a countable coded constructible level containing the proposed chart and its predecessors, as in §13.3. Inside the code run through all earlier charts. For each admissible one check that none of the pairs \((y\triangle F,v(y\triangle F))\) for finite \(F\) belongs to it. These checks are arithmetic in the real parameters and the code, apart from the wellfoundedness test for the code. Since the entire class consists of these variants, this is exactly the required minimality. The chart verification is consequently \(\Sigma^1_2\) given \(y\) and the orientation code, to be conjoined with the \(\Pi^1_2\) membership requirements on \(s,y\). In particular all these data have definitions within the proposed \(\Sigma^1_{10}\) allowance.

There is a choice on each individual section in ZF by its countability. On any such choice (14)(c) supplies a chart for a pair, and (13) and (16) ensure uniqueness of the prescribed successor, independently of presentations. An infinite branch would code (15), which fails in \(\mathcal N\).

### 16.1. All tree data can be taken lightface \(\Pi^1_2\)

Here is a sharper presentation. For the section construction replace each \(s_{I_j}\) by \(t_j\), where
\[
         t_j(y)(2k)=s_{I_j}(y)(k),\qquad
         t_j(y)(2k+1)=s_{I_j}(y)(k)\oplus y(k).
\]
The eventual complement or equality in (1) is unchanged, since the input changes only finitely often. Define \(a(x)(k)=x(2k)\oplus x(2k+1)\). For the closure of these tests under finite changes and complements, membership is exactly
\[
              a(x)\in C_i\quad\land\quad
                    \exists j\ (xQ t_j(a(x))).
\]
Indeed, if \(xQ t_j(y)\) then \(a(x)E_0 y\), and \(t_j(a(x))Q t_j(y)\). The converse follows by using \(a(x)\) itself as the reference. This is a \(\Pi^1_2\) presentation of the section.

For the successor graph again require that \(s\) be a node, \(y\in C_{|s|}\), and the orientation code be correct relative to the reference \(y\). Write \(v\) for the bits read from that code, using the doubled tests \(t_j\). Use the following **universal** verification. In every real coding a countable constructible limit level, for every admissible chart \(K\) there and every nonempty finite \(F\), if
\[
                (y\triangle F,v(y\triangle F))\in[K],
\]
require an earlier admissible chart \(K'\) in the same coded level with \((y,v(y))\in[K']\). The checks on the level are arithmetic in its code, including the bounded search among its earlier real codes. Wellfoundedness of a purported level is \(\Pi^1_1\), so the universal conditional is \(\Pi^1_2\).

This rule works in the witnessing model because some chart hits a pair in the given class, each hit names only one point of the class, and every chart lies in a countable constructible level containing all its predecessors. If \(y\) is the point hit by the least chart, that chart precedes every competing hit. Otherwise a code for a level containing the least chart refutes the universal test at \(y\). These observations give \(\Pi^1_2\) definitions for the tree, section relation and graph on codes. As in §11 the function is independent of the code for a given orientation.

### 16.2. Location of the separation in the projective hierarchy

The \(\Sigma^1_4\) upper bound has the expected side of the first possible projective level. In ordinary prenex terminology every \(\Pi^1_4\) sentence of second-order arithmetic provable in ZFC is provable in ZF, and hence the same holds for \(\mathsf{ZF}+\mathsf{UF}(\omega)\). For the classical argument see [*What ZFC knows about analysis but ZF does not*](https://fomarchive.ugent.be/2015-May/018739.html) and the [ZF version of Shoenfield absoluteness, Theorem 5.2.8](https://mkamensky.github.io/teaching/2012f/set-theory/notes.pdf#page=47).

Indeed if a counterexample has the form
\(\exists x\ \forall y\ \exists z\ \forall w\ \theta(x,y,z,w)\)
with arithmetic \(\theta\), fix \(x\). For each \(y\in L[x]\) the \(\Sigma^1_2\) assertion beginning with \(\exists z\) is absolute down to \(L[x]\). Thus \(L[x]\) is a ZFC countermodel. The same reasoning covers \(\Sigma^1_3\) by padding. The failure of (15) in §15 does not give a failure of this lower-level conservation. The universal family of nonemptiness assertions (14)(a) must still be included among the hypotheses.

## 17. Two sharpness checks

### 17.1. The tree and the sections

The \(\Pi^1_2\) bounds in §16.1 are significant even with real parameters. In ZF the proposed branch implication already holds under **either** of the following two improvements, without any bound on the complexity of the other data, provided the system is given as sets and functions.

* If the tree is \(\Sigma^1_2(p)\), then at a node \(s\) there is an immediate successor in \(L[p,s]\). In fact the countable section has an orientation in ZF and so there is a successor. The existence of a successor is \(\Sigma^1_2(p,s)\), and Shoenfield absoluteness gives the assertion. Choose the \(L[p,s]\)-least one and recurse.
* If the countable sections are uniformly \(\Sigma^1_2(p,s)\), then every element of \(X_s\) lies in \(L[p,s]\). Within each represented \(Q\)-class take the \(E_0\) side containing its \(L[p,s]\)-least member. This defines a single orientation at each node, so one can apply \(F_s\) and recurse.

For the second point the needed part of the Mansfield–Solovay theorem can be seen directly. See [Miller, *Descriptive set theory and forcing*, §21](https://people.math.wisc.edu/~awmille1/res/dstfor.pdf#page=95) for the theorem. For a putative member \(x\) of a countable \(\Sigma^1_2(a)\) set take a tree \(T\in L[a]\) on a wellorderable alphabet whose projection contains \(x\) and is contained in the given set. Use the ordinary presentation as an existential real together with a rank function into some ordinal on the wellfounded tree for the coanalytic matrix. An ordinal bound for this one witness suffices. The usual tree on triples records finite guesses for \(x\), its existential real and its rank witnesses.

From \(T\) remove nodes having no two extensions with incompatible first-coordinate strings. Iterate this pruning with intersections at limits. The iteration stabilizes, and its levels belong to \(L[a]\) by the bounded nature of each step. If the fixed point is nonempty, repeatedly taking the least suitable pair of extensions in the wellordered node set gives an injection of \(2^\omega\) into the projection, contradicting countability. Otherwise on a branch projecting to \(x\), the removal stages of successive nodes are nonincreasing ordinals and hence eventually constant, say \(\beta+1\). At a node where constancy starts, all subsequent branch nodes belong to the \(\beta\)-th tree. The first-coordinate strings extending that node there are linearly ordered by extension, and their union is \(x\). This defines \(x\) in \(L[a]\), without a simultaneous choice of rank witnesses over all reals.

Consequently neither the tree nor the section relation of §16.1 can have a \(\Sigma^1_2\) definition even allowing a real parameter in the witnessing model.

### 17.2. The charts have small vertical sections at the generic reals

In the full extension, for any admissible chart \(K\) and any \(y\in C_i\), the closed section
\(\{v:(y,v)\in[K]\}\) has fair measure zero, hence is nowhere dense. It suffices to treat \(y=x_i\), since translation by \(\sigma_F\) preserves admissibility and fair measure. If some condition forces positive measure of that section, strengthen it to fix a cylinder \([s]\) on which the relative measure exceeds \(1/2\). For a positive closed set this follows by finite-level outer approximation. Choose a free \(m\) of the strengthened row with \(h(m)\restriction |s|=0^{|s|}\), using (17). Flipping this position fixes the entire condition, so the section at \(x_i\triangle\{m\}\) also has relative measure exceeding \(1/2\) on \([s]\). Translating that section by \(h(m)\) preserves \([s]\) and its measure. It must meet the first section, contradicting (13).

Capture therefore covers all reals of the full extension by the vertical null closed sections at \(x_i\) of the constructibly coded charts. In particular the full extension contains no real Cohen or random over \(L[x_i]\). Also \(\omega_1^L\) cannot be countable in the extension, since CH in \(L\) would then make the list of all chart codes countable, contrary to the Baire theorem in this full ZFC extension. No preservation of \(\omega_1\) was presupposed in the coding or fusion arguments.
