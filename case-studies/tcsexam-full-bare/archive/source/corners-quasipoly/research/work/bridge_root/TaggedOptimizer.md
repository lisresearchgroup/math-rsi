# The tagged regularization need not regularize its weighted optimizer

Start with any nonempty corner-free \(A\subseteq G^2\) of density \(\delta\). The [tagged regularization](../next_root/UniformMarginals.md) gives a corner-free \(A'\subseteq (G\times K)^2\) with \(K=(\mathbb F_3)^r\), density \(\delta'=\delta(2/3)^r\), and all three uniform-\(A'\) marginals within \(1\pm\epsilon_{\rm in}\) of uniform pointwise. Choose \(r\) sufficiently large that these bounds hold. Let \(S,M,F_\theta\) be its whole-group product-factor optimum with \(0<\theta\le \log(3/2)/(4\log 3)\), where \(S\) is the reference, \(M\) the tilt to \(A'\), and \(U\) the ambient uniform pair law. Then this same optimum cannot have both the two nearly flat marginals and the small spectral coefficient hypothesis of [CayleyRepair.md](../next_joint/CayleyRepair.md), for any designation of the roles, once \(r\) is large enough.

A fixed occupied tag cell is a translate of \(A\) on \(G^2\) and a product cut in the additive roles. The density \(dS/dU\) that is constant \(|K|^2\) on that cell and zero elsewhere is admissible as a reference. Evaluating the objective gives
\[
 F_\theta\ge\delta |K|^{-2\theta},\qquad
 F_\theta/\delta'\ge (3/2)^{r/2}.
\]
This only uses the whole-group optimizer and one admissible cut.

Suppose now that it meets the Cayley repair hypotheses for some two roles, with the near-flatness small enough to give a typical event \(T\) of tilted-law mass at least \(0.99\), on which \(dS/dU\le1.004\,t(z)\). Here \(t\) is the third \(S\)-marginal density. The typical event is obtained by bounding the three repaired log factors and using equality of the optimizer marginals. The uniform-input condition bounds \(q(z)=\Pr_U(A'\mid z)\) by \((1+\epsilon_{\rm in})\delta'\) pointwise. The exact tilt formula and Jensen give
\[
 0.99 F_\theta\le F_\theta M(T)
   \le 1.004\,\mathbb E_{z\sim U_Z}q(z)t(z)^{1-\theta}
   \le 1.004(1+\epsilon_{\rm in})\delta'.
\]
This contradicts the preceding ratio for sufficiently large \(r\). Additive changes of coordinates and sign reflections give the same comparison whichever role is the omitted one.

The contradiction uses actual corner-free inputs, and remains true when the starting group has large order relative to the deficit. It rules out running the same whole-group Cayley optimizer on this particular uniformization. It does not reject a direct Cayley argument on other inputs, local optimization after removing the tag quotient, or the positive block transfer without that repair.
