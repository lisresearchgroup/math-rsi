# Binary third-factor concentration need not transfer to the actual marginal

Fix \(0<\tau\le1/4\) and large \(m\). Let \(G=\mathbb F_2^m\), give the third-factor prior \(W\) mass \(1-\tau\) at zero and \(\tau/m\) at each basis vector, and let \(w(x)\) be Hamming weight. Put \(L=\lceil4\sqrt m\rceil\). Let \(\chi_j\in[0,1]\) be one on \(|j-m/2|\le L\), zero on \(|j-m/2|\ge2L\), and linear in between. Take
\[
 u_j=\tau+(1-\tau)\chi_j,\quad v_j=\tau^2/u_j,\qquad
 b(x)=\exp\left(-\sum_{j=1}^{w(x)}\log(u_j/\tau)\right).
\]
Both \(u_j\) and \(v_j\) have consecutive differences of size at most \(1/L\), since \(u_j\ge\tau\) and the derivative of \(\tau^2/u\) has absolute value at most one there.

Define \(S\) by \(X\) uniform and
\[
 S(Z=z\mid X=x)=\frac{W(z)b(x+z)}{b(x)D_{w(x)}},\qquad
 D_w=1-\tau+(w/m)u_w+(1-w/m)v_{w+1}.
\]
This is a product law with the specified normalized third factor and exact uniform first marginal. Since \(3/4\le D_w\le2\), and successive denominators differ by \(O(1/m+1/L)\), the second marginal at weight \(w\) differs by \(O(1/m+1/L)\) from
\[
 [1-\tau+(w/m)v_w+(1-w/m)u_{w+1}]/D_w.
\]
This follows by summing over the source weights \(w,w-1,w+1\) as in [BinaryGapObstruction.md](../bridge_root/BinaryGapObstruction.md). The difference of this numerator and \(D_w\) equals
\[
 (1-2w/m)(u_w-v_w)+(1-w/m)[(u_{w+1}-v_{w+1})-(u_w-v_w)].
\]
The first term vanishes off the taper and has size \(O(L/m)\) in it. The second is \(O(1/L)\) uniformly. Thus the second marginal is \(1+O(m^{-1/2})\) pointwise with an absolute constant independent of \(\tau\). In the central region \(|w-m/2|\le L-1\), the conditional probability of \(Z\ne0\) is \([(w/m)+(1-w/m)\tau^2]/D_w\ge1/8\) for large \(m\). The central region has uniform measure at least \(1/2\) by Chebyshev, proving \(S_Z(0^c)\ge1/16\), even for arbitrarily small \(W(0^c)=\tau\).

For fixed \(m,\tau\), perturb \(W\) by an arbitrarily small positive uniform component and use the same row normalizer. All probabilities and marginal densities are continuous finite rational functions of the prior, with denominators bounded away from zero near the original. Thus the contrast persists up to any prescribed error. This positive product law can also be realized up to arbitrarily small uniform multiplicative error by the [indicator realization](../bridge_flat/IndicatorOptimum.md) on a binary lift; those examples contain corners. Fix \(m,\tau\) and the perturbation, then take \(\theta\) sufficiently small that the fractional input \(c f^\theta\) is pointwise nearly constant, and finally let the free lift increase. The near-agreement of the normalized third factors follows from the same uniform approximate factor law: the log ratio is a sum of three role scores. Conditioning under the uniform additive law on the third role averages the first two scores to constants, so a uniform bound on the log ratio gives a uniform bound on the third score up to an additive constant. Normalization then preserves the prescribed prior concentration in the lift on the subgroup projecting to zero.

This example prevents transferring small leakage of the normalized factor to the actual third marginal even in binary groups. It does not exclude relations that use exact corner absence or choose a different localization.
