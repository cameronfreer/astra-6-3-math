# A short form of the Glazer–Meadows enumeration argument for set models

This is a variant of [Glazer–Meadows, *Loose Inductive Set Theories*, Section 4](https://arxiv.org/pdf/2610.41862#page=21), for the specific situation in [the rank argument](meadows-bz-rank-generalization.md). Its main observation is that a complete list of low-complexity decisions already forces the universal statements needed to recover the choices of ranks. They need not be added as separate tableau nodes.

Work in \(Z+\mathrm{KP}+\mathrm{AC}\). Let \(P\) be a transitive set model of the fixed finite background \(A\) in that argument. Fix a standard integer \(\ell\ge 3\) large enough for \(A\) and for all the desired additional formulas, including any family of real-bit sentences with a common bound. Use prenex formulas with at most \(\ell\) unbounded quantifier blocks of either starting polarity, followed by a bounded matrix. Bounded quantifiers before the last unbounded one are expanded before counting. Call the resulting list \(\mathcal D\). It is closed under normalized negation, removing the initial block, and taking subformulas of a bounded matrix.

We build a transitive countable model \(M\) agreeing with \(P\) on the sentences in \(\mathcal D\), together with a fixed parameter-free formula, depending only on \(\ell\), defining a class surjection \(\omega\to M\) over \(M\). All constructions and statements are internal to the background, whose natural numbers may be externally nonstandard.

## Decisions and ranks

Use a recursive fair schedule to decide each instance of every formula in \(\mathcal D\) on the available constants \(c_0,\dots,c_{t-1}\). Begin with no constants and include sentences as zero-argument instances. At any finite stage retain the finite conjunction \(\Theta(\bar c)\) of the signed decisions and witness conditions so far, and a prescribed ordinal rank for each constant. Maintain simultaneous realizability in \(P\) at the prescribed ranks.

For the next instance \(\phi(\bar c)\), choose the positive sign if \(\Theta\land\phi\) can be realized at the prescribed ranks. Otherwise choose the negative sign. Negate in normalized form. If the chosen statement begins with an existential block, add fresh constants \(\bar d\) witnessing that entire block, and include the resulting matrix \(\psi(\bar c,\bar d)\) in the retained conditions. Assign the lexicographically least tuple of new ranks allowing the enlarged conjunction to be realized with the old ranks. Handle a leading bounded existential in a bounded matrix in the same way, including its membership guard. The schedule can simply reconsider all codes up to \(n\) in round \(n\), skipping any requiring a constant not yet introduced. True existential sentences ensure that arbitrarily many constants appear.

All tests use partial truth for a fixed finite complexity. A test for simultaneous realizability runs through the finitely many conjuncts at a single candidate assignment. Every finite stage is definable by a finite computation table. In the background we can extract the resulting equality and membership diagrams by Separation.

Pass to least representatives for equality. Finite realizability ensures congruence. The resulting structure satisfies all signed decisions, by induction on the formulas. For a positive existential statement there are the designated witnesses, while a false existential decision is incompatible with any witnessing tuple of constants and its matrix. Bounded matrices use the same argument for bounded quantifiers and finite consistency for Boolean connectives. Extensionality follows from the empty-parameter decisions. The assigned ranks strictly increase along membership, so the structure is well-founded. Collapse to \(M\), and write \(a_i\) for the element represented by \(c_i\).

Sentences have the same truth value in \(M\) and \(P\), since their truth in \(P\) is independent of the realizing assignment. In particular \(M\models A\).

## Why the choices repeat

Suppose at some finite stage with constants \(\bar c\) we have a formula \(H(\bar c)\) in prenex \(\Pi_{\ell+1}\) form that holds in \(P\) at **every** tuple of the prescribed ranks. Then \(M\models H(\bar a)\). Indeed, write it as \(\forall\bar v\,\theta(\bar v,\bar c)\) with \(\theta\in\mathcal D\). For every tuple of constants \(\bar b\), the decision on \(\theta(\bar b,\bar c)\) must be positive, since a negative decision would violate finite realizability at a stage containing these constants and ranks. This works for constants introduced either earlier or later. The truth lemma for signed decisions now gives the universal assertion in \(M\).

Apply this observation to the two ways of rejecting alternatives.

* If the construction rejected the positive sign for \(\phi\), then
\[
 \neg\exists\bar u\,
 [\operatorname{rk}(\bar u)=\operatorname{rk}(\bar c)
       \land \Theta(\bar u)\land\phi(\bar u)]
\]
holds in \(P\) at every tuple of the assigned ranks. Here \(\operatorname{rk}\) of a tuple means the list of the individual ranks.
* If new witnesses \(\bar d\) were introduced, write \(\Theta^+(\bar u,\bar v)\) for the conjunction after the decision and the witness condition. Then
\[
 \neg\exists \bar u,\bar v\,
 [\operatorname{rk}(\bar u)=\operatorname{rk}(\bar c)
 \land \operatorname{rk}(\bar v)<_{\rm lex}\operatorname{rk}(\bar d)
 \land \Theta^+(\bar u,\bar v)]
\]
likewise holds at every tuple of the prescribed ranks.

Both assertions have prenex \(\Pi_{\ell+1}\) presentations. Indeed the finite conjunctions of signed decisions admit \(\Sigma_{\ell+1}\) presentations by padding and synchronizing blocks. The rank comparisons are \(\Delta_1\) in KP and can use their existential presentations. The initial existential quantifiers in the negated tests merge with the leading existential block. Thus \(M\) satisfies both kinds of assertions at the actual constant values.

Rerun the procedure within \(M\), using finite computations. By induction on the stages, the decisions repeat and the new rank assignments are the ranks of the \(a_i\) in \(M\). The actual \(a_i\) realize each retained condition. They therefore witness every positive choice and provide a possible tuple of witness ranks. The two universal assertions just proved exclude a positive choice when the original procedure turned negative, and exclude any lexicographically earlier witness ranks. The recursive schedule is the same in both models. This proves the induction.

As a result, \(M\) defines its own equality and membership diagram on the constant indices, and also the rank of \(a_i\) for each \(i\). These definitions use no parameters. They do not require the entire diagram to be a set in \(M\).

## Recovering a surjection

Over \(M\), first recover an ordinal whenever \(a_i\) is an ordinal. Whether \(a_i\) is an ordinal is a fixed formula evaluated in the recovered diagram. Its value, when an ordinal, is exactly the recovered rank of \(a_i\). Write \(o(i,\alpha)\) for the resulting partial surjection onto the ordinals.

For a triple of indices \((i,j,k)\), let \(\delta,r\) be the ordinals recovered from \(j,k\) respectively. Seek a set \(S\subseteq\delta\times\delta\) satisfying
\[
 (\beta,\gamma)\in S\quad\Longleftrightarrow\quad
 \exists p,q\in\omega\,
 [o(p,\beta)\land o(q,\gamma)\land
   \text{the diagram satisfies }\langle c_p,c_q\rangle\in c_i].
\]
The last test is the translation of one fixed formula to the diagram, with ordered pairs represented in the usual way. If such \(S\) exists and has a Mostowski collapse with \(r\) in the domain, output the image of \(r\). Otherwise output \(\varnothing\), including if either initial ordinal is missing. Extensionality and uniqueness of collapse ensure a single output. There is no appeal to Separation in \(M\) for this definition.

For any \(x\in M\), choose in \(M\) a bijection \(q\) from an ordinal \(\delta\) onto the transitive closure of \(\{x\}\), and put \(r=q^{-1}(x)\). Pull membership back along \(q\) to obtain \(S\), using bounded Separation. Take constants representing \(S,\delta,r\). For these indices the set sought in the definition exists, since this very \(S\) satisfies the displayed equivalence. Its collapse is \(q\), so the output is \(x\). Coding triples by naturals gives the required surjection.
