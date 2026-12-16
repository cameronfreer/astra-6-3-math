# Five pieces from a single free ultrafilter

Research history through 16 December 2026 · Version 1.0.0 · 4 pages

[Released paper](../../banach-tarski/five-piece-banach-tarski.pdf) · [TeX](../../banach-tarski/five-piece-banach-tarski.tex) · [Original draft](notes/D0.tex) · [Proof checks](../../banach-tarski/VERIFICATION.md) · [Version history](../../banach-tarski/FINDINGS.md)

## What the question required

The [MathOverflow question and replies](https://mathoverflow.net/q/506055) distinguish two assumptions. Extending filters to ultrafilters would supply many choices of ultrafilter. The question taken up here, raised in the replies by Glazer and Larson, is whether **one specified free ultrafilter on the natural numbers** suffices. The project added Robinson's optimal piece count to that target. See [BT-T1](../../banach-tarski/PROJECT.md) and the source entries S-K, S-R and S-TW in the [inventory](../../banach-tarski/VERIFICATION.md).

Theorem 1 gives a uniform definition in ZF for every such $\mathcal U$ and either the open or the closed ball. Its five nonempty pieces reassemble into two labelled copies. A similarity handles any positive finite radius. The lower bound is a theorem of ZF and allows reflections. The upper bound is conditional on the input. Definability here does not give a terminating membership test or construct the ultrafilter.

## What survives of the development

This archive accompanies [the first tagged release, 12 December 2026](https://github.com/elliotglazer/astra-6-3-math/tree/bt-v1.0.0/banach-tarski). The [notes](notes/) contain the original incoming TeX file, renamed D0, and a digest-verified reconstruction of D2. Both include the diagram source. The SHA-256 prefixes below match the full TeX digests in [BT-F0](../../banach-tarski/FINDINGS.md).

| Stage | Surviving artifact | What changed |
| --- | --- | --- |
| D0 | [TeX](notes/D0.tex) `f4869be6bc9d` | Already contains the arithmetic lemma, disk map, countable shift, five pieces and lower bound. |
| D1 | [BT-F2, BT-F3 and BT-F5](../../banach-tarski/FINDINGS.md) | Changed the placement of the targets and replaced the continuous path argument by a calculation. The expansion took five pages. |
| D2 | [Recovered TeX](notes/D2.tex) `f5dad975938b` | Returned to four pages with the calculation intact. |
| R1 | [Release source and PDF](https://github.com/elliotglazer/astra-6-3-math/tree/6dc4d868f17ee2ee4513cd61232f139fc6f5aecf/banach-tarski) | Refined the attribution of the question and specified three TeX passes. |

**How D2 was recovered.** The D2 review PDF survived with the recorded digest beginning `126b8f06bb98`. Its first page preserved the intermediate wording, and its last three pages matched R1 in extracted text. Start from the R1 source, replace line 1 by D0 line 1 and lines 44–47 by D0 lines 40–43. In the replacement, change “Larson asked whether” to “Larson discussed whether” as in the rendering. The resulting TeX has SHA-256 `f5dad975938bb3b90fdb67abc559c897b3d264446c36f6d7eb14fb2ee40eb070`, exactly the D2 digest published in BT-F0. Its two-pass build comment is historical. Follow R1 for reproduction.

The earliest recovered source already solves the problem. We have no earlier mathematical notebook establishing the order of discovery. D1 is represented only by the release record. The D0 and D2 renderings were checked against BT-F0 and omitted here as redundant with the sources. The proof outline below is a retrospective guide. The archive omits third-party scans and build intermediates.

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

- **Orientation.** [D0 §3](notes/D0.tex#L199-L213) varies the boost continuously from the identity. The two endpoints remain distinct, so the sign cannot change. [D2 §3](notes/D2.tex#L205-L215) and [the release calculation](../../banach-tarski/five-piece-banach-tarski.tex#L205-L215) prove equality of the determinants. For the first axis the coefficient of $b$ is $zv_2-u_2=v_1\det(u,v)$. For the second it is $u_1-zv_1=v_2\det(u,v)$. Both simplifications use $z=u\cdot v$ and $\|v\|=1$. Dividing by the positive factor $c+bv_i$ gives exactly the original determinant. Both arguments address the spacelike case.
- **Separation of the targets.** [D0](notes/D0.tex#L69-L73) translated the second labelled ball by $3e_1$. Disjointness alone leaves room for a disconnected piece to meet both balls if labels are dropped. In [R1](../../banach-tarski/five-piece-banach-tarski.tex#L73-L80), at $5e_1$ the gap is at least 3 while every source piece has diameter at most 2. This also makes the intended lower-bound convention unambiguous.
- **Optimality.** Four pieces would force a two-plus-two split. Some motion must move the center. On a single interior sphere sufficiently close to the boundary each center-moving image misses a closed hemisphere. Its partner must fix the center and supply a whole closed hemisphere. The other pair then has only an open hemisphere available on that sphere. Neither of those motions can move the center for the same reason. Two open hemispheres miss a common perpendicular direction. The interior radius makes the proof work for both ball conventions. See BT-11–BT-14.

## Status and ways to check

The [release record](../../banach-tarski/RELEASE.md) documents author review. The proof is informal. No unresolved objection to BT-T1 is recorded there. Necessity of the ultrafilter hypothesis and classification of all optimal decompositions remain outside the result.

From the repository root compare the original and final sources with `git diff --no-index research/banach-tarski/notes/D0.tex banach-tarski/five-piece-banach-tarski.tex`. A difference is expected. From `banach-tarski/` run `python verify.py` for integrity and the deliberate corruption test. With the toolchain in BT-R1, `python verify.py --rebuild` checks the three-pass PDF build. These checks concern release files. To verify the recovered files separately, compare their SHA-256 digests with BT-F0. For a mathematical recheck, start with the exceptional fractional-part limit in BT-03, then follow the determinant sign through the boundary chord and the reserved singleton in BT-06–BT-10.
