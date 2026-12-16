# Equivalent ZFC targets for the Judah–Shelah problem

11 December 2026

Let PB mean that every set of reals has the Baire property. Use full history-dependent \(\mathrm{DC}_{\omega_1}\). At each countable ordinal the rule may depend on every earlier entry. All occurrences of \(L(A)\) below use the transitive base containing \(A\) and its elements. Write \(D=\mathcal P(\omega_1)\), computed in the model under discussion.

## Reduction

The following theories are equiconsistent.

1. \(\mathrm{ZF}+\mathrm{DC}_{\omega_1}+\mathrm{PB}\).
2. ZFC and every set of reals in \(L(D)\) has the Baire property.
3. ZFC, \(2^\omega=2^{\omega_1}=\omega_2\), and every set of reals definable in the universe from an \(\omega_1\)-sequence of ordinals and ordinal parameters has the Baire property. This last requirement can be read as a scheme.

Each suffices to obtain the second relative consistency target of the paper. In fact theory 2 already gives every boldface projective Baire property and \(\operatorname{add}(\mathcal M)>\omega_1\) in its own ZFC universe. This reduces the two conclusions to a single sufficient target and makes a lower bound on the second relevant to the first. The converse from the second published target to the first remains unproved. [Judah and Shelah, Theorems 1.1–1.2](https://shelah.logic.at/files/94693/446.pdf#page=3) · [Retraction record](https://shelah.logic.at/papers/446/)

## Why a single power set suffices

Assume 2 in \(V\), and set \(K=L(D)\). All reals are in \(K\), and \(K\) has the correct \(\omega_1\) by real codes for countable wellorders. It has exactly \(D\) as its power set of \(\omega_1\). The Baire witnesses in \(V\) may be taken to be an open code and a sequence of codes for closed nowhere dense sets covering the error. Both codes are reals, and the pointwise assertions are absolute. Hence \(K\models\mathrm{PB}\).

Every set \(X\in K\), if nonempty, has in \(K\) a surjection \(f:\gamma\times D\to X\) for some ordinal \(\gamma\). Bound \(X\) and its members in a level of the constructible hierarchy over \(D\). Each element of this level has a finite definition tree. Its formula indices and ordinal labels have a fixed wellorderable set of possibilities, and a finite tuple of subset parameters is coded by one subset of \(\omega_1\). The transitive base also admits such a coding, since the elements below members of \(D\) are ordinals. Unused codes can be sent to a fixed element of \(X\).

Fix a serial rule \(R\in K\) on histories in \(X\). In \(V\) build a sequence \(d_\alpha\in D\), \(\alpha<\omega_1\), as follows. Given the past history of answers \(h\), take the **least** \(\eta<\gamma\) for which some \(d\in D\) gives an allowed reply \(f(\eta,d)\). Use ambient choice to pick such a \(d_\alpha\). At every stage \(h\) belongs to \(K\). Indeed the earlier subset choices have a single code in \(D\), by a fixed pairing on \(\omega_1\). From that code, \(R\) and \(f\), the recursion using least ordinal labels reconstructs \(h\) inside \(K\). This is an induction on stages, including limits. Seriality therefore applies whenever needed. The complete list of subset choices is again coded by one member of \(D\). The same recursion in \(K\) recovers the full play. Thus \(K\models\mathrm{DC}_{\omega_1}\).

This proof never requires transporting an arbitrary external sequence of large ordinal labels into \(K\). It also works with ambient choice replaced by history-dependent choice of length \(\omega_1\) for elements of \(D\), by making the reconstructed answers depend on the subset history and giving a default continuation to invalid histories.

Every member of \(L(D)\) is definable in \(V\) from finitely many ordinals and finitely many elements of \(D\), since \(D\) itself is definable. Code these into one sequence of ordinals of length \(\omega_1\). This proves \(3\Rightarrow2\).

## Category and wellordered unions

In ZF with ordinary DC and PB, an ordinal-indexed union of meager sets is meager. Suppose \(\lambda\) is the first length of an initial union in a given family that is nonmeager. It is a limit. The union \(U\) is comeager in some nonempty basic open \(O\). Give each \(x\in U\) its first index \(\rho(x)\). On \(O^2\) consider the pairs in \(U^2\) with \(\rho(x)<\rho(y)\). For fixed \(y\) the section in \(x\) is meager, whereas for comeager many \(x\) the section in \(y\) is comeager in \(O\). This contradicts Kuratowski–Ulam. The relation has the Baire property by interleaving real coordinates. Ordinary DC suffices for the countable category arguments. [Jackson, determinacy notes, category additivity](https://sites.math.unt.edu/~sjackson/6010s14/determinacy_2.pdf#page=16)

Under 2, apply this in \(K\). An \(\omega_1\)-sequence of codes for meager Borel covers chosen in \(V\) is coded by a single member of \(D\), so has a common meager Borel hull in \(K\). It still covers the family in \(V\). All projective definitions with real parameters agree between \(K\) and \(V\). This proves the second target in \(V\).

## From the choiceless model to definability in ZFC

Assume 1 in \(M\). Let \(\theta=\omega_2^M\), and let \(Q\) consist of all sequences of binary reals of ordinal length below \(\theta\), ordered by end extension. Full \(\mathrm{DC}_{\omega_1}\) gives choice for \(\omega_1\) many nonempty sets. No sequence of at most \(\omega_1\) ordinals below \(\theta\) is cofinal there. Otherwise choose injections of their initial segments into \(\omega_1\) and use the first applicable index and corresponding image to inject \(\theta\) into \(\omega_1^2\).

For a name for an \(\omega_1\)-sequence of ordinals, use \(\mathrm{DC}_{\omega_1}\) below any condition to decide the successive entries by end extensions. At a limit use the union as the starting condition for the next decision. The final union is a condition by the preceding bound. The construction takes place on a set of conditions, and decision of each ordinal uses density below the current condition. Thus \(Q\) adds no such sequences, including no new reals, and preserves \(\omega_1,\theta\) as cardinals.

Let \(E\) be the union of a generic filter, identified with a set of ordinals via a fixed coding. It has length \(\theta\) and enumerates all reals by density. Put \(U=L[E]\). Every old subset of \(\omega_1\) occurs in \(U\). It is dense to append an entire \(\omega_1\)-block of two constant reals encoding that subset. Conversely no new subset has been added. In particular \(L(\mathcal P(\omega_1))\) is identical when computed in \(M\) and \(U\). This alone gives 2, since \(U\) has all the old reals including the witness codes. It also gives the correct \(\omega_1\) and \(\omega_2\) in \(U\). For each \(\beta<\theta\) a wellorder of a subset of \(\omega_1\) of type \(\beta\) has a code in the common power set. Each subset of \(\omega_1\) is read at an ordinal offset in \(E\), so \(2^{\omega_1}\le\theta\) in \(U\). The category conclusion from 2 rules out CH. Thus \(2^\omega=2^{\omega_1}=\theta\) there.

For 3 we need a uniformity check because \(E\) itself is a name in the interpretation \(L[E]\). Take any two conditions and pad them to one length \(\beta<\theta\). Their cones are isomorphic by exchanging the initial segments and keeping every later entry. The resulting generic lists \(E,E'\) have \(L[E]=L[E']\). Indeed **every old prefix of length below \(\theta\)** belongs to both models. Code its length by a wellorder on a subset of \(\omega_1\) and its values by the binary rows on that domain. These data are coded by a subset of \(\omega_1\) in \(M\), and both lists contain all those codes. Thus either list recovers the other using a prefix present in its constructible model.

Fix a formula \(\varphi\), ordinal parameters and an actual sequence \(\sigma:\omega_1\to\mathrm{Ord}\) in \(U\). Preservation puts \(\sigma\) in \(M\). For each real \(x\in M\) the sentence that \(\sigma\in L[\dot E]\) and \(\varphi(x,\sigma)\) holds there, with the fixed ordinal parameters, is decided by the top condition. Opposite decisions would give opposite answers in the same constructible model via the cone isomorphism. Hence the defined set of reals is exactly the set obtained in \(M\) by Separation using this forcing predicate. PB in \(M\) supplies real witness codes and they still work in \(U\). This proves \(1\Rightarrow3\).

The proof is a relative consistency transfer. It supplies no starting model of 1 or 2 from \(\mathrm{Con}(\mathrm{ZF})\).
