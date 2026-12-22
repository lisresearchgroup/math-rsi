# A precise sufficient optimizer gate for near-regular inputs

Let \(A\) be corner-free of density \(\delta>0\) on the whole additive group. Suppose a global factor optimizer \(S\) for \(F=\mathbb E_U1_A f^{1-\theta}\) has tilt \(M\) and same-third-law Cayley comparator \(R\). Let the ordinary third fiber densities of \(A\) satisfy \(p(z)\le(1+\epsilon_{\rm in})\delta\). If there is a retained event with \(M(T)\ge1-\xi\) and \(S/R\le e^\ell\) on it, then
\[
 F\le\frac{e^{(1-\theta)\ell}(1+\epsilon_{\rm in})}{1-\xi}\delta.
\tag{1}
\]
Indeed, writing \(t=dS_Z/dU_Z\), the retained objective is at most \(e^{(1-\theta)\ell}\mathbb E_z p(z)t(z)^{1-\theta}\), and concavity bounds \(\mathbb E_z t(z)^{1-\theta}\) by 1. No bound on the global third likelihood is needed.

For \(|G|\delta^2\ge3\), the [graph increment](../GraphIncrement.md) gives a product rectangle \(B\) in one pair projection, with \(U(B)\ge e^{-C(1+\log(1/\delta))^2}\) and ordinary conditional density at least \((1+\sigma)\delta\). The uniform law on \(B\) belongs to the product closure on the original additive plane, so
\[
 F\ge (1+\sigma)\delta\,U(B)^\theta.
\tag{2}
\]
Choose \(\theta\le \log(1+\sigma)/(4C(1+\log(1/\delta))^2)\). Equations (1) and (2) contradict each other whenever the factor in (1) is at most \((1+\sigma)^{1/2}\).

In particular, sufficiently small inverse-polynomial upper defects of two actual optimizer marginals together with an inverse-polynomial Fourier gap of its third law rule out such an optimizer for a corner-free pointwise near-regular input at this size. Use constant small repair trim and likelihood errors in [OrliczRepair.md](../localize_near_coset/OrliczRepair.md). The same implication works with the [matched coset patching](MatchedCosetPatching.md). The quantitative gate is therefore a compatible way to obtain the upper comparison at the original global optimizer, or a localization preserving ordinary near-regularity and an optimizer with the same comparison. The [tag obstruction](TaggedOptimizer.md) shows that ordinary near-regularity alone does not meet that gate.
