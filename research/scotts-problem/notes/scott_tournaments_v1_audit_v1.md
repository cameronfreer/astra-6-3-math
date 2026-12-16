# Adversarial audit of *Scott sets and sequences of tournaments*, v1

11 December 2026 · Audit v1 · Line numbers refer to [the unchanged source](scott_tournaments_v1.tex).

## Verdict

I found no fatal gap in the argument. The most serious potential errors concern the order of quantifiers in Lemma 5, the transfer to a nonstandard horizon, and which assignments must survive a split in Lemma 6. Below I give explicit arguments for those points. I would expand them before circulating the proof. This is a mathematical self-audit. It provides no independent referee report or formal certification.

The proof has a useful stronger consequence. For the particular set $S(T)$ constructed from a locally eventually transitive sequence $T$ on $I\subseteq 2^\omega$, the following conditions are equivalent.

1. $T$ admits a repair.
2. $S(T)$ is the standard system of an elementary extension of the chosen base $K$.
3. Some PA standard system contains $S(T)$ and omits $0'$.

The implication from 3 to 1 is the draft's obstruction with a weaker hypothesis. The converse construction below is a check on the use of duplicate labels. I also give a forcing argument on $\omega_2$ and a separate ZFC test with a fixed old model.

## 1. Checking the finite thinning lemma, lines 199–337

### What a single test really needs

Write $u=|U|\le s$, let $a\le s$ be the number of active positions, and fix the arity $r\le s$. Forget the object maps altogether for a moment. A complete input to an arbitrary bit table consists of

- a list of $r$ slots, allowing repeats,
- an $r$-tuple of numerical ranks at each active position, allowing ties,
- one injection from the set of slots into the rank domain at each free position.

An object test induces such a table by evaluation. In fact the lemma works for **any** table on these inputs. A test that ignores unused slots also works on a partial assignment whenever it can be completed. The stronger full-table formulation saves quantifying over arbitrary objects or formulas in the overspill argument.

At an active position a weak order on the occurrences has at most $s$ equivalence classes. Coding each occurrence by its class number shows that at most $s^s$ orders are possible there. The number of bits needed for the simultaneous vector is bounded by
\[
 u^r (s^s)^a\le s^{s(s+1)}.
\]
This counts the slot list as well as all the active weak orders. The **numerical** choices are separate input variables. The free permutations are also input variables. None of those choices are extra components of the answer vector. Thus $C_s$ in the draft bounds the number of colors even when the horizon is enormous.

### The dangerous dependence on later variables

For a fixed finite horizon, list the existing variables $V_1,\ldots,V_N$ in increasing order of index, with word before numerical at an equal index. Let $F$ be the vector coloring. The invariant immediately before eliminating variable $t$ is

\[
 \forall x_1,\ldots,x_t\quad
 \forall y\in\prod_{k>t}Y_k\quad
 F(x_1,\ldots,x_t,y)=F_t(x_1,\ldots,x_t).
\]

Here the $Y_k$ have **already been fixed independently of the prefix**. Start with $F_N=F$. Color $v\in V_t$ by the function $x\mapsto F_t(x,v)$ on the full earlier product. A homogeneous $Y_t$ yields $F_{t-1}$ by evaluating at any one member of $Y_t$. This proves the invariant by descending induction. In particular the vector length does not involve the sizes of the later homogeneous sets. A proof choosing a separate homogeneous set for each earlier assignment would fail.

For a word at $j$ the number of earlier assignments is at most $D_s(j)$. For the numerical variable at $j$ one must also allow the word at $j$, giving the extra factor $(s!)^{b_s(j)}$. Those are exactly the exponents in lines 285–301. Missing variables only decrease the counts. For fixed $j$, compute the diagonal, then decrease $s$, computing the word bound before the rank bound at each step. All smaller indices have already been computed. No cyclic dependency occurs.

This interleaving is essential. A block of standard index $e$ can have positions of nonstandard numerical index $p$. Treating all word variables before eliminating those numerical variables could force the word bound at $e$ to depend on nonstandardly many assignments. The draft avoids that dependence.

The needed Hales–Jewett conclusion is a product of disjoint nonempty groups of positions, constant off the groups, with an independent letter per group. It follows by partitioning into consecutive blocks for the one-dimensional theorem. Size successive blocks for the vector of colors on earlier words, then thin from last to first by the same invariant. See also [Di Nasso, Goldbring and Lupini, *Nonstandard Methods in Ramsey Theory and Number Theory*, Corollary 7.7](https://www.cs.umd.edu/~gasarch/COURSES/752/S22/NonstandardMethodsInRamsey.pdf#page=96).

### Converting the homogeneous product back to rank maps

The vector coloring only queries initial portions of sorted $s$-sets. Three details are needed to obtain the stronger conclusion about arbitrary rank assignments.

1. At a surviving numerical variable take the first $w_{s+1}(p)$ points of the homogeneous set. A prescribed increasing list of $k\le s$ values in this part can be extended **above its last member** by $s-k$ points. The extra $s$ points guarantee this even when the maximum allowed value is used. For active ties use the distinct values in order, then repeat them according to the vector component.
2. In each free variable group take the least **available width** among the member positions. Map that domain increasingly into each truncated homogeneous set by one map per position, the same map for every slot. The full order of the slots is then identical in each member of the group. A fixed letter is implemented by an injection realizing its permutation. At the diagonal $p=s$, the numerical variable, if present, belongs to the dropped block $e=s$. Fix its $s$-set and use its first $u$ ranks in the chosen word order.
3. When some slots are unused, complete the injection **at the new representative first**, then transport it to every member of the group. Filling unused slots independently at the old member positions could destroy equality of the permutation letters. This is the intended reading of lines 325–326 and deserves an explicit sentence.

For any single vector component we can choose the numerical $s$-sets realizing its requested input. They need not simultaneously realize arbitrary prescribed inputs for the other components. Constancy of the full vector on the product makes this valid.

## 2. Arithmetic and the omission requirements, lines 339–447

### What overspill must assert

Use one arithmetical predicate $G(L)$ asserting the following.

- The finite recursive tables through $L$ exist, obey the stated lower bounds and monotonicity, and satisfy their defining computations.
- For each eligible $s$, choice of slots and arity, active positions and free blocks with numerical indices at most $L$, **every coded bit table on the inputs above** has a coded restriction with the indicated widths and homogeneity.

One can code all tables by bit strings of exactly the length of the input enumeration and bound their codes accordingly. At a standard $L$ the computed bounds, input enumerations, truth tables, and substitutions are all of standard finite size. Consequently $K$ satisfies $G(L)$ for every standard $L$, even if it is incorrect about some unbounded arithmetic sentences. Overspill supplies a single nonstandard horizon. At that horizon an individual formula with parameters, evaluated on an internal finite set, gives a bit table by PA induction. There is no step requiring truth uniformly for nonstandard formula codes.

For clarity I would specify twice-iterated Cantor pairing for $p$, or require that PA proves the chosen pairing injective and dominating in each coordinate. External injectivity of an unspecified primitive recursive function alone does not guarantee its injectivity in $K$. This is a harmless choice at lines 357–358. Similarly choose a fixed PA-definable array coding with default zero, independent of the context.

For the second overspill use the assertion for **all** $1\le e\le n<c$ and all $\ell<b_1(e)$ that $p(e,n,\ell)\le L$, with $c\le L$. It holds for every standard $c$. The resulting nonstandard $c$ bounds the required initial segment. This argument does not require the externally true halting set inside $K$.

### Why a standard free block is always available

At each external stage the budget is standard. Only finitely many standard blocks have been activated and every other eligible block above the budget retains at least one free representative. Choose $e_m$ above the budget and preceding choices while forcing $n_{e_m}$ below $c$, the previous height and the next element of an external enumeration of the nonstandard part. Removing finitely many indices preserves coinitiality. Thus $e_m$ and $\ell_m$ are standard, while $p(e_m,n_{e_m},\ell_m)$ is nonstandard. This distinction makes both the later comparison test and indefinitely many subsequent restrictions possible. The sequence of choices need not belong to $S$.

### The diagonal argument must be per specification

Fix the current internal state, one total definable Skolem function $f$, a slot list and the active weak orders. All of these are available to $K$ as parameters or as one fixed defining formula. For each input $z$ form the bit table of $\operatorname{bit}_z(f)$ and use the least coded valid restriction including its substitutions. Take the common answer $d(z)$ for the specification. The specification is realizable since there are enough active ranks and enough free ranks for all slots. The trace of $d$ belongs to $\operatorname{SSy}(K)$. If every standard input gave the corresponding halting bit we would already have $0'$ there. Choose a disagreeing standard input externally and perform **exactly its restriction**.

Different specifications can require different bits and different restrictions. After one choice the next search uses the updated state. The list of specifications is standard finite, the slots and active positions stay unchanged, and subsequent restrictions preserve earlier decisions. These facts distinguish this argument from a search for one bit defeating all specifications. Compositions of Skolem functions with parameters from $K$ are covered by the enumeration since the composition is again definable. No search over the final uncountable family is used.

## 3. The pullback, contexts and directed union, lines 449–563

### A stronger invariant would be false

Two children of one slot can be assigned different free ranks. Their simultaneous assignment cannot then come from the one free rank at their parent. Likewise, immediately after activation two occurrences of a single slot can use different ranks that were forbidden at a free position. So a claim that every later state is a restriction of every earlier one for all assignments would be false.

Here is the exact invariant that suffices. For a fixed finite context $D$, choose $m_D$ so that

- at round $m_D$ distinct labels already have distinct binary prefixes,
- after $m_D$, tokens with the same label tie at all new active positions.

At a completed stage $t$ after this threshold let $B_t(D)$ be the set of tuples of **actual array codes** in $K$ obtained by assigning the active weak orders of $D$ and a distinct rank per represented slot at every remaining free position. These sets are nonempty. The finite active lists can be realized using consecutive ranks, and one uniform prescription in slot order fills even a nonstandard number of free coordinates internally in $K$.

For any two such stages $t'\ge t$,
\[
 \varnothing\ne B_{t'}(D)\subseteq B_t(D).
\]
To see inclusion, work backwards through each finite operation. Groupings and domain restrictions preserve the values of the arrays by substitution. Across a split, each **represented** old slot has just one represented child. Across a new activation, the weak order ties all copies of one label and strictly separates different labels, so the ranks meet the former free requirement. Fixed positions use distinct ranks on the represented slots. If a test needs unused slots they can be filled locally at that test. No single simultaneous extension to every absent slot through the entire history is required.

This proves the claimed persistence even if copies have different ranks at every early active position. A formula or a bit of a Skolem value tested after the threshold is constant on the resulting $B_t(D)$ and persists on all later such sets. Scheduled visits decide each formula, and all finitely many decisions hold together in a sufficiently late $B_t(D)$. Thus the complete type over $K$ is consistent. Compactness is applied to the decisions, not to an asserted nonempty intersection of the $B_t(D)$ inside $K$.

For a subcontext $E$ the coordinate projection of $B_t(D)$ is contained in $B_t(E)$ for all sufficiently late $t$. This inclusion suffices for agreement of the complete types. It also shows that isomorphic relabelings of tokens give the same answers after reindexing. The bit chosen to omit $0'$ for a function at one visit is an ordinary formula with a standard numeral, so it agrees with the complete type even if its separate formula visit takes place later.

### What is directed

Take token sets $[r]$ up to renaming so the collection of contexts is a set. For any two, choose $N$ beyond both tail thresholds and beyond transitivity on the union of labels. Below $N$ take the ordered sum of the two weak orders on disjoint copies. Above or at $N$ use the tournament order of the union with equal labels tied. This extends both contexts on all rounds. Distinct copies can be interpreted by distinct elements even when they have the same unary type.

Every term from either smaller hull therefore has a term in the new hull with exactly the same standard bits, by the projection argument. This gives inclusion of both standard systems. The proof does not form a directed elementary system with a single named representative per label. The latter demand would introduce the very problem the construction is intended to detect.

A finite join enters one larger hull. A real computable from a member is in the same standard system. An infinite binary tree enters one hull and has a path there by overspill on the existence of words passing all prefix tests. Each hull omits $0'$ by the term argument, so their directed union omits it. Finally a one-token type is independent of the context since there is only one weak order on a singleton. At a true halt the rank has a standard finite upper bound, hence is exactly identified by its standard graph. At a selected false halt the original entry is still an increasing image of the active rank, common across all slots, so its comparison in a two-token context is the specified comparison. These are the two separate requirements of Proposition 4.

## 4. The obstruction and its converse

The oracle used in Lemma 3 includes the traces of $H$ and of the comparison of $n_e$ in $K$. A coinitial c.e. set $W$ of false positives would enumerate nonhalting on $H$ by looking for a smaller member of $W$ in that comparison. Outside $H$ nonhalting is immediate. Joining those oracles to the oracle for $W$ gives a decision of $0'$. No internal agreement between $K$ and the alleged realizer on false halts is needed.

For the implication from condition 3 to condition 1 above, let $D$ be any standard system containing $S(T)$ and omitting $0'$. Apply Lemma 3 in $D$ to the discrepancy of each comparison obtained from one chosen code per vertex with the pair comparison in $S(T)$. The search over the block is effective because $b$ is recursive. At true halts least internal witnesses are the standard values, regardless of extra nonstandard witnesses. A bound for each ordered pair suffices. For an unordered pair take both directions, since otherwise a tie on an eventually negative comparison could go undetected. This proves the repair implication for all such supersystems.

For the converse suppose $(L_m)$ repairs $T$. Take disjoint token copies of all finite contexts. For each context $D$ choose $N_D$ such that for all $m\ge N_D$ its weak order is the order of $L_m$ on its labels with equal labels tied. This uses only finitely many pair thresholds. At each round $m$ order the tokens of the contexts with $m<N_D$ first, by the ordered sum of their prescribed weak orders in a fixed well-order of contexts. Then put all remaining tokens in $L_m$ order, tying equal labels. Distinct labels never tie. On each finite set of tokens all copies eventually lie in the second part and the repair agrees with $T$ on its labels. Every finite restriction is therefore an admissible context, and every original context embeds exactly.

The coherent complete types on these finite restrictions have a simultaneous realization over $K$ by compactness. Take the Skolem hull. Every term uses a finite restriction, so its trace is in $S(T)$. Conversely every original context occurs, so all traces of $S(T)$ appear. This proves condition 2 and finishes the equivalence.

There is also a cardinality check. For different vertices $i,j$, if $X_i=X_j$ then neither comparison holds at true halts. Searching each block for either comparison gives an $S(T)$-computable set of false positives containing all sufficiently late $e_m$, contradicting Lemma 3. Thus the $X_i$ are distinct. For a finite list of labels only countably many histories are possible because the tail is prescribed. All hulls are countable. For infinite $I$ this proves $|S(T)|=|I|$.

## 5. Forcing, lines 71–118, and the sharp size

The original two successive thinnings work. The large column root contains the row set, and the row root of the paired supports contains the two column vertices. The counting bound on column patterns uses $|R|\le\aleph_1$. The principal danger is to extend the intermediate combined condition in height. Doing that would impose transitivity on its entire support. Instead define the final condition **directly** as an extension of the four original conditions, using their combined old data. This is what lines 116–118 require.

Here is an independent smaller version. Use $I=\omega_2$ in the same forcing. Below a condition purporting to force a repair choose the row set $A$ of size $\aleph_1$, column set $B$ of size $\aleph_2$, and the conditions $p_{ab}$ as before. Write $F_{ab}$ for their supports. Choose a sufficiently large $H_\theta$ and an elementary submodel $N$ of size $\aleph_1$ containing the assignment $(a,b)\mapsto p_{ab}$, the sets $A,B$, and every member of $A$. Take $b\in B\setminus N$.

Thin the finite supports in this one column to a common height and a delta system with matching root data. Select two rows $a_0,a_1$ outside the root. Then the conditions agree on their intersection and neither support contains the other row vertex. Let
\[
 R=(F_{a_0b}\cup F_{a_1b})\cap N.
\]
The set $R$ and both restrictions to $R$, with heights, belong to $N$ because they are finite data from $N$. Reflect the following finite requirements on a column $b'$ into $N$.

- $b'\in B\setminus R$.
- The two row conditions have those heights and restrictions to $R$.
- They agree on their common support and each avoids the other row vertex.

The original $b$ witnesses existence in $H_\theta$. The reflected $b'$ has both finite supports contained in $N$, so every cross-column overlap is inside $R$. All data on it agree, even across different rows. The old column avoids $b'$ and the new column avoids $b$. This gives precisely the four supports needed in the draft. Choose a fresh level above all four agreement thresholds and put the directed four-cycle there, placing all other vertices before the four corners. Each original support sees just two corners, so all four extension requirements hold.

This produces $|S|=\aleph_2$ over any ground by the injection and upper bound above. Starting with CH the forcing has size $\aleph_2$ and is ccc, and $(\aleph_2)^{\aleph_0}=\aleph_2$ in that ground by boundedness of countable subsets and CH. Nice names therefore give continuum $\aleph_2$ in the extension, with the reverse bound from the generic edge sequences.

As a cross-check, every locally eventually transitive sequence on at most $\aleph_1$ vertices has a repair in ZFC. Enumerate the vertices in order type at most $\omega_1$. When adding one vertex, exhaust its countable predecessors by increasing finite sets $F_k$, starting with the empty set. At round $m$ take the largest $k\le m$ for which inserting the new vertex in the existing linear order can honor its prescribed comparisons on $F_k$. Such an insertion exists eventually for each fixed $k$, since the old order eventually matches the tournament on $F_k$ and the tournament eventually orders the enlarged finite set. Insert at a suitable cut, leaving old orders unchanged. At limit stages take unions. This recovers exactly the threshold expected from [Scott and Knight–Nadel as presented by Gitman, Theorems 1.2–1.3](https://arxiv.org/pdf/0801.4364).

## 6. A fixed-model diagnostic in ZFC

This test uses the arithmetic construction, so it is a consequence of the lemmas under audit, not independent evidence for the correctness of those lemmas. It distinguishes failure to extend a given model from failure of realizability. The relevant formulation is [Gitman's Definition 1.6](https://arxiv.org/pdf/0801.4364#page=3).

**Claim.** In ZFC the construction yields a model $M$ of cardinality $\aleph_1$, a realizable Scott set $S$ of size $\aleph_1$ containing $\operatorname{SSy}(M)$, and $X\in S$ such that no elementary extension $N$ of $M$ has
\[
 X\in\operatorname{SSy}(N)\subseteq S.
\]
This would refute the unrestricted $\omega_2$-Ehrenfeucht principle. It does not concern the restricted principle for arithmetically closed proper Scott sets.

**The gap.** Construct a pairwise almost disjoint family of infinite sets $A_\alpha,B_\alpha\subseteq\omega$ for $\alpha<\omega_1$, disjoint within each pair. Start with countably many disjoint pairs, all sets mutually disjoint. For $\alpha\ge\omega$ enumerate the earlier ordinals bijectively as $\beta_i$, $i<\omega$. Take a point above $i$ in $B_{\beta_i}$ for $A_\alpha$ and one above $i$ in $A_{\beta_i}$ for $B_\alpha$, avoiding both sets of all earlier indices in that enumeration and all points already chosen at this stage. Almost disjointness makes the choices possible. Taking just the chosen points gives the required almost disjointness by induction.

There is no $C\subseteq\omega$ containing every $A_\alpha$ modulo finite and meeting each $B_\alpha$ finitely. Otherwise, on an uncountable set of indices the exceptions would all be below the same integer $k$. Pick an $\alpha$ in that set with infinitely many predecessors in the set, then one such $\beta_i$ with $i>k$. The point of $A_\alpha\cap B_{\beta_i}$ above $i$ contradicts the common bound.

**The old orders.** Take distinct labels $l_\alpha,u_\alpha$ and one more label $w$ in Cantor space. On the old labels at round $m$ take the linear order of the following four consecutive groups, with a fixed linear order inside each group.
\[
 \{l_\alpha:m\notin A_\alpha\}
 \quad<\quad\{u_\alpha:m\in B_\alpha\}
 \quad<\quad\{l_\alpha:m\in A_\alpha\}
 \quad<\quad\{u_\alpha:m\notin B_\alpha\}.
\]
Add the edges $l_\alpha\to w$ and $w\to u_\alpha$ at every round. Each fixed lower–upper pair is reversed only finitely often, so every finite restriction is eventually transitive. The old orders are exact linear orders at **every** round. No extra label for the cut between the middle groups is used.

Apply the arithmetic construction to this sequence. On the old labels choose a single token per vertex with precisely the given old orders at all rounds. Every finite restriction is admissible and they agree, so compactness over $K$ and the Skolem hull give a model $M$ with $\operatorname{SSy}(M)\subseteq S(T)$. It has size $\aleph_1$ since distinct old labels have distinct comparisons at a selected position and the hull has at most that size. Set $S=S(T)$ and $X=X_w$. The preceding repair argument for $\aleph_1$ shows $S$ is realizable, also a consequence of Knight–Nadel.

Suppose there is an elementary extension $N$ as in the claim. Retain the **original arrays** of the old tokens and use a code for $X_w$ in $N$ with the least-value convention of Proposition 4. Denote these values at $(e_m,\ell_m)$ by $v_{i,m}$. The comparisons of old arrays remain exact for every $m$ by elementarity. For comparisons with $w$, the new comparison traces lie in $\operatorname{SSy}(N)\subseteq S$ and the prescribed pair traces lie in $S$. Apply Lemma 3 in $S$ to get for each $\alpha$, eventually,
\[
 v_{l_\alpha,m}<v_{w,m}<v_{u_\alpha,m}.
\]
The pair traces need not belong to $\operatorname{SSy}(N)$, since only their joint membership with the new comparisons in the omitting ideal $S$ is used.

Now form the external set
\[
 C=\{m:\exists\alpha<\omega_1\
     (m\in A_\alpha\ \land\ v_{l_\alpha,m}<v_{w,m})\}.
\]
It contains every $A_\alpha$ modulo finite. For fixed $\beta$ and sufficiently late $m\in B_\beta$, the new value is below $v_{u_\beta,m}$, which is below **every** $v_{l_\alpha,m}$ with $m\in A_\alpha$ by the exact old order. Thus $C$ meets each $B_\beta$ only finitely, a contradiction.

The quantifier change is essential. In an arbitrary realizer the old orders only have to agree eventually **per pair**. That is insufficient to separate these two families because the witness $\alpha$ in the definition of $C$ can vary with $m$. In an elementary extension the old orders are fixed simultaneously at every round.

## 7. Relation to the earlier project

- [Standard-cut extension, sections on cut filling and relative jumps](scott-standard-cut-extension-2026-12-10.md). The old coinitial false halts are the clock here. Lemma 3 adds a uniform consequence for any discrepancy enumerable in the ideal. It avoids assuming a common model for the two comparisons. The same note already singled out cycles of pair types as a difficulty for global coherence. What was missing was a way to constrain **every** choice of representatives.
- [Coinitial sampling](scott-coinitial-diagonal.md). The failure of simultaneous sampling for uncountably many arbitrary predicates does not apply. Each application of the cut lemma involves one pair. At a selected position the linearity of the comparison comes from one actual model, so the proof never takes the supremum of the pairwise thresholds.
- [Countable-overlap amalgamation](scott-countable-overlap-amalgamation.md) and [local representations](scott-rootless-amalgamation.md). These separated finite compatibility from a coherent global choice. Here copies give enough compatibility for an ideal and for paths. Actual global representatives would additionally impose a repair. The converse above shows exactly when they can be chosen in this construction.
- [Correlated Cohen realization](scott-correlated-tree-realization.md) and [branch masks](scott-tree-uniformization.md). Those examples separated failure of amenability or a particular choice of charts from failure of realization. The correlated example is arithmetically closed, so the missing-jump argument cannot apply to it. The new obstruction is necessary for any realizing model. It does not decide the previous arithmetically closed random candidates.
- [Standard-system intersections v4, Theorem 10](standard_system_intersections_v4.tex). The binary splitting and finite formula schedule are familiar. The earlier construction uses density to build a single coherent model whose standard system generates the target with one decoder. The present proof uses rank substitutions and produces a family of hulls. If the target has no realizer, adjoining the v4 decoder to that particular hull while keeping all traces inside the target is impossible by Turing closure. The fixed-model example above is a separate obstruction and does not assert its prescribed real is the v4 decoder.

## Editorial priorities

I would put the reverse-induction invariant and representative-first filling into Lemma 5, state $G(L)$ using the normalized bit tables, specify a PA-provable pairing, and give the $B_t(D)$ proof of Lemma 6. In the forcing proof, say explicitly that the intermediate height-$h$ union is only a table of old values. A stronger condition extending that union in the forcing order would be required to be transitive on its whole support at the fresh level. The direct extension of the four originals is the valid move.

The two additional results in Sections 5 and 6 of this audit are mathematically separate from verifying the existing proof. They should receive independent review together with the central thinning and projection arguments. I made no change to the original paper.

