# Common Cohen certificates for uncountable linked families

17 October 2026. Author-complete research note, awaiting independent
review. No novelty claim is made for the general equivalence or the
elementary example recorded here.

The first result states exactly what countability of the Cohen forcing
buys in the mixed quotient problem. It turns the desired conclusion
into a uniform ground pair-certificate requirement. It does not prove
that requirement for the actual Hechler algebra.

The second result is an abstract counterexample to obtaining that
uniformity from countability and sigma-centeredness alone. No embedding
of the example into the actual Hechler iteration is asserted.

## General setting

Let B be a complete Boolean algebra, let C be a complete subalgebra,
and suppose C has a countable dense subset P of nonzero conditions.
In the intended application C is a single-Cohen algebra. The argument
uses the countable dense subset, not countability of the complete
Boolean algebra itself.

Let pi_C be the upper projection to C, and let D be any ground dense
subset of B^+. For a C-generic filter G, a ground x survives in B/G
exactly when pi_C(x) belongs to G. For surviving x,y, compatibility
in the quotient is equivalent to

    pi_C(x meet y) belongs to G.                         (1)

The surviving elements of D are dense in the quotient. For a ground
representative b, take a ground maximal antichain of D-elements below
b. Its projections have join pi_C(b), so genericity supplies a
surviving member whenever b survives. This also suffices if one takes
the completion of the quotient, since the ground quotient is dense
there. No countable completeness of G is assumed.

Countable forcing preserves omega1. All uses of uncountability below
refer to that same ordinal.

## Extracting a ground uncountable set

Suppose c in P forces that an indexed subset dot S of omega1 is
uncountable. For p in P with p<=c put

    S_p={alpha<omega1:p forces alpha belongs to dot S}.

There are p<=c and a ground uncountable S_0 such that

    p forces S_0 is a subset of dot S.                   (2)

Otherwise every S_p would be countable, and their countable union U
would be a ground countable set. The condition c forces dot S to be
contained in U. Indeed, if a condition below c forced an element of
dot S outside U, strengthen it to decide that ordinal and then choose
a stronger member of P. The decided ordinal would belong to the
corresponding S_p, a contradiction. Thus c would force dot S
countable. This proves (2).

The original condition c need not force inclusion of one fixed ground
uncountable set; the conclusion is obtained under a stronger condition.
Applying the lemma below every condition does give the corresponding
generic-extension conclusion.

## Exact uniform pair-certificate criterion

Consider the following ground property of D and C.

For every indexed ground family (x_alpha:alpha<omega1) from D and
every c in P satisfying

    c<=pi_C(x_alpha) for all alpha<omega1,               (3)

there are a ground uncountable S subset omega1 and d in P such that

    d<=c and
    d<=pi_C(x_alpha meet x_beta)
          for all distinct alpha,beta in S.             (4)

Repetitions in the indexed family are allowed. The condition d is
one certificate for every pair in the selected uncountable family.
Nonzero, pair-dependent certificates do not suffice.

**Theorem.** Property (3)-(4) is equivalent to

    C forces B/G_C is Knaster.                           (5)

### Necessity

Assume (5) and take a family and c satisfying (3). Below c all its
members survive. In a C-extension there is an uncountable linked set
of indices. If the indexed family has uncountable range in the
quotient, apply Knasterness and choose an index for each selected
value. If its range is countable, some fiber has uncountably many
indices, because omega1 is regular. That fiber is linked.

Choose a name for such an uncountable linked index set below c.
The extraction lemma gives d<=c and ground uncountable S with d
forcing that all its indices belong to this linked set. For every
distinct alpha,beta in S, d forces x_alpha and x_beta compatible.
By (1), this says exactly

    d<=pi_C(x_alpha meet x_beta).

Thus (4) holds.

### Sufficiency

Assume (3)-(4). Suppose a condition c_0 in P forces an uncountable
family of quotient conditions. Choose names dot y_alpha, alpha<omega1,
for pairwise distinct members of that family. By quotient density,
choose names dot x_alpha for surviving members of D below dot y_alpha.

For each alpha choose c_alpha in P below c_0 deciding dot x_alpha
to be a ground element x_alpha of D. Countability of P gives a
ground uncountable I subset omega1 on which all c_alpha equal one
condition c. Under c, each selected x_alpha survives and refines its
corresponding dot y_alpha. Hence c<=pi_C(x_alpha) for alpha in I.

Reindex I in order type omega1 and apply (3)-(4). Obtain d<=c and
a ground uncountable S subset I such that all pair meets of the
x_alpha, alpha in S, survive under d. Their corresponding dot y_alpha
are then pairwise compatible under d as well. They remain pairwise
distinct because c_0 forced that fact. Thus d forces an uncountable
linked subfamily of the original family.

The argument applies below an arbitrary condition c_0. In particular,
no condition can force an uncountable family with no uncountable
linked subfamily. This proves (5).

## The obligation for the actual mixed quotient

The theorem applies to the actual B and C in the Hechler problem.
For example, D may be the dense correlated intersections constructed
in `dense_two_cutoff_factor_normal_form.md`, whose density is reviewed
in `audit_dense_two_cutoff_factor_normal_form.md`.

Countability removes the need to analyze arbitrary names for the
uncountable family: after strengthening one Cohen condition, it is
enough to handle a ground indexed family with a common individual
survival certificate. It also removes the need to produce a new
uncountable linked set. A successful proof can produce a ground
uncountable set under one stronger certificate.

What remains is the uniform pair assertion (4) for the actual
intersections. The projections there are pi_C of the actual meets.
It would be insufficient to use the meet of individual projections,
or to require a separate nonzero Cohen condition for each pair.
Nor is (4) the stronger assertion d<=pi_T(x_alpha meet x_beta);
the comparison is in C after upper projection to C.

No proof of (4) for the actual dense intersections is supplied here.
The equivalence states the unresolved obligation rather than reducing
its mathematical strength.

## An abstract first-difference example

Work in a ground model of ZFC and choose pairwise distinct binary
reals r_alpha for alpha<omega1. For distinct alpha,beta let

    Delta(alpha,beta)=least n with r_alpha(n)!=r_beta(n).

Let C be the Cohen algebra with its usual dense forcing 2^<omega,
and let c be its generic binary real. In the C-extension define Q_c
to consist of finite F subset omega1 such that

    c(Delta(alpha,beta))=1
         for every distinct alpha,beta in F.             (6)

The order is reverse inclusion. Every singleton is a condition.
Put

    B_ex=RO(C*dot Q_c).

C is the complete first-stage subalgebra of this algebra. This is
an abstract forcing construction, not the Hechler algebra B.

### The total forcing is sigma-centered

A dense presentation of C*dot Q_c has conditions (s,F), where
s is a finite binary sequence, F is a ground finite subset of omega1,
and every pair from F has its first-difference position below |s|
with value 1 in s. The order extends s and enlarges F.

To obtain this presentation, decide the finite second-step condition.
For s to force it belongs to Q_c, s must already decide all its
finitely many pair bits to be 1. Conversely those decisions suffice.

Give (s,F) the label

    (s, {r_alpha restricted to |s|:alpha in F}).          (7)

There are countably many labels. Finitely many conditions with one
label have a common extension. To see this, take their finite union
F^*. If two members of F^* have different prefixes of length |s|,
their first-difference position is below |s|. Its bit in s is 1:
both prefixes occur in the common prefix set, and any one condition
with that label already realizes both prefixes. If their prefixes
are equal, their first-difference position is at least |s|.

Extend s beyond all the remaining finitely many first-difference
positions, setting all newly added bits to 1. The resulting (t,F^*)
is a common extension. Thus (7) is a countable centered cover, and
the total forcing is sigma-centered.

In particular B_ex is ccc, and its Cohen quotient Q_c is forced ccc
by the usual two-step factorization. The failure below is Knasterness,
not ccc.

### Exact individual and pair certificates

Let q_alpha be the B_ex-value represented by
(empty,{alpha}). Each singleton is allowed over every Cohen
condition, so

    pi_C(q_alpha)=1.

For distinct alpha,beta, the exact pair projection is

    pi_C(q_alpha meet q_beta)
       =||c(Delta(alpha,beta))=1||_C.                    (8)

Necessity follows from (6). Conversely every Cohen condition forcing
the displayed bit to be 1 admits the second-step condition
{alpha,beta}, so every such old condition meets the pair. This proves
the projection equality.

The singleton family is centered in the total forcing: any finitely
many of its pair bits can all be set to 1. This does not make its
surviving image centered in the quotient.

### The quotient is not Knaster

Suppose a Cohen condition forced an uncountable linked set of singleton
indices. The extraction lemma would give a finite binary condition d
and a ground uncountable S such that d forces all those indices into
the linked set. Equation (8) would require d to force

    c(Delta(alpha,beta))=1
         for every distinct alpha,beta in S.

Each such first-difference position must then be below |d|; otherwise
one could extend d by setting that bit to 0. Therefore the reals
r_alpha, alpha in S, would have pairwise distinct prefixes of length
|d|. There are only 2^|d| such prefixes, a contradiction.

Thus C forces no uncountable linked family of these singleton indices.
Their quotient Boolean values must have uncountable range, since a
countable range would have an uncountable constant fiber and hence
an uncountable linked index set. This witnesses failure of Knasterness
in the quotient, including after passage to its completion.

The example has common individual certificate 1 and explicit nonzero
certificates for every pair. Nevertheless no uncountable set has one
common pair certificate. It therefore shows why the countable-choice
steps in the general theorem cannot be continued by a further
pigeonhole argument on pairs.

## Scope

The abstract example rules out an inference from a countable Cohen
factor and sigma-centered total forcing to a Knaster quotient. It
does not realize the pair matrix (8) inside the actual full-Hechler
iteration, and no such realization is claimed. The actual problem
requires a proof of the uniform pair criterion using additional
structure, or an actual family refuting it.

The dense cutoff reduction identifies a concrete form for that task,
but its internal cutoff relation retains the arbitrary original
forcing information. The unrestricted mixed quotient and the
consistency repair remain unresolved.
