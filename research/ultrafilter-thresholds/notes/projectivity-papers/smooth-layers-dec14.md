# Avoiding early real codes on a smooth increasing union

Write \(R=2^\omega\), with coordinatewise addition in \(\mathbb F_2\).
Fix an optional set \(S\) of ordinals and write “definable” for
ordinal-definable from \(S\). In particular the available definition
codes have a definable wellorder. One can use least definitions over
rank segments, with ordinal parameters, in place of quantifying over
formulas true in the universe.

## 1. The avoidance lemma

Let \(\nu=\omega_1\) be regular. Suppose \(Y\) is a nonempty
definable set such that every nonempty definable subset of \(Y\)
is uncountable. Suppose there is a definable sequence
\((E_\alpha:\alpha<\nu)\) of equivalence relations on \(Y\) with
the following properties.

1. \(E_0\) is equality. The sequence is increasing and continuous,
   each class is countable and the union is \(Y^2\).
2. Uniformly in \(\alpha\), the \(E_\alpha\)-classes have definable
   selectors and enumerations. This means functions of the class
   itself, with no point of the class as an additional parameter.
3. There is a definable injection \(\nu\to R\), or there are
   uniformly definable enumerations of all nonzero countable
   ordinals.

For each \(x\in Y\), let \(e_x:\nu\to R\) be a list of candidate
values, the family being definable. There is a definable cocycle
\(c:Y^2\to R\) with the following property. For every definable
primitive \(u:Y\to R\), that is,
\[
                  c(y,x)=u(y)+u(x),
\]
one has
\[
                   u(x)\notin\operatorname{ran}(e_x)
                   \quad\text{for every }x\in Y.
\]

**Proof.** Define compatible cocycles \(c_\alpha\) on \(E_\alpha\)
by recursion, starting with zero and taking unions at limits. At a
successor, let \(D\) be an \(E_{\alpha+1}\)-class. Use its enumeration
to list the \(E_\alpha\)-classes \(C\subseteq D\) without repetitions.
On each put
\[
           F_\alpha(x)=c_\alpha(x,s_\alpha(C)),\qquad x\in C,
\]
where \(s_\alpha(C)\) is the selector. By recursion on the list of
classes choose a real \(a_C\) avoiding all the reals
\[
     a_{C'}+F_\alpha(x)+F_\alpha(y)+e_x(i)+e_y(j)
     \quad(x\in C,\ y\in C',\ C'\text{ earlier},\ i,j<\alpha).
\]
There are only countably many forbidden choices. If there is a
definable injection \(\nu\to R\), take its first permissible value.
Otherwise it suffices for the hypotheses on the enumerations to
include a uniform enumeration of each countable ordinal, so that
one can diagonalize directly against the forbidden list. In the
applications considered below there is an injection from \(L\).
Define
\[
     c_{\alpha+1}(y,x)=
          (a_{[y]_{E_\alpha}}+F_\alpha(y))+
          (a_{[x]_{E_\alpha}}+F_\alpha(x))
               \quad(x,y\in D).
\]
This is a cocycle on \(D\) agreeing with the old one on \(E_\alpha\).
Its value for each newly related pair avoids all \(e_x(i)+e_y(j)\)
with \(i,j<\alpha\).

Let \(c\) be the union. If a definable primitive \(u\) satisfies
\(u(x)=e_x(i)\) at some point, the set of all such points for
this fixed \(i\) is nonempty and definable, hence uncountable.
It contains two points in different \(E_{i+1}\)-classes. They
are first related at a successor \(\alpha+1\) where \(i<\alpha\),
contradicting the avoidance requirement. \(\square\)

The existence of a definable injection \(\nu\to R\) or of the
indicated enumerations of countable ordinals is part of this
argument. No form of countable choice is implicit in passing
between different equivalence classes.

**Corollary.** If the list \(e_x\) covers all the \(\mathrm{OD}_{S,x}\)
reals for each \(x\), a definable binary cocycle on \(Y\) has no
definable primitive. Indeed if every coordinate had a primitive one
could take the least definition for each coordinate and combine
the answers into one definable \(u:Y\to R\).

There is no need for the ambient universe to satisfy Choice. If
\(M=L[x]\) and \(Y=\{y\in R:L[y]=M\}\) is considered *inside*
\(M\), then each canonical \(L[y]\)-list of reals has length
\(\omega_1\) and covers all possible real values. If \(\nu=\omega_1^L\)
and \(M\) collapses \(\omega_2^{\mathrm{HOD}_S}\) to \(\nu\),
every nonempty definable subset \(p\subseteq Y\) is uncountable.
Otherwise the Vopěnka algebra of definable subsets of \(p\) is ccc
in \(\mathrm{HOD}_S\). Indeed any antichain decodes to disjoint
nonempty subsets of a countable set in \(M\), and the two models
have the same \(\omega_1\). Evaluation at a point \(y\in p\)
is generic for this algebra over \(\mathrm{HOD}_S\), since a
maximal antichain covers \(p\), its missed part being definable.
Digit tests recover \(y\), so this ccc extension contains \(L[y]=M\),
contrary to the collapse.

For a continuous chain of the kind built in Section 4 of
[the indiscernibles note](indiscernibles-dec14.md), a selector
already suffices for the enumeration. Use the canonical
\(L[s_\alpha(C)]\)-wellorder of \(C\) and one of its enumerations
there. For example a uniformly definable family of functions
\(f_y:\nu\to\mathrm{Ord}\) that are pairwise eventually different
would give selectors. For a countable class use the least coordinate
at which all the values are distinct and take the point with least
value. The existence of such a family is an additional hypothesis.

## 2. Finite lifts and two independent obstructions

The lifting argument in [the torsor note](torsors-dec14.md) also
works on this chain. Suppose \(p:Y^2\to G\) is a definable cocycle
with \(G\) a finite group, and \(\pi:K\to G\) is a surjective map
of finite groups. Fix a set-theoretic section of \(\pi\) sending the
identity to the identity. At a successor step an old lift
\(b_\alpha\) on \(E_\alpha\) is already available. For an
\(E_{\alpha+1}\)-class \(D\), let \(t=s_{\alpha+1}(D)\) and,
for \(x\in D\), let \(s=s_\alpha([x]_{E_\alpha})\). Use
\[
        B(x)=b_\alpha(x,s)\,\mathrm{section}(p(s,t)).
\]
Then \(B(y)B(x)^{-1}\) lifts \(p(y,x)\), and on a single old
class it equals \(b_\alpha(y,x)\). Take unions at limits.

A second application of the avoidance lemma can give two
independent binary obstructions on one smooth chain. Let \(p_0\)
be a binary obstruction and fix an arbitrary primitive \(t\) of
\(p_0\). Suppose the real lists in Section 1 can also be taken
uniformly to cover all reals definable from \(S,x,t\). One
sufficient case is the internal \(L[x]\) calculation above.
Apply the avoidance lemma with those lists. If every coordinate
of the new cocycle had a primitive definable from \(S,t\), the
least such definitions would give a primitive \(u\) of the real
cocycle with this parameter. To run the last paragraph of the
proof one needs uncountability for sets definable from \(S,t\)
as well. This follows because \(t\) has only two possible values
as a primitive of \(p_0\). If a nonempty countable set were
defined from one value, take the union over all values that
define a countable set by that very definition. This is a
nonempty definable countable set, impossible. Thus there is a
coordinate \(p_1\) with no primitive definable even from \(S,t\).
Choose the least such coordinate, an invariant choice since
the two possible \(t\)'s are interdefinable. If \(p_1+p_0\)
had a definable primitive, adding \(t\) would give one for
\(p_1\). This proves independence.

## 3. The externality issue

In an ambient \(L(R)\) containing \(M=L[x]\), it is important
to distinguish an internal computation from an ambient one.
Even when \(c\in M\), each individual binary primitive belongs
to \(M\) but the sequence of all least ambient definitions may
be outside \(M\). The lemma shows only that any definable
real-valued primitive escapes the prescribed real lists.
In particular a sufficient replacement for internal CH is
\(\mathrm{OD}_{S,x}\cap R\subseteq L[x]\) for each \(x\in Y\),
or more generally uniformly definable lists of length \(\nu\)
covering these reals. In a tower application there is a further
uniformity issue if arbitrary varying real parameters are allowed
in place of the one fixed \(S\).

There is a quantitative consequence if every binary cocycle has
a definable primitive even externally. Suppose \(Y\) is as above,
all \(L[x]\) for \(x\in Y\) are the same model and have the true \(\omega_1\),
and \(\nu=\omega_1^L\). Write \(\lambda=\omega_2^{\mathrm{HOD}_{S,x}}\),
the same for every \(x\in Y\) since they are interdefinable from
ordinals. By recursion on \(\xi<\lambda\) one
obtains uniformly definable functions \(u_\xi:Y\to R\) with
\[
            u_\xi(x)\notin L[x,\langle u_\eta(x):\eta<\xi\rangle].
\]
Indeed for each \(x\) the previous list can be coded by one
subset of \(\nu\), coding also the relation induced by the canonical
\(\mathrm{HOD}_{S,x}\)-surjection of \(\nu\) onto \(\xi\) when
\(\xi>0\). The model constructible from this code and \(x\)
satisfies CH. For a subset \(A\) of
\(\omega_1\), every real in \(L[A]\) occurs in a countable
level of the hierarchy formed using \(A\) as a predicate,
by collapsing a countable elementary submodel containing the
real. Its intersection with \(\omega_1\) is an initial segment,
so the collapsed predicate is an initial segment of \(A\).
Use the resulting canonical lists as \(e_x\) and combine the
least definitions of the binary primitives of the new cocycle.
By the avoidance lemma the result is fresh at every \(x\).
Thus \(\mathrm{HOD}_{S,x}\) admits an injection
\(\lambda\to R\), witnessing the failure of CH there.

## 4. A stronger cardinal consequence

In the same setting, assume for simplicity \(\nu=\omega_1^L\) and
that \(Y\) is the set of real generators for the common model
\(L[x]\). Suppose that every definable binary cocycle on \(Y\) has a
definable primitive. Then for each \(x\in Y\),
\[
          \mathrm{HOD}_{S,x}\models 2^{\aleph_0}=2^{\aleph_1}.
\]

**Proof.** Fix in \(L\) a sequence of pairwise almost disjoint
infinite subsets \(J_\alpha\) of \(\omega\), for \(\alpha<\nu\),
and split \(J_\alpha\) into infinite pieces \(J_{\alpha,i}\) for
\(i<\omega\). For each definable \(A\subseteq Y\times\nu\),
construct a real-valued cocycle \(c_A\) as in Section 1 with the
following rule at successors. In an \(E_{\alpha+1}\)-class \(D\),
put a code for \(A\cap(D\times\alpha)\) on \(J_{\alpha,i}\) as
the shift \(a_C\) for its \(i\)-th old class \(C\). Use zero
outside that piece. The enumeration of \(D\) and a constructible
enumeration of the nonzero countable ordinal \(\alpha\) suffice to
give the code. Repeat every bit infinitely often, so distinct local
data have distinct codes modulo finite changes. At zero use the
constant zero code.

Each old cocycle value used at that step is a finite sum of shifts
from strictly earlier stages, by induction using continuity at
limits. Consequently its restriction to \(J_\alpha\) has finite
support. For distinct old classes \(C,C'\), \(x\in C\) and \(y\in C'\),
the restriction of \(c_A(y,x)\) to \(J_{\alpha,i}\), where \(C\) has
index \(i\), therefore determines \(A\cap(D\times\alpha)\).

For each \(A\) take the least definitions of the coordinate
primitives and assemble them as \(u_A:Y\to R\). We claim that
for each fixed \(x\in Y\) the map \(A\mapsto u_A(x)\) is injective.
If the definable set
\[
                       p=\{y:u_A(y)=u_B(y)\}
\]
is nonempty, it is uncountable. If \(A\ne B\), fix a witness
\((w,\xi)\in A\triangle B\) and \(y\in p\). Take \(\gamma>\xi\)
with \(wE_\gamma y\), and \(z\in p\) outside \([y]_{E_\gamma}\).
At the first stage \(\alpha+1\) joining \(y,z\), the merged class
contains \(w\) and \(\alpha\ge\gamma\). The coding shows
\(c_A(z,y)\ne c_B(z,y)\), contradicting the two equalities on \(p\).

Finally every subset of \(\nu\) in \(\mathrm{HOD}_{S,x}\) occurs
as the section \(A_x\) of some definable \(A\subseteq Y\times\nu\).
Indeed replace the real parameter \(x\) in a definition by a
variable \(y\). Use the least such definition for each subset and
map that subset to \(u_A(x)\). This is an injection in
\(\mathrm{HOD}_{S,x}\), as required. \(\square\)

The same conclusion holds if the space of definable binary
cocycles modulo definable primitives has finite dimension. Adjoin
one primitive for each of finitely many representatives to the
permitted parameters and use the corresponding finite tuple as
a parameter for the selection of primitives. For precision, run
the coding construction only on the original definable sets
\(A\); the cocycles \(c_A\) use no new parameters. The equality
test for \(u_A,u_B\) now uses the extra tuple, so its nonempty
loci are still uncountable by the finite-union argument of
Section 2. At a fixed \(x\) every adjoined primitive is definable
from \(x\) and an integer by the original cocycle equation.
Thus the resulting injection still belongs to
\(\mathrm{HOD}_{S,x}\).

In particular, strict inequality between the two power-set sizes
in that model yields arbitrarily many independent binary
obstructions. This conclusion is conditional on the smooth
chain hypotheses, and equality of the two power-set sizes is
compatible with ZFC.

## 5. A tower where both extra assumptions follow

Here is one specific family of tower hypotheses that suffices. Work
in \(V=L(R)\). Assume \(\nu=\omega_1^L=\omega_1^V\) is regular, and
there is an increasing uniformly ordinal-definable sequence of layers
\(M_j=L[x_j]\) such that their reals cover \(R\). Require only
the sequence of models, not a sequence of chosen generators. Put
\(R_j=R\cap M_j\). Suppose the following conditions hold.

* The cardinals \(\lambda_j=\omega_2^{M_j}\) strictly increase with
  limit \(\kappa\).
* \(M_{j-1}\subset M_j\) has the \(\omega_1\)-approximation property.
* Every real in \(R_j\setminus R_{j-1}\) generates \(M_j\) over \(L\).
* For every real \(x\), all \(\mathrm{OD}_x\) subsets of \(\kappa\)
  lie in some single \(M_k\), which may depend on \(x\).

The last assumption holds, for example, if every subset of \(\kappa\)
belongs to some \(M_k\). Otherwise choose by least definitions an
\(\mathrm{OD}_x\) subset outside each successive layer and code
the sequence in one subset of \(\kappa\).

**Claim 1.** For arbitrarily high \(j\), every generator \(y\)
of \(M_j\) satisfies \(R\cap\mathrm{HOD}_y=R_j\).

Start with a generator \(x\) in an arbitrarily high layer. By
boundedness there is a least \(j\) with all the \(\mathrm{OD}_x\)
reals in \(M_j\). Take \(j>0\). Some such real belongs to
\(R_j\setminus R_{j-1}\) and hence generates \(M_j\). All reals
of \(M_j\) are therefore \(\mathrm{OD}_x\). Every generator \(y\)
of \(M_j\) is interdefinable with \(x\) from ordinals, as desired.

**Claim 2.** In every layer \(M=M_j\) with \(j>0\), any nonempty
countable set \(C\) of generators of \(M\) has an enumeration in
\(M\) definable in \(M\) from \(C\) and ordinals. This is uniform
as a function of \(C\).

Compute \(D=\mathrm{HOD}_C^M\), allowing \(C\) as one predicate
without using its elements as parameters. The Vopěnka argument of
Section 1 shows \(M=D[G]\) for ccc forcing over \(D\). More
explicitly, use the algebra of \(\mathrm{OD}_C^M\) subsets of
\(C\) on ordinal codes and evaluate at one \(y\in C\). The
extension contains \(y\) and hence contains \(M=L[y]\).
Consequently \(D\) already has a wellorder of \(\nu\) of order
type \(\lambda_{j-1}\), since \(M\) has one and ccc forcing preserves
cardinals. Fix one such wellorder in \(D\) and code it by
\(S\subseteq\nu\) using a constructible pairing. Then \(S\) is
not in \(M_{j-1}\). By approximation, \(S\cap\delta\notin M_{j-1}\)
for some \(\delta<\nu\), since every countable subset of \(\nu\)
in \(M_{j-1}\) is bounded. A constructible enumeration of \(\delta\)
now yields a real in \(D\setminus M_{j-1}\). By hypothesis it
generates all of \(M\), so \(D=M\). In particular \(C\) has the
asserted enumeration by least definitions.

For clarity, it is cardinal preservation that yields the wellorder
in \(D\). If the cardinality of \(\lambda_{j-1}\) in \(D\) were
strictly above \(\nu\), it would remain so in \(M\).

Take \(Y\) to be the set of generators of \(M_j\). Inside \(M_j\)
the continuous chain in Section 4 of
[the indiscernibles note](indiscernibles-dec14.md) now has the
required selectors and enumerations by Claim 2. These computations
are uniform in \(j\) in the ambient universe, since \(M_j\) is
given.

**Claim 3.** For each \(m\), one can find the two independent
binary obstructions uniformly ordinal-definably on such a \(Y\),
allowing finitely many reals from \(R_m\) in the definition of
a primitive.

Fix for the proof one generator \(w\) of \(M_m\). This suffices
both to define a wellorder of \(R_m\) and to define every individual
real of \(R_m\) from ordinals. For any \(x\in R_m\) we have
\(\omega_2^{\mathrm{HOD}_x}<\kappa\). Indeed all its subsets
of \(\nu\), in particular all codes for wellorders of \(\nu\)
in \(\mathrm{HOD}_x\), occur in some one \(M_k\). Thus
\(\omega_2^{\mathrm{HOD}_x}\le\omega_2^{M_k}<\kappa\).
Take a sufficiently high \(j\) as in Claim 1 with
\(\omega_2^{\mathrm{HOD}_w}<\lambda_j\). Then every nonempty
\(\mathrm{OD}_w\) subset of \(Y\) is uncountable by the ccc
argument, applied in the ambient universe to that subset.
An evaluation extension of \(\mathrm{HOD}_w\) containing one
\(y\in Y\) would contain \(M_j=L[y]\) and collapse
\(\omega_2^{\mathrm{HOD}_w}\).

The real cocycle in Section 1 can be built from \(j\) alone,
using the canonical \(L[y]\)-lists and the internal selectors.
If its coordinates all had primitives definable over \(R_m\),
combine their least definitions over \(w\). Their combined value
at \(y\) would be \(\mathrm{OD}_{w,y}\), hence \(\mathrm{OD}_y\)
since \(w\in L[y]\). Claim 1 contradicts the avoidance lemma.
For the first bad coordinate, allowing a primitive \(t\) as
a further parameter does not change this conclusion, by Section 2.
Indeed \(t\) is definable from \(y\) and one bit. This yields a
second independent coordinate.

The parameter \(w\) served only in the proof. One may choose
the least successful \(j\) and coordinate indices by testing
definability over finitely many real parameters from \(R_m\)
directly. The finite-group lift in Section 2 and the symmetric
construction in [the torsor note](torsors-dec14.md), with
\(Y\subseteq R\) in place of a single \(E_0\)-class, give a
same-real symmetric extension satisfying \(U_3\).

These hypotheses are restrictive. In particular a real that codes
a small part of the next layer need not generate the entire layer.
The argument gives no general reduction to the minimal-degree case.

