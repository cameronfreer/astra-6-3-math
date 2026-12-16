# Every old Borel terminal mask has a sigma-centered actual quotient

18 October 2026. Author-complete proof submitted for independent review.

## Statement and specified embeddings

Let P_omega1 be the finite-support iteration of full ordinary Hechler forcing, with canonical reals d_gamma. Fix countable delta and put

    A=RO(P_delta), I=RO(P_omega1),
    B=RO(P_omega1*H_b^full).

Let (gamma_j:j<omega) be an A-name for distinct ordinals at or above delta. Let h:omega^omega->2^omega be an A-old total Borel map, interpreted by its code in forcing extensions. Define

    N_gamma=min{N: for every n>=N, d_gamma(n)<=b(n)},
    x(j)=N_(gamma_j) mod 2,
    y=x XOR h(b),
    C_y=<y>_complete, E_y=<A,y>_complete.

**Theorem.** For these actual complete factors,

    E_y forces B/G_(E_y) is sigma-centered;
    C_y forces B/G_(C_y) is sigma-centered.              (1)

There is no continuity, finite-coordinate dependence, or uniform next-digit hypothesis on h. The quotient conditions may have arbitrary preterminal and terminal bound names. The selected sequence is countable, a fact used in the centered cover.

We use the following retained sources.

* `raw_cutoff_parity_cohen_quotient.md`, SHA-256 `C60726D73896C57B8D100C930FD3FC8FDC84CCE99C6F6F3D3E3D9A6F7B7F8BCF`, supplies the actual raw-cutoff preparation and fresh-marker extension.
* `dense_two_cutoff_factor_normal_form.md`, SHA-256 `F48DF15701CFBE13BBB52BD4B738F4B4C636B4CEF5194DD0763E00732E0ABB49`, supplies fixed-length preparation with arbitrary predecessor names.
* `borel_terminal_masks_of_raw_cutoff_cohen.md`, SHA-256 `6168B87ADE77BC8A8118B3AE6C1D86F91B93783DA422CFE37F583759AF35F900`, establishes the full-support Cohen embedding of y over A, hence the specified complete factor E_y=A*Cohen_y.

The proof below uses that embedding. Its new ingredient is an exact finite clopen projection for arbitrary Borel masks, without requiring that the mask bits at all explicit markers be individually decided.

## Finite mask outputs that every bound permits

Work first in any transitive model M of ZFC with an old total Borel map h. Write H^M for ordinary Hechler forcing in M. For a finite stem u, a finite D subset omega, and g in (omega^omega)^M, let

    V(u,g,D)={epsilon in 2^D:
               (u,g) is compatible with ||h(b)|D=epsilon|| in H^M}.

Define the finite set

    S(u,D)=intersection_{g in (omega^omega)^M} V(u,g,D). (2)

This set is nonempty. Conditions with one common stem have common extensions by taking maximum bounds. Hence any finite collection of the sets V(u,g,D) has nonempty intersection. Since 2^D is finite, their full intersection is nonempty.

For each u,D choose a bound G(u,D) in M such that

    (u,G(u,D)) forces h(b)|D belongs to S(u,D).          (3)

Such a bound exists: for each of the finitely many epsilon outside S(u,D), choose a bound excluding epsilon and take their maximum. Use zero when there are none.

**Persistence lemma.** If M is a transitive inner model of a forcing extension N, then for every F in (omega^omega)^N and every epsilon in S(u,D),

    (u,F) is compatible in H^N with h(b)|D=epsilon.      (4)

Moreover the old condition in (3) still forces the displayed membership in H^N.

Here are the antichain and absoluteness details. In M choose a countable maximal Hechler antichain (a_n:n<omega) deciding h(b)|D, with finite outputs epsilon_n. A real in M codes all stems, bounds, and outputs. Hechler incompatibility is arithmetic in the two condition codes. Failure of this antichain's maximality in H^N would therefore be an analytic assertion in its old real code: there exists a Hechler condition incompatible with every a_n. Such a witness would already exist in M, a contradiction. Thus the antichain remains maximal.

Its transported outputs still describe h(b)|D. Indeed H^M is a complete subforcing of H^N by the same argument for each old maximal antichain; the two canonical generic reals agree. Evaluation of the fixed Borel code on that real is absolute between the corresponding extensions. This checks the semantic identification, rather than merely preserving an abstract old name.

If (4) failed, N would satisfy

    there exists F in omega^omega such that
    for every n with epsilon_n=epsilon,
    (u,F) is incompatible with a_n.                    (5)

The matrix is arithmetic in F and the old code, so (5) is analytic. Analytic absoluteness gives an old F witnessing (5) in M. Maximality of the old deciding antichain then says epsilon is not in V(u,F,D), contrary to (2). This proves (4). The incompatibilities witnessing (3) are arithmetic statements between old conditions and persist; the maximal deciding antichain proves (3) in H^N as well. No equality of the two models' omega_1, and no assertion about old Boolean completions being closed under new joins, is used.

The finite sets are projectively consistent: if D subset J are finite, then

    {epsilon|D:epsilon in S(u,J)}=S(u,D).               (6)

Restriction gives the forward inclusion. Conversely fix rho in S(u,D). If every extension of rho to J were absent from S(u,J), choose one excluding bound for each of its finitely many extensions and take their maximum. That bound would exclude rho itself on D, contradicting rho in S(u,D). This proves (6).

## Prepared actual conditions over A

Now work in M=V[G_A]. Use the standard factorization at delta, so B/G_A is represented by the actual tail iteration followed by its full terminal Hechler step. The selected sequence and h are fixed old objects of M. The completion of the countable y-Cohen presentation in M is E_y/G_A; denote it by K_y in this proof.

Use actual conditions q=(p,u,F), with finite preterminal support and actual finite explicit stems. Densely arrange:

1. L=|u|>=1, and every explicit preterminal tail stem has length at least L;
2. F pointwise dominates d_(gamma_j) for every selected coordinate gamma_j explicitly in p.

Let D_q={j:gamma_j belongs to supp(p)}, and put

    k_q(j)=max({n+1:n<L and p(gamma_j).stem(n)>u(n)} union {0}),
    sigma_q(j)=k_q(j) mod 2, j in D_q.

As in the raw source, q forces the exact raw cutoff k_q(j), hence x|D_q=sigma_q. Fixed-length preparation is valid for arbitrary names, including coordinates introduced while preparing the stems.

Further enlarge the terminal bound by the old function G(u,D_q) from (3). No stem is extended, no value of a preterminal name is decided, and no explicit coordinate is added. Call the resulting conditions prepared. They form a dense actual presentation. By (3) and its persistence to the preterminal extension, a prepared q forces

    y|D_q belongs to {sigma_q XOR epsilon:
                       epsilon in S(u,D_q)}.

Let P_q be the nonempty clopen Cohen value expressing exactly this finite restriction:

    P_q={z in 2^omega:z|D_q XOR sigma_q belongs to S(u,D_q)}. (7)

## Exact projection without deciding the mask bits

For every prepared condition q,

    pi_(K_y)(q)=P_q.                                   (8)

The preceding forcing statement gives one inequality. For the other, take any positive Cohen element below P_q and a finite cylinder [tau] below that element. Refine tau if necessary so that its finite domain J contains D_q. Then

    tau|D_q XOR sigma_q belongs to S(u,D_q).

By (6) choose epsilon in S(u,J) extending this finite output on D_q. For every j in J minus D_q, its selected coordinate is outside the current explicit preterminal support. Insert a zero-bound stem of length L there. If tau(j) XOR epsilon(j)=0, use the all-zero stem. If it equals one, put u(0)+1 at position zero and zeroes at the other positions. Add all these selected canonical reals to the terminal bound, keeping the terminal stem u unchanged. Denote the resulting preterminal condition and terminal bound by p' and F'.

These insertions are legitimate even when the old arbitrary bounds depend on the inserted coordinates. Predecessor prefixes only strengthen, old component stems remain unchanged, and no terminal digit has been appended. The resulting actual condition fixes the raw parity on all of J to tau XOR epsilon: old parities persist, and the new cutoffs are exactly zero or one.

Apply the persistence lemma in the preterminal forcing extension N of M. For every evaluation of the arbitrary bound F' below p', the condition (u,F') is compatible with h(b)|J=epsilon. Thus the actual condition (p',u,F') has a positive Boolean extension forcing that finite mask output. That extension forces y|J=tau, proving that q meets [tau]. This proves (8).

The final extension used to witness positivity may introduce additional support or lengthen stems. It is not required to remain in the original label class or to have the same explicit selected set. All requested raw parities were fixed before it was sought. This is why there is no circular requirement to decide mask bits at every newly exposed selected coordinate.

## Countably many centered classes

In M choose a countable family Z of total assignments of finite stems to the tail coordinates, realizing every finite assignment. Such a family exists since omega1<=2^omega: inject the coordinates into 2^omega, separate any finite set by a common finite binary prefix length, and assign stems to those finitely many prefixes. There are countably many prefix lengths and finite maps into the countable alphabet of stems.

Label a prepared q by

    (z,u,D_q,sigma_q),                                 (9)

where z in Z agrees with all its explicit preterminal stems. There are countably many labels because the selected marker sequence is countable.

In a K_y-extension, take finitely many surviving prepared conditions with one label. Unite their preterminal supports and take maximum bounds at shared coordinates, where the stems agree. In increasing coordinate order this is a legitimate common extension; arbitrary dependencies of the bound names cause no new inequality on an existing stem. Retain the common terminal stem u and take the maximum of their terminal bounds.

The merged condition is prepared. Its explicit selected set is still the common D, its raw pattern is the common sigma, and its bound still includes G(u,D). By (7)-(8), its exact projection is the same P_q as each input's projection. That clopen value belongs to the actual K_y-generic filter, so the common extension survives. Each label class of surviving prepared conditions is therefore centered.

The surviving part of a ground dense presentation is dense in a complete quotient: below a surviving Boolean value, a maximal antichain of prepared extensions has projected join equal to that value's projection, and the Cohen-generic filter selects a compatible projected entry. Thus the complete quotient has a countable centered dense cover. The argument treats finite families selected in the Cohen extension directly. We have proved in M that

    K_y forces (B/G_A)/G_(K_y) is sigma-centered.

By the specified factorization E_y=A*Cohen_y, this is the first assertion of (1).

## Passing to the absolute single-Cohen factor

The specified joint algebra E_y is the completion of A times the fixed countable Cohen presentation whose real is y. Consequently C_y forces E_y/G_(C_y) to be the fixed old forcing A, up to forcing equivalence.

A is sigma-centered: the countable initial iteration has the same actual-stem presentation and finite maximum-bound merge, with a countable family of stem assignments realizing every finite assignment. Its old centered cover remains a centered cover of the fixed poset after Cohen forcing, since finite families and their common-extension witnesses are unchanged.

The quotient factorization along C_y lessdot E_y lessdot B is therefore a two-step iteration of sigma-centered forcings in the C_y-extension. Such an iteration is sigma-centered: densely decide the second forcing's cover index, and use the pair consisting of that index and the first forcing's centered-cover index. A finite same-label family has a common first-coordinate extension and then a forced common second-coordinate extension. This proves the second assertion of (1).

## Scope

The theorem subsumes the raw, unary, uniform-next-digit, and digitwise masks for this countable selected-cutoff construction. It applies to every A-old total Borel h, including maps with arbitrarily complicated old Borel dependence on b. It is a theorem about the whole actual quotient, not a restriction on its bound names.

It does not assert that every mixed Cohen factor has the representation x XOR h(b) for an old Borel h and a selected raw-cutoff sequence. It also gives no universal quotient theorem for arbitrary relative parameter bases or for factors created by subsequent amalgamations. The unrestricted mixed-Cohen quotient property and the full repair of Shelah's result remain open.
