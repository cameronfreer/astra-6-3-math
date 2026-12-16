# Relative cylinder certificates over a fixed complete factor

2 December 2026

**Cohen or a dominating real.** Let \(H\) be a complete factor of a classically sweet forcing \(R\) in \(W\). The component of \(H\) that forces the absence of a dominating real over \(W\) has countable density. Consequently, if \(W[r]\) is an intermediate real extension captured by such a forcing, exactly one of the following holds: \(W[r]=W\), the model \(W[r]\) is a one-Cohen-real extension of \(W\), or \(W[r]\) contains a real eventually dominating every function of \(W\). The separate relative extraction theorem below applies on both components. It places a prescribed \(H\)-relative Cohen coordinate in an independent product while preserving the specified \(H\)-factor.

Let \(R\) be a complete Boolean algebra with a dense classical sweetness presentation \((D,E_n)_{n<\omega}\). Fix a complete subalgebra \(F=H\times\mathbb C\) of \(R\), where the expression denotes the completion of the forcing product and \(\mathbb C\) is Cohen forcing. All algebras, witnesses and equivalence classes are in one ground model \(W\). A stronger condition is smaller. Write \(\pi_F(q)\) for the least element of \(F\) above \(q\), and write \(h\times[s]\) for a rectangle with binary stem \(s\). The axioms used below are directedness of each class, fusion of an \(E_n\)-convergent sequence with a tail bound in the requested class, and local lifting into a prescribed class. [Shelah, Definition 7.2 and Claims 7.3–7.5](https://shelah.logic.at/files/95333/176.pdf#page=34)

For \(q\in D\), define a Boolean value in \(H\) by

\[
a_s(q)=\bigvee\{h:h\times[s]\le\pi_F(q)\}.
\]

The join still satisfies the rectangle inequality. The complete embedding of \(H\) into \(F\) preserves joins, and meet with the fixed element \(1\times[s]\) distributes over them. Thus \(h\le a_s(q)\) is equivalent to \(h\times[s]\le\pi_F(q)\).

Define \(b_s(q)\) as the largest \(h\le a_s(q)\) with the following property. For every \(0<h'\le h\), some \(k\) satisfies

\[
 (\forall x\in[q]_{E_k})\quad h'\land a_s(x)>0. \tag{1}
\]

Such \(h\)'s form a downward-closed family closed under arbitrary joins. Indeed, any nonzero test below the join meets one member. Apply (1) to their intersection. In particular \(b_s(q)\) itself has (1). If \(q'\le q\) in \(D\), then \(b_s(q')\le b_s(q)\). For a test below \(b_s(q')\), choose the class of \(q'\) given by (1). Local lifting supplies a neighborhood of \(q\) such that each of its members \(x\) has a stronger member \(x'\) in that class. Since \(a_s(x')\le a_s(x)\), the same test works near \(q\). Extending \(s\) can only increase both support values.

## A hereditary certificate on a smaller cylinder

**Lemma.** If \(0<h\times[t]\le\pi_F(q)\), there are \(s\supseteq t\) and \(0<h_1\le h\land b_s(q)\).

For a fixed \(s\supseteq t\), say a positive \(v\le h\) is bad if for every \(k\) some \(x\in[q]_{E_k}\) satisfies \(v\land a_s(x)=0\). Badness passes to stronger conditions. Here \(h\le a_s(q)\), since \([s]\subseteq[t]\). If the lemma fails, bad conditions are dense below \(h\) for **each** \(s\supseteq t\). Otherwise a positive cone avoiding them would satisfy (1). For each such \(s\), take a maximal antichain \(L_s\) of bad conditions below \(h\). Each \(L_s\) is countable by ccc.

List all pairs \((s,v)\) with \(v\in L_s\), repeating each infinitely often. At index \(i\), use badness to choose \(q_i\in[q]_{E_i}\) with \(v\land a_s(q_i)=0\) for its listed pair. Compatibility with any fixed Boolean element is open in the class topology. Indeed, given a common refinement \(u\in D\), directedness makes all of \([u]_{E_0}\) compatible with that element, and local lifting gives the required neighborhood of the original condition. Choose a class at \(q\) on which compatibility with \(h\times[t]\) holds. Fusion gives a condition \(r\) in this class below a tail of the \(q_i\)'s. Choose a rectangle \(h_r\times[s_r]\le\pi_F(r)\land(h\times[t])\) with \(h_r>0\) and \(s_r\supseteq t\). Some \(v\in L_{s_r}\) meets \(h_r\). A sufficiently late occurrence of \((s_r,v)\) has \(r\le q_i\), so \(0<v\land h_r\le v\land a_{s_r}(q_i)\), a contradiction.

## Simultaneous witnesses for finitely many labels

**Lemma.** Suppose \(q_i\in D\), \(s_i\in 2^{<\omega}\) for \(i<m<\omega\), and \(0<h\le\bigwedge_{i<m}b_{s_i}(q_i)\). For every \(0<h'\le h\) there is \(k\) such that

\[
 (\forall x_i\in[q_i]_{E_k},\ i<m)\qquad
 h'\land\bigwedge_{i<m}a_{s_i}(x_i)>0. \tag{2}
\]

To prove this, cover a dense subset below \(h'\) by countably many centered rows \(A_j\subset H^+\). Such rows exist because \(H\) is a complete subalgebra of a classically sweet algebra. The following argument also works after discarding rows as long as their union is still dense below \(h'\).

For one pair \((q,s)\) from the list, call a row good at \(h'\) if for some \(k\) every \(x\in[q]_{E_k}\) admits \(u\in A_j\) with \(u\le h'\land a_s(x)\). The union of the good rows is dense below \(h'\). To see this, first fix any \(0<v\le h'\). If no row were good with \(v\) in place of \(h'\), enumerate every row infinitely often and choose \(x_i\in[q]_{E_i}\) for which its row has no element below \(v\land a_s(x_i)\). Use (1) for \(v\) to select a class, then fuse a tail to \(r\) inside that class. Now \(v\land a_s(r)>0\), so some row contains \(u\le v\land a_s(r)\). A late occurrence of this row contradicts the choice of \(x_i\). The row thus obtained is also good at \(h'\) and has an element below \(v\), as seen by taking \(x=q\).

Keep only the good rows for the first pair and repeat for each remaining pair. At the end take one surviving row and the maximum of its finitely many certificate levels. For each \(x_i\) choose a witness in this same row. Centeredness gives a positive common refinement below \(h'\) and all \(a_{s_i}(x_i)\), proving (2).

## Failure of recertification on a whole old cell

There is a countable example in which an existential row certificate over one part of \(H\) gives no finite recertification over another part, even though the original rectangle inequality holds there.

Take \(H\) to be Cohen, \(R=F=H\times\mathbb C\), choose a proper nonzero clopen \(h_1\) in the first factor, and let \(c_*=0^\omega\) in the second. Set

\[
d_m=1-(h_1\times[0^m])\quad(m<\omega),\qquad d_\infty=1.
\]

For a literal dense subset of \(R^+\), take \(h_1=[1]\) in the first coordinate. For each basic product rectangle \(r=[u]\times[v]\), include \(r\) itself, written \((r,\infty)\). If \(r\) meets \(h_1\times\{c_*\}\), also include \(r\land d_m\), written \((r,m)\), for every \(m\ge |v|+2\). Use the Boolean order on these elements. Their notation is unique. The smallest basic rectangle containing \(r\land d_m\) is \(r\): at each eligible first-coordinate point both immediate extensions of \(v\) remain possible, since the hole removes only \([0^m]\). Knowing \(r\), the omitted part determines \(m\). Density follows from the infinite-index rectangles.

At level \(n\) fix \(r\) and distinguish individual indices below \(n\), grouping the admissible indices \(\ge n\). These relations witness classical sweetness. Each class is a chain. Its finite bounds and the required tail bounds use the minimum index among the terms to be bounded, including the limit. A finite-index source is isolated at a sufficiently high level. For an infinite-index source \((r,\infty)\), if some member of a target class refines it, the rectangle hull \(r'\) of that member is contained in \(r\). A finite-index target can be kept for all sufficiently large source indices. If the target has infinite index and \(r'\) misses the exceptional line, the unchanged target lies below every sufficiently late source. If \(r'\) meets the line, use the same sufficiently large index on \(r'\) as on the source. It lies in the requested target class. This proves local lifting.

The label \(q=(1,\infty)\) has \(a_{\varnothing}(q)=1\). Its class has a whole-cell certificate using a row containing \(\neg h_1\), since every \(d_m\) contains \(\neg h_1\times2^\omega\). Fix a cell \([s]\) containing \(c_*\). No active label in this presentation can have a whole-\([s]\) neighborhood certificate below \(h_1\). A label whose rectangular hull misses the exceptional line cannot cover that cell over any positive part of \(h_1\). A finite-index label whose hull meets the line omits a positive patch inside the cell over every such part. Every neighborhood of an infinite-index label of this latter kind contains a large finite-index representative. Every finite clopen partition of the entire old cell has a member containing \(c_*\). Thus one cannot keep all children active and recover full-cell certification after this change of \(H\)-guard. In this example \(b_s(q)\land h_1=0\) for \(c_*\in[s]\), whereas a cell disjoint from \([0^m]\) for some \(m\) has \(b_s(q)=1\).

## Hereditary support is a fixed point for every complete factor

For any monotone \(a:D\to H\), write \(\partial a(q)\) for its support defined by (1) with \(a\) in place of \(a_s\). It is monotone, by the same local lifting argument used for \(b_s\).

**Lemma.** For every such map and every complete factor \(H\) in the setup,
\[
                       \partial(\partial a)=\partial a.
\]

Fix \(x\in D\) and \(v>0\) with \(v\land\partial a(x)=0\). We first show that for **every** \(m\) there exists \(y\in[x]_{E_m}\) with \(v\land a(y)=0\). The tests \(v'\le v\) satisfying
\[
  (\forall k)(\exists z\in[x]_{E_k})\ v'\land a(z)=0
\]
are dense below \(v\). A condition disjoint from \(a(x)\) satisfies this by taking \(z=x\). If a positive cone below \(v\land a(x)\) avoided such tests, it would satisfy (1) at \(x\) and lie below \(\partial a(x)\). Choose a countable maximal antichain \((v_j)\) of these tests below \(v\). List every \(v_j\) infinitely often. For occurrence \(i\) choose \(z_i\in[x]_{E_i}\) with \(v_{j(i)}\land a(z_i)=0\). Fuse to \(y\in[x]_{E_m}\) below every \(z_i\) for \(i\ge m\). For every \(j\), monotonicity and one occurrence in that tail give \(v_j\land a(y)=0\). Maximality gives \(v\land a(y)=0\).

Now suppose \(0<v\le\partial a(q)\). By (1) there is \(k\) with \(v\land a(y)>0\) for all \(y\in[q]_{E_k}\). Every \(x\) in this class satisfies \(v\land\partial a(x)>0\). Otherwise the first paragraph, with \(m=k\), gives a contrary \(y\in[x]_{E_k}=[q]_{E_k}\). This proves (1) for \(\partial a\) in place of \(a\), hence the identity. In particular the finite-row lemma, whose proof uses only monotonicity and (1), applies to the maps \(b_{s_i}\) themselves for arbitrary \(H\).

## Uniform certificates over a factor adding no dominating real

Suppose now \(H\) forces that no real eventually dominates all functions in \((\omega^\omega)^W\). This assumption holds on every positive cone of \(H\). More generally let \(a:D\to H\) be monotone and define \(b(q)\) by (1), with \(a\) replacing \(a_s\) and with \(b(q)\le a(q)\).

**Uniform certificate lemma.** Under this assumption,

\[
 b(q)=\bigvee_k\ \bigwedge_{x\in[q]_{E_k}}a(x). \tag{3}
\]

Each meet on the right satisfies (1). For the converse, suppose \(0<h\le b(q)\) misses the join. Below \(h\), for each \(n\) the \(H\)-generic filter avoids \(a(\dot x_n)\) for some \(\dot x_n\in[q]_{E_n}\). This follows from the Boolean value of the existential statement, which is the join of the complements of those \(a(x)\). By ccc, list the possible values as \(x_{n,j}\) and let \(\dot u(n)\) select the index. Choose \(g\in(\omega^\omega)^W\) with

\[
 h\Vdash (\exists^\infty n)\ \dot u(n)\le g(n).
\]

Indeed nondomination gives such a ground function below every member of a maximal antichain below \(h\), possibly with different functions on different members. A single ground function eventually above this countable collection works on \(h\).

For each \(n\) direct the finitely many \(x_{n,j}\), \(j\le g(n)\), to a condition \(z_n\in[q]_{E_n}\), repeating entries if the list is finite. Choose \(k\) by (1) for \(h\) and fuse the \(z_n\)'s to \(r\in[q]_{E_k}\) strengthening a tail. Then \(h\land a(r)>0\). Below this value, all \(a(x_{n,j})\) for \(j\le g(n)\) belong to the generic for every sufficiently large \(n\). This contradicts the defining choice of \(\dot x_n\) on the forced infinite set above.

The same argument identifies the failure of (3) on an arbitrary \(H\). On the part of \(b(q)\) outside the join, choose failed-label names and candidate indices \(\dot u(n)\) as above. For any ground \(g\) and any positive test \(v\) on that part, fuse the first \(g(n)+1\) candidate labels using (1) for \(v\). A positive refinement of \(v\) forces \(\dot u(n)>g(n)\) eventually. By density, the entire difference forces this index name to dominate every ground function.

The meet in (3) is constant on \([q]_{E_k}\) and lies below \(b(x)\) there. Thus replacing \(a\) by \(b\) in (1) gives the same \(b\). For finitely many maps satisfying (3), a positive test below their common \(b\)-support can be refined under one such uniform meet for each map, by finite distributivity of meets over joins. This yields (2) with \(b\) as the target as well.

**Quotient consequence.** Take \(a(q)=\pi_H(q)\). Openness of compatibility gives \(b(q)=a(q)\). By (3), \(H\) forces that every surviving \(q\in D\) belongs to an entire old \(E_k\)-class all of whose members survive. Directedness inside that same class gives a surviving common bound for every finite subset. There are only countably many classes over all \(k\), so \(R/G_H\) has a \(\sigma\)-centered dense presentation. That fixed presentation remains \(\sigma\)-centered in every further extension.

**Density proof for the dichotomy.** Again take \(a(q)=\pi_H(q)\). There are only countably many Boolean elements
\[
   v_{k,E}=\bigwedge_{x\in E}\pi_H(x),\qquad E\in D/E_k .
\]
If \(H\) forces that no real dominating the ground functions is added, these elements are dense after zero elements are discarded. For \(h>0\), choose \(q\in D\) below \(h\) in \(R\). Formula (3) expresses \(0<\pi_H(q)\le h\) as a join of the corresponding \(v_{k,[q]_{E_k}}\), so some positive one lies below \(h\).

For a general factor let \(d\in H\) be the Boolean value of the existence of a real dominating \((\omega^\omega)^W\). Apply the argument to \(H\restriction\neg d\) as a factor of \(R\restriction\neg d\) when this cone is positive. The latter is sweet: restrict \(D\) to conditions below the cone, and any directed bound, fusion bound or lifted extension that strengthens one of those conditions stays in the restriction. A countably dense complete algebra has at most countably many atoms, and its nonzero atomless component is the Cohen algebra. Selecting an atom produces the ground extension, while selecting the atomless component produces a one-Cohen-real extension. Conversely a countable dense forcing cannot add a dominating real. For any proposed name enumerate its conditions \(p_i\); at coordinate \(n\), bound strictly above values obtained by extending each \(p_i\), \(i\le n\), to decide that coordinate. For every cutoff and every condition some further condition witnesses an escape. This proves the claimed alternatives on every cone. In particular it applies to the complete algebra generated by a real name inside a globally sweet capture; the real generates the resulting intermediate extension.

## Relative extraction of the prescribed Cohen coordinate

**Theorem.** For every complete \(H\) in the setup there is a classically sweet forcing \(S\) with a complete \(H\)-factor and a complete embedding

\[
 R\longrightarrow \operatorname{RO}(\mathbb C\times S)
\]

which agrees on \(H\times\mathbb C\) with the specified two factor maps. The size of the constructed dense presentation is at most \(\max(\aleph_0,|D|)\).

First, if the cylinders of the finite family \(T\) partition \([s]\), then

\[
 b_s(q)=\bigwedge_{t\in T} b_t(q). \tag{4}
\]

One inequality is monotonicity under restriction of a cylinder. For the other, the finite-row lemma with every label equal to \(q\) gives (1) for \(a_s(q)\) on the right-hand support, since \(a_s(x)=\bigwedge_{t\in T}a_t(x)\). This identity works even before the nondomination assumption.

A condition \(\sigma\) consists of an anchor \(w\in D\), a finite partition of Cantor space into cylinders, and a label in \(D\) or a blank on each cell. It must satisfy

\[
 \gamma(\sigma)=\pi_H(w)\land\bigwedge_{\text{active }s} b_s(q_s)>0 .
\]

Strengthening strengthens the anchor and refines the partition. Every child of an active parent must be active with a stronger label. Children of blank parents may be active or blank. Monotonicity in the label and (4) show that \(\gamma\) decreases under strengthening. For \(0<h'\le\gamma(\sigma)\), strengthen \(w\) in \(D\) below \(w\land h'\). The new anchor projection is nonzero and below \(h'\), so the condition with all old labels retained is legal. Blank states realize a dense subset of \(H\) by their anchors. Thus \(\gamma\) gives the projection dual to a complete embedding of \(H\) into \(\operatorname{RO}(S)\).

For a fixed partition and blank pattern, validity is open in the finite product of the class topologies of the anchor and the active labels. For the anchor use the map \(w\mapsto\pi_H(w)\), which satisfies (1) on its entire support by openness of compatibility with each positive \(H\)-test. For each active label use \(q\mapsto b_s(q)\), which satisfies (1) on its entire support by the fixed-point lemma. Apply the finite-row lemma to these maps with \(h'=h=\gamma(\sigma)\). It gives a product of class neighborhoods of the legal tuple consisting entirely of legal tuples.

Let \(m(\sigma)\) be the least common level giving such an entirely legal product neighborhood, with no requirement about a fixed common \(H\)-value in the definition of the least level. It is constant throughout its product neighborhood, since the equivalence classes agree at that level and at all coarser levels. At level \(n\) of \(S\) require the same partition, blanks, \(m\), and componentwise \(E_{m+n}\)-equivalence. These relations have countably many classes. Directed bounds within a class are taken componentwise in the same classes and remain legal. For fusion of a sequence converging at successive levels, pad each component sequence by \(m\) initial copies of its limit and use the original fusion axiom at level \(m+n\) for a tail beginning at \(n\). The resulting tuple is in the desired class and strengthens that tail.

For local lifting, suppose a member of a target class extends a source condition. The target partition refines the source partition, and no target blank lies below an active parent. Apply local lifting in \(D\) to the two anchors and to each active child with an active parent, requesting the target class at its prescribed component level. For a sufficiently close source tuple, choose these stronger child labels and anchor independently in their target classes. For an active child of a blank parent retain the original target label. The target product neighborhood makes the resulting tuple legal, with the required value of \(m\). Taking a maximum over the finitely many comparisons gives a single source equivalence level. This verifies classical sweetness, including the lifting form that only assumes the target class contains some extension of the source.

On the dense set of product conditions \(([t],\sigma)\) for which \([t]\) lies in a single cell \(s\), map to

\[
 i([t],\sigma)=(\gamma(\sigma)\times[t])\land q_s\quad\text{in }R ,
\]

with a blank read as \(1_R\). This is positive, monotone, and its projection to \(F\) is **exactly** \(\gamma(\sigma)\times[t]\), since \(\gamma(\sigma)\le a_s(q_s)\) on an active cell. For a positive \(r\le i([t],\sigma)\), choose \(d\in D\) below \(r\) and a rectangle \(v\times[t_0]\le\pi_F(d)\) inside \(\gamma(\sigma)\times[t]\). The hereditary certificate lemma gives \(t'\supseteq t_0\) and \(0<v'\le v\land b_{t'}(d)\). Subdivide the old cell at \([t']\), put \(d\) there, and retain the old label or blank on each remaining subcell. Strengthen the anchor below \(w\land v'\). Every old \(b\)-support contains \(v'\) and increases on subcells, so this is a legal product refinement. Its image lies below \(d\le r\). The images are dense in \(R\), by starting with all cells blank and choosing an anchor meeting the \(H\)-projection of a target. Strong lifting therefore gives the complete embedding, and its exact projection formula identifies both marked factors.

## Scope of the result

The relative extraction \(R\to\mathbb C\times S\) fixes the specified \(H\times\mathbb C\) even for a Hechler or Universal Meager factor \(H\). The much stronger conclusion that \(S/G_H\) is \(\sigma\)-centered was proved here only on the nondominating component, where \(H\) has countable density. For the general \(H\), finite collections of the fixed quotients \(S_i/G_H\) have ccc product by ordinary finite sweet amalgamation over \(H\). This alone does not give the Knaster property of any individual mixed quotient.
