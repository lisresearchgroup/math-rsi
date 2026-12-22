# Height–mass selection removes the upper self-grid test

This variant of the [mixed fiber proof](MixedFiberPotential.md) trades a deeper positive adaptive cutoff for removing the upper self-codegree moment premise. It applies to the latent self baseline of the cyclic probe as well.

Let \(H\ge0\) be a self-codegree after row normalization. Suppose \(k\ge4\) is even and \(\mathbb EH^{P_*}\ge2^k\), \(P_*=8k\), by the centered moment and binomial expansion. Write \(h_*=21/20\). Some \(t>h_*\) satisfies
\[
 w=\mathbb P(H>t)> (h_*/t)^{2P_*}.
\tag{1}
\]
Otherwise layer cake gives
\[
 \mathbb EH^{P_*}\le h_*^{P_*}+
 P_*h_*^{2P_*}\int_{h_*}^\infty t^{-P_*-1}\,dt
 =2h_*^{P_*}<2^k.
\]
Both rows of (1) are good, so their raw self-codegree exceeds \((99/100)^2t\). If the retained kernels have cap \(A_0\), then \(H\le(100A_0/99)^2\). Hence \(\log(1/w)=O(P_*(1+\log A_0))\) without reference upper graph moments.

For the mixed adaptive comparison put \(R=4/w\). Retain the factor \(R^{r-1}\) in the conditional denominator upper estimate, \(r=1/(1-\theta)\), instead of bounding it by a near-one constant. The analogue of (12) of MixedFiberPotential becomes
\[
 \mathbb E_\nu T^p\le (1+c_1)^p C p R^{(r-1)(b+1)}+\text{small error}
     = (1+c_1)^p C p R^{p\theta}+\text{small error}.
\]
The positive upper-cut transfer and Hölder give \(\mathbb E\rho a_1T\le(1+\sigma)R^\theta\) with small fixed \(\sigma\). This contradicts the witness lower bound, because (1) gives
\[
 (99/100)^2t>(99/100)^2h_*w^{-1/(2P_*)}
       >(1+\sigma)4^\theta w^{-\theta}
\]
for \(\theta\le1/(2P_*)\) and the same small constants. This comparison does not require \(\theta\log R\) small.

For \(p=O(a)\), \(P_*=O(a^2)\), \(\log A_0=O(a^4)\), the log witness cutoff is \(O(a^6)\) and the positive adaptive cutoff \(O(a^7)\). The whole-group sifter rank cost would be \(O(a^{56})\), and the cumulative degree 60. Thus this is an alternative to the degree-52 proof. It removes the upper self-grid hypothesis and leaves the actual upper conditional reference-profile comparison and positive adaptive cut transfer in the cyclic setting.
