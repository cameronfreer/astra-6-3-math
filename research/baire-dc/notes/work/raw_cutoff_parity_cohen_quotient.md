# A mixed Cohen factor from raw-cutoff parity has a sigma-centered quotient

17 October 2026. Author-complete proof awaiting independent review.

Fix a countable old sequence of distinct tail Hechler coordinates. The parities of their terminal domination cutoffs form a Cohen real over the initial model. The resulting complete Cohen factor has a sigma-centered quotient in the full actual algebra. Its intersection with both the preterminal algebra and the original old-terminal envelope is trivial. This settles this specific mixed factor positively; it does not settle arbitrary mixed Cohen factors.

## Setting and the selected coordinates

Let P_omega1 be the finite-support iteration of full ordinary Hechler forcing, with canonical reals d_gamma, and put

    I=RO(P_omega1),
    B=RO(P_omega1*H_b^full).

Fix countable delta, let A=RO(P_delta), and let T=T_delta be the complete old-terminal envelope. Work with an A-name for a sequence

    (gamma_j:j<omega)

of pairwise distinct ordinals in [delta,omega1), forced to have these properties. A fixed original-ground-model sequence is the special case with no A dependence. Write X={gamma_j:j<omega}. Define in B

    N_gamma=min{N: forall n>=N, d_gamma(n)<=b(n)},
    c(j)=N_(gamma_j) mod 2.                              (1)

All cutoffs are total because the full terminal Hechler real dominates every preterminal real.

We use the standard dense presentation of B by conditions (p,u,F), where p is a finite-support preterminal condition, all of its explicit Hechler stems are actual finite sequences, u is an actual terminal stem, and F is a total preterminal bound name. Bounds impose requirements on newly appended entries, not on their own existing stems.

We also use fixed-length preparation from the reviewed `dense_two_cutoff_factor_normal_form.md`: for a fixed finite L, the explicit tail stems can densely be made to have length at least L, including stems at coordinates introduced during the preparation. Deciding or extending stems can introduce earlier coordinates, but the finite branching recursion descends in the iteration order and terminates. A subsequent refinement inside A adds no tail coordinates.

## Prepared conditions and their finite parity patterns

Densely arrange the following properties of q=(p,u,F):

1. L=|u|>=1, and each explicit tail stem of p has length at least L.
2. The A-prefix of p decides, for each explicit tail coordinate gamma, whether gamma belongs to X and its unique index j if it does.
3. F pointwise dominates d_gamma for every gamma in X intersect supp(p).

For (2), the explicit tail support is finite. Each membership statement, and the unique index in the positive case, can be decided in A. Those refinements do not introduce tail markers. Property (3) is obtained by taking a finite maximum with the selected canonical reals. There is no claim that F has no other dependencies.

For each selected gamma_j in supp(p), let v_gamma_j be its actual stem and set

    k_q(j)=max({n+1:n<L and v_gamma_j(n)>u(n)} union {0}),
    sigma_q(j)=k_q(j) mod 2.                             (2)

This defines a finite partial binary function on omega. The condition q forces N_gamma_j=k_q(j): the two fixed stems determine all violations before L, and the terminal bound prevents every violation at or after L. Hence

    q forces sigma_q subset c.                          (3)

**Finite extension lemma.** If tau is any finite binary function extending sigma_q, there is an actual B-extension of q forcing tau subset c.

First refine the A-prefix to decide the finitely many gamma_j for j in dom(tau). Any newly requested index outside dom(sigma_q) is thereby identified with a coordinate outside the explicit tail support of p. The earlier membership and index decisions guarantee this. Distinct requested indices give distinct coordinates.

At each such new gamma_j insert a zero-bound stem of length L. If tau(j)=0, use only zeroes. If tau(j)=1, put u(0)+1 at entry zero and zeroes at entries 1,...,L-1. Keep terminal stem u and enlarge its bound by the new d_gamma_j. The resulting condition forces the new cutoff to be exactly zero or one, respectively.

Inserting these finitely many stems preserves the original condition. Earlier prefixes only become stronger; later retained bound names remain valid, and their existing stems need not exceed those bounds. No terminal stem entry is appended. Thus arbitrary hidden dependencies of F impose no additional finite inequality in this construction.

The A-refinement used to decide the new markers may change or add initial stems. This is harmless: the witness to the finite extension lemma need not retain any label later used to color the original condition.

## Cohen genericity and the exact projection

Let D be a dense open subset of finite binary conditions in the A-generic model. Given a prepared q, refine its A-prefix and choose a finite tau extending sigma_q that is forced to belong to D. This is possible because A forces D dense. Apply the finite extension lemma after deciding its finitely many selected markers. Thus the actual B-generic c meets D.

Therefore c is Cohen generic over V[G_A]. In particular its Boolean values generate a complete single-Cohen subalgebra C of B. The natural joint embedding of A and this Cohen factor is the complete forcing A*Add(omega,1).

For every prepared condition q, its exact upper projection to C is

    pi_C(q)=[sigma_q].                                 (4)

Here [sigma_q] denotes the Cohen cylinder determined by the finite partial function. Equation (3) proves one inequality. Every nonzero Cohen element below that cylinder contains a further finite cylinder [tau]. The finite extension lemma makes q compatible with that cylinder. This proves the reverse inequality.

The selected sequence is captured in a countable original-ground-model ordinal eta: A is ccc, so the possible values of each gamma_j have a ground countable cover. Choose eta above delta and all those possibilities. Each selected d_gamma_j and b belongs to the complete envelope T_eta. Consequently all the values in (1), and C itself, belong to T_eta.

## Sigma-centeredness of the actual quotient

In the original ground model choose a countable family Z of total assignments

    z:omega1 -> omega^{<omega}

that realizes every finite assignment of finite stems. Such a family exists because omega1<=2^omega: inject the ordinals into 2^omega, choose a common finite binary prefix length separating any finite set, and assign the requested stems to those prefixes. The finite prefix length and the map from its finitely many binary strings to the countable alphabet omega^{<omega} give countably many total assignments.

Color a prepared q=(p,u,F) by a pair (z,u), choosing z in Z that agrees with every explicit stem of p. There are countably many colors.

Work in a C-generic extension and consider a finite family of surviving prepared conditions q_i=(p_i,u,F_i) of the same color. Their preterminal conditions have identical actual stems at every shared coordinate. Unite the finite supports and take the maximum of the bounds at shared coordinates. In increasing iteration order this gives a legitimate common preterminal extension p. Keep terminal stem u and take terminal bound max_i F_i.

This merged condition q is again prepared. Its A-prefix extends every original A-prefix, so all selected-coordinate membership and index decisions remain consistent. Every selected coordinate in the union support belonged to at least one original support, and its canonical real is therefore included in the merged terminal bound. Formula (2) at a shared marker uses the same stem and the same u. Consequently

    sigma_q=union_i sigma_(q_i).                         (5)

Each sigma_(q_i) is contained in the actual c because q_i survives and has the exact projection (4). Their finite union is therefore consistent and contained in c. Equations (4)-(5) show that the common extension q also survives in B/G_C.

Thus each color class of surviving prepared conditions is centered. The surviving part of a ground dense presentation is dense in the quotient, by the usual maximal-antichain argument for a complete quotient. We conclude

    C forces B/G_C is sigma-centered.                  (6)

This proof handles families selected in the Cohen extension directly. It does not assume an uncountable family of quotient conditions is a ground family and does not need an extraction argument.

## The factor is genuinely mixed

The finite exact-cutoff feasibility lemma in the reviewed `terminal_cutoff_color_obstruction.md` gives

    pi_T([tau])=1                                      (7)

for every finite binary pattern tau in c: use exact cutoffs zero and one at its selected markers. If the sequence is A-named, refine the old test first to decide those finitely many markers. Every positive Cohen value contains a positive finite cylinder, so (7) implies

    C intersect T = {0,1}.                             (8)

There is a separate finite-parity argument over the whole preterminal algebra. We record it to establish the stronger statement C intersect I={0,1}; no Cohen genericity over I is asserted.

Fix a positive preterminal condition p and a finite parity pattern tau. First decide its selected markers inside A and list them in increasing iteration order as alpha_1<...<alpha_r. Refine p to a presentation with actual finite stems. Successively choose integers n_1<...<n_r, with n_i+1 of the required parity at alpha_i, and force

    d_(alpha_i)(n_i) > max({d_(alpha_l)(n_i):l<i} union {0}).           (9)

At step i choose n_i beyond the current stem at alpha_i. Refining the prefix below alpha_i decides the finitely many earlier values and the bound entries needed to extend its stem through n_i. Choose its n_i-th entry above both that bound and the earlier selected values. Earlier decisions persist, and later conditions retain valid bounds. This proves the finite inequalities (9) below a refinement of the original p.

Refine further to decide all selected real entries through n_r. Choose a terminal stem u of length n_r+1 as follows. At n_i put

    u(n_i)=max({d_(alpha_l)(n_i):l<i} union {0}).

At every other n<n_r+1 put u(n) at least every selected d_(alpha_l)(n) for which n_l<n. Equation (9) makes n_i a violation for alpha_i. At every subsequent position in u, its value is dominated by u. With terminal bound max_i d_(alpha_i), there are no later violations. Thus

    N_(alpha_i)=n_i+1

for every selected marker, giving exactly tau. This witnesses that every positive preterminal condition meets [tau], so

    pi_I([tau])=1, and C intersect I={0,1}.              (10)

Together (8) and (10) show that the factor is neither an initial-only factor nor a factor of the original old-terminal envelope. They do not say that c remains Cohen over the full preterminal extension. Nor do they decide whether the complete join of C and I is all of B.

## Scope

The positive quotient result concerns the exact raw-cutoff parity factor (1), for any fixed A-old countable sequence of distinct tail coordinates. It permits arbitrary preterminal and terminal bound names in the quotient conditions. It is therefore a theorem about this whole actual quotient, not a restriction to a class of terminal bounds.

It supplies no classification of all Cohen factors in T_eta and no proof of the universal mixed-Cohen Knaster property. The latter problem remains open.
