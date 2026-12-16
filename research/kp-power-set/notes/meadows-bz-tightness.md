# Bounded Zermelo with KP and constructibility is not tight

**Answer.** Put
\[
 T=BZ+\mathrm{KP}+V=L+
 \text{“there is no countable transitive model of }Z+\mathrm{KP}\text{”}.
\]
Then **\(T\) is not tight**. In fact it has incompatible, parameter-free bi-interpretable extensions. These can be chosen recursively axiomatizable.

Here \(BZ\) has Power Set and bounded Separation. The \(Z\) inside the last sentence has full Separation. KP includes Infinity and full Set Induction with parameters, as in [Glazer–Meadows, *Loose Inductive Set Theories*, §2](https://arxiv.org/pdf/2610.41862#page=5). Tightness requires any two bi-interpretable same-language extensions to have the same deductive closure.

We use **one fixed pair of interpretation formulas** for increasingly large finite fragments of Set Induction. At each finite stage, two determined games supply models with incompatible labels. Feeding both games the same real coding their two strategies lets each model define the diagram of the other. The strategies can vary with the fragment because the formulas recovering them never change.

## 1. An ambient model for the games

Work in ZFC in the metatheory. Take a transitive set model of \(Z+\mathrm{KP}\) of least ordinal height \(\delta\). Such models exist. For instance, \(H_{\beth_\omega}\) satisfies \(Z+\mathrm{KP}\). The strong limit property gives Power Set, and hereditary size gives full Separation. For bounded Collection, fix an infinite \(\lambda<\beth_\omega\) bounding the hereditary sizes of the domain and parameters. Each required witness can be chosen of hereditary size at most \(\lambda\) by collapsing an elementary substructure of \(H_{\beth_\omega}\) of size \(\lambda\) containing the domain, parameters and their transitive closures pointwise. Bounded absoluteness preserves the witness property. At most \(\lambda\) such witnesses can be collected in the metatheory to give a member of \(H_{\beth_\omega}\).

By [Mathias, *The Strength of Mac Lane Set Theory*](https://www.sciencedirect.com/science/article/pii/S0168007200000312), [Theorem 5.27, preprint p. 41](https://citeseerx.ist.psu.edu/document?doi=9fe215c966039150c913da056cb99e677ee178a7&repid=rep1&type=pdf#page=41), for each standard \(n\ge 2\), the theory \(KZ_n\) verifies \(KZ_n\) in its constructible universe. Here \(KZ_n\) is KP with \(\Pi_1\)-Foundation, Infinity, Power Set and \(\Sigma_n\)-Separation. Apply this separately for all \(n\) to our least-height model. Its constructible universe is externally transitive and therefore satisfies full Set Induction. We get
\[
 W=L_\delta\models Z+\mathrm{KP}+V=L.
\]
By minimality of \(\delta\), no transitive model of \(Z+\mathrm{KP}\) belongs to \(W\). Here satisfaction is absolute for standard formulas. Consequently \(W\models T\) as well.

We need the following features of \(W\).

* It has full Separation and Choice. Bounded Collection gives \(\Sigma_1\)-Collection by packing witnesses, hence \(\Sigma_1\)-Replacement. Mostowski collapse for set relations is available. Partial collapse functions on predecessor-closed subdomains agree on overlaps. Separation forms the set of points not covered by any such function. At a minimal uncovered point, bounded Collection gathers attempts covering all its predecessors. Uniting valid attempts and adjoining that point contradicts minimality. A final collection gives a global collapse. See also [Mathias, Theorem 3.18(iii),(vi), preprint p. 23](https://citeseerx.ist.psu.edu/document?doi=9fe215c966039150c913da056cb99e677ee178a7&repid=rep1&type=pdf#page=23).
* Every game on integers with an arithmetical payoff is determined **in \(W\)**, by [D. A. Martin, *Determinacy of Infinitely Long Games*, Theorem 2.3.7(a) and Corollary 2.3.9, p. 96](https://www.math.ucla.edu/~dam/D.A._Martin_Determinacy_of_Infinitely_Long_Games.pdf#page=97). The stated background for the corollary is Zermelo with Choice and \(\Sigma_1\)-Replacement. Each game below has some fixed finite Borel rank. This is why we work with finite fragments before taking an ultraproduct.

Fix a finite theory \(A\) consisting of a finite axiomatization of KP with \(\Pi_1\)-Foundation and Infinity, together with Power Set, \(V=L\), the no-ctm sentence in \(T\), and the assertion that each set well-order has an ordinal order type. For finite axiomatizability see [Mathias, proof of Metacorollary 5.25, preprint p. 40](https://citeseerx.ist.psu.edu/document?doi=9fe215c966039150c913da056cb99e677ee178a7&repid=rep1&type=pdf#page=40). In particular \(W\models A\). Every transitive set model of \(A\) is some \(L_\alpha\), by absoluteness of the KP construction of \(L\), and satisfies full Set Induction by external well-foundedness. Every such model therefore satisfies \(T\).

## 2. A fixed definition that can name any prescribed real

We first arrange two incompatible labels \(j=0,1\) and a single formula selecting a real. For each \(j\) and every real \(r\in W\), we want a countable transitive model in \(W\) having label \(j\) in which that formula defines \(r\). Countability throughout this section is computed in \(W\).

Let \(\kappa=\omega_1^W\). It exists by Power Set, Separation and collapse applied to the well-orders on subsets of \(\omega\). In detail, form the set of such well-orders, then use bounded Collection on the order-isomorphism witnesses to bound their ordinal types. Separation gives the initial segment of countable ordinals. No countable subset of \(\kappa\) is cofinal. Indeed Choice supplies simultaneous injections into \(\omega\) for any countable family of countable ordinals, with all candidate maps bounded by \(\mathcal P(\kappa\times\omega)\).

The set
\[
 D=\{\alpha<\kappa:L_\alpha\models A\}
\]
is unbounded in \(\kappa\). Moreover each real of \(W\) lies in some countable \(L_\alpha\) with \(\alpha\in D\). To see both facts, fix \(\gamma<\kappa\) and a real \(r\in W\). Take in \(W\) the Skolem hull of the elements of \(\gamma+1\), all natural numbers, and \(r\), for a **fixed finite** list of formulas containing \(A\) and closed under subformulas. Use negation, conjunction and existential quantification as logical primitives. For each existential formula take the \(<_L\)-least witness when one exists, with the empty set as default.

The hull may initially be a definable class. The following argument places a presentation of it in \(W\). Enumerate the generators by natural numbers and enumerate finite Skolem terms in these constants. Term evaluation is first-order definable by finite evaluation tables, since only finitely many fixed formulas occur. By full Separation in \(W\) we get the relations of equality and membership between term values as subsets of \(\omega^2\). Passing to least representatives gives a countable set structure. The usual induction on subformulas shows that the hull agrees with \(W\) on the chosen list. In particular the structure is extensional, and it is externally well-founded since term values lie in the transitive \(W\). Apply Mostowski collapse in \(W\). The resulting countable transitive model of \(A\) is \(L_\alpha\) for some \(\alpha<\kappa\). The collapse fixes each ordinal up to and including \(\gamma\), and fixes \(r\) because all natural numbers were included. Hence \(\alpha>\gamma\) and \(r\in L_\alpha\).

The next step adapts the earlier-level counting argument of [Hamkins, Linetsky and Reitz, *Pointwise Definable Models of Set Theory*, proof of Theorem 8, p. 7](https://arxiv.org/pdf/1105.4597#page=7). Enumerate \(D\) in increasing order as \((d_\nu:\nu<\kappa)\). Its order type is \(\kappa\) by unboundedness and the preceding countability argument. Fix the standard coherent constructible order \(<_L\) giving priority to earlier stages of first appearance. For \(r\in W\) a real, put
\[
 \xi=\operatorname{otp}(\{z:z<_L r\},<_L).
\]
The predecessor set is countable because it is contained in a countable \(L_\alpha\) containing \(r\). Also \(r\in L_{\xi+1}\). Indeed, if \(r\) first appears in \(L_{\eta+1}\), every ordinal \(\zeta<\eta\) precedes it, so \(\eta\le\xi\).

For each \(j\in\{0,1\}\), take
\[
       \rho=2\cdot\xi+j,\qquad U=L_{d_{\rho+1}}.
\]
These are ordinal operations with the factor 2 on the left. The values are countable in \(W\). The model \(U\) sees a largest earlier ordinal \(a\) satisfying \(L_a\models A\), namely \(d_\rho\). It computes the order type of
\[
       \{\nu<a:L_\nu\models A\}
\]
as \(\rho\). This set exists in \(U\) by KP's \(\Delta_1\)-Separation, since \(A\) is fixed finite and the constructible hierarchy is \(\Delta_1\) in KP. The computation is absolute by transitivity. Division of \(\rho\) by 2 with remainder recovers \(\xi,j\). Finally \(d_{\rho+1}>\rho\ge\xi\), so \(U\) contains \(r\) and computes its \(<_L\)-index correctly. Indeed, the predecessor set and its ordering are absolute between the two transitive models. They are sets of \(U\) by restricting the coherent constructible order to \(L_{\xi+1}\) and applying \(\Delta_1\)-Separation. The order type exists there by the last axiom of \(A\).

This procedure defines parameter-free formulas \(\lambda_j\) for the two labels and \(R(x)\) for the decoded real. Require all outputs to exist uniquely and \(x\subseteq\omega\). Take \(\lambda_j\) to require that the procedure succeeds with remainder \(j\) and does not succeed with remainder \(1-j\). The test \(L_\nu\models A\) mentions only the already fixed finite theory \(A\), so these definitions are noncircular. Thus the two sentences are incompatible, and in the model \(U\) just constructed the label is \(j\) and the decoded real is \(r\).

## 3. A uniform enumeration preserving the label and the real

We need the enumeration idea of [Glazer–Meadows, *Loose Inductive Set Theories*, Lemma 25, pp. 17–18](https://arxiv.org/pdf/2610.41862#page=17), with two additional requirements. The same enumeration formula must work for both labels and must preserve the prescribed decoded real. Here is the finite-hull argument in this setting.

Choose once and for all a finite subformula-closed list \(F\) containing \(A\), the label sentences, \(R(x)\), \(\exists x\,R(x)\), the statement that \(R\) selects a unique real, and the formula for \(<_L\). Include formulas for the empty set and successor. As above, associate a least-witness function with each existential formula. In the set model \(U\) of Section 2, take the hull generated by all natural numbers under these finitely many functions. It has a countable set presentation in \(W\). It agrees with \(U\) on \(F\), so its transitive collapse \(P\) satisfies \(A\) and \(\lambda_j\). The decoded real belongs to the hull by the witness requirement and is fixed in the collapse. Thus \(P\models R(r)\).

The hull computes every chosen Skolem function on its tuples just as \(U\) does. The chosen witness is in the hull, and agreement on its defining matrix and on \(<_L\) rules out a smaller witness there. The default applies in both structures when there is no witness. Consequently \(P\) computes the values of the same finite terms as the collapsed values of the terms in \(U\).

Fix a recursive enumeration of these terms with constants for the numerals. In \(P\) use a parameter-free formula \(e(n,a)\) to assign the following labels.
\[
\begin{aligned}
  0 &\longmapsto b_r=\{2t+1:t\in\omega\}\cup\{2t:t\in r\},\\
  2n+2 &\longmapsto n,\\
  2n+1 &\longmapsto \text{the }n\text{-th remaining value in order of first term occurrence}.
\end{aligned}
\]
The first clause uses the unique \(r\) specified by \(R\). The infinite set \(b_r\) exists by elementary arithmetic and bounded Separation, and is distinct from every natural number. The third clause excludes that set and all natural numbers, starts at index zero, and discards repetitions. There are infinitely many remaining values, for instance the ordinals \(\omega+n\) with \(n>0\). The first-occurrence test uses only a finite evaluation table through the term index in question. Its correctness here follows from transitivity and standard \(\omega\). Thus \(e\) defines a class bijection \(\omega\to P\). No infinite enumeration graph in \(P\) is needed.

Using this bijection, let \(E\in 2^\omega\) code membership in \(P\) on domain \(\omega\), under a fixed recursive pairing function. This real belongs to \(W\) by Separation applied to satisfaction in the set structure \(P\). Write \(\mathcal M_E=(\omega,E)\), interpreting \(E\) as a binary relation. We identify reals with their characteristic functions. The domain element representing the internal numeral \(n\) is \(2n+2\), and
\[
          \mathcal M_E\models e(2n+2,n),\qquad
          \chi(E)(t):= E(4t+2,0)=r(t).
          \tag{1}
\]
Both arguments of \(e\) here denote external domain labels. The second equation holds since \(4t+2\) represents the internal numeral \(2t\) and \(0\) represents \(b_r\).

We have shown that **for every \(r\in W\cap 2^\omega\) and both \(j\)**, some \(E\in W\) presents a model of \(A+T+\lambda_j\) with standard \(\omega\), with the prescribed labelling and with \(\chi(E)=r\).

## 4. Two finite-rank games

Let \(A_k\) consist of \(A\) and the first \(k\) instances of full Set Induction under a fixed effective enumeration. For a relation \(E\) on \(\omega\), let \(C_{k,j}(E)\) say all of the following.

1. \(\mathcal M_E\models A_k+\lambda_j\), and \(R\) defines a unique real there.
2. The internal natural numbers of \(\mathcal M_E\) are exactly the labels \(2n+2\), with \(2\) representing zero and \(2n+4\) the successor of \(2n+2\).
3. The formula \(e\) defines a bijection from the internal \(\omega\) onto the universe and \(\mathcal M_E\models e(2n+2,n)\) for every external \(n\).

For fixed \(k,j\) all of this is arithmetical in \(E\). Satisfaction of any one fixed formula over a structure on \(\omega\) uses number quantifiers. The second and third clauses impose their respective label requirements by additional number quantifiers. We read \(\chi(E)(t)=E(4t+2,0)\) on every input, independent of \(k,j\).

Consider the binary game \(G_{k,j}\), with I playing \(x\in 2^\omega\) and II playing \(E\in 2^\omega\), alternating one bit at a time with I first. Identify any real with a strategy for I by a fixed recursive numbering of positions at which I moves. Use a separate such numbering for II. Player II wins if \(C_{k,j}(E)\) holds and
\[
              x=\operatorname{Play}_{\rm I}(\chi(E),E).
              \tag{2}
\]
The right side is the stream of I's moves when following that strategy against the prescribed stream \(E\). Equivalently each bit \(x(n)\) equals the strategy bit at the preceding finite position. This is an arithmetical payoff. The game is determined in \(W\). The restriction to each finite \(k\) is important here. A test for all Set Induction instances at once need not have any fixed finite Borel rank.

No I-strategy \(\sigma\in W\) wins there. By Section 3, choose \(E\in W\) satisfying \(C_{k,j}\) and \(\chi(E)=\sigma\). If II simply plays \(E\), the actual moves of I satisfy (2), giving II the win. It follows that II has a winning strategy \(\tau_{k,j}\in W\).

For fixed \(k\), interleave the two strategy codes in a single real
\[
     x_k=\tau_{k,0}\oplus\tau_{k,1}.
\]
Let I play this same stream in both games and let II use the respective winning strategies. Denote II's outputs by \(E_{k,0},E_{k,1}\). The plays are in \(W\), and the arithmetical payoff tests are absolute. Hence
\[
 \begin{aligned}
 C_{k,j}(E_{k,j})&\ \text{holds},\\
 x_k&=\operatorname{Play}_{\rm I}(\chi(E_{k,j}),E_{k,j}),\\
 E_{k,j}&=\operatorname{Play}_{\rm II}((x_k)_j,x_k),
 \end{aligned}
\]
where \((x)_j(n)=x(2n+j)\).

It follows that there are two **fixed total computable operations** \(B_0,B_1\) on binary streams with
\[
       B_j(E_{k,j})=E_{k,1-j}\qquad\text{for all }k.
       \tag{3}
\]
On input \(E\), replay I using the strategy \(\chi(E)\) against \(E\), obtaining \(x\). Then replay II using \((x)_{1-j}\) against \(x\). Every output bit requires only finite simulations. In particular \(B_j\) takes no input identifying the fragment \(k\) or either winning strategy.

## 5. Uniform bi-interpretation and the full scheme

Write \(M_{k,j}=\mathcal M_{E_{k,j}}\). In \(M_{k,j}\) the formula
\[
   Q(a,b)\ \longleftrightarrow\
   \exists u,v\,\big(e(a,u)\land e(b,v)\land u\in v\big)
\]
on its internal natural numbers recovers the membership diagram \(E_{k,j}\). Indeed, on the internal numerals for \(n,m\), the two values of \(e\) are the elements with external labels \(n,m\).

Define a parameter-free interpretation \(I_j\) on the internal \(\omega\), with actual equality and membership given by \(B_j(Q)\). More explicitly the membership formula says that the finite computation of the corresponding bit of \(B_j\) with oracle predicate \(Q\) returns 1. This is a fixed formula of set theory. The oracle queries use \(Q\) directly in the computation check, so no set coding the diagram is required. The arithmetic of \(M_{k,j}\) is standard, and (3) shows that identifying each internal numeral with its external number gives an isomorphism
\[
         I_j(M_{k,j})\cong M_{k,1-j}.
\]

Under this identification the natural numbers of the interpreted middle model have external labels \(2n+2\). Thus the domain of \(I_{1-j}(I_j(M_{k,j}))\) in the original model consists of the internal numerals for \(2n+2\). The element corresponding to the original external label \(n\) is the internal numeral for \(2n+2\), since two applications of (3) restore the original diagram. In either direction the round-trip isomorphism is defined in the starting model by
\[
           F(a,z)\ \longleftrightarrow\
           \exists n\in\omega\,\big(e(n,a)\land z=2n+2\big).
\]
All arithmetic in this display is internal.

Now take ultraproducts \(M_j=\prod_k M_{k,j}/\mathcal U\) using the same nonprincipal ultrafilter on \(\omega\). By Łoś's theorem \(M_j\models T+\lambda_j\), since every fixed instance of Set Induction holds at all sufficiently large stages. Interpretations commute with these ultraproducts, so \(I_j(M_j)\cong M_{1-j}\). The assertion that \(F\) is an isomorphism to the double interpretation is a single first-order sentence on each side and therefore transfers as well. This proves that the complete theories of \(M_0,M_1\) are bi-interpretable. They are incompatible by their labels.

For recursively axiomatizable examples, start on side \(j\) with \(T+\lambda_j\), the sentence asserting nonemptiness of the domain of \(I_j\), and the sentence asserting the round-trip isomorphism via \(F\). At each succeeding stage, retain the previous axioms and add the \(I_j\)-translations of all axioms on the opposite side from the previous stage. The two unions are computably enumerable. Each \(M_j\) satisfies the corresponding union by induction on the stages. By construction these consistent extensions interpret one another and prove the round-trip isomorphisms. This witnesses the failure of tightness of \(T\).

Full Separation is used in the auxiliary universe \(W\). The interpreted models only need the bounded Separation of \(T\). The ultraproduct step makes no claim that the final pair is \(\omega\)-standard.
