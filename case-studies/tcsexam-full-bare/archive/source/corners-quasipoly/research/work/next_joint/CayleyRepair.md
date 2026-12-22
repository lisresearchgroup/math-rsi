# Cap-free repair with two flat marginals

Let \(S\) be in the closure of product-factor laws on the additive surface over a finite abelian group \(G\). Let its first and second marginals have densities in \([1-\epsilon,1+\epsilon]\) relative to uniform, and let \(t=|G|S_Z\) be the density of its third marginal. Assume \(\sup_{\chi\ne1}|\widehat t(\chi)|\le\gamma\) for sufficiently small absolute \(\gamma\). Let \(R\) be the additive law with \(Z\sim S_Z\), \(X\) uniform independently of \(Z\), and \(Y=Z-X\). Then \(S\) has a factorization \(dS/dR=\exp(\phi_X+\phi_Y+\phi_Z)/Z_0\) with each \(\phi_i\) centered under \(S_i\), and
\[
 \sum_i\mathbb E_{S_i}|\phi_i|\le C\epsilon,\qquad
 1-C\epsilon^2\le Z_0\le1.
\]
In particular, trimming only \(O(\epsilon/\alpha)\) of any law with the \(S\) marginals yields an \(S/R\) comparison in \([1-O(\alpha),1+O(\alpha)]\) on the retained support, for any fixed small \(\alpha>0\) and \(\epsilon\) sufficiently smaller. There is no absolute bound on \(t\).

## A cap-free \(L^1\) inequality from weak pair spectral mixing

For a joint law with coordinate marginals \(\lambda_i\), assume the mean-zero conditional expectation operators for each pair have \(L^2\) norm at most \(\gamma\). Then for functions \(f_i\) each centered under \(\lambda_i\), one has \(\mathbb E|\sum_i f_i|\ge c\sum_i\mathbb E|f_i|\) for some absolute \(c>0\), provided \(\gamma\) is sufficiently small. Here there are three roles. Normalize \(A=\sum_i\mathbb E|f_i|=1\) and fix \(T=10^4\).

Write \(a_i=|f_i|\). On the event \(\max_i a_i>T\), bounding the absolute sum below by its largest magnitude minus the other two gives
\[
 |\textstyle\sum_i f_i|\ge
 \sum_i a_i 1_{a_i>T}
  -2\sum_{i<j}\min(a_i,a_j)1_{\max(a_i,a_j)>T}.
\]
It holds also when all magnitudes are at most \(T\), since its right side is then zero. By layer cake and the pair \(L^2\) mixing inequality,
\[
\begin{split}
 \mathbb E[\min(a_i,a_j)1_{a_i>T}]
 &=\int_0^\infty\Pr[a_i>\max(T,s),a_j>s]\,ds\\
 &\le T^{-1}\mathbb E a_i\,\mathbb E a_j
       +\gamma\sqrt{\mathbb E a_i\,\mathbb E a_j}.
\end{split}
\]
The last term follows from Cauchy--Schwarz in \(s\). The analogous term with \(a_j>T\) is the same bound. Thus if the total \(L^1\) tail mass exceeds \(1/100\), the displayed pointwise inequality gives the desired constant for small \(\gamma\). Otherwise clip each \(f_i\) to zero on its tail and recenter. The total \(L^1\) change is at most \(2/100\). One of the resulting \(\psi_i\) has \(L^1\) norm at least \(0.98/3\). Jensen after conditioning on its role gives
\[
 \mathbb E|\sum_i\psi_i|\ge \|\psi_i\|_1-\gamma\sum_{j\ne i}\|\psi_j\|_2.
\]
Each \(\|\psi_j\|_2\) is bounded in terms of the absolute \(T\) since the functions are bounded and their \(L^1\) norms are at most \(1.02\). Small \(\gamma\) and restoring the tails prove the claim in this case too.

## Applying coercivity to the factorized law

The \(XZ,YZ\) pairs of \(R\) are independent and its \(XY\) conditional operator, up to reflection, has nontrivial Fourier multipliers \(\widehat t\). Thus the preceding inequality applies to \(R\). First assume ordinary positive factors on the marginal supports. Write
\[
 g=\phi_X(X)+\phi_Y(Y)+\phi_Z(Z),\qquad dS/dR=e^g/Z_0
\]
with the factors centered under \(S_i\), and set \(A=\sum_i\mathbb E_{S_i}|\phi_i|\). The first two \(R\) marginals are uniform and the last one is \(S_Z\), so \(|\mathbb E_R g|\le O(\epsilon)A\). Recenter each factor under \(R\), apply coercivity, and restore the subtracted constants to get \(\mathbb E_R|g|\ge c'A\) for sufficiently small \(\epsilon\). Therefore \(\mathbb E_Rg_+\ge c''A\). Since \(D(S\Vert R)=-\log Z_0\ge0\),
\[
 1\ge Z_0=\mathbb E_R e^g\ge1-C\epsilon A+\tfrac12(c''A)^2 .
\]
This uses \(e^v\ge1+v+v_+^2/2\) and Jensen. It gives \(A=O(\epsilon)\) and \(Z_0\ge1-O(\epsilon^2)\).

For a limiting factor law restrict approximants to the positive support of \(S_Z\), then renormalize. They converge to \(S\), with the first two marginal densities converging pointwise to the nearly uniform ones and their third-marginal Fourier coefficients converging as well. Apply the ordinary-factor bound to each, using their own Cayley baseline and centering. The bound makes all centered logs uniformly bounded on the finite marginal supports, because every marginal weight there has a positive limit. Take a convergent subsequence of the factors and then pass the inequality to \(S\).

## Same-law positive-kernel caller

The following explains how to apply [PositiveKernelTransfer.md](PositiveKernelTransfer.md) at the repaired reference without assuming separate adjacent caps or rectangle mixing for \(S\).

Suppose \(M,S\) have the same coordinate marginals, \(M\) is supported on a corner-free set, and \(\|dM/dS\|_2\le\delta^{-1}\). Assume also the full product-cut optimum inequality \(M(E)\le S(E)^{1-\theta}\). Assume that the \(XY\) Cayley kernel of \(R\), scaled by some absolute \(c\ge1/2\), admits the positive block form of that transfer lemma with upper-cut factor \(1.01\) at the stated scale \(\tau\). Set \(K=2\cdot10^6\delta^{-2}\), \(D=2K\), choose \(k\ge4\) least even with \(2^k\ge 16/\delta^2\), put \(p=8k\), and use \(\tau=10^{-6}D^{-(4p+4)}\). Suppose \(D^2\max_zS_Z(z)\le1/100\) and \(\theta\log(1/\tau)\le.005\).

Choose a fixed sufficiently small log-factor threshold \(\alpha>0\), and take \(\epsilon\) small enough that the union of the three atypical vertex events has both \(S\) and \(M\) mass at most \(10^{-6}\). On the typical triple event \(T\), require \(S\le1.004R\), which follows from the repair with these absolute choices. Retain the subprobability \(M_0=M1_T1_{dM/dS\le K}\). It has mass at least \(1-2\cdot10^{-6}\), and \(M_0\le1.004KR\). View its pairs against the product of \(R\) marginals. Both adjacent pair kernels are bounded by \(1.004K\) since \(R\)'s adjacent pairs are independent. Their row and column integrals are at most \(1+\epsilon\), by domination by the original marginals. A row with integral at least \(99/100\) is good; the bad sets have \(R\) marginal masses less than \(1/100\) for the chosen small \(\epsilon\). Normalize good rows using the \(R_Z=S_Z\) marginal and assign constant one on bad rows. These profiles are bounded by \(D\).

A clipped pair \((x,y)\) in the support of \(M_0\) has normalized cross-codegree at most \(1/2\) when both rows are good, by the corner-free diagonal gate. The set \(W\) of such pairs with both rows good has original \(M\)-mass at least \(1/2\). Each \((x,y)\in W\) determines its typical triple. Cauchy--Schwarz gives \(S_{XY}(W)\ge\delta^2/4\), so \(R_{XY}(W)\ge\delta^2/(4\cdot1.004)\). In the positive block form with off-diagonal \(cR_{XY}\) this supplies the required \(4^{-k}\) lower cross moment. The weighted self-moment and positive uncentered layer-cake conversion now run unchanged against the \(R\) marginals. They produce an adjacent rectangle \(U\times V\) of \(R\)-product mass at least \(\tau\) with \(M_0\)-mass greater than \(1.02\) times that product mass. For example if this is in \(XZ\), the good rows ensure \(U\subset T_X\), and the \(Z\)-side test selecting a positive average ensures \(V\subset T_Z\).

Apply the global optimum inequality to the product cut \(E=\{X\in U,\ Z\in V,\ Y\in T_Y\}\) on the additive surface. Its \(M\)-mass is at least the clipped adjacent mass, and \(S(E)\le1.004R(E)\le1.004\) times the \(R\)-product rectangle mass. The optimum inequality and the assumed \(\theta\) bound contradict the strict gain. Crucially the other typical role is imposed in the test, so no small absolute exceptional mass is divided by the exponentially small cut size.

The fresh premise here is two pointwise nearly uniform marginals at the same optimizer, in addition to spectral mixing and a positive block envelope of the remaining actual marginal. Regularity of a separately chosen unweighted input law does not supply these optimizer premises.
