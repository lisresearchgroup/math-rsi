# Discrete Forrelation from packaged Gaussian fooling

The multiplicative-slack Gaussian walk gives a complete mathematical reduction for the statement in `/app/Task/Basic.lean`. The walk stays in the first cube, and the second block is always the clipped Walsh transform of the current first block. The Gaussian-fooling hypothesis applies to each good step through a product mixture of ordinary sign restrictions. Explicit parameters yield
\[
 |\operatorname{forrExp}(C)-\operatorname{unifExp}(C)|
 \le (192K_{\rm GF}+307204)\max(t,1)\frac{n}{\sqrt N}.
\]

## Normalization and finite cube lemmas

Let \(I=\mathrm{Bits}(n)\), \(N=2^n\), \(v=\varepsilon=(100n)^{-1}\), \(a=\sqrt\varepsilon\), and \(t_*=\max(t,1)\). Write \(C=\mathrm{mlEval}(c)\), and define
\[
 H_{ji}=\frac{\chi_j(i)}{\sqrt N},\qquad A=aH,qquad
 \delta=\frac{v}{\sqrt N},\qquad T=19200n^2.
\]
Every \(\chi_j(i)\) is a sign. For \(j\ne k\), \(\sum_i\chi_j(i)\chi_k(i)=0\). Flip one input bit where \(j\) and \(k\) differ to pair opposite summands. Also \(\sqrt{\varepsilon N}/N=a/\sqrt N\), so the bias in `biasF` is exactly \(\operatorname{trnc}((Af)_j)\).

For a cube point \(b\), rounding its coordinates independently to signs with means \(b_i\) gives \(\mathbb E C(\text{rounded }b)=C(b)\), by factoring the expectation of each monomial. Thus \(|C(b)|\le1\) throughout the cube. In one coordinate, the slope of \(C\) is half the difference between its two endpoint values with the other coordinates held fixed. It has magnitude at most 1. A coordinate telescope gives
\[
 |C(z)-C(z')|\le\sum_i|z_i-z_i'|\quad(z,z'\text{ in the cube}).
\]
Conditioning on the uniform first block and using the defining product weights in the second block gives
\[
 \operatorname{forrExp}(C)=\mathbb E_{R} C(R,\operatorname{trnc}(AR)),
 \qquad \operatorname{unifExp}(C)=C(0),
\]
where \(R_i\) are independent uniform signs. The number of Boolean functions on \(I\) is \(2^N\), and on \(I\oplus I\) it is \(2^{2N}\), matching the denominators.

The other finite lemma is an affine representation. If \(r_i\ge0\) and \(|b_i|+r_i\le1\), independently take each restriction coordinate to be free with probability \(r_i\), fixed to \(+1\) with probability \((1-r_i+b_i)/2\), and fixed to \(-1\) with probability \((1-r_i-b_i)/2\). For every real \(w\),
\[
 C(b+r w)=\mathbb E_\rho C(\operatorname{restr}(\rho,w)).
\]
This identity follows from the expectations of the individual coordinates and independence in each monomial. Its weights are independent of \(w\). For each deterministic \(\rho\), with free set \(F\) and fixed signs \(b^\rho_i\), the coefficients of \(C_\rho=C\circ\operatorname{restr}(\rho)\) on the original index type are
\[
 c_\rho(U)=
 \begin{cases}
 \displaystyle\sum_{V\subseteq F^c} c(U\cup V)\prod_{i\in V}b_i^\rho,&U\subseteq F,\\
 0,&U\nsubseteq F .
 \end{cases}
\]
Partition each monomial by its intersection with \(F\) and \(F^c\). At any sign vector \(C_\rho\) is Boolean. For any further restriction \(\sigma\), composition is a single restriction with \(\rho\)'s fixed value taking precedence, and \(\sigma\)'s value used where \(\rho\) is free. Hence \(C_\rho\) satisfies the packaged Fourier hypothesis with \(t_*\) on the same \(2N\) indices, even if some or all are already fixed. Applying Gaussian fooling to each \(C_\rho\), taking the finite weighted sum and the triangle inequality gives
\[
 \left|\mathbb E_G C(b+r\operatorname{trnc} Z)-C(b)\right|
 \le K_{\rm GF}\delta t_*
 \tag{1}
\]
for every \(Z\) satisfying the packaged Gaussian conditions. The affine polynomial itself can have non-Boolean cube values, so (1) uses the deterministic restrictions as the inputs to the hypothesis.

## First-block walk and scalar contraction

Use independent \(G_{k,i}\sim N(0,v)\) over the finite time-coordinate rectangle. Define
\[
 X_i^0=0,\quad s_i^k=1-|X_i^k|,\quad
 X_i^{k+1}=X_i^k+s_i^k\operatorname{trnc}(G_{k,i}),\qquad
 \Phi(x)=C(x,\operatorname{trnc}(Ax)).
\]
The inequality \(|x+(1-|x|)u|\le |x|+(1-|x|)|u|\le1\) makes the process stay in the cube. At fixed time the \(X_i^k\) are i.i.d. because each uses its own history. Their laws are symmetric by simultaneous negation of a coordinate's history, or centered by integrating the odd clipped increment at every fixed old value. Their squared slacks have the same law across all coordinates.

For the single-coordinate bound, write \(s=1-|x|\) and let \(d=1\) if \(x\ge0\) and \(d=-1\) otherwise. For \(|u|\le1\),
\[
 1-|x+su|\le 1-d(x+su)=s(1-du),\qquad
 \sqrt{1-w}\le1-w/2-w^2/16\quad (|w|\le1).
\]
For the last inequality, the right side is nonnegative, and its square minus \(1-w\) is \(w^2(1/8+w/16+w^2/256)\ge0\).

If \(U=\operatorname{trnc}(G)\), then \(\mathbb E U=0\). Also
\[
  \mathbb E U^2 \ge v-\mathbb E[G^2\mathbf1_{|G|\ge1}] \ge v/2.
\]
Indeed the ratio of the packaged upper bound on the truncated second moment to \(v\) is
\[
  \frac{2}{\sqrt{2\pi}}(1/\sqrt v+\sqrt v)e^{-1/(2v)}
  \le 4(\sqrt v+v\sqrt v)\le 0.404<1/2.
\]
Here \(e^{-1/(2v)}\le 2v\) follows from \(e^z\ge z\) for \(z>0\), \(\sqrt{2\pi}\ge1\), and \(v\le1/100\). The raw moment is \(v\) since the centered Gaussian has variance \(v\). Consequently
\[
 \mathbb E_G\sqrt{1-|x+sU|}\le(1-v/32)\sqrt s,
 \qquad
 \mathbb E\sqrt{s_i^k}\le(1-v/32)^k\le e^{-vk/32}.
 \tag{2}
\]
The time choice gives \(vT/32=6n\).

## Good state and Gaussian checks

At a fixed time write \(x=X^k\), \(s_i=1-|x_i|\), and \(y=Ax\). Require
\[
 \max_j|y_j|\le1/2,\qquad
 \left|\sum_i\chi_j(i)\chi_l(i)s_i^2\right|\le8n\sqrt N
 \quad(j\ne l).
 \tag{3}
\]
For independent centered \(D_i\) in \([-1,1]\) and real weights \(h_i\), the two-sided tail at \(b>0\) is at most \(2\exp(-b^2/(2\sum_i h_i^2))\) when the denominator is positive. One derivation uses convexity to bound \(\mathbb E e^{\lambda D_i}\le\cosh\lambda\le e^{\lambda^2/2}\); the last inequality follows termwise from \((2m)!\ge2^m m!\). Multiply moment generating functions and use exponential Markov with \(\lambda=b/\sum h_i^2\). Use this first with the centered \(X_i^k\) and \(h_i=A_{ji}\), so \(\sum_i h_i^2=\varepsilon\). For the second event let \(D_i=s_i^2-\mathbb E s_i^2\), which are independent in \([-1,1]\) with mean zero. Their expectations subtracted here are common across \(i\), and cancel in the original Walsh sum by orthogonality. Use \(h_i=\chi_j(i)\chi_l(i)\), so \(\sum_i h_i^2=N\). The union bound is
\[
  p_{\rm bad}(k)\le2N e^{-25n/2}+2N^2e^{-32n^2}. \tag{4}
\]
This is an unconditional bound at each fixed time of the actual walk. Goodness is used to estimate the step and the walk continues on every history. This preserves the independence used in (4).

At a fixed good state use a fresh product Gaussian \(G_i\sim N(0,v)\), and set
\[
 Z=(G,2A\operatorname{diag}(s)G),\qquad b=(x,y),\qquad r=(s,\tfrac12\mathbf1).
\]
The affine representation applies since \(|b_i|+r_i\le1\). The new \(Z\) is a centered linear image of a finite product Gaussian, with the following covariance bounds for distinct indices.
\[
\begin{array}{c|c}
\text{pair}&\text{absolute covariance}\\ \hline
L_i,L_j&0\\
L_i,R_j&2v|A_{ji}|s_i\le2a v/\sqrt N\le\delta\\
R_j,R_l&\displaystyle
  \frac{4\varepsilon v}{N}\left|\sum_i\chi_j(i)\chi_l(i)s_i^2\right|
  \le 32\varepsilon n v/\sqrt N\le\delta .
\end{array}
\]
Its left variances are \(v\), and its right variances are \(4v\sum_i A_{ji}^2s_i^2\le4\varepsilon v\le v\). Also \(0<\delta<1\) and
\[
 0<\ln(2N/\delta)=\ln2+\tfrac32 n\ln2+\ln(100n)
 \le 7+\tfrac52 n\le 10n.
\]
For the upper bound use \(\ln2\le1\), \(\ln100\le7\ln2\), and \(\ln n\le n-1\). Hence \(8v\ln(2N/\delta)\le 4/5<1\), proving the variance hypothesis in (1).

Outside the events \(\{|Z_i|\ge1\}\), every Gaussian clipping is inactive, and
\[
 b+r\operatorname{trnc}(Z)
 =(x+\operatorname{diag}(s)G,\,y+A\operatorname{diag}(s)G)
 =(X^{k+1},\operatorname{trnc}(AX^{k+1})).
\]
The last equality uses the fact that the second coordinate above is already in the cube by (3) and \(|Z_R|<1\). The two test values have magnitudes at most 1 everywhere. The packaged tail bound and union bound give probability at most \(4N e^{-1/(2v)}=4N e^{-50n}\) for the exceptional event. Each coordinate of variance \(w>0\) has marginal law \(N(0,w)\), with \(w\le v\). A zero-variance coordinate has the Dirac law at 0 and contributes zero to the union. Thus at a good old state the local compare-and-clip error is at most \(K_{\rm GF}\delta t_*+8N e^{-50n}\). At any bad old state the error is at most 2. Integrating over the old history, via the product with the fresh Gaussian, gives
\[
 \big|\mathbb E\Phi(X^{k+1})-\mathbb E\Phi(X^k)\big|
 \le K_{\rm GF}\delta t_*+4N e^{-25n/2}+4N^2e^{-32n^2}+8N e^{-50n}.
 \tag{5}
\]

## Endpoint and total error

At time \(T\), round \(X_i^T\) independently to signs \(R_i\) with conditional mean \(X_i^T\). Unconditionally these are independent uniform signs. Factor the product probability of any specified sign vector across the independent \(X_i^T\), and use \(\mathbb E X_i^T=0\) in every factor. With \(X=X^T\), multi-affinity in the first block gives \(\mathbb E C(R,\operatorname{trnc}(AX))=\mathbb E\Phi(X)\). For the remaining difference, cube Lipschitzness and the 1-Lipschitz property of clipping give
\[
\begin{aligned}
 |\operatorname{forrExp}(C)-\mathbb E\Phi(X)|
 &\le \mathbb E\sum_j|(A(R-X))_j|\\
 &\le a\sqrt N\,\mathbb E\sum_i|R_i-X_i|\\
 &=a\sqrt N\sum_i\mathbb E(1-X_i^2)\\
 &\le 2a N^{3/2}e^{-6n}\le 2/\sqrt N .
\end{aligned}
\tag{6}
\]
At fixed \(x_i\), \(\mathbb E|R_i-x_i|=1-x_i^2\), and \(1-x_i^2\le2(1-|x_i|)\le2\sqrt{1-|x_i|}\). The final inequality uses \(a\le1\) and \(N^2\le e^{2n}\).

For the bundled arithmetic, (5) is at most \(K_{\rm GF}\delta t_*+B\), where
\[
 B=8N e^{-50n}+4(N+N^2)e^{-12n}.
\]
Use \(e^{-bn}\le N^{-m}\) for \(b\ge m\ge0\), which follows from \(2\le e\), and \(n\le N\) by induction. In the first part of \(B\) take \(m=4\). In the second take \(m=5\). With \(N\ge1\), this gives \(B\le16/N^3\) and \(TB\le307200/N\).
The terminal form from telescoping both blocks is
\[
 2N(1+N\sqrt{v/N})(1-v/32)^T
 \le 2N(1+N\sqrt{v/N})e^{-6n}
 \le 4/N .
\]
Here \(v/N\le1\) and \(e^{-6n}\le N^{-3}\).

Sum (5) over \(T\) steps, starting at \(\Phi(0)=C(0)\). Since \(T\delta=192n/\sqrt N\), the total is at most \(192K_{\rm GF}t_* n/\sqrt N+307204/N\). Now \(n\ge1\), \(t_*\ge1\), \(\sqrt N\le N\), and \(\ln N=n\ln2\). A valid constant for the exact theorem is \((192K_{\rm GF}+307204)/\ln2\).

## Formalization handoff and concerns

- Use a finite product of scalar histories for the real walk, or define scalar state maps on \(\mathrm{Fin}(k)\to\mathbb R\) and lift coordinatewise over \(I\). Product integration with a fresh last vector suffices in (2) and (5). A direct recursive alternative uses the scalar law \(\mu_{k+1}=\operatorname{map}((x,g)\mapsto x+(1-|x|)\operatorname{trnc}(g))(\mu_k\otimes N(0,v))\), then uses \(\mu_k^{\otimes I}\) at fixed time. Show that the updated law is \(\mu_{k+1}^{\otimes I}\) by comparing measurable rectangles and factoring their probabilities. These conditional integrations are applications of Fubini on finite products. The rounding step can use a finite sum with state-dependent product weights and compute its unconditional weights by product factorization.
- For Gaussianity one can instead sample a fresh \(\mathrm{stdGaussian}(\mathrm{EuclideanSpace}\ \mathbb R\ I)\) and put \(G_i=\sqrt v\,g_i\). In pinned Mathlib's `Probability/Distributions/Gaussian/Multivariate.lean`, `map_pi_eq_stdGaussian` and `covarianceBilin_stdGaussian` connect the product description with the covariance of linear forms. `IsGaussian.isGaussian_map` or `isGaussian_map_of_measurable` in `Gaussian/Basic.lean` applies to the continuous linear map into the ordinary function space on the sum index. Keep the two spaces distinct. The source can stay Euclidean while the target has the precise function space type required by `gaussianFoolingProp`. For the scalar marginal law, `HasGaussianLaw.map_eq_gaussianReal` gives the mean-and-variance parameters. Use `gaussianReal_zero_var` for the Dirac case.
- The two concentration applications can share one lemma based on `hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero` and `HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun` in `Probability/Moments/SubGaussian.lean`. Use it on the negative sum for the other tail. State the probability/real conversion once, including the finite union bound. Integrals for the tests are bounded by cube interpolation even on exceptional events.
- The two algebraic modules with the highest reuse are finite product sign rounding and affine random restriction. Prove them directly for multilinear monomials and lift by summation. For the coefficient formula of a deterministic restriction, group monomials into fibers of \(S\mapsto S\cap F\), or use the bijection \(S\leftrightarrow(S\cap F,S\setminus F)\) of finite subsets. Transport the Fourier hypothesis by equality of the restricted functions on all real inputs.
- The multiplier \(s_i\) belongs in the Gaussian's right linear image even though it does not appear in the left Gaussian coordinates. Retain the right factor 2 in both the covariance and the tail check. Independence in (4) would require a separate argument for a process that froze or rejected bad steps. Fix the old state in (1) and average the resulting pointwise bound as in (5).
- The report proves the mathematical inequalities. In the scalar module, `gaussian_contraction` takes the threshold-1 instance of `hGT.2` and `gaussian_unit_tail_le` takes the threshold-1 instance of `hGT.1`. The numerical module exposes `walk_gaussian_parameters`, `walk_potential_le`, and `walk_final_bound`. Lean obligations beyond those modules include the product walk, restriction and sign identities, Walsh cancellation, the Gaussian mixture step, and real/ENNReal tail bookkeeping.

Scope: independent Bare route analysis, using the supplied theorem, the packaged hypotheses, local Mathlib, and the in-scope walk proposed during the turn. The MathRSI route guidance was used to check the exact interfaces and failure modes.
