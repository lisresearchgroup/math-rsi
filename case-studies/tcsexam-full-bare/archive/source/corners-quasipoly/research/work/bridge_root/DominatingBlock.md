# Dominating positive blocks can require inverse-tilt logarithmic loss

This upgrades the [exact Cayley block obstruction](../next_root/BlockEnvelope.md) to a nonnegative off-diagonal dominating a fraction of the reference. Its precision requirement differs from the [optional-edge majorant obstruction](../next_sparse/MajorantObstruction.md). The construction contains corners.

Let \(a\to\infty\), \(m=\lceil e^{\sqrt a}\rceil\), and \(r\) be an even integer of order \(a\). On \((\mathbb F_2^r)^m\), with optional additional free coordinates, put \(q_i(u,v)=(-1)^{u\cdot v}\) in block \(i\), where both vectors have \(r/2\) coordinates. Every Fourier coefficient of this sign has magnitude \(\gamma=2^{-r/2}\), and its mean is \(\gamma\), by summing in \(v\) first. Choose \(B=a^C\), \(C>1\) fixed, and \(\beta=\sqrt{B/m}\). Use the probability density \(f=\prod_i (1+\beta q_i)/(1+\beta\gamma)\).

The kernel \(f(x+y)\) has upper factor \(1+o(1)\) on every rectangle of product mass at least \(\exp(-\operatorname{poly}(a))\), for any fixed polynomial. One block factor \(f_i\) is within \(O(\beta)\) of 1, and \(f_i(x_i+y_i)\) has uniform marginals. For probability densities \(u,v\), expansion of the centered terms bounds its bilinear integral by \(1+O(\beta)\|u-1\|_1\|v-1\|_1\). Pinsker bounds this by \(\exp(O(\beta)(D(u\|1)+D(v\|1)))\). Convexity of the log power integral gives \(D(u\|1)\le p\log\|u\|_p/(p-1)\). Take \(p=1+C_0\beta\) with large absolute \(C_0\). The bilinear bound is then \(\|u\|_p\|v\|_p\) and holds by homogeneity for general nonnegative functions. The positive \(L^p\)-to-\(L^{p'}\) operators tensorize by mixed-norm Minkowski: apply the bound in one coordinate, interchange \(L^p\) and \(L^{p'}\) in the mixed norm, and repeat. On normalized indicators the resulting bound is \(\exp(O(\beta\log(1/\tau)))\) for product mass \(\tau\).

In an affine restriction of codimension \(t\le\operatorname{poly}(a)\), choose \(t\) pivot bits. At most \(t\) blocks touch a pivot. The others are complete independent free-coordinate blocks, and the touched factors tilt this product by \(1+O(t\beta)\) pointwise, including after normalization. Hence the same upper cuts hold uniformly in those slices. If \(m'\ge m-t\) is the number of complete blocks and \(S_*=\sum_{i\ {\rm complete}}q_i\), then the slice law of \(f\) gives \(S_*\ge m'\beta/2\) with probability tending to one; on the complete blocks the original bias is \((\beta+\gamma)/(1+\beta\gamma)\).

Truncate the global \(f\) to \(\min(f,\exp(C_1B))\), then normalize. This removes \(O(e^{-c_1B})\) mass in each slice for sufficiently large absolute \(C_1\). Indeed
\[
 \log f=m\big(\tfrac12\log(1-\beta^2)-\log(1+\beta\gamma)\big)
           +\operatorname{arctanh}(\beta)\sum_i q_i.
\]
The touched signs contribute at most \(t\), and the remaining independent biased signs have a Hoeffding tail. The conditional tilt \(1+O(t\beta)\) only changes that tail by a factor \(1+o(1)\). Truncation changes the upper cut comparison by at most its conditional renormalization, \(1+O(e^{-c_1B})\). The event \(S_*\ge m'\beta/2\) still has probability at least \(1/2\).

## A moment test for any dominating cross kernel

In one localized binary group, let the off-diagonal \(k\) of a positive semidefinite block dominate \(c f_{\rm slice}(x+y)\), where \(f_{\rm slice}\) is the normalized truncated density, and let both self kernels be probability densities with the uniform coordinate marginals. Averaging by simultaneous translations preserves positivity, domination and the two upper-cut bounds. The cross kernel then has the form \(K(x+y)\). Write the averaged self coefficients as \(u_\xi,v_\xi\). Testing on one character gives \(u_\xi,v_\xi\ge0\), \(u_\xi v_\xi\ge|\widehat K(\xi)|^2\), and testing on constants gives \(\mathbb E K\le1\).

For any set \(J\) of complete blocks let \(L_J\) span their \(r|J|\) characters in the dual of the slice subgroup. If the self upper factors are \(1+\epsilon\) on the rectangle \(L_J^\perp\times L_J^\perp\), their normalized integrals are \(1+\sum_{\xi\in L_J\setminus\{0\}}u_\xi\) and its counterpart for \(v\). Domination of the absolute Fourier coefficients by half their sum implies
\[
 \sum_{\xi\in L_J\setminus\{0\}}|\widehat K(\xi)|\le\epsilon .
\]
The product of the \(q_i\) for \(i\in J\) has Fourier magnitudes \(\gamma^{|J|}\) on this whole dual block, and mean \(\gamma^{|J|}\). Its expectation against \(K\) is at most \((1+\epsilon)\gamma^{|J|}\). This bound also holds for the empty product. Expand \(S_*^{2q}\) as a sum of products of signs and reduce powers using \(q_i^2=1\). If the rectangle bound is available for all \(|J|\le2q\), it follows that
\[
 \mathbb E_K(S_* /\sqrt{m'})^{2q}
 \le (1+\epsilon)\mathbb E_{\rm uniform}(S_* /\sqrt{m'})^{2q}
 \le (1+\epsilon)(C_2q)^q
\]
for an absolute \(C_2\), since the independent signs have subgaussian centered moments and \(\sqrt{m'}\gamma=o(1)\). On the other hand the bias event gives a lower bound \(c(B/8)^q/2\) for large \(a\). Take \(q=\lceil\log(8/c)\rceil\). For any fixed \(\epsilon\le1\), this is a contradiction if \(B\ge C_3q\) for a sufficiently large absolute \(C_3\). The required rectangles have product mass at least \(2^{-4rq}\), so logarithmic cut scale \(O(a(1+\log(1/c)))\) suffices.

Thus at this test scale any dominating block has \(\log(1/c)=\Omega(B)\). Since the caller uses tests with logarithmic scale quadratic in \(a+\log(1/c)\), the obstruction applies to the polynomial-cost proposed blocks with \(B\) above that cost. This conclusion uses domination and is stronger than the exact off-diagonal comparison.

## Indicator realization and reference-law scope

Select \(T\) independently with point probabilities \(e^{-(C_1+1)B}\) times the normalized truncated density. On every slice of polynomially bounded codimension record the deviations for each character and for the event \(S_*\ge m'\beta/2\) using a fixed pivot parametrization. For total dimension \(D\), normalized indicator error \(2^{-D/4}\) on each test has failure probability \(\le2\exp(-c2^{D/2-t})\) by Hoeffding. There are at most \(2^{O(D(t+1))}\) tests up to the stated codimension bound. After normalizing by the density of \(T\) in the slice, the errors are at most \(O(e^{(C_1+1)B}2^{-D/4})\). This is negligible on rectangle tests of any fixed polynomial logarithmic scale by Parseval and Cauchy--Schwarz, and preserves the biased sign event mass at least \(1/2\) by taking the initial lower bound with slack. The normalized indicator of the actual mask \(T\) now works in the preceding block obstruction.

For \(A=\{(x,y):x+y\in T\}\), the uniform law on \(A\) attains the global factor optimum by Hölder, without any corner-free assumption. Both adjacent pair kernels are exactly 1 when the sum-coupled pair is omitted. The same facts hold in compatible affine slices. Its input log deficit is of order \(B\). The [two-cell construction](../next_sparse/MajorantObstruction.md) can instead put it next to a density \(e^{-a}\) small-optimum companion, taking \(\theta\) of order \(a/B\), to make this the principal component of a global factor optimum of deficit \(a+O(1)\). In the principal block the marginal weights are uniform times the shared component mass \(\lambda_0\to1\). For a global proposed block form, restrict its test functions to that component. The self kernel means there are at most \(1/\lambda_0\) and at least \((2\lambda_0-1)/\lambda_0^2\) by the fixed full marginals. The same Fourier rectangle test gives combined nontrivial mass \(O(\epsilon+1-\lambda_0)\), while the cross dominates \(c/\lambda_0\) times the principal reference. This proves the same lower logarithmic loss for such a global envelope. A localization that discards the principal component is outside that global construction.
