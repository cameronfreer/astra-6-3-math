# Lifting at unboundedly many stages without auxiliary parameters

Fix \(R=2^\omega\), \(\nu=\omega_1\), with \(\nu=\omega_1^L\).
We allow a fixed real \(S\) in ordinal definitions. It is enough
that the countable ordinals have enumerations uniformly definable
from the permitted parameters. Write \(T=a+[\nu]^{<\omega}\)
for a nonempty \(\mathrm{OD}_S\) orbit under finite changes.
For \(\alpha<\nu\) let \(T_\alpha\) be its restrictions to
\(\alpha\), and use \(T_{[\alpha,\beta)}\) for the analogous
orbit on an interval. Restrictions identify
\[
              T_\beta=T_\alpha\times T_{[\alpha,\beta)}.
\]
Indeed the union of two finite differences is finite. None of
the individual orbits is assumed to have a definable point.

Use \(H_\mathrm b^S\) for the union of the binary cohomology
spaces of \(T_\alpha\) inside the cohomology of \(T\), all with
\(\mathrm{OD}_S\) definitions. Here a cocycle is a map on ordered
pairs with \(c(z,x)=c(z,y)c(y,x)\), and a binary coboundary is
\(c(y,x)=f(y)+f(x)\) for a definable binary function \(f\).
Pullback along a restriction is injective on cohomology since a
primitive of a pullback is constant on the fibers. These are the
conventions of [the earlier central lifting note](central-lifts-dec14.md).

The key point is that simultaneous triviality on an **unbounded**
set of stages is enough to continue a lift. Triviality at its
limit points is unnecessary.

## 1. A lift across an arbitrary countable interval

Let \(\pi:K\to G\) be a surjection of finite groups with central
kernel of order two. For \(g\in G\) write \(\operatorname{Ad}(g)\)
for conjugation on \(K\) by any lift of \(g\). This is well
defined because the kernel is central.

Suppose that \(p_\alpha,p_\beta\) are definable \(G\)-cocycles on
\(T_\alpha,T_\beta\) for \(\alpha<\beta<\nu\), coherent in the sense
\[
 p_\beta((y,w),(x,w))=p_\alpha(y,x)
 \qquad(w\in T_{[\alpha,\beta)}).
\]
Let \(b_\alpha\) be any definable \(K\)-cocycle lifting \(p_\alpha\).
Suppose \(p_\beta\) has a definable trivialization \(F\), so
\[
      p_\beta((y,v),(x,w))=F(y,v)F(x,w)^{-1}.
\]

**Lemma 1.** There is a definable lift \(b_\beta\) coherent with
\(b_\alpha\).

**Proof.** The element
\[
              h(w,v)=F(x,w)^{-1}F(x,v)
\]
is independent of \(x\) by coherence of \(p_\beta\) with
\(p_\alpha\). It satisfies \(h(u,w)h(w,v)=h(u,v)\). On the
countable orbit \(T_{[\alpha,\beta)}\) lift \(h\) to a definable
\(K\)-valued cocycle \(H\) in this convention.

For completeness, enumerate the interval without repetitions,
using a finite enumeration when necessary. Write \(w^{[i]}\)
for \(w\) with the first \(i\) bits set to zero. Fix a section
of \(\pi\) as a map of finite sets. Set \(P_0(w)=1\) and let
\(P_{i+1}(w)\) be \(P_i(w)\) times the chosen lift of
\(h(w^{[i]},w^{[i+1]})\). As soon as
\(w^{[i]}=v^{[i]}\), put
\[
                       H(w,v)=P_i(w)P_i(v)^{-1}.
\]
Subsequent right factors are identical, so the value is
independent of \(i\). Telescoping proves projection to \(h\),
and a common sufficiently large \(i\) proves the cocycle law.

Define
\[
          k_x(v,w)=\operatorname{Ad}(F(x,w))H(w,v).
\]
It projects to \(F(x,v)F(x,w)^{-1}\). Using
\(F(x,w)=F(x,u)h(u,w)\) and the cocycle law for \(H\) gives
\[
             k_x(v,w)k_x(w,u)=k_x(v,u).
\]
Further, because \(F(y,w)=p_\alpha(y,x)F(x,w)\),
\[
           k_y(v,w)b_\alpha(y,x)=b_\alpha(y,x)k_x(v,w).
\]
Thus
\[
       b_\beta((y,v),(x,w))=b_\alpha(y,x)k_x(v,w)
\]
obeys the cocycle law, projects to \(p_\beta\), and agrees with
\(b_\alpha\) on all pairs with \(v=w\). \(\square\)

## 2. The induction on finite central extensions

Call a family \(p_\alpha\) coherent on a club if the preceding
coherence identity holds between all pairs of stages in that
club. At any limit point of the club it is determined by its earlier
values, since all differences are finite. The full cocycle on
\(T\) is determined in exactly the same way.

**Lemma 2.** Assume \(H_\mathrm b^S\) is countable, including the
finite case. Let \((p_\alpha)\) be a coherent \(\mathrm{OD}_S\)
family of \(G\)-cocycles on a club \(C\), trivializable by
\(\mathrm{OD}_S\) functions at unboundedly many stages. Then it
has a coherent \(\mathrm{OD}_S\) lift through \(\pi\) on a
subclub of \(C\), again trivializable at unboundedly many stages.

**Proof.** Let \(D\) be the unbounded definable set of such
stages. Start at some \(\beta_0\in D\) by lifting a trivialization
pointwise. Build a continuous increasing sequence
\((\beta_i:i<\nu)\), taking \(\beta_{i+1}\) to be the least
member of \(D\) above \(\beta_i\). At a successor apply Lemma 1.
At a limit use coherence. The sequence is contained in \(C\).
When lifting across \([\alpha,\beta)\), for
\(\alpha<\eta<\beta\) a restriction from \(\beta\) need not be
independent of the common tail on \([\eta,\beta)\). Accordingly
we keep the lifted family **only on the continuous sequence**
of endpoints, and require coherence only there. For the next
lift the stages may again be thinned to a closed unbounded
subsequence. All original \(p_\alpha\)'s agree on the endpoint
stages, so projection of the full cocycle is unchanged.

For each successor endpoint \(\beta\), choose the least
definable trivialization \(F_\beta\) of \(p_\beta\). Compare the
lift with the coboundary of its pointwise lift to \(K\).
The quotient
\[
 d_\beta(y,x)=b_\beta(y,x)
          (\widetilde F_\beta(y)\widetilde F_\beta(x)^{-1})^{-1}
\]
is a definable binary cocycle, by centrality. Its class pulled
back to \(T\) is in \(H_\mathrm b^S\). Since \(\nu\) is regular,
some fixed class occurs on an unbounded set of such endpoints.
Choose a representative \(q\) on \(T_\gamma\) for a sufficiently
large \(\gamma<\nu\). Multiply each \(b_\eta\) with \(\eta\ge\gamma\)
by the pullback of \(q\), interpreted in the central kernel.
This preserves coherence and the projection. At every endpoint
above \(\gamma\) with the chosen class, the new discrepancy is
a definable coboundary on \(T_\eta\), since pullback from
\(T_\eta\) to \(T\) is injective on cohomology. The adjusted lift
therefore has a definable trivialization at unboundedly many
endpoints. All choices can be made by least ordinal definitions.
\(\square\)

Regularity of \(\nu\) is used in this argument.
The equality \(\omega_1^L=\omega_1\) guarantees it by using
the constructible enumerations of the countable ordinals.

## 3. A criterion with a fixed real parameter

Work now in \(\mathsf{ZF}+V=L(R)\). Let \(B_m\) be an increasing
uniformly \(\mathrm{OD}_S\) exhaustion of \(R\) with \(S\in B_0\).
Write \(H_\mathrm b^m\) and \(H^m(T)\) using ordinal definitions
with finitely many parameters from \(B_m\). Assume that for
arbitrarily large \(m\) there are data as follows, uniformly
\(\mathrm{OD}_S\) or selectable by least \(\mathrm{OD}_S\)
definitions.

* There is a nonempty finite-modification orbit \(T\) at
  \(\nu\), with \(H_\mathrm b^S\) countable.
* Two \(\mathrm{OD}_S\) linear characters of the finite flip
  group give binary cocycles on \(T\) which are independent
  modulo \(H_\mathrm b^m\) in \(H^m(T)\).
* There is an \(\mathrm{OD}_S\) surjection \(R\to T\).

**Theorem 3.** Under these hypotheses there is a same-real
inner model of a forcing extension satisfying ZF and \(U_3\).

**Proof.** At each chosen \(m\) take the coherent pair of binary
cocycles on all bounded restrictions given by the character
sums over the finite differences. By the countability hypothesis,
the pair of bounded cohomology classes is constant on an unbounded
set of stages. Adjust them on a tail by a single pair of bounded
cocycles representing that value. The resulting family of
\(\mathbb F_2^2\)-cocycles is definably trivializable at
unboundedly many stages. The full parities remain independent
over \(B_m\), since the adjustments are bounded.

For any finite two-generated \(2\)-group \(K\) with Frattini
quotient \(\mathbb F_2^2\), factor the projection to this quotient
into central extensions of order two. This follows by successively
extracting central subgroups of order two from its kernel, using
the conjugation action and counting orbits modulo two. Apply
Lemma 2 finitely often. This produces a single \(\mathrm{OD}_S\)
\(K\)-cocycle projecting to the two adjusted parities. Its
right \(K\)-torsor of frames consists of functions \(t:T\to K\)
with \(t(y)=b(y,x)t(x)\).

All these frames have the same type over \(B_m\). Otherwise
the stabilizer of the type of a frame under right translations
is a proper subgroup of \(K\). It lies in the kernel of a
nontrivial binary character, since maximal subgroups of finite
\(2\)-groups have index two. The type class of the frame is
definable over \(B_m\) by finiteness. Evaluating the character
of the frame at each \(x\in T\) is constant across that class
and gives a definable primitive of a nonzero combination of
the adjusted parities. This contradicts independence.

The surjection \(R\to T\) codes the finite frame labels by
subsets of \(R\). A point of \(T\) determines an enumeration
of the frames by the value at that point. Hence the next
integer \(m'\) can be taken large enough to make every earlier
frame definable over \(B_{m'}\). Use the finite address groups
and the symmetric construction in Sections 3 and 4 of
[the torsor note](torsors-dec14.md). If an address group
is cyclic, replace it by its direct product with a cyclic
two-group of order two, using the original addresses by
projection. A trivial group may be replaced by the elementary
abelian group of rank two. This proves the conclusion. \(\square\)

In particular there is no extra requirement on how the earlier
real parameters split the auxiliary finite tuples of the earlier
central lifting argument. The construction uses no such tuples.
The countability hypothesis is needed here only for the specific
families of bounded obstruction classes encountered in the
finitely many lifts. A single unbounded constant subfamily at
each step suffices.
