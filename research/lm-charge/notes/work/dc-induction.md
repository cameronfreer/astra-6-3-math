# Analytic induction at a limit of chart heights

The notation follows the December 16 manuscript. These statements address
the assignments in the choice models. They do not assert DC for the final
symmetric extension.

## 1. The singleton conclusion holds at every arity

In the original semigroup on a fixed set of charts, assume the manuscript's
unary singleton theorem. For every \(P\) in the resulting minimal left
ideal \(L\), bounded real Lipschitz test \(f\) of \(m\) words and actual
ordered \(m\)-tuple \(x\), one has
\[
 b_P^m(x)_f=\mathbb E_{u\sim P_{\#x}} f(x[u])=\mathbb E_{P_m} f .
\]
Here \(\#x\) counts all levels in the tuple. In particular every \(P_m\)
has Hilbert norm limits.

Construct the reverse serial law \(R'\) by introducing slots from right
to left, keeping the active list in the usual slot order. Exactly the
same cancellation of consecutive applications of \(e\) proves projectivity,
\(R'\star e=R'\), the variance estimate and compatibility. Thus \(R'\in L\).
At arity one the manuscript proves the claim for the forward serial law
\(R\). Any left multiple has the same constant values by the iterated
limit formula. This covers all of \(L\).

Suppose the claim at \(m-1\) and fix the last word in an input to \(R\).
Introduce that word one interval at a time after the serial calculation
of the preceding slots. This defines a bounded Lipschitz test of the first
\(m-1\) output words by the union coupling. At each jump the sublist used
on the retained domains is determined before the draw, so deleting the
other descendants does not change the calculation. The claim at \(m-1\)
makes \(b_R^m\) independent of its first \(m-1\) inputs. The reverse
calculation makes \(b_{R'}^m\) independent of its last \(m-1\) inputs.
Write \(R=A\star R'\) by minimality. In the first substitution by \(A\)
the marginal of the first output depends only on the first input.
Thus \(b_R^m\) is independent of its last \(m-1\) inputs as well. This
proves constancy, and passing to left multiples proves it for every
\(P\in L\). Use constant distinct input words to read the value.

Scalar projections and the squared norm of a bounded Hilbert Lipschitz
test now give constant variance under every input substitution. If the
input words have distinct levels on a depth-\(b\) grid, the weighted
variance bound for the replacements is \(mD^2 2^{-b}\) for Lipschitz
constant \(D\). Let \(b\) tend to infinity.

This does not imply that independent resets \(V(P_1)\) have the same
multi-slot readings as \(P\).

## 2. Coherent transition maps for resets

An exact tower of resets is possible without assuming that
\(r\mapsto V(r)\) commutes with substitution. Fix an output alphabet
\(S(\theta)\) and write \(T_{\alpha,\alpha}\) for the identity on unary
laws. At a successor set
\[
 T_{\alpha+1,\alpha}(r)=L(p_\alpha,r),\qquad
 T_{\alpha+1,\eta}=T_{\alpha+1,\alpha}\circ T_{\alpha,\eta}.
\]
Only charts already present at the lower endpoint are used in each equation.
At a limit \(\lambda\), **if** a compatible cofinal activation law \(q\)
on \(S(\lambda)\) is available on all charts below \(\lambda\), take one
draw \(h\sim q\) and, for its successive distinct levels \(\xi\), take
independent words with laws \(T_{\xi,\alpha}(r)\), in right-to-left order.
Paste on the corresponding intervals with the original time variable.
The exceptional inputs with \(\min h\le\alpha\) may be ignored.

For \(\alpha<\beta<\lambda\) restrict to \(\min h>\beta\). For each
actual \(h\) the inner laws agree slot by slot by the earlier composition
identities. Hence, exactly as maps on laws,
\[
 T_{\lambda,\alpha}=T_{\lambda,\beta}\circ T_{\beta,\alpha}.
\]
The same \(q\) must be used for all endpoints at this limit. This argument
never interchanges two independent stages. For a compatible family at the
lower endpoint each fixed activation tuple uses only earlier compatible
maps restricted to these charts. Taking the ordered union of two lists of
activation levels and sharing the draw at common levels proves the
Lipschitz estimate for continuation means. The finite telescope then gives
compatibility. Off the tail one may replace every height below or equal
to \(\alpha\) by \(\alpha+1\), which only reduces disagreement.

For bounded label weights \(a\) and each dyadic interval \(J\), the reading
of \(\int_J a(w(s))\,ds\) is preserved. At a limit each summand for a
fixed \(h\) is the original reading restricted to the intersection of \(J\)
with its level interval. Add the finitely many summands. Likewise, for a
fixed sequence from the tiling lemma, the full-set conditions \(C_b\)
survive every transition. For a fixed \(h\) take witnesses for the rightmost
draw with indices at least \(b\) and the grid depth of \(h\), and require
each next witness to have larger indices than every previously used one.
This works for different inner laws since each separately satisfies all
the tail conditions. The subdivision argument in the manuscript applies.

The activation-law hypothesis is substantive. Invoking the finite-height
rough-law lemma on the entire growing union here would be circular.

## 3. Integrated compatibility at limits of countable cofinality

Permit normalized positive linear means on all bounded functions, including
indicator functions. Keep the ordinary scalar Lipschitz requirement. For
each distinguished edge \(c\prec d\), each \(K=K_{c,d,j}\), each descendant
\(v\succeq d\), each old observation field \(F\) and each ordinary
probability \(\rho\) on \(K\) in \(W_v\), require
\[
 \mathbb E_{p^v}\int_K F(x,t)\,d\rho(t)
       = \int_K g_{p^c,F}(t)\,d\rho(t).                    \tag{W}
\]
The functions of \(x\) inside these readings are bounded Lipschitz.
The original maximum requirement implies (W), including for new \(\rho\)
at later vertices, by scalar propagation of the old maximum. Dirac
probabilities give the pointwise assertion needed for common random tests.

The relation (W) passes to independent products and substitutions.
For a fixed \(x\) in a substitution apply it first to \(Q\) and the field
\(F(x[u],t)\). The result is the \(\rho\)-integral of the old weak
continuation \(G(x,t)\). The union coupling and the version lemma make
\(G\) an old observation field, so (W) for \(P\) finishes the computation.
The same argument works for finite activation towers of variable length,
conditioning first on each actual activation tuple. Bounds and equalities
of old versions on \(K\) use the same avoidance of old null sets.

Suppose \(\lambda\) has countable ground cofinality, \(\beta_n\nearrow
\lambda\), and \(p_n\) are compatible in the sense of (W) on all charts
through \(\beta_n\). Suppose also that there is a coherent family \(m_v\)
of charges on the earlier charts satisfying (W) for the discrete index
alphabet \(\omega\), with arbitrary bounded sequences of old Borel
functions as fields. Such a family is available if the \(p_n\) are on
\(S\) and their histograms at each vertex are eventually constant, as in
the reset recursion. Indeed a histogram tests the old field
\(\int_I a_{x(s)}(t)\,ds\) and its old weak reading is that of the charge.
One can also use a separate sequence of previous families with eventually
constant histograms for the index charges.

At each vertex on the union define
\[
 p^v f = L_{m_v}\big((p_n^v f)_n\big),
\]
with arbitrary fixed means at the finitely many missing stages. This works
on any fixed ordinal output alphabet. Scalar compatibility follows from
the agreement of the index charges since the sequence of readings of an
old test is old. For (W), write \(g_n=g_{p_n^c,F}\), taking old versions
with uniform bounds. At \(v\) the left side becomes
\[
 L_{m_v}\big((\int_K g_n\,d\rho)_n\big).
\]
By the index charge version of (W) this is the \(\rho\)-integral of the
old weak reading of \((g_n)_n\) under \(m_c\). Testing against
\(b\in L^2(\nu)\) shows that this weak reading is \(g_{p^c,F}\).
All changes of versions are old and \(K\) avoids the respective exceptions.
No interchange principle for an arbitrary finitely additive mean is used.

Tails, vanishing mesh, the full-set conditions \(C_b\) at any specified
vertex and any eventually preserved histogram pass to this mean. On \(S\),
an activation mean on \(S(\lambda)\) can also be obtained by replacing
the labels by a strictly increasing cofinal sequence in \(\lambda\).
Thus the activation issue at countable cofinality is resolved for (W)
and means, conditional only on the indicated coherent index charges.
If a limit vertex has directed predecessors cofinal in it, the scalar
requirements alone extend there by finite character. A finite set of
requirements occurs at a single predecessor together with its required
values. This observation alone does not settle requirements involving
new measures on inherited compact sets.

## 4. How far the semigroup proof survives for means

The conditional variance and union-coupling estimates use positivity and
ordered iteration, so they apply to means. The laws \(V(r)\) still meet
the same variance bound by the independent-draw calculation. The tower
construction works with (W) and means when supplied with compatible
activation means. Exact projectivity is still imposed on all bounded
tests. The common compact space for a minimal left ideal is now the
**closed convex hull** of the points \(b_P(x)\). Indeed for a left
multiple every such point is a barycenter of the preceding points. The
inclusion of hulls follows on finite coordinate projections by separation.
The opposite left factorization gives equality. The suffix map extends
affinely by the same linear coordinate formula.

The density argument for arbitrary open sets of a convex hull must be
restricted. In a neighborhood of an extreme point one can realize the
relevant inner points with probability as close to one as desired when
their barycenter approaches that extreme point. To check this, push the
mean on actual points to the compact hull and represent its action on
continuous functions by an ordinary probability. A failure of concentration
gives a convergent subnet of probabilities with positive mass on the
closed complement of a smaller neighborhood and barycenter the extreme
point. An extreme point has only the Dirac representation, a contradiction.
Continuous cutoff functions in the original neighborhood transfer this
estimate back to the actual draws. The finite-grid perturbations still
change any specified finite coordinates by an arbitrarily small amount.
This argument does not make every open set contain extreme points.

If a lower component \(c\) has singleton hull and the weighted variance
bound, the fine-grid proof gives Hilbert norm limits there. In particular
for an old field \(F\), \(g_{p^c,F^2}=g_{p^c,F}^2\) almost everywhere,
by norm convergence in \(L^2(\nu)\) and boundedness. Applying (W) to the
old field \(|F-g_{p^c,F}|^2\) gives
\[
 \mathbb E_{p^v}\int_K |F(x,t)-g_{p^c,F}(t)|^2\,d\rho(t)=0
                                                      \tag{Z}
\]
for every \(\rho\) in \(W_v\). This persists on any positive restriction
of the law. For a finite list of panels it follows by Hahn–Banach on
the continuous functions on their disjoint union that one can select
a finite probability on actual eligible words with
\[
  \sup_t \sum_w a_w |F(w,t)-g_{p^c,F}(t)|^2<\epsilon .
\]
Otherwise a separating positive functional, normalized to an ordinary
probability on the disjoint union, contradicts (Z). This statement gives
a finite **mixture** of eligible words. The stronger
\(\sum_w a_w\sup_t |F(w,t)-g(t)|^2<\epsilon\) does not follow.

## 5. Two initial obstructions

At a new chart the manuscript chooses a single word at each step of
the tiling induction. A bound as in (Z) provides finitely many words
per step in place of one. If later choices depend on which word was
selected, averaging over entire branches of choices can enforce (Z)
for each fixed \(\rho\). One can make the conditional expected errors
summable and apply Borel–Cantelli for that fixed probability. However
independent draws from this averaged unary law need not come from the
same branch of tilings. Sharing one branch across slots removes the
independence needed for the variance bound. A shared hidden variable
can produce variance of order \((\sum_i M_i)^2\) instead of
\(\sum_i M_i^2\).

There is a second obstacle to simply using (W) everywhere. At a product
join the scalar rectangle proof itself works for means by centering each
private linear functional and using greatest forced lower bounds with
nonpositive private readings. In contrast, the new probabilities on
the inherited panels in (W) may depend jointly on the two generic
filters. They cannot be treated as private coefficients of the two
rectangle functions. A proof upgrading the limit construction to the
original uniform requirement or otherwise handling these issues is
still needed.

## 6. Resolving the first obstruction by independent cells and pruning

This uses the other referee's suggestion of applying one joint \(R\)-draw
within each cell of a deterministic grid and making those cell draws
independent. The refinement below retains a finite menu of **actual**
eligible words at each stage, such that every permitted tiling of choices
works pointwise. No common random branch is carried through later resets.

Assume the semigroup, its minimal left ideal and the forward serial \(R\)
have been constructed on the entire current diagram using (W) and means.
Assume the singleton conclusion below the chosen height. Each current
vertex must count its predecessor occurrences and their real codes. We
work at one vertex \(v\), on a nonzero Boolean condition if necessary.
If the hull is not a singleton, choose one real bounded Lipschitz test
\(f\) with nonconstant values on \(b_R(x)\). Choose numbers
\[
   \inf_x b_R(x)_f < a_\infty < a_0 < \sup_x b_R(x)_f,
   \quad a_j=a_\infty+2^{-j}(a_0-a_\infty),\quad
   \delta_j=a_{j-1}-a_j .
\]
Write \(D=\operatorname{Lip}(f)\). The objective at this stage is a
compatible unary family \(r\) through the height of \(v\), with full sets
of late tilings at \(v\) all satisfying \(b_R(x)_f\ge a_\infty\).

### Cell substitutions

Let \(D_j\) apply one joint \(R\)-substitution to all input slots inside
each depth-\(j\) cell. Use independent draws for the cells, rightmost
first. Within one cell use the actual global time. One can draw on
all input levels and ignore the unused parts. At arity one write
\(x[D_j]\) for the actual output word. It is nonincreasing almost surely,
contains the depth-\(j\) grid among its level boundaries, its minimum
escapes and its mesh tends to zero. In higher arity the intermediate
objects only record the ordered level pieces inside each slot. If names
from two cells are not in joint slot order, rename all the pieces in order
before the subsequent substitution. No projective assertion about such
intermediate numerical names is required.

The product \(D_j\star R\) is an actual member of the semigroup. Here
the cell operation is applied first to each of \(n\) initial constant
slots. The final \(R\)-substitution gives actual ordered output names.
Deletion is exact by projecting each cell draw and then projecting the
final draw after the intermediate history has been fixed. Unused parts
of the original slots can be dropped throughout. Thus when evaluating
\(b_{D_j\star R}(x)\), one may first take \(x[D_j]\) and then its \(b_R\)
point. The final conditional variance has expectation zero because the
intermediate mesh vanishes. In a cell \(J\) the continuation mean has
weights \(w_i\mathbf1_J\) in the original slots by the union coupling.
Its variance contribution is bounded by
\(\sum_i(\int_J w_i)^2\). Summing over cells proves the stipulated
variance estimate. The same coupling and the finite telescope prove
scalar compatibility and (W). The final \(R\) supplies escape and mesh.
The restriction calculation gives
\((D_j\star R)\star e=D_j\star(R\star e)=D_j\star R\).
Consequently \(D_j\star R\in L\) and there is \(A_j\) in the semigroup
with
\[
                  R=A_j\star(D_j\star R).                    \tag{6.1}
\]

Let \(p_j^c\) be the unary word law at \(c\) obtained by filling each
depth-\(j\) cell independently with a restriction of \(R_1^c\), in
right-to-left order. These laws are compatible in the sense of (W).
If \(c\) is earlier than \(v\), they have Hilbert norm limits by
conditioning on the finitely many independent draws. For every fixed
actual \(x\), the law of \(x[D_j]\) at \(c\) agrees on all scalar
Lipschitz tests with \(p_j^c\). Indeed \(x[R]\) has the scalar readings
of \(R_1^c\) by the earlier singleton assertion, and one can replace the
independent cell laws successively, keeping all continuation tests
Lipschitz. The same equality on every old \(L^2\) scalar projection
identifies the weak field targets. For a fixed \(x\) the law of
\(x[D_j]\) is itself compatible across all charts by the telescope.
In particular its component at \(v\) satisfies (Z) with targets
\(g_{p_j^c,F}\) on **every** inherited panel from \(c\).

### Constructing the menus

Let \(W_j\) be a finite nonempty set of words with the depth-\(j\)
grid. Arrange that ranges increase strictly from one menu to the next.
A tiling is as in the manuscript, except that one word from \(W_i\) is
chosen for each distinct index \(i\). Repeated occurrences of the same
index use the same word.

In addition to the good tilings through \(j-1\), maintain a template \(z\)
with
\[
                   b_R(z)_{H_{a,\tau}}>a_{j-1}.             \tag{6.2}
\]
The finite list here consists of all suffixes \(\tau\) made of previous
menu choices on \([a,1)\) with \(a>0\), following the tiling rules.
Include \(a=1\), the empty suffix. The test \(H_{a,\tau}\) is the
suffix test for \(f\), or \(f\) itself if \(a=1\). It has Lipschitz
constant at most \(D\) and the associated reading is exactly that of
the prefix followed by the prescribed suffix, with separate ordered
names. Every relevant cut \(a<1\) is on the depth-\((j-1)\) grid.
The initial \(z\) can have arbitrarily small mesh, since
\(R=A\star R\) for some \(A\), and a value above \(a_0\) is an average
of readings on arbitrarily fine actual words. At the end of each step
one can make the next template arbitrarily fine **after** the finite
menu has been fixed.

For each pair \((a,\tau)\) in (6.2) and each depth-\(j\) grid point
\(0\le t\le a\), consider the score
\[
        B_{a,\tau,t}(z',w)
           =b_R(z'|_{[0,t)}\cup w|_{[t,a)}\cup\tau)_f,       \tag{6.3}
\]
using ordered fresh levels for successive parts if necessary. Include
both endpoints. Let \(N_j\) be the number of these tests and set
\(\epsilon_j=2^{-j-4}\). Take the template in (6.2) fine enough that
\[
                N_j D^2\operatorname{mesh}(z)
                      <\epsilon_j\delta_j^2/4 .
\]
The next step's analogous number is bounded in advance once the proposed
finite menu is known, even before pruning it.

Take \(x=z[A_j]\) and, conditional on this \(x\), put
\(\mu^*=\operatorname{Law}(x[D_j])\). For each test in (6.2),
\[
 \mathbb E_{x,w\sim\mu^*} b_R(w)_{H_{a,\tau}}
       =b_R(z)_{H_{a,\tau}},\qquad
 \operatorname{Var}_{x,w\sim\mu^*} b_R(w)_{H_{a,\tau}}
       \le D^2\operatorname{mesh}(z).                         \tag{6.4}
\]
Here the outer integration in both expressions is over \(x=z[A_j]\).
The equality is (6.1) and the variance bound follows from the weighted
estimate for that product by conditioning before the final \(R\)-draw.
For fixed \(x\), independently draw first \(w\sim\mu^*\), then
\(z'\sim\mu^*\). At any fixed depth-\(j\) grid cut \(t\), the splice
with prefix \(z'\) and suffix \(w\) has law \(\mu^*\). This uses the
specified right-to-left order of the cell draws. No transposition of
two means occurs. Thus (6.4) and the union bound show that one may
fix \(x\) with
\[
 \mathbb E_{w\sim\mu^*} c(w)<\epsilon_j,\qquad
 c(w)=\mathbb E_{z'\sim\mu^*}
  \mathbf1_{\{\exists(a,\tau,t)\ B_{a,\tau,t}(z',w)\le a_j\}}.   \tag{6.5}
\]

Enumerate in \(W_v\) the old bounded real Lipschitz tests from all proper
predecessor occurrences, and the pairs of old fields and inherited
panels. These are countable lists of codes, even though the probabilities
on the panels run over an uncountable set. For each of the first \(j\)
scalar tests \(h\) require
\[
                    |h(w)-p_j^c h|<1/j
\]
on the actual words selected. This is a full-set condition for \(\mu^*\)
because the earlier \(p_j^c\) have Hilbert norm limits, and the same
scalar readings hold for \(h\) and \(h^2\). Also take the full set of
ordered words above the previous ranges with the required grid. For
each of the first \(j\) panel pairs use the nonnegative function
\(e_w(t)=|F(w,t)-g_{p_j^c,F}(t)|^2\) on its respective compact set.
By (Z), Hahn–Banach as in §4 supplies a finitely supported probability
\(\mu\) on those actual words with
\[
       \sup_t\sum_w\mu(w)e_w(t)<1/j,\qquad
                        \sum_w\mu(w)c(w)<2\epsilon_j .
\]
In detail one takes the closed convex hull of the vectors
\((e_w,c(w))\) in \(C(K_{\rm disjoint})\times\mathbb R\). It contains
\((0,\mathbb E_{\mu^*} c)\), since every signed measure on the disjoint
union is a difference of finite positive measures and evaluates the
first component to zero at the prescribed mean. This proof permits the
extra bounded test \(c\) even though it need not be Lipschitz.

The sum against \(\mu\) is finite and can be exchanged with the inner
\(z'\)-reading in (6.5). Thus one actual \(z'\) makes the total
\(\mu\)-mass of words failing any test in (6.3) less than
\(2\epsilon_j\). This \(z'\) can have minimum above the whole finite
menu and mesh as small as required at the next step. Discard the failing
words, put \(W_j\) equal to the remaining support, and normalize to a
probability \(\mu_j\). The panel estimates increase by at most a
factor \(1/(1-2\epsilon_j)\).

The tests with \(t=0\) give the desired tiling conclusions for maximum
index \(j\). The tests with \(t>0\) give (6.2) for \(z'\) and every
suffix from the enlarged menus. Indeed any new occurrences of index
\(j\) on that suffix occupy exactly one initial segment of it and use
the same word. If they are absent use \(t=a\). Thus the proof proceeds
inductively with a common next template, without choosing a branch and
without interchanging two finitely additive means.

### Assembling the perturbation

Use the index charges \(m_c\) given by the histograms of \(R_1^c\).
At all other types through the height of \(v\) use the means
\(r^c h=L_{m_c}((p_j^c h)_j)\) and use the same rule off the specified
Boolean condition at \(v\). On that condition put
\[
                        r^v h=L_{m_v}((\mu_j h)_j).
\]
The omission of index zero is immaterial. The ordinary old-test errors
vanish. For each inherited panel and every probability \(\rho\) there
the panel estimate gives
\[
   \mu_j\Big(w\mapsto\int_K F(w,t)\,d\rho(t)\Big)
            -\int_K g_{p_j^c,F}(t)\,d\rho(t)\longrightarrow0
\]
by Cauchy–Schwarz. Apply §3 to identify the last term after the charge
reading. This verifies (W) on the chosen condition and hence on the
mixed family. There is no strict ancestry between equal-height types.

Let \(C_b\) consist of the menu tilings with all indices at least \(b\).
The whole interval with one choice shows \(r^v(C_b)=1\).
Under independent draws from any unary mean giving mass one to all
these sets, require the witnessing indices in the next draw to exceed
all previously used indices. Two different draws never need to agree
on a choice from a common menu. The manuscript's tiling-preservation
lemma and §2 therefore remain valid. In particular once the perturbed
family has been continued through the whole diagram with these full
sets intact, every point for \(V(r)\star R\) has \(f\)-coordinate at
least \(a_\infty\), contradicting equality of the closed convex hulls.
The remaining extension question concerns inherited panels at joins.
