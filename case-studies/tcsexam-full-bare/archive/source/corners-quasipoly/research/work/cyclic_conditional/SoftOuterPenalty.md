# Soft conditioning penalty with a bounded objective

Let \(U_X,U_Y\) be the large physical windows and \(V\) the small sum domain. Assume every nonempty physical \(z\)-fiber in \(V\) has size at least \(N\). Let \(P=P_X\otimes P_Y\), \(q=P_Z(V)>0\), \(Q=P\mid Z\in V\), and define fiber scores \(F_z\) as in [conditioned windows](ConditionalOuterWindows.md), with the actual fiber size. For \(0<\zeta\le\theta\) set
\[
 F_\zeta=(Nq/|V|)^\zeta\,(\mathbb E_{Q_Z}F_z^p)^{1/p}.
\tag{1}
\]
The nonzero penalty makes the objective continuous at \(q=0\) by \(F_z\le1\), so it has an optimum over literal independent priors in the fixed physical windows.

## Ceiling and stationarity

Cauchy–Schwarz gives \(\sum_x(P^z(x))^{1/2}\le P_Z(z)^{-1/2}\). Interpolate between this and the unit first moment to obtain \(F_z\le (NP_Z(z))^{-\theta}\). For \(0<p\theta<1\), the endpoint \(\zeta=\theta\) obeys
\[
 F_\theta^p\le
 |V|^{-p\theta}q^{p\theta-1}\sum_{z\in V}P_Z(z)^{1-p\theta}\le1
\]
by concavity. At \(\zeta=0\) the ceiling follows from \(F_z\le1\). Log linearity in \(\zeta\) gives the same ceiling for (1). Also \(F_\zeta\le (Nq/|V|)^\zeta\), so \(F_\zeta\ge e^{-L}\) implies
\[
 \log(1/q)\le L/\zeta+\log(N/|V|).
\tag{2}
\]
With two reflected translates of a regular large Bohr window and a tiny \(V\), the uniform priors give \(F_\zeta\) at least a constant times the physical relative density of \(A\) if \(N\) is within a fixed near-unit factor of the large-window size.

At an optimum put \(\nu(z)=Q_Z(z)F_z^p/\mathbb E_{Q_Z}F_z^p\) and use the same \(S,M\). Positive variations yield, for \(i=X,Y\),
\[
 \gamma M_i=(\gamma-1/p)S_i+(1/p-\zeta)Q_i+\zeta P_i,
 \qquad \gamma=1-\theta.
\tag{3}
\]
All coefficients are nonnegative. In particular the actual tilt dominates both the conditioned and independent priors pointwise, with respective factors \(\gamma/(1/p-\zeta)\) and \(\gamma/\zeta\).

## Compatible large-role windows

Let \(I=x_0+C\), \(h=|C|\). For every small sum window \(J=z_0+E\), take child sum mask \(V\cap J\), first window \(I\), and a second window containing \(J-I\). Let \(N'\) be the child's lower fiber benchmark, \(u=P_X(I)\), \(v=P_Y(Y_{\rm child})\), \(D_J=\mathbb E_{Q_Z}1_Js_I\), and \(b=p\gamma-1\). Its prior wedge mass is \(qD_J/(uv)\). Since the child fiber size is at most \(h\), its normalizing ratio is at least \(N/h\). Consequently
\[
 (F_{\rm child}/F)^p\ge
 (N/h)^{p\theta}\left(\frac{N'|V|}{N|E|}\right)^{p\zeta}
 \frac{\mathbb E_\nu1_J m_I^p/s_I^b}{u^{p\zeta}v^{p\zeta}D_J^{1-p\zeta}} .
\]
Every old sum label has \(|E|\) representations in the windows, \(\sum_JD_J=|E|Q_X(I)\), and \(\sum_Jv\le d_+\) for the common second-window cardinality \(d_+\). Average using weights \(v^{p\zeta}D_J^{1-p\zeta}\) and bound their sum by Hölder. Some child satisfies
\[
 (F_{\rm child}/F)^p\ge
 (N/h)^{p\theta}\left(\frac{N'|V|}{N d_+}\right)^{p\zeta}
 \frac{\mathbb E_\nu m_I^p/s_I^b}{u^{p\zeta}Q_X(I)^{1-p\zeta}} .
\]
Perspective Jensen and the weighted arithmetic–geometric mean in (3) imply
\[
 F_{\rm child}/F\ge
 (N M_X(I)/h)^\theta\left(\frac{N'|V|}{N d_+}\right)^\zeta .
\tag{4}
\]
If the large child windows are comparable and the new sum mask lies in a very small Bohr window, \(N'/d_+\) is near one. The price in (4) is essentially \(\zeta\log(N/|V|)\). A fixed \(\zeta\) small relative to \(\theta\) divided by a bound on that log ratio preserves the relative marginal increment. Bound (2) then supplies a log reciprocal prior wedge-mass budget. Compatible weighted collar selection, sum-role acquisition, and local true-reference profile tests remain open.

## Sum atom gate

Keep the large physical windows and the independent priors, and restrict only the sum domain to a singleton \(\{z\}\) of positive prior mass. Its new lower benchmark can be at least \(N\). The value formula and ceiling give
\[
 1\ge F_{\{z\}}^p
 \ge F_\zeta^p |V|^{p\zeta} Q_Z(z)^{p\zeta-1}\nu(z).
\]
Therefore \(\nu(z)\le e^{pL}|V|^{-p\zeta}Q_Z(z)^{1-p\zeta}\le e^{pL}|V|^{-p\zeta}\). The singleton is an auxiliary ceiling test. It need not be used as an iteration child. The hard-conditioned objective does not give this size gate. A singleton \(X\) ceiling test of (4) gives \(N M_X(x)\le e^{L/\theta}(N/|V|)^{\zeta/\theta}\).

For the graph argument one still needs useful absolute caps for retained pair likelihoods and relative upper tests for the actual conditional reference. Bounds obtained by dividing by \(P_Z(z)\) can cost \(O(L/\zeta)\) in the log cap. Reusing that cost at every sifting step can feed the already acquired geometry rank back into the next rank budget. The cyclic argument requires control of this dependence.

## Retained tilt cap independent of the soft coefficient

Write \(F_0=(\mathbb E_{Q_Z}F_z^p)^{1/p}\). On a chart with \(\zeta\log(N/|V|)\) bounded, \(F_\zeta\ge e^{-L}\) implies \(-\log F_0=O(1+L)\). The conditional entropy identity is
\[
 -\log F_z=\theta D(M^z\|U_z)+\gamma D(M^z\|S^z).
\]
Under \(\nu\), the average of the left side is at most \(-\log F_0\), by \(D(\nu\|Q_Z)\ge0\). Thus at fixed small cost in total \(M\)-mass, the conditional tilted density against \(U_z\) is at most \(\exp[O((1+L)/\theta)]\). This uses the binary event entropy bound on the joint law with sum marginal \(\nu\) and conditional baseline \(U_z\). The lower tails of \(N M_X(x)\) and \(N M_Y(y)\) cost little by counting when each physical large window has cardinality \(O(N)\). After both trims the retained adjacent kernels against \(M_X\otimes\nu\) and \(M_Y\otimes\nu\) have log absolute cap \(O((1+L)/\theta)\), independently of \(\zeta\). The relative \(L^2\) bound is at most \(F_0^{-1}\) as in the all-group mixed proof.

This controls the retained tilt caps. The denominator in the optimum inequality still involves the untrimmed conditional reference and requires its own upper estimate. One cannot insert an arbitrary cutoff on \((x,z)\) in that denominator because it is tested by products of role functions.
