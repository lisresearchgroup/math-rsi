# Mixed fiber-norm potential and a binary quantitative bound

Let \(G=\mathbb F_2^d\), \(N=|G|\), and \(A\subseteq G^2\) be a nonempty corner-free set of density \(\delta\). Write \(L=\log(1/\delta)\), \(a=1+L\). The calculation below gives a binary bound of the form \(\log N\le C a^{52}\). It uses the soft coset sifting and arithmetic product repair from the local trial, and no additional assumption on the tilted marginals. Index losses, not the probability losses, are counted in this estimate.

## 1. Functional, stationarity, and caps

Take two probability priors \(P_X,P_Y\) and their independent law \(P=P_X\otimes P_Y\) on the additive plane \(z=x+y\). Write \(P_Z\) for the sum law and \(P^z\) for its conditional fiber law, with density \(f_z\) relative to uniform \(U_z\) on the \(N\)-point fiber. Put
\[
 F_z=\mathbb E_{U_z}1_A f_z^{1-\theta},
 \qquad
 F=\left(\mathbb E_{z\sim P_Z} F_z^p\right)^{1/p},
 \qquad p=\lceil C_p a\rceil,\quad \theta=c_\theta a^{-3}.
\]
Here \(C_p\) is a suitably large absolute constant, and then \(c_\theta\) is a suitably small absolute constant. Positive priors suffice for taking the maximum in the closure of the tuples consisting of the two priors and all their normalized conditional laws. That closure is compact and the objective continuous on it. On every fiber of positive \(P_Z\)-mass, the conditional law equals the conditioning of the product of the limiting priors. Zero-mass fibers do not affect the objective. Uniform priors give \(F\ge\delta\), by the power mean, and \(F\le1\) by conditional Hölder.

At a maximizer define \(\nu(z)=P_Z(z)F_z^p/F^p\), a probability mass function. Define \(S\) using sum law \(\nu\) and conditional law \(P^z\), and \(M\) with the same sum law and conditional tilt \(M^z\) proportional to \(1_A f_z^{1-\theta}\). Then \(S\) is in the product-factor closure, \(M\) is supported on \(A\), and
\[
 \frac{dS}{dP}=\frac{F_z^p}{F^p}\le e^{pL}.
 \tag{1}
\]
The left side is itself a one-role factor times the independent prior on \(X,Y\). For \(i=X,Y\), deform the \(i\)-th prior by a positive multiplier \(e^{th}\), normalizing it to a probability. This preserves the tuple closure. The derivatives of \(\log P_Z(z)\) and \(\log F_z\), for positive contributions, are respectively
\[
 \mathbb E_{S^z}h-\mathbb E_{P_i}h,\qquad
 (1-\theta)(\mathbb E_{M^z}h-\mathbb E_{S^z}h).
\]
Fibers of zero score or zero prior mass stay so during positive deformations. Stationarity therefore gives
\[
 (1-\theta)M_i=(1-\theta-1/p)S_i+(1/p)P_i\quad (i=X,Y),\qquad
 M_Z=S_Z=\nu.
 \tag{2}
\]
In particular \(\|M_i-S_i\|_{\rm TV}\le 1/[p(1-\theta)]\).

Take \(r=1/(1-\theta)\) and \(b=p(1-\theta)-1>0\). For nonnegative multipliers \(h_X^r,h_Y^r\), write \(H(x,y)=h_X(x)h_Y(y)\), \(t(z)=\mathbb E_{M^z}H\) and \(s(z)=\mathbb E_{S^z}H^r\). For nonzero prior normalization the new sum masses are \(P_Z(z)s(z)/(\mathbb E_{P_X}h_X^r\mathbb E_{P_Y}h_Y^r)\), and each new fiber score is \(F_z t(z)/s(z)^{1-\theta}\). If \(s(z)=0\), then \(t(z)=0\) and the new term is zero. At the optimum this gives the exact conditional inequality
\[
 \mathbb E_\nu\frac{t(z)^p}{s(z)^b}
 \le \mathbb E_{P_X}h_X^r\,\mathbb E_{P_Y}h_Y^r .
 \tag{3}
\]
One can take positive approximations to any zero multiplier to get the inequality on the displayed nonzero terms by continuity and nonnegativity. Conversely, when restricting to a coset cut, the child score is at least the expression computed on all positive terms by this approximation.

The global \(L^2\) likelihood bound is \(\|dM/dS\|_2\le F^{-1}\). Indeed in each fiber
\[
 \mathbb E_{S^z}(dM^z/dS^z)^2
 =F_z^{-2}\mathbb E_{U_z}1_A f_z^{1-2\theta}\le F_z^{-2}.
\]
Under \(\nu\), the average of \(F_z^{-2}\) is at most \(F^{-2}\), since \(p\ge2\) and the power mean of \(F_z\) decreases from exponent \(p\) to \(p-2\).

We also have a deterministic absolute bound on the marginal densities. Fix \(i=X\), let \(h_X=1_{\{x\}},h_Y=1\), and write \(m=M_X(x),s_0=S_X(x),u=P_X(x)\). The restricted candidate has fiber scores at most \(N^{-\theta}\) because every nonzero fiber reference lies on the single \(X\) point. On the other hand, the calculated ratio to the original optimum is at least \(m^p/(u s_0^b)\) in \(p\)-th powers, by Jensen for \((m',s')\mapsto m'^p/s'^b\). This function is jointly convex for \(0\le b\le p-1\). For instance write it as the perspective \((m')^p/(s'^q)^{p-1}\) with \(q=b/(p-1)\in[0,1]\), and use concavity of \(s'^q\) and monotone decrease in the second perspective coordinate. When \(m>0\), \(u,s_0>0\) by the support of the optimizer. By (2) and the weighted arithmetic-geometric mean,
\[
 u s_0^b\le m^{b+1}=m^{p(1-\theta)}.
\]
Thus \(N^{-\theta}/F\ge m^\theta\), and \(N M_X(x)\le F^{-1/\theta}\). The same holds for \(Y\). By (2), \(S_X,S_Y\) have densities at most \(2F^{-1/\theta}\) and \(P_X,P_Y\) at most \(p F^{-1/\theta}\). Finally \(N\nu(z)\le F^{-p} N P_Z(z)\le p F^{-p-1/\theta}\), by (1) and the cap of \(P_X\). These caps are all \(e^J\) with \(J=O(a^4)\).

## 2. Compatible gain for actual marginals and independent priors

Let \(H\le G\) have index \(K_0\). Fix an \(X\)-coset \(I\) and a sum coset \(J_0\), and use \(Y\)-coset \(J_0-I\). Write \(u=P_X(I)\), \(v=P_Y(J_0-I)\), and for \(z\in J_0\) write \(m_I(z)=M^z(X\in I)\), \(s_I(z)=S^z(X\in I)\). Retaining these prior cosets and translating to \(H\) gives
\[
 \left(\frac{F_{\rm child}}{F}\right)^p
 \ge\frac{K_0^{p\theta}}{uv}
       \mathbb E_\nu 1_{J_0}(z)\frac{m_I(z)^p}{s_I(z)^b}.
 \tag{4}
\]
This is the ratio formula of (3) for the cut together with the change of the uniform fiber baseline from \(N\) to \(N/K_0\), multiplying the conditional score by \(K_0^\theta\). The product sum law in the outer norm is a probability law in either group, so no additional size factor appears there.

Fix \(I\) and average the right sides of (4) over \(J_0\) with probabilities \(v=P_Y(J_0-I)\). Jensen gives some child with ratio in \(p\)-th powers at least \(K_0^{p\theta} m^p/(u s^b)\), where \(m=M_X(I),s=S_X(I)\). Zero weight cells contribute zero. By (2) and weighted arithmetic-geometric mean this is at least \((K_0 m)^{p\theta}\). At fixed \(u\), it is also at least
\[
 (K_0 u)^{p\theta}(1-\theta)^{-p}(1+p\theta)^{-(1+p\theta)}
 \ge (K_0 u)^{p\theta}e^{-(p\theta)^2/2}.
 \tag{5}
\]
For the first inequality minimize \([ (bs+u)/(p(1-\theta))]^p/(u s^b)\) over \(s>0\). The unique minimum is at \(s=u/(1+p\theta)\). For the second use \((1+t)\log(1+t)\le t+t^2/2\) and \(-\log(1-\theta)\ge\theta\). Symmetry gives the same gains in the \(Y\)-role.

Fix \(J_0\) instead. Sum (4) over \(I\) with weights \(u v/P_Z(J_0)\). In each fiber the sums of \(m_I\) and \(s_I\) are one. Convexity gives \(\sum_I m_I^p/s_I^b\ge K_0^{-p\theta}\). Thus some child has \((F_{\rm child}/F)^p\ge \nu(J_0)/P_Z(J_0)\).

For any assigned small absolute spread tolerance \(\eta>0\), these estimates allow iteration until all \(S_i\) have normalized mass at most \(1+\eta\) on every coset up to a prescribed codimension \(D_0\). Use \(p\) large enough that \(S_i/M_i\le 1+\eta/10\) for \(i=X,Y\) and \(p\theta\le\eta/10\). If an \(M_X,M_Y,P_X,P_Y\) coset has relative density at least \(1+\eta/4\), (4)-(5) and their consequences give log gain at least \(c\theta\eta\). If none does, \(P_Z(J_0)\le(1+\eta/4)/K_0\) by convolution of the two quotient priors. Therefore any \(S_Z\) coset with normalized mass \(>1+\eta\) also gives a child of log gain at least \(c\eta/p\ge c\theta\eta\). This proves the asserted iteration criterion. Fix the initial \(a,p,\theta\) throughout, so \(F\ge e^{-L}\) remains valid. At most \(O(a^4)\) improvements occur before reaching terminal spread at codimension \(D_0\), unless the binary rank is already below the size threshold needed for the remaining test.

## 3. Terminal upper tests on the actual reference marginals

Write \(\sigma_i=S_i\) for probability laws and \(\mu_i=N\sigma_i\) for uniform-relative densities. For distinct \(i,j,k\), define the raw pair proxy \(s^0_{ij}(x_i,x_j)=\mu_k(x_k)\) where the omitted coordinate is the additive completion. It lives on the product baseline \(\sigma_i\otimes\sigma_j\) and has absolute cap \(e^J\). Fix a sufficiently small absolute \(\varepsilon_0>0\) for both product repair and the final codegree comparison. Use the [soft weighted sifting of cut correlations](../cayley_next/OneMarginalSpreadGate.md) in the following parameter ranges.

- A raw proxy rectangle of mass at least \(\zeta=\exp(-C_\zeta a^6)\) has normalized \(s^0\)-mass at most \(1+\varepsilon_0\). Otherwise the two restricted normalized marginal densities used as tests have uniform caps \(e^J/\zeta\). A Hölder exponent \(O(1+J+\log(1/\zeta))=O(a^6)\) preserves a fixed fraction of the excess. Soft sifting against the omitted \(\mu_k\) gives log density \(O(a^{12})\) for the sifted weights. The sample and annihilator rank bound costs \(O(a^{48})\) and gives a coset gain at least \(c\varepsilon_0\) in \(\mu_k\). More explicitly use the weighted version of the [cross-correlation sift](../density/one-dimensional-increment.md), representing a normalized test density divided by its cap as a fractional set. Products of fractional sets still lie in \([0,1]\). The absolute bounds on both input densities bound the logarithm of the inverse mean of each sifted weight by the moment order times the logarithmic input caps. Normalizing those weights gives the same Hoeffding, change-of-measure, and Fourier estimates as for indicator sets.
- The mixed convolution of the other two \(\mu\)'s differs from one by at most \(\varepsilon_0\) except on \(\mu_i\)-mass \(\tau_{\rm deg}\ll\varepsilon_0 e^{-J}\). For this choose even moment order \(p_0=O(1+J)\) with a large constant. Nonnegative centered self-correlation moments and binomial amplification reduce a violation of the required \(L^{p_0}\) bound in centered self-correlation to a fixed upper uncentered moment excess. The same soft sifter costs only \(O(a^{32})\) in rank. Then the mixed centered \(L^{p_0}\) bound follows by Fourier-tuple Cauchy–Schwarz, since each centered self-correlation has nonnegative Fourier coefficients. Markov yields the stated exceptional \(\mu_i\)-mass after the cap \(e^J\) converts ambient to \(\mu_i\) exceptional mass. This is exactly the degree-repair acquisition of [OneMarginalSpreadGate.md](../cayley_next/OneMarginalSpreadGate.md).

Take \(\eta\) less than both sifter gains in Section 2, and take \(D_0=C a^{48}\) with sufficiently large constant. Hence terminal \(S_i\) spread guarantees both conclusions. Use the [arithmetic product repair](../density/reference-factor-repair.md) on these exact marginals of \(S\). The small rectangle cutoff error \(O(e^J\zeta)\) is negligible compared with \(e^{-J}\). When conditioning away degree-bad roles, the resulting marginals are dominated by the originals divided by \(1-3\tau_{\rm deg}\); the same cut comparison applies to their normalized fractional cuts, since its weighted sifting argument only uses the corresponding logarithmic caps. The repair yields a product event \(T=T_X\times T_Y\times T_Z\) of \(S\)-mass \(1-O(\tau_{\rm deg}+\sqrt{\varepsilon_0})\) where
\[
 S(x,y,z) \le (1+\varepsilon_1)N^{-2}\mu_X(x)\mu_Y(y)\mu_Z(z)
 \quad (x+y=z),
 \tag{6}
\]
with \(\varepsilon_1=O(\tau_{\rm deg}+\sqrt{\varepsilon_0})\). The event includes the degree-good roles. It also has \(M\)-mass \(1-O(\tau_{\rm deg}+\sqrt{\varepsilon_0}+1/p)\) by total variation of individual marginals from (2).

We will need the coarse \(K_{2,2p_s}\) upper moment of \(s^0_{ij}\) for \(p_s=O(a^2)\), with constants determined by Section 4. Here a bound \(\exp(O(p_s))\) suffices. Fix one or zero previously sampled rows and apply the upper rectangle estimate to the nonnegative profile given by their product. At small product mass the integral has error at most \(e^J\zeta\) by the proxy cap. The row-by-row estimate in [CayleyAcquisition.md](../score_model/CayleyAcquisition.md) then bounds the two-row codegree by \((1+\varepsilon_0)^2+O(e^{2J}\zeta^{3/4})\) except on row pairs of probability at most \(2\zeta^{1/4}\). The exceptional codegree is at most \(e^{2J}\). Its contribution to moment \(2p_s\) is at most \(2e^{4p_sJ}\zeta^{1/4}\), negligible when \(C_\zeta\) is large enough. Thus the desired coarse upper moment follows. This argument does not require a tolerance of order \(1/p_s\).

## 4. A positive independent cross test

Restrict \(M\) to \(T\), to \(dM/dS\le K\) for \(K=C e^{2L}\), and to \(M_i\le(1+\varepsilon_2)S_i\) in both roles \(i=X,Y\). Here \(\varepsilon_2\) is a sufficiently small fixed constant. The likelihood removal loses at most \(1/C\) by the global \(L^2\) bound. The \(i\)-th marginal removal loses at most \((1+1/\varepsilon_2)\|M_i-S_i\|_{\rm TV}\), which is small for \(C_p\) sufficiently large. Divide the retained law by \(1+\varepsilon_2\) and call it \(Q\). The probability lost can be made less than any assigned small absolute constant by the choices just made. Its marginal measures are bounded above by the respective \(\sigma_i\).

Let \(a_{ij}\) be the pair densities of \(Q\) against \(\sigma_i\otimes\sigma_j\). Each row and column has integral at most one. By (6), \(a_{ij}\le K' s^0_{ij}\) with \(\log K'=O(a)\), and the absolute cap is \(A_0=K'e^J\). For the cross pair \(X,Y\), (1) and the formula \(P_i\le p(1-\theta)M_i\) give
\[
 a_{XY}\le K e^{pL} C p^2 ,
 \tag{7}
\]
since the retained \(X,Y\) vertices have \(M_i\le(1+\varepsilon_2)S_i\).

The two adjacent kernels are \(a_{XZ},a_{YZ}\). Call a row good when its integral is at least \(99/100\). Each set of bad rows has \(\sigma_i\)-mass at most \(100(1-\|Q\|)\). Normalize each good adjacent row to a density, writing \(u_x,v_y\), and replace each bad row by the constant one. For \((x,y)\) in the cross support of \(Q\), the product of the two unnormalized rows can be nonzero at most at the designated additive completion \(z=x+y\). Any other \(z\) gives the two nonzero-step arms and the base in \(A\). Therefore its unnormalized integral is at most \(A_0^2e^J/N\), negligible once \(\log N\ge C(1+J)\) with large constant. Consequently on a set of \(Q_{XY}\)-mass \(>1/2\),
\[
 C(x,y)=\mathbb E_{\sigma_Z}(u_x-1)(v_y-1)\le-1/2.
\]
By (7) its independent mass is \(\exp[-O(pL+a+\log p)]\). Choose even \(k=O(pL+a+\log p)=O(a^2)\), large enough that \(\mathbb E C^k\ge 4^{-k}\), and put \(p_s=8k\).

Tensor expansion in the \(Z\) variable and Cauchy–Schwarz show that one of the two self-codegree centered \(k\)-th moments is at least \(4^{-k}\). Every integer-order centered self moment is nonnegative, since its tensor expansion is an average of squares. The binomial term at order \(k\) yields self-codegree uncentered \(p_s\)-th moment at least \(\binom{p_s}{k}4^{-k}\ge2^k\). For specificity suppose this is the \(X,Z\) side. The upper self-codegree moment of order \(2p_s\) is \(\exp[O(a p_s)]\). To see this, restrict \(s^0_{XZ}\) to degree-good \(X,Z\) and divide by \(1+\varepsilon_0\) to give marginal integrals at most one. Its \(K_{2,2p_s}\) moment is bounded by the coarse bound above. Padding the restricted proxy by averaging with the constant one bounds its self-codegree by the average of one and the old self-codegree with respective weights \(3/4,1/4\). Jensen preserves the coarse bound. The capped likelihood of the retained kernel and the normalization of good rows bound \(u\) pointwise by \(O(K')\) times the padded kernel, including on bad rows where \(u=1\). This proves the upper bound.

Splitting the \(p_s\)-th moment at \(21/20\) and applying Cauchy–Schwarz now gives a symmetric witness \(W\subset X^2\) of independent mass \(w\ge\exp[-O(a^3)]\) where normalized self-codegrees exceed \(21/20\). Both rows of every such pair are good, since a normalized bad row is the constant one. Thus their raw \(a_{XZ}\) self-codegree exceeds
\[
 c_*=(99/100)^2(21/20)>1.029 .
 \tag{8}
\]
The same proof using the Y-side if selected is unchanged.

## 5. Adaptive profile contradiction from (3)

For each \(x'\), write \(w(x')=\mathbb P_{x\sim\sigma_X}[(x,x')\in W]\). Restrict to \(w(x')\ge w/2\) and normalize the density \(w(x')\) on that event, obtaining a probability density \(\rho(x')\le2/w\). This is possible because the removed \(w(x')\) integral is at most \(w/2\). For each retained \(x'\), let \(h_{x'}(x)=1_W(x,x')/w(x')\), a probability density relative to \(\sigma_X\), bounded by \(R_0=4/w\). Its support is among the retained good rows and hence in \(T_X\), where \(M_X\le(1+\varepsilon_2)S_X\). At unretained \(x'\) the choice of profile is immaterial. Use \(a_1=a_{XZ}\) and set
\[
 T(x',z)=\mathbb E_{x\sim\sigma_X} h_{x'}(x)a_1(x,z).
\]
The column bound gives \(T\le R_0\). It is zero when \(z\notin T_Z\). By (8),
\[
 \mathbb E_{\sigma_X\otimes\nu}\rho(x')a_1(x',z)T(x',z)>c_* .
 \tag{9}
\]

For each retained \(x'\), test (3) with \(h_X=h_{x'}\) and \(h_Y=1_{T_Y}\). Write \(t_h,s_h\) for the resulting conditional averages of \(H,H^r\) under \(M^z,S^z\). We have \(T(x',z)\le t_h(z)\) because \(Q\) is a submeasure of \(M\) restricted to \(T_Y\). The right side of (3) is at most \(C p R_0^{r-1}\): by (2) and the retained support of the profile, \(P_X\le Cp\sigma_X\) on its support, and \(\mathbb E_{\sigma_X}h_{x'}^r\le R_0^{r-1}\).

On \(T_Z\) the denominator in (3) obeys
\[
 s_h(z)=\mathbb E_{S^z}h_{x'}(X)^r 1_{T_Y}(Y)
 \le (1+\varepsilon_1)\mathbb E_{x\sim\sigma_X} h_{x'}(x)^r s^0_{XZ}(x,z).
 \tag{10}
\]
This follows from (6) on the product event \(T\), since the \(X\)-profile is supported in \(T_X\) and the \(Y\)-multiplier restricts to \(T_Y\). In particular it estimates the actual conditional denominator with its own vertex restrictions. For any \(V\subset T_Z\), use the positive cut estimate and layer cake in \(h_{x'}^r\) to get
\[
 \int_V s_h\,d\nu
 \le (1+\varepsilon_1)(1+\varepsilon_0)R_0^{r-1}\nu(V)
        +(1+\varepsilon_1)e^J\zeta R_0^r .
 \tag{11}
\]
Here the integrals on product cuts of mass \(<\zeta\) use the absolute proxy cap. Fix a very small absolute \(c_1>0\), for example \(10^{-3}\). Choose \(\theta\log R_0\) sufficiently small so the first coefficient in (11) is at most \(1+c_1/2\); this is possible since \(\log R_0=O(a^3)\), \(\theta=c_\theta a^{-3}\). The exceptional \(V=\{z\in T_Z:s_h(z)>1+c_1\}\) has mass at most \(O(e^J\zeta R_0^r)\), uniformly in the profile. On its complement within \(T_Z\), (3) and \(b=p(1-\theta)-1\ge0\) give
\[
 \mathbb E_{\nu} T(x',z)^p
 \le (1+c_1)^p Cp R_0^{r-1} +O(e^J\zeta R_0^{p+r}).
 \tag{12}
\]
The second term is the bad set estimate with \(T\le R_0\). At zero denominator both conditional numerators vanish. Outside \(T_Z\) we already have \(T=0\).

Average (12) in \(\rho\). For the upper cut transfer to \(s^0_{XZ}\), expand \(T(x',z)^p\) using \(p\) independent row positions \(x_1,\ldots,x_p\). Its product with \(\rho(x')\), for fixed positions, separates as a function of \(x'\) bounded by \(R_0^{p+1}\) and a function of \(z\) bounded by \(A_0^p\). Layer cake for these two profiles gives
\[
 \mathbb E_{\sigma_X\otimes \nu}\rho\,s^0_{XZ} T^p
 \le (1+\varepsilon_0)\mathbb E_{\sigma_X\otimes\nu}\rho\,T^p
       +e^J\zeta R_0^{p+1}A_0^p.
 \tag{13}
\]
Both additive errors in (12) and (13) are negligible because \(J=O(a^4)\), \(p=O(a)\), \(\log A_0=O(a^4)\), \(\log R_0=O(a^3)\), and \(\log(1/\zeta)=C_\zeta a^6\). The constants in \(\log R_0\) here use the coarse upper grid bound \(\exp(O(p_s))\), whose constant is absolute once its bad-row contribution is made negligible. In particular this choice of \(c_\theta\) is independent of the cutoff-depth constant required by \(J\).

Hölder under the subprobability measure with density \(\rho a_1\), and \(a_1\le K's^0_{XZ}\), give
\[
 \mathbb E\rho a_1T
 \le (K')^{1/p}\big(\mathbb E\rho s^0_{XZ} T^p\big)^{1/p}.
\]
For sufficiently large \(C_p\) the factor \((K')^{1/p}\) and the \(p\)-th root of \(Cp R_0^{r-1}\) are each arbitrarily close to one. The fixed small errors \(\varepsilon_0,\varepsilon_1,c_1\) and the displayed additive errors thus make this bound strictly less than \(1.029\), contradicting (9). If the \(Y,Z\) side is selected instead, exchange \(X\) and \(Y\) throughout this adaptive argument.

It follows that no terminal high-rank binary optimizer remains. The total rank loss before terminal spread is \(O(a^4)\cdot O(a^{48})=O(a^{52})\), and the clipping size gate is \(O(a^4)\) in \(\log N\). This closes the binary mathematical case within the stated exponent, subject to review of the cited same-trial soft sifting and repair lemmas. It does not implement that chain in Lean.

The sifting annihilator argument yields a corresponding conditional size threshold \(O(a^{52}\log(2\exp G))\) in arbitrary finite abelian groups: take the common kernel of the selected characters, with log index at most their number times \(\log(\exp G)\), and use the usual reflections in the correlation formulas. The graph proof and optimizer comparisons do not use exponent two. This covers groups of sufficiently small logarithmic exponent relative to the original required threshold. For groups of large exponent a genuine cyclic or Bohr-local iteration is still needed.
