# Positive mixtures of compatible hull templates

The [compatible slice discrepancy bound](../noise_robust_exact/ConditionalCutStability.md) also applies to one proxy that dominates a full hull on a positive scale. In particular it allows convex mixtures measured by the entropy of their component under the occupied law.

Let \(q:G^2\to[0,1]\) and suppose \(q\ge w1_S\) pointwise for a full arithmetic hull \(S\) of density \(\delta_S>0\) and \(0<w\le1\). Let \(A\) be corner-free and \(a=1+\log(1/\delta_S)+\log(1/w)\). For \(\log|G|\ge Ca^{13}\), there is an invariant-factor subgroup \(H\) of the type in the cited proof for which the average compatible-slice discrepancy between the three pair projections of \(1_A\) and the three pair weights of \(q\) is at least \(e^{-Da^{13}}\).

Indeed the lower corner count from the cited proof is available for the hull at these scales. The weights of each role pair are defined by extending that pair to its unique additive point. Thus the graph triangle integral of \(q\) is at least \(w^3c_H(S)\). The matching integral of \(A\) is \(\delta_A/|H|\le 1/|H|\). By adjusting absolute size-gate constants, the latter is at most half the former, using the explicit cyclic or elementary-abelian estimates on \(c_H(S)\). Ordinary triangle telescoping on each slice compares the two with error bounded by the sum of the pair cut norms, since all kernels belong to \([0,1]\).

For example let \(q=\sum_j w_j1_{S_j}\) be a finite convex mixture of hull masks, with zero-density and zero-weight terms allowed. Write \(d=\mathbb E q>0\) and \(\pi_j=w_j\delta_{S_j}/d\), the component probabilities under the occupied law. There is an index with \(\pi_j\ge e^{-H(\pi)}\), and then
\[
 \log(1/\delta_{S_j})+\log(1/w_j)
 =\log(1/d)+\log(1/\pi_j)\le\log(1/d)+H(\pi).
\]
The preceding comparison therefore holds with \(a=1+\log(1/d)+H(\pi)\). A common conditional expectation onto separate finite partitions of the three roles can also be tested this way. Each cell is a full hull, so if one has enough occupied mass and enough density relative to its hull, its single contribution supplies the required dominated component. The coefficients in that cell decomposition need not be convex because the cells are disjoint. Obtaining a proxy with small compatible-slice cut error remains open for arbitrary \(A\).
