# Covering and ordinal definitions at singular cardinals

This note explains when agreement **below** a singular cardinal suffices for the [support calculation](coordinated-class-forcing-2026-12-11.md). It also applies to presentations using large individual stage parameters.

## An internal lemma

Work in a model \(D\) of ZFC. Assume that every uncountable set of ordinals in \(D\) is covered by a set in \(\mathrm{HOD}^D\) of the same \(D\)-cardinality. Let \(\theta\) be a singular cardinal of \(D\), and suppose

\[
 \mathcal P(\alpha)^D\subseteq\mathrm{HOD}^D\quad(\alpha<\theta).
\]

Then every sequence in \(D\) of at most \(\theta\) ordinals belongs to \(\mathrm{HOD}^D\), with no bound on their values. Here and below the length is an ordinal at most \(\theta\). Consequently every such sequence of individually OD objects is OD in \(D\).

For a sequence of length \(\delta<\theta\), cover its range, padded by \(\omega_1^D\) if necessary, by an ordinal set \(Y\) in \(\mathrm{HOD}^D\) of \(D\)-size \(<\theta\). Its order type is below \(\theta\) since \(\theta\) is a cardinal. Use the increasing enumeration of \(Y\) to encode the sequence by a relation on two ordinals below \(\theta\). A single subset of an ordinal below \(\theta\) suffices by ordinal multiplication. This proves the assertion for short sequences. It also proves it for sequences of OD objects by replacing each object by the ordinal index of its least ordinal definition, using satisfaction over rank segments. The latter conclusion is ordinal definability of the sequence, with hereditary ordinal definability when the entries are hereditary.

For a sequence of length \(\theta\), choose any increasing cofinal sequence of length \(\operatorname{cf}^D(\theta)<\theta\). The sequence of initial segments at these lengths is a short sequence of OD objects, hence OD. Its union is the original sequence. In particular \(\mathcal P(\theta)^D\subseteq\mathrm{HOD}^D\).

The same proof shows that under covering the first infinite cardinal carrying a non-OD subset in a non-self-HOD model must be regular. In particular a Prikry-type failure of covering cannot simply be ignored in dropping the hypothesis.

## A source of covering

If \(D\) has no inner model with a measurable cardinal, Dodd–Jensen covering supplies the required covering by \(K^{\rm DJ}\). See [Schimmerling, A Core Model Toolbox and Guide, §3.1](https://www.math.cmu.edu/~eschimme/papers/Toolbox.pdf#page=37). The inclusion \(K^{\rm DJ}\subseteq\mathrm{HOD}\) follows, for instance, from [Friedman, Gitman and Müller, Structural properties of the stable core, Corollary 4.3(2)](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/structural-properties-of-the-stable-core/17A9FAE3026C1457C77E679E17B16E4F) and \(L[S]\subseteq\mathrm{HOD}\). Under the stronger assumption that \(0^\#\) does not exist, Jensen covering by \(L\) suffices.

There is also a way to see singularity in the ground when the cut is first chosen in \(V\). Assume \(V\) has no inner model with a measurable cardinal. Then \(K^{\rm DJ,V}\) is contained in every set ground \(D\). Indeed, the description as \(L\) together with the lower parts of iterable premice gives upward inclusion in the Dodd–Jensen core model of each set extension. Old witnesses to iterability remain witnesses because these are linear iterations of each ordinal length by the old measures on the premice. Equivalently, use the uniform \(\Sigma_1\) definition from any uncountable ordinal, choosing an ordinal uncountable in the extension. See [Ben-Neria and Lücke, §3](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/on-sigma-1definable-closed-unbounded-sets/51EEF9CED518C763BA004B0159896E4B). In a sufficiently large collapse extension of \(V\) the resulting HOD lies in \(D\) by absorption and homogeneity, as in [the collapse calculation](rigid-initial-factor-2026-12-11.md). This proves the inclusion.

If \(\theta\) is singular in \(V\), cover a cofinal subset, padded to be uncountable, by \(Y\in K^{\rm DJ,V}\) of \(V\)-size below \(\theta\). Then \(Y\cap\theta\) is cofinal of order type below \(\theta\) and belongs to \(D\). Thus \(\theta\) is singular in \(D\) too. The internal covering hypothesis follows either by working inside \(D\) or directly by covering any \(D\)-small range in \(V\) by such a core model set of order type below \(\theta\). Only that order-type bound was needed in the proof.

## Application to the ground problem

Suppose \(V=\mathrm{HOD}_p\) for \(p\subseteq\mu\), and \(V\) has no inner model with a measurable cardinal. Suppose \(\theta>(2^{|\mu|})^V\) is singular strong limit in \(V\) and \(D\) is a ground with \(V_\theta^D=V_\theta^{\mathbb M}\), where \(\mathbb M\) is the mantle. Then all bounded subsets of \(\theta\) in \(D\) belong to \(\mathrm{HOD}^D\), since \(\mathrm{HOD}^D\) is a ground. The preceding argument makes all subsets of \(\theta\) in \(D\) hereditarily OD. The strong limit property is downward absolute here, since any injection in \(D\) from \(\theta\) into the power set of a smaller ordinal would persist in \(V\).

Consequently \(D\) is self-HOD if the order of an ordinal presentation of \(V\) over \(D\) is definable in \(D\) from ordinals and a \(\theta\)-sequence of individually OD parameters. This remains true with an extra support ideal \(I\) on \(\theta\) as parameter if \(V\) contains a \(D\)-generic for the binary partial maps with supports in \(I\). Apply the [support calculation](coordinated-class-forcing-2026-12-11.md) and then the [presentation lemma](presentation-parameter-and-rigidity-2026-12-11.md). In particular the conclusion does not require a uniform definition of the individual parameters or a size bound on the whole presentation.

For arbitrarily large singular strong limit \(\theta\) one can take \(D=K_\theta=\mathrm{HOD}^{V^{\operatorname{Coll}(\omega,\theta)}}\) in the agreement hypothesis. For each \(\beta\), let \(t(\beta)\) be a height after which all collapse grounds agree with the mantle on rank \(\beta\). It exists by their decreasing cofinality and Replacement. Take the supremum of a strictly increasing \(\omega\)-sequence of infinite cardinals, each chosen above the preceding power set and the values of \(t\) up to the preceding cardinal. Agreement follows at its supremum. This supplies cuts, but gives no presentation theorem for the return forcing at those cuts. In particular there is no deduction that an arbitrary forcing of density \(\theta^+\) admits the described parameters.
