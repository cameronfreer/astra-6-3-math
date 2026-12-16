# Tightness with full Separation and KP

**Theorem.** Zermelo set theory with full Separation, KP and Choice is solid. In particular
\[
  Z+\mathrm{KP}+V=L+
  \text{“there is no countable transitive model of }Z+\mathrm{KP}\text{”}
\]
is solid and hence tight. The last axiom plays no role in the proof.

Write \(S=Z+\mathrm{KP}+\mathrm{AC}\). Choice is used in its well-ordering form, which follows in the constructible case from the canonical ordering of \(L\). All statements about sets, classes and well-foundedness below are relative to the indicated model. Models need not be externally well-founded. Classes are first-order definable with parameters.

*[Editorial omission of a draft reference for the Glazer--Meadows terminology.]* Their bounded-background theorem gives necessary conditions under a fixed quantifier bound on the axioms beyond KP. Here the Separation scheme of \(Z\) has unbounded complexity as presented. In particular, the comparisons below use Separation with formulas supplied by arbitrary interpretations.

The proof adapts [Glazer’s argument for Zermelo set theory with Choice and Ranks](https://mathoverflow.net/questions/490603/can-this-extension-of-zc-evade-having-distinct-bi-interpretable-extensions/507515). The crucial step is to compare an ordinal with a possibly proper class of representatives for an interpreted ordinal. A single set relation records an auxiliary ordering of these representatives. Its initial segments recover the comparison uniformly.

## 1. Bounds available in the theory

We use the following facts in each model of \(S\).

* Every set has a transitive closure by KP. Every well-founded extensional set relation has a Mostowski collapse. For the latter, let an attempt be a function on a predecessor-closed subdomain satisfying the collapse equations there. Being an attempt containing a specified point is bounded, with the relation, domain and function supplied. Two attempts agree wherever both are defined, by considering a least disagreement. Full Separation forms the set of points belonging to no attempt. At a minimal such point, use \(\Delta_0\) Collection to gather attempts for all its predecessors, unite the valid ones and add the point. This contradicts minimality. A second application of Collection gives an attempt on the entire domain. Its range is transitive and extensionality makes it injective, by well-founded induction. In particular every set well-order has an ordinal order type.
* For each ordinal \(\kappa\), the class
  \[
     B_\kappa=\{x:\operatorname{tc}(\{x\})\text{ injects into }\kappa\}
  \]
  is a set. Use Power Set and Separation to form the set of well-founded extensional relations on subsets of \(\kappa\), recording their domains. Collect collapse functions for this set of relations by \(\Delta_0\) Collection, since the equations for a supplied function are bounded. Discard extraneous witnesses by Separation. The union of the ranges of these functions is exactly \(B_\kappa\), by relabelling transitive closures in one direction and using transitivity of each range in the other. This union is bounded by finitely many unions of the set of graphs. These sets increase and exhaust the universe by Choice. Write \(b(x)\) for the least \(\kappa\) with \(x\in B_\kappa\).
* No definable injection of the universe into a set \(d\) exists. Its restriction to \(\mathcal P(d)\) would have a set graph by Separation in \(\mathcal P(d)\times d\), contradicting Cantor.

For the first two facts compare [Mathias, *The Strength of Mac Lane Set Theory*, Theorem 3.18](https://citeseerx.ist.psu.edu/document?doi=9fe215c966039150c913da056cb99e677ee178a7&repid=rep1&type=pdf#page=24).

Tuples can be coded by sets. For a definable quotient, replace each equivalence class by the set of its representatives of least \(b\)-value. Separation in the corresponding \(B_\kappa\) gives this set. We can therefore use one-dimensional interpretations with actual equality. In the case \(V=L\), one can simply use the least representative in the canonical constructible well-order.

## 2. Uniform comparison without Replacement

Suppose \(K\) interprets \(P\), both models of \(S\). For \(\beta\in\mathrm{Ord}^P\) let
\[
   D_\beta=\{y\in P:y\in^P\beta\}.
\]
This is a \(K\)-definable class. For ordinals \(\alpha\) of \(K\) we want a single \(K\)-formula \(c_{KP}(\alpha)=\beta\) which holds exactly when there is a \(K\)-definable class order-isomorphism
\[
   (\alpha,\in^K)\ \cong\ (D_\beta,\in^P).
   \tag{1}
\]
Quantifying over definable classes is unavailable. Here is the set code for (1).

Order \(D_\beta\) by an auxiliary relation \(\prec\), first by \(b^K(y)\), then within each layer by \(\in^P\). Every predecessor class \(D_{\prec y}\) is a \(K\)-set by Separation in \(B^K_{b^K(y)}\). We make no prior assumption that \(\prec\) well-orders all of \(D_\beta\) in \(K\). When \(K\models V=L\), the restriction of \(<^K_L\) to \(D_\beta\) works just as well.

For a set well-order \(r\) of the carrier \(\alpha\) in \(K\), define \(G_r(t,y)\) for \(t\in\alpha\), \(y\in D_\beta\) to mean that a **set** isomorphism exists between
\[
     (\{s\in\alpha:s\,r\,t\},r)
      \quad\text{and}\quad
     (D_{\prec y},\prec).
     \tag{2}
\]
Declare \(c_{KP}(\alpha)=\beta\) if some such \(r\) makes \(G_r\) the graph of an order-isomorphism (1) for the original orders. This is first order.

Conversely, given any \(K\)-definable class isomorphism \(f\) in (1), pull \(\prec\) back along \(f\) to \(r\subseteq\alpha^2\) by Separation. For a nonempty subset of \(\alpha\), minimize \(b^K(f(t))\) and then \(t\) in the original ordinal order. Both minima exist by Separation, using any one possible ordinal value as a bound for the first search. This proves that \(r\) is a set well-order. In the constructible variant, minimize the \(<_L^K\)-value of \(f(t)\) by searching below any one witness.

For each \(t\), the restriction of \(f\) giving (2) for \(y=f(t)\) is a set by Separation in \(\alpha\times D_{\prec y}\). No other \(y\) can work, since \(f\) is onto and distinct initial segments of \(r\) have different order types. Thus \(G_r=f\). We have proved the desired equivalence without collecting the range of \(f\).

The comparison \(c_{KP}\) is a partial order-isomorphism with initial domain and initial image. Indeed, two witnesses with the same source and target agree by least disagreement in the source. For the same source and different targets, comparison of the two witnesses would give a definable isomorphism of a set ordinal with a proper initial segment of itself. Its graph is bounded, so this is impossible. The same reasoning gives injectivity. Restricting a witness at any matched pair gives a definable comparison of the two predecessor orders, which our formula detects. Consequently \(c_{KP}\) restricted below any matched pair is exactly its witnessing map.

## 3. The two cuts

Take a solidity diagram in the sense of [Enayat, *Variations on a Visserian Theme*, Definition 2.1](https://arxiv.org/pdf/1702.07093#page=4). We have
\[
   M\ \trianglerighteq_{\rm par}\ N\,
   \trianglerighteq_{\rm par}\ M^*,\qquad
   i:M\overset{\cong}{\longrightarrow}M^*
\]
where \(i\) is \(M\)-definable. All three models satisfy \(S\). Put \(p=c_{MN}\), \(q=c_{NM^*}\). Then \(i^{-1}qp\) is an \(M\)-definable partial initial self-isomorphism of the ordinals of \(M\). It fixes every point in its domain, by the least moved ordinal argument. Thus
\[
      I=\operatorname{dom}(qp),\qquad J=p[I],\qquad
      q(p(a))=i(a)\quad(a\in I).
      \tag{3}
\]
Here \(I\) is \(M\)-definable. Its image \(i[I]\) is definable in \(M^*\) by the same formula with transported parameters, hence definable in \(N\). Injectivity of \(q\) gives
\[
      J=\{b\in\operatorname{dom}(q):q(b)\in i[I]\}.
\]
In particular \(J\) is \(N\)-definable, although \(i\) need only be definable in \(M\).

If both cuts are proper, let \(\alpha,\beta\) be their respective least omitted ordinals. The class map \(p\!\upharpoonright I\) witnesses (1) for \(\alpha,\beta\) in \(M\), and \(q\!\upharpoonright J\) witnesses it for \(\beta,i(\alpha)\) in \(N\). Section 2 forces \(p(\alpha)=\beta\) and \(q(\beta)=i(\alpha)\), contradicting \(\alpha\notin I\).

For the one-sided cases we use a coding observation. If \(K\) interprets \(P\) and has a definable injection \(\ell:\mathrm{Ord}^P\to d\) into a \(K\)-set, then \(K\) has a definable injection of \(P\) into a \(K\)-set and a set presentation of its membership structure. In \(P\), present the transitive closure of each \(\{x\}\) on an ordinal \(\theta\) with membership relation \(E\) and marked point \(t\) for \(x\). Relabel by \(\ell\). The transferred domain, relation and mark belong jointly to the fixed \(K\)-set
\[
       C=\mathcal P^K(d)\times\mathcal P^K(d^2)\times d
\]
by Separation. Assign to \(x\) the set of **all** its transferred presentations, formed by Separation in \(C\). These sets are nonempty and disjoint for distinct \(x\), since \(\ell\) is injective and the marked value of a collapse is unique in \(P\). The resulting injection into \(\mathcal P^K(C)\) gives a set presentation by Separation on that set and its square.

When \(P\models V=L\), this observation is even simpler. The ordinal order type of the \(<_L^P\)-predecessors of \(x\) injects \(P\) definably into \(\mathrm{Ord}^P\). Compose with \(\ell\).

* If \(I\) is proper and \(J\) full, the inverse of \(p\!\upharpoonright I\) injects \(\mathrm{Ord}^N\) into an \(M\)-set. Apply the observation and compose the resulting injection of \(N\) with \(i:M\to M^*\subseteq N\). This contradicts Cantor in \(M\).
* If \(I\) is full and \(J\) proper, the inverse of \(q\!\upharpoonright J\) injects \(\mathrm{Ord}^{M^*}\) into an \(N\)-set. Thus \(N\) has a set presentation of \(M^*\), via an \(N\)-definable bijection \(j\) onto that presentation. Satisfaction for set structures is uniformly definable in \(N\). Interpreting it back in \(M\) gives a formula \(T(e,x,\bar u)\) evaluating formula code \(p(e)\) on \(j(i(x))\), where \(\bar u\) lists all fixed parameters. For every standard one-variable formula \(\varphi\) and every \(x\in M\),
  \[
     M\models T(\ulcorner\varphi\urcorner,x,\bar u)
        \quad\Longleftrightarrow\quad M\models\varphi(x).
  \]
  Indeed \(p\) takes each standard numeral to its counterpart, and correctness of satisfaction on each standard formula follows by external induction. This contradicts Tarski by taking the diagonal formula with one free variable coding the tuple \(\bar u\) and evaluating it on that tuple. No correctness on nonstandard formulas is used.

Both cuts are therefore full. We have ordinal isomorphisms \(p,q\) with \(qp=i\) on ordinals.

## 4. Recovering all sets

For any finite product \(A\) of \(M\)-ordinals, use \(pA\) for the product of the corresponding \(N\)-ordinals. Coordinatewise inverse image along \(p\) defines an injection
\[
     p^*:\mathcal P^N(pA)\longrightarrow\mathcal P^M(A)
\]
by Separation in \(A\). Similarly \(q^*\) is defined in \(N\). By (3),
\[
      p^*q^*i=\mathrm{id}_{\mathcal P^M(A)}.
\]
Therefore \(p^*\) is onto, and injectivity of \(p^*\) makes \(q^*\) onto as well. All subsets of each ordinal carrier thus correspond, as do all relations on finite products. This preserves and reflects well-foundedness, since the assertion that every nonempty subset has a minimal element quantifies only over the corresponding subsets. Extensionality transfers directly.

For \(x\in N\), take any transitive \(N\)-set containing \(x\), label it by an ordinal and mark \(x\). Pull back its membership relation and mark along \(p\), collapse in \(M\), and let \(h(x)\) be the value at the mark. If two presentations are used, their transitive sets embed in their union with predecessor-closed images. The embedding graphs are bounded relations on pairs of ordinals, so they transfer. The collapse of the larger graph restricts to the collapses of those images by uniqueness. This proves independence of presentations. Presenting two elements together shows that \(h:N\to M\) preserves and reflects membership and equality. Its definition is first order in \(M\). Similarly obtain \(k:M^*\to N\) definably in \(N\).

Start with a marked transitive presentation in \(M\), transport it by \(i\), then pull back by \(q\) and \(p\). After the first collapse we may use the very same pulled-back graph as a presentation of its marked value. The composite returns the original relation and mark. Hence \(hki=\mathrm{id}_M\). Thus \(h\) is onto and \(h^{-1}\) is the required \(M\)-definable isomorphism \(M\to N\).

This proves solidity of \(S\). Each same-language extension inherits it. For bi-interpretable extensions, every model of either is consequently isomorphic to its interpretation of a model of the other. The extensions have the same deductive closure, which is tightness.

## 5. Nonvacuity of the extra axiom

In the metatheory ZFC take a transitive set model \(A\) of \(Z+\mathrm{KP}\) of least ordinal height \(\delta\). Such models exist. For instance, \(H_{\beth_\omega}\) satisfies Power Set by the strong limit property and full Separation by hereditary size. For \(\Delta_0\) Collection with domain and parameters of hereditary size at most an infinite \(\lambda<\beth_\omega\), each needed witness can be chosen of hereditary size at most \(\lambda\) by collapsing an elementary substructure of \(H_{\beth_\omega}\) of size \(\lambda\) containing the relevant transitive closures pointwise. Bounded absoluteness preserves the witness property, and collecting at most \(\lambda\) such witnesses in the metatheory gives a member of \(H_{\beth_\omega}\).

By [Mathias, Theorem 5.27](https://citeseerx.ist.psu.edu/document?doi=9fe215c966039150c913da056cb99e677ee178a7&repid=rep1&type=pdf#page=42), for each fixed standard \(n\ge2\), KP with Power Set and \(\Sigma_n\)-Separation verifies that same theory in its constructible universe. Applying this separately for each \(n\) gives
\[
      L^A=L_\delta\models Z+\mathrm{KP}+V=L .
\]
Any transitive model of \(Z+\mathrm{KP}\) belonging to \(L_\delta\) would have height less than \(\delta\), contrary to minimality. Satisfaction here is absolute for standard formulas in this transitive setting. Thus the additional no-ctm sentence holds in this example, even with the countability restriction removed.
