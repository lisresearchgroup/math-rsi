import Thirteen

open Matrix

namespace IndependentN13Audit

/-- Dimension thirteen over `ZMod 5`: if no counterexample has a vector `x` with
`wt x + wt (A x) = 7`, then every invertible matrix has an Alon–Jaeger–Tarsi vector. The weight is
written inline as the number of nonzero coordinates. -/
theorem dim13_of_no_weight_seven
    (h7 : ∀ A : Matrix (Fin 13) (Fin 13) (ZMod 5), A.det ≠ 0 → ¬ AlonJaegerTarsi.HasAJTVector A →
      ∀ x : Fin 13 → ZMod 5,
        (Finset.univ.filter fun i => x i ≠ 0).card +
          (Finset.univ.filter fun i => (A *ᵥ x) i ≠ 0).card ≠ 7)
    (A : Matrix (Fin 13) (Fin 13) (ZMod 5)) (hA : A.det ≠ 0) : AlonJaegerTarsi.HasAJTVector A := by
  classical
  refine AlonJaegerTarsi.hasAJTVector_five_dim_thirteen_of_primal_seven ?_ A hA
  intro B hB hbad i j _ _ hij
  apply Finset.card_eq_zero.mpr
  apply Finset.filter_eq_empty_iff.mpr
  intro x _ hx
  exact h7 B hB hbad x (by
    have h1 : AlonJaegerTarsi.WeightTransform.wt x = i := hx.1
    have h2 : AlonJaegerTarsi.WeightTransform.wt (B *ᵥ x) = j := hx.2
    unfold AlonJaegerTarsi.WeightTransform.wt at h1 h2
    omega)

end IndependentN13Audit

#print AlonJaegerTarsi.NowhereZero
#print AlonJaegerTarsi.HasAJTVector
#check @AlonJaegerTarsi.hasAJTVector_five_dim_thirteen_of_primal_seven
#check @IndependentN13Audit.dim13_of_no_weight_seven
#print axioms AlonJaegerTarsi.hasAJTVector_five_dim_thirteen_of_primal_seven
#print axioms IndependentN13Audit.dim13_of_no_weight_seven
