# A recursive order for the Π¹₁ ordinal of Π¹₂-CA₀

**Result of this construction.** Let T be full Π¹₂-CA₀, with set parameters and the ordinary set induction axiom on the natural numbers. In the classical metatheory, the recursive linear order W defined below has order type |T|, the supremum of the types of the recursive orders T proves well-founded. For each fixed notation a, T proves that the initial segment of W below a is well-founded. The order uses trees of finite records, relative correctness of a finite list of coded models, and Cantor normal forms below ε₀. Its definition does not enumerate proofs of T. The argument is an order-type calculation. Its cofinality proof uses an external rank assignment. I have not derived a Gentzen reduction over a weak base or an isomorphism with Arai's ordinal diagrams. The [self-audit of W](Pi12-CA0-W-self-audit.md) checks both bounds and derives the exact ordinal measured by each finite tower height. This is a research argument without independent review.

## 1. The finite-model input

The [finite-model audit](Pi12-CA0-finite-model-audit.md) proves both tower properties below from comprehension, elementary tree coding and first-order compactness. The published route is retained here for comparison. Lemma and theorem numbers refer to the preprint.

Write B = ACA₀. A real C codes a sequence of reals, its columns, and thus a countable coded ω-model with those columns as its second-order part. Membership of a real in a code means equality to some column. A β₂-model agrees with the ambient model on Σ¹₂ formulas with parameters from its columns. Write x for a sequence of natural numbers and use its graph as the real input.

For n ≥ 1 define Hₙ(x,C₀,…,Cₙ) by the following tests.

* The graph of x belongs to C₀. Every Cᵢ is a coded model of ACA₀.
* For i < j the code Cᵢ belongs to Cⱼ and every column of Cᵢ occurs in Cⱼ.
* For i < n, the model coded by Cₙ satisfies the assertion that Cᵢ is a β₂-model.

These tests are arithmetical in the displayed reals. For the first test on models one can use the characterization of the columns as a nonempty Turing ideal closed under jump. All columns have the ambient natural numbers as their number domain. For the last test take a fixed universal Σ¹₂ formula, as in the cited paper. Evaluate its relativizations by replacing quantification over sets in a coded model by quantification over numerical column indices. Inclusion and equality of columns are arithmetical as well. Thus Hₙ requires a finite list of numerical formulas, effectively obtained from n. In particular no test asks whether Cₙ itself is externally β₂-correct. The stronger explicit inclusion clauses are available for towers of actual β₂-models and retain the premises of the published finite tower lemma.

Two properties of these tests are needed.

1. For each standard n, T proves that every x has an Hₙ-witness. Over B, Π¹₂ comprehension is equivalent to strong Σ¹₂ dependent choice and hence to the existence, over each given real, of a coded β₂-model containing it. Apply this a fixed finite number of times, carrying the join of the preceding codes forward at each step. The resulting models satisfy ACA₀. Their β₂ correctness yields the relative correctness in Hₙ.
2. If T proves that a recursive order R has no infinite descent, some standard n satisfies

   **B proves that Hₙ(x,C₀,…,Cₙ) implies that x does not descend in R.**

   Here and below the variables in such an implication are universally closed. To see the slightly stronger, single-input form of the usual conservation result, apply Aguilera–Suzuki–Yokoyama, Lemma 2.13, to the assertion “for every X there exists Y such that X does not code a descent.” The output Y is unused. The lemma gives a fixed k and a B-proof assuming a tower with genuinely β₂-correct models. Take n=k+1. Inside the coded top model Cₙ the preceding k+1 models meet the lemma's hypotheses. Relativize the fixed B-proof to Cₙ, which satisfies B. This is an external operation on one finite proof and requires no assertion of soundness for all B-proofs. The resulting statement about X and R is arithmetic, so it holds in the ambient model as well. This is the last-model argument in their proof of Theorem 2.14. Merely citing conservativity over a theory asserting tower existence for every input would miss the single-input implication. The same argument applies to an arithmetical test on sequences that include certificates for individual computation steps.

The β₂ equivalences and the finite-model implication are the theory-specific inputs. The authors prove their finite bound using compactness. [Simpson, chapter I, overview of §§VII.6–7](https://sgslogic.net/t20/sosoa/chapter1.pdf) · [Aguilera, Suzuki and Yokoyama, Definitions 2.8–2.9, Lemma 2.13 and Theorem 2.14](https://arxiv.org/html/2411.17415v1#S2)

## 2. The finite objects and their comparison

Use the effective analytic normal form over B to form a synchronous recursive tree Pₙ of pairs (s,v) of finite strings of naturals of equal length, with the following property:

    Pₙ[x] has a path  iff  some C₀,…,Cₙ satisfy Hₙ(x,C₀,…,Cₙ).
    Pₙ[x] = { v : (x restricted to length(v), v) belongs to Pₙ }.

One construction puts the arithmetic matrix in number-prenex form. On the second track code the Cᵢ and numerical Skolem functions for existential number quantifiers. Check the resulting universal numerical requirements by dovetailing. A prefix of length m rejects if within m steps one of the first m tests finishes with a failure using only available oracle entries. Enforce the tests on every prefix. A completed failed computation on total oracles is detected at some finite stage. Conversely, for a fixed true arithmetical instance, arithmetic comprehension supplies numerical Skolem choices by least witnesses to the remaining arithmetical formulas. This proves the equivalence in B for each n. The trees are recursive uniformly in n. [Simpson, chapter I, overview of §V.1](https://sgslogic.net/t20/sosoa/chapter1.pdf)

Put γ₀=1 and γₖ₊₁=ω^γₖ. Use the usual finite Cantor normal forms for ordinals below each γₖ. Fix k≥1. Fix an injective coding c(v) of finite strings with c(empty)=0, c(v)≥length(v), and c(v)<c(v extended by b). For instance c(v extended by b)=2^(c(v)+1)(2b+1). On inputs j, the range and inverse are decidable by factoring out the power of two and recurring on a strictly smaller parent code.

A node of Qₙ,ₖ is a pair of strings (s,l) of the same length m. Entries of s are natural numbers. Each l(j), j<m, is a valid code below γₖ. For each string v with c(v)<m call it active if (s restricted to length(v),v) belongs to Pₙ. Impose the following rule for each active nonempty v, with parent u:

    l(c(v)) < l(c(u)) in the Cantor ordering.

Its parent is active by prefix closure. Membership is a finite decision, and extending s cannot change activity for any slot already tested. Codes that do not name active nodes impose no descent condition. Pair the entries at each position by the usual primitive recursive Cantor pairing of naturals, with its projections and decoding identities provable in B. On these strings use the Kleene–Brouwer ordering, with proper extensions smaller and other comparisons decided by the first differing natural number. Finally let

    W = the ω-sum of KB(Qₙ,ₖ), one block for every (n,k) with n,k ≥ 1.

Use increasing n+k and then increasing n. There are finitely many preceding blocks before each block. This defines the domain and comparison by algorithms over finite data.

## 3. Why the target theory proves each block well-founded

An infinite path through Qₙ,ₖ gives a single input x and ordinal labels on every node of Pₙ[x]. By property 1, T supplies a path y through Pₙ[x]. The labels at c(y restricted to j) for j=0,1,… would strictly descend in γₖ. For each fixed k, B proves WO(γₖ), by finitely many applications of well-order preservation under α ↦ ω^α. Hence T proves that Qₙ,ₖ has no path. In B this implies that its Kleene–Brouwer order is well-founded, including for infinitely branching trees on natural numbers. Given a descending sequence in that order, one obtains a path by arithmetically taking the eventual successive digits.

T therefore proves well-foundedness of each fixed finite sum of blocks. Every fixed initial segment of W is contained in such a sum. Externally this gives ot(W) ≤ |T|. The proof only uses separate instances for standard n,k. [Girard–Hirst theorem on ordinal exponentiation, Theorem 1.1](https://onlinelibrary.wiley.com/doi/full/10.1002/malq.201900059) · [Simpson, chapter I, overview of §V.1](https://sgslogic.net/t20/sosoa/chapter1.pdf)

## 4. Why the blocks are cofinal

Suppose T proves WO(R). First take R primitive recursive on the naturals. Let D(R) be the tree of finite descending strings, including the empty string. By property 2, for some n the base B proves that the synchronous product

    J = { (s,v) in Pₙ : s belongs to D(R) }

has no path. Indeed a path yields a descent x in R, while its second track supplies the tower for that same x. Thus B proves WO(KB(J)). This is a recursive order. By the classical calibration |ACA₀|=ε₀, its actual order type is strictly below ε₀. Strictness follows also from closure of provable well-orders under adjoining a last point. Choose k with ot(KB(J)) < γₖ. Take g on J assigning each node its position in KB(J), represented below γₖ. Then g strictly decreases on proper extensions. This is an external rank in the ordinary metatheory. No computability assumption on g enters the definition of W. [Classical calibration of ACA₀](https://arxiv.org/html/1102.0596#S1)

For s in D(R), form F(s)=(s,lₛ) of length m=length(s). For j<m, if j=c(v) and v is active, set

    lₛ(j) = g(s restricted to length(v), v).

The argument of g belongs to J since a prefix of a descending string is descending. Set all unused labels to zero. Values already assigned depend only on the required prefix and remain the same when s is extended. At every active child the two arguments of g are related by proper extension in J, so F(s) is a valid Qₙ,ₖ node. The map thus sends each child of a descent node to a child of its image, and sends root to root. It need not respect the numerical ordering of siblings.

External induction on tree ranks now gives rank(D(R)) ≤ rank(Qₙ,ₖ) at the roots. The rank of the root of D(R) is ot(R): the rank below a nonempty descending string ending in a is the type of the R-predecessors of a. The root rank of any well-founded numerical tree is bounded by the order type of its Kleene–Brouwer ordering, since position in that order ranks every node. It follows that ot(R) ≤ ot(KB(Qₙ,ₖ)).

For a recursive presentation whose decision procedure is not provably total in B, use descending strings with successful finite computation certificates for their adjacency tests. This gives a primitive recursive descent tree. Apply property 2 to the arithmetic statement that the input does not code a certified descent, which T proves from WO(R). Any actual descending finite string can be decorated compatibly with the least correct certificates for its comparisons. Thus the certified tree still has root rank at least ot(R). Domain tests can be certified in the same way. This proves the bound for every recursive presentation used in the definition of |T|.

Taking the supremum over R gives |T| ≤ ot(W), the converse to §3.

## 5. Interpretation

The finite comparisons in W use only arithmetic traces, initial segments of finite strings, and ordinal comparison below finite towers of ω. The large order type enters through the demand to assign compatible decreasing labels for every possible finite extension of a tower witness. Totality of the witness problem is proved within T for each fixed n. Cofinality uses the finite-model reduction and the known calibration of ACA₀.

The construction gives a tree presentation with proofs of both order-type inequalities. It does not identify W with a particular collapsing function, furnish familiar fundamental sequences, or give a weak-base cut-elimination theorem for T. It is generic enough to apply to other theories with the same kind of single-input finite-witness reduction. A reader assessing its explanatory value should focus on the structure of the tower tests and on the rank transfer in §4. Neither membership in a block nor comparison of two terms refers to T-provability.

## 6. An exact well-ordering principle over ACA₀

The same construction works with a code for a linear order L in place of γₖ. Denote the resulting tree by Qₙ(L). Use a fresh least element when a dummy label is needed. Over ACA₀, for each fixed n the following assertions are equivalent:

* For every x the tree Pₙ[x] has a path.
* For every coded linear well-order L, KB(Qₙ(L)) is well-founded.

The forward implication is the path-versus-decreasing-label argument of §3 for the supplied L. For the converse, suppose Pₙ[x] is well-founded for some x. ACA₀ forms L=1+KB(Pₙ[x]) and proves L is well-founded. At each active slot c(v) label the node v by its own code in the KB summand of L. Label unused slots with the new least element. Proper extensions decrease in KB, so these labels together with x give a path through Qₙ(L). This contradicts the second assertion. This proof works also when the fiber is empty. In this equivalence the input L may be recursive relative to x. Quantifying only over externally recursive orders would change the argument.

This identifies precisely which set-existence assertion the finite comparison rules express. Applying Aguilera–Suzuki–Yokoyama's Theorem 2.14 and Corollary 2.15 at i=2, e=0 to their finite-tower tests gives the corresponding description of the Π¹₂ consequences. The harmless extra inclusion clauses in Hₙ may also be retained: genuine towers in T satisfy them, and they imply the published approximation. The order-type proof in §§3–4 only needed the single-input implication.

## 7. Removing the external rank from the proof reduction

There is a second presentation that trades the fixed Cantor label orders for certificates in the **base theory B**. It gives an effective reduction of Π¹₁ theorems over B. The first presentation W continues to use just Cantor labels and numerical tower tests.

Form an effectively indexed scheme of axioms WO(KB(Qₙ(L))) for fixed n and primitive recursive presentations L accompanied by a finite B-proof of WO(L), including linearity on the stated domain. Each scheme instance is a theorem of T by property 1. The converse implication for theorems has an explicit proof transformation:

1. Given a T-proof of WO(R), search for the fixed n and B-proof in property 2. The search over pairs of numbers and B-proofs terminates by that property. For a recursive input use the certified descent tree of §4. For a general closed Π¹₁ input use the effective Kleene normal form over B to obtain a primitive recursive tree of counterexamples. In that version, D is the counterexample tree, and the assertion that x does not follow D is arithmetic.
2. Form J = D × Pₙ with synchronized first track, as in §4. The B-proof just found gives a B-proof of WF(J) and of WO(L) for L=1+KB(J). For each fixed n both J and this L have primitive recursive presentations: the tree tests use bounded simulations of fixed programs, with finite syntactic preprocessing carried out when forming the program.
3. In B, if x follows D, assign to each active v the element (x restricted to length(v),v) of the KB summand of L. Use the fresh least element elsewhere. The assignment is arithmetically definable from x. It gives a path through Qₙ(L). Therefore B proves WO(KB(Qₙ(L))) → WF(D). The transfer uses only the syntactic comparison with a proper extension in KB(J). It needs no external rank, isomorphism, or true set-existence oracle.

Consequently B plus this scheme and T prove exactly the same closed Π¹₁ sentences. For a single notation W* encoding the scheme, take the ω-sum over triples (n, an index for a primitive recursive order, a putative B-proof). A syntactically valid certificate gives its block KB(Qₙ(L)); give every other index a singleton block. Put a singleton separator after each block. This is a recursive linear order. For each fixed index, T proves well-foundedness up to its separator by checking the finitely many certificates and applying property 1. Conversely B plus well-foundedness of the separate standard proper initial segments proves every scheme instance, by restricting the well-order at its separator. Each particular initial segment is provably covered by finitely many scheme instances over B. Thus the corresponding progression of proper initial segments gives precisely the Π¹₁ consequences of the target. Its order type is also |T|: each finite prefix is T-provably well-founded, and the descent-tree embedding in step 3 bounds the type of every T-provable order by one certified block.

The finite proof search in step 1 is effective in the ordinary metatheory. No primitive recursive running-time bound or finitary proof of totality is asserted. W* inspects proofs of ACA₀ to admit label orders, whereas W never inspects proof codes. The proof reduction here is for W*; transporting it to exactly the fixed Cantor presentation W over ACA₀ would require an additional internal comparison theorem.
