# Exact entropy formulation of the weighted factor potential

Let \(U\) be uniform on the additive surface, \(A\) nonempty and \(\theta\in(0,1)\). Let \(F_\theta=\sup_f\mathbf E_U[1_A f^{1-\theta}]\) over normalized product densities. For \(P\) supported on \(A\), write \(S(P)\) for the maximum-entropy law with the same three marginals. Then
\[
 -\log F_\theta=\inf_{P:\,P(A)=1}
 \left(\theta D(P\Vert U)+(1-\theta)(H(S(P))-H(P))\right).
\]
Indeed, for positive \(f\), compare \(P\) with the normalized tilt \(1_A f^{1-\theta}\) via relative entropy, obtaining
\[
 \log\mathbf E_U[1_A f^{1-\theta}]
 =\sup_{P:\,P(A)=1}\big((1-\theta)\mathbf E_P\log f-D(P\Vert U)\big).
\]
The two suprema commute. Since \(\log f\) is a sum of three vertex functions, its mean under \(P\) equals its mean under \(S(P)\). The latter is at most \(D(S(P)\Vert U)\) by the nonnegativity of relative entropy. It is attained in the limit by positive product approximants to \(S(P)\), which exist by the [fixed-margin argument](../resume_newbridge/ProductRankHoles.md). The continuity of the objective allows closure. Substitute \(D(P\Vert U)-D(S(P)\Vert U)=H(S(P))-H(P)\).

A lower gap \(g(a)\) for inputs with deficit at most \(a\) therefore gives \(-\log F_\theta\ge\min\{\theta a,(1-\theta)g(a)\}\). The available bound in the other direction is \(-\log F_\theta\le\log(1/U(A))\). An inverse-polynomial transport gap fits both inequalities. The remaining connection requires a sharper estimate for the same law or a proof that the entropy gain raises a different density potential.
