# Inherited charts with a near-constant actual denominator

This is a candidate input selection for the prime cyclic mixed-fiber caller. The chart takes the literal original priors restricted to two windows and uses their actual conditional law. A parent with no gain on the chart and allowed refinements gives the comparison inequalities for this near-optimal chart.

## Exact chart averaging

Use the parent \(Q=P_XP_Y\mid Z\in V\), \(q=P_Z(V)\), \(S,M,\nu,F_\zeta\) and \(N\) from [Soft Outer Penalty](../cyclic_conditional/SoftOuterPenalty.md). Let \(\gamma=1-\theta,\ b=p\gamma-1,\ \lambda=p\zeta\). Take a regular \(C^+\) very small relative to \(V\), \(C\) a slight shrink of \(C^+\), and a tiny regular \(E\) with \(C+2E\subset C^+\). Write \(h=|C|,\ e=|E|,\ d=|C^+|\). The slight shrink and volumes of all the needed symmetric differences are controlled by regularity of \(C^+\). \(C\) itself need not be regular for this chart lemma: any width changes measured inside its enclosing regular \(C^+\) add the relative gap error.

For \((w,\alpha,t)\) with \(t\in E\), use
\[
 I_w=w+C,\quad K_{w,\alpha}=\alpha-w+C^+,\quad J_{\alpha,t}=\alpha+t+E .
\]
Require \(J_{\alpha,t}\subset V\). Since \(J_{\alpha,t}-I_w\subset K_{w,\alpha}\), the child physical fibers have size \(h\) throughout. The inherited priors are \(P_X'=P_X|I_w,\ P_Y'=P_Y|K_{w,\alpha}\). Let \(R=F_{\rm inherited}/F_{\rm parent}\). The exact child formula gives
\[
 R^p\ge (N/h)^{p\theta}
       \left(\frac{h|V|}{Ne}\right)^\lambda
       \frac{A}{(u v)^\lambda D^{1-\lambda}},
\quad
\begin{cases}
 A=\mathbb E_\nu 1_{J_{\alpha,t}} m_{I_w}(Z)^p/s_{I_w}(Z)^b,\\
 D=Q(X\in I_w,Z\in J_{\alpha,t}),\\
 u=P_X(I_w),\ v=P_Y(K_{w,\alpha}).
\end{cases}\tag{1}
\]
Each \(z\) sufficiently deep in \(V\) is in precisely \(e^2\) pairs \((\alpha,t)\), by \(\alpha=z-e_0-t\) with \(e_0,t\in E\). The maximum multiplicity is \(e^2\). Set \(U^\sharp=|U_X-C|\). Perspective Jensen in \(w\) gives \(\sum_w m_{I_w}(z)^p/s_{I_w}(z)^b\ge h(h/U^\sharp)^{p\theta}\). Also \(\sum D\le he^2\). Every eligible \(\alpha\) satisfies \(\alpha+t\in V\) since \(0\in E\). Thus for fixed \(w,t\) at most \(|V|\) terms contribute, each with \(v\le d\|P_Y\|_\infty\). Using \(\sum_w u=h\), we get \(\sum uv\le hdeB_{\\rm asp}\) where \(B_0=|V|\|P_Y\|_\infty\). Define subprobability arrays
\[
 Q_* = D/(he^2),\quad B_* = uv/(hdeB_{\\rm asp}),\quad W_*=Q_*^{1-\lambda}B_*^\lambda.
\]
For \(V_{\rm in}\) deep enough that all \(e^2\) representations remain eligible, (1) gives
\[
 \sum W_* R^p \ge
 \nu(V_{\rm in}) (N/U^\sharp)^{p\theta}
       \left(\frac{h|V|}{Nd B_{\\rm asp}}\right)^\lambda=:\mathcal L .
\tag{2}
\]
Suppose no eligible child gains more than \(g\) in log score. Then \(\sum W_*\ge e^{-pg}\mathcal L\). Every bad set of charts \(B_0\) has
\[
 \sum_{B_0} W_* \le \lambda+\sum_{B_0} Q_* ,
\tag{3}
\]
by pointwise weighted AM–GM. The set \(R<e^{-\omega}\) has \(W_*\)-mass at most
\[
 (e^{pg}-\mathcal L)/(e^{pg}-e^{-p\omega}).
\tag{4}
\]
Indeed sum \(W_*(e^{pg}-R^p)\) and use \(\sum W_*\le1\). Thus we can intersect near-optimality in \(W_*\) and structural good events in \(Q_*\). The soft price in (2) is \(\lambda\log((d/h)N\|P_Y\|_\infty)\), independent of the aspect ratio. For the needed parent cap, a singleton X multiplier gives gain at least \(M_X(x)^\theta\) by the stationary weighted AM–GM. Restrict the new \(P_Y\) to \(V-x\), of original mass \(v\), which keeps its conditional fibers and gains a further \(v^{-\zeta}\). The singleton score is at most \(N^{-\theta}(N/|V|)^\zeta\), hence \(NM_X(x)\le F_\zeta^{-1/\theta}(N\|P_Y\|_\infty)^{\zeta/\theta}\). Symmetrically for Y. By \(P_i\le(\gamma/\zeta)M_i\), both cap logs are \(O(L/\theta+\log(1/\zeta)+1)\) when \(\zeta\le\theta/2\). No comparison of the parent \(Q\) and \(S\) sum laws is needed.

## Good geometry and weighted collar in the same arrays

The \(Q_*\) law is a subprobability lift of \(Q\): given \(x,y,z\), choose \(c\in C,e_0,t\in E\) independently uniformly, set \(w=x-c,\ \alpha=z-e_0-t\), and discard ineligible charts. The induced Y-center \(v_0=\alpha-w=y+c-e_0-t\) lies within \(y+C^+\) and has atom probability at most \(1/h\), by fixing \(e_0,t\). The X-center is uniform on \(x-C\).

Suppose the parent has upper spread
\[
 Q_X(w+C)\le(1+\varepsilon_g) h/N,\qquad
 Q_Y(v_0+C^+)\le(1+\varepsilon_g) d/N .
\tag{5}
\]
These are parent no-gain consequences for the conditioned prior, with its \(O(\theta^2p)\) stationary loss and soft geometric price. The bound for \(C\) follows from \(C^+\) with a factor \(d/h\). Under the smoothed \(Q_i\)-center law the probability of a window below \((1-\epsilon)h/N\) or \((1-\epsilon)d/N\) is \(O((\varepsilon_g+\varepsilon_{\rm geom})/\epsilon)\) by balancing excess and deficit from uniform on its center support, of size \(N(1+O(\varepsilon_{\rm geom}))\). The lift preserves the X estimate and costs at most \(d/h\) in Y.

Impose the weighted parent collar for \(C^+-C^+\). All but a small \(Q_i\)-mass of anchors compare \(P_i\) and \(Q_i\) by essentially a constant on any window containing the anchor. Explicitly, if \(D_X(x)=P_Y(V-x)>0\) has relative variation at most \(\eta\) under those shifts, then
\[
 \frac{1-\eta}{1+\eta}
 \le \frac{d(P_X|I_w)}{d(Q_X|I_w)}
 \le \frac{1+\eta}{1-\eta}.
\tag{6}
\]
Likewise for Y and \(C^+\). The existence of a good anchor suffices. Bad anchors cost small \(Q_*\)-mass by the exact lift. Discard also \(\alpha\) within \(2E\) of the outside of \(V\) with the \(Q_Z\) collar. E.g. \(E\subset V_\kappa\) and \(\alpha\in V_{1-2\kappa}\) imply every \(t\in E\) is eligible, while \(z\in V_{1-4\kappa}\) implies this condition under every lift. Thus structurally good pairs \((w,\alpha)\), independent of \(t\), have \(Q_*\)-mass close to one.

On each such pair the two priors \(P_i'\) have cap \(\exp(J_0)/h\), \(J_0=O(a/\theta+\log p)\), by (6), geometric lower masses, \(Q_i\le[\gamma/(1/p-\zeta)]M_i\) and the preceding sharpened atomic cap. Any subwindow \(H\) with parent upper spread \(Q_i(v+H)\le(1+\varepsilon_g)|H|/N\) satisfies
\[
 P_i'(v+H)\le(1+O(\eta+\epsilon+\varepsilon_g+d/h-1))|H|/h.
\tag{7}
\]
Intersection with the inherited chart only decreases its \(Q_i\)-mass. This is the common spread resource for the local denominator and later profile sifts.

## Positive-definite local mixed-degree test

Fix a structurally good \((w,\alpha)\), translate priors to \(C,C^+\), and put \(f=hP_X'\), \(g=hP_Y'\). Normalize sums/convolutions by \(1/h\) in this section. Write \(f_0=1_C\), \(g_0=(h/d)1_{C^+}\), \(f_1=f-f_0,\ g_1=g-g_0\), and \(W=\mu_E\circ\mu_E\) as a probability law. Its Fourier transform is nonnegative. For \(z\in2E\),
\[
 f*g(z)=1+(f_1*g_1)(z)+O(e^{J_0}(d/h-1)).
\tag{8}
\]
Indeed \(z-C\subset C^+\) gives \(f*g_0(z)=h/d\), and \(f_0*g_1\) sums the centered \(g_1\) on \(z-C\), so only its missing \(d-h\) atoms contribute. Also for \(i=f,g\),
\[
 i\circ i(z)=1+(i_1\circ i_1)(z)+O(e^{J_0}\epsilon_{\rm bd}),
\tag{9}
\]
where \(\epsilon_{\rm bd}\) bounds the relative symmetric difference of \(C,C^+\) under shifts in \(2E\), and \(d/h-1\). To see this, expand \(i_0\circ i_0+i_0\circ i_1+i_1\circ i_0\). The uncentered first term is within \(O(\epsilon_{\rm bd})\) of one by overlap. Each centered term sees only boundary mass because \(\sum i_1=0\), costing \(O(e^{J_0}\epsilon_{\rm bd})\). Choosing \(E\) and the gap \(C,C^+\) thin makes this error a sufficiently small constant, at log width cost \(O(J_0+\log(\operatorname{rank}C^++1))\).

For even \(k\), a real tuple Cauchy–Schwarz identity gives
\[
 \mathbb E_W |f_1*g_1|^k
 \le \big(\mathbb E_W (f_1\circ f_1)^k\big)^{1/2}
      \big(\mathbb E_W (g_1\circ g_1)^k\big)^{1/2}.
\tag{10}
\]
To see this, for the correlation \(C_{u,v}(d)=h^{-1}\sum_x u(x)v(x+d)\), expand its \(k\)-th power at \(d=e'-e\) over \(k\)-tuples \(x_i\). Reindex \(x_i=y_i+e\). Averaging \(e,e'\) independently uniformly on \(E\) yields
\[
 h^{-k}\sum_{\boldsymbol y}
   \big(\mathbb E_{e\in E}\prod_i u(y_i+e)\big)
   \big(\mathbb E_{e'\in E}\prod_i v(y_i+e')\big).
\]
Finite Cauchy–Schwarz gives (10), after reflecting the first input to switch convolution to correlation. Reflection does not change its autocorrelation, since a real autocorrelation is even. With \(u=v\) the display is an average of squares, so every integer moment of either centered autocorrelation under \(W\) is nonnegative. This local identity needs no Fourier API.

If a centered autocorrelation has \(L^k(W)\)-norm at least \(\epsilon_d\), then
\[
 \mathbb E_W(i\circ i)^m \ge (1+c\epsilon_d)^m
\tag{11}
\]
for an odd \(m=O(k/\epsilon_d)\). Indeed \(i\circ i\ge1-\epsilon_o+i_1\circ i_1\), with \(\epsilon_o\ll\epsilon_d\) from (9). After raising to an odd power, every binomial term has nonnegative expectation. For \(m\ge8k/\epsilon_d\) with a fixed-factor roundoff, the \(k\)-th term alone is at least \(2^k\) including the factor \((1-\epsilon_o)^{m-k}\), which proves (11).

## Sifting the positive moment on two small windows

Put \(i\) on \(B_1=C\) or \(C^+\), take \(M_0\ge\max i\), and sample \(m\) independent \(u_j\) uniformly on \(L_1=B_1+E\), of size at most \(2h\). For \(t,d_0\in E\), use
\[
 G_{\boldsymbol u}(t)=\prod_{j=1}^m i(u_j+t)/M_0,\qquad
 H_{\boldsymbol u}(d_0)=\prod_{j=1}^m i(u_j+d_0)/M_0 .
\]
All summation on the support of the first factor is in \(L_1\), so
\[
 \mathbb E_{\boldsymbol u}G_{\boldsymbol u}(t)H_{\boldsymbol u}(d_0)
 =\left(\frac{h}{|L_1|M_0^2}\right)^m(i\circ i)(d_0-t)^m .
\tag{12}
\]
For \(D_{\rm high}=\{z:(i\circ i)(z)>1+c\epsilon_d/2\}\), (11)–(12) bound the mass on \(d_0-t\notin D_{\rm high}\) by \((1-c'\epsilon_d)^m\) of total. Discard tuples whose product of soft means is less than a quarter of the bare prefactor in (12), losing at most \(1/4\) of the total. One survivor gives independent normalized soft laws on \(E,E\), each with log cap \(O(m(1+J_0))\), whose difference lies in \(D_{\rm high}\) with probability \(1-\exp[-\Omega(m\epsilon_d)]\).

Apply bounded-test smoothing from [Local Adjacent Sifting](../cyclic_local_caller/LocalAdjacentSifting.md). Its proof uses only regular containers, a small translate of \(E\), and these relative log caps. It retains probability \(1-O(\epsilon_d)\) in \(D_{\rm high}\) after adding a uniform point of a regular Bohr \(H\subset E\), with rank increase \(O((1+m(1+J_0))^4)\) at fixed tolerance, and the relative width budget in that proof. Consequently some translate of \(H\) has \(\mathbb E_H i>1+c''\epsilon_d\), by expanding \(i\circ i\) against its first input of normalized total mass one, and averaging. This contradicts (7) if its tolerance is sufficiently small. Thus (8)–(12) force
\[
 \mathbb E_{t,e_0\in E}|h(P_X'*P_Y')(\alpha+t+e_0)-1|^k
   \le (C\epsilon_d)^k .
\tag{13}
\]
Use \(\epsilon_d\) a sufficiently small constant multiple of the intended degree tolerance \(\epsilon\). The \(P_i'\) convolution in (13) is probability convolution. There is no comparison of \(\mu_E\circ\mu_E\) to uniform on \(2E\) and no corresponding aspect-ratio charge.

## One full regular sum window satisfying the degree test

Write \(c(z)=h(P_X'*P_Y')(z)\le e^{J_0}\). For a fixed structurally good \((w,\alpha)\), let \(t\) fail if more than \(\tau\) of uniform \(z\in\alpha+t+E\) have \(|c(z)-1|>\epsilon\). Equation (13) bounds the fraction of failing \(t\) by \(4^{-k}/\tau\), after fixing constants. The exact chart mass is
\[
 D_{w,\alpha,t}=\frac{uv}{q}\frac e h
     \mathbb E_{z\in\alpha+t+E}c(z).
\]
All \(t\) are eligible for this \((w,\alpha)\). The last expectation averaged over \(t\) is at least \(1-C\epsilon_d\), while its sum on failing \(t\) divided by \(e\) is at most \(e^{J_0}4^{-k}/\tau\). Thus failing \(t\) remove at most \(O(e^{J_0}4^{-k}/\tau)\) of the \(Q_*\)-mass on structurally good \((w,\alpha)\), with both \(q\) and \(e/h\) canceled. For \(k\gg J_0+\log(1/\tau)\), (2)–(4) give a chart which is near-optimal, structurally good, and has the uniform-degree test on its full regular \(J\).

On this chart \(q'=P_X'P_Y'\{Z\in J\}=(1+O(\epsilon+e^{J_0}\tau))e/h\). Its conditioned sum law has cap \(O(e^{J_0})/e\) and the true tilted sum law \(\nu'\) has cap \(e^{O(p(1+L)+J_0)}/e\) since \(F_0'\ge e^{-O(1+L)}\). Thus the degree exceptions in \(J\) cost at most \(e^{O(p(1+L)+J_0)}\tau\) under \(\nu'\). On retained sums the actual conditional reference satisfies
\[
 S_{\rm chart}^z(x)\le (1+O(\epsilon))P_X'(x)hP_Y'(z-x).
\tag{14}
\]
On any positive fiber it is exactly \(P_X'(x)P_Y'(z-x)/P_Z'(z)\). The local cap and exceptional mass are independent of \(L/\zeta\) and of the Bohr aspect ratio.

The next tests use much smaller latent pivot windows inside the chart. For a capped profile on \(I'\) and a capped test on \(J\), the reverse raw sifter samples tuples in \(I'+E_0\), \(E_0\ll I'\), using soft inputs on \(E_0\) and a slight thickening of \(J\). This can consume (7) by extracting a gain in the omitted \(hP_Y'\). The common geometric schedule and resulting graph proof need independent review.
