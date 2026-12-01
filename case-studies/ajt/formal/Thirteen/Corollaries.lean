import Task.SameDimensionAffine
import Twelve.DimensionTwelve
import Thirteen.DimensionThirteenCore

namespace AlonJaegerTarsi

open Matrix

local instance : Fact (Nat.Prime 5) := ⟨by decide⟩

/-- Every invertible matrix of size at most `13` over `ZMod 5` has an Alon–Jaeger–Tarsi vector,
given the size `13` case. -/
theorem hasAJTVector_five_dim_le_thirteen_of_dim13
    (h13 : ∀ B : Matrix (Fin 13) (Fin 13) (ZMod 5), B.det ≠ 0 → HasAJTVector B)
    {n : ℕ} (hn : n ≤ 13) (A : Matrix (Fin n) (Fin n) (ZMod 5)) (hA : A.det ≠ 0) :
    HasAJTVector A := by
  by_cases h : n ≤ 12
  · exact hasAJTVector_dim_le_twelve (p := 5) (by norm_num) h A hA
  · obtain rfl : n = 13 := by omega
    exact h13 A hA

/-- Affine form (arbitrary shift `b`) in every size at most `13` over `ZMod 5`, given the size
`13` case. -/
theorem affine_five_dim_le_thirteen_of_dim13
    (h13 : ∀ B : Matrix (Fin 13) (Fin 13) (ZMod 5), B.det ≠ 0 → HasAJTVector B)
    {n : ℕ} (hn : n ≤ 13) (A : Matrix (Fin n) (Fin n) (ZMod 5)) (hA : A.det ≠ 0) :
    AffineReduction.AffineAJT A :=
  AffineReduction.affine_of_same_dimension (K := ZMod 5) (by rw [ZMod.card]; norm_num)
    (fun M hM => hasAJTVector_five_dim_le_thirteen_of_dim13 h13 hn M hM) A hA

/-- Symmetric invertible matrices of size at most `27` over `ZMod 5` satisfy the affine
statement, given the size `13` case. -/
theorem symmetric_affine_five_dim_le_twenty_seven_of_dim13
    (h13 : ∀ B : Matrix (Fin 13) (Fin 13) (ZMod 5), B.det ≠ 0 → HasAJTVector B)
    {n : ℕ} (hn : n ≤ 27) (A : Matrix (Fin n) (Fin n) (ZMod 5)) (hA : A.det ≠ 0)
    (hs : A.IsSymm) : AffineReduction.AffineAJT A :=
  TransposeHalf.symmetric_affine_upto_double (k := 13) (p := 5) (by norm_num)
    (fun d hd => AffineReduction.affine_of_same_dimension (K := ZMod 5)
      (by rw [ZMod.card]; norm_num)
      (fun M hM => hasAJTVector_five_dim_le_thirteen_of_dim13 h13 hd M hM))
    hn A hA hs

/-- Size `≤ 13` over `ZMod 5`, from the vanishing of primal split-weight counts with
`i + j = 7` in a size `13` counterexample. -/
theorem hasAJTVector_five_dim_le_thirteen_of_primal_seven
    (hseven : ∀ (A : Matrix (Fin 13) (Fin 13) (ZMod 5)), A.det ≠ 0 → ¬HasAJTVector A →
      ∀ i j : ℕ, 0 < i → 0 < j → i + j = 7 → WeightTransform.counts A i j = 0)
    {n : ℕ} (hn : n ≤ 13) (A : Matrix (Fin n) (Fin n) (ZMod 5)) (hA : A.det ≠ 0) :
    HasAJTVector A :=
  hasAJTVector_five_dim_le_thirteen_of_dim13
    (fun B hB => hasAJTVector_five_dim_thirteen_of_primal_seven hseven B hB) hn A hA

theorem affine_five_dim_le_thirteen_of_primal_seven
    (hseven : ∀ (A : Matrix (Fin 13) (Fin 13) (ZMod 5)), A.det ≠ 0 → ¬HasAJTVector A →
      ∀ i j : ℕ, 0 < i → 0 < j → i + j = 7 → WeightTransform.counts A i j = 0)
    {n : ℕ} (hn : n ≤ 13) (A : Matrix (Fin n) (Fin n) (ZMod 5)) (hA : A.det ≠ 0) :
    AffineReduction.AffineAJT A :=
  affine_five_dim_le_thirteen_of_dim13
    (fun B hB => hasAJTVector_five_dim_thirteen_of_primal_seven hseven B hB) hn A hA

theorem symmetric_affine_five_dim_le_twenty_seven_of_primal_seven
    (hseven : ∀ (A : Matrix (Fin 13) (Fin 13) (ZMod 5)), A.det ≠ 0 → ¬HasAJTVector A →
      ∀ i j : ℕ, 0 < i → 0 < j → i + j = 7 → WeightTransform.counts A i j = 0)
    {n : ℕ} (hn : n ≤ 27) (A : Matrix (Fin n) (Fin n) (ZMod 5)) (hA : A.det ≠ 0)
    (hs : A.IsSymm) : AffineReduction.AffineAJT A :=
  symmetric_affine_five_dim_le_twenty_seven_of_dim13
    (fun B hB => hasAJTVector_five_dim_thirteen_of_primal_seven hseven B hB) hn A hA hs

end AlonJaegerTarsi
