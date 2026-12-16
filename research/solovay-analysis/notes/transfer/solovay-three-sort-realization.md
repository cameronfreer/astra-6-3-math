# Realizing the entire predicative third sort with Power Set

Let $A=(I,S)$ be any set-sized Henkin model of full second-order arithmetic. Write $\mathrm{Def}(A)$ for the family of subsets of $S$ definable over $A$ by a standard second-order formula with real and integer parameters. There is a set model $M$ of Extensionality, Empty Set, Pairing, Union, Power Set, Infinity and Foundation whose three successive arithmetic sorts are exactly
$$
  (\omega^M,\mathcal P^M(\omega^M),
       \mathcal P^M(\mathcal P^M(\omega^M)))
   \cong (I,S,\mathrm{Def}(A)).
$$
In particular the third domain is an actual set in $M$. The model supports all predicative third-sort comprehension (allowing previously admitted third-sort parameters), in addition to the trace Separation instance on the integers. Membership queries of unbounded arity or depth in arbitrary higher-rank objects are outside the statement.

Use the extensional envelope $D_0\subset D_1\subset\cdots$ from [the trace construction](solovay-trace-realization.md). Thus $D_0$ is Ackermann-coded $\mathrm{HF}^I$, $D_{m+1}$ represents all external subsets of $D_m$, $O$ represents all its von Neumann integer codes, and $D=\bigcup_mD_m$. The fixed alphabet $J=D_0\cup\{O\}$ has a coding by $I$ using a distinct tag for $O$; the codes of members of every $d\in J$ are arithmetically definable uniformly in the code of $d$. For $s\in S$ let $[s]$ be the representative whose elements are exactly the $J$-objects with codes in $s$ (choose a bijective coding). It exists by stage $D_2$. External extensionality makes $s\mapsto[s]$ injective.

For an object $v$ write $\tau(v)$ for the codes of its members in $J$. When the traces of its children belong to $S$, put
$$
 A_1(v)=\{\tau(u):u\in v\},\qquad
 A_2(v)=\{s\in S:[s]\in v\}.
$$
Call $x$ admitted if for every finite descendant $t$ of $x$, including $x$, and every standard $k\ge0$, the following hold for $v=\bigcup^kt$:

1. $\tau(v)\in S$ and every $\tau(u)$ for $u\in v$ belongs to $S$.
2. Both $A_i(v)$ belong to $\mathrm{Def}(A)$.
3. Whenever $v$ has elements their rank labels have a minimum; use the label order $I+\omega$ from the trace construction.

The separate condition on child traces follows also from hereditary admission: an element of $U^kt$ is reachable from $t$ by a chain of length $k+1$. These are external tests at each fixed standard depth; there is no uniform projective truth predicate among the hypotheses.

**Basic objects.** Every $d\in J$ is admitted by arithmetic coding. More generally every $[s]$ is admitted. All its members are in $J$, and so are the members of every positive iterated union, since $J$ is transitive. Each fixed iteration produces a real in $S$ by arithmetic comprehension. For any such $v\subseteq J$, both $A_1(v)$ and $A_2(v)$ equal the family of reals coding the member sets of the $d\in v$, uniformly definable from $\tau(v)$. Bottom rank labels of any such nonempty family have a least member by induction in $A$ when there is a bottom element; its only other possible element is $O$. This also verifies the minima for finite descendants. All arithmetic graphs are represented exactly as in the trace construction.

**Sets of low objects.** For $F\in\mathrm{Def}(A)$ the set $W_F=\{[s]:s\in F\}$ exists at a bounded stage of $D$. It is admitted. At its root $A_1(W_F)=A_2(W_F)=F$. The test $d\in W_F$ for $d\in J$ asks whether the uniformly arithmetical code of the member set of $d$ belongs to $F$, and therefore supplies $\tau(W_F)\in S$ by comprehension. Likewise $\bigcup W_F$ is the $J$-set coded by $\{i:\exists s\in F\ (i\in s)\}$; its positive iterated unions were just treated. The rank labels of root members can take bottom ranks or either of the first two new-stage labels. The set of bottom ranks occurring is definable over $A$ by applying $F$ to the coded extensions of bottom objects of each rank. If nonempty, it has a minimum. The two remaining possible labels are a finite ordered set. This gives the root minimum; all proper descendants were already treated.

**Closure.** The admitted domain is transitive for the envelope relation. Union shifts the registered iterates. For a pair $\{a,b\}$ the zeroth trace is finite, $A_1$ consists of the two traces, and $A_2$ consists of the traces of those of $a,b$ which are literally subsets of $J$ and have such codes. Each of these is a definable finite family using real parameters, including when it is empty. The positive iterated unions of the pair are unions of the corresponding iterates of its constituents. All three profiles take unions to unions, and a union of two nonempty min-attaining label sets attains the smaller minimum.

For $x$ admitted take $z=\{u:u\text{ admitted and }u\subseteq x\}$. This is represented in a bounded stage as in the trace construction. The zeroth trace of $z$ on alphabet $J$ tests $d\subseteq x$ for each $d\in J$ by the arithmetic membership relation on $J$ with oracle $\tau(x)$. At the root,
$$
 A_1(z)= A_2(z)=\{s\in S:s\subseteq\tau(x)\}.
$$
The forward inclusions follow by taking traces or actual $J$-subsets. Conversely $[s]$ itself is admitted and is a subset of $x$, including when $s$ is empty. No choices of enumerations of $x$ are involved. The empty set is of least label among the members of $z$. Singletons are available by Pairing, hence $\bigcup z=x$; the remaining iterates and all descendant checks follow. The model's Foundation and identification of $O$ as its least inductive set follow as before.

**Three sorts.** An admitted subset of $O$ is represented by an $S$-real by trace; every $S$-real gives such a subset after changing the alphabet to the codes of the von Neumann integers. This change of code and its inverse are arithmetic. A family of these reals in $M$ has definable extension by $A_2$. Conversely each member of $\mathrm{Def}(A)$ is represented by the corresponding $W_F$ using the recoding to $O$; the preceding construction verifies every such $W_F$ simultaneously belongs to $M$. Two applications of internal Power Set assemble the sorts. If a predicative formula has previously admitted third-sort parameters, substituting their defining old-language formulas preserves old-language definability, so both its real and its class comprehension hold.

**Pointwise tests.** For arbitrary $t\in M$, any fixed analysis formula $\psi(n,s,a)$ with coded parameter $a$, the real
$$
 \{n:\exists u\in t\ A\models\psi(n,\tau(u),a)\}
$$
belongs to $S$, since $A_1(t)$ is definable. In particular this covers the test $\exists u\in t\;(O\in u\land n\in u)$ that fails in the original unary-trace model. Internally finite lists $F,G$ of alphabet elements can be used to prescribe $F\subseteq u$, $G\cap u=\varnothing$, simultaneously and uniformly; repeated labels or intersecting prescribed lists are handled by these literal conditions. For relative power the canonical witness when $F\subseteq x$ and $F\cap G=\varnothing$ is $[s_F]$, even for a nonstandard finite $F$: $s_F$ codes an internally finite bottom list and the optional $O$ tag.

## The open step

Quantification over all subsets of the real sort in this model ranges over $\mathrm{Def}(A)$. Truth in that larger structure can define new reals outside $S$. Establishing arbitrary finite Separation and Replacement while retaining a given projective sentence still requires a different construction or model change.
