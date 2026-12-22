# Same-law Cayley repair from an explicit spectral gap

Let \(U\) be uniform on \(x+y=z\) in a finite abelian group \(G\), and let \(S\) be in the product-law closure. Suppose the first two marginal densities of \(S\) are in \([1-\epsilon,1+\epsilon]\). Let \(t=|G|S_Z\) and let \(R\) use \(Z\sim S_Z\) and \(X\) uniform independently of \(Z\). Write

\[
d=1-\max_{\chi\ne1}|\widehat t(\chi)|.
\]

If the character set in this maximum is empty, use \(d=1\). For \(d>0\) and \(\epsilon\le d/100\), there is an \(S_i\)-centered log factor \(\phi_i\) on each marginal support and a constant \(Z_0\) such that

\[
\frac{dS}{dR}=\frac{\exp(\sum_i\phi_i)}{Z_0},\quad
\sum_i\|\phi_i\|_{L^1(S_i)}\le 1600\epsilon/d^2,\quad
0\le-\log Z_0\le 6400\epsilon^2/d^2.
\tag{1}
\]

For any law \(M\) with the same marginals and any \(\alpha>0\), there is a product cut \(T\) with both \(M(T^c),S(T^c)\le4800\epsilon/(\alpha d^2)\), and

\[
-\alpha\le \log(dS/dR)\le \alpha+6400\epsilon^2/d^2\qquad\text{on }T.
\tag{2}
\]

This only needs a positive spectral gap, with the error tolerance depending explicitly on that gap. [IndicatorOptimum.md](IndicatorOptimum.md) shows the loss cannot be replaced by a modulus depending only on \(\epsilon\) uniformly over all third marginals, even at actual unweighted optimizers.

One can replace \(d\) throughout by the cut expansion

\[
\kappa=\min\left(1,\inf_{0<\pi(B)<1}
\frac{R_{XY}(\text{edge crosses }B)}{2\pi(B)(1-\pi(B))}\right),
\]

where \(\pi\) is uniform on the disjoint union of the two roles. The spectral calculation gives \(\kappa\ge d\), and every subsequent estimate uses the cut inequality. In particular (1) and Pinsker give \(\|S-R\|_{\rm TV}\le\sqrt{3200}\,\epsilon/\kappa\) under the corresponding expansion hypothesis. In the cyclic example before lifting, the two principal colors give one alternating cycle on \(2n\) vertices and equal edge weights. Its expansion is \(2/n\), since every nontrivial cut crosses at least two edges and a balanced arc attains two. The positive perturbation changes the expansion to \((2+o(1))/n\) by its exponentially small off-cycle mass. The marginals have \(O(1/n)\) defect and testing \(E\) bounds the total variation distance below by a fixed constant.

## A bipartite coarea estimate

Consider the \(XY\) conditional Markov chain of \(R\) on the disjoint union of the two roles, with uniform stationary distribution \(\pi\), each role of mass \(1/2\). On functions centered separately in each role, its cross term is bounded by \(1-d\) times the product of the two \(L^2\) norms. This follows by Fourier expansion since the conditional operator is convolution by \(t\) composed with reflection. For functions centered only under \(\pi\), the means on the two roles are opposite and contribute a nonpositive term to the quadratic form of the Markov operator. The quadratic form on all \(\pi\)-centered functions is consequently bounded above by \(1-d\) times the squared \(L^2(\pi)\) norm. For any cut \(B\) in the union of roles the probability that an \(R_{XY}\) edge crosses it is at least \(2d\pi(B)(1-\pi(B))\), by applying this gap inequality to the centered indicator and using the Dirichlet form identity.

Take \(H=f_X\) on the first role and \(H=-f_Y\) on the second, where the two functions are separately centered under the respective \(R\) marginals. Integrating the cut bound over its level sets gives

\[
\mathbb E_R|f_X+f_Y|\ge
d\mathbb E_{\pi\times\pi}|H-H'|
\ge \tfrac d2(\|f_X\|_1+\|f_Y\|_1).
\]

The last step conditions on \(H\) and uses the zero \(\pi\)-mean of \(H'\). Further, for any centered \(f_Z\), since both \(X,Y\) are uniform conditional on \(Z\), \(\mathbb E_R|f_X+f_Y+f_Z|\ge\|f_Z\|_1\). By the triangle inequality it is also at least \(\frac12\mathbb E_R|f_X+f_Y|\). Combining yields

\[
\mathbb E_R|f_X+f_Y+f_Z|\ge \tfrac d5\sum_i\|f_i\|_{L^1(R_i)}.
\tag{3}
\]

## Repair and escort tail

For an ordinary positive factorization on the marginal supports, write \(g=\sum_i\phi_i\) with the logs centered under \(S_i\), so \(S/R=e^g/Z_0\). Put \(A_1=\sum_i\|\phi_i\|_{L^1(S_i)}\). The comparison of the first two marginals gives \(\sum_i|\mathbb E_R\phi_i|\le2\epsilon A_1\), while their total \(L^1(R_i)\) norm is at least \((1-\epsilon)A_1\). Center each under \(R_i\) to apply (3). It gives

\[
\mathbb E_R g_+
\ge [d(1-3\epsilon)/10-2\epsilon]A_1
\ge dA_1/20
\]

for \(\epsilon\le d/80\). Centering under \(S_i\) gives \(D(S\Vert R)=-\log Z_0\), so \(Z_0\le1\). By \(e^u\ge1+u+u_+^2/2\) and Jensen,

\[
1\ge Z_0\ge1-2\epsilon A_1+d^2 A_1^2/800.
\]

This gives \(A_1\le1600\epsilon/d^2\) and \(Z_0\ge1-3200\epsilon^2/d^2\ge1/2\), hence (1). Taking the cut where all \(|\phi_i|\le\alpha/3\) proves (2) by the common marginals and Markov's inequality.

For a closure law, restrict its product approximants to the support of the third marginal, perturb remaining zero factors to positivity, and normalize. Use each approximant's own Cayley law. Its first two pointwise errors and spectral gap converge to the corresponding parameters for \(S\), so eventually the proof with tolerance \(d/80\) applies under the stated \(d/100\) hypothesis. For a given finite group, (1) bounds each centered log factor pointwise because the marginal atoms on these supports have positive limits. Extract a convergent subsequence and pass (1) to the limit.

Now let \(S,M\) be the optimizer and tilt for the unweighted potential \(\mathbb E_U1_A f^{1-\theta}\), of value \(F\ge\delta=U(A)\), \(f=dS/dU\). Suppose the input third fiber density \(p(z)=U(A\mid Z=z)\) obeys \(p(z)\le(1+\epsilon_{\rm in})\delta\). In fact any product cut \(T\) with \(dS/dR\le e^\ell\) there gives, for \(L>0\) and \(B=\{z:t(z)>L\}\),

\[
\left[1-(1+\epsilon_{\rm in})e^{(1-\theta)\ell} L^{-\theta}\right]S_Z(B)
\ \le\ M(T^c\cap\{Z\in B\}).
\tag{4}
\]

Indeed \(F M(T\cap\{Z\in B\})\le e^{(1-\theta)\ell}\mathbb E_{U_Z}1_B p(z)t^{1-\theta}\), and the expectation is bounded by \((1+\epsilon_{\rm in})\delta L^{-\theta}S_Z(B)\). Substitute \(M_Z=S_Z\) and \(F\ge\delta\). Combining (2) with (4) bounds the third marginal's upper tail using the mass trimmed from this tilt.

If the first two actual marginals are exactly uniform, \(S=R\) holds with no spectral condition. To see this in the closure, for positive product approximants \(f_j\) equality of all three marginals gives \(\mathbb E_R\log f_j=\mathbb E_S\log f_j\to D(S\Vert U)\). Nonnegative \(D(R\Vert f_j U)\) implies \(D(R\Vert U)\ge D(S\Vert U)\). Since \(dR/dU=t(Z)\), one has \(D(S\Vert U)=D(S\Vert R)+D(R\Vert U)\), forcing equality. At the optimum the escort identity \(F t(z)^\theta=p(z)\) then holds pointwise whenever \(t(z)>0\), giving \(t(z)\le(1+\epsilon_{\rm in})^{1/\theta}\).

## Third support in a proper coset

An ambient spectral gap of zero from exact disconnectedness can be handled with a change in constants. Fix \(z_0\in\operatorname{supp}S_Z\) and let \(H\) be generated by \(\operatorname{supp}S_Z-z_0\). Write \(d_H\) for the spectral gap on \(H\) of the \(Z-z_0\) law, using \(d_H=1\) if \(H=\{0\}\). The gap is positive because a character of modulus-one expectation is constant on the generating support, with value one at zero. On \(Y'=z_0-Y\) each \(R\)-edge joins two vertices in the same \(H\)-coset \(J\). The choice \(J\) is uniform independently of \(Z\).

For ordinary centered log factors \(g=\phi_X+\phi_Y+\phi_Z\), subtract from each \(X,Y\) factor its \(R\)-conditional mean given \(J\), leaving \(u_X,u_Y\), and write \(C(J)\) for the sum of those two means. Then \(\mathbb E_R[g\mid J,Z]=C(J)+\phi_Z(Z)\). This gives \(\|C+\phi_Z\|_1\le\|g\|_1\) and \(\|u_X+u_Y\|_1\le2\|g\|_1\). Conditioning further and using independence gives \(\|C\|_1\le\|g\|_1\) and \(\|\phi_Z\|_1\le2\|g\|_1\). The component version of the bipartite coarea estimate gives \(\|u_X\|_1+\|u_Y\|_1\le4\|g\|_1/d_H\). Therefore the factors \(u_X+C/2,u_Y+C/2,\phi_Z\) have unchanged sum on the support of \(R\) and total \(L^1(R_i)\) norm at most \((4/d_H+3)\|g\|_1\). Centering each under \(S_i\) leaves the sum unchanged since \(\mathbb E_Sg=0\).

For \(\epsilon\le d_H/300\), the centered factors now have total \(L^1(S_i)\) norm \(A_1\le15\|g\|_1/d_H\). This uses the \(1+\epsilon\) marginal upper bounds and the factor of at most 2 for recentering. Again \(|\mathbb E_Rg|\le2\epsilon A_1\), so \(\mathbb E_Rg_+\ge d_H A_1/40\). The same exponential argument gives \(A_1\le6400\epsilon/d_H^2\) and \(-\log Z_0\le25600\epsilon^2/d_H^2\). For closure laws pass to the limit using the exact third support and \(\epsilon\le d_H/400\) to give slack. The conclusions (2) and (4) follow with the modified constants. Thus characters that merely detect a proper coset supporting \(Z\) need not contribute to the gap loss.
