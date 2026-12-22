# Adaptive potentials, initial derivation

Source scope: supplied Bare statement and native reasoning only. No paper proof.

## A deterministic exponential potential giving the weaker bound

Let (V) be the coordinates currently in the interior of the cube and (N=|V|). For each row put (S_i=V\cap\{j:a_{ij}\ne0\}). A row is initially protected, and stays protected while (|S_i|>4k). Once unprotected it stays so. Their number while protected is less than (N/4), because (sum_i|S_i|\le Nk). An initially unprotected row has discrepancy zero, as does a row at its first release. Maintain fixed linear forms during a phase, one for each protected row, and choose the next point with at least one newly fixed coordinate.

For a released row write (z_i(x)=a_i\cdot x), (E_i(x)=\sum_ja_{ij}^2(1-x_j^2)). With (b=16) and (0<\lambda\le1/(4b)), let
[
\phi_i^{\pm}(x)=\exp(\pm\lambda z_i(x)+b\lambda^2 E_i(x)).
]
For each protected row use the constant pair (exp(4b\lambda^2k)), and omit identically zero rows. The total (Phi) is the sum of all pairs. On release (E_i\le4k) and (z_i=0), so the change of formula does not increase (Phi).

At the beginning of each phase, with the released row set fixed for the phase, maximize (|x|_2^2) over the compact set consisting of the cube face, fixed protected linear forms, and (Phi(x)\le\Phi(x_{\mathrm{start}})). For (N\ge4), if a maximizer is still interior in all coordinates of (V), let (U\subseteq\mathbf R^V) be the kernel of the protected rows and of (\nabla\Phi(x)). Its codimension (r<N/4+1\le N/2). Put (g_i^\pm=\pm a_i-2b\lambda (a_{ij}^2x_j)_j) on (V), and (Q=\sum_{i,\pm}\phi_i^\pm g_i^\pm(g_i^\pm)^T\succeq0). Then
[
\nabla^2\Phi(x)=\lambda^2 Q-2b\lambda^2 \operatorname{diag}\left(\sum_{i,\pm}\phi_i^\pm a_{ij}^2\right)_j.
]
The diagonal entries of (Q) are at most (9/4) times the corresponding diagonal entries of the second sum, and at least (1/4) times them, since (2b\lambda\le1/2).

**Diagonal-whitened direction lemma.** If (Q\succeq0), (U\subseteq\mathbf R^N) has codimension (\le N/2), then there is a nonzero (d\in U) satisfying (d^TQd\le 2\sum_j Q_{jj}d_j^2), and either this diagonal sum is positive or (d) is supported on zero-diagonal coordinates. Proof: if (U) intersects the zero-diagonal coordinate subspace nontrivially, use such a vector and PSD implies (Qd=0). Otherwise projecting (U) to the coordinates with (Q_{jj}>0) is injective, so after scaling by (\sqrt{Q_{jj}}) the image has dimension (\ge N/2). The principal block of the scaled (Q) is PSD and has trace (#\{j:Q_{jj}>0\}le N). Its restriction to the image has trace at most (N); the mean Rayleigh quotient is at most 2, so choose a unit vector in the image of Rayleigh quotient at most 2 and lift it to (U). The original (Q) has zero rows/columns off this block.

If the diagonal sum is positive, the estimate and (2b>9/2) make the Hessian quadratic form strictly negative. The first derivative vanishes, so (x+td) is feasible for both signs of sufficiently small (t). If the diagonal sum is zero, the lower diagonal comparison guarantees the released rows have (a_{ij}=0) wherever (d_j\ne0), so (Phi) is constant on (x+td), and both signs are feasible again. One of the signs strictly increases squared norm, since the average squared norms equal (|x|^2+t^2|d|^2). This contradicts maximality. Thus a new coordinate fixes at each phase. For (N<4) round the remaining coordinates arbitrarily, paying at most 6 per row.

Since there are at most (nk) nonzero rows, the resulting bound before the final ≤6 payment is
[
\lambda^{-1}\log(2nk)+4b\lambda k
]
for every released row; each still-protected row has discrepancy zero. Choosing (\lambda=\min(1/(4b),\sqrt{\log(2nk)/(4bk)})) gives (O(\sqrt{k\log n}+\log n)) when (1\le k\le n^2). If (k>n^2), arbitrary signs already give (mathrm{disc}\le n<\sqrt{k}). This is a completed weaker mathematical result, not the official target.

## Exact barriers to a direct (sqrt{k}) improvement

1. Freezing a threatened row at discrepancy (Theta(\sqrt{k})), rather than taking maximum of the sum, removes the direct (log(nk)) issue provided the number (or rank) of threatened rows stays (<N/2) at each state. A global cap depending on starting (n) only controls this for the earliest phases.
2. Weighting row potential by its remaining quadratic slack (E_i/k) makes root-scale total potential (le O(n)), and a phase-dependent threshold with (\exp(\lambda_i b_i)gtrsim k/E_i) yields a rank-count charge while each row scale is (s). The row increment schedule (O(\sqrt{s\log(k/s)})) is summable over dyadic (s), giving (O(\sqrt{k})). The unresolved step is a uniform invariant (Phile c|V|) or (c\sum_{j\in V}(1-x_j^2)). A negative Hessian for unnormalized (Phi) alone only shows nonincrease, and (N) falls with each freeze. Simply dividing by live count creates a term with the wrong sign and no known compensation on directions that only hit low-potential rows.
3. Exact isotropic motions under sparse linear constraints are not guaranteed, even for two very dense rows. Two rows that agree on all but one special coordinate force that coordinate to stay fixed under both orthogonality equations. Thus equal per-coordinate variance is unavailable; a fairness argument must allow small discrepancy errors or omit blocked directions.
4. Row support progress alone does not follow from a partial coloring that freezes a constant fraction of the coordinates. A specific row may remain almost entirely in the uncolored set. The adaptive row phase argument has to use additional control connecting accumulated increments and local support shrinkage.

Next action: seek a modified potential whose Hessian is favorable under an *explicit decrease of the reserve* with live dimension, or show a stronger local count of dangerous constraints via support intersections and convexity. The weaker bound is available as an independent deterministic check and its direction lemma avoids measure‐theoretic formalization.
