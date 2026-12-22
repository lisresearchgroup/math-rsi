# Positive sifting on unequal cyclic windows

Let \(I,J\) be translates of regular Bohr domains, possibly of different sizes. Let \(a,c\) be probability densities relative to their uniform laws, and let \(b\) be a nonnegative function on the ambient group. Assume all three are bounded by \(e^D\). If \(\mathbb E_{x\in I,z\in J}a(x)c(z)b(z-x)>1+\beta\), the following yields a translate of a small Bohr set on which \(b\) has mean at least \(1+c_0\beta\). The log cap \(D\) is relative to the measured physical domains.

## Tuple sampling on the input support

Set \(f(d)=\mathbb E_{x\in I}a(x)b(d-x)\). Hölder on \(J\) gives \(\|f\|_{L^p(J)}\ge1+\beta/2\) for \(p=O(\beta^{-1}(D+\log(2/\beta)))\) with large constant. Take a regular symmetric \(E_0\) tiny relative to both \(I\) and \(J\), and regular small thickenings \(I^+,J^+\) containing \(I-E_0,J-E_0\). Their volume ratios are at most \(1+O(\beta/p)\). For \(t\in E_0,w\in J^+\),
\[
 f(w+t)=\frac{|I^+|}{|I|}\mathbb E_{v\in I^+}a(v+t)b(w-v)
\]
with \(a\) extended by zero. For each \(d\in J\) all \(t\in E_0\) place \(w=d-t\) in \(J^+\), so the average of \(f(w+t)^p\) is at least \((|J|/|J^+|)(1+\beta/2)^p\).

Sample \(p\) shifts in \(I^+\), and form soft intersections \(\prod_i e^{-D}a(v_i+t)\) on \(E_0\), \(\prod_i e^{-D}b(w-v_i)\) on \(J^+\). Their joint expectation is \(((|I|/(|I^+|e^{2D}))^p f(w+t)^p\). Discard tuples with product density below one quarter of the prefactor. The level set \(D_*=\{f\ge1+\beta/4\}\) then has measure at least \(1-\beta/100\) under sums of independently drawn points from one retained pair of normalized soft intersections, by the high-moment ratio. Their laws \(\mu_T,\mu_W\) have log density caps at most \(R=O(p(D+1))\) relative to uniform on \(E_0,J^+\). For a difference test with baseline \(\mu_{E_0}*\mu_{-E_0}\), the two sampling coordinates can instead both be taken directly in \(E_0\). The large-domain sampling support is still just the support of the first factor enlarged by the test shifts.

## Local smoothing through the kernel

Write \(F=1_{D_*}*\mu_T\), with the appropriate reflection. Empirical \(L^q\) approximation on a regular thickening of \(J\) needs \(O(q\ell^2\beta^{-2})\) samples for \(q=O(1+R)\), \(\ell=O(R+\log(2/\beta))\). Choose good-tuple translations in a regular \(C_1\) tiny inside \(E_0\) and the \(J\) collar, with \(2\ell C_1\) inside both collars. Good tuples have probability at least one half, hence cardinality at least \((e^{-R}|E_0|)^m/2\) for sample size \(m\). Translating them into the near-unit thickening \(E_0+C_1\) gives some support tuple with a shift set \(P\subset C_1\) of relative log density deficit \(O(Rq\ell^2\beta^{-2})\). The difference shifts are approximate periods of \(F\) in \(L^q\) on the \(J\) thickening. As in the standard local proof, make the empirical test domain include a further collar for all telescoping shifts. For \(\nu=(\mu_P*\mu_{-P})^{*\ell}\), this makes \(F*\nu\) close to \(F\) in the localized norms. The test \(\mu_W\), and its probability smoothings that remain in that thickening, have conjugate norm \(O(1)\).

For the Fourier step compare **the kernel** \(\mu_T*\nu\) in \(L^1\). Its support and its translates by the new small Bohr set lie in a near-unit thickening of \(E_0\). For a shift \(d\) whose characters from \(\operatorname{Spec}_{1/2}(\mu_P)\) differ from one by at most \(\epsilon_*\), Parseval and Cauchy–Schwarz on that support give
\[
 \|\tau_d(\mu_T*\nu)-\mu_T*\nu\|_1
 \le C e^{R/2}(\epsilon_*+2^{-2\ell}).
\]
The outside-spectrum factor is bounded by \(2^{-2\ell}\) and the Fourier \(L^2\) norm used is \(\|\mu_T\|_2\le(e^R/\mu(E_0))^{1/2}\). The support factor cancels \(\mu(E_0)^{-1/2}\). A comparison using \(\|1_{D_*}\|_2\|\mu_T\|_2\) could instead lose the ratio \(|J|/|E_0|\).

Take \(\epsilon_*\) of order \(\beta e^{-R/2}\). The [localized spectrum argument](../density/one-dimensional-increment.md) uses a maximal dissociated family of large characters modulo the half-spectrum of a tiny regular dilate \(D_0\) of \(C_1\). If a subfamily of size \(m_0\) exceeded a constant times \(\log(1/\mu_{C_1}(P))\), its Riesz product would have mean at most two under \(\mu_{C_1^+}*\mu_{D_0}^{*m_0}\) by the spectral cutoff, but mean at least a constant times \(\mu_{C_1}(P)e^{m_0/16}\) from its average on \(P\). Choose \(D_0\) with \(m_0D_0\) in the regular collar. Each large character is therefore a signed product of the chosen ones times a character from that half-spectrum. Characters in the latter spectrum are nearly constant on small regular dilates by the translation \(L^1\) estimate. Add the chosen frequency conditions and shrink to give the stated phase accuracy.

This adds \(O(R^4\beta^{-2})\) rank and polynomial inverse log width relative to the testing windows. The two \(L^q\) transfers and the kernel \(L^1\) estimate preserve the \(D_*\)-probability after a further uniform shift in the new Bohr set. Hence the mean of \(f\) on the smoothed sums is at least \(1+c\beta\). Inserting its definition and averaging shows that some translate of the new Bohr set has mean \(b\) at least \(1+c\beta\).

For a local inherited prior \(b=hP_i\), such an increment is also a parent conditioned-prior \(Q_i\) gain if \(Q_i/P_i\) is nearly constant on that inherited role window and the parent \(Q_i\)-mass of the window is nearly geometric. The shifted Bohr window may extend outside the inherited role window since the inherited prior vanishes there.
