import Thirteen

open Matrix

namespace IndependentN13CorAudit

/-- Weight-seven hypothesis as in `Audit13.lean` implies the primal split-weight vanishing
needed by the project theorem. -/
private theorem seven_of_h7
    (h7 : ∀ A : Matrix (Fin 13) (Fin 13) (ZMod 5), A.det ≠ 0 → ¬ AlonJaegerTarsi.HasAJTVector A →
      ∀ x : Fin 13 → ZMod 5,
        (Finset.univ.filter fun i => x i ≠ 0).card +
          (Finset.univ.filter fun i => (A *ᵥ x) i ≠ 0).card ≠ 7) :
    ∀ (A : Matrix (Fin 13) (Fin 13) (ZMod 5)), A.det ≠ 0 → ¬AlonJaegerTarsi.HasAJTVector A →
      ∀ i j : ℕ, 0 < i → 0 < j → i + j = 7 →
        AlonJaegerTarsi.WeightTransform.counts A i j = 0 := by
  classical
  intro B hB hbad i j _ _ hij
  apply Finset.card_eq_zero.mpr
  apply Finset.filter_eq_empty_iff.mpr
  intro x _ hx
  exact h7 B hB hbad x (by
    have h1 : AlonJaegerTarsi.WeightTransform.wt x = i := hx.1
    have h2 : AlonJaegerTarsi.WeightTransform.wt (B *ᵥ x) = j := hx.2
    unfold AlonJaegerTarsi.WeightTransform.wt at h1 h2
    omega)

/-- Affine statement in every dimension `n ≤ 13` over `ZMod 5`, under the weight-seven hypothesis. -/
theorem affine13_of_no_weight_seven
    (h7 : ∀ A : Matrix (Fin 13) (Fin 13) (ZMod 5), A.det ≠ 0 → ¬ AlonJaegerTarsi.HasAJTVector A →
      ∀ x : Fin 13 → ZMod 5,
        (Finset.univ.filter fun i => x i ≠ 0).card +
          (Finset.univ.filter fun i => (A *ᵥ x) i ≠ 0).card ≠ 7)
    (n : ℕ) (hn : n ≤ 13) (A : Matrix (Fin n) (Fin n) (ZMod 5)) (hA : A.det ≠ 0) :
    ∀ b : Fin n → ZMod 5, ∃ x, (∀ i, x i ≠ 0) ∧ (∀ i, (A *ᵥ x + b) i ≠ 0) :=
  AlonJaegerTarsi.affine_five_dim_le_thirteen_of_primal_seven (seven_of_h7 h7) hn A hA

/-- Symmetric affine statement in every dimension `n ≤ 27` over `ZMod 5`, under the weight-seven
hypothesis. -/
theorem symmetric27_of_no_weight_seven
    (h7 : ∀ A : Matrix (Fin 13) (Fin 13) (ZMod 5), A.det ≠ 0 → ¬ AlonJaegerTarsi.HasAJTVector A →
      ∀ x : Fin 13 → ZMod 5,
        (Finset.univ.filter fun i => x i ≠ 0).card +
          (Finset.univ.filter fun i => (A *ᵥ x) i ≠ 0).card ≠ 7)
    (n : ℕ) (hn : n ≤ 27) (A : Matrix (Fin n) (Fin n) (ZMod 5)) (hA : A.det ≠ 0)
    (hs : Aᵀ = A) :
    ∀ b : Fin n → ZMod 5, ∃ x, (∀ i, x i ≠ 0) ∧ (∀ i, (A *ᵥ x + b) i ≠ 0) :=
  AlonJaegerTarsi.symmetric_affine_five_dim_le_twenty_seven_of_primal_seven
    (seven_of_h7 h7) hn A hA hs

end IndependentN13CorAudit

#print AlonJaegerTarsi.NowhereZero
#print AlonJaegerTarsi.HasAJTVector
#check @AlonJaegerTarsi.hasAJTVector_five_dim_le_thirteen_of_dim13
#check @AlonJaegerTarsi.affine_five_dim_le_thirteen_of_dim13
#check @AlonJaegerTarsi.symmetric_affine_five_dim_le_twenty_seven_of_dim13
#check @AlonJaegerTarsi.hasAJTVector_five_dim_le_thirteen_of_primal_seven
#check @AlonJaegerTarsi.affine_five_dim_le_thirteen_of_primal_seven
#check @AlonJaegerTarsi.symmetric_affine_five_dim_le_twenty_seven_of_primal_seven
#check @IndependentN13CorAudit.affine13_of_no_weight_seven
#check @IndependentN13CorAudit.symmetric27_of_no_weight_seven
#print axioms AlonJaegerTarsi.hasAJTVector_five_dim_le_thirteen_of_dim13
#print axioms AlonJaegerTarsi.affine_five_dim_le_thirteen_of_dim13
#print axioms AlonJaegerTarsi.symmetric_affine_five_dim_le_twenty_seven_of_dim13
#print axioms AlonJaegerTarsi.hasAJTVector_five_dim_le_thirteen_of_primal_seven
#print axioms AlonJaegerTarsi.affine_five_dim_le_thirteen_of_primal_seven
#print axioms AlonJaegerTarsi.symmetric_affine_five_dim_le_twenty_seven_of_primal_seven
#print axioms IndependentN13CorAudit.affine13_of_no_weight_seven
#print axioms IndependentN13CorAudit.symmetric27_of_no_weight_seven
