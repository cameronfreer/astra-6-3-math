# Referee check of §§4–6

I read the 11 December manuscript independently. **I did not find a fatal flaw in these sections**, conditional on the complete embeddings, motions and free offshoots asserted in §§1–3. My main attempted counterexample was a limit where the images of countably many target ranks change with the approximation index. The proof survives that test because it needs eventual success separately for each fixed demand and each fixed chart. The following gives my checks and suggested clarifications. This is a local review of the argument.

## 1. What the induction has to assert

Fix the ground structures, \(N,M,\tau\), and the first alleged failure \(\rho\). For every \(\alpha\in N\) up to \(\rho\), every \(\beta\in N\cap(\alpha+1)\), and every generic \(G_\alpha\), the assertion in the extension is

\[
 \forall s\in W[G_\beta]\quad
 \left(\mathrm{Good}_\beta(G_\beta,s)\ \Longrightarrow
 \exists t\in W[G_\alpha]\quad
 [\mathrm{Good}_\alpha(G_\alpha,t)\ \land
   (\forall n)\ t_n|B_\beta=s_n]\right).
\]

At \(\rho\) replace the output truth clause by the raw version. The case \(\beta=\alpha\) is immediate. All terms of the sequences lie in the respective **ground** groups. A single sequence for all generics, or a single index of eventual success for all demands, would be a much stronger assertion. Neither is used here.

For a set formulation, fix in \(W\) the sets of all partition matrices from §4 at the relevant cutoffs. Quantify over these specific sets in later extensions. For \(d\) such a matrix and \(H\) generic, the unique selected value in each row is defined by \(d(n,x)\in H\). Genericity gives existence for arbitrary ground partitions, including uncountable ones. Conversely, for any name evaluating to the desired sequence, use a condition in \(H\) forcing it to be a sequence of ground group members and complete the decision rows by the identity on the complement. This also explains why the ground set of matrices must be fixed before forcing.

With this convention, the tests of goodness for a sequence in a smaller extension agree with their interpretation in the larger one. Every ingredient is a fixed ground set, an indicated generic or a sequence with a matrix witness. In particular, in an outer extension one may recursively pick matrices witnessing choices in successive prefix or vertex models. Choosing *which* matrix to use may involve the whole generic. Its evaluation is nevertheless in the specified smaller model. At a tree edge the sequence on the common prefix belongs to both vertex models, so the next application of the induction is to an input in its domain. The countably many choices are assembled in the outer model. Each final ground automorphism at a fixed index uses only finitely many prescribed vertex actions.

The finite-diagram argument works in the stated countable language. A countable hitting set for the tuples realizing one finite conjunction, with just the retained parameters from \(N\), would reflect into \(N\). Its members would then all lie in \(N\), contrary to the original tuple. Here one uses the finite conjunction itself in the reflecting formula. No truth predicate inside the structure is needed.

## 2. Attempts to break the limit step

Take \(\alpha=\omega_1\) if that stage is below the alleged failure. Then \(\delta=N\cap\omega_1\) belongs to \(M\), and \(\tau_n(\delta)\) eventually lies at least as high as \(M\cap\omega_1\). Thus the first new rank already lies beyond every countable ordinal in \(M\). This prevents deriving the assertion for that rank from any single fixed earlier good sequence. It does not prevent the following argument.

* At the target **limit** \(\delta\), a true element from \(M\) has a true refinement in \(M\) originating at some fixed \(\zeta<\delta\). This uses ccc at \(\delta\). For \(\beta_j>\zeta\) the image of that refinement eventually lives below \(\beta_j\), and the action there eventually agrees with the \(j\)-th good sequence. The image of the order relation into \(B_{\tau_n(\delta)}\) supplies the conclusion at \(\delta\).
* At target \(\delta+1\), fix a finite prefix of the enumeration of \(M\cap B_{\delta+1}\). Let \(F\) consist of its true entries. This is a finite set of ground members of \(M\), hence itself in \(M\), even when the choice of \(F\) depended on the generic. Put \(c=\pi_\delta(\bigwedge F)\). The assertion just proved at \(\delta\) gives eventual truth of the transformed \(\tau_n c\). By the finite diagram this is exactly the predecessor test (3) for the image of the fixed meet. The already chosen predecessor action at that index is the restriction of the eventual finished action. Extending it never revises that restriction. Consequently this fixed prefix is feasible eventually, and the longest feasible prefix realizes its true entries.

The general argument does not require that images of ranks above \(\delta=\sup(N\cap\alpha)\) remain above \(\delta\). For each fixed \(j\), the first \(j\) ranks eventually land in \([\beta_j,\alpha)\) in the required order, with the requisite image types. Take the largest successful \(j\le n\), allowing zero. This tends to infinity and can be chosen entirely in the ground. Even an image in \([\beta_{j(n)},\delta)\) cannot disturb the action below \(\beta_{j(n)}\).

The preceding two bullets now apply by induction to each target \(\eta\in M\cap(\alpha+1)\). Below \(\delta\) one uses one fixed larger \(\beta_j\). At a limit one reflects a bounded refinement. At a successor above \(\delta\) one applies the predecessor assertion to one fixed \(c\) at a time. This last induction propagates eventual truth for the *constructed actions*. It never invokes the good-sequence extension theorem at an ordinal outside \(N\). In particular the proof does not need eventual feasibility for the full growing list selected by \(j(n)\).

## 3. Location of chart restrictions

For \(g\in\Gamma_\alpha\cap N\) at a limit, choose the preservation threshold \(\theta\in N\) by elementarity. Given \(\gamma\in N\cap\alpha\), fix \(j\) with \(\beta_j>\max(\gamma,\theta)\). Then \(g_j=g|B_{\beta_j}\) belongs to \(\Gamma_{\beta_j}\cap N\). With \(s^j\) the chosen sequence there, on a tail one has

\[
  (g^{-1}h_ng)|B_\gamma=(g_j^{-1}s^j_n g_j)|B_\gamma .
\]

The two charts of \(B_\gamma\) give exactly the same pulled-back generic. The right-hand sequence lies in that generic's model. Every finite modification by ground elements is in the same model, even when the length of the exceptional prefix was picked in the outer extension. This is where the termwise extension along the \(\beta_j\)'s is essential. At \(\gamma=\alpha\) the chart is an automorphism and the extension is unchanged. The same finite-modification argument applies to an exhausted vertex of \(T\cap N\) at a tree successor.

## 4. Is the chain condition used prematurely?

The limit ccc argument in §6 stands independently. Explicitly include \(\lambda\) in \(P\) as well as the system and the bounded antichain. The sup \(\delta_P=\sup(P\cap\lambda)\) is a limit. Bounded density at \(\delta_P\), even if \(\delta_P=\lambda\), supplies the positive \(q\) at some \(\gamma\in P\cap\lambda\). The countable subfamily in \(P\) witnessing the projected join uses only ccc at \(\gamma\). It can be chosen without \(q\) as a parameter. Some \(a\) in that family has \(q\wedge a>0\), and \(a\in B_{\delta_P}\) by elementarity. A nonzero member of this subalgebra below \(\pi_{\delta_P}p\) must meet \(p\). Apply this to \(q\wedge a\).

Thus every limit ccc used to find a bounded refinement in §5 is strictly below a first possible failure, which is a tree successor. At that successor neither the partition-matrix test nor the offshoot join needs ccc. The latter equality is a ground equality for each finite prescription. Even if the top forcing collapsed \(\omega_1^W\), the generic still meets each applicable ground join.

Finally \(\xi=N\cap\omega_1\) is in \(M\setminus N\) by \(N\in M\). The chosen indexed raw presentations belong to \(N\), so \(p_\xi\) has a presentation in \(M\). Its fixation uses only predecessor ccc. Eventually \(\tau_n\xi\) is a valid ground index distinct from \(\xi\) and the indexed evaluation commutes with \(\tau_n\). Since \(h_n\) fixes \(p_\xi\), the Boolean meet \(p_\xi\wedge h_n(p_{\tau_n\xi})\) is zero at each such index. The raw assertion in a generic containing \(p_\xi\) contradicts this directly. No uniform ground selection of the \(h_n\)'s is required.
