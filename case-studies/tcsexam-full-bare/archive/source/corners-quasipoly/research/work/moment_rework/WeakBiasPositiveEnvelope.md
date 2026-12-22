# Positive comparison for the high-rank weak-bias reference

The reference in [WeakBiasObstruction.md](../next_sparse/WeakBiasObstruction.md) permits the positive block comparison from [PositiveKernelTransfer.md](../next_joint/PositiveKernelTransfer.md) on every affine slice in its polynomial-codimension range. In addition, one can realize the same sinusoidal construction by a sum indicator with upper simple graph moments \(1+o(1)\) up to any fixed polynomial edge budget. The earlier lower bound on the \(C_4\) discrepancy still holds.

## Positive block envelope on each slice

Use the existing notation \(m=\lceil e^{\sqrt L}\rceil\), \(t=m^{-1/2}\), \(b=1/4\), and
\[
 h(z)=1+b\sin\!\left(t\sum_{i=1}^m\chi_i(z)\right).
\]
On an affine slice \(c+H\) of codimension at most a fixed polynomial \(B\) in \(L\), write \(\psi_i=\chi_i|_H\) and \(\varepsilon_i=\chi_i(c)\). Put \(u=\tan t\) and define the mean-one function
\[
 g_H(v)=Z_H^{-1}\prod_{i=1}^m(1+u\psi_i(v)),
 \qquad Z_H=\mathbb E_H\prod_{i=1}^m(1+u\psi_i).
\]
There are at least \(m-B\) independent \(\psi_i\). Let \(g_{\rm ind}\) be the product on a maximal independent subfamily. The other factors are between \((1-u)^B\) and \((1+u)^B\), and \(g_{\rm ind}\) has mean one. In particular \(Z_H=1+O(Bu)\), and \(g_H\le e^{O(Bu)}g_{\rm ind}\) pointwise.

All Fourier coefficients of \(g_H\) are nonnegative. To compare to the normalized affine weight \(h_c(v)=h(c+v)/\mathbb E_H h(c+\cdot)\), expand
\[
 e^{it\sum_i\varepsilon_i\psi_i(v)}
 =(\cos t)^m\prod_i(1+iu\varepsilon_i\psi_i(v)).
\]
For a nontrivial character \(\xi\) on \(H\), its coefficient in the sine is bounded in absolute value by \((\cos t)^m\sum_{D:\prod_{i\in D}\psi_i=\xi}u^{|D|}\). The sum is exactly \(Z_H\widehat g_H(\xi)\). Thus
\[
 |\widehat h_c(\xi)|
 \le \frac{b(\cos t)^m Z_H}{\mathbb E_H h(c+\cdot)}\widehat g_H(\xi)
 \le \widehat g_H(\xi)
\]
for large \(L\), since \(h\ge3/4\) and \(Z_H=1+o(1)\). The two constant coefficients equal one. Fourier orthogonality now makes the two diagonal kernels \(g_H(x+x')\), \(g_H(y+y')\) and the off-diagonal kernel \(h_c(x+y)\) a positive block form. On each character the block has diagonal coefficient \(\widehat g_H\) and off-diagonal coefficient \(\widehat h_c\), so both eigenvalues are nonnegative.

The diagonal forms meet the required upper cuts. For \(U,V\subset H\) of product mass at least \(e^{-P}\), take their normalized indicator densities \(f_U,f_V\). The binary noise inequality from the earlier note, applied after averaging outside the independent coordinates, gives
\[
 \mathbb E f_U(x)g_{\rm ind}(x+y)f_V(y)
 \le \|f_U\|_{1+u}\|f_V\|_{1+u}
 \le e^{uP}.
\]
The first inequality is the noise inequality on each side with multiplier \(\sqrt u\), followed by Cauchy–Schwarz. Thus \(g_H\) has upper relative cut factor \(e^{O(Bu)+uP}=1+o(1)\) for every fixed polynomial \(P\) in \(L\).

The same statement extends to the indicator realization in the earlier note. Choose its Fourier approximation budget with \(B\ge P\), which is allowed while all budgets remain polynomial. Normalization of each empirical slice changes each coefficient from that of \(h_c\) by at most \(b_0=O(e^{-2B}/m^2)\). Replace the diagonal kernel by \((g_H+b_0|H|1_{\{0\}})/(1+b_0)\) and use off-diagonal \(s_{XY}/(1+b_0)\). The atom adds \(b_0\) at every Fourier character before normalization, so the block remains positive. Its relative cut cost is at most \(b_0 e^{P/2}=o(1)\) because the atom kernel has uniform marginals. Both adjacent reference kernels in this example are identically one, so the adjacent caps are available. This verifies the hypotheses of the positive comparison about the reference, including absolute off-diagonal scaling \(1/(1+b_0)\).

## Uniform upper graph moments

Let \(D\) be a simple bipartite graph with \(e\) edges and let \(t_D(k)\) be the moment of the kernel \(k(x+y)\) over independent uniform vertex labels in \(H\). For any fixed polynomial bound \(E\) on \(e\),
\[
 t_D(h_c)\le t_D(g_H)
 \le e^{O(eBu)}
        \exp\!\left(O(m(eu)^4 e^{eu})\right)=1+o(1),
 \tag{1}
\]
uniformly on the slices and graphs. To see the first inequality, expand each edge in characters. The surviving terms are those for which the product of characters at every vertex equals the trivial character. Bound each product by its absolute value and use the Fourier domination above. The second inequality uses \(g_H\le e^{O(Bu)}g_{\rm ind}\) and the independence of the coordinates in \(g_{\rm ind}\). For one bit, expanding the product over edges gives \(\sum_{F\subseteq E(D):\,\deg_F(v)\ {\rm even}\ \forall v}u^{|F|}\). A nonempty even subgraph of a simple bipartite graph contains at least four edges. Its total contribution is at most \(\sum_{k\ge4}\binom ek u^k\le(eu)^4 e^{eu}\). There are at most \(m\) independent bits. Since \(u=O(m^{-1/2})\), all the displayed errors tend to zero at polynomial \(B,E\).

The Bernoulli support realization can preserve (1) over the same collection of graphs. Fix \(L,B,E\) and let the ambient binary dimension \(N\) tend to infinity. On one slice of size \(n_H\) put \(\tilde h(v)=\beta^{-1}1_T(c+v)\), where \(\beta=e^{-L}\). For any graph with \(1\le e\le E\), two distinct edge sums coincide with probability \(1/n_H\) under independent vertex labels, since their difference includes at least one vertex label occurring once. Away from the union of these collisions, the expectation of the product over \(T\) equals the product of the means \(h(c+v)\). On the collisions both products are bounded by \(\beta^{-e}\) for sufficiently large \(L\). Hence the expectation of \(t_D(\tilde h)\) differs from the unnormalized smooth moment by at most \(2\binom e2\beta^{-e}/n_H\).

Changing one inclusion bit on the slice affects the integrand only when at least one edge sum uses that label, an event of vertex-label measure at most \(e/n_H\). The bounded-difference bound for the independent inclusions is therefore
\[
 \Pr\!\left(\left|t_D(\tilde h)-\mathbb E t_D(\tilde h)\right|>\epsilon\right)
 \le 2\exp\!\left(-2\epsilon^2 n_H\beta^{2e}/e^2\right).
\]
This follows by exposing the bits one at a time and applying the bounded exponential-moment inequality to the conditional martingale differences, whose conditional ranges have length at most \(e\beta^{-e}/n_H\). There are at most \((\lfloor B\rfloor+1)2^{(N+1)\lfloor B\rfloor}\) affine slices, by choosing defining forms and their values. After deleting isolated vertices there are at most \((E+1)^2 2^{E^2}\) labeled bipartite graphs with at most \(E\) edges. Since \(n_H\ge 2^{N-\lfloor B\rfloor}\), a union bound succeeds for any desired \(\epsilon>0\) when \(N\) is large at fixed \(L,B,E\). One may impose at the same time the Fourier coefficient event from the earlier construction. That event bounds \(|\mathbb E_H\tilde h-\mathbb E_H h(c+\cdot)|\) by \(e^{-2B}/m^2\), so normalizing raises a moment with \(e\le E\) by at most \(1+o(1)\) relative to the smooth normalization. Taking \(\epsilon=o(1)\) in \(L\) proves uniform upper \(1+o(1)\) for the indicator construction as well. Tripartite moments reduce to the \(XY\) subgraph since both pairs incident to the sum have kernel one.

## Signed error with genuine adjacent marginals

The upper moments in (1) alone cannot give the absolute error used by the first padded comparison in [CapFreeMoments.md](../next_sparse/CapFreeMoments.md). This can be tested using adjacent kernels of a single additive law with the same marginals. Work on a smooth affine slice. The lower bound for the sum of first-order coefficients in the earlier note gives a character \(\chi\) with \(|\widehat h_c(\chi)|\gtrsim m^{-1/2}\). Write \(e_0\) for its sign. Enlarge the auxiliary dimension in the construction so that there are three characters \(\theta_X,\theta_Y,\eta\) independent modulo the span of the restricted active characters on every slice. Set
\[
 p(x)=\theta_X(x)1_{\{\chi(x)=1\}},\qquad
 q(y)=\theta_Y(y)1_{\{\chi(y)=e_0\}}.
\]
Define the additive law \(M\) by the relative density
\[
 \frac{dM}{dS}=(1+p(X)\eta(Z))(1+q(Y)\eta(Z)).
\]
The factor lies in \([0,4]\). Conditionally on \(X=x\) under \(S\), the variable \(Z\) has density \(h_c\) and \(Y=Z-x\). The mean-zero bit \(\eta\) eliminates the two linear terms in the product and the independent bit \(\theta_Y\) eliminates their product. Thus the conditional density integrates to one. The same holds conditionally on \(Y\). Conditionally on \(Z\), the first role is uniform and the other role is determined by it. The linear terms have mean zero and the product has mean zero by independence of \(\theta_X\) and \(\theta_Y\) from each other and from \(\chi\). This proves that \(M\) is a probability law and has the same three marginals as \(S\).

The reference adjacent pairs are independent, so the adjacent pair kernels of \(M\) are already normalized row profiles. For fixed \(x,y\), write \(P(z)=q(z-x)\) and \(Q(z)=p(z-y)\). The two centered adjacent profiles are
\[
 \eta(z)(p(x)+P(z))+p(x)P(z),\qquad
 \eta(z)(Q(z)+q(y))+Q(z)q(y).
\]
Averaging the product over \(Z\), all terms linear in \(\eta\) vanish, and \(\mathbb E P=\mathbb E Q=\mathbb E PQ=0\) by the other two spare bits. Thus the centered cross-codegree is \(C(x,y)=p(x)q(y)\). For every even \(k\), \(C^k\) is the indicator of \(\{chi(x)=1,\chi(y)=e_0\}\), so
\[
 \mathbb E_{x,y}(h_c(x+y)-1)C(x,y)^k
    = |\widehat h_c(\chi)|/4\gtrsim m^{-1/2}.
\]
For \(k\asymp L\) this exceeds \(4^{-k}\), even though all polynomial-size upper graph moments are \(1+o(1)\). Both the reference and the tilt likelihoods in this calculation have absolute caps.

The same failure at \(k\asymp L\) can be arranged with an actual relative \(L^2\) norm of order \(e^L\). Tensor this example with a binary space of size \(N_0=e^{2L+O(1)}\) and even dimension. Keep its reference uniform on the additive plane, and use tilt uniform on \(Y=JX\), with both \(J\) and \(I+J\) invertible. Such a \(J\) is the direct sum of the two-dimensional maps with characteristic polynomial \(t^2+t+1\). This tilt has all three marginals uniform and likelihood \(N_0\) on the line, so the new relative \(L^2\) norm is multiplied by \(\sqrt{N_0}\). The extra factor leaves all simple reference moments unchanged. Its adjacent uncentered cross-codegree is \(N_0\) on a row-pair set of product mass \(1/N_0\) and zero elsewhere. Hence the centered cross-codegree after tensoring is \(N_0(1+C)-1\) on that set and \(-1\) elsewhere. On the base character rectangle, \(C\) takes the two signs equally after conditioning on the active bits. The signed discrepancy is therefore
\[
 \frac{|\widehat h_c(\chi)|}{4N_0}
   \left[\tfrac12((2N_0-1)^k+1)-(N_0-1)^k\right].
\]
The bracket is at least \((2N_0-1)^k/4\) for even \(k\ge2\), since \((N_0-1)/(2N_0-1)\le1/2\). The joint likelihood and every adjacent pair likelihood are at most \(4N_0\), so a relative clipping threshold of the size used in the first comparison does not remove the profiles.

These examples have genuine corners. They obstruct the original additive signed-error estimate under upper-only graph assumptions. The unweighted cross moment in the smooth example is already \(1/4\), and the positive block comparison remains available on its reference. A transfer formulated directly as a relative estimate has a different conclusion.
