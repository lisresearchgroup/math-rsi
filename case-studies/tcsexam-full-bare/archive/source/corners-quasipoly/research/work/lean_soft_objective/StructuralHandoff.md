# Structural selected-chart handoff

Use `Chart.inheritedCenterGood_transport` on every good pair before the jitter test. The two `InheritedWindowBounds` outputs include normalized literal priors and positive anchors with relative comparison. Each `InheritedWindowBounds.raw` accepts a common scale up to the role size. At scale `B.card` it gives the raw degree profile, with support in its shape, summed mass `B.card`, and the inherited cap and sliding-window estimates.

The actual eligible-index set is defined in InheritedChartTerms.lean (`../local_profile_sift/InheritedChartTerms.lean`). It is a subset of `allInheritedIndices E`. On those indices, the selector's normalized nominal reference mass is definitionally `Chart.inheritedConditionedWeight`. The latter is the parent conditioned-pair mass sent through the jitter kernel, by `Chart.inheritedReferenceWeight_eq_actualLift`.

| Bad event on `(w, t, a)` | Bound for its conditioned array mass |
| --- | --- |
| First-role smoothed mass below the threshold | `Chart.inherited_left_center_deficit_le` |
| Second-role smoothed mass below the threshold | `Chart.inherited_right_center_deficit_le`, with the exact factor `D.card / B.card` |
| No collar-good anchor in the first-role window | `Chart.inherited_left_anchor_collar_weight_le` |
| No collar-good anchor in the second-role window | `Chart.inherited_right_anchor_collar_weight_le` |
| Sum anchor outside the inner anchor window | `Chart.inherited_bad_sum_anchors_weight_le`, with the actual conditioned sum mass outside the deeper sum window |

All five events depend only on the centers `(w, a)`. The threshold is \((1-\varepsilon)/N\). Passing its test for a window of size \(h_i\) gives conditioned mass at least \((1-\varepsilon)h_i/N\). The center deficit bound accepts a separate pointwise smoothed cap for each role. The center support is the difference of the parent physical window and the symmetric shape. Its cardinality is supplied by geometry. The two collar bounds include zero opposite wedge anchors, whose conditioned marginal is zero.

For a parent sum shape with width parameter \(1\), a good anchor window of width \(1-2\kappa\) and a deeper sum window of width \(1-4\kappa\) satisfy the pointwise hypothesis of `bohr_deep_sum_to_good_anchor`. Bound the discarded conditioned sum mass by the collar cardinality times the opposite prior cap divided by the parent wedge probability.

Combine the five budgets with `inherited_weight_bad_cover_le`. The exact normalization of the arithmetic lower input to `inherited_chart_select_actual` is `inheritedAverage_scale_eq`. It gives the inner tilted sum mass times \((N/U^\sharp)^{p\theta}(h/(NdL))^{p\zeta}\), where \(U^\sharp\) is the cardinality of the first center set and \(L\) is the opposite parent prior cap.

In a selected window \(I\) with good anchor \(a\), apply `Chart.goodAnchor_relative` using the common-shell inclusions for displacements \(x-a\) with \(x\in I\). By `Chart.normalizeOn_prior_compare_of_anchor`, the literal restriction compares with the normalized conditioned role prior on the same window by factors \((1-\eta)/(1+\eta)\) and \((1+\eta)/(1-\eta)\). With the selected mass lower bound and a parent conditioned upper bound on any affordable translated test window \(H\), `Chart.inherited_prior_mass_le_of_anchor` supplies
\[
  \sum_{x\in H} P'_i(x)
  \le \frac{1+\eta}{1-\eta}\frac{1+\sigma}{1-\varepsilon}\frac{|H|}{|I|}.
\]
The test window may extend outside \(I\). Apply the result to the swapped chart for the second role.

`Chart.scaled_leftConditioned_le` supplies the aspect-free scaled parent conditioned atom cap from the stationary singleton test. Then `Chart.inherited_prior_atom_le_of_anchor` gives the literal inherited atom cap. Its factor is \((1+\eta)/((1-\eta)(1-\varepsilon))\) times the scaled parent atom cap divided by the inherited physical window size.
