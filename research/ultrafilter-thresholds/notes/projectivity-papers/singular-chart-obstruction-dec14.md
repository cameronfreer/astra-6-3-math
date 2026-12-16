# Countable covers preclude the separating-chart argument

Research note, 14 December 2026

An alternative to the tower preserving the first uncountable
ordinal would be to make the reals a countable union of countable
sets. This changes the small-cover calculation at the upper
bound. It also precludes the uniform compact witnesses currently
used at the lower bound.

**Proposition.** Work in ZF and assume there is no uncountable
wellorderable set of reals. Let \((C_i:i\in I)\) be a family
of nonempty single \(E_0\)-classes. For each \(i\) let \(G_i\)
be a product of finite groups, or a closed subgroup of such
a product, with the finite groups indexed by the integers
and the presentations given uniformly. Let
\[
                   c_i:C_i^2\longrightarrow G_i
\]
be a cocycle, with \(c_i(y,z)c_i(z,t)=c_i(y,t)\).
Suppose a single wellorderable family of compact chart codes
covers each \(C_i\times G_i\) by charts \(K\) such that
\[
  (y,u),(z,v)\in K,\quad y,z\in C_i,\quad
                      uv^{-1}=c_i(y,z)\quad\Longrightarrow\quad y=z .
\]
Then the \(C_i\) have a simultaneous choice function.
It suffices to have uniformly given wellorders of the separate
chart families. Each family may use all of its own parameters.

**Proof.** Each chart is coded by one real, using the basic
clopen sets meeting it. Each indicated wellordered family is
therefore countable. Fix \(i\) and temporarily take \(y\in C_i\).
The vertical sections of the charts at \(y\) cover \(G_i\) by
countably many closed sets. Some section contains a nonempty
basic clopen set \(B\). This elementary Baire argument needs
no choice. For a fixed enumeration of the closed sets, if
all had empty interior one could recursively take the first
nonempty basic clopen refinement missing the next closed set
and fixing an increasing number of coordinates. The resulting
point would be omitted by the cover.

Take the first chart and first such basic set for which
\[
                   S=\{z\in C_i:\{z\}\times B\subseteq K\}
\]
is nonempty. This choice does not depend on the temporary \(y\).
The set \(B\) is a coset of the normal subgroup \(N\) fixing
the indicated finite coordinates, so \(BB^{-1}=N\). For any
fixed \(t\in C_i\), the map
\[
                         z\longmapsto c_i(z,t)N
\]
is injective on \(S\). Indeed equal images would put
\(c_i(z,z')\) in \(BB^{-1}\), contradicting separation unless
\(z=z'\). Thus \(S\) is finite. Use its lexicographically
first member, uniformly in \(i\). \(\square\)

If \(R=\bigcup_n R_n\) with each \(R_n\) countable, every
wellorderable subset of \(R\) is countable. Indeed identify
\(R\) with \(R^\omega\) by the usual recursive coding. Given
an uncountable wellordered \(A\subseteq R\), take for each
\(n\) the first member of \(A\) outside the projection of
\(R_n\) to the \(n\)-th coordinate. The sequence of these
members belongs to no \(R_n\). This is
[Specker's diagonal argument](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/on-free-ultrafilters-on-omega-with-wellorderable-bases-in-mathsf-zf/B6BC8DDE55EE586AE76A29479F01521F).

In particular the signed-count witnesses with
\(G_i=\mathbf Z_{p_i}\) cannot refute a free ultrafilter via
failure of simultaneous choice in such a model. This is a
limitation of the compact-chart strategy, not a proof that
the ultrafilter exists.
