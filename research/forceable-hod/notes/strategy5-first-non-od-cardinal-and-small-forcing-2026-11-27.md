# First non-OD cardinal and small forcing

Date: 27 November 2026. Strategy 5. This is a lower bound on forcing that makes a universe self-HOD; it supplies no matching upper bound.

## 1. Old sets cannot become OD through an old HOD forcing

Let M satisfy ZFC, let Q belong to HOD^M, and let K be Q-generic over M. If x belongs to M and is ordinal-definable in M[K], then x is ordinal-definable in M.

Choose a formula phi, an ordinal tuple alpha, and p in K forcing that check x is the unique object satisfying phi with parameters alpha. Since Q belongs to HOD^M, both Q and each of its conditions, including p, are OD in M. In M, x is the unique y such that p forces phi(check y, check alpha) and its uniqueness. The forcing relation is definable from Q, and therefore this is an ordinal definition of x in M. Only uniqueness among ground-model candidates is needed for the final definition; the forced uniqueness among all objects ensures that.

This requires no homogeneity of Q. It concerns OLD sets. It does not say that all newly added OD sets belong to M.

## 2. The first non-OD ordinal is a cardinal

Assume M is not self-HOD and define rho(M) to be the least ordinal rho admitting a subset which is not OD in M. Such an ordinal exists by coding sets through well-founded relations on ordinals.

Then rho(M) is an M-cardinal. Otherwise let kappa=|rho|^M<rho and take a wellorder on kappa of order type rho. Its relation has an ordinal code contained in kappa, using a canonical ordinal pairing. Minimality of rho makes that code OD. Its collapse bijection between kappa and rho is then OD. Pulling an arbitrary subset of rho back along that bijection gives a subset of kappa, also OD by minimality, and hence the original subset of rho is OD. This is a contradiction.

## 3. Lower bound on selfification density

No forcing over M of density below rho(M) can make M[K] self-HOD.

Indeed replace a dense suborder by an isomorphic order on an infinite cardinal mu<rho(M). Its relation is coded by a subset of mu and is thus OD in M. The resulting ordinal presentation belongs to HOD^M. Section 1 preserves the non-OD status of every old non-OD witness. Isomorphic presentations yield the same forcing extensions, proving the claim.

The proof is about forcing density and permits an original presentation of arbitrary hereditary size.

## 4. Application to the diagonal tower

For its finite stages, rho(D_k)=lambda_k, so no forcing of density below lambda_k can make D_k self-HOD. This general argument removes the need to isolate the independent bottom Cohen factor for that conclusion.

There is a separate downward statement using the stronger L-agreement: D_k adds no subsets of ordinals below lambda_k over L. Consequently it has no proper ground with a forcing presentation of density below lambda_k. A generic for a small ordinal presentation would be a subset of mu<lambda_k, hence already in L and therefore in the alleged ground; the extension would be trivial.

At the omega limit, if D_omega is nonself-HOD, the established sharp jump gives rho(D_omega)=(lambda^+)^L, preserved as a cardinal there. Thus no forcing of density at most lambda selfifies D_omega. Since all its subsets of lambda are in L, it also has no proper ground of density at most lambda. These conditional conclusions do not compute HOD(D_omega).

## 5. The high-Cohen example exceeds this lower bound

In V=D_0[h], with h at the high regular chi from the simultaneous protection note, rho(V)=lambda_0. Nevertheless no forcing of density below chi selfifies V. Thus the first non-OD cardinal gives a valid lower bound which can be far below the actual protected size window. All these examples retain L as a self-HOD set ground.
