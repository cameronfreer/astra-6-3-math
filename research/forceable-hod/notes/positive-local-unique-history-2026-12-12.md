# Strengthening the local coder to unique recovery of the upper history

12 December 2026. Optional addition to [the prepared local coder](positive-local-coder-audit-2026-12-12.md). The proposed counterexample only needs the weaker local properties, so this addition can be kept independent of its proof.

## Claim

Under the hypotheses of the local coder, one can further arrange that in \(M[G]\) the actual \(H\) is the unique binary history \(J\) of length \(\rho\) with both of the following properties.

1. Every proper initial segment of \(J\) occurs in the old table.
2. Some \(y\in{}^\kappa 2\) belongs at every stage \(\alpha<\rho\) to a marked tree on the side \(J\restriction(\alpha+1)\).

All quantifiers in this test use just the old table and ordinals as parameters.

## Extra tasks

First list all \(K_0\)-paths in \({}^\kappa 2\) in length \(\rho\). At stage \(\alpha\) require all marked images on every history to avoid the \(\alpha\)-th path. This uses an existing type of fusion task. Every path in \(M\) of length \(\kappa\) is in \(K_0\), so no old path witnesses the test.

Second, add a decision task specific to a name for a new member \(y\) of \({}^\kappa 2\). Use a separate diamond tag. Above an earlier \(P_0\) the same two tests as for arbitrary new ordinal subsets apply, with all indices restricted to \(\kappa\), and with a pair of old deciding families for **each** \(j<\kappa\). At every seed starting below \(P_0\) keep the separating split record, and also refine the front once for each index \(j\) into the union of the two deciding families at \(j\). Record that front's pieces and answers. On the seed \(T\), each path now gives answers to all \(\kappa\) bits. For well-formed true guesses, these define a continuous map

\[
                             f:[T]\longrightarrow{}^\kappa 2 .
\]

Each answer is locally fixed on a front, and fewer than \(\kappa\) such decisions can be combined into one basic neighborhood around a path. The split record defines a continuous map \(d:{}^\kappa 2\to[T]\) by using the prescribed bit of the argument at every split. On true guesses \(d(f(u))=u\) for every old \(u\in[T]\). Indeed at the relevant split and bit-decision pass the path goes through compatible deciding subtrees, as witnessed by a sufficiently late common descendant leaf. The bit must have the prescribed side label. Thus \(f\) is injective, and its range is the closed fixed-point set of \(f\circ d\). It is a homeomorphism onto that range. When using a record later, test these properties and discard a failed record. True guesses of these tasks again occur stationarily often in \(M\), by coding the old order, \(P_0\) and the decision array, and taking closure points for witnesses. The resulting seeds are dense below \(P_0\).

Third, add another diamond tag. At a stage \(\beta\) of cofinality \(\kappa\) it specifies two distinct histories \(u,v\) of length \(\beta\), together with the index of an earlier seed \(T\) and reading record \(f,d\) on the first history. Coordinate the two sibling families being constructed at \(u\) with the two being constructed at \(v\). For all marked trees \(A\) on either side at \(u\) and \(B\) on either side at \(v\), require, in \(K_0\),

\[
                           f[[A]\cap[T]]\cap[B]=\varnothing .
\]

To do this, for each old partial map \(g\) on the first history use the auxiliary map \(f\circ g\) on \(g^{-1}[[T]]\) inside its old domain. This is a partial homeomorphism with closed domain and closed range, since \(f\) is a homeomorphism onto a closed subspace. Resolve the domain and apply the two-front separation argument of the local proof against the marked images for the second history. All inputs on the two histories come from independent seeds. The argument only shrinks input leaves basically, using continuity, injectivity and closed image fronts. No order equivalence or image-condition requirement is imposed on \(f\). These extra comparisons, repeated cofinally often, therefore fit the fusion. Keep the original sibling comparisons too. Diamond supplies only one pair of histories for this task at a stage, so there is no need to coordinate \(\rho\) many seeds on any one side at once.

## Verification

The true path \(x\) witnesses the test for \(H\) by the ordinary local proof. Suppose \(J\) has a witness \(y\). Then \(J\in M\). Otherwise the decision record of the local proof for the new subset \(J\) of \(\rho\) would recover \(x\) from \(J\restriction\alpha\) for some \(\alpha<\rho\) and old parameters. That segment belongs to \(K_0\) by the first test, contradicting \(x\notin M\).

By the first extra task \(y\notin M\). Take a \(Q_H\)-name for \(y\), and a condition in \(G\) forcing it new. A seed \(T\) with the correct reading and separating record for that name lies in \(G\) by density. Suppose \(J\ne H\). Use the joint diamond guesses in \(M\) for the pair \(H,J\) and the index of this record, above both the seed stage and the first disagreement. These guesses only need the two bounded histories and old record at a stage. At one such stage \(\beta\) choose an actual marked tree \(A\in G\) and a marked tree \(B\) on the side dictated by \(J\) that contains \(y\). By the ordinary forcing theorem and directedness take \(p\in G\) below \(T,A\) forcing \(\dot y\in[B]\).

Every \(K_0\)-path \(z\in[p]\) must satisfy \(f(z)\in[B]\). Otherwise a bounded prefix of \(f(z)\) misses \(B\). Intersect the fewer than \(\kappa\) local front neighborhoods deciding this prefix on \(T\), then basically restrict \(p\) around \(z\) to that cylinder. The resulting condition forces exactly these bit decisions, contradicting the choice of \(p\). An old \(z\in[p]\) exists since \(p\) is a table tree. This contradicts the cross-history disjointness. Hence \(J=H\).

## Conditional tower consequence

If the [tower argument](tower-and-grounds-2026-12-12.md) works with this version of the local tables, then in its notation the table for step \(i\) belongs to \(\mathrm{HOD}^{X_i}\) by the persistent coding of the base. The uniqueness test makes \(x_{i+1}\) ordinal definable in \(X_i\). Every set in \(X_{i+1}\) then belongs to \(\mathrm{HOD}^{X_i}\) by recovery from \(x_{i+1}\) and old parameters. The local cone argument gives the reverse inclusion. Thus \(\mathrm{HOD}^{X_i}=X_{i+1}\), and the intersection argument would identify all set-length iterates with the successive members of the ground chain.
