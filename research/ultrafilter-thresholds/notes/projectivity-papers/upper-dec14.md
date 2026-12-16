# A direct upper bound from the density of ordinal-definable sets

Work in \(\mathsf{ZF}+V=L(\mathbb R)\), with \(R=2^\omega\) and
\(\Theta\) the least ordinal onto which there is no surjection from
\(R\). Write \(H=\mathrm{HOD}_S\) for a fixed set \(S\) of ordinals.
The ordinary case is \(S=\varnothing\).

## Proposition

Suppose \(\lambda<\Theta\) is uncountable and regular in \(H\).
Assume that there is a uniformly \(\mathrm{OD}_S\) sequence
\((B_\xi:\xi<\lambda)\) of nonempty subsets of \(R\) such that
every nonempty \(\mathrm{OD}_S\) subset of \(R\) includes one of
the \(B_\xi\). Equivalently, the Vopěnka forcing of nonempty
\(\mathrm{OD}_S\) sets of reals, presented by ordinal codes in
\(H\), has an order-dense family there of size at most \(\lambda\).

Then \(\operatorname{cf}^V(\lambda)>\omega\), and every forcing
\(P\in H\) which is \(<\lambda\)-closed in \(H\) is countably
distributive in \(V\). There is a symmetric extension with the
same reals in which \(\mathcal P(\mathcal P(R))\) carries a
nonprincipal ultrafilter.

## Proof

First let \((D_n(y):n<\omega,\ y\in R)\) be a uniformly
\(\mathrm{OD}_S\) family of open dense subsets of \(P\).
Below any initial condition form a descending sequence
\((p_\eta:\eta<\lambda)\). Schedule all pairs
\((n,\xi)\in\omega\times\lambda\) by a bijection in \(H\).
At a step assigned \((n,\xi)\), extend the current condition to
the first \(q\) in a fixed \(H\)-wellordering of \(P\) such that
\[
                  \exists y\in B_\xi\quad q\in D_n(y).
\]
Such an extension exists by nonemptiness and density. At a
limit below \(\lambda\) use the first lower bound in the same
wellordering. All partial lists so constructed are
\(\mathrm{OD}_S\) lists of members of \(H\), hence belong to \(H\),
so its closure suffices. The whole length-\(\lambda\) list is
also in \(H\).

For each \(n\), the missed set
\[
              \{y:\forall\eta<\lambda\ p_\eta\notin D_n(y)\}
\]
is \(\mathrm{OD}_S\). If nonempty it contains some \(B_\xi\),
contrary to the step for \((n,\xi)\). Thus the list meets
every one of the dense sets. The same conclusion holds for
any fixed finite product of copies of \(R\), by recursive
pairing.

We now prove the cofinality assertion independently of
distributivity. If \(\operatorname{cf}^V(\lambda)=\omega\), fix
a strictly increasing cofinal sequence given by a definition
from ordinals and one real parameter. Such a definition exists
because \(V=L(R)\). Let \(y\mapsto s_y\) be the resulting partial
\(\mathrm{OD}_S\) function as the parameter varies, taking only
strictly increasing cofinal sequences in its domain.
Use \(P=\operatorname{Add}(\lambda,1)^H\) with conditions of
\(H\)-size less than \(\lambda\). For valid \(y\) put
\[
  D(y,z)=\{p:\exists n<\omega\
   [s_y(n)\in\operatorname{dom}(p)\ \wedge\
       p(s_y(n))\ne z(n)]\},\qquad z\in 2^\omega.
\]
Use all of \(P\) for invalid \(y\). This is a family of dense
open sets since each condition has bounded domain. Apply the
previous construction and fill the undefined places of the
union of the resulting chain with zeros to obtain
\(g:\lambda\to2\) in \(V\). For any valid \(y\), set
\(z(n)=g(s_y(n))\). No member of the chain belongs to \(D(y,z)\),
a contradiction.

Given any countable list of dense open sets in \(V\), use a
single ordinal definition with a real parameter \(y_*\), again
by \(V=L(R)\). Varying the parameter gives a family as above,
with the constant list \(P\) as default. For each \(n\) take the
least \(\eta_n\) such that \(p_{\eta_n}\in D_n(y_*)\).
The cofinality assertion bounds all \(\eta_n\) below \(\lambda\).
One condition on the chain therefore belongs to every set in
the given list. This proves countable distributivity.

For the final assertion apply this conclusion to
\(\operatorname{Add}(\lambda,\lambda)^H\), and use the
bounded-translation classes of columns with finite column supports
as in Section B of [the upper-bound note](../glazer-thread-rank-upper.md).
Their set is amorphous. Each class is a subset of
\(\mathcal P(\lambda)\). The inverse image map for any one
ground surjection \(R\to\lambda\) embeds these classes into
\(\mathcal P(\mathcal P(R))\). The cofinite ultrafilter on the
amorphous set gives the required ultrafilter by pushforward.

## Variant

It suffices that the indicated dense family exists on a single
\(\mathrm{OD}_S\) subset \(X\) of \(R\), provided that every
point of \(R\setminus X\) belongs to an \(\mathrm{OD}_S\) set
admitting no \(\mathrm{OD}_S\) surjection onto \(\lambda\).
Indeed on \(X\) the long-chain argument meets each family of
dense sets. For the cofinality proof the two inputs \((y,z)\)
must be treated as one real by pairing *before* passing to \(X\).
Every such pair coding a cofinal sequence can instead be forced
into the dense-basis part by the following observation. If some
valid parameter \(y\) lies in a small piece, the short-chain
calculation of the upper-bound note gives countable
distributivity for all lists definable from \(S,y\) and ordinals.
In particular it applies to lists requiring the individual
values at \(s_y(n)\) be decided, which is impossible for a
condition of bounded domain. Thus every valid parameter,
including a paired parameter from which a cofinal sequence is
uniformly decoded, belongs to \(X\). The cofinality proof now
works on \(X\) alone, and the two arguments for countable
distributivity apply on their respective parts.
