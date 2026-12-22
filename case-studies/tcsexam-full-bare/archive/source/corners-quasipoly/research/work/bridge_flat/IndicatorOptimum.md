# An indicator obstruction to spectral-free Cayley repair

There are finite abelian groups of arbitrarily large order and unweighted sets \(A\) with all three input marginals pointwise arbitrarily close to uniform, for which every exact global factor optimizer has two pointwise nearly uniform actual marginals yet differs from its same-third-marginal Cayley law by a fixed likelihood ratio on a fixed mass. The third optimizer marginal can have arbitrarily large density. The construction uses sets with corners.

Write \(U\) for uniform on \(x+y=z\), and represent a product-reference law \(S\) by its density \(f=dS/dU\). For \(0<\theta<1\), maximize \(\Phi_A(S)=\mathbb E_U1_A f^{1-\theta}\) over the closure of the product laws. At a maximum with objective \(F>0\), the tilt \(M\) of density \(1_A f^{1-\theta}/F\) has the same three marginals as \(S\), by multiplication by a positive one-role factor and differentiation. In particular, for a role vertex \(v\) of positive marginal density \(\rho(v)=|G|S_i(v)\), write \(h_v=f/\rho(v)\) on its row. Then

\[
F\rho(v)^\theta=\mathbb E_{U\mid X_i=v}1_A h_v^{1-\theta}.
\tag{1}
\]

## Positive cyclic reference

Let \(B=\mathbb Z/n\mathbb Z\) for even \(n\ge24\), and reindex the second role by \(Y'=-Y\). Put \(h(x)=\cos(2\pi x/n)\). On the relation \(Y'=X-Z\), define

\[
S_*(x,z)=\frac{1+(-1)^z h(x)/2}{2n}\qquad(z=0,1)
\]

with zero mass on the other colors. Here \(X\) is uniform, the density of \(Y'\) is \(1+(h(y)-h(y+1))/4\), within \(\pi/(2n)\) of uniform, and \(Z\) is uniform on \(\{0,1\}\). This is a product law. Put \(r_x=(1-h(x)/2)/(1+h(x)/2)\), whose geometric mean is 1 by half-period symmetry. Starting with \(b(0)=1\), solve \(b(x-1)/b(x)=r_x\) cyclically, then solve \(a(x)b(x)=(1+h(x)/2)/(2n)\). These are the first and second factors, with third factors 1 at \(z=0,1\) and 0 elsewhere.

Each \(r_x\) lies in \([1/3,3]\), so \(3^{-n}\le b(x)\le3^n\) and \(3^{-2n}/(4n)\le a(x)b(x-z)\le3^{2n}/n\). Replace the zero third factors by \(\exp(-10n)\), then normalize, and call the resulting positive law \(S_0\) with density \(f_0\). The off-cycle mass is \(O(n\exp(-7n))\) and \(\max|\log f_0|\le15n\). The first two \(S_0\) marginal densities differ from uniform by \(O(1/n)\) pointwise. Its third marginal density at \(0,1\) is \((n/2)(1+o(1))\).

For the Cayley law \(R_0\) with \(X\) uniform independently of \(Z\sim S_{0,Z}\), the ratio \(S_0/R_0\) at \(z=0,1\) equals \(1+(-1)^z h(x)/2\) exactly, since both columns preserve their original conditional laws. On

\[
E=\{z\in\{0,1\},\ (-1)^z h(x)\ge1/2\},
\]

the ratio is at least \(5/4\) and \(S_0(E)\ge1/4\). Each positive or negative arc contains at least \(n/3-1\) points, and the off-cycle mass is negligible.

Take \(\theta=n^{-2}\) and \(c=1/4\). The fractional input \(p=c f_0^\theta\) is pointwise in \(c\exp([-15/n,15/n])\), so all its uniform-input marginals are pointwise within \(O(1/n)\) of uniform. Hölder gives

\[
\mathbb E_U p f^{1-\theta}
=c\mathbb E_U f_0^\theta f^{1-\theta}\le c,
\]

with equality precisely at \(f=f_0\), even among arbitrary laws. This identity permits replacing \(p\) by an indicator.

## Unweighted realization of any fixed positive product reference

Let \(S_0\) be a positive product law on a fixed finite group \(B\) and fix \(0<\theta\le1/2\). Choose \(c>0\) so \(p=c f_0^\theta\le1\). On \(G=B\times H\), with \(|H|\to\infty\), lift \(S_0\) by the uniform additive law of \(H\), and lift \(p,f_0\) as functions. There are indicator sets \(A\subseteq G^2\) whose three normalized uniform-input marginals converge pointwise, uniformly over all vertices, to those of \(p\), and such that every global factor optimizer \(Q\) satisfies

\[
\sup_{(x,y,z)}\left|\frac{dQ}{dS_0}(x,y,z)-1\right|\longrightarrow0 .
\tag{2}
\]

Constants in this limit may depend on \(B,c,\theta,\min f_0,\max f_0\).

### Sampling and objective comparison

Write \(N=|G|\), and select each grid point independently with probability \(p\). The sample can be chosen with both concentration bounds below.

- For a positive product law, each strict superlevel set of its density is specified by a linear inequality in the \(3N\) role-incidence coordinates and a threshold. The number of possible patterns on the \(N^2\) grid points is at most \((N^2+1)^{3N+1}\). Adding one hyperplane to an arrangement splits at most as many cells as the arrangement it inherits, which inductively gives the binomial sum bound. Perturbing the threshold eliminates ties. Hoeffding and a union bound give \(\left|\mathbb E_U(1_A-p)1_E\right|\le6\sqrt{\log N/N}\) for every such \(E\).
- For each role row \(v\), put \(\rho_0(v)=NS_{0,i}(v)\) and \(h_{0,v}=f_0/\rho_0(v)\). Put \(m=\min f_0>0\), \(L=\max f_0\), and \(\Lambda=L/m\), so \(h_{0,v}\le\Lambda\). A union bound over the \(3N\) rows, each with \(N\) independent summands, gives discrepancies \(O(\Lambda\sqrt{\log N/N})\) for \(1_A-p\) tested against \(1\) and \(h_{0,v}^{1-\theta}\) on every row.

The first bound and layer cake, with \(T=N^{1/4}\), give

\[
\left|\Phi_A(Q)-\mathbb E_U p f_Q^{1-\theta}\right|
\le\beta_N:=6\sqrt{\log N/N}\,T^{1-\theta}+T^{-\theta}\longrightarrow0 .
\tag{3}
\]

The tail is bounded by \(f_Q^{1-\theta}1_{f_Q>T}\le T^{-\theta}f_Q\), and continuity extends (3) to the product closure. Comparing any maximizer \(Q\) to \(S_0\) in (3) gives \(F=\Phi_A(Q)\to c\) and \(\mathbb E_U f_0^\theta f_Q^{1-\theta}\ge1-2\beta_N/c\). Jensen under \(Q\) bounds this overlap above by \((\mathbb E_U\sqrt{f_0f_Q})^{2\theta}\). Cauchy--Schwarz gives

\[
\|Q-S_0\|_{\mathrm{TV}}\le\sqrt{1-(1-2\beta_N/c)^{1/\theta}}\longrightarrow0
\tag{4}
\]

uniformly over the exact optimizers. The weighted row comparison gives

\[
\sup_{i,v}\left|\mathbb E_{U\mid X_i=v}1_A h_{0,v}^{1-\theta}-c\rho_0(v)^\theta\right|=o(1)
\tag{5}
\]

since \(p h_{0,v}^{1-\theta}=c\rho_0(v)^\theta h_{0,v}\). The unweighted row comparison plus the common positive mean of \(p\) proves convergence of the uniform-input marginals.

### Probability bound for three log factors

Let \(g=\phi_X(X)+\phi_Y(Y)+\phi_Z(Z)\) for finite real functions on the three roles of \(U\). The roles are pairwise independent. Suppose \(\Pr_U(|g|>\alpha)\le d\le10^{-6}\) and take a median \(m_i\) of each \(\phi_i\). Write \(\psi_i=\phi_i-m_i\), and let \(t\) be the maximum of the three least \(s\) for which \(\Pr(|\psi_i|\le s)\ge9/10\). The event where all three deviations are at most \(t\) and \(|g|\le\alpha\) has positive probability, so \(|\sum m_i|\le3t+\alpha\).

For each role \(i\), conditional on \(|\psi_i|>5t+2\alpha\), pairwise independence and a union bound give probability at least \(4/5\) that both other deviations are at most \(t\). On that intersection \(|g|>\alpha\), so each tail has probability at most \(5d/4\). Clip the deviations at \(\pm(5t+2\alpha)\) and denote their sum plus \(\sum m_i\) by \(\widetilde g\). Outside the three tails and \(\{|g|>\alpha\}\), it has magnitude at most \(\alpha\). Everywhere its magnitude is at most \(18t+7\alpha\), so its variance is at most \(\alpha^2+5d(18t+7\alpha)^2\). This variance is the sum of the three individual clipped variances. If \(t>0\), for a role attaining its quantile, one tail at magnitude at least \(t\) has probability at least \(1/20\), and the opposite median side has probability at least \(1/2\). The independent-copy variance formula gives a term at least \(t^2/40\). Therefore \(t\le9\alpha\), including \(t=0\). It follows that

\[
\left|\sum m_i\right|\le28\alpha,\qquad
\Pr(|\phi_i-m_i|>47\alpha)\le5d/4 \quad(i=X,Y,Z).
\tag{6}
\]

### Pointwise comparison at the optimum

Take positive product approximants \(Q_j\to Q\) for an exact optimizer. Zero factors in approximants can be perturbed to positive values. The log ratio \(g=\log(f_{Q_j}/f_0)\) is a sum of role functions. By (4) it satisfies \(\Pr_U(|g|>\alpha_N)\le d_N\) with \(\alpha_N,d_N\to0\), uniformly in \(Q\) and sufficiently late \(j\). Indeed, for \(0<\alpha_N\le1\), the probability is at most \(4\|Q_j-S_0\|_{\mathrm{TV}}/(m\alpha_N)\). Choose \(\alpha_N\) as the square root of a common total variation bound. By (6) write

\[
f_{Q_j}=f_0 C_j u_{X,j}u_{Y,j}u_{Z,j},
\]

where \(C_j=1+o(1)\) and \(u_{i,j}=1+o(1)\) pointwise outside an exceptional set of at most \(5d_N/4\) of vertices in each role. All subsequent \(o(1)\) bounds are uniform as \(N\to\infty\).

Fix a row \(v\) in role \(i\) and let \(k,\ell\) denote the other roles. Under the uniform row measure, each other vertex is uniform, so their exceptional sets have combined row mass at most \(5d_N/2\). Set

\[
B_j(v)=\mathbb E_{U\mid X_i=v}h_{0,v}u_{k,j}u_{\ell,j},\qquad
h_{j,v}=\frac{h_{0,v}u_{k,j}u_{\ell,j}}{B_j(v)}.
\]

The good part of the row gives \(B_j(v)\ge1-o(1)\) because \(h_{0,v}\le\Lambda\). On that good part \(h_{j,v}\le(1+o(1))h_{0,v}\). The bad contribution to \(\mathbb E1_A h_{j,v}^{1-\theta}\) is at most \((5d_N/2)^\theta\) by Hölder and normalization. Passing \(j\to\infty\) at rows with \(\rho_Q(v)>0\) and using (1) and (5) gives \(F\rho_Q(v)^\theta\le(1+o(1))c\rho_0(v)^\theta+o(1)\). Since \(F\to c\), \(\rho_0(v)\ge m\), and \(\theta\) is fixed, \(\rho_Q(v)\le(1+o(1))\rho_0(v)\) uniformly, including its zero rows.

For each finite \(N\), take \(j\) sufficiently late that this upper bound holds for the approximants with a uniform vanishing extra error. The identity

\[
\frac{\rho_{Q_j}(v)}{\rho_0(v)}=C_j u_{i,j}(v) B_j(v)
\tag{7}
\]

gives \(u_{i,j}(v)\le1+o(1)\) at every vertex, since both \(C_j\) and \(B_j(v)\) are at least \(1-o(1)\). Now \(B_j(v)\le(1+o(1))^2\) as well. Therefore \(h_{j,v}\ge(1-o(1))h_{0,v}\) on its good part. Using (5) and the bound on the target mass of the bad part gives \(\mathbb E1_A h_{j,v}^{1-\theta}\ge(1-o(1))c\rho_0(v)^\theta-o(1)>0\) at every row for large \(N\).

For fixed large \(N\), a subsequence of the bounded factors converges at every vertex. It represents \(Q\) with nonnegative ordinary factors, and \(B_j(v)\) remains bounded below. A zero-marginal row would have its own factor zero and strictly positive objective contribution when that factor is increased, by the preceding lower row bound and continuity of the normalized row conditional. Increasing that factor to \(s>0\) adds a positive multiple of \(s^{1-\theta}\) to the numerator and changes the normalizer by \(O(s)\), contradicting maximality. Now all rows have positive mass, so pass the lower row comparison to (1) to obtain \(\rho_Q(v)\ge(1-o(1))\rho_0(v)\) uniformly. In the limit of (7), the upper bounds on \(C_j,B_j(v)\) give \(u_i(v)\ge1-o(1)\) everywhere. Multiplying the centered factors gives (2).

## Consequences and scope

Apply this realization to the cyclic \(S_0\) and choose \(H\) sufficiently large for each \(n\). The construction gives pointwise input and first-two optimizer marginal defects \(O(1/n)\). The third marginal density exceeds \(n/3\) on both lifted exceptional colors. If \(R_Q\) is the Cayley law from the exact optimizer \(Q\), its third marginal is multiplicatively close to that of \(S_0\). By (2), \(Q/R_Q\ge6/5\) on the lifted event \(E\), with \(Q(E)\ge1/5\) for large \(|H|\). The same event has tilted-law mass \(M(E)\ge1/5\). The uniform multiplicative comparison (2) and \(F\to c\) give \(M(E)=\mathbb E_U1_A f_0^{1-\theta}1_E/c+o(1)\), and the latter converges to \(S_0(E)\) by one extra Hoeffding test. Thus a fixed positive mass must be removed from either law to obtain pointwise upper comparison better than \(6/5\).

One may include the three points of a fixed nonzero corner after sampling. This changes cut discrepancies by at most \(3/N^2\) and row discrepancies by \(O(\Lambda/N)\). The construction does not settle a repair that uses corner-freeness. It allows arbitrary ambient size for every base \(n\), with \(\theta=n^{-2}\) and \(n\to\infty\).

The same example can have any fixed inverse-polynomial relation between the tilt and the logarithmic density deficit. For \(C>0\), replace \(c=1/4\) by \(c_n=\tfrac14\exp(-n^{2/C})\). At each fixed \(n\) this changes only the target objective and the required lift size. Choosing the sample sufficiently accurately gives \(\log(1/U(A))=(1+o(1))n^{2/C}\), so \(\theta=(1+o(1))(\log(1/U(A)))^{-C}\).
