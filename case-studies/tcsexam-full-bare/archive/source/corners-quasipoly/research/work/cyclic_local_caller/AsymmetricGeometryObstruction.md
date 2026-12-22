# Two raw local upper tests do not repair an asymmetric factor law

Consider a cyclic group large enough that there is no wrap on \(U+V\), where \(U=[-M,M]\), \(V=[-m,m]\), and \(M\ge 10m\ge10\). These are regular intervals up to prescribing each integer radius with half a unit of slack. Write \(b=|U|\), \(v=|V|\), and \(\Omega=U\times V\) with third role \(z=x+y\). The raw incident-pair proxies \(b s_Z(x+y)\) on \(XY\) and \(b s_X(z-y)\) on \(YZ\) can be bounded pointwise by \(1+o(1)\) even though the actual \(S_{XY}\) has a fixed large-rectangle excess relative to the actual product marginals. This holds for a positive product law whose first two marginals are exactly uniform. It also has an exact-indicator-optimizer realization, with upper raw tests at every fixed positive threshold. The sets in that realization have corners.

## A concrete factor law

Let \(K(x,y)=\exp[(x/M)(y/m)]\). Minimize \(D(S\|K/\sum K)\) over laws on \(\Omega\) with both marginal laws uniform. The feasible set contains the strictly positive uniform law. Entropy's derivative at a boundary atom shows the minimizer is strictly positive. Variation in a two-by-two checkerboard, or linear algebra on the fixed-marginal tangent space, yields
\[
S(x,y)=A(x)B(y)\exp[(x/M)(y/m)] .
\]
Strict convexity gives uniqueness, hence invariance under simultaneous reflection of \(x,y\); the scaling factors \(A,B\) can both be taken even. Indeed \(A(-x)/A(x)=B(y)/B(-y)\) is constant across all \(x,y\), and reflection twice forces it to be one. This \(S\) is also a positive product law in the three additive roles since \(2xy=(x+y)^2-x^2-y^2\) as integers on the chosen chart.

Let \(p_y(x)=S(y\mid x)\). Uniformity of \(S_X\) and the kernel formula give
\[
p_y(x)=\frac{B(y)e^{(x/M)(y/m)}}{\sum_{w\in V}B(w)e^{(x/M)(w/m)}}.
\]
Consequently
\[
 e^{-2|x-x'|/M}
 \le p_y(x)/p_y(x')\le e^{2|x-x'|/M}.
\tag{1}
\]
For any \(z\) in the support of \(S_Z\), choose \(x_0\in U\) nearest to \(z\). Each valid \(x=z-y\in U\) has \(|x-x_0|\le m\), so
\[
 b S_Z(z)=\sum_{y:z-y\in U}p_y(z-y)\le e^{2m/M}.
\tag{2}
\]
If \(|z|\le M-m\), the sum ranges over all \(y\in V\), and (1) gives the matching lower bound \(e^{-2m/M}\). Hence the \(XY\) raw proxy upper bound is \(1+O(m/M)\), and the \(YZ\) raw proxy bound is exactly one. Moreover the additive product of the actual marginals restricted to the domain has normalizer \(1+O(m/M)\) when expressed relative to \(\mu_X\otimes\mu_Y\) with kernel \(b S_Z(x+y)\).

In contrast, put \(U_+=U\cap\mathbb Z_{>0}\), \(V_+=V\cap\mathbb Z_{>0}\). By factor reflection, \(p_y(x)/p_{-y}(x)=\exp[2(x/M)(y/m)]\) for positive \(x,y\). All positive-side contributions thus favor same over opposite signs. For \(x\ge M/2,y\ge m/2\) the ratio is at least \(e^{1/2}\). Equation (1) and the uniform column law imply \(S(x,y)\ge e^{-4}/(bv)\) everywhere. Summing in the far positive quarter gives an absolute constant \(c>0\) with
\[
 S(U_+\times V_+)\ge S_X(U_+)S_Y(V_+)+c.
\tag{3}
\]
For the comparison to product baseline, use \(S(U_+\times V_+)-S(U_+\times(-V_+))\ge c_1>0\), and the fact that \(S(U_+\times\{0\})\le1/v\). This proves (3) for \(m\) large enough. Equations (2) and (3) contradict a near-unit one-sided comparison with the raw additive product of marginals on any event of \(S\)-mass \(1-o(1)\), even after allowing an arbitrary trim rather than a product trim.

The obstruction is the near-matching of the two large roles. For instance, the centered signs of \(X\) and of \(-Z\) have \(L^1\) norms bounded below while their sum has \(L^1\) norm \(O(m/M)\), since their signs can differ only within \(m\) of the midpoint. Coercivity based only on the two raw upper tests therefore fails even with exact first and second marginals and a vanishing relative boundary.

## Exact maximizing indicator version

Fix \(0<\theta<1\) and \(p=1-\theta\). Put \(N=bv\) and \(h_0=N S\), bounded between \(e^{-4}\) and \(e^4\). Choose an absolute positive \(q_0<e^{-4}/2\) or any smaller fixed \(q_0\). Sample an indicator \(A\) on the box with independent inclusion probabilities
\[
q(x,y)=q_0 h_0(x,y)^\theta .
\]
These are uniformly bounded away from zero and one when \(\theta,q_0\) are fixed. For any competing probability reference \(R\) on the box, the expected exact factor objective is
\[
F_q(R)=N^{-\theta}\sum_e q(e)R(e)^p
      =q_0\sum_e S(e)(R(e)/S(e))^p .
\]
It uniquely maximizes at \(R=S\) over the full probability simplex. Moreover a fixed total-variation separation \(\|S-R\|_{\rm TV}\ge d>0\) loses at least a fixed factor depending only on \(d,\theta\), uniformly in \(M,m\). To see it, choose a distinguishing event \(E\), apply Jensen separately on \(E,E^c\), and maximize the resulting two-atom affinity on the compact set of binary probability pairs separated by \(d\); strict Hölder excludes equality.

The empirical objectives converge uniformly to these expected objectives over the factor closure as \(m\to\infty\) and \(M=m^2\). Here is a proof at any fixed accuracy. For \(H_R=N R\) truncate \(H_R^p\) above \(T^p\), where the contribution lost in \(N^{-1}\sum_e |A(e)-q(e)|H_R(e)^p\) is at most \(T^{-\theta}\), using \(\mathbb E_\Omega H_R=1\). The layer sets of a positive factor density \(H_R\) are sign tests of linear functions in at most \(|U|+|V|+|U+V|+1=O(M+m)\) log-factor and threshold variables. Thus their distinct count is at most \((CN)^{O(M+m)}\). This uses the elementary hyperplane region bound \(\sum_{i\le d}\binom Ni\) in \(d\) variables, by induction on the addition of a hyperplane; strict superlevel patterns are open regions after slightly raising the threshold to break ties. Hoeffding and a union bound show for every fixed \(\xi>0\) that \(|N^{-1}\sum_{e\in B}(A-q)(e)|\le\xi\) on all such level sets with probability tending to one, since \((M+m)\log N=o(N)\). The truncated layer cake error is then \(\xi T^p\). Choose \(T\) and next \(\xi\) to obtain the stated convergence. By continuity this bound extends from positive factor laws to their closure.

The true optimum \(S_A\) exists on that compact closure and every true optimum is \(o(1)\) in TV from \(S\), by the uniform objective convergence and the two-atom separation. Also \(F_A(S_A)\to q_0\). Thus all such optima have a fixed-\(J\) marginal capacity cap (1) of [Local Adjacent Sifting](LocalAdjacentSifting.md), with \(J=O(\theta^{-1}(1+\log(1/q_0)))\). Total variation then transfers both raw proxy upper tests at any fixed product cut mass \(\eta>0\), including a mass threshold chosen after \(\theta,q_0\). To check this, write the unnormalized test as \(b\sum_{x\in E,y\in F}s_X(x)s_Y(y)s_Z(x+y)\). Telescoping the three changing marginals costs \(O(e^J\|S_A-S\|_{\rm TV})\): for the varying omitted marginal use \(\sup_z\sum_{x+y=z}s_X(x)s_Y(y)\le e^J/b\), and for the varying base marginals use \(b\|s_Z\|_\infty\le e^J\). The \(YZ\) test is identical with the other large cap. Divide by the tested product cut mass \(\ge\eta\). The fixed rectangle excess (3) persists by TV. The small marginal is moderately capped on most of its own mass since it converges in TV to uniform: its mass on \(s_Y>2/v\) is at most twice the TV distance to uniform. The same holds for \(X\), and for \(Z\) compared with its baseline cap \(1/b\). There are arbitrarily many disjoint triples of step one internal to the box, each wholly present with probability bounded below independently, so the realization can be required to contain corners.

Thus the deficiency cannot be fixed by assuming genuine stationarity, exact maximization on an indicator, or more accurate raw tests on the two small-role-incident pairs alone. The example does not rule out a corner-specific route or local comparisons using an additional geometric constraint.

## Independent mass obstruction

For every exact local optimizer on any box \(U\times V\), its projected \(XZ\) support satisfies \(z-x\in V\). With the actual marginals and the capacity cap from (1) of Local Adjacent Sifting,
\[
 (S_X\otimes S_Z)\{(x,z):z-x\in V\}\le e^J |V|/|U| .
\]
The same applies to the cross support of the retained tilt. Thus pushing \(|V|/|U|\) below \(e^{-J-Ca}\) makes the first independent-mass criterion for the \(XZ\) orientation impossible regardless of a moderate \(Y\) marginal. This holds for genuinely high-rank regular cyclic Bohr boxes: use the Chinese remainder identification of a cyclic group with a product of coprime cyclic factors, and use independent interval windows of relative width ratio \(\lambda\) in each coordinate so \(|V|/|U|\asymp \lambda^{r}\) up to a bounded factor by making the factor orders sufficiently large. In the other orientations the adjacent \(XZ\) kernel is geometrically concentrated. Already for uniform \(U\times V\), a matched pair of positive-sign half-intervals in one coordinate has \(S_{XZ}\)-mass about \(1/2\) and product mass about \(1/4\) as \(m/M\to0\). This is a fixed-size cut.
