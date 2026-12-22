# Entropy, progress, and spectral covariance research

Inputs were only the official Bare statement and mathematical derivations. The requested universal statement remains open on this route.

## Ordinary entropy and its precise obstruction

With a live set U of size N and row supports r_i, sum_i r_i <= k N. A pair-of-sign-vectors partial coloring proof can assign uniform row threshold D=C sqrt(k) because the entropy bound for a rounded row sum is bounded by epsilon r_i/k for a sufficiently large absolute C. Summing gives total entropy <= epsilon N. For r_i much larger than k the entropy is logarithmic in 1+sqrt(r_i)/D and can again be bounded linearly by r_i/k. This closes a single partial coloring, with global constant-fraction progress, but repeating costs D O(log n). A row may retain roughly k live entries for many global phases. A large entropy class does not ensure local progress: fixing every bit in any prescribed row of size r << N leaves a class of size 2^(N-r).

If all rows shrank by a factor at most rho<1 each phase once their support is O(k), down to size O(sqrt(k)), thresholds C sqrt(r log(2k/r)) would sum to O(sqrt(k)). The thresholds are entropy-affordable since at size r they cost O((r/k)^q) for q>1. Rows larger than Ck can be held fixed in fractional partial coloring by the count bound #{r_i>Ck} < N/C. This conditional route needs local shrink in the same partial coloring that controls discrepancy. Exact protection of large rows and uniform progress per coordinate do not coexist in general, because two dense nearly identical rows can isolate one coordinate.

A possible weaker sufficient bound of O(sqrt(k)+log n) would charge an additive O(1) per phase and couple the rest of the increment to actual local progress. Ordinary local collision classes cannot encode a bound |sum(y)-sum(z)| <= O(1)+O(dist(y,z)/sqrt(r)) with O(1) entropy. On any monotone Boolean chain, two points in the same class must have bounded chain distance. Thus each class is a union of a constant number of antichains (rank by longest internal chain). Sperner counting bounds its size by O(2^r/sqrt(r)), so even min-entropy is at least (1/2)log(r)-O(1). This is an obstruction to that local encoding, not to existence of a suitable partial coloring.

## Uniformly subisotropic vector coloring

For real A with column squared norms <= k, there is positive semidefinite U satisfying diag(U)=1, U <= 2I, and a_i^T U a_i <= 2k for each row a_i. In particular the last bound can be improved to 2 min(k,r_i) for 0,+1,-1 entries.

A direct dual certificate bound gives the claim. Write M=A^T W A, with W=diag(w_i), all w_i >=0, and suppose M+X >= D for a PSD X and a diagonal D. Restrict to the principal submatrix on positive entries of D. This only increases tr D and reduces tr X. After restriction D>=0. Let H be the vertical block matrix with blocks W^(1/2) A and X^(1/2). Then (H D^(1/2))^T(H D^(1/2)) >= D², and monotonicity of trace square root gives tr D <= ||H D^(1/2)||_* (nuclear norm). Triangle inequality and Schatten Hölder give

    tr D <= (sqrt(k sum_i w_i)+sqrt(tr X)) sqrt(tr D).

For the first block use ||W^(1/2)||_F = sqrt(sum_i w_i) and ||A D^(1/2)||_F² <= k tr D; for the other block use ||X^(1/2)||_F = sqrt(tr X). Thus tr D <= 2k sum_i w_i + 2 tr X, exactly the dual inequality. One can avoid Slater subtleties by considering the compact convex set of 0<=U<=2I and jointly matching diag/row goals via separation, allowing arbitrary signs on the diagonal separating term. Equivalently use finite-dimensional SDP strong duality since U=I is strictly between the spectral faces and satisfies diag(U)=1. The bounds apply when k=0 as well, then A=0.

Dense rows cannot in general all have uniformly small row covariance with diag(U)=1 and U<=2I merely because their support is large. Take k mutually orthogonal signed length-k rows forming a Hadamard private block, and append an arbitrary number of identical all-one columns. Every column lies in exactly k rows. Projection of the row outputs onto the subspace orthogonal to the all-ones vector deletes the common-column contribution. The sum of squared norms of projected row outputs is at least k(k-2), since private coordinate vectors have total squared norm k and the spectral bound loses at most 2 units in the one projected direction. Thus some full row has covariance at least k-2 independently of how long the common block is.

## A different spectral covariance and variance amortization

With S = A_U A_U^T a row-space Gram matrix, use the live-coordinate covariance

    U_cov = (I + A_U^T A_U/L)^(-2),  L = Ck > 0.

By convexity of s -> (1+s/L)^(-2) and spectral decomposition, each diagonal is at least (1+k/L)^(-2). The row covariance is f(S), f(s)=s/(1+s/L)^2. This choice suppresses low-rank dense combinations by spectral value rather than raw row support.

Suppose a phase has a random remaining set U' with conditional survivor probabilities at most rho<1 on every column. Then E[S' | U] <= rho S; S itself is the sum of outer products of live columns. The positive operator-monotone concave potential F(s)=L*s/(L+s) therefore obeys E[F(S') | U] <= F(rho S). For all s>=0,

    F(s)-F(rho s) = (1-rho)s / ((1+s/L)(1+rho s/L))
                  >= (1-rho) f(s).

Thus the diagonal row variance budget telescopes in expectation to O(k) across phases, even for rows with raw support much larger than k. The operator concavity follows directly from operator convexity of inversion on positive definite matrices, or its quadratic-form variational representation. A similar slack version uses X=diag(1-x_j²) and covariance X^(1/2)(I+X^(1/2) A^T A X^(1/2)/L)^(-2)X^(1/2); its diagonals are a fixed fraction of slack and a martingale step decreases each slack in expectation by the corresponding variance.

The remaining obligation is much stronger than a per-row expected variance estimate. There must be simultaneous absolute discrepancy O(sqrt(k)) across all rows. Ordinary union bounds reintroduce sqrt(log n), and stopping at a row barrier requires amortizing the dimension consumed by currently frozen rows even as the active set can concentrate on them. The ridge argument does not currently provide this rank bound or an appropriate replacement.

## Stalled-row barrier range

A candidate process starts each row's epoch when its support first reaches O(k), and restarts when its local support halves. At local size r a maximal martingale deviation with variance O(r) is unlikely to hit C sqrt(r log(2k/r)); these caps are summable over that row's epochs. On a hit, freeze that row's discrepancy until its support halves. If every current row epoch's hit probability were bounded by O((r/k)^q) conditional on the current active universe, then summing via sum_i r_i <= k N would give a small number of frozen constraints relative to N. Unconditional probability at epoch start is insufficient: support survival after the hit depends on the same randomness, and frozen rows can induce leverage deficits on their own coordinates. Inherited frozen constraints might dominate the active dimension even though their total number was small earlier. A valid terminal mechanism must bound frozen rank with conditioning, charge it to local progress, or bypass freezing.

A direct compact-support Fourier weighting also runs into a sharp limitation with the naive argument. Writing a candidate count via products of cos(sum_i a_ij t_i) makes the expected product positive if every such argument is always in [-pi/2,pi/2]. Bounding by k times the maximum Fourier frequency requires bandwidth O(1/k), which cannot resolve a cutoff O(sqrt(k)). A typical (rather than deterministic) cosine argument of order 1 is not sufficient to control its signed product over n columns.

## Survival with unit coordinate clocks

If an adaptive continuous martingale walk has unit quadratic-variation rate on each still-live coordinate and its live covariance U obeys U <= C I, then dependency does not obstruct local survival concentration. For one-dimensional Brownian motion killed at ±1, write p_{T-t}(x) for remaining survival to target time T. For fixed λ>0 define g(t,x)=1+(exp(Cλ)-1)p_{T-t}(x), extended by 1 at a killed coordinate. It solves the backward heat equation. Thus the drift of log g is −(∂_x log g)^2/2 before killing. The product ∏_{j∈S} g(t,x_j)^(1/C) is a supermartingale: in its exponential Itô formula the joint bracket contribution is bounded by (1/(2C)) ∑_j (∂_x log g_j)^2 by U<=CI, exactly canceled by the sum of log drifts. Taking the terminal-time limit bounds the moment generating function of the number of live coordinates in S by a binomial-type mgf. Uniform row shrink follows at support scale sufficiently above log n, for polynomially many nonempty rows. The assumption of unit clocks remains incompatible with general exact row protection.

## Alternative route supplied by root

On the parent request at 05:43 UTC, switched from entropy exploration to the spectral dimension-cut lemma in `Frobenius.lean`, needed for the complete column-potential argument in `../PROOF_DRAFT.md`. The proof takes the positive semidefinite Gram M=Bᴴ B, chooses the eigenbasis vectors whose eigenvalues exceed c, and counts them against the sum of all nonnegative eigenvalues. The trace is exactly the squared Frobenius norm. Orthogonality to the selected basis vectors removes those terms from the Parseval expansion of the quadratic form. The family is reindexed by Fin of the number selected. This dimension cut is independent of the preceding entropy and stochastic proposals.

`lake env lean /research/entropy_math/Frobenius.lean` succeeded under the pinned toolchain. Exact transitive axiom receipt in `frobenius-build.log` is `[propext, Classical.choice, Quot.sound]`. Scratch compilation uses the specific Mathlib imports for spectral PSD, the real star-ordered ring instance, and ring normalization. The helper body can be copied below the official fixed part, with the original `import Mathlib` supplying all three. A trial of `-j1 --incr-header-save` stopped making progress before any snapshot bytes were written. Ordinary compilation returned diagnostics and then succeeded after an explicit beta-reduction in the last eigen-coordinate case.
