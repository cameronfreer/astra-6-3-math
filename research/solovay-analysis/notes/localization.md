# Localization at the last successor

This is a conditional reduction for the admissibility-spectrum candidate in [the club construction](club-forcing.md). It is adapted from Cheng and Schindler, [Harrington's Principle in Higher Order Arithmetic](https://arxiv.org/pdf/1503.04000), Definition 3.3 and Claim 3.4. The relevant hull property here concerns cofinality in $L$, not whether the collapsed height is an $L$-cardinal.

## A modification of the test

For an ordinal $a$ say that $\lambda$ is bad if

1. $\operatorname{cf}^L(\lambda)\leq a$, and
2. $L_\lambda$ thinks there is a largest infinite cardinal.

Use the target that no sufficiently large bad $\lambda$ has $L_\lambda[y]\models T$, for a fixed recursive theory $T$. Use $\mathrm{ZFC}^-$ with Collection and the well-ordering principle. Include explicitly the following requirements for finite tuples of sets of ordinals in the model. The levels of the relativized constructible hierarchies exist through each ordinal, their unions satisfy KP with their parameters, and $u\in L[v]$ implies $L[u]\subseteq L[v]$ internally. These can be expressed by schemes. Satisfaction of the entire recursive theory by a set structure is a single first-order predicate. All requirements hold in $H_\kappa$ for uncountable regular $\kappa$ in ZFC. Indeed each parameter is bounded in $\kappa$, which remains regular in the corresponding inner model, and $L_\kappa[u]=H_\kappa^{L[u]}$ by condensation with the parameter fixed.

The largest-cardinal test is on the unrelativized $L_\lambda$. This makes it independent of subsequent auxiliary predicates. At a true limit $L$-cardinal it fails since true smaller cardinals remain cardinals in this initial segment. A true $L$-successor above $a$ has cofinality greater than $a$ in $L$. Consequently, at all sufficiently large heights, the new test asks for fewer exclusions than the original cofinality test.

The ZF obstruction is unchanged. In the notation of the first note, for $\kappa$ a large regular of $K$ preserved by the small forcing, $L_\kappa$ has a largest cardinal, since $\kappa$ is an $L$-successor and $L_\kappa=H_\kappa^L$. Intersect the club of elementary initial segments of $L_\kappa[y]$ with that of $L_\kappa$. The same small-forcing and covering argument gives a bad height satisfying the test. The existence of a bad height above a specified countable bound still reflects to a countable one, since the new clause is satisfaction in a set structure.

## Hulls supplied by the first forcing

Put $S=\{\xi:\operatorname{cf}^L(\xi)>a\}$. In the club extension, for each sufficiently large regular ground cardinal $\mu>b$ and each structure in a countable language on $\mu$, there are stationarily many countable elementary sets $X$ such that
$$
\operatorname{otp}(X)\in S,\qquad
\operatorname{otp}(X\cap\eta)\in S\quad(\eta\in X\cap S).
$$
As usual one may include parameters and functions specifying any requested club. One may also use structures on a larger domain and take traces on $\mu$.

Here is the extra detail needed beyond ordinary distributivity. Work with a set endpoint large enough to contain the names, which suffices since every set name has bounded support. In $L$ build the chain $M_i$ for $i<b$ of the collapse-step proof and put $M=\bigcup_{i<b}M_i$. Include $\mu$ and all relevant names. For $\eta\in M$ with $\operatorname{cf}^L\eta>b$, the suprema of $M_i\cap\eta$ are eventually strictly increasing, since the chain remembers its earlier segments. Thus $\operatorname{otp}(M\cap\eta)$ has cofinality $b$ in $L$. If $a<\operatorname{cf}^L\eta\leq b$, a cofinal map from that cofinality into $\eta$ lies in $M$, and its whole domain is included in $M$. The order type then has the same cofinality as $\eta$ in $L$. Apply the first case also to $\mu$.

After collapsing $b$, the lifted $M[G]$ is countable. Meet the dense sets of the tail belonging to this structure by choosing the successive conditions inside $M[G]$. In detail, enumerate its dense sets externally, and at each finite step take $i_n$ sufficiently far along a cofinal sequence in $b$ that the current dense set and previous condition are in $M_{i_n}[G]$. Push maxima above the vector $d_{i_n}$ and meet the dense set inside $M_{i_n+1}[G]$. The countable mixing argument from the first note gives a common quotient lower bound. To ensure the ground ordinal trace is unchanged one uses, for each name in $M[G]$ for an ordinal, the dense set deciding that name or forcing that it is not an ordinal. The deciding condition chosen inside the lifted structure decides a value there. Thus the lifted hull in the final extension meets the ground ordinals exactly in $M\cap\mathrm{Ord}$. Its trace on $\mu$ is as required. The construction works below any starting condition.

## Hypotheses for the final descent

Work now in a ZFC universe $W=L[A]$, $A\subseteq\omega_1$, with $\omega_1>a$. Assume the following.

* CH holds.
* There is a club $C\subseteq S\cap\omega_1$.
* The preceding hull property holds for arbitrarily large regular $\mu$, allowing the structure $L_\mu[A]$ with its indicated parameters and the external predicate $S$ on ordinals.
* For every $\lambda\geq\omega_1$, if $L_\lambda[A]\models{\rm KP}$ and $L_\lambda$ sees a largest infinite cardinal then $\lambda\in S$.

Our convention for $L_\lambda[A]$ uses the restricted predicate. For heights strictly above $\omega_1$ the parameter is available as a set. At the endpoint itself the cofinality condition holds automatically since $\omega_1$ is regular and greater than $a$.

Under these hypotheses a set forcing preserving $\omega_1$ adds a real $y$ satisfying the modified test. It is essential below that the hull property hold in the universe supplying $A$. Preservation through the earlier class coding has not been established.

## Reshaping

Use end extension of binary strings $p$ of length $<\omega_1$. For each $\xi\leq\operatorname{lh}(p)$ require the following. 

1. $\xi$ is at most countable in $L[A\cap\xi,p\restriction\xi]$.
2. Whenever a countable transitive $N\models T$ of bad height contains $\xi,A\cap\xi,p\restriction\xi$, the ordinal $\xi$ is at most countable in $L^N[A\cap\xi,p\restriction\xi]$.

The second requirement on a given prefix is absolute through set forcing. Failure has a $\Sigma^1_2$ certificate, a well-founded model code together with a constructible witness to the cofinality inequality in a coded well-founded $L$-level. One obtains a countable such level if necessary by taking a countable hull fixing the countable ordinals in question. Use Shoenfield absoluteness with real codes for the parameters including $a$. The first requirement is absolute by invariance of the inner model.

Extension to any prescribed length is possible. At a string of length $\gamma$, in the next $\omega$ positions use successor positions to code a real enumerating a sufficiently long target ordinal. Intermediate finite extensions inherit the requirement by restriction and finite addition. At and beyond $\gamma+\omega$ the real code is available in any tested model containing the longer prefix, since $\gamma$ is an ordinal in that model. Limit positions may be specified freely in this extension. This last freedom is used to mark a single point.

For distributivity take $p$ and a sequence of dense open sets. Choose $\mu$ sufficiently large as in the hypotheses. We use $L_\mu[A]=H_\mu^{L[A]}$ by condensation above the size of $A$.

Take a transitive structure $J$ of size $\omega_1$ containing the parameters and an elementary copy of all needed facts about the forcing, with $\omega_1+1\subseteq J$. Obtain it by collapsing an elementary substructure of a large $H_\nu$ of size $\omega_1$ containing $\omega_1$ as a subset. Include the forcing and dense sets as elements and all their members, using CH, which we require in $W$. They are fixed by this collapse since the strings are countable. The existence and marker extension assertions are true in $J$. Use the large $L_\mu[A]$ above with $J$ and an enumeration of all clubs in $J$ included. Let $X\prec L_\mu[A]$ be a countable hull as specified. Put $\delta=X\cap\omega_1$ and $\bar\mu=\operatorname{otp}(X\cap\mu)$. Its collapse is $L_{\bar\mu}[A\cap\delta]$ by condensation for the predicate (membership on the collapsed ordinals below $\delta$ is unchanged). Write $\bar J$ for the image of $J$.

For every $\delta\leq\lambda<\bar\mu$, if $L_\lambda[A\cap\delta]$ satisfies KP and $L_\lambda$ sees a largest cardinal then $\lambda\in S$. Indeed the inverse image under the uncollapse is an ordinal of $X$ above or equal to $\omega_1$ satisfying the corresponding two tests by elementarity. The upper hypothesis places it in $S$, and the hull property transfers membership in $S$ to its collapse. Also $\bar\mu\in S$. This inference does not presume that a collapsed model computes constructible cofinalities correctly.

In $L_{\bar\mu}[A\cap\delta]$ take the diagonal intersection $E$ of the collapsed enumeration of clubs of $\delta$ in $\bar J$, and restrict to limit points. It is almost contained in every such club. Construct $p_n\in\bar J$ extending $p$ and meeting the successive collapsed dense sets. The conditions in $\bar J$ are unchanged countable strings from $X$, so each chosen dense-set membership is genuine. With current length $\gamma$, for each $\xi\in[\gamma,\delta)$ choose in $\bar J$ an extension in the next dense set of length greater than $\xi$ marking only $\xi$ among the limit positions from $\gamma$ through $\xi$ (if $\xi$ is a limit). There is a club in $\bar J$ of closure points for these lengths. Choose the marker $\xi_n\in E$ sufficiently high that the next point of $E$ is in this club, and ensure the markers are cofinal in $\delta$ by an external countable sequence. The chosen extension stops before that next point. Thus the union $q$ has length $\delta$ and exactly the markers $\xi_n$ on $E$ beyond the original stem.

Check the new endpoint requirement. If $N$ is as in the definition at $\delta$, with height $\lambda>\delta$, then $L_\lambda[A\cap\delta]$ satisfies KP by inner closure. A bad $\lambda$ must therefore be greater than $\bar\mu$. In that case $L^N[A\cap\delta,q]$ contains $L_{\bar\mu}[A\cap\delta]$ as a set, hence contains $E$ and can use $q$ and the initial stem length to recover the cofinal sequence of markers of order type $\omega$. The collapsed structure contains one sequence of enumerations for all nonzero ordinals below $\delta$, by Choice there. Thus inside the indicated inner KP model we can combine those enumerations along the markers to make $\delta$ countable. The same argument in $L[A\cap\delta,q]$ gives the first requirement. This proves countable distributivity.

## Almost disjoint coding

Interleave the generic string $F$, $A$ and an additional predicate which on the block $[\omega\cdot\xi,\omega\cdot\xi+\omega)$ codes a well-order of type $\min(C\setminus(\xi+1))$. Use, for instance, three consecutive bits per original index, with ordinal multiplication on the left. Write $D$ for this combined subset of $\omega_1$. For each $\eta<\omega_1$, in $L[D\cap\eta]$ we need a real code for $\eta$. Write $\eta=3\cdot\xi+n$, $n<3$. The complete triples yield $A\cap\xi,F\restriction\xi$, so the first endpoint requirement gives the desired countability, using ordinal multiplication by three on the left and finite addition.

For each $\eta$ take the canonical least code of $\eta$ in $L[D\cap\eta]$ and use its finite initial segments, coded by natural numbers, as the almost disjoint set. Use a coding of well-orders on subsets of $\omega$ also covering finite ordinals. Different codes represent different ordinals. The usual finite almost disjoint forcing is ccc and produces $y$ such that the intersection of the $\eta$-th set with $y$ is finite exactly when $\eta\in D$.

Suppose $N=L_\lambda[y]$ satisfies $T$ at a bad height. Within $N$ decode the bits of $D$ as far as $\min(\lambda,\omega_1^W)$. At any index $\eta<\lambda$ below the old $\omega_1$ the previously recovered segment is a set in $N$ by recursion. From its complete triples obtain $A\cap\xi,F\restriction\xi$ for the triple index $\xi$. The second endpoint requirement gives countability of $\xi$ in $L^N[A\cap\xi,F\restriction\xi]$, hence countability of $\eta$ in $L^N[D\cap\eta]$ by inner inclusion. The recursion can be defined to stop if no code exists.

The second endpoint test applies also to uncountable $N=L_\lambda[y]$: a counterexample with countable parameters reflects by taking a countable hull of a larger structure containing the offending set model, the parameters and their enumerations and the constructible cofinality witness. The collapsed model still has bad height and the same internal failure, as constructible cofinality at most $a$ is witnessed by a map in a level of $L$ included in the collapse. Include a real code of $a$. Shoenfield absoluteness transfers the resulting countable failure back. Thus the decoder always finds its least code in the inner hierarchy, which is an initial segment of the true one. Its recovered bits agree at every step.

If $\lambda>\omega_1^W$ this gives $A\in N$ and contradicts the upper hypothesis. Equality is excluded by regularity. If $\lambda<\omega_1^W$, every block below $\lambda$ used for the club is decoded in $N$. It follows that $\lambda$ is a limit point of $C$, also impossible.

## Status

This is a reduction of the last step. It does not construct the required $A\subseteq\omega_1$, prove hull preservation through that construction, or establish SA after iterating over all bounds.
