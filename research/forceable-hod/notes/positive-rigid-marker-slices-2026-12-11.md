# Rigid subalgebras of generalized Cohen forcing and recovery at a countable limit

11 December 2026. A proposed negative construction with dense registrations of the type in the [marker obstruction](positive-marker-window-obstruction-2026-12-11.md) has to survive the following additional test. The rigidity argument works in particular at successors of singular cardinals of countable cofinality under the stated arithmetic. The last section gives the scope of the positive conclusion.

## 1. A rigid forcing of small density

Let \(\kappa=\theta^+\) with \(\theta\) infinite and \(2^\theta=\kappa\). Fix an uncountable regular \(\rho<\kappa\). Fix codes in \(\kappa\) for all sequences of ordinals below \(\kappa\) of length below \(\kappa\), using \(\kappa^{<\kappa}=\kappa\). Call \(\alpha<\kappa\) suitable if it has cofinality \(\rho\) and has an increasing continuous cofinal sequence \(\ell^\alpha\) of length \(\rho\) each of whose proper initial segments has code below \(\alpha\).

The suitable ordinals form a stationary set. Given a club, choose such a continuous sequence from it in \(\rho\) steps, at each successor going beyond the code of the sequence constructed so far. Its supremum works. Assume diamond on this stationary set. In particular, if \(\theta\) is uncountable and \(\rho\ne\operatorname{cf}(\theta)\), this follows from the arithmetic above by [Shelah's diamond theorem as stated by Rinot](https://www.math.uni-bonn.de/ag/logik/youngBonn08/Diamonds.pdf#page=1). At a singular \(\theta\) of countable cofinality take \(\rho=\omega_1\).

**Theorem.** There is a binary tree \(T\subseteq{}^{<\kappa}2\), ordered by end extension, with rigid Boolean completion and density at most \(\kappa\), which is a projection of a forcing equivalent to \(\operatorname{Add}(\kappa,1)\).

### Construction and diagonalization

Include the empty string, both immediate successors of each node, and at a nonzero limit height \(\alpha\) of cofinality different from \(\rho\) include every branch through the previous levels. When \(\operatorname{cf}\alpha=\rho\), include every such branch whose one-set is nonstationary in \(\alpha\), and at most one exceptional branch. The rule for the exceptional branch follows below. It is always possible to extend a node to any greater height by appending zeros. The forcing is separative since both immediate successors are present.

Write \(B=\mathrm{RO}(T)\). We will rule out any isomorphism \(j:B\restriction a\longrightarrow B\restriction d\) for disjoint positive \(a,d\). It suffices to diagonalize against the following data on pairs of nodes in disjoint initial cylinders \(u,v\), where \(u\le a\) and \(v\le j(u)\):

\[
 R(s,t)\ \Longleftrightarrow\ j(s)\le t,\qquad
 S(s,t)\ \Longleftrightarrow\ t\le j(s)
 \qquad(s\le u,\ t\le v).
\]

Here a node also denotes its positive Boolean value. Encode \(u,v,R,S\) as one subset of \(\kappa\) via the fixed node codes and a pairing of ordinals. Diamond can guess the restrictions to nodes coded below \(\alpha\), at suitable \(\alpha\) closed under the pairing and its inverses and under taking the length from a node code. Only these closure points are used.

At a suitable \(\alpha\) try the following recursion of length \(\rho\) on the guess. All choices use least codes, and require nodes of the tree already constructed, with codes below \(\alpha\). At each step \(\xi\) the two new nodes must have heights greater than \(\ell^\alpha(\xi)\) and the earlier heights on their side, and must extend the earlier nodes there.

* At zero choose \(t_0\) extending \(v\), then \(s_0\) extending \(u\) with \(R(s_0,t_0)\).
* At a successor \(\xi\) choose \(t_\xi\) with \(S(s_{\xi-1},t_\xi)\), then \(s_\xi\) with \(R(s_\xi,t_\xi)\).
* At a nonzero limit \(\xi\), take the union of the earlier \(t\)'s, append a one, and pad by zeros to the required height if needed. Use this as \(t_\xi\). Then choose \(s_\xi\) with \(R(s_\xi,t_\xi)\).

If the recursion fails, use no exception. Otherwise introduce \(\bigcup_{\xi<\rho}s_\xi\) as the sole permitted exceptional branch at \(\alpha\). The target union \(\bigcup_{\xi<\rho}t_\xi\) has ones on a club in \(\alpha\), at the suprema of the preceding target heights indexed by nonzero limit \(\xi<\rho\). It is distinct from the source union by the disjoint initial cylinders. It is therefore omitted. Ignore any malformed guesses.

### Verification of the guesses

Suppose there is such an isomorphism of the final completion. Choose \(u\le a\) and \(v\le j(u)\) as above. These are incompatible nodes because \(a\wedge d=0\). With the true relations and without the bound on the codes, the recursion always succeeds on any increasing ladder of length \(\rho\) or shorter. At a successor the target can be chosen below \(j(s_{\xi-1})\), which is below \(t_{\xi-1}\). At a limit \(\xi<\rho\) the earlier target union has cofinality of its length strictly below \(\rho\), so is admitted. It and the prescribed extension are below \(j(s_\eta)\) for all \(\eta<\xi\), since \(t_{\eta+1}\le j(s_\eta)\). Thus one may choose a source node below the inverse image of \(t_\xi\) extending all previous source nodes. All required increases of height are possible.

For each code of an initial segment of a ladder of successor length below \(\rho\), record the codes of the final two nodes of this unrestricted recursion, with arbitrary defaults on invalid inputs. These are two functions from \(\kappa\) to \(\kappa\). Choose a correct diamond guess on the club of their closure points, intersected with the earlier coding clubs and a tail containing the codes of \(u,v\). Every proper initial segment of the selected ladder has code below \(\alpha\). The unrestricted recursion therefore stays within the required codes, step by step. Least choices and the correct guess give exactly the same recursion at the construction stage. No closure of a size-\(\theta\) hull under countable sequences is assumed.

The admitted source union is a positive condition. Its image is below every \(t_\xi\). But no positive Boolean value can lie below all of them: a node refining such a value must extend their union of length \(\alpha\), which was omitted. This contradiction rules out the isomorphism. A nonidentity automorphism would restrict to an isomorphism between disjoint nonzero cones by taking a suitable Boolean difference, so \(B\) is rigid. The same proof gives rigidity of every cone.

### Projection

Use the order of nonempty sequences \(\langle t_\xi:\xi\le\gamma\rangle\) of nodes of \(T\), \(\gamma<\kappa\), strictly increasing in extension, with the following extra requirement. At a nonzero limit \(\lambda\le\gamma\), the node \(t_\lambda\) must extend the union of the preceding nodes followed by a zero. Order these sequences by end extension. Their last nodes give a projection onto \(T\) since one can append any proper extending node at a successor.

This history forcing is \(<\kappa\)-closed. At a chain limit, if the length of the union of the nodes has cofinality \(\rho\), the zeros at all intermediate limit steps form a club in that height. The union is admitted, and one appends the required zero to finish a condition. At other cofinalities admission is automatic. The order is atomless and has size \(\kappa\), so is forcing equivalent to \(\operatorname{Add}(\kappa,1)\) by the dense tree argument of [§3 of the marker note](positive-marker-window-obstruction-2026-12-11.md). Here one can identify the full \(\kappa\)-branching tree with generalized Cohen forcing via concatenating words \(0^\alpha\,{}^\frown 1\), \(\alpha<\kappa\), whose concatenations are dense in the binary tree. This proves the projection claim.

## 2. Three individually generic paths carrying a full marker sequence

Let \(M\) be a model with the indicated arithmetic, and let \(T\in M\) be a tree as above. Suppose \(Q\) and a name \(z\) satisfy [§1 of the marker obstruction](positive-marker-window-obstruction-2026-12-11.md). Assume \(z\) has length \(\kappa\). In the extension there are three paths \(b^0,b^1,b^2\), each \(T\)-generic over \(M\), whose joint prefix data recover \(z\). No joint genericity of the three is asserted.

As there, list the \(\theta\)-tuples \(d_\alpha\), \(\alpha<\kappa\), now with entries consisting of a side \(r<3\) and a nonempty binary string of length below \(\kappa\). Use surjections \(a_t:\theta\to t\) for nonzero \(t<\kappa\), and set \(a_0\) constantly zero. For every \(\xi<\theta\) build three candidate outputs, always of the same length.

At input \(t\) read the instruction \(d_{a_t(\xi)}(\xi)=(r,w)\). Extend the designated output by \(w\) if this is a node of \(T\), using zeros of the same length otherwise. Extend the other two by zeros of that length. Append \(1\,{}^\frown 0^t\,{}^\frown 1\) to all three outputs. At each nonzero limit of input stages below \(\kappa\) take the unions and append a zero to all. The same club-of-zeros argument as in §1 validates these unions. Any single added one followed by zeros gives a legal extension, so the instructions are always valid.

If no triple consists of three generics, choose one failing side and a missed old dense open set for each \(\xi\). This list can be fixed below a condition by \(<\kappa\)-distributivity. Strengthen to a condition deciding an input prefix with unbounded next choices. All three current nodes for each \(\xi\) are fixed. For each \(\xi\) prescribe an extension putting the failing side into its specified dense open set. Choose \(\alpha\) listing these instructions and force the next input \(t>\alpha\). At some \(\xi\) the actual instruction is the desired one, a contradiction.

At every input the possible arbitrary instructions affect at most one side. The pointwise majority of the successful three outputs therefore consists solely of zeros and the displayed marker pairs of ones, in order. The pairs are read as consecutive pairs in the increasing enumeration of the positions of ones, with the same parsing at limits of input stages. The order type of the zero interval between the two ones of each pair is exactly its input \(t\). Thus the decoder uses no enumeration or surjections from \(M\). For every \(\lambda<\kappa\), a bounded initial segment of the three paths suffices to recover \(z\restriction\lambda\).

**Strengthening.** Any two distinct sides recover the same marker stream by taking their pointwise Boolean AND. At most one side can have a one off the marker stream. In fact take \(\kappa\) many sides instead of three. One failed side per \(\xi<\theta\) still forms an old list because of its length, and all the lists of instructions still fit in the enumeration since \(\kappa^\theta=\kappa\). Thus one obtains \(\kappa\) individually generic paths, with any two recovering \(z\) jointly. If \(M[z]\) has density greater than \(\kappa\) over \(M\), these paths must be distinct, since any single path gives an extension of density at most \(\kappa\).

## 3. A countable sequence of retained rigid generics

The following tower hypotheses are conditional. Let

\[
 K\subseteq E\subseteq\cdots\subseteq X_{i+1}\subseteq X_i
 \subseteq V\qquad(i<\omega)
\]

be transitive ZFC universes with the same ordinals, with \(E\) a ground of \(V\). Assume that \(K\) is contained in \(\mathrm{HOD}^{W}\) for every ground \(W\) of \(V\) between \(E\) and \(V\). This holds for \(K=L\), and holds for a \(K\) contained in the mantle when every ground's HOD is a ground. Suppose the cardinals \(\kappa_i\) increase strictly and are regular in \(K\) and \(X_i\). Assume that \(X_{i+1}\) agrees with \(K\) on the subsets of \(\kappa_i\), and that \(X_0\) has no new countable ordinal sequences over \(K\).

Take a sequence in \(K\) of trees \(T_i\) as in §1 at the respective \(\kappa_i\)'s. Suppose \(b_i\in X_i\) is \(T_i\)-generic over \(X_{i+1}\), and that the sequence \(\bar b\) of these paths is in \(X_0\). More generally one may take a subsequence on any infinite old set of indices. Write \(W=E[\bar b]\) for the intermediate model generated by it over \(E\), and \(W_i=E[\langle b_j:j\ge i\rangle]\). These are intermediate set-forcing grounds. In this notation adjoining a set of ordinals means the usual intermediate model generated by the set over the given ground. It lies in every intermediate ZFC model containing the set and ground, by the well-founded Boolean expressions in membership values for the adjoined set.

For each \(i\), the tail of \(\bar b\) from \(i\) belongs to \(X_i\). Indeed its entries lie individually there, and their indices in one \(X_i\)-well-order of a sufficiently large set form an ordinal sequence in \(X_0\) which must be in \(K\). Thus \(W_i\subseteq X_i\), and

\[
 W_i=W_{i+1}[b_i].
\]

The second equality uses genericity over \(X_{i+1}\), hence also over \(W_{i+1}\). At index \(i\) every \(T_i\)-generic path over \(K\) in \(W\) belongs to \(K[b_i]\). To see this, first note that \(W/W_i\) is a finite iteration of size less than \(\kappa_i\), using the earlier rigid orders. These are fixed old orders, and the product of their sizes is less than \(\kappa_i\). Such forcing adds no fresh binary sequence of length \(\kappa_i\) over \(W_i\): if every earlier segment is old, some single condition in the actual generic decides unboundedly many of them by regularity and the size bound, hence decides the whole sequence. All bounded segments of a \(T_i\)-generic path over \(K\) are in \(K\) by the basic node presentation. This puts the path in \(W_i\).

Finally every subset of \(\kappa_i\) in \(W_i\) has a nice name for \(T_i\) coded by a subset of \(\kappa_i\) in \(W_{i+1}\), using an old enumeration of \(T_i\). Hence the name code is in \(K\) by the agreement of \(X_{i+1}\) with \(K\), as required.

**Ordinal definition in \(W\).** In \(W\), the actual \(b_i\) is the unique \(T_i\)-generic path \(b\) over \(K\) for which every \(T_i\)-generic path over \(K\) in \(W\) belongs to \(K[b]\). Existence follows from the preceding argument. For uniqueness, a second path with this property would give the same extension of \(K\). Two distinct generics giving the same extension yield an isomorphism in \(K\) of disjoint nonzero Boolean cones, by the [common forcing extension theorem](https://jdh.hamkins.org/common-forcing-extension-via-different-forcing-notions/) and shrinking to a distinguishing bit. This contradicts §1.

The definition only needs a set of parameters from \(K\): the trees, their old dense subsets, and the lists of old nice names for paths at the respective coordinates. These parameters can be supplied as one sequence in \(K\). In particular there is no requirement that the class \(K\) be definable in \(W\). The parameter sequence is hereditarily OD in \(W\) by the hypothesis on \(K\). Thus \(\bar b\) is OD in \(W\).

If \(E\) is generated over \(K\) by data that all lie in the model generated by \(\bar b\) over \(K\), this yields \(W=\mathrm{HOD}^W\). In fact \(\mathrm{HOD}^W\) contains \(K\) and \(\bar b\), so contains the stated data and \(E\), and then \(W\). One sufficient version of this last step is that \(E=K[y]\) for an ordinal set \(y\) reconstructible in any transitive ZFC inner model containing \(K,\bar b\).

## 4. Which information is recovered?

Suppose that for each \(i\) the set extension \(X_i/X_{i+1}\) has an input \(z_i\) as in §2. For example, \(z_i\) could enumerate the hits of prepared exceptional nodes cofinal along a path \(x_i\), in which case the union of the nodes recovers \(x_i\). Take successful triples \(b_i^0,b_i^1,b_i^2\) as in §2, with the triples given as a sequence in \(X_0\). For an infinite old set \(J\subseteq\omega\) and \(r<3\), write

\[
 T_r^J(f)=
 \big[\langle b_i^r\restriction f(i):i\in J\rangle\big]_{\rm Fin},
 \qquad f\in\prod_{i\in J}\kappa_i .
\]

Here the bracket denotes the class of old vectors modulo finitely many errors. Every entry and vector is old by the initial-segment and sequence agreements. The domain and the array of possible values are sets in \(K\). Assume \(E=\bigcap_i X_i\). Then \(T_r^J\in E\) since it is computed from any tail of its generating path sequence. The same statements apply to mixed traces \(T_a^J\) using \(b_i^{a(i)}\), \(a:J\to 3\).

The three traces \(T_r^J\) together recover the trace of \(z_i\restriction f(i)\) for every length vector \(f\). To obtain the proposed segments use longer common input lengths \(g(i)<\kappa_i\) at each of the three branches and run the majority decoder. There exists a vector \(g\) for which the decoder reaches the requested lengths everywhere, and such a vector belongs to \(K\) by the countable sequence agreement. Search through old vectors and accept one for which decoding succeeds outside finitely many coordinates. This test does not depend on the choice of representatives, and any accepted answer is correct modulo finite error. The same proof works for further decoding \(x_i\) by union of the indicated exceptional nodes if the marker lists are in \(K\), or otherwise available in the model performing the decoding.

For instance suppose \(E=K[x_*]\) is obtained by a prescribed boundary trace as in [§6 of the countable assembly](trace-assembly-countable-2026-12-11.md). Assume that successive choices on either branch are read by eventual membership of the \(x_i\)'s in old closed trees, with disjoint choices and the required decoding tables in \(K\). The trace of the \(x_i\)'s then recovers \(x_*\), also when restricted to any infinite \(J\). For a vector of trees, eventual membership of the paths is equivalent to passing the corresponding prefix test for every old vector of lengths. If infinitely many paths fail, the first failing heights at these coordinates, padded by zeros elsewhere, form an old vector witnessing failure. Successor choices are therefore read correctly by the tests, and union is used at limits. In this argument all earlier initial segments of \(x_*\) queried in the recursion must be old, as in that assembly.

**Consequences.**

* If \(E\ne K\) is minimal over \(K\), one of the three traces for \(J=\omega\) generates \(E\) over \(K\). More generally the same holds whenever all the proper intermediate models generated by a single trace are contained in one common proper ZFC intermediate model. Use the corresponding single branch sequence in §3 to get a self-HOD ground.
* A mixed sequence suffices if there are pairwise disjoint infinite \(J_r\) such that \(T_r^{J_r}\), \(r<3\), together recover \(E\) over \(K\). Retain side \(r\) on \(J_r\) and apply §3. For example it suffices that on some infinite \(J\) all three models generated separately by the traces are invariant under passing to any infinite subset of \(J\). Partition \(J\) into three infinite subsets.
* By the strengthening in §2, it suffices to use two sides throughout, with Boolean AND as the decoder. For the \(\kappa_i\)-many sides version any two selection functions differing on an infinite set of indices give traces jointly recovering \(E\), by restricting to that set. There are \(\theta_*^+\) pairwise eventually different selections if \(\theta_*=\sup_i\kappa_i\) and \(2^{\theta_*}=\theta_*^+\). Indeed recursively at each stage enumerate the earlier selections in length at most \(\theta_*\), and at coordinate \(i>0\) avoid the values there of the first \(\kappa_{i-1}\) earlier selections. All choices of these index sequences can be made in \(K\).

The three different paths at one coordinate need not be mutually generic. Their joint use at that coordinate would invalidate the maximality argument in §3. At a nonminimal endpoint there is no deduction here that the needed disjoint sets of indices exist. A collection of extensions by forcings of small density need not have a joint extension of small density simply because they all occur in one larger model.
