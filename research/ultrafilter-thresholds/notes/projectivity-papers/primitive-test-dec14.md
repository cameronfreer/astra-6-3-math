# A projective obstruction to a free ultrafilter on the integers

Research note, 14 December 2026

This note separates the proof of the obstruction in an intended
forcing model from the projective clause which transmits it to
other models. In particular the latter does not mention an
ultrafilter, ordinal definability, or a forcing relation. The
construction of all the required high rows remains a separate
problem.

## 1. The projective clause

Use the hypotheses of
[the bounded-tests note](bounded-tests-dec14.md), through its
Lemma 1, with the projective interpretation of \(H_\kappa\).
In particular the increasing layers \(B_n\) exhaust the reals,
\(X_n=\mathcal P(B_n)\), and every \(a\subseteq\mathbb R\) has
an \(m\) such that
\[
                     a\cap B_n\in L_{m,n}\quad(n<\omega).
                                                               \tag{1}
\]
Here the sets \(L_{m,n}\subseteq X_n\) are given by fixed
projective tests as in that note. The proof of (1) does not
assume the absence of a free ultrafilter.

Let \(C_j\) be uniformly projective single \(E_0\)-classes
of subsets of \(\omega\), and let \(p_j\) be a fixed recursive
sequence of primes. For \(x,y\in C_j\) put
\[
             d(x,y)=|x\setminus y|-|y\setminus x|.
\]
Call \(g:C_j\to\mathbf Z_{p_j}\) a primitive if
\[
                     g(x)-g(y)=d(x,y)
                         \quad(x,y\in C_j).
                                                               \tag{2}
\]
Use ordinary recursive coding of tuples of integers and one
real by a real. A set \(a\) of reals represents a primitive
at \(j\) if for every \(x\in C_j\) and every \(k\ge1\) there
is exactly one \(b<p_j^k\) for which
\(\langle j,x,k,b\rangle\in a\), these residues are coherent,
and they satisfy (2) modulo \(p_j^k\). Entries outside these
tests are ignored. Write \(D_j\) for the set of all these
tuple codes, allowing every \(b<p_j^k\).

Consider the following condition.

> For each \(m\) there are \(j,n\) such that \(D_j\subseteq B_n\)
> and no \(a\in L_{m,n}\) represents a primitive at \(j\).

This is one projective clause. Quantification over \(a\in X_n\)
is interpreted by codes in \(H_\kappa\). All tests on the
residues are arithmetic once the membership predicates are
given. One may require arbitrarily large \(n\) at fixed \(m,j\)
if convenient.

**Proposition 1.** Under (1) this clause implies that there
is no nonprincipal ultrafilter on \(\omega\).

**Proof.** Suppose \(U\) is such an ultrafilter. Form a single
set \(a\) of tuple codes by the rule
\[
 \langle j,x,k,b\rangle\in a
    \quad\Longleftrightarrow\quad
    \{t<\omega:|x\cap t|\equiv b\pmod {p_j^k}\}\in U
\]
on each \(D_j\). The cells at fixed \(j,x,k\) form a finite
partition, so exactly one residue occurs. Coherence follows
by reduction. For \(x,y\in C_j\) the difference of their
counts through \(t\) is eventually \(d(x,y)\). Since \(U\)
contains the cofinite filter, this proves (2). Thus \(a\)
represents a primitive at every \(j\), without a choice of
representatives of the classes. Take \(m\) from (1) and
then \(j,n\) from the clause. The set \(a\cap B_n\) still
represents a primitive at \(j\), a contradiction. \(\square\)

## 2. Verification from a finite family

**Lemma 2.** For a single \(E_0\)-class \(C\) and prime \(p\),
a finite nonempty family of \(\mathbf Z_p\)-valued primitives
of \(d\) uniformly defines one primitive.

**Proof.** If there are \(N\) primitives in the family,
write \(v(x)\) for the sum of their values at \(x\). Then
\(v(x)-v(y)=N d(x,y)\). Put \(e=v_p(N)\). The residue
of \(v(x)\) modulo \(p^e\) is constant on \(C\). Write
\(b\in[0,p^e)\) for it, allowing \(b=0\) when \(e=0\).
Then \(g(x)=(v(x)-b)/N\) is defined uniquely in \(\mathbf Z_p\),
since \(N\mathbf Z_p=p^e\mathbf Z_p\) and multiplication
by \(N\) is injective. It satisfies (2). No ordering of the
finite family was used. \(\square\)

**Lemma 3.** In the
[paired marker model](paired-prime-tower-dec14.md), no
primitive on \(C_j\) is definable from the marker sequence,
ordinals and a fixed tuple \(u\in\prod_{i<l}C_i\) with
\(l\le j\). The same is true of a finite nonempty family of
such primitives.

**Proof.** Finite changes of the generic representatives
are coded by integers, so one may use the actual generic
representatives below \(l\) as parameters. If the assertion
about one primitive failed, take a condition forcing its
definition and (2), and strengthen it to decide the residue
of \(g(X_j)\) modulo \(p_j\), where \(X_j\) is the generic
representative of the row in question. Choose a later slot
of precision at least one and arity at least \(j\).
For \(j>0\) fix two choices at this slot differing at bit
\(j\) and agreeing at every earlier bit. For \(j=0\) compare
skip with use. The cone isomorphism fixes the marker sequence
and the earlier parameters. In the identified extension it
therefore fixes the defined function \(g\). The two possible
representatives of \(C_j\) have signed difference one modulo
\(p_j\), whereas the two residues of their images must agree
by the decision before the slot was chosen. This contradicts
(2). Apply Lemma 2 to get the second assertion. \(\square\)

Consequently, in verifying the projective clause, it suffices
that at the relevant \(m,j,n\) every candidate low label
belongs to a finite family whose primitive graphs on \(C_j\)
would form a family as in Lemma 3. It is enough for the
**projected graphs** to be so definable. The full labels may
have higher rank or involve additional coordinates. For
example a reduction to a finite family over a recoverable
initial tuple \(u\), all of whose entries lie in \(B_m\),
is enough if \(j\) lies beyond every such tuple. If the
intended model is larger than the paired marker model, one
must verify this reduction, or the corresponding cone
isomorphisms, in the larger model. The preceding proof does
not claim arbitrary forcing preservation.

The use of all powers \(p_j^k\) in the projective clause
matters. For primitives modulo \(p_j\) alone the finite
family of all additive translates of any one primitive
cannot be averaged when its size is divisible by \(p_j\).
