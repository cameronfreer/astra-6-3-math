# The injective unary terminal mask has a sigma-centered actual quotient

18 October 2026. Author-complete proof submitted for independent review.

## Statement and retained inputs

Let P_omega1 be the finite-support iteration of full ordinary Hechler forcing, with canonical reals d_gamma, and let

    A=RO(P_delta), I=RO(P_omega1),
    B=RO(P_omega1*H_b^full),

where delta<omega1 is countable. Let (gamma_j:j<omega) be an A-name for a sequence of distinct ordinals in [delta,omega1). Define

    N_gamma=min{N: for all n>=N, d_gamma(n)<=b(n)},
    x(j)=N_(gamma_j) mod 2,
    h(b)=1^{b(0)}0 1^{b(1)}0 1^{b(2)}0 ...,
    y=x XOR h(b),  C_y=<y>_complete.

**Theorem.** C_y is an actual complete single-Cohen subalgebra of B. Let E_y=<A,C_y>_complete, the specified A*Cohen_y. Then

    C_y forces B/G_(C_y) is sigma-centered,
    E_y forces B/G_(E_y) is sigma-centered.             (1)

This is a theorem about the entire actual quotient. The conditions below allow arbitrary preterminal Hechler bound names and arbitrary total preterminal names for the terminal bound. In particular, no bound-name support restriction is imposed.

We use the following retained inputs at their exact SHA-256 pins.

* `raw_cutoff_parity_cohen_quotient.md`, `C60726D73896C57B8D100C930FD3FC8FDC84CCE99C6F6F3D3E3D9A6F7B7F8BCF`: the actual presentation, raw-cutoff normal form, and countable stem coloring.
* `dense_two_cutoff_factor_normal_form.md`, `F48DF15701CFBE13BBB52BD4B738F4B4C636B4CEF5194DD0763E00732E0ABB49`: fixed-length preparation of all explicit tail stems, including coordinates introduced while making the preparation.
* `borel_terminal_masks_of_raw_cutoff_cohen.md`, `6168B87ADE77BC8A8118B3AE6C1D86F91B93783DA422CFE37F583759AF35F900`: for this h, y is a full-support Cohen real over V[G_A]. In particular C_y is a complete single-Cohen factor, and the complete joint algebra <A,C_y> is the specified A*Cohen_y.

We calculate projections to both C_y and the larger joint algebra E_y, keeping the old A-coefficient explicit in the latter.

## Prepared conditions

Use actual conditions q=(p,u,F): p is a finite-support preterminal condition with actual finite stems at its explicit coordinates, u is the actual terminal stem, and F is an arbitrary total preterminal bound name. Existing stems need not satisfy their condition's bounds; only newly appended entries must do so.

Call q raw-prepared if, writing L=|u|,

1. L>=1 and every explicit tail stem of p has length at least L;
2. the A-prefix decides, for every explicit tail coordinate, whether it is one of the gamma_j and, if so, its index j;
3. F pointwise dominates every selected d_gamma with gamma in supp(p).

These conditions are dense by the retained raw-cutoff argument. Let D_q be the finite set of selected indices decided in (2). For j in D_q, put

    k_q(j)=max({n+1:n<L and p(gamma_j).stem(n)>u(n)} union {0}),
    sigma_q(j)=k_q(j) mod 2.

The condition q forces N_(gamma_j)=k_q(j): the stems settle the violations before L, and its terminal bound prevents all later violations.

For a finite terminal stem u define h(u) by the same finite unary concatenation, and write

    S(u)=|h(u)|=sum_{n<|u|}(u(n)+1).

Call q mask-prepared if it is raw-prepared and

    D_q subset [0,S(u)).                                (2)

It then forces the finite y-pattern

    tau_q(j)=sigma_q(j) XOR h(u)(j), j in D_q.           (3)

### One further terminal digit

Here is the required preparation step, with its order explicit. Start from a raw-prepared q=(p,u,F), L=|u|, and an arbitrary finite set E of additional indices that the next unary prefix must cover.

First strengthen p to decide the current value F(L). Then prepare all resulting explicit tail stems through the fixed length L+1. The finite descending-coordinate preparation includes any further coordinates it introduces. Refine the A-prefix to decide selected membership and index for every resulting explicit tail coordinate. If this introduces initial coordinates, choose actual stems there as usual; it introduces no tail coordinate.

Enlarge F by the selected canonical reals at every resulting explicit selected coordinate. Their entries at L are already numerical, since their stems have length at least L+1. Thus the value of this enlarged terminal bound at L is a decided natural number K. No new decision of a name is needed to compute this finite maximum.

Now, and only now, choose a natural number m>=K with

    m>max(D union E union {0}),

where D is the resulting finite selected index set. Append m to u and retain the enlarged terminal bound. This is a valid terminal extension. Every index j in D union E that is at least S(u) lies strictly inside the new block of m ones, before its final zero. Every lower such index retains the already determined bit of h(u). The resulting condition is mask-prepared.

All selected raw cutoffs that had already been fixed by the starting condition remain fixed, since this is an actual extension. In particular m is at least their now decided entries at L. This proves density of mask-prepared conditions. It also explains why arbitrary hidden dependencies of F cause no circularity: all support-producing decisions occur before m is chosen.

## Finite pattern extension and exact projection

**Lemma.** If q is mask-prepared and tau is any finite binary function extending tau_q, there is a mask-prepared q'<=q forcing tau subset y.

Let q=(p,u,F), L=|u|, and J=dom(tau)\D_q. Refine the A-prefix to decide gamma_j for every j in J. The membership decisions already made in q ensure that these are distinct coordinates outside the explicit support of p.

For each j in J, plan a mask bit a_j as follows:

    a_j=h(u)(j) if j<S(u), and a_j=1 otherwise.

Before deciding any further value of F, insert all these requested markers. At gamma_j put a zero-bound stem of length L. If tau(j) XOR a_j=0, use the all-zero stem. If tau(j) XOR a_j=1, use u(0)+1 at entry zero and zeroes at entries 1,...,L-1. Enlarge the terminal bound by all these d_(gamma_j), keeping terminal stem u unchanged.

The resulting condition is raw-prepared and already fixes every requested raw cutoff to zero or one, with parity tau(j) XOR a_j. Inserting these markers is legitimate even when old bounds depend on them: predecessor prefixes have only become stronger, all retained stems remain unchanged, and no terminal digit has yet been appended. The A-refinement may alter initial stems, which is harmless here.

Apply the one-further-digit preparation to this enlarged condition with E=dom(tau). Its intermediate refinements preserve all previously fixed cutoffs, including the newly requested ones. Any additional selected markers exposed during the refinements are included in the final finite set D before m is chosen. The long next run fixes every requested high mask bit to one, exactly as planned; requested lower mask bits stay h(u)(j). Hence the resulting mask-prepared q' forces tau subset y. This proves the lemma.

For every mask-prepared q, its exact upper Boolean projection is

    pi_(C_y)(q)=[tau_q].                                (4)

One inequality follows from (3). If a nonzero Cohen element below [tau_q] were disjoint from q, it would contain a finite cylinder [tau] extending [tau_q]. The lemma gives an extension of q below [tau], a contradiction. This proves equality. The cylinder here is a value of the single ground-model Cohen algebra C_y, even when the selected-coordinate sequence is A-named.

There is also an exact relative projection. Write a_q for the Boolean value in A of the actual prefix p restricted to delta. Then

    pi_(E_y)(q)=a_q meet [tau_q].                       (4a)

Indeed, the right side is an upper bound. Below any nonzero element of it, the constant-Cohen presentation of E_y=A*Cohen_y supplies a stronger rectangle a meet [tau], where a is an actual A-condition below a_q and tau extends tau_q. Replace the A-prefix of p by a. This remains a mask-prepared extension of q with the same tail stems and pattern: the new prefix introduces no tail coordinates and preserves all the old membership decisions. Apply the finite pattern extension lemma to this extension and tau. The resulting condition meets the rectangle, proving the other inequality in (4a).

## Centered classes in the whole quotient

In the original ground model choose a countable family Z of total assignments

    z:omega1 -> omega^{<omega}

realizing every finite assignment of finite stems. For completeness, inject omega1 into 2^omega. On any finite set of ordinals, a common finite prefix length separates their codes. A map from the finitely many binary words of that length into the countable alphabet of stems realizes the desired assignment. All such choices give countably many total assignments.

Color each mask-prepared q=(p,u,F) by a pair (z,u), with z agreeing with every explicit stem of p, including initial coordinates. There are countably many colors.

Work in a C_y-generic extension. Let q_i=(p_i,u,F_i), i<r, be finitely many surviving mask-prepared conditions of one color. Unite their finite preterminal supports. At every shared coordinate the actual stems are identical; retain that stem and take the pointwise maximum of the bound names occurring there. Increasing induction through the finite union support gives a legitimate common preterminal extension p. This uses no restriction on the dependencies of those bounds. Keep terminal stem u and take terminal bound max_i F_i, producing a common B-extension q.

This q is mask-prepared. Its A-prefix extends every original A-prefix, so all selected membership and index decisions are consistent. Every selected coordinate in the union appeared in some p_i, hence its real is included in the terminal bound. Its selected index set is the union of the D_(q_i), and every one of those indices lies below the same S(u). Identical shared stems and the common u give

    tau_q=union_{i<r} tau_(q_i).                         (5)

By (4), survival of each q_i says that its finite pattern is contained in the actual generic y. Their finite union is therefore contained in y. Equations (4)-(5) show that q survives as well. Each color class of surviving prepared conditions is thus centered.

The surviving part of this ground dense presentation is dense in B/G_(C_y). Explicitly, take a ground maximal antichain of prepared conditions below any positive Boolean condition. Its projections have join equal to the projection of that condition; the C_y-generic filter meets a refinement deciding one of those projected antichain entries whenever the original condition survives. Thus some prepared extension survives. This is the usual dense-presentation lemma for a complete quotient, and applies also to quotient conditions selected in the Cohen extension.

Consequently the quotient has a countable centered dense cover, proving the first assertion of (1).

For the second assertion of (1), use the same countable assignments restricted to tail coordinates, and label a prepared condition only by its tail-stem assignment and u. Work in an E_y-generic extension. For finitely many surviving conditions with the same label, equation (4a) puts all their a_(q_i) in G_A and all their patterns in y. Choose an actual A-condition a* in G_A below their finitely many A-prefixes, with actual explicit stems. Keep a* as common prefix and merge the tail supports and bounds exactly as above. The resulting condition is mask-prepared, has prefix a*, and has the union pattern. By (4a) its projection lies in the E_y-generic filter, so this common extension survives. The same dense-presentation argument applies to the complete quotient by E_y. This proves the relative sigma-centered assertion. The separate full-stem coloring above proves the C_y assertion directly.

## Scope and the further quotient

The unary code is injective with a Borel inverse on its image, obtained by reading the lengths between successive zeroes. Thus

    <A,x,y>_complete=<A,x,b>_complete.

The retained actual factorization and gap theorem give a useful comparison:

* `cutoff_factor_terminal_hechler_genericity.md`, SHA-256 `68B839B804BD0ABCCE6B481763A1FA894758DB8C4B737CFD492D759348FE05CD`, identifies this joint algebra J_X as A*Cohen_x*H_b^full.
* `cutoff_cohen_terminal_gap_corollary.md`, SHA-256 `C0F102A02A8B273E69DD93E90674BFE9C102FB602D9A9A322C8B7F8DF3909009`, proves that J_X forces B/G_(J_X) nowhere Knaster under d^(V[G_A][x])=omega1; ground CH suffices.

Thus, under that additional hypothesis, this is an actual example with a sigma-centered quotient by C_y and a nowhere-Knaster further quotient by J_X. The bad further quotient cannot be transferred to C_y merely by taking the smaller factor.

The theorem settles this concrete injective full-terminal mask positively. It does not settle all Borel masks, arbitrary complete Cohen factors of the countable terminal envelopes, the unrestricted mixed-Cohen Knaster property, or the full repair of Shelah's result.
