import Task.DimensionEleven
import Task.DimensionTen
import Twelve.OrdinarySix

namespace AlonJaegerTarsi

open Matrix

local instance : Fact (Nat.Prime 5) := ⟨by decide⟩

/-- Dimension twelve over the field of five elements, reduced to the vanishing of the primal
split-weight counts with weight sum at most six in a counterexample. -/
theorem hasAJTVector_five_dim_twelve_of_primal_six
    (hsix : ∀ (A : Matrix (Fin 12) (Fin 12) (ZMod 5)), A.det ≠ 0 → ¬HasAJTVector A →
      ∀ i j : ℕ, 0 < i → i + j ≤ 6 → WeightTransform.counts A i j = 0)
    (A : Matrix (Fin 12) (Fin 12) (ZMod 5)) (hA : A.det ≠ 0) : HasAJTVector A := by
  by_contra hbad
  have lower : Cover.Below (ZMod 5) 12 :=
    fun d hd B hB => hasAJTVector_dim_le_eleven (p := 5) (by norm_num) (by omega) B hB
  have haf := WeightTransform.spectrum_full_positive_of_six
    (spectrum_of_counterexample A hA hbad lower) (by decide)
    (fun i j hi hj hij => by
      have h1 := hsix A hA hbad i.val j.val hi hij
      have h2 := hsix A hA hbad j.val i.val hj (by omega)
      simp [WeightTransform.symCount, h1, h2])
  have hfull : WeightTransform.counts A 12 12 = 0 :=
    Nat.eq_zero_of_not_pos fun h => hbad ((WeightTransform.counts_full_pos A).mp h)
  simp [WeightTransform.symCount, hfull] at haf

end AlonJaegerTarsi
