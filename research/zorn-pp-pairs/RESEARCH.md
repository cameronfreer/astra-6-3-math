# Zorn's lemma and the Partition Principle without choice for pairs

Research history through 16 December 2026 · Version 1.0.0 · 16 pages

[Theorem and proof](../../zorn-pp-pairs/manuscript/zorn-pp-pairs.pdf) · [TeX](../../zorn-pp-pairs/manuscript/zorn-pp-pairs.tex) · [Original working files](notes/) · [Proof inventory](../../zorn-pp-pairs/verification/CLAIMS.md) · [Corrections R01–R08](../../zorn-pp-pairs/verification/FINDINGS.md)

## The question and the change of target

The usual proof of choice from Zorn's lemma needs a set containing **all** partial choice functions. Without Power Set this is an extra demand. The Partition Principle (PP) suggests a different route. Project the disjoint union of the pairs onto the index set and obtain an injection back. The returned point may lie over a different index. Can Zorn's lemma and PP together overcome this problem?

The [final target](../../zorn-pp-pairs/PROJECT.md) is answered by Theorem 1.1. ZFC proves the existence of a countable transitive set of pure sets satisfying

$$\mathrm{ZF}^{-}+\text{Zorn}+\mathrm{PP}+\neg\mathrm{AC}_2.$$

Here $\mathrm{ZF}^{-}$ includes Infinity, Foundation, Separation and Collection for all formulas with parameters. Replacement follows. Power Set is omitted. Zorn concerns set partial orders and the chains available in the model. PP gives an injection $Y\to X$ whenever there is a surjection $X\to Y$. The resulting nonderivability statement is relative to the consistency of ZFC. The construction assumes no countable transitive ground.

## The recovered sequence of attempts

The early files below are evidence of development. Some contain unresolved proposals. The [12 December 2026 release](https://github.com/elliotglazer/astra-6-3-math/tree/zorn-pp-pairs-v1.0.0/zorn-pp-pairs) is the version to use for the theorem.

### From a real cover to a two-sort cover

The 11 December precursor, [§§1–3](notes/zorn-1-3.md) and [§§4–6](notes/zorn-4-6.md), asks about Zorn and choice for pairs. It uses Cohen columns, permutations and finite bit flips. Hereditary surjective images of the reals form the proposed transitive set. Its chain bound comes from exchanging two names. To defeat a choice function, split each finite-change class into even and odd halves. A fresh flip interchanges them while preserving the pair.

The last paragraph of §5 identifies why this is the wrong model for PP. The quotient by finite changes is covered by the reals, but a classifier by reals would give identical codes to two inequivalent fresh columns. PP applied to the quotient map would give just such a classifier. This explains the need to change the covering set. The precursor's additional assertions about dependent choice belong to that earlier problem and are outside the review of Theorem 1.1.

The [first two-sort proposals](notes/core-excerpt.md) separate lower real labels from upper incidence sets. They try to impose operations by assigning constraints to cells of an incidence relation. A finite code for each input is only part of what Collection needs. Moving an input must also move the witness and its covering map within one covered family. The attempted system of separate permissions for conflicting constraints left its extension argument open. An injective assignment of real labels to all upper parameters would create another problem. Lexicographic comparison of those reals would orient every upper pair.

The [paired-space proposal](notes/dual-excerpt.md) replaces those permissions by linear maps preserving a pairing. It contains the change to $\omega_1$ indices, the Boolean polynomial test, a transport scheme, the three-copy chain argument and the least-space idea for PP. Its tentative classification of possible surjections can be bypassed. The release compares the two quotient presentations of **one given surjection**.

### Assembled manuscripts

| Version | Original files | How to read them |
| --- | --- | --- |
| D0 | [TeX](notes/D0.tex) | First assembled paired construction. Read Lemma 4.3 with R03 and the table definitions with R04. |
| D1 | [TeX](notes/D1.tex) | Registers candidate covers in the symmetric model in (4.1) and makes the original support of the table construction explicit. |
| D2 | [TeX](notes/D2.tex) | Expands the names, countable trials and decision construction. No common lower bound for the descending sequence of decisions is required. |
| R | [Pinned source and PDF](https://github.com/elliotglazer/astra-6-3-math/tree/14b795480bbede43117f00b37b16fadf3e0e5232/zorn-pp-pairs/manuscript) | Further explanation of local decisions in Lemma 7.1 and the downstream recheck through Theorem 8.3. |

D0–D2 are the original TeX files, renamed by version. Their companion draft PDFs were verified and omitted as redundant. All six SHA-256 digests match their entries in the [version keys](../../zorn-pp-pairs/verification/FINDINGS.md). The 11 December files are unchanged. The two research excerpts retain the mathematical text verbatim. The first drops an administrative opening and the second a closing status report. The excerpts have no later corrections inserted. SHA-256 for the four archived Markdown files follows.

```text
c8cb0345dd7c4ff6c79293f26a35c0acc2aac90aa0d7d95fbf742a6e56e45e0a  zorn-1-3.md
c0728b6d67c8db31bcc01ef548a269d7359e5dd20210d9bc9e597bb55e3ba03e  zorn-4-6.md
bfd0ac439185ed83f3b1da439db35f0c6a67d970fe60e8d02d2508b88a66f4f0  core-excerpt.md
da84a15ab4f8b699e436a0a34aacbb18ab164d7fc33ee3a7391ca0261bc60f33  dual-excerpt.md
```

There is no continuous revision log connecting every sketch to D0. The chronology above uses the surviving mathematical texts and the tagged findings. The digest table identifies the archived excerpts, not the unabridged working files. No third-party paper, correspondence or run log is included.

## The final proof and its dependencies

**1. Two kinds of finite information (§§2–3, A01–G03).** Work over $\mathbb F_2$ with paired spaces $U,L$. At an index $j$ the upper operation $c_j(u)$ gives a distinct basis vector for each input. A sum can therefore record a finite unordered set. The lower operation $d_j(\phi)$ uses a Boolean function of finitely many linear tests. Their pairing is

$$\langle c_j(u),d_j(\phi)\rangle=\phi(\langle u,\cdot\rangle).$$

Linear tests alone can miss a nonzero sum of codes for dependent inputs. An indicator polynomial singles out one member of a finite list. This keeps the pairing nondegenerate. Orthogonal blocks allow operations outside a countable protected set to be treated as raw inputs. The closures generated by finite coordinate subspaces commute with intersections. Lemma 3.1 embeds finite configurations into perfect pairs before extending a move, so a degenerate restricted pairing is allowed.

**2. Hereditary covers and Collection (§§4–5, N01–C01).** Finite binary conditions on $L\times\omega$ produce Cohen real labels $a_\ell$. Upper labels are $b_u=\{a_\ell:\langle u,\ell\rangle=1\}$. Let $A,B$ collect the two sorts and $T=A\times B$. In the symmetric interpretation $N$, form the set $K$ of objects whose rooted transitive closures are covered by $T$. Distinguish $K$ from both $N$ and the full extension $M$.

[D0's sequence argument](notes/D0.tex#L568-L575) used Choice in $M$ to select covers belonging to $N$ without first exhibiting a set of candidates there. [D1's register](notes/D1.tex#L567-L582) uses the power set of $T\times K$ **in $N$**. For $x^+$ the rooted transitive closure of $x$, it is

$$\mathcal D=\{(x,e)\in K\times\mathcal P^N(T\times K): e\text{ maps }T\text{ onto }x^+\}.$$

That register is an available set in $M$. Countable sequence closure returns the chosen data to the intended model. The distinction between the two universes is sharp here. Every individual $N$-subset of $T$ belongs to $K$. If their collection belonged to $K$, its cover by $T$ would contradict the diagonal argument. See [Lemma 4.3 and the paragraph following it](../../zorn-pp-pairs/manuscript/zorn-pp-pairs.tex#L572-L599).

For Collection itself, transport a witness *with its cover* along all finitely described moves from each representative. Equation (3.1) makes the graph equivariant. This yields one covered family, without selecting a move for every target.

**3. Zorn and the pair obstruction (§6, Z01–Z03).** If an increasing sequence of length $\omega_1$ existed in $M$, thin the deciding conditions and their two finite coordinate spaces to common data. Three copies can realize one comparison cyclically. Shared lower columns agree by the intersection property, so their union would force a strict cycle. If a chain-bounded order in $K$ had no maximal element, recursion in $M$ could build just such a sequence because each earlier countable chain lies in $K$. For $[B]^2$, exchanging two fresh upper directions while displacing the extra lower coordinates gives compatible conditions forcing opposite choices.

**4. Why reverse injections survive (§§7–8, P01–P06).** Describe quotient elements by tables on finite frames and close the family under projection when all qualifying completions give a unique value. Keep invariance at the original stabilizer. A larger common support could change the orbits used in the proof. Compare [D2's local decision proof](notes/D2.tex#L764-L783) with [the final Lemma 7.1](../../zorn-pp-pairs/manuscript/zorn-pp-pairs.tex#L764-L782). It localizes decisions about definedness and equality. Lemma 7.2 uses common fresh completions and a third frame to handle excess overlap. The intersection property gives least spaces on both sides.

At the least successful table index, encode all successful bases, ordering only finite lists of reals. Formula (8.1) handles zero lower inputs. For a surjection $X\to Y$, include composites from the closed family for $X$ in the starting family for $Y$. The least spaces for each image then lie inside those of each preimage. The coding and realization bounds give enough distinct points in $X$ to encode $Y$. Nothing in this argument requires those points to lie in their original fibers.

**5. Getting an actual transitive set (§9, Appendix A, M01–M02).** Boolean values are constructed in the ground. Decide membership, equality, ordinal ranks and the scheduled witness requests on a countable list of names. Membership strictly decreases the decided ranks, ensuring external well-foundedness. Quotient by decided equality and collapse the relation. This final step is what supports the existence assertion in ZFC, beyond a calculation in an extension.

## Status and reproducible checks

[Source boundary](../../zorn-pp-pairs/verification/SOURCES.md) and [release record](../../zorn-pp-pairs/verification/RELEASE.md) describe the author review, with no independent or formal certification. R01–R08 are closed at the stated scope. The proof does not address PP alone over full ZF or transfer the precursor's extra choice assertions to $K$.

From the repository root use `git diff --no-index research/zorn-pp-pairs/notes/D0.tex research/zorn-pp-pairs/notes/D1.tex` to isolate the cover and support repairs. The expected result includes differences. Check (4.1) through Lemma 4.3 and Proposition 5.1, then track the original stabilizer through Lemmas 7.1–7.2 and Theorem 8.3. For the release checks, run in `zorn-pp-pairs/` with Python 3.9 or later and the documented TeX installation.

```sh
python scripts/verify.py
python scripts/negative_test.py
python scripts/build.py --check-bytes
```

The verifier covers the 13 payload hashes, local links and manuscript references. The negative tests alter isolated copies. The last command compares a three-pass rebuild with the distributed PDF. The archived working files live outside that manifest.
