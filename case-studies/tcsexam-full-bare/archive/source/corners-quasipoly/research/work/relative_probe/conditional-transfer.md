# Weighted reference transfer with controlled pair tails

All notation below is for finite probability spaces. Write δ=|A|/|Ω|, (L=\log(1/δ)), (0<\theta\le1/2), (r=(1-\theta)^{-1}), and (q=1/\theta\). Let (S,M) be the reference and A laws for a product-factor potential, with common marginals \(\mu_i\), and assume (F\ge\delta>0). The argument applies both to actual factors and limits. The only facts about this potential we use are the common marginals, \(\|dM/dS\|_{L^q(S)}\le \delta^{-1}\), and, to obtain a contradiction, the multiplicative optimality inequality on indicators. If \(S\) is a normalized density against the uniform measure on \(\Omega\), then \(dM/dS=1_A S^{-\theta}/F\) when \(S\) is expressed as that density, and hence the norm is exactly \(\delta_S^\theta/F\), where \(\delta_S\le\delta\) is the supported density of A.

Let \(P_{ij}=\mu_i\otimes\mu_j\), \(s_{ij}=dS_{ij}/dP_{ij}\), and \(m_{ij}=dM_{ij}/dP_{ij}\). Ratios at zero denominator can be set to zero. Fix \(\eta=10^{-6}\). The two conditions on the arithmetic reference are, for some \(B_0\ge1\):

1. \(S_{ij}\{s_{ij}>B_0\}\le \eta^2\delta^2/4\) for each coordinate pair.
2. For every pair and product cut \(E\) with \(P_{ij}(E)\ge e^{-T}\), one has \(S_{ij}(E)\le(401/400)P_{ij}(E)\).

Here take \(B=2\eta^{-1}\delta^{-2}B_0\), let \(k\) be the least even integer at least \(\log_2(2B)\), put \(p=8k\), and set \(T=\log 5000+(p+2)\log B\). In particular \(T=O((1+L+\log B_0)^2)\), with no factor involving \(1/\theta\).

## The conclusion

There are pair densities \(a_{ij}\le\min(m_{ij},B)\) retaining at least \(1-\eta\) of each \(M_{ij}\), with the following dichotomy. Either
\[
 \mathbb E_{\mu_1\otimes\mu_2\otimes\mu_3} a_{12}a_{13}a_{23}>1/100,
\]
or some product cut \(E\) satisfies
\[
 P_{ij}(E)\ge e^{-T},\qquad M_{ij}(E)\ge(81/80)P_{ij}(E),\qquad
 S_{ij}(E)\ge e^{-2(T+L)}.
\]
The dichotomy requires condition 1 alone. Under condition 2 and \(\theta T\le1/200\), the cut in the second outcome gives \(M_{ij}(E)/S_{ij}(E)^{1/r}>1\). Consequently, at a global weighted maximum only the triangle outcome is possible. The cut restriction is a multiplicative test with indicators on the selected coordinates and 1 on the third; no more general form of optimality is required for this conditional deduction.

For a corner-free A on the additive surface \(z=x+y\), the three pairs in the support of \(M\) form triangles only at actual points of A. Indeed, if \((x,y)\in A\) and the other two pairs lift to \((x,z-x),(z-y,y)\in A\), the common step is \(z-x-y\) and has to be zero. Thus the displayed truncated triangle count is at most \(B^2\max_z\mu_3(z)\), because for each \((x,y)\) there is at most one admissible third coordinate and the \(a_{12}\) mass is at most 1. For \(\Omega=G^2\) the marginal cap \(\max_z\mu_3(z)\le |G|^{-1}\delta^{-1/\theta}\) follows directly: Hölder on the uniform slice at \(z\) gives \(M\{z\}\le F^{-1}|G|^{-\theta}S\{z\}^{1-\theta}\), and these marginal masses agree. Therefore the corner-free case is ruled out once \(\log|G|\ge L/\theta+2\log B+\log 100\), conditional on the two arithmetic assumptions and on \(\theta T\le1/200\). If \(\log B_0\) is polynomial in \(L\), a polynomial inverse \(\theta\) would suffice for these inequalities. No localization proving the arithmetic assumptions is supplied here.

## Proof of the dichotomy

Let \(f_{ij}=dM_{ij}/dS_{ij}\). Conditional expectation gives \(\|f_{ij}\|_{L^2(S_{ij})}\le\|dM/dS\|_{L^2(S)}\le\delta^{-1}\), since \(q\ge2\). Cauchy–Schwarz and assumption 1 bound the \(M_{ij}\)-mass of \(s_{ij}>B_0\) by \(\eta/2\). Also \(\mathbb E_{S_{ij}} f_{ij}1_{f_{ij}>2\eta^{-1}\delta^{-2}}\le \delta^{-2}/(2\eta^{-1}\delta^{-2})=\eta/2\). Define \(a_{ij}\) by setting \(m_{ij}=s_{ij}f_{ij}\) to zero on the union of these two exceptional sets. This gives the asserted mass and bound.

For the first two vertex parts call a row good if its degree in \(a_{i3}\), averaged against \(\mu_3\), is at least \(99/100\). Its degree is at most 1 because that is the exact degree in \(m_{i3}\). Since the integrated loss is at most \(\eta\), the bad sets each have \(\mu_i\)-mass at most \(100\eta\). Define the subprobability \(\nu_{12}=a_{12}P_{12}\), whose marginals are bounded by \(\mu_1,\mu_2\). Its mass restricted to good rows and to pairs with
\[
 \mathbb E_{z\sim\mu_3}a_{13}(x,z)a_{23}(y,z)\le (99/100)^2/2
\]
is at least \(1-\eta-200\eta-(1/100)/((99/100)^2/2)>1/2\) whenever the first outcome fails. Here the final subtracted term follows from Markov's inequality and the hypothesized small triangle count. The corresponding pair set has \(P_{12}\)-mass at least \(1/(2B)\).

Average henceforth over the independently sampled good rows using the conditioned \(\mu_1,\mu_2\). Normalize \(a_{13},a_{23}\) on each good row by its degree to give \(u_x,v_y\). They have \(\mu_3\)-mean 1. Write \(C_{uv}(x,y)=\mathbb E_{\mu_3}(u_x-1)(v_y-1)\). On the witness set just obtained, \(C_{uv}\le-1/2\), and its mass in the conditioned product law is at least \(1/(2B)\). Thus the even \(k\)-moment of \(C_{uv}\) is at least \(4^{-k}\). To transfer to self moments, expand the power using independent \(z_1,\dots,z_k\sim\mu_3\), then separate the x and y averages. Cauchy–Schwarz bounds this cross moment by the geometric mean of the self moments of \(C_{uu},C_{vv}\) defined in the same way. Each self moment of any positive integer order is nonnegative because its expansion is a mean of squares. One self moment at order k is at least \(4^{-k}\), say the one for u.

Put \(K(x,x')=\mathbb E_{\mu_3}u_xu_{x'}=1+C_{uu}(x,x')\). Binomial expansion and the nonnegative self moments yield \(\mathbb E K^p\ge\binom pk4^{-k}\ge 2^k\), using \(\binom pk\ge(p/k)^k\) and \(p=8k\). Fix a good x for which the average over x' is at least this large. Put \(H(x')=\mathbb E_{\mu_3}u_xa_{13}(x',\cdot)\). On its good domain \(H\ge(99/100)K\), and \(H\le B\) since u has mean 1. Therefore \(\mathbb E H^p\ge[(99/100)2^{1/8}]^p\ge(21/20)^p\). The set \(X'\) of good x' where \(H>41/40\) has conditioned mass at least \((1/40)B^{-p}\), by subtracting the contribution at or below the threshold and using that the difference of the two powers is at least the difference of their bases. Before conditioning, \(\mu_1(X')\ge (1/50)B^{-p}\).

Set \(U(z)=\mathbb E_{x'\sim\mu_1|X'}a_{13}(x',z)\). Its expectation under the probability law \(u_x\,d\mu_3\) is greater than \(41/40\), and \(U\le B\). The set \(Z'\) where \(U>81/80\) has mass at least \((1/80)B^{-1}\) under that law. The density of the same law is at most \(B/(99/100)\), so \(\mu_3(Z')\ge (1/100)B^{-2}\). These estimates yield \(P_{13}(X'\times Z')\ge e^{-T}\) and \(M_{13}(X'\times Z')\ge(81/80)P_{13}(X'\times Z')\) since \(m_{13}\ge a_{13}\). If the v self moment is larger, the proof uses pair 23 with exactly the same estimates.

Hölder gives \(M(E)\le\delta^{-1} S(E)^{1-\theta}\), so \(S(E)\ge[\delta M(E)]^{1/(1-\theta)}\ge e^{-2(T+L)}\). Under condition 2, \(S(E)^{1-\theta}\le(401/400)e^{\theta T}P(E)<(81/80)P(E)\) when \(\theta T\le1/200\). For the final numerical inequality use \(e^{1/200}\le200/199\). This completes the deduction.

## Arithmetic content of the two hypotheses

For an actual factorized law on \(G^2\), normalize each powered factor \(h_i=w_i^r\) to have uniform mean 1. Put \(\alpha=\mathbb E_{x,y}h_1(x)h_2(y)h_3(x+y)\), and let \(d_i\) be the convolution degree of the other two factors at the ith coordinate, using the respective signs. Then \(\mu_i(x)=h_i(x)d_i(x)/(|G|\alpha)\). At a supported additive triple the pair likelihood is
\[
 s_{ij}=\frac{\alpha h_k}{d_i d_j}.
\]
For any \(c>0\), \(\mu_i\{d_i<c\alpha\}\le c\) because \(h_i\) has mean 1. Thus if \(h_i\le H\) on every coordinate and \(\alpha>0\), the first hypothesis follows with \(c=\eta^2\delta^2/8\) and \(B_0=H/(c^2\alpha)\). More generally the powered factors only need typical upper bounds under their actual marginals, with the lost marginal tails included in the same union bound. This gives the desired scale if \(\log H+\log(1/\alpha)\) is polynomial in \(L\) independently of \(1/\theta\). Such estimates do not follow from the current entropy argument, which gives an entropy scale of order \(L/\theta\). The second hypothesis is a separate two-cut, one-sided mixing condition. It does not require a high coupled moment or a pointwise lower bound on arithmetic incidence.

Equivalently, one can certify the first hypothesis without referring to factor representations. If \(\|s_{ij}\|_{L^2(P_{ij})}\le e^J\) for all three pairs, then \(S_{ij}\{s_{ij}>B_0\}\le e^{2J}/B_0\). Taking \(B_0=4\eta^{-2}\delta^{-2}e^{2J}\) is enough, and the logarithmic cut cost is then \(O((1+L+J)^2)\). This is a single pair moment at order two. The complementary construction in `mixing-obstruction.md` shows that the two-cut hypothesis alone does not imply it, even at actual weighted maximizers with fixed positive initial density.
