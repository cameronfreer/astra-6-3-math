# Audit of the first bad game argument

**Conclusion.** The diagonal step and the passage from a definable class response to a contradiction work. A useful definition of a bad game is the existence of a **constructible strategy together with an ordinal rank on its response tree**. That definition avoids any requirement that the entire constructible universe satisfy determinacy or even decide all questions of well-foundedness correctly. It suffices that for each standard game there is some common transitive constructible set universe for the two signs, with the needed finite-rank determinacy and ranks of well-founded trees. The cut can vary with the game.

Use the notation and the two replay operations of Section 2 of [the main note](output/pdf/meadows-games/tightness.tex). Fix a standard \(k\) and a model \(W\) of KP with full Set Induction, Power Set and ordinal-form Choice, with additional true sentences \(U\) of the prescribed bounded complexity. All internal arithmetic below uses \(\omega^W\).

## 1. The game family before diagonalization

Use the fixed formula \(G(i)\) for “\(i\) codes a true sentence of the bounded fragment.” Use the prenex convention of the main note, or increase the bound by one to allow Boolean combinations. There is no assumption that \(G\) defines a set in \(W\). Each finite prefix exists by induction on its length, adjoining its last bit using ordinary classical logic. In fact the argument needs only standard lengths for the contradiction.

Let \(q\) be a tuple of numerical codes for two sentences and a formula intended as an enumeration. Given \(q,n,j\) and a binary string \(b\) of length \(n\), the test \(D(q,n,j,b,E)\) requires the following of the structure with membership diagram \(E\) on the natural numbers.

* It satisfies the fixed finite background, including the finite part of KP with \(\Pi_1\)-Foundation, and the first \(n\) Set Induction instances.
* It satisfies the sentence coded for side \(j\). Its internal naturals have the specified even labels, and the formula coded in \(q\) defines a class bijection that assigns each internal numeral to the corresponding external label, as in the main note.
* Its own predicate \(G\) agrees with the given string \(b\) on the first \(n\) positions.

The last test can equally well use the signs of the first \(n\) sentences in a recursive list. In the predicate version it checks \(G\) at the label \(2i+2\) against \(b(i)\), for \(i<n\).

The payoff for II is \(D(q,n,j,b,E)\) and the replay equation for \(x,E\). For fixed standard \(q,n,j\) this is arithmetic and has finite Borel rank. The test can be evaluated uniformly in its variable codes by satisfaction for a set structure. For a strategy \(r\) for I, the condition that some response wins against \(r\) is also uniformly analytic. Write the following tree for it.
\[
 T(q,n,j,b,r)\text{ has a branch}\quad\Longleftrightarrow\quad
 \exists E\bigl[D(q,n,j,b,E)\land
     \forall t\ r(p(E{\upharpoonright}t))=\chi(E)(p(E{\upharpoonright}t))\bigr].
\]
Here \(p\) is the recursive numbering of I's input strings. In particular a diagram with \(\chi(E)=r\) suffices. The tree is on natural numbers and is recursive in \(r\) and the other finite inputs.

One uniform implementation guesses \(E\) and a truth table **restricted to the finite subformula closure of the formulas in the test**, over all number assignments. Check the compositional clauses arithmetically. For the remaining fixed arithmetic condition, Skolemize its existential number quantifiers by functions of earlier universal variables, and take finite approximations with no witnessed violation. A violation has a finite witness using only finitely many oracle values. Equivalently run a dovetailed search for a violation for the length of each node, postponing queries to unavailable values. This gives a prefix-closed recursive tree. For variable \(n,q\), the finite syntactic list is computed from the inputs. The list does not demand a full truth predicate for the diagram.

## 2. The diagonal step is well founded syntactically

For clarity one may use the smaller tree
\[
        T^*(q,n,j,b,r)
        \quad\text{for}\quad
        \exists E\,[D(q,n,j,b,E)\land\chi(E)=r].
\]
Every winning I-strategy rules out a branch of this tree. Barring a rank for it is sufficient, so the argument can dispense with strategies in the definition of badness.

Define \(\operatorname{Bad}(q,n,j)\) in an arbitrary model by requiring the prefix \(b\) of its own \(G\) at length \(n\), and requiring a constructible real \(r\) together with a constructible ordinal ranking of \(T^*(q,n,j,b,r)\). A ranking is a function from the nodes into the ordinals strictly decreasing under proper extension. The formula says directly that such a function exists. It does not use a global truth predicate for constructible sets.

Order pairs by \(2n+j\). Let \(B_j(q)\) say that the first bad pair exists and has sign \(j\), and let \(R(q,r)\) say that \(r\) is the constructibly least real with the indicated rank certificate at the first bad pair. One can instead minimize the constructible code of the pair consisting of the real and its certificate. Existence of a least witness to a nonempty definable subclass of \(L\) follows by choosing the least stage containing a witness and minimizing its ordinal code, using full Set Induction. No Separation for that subclass is used.

These are fixed formulas with a free numerical parameter \(q\). The tests on variable formula codes can be expressed by the uniform recursive tree above. In particular their complexity does not depend on the complexity of a formula whose code is supplied as data.

Choose \(d\) above the complexity needed for the finite background, the formulas \(G(i)\), \(B_j(q)\), the assertion that \(R(q,\cdot)\) selects a unique real, and
\[
                 \exists r\,[R(q,r)\land i\in r],
\]
including all their numeral instances. Increase it as needed for the fixed diagram reconstruction formulas. Let \(H_d\) be the parameter-free surjection obtained by the rank-diagram argument at this bound. Now form three templates with code parameter \(q\). The two sign templates are \(B_j(q)\), and the third is the canonical labelling built from \(H_d\) and \(R(q,\cdot)\), with label zero carrying the odd numbers and the doubled bits of the chosen real. All occurrences of \(H_d\) in the third template are outside the preservation list.

For an explicit simultaneous fixed point, define a primitive recursive operation \(\operatorname{diag}(z)\) on codes of triples of one-parameter formulas. It substitutes the numeral for \(z\) in each template of the triple coded by \(z\), and returns the triple of resulting codes. First replace the parameter \(q\) in the templates by \(\operatorname{diag}(z)\), using a fixed formula for that operation. Let \(z_0\) code these three new templates. Substitute the numeral for \(z_0\) in them to obtain \(\ell_0,\ell_1,e\). Then \(q_0=\operatorname{diag}(z_0)\) is literally the triple of their codes. In any model of the arithmetic background, \(\ell_j\) is equivalent to \(B_j(\overline{q_0})\) and \(e\) is the required labelling using \(R(\overline{q_0},\cdot)\).

The model transfer need only preserve \(B_j(\overline{q_0})\) and the listed \(R\) tests. In particular it need not preserve \(e\), the assertion that \(e\) enumerates the original universe, or the computation of a truth predicate for that universe. If the pure membership language has no numeral symbols, a numeral of arbitrary length can be supplied by one existential tuple for its entire successor sequence and one universal block verifying all successive equalities. The length of the tuple affects no bound on the number of alternating blocks.

## 3. Why a class response rules out the first bad game

Suppose a standard \(n\) is bad on one side in \(W\). The first bad pair \((n_0,j_0)\) is then standard, since it lies in an initial segment bounded by a standard integer. Let \(b_0\) be the corresponding prefix, \(r\) the selected real, and \(h\) a rank certificate in \(W\).

Apply the rank-minimizing enumeration construction at the fixed bound \(d\) **as a class in \(W\)**. Its output \(M\) agrees with \(W\) on the listed formulas with all internal numeral parameters. This is the class version of [Glazer–Meadows, Section 4, Lemmas 39–45](https://arxiv.org/pdf/2610.41862#page=33). Four details matter in a weak model.

1. The syntactic construction uses finite histories, each definable and unique by full induction. It needs no set of all decisions. At a positive witness step minimize one coordinate of the finite rank tuple at a time by ordinal induction, retaining realizability. No choice of realizing tuples as a sequence is required.
2. Each standard block bound admits partial truth in the original universe. For the quotient interpreted as a class on the constant labels, the truth comparison for a bounded number of prenex blocks can be proved by induction on those blocks. Number assignments to arbitrary finite blocks are coded by finite sequences of indices. Quantifier-free evaluation for an internally finite string can be represented by a finite truth table, using the defining formulas of the diagram at the atomic entries. This is why the version with a fixed bound on *all* quantifier blocks and a quantifier-free matrix is convenient here. It needs no uniform truth predicate for arbitrary formulas of the class model.
3. The membership relation is ranked by the assigned ordinals, as a class. Every definable nonempty subclass of the quotient has a member of least assigned rank, by full Set Induction in \(W\). This gives each standard Set Induction instance in \(M\). The internally indexed numeral constants are correct and exhaustive. For exhaustiveness, an internal natural number different from all the represented numerals would have a least-rank such counterexample, whose predecessor would be a counterexample of smaller rank. Thus \(\omega^M\) is canonically identified with \(\omega^W\). The truth and reconstruction arguments apply at every \(i\in\omega^W\), not merely to external standard numerals.
4. The replay of the finite histories within \(M\) can be checked at every internally finite stage by full induction in \(W\). Each finite tuple of representatives needed in \(M\) has a code there, by induction appending one element at a time, using the interpreted Pairing and Union axioms. With ordinal Choice the recovery of arbitrary representatives from ordinal labels uses the rooted-relation argument in the main note. No class diagram is collected as a set.

Consequently \(M\) has label \(j_0\) and its uniquely selected real has precisely the bits of \(r\). The latter follows from the preserved sentences for individual bits. The model agrees on \(b_0\) and satisfies the first \(n_0\) induction instances. Its own \(H_d\) enumerates it, so \(e\) gives a canonical labelled membership diagram \(E\) on the common natural numbers. The diagram is a definable class of \(W\). In particular \(D(q_0,n_0,j_0,b_0,E)\) and \(\chi(E)=r\) hold under the fixed arithmetic tests in \(W\).

We now have a **definable class branch** through \(T^*(q_0,n_0,j_0,b_0,r)\). Indeed all formulas in this particular test are standard and there are only a standard finite number of them. Their truth tables on arbitrary number assignments are definable classes by ordinary substitution of the formula for \(E\). For each of the remaining existential number quantifiers use the least witness making the corresponding tail true, with zero as default off the relevant domain. These are definable class functions. Full induction in \(W\) gives every finite prefix of the interleaving of the bits and those functions as a set. The resulting class of prefixes is linearly ordered by extension, has a node of every length, and passes all the tree tests.

The values of \(h\) on these prefixes would comprise a nonempty definable class of ordinals with no least member. Full Set Induction precludes this. This is the only branch argument needed. Merely asserting that \(L\) has no set branch would not justify the contradiction in a model lacking Separation.

## 4. The sufficient local determinacy hypothesis

For every standard \(n\), take a common internal \(L_\alpha\) with correct natural numbers, the relevant finite prefix \(b\), ordinal rankings for well-founded recursive-in-a-real trees, and determinacy for the two arithmetic games of this stage. If I had a winning strategy \(r\) in this \(L_\alpha\), the corresponding tree \(T^*\) would have no branch there, since a branch supplies an \(E\) defeating \(r\). The tree is therefore well-founded there, by choosing least successive natural-number extensions from any counterexample to well-foundedness. A rank in \(L_\alpha\) is also a rank in \(W\), since the tree computation and the rank verification are absolute. This would give a standard bad pair. Hence II wins both games inside the same cut. The replay and ultraproduct proof of the main note now applies.

A [separate proof of the cut argument](meadows-constructible-cuts.md) establishes the required local hypothesis whenever \(L\) has arbitrarily many standard finite levels of infinite initial ordinals. In particular Power Set and any one fixed finite Kinna–Wagner principle suffice. The argument uses [Martin, Theorem 2.3.7(a)](https://www.math.ucla.edu/~dam/D.A._Martin_Determinacy_of_Infinitely_Long_Games.pdf#page=97) inside a suitable regular successor cut of \(L\). The verification is logically separate from the diagonal and class-branch steps above.

## 5. A precise weakening of the choice requirement

For each fixed standard \(s\), the representative-recovery step works with the finite Kinna–Wagner principle \(\mathrm{KWP}_s\). Start with \(B_0(i,y)\) saying that the diagram regards \(c_i\) as an ordinal and its reconstructed rank is \(y\). Recursively define the fixed formulas
\[
 B_{t+1}(i,y)\iff
  \forall j\in\omega\,[D(j,i)\to\exists z\in y\,B_t(j,z)]
  \ \land\ \forall z\in y\,\exists j\in\omega\,[D(j,i)\land B_t(j,z)],
\]
where here \(D\) denotes the reconstructed membership diagram on constants. By external induction, this recovers the representative precisely when it is a \(t+1\)-fold set of ordinals. The case \(t=0\) is the ordinal recovery. For any \(x\), inject the transitive closure of \(\{x\}\) into \(s\)-fold sets of ordinals, and use the range, pulled-back membership relation and marked point. Their depths are at most \(s+1,s+3,s\), respectively, by the Kuratowski coding of pairs. Recovering their three labels and taking the root of the unique collapse yields a surjection. This is a finite expansion of formulas for each fixed \(s\).

The [local cut verification](meadows-constructible-cuts.md) supplies the other required step under Power Set and the same fixed \(\mathrm{KWP}_s\). Together these arguments cover that weakening of ordinal Choice. A literal assumption that every set admits some well-order is different in this setting from the ordinal-injection form of Choice.

## 6. Ordinal Choice and MOST

Under the stated ordinal-injection meaning of Choice, \(\mathrm{KPC}+\mathrm{Power\ Set}\) with full Set Induction is equivalent to \(\mathrm{MOST}+\mathrm{Ind}\). Indeed, for any set \(A\), choose an ordinal \(\beta\) into which \(\mathcal P(A)\) injects. There cannot be an injection \(\beta\hookrightarrow A\), by Cantor's argument with bounded Separation. For any set well-order \(R\) on \(A\), use recursion along \(\beta\) to pick the \(R\)-least previously unpicked element of \(A\), with default \(A\) itself when there are no elements left. This is bounded recursion, available in KP. The default must occur, since otherwise we have an injection \(\beta\hookrightarrow A\). The map up to the first default is an order-isomorphism from an ordinal onto \((A,R)\).

Now [Mathias, Theorem 3.18(ii),(vi)](https://www.sciencedirect.com/science/article/pii/S0168007200000312) gives \(\Sigma_1\)-Separation, since the base includes KP and MAC. Conversely MOST gives collapse of well-orders and hence ordinal well-orderability. This distinction matters when comparing to theories phrased using the mere existence of set well-orders.

The same Hartogs argument extends to \(\mathrm{KWP}_s\) with Power Set. For any set \(A\), inject \(\mathcal P^{s+1}(A)\) into \(\mathcal P^s(\beta)\). An injection \(\beta\hookrightarrow A\) would contradict Cantor by applying direct image \(s\) times. Thus every set well-order collapses to an ordinal here as well.

In particular the minimization of a certificate real using the canonical constructible order on a fixed level is legitimate for this base. For the weaker \(\mathrm{KWP}_s\) hypotheses the following formulation avoids any need to collapse arbitrary well-orders. Choose the least constructible level containing a candidate, then choose the least ordinal code of a finite definition tree on that level whose evaluated value is a candidate. Finite sequences of ordinal labels from a fixed level admit a canonical ordinal coding, for instance by coding finite sequences in the ordinal sum of the finite powers of a sufficiently large ordinal. The decoding is single-valued. Full Set Induction suffices for each of the two minimizations, regardless of whether the rank certificate belongs to \(L\).
