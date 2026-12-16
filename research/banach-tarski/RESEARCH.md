# Five pieces from a single free ultrafilter

Research history through 16 December 2026 · Version 1.0.0 · 4 pages

[Released paper](../../banach-tarski/five-piece-banach-tarski.pdf) · [TeX](../../banach-tarski/five-piece-banach-tarski.tex) · [D0](notes/D0.tex) · [D1](notes/D1.tex) · [D2](notes/D2.tex) · [Proof checks](../../banach-tarski/VERIFICATION.md) · [Version history](../../banach-tarski/FINDINGS.md)

## What the question required

The [MathOverflow question and replies](https://mathoverflow.net/q/506055) distinguish two assumptions. Extending filters to ultrafilters would supply many choices of ultrafilter. The question taken up here, raised in the replies by Glazer and Larson, is whether **one specified free ultrafilter on the natural numbers** suffices. The project added Robinson's optimal piece count to that target. See [BT-T1](../../banach-tarski/PROJECT.md) and the source entries S-K, S-R and S-TW in the [inventory](../../banach-tarski/VERIFICATION.md).

Theorem 1 gives a uniform definition in ZF for every such $\mathcal U$ and either the open or the closed ball. Its five nonempty pieces reassemble into two labelled copies. A similarity handles any positive finite radius. The lower bound is a theorem of ZF and allows reflections. The upper bound is conditional on the input. Definability here does not give a terminating membership test or construct the ultrafilter.

## From the volume obstruction to five pieces

The [10 December note on invariant volume](notes/free-ultrafilter-three-dimensional-volume.md) asks what one free ultrafilter already rules out. Its conclusion is that no finitely additive probability on **all** subsets of the punctured unit ball can be invariant under two specified rotations. It leaves open the construction of a finite dissection.

The note uses $r=\sqrt2$ and the error in the fractional parts of $nt$ to turn multiplication by $r$ into multiplication by $-r$. Normalizing the resulting three coordinates and taking standard parts gives a point of the real projective plane. There the rotations act by conjugate matrices whose two sets of eigenlines are disjoint. Away from a neighborhood of one matrix's eigenlines, finitely many bands of coordinate ratios cover the complement. A well-chosen power of the matrix gives arbitrarily many disjoint translates of each band. Finite additivity forces each band to have mass zero. Disjoint neighborhoods of the two eigenline sets would therefore both have mass one.

The [initial five-piece manuscript](notes/pre-D0-1.tex#L145-L201) keeps the fractional-part construction and changes its geometric use. It sends the transformed vectors to a disk, where two pairs of caps give actual sets to move. The following calculation explains why the changed constant helps. In that construction the square of the cap threshold is

$$\tau^2=\frac{c-1}{c+1}.$$

The volume note's conjugate $c=1+\sqrt2$ would give $\tau^2=\sqrt2-1<1/2$. The point $(-1/\sqrt2,-1/\sqrt2)$ would then belong to both negative caps. In the manuscript $a=2-\sqrt3$ gives $c=2+\sqrt3$ and $\tau^2=1/\sqrt3>1/2$. Two cap coordinates would have squared lengths summing to more than one, so all four caps are disjoint. This comparison explains the threshold in the disk proof. The surviving texts do not establish when that observation was first made.

## The source states before D0

The names pre-D0-1 through pre-D0-3 are retrospective archive labels. The early texts have no separate release or verification record here. The first preserves the initial TeX text. The next two reproduce source states by replaying the first and second saved edits. The third edit yields the 14,773-byte D0, whose digest is recorded in BT-F0. **The attribution in the early sources is superseded by [R1](../../banach-tarski/five-piece-banach-tarski.tex#L42-L47).** Use the release for the question history and references.

| Source | Bytes | Mathematical content |
| --- | ---: | --- |
| [pre-D0-1](notes/pre-D0-1.tex) | 11,372 | Already contains the disk map, the four caps and the [five pieces with the hemisphere lower bound](notes/pre-D0-1.tex#L203-L245). |
| [pre-D0-2](notes/pre-D0-2.tex) | 12,446 | First replayed edit. Expands the [scalar calculation and matrices](notes/pre-D0-2.tex#L131-L176), explaining why the coordinate change keeps $\sqrt d$ out of the entries being conjugated and why the ultrafilter set can depend on $x$. |
| [pre-D0-3](notes/pre-D0-3.tex) | 14,267 | Second replayed edit. Adds the [chord and cap diagram](notes/pre-D0-3.tex#L225-L264) and [displays the pullback equivalence](notes/pre-D0-3.tex#L274-L280). |
| [D0](notes/D0.tex#L298-L339) | 14,773 | The next edit expands the reassembly identities, gives a point in each piece and makes the closed-hemisphere calculation explicit for both ball conventions. |

The SHA-256 values below identify the archived files. No earlier digest is available here for the volume note or the three pre-D0 states. The historical version ledger begins at D0.

```text
4dde0848dcb216762b34cb00e7b1006dc2ef66c29fce9fb417499aee0ad2435a  free-ultrafilter-three-dimensional-volume.md
e4a17433091255ada69e905d35f99ef573f2082ae62744ec6733a82bcfa81721  pre-D0-1.tex
8fefc3c3840f157c67ca7280476e07640c6ec0010042a3410f33a2ca1b43fcac  pre-D0-2.tex
9afc652d3a0c499db56dd776d1d99b43925b9f6e06f02f2574a51946817dc44f  pre-D0-3.tex
```

## The review drafts and the release

This archive accompanies [the first tagged release, 12 December 2026](https://github.com/elliotglazer/astra-6-3-math/tree/bt-v1.0.0/banach-tarski). The [notes](notes/) contain all three working drafts recorded in [BT-F0](../../banach-tarski/FINDINGS.md), including their diagram source. The incoming file was renamed D0. D1 was recovered from saved source text and D2 reconstructed from the surviving versions. Each file matches its full TeX SHA-256 digest in BT-F0.

| Stage | Surviving artifact | What changed |
| --- | --- | --- |
| D0 | [TeX](notes/D0.tex) `f4869be6bc9d` | Already contains the arithmetic lemma, disk map, countable shift, five pieces and lower bound. |
| D1 | [Recovered TeX](notes/D1.tex) `e32f2d0701ac` | Specified one target per piece, increased the separation and replaced the path argument by a determinant identity. The expansion took five pages. |
| D2 | [Reconstructed TeX](notes/D2.tex) `f5dad975938b` | Two edits to §3 returned the paper to four pages with the calculation intact. |
| R1 | [Release source and PDF](https://github.com/elliotglazer/astra-6-3-math/tree/6dc4d868f17ee2ee4513cd61232f139fc6f5aecf/banach-tarski) | Refined the attribution of the question and specified three TeX passes. |

**How D1 was recovered.** The saved record of adding the expanded review draft preserved the full TeX text before the two shortening edits. The archived copy has 15,125 bytes and SHA-256 `e32f2d0701acb1ad69a60617a2c6babaa27a75521382fd2ee40a63c1efdf6ac4`. Comparing it with D2 isolates the entire revision. The [displayed determinant identity](notes/D1.tex#L211-L217) became a [four-line computation](notes/D2.tex#L211-L214). The [two lines introducing the cap pullback](notes/D1.tex#L281-L287) became [one line specifying the domain](notes/D2.tex#L278-L283). The cap inequalities and the equivalence below them stayed the same.

**How D2 was reconstructed.** The D2 review PDF survived with the recorded digest beginning `126b8f06bb98`. Its first page preserved the intermediate wording, and its last three pages matched R1 in extracted text. Start from the R1 source, replace line 1 by D0 line 1 and lines 44–47 by D0 lines 40–43. In the replacement, change “Larson asked whether” to “Larson discussed whether” as in the rendering. The resulting TeX has SHA-256 `f5dad975938bb3b90fdb67abc559c897b3d264446c36f6d7eb14fb2ee40eb070`, exactly the D2 digest published in BT-F0. With D1 now available, the same reconstruction can be checked by taking lines 1 and 44–47 directly from D1. The two-pass comments in the drafts are historical. Follow R1 for reproduction.

**Historical build check.** An independent rebuild of the recovered D1 source with two pdfLaTeX passes reproduced the five-page PDF recorded in [BT-F0](../../banach-tarski/FINDINGS.md), SHA-256 `f5c0eadf294b9e3f13fec20c0adfebe7dbb30ef6756d723f7cb1c113976aa4a5`. The second pass also reproduced the warning to rerun for updated labels. [BT-F5](../../banach-tarski/FINDINGS.md) documents the return to four pages in D2 and the third pass used to resolve the references in R1.

The PDF digests for D0, D1 and D2 agree with BT-F0. The archive includes the TeX for each draft and omits redundant renderings, third-party scans and build intermediates. The proof outline below is a retrospective guide.

## How the construction avoids orbit choices

**Reduce to two partial covers.** Put $X=B\setminus\{0\}$ and reserve $p=e_3/2$. For $i=1,2$ rotate the $(i,3)$ plane with cosine $a=2-\sqrt3$ and positive sine $\sqrt d$, where $d=1-a^2$. It suffices to find four pairwise disjoint sets $P_1,N_1,P_2,N_2$ missing $p$ such that

$$X=P_i\sqcup R_iN_i\qquad(i=1,2).$$

Allowing unused points makes the disk construction possible. The work of absorbing those points can be deferred until both identities hold.

**Conjugate the coefficients using fractional parts.** Lemma 2 defines, for $r=\sqrt3$,

$$h(t)=\lim_{\mathcal U}\{nt\},\qquad e_n(t)=\{nt\}-h(t),\qquad D_n(t)=e_n(rt)-r e_n(t).$$

The carry in addition of fractional parts takes only two values, so it equals its ultralimit on a member of $\mathcal U$. Subtraction cancels the carry even when $h(t)=1$. This gives additivity modulo $\mathcal U$, and $D_n(rt)=-rD_n(t)$ there. For $t\ne0$, equality $D_n(t)=0$ prescribes at most one integer pair of floors by irrationality. The first floor takes that value only finitely often. Each use of the identities takes a finite intersection for one fixed input. No simultaneous intersection over points of the ball is needed.

**Get a bounded equivariant map.** In coordinates $(x_i,x_3/\sqrt d)$ the rotation matrix has entries in $\mathbb Q(r)$. Conjugation sends $a$ to $c=2+\sqrt3$ and $-d$ to $b^2=c^2-1$. Rescaling the last output by $b>0$ gives a Lorentz boost. The vectors

$$W_n(x)=\big(D_n(x_1),D_n(x_2),bD_n(x_3/\sqrt d)\big)$$

are eventually nonzero for $x\in X$. Their scalar coordinates have ultralimit zero. The useful operation is to **project before taking the limit**. A nonzero $(u,z)$ with $\|u\|^2\le z^2$ goes to $u/z$. Otherwise choose the unit endpoint $v$ with $u\cdot v=z$ and $\det(u,v)>0$. Assign zero to exceptional zero vectors. Lemma 3 and BT-05–BT-07 show that the boost respects this projection. Continuity of the disk transformations then gives $\Phi(R_i x)=T_i\Phi(x)$ and $\Phi(p)=0$.

**Recover the two covers and pay for the centers.** The caps $v_i>\tau$ and $v_i\le-\tau$, where $\tau=b/(c+1)$, are mutually disjoint across the two axes because $\tau^2>1/2$. The increasing coordinate map $s\mapsto(cs+b)/(bs+c)$ sends $-\tau$ to $\tau$. Exactly one cap includes its boundary chord. Pulling back the caps gives the two identities. For the remaining points $Y$ of $X$ after reserving $p$, let $E=\bigcup_{n\ge0}R_1^{-n}Y$. Every strictly positive inverse iterate lies in $N_1$, so $E=Y\sqcup R_1^{-1}E$. The pieces are

$$P_1\sqcup E\sqcup\{0\},\quad N_1\setminus R_1^{-1}E,\quad P_2,\quad N_2,\quad \{p\}.$$

In order they contain $0,R_1^{-1}p,R_2p,R_2^{-1}p,p$. The first two reassemble the first ball. The next two recover the punctured second ball and the singleton translates to its center.

## What the revisions settled

- **Orientation.** [D0 §3](notes/D0.tex#L198-L209) varies the boost continuously from the identity. The two endpoints remain distinct, so the sign cannot change. [D1 §3](notes/D1.tex#L203-L218) strengthens this to equality of the determinants. [D2](notes/D2.tex#L203-L215) and [R1](../../banach-tarski/five-piece-banach-tarski.tex#L203-L215) retain the argument. For the first axis the coefficient of $b$ is $zv_2-u_2=v_1\det(u,v)$. For the second it is $u_1-zv_1=v_2\det(u,v)$. Both simplifications use $z=u\cdot v$ and $\|v\|=1$. Dividing by the positive factor $c+bv_i$ gives exactly the original determinant. Both arguments address the spacelike case.
- **Separation of the targets.** [D0](notes/D0.tex#L69-L72) translated the second labelled ball by $3e_1$. Disjointness alone leaves room for a disconnected piece to meet both balls if labels are dropped. [D1](notes/D1.tex#L73-L77) specifies one target per piece and translates the second ball by $5e_1$. The gap is at least 3 while every source piece has diameter at most 2. [R1](../../banach-tarski/five-piece-banach-tarski.tex#L73-L77) keeps this convention for the lower bound.
- **Optimality.** Four pieces would force a two-plus-two split. Some motion must move the center. On a single interior sphere sufficiently close to the boundary each center-moving image misses a closed hemisphere. Its partner must fix the center and supply a whole closed hemisphere. The other pair then has only an open hemisphere available on that sphere. Neither of those motions can move the center for the same reason. Two open hemispheres miss a common perpendicular direction. The interior radius makes the proof work for both ball conventions. See BT-11–BT-14.

## Status and ways to check

The [release record](../../banach-tarski/RELEASE.md) documents author review. The proof is informal. No unresolved objection to BT-T1 is recorded there. Necessity of the ultrafilter hypothesis and classification of all optimal decompositions remain outside the result.

From the repository root compare the successive TeX sources. All six commands should show differences. The fifth should show exactly the two changes to §3.

```sh
git diff --no-index research/banach-tarski/notes/pre-D0-1.tex research/banach-tarski/notes/pre-D0-2.tex
git diff --no-index research/banach-tarski/notes/pre-D0-2.tex research/banach-tarski/notes/pre-D0-3.tex
git diff --no-index research/banach-tarski/notes/pre-D0-3.tex research/banach-tarski/notes/D0.tex
git diff --no-index research/banach-tarski/notes/D0.tex research/banach-tarski/notes/D1.tex
git diff --no-index research/banach-tarski/notes/D1.tex research/banach-tarski/notes/D2.tex
git diff --no-index research/banach-tarski/notes/D2.tex banach-tarski/five-piece-banach-tarski.tex
```

From `banach-tarski/` run `python verify.py` for integrity and the deliberate corruption test. With the toolchain in BT-R1, `python verify.py --rebuild` checks the three-pass PDF build. These checks concern release files. To verify the research files separately, compare D0 through D2 with BT-F0 and the four earlier files with the digest list above. For a mathematical recheck, start with the exceptional fractional-part limit in BT-03, then follow the determinant sign through the boundary chord and the reserved singleton in BT-06–BT-10.
