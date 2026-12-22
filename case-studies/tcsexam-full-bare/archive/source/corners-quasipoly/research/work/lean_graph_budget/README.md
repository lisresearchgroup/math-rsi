# Quantitative inherited graph budget

Let \(a=1+\log(1/\delta)\). The fixed graph row tolerance is \(99/100\), the lower latent witness mass is \(1/2\), and the final ceiling is \(51/50\). The profile cutoff is the exact chartWitnessCap in the checked graph caller.

- **Retained witness.** Put \(\mathrm{lo}=(99/100)/h\) and \(\mathrm{hi}=(1+10^{-6})/h\). For each center support of size at most \((1+10^{-6})h\), the deficit from the smoothing center comparison is at most \(10^{-3}\). A retained mass of at least \(999/1000\) leaves the lower witness bound \(799/1000\) before paying the two center deficits. A ratio trim \(1+10^{-4}\), marginal cut discrepancies at most \(10^{-10}\), and degree/likelihood losses at most \(10^{-4}\) each give this retained mass. Fixed bounds (`GraphBudgetBasic.lean`) · Marginal error conversion (`GraphCapInputs.lean`)
- **Order and diagonal.** From \(D\le e^{C_Da^2}\) and \(B\le2\) get even \(4\le k\le (2C_D+10)a^2\), with \(4^{-k}\le(\beta/(DB))2^{-k}\). If \(A\le e^{C_Aa^4}\), \(V_{\rm cap}\le e^{C_Va^4}/|J|\), and \(|J|\ge e^{(2C_A+C_V+3)a^4}\), then \(V_{\rm cap}(A/(99/100))^2\le1/2\). Exact moment order (`../lean_bohr_geometry/MomentOrder.lean`) · Recipe (`GraphBudgetRecipe.lean`)
- **Caps from the actual chart.** With \(r=q/O\), \(O=\mathrm{outerSum}\), choose \(K=10^4r^{2/p}\), with likelihood loss \(10^{-4}\). If \(r\le e^{C_Fpa}\), \(1\le p\le C_Pa\), \(\alpha\le2\), and \(h\|P_i\|_\infty\le e^{C_Ra^4}\), then \(L=\alpha K\le e^{(17+2C_F)a}\), \(A\le e^{(17+2C_F+C_R)a^4}\), and \(D=Kr\le e^{(16+2C_F+C_FC_P)a^2}\). The near-geometric wedge lower bound \(h q\ge |J|/2\) gives \(|J|V_{\rm cap}\le e^{(C_R+C_FC_P+1)a^4}\). Cap inputs (`GraphCapInputs.lean`)
- **Adaptive and final budgets.** Require \(p\ge4000\), \(\theta\le1/4000\), and the separate \(16k\theta\le1\) gate. Take the adaptive budget \(e^{p/1000}\). Its main factors \(K_{\rm moment}\), denominator power and geometric pivot factor cost at most \(e^{p/4000}\) each. The degree and raw-cut factors \(\alpha,c\le1+10^{-5}\) and exceptional profile tolerance \(10^{-5}\) suffice for the denominator base. The graph ceiling absorbs the adaptive budget, \(L\le e^{p/400}\), and cutoff error of at most one. Cap and budget lemmas (`GraphBudgetCaps.lean`)
- **Cutoff.** Write \(C_k=2C_D+10\). A single log inverse error budget \(C_E a^7\), where \(C_E=(C_P+1)(2+32 C_k(C_A+1))+C_P C_A+20\), covers the final transfer and the adaptive tail. The term twenty pays for \(\alpha/\epsilon\) at \(\epsilon=10^{-5}\), \(\alpha\le2\). The raw small-cut threshold can absorb the further omitted-prior cap in its additive error. Polynomial cutoff (`GraphBudgetRecipe.lean`)

The pinned Lake environment exported the combined numerical module (`GraphBudgetBundle.lean`). The independent transitive axiom audit (`audit.log`) covers 14 named statements, including the exact even moment order and aggregate numerical recipe. Every line lists only `propext`, `Classical.choice`, and `Quot.sound`. The adaptive and cutoff adapters with the sifter-width helpers (`GraphBudgetExtras.lean`) also exported, with eight declarations in the pinned axiom receipt (`extras-width-check-2.log`). The separate actual perspective adapter (`ActualPerspectiveBudget.lean`) matches the linear conditioned-prior charge in the graph caller. Its axiom receipt (`actual-perspective-check-2.log`) covers the exact factor, widening cap, and shell estimate.


One can take C_F = 2 for the selected inherited chart once its soft score is at least exp(-θ)δ and its wedge factor hq/|J| is at most two. Since ζ ≤ 1 and a ≥ 1, the resulting F0 is at least exp(-2a). A convenient integer order is ceil(10000a), giving p ≥ 4000, the L allowance for C_F = 2, and C_P = 10001. Choose the small coefficient in θ after C_F and C_P. The witness coefficient C_D = 16 + 2C_F + C_F C_P does not use the adjacent raw prior log cap C_R. The θ bound for the even witness order therefore has no feedback through the prior cap. The later cutoff and sum-size constants may depend on C_R.

The physical prior and active sum bounds supply J explicitly. For vertex repair one can set τ = 10^-12 in the derivative-free set comparison, require Δ ≤ 10^-24 and upper-cut marginal errors at most 10^-12, and obtain repaired tilt cut discrepancies below 10^-10. The trim then pays at most 10^-5 per role and has the required retained mass.

## Sifter scale and width costs

Write \(a\ge1\), \(\epsilon=\exp(-Ca^{14})\), and \(\kappa=\mathrm{collarWidth}(r,\epsilon)\). If \(r\le K a^{74}\), the finite collar guarantee yields \(\kappa\ge\exp[-(C+328(K+1)+74)a^{14}]\). The second collar at \(r'\le K a^{74}\) has the same estimate. The bound on \(\log(32/\kappa')\) adds 32 to the coefficient. These estimates come from \(a^n\le\exp(n a^{14})\) and \(\kappa\ge\epsilon/[328(r+1)]\).

With \(s\ge\exp(-D'a^{14})\), \(1\le\mathrm{cap}\), \(\log\mathrm{cap}\le Da^{14}\), \(0\le B\le Ka^{70}\), and \(0<\delta\le1\), the sifter cost source (`SiftCostBudget.lean`) uses one explicit coefficient \(W\) to bound the two cut-width branches and the degree variant from below by \(\exp(-Wa^{14})\). It also bounds the next collar log loss by \(Wa^{14}\). A combined prospective width charge can use \(2Wa^{14}\). Choose \(K\) from ranks and the empirical budget before choosing the width charge. The input precision \(\epsilon\le\delta/(64\,\mathrm{cap})\) follows from \(C\ge D+64-\log\delta\), and the same source propagates a lower scale through an additional \(\kappa/32\).

The checked raw cutoff bridge is `raw_cut_error_le`. If the raw proxy cap is at most \(\exp(C_Ra^4)\), setting the product-cut threshold to \(\exp[-(C_R+C_E)a^7]\) supplies the effective additive error \(\exp(-C_Ea^7)\) consumed by the graph recipe. The width estimates use `GraphBudgetExtras.lean` for their pinned combined development check.

The root's installed regime uses \(C_P=10002\), which sets \(C_L=21\), \(C_D=20024\), \(C_A=C_R+21\), and \(C_V=C_R+20005\) when \(C_F=2\). The even order coefficient is \(40058\). This leaves \(16 C_k=640928\) in the condition on the coefficient of \(\theta\), and \(p\ge10000a\) exceeds the required \(400 C_L a=8400a\).

From `/app`, the pinned development checks use the checked sibling artifacts and run serially.

```sh
lake env bash -c '
  graph_trial=/research/work/lean_graph_budget
  export LEAN_PATH=$graph_trial/olean:/research/work/lean_marginal_repair/olean:/research/work/lean_bohr_geometry/olean:/research/work/local_profile_sift/olean:/research/work/lean_graph_moments:$LEAN_PATH
  lean -j 1 -R "$graph_trial" -o "$graph_trial/olean/GraphBudgetBundle.olean" "$graph_trial/GraphBudgetBundle.lean" &&
  lean -j 1 "$graph_trial/Audit.lean" &&
  lean -j 1 -R "$graph_trial" -o "$graph_trial/olean/GraphBudgetExtras.olean" "$graph_trial/GraphBudgetExtras.lean" &&
  lean -j 1 -R "$graph_trial" -o "$graph_trial/olean/ActualPerspectiveBudget.olean" "$graph_trial/ActualPerspectiveBudget.lean" &&
  lean -j 1 -R "$graph_trial" -o "$graph_trial/olean/PivotCostBudget.olean" "$graph_trial/PivotCostBudget.lean"
'
```

The independent [growth-order review](../../reviews/growth_order_review.md) checks the dependency order and separate degree-count and graph-cut thresholds. The pivot affordability supplement (`PivotCostBudget.lean`) pays the next two `log(128/κ)` charges at degree 14 using the already budgeted inherited sum width. Permitted-axiom audit (`pivot-cost-check-1.log`)
