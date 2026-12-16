# Rank of the first projectively conservative ultrafilter axiom

Working draft for internal review. This note uses the full-support
fusion construction in [glazer-thread-conservativity.md](glazer-thread-conservativity.md),
§§11–16. No countable choice is used in the deductions over ZF.

## 1. Lower bound at \(V_{\omega+2}\)

Let \(\mathsf U_n\) assert that \(V_{\omega+n}\) carries a
nonprincipal ultrafilter. Fix a recursive bijection
\(\omega\simeq V_\omega\) by the usual coding of hereditarily finite
sets. Writing \(R=2^\omega\), the corresponding domains of
\(\mathsf U_1,\mathsf U_2,\mathsf U_3\) are
\(R,\mathcal P(R),\mathcal P(\mathcal P(R))\).

**Claim.** Assuming consistency of ZF, for each \(n\le 2\), the theory
\(\mathsf{ZF}+\mathsf U_n\) has a lightface \(\Sigma^1_4\)
consequence not provable in ZF. One implication works for all three
values of \(n\).

### 1.1. Wellorderable pieces suffice

In ZF, if \(\mathsf U_0\) fails, every ultrafilter on every set is
countably complete. Indeed if \(A_i\in U\) but their intersection
is not in \(U\), map each point outside the intersection to the
least \(i\) whose set misses it, with a default elsewhere. The
pushforward contains no singleton. Conversely a countably complete
ultrafilter on \(2^\omega\) is principal by intersecting the chosen
digit fibers. In particular \(\mathsf U_0\) and \(\mathsf U_1\)
are equivalent.

Suppose \(R=\bigcup_n R_n\) where every \(R_n\) admits a wellorder.
One does not need any sequence of wellorders. Then
\[
                       \mathsf U_2\Longrightarrow\mathsf U_0.
\]
Otherwise a nonprincipal ultrafilter \(U\) on \(\mathcal P(R)\) is
countably complete. Set
\[
        A=\{r\in R:\{B\subseteq R:r\in B\}\in U\}.
\]
Almost all \(B\) differ from \(A\), so for some fixed \(n\)
almost all \(B\) satisfy \((B\mathbin\triangle A)\cap R_n\ne\varnothing\).
Fix one wellorder of \(R_n\) and send \(B\) to the first point of
this difference, with a default when necessary. The pushforward
to \(R\) is principal, so some one \(r\) belongs to almost every
difference. This contradicts the definition of \(A\).

More generally, if \(X=\bigcup_{j\in J} X_j\) where each \(X_j\)
admits a wellorder, \(J\) is wellorderable and neither \(J\) nor
\(X\) carries a countably complete nonprincipal ultrafilter, then
neither does \(\mathcal P(X)\). Take the first \(j\) with a
discrepancy, then fix a wellorder at the single value attained
almost everywhere.

### 1.2. A projective hypothesis producing the pieces

Use the fixed lightface \(\Pi^1_2\) relation \(y\in C_i\) and the
compact-chart hypotheses (14)(a)–(c) of the companion note, §11.
Append
\[
 \forall r\in R\ \exists n<\omega\ \exists (y_0,\ldots,y_{n-1})\
      \left[\bigwedge_{i<n}y_i\in C_i\ \land\
       r\in L[y_0,\ldots,y_{n-1}]\right].                         \tag{1}
\]
Here the bracketed expression is a definition on codes of finite
tuples. For each \(n\) there is at least one such tuple of members
of the \(C_i\), by finite choice. The constructible model obtained
from any such tuple is independent of the tuple, since every two
choices differ by finitely many bit changes at each of its finitely
many coordinates. Thus
\[
 R_n=\{r\in R:\exists(y_i)_{i<n}\in\textstyle\prod_{i<n} C_i\
                              r\in L[(y_i)_{i<n}]\}
\]
is one wellorderable set of reals. Its definition is uniform in
\(n\). In the presence of (1), §1.1 gives \(\mathsf U_0\) from
\(\mathsf U_2\). The argument using the least chart and running
parity in §11.1 of the companion now proves (15), existence of a
real coding simultaneous choices from all \(C_i\).

For complexity, constructibility of \(r\) relative to the finite
tuple has a \(\Sigma^1_2\) definition. Pack one witness to it into
the existential real along with \(n\) and that tuple.
The conjunction of the finitely many tests \(y_i\in C_i\)
has a uniform \(\Pi^1_2\) presentation, using a universal real
to specify a coordinate and a challenge. Thus (1) is
\(\Pi^1_4\). No passage from individual witnesses for infinitely
many integers to a single real is used. By §11.2 the implication
from (14) and (1) to (15) is lightface \(\Sigma^1_4\).

### 1.3. Finite layers in the witnessing model

Use \(L[G],\vec x,\vec C,\mathcal N\) from §§14–15 of the
companion. The assertion (1) holds in \(\mathcal N\).

Fix a real \(r\in\mathcal N\). In \(L[G]\) it is uniquely definable
from ordinals, the sequence \(\vec C\), and finitely many \(x_j\)
with \(j<n\) for some integer \(n\). Fix a name and \(p\in G\)
forcing this definition to pick out the named real uniquely.
The proof of §14 gives a dense set of refinements below \(p\)
on which the name is read continuously. Choose such \(q\in G\)
and a ground continuous reading
\[
               \Phi:\prod_{j<\omega}[q_j]\longrightarrow 2^\omega .
\]
For any finite flip of free bits of \(q\) at coordinates \(j\ge n\),
the associated ground automorphism fixes \(q\), every named
parameter and \(\vec C\) up to forced equality. Uniqueness therefore
forces identical \(\Phi\)-values on the generic tuple and its
flipped version below \(q\). This identity holds throughout the
rectangle. Indeed a failure is witnessed by the discrepancy of a
single output bit on some nonempty relatively basic open rectangle,
and a finite restriction of \(q\) forces the generic tuple into it.
Equivalently the incompatible input prefixes would already occur in
the ground continuous code. Finite flips have dense orbits on each
fiber of the projection to the first \(n\) rows. By continuity
\(\Phi\) is constant on each such fiber. Fill the tail by one fixed
ground tuple, for instance the lexicographically first branch at
each later row. This gives
\[
                       r\in L[x_0,\ldots,x_{n-1}].
\]
All the finitely many coordinates are in \(\mathcal N\), and the
relative constructible class is absolute to it. Thus (1) holds
there. The model satisfies (14) and refutes (15) as already proved
in §15. This finishes the lower bound.
