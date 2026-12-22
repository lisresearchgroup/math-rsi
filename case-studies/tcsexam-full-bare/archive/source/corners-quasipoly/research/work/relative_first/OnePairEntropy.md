# First transfer from a low-information pair

For the interpolated tilt \(M\), product reference \(S\), and retained subprobability \(M_0\) of the [interpolation review](../../reviews/interpolation_review.md), one low-information pair suffices to eliminate the first signed step. In the original reference marginal spaces \(P_{ij}=\sigma_i\otimes\sigma_j\), suppose
\[
 J=D(M_{XY}\|P_{XY})=O(1+L).
\]
The omitted role of the original row pair can be chosen arbitrarily, so only the minimum of the three such quantities matters. The remaining conclusions and the cubic output log scale then follow using upper moments alone, including the positive adaptive conversion [here](../moment_rework/PositiveAdaptiveConversion.md). This criterion and the prior-probability criterion below isolate an alternative acquisition target.

Use the usual relative cap \(K=\exp[O(1+L)]\), upper \(K_{4,4}\) moments and size gate of the interpolation review. The resulting two good adjacent rows with raw cross-codegree at most \((99/100)^2/2\) form a set \(W\) with \(M_{0,XY}(W)>1/2\). In particular \(M_{XY}(W)>1/2\). Binary data processing gives
\[
 M_{XY}(W)\log(1/P_{XY}(W))\le J+\log2.
\]
Indeed the relative entropy of the two event atoms is the left side plus a nonnegative complement cost and minus the binary entropy of \(M_{XY}(W)\). Therefore \(P_{XY}(W)\ge\exp[-2(J+\log2)]\). On this witness, the centered cross-codegree \(C(x,y)=\mathbf E_Z(u_x-1)(v_y-1)\) of the normalized adjacent profiles is at most \(-1/2\). The smallest even \(k\ge4\) with \(k\log2\ge2(J+\log2)\) gives
\[
 \mathbf E_{P_{XY}}C^k\ge4^{-k}.
\]
The independent-row argument in [CapFreeMoments.md](../next_sparse/CapFreeMoments.md) now applies directly. On expanding over \(k\) independent Z labels and using Cauchy–Schwarz between X and Y, one centered self-codegree has \(k\)-th moment at least \(4^{-k}\). The centered self moments of all integer orders are nonnegative. Set \(p=8k\). The \(k\)-th term of the binomial expansion gives the corresponding raw \(p\)-th self moment at least \(2^k\). The upper adjacent \(K_{2,2p}\) moments and their optional subgraphs, with \(u_x\le (100K/99)(1+s_{XZ})\), give the same lower probability \(\exp[-O((1+J)(1+L))]\) for a raw self-codegree above \(21/20\). The two-sided rectangle conversion then has log depth \(O((1+J)(1+L)^2)\). In particular its tilt cost stays cubic in \(1+L\) when \(J=O(1+L)\).

A sufficient alternative condition uses just the omitted prior score. For instance, \(s_{XY}=(a_X/\sigma_X)(a_Y/\sigma_Y)a_Z/C_a\) on the additive plane. Assume
\[
 M\{\log(a_Z(Z)/C_a)>C_0(1+L)\}\le1/8
\]
for a fixed \(C_0\), in addition to \(\log(1/\Delta)=O(1+L)\). At retained vertices \(a_i/\sigma_i\le(1+\xi)/\Delta\) by stationarity and the retained marginal comparison. Thus on the retained points satisfying the score bound, \(f_{XY}\le K s_{XY}\le\exp[O(1+L)]\). The projected part of this event in \(W\) has retained mass greater than \(3/8\), since the projection is bijective on the additive plane. Its product mass is therefore at least \(\exp[-O(1+L)]\), which yields the same first transfer.

The low pair information criterion uses the actual tilt and the original reference marginal spaces. Upper bicliques alone need not bound either the pair entropy or the omitted prior concentration. No general compatible way to guarantee either criterion for unrestricted corner-free input is established here.
