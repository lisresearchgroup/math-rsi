# Graph contradiction on the near-optimal inherited chart

Use the [inherited chart](InheritedCharts.md) and drop its primes. Here \(P_X,P_Y\) are the two selected chart priors, \(h\) is the physical fiber size, \(J\) is the regular sum window of size \(e\), \(q=P_XP_Y\{Z\in J\}=(1+O(\epsilon_d))e/h\), and \(Q=P_XP_Y\mid Z\in J\). Rebuild \(F_\zeta,S,M,\nu\) there with the actual \(S^z=P_XP_Y\mid Z=z\). All allowed local refinements and free prior reweightings have score at most \(e^\Delta F_\zeta\), where \(\Delta=g+\omega\) uses the parent comparison and inherited near-optimality.

The chart gives priors bounded by \(e^{J_0}/h\), \(\nu\) bounded by \(e^{J_\nu}/e\), and a small exceptional set where \(hP_Z(z)\) differs from one by more than \(\epsilon_d\). Both log caps are \(O(a/\theta+pa)\), \(a=1+L\). The true reference on good \(z\) is bounded by \((1+O(\epsilon_d))P_i(x_i)B_i(x_i,z)\), where
\[
 B_X(x,z)=hP_Y(z-x),\qquad B_Y(y,z)=hP_X(z-y).
\]

## Raw upper cuts

Use
\[
 \int_{U\times V} B_i\,d(\pi_i\otimes \rho)
 \le (1+\epsilon_u)\pi_i(U)\rho(V)+e^{J_0}\eta
\tag{1}
\]
for chart baselines \(\pi_i=P_i,\ \rho=\nu\) or \(\mu_J\), and for \(\pi_i=P_i|I'\), \(\rho=\nu\) on a near-geometric pivot \(I'\) of a fixed smaller regular Bohr shape \(C'\). Here \(\eta\) is the product cut cutoff. On a cut of mass at least \(\eta\), normalize both cut measures. The log caps relative to their Bohr windows are \(O(J_0+J_\nu+\log(1/\eta))\), using \(P_i(I')\asymp |C'|/h\) for pivots. Hölder and positive local sifting give an omitted prior increment for any violation, forbidden by (7) of [Inherited Charts](InheritedCharts.md). Small cuts use the \(e^{J_0}\) cap. Chart-wide cuts use \(J\) as the small window as in [Local Adjacent Sifting](../cyclic_local_caller/LocalAdjacentSifting.md). Its larger input chart may have the slightly shrunken \(C\). The sampling region can use its regular container \(C^+\) enlarged by the small shifts.

For the reverse pivot sift, let \(a\) be the normalized x-cut density relative to \(I'\) and put \(f(z)=|I'|^{-1}\sum_x a(x)B_i(x,z)\). For \(t\) in tiny \(E_0\) inside the pivot shape and \(d\) in a slight outer enlargement \(J^+\), set \(x=u+t,z=d+t\). Sample \(u\) on \(I'+E_0\) and use the two factors \(a(u+t)\) and \(hP_j(d-u)\). The prefactor is \(|I'+E_0|/|I'|\), near one. Because \(J^++t\supset J\), averaging \(t,d\) bounds the original positive moment on \(J\) up to \(|J|/|J^+|\). This gives soft independent inputs \(T\) on \(E_0\) and \(W\) on \(J^+\), with log caps \(R_s=O((1+J_0+J_\nu+\log(1/\eta))^2)\) at fixed \(\epsilon_u\).

For bounded-test smoothing, use \(H_D=1_D*T\) for the sifted high set \(D\). The empirical \(L^q\) and translation averaging proof of Local Adjacent Sifting takes \(q,\ell=O(1+R_s)\), translates good tuples by a small regular dilate \(E_1\) of \(E_0\), and measures errors in a slight enlargement of \(J\), where \(W\) is bounded in \(L^{q'}\). The set \(P\subset E_1\) of useful translates has log relative inverse density \(O((1+R_s)^4)\). The telescoping step permits smoothing by \(\Xi=(\mu_P\circ\mu_P)^{*\ell}\). The final Fourier comparison acts on \(T*\Xi\). Both it and \(T*\Xi*\mu_H\) lie in a slight enlargement \(E_0^+\), since \(2\ell E_1+H\) is tiny relative to \(E_0\). Cauchy–Schwarz gives
\[
 \|T*\Xi*\mu_H-T*\Xi\|_{L^1(U_G)}
 \le \sqrt{|E_0^+|/|G|}\|T*\Xi*\mu_H-T*\Xi\|_{L^2(U_G)}
 \le O(e^{R_s/2})(\rho_{\rm phase}+2^{-2\ell}).
\]
Laws in this display are densities relative to \(U_G\). Split at threshold \(1/2\) for the \(\mu_P\) spectrum and use the \(L^2\) norm of \(T\) as Parseval input. Its support factor cancels the \(E_0^+\) volume. Choosing \(\rho_{\rm phase}\) small preserves testing against each translation of \(1_D\) with no \(\log(|J|/|I'|)\) cost. Expanding \(f\) and fixing all variables except the new \(H\)-shift gives the omitted prior increment. The rank order is \(O((1+R_s)^4)\).

## Near-stationarity and trims

Testing (1) with one whole side shows the \(P_i\)-mass where \(\mathbb E_\rho B_i>1+2\epsilon_u\) is \(O(e^{J_0}\eta/\epsilon_u)\), and its weighted positive contribution is small by the cap. For \(\rho=\mu_J\), \(Q_i/P_i=(e/(h q))\mathbb E_{\mu_J}B_i\), so \(Q_i\) is close to \(P_i\) in total variation and \(Q_i\le(1+\delta)P_i\) outside a small \(P_i\)-mass event. For \(\rho=\nu\) discard degree-bad sums before taking the \(S_i\)-marginal. The one-sided reference bound and (1) likewise show TV closeness of \(S_i\) to \(P_i\), with the discarded \(\nu\)-mass added back.

For any \(|H|\le1\) on one role, deform its prior by \(e^{tH}\). The derivative of \(\log F_\zeta\) at zero is the pairing with
\[
 \gamma M_i-(\gamma-1/p)S_i-(1/p-\zeta)Q_i-\zeta P_i .
\]
The second derivative is \(O(p)\) uniformly in \(t\): each log-normalizer of an exponential tilt has bounded first and second derivatives, and the outer log mean adds a bounded \(p\)-scaled variance. All trial values are at most \(e^\Delta F_\zeta\), so maximizing the linear term minus its quadratic bound gives TV error \(O(\sqrt{p\Delta})\) in this mixture identity. With \(\Delta\ll1/p\) and small \(\epsilon_d,\epsilon_u,\eta\), \(M_i\) is close to \(P_i\) in TV. Trim an arbitrarily small constant \(M\)-mass to vertices where \(M_i\le(1+\delta)P_i\) and \(Q_i\le(1+\delta)P_i\), with tiny fixed \(\delta\). Trim degree-bad sums and \(dM/dS>K_0\) for \(K_0=\exp[O(a)]\) by the relative \(L^2\) comparison. Divide by \(1+\delta\) and call the resulting subprobability \(M_r\). Its role marginals are dominated by \(P_X,P_Y,\nu\) and its mass is arbitrarily close to one.

Let \(a_i(x_i,z)=M_r^{iZ}(x_i,z)/(P_i(x_i)\nu(z))\). Its rows and columns integrate to at most one, and
\[
 a_i\le K_0(1+O(\epsilon_d))B_i\le A_0,\qquad \log A_0=O(a+J_0).
\tag{2}
\]
Use normalized rows \(u_x,v_y\) where row integral is at least \(99/100\) and the constant one otherwise. Their good thresholds leave out only a small constant \(P_i\)-mass. On \(M_r^{XY}\) support with good rows, corner-freeness gives at most the completion \(z=x+y\) in their overlap. Its contribution to \(\mathbb E_\nu u_xv_y\) is at most \(O(A_0^2e^{J_\nu}/e)\), assumed small. Thus \(L(x,y)=\mathbb E_\nu(u_x-1)(v_y-1)\le-1/2\) on an event of \(M_r^{XY}\)-mass close to one.

## Latent self witness

Take regular \(C'\) very small relative to \(J\). Since \(P_Z\le e^{J_0}/h\) and \(q\asymp e/h\), \(P_Z(J+4C')/q=1+o(1)\) by regularity, at log-width cost \(O(J_0+\log(\operatorname{rank}J+1))\). Use the two-center cover of [Latent Cover](../cyclic_conditional/LatentCover.md). The pair mixture \(\mathcal R\) chooses \(w+v\in J-2C'\), weighted by \(P_X(w+C')P_Y(v+C')\), then independent rows of laws \(P_X|w+C'\) and \(P_Y|v+C'\). Every wedge pair has \(|C'|^2\) centers, posterior uniform independently over \(x-C',y-C'\). The \(Q\) law is dominated by \((1+o(1))\mathcal R\); lift \(M_r,M,S,Q\) with that same posterior.

Both pivot masses are \((1+O(\delta))|C'|/h\) outside small lifted \(M_r\)-mass. Indeed their upper bounds \((1+o(\delta))|C'|/h\) hold by (7) of Inherited Charts. Balancing excess/deficit from uniform on the enlarged chart gives the lower bound on most centers under the smoothed \(P_i\)-center laws. These dominate the lifted \(M_r\) center marginals. Let \(G\) be the center event of both near-geometric masses.

The event \(G\cap\{L\le-1/2\}\) has constant lifted \(M_r\)-mass. Cauchy–Schwarz transfers this to lifted \(S\) using \(dM/dS\) in \(L^2(S)\), to \(Q\) using \(S\le F_0^{-p}Q\), and to \(\mathcal R\). Its mass under \(\mathcal R\) is \(\exp[-O(pa)]\), independent of the wedge width. For even \(k=O(pa)\) large enough, \(\mathbb E_{\mathcal R}1_G L^k\ge4^{-k}\). Tensor expansion in \(k\) independent z positions and Cauchy–Schwarz in those positions and the center measure restricted to \(G\) bound this by the geometric mean of the two centered self moments. For one orientation there is a good pivot \(I'\) where the respective centered self moment is \(\ge4^{-k}\), with independent rows from \(\pi=P_i|I'\) and the same chart \(\nu\). The [height–mass selection](../exact_soft_gate/HeightMassWitness.md) gives a height \(t>21/20\) and symmetric self event \(W\) of \(\pi^{\otimes2}\)-mass \(w\), with \(t\,w^{1/(16k)}>21/20\). The raw self-codegree on \(W\) exceeds \((99/100)^2t\) and \(\log(1/w)=O(k(1+\log A_0))\).

## Actual conditional adaptive profile on the selected pivot

Assume X was selected. Write \(\kappa=|I'|,\ \mu=P_X(I')=(1+O(\delta))\kappa/h,\ \pi=P_X|I'\), and \(r=1/\gamma\). Let \(h_1\ge0\) be a \(\pi\)-density supported on good retained X vertices, bounded by \(R_0=4/w\). Set
\[
 T(z)=\mathbb E_\pi h_1(X)a_X(X,z),\quad
 t_0(z)=\mathbb E_{M^z}[h_1(X)/\mu],\quad
 s_0(z)=\mathbb E_{S^z}[(h_1(X)/\mu)^r].
\]
Then \(T\le t_0\), \(T\le A_0\), and \(T=0\) outside degree-good sums, as \(M_r\le M\). On degree-good sums,
\[
 \frac{\mathbb E_{S^z} h_1(X)^r}{\mu}
 \le (1+O(\epsilon_d))\,\mathbb E_\pi h_1(X)^r B_X(X,z).
\tag{3}
\]
Layer cake with (1), \(\mathbb E_\pi h_1^r\le R_0^{r-1}\), implies that the left side in (3) is at most \((1+O(\epsilon_d+\epsilon_u+\delta))R_0^{r-1}\) except on \(\nu\)-mass \(O(e^{J_0}\eta R_0/\delta)\), in addition to the fixed degree-bad sums. Indeed integrate on the exceptional z set, use (1) for each level, then divide the resulting additive error by \(\delta R_0^{r-1}\). Thus the denominator is the actual one on the chart, even with the large adaptive cap. One may equivalently use \(M_X|I'\) as density baseline after requiring \(P_X\le(1+\delta)M_X\) on the retained vertices and selecting pivot masses near equal under both laws. The proof above directly uses \(P_X|I'\), where both row integrals and multiplier budgets are simpler.

For the multiplier inequality let \(u=\mathbb E_{P_X}(h_1/\mu)^r\) and \(D_{\rm all}=\mathbb E_{Q_X}(h_1/\mu)^r\). Our vertex trim gives \(D_{\rm all}\le(1+\delta)u\). Further refine with \(X\) window \(I'\), \(Y\) window containing \(J''-I'\) of size \(d''=(1+o(1))\kappa\), and \(J''\subset J\) translated full tiny sum windows of size \(f\). Their lower fiber benchmark \(N''\) can be \(\kappa\). Keep the X multiplier \((h_1/\mu)^r\) in each. The exact child comparison and Hölder give on the inner portion of \(J\)
\[
 \mathbb E_\nu \frac{t_0^p}{s_0^b}1_{J_{\rm in}}
 \le e^{p\Delta}(\kappa/h)^{p\theta}
     \big(hd''\|P_Y\|_\infty/N''\big)^\lambda
     u^\lambda D_{\rm all}^{1-\lambda}.
\tag{4}
\]
Indeed write the analogue of (1) with ratio factor \((h/\kappa)^{p\theta}(N'' e/(hf))^\lambda\), chart denominator \(u^\lambda v^\lambda D_{J''}^{1-\lambda}\), and numerator restricted to \(J''\). Then \(\sum v\le e d''\|P_Y\|_\infty\) since eligible centers belong to \(J\), \(\sum D_{J''}\le f D_{\rm all}\), and the inner region has exactly \(f\) covers. This is the sharpened eligible-window penalty, with log cost \(O(\lambda J_0)\).

For \(B=J\setminus J_{\rm in}\), conditional Hölder on the at most \(\kappa\)-point support gives
\[
 F_z^p t_0(z)^p/s_0(z)^b\le (\kappa/h)^{p\theta}s_0(z).
\]
Hence the omitted term in (4) is at most
\[
 (\kappa/h)^{p\theta}F_0^{-p}q^{-1}\|P_Y\|_\infty |B|u .
\]
Its coefficient apart from \((\kappa/h)^{p\theta}u\) is arbitrarily small by regularity of \(J\), \(q\asymp e/h\) and a narrow \(J''\) shape. This works for all multipliers at once. Apply (3) off its profile exceptions and multiply (4) by the resulting upper bound on \(s_0^b\). With \(u\le\mu^{1-r}R_0^{r-1}\), the exact exponent identity \((r-1)(b+1)=p\theta\) yields
\[
 \mathbb E_\nu T^p
 \le e^{p\Delta+O(\lambda J_0)}
     (1+O(\epsilon_d+\epsilon_u+\delta))^{p}
     \left(\frac{\kappa}{h\mu}\right)^{p\theta}R_0^{p\theta}
      +O(A_0^p e^{J_0}\eta R_0/\delta).
\tag{5}
\]
Enlarge the harmless small tolerance in (5) to absorb the boundary term. There is no complementary term from the degree-bad sums because \(T=0\) there.

## Positive transfer and strict contradiction

For \(x'\) with profile mass \(w(x')=\pi\{x:(x,x')\in W\}\ge w/2\), use \(h_1=1_{W(\cdot,x')}/w(x')\). Give \(x'\) the normalized \(\pi\)-density \(\sigma(x')\) proportional to \(w(x')\) on that event. Then \(\sigma\le2/w\), the profiles are supported on retained good rows, and the raw self bound gives
\[
 \mathbb E_{\pi\otimes\nu}\sigma(x')a_X(x',z)T(x',z)>(99/100)^2t .
\]
Apply Hölder using (2) and row subprobability to bound the left side by
\[
 (K_0(1+O(\epsilon_d)))^{1/p}
  \big(\mathbb E_{\pi\otimes\nu}\sigma B_X T^p\big)^{1/p}.
\]
For the last expectation expand \(T^p\) in \(p\) independent row positions. At fixed positions, its product with \(\sigma\) separates as an x'-factor bounded by \(R_0^{p+1}\) and a z-factor bounded by \(A_0^p\). Applying (1) by layer cake bounds it by \((1+\epsilon_u)\mathbb E\sigma T^p+e^{J_0}\eta R_0^{p+1}A_0^p\). Here \(p\) is an integer. Choose \(\log(1/\eta)=C a^7\) for a large constant to make this and the error in (5) negligible, since \(p=O(a)\), \(\log A_0=O(a^4)\), and \(\log R_0=O(a^6)\). The surviving upper bound is \((1+\sigma_0)R_0^\theta\), with small fixed \(\sigma_0\) by large \(p/a\), small tolerances, \(\Delta\ll 1/p\), and \(\zeta J_0\ll1\). This contradicts the lower bound because \((99/100)^2t>(99/100)^2(21/20)\,w^{-1/(16k)}\), \(\theta\ll1/(16k)\), and \(R_0=4/w\).

This is a candidate chart proof for the actual conditional profile and graph contradiction. It assumes the inherited chart and common parent no-gain geometry for the explicitly invoked shapes. The common geometric selection, increment count, and independence of all polylog constants still need review before it is used as a complete cyclic theorem.

## Common geometry and budget check

Choose \(p\asymp a\), \(\theta=c_\theta a^{-3}\), \(\zeta=c_\zeta\theta^2/a\), and a fixed tiny log gain threshold \(g=c_g\theta\). Choose the tolerances in (1), (3), (5), and the chart degree error before \(c_g,c_\theta,c_\zeta\), and leave \(\log(1/\eta)=C_\eta a^7\) until the log caps have been fixed. The upper excess tolerated in (7) of Inherited Charts must be smaller than the gains in degree and raw sifting. Choose the geometric lower-mass tolerance, collar-anchor tolerance, and parent spread tolerance accordingly, using a still smaller parent spread tolerance than the geometric lower-mass tolerance. The inherited near-optimality threshold \(\omega\) can be a large fixed multiple of \(g\), making (4) of Inherited Charts small while keeping \(\sqrt{p(g+\omega)}\) small.

In a parent phase let the possible next charts be the full regular compatible ones within the following common size budget, including the near-offset sum center used by the inherited chart and all free reweightings. Permit a rank increase \(C a^{56}\) and log inverse width increase \(C(a^{14}+\log(\mathrm{rank}+2))\). All children may evaluate the original set on their chart. A candidate used in the proof may restrict its set further to the portion inherited from the parent or intermediate chart, which can only lower its score. If any child gains \(> g\), take it as a genuine new chart. With no such gain, the conditioned marginal \(Q_i\) upper-spread acquisition from [Aspect-Free Soft Budget](../cyclic_gate_budget/AspectFreeSoftBudget.md) and [Regular Chart Budget](../cyclic_gate_budget/RegularChartBudget.md) applies to every test \(H\) used here. Its compatible child uses a rank-polynomial tiny regular sum dilate of \(H\) and a near-unit enlargement of the opposite role. It needs no extra frequencies.

For the selected inherited chart, first take the regular \(C\) tiny relative to the parent sum shape by a log fee \(O(a^8+\log(\mathrm{rank}+2))\) for the weighted collar. Then take a genuinely regular \(C^+=C_{1+s}\) with \(s>0\) as small as prescribed by the thin regular enlargement argument in Section 1 of Regular Chart Budget. The same argument works with arbitrarily small choice of its interval parameter \(\tau\), since the variation bound is proportional to \(\tau\). Take \(E\) regular and inside \(C_{s/4}\), and use the shifted sum center \(\alpha+t\) against large centers summing to \(\alpha\). This is the allowed offset and all fibers are full, since \(C+2E\subset C^+\). The extra log fee is \(O(a^4+\log(\mathrm{rank}+2))\). All these shapes inherit the parent frequencies. The latent pivot \(C'\) is a tiny regular dilate of this \(E\), and the final tiny sum is a further regular dilate. Each collar uses a log fee at most \(O(a^8+\log(\mathrm{rank}+2))\). The new large and small roles remain comparable in both possible pivot orientations, and all final sum domains are full in their regular translated window. The old upper-spread tests are on the actual optimized \(Q_i\) of the parent throughout.

For the degree test \(k=O(a^7)\) in (10) of Inherited Charts, take \(\tau=\exp[-C a^7]\). Its soft intersection log cap is \(O(a^{11})\), hence added rank \(O(a^{44})\). For any raw upper cut at depth \(\eta\), its soft log cap is \(O(a^{14})\), hence added rank \(O(a^{56})\), and width fee \(O(a^{14}+\log(\mathrm{rank}+2))\). These tests do not accumulate their ranks inside one phase, since each tests the same parent and a violation supplies one next chart. All tested sum-window cardinalities remain \(\exp[\Omega(a^8)]\) if \(\log |G|\) is a sufficiently large multiple of \(a^{78}\): after \(O(a^4)\) steps the ranks are \(O(a^{60})\), the log inverse widths \(O(a^{18})\), and elementary phase-cell packing bounds log inverse ambient density by their product. This cardinality margin is much larger than the logarithmic diagonal requirement from (2).

This yields a candidate log-size bound of degree 78, pending independent review including the local bounded-test smoothing. Every argument here uses characters of finite abelian groups without requiring cyclicity or an odd-order doubling automorphism. If all dependencies survive review, the same geometry and graph proof could directly give the arbitrary-group bound.
