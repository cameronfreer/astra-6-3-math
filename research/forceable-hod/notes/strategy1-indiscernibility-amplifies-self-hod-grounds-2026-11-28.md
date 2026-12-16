# Indiscernibility amplifies local self-HOD grounds

Date: 28 November 2026.

## Local source input

Work in an ambient universe U where M_1^# exists and is fully (0,Ord,Ord)-iterable. Let X=L[x], for a real x, and suppose

    A=M_1|delta^{M_1} belongs to L_{kappa_0^x}[x],

where kappa_0^x is the first Silver x-indiscernible. The full mouse assumption supplies x^# and its indiscernibles, as recalled in Local mantles of L[x], Section2.

Section3 of that paper explicitly proves that F_c intersect L[x] is dense among all <kappa_0^x grounds. Given such a ground W, the proof performs a Boolean-valued comparison in W followed by a forced x-genericity iteration. It obtains a genuine non-dropping iterate P of M_1 contained in W with x extender-algebra generic over P. See PDF pp12--13, extracted text lines1128--1171, especially1161--1171.

Then P[x]=L[x], so P is a set-forcing ground of X. Theorem3.1 of Ordinal definability in L[E] says that every proper-class 1-small (0,omega_1+1)-iterable premouse satisfies its own V=HOD. It applies to P, using its external genuine iterability. Thus every <kappa_0^x-ground of X contains a self-HOD ground of X.

Sources:

- https://arxiv.org/pdf/2103.12925
- https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/ordinal-definability-in-lmathbb-e/806CE0541FC05B78824D1F55A1E7405D

## First-order formulation

Using uniform ground definability, let S(kappa) be the following first-order statement over X:

    Every ground W of X admitting a forcing presentation whose internal
    W-cardinality is less than kappa contains a ground H of X such that
    H satisfies its own V=HOD.

Only kappa is a parameter. Ground classes are represented by their set parameters in the uniform ground formula. A presentation is expressed by sets P,G and an ordinal mu<kappa, with P in W, a W-bijection mu onto P, G a W-generic filter, and every set of X the evaluation of a W-name by G. Genericity quantifies over the dense subsets in W. Inclusion between two grounds is a universal implication between their membership predicates. Relativizing the fixed first-order sentence V=HOD to the ground predicate expresses internal self-HOD. No satisfaction predicate for proper classes is used.

The local source input proves X satisfies S(kappa_0^x).

## Amplification

Silver x-indiscernibles are order indiscernibles for (L[x],membership,x). Their singleton tuples therefore have the same complete first-order type. Since S has only its displayed ordinal parameter, X satisfies S(kappa_alpha^x) for every ordinal alpha.

Given any ground W of X, choose a presentation X=W[G] and let mu be its internal W-cardinality. The x-indiscernibles are cofinal in Ord. Choose alpha with mu<kappa_alpha^x and apply S(kappa_alpha^x). This gives a self-HOD ground H of X contained in W.

The transferred witnesses are not asserted to remain canonically identified genuine M_1-iterates. Their ground status and internal self-HOD are the first-order properties transferred, and these are exactly what the conclusion requires.

The same argument works with any fixed first-order sentence psi in place of V=HOD. For example the local mouse witnesses also satisfy GCH and the existence of a Woodin, so these properties can be conjoined before transferring.

## Propagation and scope

Let C(V) mean that self-HOD grounds are downward cofinal among V's grounds. This property is invariant in the set-generic multiverse. Downward preservation follows by composing ground extensions and using the intermediate-model theorem. For upward preservation to V[G], take an arbitrary ground D there. Downward directedness gives a common deeper ground K contained in V and D. It is a ground of V by the intermediate-model theorem. Apply C(V) below K and compose the resulting self-HOD ground extension up to V[G].

The additional low-code hypothesis can be removed without forcing the ambient U. The separate note strategy1-removing-low-code-by-ambient-generic-2026-11-28.md gives a collapse generic already in U making A hereditarily countable in a real-generated extension Y of X. Apply the present theorem to Y and use downward propagation. This yields C(L[x]) from full ambient M_1^# and M_1 contained in L[x].

These are positive cases of the original problem. They do not prove the ZFC implication for arbitrary forceable-HOD universes. Such a universe need not be L[x], need not contain M_1, and need not have the indiscernibles that drive the amplification.

[Review logistics omitted.]
