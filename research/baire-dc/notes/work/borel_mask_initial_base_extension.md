# Borel-mask quotients over arbitrary full initial stages

18 October 2026. Author-complete proof submitted for independent review.

This note extends the all-Borel-mask quotient theorem to arbitrary full initial stages and arbitrary set-ordinal iteration lengths. The relative quotient has precaliber omega_1 without a cardinality restriction on the tail. A separate factorization gives the exact obstruction for an arbitrary complete subalgebra of the initial stage.

## Statement and pinned inputs

Let P_lambda be the finite-support iteration of full ordinary Hechler forcing of set-ordinal length lambda. At coordinate gamma let d_gamma be its canonical real. Add a full terminal Hechler real b and put

    B=RO(P_lambda*H_b^full), A_delta=RO(P_delta), delta<=lambda.

Assume A_delta forces that (gamma_j:j<omega) is a sequence of distinct coordinates in [delta,lambda). In particular the chosen tail must contain infinitely many coordinates. Let h:omega^omega -> 2^omega be an A_delta-name for a total Borel map, interpreted by its Borel code in further extensions. Define

    N_gamma=min{N: for all n>=N, d_gamma(n)<=b(n)},
    x(j)=N_(gamma_j) mod 2, y=x XOR h(b),
    C_y=<y>_complete, E_delta=<A_delta,y>_complete.

The cutoffs are total because the terminal step is full Hechler forcing. All subalgebras below are the specified actual complete subalgebras of B.

**Theorem 1.**

1. y is full-support Cohen over the A_delta-extension, and E_delta is the specified complete embedding of A_delta*Cohen_y.
2. E_delta forces B/E_delta to have precaliber omega_1, hence to be Knaster. Here precaliber omega_1 means that every uncountable family contains an uncountable centered subfamily.
3. If A_delta forces |[delta,lambda)|<=2^aleph_0, then E_delta forces B/E_delta to be sigma-centered.
4. C_y forces B/C_y to be Knaster. If the fixed ground poset A_delta is sigma-centered and the tail-size hypothesis in item 3 holds, this absolute quotient is sigma-centered. In particular |lambda|<=2^aleph_0 in the ground model suffices for the sigma-centered conclusion.

No countability of delta, cofinality of lambda, countable capture of the selected coordinates, or restriction on arbitrary bound names is used in items 1-2. The selected sequence itself is countable and A_delta-old.

Pinned inputs from this project:

* `all_borel_terminal_mask_quotient.md`, SHA-256 `94484BBFF51DAD1F04A51B82E8D8BDBEF1530F4112C610939241CB98859D5483`, finite unavoidable-output sets, their persistence, and projectivity. Its genericity input is replaced by the direct proof below.
* `raw_cutoff_parity_cohen_quotient.md`, SHA-256 `C60726D73896C57B8D100C930FD3FC8FDC84CCE99C6F6F3D3E3D9A6F7B7F8BCF`, actual finite raw-cutoff preparation and marker insertion.
* `dense_two_cutoff_factor_normal_form.md`, SHA-256 `F48DF15701CFBE13BBB52BD4B738F4B4C636B4CEF5194DD0763E00732E0ABB49`, fixed finite-length stem normalization with arbitrary predecessor names. Only this normalization is used; its separate fresh-coordinate cutoff construction is not needed.

The local arguments needed from the last two sources are restated below to check their use at arbitrary ordinal lengths.

## Local preparation at any ordinal length

Work in M=V[G_(A_delta)]. The actual quotient B/A_delta is the full tail iteration on [delta,lambda), followed by its full terminal Hechler step. The selected coordinates and h are fixed objects of M.

Use actual conditions q=(p,u,F), where p has finite explicit tail support, u is an actual finite terminal stem, and F is a total preterminal bound name. Each explicit component has an actual finite stem and a total name for its bound. The Hechler order constrains newly appended stem entries; a stem need not dominate its own bound.

For each fixed finite L, decided explicit stems of length at least L form a dense presentation of the tail iteration. The proof is induction on its ordinal length. At a successor extend the last component's stem to length at least L, strengthen its predecessor to decide that finite stem, and apply the induction hypothesis to the predecessor. At a limit the finite support is bounded, so reduce to an earlier stage. Earlier strengthening preserves all decisions already made. This argument works at every set ordinal and introduces only finitely many explicit coordinates into the final condition. Bounds may have arbitrary hereditary dependencies.

Densely take L=|u|>=1, make all explicit tail stems have length at least L, and enlarge F pointwise above every d_(gamma_j) whose selected coordinate is explicitly in p. Write

    D_q={j:gamma_j belongs to supp(p)},
    k_q(j)=max({n+1:n<L and p(gamma_j).stem(n)>u(n)} union {0}),
    sigma_q(j)=k_q(j) mod 2.

Then q forces N_(gamma_j)=k_q(j) for j in D_q. The prefixes determine every violation below L, and the terminal bound forbids violations at or above L. No assertion is made that F has only the displayed dependencies.

If J is finite and contains D_q, one may impose any chosen raw parities on J minus D_q without extending u. Insert at each fresh selected coordinate a length-L zero-bound stem. The all-zero stem realizes cutoff zero; the stem with u(0)+1 at position zero and zeros elsewhere realizes cutoff one. Enlarge F by the newly selected canonical reals. Predecessor prefixes only strengthen; retained later stems are unchanged, so arbitrary later bound names cause no new finite inequality. This establishes marker insertion at arbitrary ordinal length.

## Unavoidable finite mask outputs

For finite u and finite D subset omega, compute in M

    S(u,D)= intersection over g in (omega^omega)^M of
            {epsilon in 2^D:(u,g) permits h(b)|D=epsilon in H^M}.

The pinned all-Borel proof establishes:

* S(u,D) is finite and nonempty.
* There is G(u,D) in M such that (u,G(u,D)) forces h(b)|D in S(u,D).
* In every forcing extension N of M, each epsilon in S(u,D) remains possible below every full H^N condition (u,F), including new F in N; the old excluding bound G(u,D) still excludes all outputs outside S(u,D).
* If D subset J are finite, restriction maps S(u,J) onto S(u,D).

For clarity, persistence has no same-omega_1 hypothesis. An old countable Hechler antichain deciding the finitely many outputs is coded by one old real. Existence of a new bound making (u,F) incompatible with every antichain member assigned epsilon is analytic in that code. Analytic absoluteness supplies an old witness if any new witness exists. The same argument first preserves the antichain's maximality in full H^N. Its output still evaluates the old Borel map because the canonical Hechler real and the Borel code are unchanged. This is the entire forcing-extension input used here.

## Direct Cohen embedding, without short-factor capture

Let U in M be a dense open set of finite Cohen conditions, and let q be raw-prepared as above. Choose epsilon_D in S(u,D_q). Choose tau in U extending sigma_q XOR epsilon_D, and enlarge its finite domain J if needed to contain D_q. By projectivity choose epsilon in S(u,J) extending epsilon_D.

Insert every newly requested marker j in J minus D_q with raw parity tau(j) XOR epsilon(j), retaining u and enlarging F. The old raw parities agree with tau XOR epsilon on D_q. Thus the resulting actual condition fixes x|J=tau XOR epsilon.

In every preterminal generic extension N of M through its preterminal condition, persistence says (u,F) has a positive full-Hechler extension forcing h(b)|J=epsilon. Equivalently, the actual tail-plus-terminal condition has a positive Boolean extension forcing that finite output. It forces y|J=tau. Consequently below every actual condition there is an extension making y meet U.

This proves Cohen genericity over M. Every finite y-pattern is positive: start with empty preterminal tail support and any length-one terminal stem, then apply the same construction to that prescribed pattern. Thus the embedding has full support. Transporting this M-proof through the initial-stage factorization gives the specified complete algebra E_delta=A_delta*Cohen_y. No boundedness of the selected sequence inside lambda is required.

## Exact finite clopen projection

Further enlarge each raw-prepared q's terminal bound by G(u,D_q), without adding support or extending stems. Call these conditions prepared. Set

    P_q={z in 2^omega:z|D_q XOR sigma_q belongs to S(u,D_q)}.

This is a nonempty clopen Cohen value. In M, with K_y=E_delta/A_delta, the exact upper projection is

    pi_(K_y)(q)=P_q.                                      (1)

The excluding bound and its persistence give q<=P_q. Conversely any positive Cohen value below P_q contains a finite cylinder [tau] whose domain J contains D_q. Select epsilon in S(u,J) extending tau|D_q XOR sigma_q. The marker-insertion and persistence argument just given makes q compatible with [tau]. This proves (1).

The final positive extension may introduce more coordinates or longer stems. That causes no circularity: all requested raw parities were fixed before the finite mask output was sought. Equation (1) is proved only after the Cohen embedding, so the projection argument does not assume its own genericity conclusion.

## Precaliber and the sigma-centered special case

Work now in M[y]. Consider an uncountable family of surviving prepared conditions. Thin it to common values of (u,D_q,sigma_q), since there are only countably many such triples. Apply the Delta-system lemma to their finite explicit tail supports, and thin further so their actual finite stems agree at every coordinate of the finite root. There are countably many possible stem assignments on that root.

Every finite subfamily then has the following common extension. Unite its supports, retain the unique stems outside the root and the common stems on the root, and take finite maximum bounds at shared coordinates. In increasing coordinate order this is a legitimate preterminal common extension; arbitrary bound dependencies impose no restriction on unchanged stems. Retain u and take the maximum of the terminal bounds.

The merged condition is prepared, has exactly the common selected set D and pattern sigma, and still includes G(u,D). Its projection by (1) is the same P_q as every input. Since the inputs survive, that value is in the actual K_y-generic filter. Hence the merged condition also survives. The thinned family is centered.

The surviving part of a ground dense presentation is dense in a complete quotient, by projecting a maximal antichain of prepared refinements below a representative. For a general uncountable quotient family choose such refinements. If one refinement repeats uncountably often it witnesses centeredness directly; otherwise apply the preceding argument to uncountably many distinct refinements. This proves precaliber omega_1 for the whole quotient, including families selected in M[y].

If the tail has cardinality at most the continuum of M, choose in M a countable family Z of total finite-stem assignments on its coordinates realizing every finite assignment. To construct it, inject the coordinates into 2^omega, separate finitely many assigned coordinates by a common binary prefix length, and assign stems to the finitely many resulting prefixes. There are countably many such finite maps. Label prepared conditions by (z,u,D,sigma), where z matches their explicit stems. The same finite merge proves that every surviving label class is centered. Thus the quotient is sigma-centered under the stated tail-size hypothesis.

## Absolute single-Cohen quotient

Because E_delta is the specified product of A_delta and the fixed countable Cohen presentation, in the C_y-extension E_delta/C_y is the fixed old poset A_delta, up to forcing equivalence. It is not a recomputed Boolean algebra.

That fixed poset has precaliber omega_1 in the C_y-extension. Indeed the ground iteration has a dense actual-stem presentation by finite supports. Apply the same Delta-system/root-stem argument to any uncountable family of those old conditions in the extension, and merge each finite subfamily by maximum bounds. A finite family of old conditions and its ground common-extension witness are unchanged. The ground dense presentation remains dense in the fixed poset.

Consequently B/C_y factors as a Knaster poset followed by a forced Knaster quotient, proving Theorem 1(4). Here only the usual two-step preservation of Knaster is needed. One direct proof: for an uncountable two-step family (p_alpha,q_alpha), some first-step condition forces that uncountably many p_alpha belong to the generic filter. In that extension choose an uncountable linked family of the corresponding q_alpha. For uncountably many possible indices, choose first-step conditions forcing membership in this linked family. Thin those conditions by the first step's Knaster property; pairwise compatibility then gives compatibility of the original two-step conditions. The initial assertion about uncountably many active p_alpha follows from ccc: if their generic index set were forced countable everywhere, a countable antichain and ground bounds for its countable names would bound all possible indices, a contradiction.

Under the additional hypotheses for sigma-centeredness, the old centered cover of A_delta persists after Cohen forcing and the second quotient is sigma-centered by the preceding section. Two-step sigma-centeredness follows by densely deciding the second cover index and pairing it with the first cover index. If |lambda|<=2^aleph_0 in V, the same universal stem-assignment construction gives the old centered cover of A_delta, and the old injection of the tail into 2^omega remains an injection after A_delta forcing. This verifies the stated sufficient cardinality condition.

## Exact criterion for an arbitrary complete subbase

Let R be any complete subalgebra of A_delta, retain the A_delta-old data and the actual real y from Theorem 1, and put E_R=<R,y>_complete. The map h and the selected sequence need not be R-old: the independence of y from all of A_delta already gives the specified product embedding over R. No chain condition for the quotient A_delta/R is assumed. In an R-extension M_R let

    Q=(A_delta/G_R) as the fixed quotient poset in M_R.

**Theorem 2.** R forces that

    Cohen_y forces [B/E_R is Knaster iff Q was Knaster in M_R].  (2)

If A_delta forces the tail-size hypothesis of Theorem 1(3), then R likewise forces

    Cohen_y forces [B/E_R is sigma-centered
                    iff Q was sigma-centered in M_R].         (3)

In particular (2) is not an unconditional good-quotient theorem for arbitrary parameter bases. The right side is a property of a fixed quotient before the new Cohen real.

To prove this, Cohen genericity over A_delta identifies E_delta with A_delta times Cohen_y and E_R with R times Cohen_y. In M_R[y], the quotient E_delta/E_R is precisely the fixed Q, while the remaining quotient B/E_delta is forced Knaster. Thus

    B/E_R = Q * (the quotient B/E_delta),

up to the specified complete factorization. If Q is Knaster after y, two-step preservation proves the total quotient Knaster. Conversely Q is a complete factor of that total quotient, so Knasterness of the latter implies Knasterness of Q. The same argument applies to sigma-centeredness when the last quotient is sigma-centered; complete factors inherit sigma-centeredness by projecting a centered dense cover.

It remains to compare the fixed Q before and after Cohen forcing. Countable forcing preserves and reflects Knasterness of any fixed old poset. Here is an explicit proof using its countable dense presentation C.

For preservation, work below a Cohen condition forcing a sequence of omega_1 distinct members of Q. For each index choose a stronger member of C deciding that member of Q. One common deciding condition occurs uncountably often. Its decided values are distinct. Apply the old Knaster property to those values. That one condition forces that the chosen uncountable ground subfamily is linked. Repeating below any initial condition proves preservation.

For reflection, take an old uncountable family X with no uncountable linked subfamily. If a Cohen condition forced an uncountable linked Y subset X, the possible members of Y are the union, over countably many stronger c in C, of the old sets

    X_c={x in X:c forces x in Y}.

At least one X_c is uncountable: if they were all countable their old countable union would contain every possible member of Y. For x,x' in X_c the same c forces their compatibility in the fixed poset. Compatibility of two old conditions in a fixed old poset is absolute, so X_c is an old linked family, a contradiction. This reflection uses countability; no reflection assertion for arbitrary ccc forcing is made.

An old countable centered cover plainly persists for a fixed poset. Conversely, if a Cohen condition forces a countable centered cover (H_n) of Q, the ground sets

    Q_(c,n)={q in Q:c forces q in H_n},

for stronger c in the countable dense presentation and n<omega form a countable cover of Q. Each is centered: any finite members are forced by the same c to have a common extension in the fixed old Q, so such an old extension exists. Thus countable forcing also reflects sigma-centeredness of fixed posets. This proves (2)-(3) with exactly the stated meanings.

## A bounded actual obstruction to arbitrary-base conclusions

The obstruction in Theorem 2 already occurs inside a two-stage initial segment. Assume d^V=omega_1, for example CH. Let

    A_2=RO(H_a*H_v^full),
    R=the specified old terminal copy RO(H_v^V) inside A_2.

The retained terminal-gap proof establishes that R is complete and R forces A_2/R nowhere Knaster. See the earlier terminal-gap note (not included), Sections 2-4, [source identifier omitted]. Its argument constructs a gap in V[v] from a ground dominating scale and shows the earlier Hechler real a fills it; Knaster forcing preserves that gap. The proof uses d^V=omega_1, not an unconditional gap assertion.

Continue the iteration to, for example, lambda=omega, add its new full terminal b, and choose fixed distinct markers gamma_j=j+2. Take h=0. These data are already R-old. Then E_R/R is the specified Cohen factor generated by the raw cutoff real y=x, yet E_R forces B/E_R not Knaster by (2). The old obstruction survives countable Cohen forcing in the fixed quotient Q and remains a complete factor.

This is an actual counterexample to an unconditional theorem over arbitrary bounded parameter bases. It is not a counterexample to the single-Cohen quotient property: the base E_R also contains the old terminal Hechler algebra R. Theorem 1 still gives a good quotient over the full initial A_2 together with y, and a good absolute quotient over C_y alone.

## Parameter capture and the remaining repair issue

For a pure full finite-support Hechler iteration P_lambda with cf(lambda)>omega_1, every name for an omega_1-sequence of ordinals is captured by some full initial stage P_delta, delta<lambda. Each ordinal entry has a countable deciding antichain because P_lambda is ccc. Each condition in those antichains has countable hereditary coordinate support: use countable deciding antichains for its real-valued bounds and close under predecessor dependencies, a countable union of countable sets. The union for omega_1 entries has cardinality at most omega_1, hence is bounded below lambda. Taking delta above this union retains the names and their evaluations in the complete initial segment.

Thus the extension to uncountable full initial bases removes a real local limitation for parameter capture of this size: once such a parameter is in P_delta, every endpoint of the displayed Borel-mask class over A_delta has a Knaster quotient, regardless of the cardinality of the remaining tail. The theorem does not require replacing that base by a countable one.

At lambda=omega_1 such bounded capture fails in general. The sequence of all canonical d_gamma, encoded as an omega_1-sequence of ordinals, is not contained in any earlier P_delta-extension. Capturing the countable data h and (gamma_j) does not capture an unrelated omega_1-sequence parameter. Nor does the preceding capture statement cover parameters depending on the extra terminal b.

These results do not prove the repair invariant through subsequent amalgamations or arbitrary chains of mixed cores. In particular they provide no classification of all relative Cohen factors, no closure theorem for those new stages, and no proof that a direct union of individually complete terminal envelopes is regular in the ambient recomputed terminal algebra. The existing correct-limit and parameter obstructions remain relevant: `weaker_repair_invariant.md`, SHA-256 `A6BC9DE7C46A03E88D449855A480535BD9F0B74E79755C8A987161AB141B799C`, and `audit_persistent_homogeneity.md`, SHA-256 `CABF1A9A0E67056DC7B9DB5641C001EA5A5A9CEF651FCD4238160F0240E59ECA`. The unrestricted mixed-Cohen quotient property and the global repair remain unresolved.
