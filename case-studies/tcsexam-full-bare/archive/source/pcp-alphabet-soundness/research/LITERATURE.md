# Local library survey

Scope is the pinned Mathlib tree at /opt/lean-lib/mathlib4 and the
supplied Task/Basic.lean. The project uses Lean v4.33.0-rc1. Baseline
`lake build Task` succeeded with the official placeholder warning.

* `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean` provides
  `Submodule.finrank_sup_add_finrank_inf_eq`, used for the intersection
  dimension lower bound in the full-agreement endpoint.
* `Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean` provides
  `Finset.card_eq_sum_card_fiberwise` and `Finset.card_eq_sum_card_image`.
  `Algebra/BigOperators/Group/Finset/Sigma.lean` provides `Finset.card_sigma`
  to count pairs fiberwise.
* `Mathlib/Analysis/SpecialFunctions/Pow/Real.lean` provides
  `Real.rpow_le_rpow_left_iff` and `Real.rpow_lt_rpow_left_iff` for
  q>1, and additive exponent identities for q>0.
* `ManyZoomoutsRefinement` applies on ⊥ only, and requires distinct
  carriers of equal positive ambient codimension. `GenericZoomSampling`
  accepts the original Q and requires the family to have uniform
  relative codimension and its two-element infima to have double that
  codimension. The proof must supply these precise shapes.
* Further local interface probes are saved in the agent work directories.
