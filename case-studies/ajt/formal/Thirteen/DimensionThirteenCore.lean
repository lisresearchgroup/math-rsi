import Task.DimensionEleven
import Task.DimensionTen
import Task.DualReductions
import Twelve.DimensionTwelve
import Twelve.PrimalSix
import Thirteen.OrdinarySeven

namespace AlonJaegerTarsi

open Matrix

local instance : Fact (Nat.Prime 5) := ⟨by decide⟩

/-- Over a field, for an invertible matrix the weight-zero cells of the split enumerator with
exactly one coordinate zero are empty. -/
theorem counts_zero_axis {n : ℕ} (B : Matrix (Fin n) (Fin n) (ZMod 5)) (hB : B.det ≠ 0)
    (i j : ℕ) (h : (i = 0 ∧ j ≠ 0) ∨ (j = 0 ∧ i ≠ 0)) : WeightTransform.counts B i j = 0 := by
  classical
  have hinj := Matrix.mulVec_injective_of_isUnit
    ((isUnit_iff_isUnit_det B).mpr (isUnit_iff_ne_zero.mpr hB))
  apply Finset.card_filter_eq_zero_iff.mpr
  intro x _ hw
  have eq : WeightTransform.wt x = 0 ↔ WeightTransform.wt (B *ᵥ x) = 0 := by
    rw [WeightTransform.wt_eq_zero, WeightTransform.wt_eq_zero]
    exact ⟨fun e => e ▸ B.mulVec_zero, fun e => hinj (e.trans B.mulVec_zero.symm)⟩
  change WeightTransform.wt x = i ∧ WeightTransform.wt (B *ᵥ x) = j at hw
  omega

/-- Dimension thirteen over the field of five elements, reduced to the vanishing of the primal
split-weight counts with `i, j > 0`, `i + j = 7` in a counterexample. -/
theorem hasAJTVector_five_dim_thirteen_of_primal_seven
    (hseven : ∀ (A : Matrix (Fin 13) (Fin 13) (ZMod 5)), A.det ≠ 0 → ¬HasAJTVector A →
      ∀ i j : ℕ, 0 < i → 0 < j → i + j = 7 → WeightTransform.counts A i j = 0)
    (A : Matrix (Fin 13) (Fin 13) (ZMod 5)) (hA : A.det ≠ 0) : HasAJTVector A := by
  by_contra hbad
  have lower : Cover.Below (ZMod 5) 13 :=
    fun d hd B hB => hasAJTVector_dim_le_twelve (p := 5) (by norm_num) (by omega) B hB
  have hAt : Aᵀ.det ≠ 0 := by simpa using hA
  have hprim : ∀ i j : ℕ, 0 < i → 0 < j → i + j ≤ 7 → WeightTransform.counts A i j = 0 := by
    intro i j hi hj hij
    by_cases h7 : i + j = 7
    · exact hseven A hA hbad i j hi hj h7
    · exact WeightTransform.primal_counts_zero_of_sum_le_six lower A hA hbad i j hi (by omega)
  obtain ⟨h11, h12, h21⟩ := WeightTransform.dual_small_counts_zero A hA hbad lower
  have h22 := WeightTransform.dual_two_two_count_zero A hA hbad lower
  obtain ⟨h13, h31⟩ := WeightTransform.dual_one_three_count_zero A hA hbad lower
  have haf := WeightTransform.spectrum_full_positive_of_seven
    (spectrum_of_counterexample A hA hbad lower) (by decide)
    (fun i j h => by
      have h1 := counts_zero_axis A hA i.val j.val h
      have h2 := counts_zero_axis A hA j.val i.val (by omega)
      simp [WeightTransform.symCount, h1, h2])
    (fun i j hi hj hij => by
      have h1 := hprim i.val j.val hi hj hij
      have h2 := hprim j.val i.val hj hi (by omega)
      simp [WeightTransform.symCount, h1, h2])
    (fun i j h => by
      have h1 := counts_zero_axis Aᵀ hAt i.val j.val h
      have h2 := counts_zero_axis Aᵀ hAt j.val i.val (by omega)
      simp [WeightTransform.symCount, h1, h2])
    (fun i j h => by
      simp only [WeightTransform.symCount]
      rcases h with ⟨hi, hj1, hj3⟩ | ⟨hj, hi1, hi3⟩ | ⟨hi, hj⟩
      · have hj' : j.val = 1 ∨ j.val = 2 ∨ j.val = 3 := by omega
        rcases hj' with hj' | hj' | hj' <;> simp [hi, hj', h11, h12, h21, h13, h31]
      · have hi' : i.val = 1 ∨ i.val = 2 ∨ i.val = 3 := by omega
        rcases hi' with hi' | hi' | hi' <;> simp [hj, hi', h11, h12, h21, h13, h31]
      · simp [hi, hj, h22])
  have hfull : WeightTransform.counts A 13 13 = 0 :=
    Nat.eq_zero_of_not_pos fun h => hbad ((WeightTransform.counts_full_pos A).mp h)
  simp [WeightTransform.symCount, hfull] at haf

end AlonJaegerTarsi
