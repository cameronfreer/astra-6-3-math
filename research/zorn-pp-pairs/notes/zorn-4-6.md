## 4. Bounding strict chains in the full extension

**Lemma 3 (exchange of two names).** If \(R\in N\) is an asymmetric relation on \(T\), there is no sequence \((x_\alpha:\alpha<\lambda)\) in \(W\) with \(x_\alpha R x_\beta\) for all \(\alpha<\beta<\lambda\).

**Proof.** Take a condition forcing a counterexample, using a name for \(R\) with small support \(S\). Enlarge \(S\) by the columns of the condition. No symmetry for the name of the sequence is assumed. Choose individual real names for all entries, defaulting off the condition. Write them in the template form of Lemma 2. In \(V\) thin to \(\lambda\) indices with a single template, since there are only \(\kappa\) templates. The corresponding injective tuples of column indices outside \(S\) must be distinct.

We need two tuples exchangeable by a single permutation. Build a set \(L\subseteq\lambda\setminus S\) of size at most \(\kappa\) in \(\omega_1\) stages. Start with the empty set. For each partial function from \(\omega\) into the current set that can be extended to a tuple on the list, put the range of one such tuple into the next set. Retain all old elements and take unions at limits. There are at most \(\kappa^{\aleph_0}=\kappa\) choices per step. Every partial function from \(\omega\) into the final \(L\) has range in some earlier stage.

Choose a tuple \(u\) not entirely in \(L\), since there are at most \(\kappa\) tuples in \(L^\omega\). Its restriction to entries in \(L\) agrees with a listed tuple \(v\) wholly in \(L\). The tuples agree at the positions of the shared entries and the other entries are disjoint by injectivity. Interchange \(u(n)\) and \(v(n)\) wherever they differ. This permutation fixes \(S\), so it fixes the condition and the relation name while swapping the two real names. The condition now forces both orientations of the pair, a contradiction. \(\square\)

Every asymmetric relation on a member of \(K\) has the same bound in \(W\). Pull it back along a surjection from \(T\) in \(N\), and in \(W\) lift a purported sequence by choosing preimages. In particular \({\rm Ord}\cap K=\lambda\). Every smaller ordinal is covered by the ground reals, while a cover of \(\lambda\) would contradict the bound for its strict order.

**Zorn's lemma in \(K\).** Suppose a nonempty partial order in \(K\) has upper bounds for all its chains in \(K\) and has no maximal element. Choose in \(W\) a well-ordering of its underlying set. Recursively build a strictly increasing sequence of length \(\lambda\). At stage \(\alpha<\lambda\) the previous sequence belongs to \(K\) by §2. Its range is a chain in \(K\), hence has an upper bound. There is a point strictly above that bound. Use the external well-ordering to make these choices. The resulting sequence in \(W\) violates Lemma 3. This proves Zorn's lemma for \(K\), even though chains in \(W\) were never assumed to belong to \(K\) in general.

The same closure proves dependent choice for any ordinal length of \(K\). Interpret the given serial rule on histories in the set structure \(K\) and choose successively in \(W\). Every history and the final sequence belong to \(K\).

## 5. A family of pairs with no choice function

For \(x\in T\) write \(C(x)\) for the reals differing from \(x\) in a finite even number of places. Put \(x'=x+\mathbf1_{\{0\}}\), with addition modulo two, and set
\[
                  P(x)=\{C(x),C(x')\},\qquad
                  \mathcal A=\{P(x):x\in T\}.
\]
Every \(P(x)\) is a pair. Its two members partition the finite-change class of \(x\). The set \(\mathcal A\) belongs to \(K\), since its pairs, their members and the underlying reals are each covered by \(T\) in \(N\).

Suppose a choice function exists even in \(N\), and take a name for it with small support \(S\). Fix a condition forcing the choice assertion and a column \(i\) outside \(S\) and the condition. Strengthen the condition to decide whether the chosen element of \(P(c_i)\) is \(C(c_i)\) or \(C(c_i')\). Flip one bit in column \(i\) at a position untouched by this stronger condition. This fixes the condition, the function name and the unordered pair. It interchanges the two possible values. The resulting contradiction proves \(\neg\mathsf{AC}_2\) and finishes the theorem. \(\square\)

**The size convention matters.** In \(N\) one cannot inject the quotient by finite changes into \(T\). If a classifier existed with small support \(S\), choose two distinct columns \(i,j\) outside \(S\) and a condition forcing correctness, avoiding its columns as well. Each bit of the label of \(c_i\) is invariant under every finite flip away from \(S\), since these fix its finite-change class. Below the condition its value is determined by the \(S\)-coordinates together with the coordinates of the condition. Indeed any stronger condition deciding the bit can be made compatible with any other extension agreeing on those coordinates by flipping their finitely many conflicts elsewhere. Exchanging \(i,j\) now gives identical labels for these two inequivalent columns. Thus the quotient is an example of an object included by the surjective size convention for \(K\) which the injective convention would omit. The real classifier model has the extra partition principle equating the two conventions.

## 6. References

[1] V. Gitman. *Reflection principles in set theory without powersets*. Research note, 23 April 2025.

[2] V. Gitman, J. D. Hamkins and T. A. Johnstone. *What is the theory ZFC without power set?* arXiv:1110.2430.

[3] A. Karagila. *Iterating Symmetric Extensions*. arXiv:1606.06718v4, Theorem 2.8.
