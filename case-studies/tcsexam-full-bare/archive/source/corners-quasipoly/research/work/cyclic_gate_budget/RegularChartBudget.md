# Regular chart budget for the soft cyclic potential

[AspectFreeSoftBudget](AspectFreeSoftBudget.md) sharpens the soft coefficient, prior caps, and full-child shape factor below. It removes rank feedback and supersedes the provisional degree-129 schedule while reusing the exact regular geometry and collar argument.

This is a mathematical proof of the geometry and scale accounting, conditional on a matched-window acquisition procedure. The open acquisition input is identified below. The proof uses same-trial derivations in [SoftOuterPenalty](../cyclic_conditional/SoftOuterPenalty.md), [the native collar review](../../reviews/conditional_window_review.md), [HeightMassWitness](../exact_soft_gate/HeightMassWitness.md), and the elementary regular Bohr set construction in [LocalRoth](../next_cyclic/LocalRoth.md). No material outside the Bare trial was used.

## Fixed parameters and required acquisition input

Let \(A\subset G^2\) have density \(\delta>0\) and let \(a=1+\log(1/\delta)\). Use \(p=\lceil C_p a\rceil\ge2\), \(\theta=c_\theta a^{-3}\), \(\gamma=1-\theta\), and \(b=p\gamma-1>0\). Fix a small absolute candidate excess \(\sigma>0\) and take \(p\theta\ll\sigma\). A successful compatible step will increase \(\log F_\zeta\) by at least \(c_\sigma\theta\), independent of its rank and widths.

The geometric budget assumes that a failed terminal test supplies a regular Bohr window \(I=w+C\) in a large role and a marginal excess \(N m_i(I)/|C|\ge1+\sigma\), where \(m_i\) is \(M_i,Q_i\), or \(S_i\). The centered \(C\) lies in a designated regular tiny dilate of the old sum window. A test can add \(O(a^{56})\) frequencies and increase the log reciprocal minimum width by \(O(a^B)\) in addition to the cost of this designated tiny dilate. The regularity constant of the output \(C\) is absolute. In particular \(B=56\) is sufficient. Calls made for a failed test must satisfy these costs jointly before the iteration moves on, including any intermediate windows used by the test.

An alternative terminal input can identify a multiplier child with log gain \(\ge c_\sigma\theta\) and the same chart geometry and costs. The relative local conditional reference test and the localized positive adaptive transfer are still missing. No assumption about how to prove them is used in the geometric accounting.

## 1. Regular reflected geometry with constant fibers

For a frequency list \(\Gamma\), write \(B(\Gamma,\rho)\) with a vector of positive angular widths \(\rho\), and write \(C_u\) for the dilation of every width of \(C\) by \(u\). Treat the rank parameter as \(d=\max(1,|\Gamma|)\). The regularity estimate used is
\[
 1-K_0d|u|\le |C_{1+u}|/|C|\le1+K_0d|u|
 \quad (|u|\le 1/(K_0d)).
\]
Both larger physical role sets in a new chart will be translates of \(C,D\), with centers summing to the center of the sum set \(E\). Here \(C\) is regular, \(D=C_{1+s}\) for \(s\in[\tau,2\tau]\), \(\tau=c_*/d\), and \(E=C_\eta\) is regular with \(\eta\in[\tau/2,\tau]\). Take the positive absolute \(c_*\) small in terms of the regularity constants and \(\sigma\). If the chosen first role is \(I=w+C\) and \(J=z_0+E\), use \(z_0-w+D\) on the other role. Since \(C\) is symmetric and \(C+E\subset C_{1+\tau}\subset D\), every physical \(z\)-fiber over \(J\) has size exactly \(N'=|C|\). The roles can be exchanged for a later step. Both windows are comparable because \(d_+=|D|\le (1+2K_0 c_*)N'\).

Here \(D\) itself may be required regular with one fixed larger absolute constant. The following elementary selection proves that assertion without a factor-two enlargement. Put \(f(t)=\log|C_{1+t}|\). For \(t\in[0,3\tau]\) the nondecreasing step function \(f\) has total variation at most \(3K_0d\tau\). An \(s\in[\tau,2\tau]\) at which \( |f(s+h)-f(s)|>K_1d|h|\) for some \(0<|h|\le\tau/4\) lies in the open interval \((s-2|h|,s+2|h|)\), contained in \([0,3\tau]\), whose jump mass exceeds \(K_1d|h|\). For a finite subfamily choose a disjoint longest-first subfamily. Its threefold enlargements cover the union, so the union has length at most \(36K_0\tau/K_1\). The same bound holds for the open union of the whole family, by finite subcovers of compact subsets. For \(K_1>36 K_0\) this cannot cover \([\tau,2\tau]\). At a surviving \(s\), the desired log slope for \(|h|\le\tau/4\) follows. For \(\tau/4<|h|\le 1/(100K_0d)\), both \(s\) and \(s+h\) lie in the base regularity range and
\[
 |f(s+h)-f(s)|\le 2K_0d(2s+|h|)\le34K_0d|h|.
\]
Taking \(h=(1+s)u\) and exponentiating proves the regularity of \(D\), with an absolute larger regularity constant. The same construction can be used at every step because \(C\) always comes from regularization with a fixed constant. The constant for \(D\) does not feed into the next output \(C\).

For \(E\), obtain a regular parameter in \([\tau/2,\tau]\) by the elementary regular dilate selection in LocalRoth. For prime-cyclic and general finite abelian groups the phase-cell packing bound gives
\[
 |C|/|C_\eta|\le (1+2/\eta)^d .
\]
Partition each coordinate interval of \(C\) into subintervals of length at most \(\eta\rho_j\). Two points in one joint cell differ by a point of \(C_\eta\), bounding the occupancy by \(|C_\eta|\). Thus the new aspect is
\[
 A_{\rm new}:=\log(N'/|E|)\le d\log(1+4d/c_*).
 \tag{1}
\]
This bound does not charge the tiny scale of \(C\) relative to the old chart. The sum set \(E\) is only a rank-polynomial dilate smaller than \(C\).

The initial chart has empty frequency list and \(U_X=U_Y=V=G\), so \(N=|G|\) and the initial aspect is zero. Uniform priors give \(F_\zeta\ge\delta\), by the outer power mean. Thereafter the invariant is the chart just described, with \(N\) the exact physical fiber size, \(V=z_*+E\) regular, and \(|U_X|,|U_Y|=(1+O(c_*))N\).

## 2. Set the soft coefficient globally

There can be at most \(T_*=O_\sigma(a^4)\) steps with log gain \(c_\sigma\theta\), since \(F_\zeta\le1\) and the initial value is at least \(\delta\). Fix a prospective rank bound \(D_*=C_D a^{60}\) using \(T_*+2\) applications of the acquisition rank bound. Fix \(A_*=C_A a^{61}\) using (1) and \(D_*\). The two spare updates let prospective terminal tests use the same bounds. Set once and for all
\[
 \zeta=c_\zeta\theta/a^{61},\qquad \lambda=p\zeta,
\]
with \(c_\zeta>0\) small in terms of \(\sigma,C_A\). Then \(0<\zeta\le\theta\), \(\lambda<1\), and
\[
 \zeta\bigl(A_*+\log(1+2K_0c_*)\bigr)
 \le \theta\log(1+\sigma)/8 .
 \tag{2}
\]
In particular \(\zeta^{-1}=O(a^{64})\), and \(a/\zeta=O(a^{65})\). This choice depends only on the initial density parameter and the fixed acquisition constants. An induction needs these estimates only through the first \(T_*+1\) prospective steps.

At an optimal chart use \(F=F_\zeta=(Nq/|V|)^\zeta F_0\), \(q=P_Z(V)\), \(Q=P_XP_Y\mid Z\in V\), and \(S,M,\nu\) from the soft objective. The ceiling gives \(F\le1\), and \(F\ge\delta\) along the steps. Since \(F_0\le1\) and \(q\le1\), the useful separate bounds are
\[
 q^{-1}\le F^{-1/\zeta}N/|V|,\qquad
 -\log F_0\le\log(1/F)+\zeta\log(N/|V|)\le O(a).
 \tag{3}
\]
Stationarity is \(p\gamma M_i=b S_i+(1-\lambda)Q_i+\lambda P_i\). For a singleton multiplier on \(i\) keeping the same chart, the ratio of \(p\)-th powers of the modified score to \(F\) is
\[
 \frac{\mathbb E_\nu m_x(z)^p/s_x(z)^b}
      {P_i(x)^\lambda Q_i(x)^{1-\lambda}},
 \qquad m_x(z)=M^z(x),\ s_x(z)=S^z(x).
\]
Joint convexity of \(m^p/s^b\) and weighted arithmetic–geometric mean using stationarity bound this below by \(M_i(x)^{p\theta}\). The modified score is at most \(N^{-\theta}(N/|V|)^\zeta\), since the conditional law is supported on one point on each positive fiber. Therefore
\[
 N M_i(x)\le F^{-1/\theta}(N/|V|)^{\zeta/\theta},\qquad
 P_i(x)\le(\gamma/\zeta)M_i(x).
 \tag{4}
\]
Both \(\log(N\|M_i\|_\infty)\) and \(\log(N\|P_i\|_\infty)\) are \(O(a^4)\); the \(P_i\) loss is only a polynomial factor.

## 3. One fixed collar serves all multipliers and the latent cover

Take \(\kappa=(C_0D_*)^{-1}\exp[-K(a/\zeta+a^7)]\) with absolute \(K\) sufficiently large in terms of the constants already fixed. Let \(C\subset E_{\kappa}\) where \(V=z_*+E\) is the old sum set. The acquisition uses a regular dilate of \(E\) of factor in \([\kappa/2,\kappa]\) as its small base. In the rank-zero initial set all dilations equal \(G\) and the shell is empty. Otherwise put
\[
 V^-=z_*+E_{1-8\kappa},\qquad V^+=z_*+E_{1+8\kappa},\qquad B_0=V^+\setminus V^-.
\]
This shell controls all shifts by \(C-C\), all sums in (V+4C), and all omissions when the child translates \(J=z_0+E_{\rm new}\) are restricted by \(J\subset V\). More precisely, for any \(z\in V^-\), every translate of the new \(E_{\rm new}\subset C\) containing \(z\) is contained in \(V\). A point of \(V\) belongs to exactly \(|E_{\rm new}|\) translates counted by centers. The shell fraction is at most \(C_1 D_*\kappa\), by regularity. For the maximum of the two opposite-role caps put \(\alpha=q^{-1}\max_i\|P_i\|_\infty |B_0|\). Combining (3) and (4) gives
\[
 \alpha\le (\gamma/\zeta)F^{-1/\theta-1/\zeta}
 (N/|V|)^{\zeta/\theta}|B_0|/|V|\le\exp(-C_2a^7).
 \tag{5}
\]
The constant \(C_2\) can be prescribed by increasing \(K\). In the first inequality the factor \(N/|V|\) from \(q^{-1}\) cancels the (1/N) from the prior atom. For a nonnegative \(f\) on either role, the same bound gives
\[
 \mathbb E_Q 1_{B_0}(Z)f(X_i)\le\alpha\mathbb E_{P_i} f .
 \tag{6}
\]
The \(P_Z(B_0)/q\) collar is also at most \(\alpha\). In particular the exact two-center latent product mixture dominates \(Q\) up to \(1+\alpha\), and the relative error in the shift profile \(P_{\rm opp}(V-x)\) averaged under \(Q_i\) is at most \(\alpha\) as in the native review. Markov and \(dS/dQ\le F_0^{-p}\) transfer the bad-anchor bound to \(S_i\). The \(L^2\) likelihood bound \(\|dM/dS\|_{L^2(S)}\le F_0^{-1}\) then transfers it to \(M_i\). For fixed relative tolerance all these bad masses are \(e^{-\Omega(a^7)}\).

## 4. Gains using only full regular child sum windows

Let \(I=w+C\), \(h=|C|\), and let \(g\ge0\) be supported on \(I\). Put \(r=1/\gamma\),
\[
 s(z)=\mathbb E_{S^z}g^r,quad t(z)=\mathbb E_{M^z}g,quad
 u=\mathbb E_{P_i}g^r,quad u_Q=\mathbb E_{Q_i}g^r.
\]
For each eligible \(J=z_0+E_{\rm new}\subset V\), take the physical child in Section 1, reweight the first prior by \(g^r\) and restrict the other prior to its child physical window. Write \(v_J\) for this other prior mass, \(D_J=\mathbb E_{Q_Z}1_J s\), and \(A_J=\mathbb E_\nu 1_J t^p/s^b\), assigning zero where \(s=t=0\). The restricted wedge has mass \(qD_J/(uv_J)\) and every fiber in \(J\) has size \(h\). The exact score ratio of this candidate child is
\[
 \left(\frac{F_J}{F}\right)^p
  = (N/h)^{p\theta}
    \left(\frac{h|V|}{N|E_{\rm new}|}\right)^\lambda
     \frac{A_J}{u^\lambda v_J^\lambda D_J^{1-\lambda}}
 \tag{7}
\]
for positive terms. The extra restriction on the opposite prior has no effect inside the tested fibers because \(J-I\) is entirely in its child window. For the full set of translates, \(\sum_Jv_J=d_+\) and \(\sum_JD_J=|E_{\rm new}|u_Q\). The sums over eligible translates are at most these. Hölder bounds the sum of eligible denominator weights \(v_J^\lambda D_J^{1-\lambda}\) by \(d_+^\lambda(|E_{\rm new}|u_Q)^{1-\lambda}\).

Since \(g\) is supported on at most \(h\) physical \(X_i\) points in each fiber, conditional Hölder gives
\[
 F_z^p t(z)^p/s(z)^b\le(h/N)^{p\theta}s(z).
\]
Using (6), the eligible sum of numerators is at least
\[
 |E_{\rm new}|\left[\mathbb E_\nu t^p/s^b
      -F_0^{-p}(h/N)^{p\theta}\alpha u\right].
 \tag{8}
\]
Whenever this bracket is positive, some eligible full regular child has score ratio at least the result of dividing (8) by the full-translate Hölder bound and multiplying by the common factors of (7).

For \(g=1_I\), write \(m=M_i(I)\) and \(s_I=S_i(I)\). Joint convexity and stationarity give
\[
 \mathbb E_\nu t^p/s^b\ge m^p/s_I^b
 \ge (b/(b+1))^b m^{1+p\theta}\ge e^{-1}m^{1+p\theta},
 \qquad u\le(\gamma/\zeta)m .
\]
The lost fraction in (8) is at most
\[
 eF_0^{-p}\alpha(\gamma/\zeta)\bigl(h/(Nm)\bigr)^{p\theta}.
 \tag{9}
\]
For an \(M_i\) excess, \(m\ge (1+\sigma)h/N\), this is at most \(e^{-\Omega(a^7)}\). After applying weighted arithmetic–geometric mean to \(s_I^b u_Q^{1-\lambda}u^\lambda\), a positive child satisfies
\[
 \frac{F_J}{F}\ge (1-e^{-\Omega(a^7)})^{1/p}
     (Nm/h)^\theta
     \left(\frac{h|V|}{Nd_+}\right)^\zeta .
 \tag{10}
\]
The shape loss in (10) is at most the log loss in (2). Choose \(K\) in (5) so the first factor spends at most \(\theta\log(1+\sigma)/8\). This makes the gain at least \(\theta\log(1+\sigma)/2\).

There are analogous near-unit excess thresholds for \(Q_i,S_i\). The algebra is as follows. The stationarity weights are \((b,1-\lambda,\lambda)\) of total \(B=p\gamma\). Fix a mass \(x\ge0\) of weight \(w\) among these three. Replacing the other masses by their weighted arithmetic mean \(v\) can only increase their geometric product while leaving \(m\) fixed. With \(d_0=p\theta=p-B\), minimize the resulting expression \(((B-w)v+wx)^p/(B^p v^{B-w}x^w)\) over \(v>0\). For \(x>0\) its minimum is at \(v=wx/(w+d_0)\), giving
\[
 \frac{m^p}{s_I^b u_Q^{1-\lambda}u^\lambda}
 \ge x^{p\theta}\gamma^{-p}
       \left(\frac{w}{w+p\theta}\right)^{w+p\theta}.
 \tag{11}
\]
Zero masses can be handled by limits on the positive numerator terms. The \(p\)-th root of the last two factors has log at least \(-p\theta^2/(2w)\), from \( -\log(1-\theta)\ge\theta\) and \((1+t)\log(1+t)\le t+t^2/2\). For \(Q_i\) the weight \(w=1-\lambda\) is bounded below, and for \(S_i\) the weight \(w=b\) is also bounded below by an absolute constant in this parameter range. Thus \(p\theta\ll\sigma\) suffices. The correction (9) stays tiny by \(m\ge wx/(p\gamma)\) when \(Nx/h\ge1+\sigma\). For \(P_i\) the exact factor in (11) yields a threshold of order \(1+\theta/\zeta\), so this argument does not force near-unit spread of the literal priors.

For a fixed tested window shape \(C\), absence of these gains implies the upper bounds on all translates \(T_i(w+C)\le(1+\sigma)h/N\) for \(T_i=M_i,Q_i,S_i\). All contributing centers belong to \(U_i-C\), of size \((1+O(c_*+D_*\kappa))N\), by regularity of the two large role windows and \(C\subset E_\kappa\). The sum of the masses over centers is \(h\) for each marginal. Balancing the total excess and deficit shows that the fraction of centers with mass below \((1-\epsilon)h/N\) is \(O((\sigma+c_*+D_*\kappa)/\epsilon)\) for any fixed \(\epsilon>0\). The same bound holds under the smoothed \(M_i\) center law by its cap \((1+\sigma)/N\). The threshold \(\sigma\) and then \(c_*\) can be chosen small in terms of the tolerated discarded fraction.

## 5. Retained tilt and bad-profile events

The tilt caps needed by the graph proof are independent of the aspect and of the small soft coefficient. On each positive fiber,
\[
 -\log F_z =\theta D(M^z\|U_z)+\gamma D(M^z\|S^z).
\]
The \(\nu\)-average of the left side is at most \(-\log F_0\), using \(D(\nu\|Q_Z)\ge0\). Thus the relative entropy of the joint \(M\) against the joint law with sum marginal \(\nu\) and conditional baseline \(U_z\) is \(O(a/\theta)=O(a^4)\). The negative part of the log likelihood has expectation under \(M\) at most \(1/e\), since \(t\log t\ge-1/e\). Therefore discarding an arbitrarily small fixed mass makes \(N M^z(x)\le\exp[O(a^4)]\) on retained pairs. Intersect with \(N M_i(x)\ge c>0\) in both roles, losing at most \(O(c)\) by the chart cardinal comparison. The adjacent density of the retained submeasure relative to \(M_i\otimes\nu\) is then bounded by an \(A_0\) with \(\log A_0=O(a^4)\). If needed one can also discard the event \(dM/dS>K\) at fixed small cost with \(\log K=O(a)\), by the \(L^2\) bound. The stationarity formula gives \(\|M_i-S_i\|_{\rm TV}\le1/(p\gamma)\).

For a profile \(h_1\) on \(I\) of mean one under \(M_i|I\) and cap \(R\), take \(g=h_1/\mu_I\) with \(\mu_I=M_i(I)>0\). If every eligible multiplier child has log gain at most \(g_*\), (7) and (8) give the upper estimate
\[
 \mathbb E_\nu\frac{t^p}{s^b}
 \le (h/N)^{p\theta}
       \left[e^{pg_*}(Nd_+/(h|V|))^\lambda u^\lambda u_Q^{1-\lambda}
           +F_0^{-p}\alpha u\right].
 \tag{12}
\]
Weighted AM–GM and stationarity give \(u^\lambda u_Q^{1-\lambda}\le p\gamma \mu_I^{1-r}R^{r-1}\) and \(u\le(\gamma/\zeta)\mu_I^{1-r}R^{r-1}\). On a good sum event where the required estimate \(\mu_I^{-1}\mathbb E_{S^z}h_1^r\le(1+\epsilon)R^{r-1}\) holds, multiplication by \(s^b\) gives the geometric cancellation \((h/(N\mu_I))^{p\theta}\), since \((1-r)(b+1)=-p\theta\). The shell error in (12) incurs the same cancellation. On the bad event use the retained numerator \(T(z)=\int g(x)a_{iZ}(x,z)\,dM_i(x)\). Since \(\int g\,dM_i=1\) and \(a_{iZ}\le A_0\), \(T(z)\le A_0\) independent of \(\mu_I\). Its moment contribution is at most \(\nu(\mathrm{bad})A_0^p\). This avoids introducing the accumulated window rarity via the untrimmed bound \(t(z)\le R/\mu_I\). It still requires the actual reference good event, at bad mass at most \(\exp[-Ca^5]\) for a sufficiently large fixed \(C\), together with the positive cut transfer for that graph caller.

There is also a useful local-law comparison for latent self witnesses. A good geometric center as above has \(Q_i(I),M_i(I)\) both near \(h/N\). If some anchor \(x\in I\) passes the collar, the values \(P_{\mathrm{opp}}(V-x')\) for all \(x'\in I\) are within the same near-unit factor of the value at \(x\), by the \(C-C\) shift bound. Therefore \(P_i|I\) and \(Q_i|I\) are comparable pointwise with a near-unit relative factor. Stationarity then gives \(P_i|I\le Cp\, M_i|I\). To force these center properties in the latent product mixture, restrict its center pairs to pairs of good centers, keeping the local priors independent. The lift of \(M\) with uniform posterior centers has good such centers at high probability, using the smoothed center bound and the bad-anchor bound. The domination \(Q\le(1+\alpha)R\) and \(L^2\) comparison \(M\ll S\) still give an exponential lower bound on the negative cross-witness mass in the retained center mixture. A subsequent local self witness of mass \(w\) under \((P_i|I)^{\otimes2}\) transfers to mass at least \(w/(Cp)^2\) under \((M_i|I)^{\otimes2}\). In the height–mass comparison, this changes \(R^\theta\) by at most \((Cp)^{2\theta}\), which can be absorbed by choosing \(c_\theta\) small. This only transfers witness mass and does not estimate the true conditional reference.

## 6. Widths, final atom gate, and remaining feedback

At each step the designated regular small base spends
\[
 O(1+\log(1/\kappa))=O(a^{65})
\]
in log inverse minimum width. The acquisition spends another \(O(a^B)\) by hypothesis and the new regular sum \(E_{\rm new}\) spends \(O(\log(2+d))\) relative to \(C\). Each is additive in the log width, since these operations are dilations or the specified acquisition update. The near enlargement of the other physical window costs no shrink. At any actual or prospective chart through the step bound,
\[
 d=O(a^{60}),\qquad
 \log(1/\rho_{\min})=O\bigl(a^{4+\max(65,B)}\bigr).
\]
The elementary phase-cell lower bound \(|B(\Gamma,\rho)|/|G|\ge(c\min_j\rho_j)^{|\Gamma|}\) follows by partitioning all phase coordinates into arcs of length at most their respective widths and taking differences from one fixed point of the largest joint cell. The empty list contributes no size loss. Thus each physical window, the sum window, and the designated intermediate small base have log inverse ambient density at most \(O(a^{64+\max(65,B)})\). In particular the exponent is 129 if \(B\le65\), and at most 548 if \(B\le484\). The rank guarantee alone gives no such conclusion since a rank-one Bohr set in a prime cyclic group can be a singleton at sufficiently small width.

The soft singleton sum ceiling gives \(\|\nu\|_\infty\le F^{-p}|V|^{-p\zeta}\). At a retained cross point, corner-freeness permits simultaneous adjacent overlap only at \(z=x+y\). Its retained row product therefore has mean at most \(A_0^2\|\nu\|_\infty\), small if
\[
 \log |V|\ge (p\log(1/F)+2\log A_0+O(1))/(p\zeta)=O(a^{67}).
\]
The ambient threshold above accommodates this requirement with room in the absolute constant. This resolves the physical size gate conditional on acquisition and makes no use of a relative density of \(\nu\) against uniform on \(V\).

There is significant feedback if acquisition instead uses that last relative density. The simple uniform cap on \(V\) is
\[
 |V|\,\|\nu\|_\infty
 \le |V|F_0^{-p}\|P_Z\|_\infty/q
 \le \exp[O(a/\zeta+a^4)].
\]
Here \(\|P_Z\|_\infty\le\|P_i\|_\infty\) and the aspect cancels as in (5). This cap has log cost of degree 65 in the stated schedule. An acquisition rank bound depending polynomially on \(a/\zeta\) cannot generically be substituted into this same accounting without closing a new self-consistency inequality, because \(\zeta\) itself must scale at most like the inverse of the resulting aspect. The retained adjacent cap \(\log A_0=O(a^4)\) does not have that feedback. This is the precise limitation of the conditional degree-129 result.

The result is a scope-limited mathematical derivation. The substantive open mathematical inputs remain the actual local reference upper estimate, compatible acquisition at the claimed cost, and the positive adaptive transfer. No Lean code or independent verifier was run on this chart derivation. A separate native reviewer has not reviewed this author artifact at the time of writing.
