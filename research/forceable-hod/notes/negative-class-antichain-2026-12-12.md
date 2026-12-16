# A class version of the tower via bounded antichains

12 December 2026. This gives the class-forcing steps conditional on the preparation, activation and controlled-run lemmas. It uses no inaccessible cutoff. In particular the proof that the final orders are pretame does not assume the forcing theorem for those orders.

## 1. The prepared universe and classes

Start in \(L\) with no inaccessible. Use the class \(S\) of bounded preparation conditions from [the preparation argument](negative-preparation-factorization-2026-12-12.md), with bounded projections \(S_i\) and \(K_i=L[G_i]\). Write \(G\) for the full preparation generic, \(K=L[G]=\bigcup_i K_i\). It suffices to use the classes \(\mathcal C\) first-order definable over \((K,\in,G)\) with set parameters. The forcing and preservation arguments for \(S\) in §8 of the preparation note allow the additional predicate for \(G\). Indeed the atomic statement \(\tau\in G\) is bounded by the support of \(\tau\) and a rank bound on its possible values, since a condition explicitly contains its ordinal support bound. Atomic comparisons therefore reduce to a bounded projection. The same reduction and formula induction work in \(K_i\) for the union \(S/G_i\) of the bounded quotients, using the lower generic \(G_i\) together with the remaining generic to recover \(G\). The projected lower orders are sets, and their restrictions are complete projections. Equivalently, one can factor at the set projection \(S_i\) first. A dense class of quotient conditions definable over \(K_i\) from set parameters corresponds below a condition of \(G_i\) to a dense class over \(L\) by the ordinary set forcing theorem for \(S_i\). To see density, take a name for a stronger ground quotient condition, decide its value by strengthening the lower part, and lift the decision through that value. This proves genericity over \(K_i\) and the elementary factorization.

The reductions for Separation and Collection in the preparation proof use the same dense classes with the additional predicate. Thus \((K,\mathcal C)\) satisfies GBC. A set-like global well-order is available by assigning each set its least constructible name in the canonical set-like order of \(L\). The definable classes and the forcing relations just used are for fixed formulas, so no uniform truth class is required. We work with these classes even if more are available externally. A \(\mathcal C\)-definable family of dense classes can always be discussed over the preparation quotient by its defining formula, the predicate \(G\), and names for its set parameters. No name for this family as a *set* is required.

Use \(P^n\), the actual tree rectangles on \([n,\mathrm{Ord})\) with bounded support, as in [the tower note](tower-and-grounds-2026-12-12.md) §2. Regard trailing tops as omitted. The order is tree inclusion. Equivalent certificate tags can be dropped by canonicalization. These orders are separative. If an inclusion fails at some index, restrict to a node of the smaller candidate tree omitted by the other tree. The restriction preserves its certificate, only lengthens a stem, and changes only one coordinate below each later cut. It gives an incompatible condition. A top is available.

## 2. Controlled runs used below

Fix an infinite successor-index cardinal \(\lambda=\kappa_m\), where \(m=k+1>0\). Work over \(K_m\). The residual preparation \(S/G_m\) has a forcing theorem as above. We use pairs \((s,\dot w)\) of a condition of this preparation and a name for a \(P^m\) rectangle. A strengthening strengthens the preparation and forces coordinatewise inclusion of the rectangle. We can also use the localized comparison \(\preceq_m\) from §4 of the preparation note for lower bounds at limits. It implies the separative comparison, and all earlier forced statements persist. If a genuine strengthening of a single specified earlier preparation condition is needed, refine the lower prefix to a witness of the comparison and lift. We do not need a common lower bound of infinitely many conditions in \(G_m\).

The following are the exact inputs from [activation](activation-by-pure-rounds-2026-12-12.md) and [the joint run](tower-and-grounds-2026-12-12.md) §3.

* Between consecutive selected checkpoints arbitrary strengthenings are allowed. From such a move the simultaneous activation gives a selected response below it. At every limit of length \(<\lambda\) the mixed intersection gives a selected lower bound. The actual rectangle there is forced to extend each previous move.
* Supports may grow. Every proper stage of a run of length \(\lambda\) is a set-length initial segment, and its support supremum is an ordinal. The entry at a new supremum is initialized by the height-zero historical top and the height-one pair of the zero anchor and the controlled actual intersection.
* The lower preparation through \(m\) is frozen. Active trees begin at \(m\) itself. There is no cut at \(m\). Thus in the pure restoration one may start the last-failure cutoff at \(m\), filling below it with the fixed rank-zero convention. All higher auxiliary closure degrees are sufficient for lengths \(<\lambda\), even if there is a club-shooting coordinate at \(m+1\).

These are operations on preparation names for set rectangles. They do not require a forcing theorem for \(P^m\). In particular an arbitrary move can be selected by testing assertions about rectangles in the prepared universe by the forcing theorem for \(S/G_m\). A bounded collection of data needed for a move can be exposed as in §7 of the preparation argument. In the class version each set name has bounded support, and if the names are chosen conditionally one first bounds their supports by deciding the selected set of names. Alternatively run the full-union version of the fusion there. The possible ground values of a condition selected through a bounded projection are bounded in support since that projection is a set.

In \(K_m\) such runs, even of length \(\lambda\) **without a last bound**, are set recursions. Use least witnesses in a definable well-order of \(L[G_m]\). Every choice involving the final preparation uses a fixed formula of its residual forcing relation. The existence of an intervening move, including a nonexistence test for some further extension, is an ordinary first-order assertion there. We use a completed run of length \(\lambda\) only to obtain a contradiction, never to take an intersection of \(\lambda\) many trees at coordinate \(m\).

## 3. The set of possible prefixes

Fix \(n<m=k+1\). In \(K_m\) let \(A\) be the set of all prefixes on \([n,m)\) from the old alphabet satisfying every internal certificate and public witness requirement. Include a certificate at \(k\) specifying the bounded input needed from coordinate \(m\), but leave the test on that input open. The data defining this alphabet, including all the local trees at \(k\), are available in \(K_m\). There are \(\le\lambda\) such prefixes. The part on \([n,k)\) has at most \(\kappa_k\) possibilities by the rectangle count. The alphabet and its requirements are unchanged in the full \(K\), since all such sequences have bounded codes of length \(\le\lambda\), and the relevant tables were fixed by stage \(m\).

For \(y\in 2^\lambda\) put

\[
 R(y)=\{a\in A : \text{the final certificate of }a\text{ is extended by }y\}.
\]

If \(y\in K_m\), this set forcing is \(\lambda\)-cc in \(K_m\). The local coder \(Q_k(y)\) is \(\lambda\)-cc there by the fixed diamond at \(\lambda\) and the binary construction. Here the input itself belongs to the model, so the bounded-sequence hypothesis for that local result is automatic. Given \(\lambda\) many prefixes, thin to \(\lambda\) with the identical part below \(k\). Two last-coordinate trees are compatible in \(Q_k(y)\). A common stronger tree with a certificate along \(y\) can be appended to this same earlier part. Any public witness at \(k\) or adjacent predecessor certificate remains valid by stem extension. Thus two of the prefixes are compatible in \(R(y)\).

At an actual rectangle \(w\) on the upper tail a prefix \(a\) can be attached if its last certificate is extended by the stem of \(w_m\). We write \(a*w\) for the resulting condition of \(P^n\). Public requirements at cuts strictly beyond \(m\) are unaffected by changing the initial segment through \(k\). In particular if \(a\) can be attached to \(w\), it can be attached to any stronger upper tail.

## 4. Greedy selection of witnesses

Let \(p\in P^n\) and let \(\langle D_j:j<\mu\rangle\) be a uniformly \(\mathcal C\)-definable family of dense classes below \(p\), with \(\mu<\lambda\). There is **no bound on the support of \(p\)** relative to \(m\). We prove the following in \(K\).

There are a tail \(w\le p\restriction[m,\mathrm{Ord})\) and a set sequence \(d_j\subseteq D_j\) such that

1. \(d_j\) is predense below \(p'= (p\restriction[n,m))*w\) for every \(j\).
2. The tail \(w\) extends the tail of every witness in every \(d_j\).

To prove this work over \(K_m\) with names for the parameters. Start below any residual preparation condition forcing the assumptions. Refine to decide \(a_0=p\restriction[n,m)\in A\), and start the controlled run with the named tail of \(p\). Keep lists of earlier witnesses for each \(j\), with their prefixes decided as elements of \(A\). The actual tail always extends every recorded witness tail.

At a stage with current pair \((s,\dot w)\), check whether there are \(j<\mu\), a further pair \((s',\dot v)\) and \(a\in A\) such that \(s'\) forces the following in the preparation.

* \(a\le a_0\), and \(a\) is attachable to \(\dot v\).
* For each earlier prefix \(a'\) recorded for \(j\), **no** extension \(v'\le\dot v\) has an attachable prefix \(c\le a,a'\).

These assertions quantify only over sets in the prepared universe, with \(P^m\) a definable class. If the test succeeds, use density in that universe to choose a name for \(q\in D_j\) below \(a*\dot v\), strengthening the preparation if needed. Decide \(q\restriction[n,m)=a_\alpha\in A\). Record \(j\), this prefix and the name of the witness \(q\). The next intervening tail is \(q\restriction[m,\mathrm{Ord})\), or a strengthening of it. Further refine the tail and preparation to decide a particular binary string \(u_\alpha\in K_m\) of length at least \(\alpha+1\) extended by the stem at \(m\), where \(\alpha<\lambda\) is the stage number. This is possible by basic tree restriction and the bounded-sequence agreement of \(K\) with \(K_m\). Then use the selected response. At each proper limit use the controlled lower bound.

If this never stops, the strings \(u_\alpha\) are compatible by descent. Their union \(y\in 2^\lambda\) belongs to \(K_m\) by the set recursion of §2. Each recorded prefix belongs to \(R(y)\), because all sufficiently late stems extend its last certificate. For some \(j\) there are \(\lambda\) recorded prefixes by regularity. They are pairwise incompatible in \(R(y)\). Indeed if \(c\in R(y)\) were a common refinement of two such prefixes, its final certificate would be extended by some sufficiently late \(u_\alpha\). At that later stage the tail name and the fixed \(c\) therefore force a possible joint attachment, contrary to the second test at the later of the two chosen witnesses. This contradiction uses only a *single later stage* in the preparation. It does not require a generic containing the entire run. This contradicts §3.

Consequently the process stops at some \(\xi<\lambda\). The stopping pair forces the stated two conclusions for the interpretations of the recorded set of witnesses and the current tail. For if some preparation extension forced a condition below \(p'\) incompatible with all \(j\)-witnesses, strengthen to fix \(j\) and the offending prefix in \(A\). Its upper tail is below the current tail and hence below all earlier witness tails. Any further tail with a common attachable prefix would yield compatibility. Thus the offending prefix and its tail would have passed the continuation test. This proves predensity. The witness names form a set in \(K_m\) and their evaluations form a set in \(K\). The argument was available below any initial preparation condition forcing the assumptions. Its conclusion therefore holds in the actual \(K\).

Taking \(m\) sufficiently large for each family proves pretameness of every \(P^n\). Keeping a fixed \(m\) for all initial conditions when \(\mu<\kappa_m\) will be important below.

## 5. The forcing theorem and Power Set

The external class-forcing input is Stanley's theorem that a pretame class forcing has the forcing theorem, and its preservation of GBC without Power Set. See Holy, Krapf and Schlicht, [*Characterizations of pretameness and the Ord-cc*, Theorems 2.4 and 3.1(1)](https://www.dmg.tuwien.ac.at/holy/Pretameness_revised.pdf). They phrase the generic-extension version for countable transitive models. For the formal strength, Gitman, Hamkins, Holy, Schlicht and Williams explicitly note in [*The exact strength of the class forcing theorem*, p. 34](https://arxiv.org/pdf/1707.03700#page=34) that the pretame case is provable in GBC. Only this case and the elementary preservation argument are needed. In particular the dense reductions for Collection use set many chosen witness names and the truth lemma for a fixed formula, as in Theorem 3.1(1). No general class recursion axiom is being used. In a syntactic forcing proof the assertions about generics use the corresponding forcing relations for each fixed formula.

When uniformity over all starting indices is needed, take the class lottery sum of the \(P^n\), with one common top and mutually incompatible branches indexed by the ordinals. It is pretame by choosing one branch and applying the reduction there. Its forcing relation restricted to a branch supplies the corresponding relation uniformly for any fixed formula. In the final extension by \(P^0\) the predicate \((i,x)\mapsto x\in U_i\) is also uniform. The old set universe is a class in that extension via its check class name. Thus one may quantify over all old set names for \(P^i\), using the old projection data and the class \(F_0\) to evaluate them with the projected filter. This permits a least-index argument inside the extension, with no appeal to external well-foundedness of its ordinals.

Let \(F_n\) be generic for \(P^n\) and \(U_n=K[F_n]\). The preceding result gives GBC without Power Set, in particular Separation with the generic class predicate and Collection. Here is a direct argument supplying Power Set without first analyzing any further quotient.

Given an ordinal \(\mu\), fix one successor \(m>n\) with \(\kappa_m>\mu\). Use the same \(A\) from §3 for every name and every starting condition. Put

\[
 J=\{a\in A:\ \exists v\in F_n\ (v\restriction[n,m)\le a)\}.
\]

This is a set by Separation. Every \(Y\subseteq\mu\) in \(U_n\) has a set name. In the ground apply §4 to the \(\mu\) dense classes deciding the bits of this name. The reductions can be made below every given condition, so choose a resulting \(p'\in F_n\) with its witness sequence \(\langle d_j:j<\mu\rangle\in K\).

For a witness \(q\) in this sequence, \(q\in F_n\) iff \(q\restriction[n,m)\in J\). In the reverse direction use a filter member witnessing the prefix inequality and a common strengthening in the filter with \(p'\). The latter's upper tail extends that of \(q\) by §4(2), so the common strengthening is below \(q\) at every coordinate. Predensity supplies at least one witness in the filter for each bit. Hence there is \(B\in\mathcal P(\mu\times A)^K\) such that

\[
             Y=\{j<\mu:\exists a\in J\ ((j,a)\in B)\}.
\]

Take \(B\) to record the prefixes of the positive witnesses. Conversely each old \(B\) gives a subset of \(\mu\) by this formula. The old power set is a single set in the extension, and Replacement on it therefore gives the entire new power set of \(\mu\). By Choice every set can be coded by an ordinal-sized enumeration, yielding Power Set generally. Thus each \(U_n\) satisfies ZFC.

## 6. Tail projections and the bounded quotient

For \(n<m\), projection from \(P^n\) to \(P^m\) is literal tail restriction. Any tail can be padded by tops, and any strengthening of the tail of \(p\) can be lifted by keeping the prefix of \(p\). If \(m\) is a cut, the public witness at \(m\) is preserved by stem extension. Requirements strictly higher ignore a bounded initial change. Let \(F_m\) be the upward closure of the projected filter. It is generic for all the ground dense classes by lifting. In \(U_n\), its class is definable from \(F_n\) and the ground projection class, so every set \(P^m\)-name can be evaluated there. In particular \(U_m\subseteq U_n\).

In \(U_m\) let \(R=P^n_m\) be the set of \(K\)-prefixes on \([n,m)\) satisfying the internal requirements and passing the endpoint test. For a successor \(m\) this is exactly \(R(x_m)\) of §3. For a cut \(m\) a prefix must have some level \(h\) such that \(r^m_h(x_m\restriction h)\) eventually extends it. Here \(x_m\) is the union of the generic stems, of length \(\kappa_m\) by the arbitrary basic restrictions. All its bounded initial segments lie in \(K\). The alphabet, lower tables and level system at \(m\) are ground sets, so \(R\in U_m\). In both cases a prefix passes precisely when it can be attached to some condition of \(F_m\). In the cut case, after choosing the witnessing height choose a filter member with a sufficiently long stem.

The upward closure \(H\) in \(R\) of the prefixes of \(F_n\) is generic over \(U_m\). To check this take a set name over \(P^m\) for a dense subset \(D\) of \(R\), with a condition \(t\in F_m\) forcing density. Below any rectangle projecting below \(t\), the projected condition forces the old prefix into \(R\). Strengthen the projection to force a particular old prefix \(a\) below that prefix into \(D\). This uses the forcing theorem for \(P^m\) and the fact that the alphabet is a set in \(K\). For a cut endpoint strengthen again to choose the witnessing height. In either case decide a sufficiently long initial segment of \(x_m\) by an actual basic restriction of the tail tree there. The chosen \(a\) is now attachable. Graft it onto the strengthened tail. This gives a dense subclass below the original projection requirement, definable in the ground from the name and condition. Hence \(H\) meets \(D\).

For every \(p\in P^n\),

\[
 p\in F_n
 \quad\Longleftrightarrow\quad
 p\restriction[m,\mathrm{Ord})\in F_m
 \quad\text{and}\quad
 p\restriction[n,m)\in H .
\]

For the reverse implication take a common refinement in \(F_n\) of members witnessing the two inequalities separately. Thus \(U_n=U_m[H]\). To justify evaluation of names in the reverse inclusion \(U_n\subseteq U_m[H]\), for an individual set \(P^n\)-name collect the set of all tail conditions occurring throughout its subnames. Its intersection with \(F_m\) is a set of \(U_m\) by Separation with a class parameter. That set and \(H\) suffice to evaluate the given name by set recursion. The forward inclusion \(U_m[H]\subseteq U_n\) follows from \(H\in U_n\). This argument does not require the entire projected generic class to be a set. The same proof gives the intervening projections between the bounded quotients, or one can check those projections directly by the identical grafting rule.

## 7. No new short sequences

For any successor \(n>0\), work over \(K_n\) as in §2 with \(m=n\) there. Given any \(\xi<\kappa_n\) uniformly \(\mathcal C\)-definable dense open subclasses of \(P^n\), and any starting condition, take names for their parameters and the condition in the residual preparation. Start under an arbitrary preparation condition forcing the assumptions. In the controlled run meet the indicated dense open class at each intervening move. The residual preparation forcing theorem permits a strengthening choosing a name for such a move. At any limit up to and including the last stage the length is \(<\kappa_n\), so the mixed lower bound is available. The final preparation condition forces that its named rectangle meets every dense open class by descent. Thus the intersection is dense in the actual \(K\). This argument uses the elementary preparation forcing relation on fixed definitions of the classes. It also applies to the classes deciding ordinals of a \(P^n\)-name, since the forcing theorem for \(P^n\) is now available in \((K,\mathcal C)\).

It follows that \(U_n\) and \(K\) have the same ordinal sequences of length \(<\kappa_n\). For a cut \(n\), use §6 with \(m=n+1\). The single-coordinate quotient is \(Q_n(x_{n+1})\). In \(U_{n+1}\) all ordinal sequences of length \(\le\kappa_n\) belong to \(K\) by the successor result. The bounded history system and its closure along the actual upper input are therefore available, including the literal intersection operation. The local coder is \(<\kappa_n\)-closed, giving the desired conclusion at \(n\). At zero the assertion is empty.

The same use of a dense requirement with one activation gives cofinally many designated hits at a specified active cut, and gives nonzero stems at all cuts on any prescribed bounded interval above a successor start. These requests use bounded parameters, so the direct class argument with the preparation forcing relation suffices.

## Scope

With these conclusions, the arguments on preservation of the regulars, exact intersections, path recovery, and grounds in [the tower note](tower-and-grounds-2026-12-12.md) §§4–7 can be performed with \(X_i=U_i\) and the whole \(K\) in place of a rank segment. For every **set** only bounded intervals of the projection chain are needed. The proof here remains conditional on the local tree arguments and the controlled-run construction. In particular the greedy stopping proof cannot rectify a failure to take lower bounds at a proper stage of a run.
