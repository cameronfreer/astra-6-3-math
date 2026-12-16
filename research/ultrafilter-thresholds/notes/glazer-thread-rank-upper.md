# Upper bounds for nonprincipal ultrafilters at low finite ranks

Working draft under review. See [the lower bound](ultrafilter-finite-ranks.md) and [the compact-set construction](glazer-thread-conservativity.md), §§11–17. Write \(R=2^\omega\), \(U_n\) for a nonprincipal ultrafilter on \(V_{\omega+n}\), and \(\Theta\) for the least ordinal not surjected by \(R\). The identifications start with \(\omega\simeq V_\omega\) by the coding of hereditarily finite sets. Thus the successive domains, up to canonical bijection, are
\[
              R,\quad \mathcal P(R),\quad\mathcal P^2(R),\quad
              \mathcal P^3(R).
\]

## A. A distributivity calculation in ZF

Assume \(V=L(R)\). Every set is definable from ordinals and finitely many reals, which can be joined to one real. Indeed in the usual constructible hierarchy over the transitive closure of \(\{R\}\), a definition at a successor stage uses finitely many parameters from earlier levels. Induction yields such a definition in the universe, since every level is definable from the ordinal and \(R\), and \(R\) itself is definable.

There is one ordinal-definable family \((f_\alpha:0<\alpha<\Theta)\) of surjections \(R\to\alpha\). For each \(\alpha\) use the least ordinal definition code which defines such a surjection using some real parameter. For an input pair \((x,y)\) use the value at \(y\) for parameter \(x\) if that code actually defines a surjection, and zero otherwise. Ordinal definition codes can use satisfaction in set-sized rank segments. Use \(R^2\simeq R\). This family also gives

* regularity of \(\Theta\), since a cofinal list of length \(<\Theta\) could otherwise be combined with the indicated surjections,
* an injection \(\Theta\to\mathcal P(R)\), by coding the prewellorder induced by \(f_\alpha\) as a set of reals, with a separate code at zero,
* an injection \(\mathcal P(\mu)\to\mathcal P(R)\) for each fixed \(0<\mu<\Theta\), by inverse image under \(f_\mu\).

Let \(H=\mathrm{HOD}\), or \(\mathrm{HOD}_S\) for a fixed set of ordinals \(S\). The following direct argument is the antichain calculation behind Vopěnka forcing and Easton's lemma. For background on ordinal-definable forcing see [Jech, Theorem 15.46](https://fa.ewi.tudelft.nl/~hart/37/onderwijs/set_theory/Jech/15-applications_of_forcing.pdf#page=25).

Fix an ordinal \(\mu\) regular uncountable in \(H\). Suppose that for every \(x\in R\) there is an \(\mathrm{OD}_S\) subset \(X\subseteq R\) containing \(x\) with no surjection \(X\to\mu\) in \(V\). Let \(P\in H\) be \(<\mu\)-closed there. Then every sequence in \(V\) of \(<\mu\) open dense subsets of \(P\) has dense intersection. In particular \(P\) adds no reals over \(V\).

To prove it, fix a sequence indexed by \(\xi<\eta<\mu\), and express it by a single definition with ordinals and \(x\) as parameters. Choose \(X\) as above. For \(y\in X\) let \(D_\xi(y)\) be the corresponding dense open, using \(P\) itself whenever the definition fails to give such a sequence. We find an extension meeting the dense open simultaneously for **all** \(y\in X\). Given a current condition \(p\), for fixed \(\xi\) pass to a stronger condition \(q\) with
\[
                   \{y\in X:q\in D_\xi(y)\}
\]
meeting the previously uncovered part of \(X\), whenever this part is nonempty. Choose the least such \(q\) in a fixed wellorder of \(P\) in \(H\). At limits of length \(<\mu\) take the least lower bound in this wellorder, meaning the first available lower bound. All condition lists constructed by this recursion are \(\mathrm{OD}_S\) with elements in \(H\), hence themselves in \(H\). The closure hypothesis therefore applies. The recursion stops before \(\mu\), since otherwise the first stage at which a point is covered would give a surjection \(X\to\mu\), assigning any default on unreached points. Openness keeps every earlier success. Repeat this uniform operation for \(\xi<\eta\), again taking lower bounds in \(H\). The final condition works, since \(x\in X\).

For the real preservation assertion use the dense sets deciding each bit of a given name, in a cone where it names a real. The condition found by the calculation decides them all, so Separation in \(V\) recovers its value.

The hypothesis always holds at \(\mu=\Theta\), with \(X=R\). For this particular choice even \(\mathcal P(R)\) is preserved. For a name \(\dot Y\) for a subset of \(R\), code the relations \(q\Vdash y\in\dot Y\) and \(q\Vdash y\notin\dot Y\) by definitions from one real parameter \(x\). Run the argument on \(R^2\) with variables \((x,y)\), requiring a decision by \(q\) for each such pair. When a parameter gives a nondense or nonopen decision test, use all of \(P\). At the true parameter the condition decides the entire subset.

## B. An amorphous family of bounded-translation classes

Under the hypotheses on \(\mu,H\) in A use
\[
                P=\operatorname{Add}(\mu,\mu)^H
\]
with partial binary functions on \(\mu\times\mu\) having \(H\)-size \(<\mu\). It has the required closure in \(H\). Write \(g_i\subseteq\mu\) for its \(i\)-th generic column. In the full extension put
\[
         a_i=\{g_i\triangle d:d\in(\mathcal P_{\rm bd}(\mu))^H\},
                \qquad A=\{a_i:i<\mu\}.
\]
These classes are distinct, since one can force a disagreement between any two distinct columns beyond every prescribed bound.

Use the symmetric system with group consisting of column permutations in \(H\) and translations by \(H\)-lists of bounded subsets, independently on each column, and filter generated by fixing finitely many columns pointwise (including no translation there). The group is a semidirect product. These subgroups are conjugated to one another by the column permutation part. The names for each \(g_i\) and its translates are supported by \(\{i\}\), as is the name for \(a_i\), and the name for \(A\) has empty support. Thus \(A\) belongs to the symmetric model, which satisfies ZF and has the original reals by A.

In that model \(A\) is amorphous. If a subset name has support \(s\) finite, two indices \(i,j\notin s\) cannot be forced by one condition \(p\) to have opposite membership answers. Swap the two columns, fixing \(s\). On the overlap of the swapped condition with \(p\) correct any conflicting bits in those two columns by a translation. The required translation belongs to \(H\) and is bounded in each affected column since \(p\in H\) has \(H\)-size \(<\mu\). This fixes each of the two class names after relabeling and leaves the subset name unchanged. Compatibility contradicts the opposite decisions. Therefore every subset is finite or cofinite. The cofinite filter on \(A\) is a countably complete nonprincipal ultrafilter. For countable completeness note that a countable union of finite subsets of an amorphous set is finite. Otherwise separate the infinitely many successive nonempty disjoint differences into even and odd terms, producing two disjoint infinite subsets.

It is essential to use classes of columns here. The raw set of individual columns can be split by the zeroth bit.

## C. Consequences

Taking \(\mu=\Theta\) in B gives a family in \(\mathcal P^2(\Theta)\). Via the injection \(\Theta\to\mathcal P(R)\) of A this family of individual classes has an injection into \(\mathcal P^3(R)\). Transport the cofinite ultrafilter along that injection to obtain \(U_4\).

Given any model of ZF, first pass to \(L(R)\), retaining exactly the same second-order arithmetic. Then use this symmetric system, again retaining the same reals. Formally the construction works formula by formula in the forcing theorem. This proves that \(\mathsf{ZF}+U_4\) is projectively conservative over \(\mathsf{ZF}\).

If the hypothesis in A holds at some \(\mu<\Theta\), B gives \(U_3\) instead, by using the injection \(\mathcal P(\mu)\to\mathcal P(R)\). One sufficient case is a uniformly ordinal-definable cover of \(R\) by individually wellorderable sets indexed by ordinals, with \(\Theta\) a limit cardinal in \(H\) and the sizes of the pieces bounded below it. More precisely it suffices that some \(\mu<\Theta\) regular in \(H\) does not admit a surjection from any of the pieces. The least such ordinal need not be regular in \(V\).
