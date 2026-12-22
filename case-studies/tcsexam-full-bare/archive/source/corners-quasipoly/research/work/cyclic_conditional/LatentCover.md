# A partial local positive cross comparison

This records a possible continuation of [the conditioned outer-window formulas](ConditionalOuterWindows.md). It separates the first cross comparison from the still unproved local adaptive upper test.

Let \(Q=P_XP_Y\mid x+y\in V\) with priors on the two large roles. Choose a tiny Bohr set \(C\) and a regular enlargement \(D\supseteq V+C\) so the product windows
\[
 I_w=w+C,\qquad J_w=-w+D
\]
cover a point \((x,y)\) with sum in \(V\) at exactly \(|C|\) centers \(w\). More generally the multiplicity at sum \(z\) is \(|C\cap(z-D)|\), at most \(|C|\), and vanishes outside \(C+D\). Define the latent row and column laws \(P_X|I_w,P_Y|J_w\), with center weight proportional to \(P_X(I_w)P_Y(J_w)\). Their conditional product mixture \(R_{XY}\) dominates the hard wedge \(Q_{XY}\) up to
\[
 Q_{XY}\le \frac{P_Z(C+D)}{P_Z(V)}R_{XY}.
\tag{1}
\]
Indeed the exact normalizer of the mixture is the prior average of the multiplicity, and the multiplicity on \(V\) is \(|C|\). A weighted collar bound \(P_Z(C+D)\le(1+\epsilon)P_Z(V)\) therefore gives a constant-cost domination.

If the reference cross law \(S\) is from the mixed objective on this wedge, it is dominated by \(F^{-p}Q_{XY}\). The relative \(L^2\) bound or retained likelihood cap then gives the actual cross-codegree witness mass at least \(\exp[-O(pL)]\) under \(R_{XY}\), without a factor \(|V|/|U_X|\). After tensor expansion of an even centered moment, Cauchy–Schwarz within each center and then over centers transfers to a self moment under the two self product mixtures of the same local laws. This step is exact and needs no independent global cross pair.

The self and adaptive estimates would have to use local baseline weight \(P_X|I_w\) or \(P_Y|J_w\). Their relation to the actual marginalized weights on the matched windows remains open. The exact window-multiplier inequality in ConditionalOuterWindows.md pays for passing to a small window after its actual probability is close to geometric volume, but still needs the true \(S^z\) profile denominator to be bounded. A weighted collar can control the ratios \(P_i/Q_i\) locally on most centers. It does not by itself give a relative upper test of the true conditional reference for all rare adaptive profiles. In particular the measured upper cut must be on the local baseline and no new cutoff may depend polynomially on the global wedge log loss.
