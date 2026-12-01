import Twelve.DimensionTwelveCore
import Twelve.PrimalSix

namespace AlonJaegerTarsi
open Matrix

local instance : Fact (Nat.Prime 5) := ⟨by decide⟩

/-- Every invertible matrix of order twelve over the field of five elements has a nowhere-zero
vector with nowhere-zero image. -/
theorem hasAJTVector_five_dim_twelve (A : Matrix (Fin 12) (Fin 12) (ZMod 5)) (hA : A.det ≠ 0) :
    HasAJTVector A :=
  hasAJTVector_five_dim_twelve_of_primal_six
    (fun B hB hbad i j hi hij =>
      WeightTransform.primal_counts_zero_of_sum_le_six
        (fun d hd C hC => hasAJTVector_dim_le_eleven (p := 5) (by norm_num) (by omega) C hC)
        B hB hbad i j hi hij) A hA

/-- All primes p ≥ 5, all dimensions n ≤ 12. -/
theorem hasAJTVector_dim_le_twelve {p n : ℕ} [Fact p.Prime] (hp : 5 ≤ p) (hn : n ≤ 12)
    (A : Matrix (Fin n) (Fin n) (ZMod p)) (hA : A.det ≠ 0) : HasAJTVector A := by
  by_cases hel : n ≤ 11
  · exact hasAJTVector_dim_le_eleven hp hel A hA
  obtain rfl : n = 12 := by omega
  by_cases hfive : p = 5
  · subst p
    exact hasAJTVector_five_dim_twelve A hA
  · have hp6 : p ≠ 6 := by
      rintro rfl
      exact absurd (Fact.out : Nat.Prime 6) (by decide)
    apply PermanentApproach.hasAJTVector_prime_dim_lt A hA
    calc 12 < 2^5 := by decide
         _ ≤ 2^(p-2) := Nat.pow_le_pow_right (by decide) (by omega)

end AlonJaegerTarsi
