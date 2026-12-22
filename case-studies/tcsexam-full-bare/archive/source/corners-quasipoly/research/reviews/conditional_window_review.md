# Independent native review of conditioned cyclic windows

I read the official declaration and instructions, the recovery entry, the mixed fiber caller, and the four cyclic files linked below. This is a same-family native mathematical review under the Bare restrictions. I checked the pinned Plünnecke–Ruzsa source interface. I did not run Lean or invoke a separate proof-checker for this receipt. The cyclic threshold remains open.

## Exact conditioning, attainment, and window comparison

The unpenalized objective over literal independent priors need not attain its supremum. In \(\mathbb Z/5\mathbb Z\) take \(U_X=U_Y=\{0,1\}\), \(V=\{0,1\}\), and the corner-free set \(A=\{(0,1),(1,0)\}\). Give each prior mass \(t\) at zero and \(1-t\) at one. The conditional score at sum one is one, while the score at sum zero vanishes. The objective tends to one as \(t\downarrow0\). Attainment would require both off-diagonal products positive and the product at \((0,0)\) zero.

The unpenalized formulas hold on the compact closure of conditioned laws \(Q=P_XP_Y\mid Z\in V\). The finite-simplex objective is continuous, since a disappearing sum mass multiplies a score bounded by one. Positive coordinate tilt is continuous and preserves the closure. Restriction to a child and nonnegative reweighting are continuous whenever their joint normalizer is positive, with image in the analogous child closure. Every resulting score can be approximated by literal product priors on the child. This suffices for local inequalities and strict improvement. The prior collar needs additional information about actual independent priors.

For \(I=w+C\), \(J=z_0+E\), the second window contains \(J-I\). Thus the inherited conditioned law is \(Q\mid (X\in I,Z\in J)\), with \(z\)-weights \(Q_Z(z)1_Js_I(z)/Q_{XZ}(I,J)\). Its positive fiber score is \(F_z(N(z)/N_{\rm child}(z))^\theta m_I(z)/s_I(z)^\gamma\). This gives the author's ratio, with inequality only in the ambient fiber cardinality. On a \(\nu\)-positive fiber, \(M^z\ll S^z=Q^z\), so a term with zero denominator and numerator is assigned zero. Differentiating on \(Q\) by a positive coordinate multiplier gives \(\partial\log Q_Z(z)=\mathbb E_{S^z}H-\mathbb E_{Q_i}H\) and \(\partial\log F_z=\gamma(\mathbb E_{M^z}H-\mathbb E_{S^z}H)\). Thus \(p\gamma M_i=(p\gamma-1)S_i+Q_i\) exactly.

Every old \(z\) occurs in \(|E|\) translated sum windows, counted with center multiplicity. Averaging numerator and denominator gives the first-role inequality in the source. For \(b=p\gamma-1\) and \(0<b<p-1\), convexity of \(m^p/s^b\) follows by using the perspective of \(m^p\) at the concave second argument \(s^{b/(p-1)}\). Weighted AM–GM with stationarity gives \(Q_X(I)S_X(I)^b\le M_X(I)^{b+1}\). The prior-mass gain follows by minimization at \(S_X(I)=Q_X(I)/(1+p\theta)\). The fixed-\(J\) argument correctly pads the first-window columns with zeros up to \(|U_X-C|\), so the summed ratio is at least \(h^{1+p\theta}/|U_X-C|^{p\theta}\). This gain uses \(\nu(J)/Q_Z(J)\) on positive \(Q_Z(J)\). [Conditioned window source](../work/cyclic_conditional/ConditionalOuterWindows.md)

## Smoothed centers and adaptive cancellation

Write \(U^\sharp=|U_X-C|\), \(B=U_{U_X-C}\otimes\bar\nu\), \(w=1/(p\gamma)\), \(a=\bar q^w\bar s^{1-w}\), and \(\Delta=g+\theta\log(U^\sharp/N)\). Jensen under \(\nu\) conditioned on \(J\) gives the claimed window bound. Normalization by \(h|E|\) on both centers cancels the first-window factor and yields \(\bar m\le e^\Delta a^\gamma B^\theta\). For \(A_0=\sum a\), Hölder gives \(A_0\le1\), \(A_0\ge e^{-\Delta/\gamma}\), and \(\sum(a/A_0)^\gamma B^\theta\ge e^{-\Delta}\). For \(\gamma\ge1/2\), Hölder also bounds this last affinity from above by \((\sum\sqrt{(a/A_0)B})^{2\theta}\). Factoring the difference of two densities as the product of the sum and difference of square roots and using Cauchy–Schwarz gives
\[
 \|a/A_0-B\|_{\rm TV}\le\sqrt{1-e^{-\Delta/\theta}}.
\]
Weighted AM–GM implies \(\|a/A_0-\bar s\|_{\rm TV}\le w+1-A_0\). This proves the absolute TV conclusion uniformly as \(\theta\to0\). A relative estimate for a rare unsmoothed cut requires further input.

There is also a direct near-geometric window mass bound. If all candidate children have log gain at most \(g\), then \(M_X(w+C)/h\le e^{g/\theta}/N\). These masses sum to one over \(U_X-C\). If \(e^{g/\theta}U^\sharp/N\le1+\delta\), at most \(\delta/\epsilon\) of uniform centers have mass below \((1-\epsilon)/U^\sharp\), by balancing total excess and deficit. The same upper bound on the exceptional probability holds under the smoothed \(M_X\)-center law.

The multiplier calculation follows from the same child formula with \(m_I,s_I\) replaced by \(\mathbb E_{M^z}h_0,\mathbb E_{S^z}h_0^r\), where \(r=1/\gamma\). For \(\mu_I=M_X(I)>0\), the normalized \(h_0=h_1/\mu_I\) satisfies \(\mathbb E_{Q_X}h_0^r\le p\gamma\mu_I^{1-r}R^{r-1}\). If \(G_0=\{z:\mathbb E_{S^z}h_1^r\le(1+\epsilon)\mu_I\}\), the normalized conditional denominator there is at most \((1+\epsilon)\mu_I^{1-r}\). The final exponent is \((1-r)(b+1)=-p\theta\), exactly as asserted. The moment estimate applies on \(G_0\). The crude complement bound \(\nu(G_0^c)(R/\mu_I)^p\) may be large. Both the needed good event and adequate control of its complement remain open. [Conditioned window source](../work/cyclic_conditional/ConditionalOuterWindows.md)


## Weighted collar and two small latent windows

For collar ratio \(e=P_Z(V^+\setminus V^-)/P_Z(V)\), the exact expectation bound implies bad-anchor \(S_i\)-mass at most \(F_0^{-p}e/\eta\) at relative tolerance \(\eta\). The mixed fiber \(L^2\) estimate gives bad-anchor \(M_i\)-mass at most \(F_0^{-1}\sqrt{F_0^{-p}e/\eta}\). To compare \(P_X\mid I\) and \(Q_X\mid I\) using an anchor \(x\in I=w+C\), the collar must allow shifts \(C-C\). At a good anchor the normalized density ratio lies between \((1-\eta)/(1+\eta)\) and its reciprocal. A further estimate is needed to compare \(Q_X\mid I\) with \(M_X\mid I\) or \(S_X\mid I\).

For the one-center cover, symmetry of \(C\), or the explicit condition \(D\supset V-C\), gives the claimed multiplicity. If \(M(W)\ge c\) for a witness event, the likelihood and \(L^2\) estimates imply \(R(W)\ge c^2F_0^{p+2}/(1+e)\) when the cover collar ratio is at most \(1+e\). For an even integer \(t\), expand the \(t\)-th moment of the centered cross codegree using \(t\) independent draws from the common feature law. Conditional on the latent center and feature tuple, the expanded integrand is the product of the two means of the tensor profiles. Cauchy–Schwarz over the center and feature tuple gives the geometric mean of the two local-mixture self moments. This works with signed centered kernels. A witness that changes with the center requires a lower bound on the lifted law, beyond domination of its projection.

The one-center \(Y\)-window \(-w+D\) needs shifts \(D-D\) for its anchor comparison. A collar controlled only on the tiny \(C\) scale does not give that. A two-center cover solves this part of the geometry. For symmetric \(C\), take \((w,v)\) with \(w+v\in V-2C\), weight by \(P_X(w+C)P_Y(v+C)\), and use the independent priors restricted to those two windows. Every pair in the wedge has exactly \(h^2\) centers, from all choices \(c,d\in C\) with \((w,v)=(x-c,y-d)\). All covered sums are in \(V+4C\), whence
\[
 Q\le [P_Z(V+4C)/P_Z(V)]R.
\]
The posterior centers over a pair in \(V\) are independently uniform on \(x-C,y-C\). Lift \(M,S,Q\) with this same posterior. Their likelihood estimates survive and the same centered moment computation applies. For a witness with constant \(M\)-mass, good geometric centers and good collar anchors can be imposed under lifted \(M\) before transfer with an exponentially small lower bound to \(R\). Both windows now need only shifts \(C-C\). Their self-moment estimates and the true \(S^z\) adaptive bound remain separate. [Latent cover source](../work/cyclic_conditional/LatentCover.md)

## Soft penalty and full regular children

Write \(F_\zeta=(Nq/|V|)^\zeta F_0\), \(q=P_Z(V)\), \(\lambda=p\zeta\in(0,1)\). The objective tends to zero at \(q=0\), and attains its maximum over literal priors. The fiber half-power bound follows from \(\sum_x\sqrt{P_X(x)P_Y(z-x)}\le1\). Interpolation to \(1-\theta\) is valid for \(0<\theta\le1/2\), as ensured here by \(p\ge2\) and \(p\theta<1\). Together with concavity at exponent \(1-p\theta\) this gives the endpoint ceiling. Log-linearity gives the intermediary ceiling. The stated mixture relation \(p\gamma M_i=bS_i+(1-\lambda)Q_i+\lambda P_i\), initial uniform-prior estimate, and prior wedge-mass budget follow.

The child wedge mass is \(qD_J/(uv)\). Replacing the actual child sum mask size by \(|E|\) has the correct inequality direction. Hölder gives the stated average from \(\sum_JD_J=|E|Q_X(I)\) and \(\sum_Jv=d_+\) over translated second windows. The stationary AM–GM powers sum to \(p\gamma\), proving (4). The reported geometric price uses the parent \(N/|V|\) and the child \(N'/d_+\), which must be controlled by the geometric iteration.

The same argument for a multiplier \(h_0^r\) supported on \(I\) uses \(u=\mathbb E_{P_X}h_0^r\), \(D_J=\mathbb E_Q1_Jh_0^r\). Hölder gives the averaged denominator \(u^\lambda(\mathbb E_{Q_X}h_0^r)^{1-\lambda}\), one centered geometry factor, and the numerator \(\mathbb E_\nu(\mathbb E_{M^z}h_0)^p/(\mathbb E_{S^z}h_0^r)^b\). By weighted AM–GM and stationarity the denominator is at most \(p\gamma\mu_I^{1-r}R^{r-1}\). The exact window-mass cancellation therefore persists, with additional price \((Nd_+/(N'|V|))^\lambda\) in the \(p\)-th-moment estimate. This estimate still needs the local conditional denominator bound.

A singleton coordinate multiplier keeping the parent physical windows has gain at least \(M_i(x)^\theta\) by conditional Jensen and stationary AM–GM. The candidate score is at most \(N^{-\theta}(N/|V|)^\zeta\), using \(q'\le1\). Thus the valid direct pointwise cap is
\[
 M_i(x)\le F_\zeta^{-1/\theta}N^{-1}(N/|V|)^{\zeta/\theta},
 \qquad P_i(x)\le(\gamma/\zeta)M_i(x).
\]
The geometric factor is controlled when \(\zeta\log(N/|V|)\) is controlled. For a shell \(B_0\), under literal priors
\[
 \mathbb E_Q1_{B_0}(Z)h_0^r(X)
 \le q^{-1}\|P_Y\|_\infty |B_0|\,\mathbb E_{P_X}h_0^r .
\]
The coefficient is at most \((\gamma/\zeta)F_\zeta^{-1/\theta-1/\zeta}(N/|V|)^{\zeta/\theta}|B_0|/|V|\). Thus choosing an appropriately narrow regular collar uses no further power of the wedge aspect ratio. This is a weighted collar estimate for a full regular sum domain. An arbitrary mask need not have a correspondingly small shell.

One can keep children full and regular by averaging only \(J\subset V\) when \(V\) is a translated regular Bohr window. If \(E\) has width at most \(\kappa\) times the width of \(V\) in all its frequencies, every \(z\) in the inner window of width factor \(1-2\kappa\) is covered exactly \(|E|\) times by such \(J\). On the omitted shell \(B_0\), writing \(t(z)=\mathbb E_{M^z}h_0\) and \(s(z)=\mathbb E_{S^z}h_0^r\), conditional Hölder gives
\[
 F_z^p t(z)^p/s(z)^b
 \le (h/N)^{p\theta}s(z).
\]
Indeed \(F_z t(z)=N(z)^{-\theta}\sum_{x\in A_z}((S^z(x))h_0(x)^r)^\gamma\) on at most \(h\) points. The deficit in the summed numerator is therefore at most
\[
 |E|F_0^{-p}(h/N)^{p\theta} q^{-1}\|P_Y\|_\infty |B_0|
 \,\mathbb E_{P_X}h_0^r .
\]
The full-translate Hölder bound is still an upper bound on the summed denominator over the eligible translates. In the stationary \(p\)-th-moment estimate one can add this error after division by \(|E|\), then use \(\mathbb E_{P_X}h_0^r\le(p\gamma/\lambda)\mu_I^{1-r}R^{r-1}\). It has the same geometric cancellation when multiplied by the good conditional denominator. For a plain indicator put \(m=M_X(I)\). Jensen and \(S_X(I)\le (p\gamma/b)m\) lower bound the full numerator per unit multiplicity by \((b/(p\gamma))^b m^{1+p\theta}\). The boundary correction is at most a controlled coefficient times \((h/N)^{p\theta}m\), since \(\mathbb E_{P_X}1_I\le(p\gamma/\lambda)m\). For \(m\ge h/N\) this is a small relative error to the full numerator when the shell bound is correspondingly small. A full caller must quantify the size loss along the actual sequence. The collar suppression can use \(C,E\) very small relative to \(V\) while taking \(E\) only a rank-polynomial regular dilate smaller than \(C\), so the new \(N'/|E|\) need not pay for the entire shrink \(V\) to \(C\). [Soft penalty source](../work/cyclic_conditional/SoftOuterPenalty.md)

## Exact additive-role obstruction

For arbitrary abelian groups the length-three labels satisfy \(a-b+c=x+y\). The all-plus expression and the elementary self-sum injection in the invoked binary extraction proof cannot be imported literally. The walk count and recovery of the internal vertices are unaffected by the sign correction. The addition version of the pinned Finset Plünnecke–Ruzsa inequality, applied to the cross expansion in both orientations, bounds \(X'+X'\) and \(Y'+Y'\). A subsequent application gives the needed bound on \(3D-2D\) for \(D=X'\cup Y'\). The maximal translate packing and scalar binary induction are sound. Distinct points of \(X'\) have distinct first coordinates while all of \(m\cdot X'\) has first coordinate zero, giving the claimed exact product cardinality. The obstruction applies to dense exact third-role labeling. [Graph obstruction](../work/cyclic_reduction/GraphModelObstruction.md) · [Extraction proof](../work/critical_cap/CompatibleRoleCap.md) · Pinned Plünnecke–Ruzsa source (`/opt/lean-lib/mathlib4/Mathlib/Combinatorics/Additive/PluenneckeRuzsa.lean`)

The shared cyclic obligation is to acquire the local self moments and the true conditional adaptive estimate on the same matched windows, retain the witness on the lifted law, and bound the bad conditional contribution within the polynomial size budget.

