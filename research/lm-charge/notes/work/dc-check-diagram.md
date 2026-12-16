# Forcing checks for the finite approximation argument

These checks concern [the marked-partition construction](dc-approximation.md)
and [the forcing diagram](dc-diagram.md), Sections 1–6. The optional
stable-filter approach in the latter note is independent of this
argument. The marked-partition proof uses only the original four
constructors, their terminal collapses, and the direct-limit constructor
with the same terminal collapse.

**Finding.** The mixed-name construction in Section 8 of the
marked-partition note is valid with full-algebra finite diagrams.
In particular it does not require a quotient product to remain a
product after conditioning on a name for the selected finite diagram.
The choice of each finite diagram is made after the corresponding
finite-system laws have been supplied on the full algebras. The
exact laws obtained by the analytic argument have the restriction
property required by the symmetric-model proof.

## 1. Counting ancestors by an elementary argument

There is a shorter counting proof than the unbounded-functions lemma.
At each original chart \(v\), form its preliminary extension \(U_v\)
before the terminal collapse. Every earlier occurrence \(u\) gives a
choice model \(W_u\subseteq U_v\) by its stipulated complete embedding.
Induct on original rank to show
\[
       W_v\models
         \text{the set of all proper ancestor occurrences of }v
         \text{ is countable}.
\]

This is empty at the root. At a one- or two-input constructor the
predecessor set is a union of finitely many input predecessor sets and
their tops. The input enumerations exist in the input models and are
available in \(U_v\).

At a limit use a strictly increasing cofinal subchain of the input
chain, indexed by \(\delta\). It is enough to use each distinct chart
once. For each \(i<\delta\), the set of its earlier chain vertices
injects by their addresses into the proper ancestors of \(v_i\).
The address map from \(i\) is a ground object. Thus \(i\) is countable
in \(W_{v_i}\), hence in \(U_v\). Consequently
\(\delta\le\omega_1^{U_v}\). In the choice model \(U_v\) the union of
these \(\delta\) countable predecessor sets with their tops has
cardinality at most \(\aleph_1^{U_v}\), hence at most
\(|\mathbb R^{U_v}|\). Its members are precisely the strict ancestors
of \(v\). This reasoning uses no assumption about the original
cofinality of \(\delta\). The final collapse now counts the whole set
in \(W_v\), as desired.

All old reals are in \(\mathbb R^{U_v}\). Thus the pairs consisting
of an earlier occurrence and a real code of its model are countable
together in \(W_v\). The set of such pairs exists there by using
the ground family of embeddings and the names for the real sets of
the earlier extensions. This proves the two enumeration assertions
used in Sections 5 and 8 of the marked-partition note. For the
conclusion \(\omega_1=\kappa\) one can append a strictly increasing
chain of any prescribed length \(<\kappa\) and one further top below
any bare chart. Its top counts the chain. The chain condition from
Section 2 of the diagram note keeps \(\kappa\) uncountable.

## 2. Selection and inheritance

For each original occurrence \(u\preceq v\) denote its embedding by
\(i_{u,v}\) and the injection of its original vertex addresses into
the enclosing chart by \(j_{u,v}\). These are occurrence-specific
maps. On two routes to the *same* vertex both maps compose to the
same map. In the upper chart the induced generic is
\(H_u=i_{u,v}^{-1}[H_v]\). Induction on names gives
\[
                  i_{u,v}(\dot A)^{H_v}=\dot A^{H_u}.
\]
Use this rule before translating the finite selected diagram by
the address injection. It gives exactly the same selected diagram
in a shared subchart even when the two surrounding branches see
different generic information.

The data recorded in \(D_n(v)\) are a finite pattern of original
occurrences, retained constructors or unary skips, and their
stipulated algebras, maps, and other original data. Do not put the
private enumeration used to choose the pattern into its decoration.
All these finite patterns are old. Canonical unlabelled types retain
the original type at each vertex and the identifications in the
pattern. An address relative to an enclosing chart specifies the
embedding of a copy. It does not change that copy's intrinsic type.

For a fixed index, require the following whenever \(u\) is retained
in \(D_n(v)\).
* Its recorded downset is exactly the induced \(D_n(u)\).
* Every retained vertex \(x\) originally below \(u\) lies in this
  downset.

The second clause is important. Merely selecting finitely many
occurrences independently in the inputs need not yield the required
intersection for the product rule. At an actual binary top retain
both input diagrams only if both contain the indicated common chart
\(c\), and in a relative join also contain the \(d_i\) as distinguished
successors of \(c\). If a vertex survives on both sides, it was
originally below \(c\), and by the second clause in each input it is
in \(D_n(c)\). The first clause and the two equal compositions at
\(c\) give the converse inclusion and equality of all decorations.
For the second clause at the new top, if \(u\) survives on the left
and \(x\preceq u\) survives on the right, then \(x\) was in the
original intersection. It lies in \(D_n(c)\) by the right input
clause, hence survives on the left and belongs to \(D_n(u)\) by the
left clause. The proof also covers a common chart equal to an input.
It does not merge distinct occurrences of a common type.

At a limit the first \(k\) entries of the private enumeration lie
below a single original chain vertex \(u_k\). For a fixed \(k\) the
inductive hypotheses on \(D_n(u_k)\) eventually give retention of
these entries and \(1+\operatorname{ht}(D_n(u_k))\le n/k\).
Although \(u_k\) is selected in \(W_v\), the hypotheses hold for
**every** original occurrence there. Each assertion about an earlier
chart has Boolean value one in that chart, and its assertion about
the induced names holds in the upper chart. Here the assertions only
involve membership in finite ground diagrams and integer estimates,
which are absolute. The set of original occurrences is old, so one
can take the Boolean meet of the value-one assertions over that set.
The same argument applies to a new selection of finitely many entries
of the enumeration. Taking the largest qualifying \(k\le n\) now
gives \(k(n)\to\infty\), and yields the bound \(1/k(n)\) on the
height divided by \(n\). The fallback is eventually unnecessary.

In particular each fixed occurrence is eventually present with a
threshold on the **occurrence**, independent of the tests, panels or
arity. The thresholds can depend on the actual generic. This is the
quantifier order used by the marked kernels.

## 3. Full-algebra names before mixing

Use the deterministic system of **all** permissible finite prunings
of height at most \(n\), closed under downsets. A fresh unary
extension directly from the root is allowed at a nonroot top. A
limit skip uses the actual complete embedding of the selected
original chain stage into the original limit-top algebra. Every
such unary extension counts the earlier real codes. When retaining
a binary top, require the intersection of the deterministic inputs
to be the identical retained downset of \(c\), with the required
distinguished-successor data for a relative join. It is valid to
include finite prunings even if their selection event will be zero.
The system is a ground set by finite coding over the set of original
charts and occurrences.

In particular a deterministic pruning \(D\) ending at \(v\) has
algebra **all of** \(B_v\). Each retained input has its entire
original algebra. Suppressed occurrences at an input are simply
omitted from its list of required agreements. The actual product
is still the original product of the two quotient posets. For the
relative constructor the domain \(B_c*\dot{\mathbb D}_c\), the
two random embeddings, the distinguished compact-set names, and
their forcing assertions are literally the original ones. This is
why the finite system admits the unconditional rectangle argument
in the marked-partition note, even if the event selecting \(D\)
looks at both private generics or the last collapse.

Apply the finite theorem first. Write \(\dot r_{n,D}\) for the full
\(B_v\)-name it gives at \(D\). Temporarily use original addresses
for the selected patterns. If two address presentations have the
same unlabelled type, use the transported name. Put
\[
 b_{v,D}=\|\dot D_n(v)=\check D\|_{B_v}.
\]
These Boolean coefficients are pairwise disjoint and have join one.
For each \(v\), mix the \(\dot r_{n,D}\) on these coefficients. If
the occurrence \(u\) survives in \(D\) and its recorded intrinsic
diagram is \(E\), then
\[
                 b_{v,D}\ \le\ i_{u,v}(b_{u,E}).
\]
This follows from the first clause in Section 2, with the intrinsic
addresses used in forming \(E\). Thus on this Boolean piece the
two mixed names are exactly the two deterministic names whose
agreement was proved by the finite theorem. This also works twice
for different occurrences with the same type and different
embeddings. On a retained distinguished step, changing a version of
the lower weak reading after mixing has no effect on the old panel,
since the two versions agree almost everywhere in the lower model.
This proves eventual compatibility simultaneously for every old
test on a given retained edge. There is no assumption of independence
of the private generics conditional on \(b_{v,D}\).

For the second hypothesis of the marked construction, distinguish
original rank from truncated height. The deterministic diagrams
whose original top has rank \(\le k\) are closed under downsets.
Give each one the original compatible name at its top. All retained
arrows are original embeddings, and all retained distinguished
edges use their original panels. At each finite step smooth the
whole already assigned family by a compatible Hilbert family on the
deterministic system, then extend to the still unassigned diagrams
of the next truncated height. Newly assigned diagrams depend only
on smaller truncated heights. A tall initially assigned diagram
cannot depend on a missing shorter diagram, by downward closure.
At the end the originally assigned components have undergone only
finitely many smoothings. Mixing preserves this local statement on
each Boolean piece, including its intersection with the specified
condition of the tiling argument.

## 4. The full-algebra rectangle at an uncountable alphabet

Fix one deterministic retained binary operation, and work over its
common model \(U\). In the ordinary case \(U=W_c\). In the relative
case \(U=W_c[t]\) for the shared random \(t\). Here is an explicit
verification that the two laws agree on the scalar tests of \(U\),
even when the current alphabet \(X_\theta\) is uncountable.

Take a test \(f\in W_c[t]\) on the fixed old domain \(X_\theta\).
Choose a random condition belonging to the induced filter, forcing
that the name is a test with fixed integer bounds \(M,D\) on size
and Lipschitz constant. Give the name the value zero off this
condition. For each \(x\in X_\theta\) take a \(W_c\)-Borel reading
\(F_x\) of this name at \(x\). The choices form a set in \(W_c\)
by choice there. For each pair \(x,y\) separately the almost
everywhere bound
\[
                   |F_x-F_y|\le D d(x,y)
\]
holds. Taking limsups of the cylinder averages gives versions
bounded by \(M\) satisfying **all** these bounds pointwise. Indeed
the bounds hold for each individual average, and passage to the
limsup preserves the inequality. Thus these versions constitute
an old observation field. Each one represents the corresponding
name, so at the induced random \(t\) they give \(f(x)\) for every
old \(x\). This argument never takes a measure estimate on a union
of uncountably many exceptional sets.

On side \(j\), \(t\) belongs to some reinterpreted compact panel of
the retained distinguished successor \(d_j\). Its maximum
discrepancy test was defined in \(W_{d_j}\). At every old \(x\)
the numerical maximum remains unchanged in the private extension,
since a violation of any rational upper bound is nonemptiness of
a coded Borel set, and the old maximizer is still present. The
maximum test has reading zero on the private law by inheritance.
It bounds the discrepancy at \(t\). Both private readings of \(f\)
therefore equal the same old weak profile evaluated at \(t\).

In the product of the two remaining quotient posets, suppose the
finite requirements cannot be met after the terminal collapse. Each
finite list of private tests, bounds, old words, and ordinal
parameters used as a witness already belongs to the pre-collapse
product model. Existence of a word satisfying that list is absolute
because all actual words are old and testing uses fixed numerical
values. Thus failure already holds in the product model. On side
\(j\) combine its finitely many absolute discrepancies into one
nonnegative bounded Lipschitz test \(f_j\) of private reading zero.
Include mesh as necessary. Fix the minimum tail and take a positive
rational \(\varepsilon\) such that \(f_0+f_1\ge\varepsilon\)
throughout it.

Choose private names in \(U\) and conditions in the two induced
private filters forcing the private bounds and zero readings.
Independently take a product rectangle in the actual product
generic forcing the displayed lower bound on the tail. Refining
in that generic gives a single rectangle \((q_0,q_1)\) satisfying
all of these demands. In \(U\) define
\[
        b_j(x)=\sup\{r\in\mathbb Q:q_j\Vdash f_j(x)\ge r\}.
\]
It has the same size and Lipschitz bounds as \(f_j\), and
\(0\le b_j\le f_j\) in the actual private extension. If
\(b_0(x)+b_1(x)<\varepsilon\) at a tail word, choose rational
upper targets with sum less than \(\varepsilon\), each strictly
larger than the respective supremum. Independent refinements force
both strict upper bounds, a contradiction. Hence the two \(b_j\)
have sum at least \(\varepsilon\) on the tail. They have zero
readings on their own sides and therefore on both sides by the
common-test agreement just proved. This contradicts fullness of
the tail. In particular there is no requirement in this reasoning
that the finite diagram be selected in the pre-collapse model.

## 5. Returning to the full tower and the symmetric extension

Names for the eventual kernels and their operations are indexed
by a set in \(V\). For each fixed activation ordinal \(\theta\),
the input domain of finite marked partitions with ordinal tags is
unchanged in every forcing extension. An observation field on an
uncountable such domain may have an uncountable family of section
codes. At a fixed actual word or fixed history there is still an
old code for the relevant Borel section. The old compact sets avoid
each old exceptional code, and the uniformity assertion for a
summable approximation sequence uses just the old sequence of
section codes. The countable discrepancy list used for the singleton
step concerns \(X_\omega\) only. None of these points requires
\(\theta<\kappa\). The activation towers are calculations on names
in the choice ground. They do not enlarge any original chart algebra.

For a fixed edge the full eventual assertions inside the upper
extension allow inspection of a finite activation tuple and then
taking the maximum of the finitely many thresholds for the jumps
actually visited. The old finite words and their ordinal tags are
unchanged. The fresh integer-tagged words at each introduction and
all later jump outputs escape this finite maximum on full sets.
This argument uses all the old-test assertions at once for the
relevant edge. It would not work with a threshold dependent on the
individual continuation test. The mixing in Section 3 gives the
required stronger assertion.

Once the exact law at tag zero in the marked-partition argument
has been obtained, use the histogram name
\[
        m_v(A)= \mathbb E_{x\sim R^v_{(0)}}
                        \int_I {\bf1}_A(\ell_x(s))\,ds .
\]
Its integrand as a function of the marked partition is 1-Lipschitz,
since disagreement of tags is contained in disagreement of marked
cells. Minimum escape makes the charge vanish on singleton sets.
The exact scalar agreement on each original occurrence suffices
to identify the old charge values. All final names are chosen on
the original unlabelled types in \(V\), with no private selection
data used as support labels. The invariant graph, joint containment,
mixed names for sequences in the full extension, and the relative
random comparison of Sections 1–6 of the diagram note now apply.

I found no further assumption on embeddings, generic filters or
supports required at these interfaces. This is a mathematical check
of those interfaces, separate from verification of the analytic
semigroup and its scalar singleton argument.
