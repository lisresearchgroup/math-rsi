import Twelve.DimensionTwelve
import Task.SameDimensionAffine

open Matrix
open scoped BigOperators

namespace IndependentN12Consequences

theorem affine_all_n_le_12 (p n : ℕ) [Fact p.Prime]
    (hp : 5 ≤ p) (hn : n ≤ 12)
    (A : Matrix (Fin n) (Fin n) (ZMod p)) (hA : A.det ≠ 0)
    (b : Fin n → ZMod p) :
    ∃ x : Fin n → ZMod p,
      (∀ i, x i ≠ 0) ∧ (∀ i, (∑ j : Fin n, A i j * x j) + b i ≠ 0) := by
  have h := AlonJaegerTarsi.AffineReduction.affine_of_same_dimension
    (K := ZMod p) (n := n) (by rw [ZMod.card]; omega)
    (fun M hM => AlonJaegerTarsi.hasAJTVector_dim_le_twelve hp hn M hM)
  obtain ⟨x, hx, hy⟩ := h A hA b
  exact ⟨x, hx, hy⟩

theorem symmetric_affine_all_n_le_25 (p n : ℕ) [Fact p.Prime]
    (hp : 5 ≤ p) (hn : n ≤ 25)
    (A : Matrix (Fin n) (Fin n) (ZMod p)) (hA : A.det ≠ 0)
    (hs : A.IsSymm) (b : Fin n → ZMod p) :
    ∃ x : Fin n → ZMod p,
      (∀ i, x i ≠ 0) ∧ (∀ i, (∑ j : Fin n, A i j * x j) + b i ≠ 0) := by
  have hsmall : ∀ d ≤ 12, AlonJaegerTarsi.AffineBasisTools.AtDim (ZMod p) d := by
    intro d hd
    exact AlonJaegerTarsi.AffineReduction.affine_of_same_dimension
      (by rw [ZMod.card]; omega)
      (fun M hM => AlonJaegerTarsi.hasAJTVector_dim_le_twelve hp hd M hM)
  have h := AlonJaegerTarsi.TransposeHalf.symmetric_affine_upto_double
    (k := 12) hp hsmall hn A hA hs
  obtain ⟨x, hx, hy⟩ := h b
  exact ⟨x, hx, hy⟩

end IndependentN12Consequences

#check IndependentN12Consequences.affine_all_n_le_12
#check IndependentN12Consequences.symmetric_affine_all_n_le_25
#print axioms IndependentN12Consequences.affine_all_n_le_12
#print axioms IndependentN12Consequences.symmetric_affine_all_n_le_25
