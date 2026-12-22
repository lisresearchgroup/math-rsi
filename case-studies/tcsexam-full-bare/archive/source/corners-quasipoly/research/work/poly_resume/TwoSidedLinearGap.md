# Linear-in-gap comparison under two-sided actual marginal bounds

Let \(S\) be positive on the additive plane restricted to its third marginal support, with a product factorization. Let \(R\) choose the same third marginal and independently choose the first coordinate uniformly. Assume the pointwise first two actual density defects have absolute value at most \(\epsilon\), and the actual third Fourier gap is \(d>0\).

Write \(g=\log(S/R)-D(S\|R)=h(x)+k(y)+l(z)\), with \(h,k\) centered under the uniform roles. Let \(A=\|h\|_1+\|k\|_1\). Equal third marginals and \(\mathbb E_Sg=0\) give \(|\mathbb E_Rg|\le\epsilon A\). Also \(\mathbb E_Re^g\le1\). With \(\psi(t)=t^2/(1+t)\), \(e^u-1-u\ge\psi(|u|)/2\), so \(\mathbb E_R\psi(|g|)\le 2\epsilon A\). Both first roles are uniformly distributed conditionally on \(z\) under \(R\). Hence \(h+k=g-\mathbb E_R(g\mid z)\), and convexity with \(\psi(2t)\le4\psi(t)\) gives \(\mathbb E_R\psi(|h+k|)\le4\mathbb E_R\psi(|g|)\).

The Fourier phase argument in [OrliczRepair.md](../localize_near_coset/OrliczRepair.md) gives
\[
 \mathbb E_R\psi(|h+k|)\ge
 \frac d{40}(\mathbb E\psi(|h|)+\mathbb E\psi(|k|)).
\]
Use the convolution spectral gap for \(e^{is h}\) and \(e^{-is k}\), integrate against \(s^{-2}\) on \([0,1]\), and use the comparison for \(\Psi\) in that note. The independent-copy energies dominate the individual ones by Jensen since \(h,k\) are centered. A second Jensen bound shows \(A^2/(2+A)\le 320\epsilon A/d\). If \(\epsilon/d\le1/640\), then \(A\le1280\epsilon/d\).

Trim to \(|h|,|k|\le a\), discarding mass at most \((1+\epsilon)A/a\) under \(S\) and any law sharing its marginals. Conditional on each third role the uniform deleted fraction is at most \(A/a\). Normalizing the likelihood in that row gives the upper comparison \(S/R\le e^{4a}/(1-A/a)\) on the cut whenever \(A/a<1\). Thus two-sided tolerances are linear in the actual gap. They do not follow from the upper-only caps after spectral-tree leakage. [Independent global assessment](../../reviews/poly_resume_global.md)
