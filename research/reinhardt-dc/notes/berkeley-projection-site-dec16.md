# A small category of Boolean projections with coherent branches

Private proof note, 16 December 2026.

**Theorem.** Work in ZF and assume a Berkeley cardinal \(\delta\). There is a set-sized category of nonzero complete Boolean algebras with the arrows in §1, containing the two-element algebra, closed under cones, and admitting the following constructions.

1. Arrows into a common algebra can be amalgamated wherever their ranges have a common positive part.
2. For any tree of finite histories carrying objects and coherent arrows, with the images of the successor units covering each node, there is a branch object. In its Boolean algebra the possible histories of each length give a partition of the unit. Below the piece for a history there is an arrow to the assigned object at that history. The arrows agree on earlier histories, and the piece at the root can be required to project inside any prescribed positive element.
3. For every sufficiently high elementary self-map \(e:V_\Theta\to V_\Theta\) fixing the category, with critical point above \(\omega\), each \(B\) has an arrow \(\pi_B^e:B\to e(B)\), an isomorphism onto a nonzero principal ideal, satisfying \(e(f)\pi_B^e=\pi_A^ef\) for every arrow \(f:B\to A\). Each \(\pi_B^e\) is itself a member of the same category, so this assertion includes its naturality for all further sufficiently high self-maps.

The theorem concerns the category. An interpretation of set theory over it requires a separate semantics. The proof uses no choice principle.

For the parameter form of Berkeley used below, let \(\Theta>\delta+\omega\) be a large limit and \(z\in V_\Theta\). Apply Berkeley to the transitive set
\[
 V_\Theta\cup\{V_\Theta,\{V_\Theta,z\}\}.
\]
The last pair is its unique membership-maximal element. Its two members are distinguished by \(z\in V_\Theta\). The resulting map fixes both and restricts to an elementary self-map of \(V_\Theta\) fixing \(z\), with critical point in \((\omega,\delta)\). A finite tuple of parameters may be coded into \(z\).

## 1. Objects and arrows

An object consists of a nontrivial complete Boolean algebra \(B\), a set \(C\), and \(F:B\to\mathcal P(C)\) with \(F(x)=\varnothing\) exactly when \(x=0\). In addition the following requirement must hold for every sufficiently high elementary self-map \(e:V_\Theta\to V_\Theta\) with critical point above \(\omega\). There is \(m_B\in e(B)^+\) such that
\[
 e(F)(y)\subseteq e[C]\ \Longleftrightarrow\ y\le m_B.
\]
The map \(\pi_B(x)=e(x)\wedge m_B\) is an isomorphism of \(B\) onto \(e(B)\upharpoonright m_B\), and
\[
 e(F)(\pi_B(x))=e[F(x)].
\]
The element \(m_B\) and this map are unique. Call \(F(x)\) the footprint of \(x\). The function \(F\) need not be injective, monotone or join preserving. Here and below \(e[X]\) denotes the pointwise image of a set under a map. All sufficiently high ranks means that one ordinal threshold works for every \(\Theta\) above it and every such self-map of that rank. We take thresholds above the ranks of the relevant data plus \(\omega\), so that powersets, Boolean calculations and finite rank constructions on the images are absolute. This is a first-order requirement, since elementarity of maps on sets uses satisfaction for sets. The two-element algebra with a singleton carrier is an object.

An arrow \(f:B\to A\) preserves arbitrary joins, sends positives to positives and has the exact lifting property
\[
 a\le f(b)\quad\Longrightarrow\quad
 (\exists b'\le b)\ f(b')=a.
\]
Require \(e(f)\pi_B=\pi_A f\) for every sufficiently high \(e\) as before. The value \(f(1)\) need not be \(1\). These arrows are closed under composition. The right adjoint \(f^*(a)=\bigvee\{b:f(b)\le a\}\) preserves all meets. It preserves complements, since a positive element disjoint from both \(f^*(a)\) and \(f^*(\neg a)\) would have nonzero image meeting one of \(a,\neg a\), contradicting exact lifting. Thus \(f^*\) is a complete Boolean homomorphism and
\[
 f(b\wedge f^*(a))=f(b)\wedge a.
\]
For the reverse inequality in this identity, lift \(f(b)\wedge a\) exactly below \(b\). The homomorphism \(f^*\) need not be injective. Its kernel is the ideal below \(\neg f(1)\).

If \(0<b\in B\), the restricted algebra \(B\upharpoonright b\) is an object with carrier \(\bigcup_{x\le b}F(x)\) and restricted \(F\). In the image the new master is \(\pi_B(b)\). Indeed every element satisfying the restricted carrier condition is below \(m_B\) and \(e(b)\), and all elements below \(\pi_B(b)\) are images under \(\pi_B\) of elements below \(b\). This proves both implications even for nonmonotone \(F\). The inclusion into \(B\) and the evident restrictions of arrows are arrows, provided the images are contained in the specified target bounds. Transporting all data by bijections preserves the properties, with transported cone maps. For a carrier bijection \(v\), this uses \(e(v)(e(x))=e(v(x))\) on individual labels, not that \(e\) fixes them.

### Cone isomorphisms are arrows

Suppose \(A,B\) are objects and \(u:A\to B\upharpoonright b\) is an isomorphism. Assume \(h:C_A\to C_B\) is injective and
\[
 F_B(u(x))=h[F_A(x)].
\]
Then \(u\), as a map into \(B\), is an arrow. The only extra property to establish is commutation with every sufficiently high elementary \(k\). On the domain of \(k(h)\) one has
\[
 k(h)^{-1}[k[C_B]]=k[C_A].
\]
In fact if \(k(h)(y)=k(z)\) then \(z\in\operatorname{ran}h\) by elementarity, and injectivity gives \(y=k(h^{-1}(z))\). For \(y\in k(A)\), its footprint is contained in \(k[C_A]\) exactly when the footprint of \(k(u)(y)\) is contained in \(k[C_B]\). Since \(k(u)\) is an isomorphism onto the cone below \(k(b)\), this proves
\[
 k(u)(m_A^k)=m_B^k\wedge k(b).
\]
Intersecting with \(k(u(x))\) yields \(k(u)\pi_A^k(x)=\pi_B^k u(x)\). This argument uses no commutation hypothesis between the embeddings \(e\) and \(k\).

In particular, whenever \(e(A)\) is an object, \(u=\pi_A^e\) is an arrow with \(h=e\upharpoonright C_A\). The inverse onto the source is also an arrow when restricted to the cone \(e(A)\upharpoonright m_A^e\). To see this, apply the preceding argument with the inverse label map on the union of footprints below \(m_A^e\). That union is contained in \(e[C_A]\). More generally one can deduce inverse commutation by taking the inverse of the commutative square on this cone.

## 2. Passing from a basis to its regular open algebra

Take a separative poset \(P\) with a largest condition and nonempty footprints \(F(p)\subseteq C\). Suppose the footprint test singles out a cone below \(m\in e(P)\), with an isomorphism \(\pi:P\to e(P)\downarrow m\) taking \(p\) to the greatest common strengthening of \(e(p)\) and \(m\), and \(e(F)(\pi(p))=e[F(p)]\). This is required at all sufficiently high ranks as above. Identify basis conditions with their canonical images in \(\operatorname{RO}(P)\). Put
\[
 \widehat F(a)=\bigcup_{p\in P,\ p\le a}F(p).
\]
The footprint test on the completion singles out exactly the Boolean cone below \(m\), since a positive part outside \(m\) contains a basis element. For any \(a\) and \(p\in P\),
\[
 \pi(p)\le e(a)\quad\Longleftrightarrow\quad p\le a.
\]
In the nontrivial direction, if \(p\nleq a\) choose a basis \(r\le p\) disjoint from \(a\). Then \(\pi(r)\) is below \(\pi(p)\) and disjoint from \(e(a)\). Consequently the completion of the cone isomorphism is exactly \(a\mapsto e(a)\wedge m\). The direct image rule for \(\widehat F\) follows by taking the union over the corresponding basis elements. In particular this is an object. This proof uses only the ordinary regular open construction on a set, available in ZF.

Suppose \(u:P\to B^+\) is monotone, and for \(0<x\le u(p)\) there is \(q\le p\) with \(u(q)=x\). Define
\[
 \widehat u(a)=\bigvee\{u(p):p\in P,\ p\le a\}.
\]
It preserves all joins. Otherwise for \(a=\bigvee_i a_i\) take \(p\le a\) with \(u(p)\) meeting the putative missed piece outside \(\bigvee_i\widehat u(a_i)\). Refine \(p\) to project exactly onto that intersection. A further basis refinement lies below one \(a_i\), which is impossible. Exact lifting follows by taking the join of all basis elements below \(a\) with image below a prescribed \(x\le\widehat u(a)\). Every positive part of \(x\) is met by such an image, by exact lifting on the basis. Commutation on the basis implies commutation on the completion because the basis below \(e(a)\wedge m\) is precisely the image under \(\pi\) of the basis below \(a\), and \(\pi_B\) is a complete isomorphism onto a cone. This also applies to principal cones in the basis.

## 3. Amalgamation

Let \(f:B\to A\) and \(g:D\to A\) be arrows. Given \(b\in B^+\), \(d\in D^+\) with \(f(b)\wedge g(d)>0\), strengthen them to \(b_0,d_0\) with equal positive images, using exact lifting twice. Use the basis
\[
 P=\{(x,y):0<x\le b_0,\ 0<y\le d_0,\ f(x)=g(y)\}
\]
under coordinatewise strengthening. Both projections lift exactly, since a stronger condition on one side can be matched on the other. This gives separativity by choosing a separating strengthening on a coordinate witnessing failure of the order. The footprint is the tagged disjoint union of \(F_B(x)\) and \(F_D(y)\). The master is \((\pi_B(b_0),\pi_D(d_0))\). A pair supported on direct-image carriers pulls back coordinatewise to a pair of equal images by commutation and injectivity of \(\pi_A\). The coordinatewise map is the greatest common strengthening with the master. Passing to the regular open algebra gives commuting projection arrows by the preceding argument, and their composites into \(A\) agree by equality on the basis. No simultaneous selection of amalgams is needed.

## 4. Serial diagrams

Let \(H\) be a rooted tree of finite histories, with object \(B_h\) at history \(h\), and commuting arrows \(f_{kh}:B_k\to B_h\) for \(k\) extending \(h\). The identity arrow applies when \(k=h\). Assume every row of successors covers its parent in the Boolean sense
\[
 1_h=\bigvee_{k\text{ immediate over }h} f_{kh}(1_k).
\]
The joint cone requirement holds above a common rank by taking a supremum of the least thresholds for the set of objects and arrows. A condition \(d\) on this diagram is an assignment \(d_h\in B_h\) with nonzero root and
\[
 d_h=\bigvee_{k\text{ immediate over }h} f_{kh}(d_k)
\]
at every history. Use pointwise order. The all-ones assignment is the largest condition.

For \(0<z\le d_h\) define the cut \(d[h:z]\) by putting \(f_{hl}(z)\) at ancestors \(l\) of \(h\), zero at incomparable histories, and \(d_l\wedge f_{lh}^*(z)\) at descendants. The two formulas agree at \(h\). At the ancestors the sole continuing direction gives the row equation. At a descendant use the dual identity above and the composition of the right adjoints to distribute the restriction through the join. This is a condition below \(d\). Every condition below this cut has positive \(h\)-row, since along its path to \(h\) there is only one possible continuation and the root is positive. If \(d\nleq c\), choose \(h\) with \(z=d_h\wedge\neg c_h>0\). The cut \(d[h:z]\) is incompatible with \(c\), proving separativity.

The footprint of \(d\) is the disjoint union of all \(\{h\}\times F_h(d_h)\). At \(e(h)\) put \(m_{B_h}\) and put zero elsewhere in the image diagram. The resulting \(m\) satisfies the row equations by commutation and completeness of the cone maps. Nonimage histories have no image descendants because histories are finite. The footprint test picks out exactly the cone below \(m\). More explicitly, every row of a condition below \(m\) at an image history pulls back uniquely under \(\pi_h\), and every nonimage row is zero. The pulled-back rows satisfy the old equations. Thus
\[
 \pi(d)_{e(h)}=\pi_h(d_h),\qquad \pi(d)_t=0\quad(t\notin e[H])
\]
gives the cone isomorphism. The rowwise calculation also proves it is the greatest common strengthening of \(e(d)\) and \(m\). The footprint rule is literal direct image. Passing to the completion gives an object \(Q\).

On the cone below \(d[h:d_h]\), the projection \(r\mapsto r_h\) is positive and lifts exactly by the cut construction. It commutes with the cone maps, hence gives an arrow from that cone in \(Q\) to \(B_h\upharpoonright d_h\). Here the master of the indicated cone is the image of its bounding condition under \(\pi\). This proof does not require \(e(f)^*\) to preserve any nonimage labels. For \(l\) an ancestor of \(h\), the projection to \(l\) agrees with the projection to \(h\) followed by \(f_{hl}\), because all off-path rows at the ancestors vanish. The assertion passes to completions by preservation of joins.

The cut calculation is natural even in the presence of the right adjoints. For \(f:B\to A\) as above,
\[
 e(f)^*(\pi_A z)\wedge m_B=\pi_B(f^*z).
\]
Test this against arbitrary \(\pi_B(x)\), and use adjunction and commutation. It follows that \(\pi(d[h:z])\) is the cut of \(\pi(d)\) through \(e(h)\) at \(\pi_h(z)\).

For each \(n\) the cuts through length \(n\) are dense, since a positive row has a positive successor and only finitely many continuations must be chosen. Cuts through incomparable histories are incompatible. In the regular open algebra, the elements represented by the cuts of the top through each fixed length, taking row value \(1_h\), thus form a partition of unity. The partition at length \(n+1\) refines that at length \(n\) by the predecessor relation. A generic therefore selects a coherent sequence of histories of all finite lengths, along with the projected generics on the selected cones. All projections to earlier histories agree. In particular, no arbitrary descending sequence of conditions is being assumed to belong to some generic filter.

## 5. Uniform size of a serial subdiagram

For a condition \(d\) count the following tagged set
\[
 W(d)=
 \{h:d_h>0\}
 \ \sqcup\ \{(h,p):0<p\le d_h\}
 \ \sqcup\ \{(h,p,z):0<p\le d_h,\ z\in F_h(p)\}.
\]
Let \(t(D)\) be the least ordinal \(\eta\) such that for some condition \(d\), \(W(d)\) is bijective with a member of \(V_\eta\). Including all the smaller \(p\) is important if the original footprints were not monotone. There is an explicit bijection from \(W(d)\) to \(W(\pi(d))\), sending \(h\) to \(e(h)\), \(p\) to \(\pi_h(p)\), and \(z\) to \(e(z)\). Surjectivity uses that every \(p'\le\pi_h(d_h)\) is a cone image. Thus \(t(e(D))\le t(D)\) for every sufficiently high \(e\).

Under a Berkeley cardinal the following diagonal argument bounds all these \(t(D)\) by a single ordinal. In computing \(t\) use just the Boolean data of the diagram and the formula for \(W\), omitting the external universal cone condition. Thus the same minimum in an image diagram makes sense whether or not that diagram is known to satisfy the global cone requirement. More explicitly, if unbounded, for \(i<\delta\) recursively let \(\beta_i\) be the least limit ordinal above \(d_i=\sup(\{\omega\}\cup\{\beta_l+\omega:l<i\})\) containing a diagram with \(t(D)\ge d_i\), its common cone threshold, and \(W(1_D)\) in \(V_{\beta_i}\). Fix the ordinal sequence by a high elementary self-map, and choose a single bad diagram at the critical point \(c\). Then
\[
 d_{e(c)}\le t(e(D))\le t(D)<\beta_c<d_{e(c)}.
\]
Here the high map fixes \(\delta\) and the whole sequence of ordinals \(\langle\beta_i:i<\delta\rangle\) by the parameter lemma. It sends \(d_c\) to \(d_{e(c)}\) and \(e(c)<\delta\). The strict upper bound on \(t(D)\) follows by the identity bijection on \(W(1_D)\), since this set belongs to \(V_{\beta_c}\). The first inequality only uses elementarity of the assertion that no condition has a bijection with a set in any \(V_\eta\) for \(\eta<d_c\). All such comparisons use only bounded rank witnesses, including the conditions and their bijections. A sufficiently large \(\Theta\) has room above the full sequence and its terms for the image calculations as well. No correctness of \(V_\Theta\) about the universal cone hypothesis is needed. The ordinal recursion never selects a sequence of bad diagrams.

## 6. A set of objects and arrows

Fix an uncountable initial ordinal \(\xi\) above this bound and take all the objects and arrows whose presentations are in \(V_\xi\). Finite rank increases and the regular open constructions preserve this bound. For any serial diagram, even a very large one over this collection, choose a witnessing \(d\). Keep just the histories with \(d_h>0\), restrict \(B_h\) to \(d_h\) and use the restricted arrows \(f_{kh}\). Their values lie below \(d_h\) by the row equations. This is again a serial diagram and its unrestricted top now represents \(d\). Relabel all histories, Boolean elements and carrier points by the single bijection coding \(W(d)\) at low rank. A carrier point shared across several \(p\)'s of the same row can be coded by the set of all its occurrences, a quotient at one additional rank step. Operations, projection graphs, order and the footprints are then relations or subsets on bounded finite products of these labels. This places the whole presentation, including the completed diagram forcing, in \(V_\xi\). Each projection to a chosen actual \(B_h\) from the original collection is an arrow in \(V_\xi\) after composing with its individual label decoding and inclusion. The original high labels need not jointly be in \(V_\xi\). This proves closure in the sense needed for a small forcing site with a branch object.

For a requirement that the root be below a prescribed positive element, first cut the top at the root and apply this argument to that restricted diagram. No conclusion here claims that every single forced extension of a diagram can be reduced by a global choice of generators.

For completeness, in this compression the partition elements \(a_h\) are taken to be zero at discarded histories. At every retained history the arrow from \(Q\upharpoonright a_h\) into the original \(B_h\) has top image \(d_h\). For each retained extension \(k\) of \(h\), the composite from \(Q\upharpoonright a_k\) through \(B_k\) to \(B_h\) agrees with that through the inclusion into \(Q\upharpoonright a_h\). These arrows are specified by the single recoding and the row formulas, without choosing an arrow independently at each history. The root cut for an initial demand ensures \(0<d_{\rm root}\) lies below that demand. The use of finite histories is essential to the proof that no nonimage history has image descendants.

All thresholds for the set of objects and arrows have a common strict upper bound, taking the supremum of the least thresholds and adding one. If a sufficiently high \(e\) fixes the category as a set of objects and arrows, each \(e(A)\) is a member. Section 1 gives that \(\pi_A^e\) is an arrow, and its graph belongs to \(V_\xi\) because its source and target do. Thus it is an arrow of the chosen category. There is no need for \(V_\xi\) to compute correctly the predicate defining the category. The predicate is evaluated in the ground universe to form the set. The closure and naturality statements now give the theorem.

## 7. Scope and consistency checks

The construction uses the parameter form of a Berkeley cardinal only in the diagonal bound and in choosing high maps fixing the category. The bound need not be below \(\delta\). The smallness is relative to \(\xi\), which can be much larger than \(\delta\). A projection onto a smaller algebra does not assert that the full map \(e\) on that algebra is a regular embedding. It is the intersection with the master condition that produces a regular isomorphism to a cone.

Bagaria, Koellner and Woodin prove the failure of \(\operatorname{cf}(\delta_0)\)-dependent choice at the least Berkeley cardinal \(\delta_0\), indeed failure of the corresponding form of choice. See [*Large Cardinals Beyond Choice*, §5 and Remark 5.3](https://par.nsf.gov/servlets/purl/10149501#page=25). The potential case \(\operatorname{cf}(\delta_0)=\omega\) is therefore serious for any argument claiming that this remains the least Berkeley cardinal in a model satisfying DC. The category provides no such preservation assertion. Even if an embedding fixes a support algebra \(B\), its induced arrow \(B\to B\) can be an isomorphism to a proper cone. An object dependent on that support is not thereby fixed. The argument for a self-embedding of a rank must not be read as an argument that every new transitive structure admits one.

The comparison with a single Reinhardt cardinal in [Schlutzenberg's question 20](https://karagila.org/cheese/problems.pdf#page=2) is a different issue. The diagonal argument uses the availability of an embedding at every sufficiently high rank fixing a chosen sequence. It supplies no such uniform bound from a lone class embedding.

## 8. Replacing Berkeley by ZFR for the category theorem

The category theorem, with the conclusion about the given embedding \(j\), also follows in ZFR. Use ZF with Separation and Collection in the language of an amenable elementary \(j:V\to V\) with a critical point \(\kappa\). Elementarity is for the pure language. The graph is a class, and every restriction to a set is a set by the expanded schemes.

Every ordinal has a larger \(j\)-fixed ordinal. Start above the given ordinal, iterate \(j\) through the integers by the expanded schemes, and take the supremum. Elementarity sends the sequence to its shift, since \(j\) fixes every integer and \(\omega\), so this supremum is fixed. Starting above the critical point, we may in particular obtain arbitrarily high fixed \(\Theta\). The map \(j\upharpoonright V_\Theta\) is elementary on this set by applying pure elementarity to satisfaction for the set structure. Consequently the cone hypotheses in §§1–4 apply simultaneously to the elements of any one diagram with \(e=j\upharpoonright V_\Theta\) for sufficiently large fixed \(\Theta\).

The key point is that the category-defining predicate, expressed using all sufficiently high self-maps of sets, is a formula in pure set theory. The class
\[
 S=\{t(D):D\text{ a serial diagram of objects and arrows as in §§1 and 4}\}
\]
is therefore parameter-free definable in the pure language. If unbounded, it has a parameter-free definable strictly increasing enumeration \(\xi\mapsto\theta_\xi\) by ordinal recursion. For every diagram \(D\), the calculation in §5 gives \(t(j(D))\le t(D)\). But for a single diagram with \(t(D)=\theta_\kappa\), pure elementarity implies
\[
 t(j(D))=j(t(D))=j(\theta_\kappa)=\theta_{j(\kappa)}>\theta_\kappa,
\]
a contradiction. No embedding parameter was used in forming \(S\). In fact, every value \(t(D)\) is fixed by \(j\).

Take the least uncountable initial ordinal above \(\sup S+\omega\) as \(\xi\) in §6. The resulting category is parameter-free definable in the pure language and fixed by \(j\). The maps \(\pi_A^j\) are computed with any sufficiently high fixed rank and are independent of this height, by their unique characterization from the footprints. Each is an arrow by §1, and the whole family is a set by expanded Replacement. All assertions about a single diagram, its compressions, its branch object and the site as a set have thus been established in ZFR. This argument does not require a class satisfaction predicate.

The stronger statement addresses the category-theoretic input to [Schlutzenberg's Conjecture 4.10](https://arxiv.org/pdf/2002.01215#page=21). A relative interpretation of ZFR with DC would additionally require a sound forcing semantics and the verification of all expanded schemes. A translation of individual axioms does not by itself give an internal proof in ZFR of its own consistency.

## 9. Application to Goldberg's consistency question, conditional on the translation

Goldberg, [*Even ordinals and the Kunen inconsistency*, arXiv:2006.01084v3, Theorems 6.16 and 6.19, pp. 54–55](https://arxiv.org/pdf/2006.01084v3#page=54), states that over ZF with DC a \(\Sigma_1\)-elementary self-embedding of \(V_{\lambda+3}\) implies \(\operatorname{Con}(\mathrm{ZFC}+I_0)\). The precise localized theorem assumes \(\lambda=\kappa_\omega(k)\) for this embedding and \(\mathrm{DC}_{V_{\lambda+1}}\). By [Definition 2.3, p. 7](https://arxiv.org/pdf/2006.01084v3#page=7), the latter is ordinary countable dependent choice on this set. Both are supplied in ZFR with DC. Take the critical sequence of the class embedding and its supremum \(\lambda\), fixed by the shift argument. By expanded Replacement \(k=j\upharpoonright V_{\lambda+3}\) is a set. Pure elementarity for satisfaction of this fixed set structure gives full elementarity of the restriction. The sequence and its supremum are the same for \(k\) and \(j\).

The statement of Theorem 6.19 in the proof section gives a set-generic extension with a rank \(V_\eta\), for some \(\eta<\lambda\), witnessing \(\mathrm{ZFC}+I_0\). The summary on p. 47 mentions \(V_\lambda\) in one place. Use the actual theorem on p. 54. The consistency implication already appears on its own as Theorem 6.16 and is the only external result needed for this application. [Question 6.4, p. 47](https://arxiv.org/pdf/2006.01084v3#page=47) asks about a self-map of the whole universe without DC.

One can use the following precise recursively presented target for the consistency assertion. Add an ordinal constant \(\mu\) and a binary predicate \(J\), the ZFC schemes extended to this language, and axioms saying that \(J\) is the graph of an elementary self-map of \(L(V_{\mu+1})\) with critical point below \(\mu\). Require elementarity as a scheme for the pure language relativized to this definable class, with parameters in it. No definability of the map over the inner class from its own parameters is required. For this convention an external map at the witnessing rank in Goldberg's argument is enough. The height is chosen to be a critical-sequence point of the high embedding, strongly inaccessible in the sense that no \(V_\alpha\) for \(\alpha<\eta\) maps cofinally into \(\eta\). This is absolute from the higher rank and follows at a critical point by applying the embedding to any purported cofinal map. This closure is preserved by the two forcings in that proof, each belonging to the rank in the relevant ground. For each lower rank in a small forcing extension, a bounded set of names for that rank is obtained by the usual name hierarchy. Collect all ordinals below \(\eta\) possibly decided as values by these names and conditions. Their boundedness follows from the old closure, with no maximal principle. At a limit below \(\eta\), the required ranks for names are bounded by the same closure on ordinals. Thus every external class predicate at the resulting rank gives the expanded Separation and Replacement schemes. This avoids relying on the wording about definability over the inner \(L_\eta(V_{\mu+1})\) on p. 55. It is the ambient rank that carries the class predicate.

The consistency sentence is arithmetical. With proof codes including any traces of axiom-enumeration computations it is \(\forall n\,\neg\operatorname{Prf}(n,\bot)\) for a primitive recursive relation. A forcing translation preserving arithmetic over all check integers therefore transfers the single fixed sentence from ZFR with DC back to ZFR. The induction is over the finitely many subformulas of the particular arithmetic formula, with internally universal statements over all ground integers. It does not rely on a standardness assumption for the integers of arbitrary models of ZFR. This use of the translation is stronger than a bare external equiconsistency implication.

To compare conventions, [Schlutzenberg, §1.1](https://arxiv.org/pdf/2002.01215#page=3) uses \(\Sigma_1\)-elementarity for the class map. Over the expanded ZF schemes this gives the pure elementarity scheme. The assertion \(y=V_\alpha\) is \(\Pi_1\), since membership in \(V_\alpha\) is \(\Delta_1\). Thus \(j(V_\alpha)=V_{j(\alpha)}\), proving cofinality. In the usual induction, given a witness for \(\exists x\,\varphi(x,j(\vec a))\) in the target, include it in \(j(b)\). The bounded quantifier in \(\exists x\in j(b)\,\varphi(x,j(\vec a))\) does not raise the complexity of a \(\Pi_n\) formula over ZF by Collection. The induction hypothesis transfers the bounded statement back. The forward implication uses a witness in the domain. Satisfaction on a set structure for all its internal formula codes is then obtained by applying pure elementarity to the single formula defining satisfaction. The map fixes every integer by induction in the expanded language.

These consequences do not imply that ZFR proves its own consistency. A proof-by-proof translation of the schemes is all that is needed to transfer [Goldberg's arithmetical conclusion](https://arxiv.org/pdf/2006.01084v3#page=54).

## 10. Adversarial checks against the 16 December manuscript

The manuscript uses monotone carriers normalized by \(F_A(1)=C_A\). Then the set of triples in §5 can be replaced by the pairs \((h,z)\) with \(z\in F_h(d_h)\). Under a cone restriction the new carrier is literally \(F_h(d_h)\). All formulas from §1 still apply, and every \(Q\upharpoonright1\) has its original data. Source, target and graph are recorded separately in each arrow, removing ambiguity when the same set function can serve more than one presentation. The DC argument uses no amalgamation beyond the exact projection and restriction axioms, so §3 can be omitted from the main paper.

**Boolean and embedding tests.** The join-preservation proof for a projection uses a refinement below a *single* summand after finding a positive part missed by their projected join. It never selects a maximal antichain. The cuts isolate an entire finite path, rather than only the final row, which is why incompatibility in one row suffices for separativity. An image diagram can have arbitrarily many extra histories. Positive rows on those histories fail the support test because their first coordinate is the history itself. Nonimage histories have no image descendants, so the extra zeros preserve every equation. Naturality of the arrow \(\pi_A^j\) under a further embedding uses the injective map on carrier points, while \(j\) need not commute with that further embedding. No completeness of the ordinary, unrestricted Boolean map \(x\mapsto j(x)\) is used. The simultaneous code only compresses active rows and labels. Its decoding need not be an element of the small rank, and the decoding on any one row does belong to that rank.

**Names and schemes.** Restriction of a name tests every factorization of a composite, with no need for a pullback in the category. The atomic recursion is well-founded on bounded sets of names, by the decreasingly sorted pair of ranks. When checking transitivity, a local component from the middle name has smaller rank and the component of the first has smaller rank as well. The two membership substitutions replace one of their three names by a component of strictly smaller rank. This proves the simultaneous induction on sorted triples. Equality locality uses stability at a fixed component and then membership locality below its arrow. Double negation elimination uses density after every arrow, including arrows that have no amalgam with a particular previously chosen arrow. The power set consists of all stable subnames of every restriction. The Collection bound uses least ordinals at all tests having witnesses, rather than assuming a choice of names for witnesses. Foundation uses the least possible rank of an actual local member and then refines again to reach a lower-rank component. All expanded schemes use the expanded ground language only for their definitions and rank bounds.

**DC test.** A local witness to membership can be replaced after refinement by a literal component of a restriction of the original name. The composite arrow then appears in the specified finite-history tree. Every positive Boolean part of each node receives such a child, which proves the row cover. A selected branch stage alone only witnesses existence after one extension. The argument is repeated separately over every initial extension, yielding the density required by the existential forcing clause. At a fixed level the inclusions of nonzero pieces give a dense sieve, since a stronger domain can be restricted to an exact lift of an intersection with one piece. No general site arrow needs to be injective. It is the injectivity of the cone inclusion that makes a factorization through it unique. Thus a common test arrow on which two displayed values of the same index occur gives the same history and the same restriction arrow. Locality extends this to forced equality. Coherence similarly places two consecutive entries at their common child. This realizes all edges without assuming that an arbitrary countable descending sequence of Boolean conditions extends to a generic filter.

**Lift and arithmetic test.** The forcing formula for each *pure* formula uses the category as a set parameter. The class embedding fixes it. The arrow \(\pi_A^j\) pulls truth at \(j(A)\) back to \(A\). Applying this both to a formula and to its pure negation at every stage gives the internal biconditional. The expanded forcing predicates are not asserted to be preserved by \(j\). They are separately available by definability in the expanded language and suffice for the schemes. The check name calculation gives \(J(\check x)=\check{j(x)}\), including movement of \(\check\kappa\). The proof preservation statement for arithmetic is instance-by-instance. No uniform pure truth predicate for the universe occurs.

**Berkeley test.** Fixing a cofinal \(\omega\)-sequence as a single parameter when \(\operatorname{cf}(\delta)=\omega\) bounds the critical sequence below \(\delta\). At larger cofinalities this follows immediately from \(e(\delta)=\delta\). A higher critical point exists, so the least strongly inaccessible height above the critical limit exists below \(\delta\) and is fixed. Its computation is absolute because every possible cofinal map from a lower rank belongs to the original high domain. The resulting set structure satisfies all expanded schemes by rank bounds. Over this structure the names and forcing clauses are externally sets. For every code the forcing relation agrees with the relativized translation by induction using set satisfaction, and the expanded schemes can also be checked directly with external rank bounds. This permits the internal conclusion \(\operatorname{Con}(\mathrm{ZFR}+\mathrm{DC})\) over the Berkeley ground. The same conclusion over ZFR itself was neither claimed nor used.

I found no mathematical counterexample to these steps in the manuscript through the first complete version. The Goldberg implication uses the external theorem described in §9. This record is a paper-level check, not mechanized verification.
