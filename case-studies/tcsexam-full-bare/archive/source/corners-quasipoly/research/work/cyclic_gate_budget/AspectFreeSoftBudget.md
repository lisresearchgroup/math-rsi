# Soft-window bounds independent of the chart aspect

This sharpens Sections 2–6 of [RegularChartBudget](RegularChartBudget.md). The original geometric construction and the collar estimates for full regular children remain usable. The improved soft coefficient can be chosen without a bound on the current chart aspect. The local relative reference estimate and positive adaptive transfer remain open.

## Two singleton comparisons give aspect-independent caps

Let \(N\) be the physical fiber size, \(V\) the full parent sum domain, \(P=P_XP_Y\), \(q=P_Z(V)>0\), and \(Q=P\mid Z\in V\). The optimum is \(F=(Nq/|V|)^\zeta F_0\ge\delta\). As before use \(\gamma=1-\theta\), \(b=p\gamma-1\), and \(\lambda=p\zeta<1\), so
\[
 p\gamma M_i=bS_i+(1-\lambda)Q_i+\lambda P_i .
\]
Fix \(x\) with \(m=M_X(x)>0\). Put \(u=P_X(x)\), \(u_Q=Q_X(x)\), and \(v=P_Y(V-x)\). These quantities are positive and \(uv=qu_Q\). Modify the priors to \(P'_X=\delta_x\) and \(P'_Y=P_Y\mid V-x\), keeping the same physical chart. In this modified prior the wedge mass is one. It has the same within-wedge conditional law as conditioning on \(X=x\) alone. Put \(t_x(z)=M^z(x)\) and \(s_x(z)=S^z(x)\), with zero terms where both vanish. The ratio of the modified candidate score \(F'\) to \(F\) satisfies
\[
 \left(\frac{F'}F\right)^p
 = q^{-\lambda}\frac{\mathbb E_\nu t_x(z)^p/s_x(z)^b}{u_Q}
 = \frac{\mathbb E_\nu t_x^p/s_x^b}{u^\lambda u_Q^{1-\lambda}v^\lambda}
 \ge m^{p\theta}v^{-\lambda}.
\]
For the inequality use convexity of \(t^p/s^b\) and weighted arithmetic–geometric mean on the stationary masses. The modified score is at most \(N^{-\theta}(N/|V|)^\zeta\) since its positive conditional reference fibers are singletons. Thus
\[
 N M_X(x)\le F^{-1/\theta}(Nv/|V|)^{\zeta/\theta}
 \le F^{-1/\theta}(N\|P_Y\|_\infty)^{\zeta/\theta}.
 \tag{1}
\]
The other role gives the symmetric inequality. With \(U=\max_{i=X,Y}N\|P_i\|_\infty\), \(L=\log(1/F)\), and \(P_i\le(\gamma/\zeta)M_i\), the two estimates yield
\[
 U\le(\gamma/\zeta)F^{-1/\theta}U^{\zeta/\theta},\qquad
 \log U\le\frac{L/\theta+\log(\gamma/\zeta)}{1-\zeta/\theta}.
 \tag{2}
\]
In particular \(\log U=O(a^4)\) when \(a=1+\log(1/\delta)\), \(\theta=c_\theta a^{-3}\), and \(\zeta\) is polynomially small with \(\zeta\le\theta/2\). This argument uses no geometry and applies on the initial rank-zero chart as well.

The same cap bounds the score loss from removing the soft factor:
\[
 Nq/|V|\le N\|P_Z\|_\infty\le U,\qquad
 -\log F_0\le L+\zeta\log U .
 \tag{3}
\]
Meanwhile \(F_0\le1\) gives \(q^{-1}\le F^{-1/\zeta}N/|V|\). A shell \(B_0\) therefore has weighted coefficient
\[
 \alpha=q^{-1}\max_i\|P_i\|_\infty |B_0|
 \le U F^{-1/\zeta}|B_0|/|V|.
 \tag{4}
\]

## Counting only eligible centers cancels the aspect in the child gain

In the full child calculation take the same \(I=w+C\), \(h=|C|\), child sum set \(J=z_0+E_{\rm new}\subset V\), enlarged opposite window \(z_0-w+D\), and \(d_+=|D|\). Write \(v_J=P_{\rm opp}(z_0-w+D)\). The full eligible count has \(z_0\in V\) because \(0\in E_{\rm new}\). Each \(v_J\le d_+\|P_{\rm opp}\|_\infty\). Hence
\[
 \sum_{J\subset V} v_J\le |V|d_+\|P_{\rm opp}\|_\infty .
 \tag{5}
\]
This count is by centers, including repeated translates. It does not need a separate bound on the region swept by the opposite windows.

The Hölder denominator from [the full eligible child proof](RegularChartBudget.md#4-gains-using-only-full-regular-child-sum-windows) is consequently at most
\[
 (|V|d_+\|P_{\rm opp}\|_\infty)^\lambda
 (|E_{\rm new}|u_Q)^{1-\lambda}
\]
where \(u_Q=\mathbb E_{Q_i}g^r\), \(r=1/\gamma\). The numerator lower bound (8) of that proof remains unchanged, as does the exact score formula (7). Combining them gives some eligible child ratio with
\[
 \left(\frac{F_J}{F}\right)^p
 \ge (N/h)^{p\theta}
     \left(\frac{h}{Nd_+\|P_{\rm opp}\|_\infty}\right)^\lambda
 \frac{\mathbb E_\nu t^p/s^b -F_0^{-p}(h/N)^{p\theta}\alpha u}
      {u^\lambda u_Q^{1-\lambda}},
 \tag{6}
\]
provided the bracket is positive. Here \(u=\mathbb E_{P_i}g^r\). The per-step geometry loss is at most
\[
 \zeta\log\bigl((d_+/h)U\bigr).
 \tag{7}
\]
The estimate is valid for indicators, arbitrary multipliers, and either large role. The same bound applies in reverse to the terminal multiplier inequality, replacing \((Nd_+/(h|V|))^\lambda\) in (12) of RegularChartBudget by \((Nd_+\|P_{\rm opp}\|_\infty/h)^\lambda\).

Choose once for all
\[
 \zeta=c_\zeta\theta^2/a,\qquad \theta=c_\theta a^{-3},
\]
with \(c_\zeta\) small in terms of the fixed gain tolerance. Then \(\zeta^{-1}=O(a^7)\), \(\zeta\le\theta/2\), and (2) makes (7) an arbitrarily small fixed multiple of \(\theta\), uniformly in \(a\ge1\). This follows by bounding \(\zeta L/\theta\le c_\zeta\theta\) and \(\zeta\log(1/\zeta)=O(c_\zeta(1+|\log c_\zeta|)\theta)\). Chart degree never enters the coefficient choice. Equation (3) now gives \(-\log F_0\le O(a)\), and the retained relative entropy controls still give \(\log A_0=O(a^4)\).

## Relative caps and revised scale budget

The same estimates yield
\[
 |V|\|\nu\|_\infty\le F_0^{-p} U F^{-1/\zeta}=\exp[O(a^8)].
 \tag{8}
\]
For any \(\epsilon\in(0,1)\), discard the event \(P_Z(z)<\epsilon q/|V|\), which has \(\nu\)-mass at most \(\epsilon F_0^{-p}\). On all remaining positive fibers,
\[
 N S^z(x)
 = N P_X(x)P_Y(z-x)/P_Z(z)
 \le U^2F^{-1/\zeta}/\epsilon .
 \tag{9}
\]
Taking \(\epsilon=\exp[-Ca^7]\) gives log cap \(O(a^8)\) at a negligible bad sum mass, independently of rank, prior aspect, or matched-window mass. The same estimate is valid for the other coordinate. In a geometrically good matched window \(I\) with \(M_i(I)\asymp |I|/N\), this also controls the absolute normalized profile \(\mu_I^{-1}\mathbb E_{S^z}h_1^r\) by \(\exp[O(a^8)] R^r\). It does not give the required near-unit relative upper estimate.

Given any prospective rank bound \(D_*\), choose
\[
 \kappa=(CD_*)^{-1}\exp[-K(a/\zeta+a^7)]
\]
for all old sum collars. Regularity and (4) give \(\alpha\le\exp(-C'a^7)\) with arbitrarily large fixed \(C'\). The cost in log width of the designated tiny regular dilate is \(O(a^8+\log(D_*+1))\) per step. The atom gate still follows from the singleton sum test
\[
 \|\nu\|_\infty\le F^{-p}|V|^{-p\zeta}.
\]
For the retained diagonal shortcut, \(A_0^2\|\nu\|_\infty\) is small when \(\log|V|\ge C a^{10}\), since \(p\asymp a\), \(\zeta\asymp a^{-7}\), and \(\log A_0=O(a^4)\).

If a matched-window test adds \(O(a^J)\) frequencies and spends \(O(a^B)\) additional log width, a fixed-threshold iteration of \(O(a^4)\) steps now has rank \(O(a^{J+4})\) and log inverse minimum width \(O(a^{4+\max(8,B)})\). The cardinal loss exponent is
\[
 J+8+\max(8,B).
\]
For instance \(J=B=56\) gives degree 120. If the aspect-free log cap \(O(a^8)\) entered a sifter with intermediate log cost \(O(a^{16})\), fourth-power rank cost \(O(a^{64})\), and additive log width \(O(a^{16})\), the exponent would be 88. These are conditional substitutions into the proven budget and do not assert that a relative-reference sifter with those interfaces exists.

The new bounds remove the previous dependence of the uniform-relative sum cap on the cumulative chart rank. The positive adaptive transfer and the required relative upper estimate for the true conditional reference are the remaining open caller assumptions. This is a same-trial mathematical author derivation. No Lean or separate reviewer was run for it.
