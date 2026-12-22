# A triangle deficit transfer with one uncapped reference pair

Let \(G\) be a finite abelian group of order \(n\). Let \(M,S\) be probability laws on \(z=x+y\) with common one-coordinate marginals \(\mu_1,\mu_2,\mu_3\). Assume that \(M\) is supported on the additive triples of a corner-free set \(A\). Write \(P_{ij}=\mu_i\otimes\mu_j\), \(m_{ij}=dM_{ij}/dP_{ij}\), and \(s_{ij}=dS_{ij}/dP_{ij}\). Fix \(0<\delta\le1\), \(L=\log(1/\delta)\), and \(0<\theta\le1/2\). Assume \(\|dM/dS\|_{L^{1/\theta}(S)}\le\delta^{-1}\), as at the weighted optimum in [Weighted localization](../WeightedLocality.md) when \(\delta=|A|/n^2\).

Take \(\eta=10^{-6}\). The reference hypotheses are as follows.

1. Only for \(ij=13,23\), assume \(S_{ij}\{s_{ij}>B_0\}\le\eta^2\delta^2/4\), with \(B_0\ge1\). Put \(B=2\eta^{-1}\delta^{-2}B_0\), \(D=(100/99)B\), and let \(k\) be the smallest even integer at least \(\log_2(8/\delta^2)\).
2. On pair \(12\), assume the following signed estimate for real \(f,g\) on the two parts.
   \[
   |\mathbb E_{S_{12}}f(x)g(y)-\mathbb E_{P_{12}}f(x)g(y)|
   \le \lambda\|f\|_{L^2(\mu_1)}\|g\|_{L^2(\mu_2)}
       +\kappa\|f\|_\infty\|g\|_\infty,
   \]
   with \(\lambda D^k+\kappa D^{2k}\le4^{-k}\). This holds, for instance, with \(\kappa=0\) and centered operator norm at most \((4D)^{-k}\). Another sufficient hypothesis is absolute rectangle discrepancy at most \((4D^2)^{-k}/4\), by expanding \(f,g\) into positive and negative parts and integrating their level sets.

If \(B^2\max_z\mu_3(z)\le1/100\), these hypotheses produce a rectangle \(E\) on pair \(13\) or \(23\) with
\[
 P_{ij}(E)\ge e^{-T},\qquad M_{ij}(E)\ge(81/80)P_{ij}(E),\qquad
 T=\log5000+(8k+2)\log B.
\]
The logarithmic cut size \(T=O((1+L)(1+L+\log B_0))\) is independent of the likelihood \(s_{12}\).

At a weighted optimum \(M(E)\le S(E)^{1-\theta}\) on rectangles. If \(S_{ij}(E)\le(401/400)P_{ij}(E)\) on rectangles of mass at least \(e^{-T}\) in pairs \(13,23\), this contradicts \(\theta T\le1/200\). At the whole-group weighted maximum, the marginal cap from [Conditional transfer](../relative_probe/conditional-transfer.md) gives the size gate when \(\log n\ge L/\theta+2\log B+\log100\). The pair roles can be permuted since the unique completion property on the additive surface is symmetric among the pairs.

## Proof

For \(ij=13,23\) put \(f_{ij}=dM_{ij}/dS_{ij}\). Conditional Jensen and the initial likelihood bound show \(\|f_{ij}\|_{L^2(S_{ij})}\le\delta^{-1}\). Remove the sets where \(s_{ij}>B_0\) or \(f_{ij}>2\eta^{-1}\delta^{-2}\) and let \(a_{ij}\) agree with \(m_{ij}\) elsewhere. Cauchy–Schwarz bounds the first removed \(M_{ij}\)-mass by \(\eta/2\), and the second-moment bound gives the same conclusion for the second removed mass. Thus \(a_{ij}\le B\) and has mass at least \(1-\eta\). Its row degree against \(\mu_3\) is at most 1, since the row degree of \(m_{ij}\) is 1. Call a row good if its degree is at least \(99/100\). The bad rows have \(\mu_i\)-mass at most \(100\eta\) on either side.

For \((x,y)\) in the support of \(M_{12}\), any simultaneous occurrence of the two edges \((x,z)\) and \((y,z)\) in the supports of \(a_{13},a_{23}\) yields a corner with base \((x,y)\) and step \(z-x-y\). Consequently the only possible \(z\) is \(x+y\). In particular
\[
 \mathbb E_{(x,y)\sim M_{12}}\mathbb E_{z\sim\mu_3}a_{13}(x,z)a_{23}(y,z)
 \le B^2\max_z\mu_3(z)\le1/100.
\]
Let \(W\) be the set of pairs with two good rows and with the inner expectation at most \((99/100)^2/2\). The marginals of \(M_{12}\) are \(\mu_1,\mu_2\), so Markov gives
\[
 M_{12}(W)\ge1-200\eta-\frac{1/100}{(99/100)^2/2}>1/2.
\]
Hölder gives \(M_{12}(W)\le\delta^{-1}S_{12}(W)^{1-\theta}\), hence \(S_{12}(W)\ge(\delta/2)^{1/(1-\theta)}\ge\delta^2/4\).

On good rows, define \(u_x,v_y\) by dividing \(a_{13}(x,\cdot),a_{23}(y,\cdot)\) by their row degrees. On bad rows set the corresponding function identically 1. Each has \(\mu_3\)-mean 1, is nonnegative, and is bounded above by \(D\). Define
\[
 C(x,y)=\mathbb E_{z\sim\mu_3}(u_x(z)-1)(v_y(z)-1).
\]
It is at most \(-1/2\) on \(W\), and is zero if a row is bad. Since \(k\) is even,
\[
 \mathbb E_{S_{12}} C^k\ge (\delta^2/4)2^{-k}\ge 2\cdot 4^{-k}.
\]
Take independent samples \(\mathbf z=(z_1,\ldots,z_k)\) from \(\mu_3\). Set \(F_{\mathbf z}(x)=\prod_{j=1}^k(u_x(z_j)-1)\) and \(H_{\mathbf z}(y)=\prod_{j=1}^k(v_y(z_j)-1)\). Expanding the moment and applying the signed hypothesis gives an absolute difference between its \(S_{12}\) and \(P_{12}\) averages of at most
\[
 \lambda\sqrt{\mathbb E_{\mathbf z}\|F_{\mathbf z}\|_2^2\;
                    \mathbb E_{\mathbf z}\|H_{\mathbf z}\|_2^2}
   +\kappa D^{2k}\le\lambda D^k+\kappa D^{2k}.
\]
For the last inequality, \(\mathbb E_{\mathbf z}\|F_{\mathbf z}\|_2^2=\mathbb E_x(\mathbb E_z(u_x-1)^2)^k\le D^k\) follows from \(u_x^2\le D u_x\) and \(\mathbb E_z u_x=1\), and likewise for \(H\). The uniform bound uses \(\|u_x-1\|_\infty,\|v_y-1\|_\infty\le D\). Hence \(\mathbb E_{P_{12}} C^k\ge4^{-k}\).

Expand this product moment with the same \(\mathbf z\) and use Cauchy–Schwarz on \(\mathbb E_{\mathbf z}(\mathbb E_xF_{\mathbf z})(\mathbb E_yH_{\mathbf z})\). At least one of the two self kernels, say \(C_{uu}(x,x')=\mathbb E_z(u_x-1)(u_{x'}-1)\), has \(k\)-moment at least \(4^{-k}\) under independently sampled rows. Conditioning both rows to be good can only increase that even moment because the kernel is zero otherwise. Every integer moment of this self kernel under the conditioned product is nonnegative, since its expansion is a mean of squares. With \(p=8k\) and \(K=1+C_{uu}=\mathbb E_z u_xu_{x'}\), the binomial expansion gives \(\mathbb E K^p\ge\binom{p}{k}4^{-k}\ge2^k\).

Fix a good row \(x\) attaining at least this mean over good \(x'\). The function \(H(x')=\mathbb E_z u_x(z)a_{13}(x',z)\) is at least \((99/100)K(x,x')\) on good rows and is bounded above by \(B\). Its \(p\)-norm on the good rows is at least \((99/100)2^{1/8}\ge21/20\). Its strict level set \(X'\) above \(41/40\) has conditioned measure at least \(B^{-p}/40\), since the difference of the \(p\)-th powers of the two levels is at least \(1/40\). Thus \(\mu_1(X')\ge B^{-p}/50\). The function \(U(z)=\mathbb E_{x'\sim\mu_1|X'} a_{13}(x',z)\) has mean greater than \(41/40\) against \(u_x\mu_3\), and lies in \([0,B]\). Its strict level set \(Z'\) above \(81/80\) has \(u_x\mu_3\)-mass at least \(B^{-1}/80\). Since \(u_x\le D\), this gives \(\mu_3(Z')\ge B^{-2}/100\). On \(X'\times Z'\), \(m_{13}\ge a_{13}\) gives the desired gain and mass. The \(v\) case gives the same result on pair \(23\).

Finally, if \(P(E)\ge e^{-T}\) and \(\theta T\le1/200\), then \(S(E)^{1-\theta}\le(401/400)e^{1/200}P(E)<(81/80)P(E)\), contradicting the product-test inequality.

## Relationship to the thin-slice obstruction

The [thin-slice obstruction](../relative_probe/mixing-obstruction.md) concentrates its maximizing law in a thin component of mass \(\lambda_0\to1\). In that component the \(13,23\) pairs equal the products of their component marginals. On the thin component their likelihood against the full product marginals is \(\lambda_0^{-1}\le2\). The complementary component has mass \(\lambda_1\to0\), so \(B_0=2\) works in hypothesis 1 eventually for these two pairs, since the initial \(\delta\) is bounded below. On pair \(12\) the component's Fourier coefficient bound gives centered operator norm \(O(|H|^{-1/4}/\beta)\) against its component marginals by Parseval and Cauchy–Schwarz. Weighting that covariance term by \(\lambda_0\) gives the same norm bound relative to the full marginals, since each full marginal dominates \(\lambda_0\) times the thin one. The remaining covariance terms have absolute value at most \(6\lambda_1\|f\|_\infty\|g\|_\infty\), by expanding the two-component product marginals. Both errors tend to zero, hence hypothesis 2 holds eventually. Pairs \(13,23\) also satisfy the required upper cut mixing. The example contains corners, and demonstrates that a very large typical likelihood in pair \(12\) is compatible with the other hypotheses of the new lemma.

The remaining arithmetic task is to supply the two likelihood tails and the signed bound at the same weighted optimizer or localized reference. The needed signed accuracy on the omitted pair is exponential in \(O((1+L)(1+L+\log B_0))\). A one-sided upper cut hypothesis with fixed relative error does not yield that estimate by integrating level sets.

## A corner-free example showing the need for a test on the omitted pair

Let \(d\ge2\), \(G=(\mathbb Z/3\mathbb Z)^d\), \(X=Y=\{0,1\}^d\), and let \(Z\) consist of the \(2d\) vectors whose coordinates are all 1 except one coordinate, where the entry is 0 or 2. Let \(A\) be the full arithmetic support cut out by \(X,Y,Z\), and take \(S=M\) uniform on \(A\). For \(x\in X\) and \(i\in[d]\) let \(T_i(x)\) agree with \(x\) at coordinate \(i\) and be its bitwise complement elsewhere. Then \(A=\{(x,T_i(x)):x\in X,\ i\in[d]\}\), and the sum's color is \(z=(i,x_i)\), where the bit \(b\) denotes the exceptional entry \(2b\). The marginals on \(X,Y,Z\) are uniform because each \(T_i\) is a bijection. If \((x,y)\in A\), its two neighbors can share color \((j,b)\) only if \(x_j=y_j=b\); the only such color is the actual sum. The graph characterization in the proof therefore gives corner-freeness.

The pair kernels \(s_{13},s_{23}\) are \(2\,1_{x_i=b}\) and \(2\,1_{y_i=b}\). In particular they are uniformly bounded by 2. Their centered operator norms are at most \(d^{-1/2}\). Indeed conditional averaging of a real \(v\) on \(Z\) given \(x\), minus the global mean, is \((2d)^{-1}\sum_i (v(i,0)-v(i,1))(-1)^{x_i}\). The signs are orthogonal, and \(\sum_i(v(i,0)-v(i,1))^2\le 2\sum_{i,b}v(i,b)^2\). The \(Y\) argument is the same. Thus their relative cut deviation is at most \(1/\sqrt{d\tau}\) on rectangles of product mass at least \(\tau\). Also \(\max_z\mu_3(z)=1/(2d)\), and \(S=M\) satisfies \(M(E)\le S(E)^{1-\theta}\) for all events. This choice is the global weighted optimum for the actual set, since Hölder bounds the potential by the ambient density to the power \(\theta\), and the three indicator factors attain equality.

For the omitted pair \(12\), the event \(x_1=0,y_1=1\) has \(M_{12}\)-mass \((d-1)/(2d)\) and product mass \(1/4\). Its adjacent centered overlap is
\[
 C(x,y)=(2/d)|\{j:x_j=y_j\}|-1.
\]
This equals \(2/d-1\) on the support of \(M_{12}\). Under independent uniform \(x,y\) it has variance \(1/d\), mean zero, and absolute value at most 1. Every fixed even moment of order at least 2 is at most \(1/d\) under the product law, while its moment under \(S_{12}\) tends to 1.

In the abstract transfer assumptions the likelihood norm \(\|dM/dS\|_{L^{1/\theta}(S)}\) equals 1, so the inequality with parameter \(\delta=1\) allows fixed \(B,T\). For \(d\) large the two caps, adjacent cut mixing, marginal size gate, and product-test inequality all hold for those constants despite the corner-free support. This disproves deleting the omitted-pair hypothesis while keeping the abstract likelihood-norm formulation. In the original weighted application the ambient set density is \(d\,2^d/9^d\), so this example gives no obstruction to a stronger lemma exploiting that coupling between likelihood and ambient density.
