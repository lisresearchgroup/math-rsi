# An elementary-binary obstruction to gap-free repair

The obstruction with nearly flat first two marginals also occurs in elementary abelian binary groups. This version uses a slowly varying Hamming-weight score and has a positive but decreasing Fourier gap. The indicator realizations contain corners.

Let \(B=\mathbb F_2^d\), \(n=2^d\), and write \(w(x)\) for Hamming weight. Put \(L=\lceil 4\sqrt d\rceil\) and \(c=1/2\). Choose a function \(s_j\in[0,c]\), \(1\le j\le d\), that equals \(c\) when \(|j-d/2|\le L\), equals zero when \(|j-d/2|\ge2L\), and has \(|s_{j+1}-s_j|\le c/L\). For example use a linear taper between the two thresholds. Define \(b(x)=\exp(-\sum_{j=1}^{w(x)}s_j)\). Let \(t^*\) on the sum role put probability \(1/2\) at 0 and \(1/(2d)\) at each standard basis vector. Define \(S\) by using \(X\) uniform and setting
\[
 S(Z=z\mid X=x)
 =\frac{t^*(z)b(x+z)}{b(x)D_{w(x)}},\qquad
 D_w=\frac12+\frac12\left(\frac wd e^{s_w}+
                         \left(1-\frac wd\right)e^{-s_{w+1}}\right).
\]
Terms with zero coefficient at endpoints are omitted. The second coordinate is \(Y=X+Z\), so \(S\) is a product law and its first marginal is exactly uniform.

Writing \(q=w/d\), the second marginal density at weight \(w\) is
\[
 \frac1{2D_w}+\frac{q e^{-s_w}}{2D_{w-1}}
                 +\frac{(1-q)e^{s_{w+1}}}{2D_{w+1}}.
\tag{1}
\]
The values \(D_w\) are bounded above and below by absolute constants, and neighboring differences are \(O(1/L+1/d)\). Thus (1) differs by \(O(1/L+1/d)\) from the ratio obtained by replacing all its denominators by \(D_w\). The latter ratio differs from 1 by
\[
 D_w^{-1}[(1-q)\sinh(s_{w+1})-q\sinh(s_w)].
\]
Where this is nonzero, \(q=1/2+O(L/d)\); the neighboring \(s\)-values differ by \(O(1/L)\). Hence the second marginal is pointwise \(1+O(d^{-1/2})\).

Permutation symmetry makes the \(S_Z\)-probabilities of all \(e_i\) equal. Their total \(\beta\) is bounded away from 0 and 1 by the bounds on \(D_w\) and the positive formula for \(S(Z=0\mid X=x)\). Consequently the Cayley comparator \(R\) has nontrivial Fourier coefficients \(1-2\beta j/d\), \(1\le j\le d\), and its gap is of order \(d^{-1}\). Set \(D_*=(1+\cosh c)/2\). Uniformly in \(w\) one has \(D_w\le D_*+O(d^{-1/2})\). This follows from \(D_w=1\) off the taper region, and within that region by replacing \(q\) by \(1/2\) and \(s_{w+1}\) by \(s_w\). Therefore
\[
 \frac{S_Z(e_i)}{t^*(e_i)}
 =\mathbb E_x\left[2-1/D_{w(x)}\right]
 \le\cosh(c)/D_*+O(d^{-1/2}).
\]
On the event \(Z=e_i, x_i=1, |w(x)-d/2|\le L-1\), the edge ratio \(S/R\) is at least \(e^c/\cosh(c)-o(1)>1\). This event has fixed positive \(R\)-mass. Conditional on each \(e_i\), \(X\) is uniform under \(R\), and the probability of \(x_i=1\) and central weight is bounded below by subtracting the Chebyshev tail from \(1/2\). The ratio then also gives a fixed lower bound on its \(S\)-mass.

For strict positivity replace \(t^*\) by \((1-e^{-10d})t^*+e^{-10d}U_B\) and use the same row normalization with that new prior. The ratio \(b(y)/b(x)\) is at most \(e^{O(\sqrt d)}\), so the row normalization and both marginal bounds change by at most \(e^{-10d+O(\sqrt d)}\). The spectral gap and fixed ratio test persist. The new density \(f=dS/dU\) has \(\max|\log f|=O(d)\). Set \(\theta=d^{-2}\) and use Bernoulli input \(p=c_0f^\theta\) for fixed small \(c_0>0\). This is pointwise \(c_0(1+O(d^{-1}))\). The [unweighted realization argument](../bridge_flat/IndicatorOptimum.md), with an arbitrarily large binary free factor, makes all exact global indicator optimizers uniformly close to this positive reference. It preserves the fixed likelihood gap and the first two marginal bounds.

This gives gap-sensitive behavior in the precise class where the adaptive spectral tree is available. It leaves open methods using exact corner absence or retaining finer quotient data than the marginal bounds and gap alone.
