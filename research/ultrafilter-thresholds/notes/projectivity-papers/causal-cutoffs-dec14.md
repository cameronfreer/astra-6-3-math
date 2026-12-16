# Causal cutoffs for finite cocycles

This note isolates an alternative to requiring every countable
limit to admit a homogeneous ladder. We first give a scheduling
lemma for Hechler forcing. We then prove that appropriate local
schedules suffice for the finite-torsor construction. The last
section identifies the extra presentation needed to combine
the two lemmas in a tower.

## 1. A causal scheduling lemma

Work in a ground model \(N\) of ZFC with \(\nu=\omega_1\).
A Hechler condition is \((s,f)\) with \(s\in\omega^{<\omega}\),
\(f\in\omega^\omega\). Extension lengthens \(s\), with new values
at least the old floor \(f\), and raises the floor pointwise.
Floors at coordinates already fixed by the stem make no difference
to the generic real. One can keep them in the representation of
conditions. Conditions with the same stem have a common extension
by taking the maximum of their floors.

Consider names for a sequence of finite-valued functions
\[
                 P_\alpha:\nu\longrightarrow K,\qquad\alpha<\nu,
\]
where \(K\) is a fixed nonempty finite set. The functions are
constructed in order. The rule below prescribes the value at
each nonzero countable limit \(\delta\) using only the names of
the earlier functions. The successor values may be specified
by any ground forcing recursion using the available history.

At \(\delta\), an index \(\xi<\nu\) is good if there is a
strictly increasing sequence \((\beta_l:l<\omega)\in N\)
cofinal in \(\delta\) with \(P_{\beta_l}(\xi)\) eventually
constant. Fix a ground wellordering of the ground ladders.
For good indices use the limit along the first successful
ladder to define \(P_\delta(\xi)\).

**Lemma 1.** The remaining values can be chosen by a ground
forcing recursion with the following features.

* At every \(\delta\) at which any index can be bad, there is
  one common ordinal \(r_\delta<\delta\) and a common fallback
  rule for all bad indices.
* If \(r_\delta=0\), use a fixed default. If \(r_\delta=\beta+1\),
  use \(P_\beta\). If \(r_\delta\) is a nonzero limit, use the
  eventual value on a specified ground ladder cofinal in
  \(r_\delta\) when it exists, and \(P_{r_\delta}\) otherwise.
* For each fixed index \(\xi\) and each \(\gamma<\nu\), at all
  sufficiently large \(\delta\) at which \(\xi\) is bad,
  \(r_\delta>\gamma\). This holds even for the ground set of
  stages where some condition forces that \(\xi\) is bad.

**Proof.** At a limit stage, if no index can be bad we need
no fallback. Otherwise take the least \(\xi\) for which some
condition forces badness, and take one such condition
\(q=(s,h)\) by a fixed ground wellorder. For \(t\in\omega^{<\omega}\)
write
\[
 D_{\xi,s,t}=\{\beta<\delta:\exists f\supseteq t\
                (s,f)\text{ decides }P_\beta(\xi)\}.
\]
These sets are formed from the earlier names alone. Put
\[
     r_n=\sup\{\beta+1:\beta\in D_{\xi,s,h\restriction n}\}.
\]
The sequence decreases weakly, so has an eventual constant value
\(r\). Let \(n_0\) be the first index attaining \(r\) and put
\(t=h\restriction n_0\).

We claim \(r<\delta\). If \(r=\delta\), choose strictly increasing
\(\beta_l\to\delta\) with witnesses \(f_l\) extending
\(h\restriction(n_0+l)\). Thin to a subsequence with a common
decided value. The floors converge pointwise to \(h\), so
\(h\) and all these \(f_l\)'s have a common pointwise upper
bound \(h'\) in \(N\), agreeing with \(t\). Then \((s,h')\)
strengthens \(q\) and forces a constant value on a ground
cofinal ladder, impossible.

Set \(r_\delta=r\). For \(r=\beta+1\), the ordinal \(\beta\)
belongs to \(D_{\xi,s,t}\), and a corresponding deciding floor
can be combined with \(h\) by maximum, still extending \(t\).
For nonzero limit \(r\), repeat the preceding convergent-floor
argument with a ladder cofinal in \(r\). Use this chosen ladder
in the fallback rule. For \(r=0\) use the default. In all cases
there is a condition with stem \(s\) and floor extending \(t\)
which strengthens \(q\) and decides \(P_\delta(\xi)\).
The reason is that \(q\) already forces this particular index
to be bad, so the fallback rule applies. Thus after defining
\(P_\delta\), the ordinal \(\delta\) is added to the deciding
set with the same triple \((\xi,s,t)\).

For any fixed triple, the cutoff at each of its uses is
strictly above every earlier stage at which the triple was
used. Consequently, for a fixed \(\gamma<\nu\), only boundedly
many stages using this triple have cutoff at most \(\gamma\).
At a stage where some condition forces the badness of an index
\(\zeta\), the selected index \(\xi\) is at most \(\zeta\).
There are only countably many applicable triples, which proves
the escape conclusion by regularity. The argument is entirely
in the ground model and uses no later forcing names at the
stage of choosing the current rule. \(\square\)

The same proof works for a fixed countable sequence of finite
alphabets, using a separate rule for each. At a fixed point,
escape past a specified bound holds simultaneously for all
coordinates after a sufficiently late stage, by regularity.
The rule selecting a ladder for a good index depends only on
the set of successful ladders. In particular two sequences
whose left quotient is eventually constant in a finite group
get compatible answers at a good stage.

## 2. An abstract application to an increasing union

Work now in \(\mathsf{ZF}+V=L(R)\) with
\(\nu=\omega_1^L=\omega_1\). Use the notation of
[the reaping-family theorem](reaping-tower-dec14.md) for a
fixed real \(S\), earlier bases \(B_m\), a high domain \(Y\),
the chain \(E_\alpha\), and the high values \(z_\alpha(C)\)
outside the reals of a low inner model \(W\). We use
hypotheses 1 and 3 there. We replace hypothesis 2 by two
separate requirements.

* There is a uniform method of assigning shifts to children
  as in [Section 8 or 9 of the relative argument](nonsplitting-limits-dec14.md).
  In a formulation independent of a particular avoidance
  method, the shifts have the property in Section 4 below.
* The finite-valued provisional sequences in the recursion
  below admit definable rules of the kind in Lemma 1. Each
  coordinate at a limit uses a common family of candidate
  cofinal ladders with a fixed choice of first successful
  ladder, and a common cutoff and fallback rule on failure.
  For each \(x\in Y\), the cutoffs at its failures tend to
  \(\nu\) in the sense of Lemma 1.

The second hypothesis is local to these particular recursions.
It is not a consequence of their definability alone.

We distinguish provisional values \(P_\alpha\) from the corrected
values \(F_\alpha\). The schedule of Lemma 1 is applied *only*
to provisional values. Start at stage zero with both values
zero. At a successor \(\alpha\), set \(P_\alpha=F_{\alpha-1}\).
At a limit apply the specified rules to earlier \(P_\eta\)'s.
The real-valued provisional sequence uses one binary rule for
each bit, also permitting the countable array of sequences in
the relative argument. After this preliminary operation we
will change \(P_\alpha\) by a shift on each child, forming
\(F_\alpha\).

## 3. Surviving earlier classes

An \(E_\beta\)-class \(C\) survives to a later stage \(\alpha\)
if for all \(y\in C\), every nonzero limit \(\delta\) with
\(\beta<\delta\le\alpha\), and every scheduled coordinate at
which \(y\) fails there, one has
\[
                         r_\delta>\beta+1 .
\]
Here each cutoff refers to its own coordinate. Permanent survival
means survival to every later stage. The condition at stage
\(\alpha\) uses only the history through its provisional values.

Inside an \(E_\alpha\)-class \(D\), use as children the classes
of the equivalence relation given by equality together with
all the surviving earlier classes in \(D\). This is an
equivalence relation because any two intersecting earlier
classes are nested. A child need not itself be one of the
earlier classes. Two distinct points of a child always lie
in some common surviving earlier class.

Assign shifts using these children. They are countable
collections of countable sets, since \(D\) is itself countable.
The shift is constant on each child.

**Lemma 2.** If \(C\) is an \(E_\beta\)-class surviving to
\(\alpha>\beta\), then for \(x,y\in C\),
\[
                P_\alpha(y)+P_\alpha(x)
             =  F_\alpha(y)+F_\alpha(x)
             =  F_\beta(y)+F_\beta(x).
\]

**Proof.** Induct on \(\alpha\). The statement for the provisional
values at successors follows from the preceding corrected values.
At a limit the pair sum is constant on the interval of earlier
provisional stages strictly above \(\beta\). Thus in each
coordinate the two points have exactly the same successful
cofinal ladders. If there is one, the chosen ladder preserves
that sum. Otherwise both use the same fallback. For a successor
cutoff \(r_\delta>\beta+1\), its predecessor is strictly above
\(\beta\). For a limit cutoff above \(\beta+1\), the ladder
is eventually strictly above \(\beta\), and either both sequences
converge there or neither does. The fallback to the provisional
value at the cutoff also preserves the sum. Finally the new
shifts are the same on both points. \(\square\)

### A sufficient condition for propagation

For each \(x\in Y\), assume additionally that
\[
     T(x)=\{\beta<\nu:[x]_{E_\beta}
                            \text{ survives permanently}\}
                                                 \tag{S}
\]
contains a club. A sufficient local version is that for each
\(y\in Y\), club many \(\beta\) have \(r_\delta>\beta+1\) at
every later failure of \(y\), simultaneously in all scheduled
coordinates. Indeed, for a fixed \(x\) first intersect these
clubs for the points of the countable class \([x]_{E_\eta}\),
then take the diagonal intersection over \(\eta<\nu\).
At a limit \(\beta\) continuity of the classes gives (S).
For this sufficient version one needs the clubs uniformly
selectable over each such sequence, for example supplied as
part of the data or computed in an individual choice layer.

**Lemma 3.** Under (S) the corrected differences are eventually
constant for each pair of points, and the eventual values define
a cocycle on \(Y^2\).

**Proof.** Choose a permanently surviving class containing the
pair, using the fact that \(E_\alpha\) exhausts \(Y^2\). Lemma 2
gives the assertion. Any finite set of points is contained in
a common permanently surviving class by the same argument, so
the cocycle law holds. \(\square\)

## 4. Propagation of the distinction test

Suppose every \(E_\alpha\)-class \(D\) is assigned a high
value \(z_\alpha(D)\) outside the reals of \(W\). At each
positive stage code the signatures of the children of \(D\)
by the method of Section 3 of [the reaping argument](reaping-tower-dec14.md).
Use all \(\xi<\alpha\) and all \(\mathrm{OD}_S\) subsets \(p\)
of \(Y\). The signature at \((\xi,p)\) records the unique
value \(z_\xi([y]_{E_\xi})\) on the intersection of the child
with \(p\), or the extra symbol if there is no unique value.

The needed avoidance hypothesis can be stated in terms of
tests \(Q_i(x,y,v)\), \(i<\nu\), of a pair of points and their
real or array difference.

* Whenever \(x,y\) in a single \(E_\alpha\)-class lie in
  children of different signatures and \(i<\alpha\), the shifts
  give
  \[
                       \neg Q_i(x,y,F_\alpha(y)+F_\alpha(x)).
  \]
* A primitive of the eventual cocycle over the earlier base,
  allowing a parameter from any finite \(\mathrm{OD}_S\) family,
  would give an \(i\) and a nonempty \(\mathrm{OD}_S\) set
  \(p\subseteq Y\) with \(Q_i(x,y,c(y,x))\) for all \(x,y\in p\).

For example, use the slalom sum plus the low reals or the short
list sum plus the low reals from Sections 8–9 of the relative
argument. The choices of shifts there use only the countable
child codes and the current provisional values.

**Lemma 4.** With (S) these two bullets imply that there is no
such primitive.

**Proof.** Suppose \(i,p\) witness the second bullet. Take
\(\xi>i\) such that
\[
           p'=\{x\in p:[x]_{E_\xi}\text{ survives permanently}\}
\]
is nonempty. It is \(\mathrm{OD}_S\) since the entire recursion
and the schedules are assumed definable in that base.

For every \(\alpha\ge\xi\) and every \(E_\alpha\)-class \(D\),
we prove the implication
\[
 \begin{split}
  &(\forall x,y\in p'\cap D)\ 
                  Q_i(x,y,F_\alpha(y)+F_\alpha(x))\\
  &\qquad\Longrightarrow
       z_\xi([x]_{E_\xi})\text{ takes at most one value on }p'\cap D.
 \end{split}
\]
Induct on \(\alpha\), the initial stage being immediate.
For a later stage, consider a child \(C\) of \(D\) and two
points \(x,y\in C\cap p'\). If they are different, a surviving
\(E_\beta\)-class inside \(C\) contains them, with
\(\xi\le\beta<\alpha\). In fact if the initially obtained
\(\beta\) is smaller than \(\xi\), the \(E_\xi\)-class of
\(x\) survives permanently and contains both. The hypothesis
is inherited by this whole earlier class, by Lemma 2. Apply
the inductive assertion there. Thus the high value is constant
within each child meeting \(p'\). All these children have the
same signature by the first bullet. Its coordinate \((\xi,p')\)
makes the high values identical across the children.

Finally any two points of \(p'\) lie in one permanently surviving
class at a stage \(\alpha\ge\xi\). The hypothesis of the implication
holds there by the second bullet and Lemma 2. The high value is
therefore constant on \(p'\), making it \(\mathrm{OD}_S\) and
hence low, a contradiction. \(\square\)

Finite-group lifts can be included simultaneously in this
recursion. Schedule additional provisional coordinates in every
finite two-generated \(2\)-group \(K\) and for every ordered
pair of binary coordinates. There are only countably many.
At a successor use the previous corrected value in each group.
At a limit use Lemma 1 in the indicated group. If \(B(x)\)
is this provisional group value, \(\pi:K\to\mathbb F_2^2\)
is the Frattini projection and \(P(x)\) is the provisional
pair of bits, correct by right multiplication by a fixed
section applied to \(\pi(B(x))^{-1}P(x)\). Then right multiply
by the lift of the pair of shifts. On each surviving earlier
class both right multipliers are constant, by the multiplicative
version of Lemma 2. Thus that lemma and Lemma 3 hold also for
the lifts. The argument of Section 6 of the reaping note yields
independent binary coordinates and the corresponding homogeneous
finite frame torsors. As usual all choices must be uniform in
the earlier bases to conclude \(U_3\).

## 5. Precisely what is missing

The escape conclusion of Lemma 1 does **not** by itself
give (S). Diagonal closure under the bounds for cutoffs below
\(\beta\) yields \(r_\delta\ge\beta\) at later failures, whereas
a fallback with \(r_\delta=\beta\) a limit may read a ladder
strictly below \(\beta\). Nor may one assume the differences
were already stable on a tail below \(\beta\). That stability
is part of what is being proved.

For an abstract example, take the club of multiples of
\(\omega^2\) below \(\nu\). Mark the nonzero limit ordinals
strictly inside the intervals between consecutive club points,
and assign to each marked ordinal the left endpoint of its
interval. These cutoffs escape every fixed bound, yet every
stage has a later marked ordinal with cutoff at most that
stage. This example does not model the full Hechler scheduling
lemma, which also gives strict growth along uses of each
fixed tester triple.

There is a further issue of presentation. The Hechler proof
requires the relevant recursion, including its ordinal-definable
signature tests, to be represented by available ground names
for a single forcing. A dynamically varying family of ccc
Vopěnka algebras over the different \(\mathrm{HOD}_D\)'s need
not have a common deciding-set history. Also an arbitrary ccc
forcing can split all the old countable sets of ordinals. No
reduction of the full upper-bound problem to Lemma 1 is
established here.

### An obstruction to simultaneous decisions at every floor prefix

One proposed repair was to ensure that whenever a fixed stem
and floor prefix support a ladder of earlier decisions cofinal
in \(\beta\), they also support a decision of \(P_\beta\).
Such a choice is impossible for arbitrary preceding sequences.

For a Hechler real \(g\) put
\[
    P_{2n}(g)={\bf1}_{g(0)=0},\qquad
    P_{2n+1}(g)={\bf1}_{g(1)\ge1}.
\]
The empty stem and a floor with prefix \((1,0)\) decide all
the even entries as zero. With prefix \((0,1)\) they decide
all the odd entries as one. Suppose some empty-stem condition
of each of these two kinds decides the output of a rule at
\(\omega\) selecting an eventual value along a successful
cofinal ladder. The first condition has a strengthening with
\(g(1)=0\), on which the sequence is identically zero. The
second has one with \(g(0)=0\), on which the sequence is
identically one. The decisions at the two empty-stem conditions
would be opposite, although their floors can be combined by
maximum. This example concerns the scalar rule and does not
exclude further restrictions on the histories of a specific
cocycle construction.

### A case where the scheduling problem disappears

Suppose the points in a fixed ground presentation are
\(y_i(g)\), and that changing finitely many coordinates of the
Hechler generic \(g\) always sends each \(y_i(g)\) to another
point in the same initial equivalence class. Assume the
construction of the maps \(P_\alpha\) in the extension is
independent of the presentation by a particular \(g\), and
that they are constant on those initial classes. Then every
value \(P_\alpha(y_i(g))\) is decided by the top condition.
Indeed a permutation of finitely many coordinate alphabets,
each a finite permutation of \(\omega\), can reconcile any two
prescribed stems after lengthening them to equal length.
To see preservation of genericity and the forcing comparison,
work on the dense suborder with stems past all changed
coordinates. There the permutation acts on the stem, leaving
the tail floors unchanged, and any two conditions with the
same stem are compatible. The corresponding reals generate the
same extension and the hypothesized values agree.
The entire sequence at a fixed name is consequently a ground
sequence, and every finite-valued sequence at a limit has a
homogeneous ground ladder by the finite pigeonhole principle.
This special case requires an actual compatible presentation.
