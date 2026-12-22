# Graph contradiction in one inherited cyclic chart

This is the graph part of a possible prime-cyclic proof. Chart selection and local sifting inputs are explicit. It uses [the soft objective](SoftOuterPenalty.md), [the boundary calculation](../../reviews/conditional_window_review.md), and [height–mass selection](../exact_soft_gate/HeightMassWitness.md).

## Selected chart and approximate stationarity

The chart has large physical windows of sizes \(h,(1+o(1))h\) and a small regular sum window \(V\). Inherited independent priors \(P_X,P_Y\) have relative caps \(\max hP_i\le \exp[O(a^4)]\). Their \(F_\zeta\) lies within \(g=O(\theta)\) in log value of the parent optimum. All reweightings of the same chart and the smaller compatible charts below have value at most \(e^{O(g)}F_\zeta\) with the same fixed parameters.

Assume raw \(b_i=hP_i\) passes upper relative cuts at \(\tau=\exp[-O(a^7)]\), in the full chart and with row weights on much smaller matched windows. Assume \(P_Z(z)=(1\pm\varepsilon)/h\) on all but \(\exp[-O(a^4)]\) of uniform sum mass with a sufficiently large constant, and the chart order exceeds the size gate. The cuts use test-weight density bounds relative to their own windows. These assumptions must all be acquired from the same parent no-gain condition.

Let \(F_0^p=\mathbb E_{Q_Z}F_z^p\), \(Q=P_XP_Y\mid Z\in V\). The tested convolution and caps imply \(q=P_Z(V)\asymp |V|/h\), \(F_0\ge e^{-O(a)}\), and caps \(\exp[O(a^4)]\) on the densities of \(Q_Z,\nu\) against uniform on \(V\). Write \(T_Z\) for the denominator-good \(z\)'s, which carry nearly all \(\nu\)-mass.

For normalized variation \(P_i e^{t h_1}\), \(|h_1|\le1\), each positive fiber log score and log prior mass has bounded first and second derivatives. The outer log-sum adds a variance term and gives \(|(\log F_\zeta)''|\le Cp\). The near-optimality error \(O(g)\) bounds directional derivatives by \(O(\sqrt{pg})\), hence the \(L^1\) defect of soft stationarity is small. In particular \(M_i,S_i\) have TV distance \(O(1/p+\sqrt{pg})\). On a set where \(P_i>2\gamma M_i/\zeta\) or \(Q_i>2\gamma M_i/(1/p-\zeta)\), the negative defect is at least \(\gamma M_i\). The \(M\)-mass discarded for either bound incurs no inverse-\(\zeta\) loss.

## Repair on this particular inherited law

The \(X\)-projection of \(S\) restricted to \(T_Z\), relative to \(P_X\), has density \(\mathbb E_\nu 1_{T_Z}P_Y(z-x)/P_Z(z)\). Raw upper cuts bound its average on every \(P_X\)-set of mass at least \(\tau\) by \((1+\varepsilon)/(1-\varepsilon)\). Smaller cuts have negligible mass by the absolute cap. Its total mass is near one, so \(\|S_X-P_X\|_{\rm TV}=O(\varepsilon)\) plus negligible errors. Likewise for \(Y\) and for \(Q_i,P_i\) using \(Q_Z\) in place of \(\nu\). Thus on retained large-mass role sets \(T_i\), all \(M_i,P_i,Q_i\) compare by \(1+o(1)\) pointwise, by TV and the small stationarity defect.

Retain \(M\) on these role sets, \(T_Z\), and \(dM/dS\le K=\exp[O(a)]\). The adjacent kernels \(a_{XZ},a_{YZ}\) against \(\mu_X\otimes\nu,\mu_Y\otimes\nu\), \(\mu_i=M_i\), have row and column integrals at most one and \(a_{XZ}(x,z)\le CKb_Y(z-x)\), \(a_{YZ}(y,z)\le CKb_X(z-y)\). The caps are \(A_0=\exp[O(a^4)]\). This uses the true conditional law \(S^z(x)=P_X(x)P_Y(z-x)/P_Z(z)\) on the retained support.

## Latent first comparison

Use the reviewed two-center cover of the actual prior \(Q\) on the wedge. The windows \(I_w=w+C\), \(J_v=v+C\) are tiny relative to \(V\), with the center pair in the compatible near-sum set. The product-center mixture \(R\) dominates \(Q\) at constant cost, and the lifted centers at every original wedge point are independent uniform translates of its coordinates. Thus the cross retained tilt obeys the original \(\exp[O(pL)]\) domination bound on this latent lift.

Assume the compatible upper marginal tests give, outside a small amount of lifted marginal mass, centers with \(M_i(I_w)\) and \(P_i(I_w)\) within \(1+o(1)\) of \(|C|/h\). This follows by integrating the upper window bounds for \(P_i\), using the near equality in absolute TV of \(M_i,P_i\), and counting window centers. The normalized window priors then have log caps \(O(a^4)\) relative to uniform in those windows. Trim bad centers under the retained witness before using likelihood domination.

The raw codegree on the cross support has only its designated possible common neighbor, so it is at most \(A_0^2\max_z\nu(z)\). For good adjacent rows (integral at least \(99/100\)), normalize to mean one and use constant one on bad rows. On a majority of retained cross mass, the centered codegree is at most \(-1/2\). After center trimming its mass remains bounded below by an absolute constant. Domination on the center lift gives an even cross \(k\)-moment at least \(4^{-k}\) for \(k=O(pa)=O(a^2)\). Tensor expansion and Cauchy–Schwarz first in each center and then on the center law give at least this much centered self moment on one side and one good localized center. This uses the normalized prior inside that particular small window as the self baseline.

Take the witness of [HeightMassWitness.md](../exact_soft_gate/HeightMassWitness.md) in the selected window \(I\). Its mass \(w\) and height \(t_*>21/20\) satisfy \(t_*w^{1/(2P_*)}>21/20\), with \(P_*=8k\). Write \(R_*=4/w\), and use the usual adaptive good-pair conditional profiles \(h_{x'}\) relative to the normalized window prior \(u=P_X|I\) and partner density \(\rho\) relative to \(u\). They have cap \(R_*\). Put \(T(x',z)=\mathbb E_{u}h_{x'}(x)a_{XZ}(x,z)\). Then \(T\le A_0\), and
\[
 \mathbb E_{\rho u\otimes\nu} a_{XZ}(x',z)T(x',z)>(99/100)^2t_* .
\]

## Local adaptive comparison and size cancellation

Write \(m_I=M_X(I)\), and take \(h_0=h_{x'}\,du/dM_X\), supported on the retained first-role vertices in \(I\). Its \(M_X\)-mean is one, and \(h_0\le (1+o(1))h_{x'}/m_I\) there. Include the second-role multiplier \(1_{T_Y}\). The reviewed full-regular smaller-window test and averaging give the local multiplier inequality of ConditionalOuterWindows, with the additional factors from the soft penalty. Up to the small reviewed boundary error, its upper bound is
\[
 e^{O(pg)}(|I|/h)^{p\theta}
 e^{O(p\zeta\log(h/|V|))}
 (\mathbb E_{P_X}h_0^r)^{p\zeta}
 (\mathbb E_{Q_X}h_0^r)^{1-p\zeta},
 \qquad r=1/(1-\theta).
\]
Allowing the second-role multiplier only reduces the tested denominator weights. The two expectations are at most \((1+o(1))m_I^{1-r}R_*^{r-1}\) by the retained marginal comparison. The geometric loss \(O(\zeta\log(h/|V|))\) is small by the chosen schedule.

For actual \(S^z\), use \(P_Z(z)\ge(1-\varepsilon)/h\) where \(T\) is supported and the expression for \(h_0\). Its conditional multiplier denominator is at most
\[
 (1+o(1))m_I^{1-r}R_*^{r-1}
          \mathbb E_{x\sim u}h_{x'}(x)b_Y(z-x).
\]
The raw upper-cut bound on this localized \(u\)-space and the \(\nu\)-space makes the final expectation at most \(1+o(1)\) except on a set of very small \(\nu\)-mass. Layer cake bounds the exceptional mass by \(O(e^J\tau R_*)\) for fixed tolerance. The error in the \(p\)-th moment of \(T\) uses \(T\le A_0\), independently of \(m_I\). Multiplying by the good denominator to power \(b\) gives powers \(m_I^{-p\theta}R_*^{p\theta}\); since \(m_I\approx|I|/h\), the geometric mass cancels. Thus \(\mathbb E_{\rho u,\nu}T^p\le (1+o(1))^p R_*^{p\theta}\) up to a negligible cutoff error.

Expand \(T^p\) over independent \(u\)-rows and use the same raw upper cuts for the positive transfer to \(b_Y(z-x')\). The small rectangle cap error is at most \(\tau e^J R_*^{p+1}A_0^p\), covered by log depth \(O(a^7)\). Hölder with the subprobability density \(\rho a_{XZ}\) and \(a_{XZ}\le CK b_Y\) bounds the raw overlap by \((1+\sigma)R_*^\theta\), contradicting the height–mass choice. The \(Y\) case is symmetric.

This closes the graph calculation conditional on the inherited-chart inputs. The remaining proof must actually produce one such chart, including its centered lower convolution test, the two scopes of raw upper cuts, and an admissible parent width/rank budget for all window probes.
