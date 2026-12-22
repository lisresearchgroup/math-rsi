# Compatible windows with the outer prior conditioned on the sum domain

The prior in the outer norm is normalized after restricting the sum to its current domain. This differs from the [unconditioned window formula](../cyclic_local_caller/MixedFiberWindowGain.md). The sum domain may be a mask inside a small Bohr window.

Let the physical domain have large first and second sets \(U_X,U_Y\) and sum mask \(V_*\). Take independent priors \(P_X,P_Y\) supported on \(U_X,U_Y\), let \(P=P_X\otimes P_Y\), and put \(Q=P(\cdot\mid Z\in V_*)\). With \(N(z)=|U_X\cap(z-U_Y)|\) use
\[
 F_z=N(z)^{-\theta}\sum_{x:(x,z-x)\in A}(P^z(x))^{1-\theta},
 \qquad F^p=\mathbb E_{Q_Z}F_z^p .
\]
The formula only needs positive prior fibers. Here \(Q^z=P^z\). Define \(\nu(z)=Q_Z(z)F_z^p/F^p\), \(S^z=Q^z\), and take \(M^z\) the normalized tilt. Positive variations at an optimum give
\[
 \gamma M_i=(\gamma-1/p)S_i+(1/p)Q_i \quad(i=X,Y),\qquad S_Z=M_Z=\nu,
\]
where \(\gamma=1-\theta\). Differentiating the outer normalizer \(P(Z\in V_*)\) yields \(Q_i\) rather than \(P_i\).

## Exact large-role comparison

Take an \(X\)-window \(I=x_0+C\) of size \(h=|C|\) and cover the sum mask by all translates \(J=z_0+E\) of a smaller set \(E\). Use \(V_*\cap J\) as the child sum mask. The child retains \(X\in I\) and contains \(J-I\) in its \(Y\) window. Keep the old prior zero outside its old support even where the child physical window is larger. For \(z\in V_*\cap J\) and \(X\in I\), the \(Y\) condition is automatic. The child fiber size is at most \(h\).

Write \(s_I(z)=S^z(I)\), \(m_I(z)=M^z(I)\), \(b=p\gamma-1\), and assume \(N(z)\ge N_-\) on the parent sum mask. Then
\[
 \left(\frac{F_{\rm child}}F\right)^p
 \ge (N_-/h)^{p\theta}
 \frac{\mathbb E_\nu1_J(z)m_I(z)^p/s_I(z)^b}
      {\mathbb E_{Q_Z}1_J(z)s_I(z)} .
\tag{1}
\]
The local prior normalizers cancel by conditioning the outer law again. Its sum weights are proportional to \(P_Z(z)s_I(z)\) on \(V_*\cap J\). Each conditional score gains the factor \((N_-/h)^\theta m_I(z)/s_I(z)^\gamma\).

Each \(z\in V_*\) lies in exactly \(|E|\) of the sum windows. Averaging (1) with denominator weights gives some child with
\[
 (F_{\rm child}/F)^p\ge (N_-/h)^{p\theta}
 \frac{\mathbb E_\nu m_I(z)^p/s_I(z)^b}{Q_X(I)}.
\]
Perspective Jensen and the mixture rule imply \(F_{\rm child}/F\ge(N_-M_X(I)/h)^\theta\), and the prior gain (5) of the [mixed fiber norm](../exact_soft_gate/MixedFiberPotential.md) with \(Q_X(I)\) in place of \(P_X(I)\). This also applies in the \(Y\)-role.

If \(E\) is sufficiently smaller than \(C\), the two large child windows have comparable size and the new sum mask lies in \(J\). With reflected translates of a regular Bohr set and small \(V_*\), the parent \(N(z)\) is close to the large-window size throughout \(V_*\). A near-enlargement of the reflected \(C\) gives the same type of lower bound in the child. This selection gives the compatible large-role gain but the conditioned prior remains concentrated on a wedge \(x+y\in V_*\). Neither the cross comparison in that geometry nor an adequate whole-reference repair has been completed.

## Fixed-sum gain and coupled window constraint

Fix a sum window \(J=z_0+E\). Let the first window range over all \(I=w+C\), and take the corresponding second window centered at \(z_0-w\) and containing \(J-I\). At fixed \(z\in V_*\cap J\), both \(\sum_wm_I(z)\) and \(\sum_ws_I(z)\) are \(|C|\). At most \(U^\sharp=|U_X-C|\) windows contribute. Perspective Jensen therefore gives
\[
 \sum_w m_I(z)^p/s_I(z)^b
 \ge |C|\left(\frac{|C|}{U^\sharp}\right)^{p\theta}.
\]
Summing the denominators of (1) yields \(|C|Q_Z(J)\). Some child has \((F_{\rm child}/F)^p\ge(N_-/U^\sharp)^{p\theta}\nu(J)/Q_Z(J)\). This obtains a sum increment relative to the conditioned prior \(Q_Z\). There is no proof here that \(Q_Z\) is upper-spread relative to uniform on the sum mask from the large role gains.

For all pairs of windows \(I=w+C,J=z_0+E\), suppose the child log gain is at most \(g\). Jensen over \(J\) in (1) gives
\[
 M_{XZ}(I,J)\le e^g(h/N_-)^\theta
 Q_{XZ}(I,J)^{1/p}S_{XZ}(I,J)^{\gamma-1/p}\nu(J)^\theta .
\tag{2}
\]
Normalize window masses by \(h|E|\) to probability laws \(\bar m,\bar q,\bar s\) on the two centers, and \(\nu(J)\) by \(|E|\) to \(\bar\nu\). The powers in (2) give
\[
 \bar m\le e^g(N_-)^{-\theta}\bar q^{1/p}\bar s^{\gamma-1/p}\bar\nu^\theta .
\]
The X-center space has cardinality at most \(U^\sharp\). Hölder and \(\bar m\) of mass one show near saturation of the unit-sum product affinity between \(\bar q,\bar s\) and \(U_{U_X-C}\otimes\bar\nu\), with lower bound \(\exp[-g-\theta\log(U^\sharp/N_-)]\). For example grouping the first two terms gives
\[
 \sum [\bar q^{1/(p\gamma)}\bar s^{1-1/(p\gamma)}]^\gamma
       (U_{U_X-C}\otimes\bar\nu)^\theta
 \ge \exp[-g-\theta\log(U^\sharp/N_-)] .
\]
The bracket is a subprobability by Hölder. Thus its normalization has small Rényi divergence of order \(\gamma\) from the product law if \(g\ll\theta\) and the volume ratio is close to one. By the weighted arithmetic–geometric mean its \(L^1\) distance from \(\bar s\) is at most \(2/(p\gamma)\) plus the lost mass, which is also bounded by the displayed affinity. Binary data processing followed by the quadratic bound on \((1-\theta)\)-affinity gives absolute total variation error \(O(\sqrt{g/\theta+\log(U^\sharp/N_-)}+1/p)\) for the smoothed \(S\) pair. This is a comparison of smoothed center laws. Rare adaptive profiles need stronger relative control on the unsmoothed law, or a graph argument designed to use the smoothed centers directly.

## Localized adaptive profiles and exact scale cancellation

The same averaging permits an arbitrary nonnegative multiplier \(h_0\) supported on one first-role window \(I\). Replace its first prior by a multiple of \(h_0^rP_X\), where \(r=1/\gamma\). In every candidate child \(J\), the second window still contains all \(Y\) values arising from \(X\in I,Z\in J\). Its scope and sum conditioning therefore preserve the conditional multiplier formulas. If every such child has log gain at most \(g\), then
\[
 \mathbb E_\nu1_J\frac{(\mathbb E_{M^z} h_0)^p}{(\mathbb E_{S^z} h_0^r)^b}
 \le e^{pg}(h/N_-)^{p\theta}
       \mathbb E_{Q_Z}1_J\mathbb E_{Q^z}h_0^r .
\]
Sum over all translates \(J\) of the tiny window \(E\), cancel their common multiplicity, and use \(\mathbb E_{Q_Z}\mathbb E_{Q^z}h_0^r=\mathbb E_{Q_X}h_0^r\). In this way the localized multiplier inequality can be tested even when the terminal child sum window must be smaller than \(I\).

Let \(\mu_I=M_X(I)>0\), take \(h_1\) supported on \(I\), of mean one under \(M_X|I\) and cap \(R\), and put \(h_0=h_1/\mu_I\). The right side is at most
\[
 e^{pg}(h/N_-)^{p\theta}\,p\gamma\,\mu_I^{1-r}R^{r-1}.
\]
If, on the required \(z\)-event, \(\mu_I^{-1}\mathbb E_{S^z}h_1^r\le1+\epsilon\), multiplication by the denominator to power \(b\) costs at most \(\mu_I^{(1-r)b}(1+\epsilon)^b\). The total \(\mu_I\) power is \((1-r)(b+1)=-p\theta\). Thus the scale factor is exactly \((h/(N_-\mu_I))^{p\theta}\), close to one on regular windows where \(\mu_I\approx h/N_-\). There is no \(\theta\log(N_-/h)\) penalty left.

This isolates a local comparison on the true conditional law \(S^z\), tested by profiles on one matched window and measured relative to its actual marginal mass. The smoothed-center comparison above controls only windows of this type with the constant profile and misses rare subprofiles. A proof of the required upper inequality for the adaptive profiles, together with control of the discarded \(z\)-mass, would connect the local normalization to the positive graph contradiction.

## Weighted collar control for the independent priors

Let \(V^-\subset V\subset V^+\) be such that translating \(V\) by any \(c\in C\) puts it between \(V^-\) and \(V^+\). With \(Q=P_XP_Y\mid Z\in V\), write \(D(x)=P_Y(V-x)\). For \(D(x)>0\),
\[
 \sup_{c\in C}\frac{|D(x+c)-D(x)|}{D(x)}
 \le \frac{P_Y((V^+\setminus V^-)-x)}{P_Y(V-x)} .
\]
Integrating against \(Q_X(x)=P_X(x)D(x)/P_Z(V)\) gives
\[
 \mathbb E_{Q_X}\sup_{c\in C}\frac{|D(x+c)-D(x)|}{D(x)}
 \le \frac{P_Z(V^+\setminus V^-)}{P_Z(V)}.
\]
The same holds with \(X,Y\) exchanged. Since \(S\le F^{-p}Q\), a collar fraction below \(\exp[-O(pL)]\) controls these local ratios around most centers under the actual reference. Within those local windows the independent prior and the conditioned-prior marginal differ by an essentially constant multiplier. The open step is selecting such weighted regular windows with compatible gain and without a loss depending on the reciprocal prior mass of the sum domain.
