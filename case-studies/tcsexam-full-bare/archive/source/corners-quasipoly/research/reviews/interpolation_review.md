# Interpolated potential and the same-reference corner test

The stationarity, entropy and compatible restriction formulas check. The compatible gain also controls the joint reference quotient law. At the choice \(\Delta=r-1\), the entropy budget gives a relative \(L^2\) bound independent of inverse tilt. This permits the cap-free corner test to use the original reference marginal spaces even when the tilt marginals differ. The required upper rectangle mixing follows from the simple reference moments at a slightly tighter precision.

## Normalization and compatible quotient gain

Write \(\mu_i=M_i\), \(\sigma_i=S_i\), \(p=\lambda/r\), \(q=\Delta/r\), \(\tau=1-(3-\lambda)/(2r)\), and \(L=\log(1/\delta)\). Let \(N=\sum_A (\prod_i a_i)^{1/r}\). Since \(r>1\), Hölder gives \(N\le |A|^{1-1/r}C_a^{1/r}\), so the extension by zero at \(C_a=0\) is continuous. At a positive maximum, an entry's logarithmic derivative under role normalization is \((\mu_i-\lambda\sigma_i-\Delta a_i)/r\). A zero entry forces both marginals to vanish at that entry. Hence \(\mu_i=\lambda\sigma_i+\Delta a_i\), and \(\|\mu_i-\sigma_i\|_{\rm TV}\le\Delta\). [Interpolated potential](../work/poly_resume/InterpolatedPotential.md)

Taking logs of the tilt formula gives \(\log N=H(M)-r^{-1}\sum_i(H(\mu_i)+D_i)\), where \(D_i=D(\mu_i\|a_i)\). The reference factorization gives
\[
 \log(nC_a)=D(M\|S)+E/2-\tfrac12\sum_{i<j}I_{ij}-\sum_iD_i,
 \qquad E=2\log n-H(M).
\]
Here \(2\sum_i H(\mu_i)=3H(M)+\sum_{i<j}I_{ij}\) because each additive pair determines the triple. Thus
\[
 -\log F_*=\tau E+q\bigl(\tfrac12\sum_{i<j}I_{ij}+\sum_iD_i\bigr)+pD(M\|S)
 \le L.
\]
For a product cut \(B\) with \(M(B)>0\), multiplying factors by the role indicators and renormalizing changes the objective by \(M(B)/(S(B)^p\prod_i a_i(B_i)^q)\). This gives the same-group cut inequality. On a translated compatible coset cell in a subgroup of index \(K\), the conditioned factors instead give at least that ratio times \(K^{2\tau}F_*\), since the new additive normalizer is \(C_aS(B)/\prod_i a_i(B_i)\). Zero-tilt cells can be ignored when selecting the gain.

There is an additional term in the quotient gain. For the compatible cells let \(W_B=\prod_i v_i(B_i)^{q/(1-p)}\), where \(v_i\) are the quotient laws of the factors. Put \(T_Q(B)=W_B/\sum_C W_C\) and let \(S_Q\) denote the quotient pair law. Its support lies in that of \(T_Q\). The identity
\[
 \sum_B S(B)^p\prod_i v_i(B_i)^q
 =\left(\sum_B W_B\right)^{1-p}\exp\!\bigl(-(1-p)D_p(S_Q\|T_Q)\bigr)
\]
retains the full Hölder loss. Critical Young bounds the first factor by
\(K^{2\tau}\exp[-\tfrac23(1-p)(1-s)\sum_iD_s(v_i\|U_Q)]\), with \(s=3q/(2(1-p))<1\). Indeed its exponent of \(K\) is \(2(1-p)(1-s)=2-2p-3q=2\tau\). Since the cells partition \(M\), some child has log gain at least
\[
 (1-p)D_p(S_Q\|T_Q)
   +\tfrac23(1-p)(1-s)\sum_iD_s(v_i\|U_Q).
\]
The product-norm calculation itself also checks. At \(\lambda=0\) the stationarity and entropy formulas reduce to its identities after substituting \(E=\tfrac23(\sum_iD(\mu_i\|U_G))+\tfrac13\sum I_{ij}\). Its graph triangle formula uses that each supported pair determines one additive point and that corner-freeness excludes nonadditive triangles. [Product-norm potential](../work/poly_resume/CriticalFactorPotential.md)

When \(\Delta=r-1\le 1/3\), one has \(1-p=2q\), \(s=3/4\), and \(p\ge 1/2\). If every child on this quotient has log gain at most \(g\), then \(D_p(S_Q\|T_Q)\le g/(2q)\) and \(\sum_iD_{3/4}(v_i\|U_Q)\le3g/q\). The density of \(T_Q\) is the normalization of the additive product of \(u_i=\sqrt{K v_i}\). Each \(\|u_i\|_{3/2}\le1\) in uniform measure, and \(\|u_i-1\|_{3/2}\le\|u_i-1\|_2\le D_{3/4}(v_i\|U_Q)^{1/2}\) by Hellinger distance and Rényi monotonicity. Telescoping the three factors and using critical Young therefore bounds the \(L^1\) distance of the unnormalized product from 1 by \(3\sqrt{g/q}\). Its normalization has total variation from \(U_{Q^2}\) at most this same bound. Hellinger distance also gives \(\|S_Q-T_Q\|_{\rm TV}\le\sqrt{g/(2q)}\). In particular the reference joint quotient and all actual reference and tilt marginal quotients are \(O(\sqrt{g/q})\) from uniform in total variation. The tilt conclusion uses the mixed marginal identity on the quotient.

## Relative second moment and actual caps on retained edges

Continue with \(\Delta=r-1\) and \(\Delta\le1/3\), so \(\tau=q/2\). The entropy identity yields
\[
 -L\le q\log(nC_a)\le L.
\]
For the upper bound use \(q\le p\) and \(qE/2=\tau E\). For the lower bound retain the two negative entropy contributions. The tilt is
\[
 M=1_A S^{1/r}/Z,\qquad
 Z=F_* n^{2\tau} C_a^{-q}.
\]
Since \(r<2\), concavity of the power \(2/r-1\), on the positive atoms of \(S\) in \(A\), gives
\[
 \left\|\frac{dM}{dS}\right\|_2
 \le \frac{|A|^{1-1/r}}{Z}
 = \delta^{1-1/r}F_*^{-1}(nC_a)^q
 \le e^{2L}.
\]
This estimate has no factor of \(1/q\) in its logarithm.
A given upper bound on \(-\log F_*\) can replace \(L\) here and in the subsequent estimates, since \(\delta^{1-1/r}\le1\). In a sequence of nondecreasing compatible potentials, the original \(L\) therefore serves on every reoptimized cell.

Fix \(\eta=10^{-6}\) and \(\xi=\eta/8\). Choose \(\Delta\le \eta/[24(1+1/\xi)]\). For every role define its retained vertices by
\[
 \mu_i(v)\le(1+\xi)\sigma_i(v),\qquad n\mu_i(v)\le e^J,
 \qquad J=8(L/\tau+1)/\eta .
\]
The first condition costs \(\mu_i\)-mass at most \((1+1/\xi)\Delta\), by the positive part of \(\mu_i-\sigma_i\). The second costs at most \(\eta/8\). For this, \(D(\mu_i\|U_G)\le E\le L/\tau\), and the negative tail of \(\log(n\mu_i)\) at \(-u\) under \(\mu_i\) is at most \(e^{-u}\), so the mean of its positive part is at most \(L/\tau+1\).

Set \(K_0=8\eta^{-1} e^{4L}\) and let \(M_0\) be \((1+\xi)^{-1}M\) restricted to retained vertices in all roles and to \(dM/dS\le K_0\). The relative second moment bounds the loss of the latter cut by \(\eta/8\). Combining the losses and scaling gives \(M_0(G^2)\ge1-\eta\), \((M_0)_i\le\sigma_i\) pointwise and \(M_0\le K_0S\). For \(P_{ij}=\sigma_i\otimes\sigma_j\), the pair kernels \(f_{ij}=d(M_0)_{ij}/dP_{ij}\) have row and column integrals at most one, and \(f_{ij}\le K_0s_{ij}\) for \(s_{ij}=dS_{ij}/dP_{ij}\).

There is also an absolute upper bound on both kernels on retained edges. By stationarity \(a_i\le (1+\xi/\Delta)\sigma_i\) on retained vertices, and \(n\sigma_i\le e^J/\lambda\) there. Hence on a retained additive point
\[
 s_{ij}(x_i,x_j)\le
 \frac{(1+\xi/\Delta)^3 e^J}{\lambda nC_a}.
\]
The logarithm of this bound, also after multiplying by \(K_0\), is \(O((1+L)/q)\). This scale can handle diagonal size by increasing \(n\). In a cut argument with logarithmic cost proportional to \((1+L)\log\|s_{ij}\|_\infty\), this bound allows the cut penalty \(q\log(1/P_{ij}(B))\) to be of order \((1+L)^2\) even as \(q\) tends to zero. The reference moment argument gives a way to avoid that loss.

## Conditional triangle comparison with the original reference

Use the simple moment graphs and upper moment bounds of the cap-free rectangle test, computed on the \(\sigma_i\) spaces with kernels \(s_{ij}\). Take its relative \(L^2\) parameter \(\delta'=e^{-2L}\) and use \(K_0\) in place of its clipping height. Its moment precision and rectangle threshold \(t\) then have \(\log(1/\varepsilon)\) and \(\log(1/t)\) of order \(O((1+L)^3)\). [Cap-free rectangle test](../work/next_sparse/CapFreeTriangle.md)

- For corner-free \(A\), every tripartite triangle of the support of the three \(f_{ij}\) is an additive point in the support of \(M_0\). Indeed a triangle \((x,y,z)\) gives the three occupied points \((x,y),(x,z-x),(z-y,y)\), with common step \(z-x-y\). Each pair determines the unique point once the step is zero.
- Write \(b(u)=S(u)\) on the additive plane. The three \(K_{4,4}\) upper bounds give \(\sum_{u} b(u)^{16}/(\sigma_i(u_i)\sigma_j(u_j))^{12}\le2\) for each pair, from the contribution of repeated labels. Hölder with weights \(1/24\) for the three sums and \(7/8\) for the probability mass \(b\) gives \(\sum_u b(u)^{23/8}/\prod_i\sigma_i(u_i)\le2^{1/8}\). On retained points \(b(u)\le\sigma_Z(u_Z)\le e^J/(\lambda n)\). Therefore the \(f\)-triangle count is at most \(K_0^3\,2^{1/8}(e^J/(\lambda n))^{1/8}\). Make this at most \(1/100\) by imposing \(\log n\ge J+24\log K_0+8\log100+\log(2/\lambda)\).
- Good rows of \(f_{XZ}\), \(f_{YZ}\) have row mass at least \(99/100\). Each bad set has \(\sigma_i\)-mass at most \(100\eta\), since the kernels have upper row integrals one and joint mass at least \(1-\eta\). The two bad sets cost at most \(200\eta\) under \((M_0)_{XY}\). Its mean \(f\)-codegree is the triangle count just bounded, so Markov gives \((M_0)_{XY}\)-mass greater than \(1/2\) on the set of two good rows whose codegree is at most \((99/100)^2/2\). The original relative \(L^2\) bound gives \(S_{XY}\)-mass at least \((\delta')^2/4\) there.
- The signed moment transfer and adaptive cut conversion now apply to the kernels \(f_{ij}\). They use the two preceding witness bounds, upper row and column integrals of the clipped kernels, domination \(f_{ij}\le K_0s_{ij}\), and exact row and column integrals of \(s_{ij}\) on its own marginal spaces. Good rows are normalized and bad rows are replaced by the constant one in their centered profiles. The weighted Hölder step in the adaptive conversion uses a subprobability, which is supplied by the upper row integral of \(f_{ij}\). The conclusion is a rectangle \(B\) on an adjacent pair with \(P_{ij}(B)\ge t\) and \((M_0)_{ij}(B)>(1+\kappa)P_{ij}(B)\), where \(\kappa=10^{-3}\).

Intersect the rectangle sides with the retained vertices and call the result \(B'\). This preserves its \(M_0\)-mass, and the upper marginals imply \(P_{ij}(B')\ge (M_0)_{ij}(B)^2\ge t^2\). If the same reference satisfies \(S_{ij}(B')\le (1+\beta)P_{ij}(B')\) for all adjacent rectangles of product mass at least \(t^2\), the maximizing cut inequality yields
\[
 M_{ij}(B')\le
 (1+\beta)^p(1+\xi/\Delta)^{2q}P_{ij}(B')^{1/r}
 \le e^{\beta+2\xi+q\log(1/t^2)}P_{ij}(B').
\]
Choose \(\beta\le\kappa/4\) and \(q\log(1/t^2)\le\kappa/4\). The last factor is then less than \(1+\kappa\), contradicting the rectangle conclusion and \(M(B')\ge M_0(B')\). Taking \(\Delta\) to be a sufficiently small absolute constant times \((1+L)^{-3}\) pays both this tilt loss and the trimming loss. The diagonal size gate then has order \(O((1+L)^4)\) in \(\log n\).

The adjacent optional \(K_{j+2,2}\) conditions include every optional subgraph of \(K_{2,2}\). Expanding the four factors of \(s_{ij}-1\) in the box moment gives a nonnegative quantity at most \(16\varepsilon\). Two applications of Cauchy–Schwarz then bound \(|S_{ij}(B')-P_{ij}(B')|\) by \((16\varepsilon)^{1/4}\) for every rectangle. Shrinking \(\varepsilon\) to ensure \((16\varepsilon)^{1/4}\le\beta t^2\) gives the needed upper mixing and keeps \(\log(1/\varepsilon)=O((1+L)^3)\).

## Scope after quotient spread

The conditional comparison applies on a reoptimized compatible cell. The marginal mismatch costs fixed mass, and the simple moments are taken on the original reference. A compatible gain controls the reference and tilt quotient laws in total variation, while the conditional comparison requires exponentially precise simple moments on the same reference.

For general factor laws quotient spread leaves a gap at that precision. The weakly biased factor reference \(S(x,y)=h(x+y)/n^2\) uses \(m=\lceil e^{\sqrt L}\rceil\) independent sign coordinates. On every quotient of codimension at most \(B\), the density of \(S_Q\) relative to the uniform quotient plane is the average of \(h\) on the corresponding sum coset. At least \(m-B\) of the restricted signs are independent. The sine of their sum has mean zero by symmetry, and the remaining signs change that mean by \(O(B/\sqrt m)\). Thus this family has joint quotient total variation \(O(B/\sqrt m)\), together with the documented large-cut mixing at polynomial \(B\), while its \(C_4\) moment discrepancy is \(\Omega(1/m)\). This example concerns generic references with corners. Acquiring the stronger input for a corner-free interpolated optimizer, including coverage in general finite abelian groups, remains open. [Weak-bias construction](../work/next_sparse/WeakBiasObstruction.md)
