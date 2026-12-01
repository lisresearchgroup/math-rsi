import Twelve.DimensionTwelve

open Matrix
open scoped BigOperators

namespace IndependentN12Audit

theorem original_shape_all_n_le_12 (p n : ℕ) [Fact p.Prime]
    (hp : 5 ≤ p) (hn : n ≤ 12)
    (A : Matrix (Fin n) (Fin n) (ZMod p)) (hA : A.det ≠ 0) :
    ∃ x : Fin n → ZMod p,
      (∀ i, x i ≠ 0) ∧ (∀ i, (∑ j : Fin n, A i j * x j) ≠ 0) := by
  obtain ⟨x, hx, hAx⟩ := AlonJaegerTarsi.hasAJTVector_dim_le_twelve hp hn A hA
  exact ⟨x, hx, hAx⟩

theorem original_shape_F5_n12
    (A : Matrix (Fin 12) (Fin 12) (ZMod 5)) (hA : A.det ≠ 0) :
    ∃ x : Fin 12 → ZMod 5,
      (∀ i, x i ≠ 0) ∧ (∀ i, (∑ j : Fin 12, A i j * x j) ≠ 0) := by
  letI : Fact (Nat.Prime 5) := ⟨by decide⟩
  obtain ⟨x, hx, hAx⟩ := AlonJaegerTarsi.hasAJTVector_five_dim_twelve A hA
  exact ⟨x, hx, hAx⟩

end IndependentN12Audit

#print AlonJaegerTarsi.NowhereZero
#print AlonJaegerTarsi.HasAJTVector
#check AlonJaegerTarsi.hasAJTVector_five_dim_twelve
#check AlonJaegerTarsi.hasAJTVector_dim_le_twelve
#check IndependentN12Audit.original_shape_all_n_le_12
#check IndependentN12Audit.original_shape_F5_n12
#print axioms AlonJaegerTarsi.hasAJTVector_five_dim_twelve
#print axioms AlonJaegerTarsi.hasAJTVector_dim_le_twelve
#print axioms IndependentN12Audit.original_shape_F5_n12
#print axioms IndependentN12Audit.original_shape_all_n_le_12
