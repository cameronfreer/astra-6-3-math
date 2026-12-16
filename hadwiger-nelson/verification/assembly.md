# Assembly of the first transfer papers

These original findings refer to the indicated editions. The [current inventory](papers.md) lists the subsequent revisions. The entries below retain the original identifiers.

## AV-HN

### HP-R2. Post-assembly check of the transfer paper

Author-side check on 12 December 2026. SHA-256 of the assembled files and the records consulted follows.

| File | SHA-256 |
| --- | --- |
| releases/v1.0.0/transfer.tex | 961d8ae3bdc4587a27879313e33c9064d902028274049cebeeb50e43b10c283d |
| releases/v1.0.0/transfer.pdf | 77c441a7a9cc3b8787af3aeae9ebaaac11566c55d24f68ecc9a98ee4d1ab947f |
| research/hadwiger-nelson-core.md | d6c05e68c0ccf5fcf95d3a994dd655d393cc82c534d54c78018bd65052cc5700 |
| verification/planar.md | dab4af6b148f60bd48f593f2bd164b4c56b29029daad41b2eeba5428a5b9a0a0 |
| verification/transfer.md | 6051ec7b11556bcf6deb25ca082933d72c5dac37b70e3cc17ae41059a7c4a2b6 |

**Assembly.** The six body digests in HP-R1 agree with Parts I–VI reconstructed by the splitting rule of the transfer record. In order, all 1,053 inline math bodies agree exactly with the TeX. All 111 displays agree after removing whitespace and separating out equation tags, which also agree. The 44-page PDF contained all 69 named formula labels. The rendered pages 4, 7, 9–10, 14–15, 19, 22–23 and 25–32 were inspected at the relevant claims and estimates. The seven tests of HP-K1 passed again. These comparisons supplement the paper proof.

**Every character.** Pages 7–10, 25–27 and 31–32 preserve HP-A12–A15 and HP-A19. The subgroup basis is obtained by unimodular reduction before extending real phase lifts by rational linearity on its span. The basis itself is rationally independent, so no relation on the physical group is lost. In (12) the untouched coordinate bounds every good suffix projection below in length. In reverse averaging order each new input is a product of an ordinary character and the remaining coordinate character. One retained mixture covers every suffix. The fresh index in (CC21) is averaged over the whole list after freezing the product. Thus the total error is at most $(n-1)\eta+2\epsilon/16+\epsilon/8$, including the bad pairs separately for each test. The unmodified sphere law is common. In (Y6) the same planar estimate precedes the preliminary circle average.

**Domain reading.** On page 26, V §5.1, “any chosen real number with $K(w)\ge v$” presupposes the domain of (CC19). For explicit wording one can use “any real algebraic $w$ in the domain of $K$ with $K(w)\ge v$”. Only $1$ and $x_d=(b^d-b^{-d})/\mathrm i$ are used. Both belong to the fixed algebraic field after adjoining the finitely many generator coordinates. No extension to all physical real inputs or extra hypothesis is required.

**Sizes.** Pages 28–32 give $\log_2 b_{\rm out}\le2^{X^{570}}\le Y_0$ and $Y_0^{100}<h_0$ since $100X^{600}<\lfloor X^{1024}/8\rfloor$. In (Y13) every horizontal term uses a continuation with field operations alone. A single prefix supplies every generator, so a sum stays in a field of degree at most $2^{h_0}$. The product of term denominators gives the bound of HP-A18. Finally $12h_0^3\le2^Z$ and $I^6=2^{6\cdot2^{Z-4}}\le E_2(Z)$ give exactly the two rows on page 4. No blocking issue was found in this scope.

**Time estimate.** The earlier Protocol A planar pass from 10:26:30 to 10:34:58 UTC took 508 elapsed seconds, estimated as 428 review and 80 mathematical elaboration. About 20 additional seconds of the mixed 10:39:05–10:39:37 interval went to HP-R1, estimated as 16 review and 4 elaboration. The remaining activity on other projects is excluded. No separately metered category or token counts are available. The post-assembly check from 11:17:13 through 11:20:09 UTC adds 176 seconds, estimated as 142 review, 14 mathematical elaboration and 20 release preparation. Across these passes the estimated total is 704 seconds, split into 586 review, 98 elaboration and 20 release preparation.

**HP-R3.** The domain change is now incorporated as recorded in [HN-F6](transfer.md). The two applications of the Gram inequality are at $1$ and a real algebraic difference of chord powers divided by $\mathrm i$. For the first application $K(1)$ comes from the chosen event. The second uses the lower bound from the first with the same $K$. Neither argument is chosen as a function of the random word. Thus the common line test and (CC21) still give (P1) on the requisite list. This resolves the only suggested qualification in HP-R2. The lower bound on lengths, retained mass and cap are unchanged in the overlapping-plane and horizontal-slice uses. The recheck of transfer VII with the separate geometry paper is below.

## AV-PL

### Initial assembled candidate

The comparison covers the author manuscripts in releases/v1.0.0 and the application of the transfer theorem to PL-C1 through PL-C3. It does not independently establish the inverse theorem inside the transfer paper.

### Changes needed in the planar manuscript

Line numbers refer to the TeX identified below. The first three items correct inconsistent instructions in the excerpts. The SM proof and the PL supplement already contain the required replacements.

**PF1. TT introduction, line 595, p. 37.** Delete the identification $N_0=N'$ of SM. Use the following text.

> In TT and in the roles of $N$ in O and AA, use the protected $N_0$ of (SC6) and SM §4. Its area is below $\eta$ and it satisfies the sample conditions. The filling argument starts with the original $N$ of (SM9). Only after the actual fillings do we obtain $N'$ of (SM14).

The area estimate $10^{-8}$ on $N'$ does not supply the angular area or the sample traces. Substitution of $N'$ would also put the angular inputs after the fillings that need them. SM §4 and PL-A5 already give the correct order.

**PF2. M §§4–6, lines 278, 294–295, 299 and 314, pp. 14–17.** The excerpt omits (M15) but still states that every connected midpoint component has diameter below $1.95$ using one map at every target. In SM the implication at a fixed scale is conditional on goodness there. Keep the spindle construction and the polygonal argument. Suggested text for the start of §5, up to the spindle formula, is

> Fix a short scale in SM §6. The connected components of the inverse image of each edge midpoint are finite polyhedral sets and hence path connected. Their diameters are below $1.95$ by the definition of shortness. For the spindle used in SM §6 to prove that more than half the scales are short, take the origin and tips

Keep the description through the coordinate differences, replacing the last three sentences of line 295 with “SM §6 translates this spindle by at most $0.005$ in the disk of a common record.” At line 299 work for all $z$ in the inner square and after the exact crossing say “The dominant label is excluded at $z$ if $z\notin N'$ and the scale is good for $z$. SM §6 selects a common label on more than $n/10$ short scales before choosing such a scale for each $z$.” End line 314 with “This gives the contradiction in SM §6.” Drop the references to (M1) and (M15) also in the introduction. The common record and the second pigeonhole in lines 219–222 and PL-A18 supply both quantifiers.

**PF3. Forest and variance.** At line 179 cite TT §1 and PL-A11 for the margins in place of the omitted TT §4. At line 182 cite PL-A5 for the rectangle test. The selected excerpt of SC §1 defines the test but omits its proof. At line 702 replace the old $m=2$ application with “In SM use five ordered families and $s=r/4$. Exclusion is required at good indices for each target, as in SM §§4–5.” The full forest at a pole within $r/32$ works on the whole $s$-ball since $r/32+r/4+\sqrt2h<r/2$ by (SM3). The smaller $r/8$-ball of SM §4.1 suffices for the common component comparison.

At line 679 replace (SC3) by (SM4) and omit the reference to (SC3) at line 644. At line 684 replace the text beginning “In the filling lemma” through the end of the paragraph with “SM §§4–6 use the original $N$ and all the chosen scales for the filling argument.” The single-scale contradiction cited there comes from a different area selection. At line 685 cite PL-E1 for the grid-line modulus in place of M §4.

The excerpts also omit M §7. In place of the references at lines 233 and 979 cite PL-E1–E4 and insert at (M12) the following finite decision argument.

> Translating the averaging squares changes the bounded variance integral by at most a constant times the relative area of the symmetric difference. Thus $V_h$ is continuous with a known modulus. The retained closed rational mesh squares are exactly those containing a rational point with $V_h>v_*$. Real comparisons and these existential tests are arithmetical. Use the mesh over $Q^{+2}$ in SM.

**PF4. Shell references.** At line 244 replace “this improves (23) to” by “this gives”. At line 246 replace the final reference to (5) and (23) by “Conditional on a positive projected radius the planar direction is uniform by rotation invariance. At zero radius both values agree. See Part III §3 of the transfer paper.” Only the planar bound is needed. At the beginning of B §4 identify (CC1), (CC24) and Theorems 1 and 2 as references to the companion paper. Add “Write $I_{ij}=1_{i=j}$ and $L_{ij}=(5I_{ij}-1)/4$ for colour labels, as in its Part I.” The concluding sentence at line 275 can call the near-unit object the auxiliary shell. It is a test on all assignments.

**PF5. Missing claim identifiers.** The supplement starts at PL-A1, yet lines 971–974 refer to PL-C1–C3 and line 981 refers to a baseline above. Introduce the supplement with “PL-C1 is (SM15) for every finite rectangular step colouring, PL-C2 is (SM16) and the shell certificate in B §4, and PL-C3 is the claim for (CC24) in SM after (SM1). The linked verification record identifies the versions used for the computational checks.” Remove “The baseline above fixes both code and mathematical statements.” The cover link to verification/releases.md had no local target at the time of inspection. Include the register when assembling the release.

### Checks and remaining scope

The ten research sources and the PL record agree with the earlier reviewed texts after line-ending normalization. All 179 displays, including the 123 tags, and 2,472 inline formulas in the selected source agreed in order with the assembled TeX after whitespace and display-wrapper normalization. This check includes the incorrect equality in PF1 originating in the new introductory prose. All 444 and 205 internal destination references in the respective 73-page and 44-page PDFs resolved. Rendered spot checks covered the openings, the shell, the affected M, TT, SC and I pages, and the supplement.

The shell formulas agree with Part VII §2 of the transfer paper. The local assignment margin exceeds $215/128-1=87/128$. The ordered matrices in (B11) give $g=3/4$ and radial margin $1/4-(4/5)(3/64)=17/80$. This is a direct proof of (3) in transfer I §2, so no adjustment to $z$ is needed. With $W>0$, the reciprocal-gap test permits $u=2^{q-6}$ since $3/(4W)\ge64r$. At $n=2$ the vertical block is empty. Transfer I and VI use the same $h_0=2^{\lfloor Z/8\rfloor}$, and the smaller graph is covered by (CC24). Its size and description bounds give PL-C3 since $\log_2 Z\le1024 L<T_6$. The companion theorem does not require its Part VII example. I found no further loss affecting this implication after the corrections above.

### Reviewed SHA-256 values

| File | Digest |
| --- | --- |
| plane.tex | ba5fd4bca8ae23caee69ee44ff9d22c646272e081137c1066350795e1b27363d |
| plane.pdf | f2e902a57cf497ee2271d4c623f135b382a86ce1208576b2e75dc8e0b325be02 |
| transfer.tex | 961d8ae3bdc4587a27879313e33c9064d902028274049cebeeb50e43b10c283d |
| transfer.pdf | 77c441a7a9cc3b8787af3aeae9ebaaac11566c55d24f68ecc9a98ee4d1ab947f |

This pass ran on 12 December 2026 from 11:17:08 to 11:21:08 UTC. Elapsed time was 240 seconds on one agent. The estimated activity split was 158 seconds of mathematical and textual review, 46 seconds of mathematical repairs and 36 seconds of assembly and link checks. No repository changes were made.

### Resolution in the final papers

The five mathematical and cross-reference corrections are present. I found no remaining mathematical conflict in those passages or their uses in PL-C1–C3.

* **PF1 resolved.** TT p. 36 supplies the protected $N_0$ of (SC6) for O and AA. SM §4, SC §3 and PL-A5 consistently keep the original $N$ for the fillings. The larger $N'$ first enters after actual fillings.
* **PF2 resolved.** M p. 15 takes a short scale. SM §6 and PL-A18 supply the common record, the spindle with translation allowance $0.005$, then a single dominant label on more than $n/10$ short scales. That leaves an index good for each target before the four-colour contradiction.
* **PF3 resolved.** The variance test now covers $Q^{+2}$ and uses strict rational witnesses by continuity. SM §4 cites the rectangle and margin proofs. SC uses (SM4) and no longer infers a contradiction from just one scale. I p. 43 uses five families and distinguishes the $r/4$ and $r/8$ radii. The ball inclusion follows from (SM3) and the good-index restriction is explicit.
* **PF4 resolved.** B §§1, 4 now specify the projection argument, label convention and companion references. The shell matches transfer VII §2 with $g=3/4$, Fourier margin $17/80$ and $1/u=64r$. The smaller graph in transfer I and VI uses exactly the height parameter in SM, with empty vertical block in dimension two.
* **PF5 resolved in the text.** The supplement p. 60 defines the three claims and identifies the source of the replay versions. The separate cover link still requires verification/releases.md in the release tree. That file was absent locally at this check.

All 179 planar displays and 127 transfer displays retained the same tags and mathematical contents as in the preceding review. The 451 and 205 internal PDF destination references respectively resolved. Rendered spot checks included the changed passages and the shared shell.

| Reviewed file in the release | SHA-256 |
| --- | --- |
| plane.tex | c8845a4fffba72bba2102acda1295bfc0adf3e5c0ee70afb318f59c3ead3ef67 |
| plane.pdf | 1a0a17da00ede882295f5a399feb25a780525d246eebcd94c6066b4a59fbe085 |
| transfer.tex | 7bc292f43c2e749d97e50910c70083a97a44e959e6c490ed4d121cb9ce25c14f |
| transfer.pdf | 8628a320dcb347846832b8d3d5b4fd88ce2f4d894e55bd2118a9d47d8bf2c987 |

Additional review ran from 11:26:03 to 11:26:57 UTC on 12 December 2026. The 54 seconds split approximately into 39 seconds of mathematical and textual review, 15 seconds of assembly and link checks and zero seconds of new mathematical repairs.

## AV-RG

**R2-A · 12 December 2026.** I read the assembled [two-layer transfer](https://github.com/elliotglazer/astra-6-3-math/blob/hadwiger-nelson-v1.0.0/hadwiger-nelson/releases/v1.1.0/radicals.pdf) against [RG-A1–A23 and RG-F1–F6](radicals.md). The cover, abstract, reader's guide, table in I, Theorems 1 and 2, (Y5) and VII have distinct scopes. The list used to retain configurations in II can grow with the probe field. The estimate in I uses the pair construction of III and VI. The certificate enters that argument only through the gap bound on periodic tables. The graph bound therefore remains uniform in $n,u$. The result for real sites carries the hypotheses in I §2.

I rechecked IV §5 through V §1 with the common denominator chosen before the field size, including degree one of the algebra, reducible quadratic input, complex idempotents and $D=2$. I checked the orders in the two-basepoint walk, the two losses in the midpoint count and the passage from the per-coordinate lower bound to the common upper bound in V §§2–3. No use of group closure for the rational tag list remains. The new frequency cap was substituted into (9), the suffix construction, the rational circle sample, (RG5)–(RG7) and the dyadic isolation estimate. The integer sampling witnesses and inward rounding in VI §3 also cover the repeated replacements with one arithmetical predicate.

I checked the angular units and signs in (RG8)–(RG9) against the verifier, recomputed the gap and grid in VII §1, and checked the use of (SM16) against the unchanged R1 plane PDF and the estimates at (B8)–(B11). The width of the near-unit annulus is used only to prepare the local test. I checked the two drawings against their point and edge data, including the translated heights in VII §3. Changed callers of the numeric validators are covered by the full replay. The earlier R1 verdicts remain bound to R1. The later spatial and other working proposals are outside R2.

The additional author-side checks covered the progression with rational tags, the pair construction, then the new all-length inverse estimate and the strengthened progression. Their mathematical findings and the versions they concern are in RG-F1–F4. I rechecked the changes after those passes. The released paper is 54 pages. The comparison with the mathematical source found all 1,823 inline expressions and 173 displays, with 100 equation tags. The PDF check covered 263 link annotations including 18 distinct URIs, internal destinations and paths in this repository. The external web resources are comparison links. The PDF was rendered for layout inspection. These are transcription and assembly checks.

| File | SHA-256 |
| --- | --- |
| [Manuscript](../research/hadwiger-nelson-radicals.md) | 6366a09d83c8531ac2a8f4286b686d75818f12e074c1daef3c5e6f648273c8d2 |
| [TeX](https://github.com/elliotglazer/astra-6-3-math/blob/hadwiger-nelson-v1.0.0/hadwiger-nelson/releases/v1.1.0/radicals.tex) | f7a83dcf130b96bbb683d6d807d426136d56ce296ae7eaf86a1c8b0f29fab18a |
| [PDF](https://github.com/elliotglazer/astra-6-3-math/blob/hadwiger-nelson-v1.0.0/hadwiger-nelson/releases/v1.1.0/radicals.pdf) | 2ca016e9b3414330102fc2c49b10333e791026b53c4ac8d9be6d96f3e6aeb0d9 |
| [Compiler](../scripts/hn_radicals.py) | 7e7be90f569f1b6962681332718b2748106a87c430f48742040e5500922c2475 |
| [Finite checks](../scripts/check_hn_radicals.py) | df5a926f2cfe699a1b5ed78179c4177a066f29ba33ec4e0f142c0873634153e4 |
| [Tests](../scripts/test_hn_radicals.py) | 7fcf6eb937b6f89e32c02d8fd36506ab6862ce5813aef16ee22da95901093935 |

The [R2 record](editions.md#v110) binds the rest of the checked files. This is **Protocol_A tracked author verification** of RG-C1–C6. No known required mathematical or source check remains unresolved within those claims.
