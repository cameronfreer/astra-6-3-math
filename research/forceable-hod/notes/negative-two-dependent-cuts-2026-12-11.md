# Two dependent forcing steps with no self-HOD intermediate above the base

Working proof, 11 December 2026. This is a set forcing result. The bottom model \(L\) remains a self-HOD ground. The end of the note specifies what is still missing for the original problem.

## 1. The local result

There is a ccc set forcing extension \(V=L[r]\), \(r\) a real, with an intermediate \(M=L[H]\), \(H\subseteq\omega_1\), such that

\[
 L\subsetneq M\subsetneq V,\qquad
 \mathrm{HOD}^V=M,\qquad \mathrm{HOD}^M=L .
\]

Every transitive inner model \(W\) of ZFC with all the ordinals and \(L\subsetneq W\subseteq V\) fails self-HOD. In fact

* every such \(W\subseteq M\) has \(\mathrm{HOD}^W=L\), and
* if \(W\not\subseteq M\), then \(W=V\).

The second assertion follows from a stronger property,

\[
        X\subseteq\mathrm{Ord},\quad X\in V\setminus M
        \quad\Longrightarrow\quad L[X]=V.                 \tag{1}
\]

For (1) alone, one can take any \(M=L[H]\), \(H\subseteq\omega_1\), with the same countable sequences of ordinals as \(L\). There is a ccc forcing in \(M\) producing \(V=L[r]\) with (1) and \(\mathrm{HOD}^V\subseteq M\). The stronger equality uses a countable level tree in the construction below.

The ingredients are a Souslin algebra with control of all its atomless complete subalgebras and a perfect tree forcing built along the generic branch. The second forcing is designed to code the first branch by the existence of a real meeting specified families of perfect sets. Its local symmetries prevent the real itself from being OD.

## 2. The first forcing and the guesses

In \(L\) take a normal Souslin tree \(T\) of height \(\omega_1\) whose complete algebra \(A\) is small and chain homogeneous. Use the tree from [Scharfenberger-Fabian, Theorem 5.2 and Sections 7.6 and 8.1](https://arxiv.org/pdf/1005.4948). His construction applies under diamond-plus in \(L\), every atomless complete subalgebra is isomorphic to \(A\), and \(A\) is homogeneous. Fix the tree and all later choices canonically using the well-order of \(L\).

Let \(b\) be a generic branch. Code it by \(H=\{e(t):t\in b\}\), choosing in \(L\) an injection \(e:T\to\omega_1\) with \(e(t)\ge\operatorname{ht}(t)\). Thus \(H\cap\alpha\) is known from the predecessors of the node at height \(\alpha\). Put \(M=L[H]\). This extension is ccc and has no new countable ordinal sequences. Indeed, countably many antichains deciding such a sequence are bounded in height and a node above the bound decides it. The first forcing is needed for the bottom interval and the synchronized construction of Section 7.

Here is the diamond sequence used in \(M\). The argument works whenever \(M=L[H]\) as in the more general assertion of Section 1. At countable limit \(\alpha\) use the least pair \(X,C\subseteq\alpha\) in the canonical order of \(L[H\cap\alpha]\) such that \(C\) is club in \(\alpha\) and

\[
             X\cap\beta\ne D_\beta\qquad(\beta\in C).
\]

Set \(D_\alpha=X\), with the empty set as default and at the other stages. This recipe uses only the history through \(H\cap\alpha\). Its earlier guesses are uniformly recoverable in \(L[H\cap\alpha]\), since the earlier initial segments of \(H\) are available there.

For verification, if there is a counterexample at \(\omega_1\), choose the least pair in \(L[H]\) for this fixed sequence. Take a sufficiently large limit level \(L_\Theta[H]\) containing the parameters and computing the choice correctly. Collapse a countable elementary substructure containing the sequence, \(H,\omega_1\), and the pair. If \(\alpha\) is the intersection of that substructure with \(\omega_1\), its collapse has the form \(L_\delta[H\cap\alpha]\) by condensation for a predicate. Indeed the hierarchy and its canonical well-order are computed at each ordinal of the collapse by recursion using the collapsed predicate. The collapsed pair is \((X\cap\alpha,C\cap\alpha)\) and the collapsed sequence is \(\langle D_\beta:\beta<\alpha\rangle\). Clubness in \(\alpha\) and avoidance for this fixed sequence are absolute, and the canonical order on the collapsed level is an initial segment of the canonical order of \(L[H\cap\alpha]\). Thus this is precisely the least pair used at \(\alpha\). But \(\alpha\) is a limit point of \(C\), a contradiction. The initial-segment argument uses the relative constructible order with the indicated predicate at both levels.

## 3. The countable construction at a stage

Use perfect subsets of \(2^\omega\) coded by their trees, ordered by inclusion, and always include all nonempty relatively clopen subsets of each condition. The sets are interpreted by their codes in extensions. Disjointness, containment and the finite clopen partitions used below are absolute. Begin with the whole space and its nonempty clopen subsets.

We first describe one stage along one path. Let \(P\) be the countable union of the earlier conditions along it, including the starting conditions. Two members of \(P\) are compatible exactly when they intersect. Every earlier stage has a countable family of marked perfect sets predense in \(P\). We have countably many previously chosen partial homeomorphisms between marked sets, including their inverses. Each carries every condition contained in its domain to a condition, in both directions. Write \(\Gamma\) for all finite compositions, including the identity. Domains are closed, and any condition contained in the domain of a composition maps to a condition by successive application.

The stage may specify countably many additional predense families in \(P\). Also, it may specify an old condition \(P_0\) and countably many pairs \((D_{\xi,0},D_{\xi,1})\) of subsets of \(P\), regarded as possible decisions of bits. Request this extra task only if

1. the union in each pair is predense in \(P\), and
2. below every \(K\in P\) with \(K\subseteq P_0\), some \(\xi\) admits extensions giving both labels, meaning that each lies below a member of the corresponding \(D_{\xi,j}\).

The requested action is to separate paths on new perfect sets below \(P_0\) by these decisions. When the pairs come from true forcing decisions the two labels are incompatible.

For every \(K\in P\) build a perfect set \(U_K\subseteq K\), called a seed. Use the following as the new marked family

\[
   \mathcal U=\{g[U_K\cap\operatorname{dom}g]:
                 K\in P,\ g\in\Gamma\}\setminus\{\varnothing\}.
\]

Include its nonempty clopen subsets as conditions. The simultaneous choices have these properties.

* For all \(g,K\), \(U_K\cap\operatorname{dom}g\) is clopen in \(U_K\). Each new marked set meets each old condition in a clopen subset of the new set. No old condition is contained in any new marked set.
* Two new marked sets meet in a subset clopen in both. Every new marked set has a finite clopen partition refining each specified predense family and each earlier marked family, one partition for each family.
* When requested, on every seed \(U_K\) with \(K\subseteq P_0\), any two distinct paths lie in clopen pieces below opposite labels of one of the decision pairs. The countable record of the pieces, indices and labels is retained. This last requirement is only imposed on seeds, not on all their images.

### Verification by fusion

Approximate each seed by a finite binary splitting system of old conditions, keeping disjoint successors inside the parent, with diameters tending to zero. Activate the countably many seeds in succession. At any finite stage one can shrink each of the finitely many current leaves by any old extension. Splitting is always possible by clopen restrictions. The limit sets are perfect, as every infinite binary path gives a point by compactness and the diameter condition.

To decide membership in a closed set on a leaf, keep the leaf if it is contained and otherwise shrink to a nonempty clopen subset avoiding the closed set. Apply this to domains and to inverse images under the maps of old conditions. For each old condition choose one point of it and make all the new images avoid this countable list of points. This is possible because the maps are one-to-one. It prevents any old condition from being contained in a new marked set. For a predense family, first decide the domain on each current leaf. Where the map is defined, refine its image to a condition lying below a member of the family, then pull back by the inverse map. This gives the requested finite clopen partition for the image.

To check intersections of images, require that distinct inputs, including inputs from different seeds treated as distinct, have distinct outputs under any specified pair of maps whenever defined. For two separate leaves shrink each until the images lie in disjoint cylinders, using the injectivity on perfect sets. Apply this to all pairs of seeds and maps and repeat at arbitrarily late splitting depths. Thus two different branches of a single seed are separated as well. For the same input in a single seed, the coincidence set of two maps on their common domain is closed. Decide membership by a finite clopen partition as above. The only surviving intersections are images of these clopen coincidence sets, as required.

For a seed starting below \(P_0\), take two different current leaves. Below the first, find two opposite possible decisions at some \(\xi\). Below the second choose a decision at that index by predensity. Refine the first to give the opposite answer. Repeating for every pair of leaves at arbitrarily late depths gives path separation. All decisions already made persist after further shrinking.

Each task involves finitely many current leaves per pass. Dovetail all countably many requirements, repeating those that ask for separation of arbitrary distinct paths. Conditions in the splitting systems need only be old conditions at their finite steps. The limit perfect sets themselves become conditions at the new stage.

### Preservation and symmetry

Every old condition contains a new seed. Every condition at or after this stage can be refined into a member of \(\mathcal U\), by the partition requirement at later stages. This proves predensity at all future stages and at unions. Any additional predense family used at this stage stays predense for the same reason. Intersecting conditions remain compatible, by taking a clopen restriction of the later one at distinct stages and using clopen intersections at the same stage.

For a previous map \(h\), the image of a new condition contained in its domain is a clopen subset of the image given by the composition \(h\circ g\). Here clopenness is taken relative to that restricted image. Add arbitrary homeomorphisms between every two seeds of the present stage and their inverses. They carry conditions in their domains to conditions. No strictly older condition is contained in a seed, and every condition of the same stage contained in a seed is relatively clopen there by the intersection requirement. This proves the invariant for maps at the next stage, and at limits it follows by taking unions.

Consequently in the final order any two conditions have respective refinements with isomorphic cones. Simply choose seeds below the two at a common later stage and use their homeomorphism, which preserves every subsequent condition in either cone. No pair of conditions can therefore force opposite answers to a sentence with only ground model parameters. In particular the HOD of the extension is contained in the ground model.

## 4. Defining the poset and meeting the guesses

In the general case, at a stage \(\alpha\) with history \(H\cap\alpha\), perform the construction for the two possible next bits \(H(\alpha)\) simultaneously. Use disjoint new marked families on the two sides, which is possible by the separate-leaf separation in Section 3 applied across the two systems. The history is constructible since it is a countable ordinal set in \(M\). All choices can be made in \(L\) by its canonical well-order, recursively for every such countable history. In the countable level tree case perform the same construction for all nodes \(t\in T_\alpha\) at once with their own predecessors, using the extra requirements of Section 7. The actual poset \(Q_H\) in \(M\) is the union along the history of \(H\), or along \(b\) in the tree case.

For bookkeeping, conditions along a path have countable indices at each stage. Use pairs of the stage and a natural number, including a separate initial countable list. Fix constructible codings of tuples by ordinals below \(\omega_1\), with a club of limit \(\alpha\)'s closed under coding and decoding. At those stages the earlier conditions are identified by their codes below \(\alpha\). The guess \(D_\alpha\) is interpreted as one of the following tagged tasks, with ill-formed or failed tests discarded.

* A predense set in the earlier order \(P\). Require the new marked sets to refine it by finite clopen partitions.
* An earlier \(P_0\) and an array of pairs of decision sets indexed by \(\xi<\alpha\), passing both tests of Section 3. Perform the separation task on all the specified seeds.

This is a recursion of length \(\omega_1\) in \(L\) on the countable histories under consideration. Each individual stage on one history involves only countably many prior conditions and maps. In the tree case the entire level involves countably many such systems. In the binary case histories that are not siblings need no interaction.

**Chain condition.** If \(D\subseteq Q_H\) is a maximal antichain in \(M\), on a club of \(\alpha\) the portion \(D\cap P\) is predense in the earlier order. For each condition choose a common refinement with a member of \(D\), then take closure points of the stages of these witnesses. At a correct guess on this club, the extra predense task preserves that countable portion as predense in the final order. Therefore \(D\) has no other elements. This proves ccc in \(M\).

**Decision separation.** In \(M\) let \(P_0\) force that a \(Q_H\)-name \(\dot Y\) for a subset of \(\omega_1\) does not belong to the old power set. For each \(\xi<\omega_1\) take the two sets of conditions deciding its membership either way. Below every condition extending \(P_0\), some index admits opposite decisions. Otherwise that condition would decide \(\dot Y\) to equal a fixed old set. On a club of \(\alpha\)'s the restrictions to the earlier poset and indices \(<\alpha\) pass the two tests. Take closure points under witnesses to splitting for each earlier condition below \(P_0\) and to deciding each earlier index below each earlier condition. The array and \(P_0\) are coded by a subset of \(\omega_1\) using the fixed tuples. Correct guesses on this club therefore occur unboundedly often.

In the final forcing the seeds separating \(\dot Y\) are dense below \(P_0\). For any condition below it, use a correct guess after the condition's stage and choose the seed inside it. The countable record for a seed determines the generic real on that seed from \(Y\cap\alpha\). At most one path satisfies the recorded labels since any two paths are separated. The generic path satisfies them, because its clopen pieces are conditions below the corresponding decisions.

## 5. Recovery and absence of mixed intermediates

Let \(G\subseteq Q_H\) be generic. The generic real \(r\) is the unique path through all its conditions, since conditions inside cylinders of arbitrarily small diameter are dense. A condition belongs to \(G\) exactly when its coded closed set contains \(r\). The reverse implication holds because intersecting conditions are compatible and a generic meets the dense set deciding membership of any fixed condition. The real is new, since each single old path can be avoided by a clopen restriction.

For every stage, \(r\) belongs to some marked set of that stage by predensity. In the binary case one recursively reads the next bit from the two disjoint marked families computed from the earlier bits. In the tree case it directly identifies the unique node at each level. In either case \(H\in L[r]\). This recursion uses the constructible system and the true \(\omega_1\), preserved by the two forcings in the tree case and the same as \(\omega_1^L\) in the general case. It may equivalently use the ordinal as a parameter. Thus \(G\in L[r]\) and \(V=M[G]=L[r]\).

Suppose \(X\subseteq\vartheta\) belongs to \(V\setminus M\). In \(M\) take the Boolean values in \(\mathrm{RO}(Q_H)\) of membership in a name for \(X\). The completion has size at most \(\omega_1\) in \(M\), because conditions have size at most \(\omega_1\) as a family, antichains are countable, and CH holds in \(M\). Choose a sequence \(\langle i_\xi:\xi<\omega_1\rangle\) of indices below \(\vartheta\) representing all distinct membership values, allowing repetitions. Then

\[
               Y=\{\xi:i_\xi\in X\}\notin M
\]

since the assignment of each original index to its representative belongs to \(M\). Apply decision separation to the name for \(Y\) below a condition in \(G\) forcing it new. There is a seed in \(G\) with a countable record as above at some \(\alpha<\omega_1\). The seed code, record, and \(\langle i_\xi:\xi<\alpha\rangle\) are all in \(L\), using that \(M\) adds no countable ordinal sequences. The whole sequence of representatives need not belong to \(L\).

It follows that \(Y\cap\alpha\in L[X]\) and \(r\in L[X]\). For the last implication one may intersect the coded seed with the closed constraints excluding every recorded clopen piece with a wrong label. This is a nonempty closed singleton in \(V\), so its finitely branching tree already has the same unique path in \(L[X]\). This proves (1).

If \(W\) is an inner model of ZFC not contained in \(M\), take in \(W\) an ordinal code of a set in \(W\setminus M\). This code cannot belong to \(M\), so \(W=V\) by (1). Also \(V\) fails self-HOD, by Section 3 and the new real.

## 6. The bottom interval in the Souslin case

If \(L\subsetneq W\subseteq M\), the intermediate model theorem represents \(W\) by a complete subalgebra \(B\subseteq A\) in \(L\). The generic misses the atoms, since hitting one gives \(L\). Restrict to the nonzero complement \(a\) of their join. The atomless complete algebra \(B\restriction a\) is homogeneous. Indeed \((B\restriction a)\times(A\restriction\neg a)\), omitting a zero factor, is a unital atomless complete subalgebra of \(A\) and hence isomorphic to \(A\). Its principal algebra below \(a\) is homogeneous. It follows that \(\mathrm{HOD}^W=L\). This includes \(W=M\).

## 7. Identifying the first generic in the final HOD

For the countable level tree variant only, add the following requirement to each simultaneous level construction. Enumerate in \(L\), in length \(\omega_1\), all countable arrays of pairs of countable collections of perfect set codes, indexed by natural numbers. This is possible by CH. At stage \(\alpha\), for each node \(t\), consider all arrays with index below \(\alpha\) using earlier conditions on that path and having the union of each pair predense there. Think of the array as possible decisions about a real.

For every other node \(u\) on this level, arrange that a real given by these decisions on a new marked set of \(t\) cannot belong to any new marked set of \(u\). Here is the precise fusion task. For each pair of current leaves from the two different systems and each pair of old maps producing their marked images, first resolve the domains. For images that remain, choose two separate cylinders of some common length \(n\), both meeting the second image. In the first image refine in the old order to decide the first \(n\) bits by the array, pulling back to the leaf by the inverse map. In the second image keep a cylinder incompatible with the decided string and pull back there too. This finite task persists under further refinements. Processing the finitely many current leaf pairs handles those seeds and maps for that array. The two systems use independent seed choices, even if their earlier histories coincide. There are only countably many nodes, maps, seeds and arrays at this level, so these tasks fit the fusion in Section 3.

Every real \(x\in V\) has such a decision array in \(M\) by the ccc of \(Q_H\), and the array is in \(L\) because \(M\) adds no countable sequences. For a name interpreted only below a condition, first give it a default value elsewhere. At all sufficiently high stages on a club the array is among those considered at the actual node. Indeed its conditions occur at bounded stages, and closure under choosing witnesses to predensity gives the club. Thus \(x\) cannot meet the marked families of any other cofinal branch of \(T\) at every level. At a high enough stage the nodes differ and the extra fusion requirement applies to the marked image containing \(r\).

Consequently \(b\) is the unique cofinal branch of the specified constructible tree admitting a real that belongs to the marked families along it at every level. The constructible construction is OD in \(V\), so \(H\) is OD there. This proves \(M=L[H]\subseteq\mathrm{HOD}^V\). The reverse inclusion follows from Section 3.

## 8. Remaining issue

The real is a single definability parameter for \(V\). By [Hamkins and Yao, Theorem 7](https://arxiv.org/html/2611.19573v1), self-HOD is set-forceable there. But \(L\) is a set ground, so the example does not answer Question 20. A class construction must supply higher counterparts to (1), handle singular limits, give cofinally deep actual set grounds, and ensure the bottom intersection is not a set ground. The countable fusion above uses finite splitting fronts at finite stages. Replacing them by uncountable fronts without an argument preserving earlier decisions would leave a gap.
