# Positive-kernel transfer replaces signed reference tests

Let \(M,S\) be probability laws on the same additive surface \(\Omega=\{z=x+y\}\) with equal coordinate marginals \(\mu_X,\mu_Y,\mu_Z\). Write \(s_{ij}\) for the pair density of \(S\) against \(\mu_i\otimes\mu_j\), and \(m_{ij}\) similarly for \(M\). Assume that \(M\) is supported on a corner-free set and \(\|dM/dS\|_2\le\delta^{-1}\) with \(0<\delta\le1\). Suppose \(s_{XZ},s_{YZ}\le B\), \(B\ge1\). There is no cap on \(s_{XY}\).

Assume there are nonnegative densities \(h_X,h_Y\) on the two self-product spaces, each with both its own given marginals, making the block form
\[
\mathbb E h_X(x,x')F(x)F(x')+
2\mathbb E s_{XY}(x,y)F(x)G(y)+
\mathbb E h_Y(y,y')G(y)G(y')
\]
nonnegative for every two real functions \(F,G\). In particular this holds if the \(X,Y\) marginal spaces can be identified and the self-adjoint nonnegative kernel \(s_{XY}\) is positive semidefinite there: take \(h_X=h_Y=s_{XY}\). Another sufficient condition is a latent conditional-product representation \(s_{XY}=\mathbb E_\lambda u_\lambda\otimes v_\lambda\); take \(h_X=\mathbb E_\lambda u_\lambda\otimes u_\lambda\) and \(h_Y=\mathbb E_\lambda v_\lambda\otimes v_\lambda\). The conclusions require separate upper rectangle bounds for those self kernels.

Set \(\eta=10^{-6}\), \(K=2\eta^{-1}\delta^{-2}\), \(D=100KB/99\), take \(k\ge4\) the smallest even integer with \(2^k\ge4/\delta^2\), \(p=8k\), and \(\tau=10^{-6}D^{-(4p+4)}\). Suppose both \(h_X,h_Y\) have mass at most \(1.01\) times product mass on every rectangle of product mass at least \(\tau\). Also suppose \((KB)^2\max_z\mu_Z(z)\le 1/100\). Then at least one adjacent pair has a product rectangle of mass at least \(\tau\) on which the corresponding \(M\) mass exceeds \(1.02\) times product mass. In particular the whole-group weighted-optimizer test \(M(E)\le S(E)^{1-\theta}\) contradicts the conclusion if each adjacent \(S\) pair has upper cut factor \(1.005\) at scale \(\tau\) and \(\theta\log(1/\tau)\le0.005\).

This requires only cut upper bounds at the stated relative scale, rather than exponentially accurate simple graph moments or a signed operator-norm approximation for the uncapped pair. Its new assumption is domination by a positive block form having the two upper-cut bounds.

## Relative clipping and the weighted cross moment

Clip \(m_{XZ},m_{YZ}\) on \(dM_{ij}/dS_{ij}>K\) to obtain \(a_{XZ},a_{YZ}\). Conditional Jensen yields an \(L^2(S_{ij})\) likelihood norm at most \(\delta^{-1}\). Each discarded mass is at most \(\delta^{-2}/K=\eta/2\). The clipped densities have row and column integrals at most one, and are bounded by \(KB\). For \(X\) and \(Y\) call a row good when its adjacent clipped integral is at least \(99/100\); each bad set has marginal measure at most \(100\eta\). Normalize good rows to \(u_x,v_y\) of \(Z\)-integral one, and set each bad normalized row equal to one. All these profiles are bounded by \(D\).

Under \(M_{XY}\), the clipped codegree \(\mathbb E_z a_{XZ}(x,z)a_{YZ}(y,z)\) is at most \((KB)^2\max_z\mu_Z(z)\), since an \((x,y)\) on the supported graph can have at most the true completion in both adjacency supports. In particular the Markov version implies an \(M_{XY}\)-set of mass at least \(1/2\) on which both rows are good and \(C(x,y)=\mathbb E_z(u_x-1)(v_y-1)\le-1/2\). By Cauchy--Schwarz under \(S_{XY}\) this set has \(S_{XY}\)-mass at least \(\delta^2/4\). Since \(k\) is even,
\[
\mathbb E\, s_{XY} C^k \ \ge\ (\delta^2/4)2^{-k}\ \ge\ 4^{-k}.
\]

## Weighted positive self moments

For each \(k\)-tuple of independent \(Z\)-labels, put \(F(x)=\prod_\ell(u_x(z_\ell)-1)\), \(G(y)=\prod_\ell(v_y(z_\ell)-1)\). The nonnegative block form gives Cauchy--Schwarz for these cross and self pairings. Average over the tuple and apply Cauchy--Schwarz once more. One of the self kernels, say \(h_X\), has
\[
\mathbb E_{x,x'}\,h_X(x,x')\bigl(K_u(x,x')-1\bigr)^k\ge 4^{-k},
\qquad K_u(x,x')=\mathbb E_z u_x(z)u_{x'}(z).
\]
Every nonnegative integer centered moment in the same weighted self space is nonnegative, by the analogous expansion into the \(h_X\)-form evaluated on one function twice. Hence binomial expansion and \(p=8k\) give \(\mathbb E h_X K_u^p\ge2^k\).

## Positive uncentered comparison

For fixed \((z_1,\ldots,z_p)\), the product \(J(x)=\prod_\ell u_x(z_\ell)\) lies in \([0,D^p]\). Layer cake on \(J(x)J(x')\) and the upper-cut hypothesis give
\[
\mathbb E h_X(x,x')J(x)J(x')
 \le 1.01(\mathbb E J)^2+D^{2p}\sqrt{\tau}.
\]
The error uses only that a rectangle of product mass below \(\tau\) has \(h_X\)-mass at most the smaller marginal mass, hence at most \(\sqrt{\tau}\). Averaging over the tuple implies \(\mathbb E K_u^p\ge(2^k-10^{-3})/1.01\). Since \(K_u\le D^2\) and \((21/20)^{8k}\le 2^{k-1}\) for \(k\ge4\), the event \(K_u>21/20\) has product mass at least \(2^{k-2} D^{-2p}\). Both rows there are good because a normalized bad row is the constant one.

Choose a row \(x\) for which the set \(U\) of good rows \(x'\) satisfying that codegree bound has marginal mass at least \(2^{k-2}D^{-2p}\). The function \(T(z)=\mathbb E_{x'\in U} a_{XZ}(x',z)\) has \(\mathbb E_z u_x T>(99/100)(21/20)\). Its pointwise bound is \(KB\). Thus \(V=\{T>1.02\}\) has marginal mass at least \(0.019/(DKB)\), by bounding the contribution from \(V\) using \(u_x\le D\). The product mass of \(U\times V\) is at least \(\tau\) and its relative gain is strict, by the definition of \(V\). The argument interchanges the two adjacent pairs if the \(Y\)-form has the large moment.

Since \(\log(1/\tau)=O((1+\log(1/\delta))(1+\log(1/\delta)+\log B))\), this eliminates inverse-tilt scale loss when the adjacent caps are polylogarithmic, all three requisite upper-cut comparisons hold, and an appropriate positive-form envelope exists. The proof supplies neither those caps nor such an envelope on an arbitrary corner-free optimizer.

## A Cayley criterion and a comparison with the thin-envelope obstruction

One may replace the off-diagonal entry in the block form by \(c s_{XY}\) for \(0<c\le1\). The proof uses \(c\delta^2/4\) in the lower cross-moment estimate and takes \(k\) to be the least even integer at least four with \(2^k\ge4/(c\delta^2)\). Thus constant \(c\) costs only an absolute change. More generally a nonnegative off-diagonal entry dominating \(c s_{XY}\) suffices since the even cross moment has nonnegative integrand. The block form need not be an additive law.

For uniform \(X,Y=G\) on a binary vector group, let \(s_{XY}(x,y)=t(x+y)\) with \(t\) of mean one. It is enough to find a nonnegative mean-one \(g\) of nonnegative Fourier coefficients and
\[
 \sup_\xi \big|\widehat t(\xi)-\widehat g(\xi)\big|\le b
\]
for \(0\le b\le1\), such that \(g(x+x')\) has the requisite upper-cut comparisons with a little slack. In fact let \(k_0=(g+b|G|1_{\{0\}})/(1+b)\) and use \(h_X=h_Y=k_0(x+x')\) and off-diagonal \(c s_{XY}\), \(c=(1+b)^{-1}\). The block form is nonnegative by Fourier orthogonality, because each diagonal coefficient dominates the absolute off-diagonal coefficient. The atom's rectangle mass at product cut scale \(\tau\) costs relative error at most \(b/\sqrt\tau\), since it has uniform marginals. Thus this works even when \(t\) itself has an arbitrarily large pointwise cap.

In the principal thin Cayley component of [the envelope obstruction](../next_sparse/MajorantObstruction.md), the product bias \(g(z)=\prod_i(1+\beta\chi_i(z))\) has nonnegative Fourier coefficients. Its normalized truncation differs in \(L^1\) by \(O(e^{-B_0/2})\), where \(B_0\) is the bias-entropy parameter in that construction. Therefore its Fourier sup distance is also \(O(e^{-B_0/2})\). The Bernoulli realization of the thin indicator supplies a still smaller Fourier error by enlarging the auxiliary dimension. With \(B_0\) bigger than the needed polynomial test scale, the Cayley criterion applies to the principal component. Its adjacent reference kernels are both 1, and the product bias has upper rectangle mixing by the elementary noise estimate proved in that obstruction. This shows the positive-form criterion avoids the obstruction to dominating the principal thin reference by a family with exponentially precise simple graph moments. This comparison concerns only a reference component, which has corners. No whole-group reduction to such a component and no positive-form construction for general corner-free inputs follows.
