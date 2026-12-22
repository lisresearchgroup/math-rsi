/-
Self-contained statement layer for a theorem in discrepancy theory:
every {0,±1} matrix with at most k non-zero entries per column and
k = Ω(log² n) has a ±1 coloring with ‖Ax‖∞ = O(√k).

The fixed part (everything above the end-of-fixed-part marker line) is the
definition layer the main theorem's statement needs. Fidelity notes live
in `tests/reference/`.
-/

import Mathlib

namespace SparseDiscrepancy

/-! ## Colorings and discrepancy -/

/-- A (fractional) coloring (`x_t ∈ [−1, 1]^n`). -/
abbrev Coloring (n : ℕ) := Fin n → ℝ

/-- A ±1 coloring (`x : U → {−1, 1}`). -/
def IsSign {n : ℕ} (x : Coloring n) : Prop := ∀ j, x j = 1 ∨ x j = -1

/-- `discLe A b` is `disc(A) ≤ b`: some ±1 coloring achieves `‖Ax‖∞ ≤ b`
(`disc(A) := min_{x ∈ {−1,1}^n} ‖Ax‖∞`). -/
def discLe {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : ℝ) : Prop :=
  ∃ x : Coloring n, IsSign x ∧ ∀ i, |∑ j, A i j * x j| ≤ b

open Classical in
/-- Column sparsity at most `k` ("each column has at most `k`
non-zeros"). -/
def ColSparse {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k : ℕ) : Prop :=
  ∀ j, ((Finset.univ.filter fun i => A i j ≠ 0).card : ℕ) ≤ k

/-- Entries in `{0, ±1}` (`A ∈ {0, ±1}^{m×n}`). -/
def EntriesPM {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) : Prop :=
  ∀ i j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1

-- END OF FIXED PART — auxiliary definitions and lemmas may be added below,
-- but the fixed part above and the main-theorem statement must not be
-- modified.

/-! ## The compact rounding phase and its row invariants -/

noncomputable section

def sdSupport {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m) : Finset (Fin n) := by
  classical
  exact Finset.univ.filter (fun j => A i j ≠ 0)

@[simp] theorem mem_sdSupport {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (i : Fin m) (j : Fin n) : j ∈ sdSupport A i ↔ A i j ≠ 0 := by
  classical
  simp [sdSupport]

def sdLive {n : ℕ} (x : Fin n → ℝ) : Finset (Fin n) := by
  classical
  exact Finset.univ.filter (fun j => |x j| < 1)

@[simp] theorem mem_sdLive {n : ℕ} (x : Fin n → ℝ) (j : Fin n) :
    j ∈ sdLive x ↔ |x j| < 1 := by
  classical
  simp [sdLive]

def sdSize {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    (x : Fin n → ℝ) : ℕ :=
  (sdLive x ∩ sdSupport A i).card

def sdRow {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    (x : Fin n → ℝ) : ℝ :=
  ∑ j, A i j * x j

def sdEnergy {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    (x : Fin n → ℝ) : ℝ :=
  ∑ j, (A i j)^2 * (1 - (x j)^2)

def sdBox {n : ℕ} (x : Fin n → ℝ) : Prop := ∀ j, |x j| ≤ 1

def sdFix {n : ℕ} (x y : Fin n → ℝ) : Prop :=
  ∀ j, j ∉ sdLive x → y j = x j

inductive SDMode
  | big
  | stage (scale anchor : ℝ) (locked : Bool)
  | done

def SDMode.held : SDMode → Bool
  | .big => true
  | .stage _ _ b => b
  | .done => false

def SDMode.armed : SDMode → Bool
  | .stage _ _ false => true
  | _ => false

def SDMode.isStage : SDMode → Bool
  | .stage .. => true
  | _ => false

def SDMode.scale : SDMode → ℝ
  | .stage S _ _ => S
  | _ => 1

def SDMode.anchor : SDMode → ℝ
  | .stage _ a _ => a
  | _ => 0

def sdLambda (S : ℝ) : ℝ := 1 / (512 * Real.sqrt S)

def sdCap (k S : ℝ) : ℝ := 512 * k / S

def sdBoot (S E : ℝ) : ℝ := Real.exp (128 * (sdLambda S)^2 * E)

def sdBare (k S a z : ℝ) : ℝ :=
  (S / (16*k)) * Real.exp (sdLambda S * (z-a)) +
  (S / (16*k)) * Real.exp (-(sdLambda S * (z-a)))

def sdPot {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k : ℝ) (i : Fin m)
    (mode : SDMode) (x : Fin n → ℝ) : ℝ :=
  match mode with
  | .big => 2
  | .done => 0
  | .stage S a _ => sdBoot S (sdEnergy A i x) * sdBare k S a (sdRow A i x)

def sdLoad {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k : ℝ)
    (mode : Fin m → SDMode) (x : Fin n → ℝ) (j : Fin n) : ℝ :=
  ∑ i, (if j ∈ sdSupport A i then 1/k else 0) * sdPot A k i (mode i) x

def sdGlobal {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k L : ℝ)
    (mode : Fin m → SDMode) (x : Fin n → ℝ) : ℝ :=
  ∑ j, Real.exp (L * sdLoad A k mode x j)

def sdBound (k : ℝ) : ℝ := (24 * 70000) * Real.sqrt k

def sdRad (k S : ℝ) : ℝ := Real.sqrt (Real.sqrt (8*k*S))

def sdAnchor (k S a : ℝ) : Prop :=
  |a| + (8 * 70000) * sdRad k S ≤ sdBound k

def sdTerminalBound (k L : ℝ) : ℝ := sdBound k + 512 * L

def sdRowValid {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k L : ℝ)
    (i : Fin m) (x : Fin n → ℝ) (mode : SDMode) : Prop :=
  match mode with
  | .big => 8*k < (sdSize A i x : ℝ) ∧ sdRow A i x = 0
  | .done => ∀ y, sdBox y → sdFix x y → |sdRow A i y| ≤ sdTerminalBound k L
  | .stage S a lock =>
      1 ≤ S ∧ S ≤ 8*k ∧ 256*L < (sdSize A i x : ℝ) ∧
      S < 2 * (sdSize A i x : ℝ) ∧ (sdSize A i x : ℝ) ≤ S ∧
      sdAnchor k S a ∧
      (if lock then
        sdCap k S / 2 ≤ sdBare k S a (sdRow A i x) ∧
          sdBare k S a (sdRow A i x) ≤ sdCap k S
      else sdPot A k i (.stage S a false) x ≤ sdCap k S)

def sdRelease (k L s z : ℝ) : SDMode := by
  classical
  exact if 8*k < s then .big
    else if s ≤ 256*L then .done else .stage s z false

def sdNext {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k L : ℝ)
    (i : Fin m) (mode : SDMode) (y : Fin n → ℝ) : SDMode := by
  classical
  let s := (sdSize A i y : ℝ)
  exact match mode with
  | .big => sdRelease k L s (sdRow A i y)
  | .done => .done
  | .stage S a lock =>
      if s ≤ 256*L then .done
      else if 2*s ≤ S then .stage s (sdRow A i y) false
      else .stage S a (lock || decide (sdPot A k i mode y = sdCap k S))

end

noncomputable def stageRadius (k S : ℝ) : ℝ := Real.sqrt (Real.sqrt (8 * k * S))

theorem stageRadius_nonneg (k S : ℝ) : 0 ≤ stageRadius k S :=
  Real.sqrt_nonneg _

theorem stageRadius_pow_four {k S : ℝ} (hk : 0 ≤ k) (hS : 0 ≤ S) :
    stageRadius k S ^ 4 = 8 * k * S := by
  unfold stageRadius
  calc
    (Real.sqrt (Real.sqrt (8 * k * S))) ^ 4 =
        ((Real.sqrt (Real.sqrt (8 * k * S))) ^ 2) ^ 2 := by ring
    _ = 8 * k * S := by rw [Real.sq_sqrt (Real.sqrt_nonneg _), Real.sq_sqrt (by positivity)]

theorem stageRadius_at_release {k S : ℝ} (hk : 0 ≤ k) (hS : S ≤ 8 * k) :
    stageRadius k S ≤ 3 * Real.sqrt k := by
  have hm : stageRadius k S ≤ stageRadius k (8 * k) :=
    Real.sqrt_le_sqrt (Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left hS (by positivity)))
  have hr : stageRadius k (8 * k) = Real.sqrt (8 * k) := by
    unfold stageRadius
    rw [Real.sqrt_mul_self (by positivity : 0 ≤ 8 * k)]
  calc
    stageRadius k S ≤ stageRadius k (8 * k) := hm
    _ = Real.sqrt 8 * Real.sqrt k := by rw [hr, Real.sqrt_mul (by norm_num : 0 ≤ (8 : ℝ))]
    _ ≤ 3 * Real.sqrt k := mul_le_mul_of_nonneg_right (by
      rw [← Real.sqrt_sq (by norm_num : 0 ≤ (3 : ℝ))]
      exact Real.sqrt_le_sqrt (by norm_num)) (Real.sqrt_nonneg _)

theorem stageRadius_halving {k S S' : ℝ} (hk : 0 ≤ k) (hS : 0 ≤ S) (hS' : 0 ≤ S')
    (hhalve : 2 * S' ≤ S) :
    stageRadius k S' ≤ (7 / 8) * stageRadius k S := by
  apply (pow_le_pow_iff_left₀ (stageRadius_nonneg k S')
    (mul_nonneg (by norm_num) (stageRadius_nonneg k S)) (by decide : 4 ≠ 0)).mp
  rw [stageRadius_pow_four hk hS', mul_pow, stageRadius_pow_four hk hS]
  have hhalf : 8 * k * S' ≤ (1 / 2 : ℝ) * (8 * k * S) := by
    have h := mul_le_mul_of_nonneg_left hhalve (show 0 ≤ 8 * k by positivity)
    linarith
  exact hhalf.trans (mul_le_mul_of_nonneg_right (by norm_num) (by positivity))

theorem stage_radius_scaled {k S : ℝ} (hk : 0 < k) (hS : 0 < S) :
    Real.sqrt S * Real.sqrt (Real.sqrt (8 * k / S)) = stageRadius k S := by
  unfold stageRadius
  rw [← Real.sqrt_mul hS.le]
  congr 1
  calc
    S * Real.sqrt (8 * k / S) =
        Real.sqrt (S ^ 2) * Real.sqrt (8 * k / S) := by rw [Real.sqrt_sq hS.le]
    _ = Real.sqrt (S ^ 2 * (8 * k / S)) := by rw [Real.sqrt_mul (sq_nonneg S)]
    _ = Real.sqrt (8 * k * S) := by
      congr 1
      field_simp [hS.ne']

theorem stage_displacement_of_exp {k S d : ℝ}
    (hk : 0 < k) (hS : 0 < S) (hSmax : S ≤ 8 * k)
    (hexp : Real.exp (|d| / (512 * Real.sqrt S)) ≤ 8192 * (k / S) ^ 2) :
    |d| ≤ 70000 * stageRadius k S := by
  let r := Real.sqrt (Real.sqrt (8 * k / S))
  have hratio : 0 < 8 * k / S := by positivity
  have hr : 0 < r := by dsimp [r]; positivity
  have hr4 : r ^ 4 = 8 * k / S := by
    dsimp [r]
    calc
      (Real.sqrt (Real.sqrt (8 * k / S))) ^ 4 =
          ((Real.sqrt (Real.sqrt (8 * k / S))) ^ 2) ^ 2 := by ring
      _ = 8 * k / S := by rw [Real.sq_sqrt (Real.sqrt_nonneg _), Real.sq_sqrt hratio.le]
  have hrOne : 1 ≤ r := by
    apply (pow_le_pow_iff_left₀ (by norm_num : 0 ≤ (1 : ℝ)) hr.le (by decide : 4 ≠ 0)).mp
    rw [one_pow, hr4]
    exact (le_div_iff₀ hS).mpr (by simpa using hSmax)
  have hr8 : 128 * r ^ 8 = 8192 * (k / S) ^ 2 := by
    calc
      128 * r ^ 8 = 128 * (r ^ 4) ^ 2 := by ring
      _ = 8192 * (k / S) ^ 2 := by rw [hr4]; ring
  have hexp' : Real.exp (|d| / (512 * Real.sqrt S)) ≤ 128 * r ^ 8 := by
    rw [hr8]
    exact hexp
  have h := Real.log_le_log (Real.exp_pos _) hexp'
  rw [Real.log_exp, Real.log_mul (by norm_num) (pow_ne_zero _ hr.ne'), Real.log_pow] at h
  have h128 := Real.log_le_sub_one_of_pos (by norm_num : 0 < (128 : ℝ))
  have hlog := Real.log_le_sub_one_of_pos hr
  have hscaled : |d| / (512 * Real.sqrt S) ≤ 136 * r := by linarith
  have hden : 0 < 512 * Real.sqrt S := by positivity
  calc
    |d| ≤ (136 * r) * (512 * Real.sqrt S) := (div_le_iff₀ hden).mp hscaled
    _ = (136 * 512) * (Real.sqrt S * r) := by ring
    _ = (136 * 512) * stageRadius k S := by rw [stage_radius_scaled hk hS]
    _ ≤ 70000 * stageRadius k S :=
      mul_le_mul_of_nonneg_right (by norm_num) (stageRadius_nonneg _ _)

theorem stage_displacement_of_barrier {k S d : ℝ}
    (hk : 0 < k) (hS : 0 < S) (hSmax : S ≤ 8 * k)
    (hplus : (S / (16 * k)) * Real.exp (d / (512 * Real.sqrt S)) ≤ 512 * k / S)
    (hminus : (S / (16 * k)) * Real.exp (-d / (512 * Real.sqrt S)) ≤ 512 * k / S) :
    |d| ≤ 70000 * stageRadius k S := by
  have hweight : 0 < S / (16 * k) := by positivity
  have habs : (S / (16 * k)) * Real.exp (|d| / (512 * Real.sqrt S)) ≤ 512 * k / S := by
    by_cases hd : 0 ≤ d
    · simpa [abs_of_nonneg hd] using hplus
    · simpa [abs_of_neg (lt_of_not_ge hd)] using hminus
  refine stage_displacement_of_exp hk hS hSmax ?_
  calc
    Real.exp (|d| / (512 * Real.sqrt S)) ≤ (512 * k / S) / (S / (16 * k)) :=
      (le_div_iff₀ hweight).mpr (by simpa [mul_comm] using habs)
    _ = 8192 * (k / S) ^ 2 := by
      field_simp [hk.ne', hS.ne']
      norm_num

theorem stage_anchor_at_release {k S : ℝ} (hk : 0 ≤ k) (hS : S ≤ 8 * k) :
    |(0 : ℝ)| + (8 * 70000) * stageRadius k S ≤ (24 * 70000) * Real.sqrt k := by
  rw [abs_zero]
  linarith [stageRadius_at_release hk hS]

theorem stage_anchor_after_halving {k S S' a z : ℝ}
    (hk : 0 ≤ k) (hS : 0 ≤ S) (hS' : 0 ≤ S') (hhalve : 2 * S' ≤ S)
    (hanchor : |a| + (8 * 70000) * stageRadius k S ≤ (24 * 70000) * Real.sqrt k)
    (hstep : |z - a| ≤ 70000 * stageRadius k S) :
    |z| + (8 * 70000) * stageRadius k S' ≤ (24 * 70000) * Real.sqrt k := by
  have htri : |z| ≤ |z - a| + |a| := by
    simpa using (abs_add_le (z - a) a)
  linarith [stageRadius_halving hk hS hS' hhalve]

theorem stage_abs_of_anchor {k S a z : ℝ}
    (hanchor : |a| + (8 * 70000) * stageRadius k S ≤ (24 * 70000) * Real.sqrt k)
    (hstep : |z - a| ≤ 70000 * stageRadius k S) :
    |z| ≤ (24 * 70000) * Real.sqrt k := by
  have htri : |z| ≤ |z - a| + |a| := by
    simpa using (abs_add_le (z - a) a)
  linarith [stageRadius_nonneg k S]

theorem stage_energy_exp_bounds {S E : ℝ}
    (hS : 0 < S) (hE : 0 ≤ E) (hES : E ≤ S) :
    1 ≤ Real.exp (128 * (1 / (512 * Real.sqrt S)) ^ 2 * E) ∧
      Real.exp (128 * (1 / (512 * Real.sqrt S)) ^ 2 * E) ≤ 2 := by
  have hcoef : 128 * (1 / (512 * Real.sqrt S)) ^ 2 * E = E / (2048 * S) := by
    rw [div_pow, one_pow, mul_pow, Real.sq_sqrt hS.le]
    field_simp [hS.ne']
    <;> ring
  rw [hcoef]
  refine ⟨Real.one_le_exp (by positivity), ?_⟩
  have hsmall : E / (2048 * S) ≤ 1 / 2 := by
    apply (div_le_iff₀ (by positivity : 0 < 2048 * S)).mpr
    linarith
  calc
    Real.exp (E / (2048 * S)) ≤ Real.exp (1 / 2) := Real.exp_le_exp.mpr hsmall
    _ = Real.sqrt (Real.exp 1) := Real.exp_half 1
    _ ≤ Real.sqrt 4 := Real.sqrt_le_sqrt (Real.exp_one_lt_three.le.trans (by norm_num))
    _ = 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

theorem stage_coefficient_abs_le {S a x σ : ℝ}
    (hS : 1 ≤ S) (ha : |a| ≤ 1) (hx : |x| ≤ 1) (hσ : |σ| ≤ 1) :
    |σ * a - 256 * (1 / (512 * Real.sqrt S)) * a ^ 2 * x| ≤ 2 := by
  have hs : 1 ≤ Real.sqrt S := by simpa using Real.sqrt_le_sqrt hS
  have hpos : 0 < 512 * Real.sqrt S := by linarith
  have hconst : 0 ≤ 256 * (1 / (512 * Real.sqrt S)) := by positivity
  have hcoef : 256 * (1 / (512 * Real.sqrt S)) ≤ 1 := by
    rw [mul_one_div, div_le_iff₀ hpos]
    linarith
  have ha2 : a ^ 2 ≤ 1 := by
    rw [← sq_abs a]
    simpa only [one_pow] using
      (pow_le_pow_iff_left₀ (abs_nonneg a) (by norm_num) (by decide : 2 ≠ 0)).mpr ha
  have hsa : |σ * a| ≤ 1 := by
    rw [abs_mul]
    exact mul_le_one₀ hσ (abs_nonneg _) ha
  have hax : |256 * (1 / (512 * Real.sqrt S)) * a ^ 2 * x| ≤ 1 := by
    rw [abs_mul, abs_mul, abs_of_nonneg hconst, abs_of_nonneg (sq_nonneg a)]
    exact mul_le_one₀ (mul_le_one₀ hcoef (sq_nonneg _) ha2) (abs_nonneg _) hx
  refine (abs_sub _ _).trans ?_
  linarith

open scoped BigOperators

theorem abs_dot_le_add_residue {ι : Type*} [Fintype ι]
    (a x y : ι → ℝ) (free : Finset ι)
    (hx : ∀ j, |x j| ≤ 1) (hy : ∀ j, |y j| ≤ 1)
    (hfix : ∀ j, j ∉ free → y j = x j) :
    |∑ j, a j * y j| ≤ |∑ j, a j * x j| + 2 * ∑ j ∈ free, |a j| := by
  classical
  have hdiff :
      (∑ j, a j * y j) - (∑ j, a j * x j) = ∑ j ∈ free, a j * (y j - x j) := by
    rw [← Finset.sum_sub_distrib]
    simp only [← mul_sub]
    symm
    exact Finset.sum_subset (Finset.subset_univ _) (fun j _ hj => by simp [hfix j hj])
  have habs : |(∑ j, a j * y j) - (∑ j, a j * x j)| ≤ 2 * ∑ j ∈ free, |a j| := by
    rw [hdiff, Finset.mul_sum]
    exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum (fun j _ => by
      have hdist : |y j - x j| ≤ 2 := (abs_sub _ _).trans (by linarith [hx j, hy j])
      rw [abs_mul, mul_comm (2 : ℝ)]
      exact mul_le_mul_of_nonneg_left hdist (abs_nonneg _)))
  have htri : |∑ j, a j * y j| ≤
      |(∑ j, a j * y j) - (∑ j, a j * x j)| + |∑ j, a j * x j| := by
    simpa using abs_add_le ((∑ j, a j * y j) - (∑ j, a j * x j)) (∑ j, a j * x j)
  linarith

open Classical in
theorem sum_abs_eq_card_support_of_entries {ι : Type*}
    (a : ι → ℝ) (free : Finset ι) (ha : ∀ j, a j = 0 ∨ a j = 1 ∨ a j = -1) :
    (∑ j ∈ free, |a j|) = ((free.filter (fun j => a j ≠ 0)).card : ℝ) := by
  classical
  let s := free.filter (fun j => a j ≠ 0)
  change (∑ j ∈ free, |a j|) = (s.card : ℝ)
  have hsub : s ⊆ free := Finset.filter_subset _ _
  have hzero : ∀ j ∈ free, j ∉ s → |a j| = 0 := by
    intro j hj hjs
    have h : a j = 0 := by
      by_contra hz
      exact hjs (Finset.mem_filter.mpr ⟨hj, hz⟩)
    simp [h]
  rw [← Finset.sum_subset hsub hzero]
  have hone (j : ι) (hj : j ∈ s) : |a j| = 1 := by
    rcases ha j with hz | hp | hn
    · exact ((Finset.mem_filter.mp hj).2 hz).elim
    · simp [hp]
    · simp [hn]
  calc
    (∑ j ∈ s, |a j|) = ∑ _j ∈ s, (1 : ℝ) :=
      Finset.sum_congr rfl (fun j hj => hone j hj)
    _ = (s.card : ℝ) := by simp

open Classical in
theorem abs_dot_le_add_support {ι : Type*} [Fintype ι]
    (a x y : ι → ℝ) (free : Finset ι)
    (ha : ∀ j, a j = 0 ∨ a j = 1 ∨ a j = -1)
    (hx : ∀ j, |x j| ≤ 1) (hy : ∀ j, |y j| ≤ 1)
    (hfix : ∀ j, j ∉ free → y j = x j) :
    |∑ j, a j * y j| ≤ |∑ j, a j * x j| + 2 * ((free.filter (fun j => a j ≠ 0)).card : ℝ) := by
  rw [← sum_abs_eq_card_support_of_entries a free ha]
  exact abs_dot_le_add_residue a x y free hx hy hfix

theorem exists_sign_completion {ι : Type*} (x : ι → ℝ) (free : Finset ι)
    (hfixed : ∀ j, j ∉ free → |x j| = 1) :
    ∃ y : ι → ℝ, (∀ j, y j = 1 ∨ y j = -1) ∧ (∀ j, j ∉ free → y j = x j) := by
  classical
  let y : ι → ℝ := fun j => if j ∈ free then 1 else x j
  refine ⟨y, ?_, ?_⟩
  · intro j
    by_cases hj : j ∈ free
    · simp [y, hj]
    · have h := hfixed j hj
      simp only [y, if_neg hj]
      by_cases hp : 0 ≤ x j
      · exact Or.inl (by simpa [abs_of_nonneg hp] using h)
      · exact Or.inr (by linarith [abs_of_neg (lt_of_not_ge hp)])
  · intro j hj
    simp [y, hj]

open Classical in
theorem row_energy_bounds {ι : Type*} [Fintype ι] (a x : ι → ℝ) (free : Finset ι)
    (ha : ∀ j, a j = 0 ∨ a j = 1 ∨ a j = -1)
    (hx : ∀ j, |x j| ≤ 1)
    (hfixed : ∀ j, j ∉ free → |x j| = 1) :
    0 ≤ (∑ j, (a j) ^ 2 * (1 - (x j) ^ 2)) ∧
      (∑ j, (a j) ^ 2 * (1 - (x j) ^ 2)) ≤
        ((free.filter (fun j => a j ≠ 0)).card : ℝ) := by
  classical
  have hx₂ (j : ι) : (x j) ^ 2 ≤ 1 := by
    rw [← sq_abs (x j)]
    -- Square the absolute value bound.
    nlinarith [hx j, abs_nonneg (x j),
      mul_nonneg (sub_nonneg.mpr (hx j)) (show 0 ≤ 1 + |x j| by positivity)]
  have hn : ∀ j, 0 ≤ (a j) ^ 2 * (1 - (x j) ^ 2) := fun j =>
    mul_nonneg (sq_nonneg _) (sub_nonneg.mpr (hx₂ j))
  refine ⟨Finset.sum_nonneg (fun j _ => hn j), ?_⟩
  have hfixed_zero (j : ι) (hj : j ∉ free) : (a j) ^ 2 * (1 - (x j) ^ 2) = 0 := by
    rw [← sq_abs (x j), hfixed j hj]
    ring
  have hsum := Finset.sum_subset (Finset.subset_univ free)
    (fun j _ hj => hfixed_zero j hj)
  rw [← hsum, ← sum_abs_eq_card_support_of_entries a free ha]
  apply Finset.sum_le_sum
  intro j _
  have hsq : (a j) ^ 2 = |a j| := by
    rcases ha j with hz | hp | hn
    · simp [hz]
    · simp [hp]
    · simp [hn]
  rw [hsq]
  exact mul_le_of_le_one_right (abs_nonneg _) (by linarith [sq_nonneg (x j)])

open scoped BigOperators Topology
open Filter

theorem isCompact_closed_in_cube {ι : Type*}
    {K : Set (ι → ℝ)} (hK : IsClosed K)
    (hbox : ∀ y ∈ K, ∀ j, -1 ≤ y j ∧ y j ≤ 1) :
    IsCompact K := by
  let box : Set (ι → ℝ) := { y | ∀ j, y j ∈ Set.Icc (-1 : ℝ) 1 }
  have hC : IsCompact box := isCompact_pi_infinite (fun _ => isCompact_Icc)
  exact hC.of_isClosed_subset hK hbox

theorem exists_abs_lt_of_eventually_zero {P : ℝ → Prop}
    (hP : ∀ᶠ t in 𝓝 (0 : ℝ), P t) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ t : ℝ, |t| < ε → P t := by
  obtain ⟨ε, hε, hs⟩ := Metric.mem_nhds_iff.mp hP
  exact ⟨ε, hε, fun t ht => hs (by simpa [Metric.mem_ball, Real.dist_eq] using ht)⟩

theorem exists_phase_stop {ι : Type*} [Fintype ι]
    {K : Set (ι → ℝ)} (hK : IsCompact K) (hne : K.Nonempty)
    (Good : (ι → ℝ) → Prop)
    (hmove : ∀ y ∈ K, Good y →
      ∃ d : ι → ℝ, d ≠ 0 ∧
        ∃ ε : ℝ, 0 < ε ∧ ∀ t : ℝ, |t| < ε → y + t • d ∈ K) :
    ∃ y ∈ K, ¬ Good y := by
  classical
  let F : (ι → ℝ) → ℝ := fun y => ∑ j, (y j) ^ 2
  have hF : Continuous F := by
    unfold F
    fun_prop
  obtain ⟨y, hy, hmax⟩ := hK.exists_isMaxOn hne hF.continuousOn
  refine ⟨y, hy, ?_⟩
  intro hGood
  obtain ⟨d, hd, ε, hε, hstep⟩ := hmove y hy hGood
  let t : ℝ := ε / 2
  have ht : 0 < t := by dsimp [t]; positivity
  have htε : |t| < ε := by
    rw [abs_of_pos ht]
    dsimp [t]
    linarith
  have hplus : F (y + t • d) ≤ F y := hmax (hstep t htε)
  have hminus : F (y + (-t) • d) ≤ F y := hmax (hstep (-t) (by simpa using htε))
  have hdcoord : ∃ j, d j ≠ 0 := by
    by_contra! hn
    exact hd (funext hn)
  obtain ⟨j, hj⟩ := hdcoord
  have hdsq : 0 < ∑ j, d j ^ 2 := by
    exact Finset.sum_pos' (fun _ _ => sq_nonneg _) ⟨j, Finset.mem_univ _, sq_pos_of_ne_zero hj⟩
  have hsum : F (y + t • d) + F (y + (-t) • d) =
      2 * F y + (2 * t ^ 2) * ∑ j, d j ^ 2 := by
    simp only [F, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.mul_sum,
      ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun _ _ => by ring)
  have hpos : 0 < (2 * t ^ 2) * ∑ j, d j ^ 2 :=
    mul_pos (mul_pos (by norm_num) (sq_pos_of_pos ht)) hdsq
  linarith

theorem exists_phase_stop_of_eventually {ι : Type*} [Fintype ι]
    {K : Set (ι → ℝ)} (hK : IsCompact K) (hne : K.Nonempty)
    (Good : (ι → ℝ) → Prop)
    (hmove : ∀ y ∈ K, Good y →
      ∃ d : ι → ℝ, d ≠ 0 ∧ ∀ᶠ t : ℝ in 𝓝 0, y + t • d ∈ K) :
    ∃ y ∈ K, ¬ Good y := by
  refine exists_phase_stop hK hne Good ?_
  intro y hy hyGood
  obtain ⟨d, hd, hnear⟩ := hmove y hy hyGood
  exact ⟨d, hd, exists_abs_lt_of_eventually_zero hnear⟩

theorem eventually_strict_limits {ρ : Type*}
    (armed : Finset ρ) (p : ρ → ℝ → ℝ) (cap : ρ → ℝ)
    (hp : ∀ i ∈ armed, ContinuousAt (p i) 0)
    (hcap : ∀ i ∈ armed, p i 0 < cap i) :
    ∀ᶠ t : ℝ in 𝓝 0, ∀ i ∈ armed, p i t < cap i :=
  armed.eventually_all.2 (fun i hi => (hp i hi).eventually_lt continuousAt_const (hcap i hi))

theorem exists_phase_endpoint_or_tight {ι ρ : Type*} [Fintype ι]
    {K : Set (ι → ℝ)} (hK : IsCompact K) (hne : K.Nonempty)
    (live : Finset ι) (armed : Finset ρ) (p : ρ → (ι → ℝ) → ℝ) (cap : ρ → ℝ)
    (hbox : ∀ y ∈ K, ∀ j ∈ live, |y j| ≤ 1)
    (hcap : ∀ y ∈ K, ∀ i ∈ armed, p i y ≤ cap i)
    (hmove : ∀ y ∈ K, (∀ j ∈ live, |y j| < 1) → (∀ i ∈ armed, p i y < cap i) →
      ∃ d : ι → ℝ, d ≠ 0 ∧ ∀ᶠ t : ℝ in 𝓝 0, y + t • d ∈ K) :
    ∃ y ∈ K, (∃ j ∈ live, |y j| = 1) ∨ ∃ i ∈ armed, p i y = cap i := by
  let Good : (ι → ℝ) → Prop := fun y =>
    (∀ j ∈ live, |y j| < 1) ∧ (∀ i ∈ armed, p i y < cap i)
  obtain ⟨y, hy, hstop⟩ := exists_phase_stop_of_eventually hK hne Good
    (fun y hy hg => hmove y hy hg.1 hg.2)
  refine ⟨y, hy, ?_⟩
  by_contra! hn
  refine hstop ⟨?_, ?_⟩
  · exact fun j hj => lt_of_le_of_ne (hbox y hy j hj) (hn.1 j hj)
  · exact fun i hi => lt_of_le_of_ne (hcap y hy i hi) (hn.2 i hi)

theorem exists_terminal_phase {State : Type*}
    (live locked : State → ℕ) (lockedBound threshold : ℕ)
    (hbound : ∀ s, locked s ≤ lockedBound)
    (step : ∀ s, threshold ≤ live s → ∃ t,
      live t < live s ∨ live t = live s ∧ locked s < locked t)
    (initial : State) :
    ∃ final, live final < threshold := by
  let rank : State → ℕ := fun s => live s * (lockedBound + 1) + (lockedBound - locked s)
  have hrank (s t : State)
      (h : live t < live s ∨ live t = live s ∧ locked s < locked t) :
      rank t < rank s := by
    rcases h with h | ⟨h₁, h₂⟩
    · have hm := Nat.mul_le_mul_right (lockedBound + 1)
        (show live t + 1 ≤ live s by omega)
      rw [Nat.add_mul, Nat.one_mul] at hm
      dsimp [rank]
      omega
    · have hb := hbound t
      dsimp [rank]
      rw [h₁]
      omega
  induction h : rank initial using Nat.strong_induction_on generalizing initial with
  | h n ih =>
    by_cases ht : live initial < threshold
    · exact ⟨initial, ht⟩
    · obtain ⟨t, hstep⟩ := step initial (Nat.le_of_not_gt ht)
      exact ih (rank t) (h ▸ hrank initial t hstep) t rfl

open scoped BigOperators Topology
open Filter

def sdFeasible {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k L : ℝ)
    (mode : Fin m → SDMode) (x y : Fin n → ℝ) : Prop :=
  sdBox y ∧ sdFix x y ∧
  (∀ i, (mode i).held = true → sdRow A i y = sdRow A i x) ∧
  sdGlobal A k L mode y ≤ sdGlobal A k L mode x ∧
  (∀ i, (mode i).armed = true → sdPot A k i (mode i) y ≤ sdCap k (mode i).scale)

theorem sdContinuousRow {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (i : Fin m) : Continuous (sdRow A i) := by
  unfold sdRow
  fun_prop

theorem sdContinuousEnergy {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (i : Fin m) : Continuous (sdEnergy A i) := by
  unfold sdEnergy
  fun_prop

theorem sdContinuousPot {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (k : ℝ) (i : Fin m) (mode : SDMode) : Continuous (sdPot A k i mode) := by
  cases mode with
  | big => exact continuous_const
  | done => exact continuous_const
  | stage S a locked =>
    have hE := sdContinuousEnergy A i
    have hR := sdContinuousRow A i
    change Continuous (fun x : Fin n → ℝ =>
      Real.exp (128 * (sdLambda S) ^ 2 * sdEnergy A i x) *
      ((S / (16 * k)) * Real.exp (sdLambda S * (sdRow A i x - a)) +
        (S / (16 * k)) * Real.exp (-(sdLambda S * (sdRow A i x - a)))))
    fun_prop

theorem sdContinuousGlobal {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (k L : ℝ) (mode : Fin m → SDMode) : Continuous (sdGlobal A k L mode) := by
  have hp : ∀ i, Continuous (sdPot A k i (mode i)) := fun i => sdContinuousPot A k i _
  unfold sdGlobal sdLoad
  fun_prop

private theorem sdIsClosedForall {ι α : Type*} [TopologicalSpace α] (p : ι → α → Prop)
    (h : ∀ i, IsClosed {y | p i y}) : IsClosed {y | ∀ i, p i y} := by
  rw [show {y | ∀ i, p i y} = ⋂ i, {y | p i y} by ext y; simp]
  exact isClosed_iInter h

theorem sdIsClosedFeasible {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k L : ℝ)
    (mode : Fin m → SDMode) (x : Fin n → ℝ) :
    IsClosed {y | sdFeasible A k L mode x y} := by
  classical
  change IsClosed
    ({y | sdBox y} ∩ ({y | sdFix x y} ∩
      ({y | ∀ i, (mode i).held = true → sdRow A i y = sdRow A i x} ∩
        ({y | sdGlobal A k L mode y ≤ sdGlobal A k L mode x} ∩
          {y | ∀ i, (mode i).armed = true → sdPot A k i (mode i) y ≤ sdCap k (mode i).scale}))))
  refine IsClosed.inter ?_ (IsClosed.inter ?_ (IsClosed.inter ?_ (IsClosed.inter ?_ ?_)))
  · exact sdIsClosedForall _ fun j => isClosed_le (continuous_apply j).abs continuous_const
  · apply sdIsClosedForall
    intro j
    by_cases hj : j ∈ sdLive x
    · have he : {y : Fin n → ℝ | j ∉ sdLive x → y j = x j} = Set.univ := by
        ext y
        simp [hj]
      rw [he]
      exact isClosed_univ
    · simpa only [hj, not_false_eq_true, true_implies] using
        (isClosed_eq (continuous_apply j) continuous_const :
          IsClosed {y : Fin n → ℝ | y j = x j})
  · apply sdIsClosedForall
    intro i
    by_cases hi : (mode i).held = true
    · simpa only [hi, true_implies] using
        (isClosed_eq (sdContinuousRow A i) continuous_const :
          IsClosed {y | sdRow A i y = sdRow A i x})
    · have he : {y | (mode i).held = true → sdRow A i y = sdRow A i x} = Set.univ := by
        ext y
        simp [hi]
      rw [he]
      exact isClosed_univ
  · exact isClosed_le (sdContinuousGlobal A k L mode) continuous_const
  · apply sdIsClosedForall
    intro i
    by_cases hi : (mode i).armed = true
    · simpa only [hi, true_implies] using
        (isClosed_le (sdContinuousPot A k i (mode i)) continuous_const :
          IsClosed {y | sdPot A k i (mode i) y ≤ sdCap k (mode i).scale})
    · have he : {y | (mode i).armed = true →
          sdPot A k i (mode i) y ≤ sdCap k (mode i).scale} = Set.univ := by
        ext y
        simp [hi]
      rw [he]
      exact isClosed_univ

theorem sdIsCompactFeasible {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k L : ℝ)
    (mode : Fin m → SDMode) (x : Fin n → ℝ) :
    IsCompact {y | sdFeasible A k L mode x y} := by
  refine isCompact_closed_in_cube (sdIsClosedFeasible A k L mode x) ?_
  exact fun y hy j => abs_le.mp (hy.1 j)

theorem sdFeasible_refl {m n : ℕ} {A : Matrix (Fin m) (Fin n) ℝ} {k L : ℝ}
    {mode : Fin m → SDMode} {x : Fin n → ℝ} (hbox : sdBox x)
    (hvalid : ∀ i, sdRowValid A k L i x (mode i)) : sdFeasible A k L mode x x := by
  refine ⟨hbox, fun _ _ => rfl, fun _ _ => rfl, le_rfl, ?_⟩
  intro i hi
  have hv := hvalid i
  generalize mode i = z at hi hv ⊢
  cases z with
  | big => simp [SDMode.armed] at hi
  | done => simp [SDMode.armed] at hi
  | stage S a lock =>
    cases lock with
    | true => simp [SDMode.armed] at hi
    | false => exact hv.2.2.2.2.2.2

private theorem sdRow_along {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (i : Fin m) (y d : Fin n → ℝ) (t : ℝ) :
    sdRow A i (y + t • d) = sdRow A i y + t * sdRow A i d := by
  simp only [sdRow, Pi.add_apply, Pi.smul_apply, smul_eq_mul, mul_add,
    Finset.sum_add_distrib, Finset.mul_sum]
  congr 1
  exact Finset.sum_congr rfl fun _ _ => by ring

theorem sdPhaseEndpoint {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k L : ℝ)
    (mode : Fin m → SDMode) (x : Fin n → ℝ)
    (hx : sdFeasible A k L mode x x)
    (hdesc : ∀ y, sdFeasible A k L mode x y →
      (∀ j ∈ sdLive x, |y j| < 1) →
      (∀ i, (mode i).armed = true → sdPot A k i (mode i) y < sdCap k (mode i).scale) →
      ∃ d : Fin n → ℝ, d ≠ 0 ∧
        (∀ j, j ∉ sdLive x → d j = 0) ∧
        (∀ i, (mode i).held = true → sdRow A i d = 0) ∧
        ∀ᶠ t : ℝ in 𝓝 0, sdGlobal A k L mode (y + t • d) ≤ sdGlobal A k L mode y) :
    ∃ y, sdFeasible A k L mode x y ∧
      ((∃ j ∈ sdLive x, |y j| = 1) ∨
        ∃ i, (mode i).armed = true ∧ sdPot A k i (mode i) y = sdCap k (mode i).scale) := by
  classical
  let armed := Finset.univ.filter fun i => (mode i).armed = true
  have harm (i : Fin m) : i ∈ armed ↔ (mode i).armed = true := by simp [armed]
  have hne : Set.Nonempty {y | sdFeasible A k L mode x y} := ⟨x, hx⟩
  have hMove : ∀ y ∈ {y | sdFeasible A k L mode x y},
      (∀ j ∈ sdLive x, |y j| < 1) →
      (∀ i ∈ armed, sdPot A k i (mode i) y < sdCap k (mode i).scale) →
      ∃ d : Fin n → ℝ, d ≠ 0 ∧
        ∀ᶠ t : ℝ in 𝓝 0, y + t • d ∈ {z | sdFeasible A k L mode x z} := by
    intro y hy hstrict hc
    obtain ⟨d, hd, hdfix, hdheld, hdglob⟩ := hdesc y hy hstrict
      (fun i hi => hc i ((harm i).mpr hi))
    refine ⟨d, hd, ?_⟩
    have hcont : Continuous (fun t : ℝ => y + t • d) :=
      continuous_const.add (continuous_id.smul continuous_const)
    have hboxNear : ∀ᶠ t : ℝ in 𝓝 0, ∀ j ∈ sdLive x, |(y + t • d) j| < 1 :=
      eventually_strict_limits (sdLive x) (fun j t => |(y + t • d) j|)
        (fun _ => 1)
        (fun j _ => ((continuous_apply j).comp hcont).abs.continuousAt)
        (fun j hj => by simpa using hstrict j hj)
    have harNear : ∀ᶠ t : ℝ in 𝓝 0, ∀ i ∈ armed,
        sdPot A k i (mode i) (y + t • d) < sdCap k (mode i).scale :=
      eventually_strict_limits armed
        (fun i t => sdPot A k i (mode i) (y + t • d))
        (fun i => sdCap k (mode i).scale)
        (fun i _ => ((sdContinuousPot A k i (mode i)).comp hcont).continuousAt)
        (fun i hi => by simpa using hc i hi)
    change sdFeasible A k L mode x y at hy
    obtain ⟨hybox, hyfix, hyheld, hyglob, _⟩ := hy
    filter_upwards [hboxNear, harNear, hdglob] with t hBt hAt hGt
    refine ⟨?_, ?_, ?_, hGt.trans hyglob, fun i hi => (hAt i ((harm i).mpr hi)).le⟩
    · intro j
      by_cases hj : j ∈ sdLive x
      · exact (hBt j hj).le
      · simpa [Pi.add_apply, Pi.smul_apply, hdfix j hj] using hybox j
    · intro j hj
      simp [Pi.add_apply, Pi.smul_apply, hdfix j hj, hyfix j hj]
    · intro i hi
      rw [sdRow_along, hdheld i hi, mul_zero, add_zero, hyheld i hi]
  obtain ⟨y, hy, hey⟩ := exists_phase_endpoint_or_tight
    (sdIsCompactFeasible A k L mode x) hne (sdLive x) armed
    (fun i => sdPot A k i (mode i)) (fun i => sdCap k (mode i).scale)
    (fun y hy j _ => hy.1 j) (fun y hy i hi => hy.2.2.2.2 i ((harm i).mp hi)) hMove
  exact ⟨y, hy, hey.imp id (fun ⟨i, hi, he⟩ => ⟨i, (harm i).mp hi, he⟩)⟩

open scoped BigOperators

noncomputable def sdExtend {n : ℕ} (V : Finset (Fin n)) (u : V → ℝ) (j : Fin n) : ℝ :=
  if hj : j ∈ V then u ⟨j, hj⟩ else 0

@[simp] theorem sdExtend_apply_mem {n : ℕ} (V : Finset (Fin n)) (u : V → ℝ)
    (j : V) : sdExtend V u j = u j := by
  simp [sdExtend, j.property]

theorem sdExtend_eq_zero_of_not_mem {n : ℕ} (V : Finset (Fin n)) (u : V → ℝ)
    {j : Fin n} (hj : j ∉ V) : sdExtend V u j = 0 := by
  simp [sdExtend, hj]

theorem sdExtend_ne_zero {n : ℕ} (V : Finset (Fin n)) {u : V → ℝ} (hu : u ≠ 0) :
    sdExtend V u ≠ 0 := by
  intro h
  apply hu
  funext j
  simpa using congrFun h (j : Fin n)

private theorem sdSum_subtype {n : ℕ} (V : Finset (Fin n)) (f : Fin n → ℝ) :
    (∑ j ∈ V, f j) = ∑ j : V, f j := by
  rw [← Finset.sum_attach]
  rfl

private theorem sdSum_extend {n : ℕ} (V : Finset (Fin n)) (u : V → ℝ)
    (f : Fin n → ℝ → ℝ) (hf : ∀ j, f j 0 = 0) :
    (∑ j, f j (sdExtend V u j)) = ∑ j : V, f j (u j) := by
  rw [← Finset.sum_subset (Finset.subset_univ V) (fun j _ hj => by
    rw [sdExtend_eq_zero_of_not_mem V u hj, hf])]
  rw [sdSum_subtype V (fun j => f j (sdExtend V u j))]
  simp only [sdExtend_apply_mem]

theorem sdSum_mul_extend {n : ℕ} (V : Finset (Fin n)) (u : V → ℝ) (g : Fin n → ℝ) :
    (∑ j, g j * sdExtend V u j) = ∑ j : V, g j * u j :=
  sdSum_extend V u (fun j t => g j * t) (by simp)

theorem sdRow_extend {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    (V : Finset (Fin n)) (u : V → ℝ) :
    sdRow A i (sdExtend V u) = ∑ j : V, A i j * u j :=
  sdSum_mul_extend V u (A i)

theorem sdSum_entry_sq_extend {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    (V : Finset (Fin n)) (u : V → ℝ)
    (ha : ∀ j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1) :
    (∑ j, (A i j)^2 * (sdExtend V u j)^2) =
      ∑ j : V, if (j : Fin n) ∈ sdSupport A i then (u j)^2 else 0 := by
  rw [sdSum_extend V u (fun j t => (A i j)^2 * t^2) (by simp)]
  apply Finset.sum_congr rfl
  intro j _
  rcases ha j with hz | hp | hn
  · simp [hz]
  · simp [hp]
  · norm_num [hn]

theorem sdSize_eq_sum_subtype {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    (x : Fin n → ℝ) :
    (sdSize A i x : ℝ) =
      ∑ j : sdLive x, if (j : Fin n) ∈ sdSupport A i then (1 : ℝ) else 0 := by
  have hfilter :
      (sdLive x).filter (fun j => j ∈ sdSupport A i) = sdLive x ∩ sdSupport A i := by
    ext j
    simp
  rw [sdSize, ← hfilter,
    ← sdSum_subtype (sdLive x) (fun j => if j ∈ sdSupport A i then (1 : ℝ) else 0)]
  simpa only [Finset.sum_const, nsmul_eq_mul, mul_one] using
    (Finset.sum_filter (s := sdLive x) (fun j => j ∈ sdSupport A i) (fun _ => (1 : ℝ)))

theorem sdLive_eq_of_strict {n : ℕ} {x y : Fin n → ℝ}
    (hfix : sdFix x y) (hstrict : ∀ j ∈ sdLive x, |y j| < 1) :
    sdLive y = sdLive x := by
  ext j
  constructor
  · intro hj
    by_contra hn
    have hh := (mem_sdLive y j).mp hj
    rw [hfix j hn] at hh
    exact hn ((mem_sdLive x j).mpr hh)
  · intro hj
    exact (mem_sdLive y j).mpr (hstrict j hj)

open scoped BigOperators

noncomputable section

variable {I J : Type*} [Fintype I] [DecidableEq J]

def liveRowSize (S : I → Finset J) (V : Finset J) (i : I) : ℝ :=
  ((V.filter (fun j => j ∈ S i)).card : ℝ)

def incidenceColumnMass (S : I → Finset J) (p : I → ℝ) (j : J) : ℝ :=
  ∑ i, if j ∈ S i then p i else 0

theorem sum_mul_liveRowSize (S : I → Finset J) (V : Finset J) (p : I → ℝ) :
    ∑ i, p i * liveRowSize S V i = ∑ j ∈ V, incidenceColumnMass S p j := by
  unfold incidenceColumnMass
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  simp only [liveRowSize, Finset.card_filter, Nat.cast_sum, Nat.cast_ite, Nat.cast_one, Nat.cast_zero,
    Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  by_cases hj : j ∈ S i <;> simp [hj]

theorem incidenceColumnMass_le_of_sparsity (S : I → Finset J) (p : I → ℝ)
    (j : J) (k : ℕ) (hp : ∀ i, p i ≤ 1)
    (hk : ((Finset.univ : Finset I).filter (fun i => j ∈ S i)).card ≤ k) :
    incidenceColumnMass S p j ≤ k := by
  classical
  unfold incidenceColumnMass
  calc
    _ ≤ ∑ i : I, if j ∈ S i then (1 : ℝ) else 0 := by
      apply Finset.sum_le_sum
      intro i _
      by_cases hj : j ∈ S i <;> simp [hj, hp]
    _ = (((Finset.univ : Finset I).filter (fun i => j ∈ S i)).card : ℝ) := by
      rw [← Finset.sum_filter]
      simp
    _ ≤ _ := by exact_mod_cast hk

theorem card_mul_le_total_weight (T : Finset I) (p : I → ℝ) (a : ℝ)
    (hT : ∀ i ∈ T, a ≤ p i) (hp : ∀ i, 0 ≤ p i) :
    (T.card : ℝ) * a ≤ ∑ i, p i := by
  calc
    _ = ∑ _i ∈ T, a := by simp
    _ ≤ ∑ i ∈ T, p i := Finset.sum_le_sum hT
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ T) (fun i _ _ => hp i)

omit [Fintype I] in
theorem sum_pair_weights (U : Finset I) (p : I → Bool → ℝ) (w : I → ℝ) :
    (∑ r : U × Bool, p r.1 r.2 * w r.1) =
      ∑ i ∈ U, (p i false + p i true) * w i := by
  rw [Fintype.sum_prod_type]
  simp_rw [Fintype.sum_bool]
  rw [Finset.sum_coe_sort U (fun i : I => p i true * w i + p i false * w i)]
  apply Finset.sum_congr rfl
  intro i _
  ring

variable [Fintype J]

end

noncomputable section

theorem sdLive_subset_of_fix {n : ℕ} {x y : Fin n → ℝ} (hfix : sdFix x y) :
    sdLive y ⊆ sdLive x := by
  intro j hj
  by_contra hn
  have hyl : |y j| < 1 := (mem_sdLive _ _).mp hj
  rw [hfix j hn] at hyl
  exact hn ((mem_sdLive _ _).mpr hyl)

theorem sdFix_trans {n : ℕ} {x y z : Fin n → ℝ}
    (hxy : sdFix x y) (hyz : sdFix y z) : sdFix x z := by
  intro j hj
  exact (hyz j (fun hy => hj (sdLive_subset_of_fix hxy hy))).trans (hxy j hj)

theorem sdFixed_abs_eq_one {n : ℕ} {x : Fin n → ℝ} (hx : sdBox x)
    {j : Fin n} (hj : j ∉ sdLive x) : |x j| = 1 :=
  le_antisymm (hx j) (le_of_not_gt (fun ht => hj ((mem_sdLive _ _).mpr ht)))

theorem sdLive_card_lt_of_endpoint {n : ℕ} {x y : Fin n → ℝ} (hxy : sdFix x y)
    {j : Fin n} (hj : j ∈ sdLive x) (heq : |y j| = 1) :
    (sdLive y).card < (sdLive x).card := by
  apply Finset.card_lt_card
  exact Finset.ssubset_iff_subset_ne.mpr ⟨sdLive_subset_of_fix hxy, by
    intro hs
    have hy : j ∈ sdLive y := hs ▸ hj
    have hy' := (mem_sdLive _ _).mp hy
    linarith⟩

theorem sdLive_eq_of_card_eq {n : ℕ} {x y : Fin n → ℝ} (hxy : sdFix x y)
    (hcard : (sdLive y).card = (sdLive x).card) : sdLive y = sdLive x :=
  Finset.eq_of_subset_of_card_le (sdLive_subset_of_fix hxy) hcard.ge

theorem sdSize_le_of_fix {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    {x y : Fin n → ℝ} (hfix : sdFix x y) : sdSize A i y ≤ sdSize A i x := by
  apply Finset.card_le_card
  intro j hj
  have h := Finset.mem_inter.mp hj
  exact Finset.mem_inter.mpr ⟨sdLive_subset_of_fix hfix h.1, h.2⟩

theorem sdSize_eq_of_live_eq {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    {x y : Fin n → ℝ} (h : sdLive x = sdLive y) :
    sdSize A i x = sdSize A i y := by simp [sdSize, h]

theorem sdSize_filter_of_ne {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    (x : Fin n → ℝ) :
    sdSize A i x = ((sdLive x).filter (fun j => A i j ≠ 0)).card := by
  classical
  unfold sdSize
  congr 1
  ext j
  simp

theorem sdEnergy_bounds {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    (x : Fin n → ℝ) (ha : ∀ j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1)
    (hx : sdBox x) : 0 ≤ sdEnergy A i x ∧ sdEnergy A i x ≤ (sdSize A i x : ℝ) := by
  classical
  rw [sdSize_filter_of_ne]
  exact row_energy_bounds (A i) x (sdLive x) ha hx (fun _ hj => sdFixed_abs_eq_one hx hj)

theorem sdRow_le_add_of_fix {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    {x y : Fin n → ℝ} (ha : ∀ j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1)
    (hx : sdBox x) (hy : sdBox y) (hfix : sdFix x y) :
    |sdRow A i y| ≤ |sdRow A i x| + 2 * (sdSize A i x : ℝ) := by
  classical
  rw [sdSize_filter_of_ne]
  exact abs_dot_le_add_support (A i) x y (sdLive x) ha hx hy hfix

theorem sdSign_completion {n : ℕ} (x : Fin n → ℝ) (hx : sdBox x) :
    ∃ y : Fin n → ℝ, (∀ j, y j = 1 ∨ y j = -1) ∧ sdFix x y :=
  exists_sign_completion x (sdLive x) (fun _ hj => sdFixed_abs_eq_one hx hj)

theorem sdBoot_bounds {S E : ℝ} (hS : 0 < S) (hE : 0 ≤ E) (hES : E ≤ S) :
    1 ≤ sdBoot S E ∧ sdBoot S E ≤ 2 :=
  stage_energy_exp_bounds hS hE hES

theorem sdBare_nonneg (k S a z : ℝ) (hk : 0 < k) (hS : 0 < S) :
    0 ≤ sdBare k S a z := by
  unfold sdBare
  positivity

theorem sdBare_at_anchor (k S a : ℝ) : sdBare k S a a = S / (8 * k) := by
  simp [sdBare]
  ring

theorem sdBare_ge_weight {k S a z : ℝ} (hk : 0 < k) (hS : 0 < S) :
    S / (8 * k) ≤ sdBare k S a z := by
  let u := sdLambda S * (z - a)
  have hsum : 2 ≤ Real.exp u + Real.exp (-u) := by
    linarith [Real.add_one_le_exp u, Real.add_one_le_exp (-u)]
  change S / (8 * k) ≤ S / (16 * k) * Real.exp u + S / (16 * k) * Real.exp (-u)
  rw [← mul_add]
  calc
    S / (8 * k) = (S / (16 * k)) * 2 := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hsum (by positivity)

theorem sdAbs_step_of_bare {k S a z : ℝ} (hk : 0 < k) (hS : 0 < S) (hSmax : S ≤ 8 * k)
    (hbare : sdBare k S a z ≤ sdCap k S) :
    |z - a| ≤ 70000 * sdRad k S := by
  unfold sdBare sdLambda sdCap at hbare
  simp only [one_div, inv_mul_eq_div] at hbare
  let pp := (S / (16 * k)) * Real.exp ((z - a) / (512 * Real.sqrt S))
  let pm := (S / (16 * k)) * Real.exp (-(z - a) / (512 * Real.sqrt S))
  have hsum : pp + pm ≤ 512 * k / S := by
    simpa only [pp, pm, neg_div] using hbare
  have hp : 0 ≤ pp := by unfold pp; positivity
  have hm : 0 ≤ pm := by unfold pm; positivity
  exact stage_displacement_of_barrier hk hS hSmax
    ((le_add_of_nonneg_right hm).trans hsum) ((le_add_of_nonneg_left hp).trans hsum)

theorem sdFreshPot_le {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    {k : ℝ} {y : Fin n → ℝ}
    (hk : 0 < k) (ha : ∀ j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1)
    (hy : sdBox y) (hs : 0 < (sdSize A i y : ℝ)) :
    sdPot A k i (.stage (sdSize A i y : ℝ) (sdRow A i y) false) y ≤
      2 * ((sdSize A i y : ℝ) / (8 * k)) := by
  have he := sdEnergy_bounds A i y ha hy
  simp only [sdPot, sdBare_at_anchor]
  exact mul_le_mul_of_nonneg_right (sdBoot_bounds hs he.1 he.2).2 (by positivity)

theorem sdStagePart_bounds {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    {k S a : ℝ} {y : Fin n → ℝ} {lock : Bool}
    (hk : 0 < k) (hS : 0 < S)
    (ha : ∀ j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1)
    (hy : sdBox y) (hs : (sdSize A i y : ℝ) ≤ S) :
    sdBare k S a (sdRow A i y) ≤ sdPot A k i (.stage S a lock) y ∧
      sdPot A k i (.stage S a lock) y ≤ 2 * sdBare k S a (sdRow A i y) := by
  have he := sdEnergy_bounds A i y ha hy
  obtain ⟨hl, hh⟩ := sdBoot_bounds hS he.1 (he.2.trans hs)
  have hb := sdBare_nonneg k S a (sdRow A i y) hk hS
  constructor
  · simpa [sdPot] using mul_le_mul_of_nonneg_right hl hb
  · exact mul_le_mul_of_nonneg_right hh hb

theorem sdStagePot_nonneg {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    {k S a : ℝ} {y : Fin n → ℝ} {lock : Bool} (hk : 0 < k) (hS : 0 < S) :
    0 ≤ sdPot A k i (.stage S a lock) y :=
  mul_nonneg (Real.exp_nonneg _) (sdBare_nonneg k S a (sdRow A i y) hk hS)

theorem sdFresh_valid {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    {k L : ℝ} {x : Fin n → ℝ}
    (hk : 0 < k) (hL : 0 ≤ L) (ha : ∀ j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1)
    (hx : sdBox x) (hlarge : 256 * L < (sdSize A i x : ℝ))
    (hsmall : (sdSize A i x : ℝ) ≤ 8 * k)
    (hanchor : sdAnchor k (sdSize A i x : ℝ) (sdRow A i x)) :
    sdRowValid A k L i x (.stage (sdSize A i x : ℝ) (sdRow A i x) false) := by
  have hs : 0 < (sdSize A i x : ℝ) := by linarith
  have hsone : 1 ≤ (sdSize A i x : ℝ) := by
    exact_mod_cast (show 1 ≤ sdSize A i x by exact Nat.pos_of_ne_zero (by
      intro heq; simp [heq] at hs))
  have hp := sdFreshPot_le A i hk ha hx hs
  have hp2 : sdPot A k i (.stage (sdSize A i x : ℝ) (sdRow A i x) false) x ≤ 2 := by
    have hdiv : (sdSize A i x : ℝ) / (8 * k) ≤ 1 :=
      (div_le_iff₀ (show 0 < 8 * k by positivity)).mpr (by simpa using hsmall)
    linarith
  have hcap : 2 ≤ sdCap k (sdSize A i x : ℝ) := by
    unfold sdCap
    apply (le_div_iff₀ hs).mpr
    linarith
  exact ⟨hsone, hsmall, hlarge, by linarith, le_rfl, hanchor, hp2.trans hcap⟩

theorem sdRetired_valid {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    {k L : ℝ} {x : Fin n → ℝ}
    (ha : ∀ j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1)
    (hx : sdBox x) (hsmall : (sdSize A i x : ℝ) ≤ 256 * L)
    (hrow : |sdRow A i x| ≤ sdBound k) :
    sdRowValid A k L i x .done := by
  intro y hy hfix
  have ht := sdRow_le_add_of_fix A i ha hx hy hfix
  unfold sdTerminalBound
  linarith

theorem sdRelease_valid_and_pot {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    {k L : ℝ} {x : Fin n → ℝ}
    (hk : 0 < k) (hL : 0 ≤ L)
    (ha : ∀ j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1)
    (hx : sdBox x) (hrow : sdRow A i x = 0) :
    let mode := sdRelease k L (sdSize A i x : ℝ) (sdRow A i x)
    sdRowValid A k L i x mode ∧ sdPot A k i mode x ≤ 2 := by
  dsimp [sdRelease]
  split_ifs with hbig hret
  · exact ⟨⟨hbig, hrow⟩, le_rfl⟩
  · refine ⟨sdRetired_valid A i ha hx hret ?_, by norm_num [sdPot]⟩
    rw [hrow, abs_zero]
    unfold sdBound
    positivity
  · have hs : 0 < (sdSize A i x : ℝ) := by linarith
    have hsmall := le_of_not_gt hbig
    have ha0 : sdAnchor k (sdSize A i x : ℝ) (sdRow A i x) := by
      rw [hrow]
      exact stage_anchor_at_release hk.le hsmall
    have hp := sdFreshPot_le A i hk ha hx hs
    have hdiv : (sdSize A i x : ℝ) / (8 * k) ≤ 1 :=
      (div_le_iff₀ (by positivity : 0 < 8 * k)).mpr (by simpa using hsmall)
    exact ⟨sdFresh_valid A i hk hL ha hx (lt_of_not_ge hret) hsmall ha0, by linarith⟩

theorem sdStage_abs_le {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    {k S a : ℝ} {y : Fin n → ℝ} (hk : 0 < k) (hS : 0 < S) (hSmax : S ≤ 8 * k)
    (hanchor : sdAnchor k S a) (hbare : sdBare k S a (sdRow A i y) ≤ sdCap k S) :
    |sdRow A i y| ≤ sdBound k :=
  stage_abs_of_anchor hanchor (sdAbs_step_of_bare hk hS hSmax hbare)

theorem sdCoefficientBound {S a x σ : ℝ}
    (hS : 1 ≤ S) (ha : |a| ≤ 1) (hx : |x| ≤ 1) (hσ : |σ| ≤ 1) :
    |σ * a - 256 * sdLambda S * a ^ 2 * x| ≤ 2 :=
  stage_coefficient_abs_le hS ha hx hσ

theorem sdNext_valid_and_pot {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (i : Fin m)
    {k L : ℝ} {x y : Fin n → ℝ} (mode : SDMode)
    (hk : 0 < k) (hL : 0 ≤ L)
    (ha : ∀ j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1)
    (hy : sdBox y) (hfix : sdFix x y)
    (hvalid : sdRowValid A k L i x mode)
    (hhold : mode.held = true → sdRow A i y = sdRow A i x)
    (harm : mode.armed = true → sdPot A k i mode y ≤ sdCap k mode.scale) :
    sdRowValid A k L i y (sdNext A k L i mode y) ∧
      sdPot A k i (sdNext A k L i mode y) y ≤ sdPot A k i mode y := by
  cases mode with
  | big =>
    have hzero : sdRow A i y = 0 := (hhold rfl).trans hvalid.2
    exact sdRelease_valid_and_pot A i hk hL ha hy hzero
  | done =>
    refine ⟨?_, le_rfl⟩
    intro z hz hyz
    exact hvalid z hz (sdFix_trans hfix hyz)
  | stage S a lock =>
    obtain ⟨hS, hSk, hxlarge, hxhalf, hxsmall, hanchor, hlock⟩ := hvalid
    have hSpos : 0 < S := by linarith
    have hysize : (sdSize A i y : ℝ) ≤ S := (by
      exact_mod_cast sdSize_le_of_fix A i hfix :
      (sdSize A i y : ℝ) ≤ (sdSize A i x : ℝ)).trans hxsmall
    have hparts := sdStagePart_bounds A i (a := a) (lock := lock) hk hSpos ha hy hysize
    have hbare : sdBare k S a (sdRow A i y) ≤ sdCap k S := by
      cases lock with
      | false => exact hparts.1.trans (harm rfl)
      | true =>
        rw [hhold rfl]
        exact (by simpa using hlock :
          sdCap k S / 2 ≤ sdBare k S a (sdRow A i x) ∧
            sdBare k S a (sdRow A i x) ≤ sdCap k S).2
    have hrow : |sdRow A i y| ≤ sdBound k := sdStage_abs_le A i hk hSpos hSk hanchor hbare
    unfold sdNext
    dsimp only
    split_ifs with hret hhalf
    · exact ⟨sdRetired_valid A i ha hy hret hrow, sdStagePot_nonneg A i hk hSpos⟩
    · have hylarge := lt_of_not_ge hret
      have hypos : 0 < (sdSize A i y : ℝ) := by linarith
      have hybound := hysize.trans hSk
      have hyanchor : sdAnchor k (sdSize A i y : ℝ) (sdRow A i y) :=
        stage_anchor_after_halving hk.le hSpos.le hypos.le hhalf hanchor
          (sdAbs_step_of_bare hk hSpos hSk hbare)
      have hp := sdFreshPot_le A i hk ha hy hypos
      refine ⟨sdFresh_valid A i hk hL ha hy hylarge hybound hyanchor, ?_⟩
      refine hp.trans (?_ : 2 * ((sdSize A i y : ℝ)/(8*k)) ≤
        sdPot A k i (.stage S a lock) y)
      calc
        2 * ((sdSize A i y : ℝ)/(8*k)) ≤ S / (8 * k) := by
          rw [← mul_div_assoc]
          exact div_le_div_of_nonneg_right hhalf (by positivity)
        _ ≤ _ := (sdBare_ge_weight hk hSpos).trans hparts.1
    · let lock' := lock || decide (sdPot A k i (.stage S a lock) y = sdCap k S)
      change sdRowValid A k L i y (.stage S a lock') ∧
        sdPot A k i (.stage S a lock') y ≤ sdPot A k i (.stage S a lock) y
      refine ⟨⟨hS, hSk, lt_of_not_ge hret, lt_of_not_ge hhalf, hysize, hanchor, ?_⟩, le_rfl⟩
      cases hcase : lock' with
      | false =>
        have hfalse : lock = false := by
          cases lock with
          | false => rfl
          | true => simp [lock'] at hcase
        have hcap := harm (by simp [SDMode.armed, hfalse])
        simpa [hcase, SDMode.scale, sdPot] using hcap
      | true =>
        have hlow : sdCap k S / 2 ≤ sdBare k S a (sdRow A i y) := by
          cases lock with
          | false =>
            have heq : sdPot A k i (.stage S a false) y = sdCap k S := by
              simpa [lock'] using hcase
            linarith [hparts.2]
          | true =>
            rw [hhold rfl]
            exact (by simpa using hlock :
              sdCap k S / 2 ≤ sdBare k S a (sdRow A i x) ∧
                sdBare k S a (sdRow A i x) ≤ sdCap k S).1
        simpa [hcase] using And.intro hlow hbare

theorem sdHeld_persists_if_live_eq {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    {k L : ℝ} {x y : Fin n → ℝ} (i : Fin m) (mode : SDMode)
    (hvalid : sdRowValid A k L i x mode) (hLive : sdLive y = sdLive x)
    (hheld : mode.held = true) :
    (sdNext A k L i mode y).held = true := by
  cases mode with
  | big =>
    have hb : 8 * k < (sdSize A i y : ℝ) := by
      simpa [sdSize_eq_of_live_eq A i hLive] using hvalid.1
    simp [sdNext, sdRelease, hb, SDMode.held]
  | done => simp [SDMode.held] at hheld
  | stage S a lock =>
    have hlock : lock = true := hheld
    obtain ⟨_, _, hlarge, hhalf, _, _, _⟩ := hvalid
    simp [sdNext, hlock, sdSize_eq_of_live_eq A i hLive,
      not_le_of_gt hlarge, not_le_of_gt hhalf, SDMode.held]

theorem sdHit_becomes_held_if_live_eq {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    {k L : ℝ} {x y : Fin n → ℝ} (i : Fin m) (mode : SDMode)
    (hvalid : sdRowValid A k L i x mode) (hLive : sdLive y = sdLive x)
    (harm : mode.armed = true)
    (hhit : sdPot A k i mode y = sdCap k mode.scale) :
    mode.held = false ∧ (sdNext A k L i mode y).held = true := by
  cases mode with
  | big => simp [SDMode.armed] at harm
  | done => simp [SDMode.armed] at harm
  | stage S a lock =>
    cases lock with
    | true => simp [SDMode.armed] at harm
    | false =>
      obtain ⟨_, _, hlarge, hhalf, _, _, _⟩ := hvalid
      change sdPot A k i (.stage S a false) y = sdCap k S at hhit
      simp [sdNext, sdSize_eq_of_live_eq A i hLive,
        not_le_of_gt hlarge, not_le_of_gt hhalf, hhit, SDMode.held]

def sdHeldSet {m : ℕ} (mode : Fin m → SDMode) : Finset (Fin m) :=
  Finset.univ.filter (fun i => (mode i).held = true)

theorem sdHeldSet_card_le {m : ℕ} (mode : Fin m → SDMode) :
    (sdHeldSet mode).card ≤ m := by
  simpa using Finset.card_le_card (Finset.subset_univ (sdHeldSet mode))

theorem sdHeldSet_card_lt_of_hit {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    {k L : ℝ} {x y : Fin n → ℝ} (mode : Fin m → SDMode)
    (hvalid : ∀ i, sdRowValid A k L i x (mode i)) (hLive : sdLive y = sdLive x)
    (hhit : ∃ i, (mode i).armed = true ∧ sdPot A k i (mode i) y = sdCap k (mode i).scale) :
    (sdHeldSet mode).card < (sdHeldSet fun i => sdNext A k L i (mode i) y).card := by
  obtain ⟨i, hi, heq⟩ := hhit
  obtain ⟨hold, hnew⟩ := sdHit_becomes_held_if_live_eq A i (mode i) (hvalid i) hLive hi heq
  apply Finset.card_lt_card
  refine Finset.ssubset_iff_subset_ne.mpr ⟨?_, ?_⟩
  · intro j hj
    simp only [sdHeldSet, Finset.mem_filter, Finset.mem_univ, true_and] at hj ⊢
    exact sdHeld_persists_if_live_eq A j (mode j) (hvalid j) hLive hj
  · intro hs
    have hm : i ∈ sdHeldSet (fun i => sdNext A k L i (mode i) y) := by
      simpa [sdHeldSet] using hnew
    have hm' : i ∈ sdHeldSet mode := hs ▸ hm
    simp [sdHeldSet, hold] at hm'

theorem sdProgress_of_endpoint_or_hit {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    {k L : ℝ} {x y : Fin n → ℝ} (mode : Fin m → SDMode)
    (hfix : sdFix x y) (hvalid : ∀ i, sdRowValid A k L i x (mode i))
    (hevent : (sdLive y).card < (sdLive x).card ∨
      ∃ i, (mode i).armed = true ∧ sdPot A k i (mode i) y = sdCap k (mode i).scale) :
    (sdLive y).card < (sdLive x).card ∨
      (sdLive y).card = (sdLive x).card ∧
      (sdHeldSet mode).card < (sdHeldSet fun i => sdNext A k L i (mode i) y).card := by
  by_cases ht : (sdLive y).card < (sdLive x).card
  · exact Or.inl ht
  · have heq := le_antisymm (Finset.card_le_card (sdLive_subset_of_fix hfix)) (le_of_not_gt ht)
    exact Or.inr ⟨heq, sdHeldSet_card_lt_of_hit A mode hvalid (sdLive_eq_of_card_eq hfix heq)
      (hevent.resolve_left ht)⟩

theorem sdValid_initial {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) {k L : ℝ}
    (hk : 0 < k) (hL : 0 ≤ L)
    (ha : ∀ i j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1) :
    let x : Fin n → ℝ := 0
    let mode (i : Fin m) := sdRelease k L (sdSize A i x : ℝ) (sdRow A i x)
    sdBox x ∧ (∀ i, sdRowValid A k L i x (mode i)) ∧ (∀ i, sdPot A k i (mode i) x ≤ 2) := by
  let x : Fin n → ℝ := 0
  have hx : sdBox x := by simp [x, sdBox]
  have hz (i : Fin m) : sdRow A i x = 0 := by simp [x, sdRow]
  refine ⟨hx, ?_, ?_⟩
  · intro i
    exact (sdRelease_valid_and_pot A i hk hL (ha i) hx (hz i)).1
  · intro i
    exact (sdRelease_valid_and_pot A i hk hL (ha i) hx (hz i)).2

theorem sdFinal_completion {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) {k L : ℝ}
    (hk : 0 < k) (hL : 0 ≤ L)
    (ha : ∀ i j, A i j = 0 ∨ A i j = 1 ∨ A i j = -1)
    (x : Fin n → ℝ) (mode : Fin m → SDMode)
    (hx : sdBox x) (hvalid : ∀ i, sdRowValid A k L i x (mode i))
    (hsmall : (sdLive x).card < 4) :
    ∃ y : Fin n → ℝ, (∀ j, y j = 1 ∨ y j = -1) ∧
      ∀ i, |sdRow A i y| ≤ sdTerminalBound k L + 6 := by
  obtain ⟨y, hs, hfix⟩ := sdSign_completion x hx
  have hy : sdBox y := by
    intro j
    rcases hs j with hp | hn
    · simp [hp]
    · simp [hn]
  refine ⟨y, hs, ?_⟩
  intro i
  have hv := hvalid i
  have herror := sdRow_le_add_of_fix A i (ha i) hx hy hfix
  have hsize : (sdSize A i x : ℝ) ≤ 3 := by
    have hle : sdSize A i x ≤ (sdLive x).card := Finset.card_le_card Finset.inter_subset_left
    exact_mod_cast (show sdSize A i x ≤ 3 by omega)
  have hB : 0 ≤ sdBound k := by unfold sdBound; positivity
  cases hmode : mode i with
  | done =>
    rw [hmode] at hv
    exact (hv y hy hfix).trans (by linarith)
  | big =>
    rw [hmode] at hv
    have hz : sdRow A i x = 0 := hv.2
    rw [hz, abs_zero] at herror
    unfold sdTerminalBound
    linarith
  | stage S a lock =>
    rw [hmode] at hv
    obtain ⟨hS, hSk, _, _, hsz, hanc, hpot⟩ := hv
    have hSpos : 0 < S := by linarith
    have hbare : sdBare k S a (sdRow A i x) ≤ sdCap k S := by
      cases lock with
      | false => exact (sdStagePart_bounds A i hk hSpos (ha i) hx hsz).1.trans hpot
      | true => exact (by simpa using hpot :
          sdCap k S / 2 ≤ sdBare k S a (sdRow A i x) ∧
            sdBare k S a (sdRow A i x) ≤ sdCap k S).2
    have hrow := sdStage_abs_le A i hk hSpos hSk hanc hbare
    unfold sdTerminalBound
    linarith

theorem sdFinal_scale {n k : ℕ} (hn : 2 ≤ n)
    (hk : (Real.log (n : ℝ)) ^ 2 ≤ (k : ℝ)) :
    0 < Real.log (n : ℝ) ∧ 0 < (k : ℝ) ∧
      sdTerminalBound (k : ℝ) (Real.log (n : ℝ)) + 6 ≤
        ((24 * 70000) + 518) * Real.sqrt (k : ℝ) := by
  have hL : 0 < Real.log (n : ℝ) := by
    apply Real.log_pos
    exact_mod_cast (show 1 < n by omega)
  have hK : 0 < (k : ℝ) := lt_of_lt_of_le (sq_pos_of_pos hL) hk
  have hkNat : 0 < k := by exact_mod_cast hK
  have hkOne : 1 ≤ (k : ℝ) := by exact_mod_cast (show 1 ≤ k by omega)
  have hsOne : 1 ≤ Real.sqrt (k : ℝ) := by simpa using Real.sqrt_le_sqrt hkOne
  have hsLog : Real.log (n : ℝ) ≤ Real.sqrt (k : ℝ) :=
    (Real.le_sqrt hL.le hK.le).mpr hk
  refine ⟨hL, hK, ?_⟩
  unfold sdTerminalBound sdBound
  linarith

theorem sdValid_of_same_live {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    {k L : ℝ} (i : Fin m) (mode : SDMode) {x y : Fin n → ℝ}
    (hfix : sdFix x y) (hLive : sdLive y = sdLive x)
    (hvalid : sdRowValid A k L i x mode)
    (hhold : mode.held = true → sdRow A i y = sdRow A i x)
    (harm : mode.armed = true → sdPot A k i mode y ≤ sdCap k mode.scale) :
    sdRowValid A k L i y mode := by
  have hs := sdSize_eq_of_live_eq A i hLive
  cases mode with
  | big =>
    exact ⟨hs ▸ hvalid.1, (hhold rfl).trans hvalid.2⟩
  | done =>
    intro z hz hyz
    exact hvalid z hz (sdFix_trans hfix hyz)
  | stage S a lock =>
    obtain ⟨hS, hSmax, hstart, hhalf, hsize, hanchor, hlock⟩ := hvalid
    refine ⟨hS, hSmax, hs ▸ hstart, hs ▸ hhalf, hs ▸ hsize, hanchor, ?_⟩
    cases lock with
    | false => exact harm rfl
    | true => simpa [hhold rfl] using hlock


end

noncomputable section

theorem sdSize_eq_liveRowSize {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (x : Fin n → ℝ) (i : Fin m) :
    (sdSize A i x : ℝ) = liveRowSize (sdSupport A) (sdLive x) i := by
  classical
  unfold sdSize liveRowSize
  congr 1

theorem sdLoad_eq_colMass_div {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (k : ℝ) (mode : Fin m → SDMode) (x : Fin n → ℝ) (j : Fin n) :
    sdLoad A k mode x j =
      incidenceColumnMass (sdSupport A) (fun i => sdPot A k i (mode i) x) j / k := by
  classical
  unfold sdLoad incidenceColumnMass
  simp only [div_eq_mul_inv, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  by_cases hj : j ∈ sdSupport A i
  · simp [hj, mul_comm]
  · simp [hj]

theorem sdLoad_le_three {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (k L : ℝ) (mode : Fin m → SDMode) (x : Fin n → ℝ)
    (hL : 0 < L) (hF : sdGlobal A k L mode x ≤ Real.exp (3 * L)) (j : Fin n) :
    sdLoad A k mode x j ≤ 3 := by
  have he : Real.exp (L * sdLoad A k mode x j) ≤ Real.exp (3 * L) :=
    (Finset.single_le_sum (fun j' _ => Real.exp_nonneg (L * sdLoad A k mode x j'))
      (Finset.mem_univ j)).trans hF
  have hle := Real.exp_le_exp.mp he
  exact (mul_le_mul_iff_of_pos_left hL).mp (by simpa [mul_comm] using hle)

theorem sdWeightedIncidence_eq {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (k : ℝ) (mode : Fin m → SDMode) (x : Fin n → ℝ) (hk : 0 < k) :
    (∑ i, sdPot A k i (mode i) x * (sdSize A i x : ℝ)) =
      k * ∑ j ∈ sdLive x, sdLoad A k mode x j := by
  simp_rw [sdSize_eq_liveRowSize, sum_mul_liveRowSize, sdLoad_eq_colMass_div]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  field_simp [hk.ne']

theorem sdWeightedIncidence_le {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (k L : ℝ) (mode : Fin m → SDMode) (x : Fin n → ℝ)
    (hk : 0 < k) (hL : 0 < L) (hF : sdGlobal A k L mode x ≤ Real.exp (3 * L)) :
    (∑ i, sdPot A k i (mode i) x * (sdSize A i x : ℝ)) ≤
      3 * k * ((sdLive x).card : ℝ) := by
  rw [sdWeightedIncidence_eq A k mode x hk]
  calc
    _ ≤ k * ∑ _j ∈ sdLive x, (3 : ℝ) :=
      mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun j _ =>
        sdLoad_le_three A k L mode x hL hF j) hk.le
    _ = _ := by simp; ring

theorem sdPot_nonneg_of_validRow {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (k L : ℝ) (mode : SDMode) (x : Fin n → ℝ) (i : Fin m)
    (hk : 0 < k) (hv : sdRowValid A k L i x mode) : 0 ≤ sdPot A k i mode x := by
  cases mode with
  | big => simp [sdPot]
  | done => simp [sdPot]
  | stage S a lock =>
    have hS : 1 ≤ S := hv.1
    have hSpos : 0 < S := by linarith
    unfold sdPot sdBoot sdBare
    positivity

theorem sdHeldRows_card_le {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (hA : EntriesPM A) (k L : ℝ) (mode : Fin m → SDMode) (x : Fin n → ℝ)
    (hk : 0 < k) (hL : 0 < L) (hF : sdGlobal A k L mode x ≤ Real.exp (3 * L))
    (hbox : sdBox x) (hvalid : ∀ i, sdRowValid A k L i x (mode i)) :
    (((Finset.univ.filter fun i => (mode i).held = true).card : ℕ) : ℝ) ≤
      3 * ((sdLive x).card : ℝ) / 16 := by
  classical
  let held : Finset (Fin m) := Finset.univ.filter fun i => (mode i).held = true
  let charge : Fin m → ℝ := fun i => sdPot A k i (mode i) x * (sdSize A i x : ℝ)
  have hP (i : Fin m) : 0 ≤ sdPot A k i (mode i) x :=
    sdPot_nonneg_of_validRow A k L (mode i) x i hk (hvalid i)
  have hcharge (i : Fin m) : 0 ≤ charge i := by
    dsimp [charge]
    exact mul_nonneg (hP i) (Nat.cast_nonneg _)
  have hheld (i : Fin m) (hi : i ∈ held) : 16 * k ≤ charge i := by
    have hi' : (mode i).held = true := (Finset.mem_filter.mp hi).2
    have hv := hvalid i
    cases hm : mode i with
    | big =>
      rw [hm] at hv
      dsimp only [charge]
      rw [hm, sdPot]
      change 8*k < (sdSize A i x : ℝ) ∧ _ at hv
      linarith [hv.1]
    | done => simp [hm, SDMode.held] at hi'
    | stage S a lock =>
      have hlock : lock = true := by simpa [hm, SDMode.held] using hi'
      subst lock
      rw [hm] at hv
      change 1 ≤ S ∧ S ≤ 8*k ∧ 256*L < (sdSize A i x : ℝ) ∧
        S < 2 * (sdSize A i x : ℝ) ∧ (sdSize A i x : ℝ) ≤ S ∧
        sdAnchor k S a ∧
        (sdCap k S / 2 ≤ sdBare k S a (sdRow A i x) ∧
          sdBare k S a (sdRow A i x) ≤ sdCap k S) at hv
      rcases hv with ⟨hS1, _, _, hsHalf, _, _, hlow, _⟩
      have hS : 0 < S := by linarith
      have hBare : 0 ≤ sdBare k S a (sdRow A i x) := by
        unfold sdBare
        positivity
      have hboot : 1 ≤ sdBoot S (sdEnergy A i x) := by
        unfold sdBoot
        exact Real.one_le_exp (by
          have he := (sdEnergy_bounds A i x (hA i) hbox).1
          positivity)
      have hcap : 256 * k / S ≤ sdPot A k i (.stage S a true) x := by
        rw [sdPot]
        calc
          256 * k / S = sdCap k S / 2 := by unfold sdCap; ring
          _ ≤ sdBare k S a (sdRow A i x) := hlow
          _ ≤ sdBoot S (sdEnergy A i x) * sdBare k S a (sdRow A i x) := by
            simpa only [one_mul] using mul_le_mul_of_nonneg_right hboot hBare
      have hhalf : 128 * k ≤ (256 * k / S) * (sdSize A i x : ℝ) := by
        rw [div_mul_eq_mul_div]
        apply (le_div_iff₀ hS).mpr
        nlinarith only [mul_le_mul_of_nonneg_right hsHalf.le hk.le]
      calc
        16 * k ≤ 128 * k := by linarith
        _ ≤ (256 * k / S) * (sdSize A i x : ℝ) := hhalf
        _ ≤ charge i := by
          change _ ≤ sdPot A k i (mode i) x * (sdSize A i x : ℝ)
          rw [hm]
          exact mul_le_mul_of_nonneg_right hcap (Nat.cast_nonneg _)
  have hsum := (card_mul_le_total_weight held charge (16 * k) hheld hcharge).trans
    (sdWeightedIncidence_le A k L mode x hk hL hF)
  change (held.card : ℝ) ≤ _
  calc
    _ ≤ (3 * k * ((sdLive x).card : ℝ)) / (16 * k) :=
      (le_div_iff₀ (by positivity : 0 < 16 * k)).mpr hsum
    _ = _ := by field_simp [hk.ne']

theorem sdSignedLiveMass_le {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (k L : ℝ) (mode : Fin m → SDMode) (x : Fin n → ℝ) (U : Finset (Fin m))
    (p : Fin m → Bool → ℝ) (hp : ∀ i ∈ U,
      p i false + p i true = sdPot A k i (mode i) x)
    (hk : 0 < k) (hL : 0 < L) (hF : sdGlobal A k L mode x ≤ Real.exp (3 * L))
    (hvalid : ∀ i, sdRowValid A k L i x (mode i)) :
    (∑ r : U × Bool, p r.1 r.2 * (sdSize A r.1 x : ℝ)) ≤
      3 * k * ((sdLive x).card : ℝ) := by
  rw [sum_pair_weights U p (fun i => (sdSize A i x : ℝ))]
  calc
    _ = ∑ i ∈ U, sdPot A k i (mode i) x * (sdSize A i x : ℝ) := by
      exact Finset.sum_congr rfl (fun i hi => by rw [hp i hi])
    _ ≤ ∑ i, sdPot A k i (mode i) x * (sdSize A i x : ℝ) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ U) fun i _ _ =>
        mul_nonneg (sdPot_nonneg_of_validRow A k L (mode i) x i hk (hvalid i)) (Nat.cast_nonneg _)
    _ ≤ _ := sdWeightedIncidence_le A k L mode x hk hL hF


theorem sdGlobal_of_potential_le_two {m n k : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (hsparse : ColSparse A k) (hk : 0 < k) (hn : 2 ≤ n)
    (mode : Fin m → SDMode) (x : Fin n → ℝ) (hp : ∀ i, sdPot A (k : ℝ) i (mode i) x ≤ 2) :
    sdGlobal A (k : ℝ) (Real.log (n : ℝ)) mode x ≤ Real.exp (3 * Real.log (n : ℝ)) := by
  classical
  have hk' : 0 < (k : ℝ) := by exact_mod_cast hk
  have hn' : 1 < (n : ℝ) := by exact_mod_cast (show 1 < n by omega)
  have hload (j : Fin n) : sdLoad A (k : ℝ) mode x j ≤ 2 := by
    rw [sdLoad_eq_colMass_div, div_le_iff₀ hk']
    let T := (Finset.univ : Finset (Fin m)).filter (fun i => j ∈ sdSupport A i)
    have hT : T.card ≤ k := by
      simpa [T, ColSparse] using hsparse j
    unfold incidenceColumnMass
    calc
      _ ≤ ∑ i : Fin m, if j ∈ sdSupport A i then (2 : ℝ) else 0 := by
        apply Finset.sum_le_sum
        intro i _
        by_cases hi : j ∈ sdSupport A i <;> simp [hi, hp]
      _ = (T.card : ℝ) * 2 := by
        rw [← Finset.sum_filter]
        simp [T]
      _ ≤ 2 * (k : ℝ) := by
        rw [mul_comm (2 : ℝ)]
        exact mul_le_mul_of_nonneg_right (by exact_mod_cast hT) (by norm_num)
  unfold sdGlobal
  calc
    _ ≤ ∑ _ : Fin n, Real.exp (Real.log (n : ℝ) * 2) := by
      apply Finset.sum_le_sum
      intro j _
      apply Real.exp_le_exp.mpr
      exact mul_le_mul_of_nonneg_left (hload j) (Real.log_nonneg hn'.le)
    _ = _ := by
      rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
        show (3 : ℝ) * Real.log (n : ℝ) =
          Real.log (n : ℝ) + Real.log (n : ℝ) * 2 by ring,
        Real.exp_add, Real.exp_log (by linarith : 0 < (n : ℝ))]

end

/-! ## The dimension bound for directions -/

open scoped BigOperators Matrix RealInnerProductSpace

theorem frobenius_dim_cut {ρ ι : Type*} [Fintype ρ] [Fintype ι]
    (B : Matrix ρ ι ℝ) (c : ℝ) :
    ∃ (d : ℕ) (f : Fin d → ι → ℝ),
      (d : ℝ) * c ≤ ∑ r, ∑ j, (B r j)^2 ∧
      ∀ u : ι → ℝ, (∀ t, ∑ j, f t j * u j = 0) →
        ∑ r, (∑ j, B r j * u j)^2 ≤ c * ∑ j, (u j)^2 := by
  classical
  let M : Matrix ι ι ℝ := Bᴴ * B
  have hM : M.PosSemidef := Matrix.posSemidef_conjTranspose_mul_self B
  let b := hM.isHermitian.eigenvectorBasis
  let eig := hM.isHermitian.eigenvalues
  let S : Finset ι := Finset.univ.filter (fun t => c < eig t)
  let e : Fin S.card ≃ S := Fintype.equivOfCardEq (by simp)
  have hTrace : (∑ t, eig t) = ∑ r, ∑ j, (B r j)^2 := by
    calc
      (∑ t, eig t) = M.trace := hM.isHermitian.trace_eq_sum_eigenvalues.symm
      _ = ∑ j, ∑ r, (B r j)^2 := by
        simp [M, Matrix.trace, Matrix.mul_apply, pow_two]
      _ = _ := Finset.sum_comm
  have hInner (x y : EuclideanSpace ℝ ι) :
      ⟪x, y⟫ = ∑ j, x j * y j := by
    simp [PiLp.inner_apply, mul_comm]
  have hEnergy (u : ι → ℝ) :
      (∑ r, (∑ j, B r j * u j)^2) =
        ⟪WithLp.toLp 2 u, M.toEuclideanLin (WithLp.toLp 2 u)⟫ := by
    rw [hInner]
    change (∑ r, (∑ j, B r j * u j)^2) = u ⬝ᵥ (M *ᵥ u)
    rw [show M *ᵥ u = Bᴴ *ᵥ (B *ᵥ u) from (Matrix.mulVec_mulVec u Bᴴ B).symm]
    rw [Matrix.conjTranspose_eq_transpose_of_trivial, Matrix.dotProduct_transpose_mulVec]
    simp [dotProduct, Matrix.mulVec, pow_two]
  have hSym : M.toEuclideanLin.IsSymmetric := Matrix.isSymmetric_toEuclideanLin_iff.mpr hM.isHermitian
  have hEigen (t : ι) : M.toEuclideanLin (b t) = eig t • b t := by
    apply PiLp.ext
    intro j
    change (M *ᵥ ⇑(b t)) j = eig t * (b t) j
    exact congr_fun (hM.isHermitian.mulVec_eigenvectorBasis t) j
  refine ⟨S.card, (fun t j => b (e t : ι) j), ?_, ?_⟩
  · rw [← hTrace]
    calc
      (S.card : ℝ) * c = ∑ t ∈ S, c := by simp
      _ ≤ ∑ t ∈ S, eig t := by
        apply Finset.sum_le_sum
        intro t ht
        exact le_of_lt (Finset.mem_filter.mp ht).2
      _ ≤ ∑ t, eig t := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (by
        intro t _ _
        exact hM.eigenvalues_nonneg t)
  · intro u hu
    let w : EuclideanSpace ℝ ι := WithLp.toLp 2 u
    change (∑ r, (∑ j, B r j * u j)^2) ≤ c * ∑ j, (w j)^2
    rw [hEnergy]
    change ⟪w, M.toEuclideanLin w⟫ ≤ c * ∑ j, (w j)^2
    rw [← b.sum_inner_mul_inner]
    calc
      (∑ t, ⟪w, b t⟫ * ⟪b t, M.toEuclideanLin w⟫)
        = ∑ t, eig t * ⟪b t, w⟫^2 := by
            apply Finset.sum_congr rfl
            intro t _
            rw [← hSym (b t) w, hEigen, real_inner_smul_left, real_inner_comm w]
            ring
      _ ≤ ∑ t, c * ⟪b t, w⟫^2 := by
        apply Finset.sum_le_sum
        intro t _
        by_cases ht : c < eig t
        · let s : S := ⟨t, by simp [S, ht]⟩
          have hs : (e (e.symm s) : ι) = t := by simp [s]
          have hz := hu (e.symm s)
          change (∑ j, b (e (e.symm s) : ι) j * u j) = 0 at hz
          rw [hs] at hz
          have hin : ⟪b t, w⟫ = 0 := (hInner _ _).trans hz
          simp [hin]
        · exact mul_le_mul_of_nonneg_right (le_of_not_gt ht) (sq_nonneg _)
      _ = c * ∑ j, (w j)^2 := by
        rw [← Finset.mul_sum, b.sum_sq_inner_right, EuclideanSpace.real_norm_sq_eq]

noncomputable def sdDot {I : Type*} [Fintype I] (a x : I → ℝ) : ℝ :=
  ∑ i, a i * x i

noncomputable def sdSq {I : Type*} [Fintype I] (x : I → ℝ) : ℝ :=
  ∑ i, x i ^ 2

noncomputable def sdMv {R I : Type*} [Fintype I]
    (B : R → I → ℝ) (x : I → ℝ) : R → ℝ := fun r => sdDot (B r) x

noncomputable def sdDotMap {I : Type*} [Fintype I] (a : I → ℝ) :
    (I → ℝ) →ₗ[ℝ] ℝ where
  toFun := sdDot a
  map_add' x y := by simp [sdDot, mul_add, Finset.sum_add_distrib]
  map_smul' c x := by
    simp only [sdDot, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by ring

noncomputable def sdMvMap {R I : Type*} [Fintype I]
    (B : R → I → ℝ) : (I → ℝ) →ₗ[ℝ] (R → ℝ) := LinearMap.pi (fun r => sdDotMap (B r))

noncomputable def sdScaleMap {I : Type*} (a : I → ℝ) :
    (I → ℝ) →ₗ[ℝ] (I → ℝ) where
  toFun x i := a i * x i
  map_add' x y := by ext i; simp [mul_add]
  map_smul' c x := by ext i; simp [mul_left_comm]

lemma sdNonzeroKernel {I E : Type*} [Fintype I] [Fintype E]
    (f : (I → ℝ) →ₗ[ℝ] (E → ℝ)) (h : Fintype.card E < Fintype.card I) :
    ∃ u, u ≠ 0 ∧ f u = 0 := by
  classical
  by_contra! he
  have hf : Function.Injective f := by
    apply (LinearMap.ker_eq_bot).mp
    ext x
    simpa [LinearMap.mem_ker] using (show f x = 0 ↔ x = 0 from
      ⟨fun hx => by by_contra hn; exact he x hn hx, fun hx => hx ▸ map_zero f⟩)
  have hd := LinearMap.finrank_le_finrank_of_injective hf
  simp only [Module.finrank_fintype_fun_eq_card] at hd
  omega

noncomputable def sdMass {I O : Type*} [Fintype I] [DecidableEq O]
    (S : Finset O) (ix : I → O) (u : I → ℝ) : ℝ :=
  ∑ l, if ix l ∈ S then u l ^ 2 else 0

noncomputable def sdRowSize {I O : Type*} [Fintype I] [DecidableEq O]
    (S : Finset O) (ix : I → O) : ℝ :=
  sdMass S ix (fun _ => 1)

noncomputable def sdColDeriv {R O : Type*} [Fintype R] [DecidableEq O]
    (S : R → Finset O) (k : ℝ) (p a : R → ℝ) (j : O) : ℝ :=
  ∑ r, (if j ∈ S r then 1 / k else 0) * p r * a r

lemma sdFubini {R O : Type*} [Fintype R] [Fintype O] [DecidableEq O]
    (S : R → Finset O) (k : ℝ) (p a : R → ℝ) (h : O → ℝ) :
    ∑ j, h j * sdColDeriv S k p a j =
      ∑ r, (p r * (∑ j ∈ S r, h j) / k) * a r := by
  classical
  simp only [sdColDeriv]
  conv_lhs => simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro r _
  calc
    _ = ∑ j, if j ∈ S r then h j * (p r / k * a r) else 0 := by
      apply Finset.sum_congr rfl
      intro j _
      by_cases hj : j ∈ S r
      · simp only [if_pos hj]
        ring
      · simp [hj]
    _ = ∑ j ∈ S r, h j * (p r / k * a r) := by
      rw [← Finset.sum_filter]
      congr 1
      ext j
      simp
    _ = _ := by
      rw [← Finset.sum_mul]
      ring

lemma sdMass_sum {I R O : Type*} [Fintype I] [Fintype R] [DecidableEq O]
    (S : R → Finset O) (ix : I → O) (α : R → ℝ) (u : I → ℝ) :
    ∑ r, α r * sdMass (S r) ix u =
      ∑ l, (∑ r, if ix l ∈ S r then α r else 0) * u l ^ 2 := by
  classical
  simp only [sdMass, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  congr 1
  funext l
  apply Finset.sum_congr rfl
  intro r _
  split <;> simp_all

lemma sdWeightedDirection {I O R E : Type*}
    [Fintype I] [Fintype O] [Fintype R] [Fintype E] [DecidableEq O]
    (S : R → Finset O) (ix : I → O) (k L : ℝ) (p lam : R → ℝ) (h : O → ℝ)
    (g : R → I → ℝ) (extra : (I → ℝ) →ₗ[ℝ] (E → ℝ))
    (hk : 0 < k) (hL : 0 < L) (hp : ∀ r, 0 < p r) (hlam : ∀ r, 0 < lam r)
    (hh : ∀ j, 0 < h j) (hs : ∀ r, 256 * L < sdRowSize (S r) ix)
    (hg : ∀ r i, |g r i| ≤ 2) (hzero : ∀ r i, ix i ∉ S r → g r i = 0)
    (hmass : ∑ r, p r * sdRowSize (S r) ix ≤ 3 * k * (Fintype.card I : ℝ))
    (hdim : (Fintype.card E : ℝ) + (Fintype.card I : ℝ) / 16 +
       (Fintype.card I : ℝ) / 64 < (Fintype.card I : ℝ)) :
    ∃ u : I → ℝ, u ≠ 0 ∧ extra u = 0 ∧
      ((∀ r i, ix i ∈ S r → u i = 0) ∨
        ∑ j, h j * (L * sdColDeriv S k p
          (fun r => (lam r * sdDot (g r) u) ^ 2 -
            256 * (lam r) ^ 2 * sdMass (S r) ix u) j +
          (L * sdColDeriv S k p (fun r => lam r * sdDot (g r) u) j) ^ 2) < 0) := by
  classical
  let μ (r : R) := ∑ j ∈ S r, h j
  let α (r : R) := p r * (lam r) ^ 2 * μ r / k
  let D (i : I) := ∑ r, if ix i ∈ S r then α r else 0
  let W (u : I → ℝ) : I → ℝ := fun i => Real.sqrt (D i) * u i
  let B : Matrix R I ℝ := fun r i => Real.sqrt (α r) * g r i / Real.sqrt (D i)
  let C : Matrix O R ℝ := fun j r => if j ∈ S r then
    Real.sqrt (L * h j) * p r * lam r / (k * Real.sqrt (α r)) else 0
  have hα (r : R) : 0 < α r := by
    have hSr : (S r).Nonempty := by
      by_contra hn
      have hempty : S r = ∅ := Finset.not_nonempty_iff_eq_empty.mp hn
      have hs' := hs r
      simp [hempty, sdRowSize, sdMass] at hs'
      linarith
    have hμ : 0 < μ r := Finset.sum_pos (fun j _ => hh j) hSr
    exact div_pos (mul_pos (mul_pos (hp r) (sq_pos_of_pos (hlam r))) hμ) hk
  have hDterm (i : I) (r : R) : 0 ≤ if ix i ∈ S r then α r else 0 := by
    split
    · exact (hα r).le
    · exact le_rfl
  have hDn (i : I) : 0 ≤ D i := Finset.sum_nonneg fun r _ => hDterm i r
  have hDp (r : R) (i : I) (hi : ix i ∈ S r) : 0 < D i := by
    have hb : (if ix i ∈ S r then α r else 0) ≤ D i :=
      Finset.single_le_sum (fun r' _ => hDterm i r') (Finset.mem_univ r)
    exact (hα r).trans_le (by simpa only [if_pos hi] using hb)
  have hBsq (r : R) (i : I) :
      B r i ^ 2 ≤ if ix i ∈ S r then 4 * α r / D i else 0 := by
    by_cases hi : ix i ∈ S r
    · have hg' : g r i ^ 2 ≤ 4 := by
        have h := hg r i
        rw [abs_le] at h
        nlinarith [mul_nonneg (show 0 ≤ 2 - g r i by linarith)
          (show 0 ≤ 2 + g r i by linarith)]
      rw [if_pos hi]
      change (Real.sqrt (α r) * g r i / Real.sqrt (D i)) ^ 2 ≤ _
      rw [div_pow, mul_pow, Real.sq_sqrt (hα r).le, Real.sq_sqrt (hDn i)]
      exact div_le_div_of_nonneg_right
        (by simpa [mul_comm] using mul_le_mul_of_nonneg_left hg' (hα r).le) (hDn i)
    · simp [B, hi, hzero r i hi]
  have hBnorm : ∑ r, ∑ i, B r i ^ 2 ≤ 4 * (Fintype.card I : ℝ) := by
    rw [Finset.sum_comm]
    calc
      _ ≤ ∑ i : I, (4 : ℝ) := by
        apply Finset.sum_le_sum
        intro i _
        calc
          _ ≤ ∑ r, if ix i ∈ S r then 4 * α r / D i else 0 :=
            Finset.sum_le_sum fun r _ => hBsq r i
          _ = 4 * D i / D i := by
            simp only [D, Finset.mul_sum, Finset.sum_div]
            congr 1
            funext r
            split <;> simp_all
          _ ≤ 4 := by
            by_cases hz : D i = 0
            · simp [hz]
            · rw [mul_div_cancel_right₀ _ hz]
      _ = _ := by simp [mul_comm]
  have hμ (r : R) : 0 < μ r := by
    have hμn : 0 ≤ μ r := Finset.sum_nonneg fun j _ => (hh j).le
    by_contra! hn
    have hz : μ r = 0 := le_antisymm hn hμn
    simpa [α, hz] using hα r
  have hCsq (j : O) (r : R) :
      C j r ^ 2 = if j ∈ S r then L * h j * p r / (k * μ r) else 0 := by
    have hlj : 0 ≤ L * h j := mul_nonneg hL.le (hh j).le
    by_cases hj : j ∈ S r
    · simp only [C, if_pos hj, div_pow, mul_pow, Real.sq_sqrt hlj, Real.sq_sqrt (hα r).le]
      dsimp [α]
      field_simp [ne_of_gt hk, ne_of_gt (hp r), ne_of_gt (hlam r), ne_of_gt (hμ r)]
    · simp [C, hj]
  have hCnorm : ∑ j, ∑ r, C j r ^ 2 ≤ (Fintype.card I : ℝ) / 64 := by
    rw [Finset.sum_comm]
    have hs' : 256 * (∑ r, L * p r) ≤ 3 * k * (Fintype.card I : ℝ) := by
      calc
        _ = ∑ r, p r * (256 * L) := by rw [Finset.mul_sum]; congr 1; funext; ring
        _ ≤ ∑ r, p r * sdRowSize (S r) ix :=
          Finset.sum_le_sum fun r _ => mul_le_mul_of_nonneg_left (hs r).le (hp r).le
        _ ≤ _ := hmass
    calc
      _ = ∑ r, L * p r / k := by
        apply Finset.sum_congr rfl
        intro r _
        simp_rw [hCsq]
        rw [← Finset.sum_filter]
        have hfilter : Finset.univ.filter (fun j => j ∈ S r) = S r := by ext j; simp
        rw [hfilter]
        calc
          _ = ∑ j ∈ S r, (L * p r / (k * μ r)) * h j := by
            exact Finset.sum_congr rfl (fun j _ => by ring)
          _ = (L * p r / (k * μ r)) * μ r :=
            (Finset.mul_sum ..).symm
          _ = _ := by field_simp [ne_of_gt hk, ne_of_gt (hμ r)]
      _ ≤ _ := by
        rw [← Finset.sum_div, div_le_iff₀ hk]
        nlinarith [mul_nonneg hk.le (show 0 ≤ (Fintype.card I : ℝ) by positivity)]
  obtain ⟨dB, fB, hcB, hcutB⟩ := frobenius_dim_cut B 64
  obtain ⟨dC, fC, hcC, hcutC⟩ := frobenius_dim_cut C 1
  have hd : Fintype.card (E ⊕ (Fin dB ⊕ Fin dC)) < Fintype.card I := by
    simp only [Fintype.card_sum, Fintype.card_fin]
    exact_mod_cast (show (Fintype.card E : ℝ) + ((dB : ℝ) + (dC : ℝ)) <
      (Fintype.card I : ℝ) from by linarith)
  let z := sdScaleMap (fun i => Real.sqrt (D i))
  let f : (I → ℝ) →ₗ[ℝ] ((E ⊕ (Fin dB ⊕ Fin dC)) → ℝ) :=
    LinearMap.pi fun e => match e with
      | Sum.inl e => (LinearMap.proj e).comp extra
      | Sum.inr (Sum.inl e) => (sdDotMap (fB e)).comp z
      | Sum.inr (Sum.inr e) => (sdDotMap (fC e)).comp ((sdMvMap B).comp z)
  obtain ⟨u, hune, hfu⟩ := sdNonzeroKernel f hd
  refine ⟨u, hune, ?_, ?_⟩
  · funext e
    exact congr_fun hfu (Sum.inl e)
  have hBu : sdSq (sdMv B (W u)) ≤ 64 * sdSq (W u) :=
    hcutB _ fun e => congr_fun hfu (Sum.inr (Sum.inl e))
  have hCu : sdSq (sdMv C (sdMv B (W u))) ≤ sdSq (sdMv B (W u)) := by
    calc
      _ ≤ 1 * sdSq (sdMv B (W u)) :=
        hcutC (sdMv B (W u)) (fun e => congr_fun hfu (Sum.inr (Sum.inr e)))
      _ = _ := one_mul _
  by_cases hW : W u = 0
  · left
    intro r i hi
    have hz : Real.sqrt (D i) * u i = 0 := congr_fun hW i
    exact (mul_eq_zero.mp hz).resolve_left (ne_of_gt (Real.sqrt_pos.2 (hDp r i hi)))
  right
  have hwpos : 0 < sdSq (W u) := by
    unfold sdSq
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hW
    exact lt_of_lt_of_le (sq_pos_of_ne_zero (by simpa using hi))
      (Finset.single_le_sum (fun j _ => sq_nonneg (W u j)) (Finset.mem_univ i))
  have hBprod (r : R) : sdMv B (W u) r = Real.sqrt (α r) * sdDot (g r) u := by
    simp only [sdMv, sdDot, Finset.mul_sum, B, W]
    apply Finset.sum_congr rfl
    intro i _
    by_cases hi : ix i ∈ S r
    · field_simp [ne_of_gt (Real.sqrt_pos.2 (hDp r i hi))]
    · simp [hzero r i hi]
  have hCprod (j : O) : sdMv C (sdMv B (W u)) j =
      Real.sqrt (L * h j) * sdColDeriv S k p (fun r => lam r * sdDot (g r) u) j := by
    change (∑ r, C j r * sdMv B (W u) r) = _
    simp only [sdColDeriv, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro r _
    rw [hBprod]
    unfold C
    by_cases hj : j ∈ S r
    · simp only [if_pos hj]
      field_simp [ne_of_gt hk, ne_of_gt (Real.sqrt_pos.2 (hα r))]
    · simp [hj]
  have hWsq : sdSq (W u) = ∑ r, α r * sdMass (S r) ix u := by
    rw [sdMass_sum]
    simp [sdSq, W, D, mul_pow, Real.sq_sqrt, hDn]
  let a (r : R) := lam r * sdDot (g r) u
  let t (r : R) := (a r) ^ 2 - 256 * (lam r) ^ 2 * sdMass (S r) ix u
  have h1 : (∑ j, h j * (L * sdColDeriv S k p t j)) =
      L * (sdSq (sdMv B (W u)) - 256 * sdSq (W u)) := by
    calc
      _ = L * ∑ j, h j * sdColDeriv S k p t j := by
        rw [Finset.mul_sum]
        congr 1
        funext j
        ring
      _ = _ := by
        rw [sdFubini, hWsq]
        congr 1
        change _ = (∑ r, (sdMv B (W u) r)^2) - 256 * ∑ r, α r * sdMass (S r) ix u
        rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
        apply Finset.sum_congr rfl
        intro r _
        rw [hBprod, mul_pow, Real.sq_sqrt (hα r).le]
        dsimp [t, a, α, μ]
        ring
  have h2 : (∑ j, h j * (L * sdColDeriv S k p a j) ^ 2) =
      L * sdSq (sdMv C (sdMv B (W u))) := by
    rw [sdSq, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    simp only [hCprod, mul_pow, Real.sq_sqrt (mul_nonneg hL.le (hh j).le)]
    ring
  change (∑ j, h j * (L * sdColDeriv S k p t j +
    (L * sdColDeriv S k p a j) ^ 2)) < (0 : ℝ)
  simp_rw [mul_add, Finset.sum_add_distrib]
  rw [h1, h2, ← mul_add]
  exact mul_neg_of_pos_of_neg hL (by linarith)

/-! ## Differentiation of the column potential -/

open scoped Topology

noncomputable section

set_option backward.isDefEq.respectTransparency false

def lineRow (p a b t : ℝ) : ℝ :=
  p * Real.exp (t * a + t ^ 2 * b)

def lineRowDeriv (p a b t : ℝ) : ℝ :=
  (a + 2 * t * b) * lineRow p a b t

theorem lineRow_hasDerivAt (p a b t : ℝ) :
    HasDerivAt (lineRow p a b) (lineRowDeriv p a b t) t := by
  have h₁ : HasDerivAt (fun s : ℝ => s * a) a t := by
    simpa using (hasDerivAt_id t).mul_const a
  have h₂ : HasDerivAt (fun s : ℝ => s ^ 2 * b) (2 * t * b) t := by
    simpa [pow_one] using ((hasDerivAt_id t).pow 2).mul_const b
  refine ((h₁.add h₂).exp.const_mul p).congr_deriv ?_
  unfold lineRowDeriv lineRow
  simp only [Pi.add_apply]
  ring

theorem lineRowDeriv_hasDerivAt_zero (p a b : ℝ) :
    HasDerivAt (lineRowDeriv p a b) (p * (a ^ 2 + 2 * b)) 0 := by
  have h₁ : HasDerivAt (fun s : ℝ => a + 2 * s * b) (2 * b) 0 := by
    simpa using (((hasDerivAt_id (0 : ℝ)).const_mul (2 : ℝ)).mul_const b).const_add a
  refine (h₁.mul (lineRow_hasDerivAt p a b 0)).congr_deriv ?_
  simp [lineRowDeriv, lineRow]
  ring

@[simp] theorem lineRow_zero (p a b : ℝ) : lineRow p a b 0 = p := by
  simp [lineRow]

@[simp] theorem lineRowDeriv_zero (p a b : ℝ) : lineRowDeriv p a b 0 = a * p := by
  simp [lineRowDeriv]

variable {ρ J : Type*} [Fintype ρ]

def lineColumn (q : J → ℝ) (w : J → ρ → ℝ) (p a b : ρ → ℝ) (j : J) (t : ℝ) : ℝ :=
  q j + ∑ r, w j r * (lineRow (p r) (a r) (b r) t - p r)

def lineColumnDeriv (w : J → ρ → ℝ) (p a b : ρ → ℝ) (j : J) (t : ℝ) : ℝ :=
  ∑ r, w j r * lineRowDeriv (p r) (a r) (b r) t

theorem lineColumn_hasDerivAt
    (q : J → ℝ) (w : J → ρ → ℝ) (p a b : ρ → ℝ) (j : J) (t : ℝ) :
    HasDerivAt (lineColumn q w p a b j) (lineColumnDeriv w p a b j t) t := by
  have h (r : ρ) : HasDerivAt (fun s => w j r * (lineRow (p r) (a r) (b r) s - p r))
      (w j r * lineRowDeriv (p r) (a r) (b r) t) t :=
    ((lineRow_hasDerivAt (p r) (a r) (b r) t).sub_const (p r)).const_mul (w j r)
  unfold lineColumn lineColumnDeriv
  exact (HasDerivAt.fun_sum (u := Finset.univ) (fun r _ => h r)).const_add (q j)

theorem lineColumnDeriv_hasDerivAt_zero
    (w : J → ρ → ℝ) (p a b : ρ → ℝ) (j : J) :
    HasDerivAt (lineColumnDeriv w p a b j) (∑ r, w j r * (p r * ((a r) ^ 2 + 2 * b r))) 0 := by
  have h (r : ρ) : HasDerivAt (fun s => w j r * lineRowDeriv (p r) (a r) (b r) s)
      (w j r * (p r * ((a r) ^ 2 + 2 * b r))) 0 :=
    (lineRowDeriv_hasDerivAt_zero (p r) (a r) (b r)).const_mul (w j r)
  unfold lineColumnDeriv
  exact HasDerivAt.fun_sum (u := Finset.univ) (fun r _ => h r)

@[simp] theorem lineColumn_zero
    (q : J → ℝ) (w : J → ρ → ℝ) (p a b : ρ → ℝ) (j : J) :
    lineColumn q w p a b j 0 = q j := by
  simp [lineColumn]

@[simp] theorem lineColumnDeriv_zero
    (w : J → ρ → ℝ) (p a b : ρ → ℝ) (j : J) :
    lineColumnDeriv w p a b j 0 = ∑ r, w j r * (a r * p r) := by
  simp [lineColumnDeriv]

theorem lineColumn_eq_sum
    (base : J → ℝ) (w : J → ρ → ℝ) (p a b : ρ → ℝ) (j : J) (t : ℝ) :
    lineColumn (fun u => base u + ∑ r, w u r * p r) w p a b j t =
      base j + ∑ r, w j r * lineRow (p r) (a r) (b r) t := by
  simp only [lineColumn]
  rw [add_assoc, ← Finset.sum_add_distrib]
  congr 1
  apply Finset.sum_congr rfl
  intro r _
  ring

variable [Fintype J]

def linePotential (L : ℝ) (q : J → ℝ) (w : J → ρ → ℝ) (p a b : ρ → ℝ) (t : ℝ) : ℝ :=
  ∑ j, Real.exp (L * lineColumn q w p a b j t)

def linePotentialDeriv
    (L : ℝ) (q : J → ℝ) (w : J → ρ → ℝ) (p a b : ρ → ℝ) (t : ℝ) : ℝ :=
  ∑ j, (L * lineColumnDeriv w p a b j t) * Real.exp (L * lineColumn q w p a b j t)

theorem linePotential_hasDerivAt
    (L : ℝ) (q : J → ℝ) (w : J → ρ → ℝ) (p a b : ρ → ℝ) (t : ℝ) :
    HasDerivAt (linePotential L q w p a b) (linePotentialDeriv L q w p a b t) t := by
  have h (j : J) : HasDerivAt (fun s => Real.exp (L * lineColumn q w p a b j s))
      ((L * lineColumnDeriv w p a b j t) * Real.exp (L * lineColumn q w p a b j t)) t := by
    simpa only [mul_comm] using ((lineColumn_hasDerivAt q w p a b j t).const_mul L).exp
  unfold linePotential linePotentialDeriv
  exact HasDerivAt.fun_sum (u := Finset.univ) (fun j _ => h j)

omit [Fintype J] in
theorem linePotentialDeriv_hasDerivAt_zero_summand
    (L : ℝ) (q : J → ℝ) (w : J → ρ → ℝ) (p a b : ρ → ℝ) (j : J) :
    HasDerivAt
      (fun s => (L * lineColumnDeriv w p a b j s) * Real.exp (L * lineColumn q w p a b j s))
      ((L * (∑ r, w j r * (p r * ((a r) ^ 2 + 2 * b r))) +
        (L * (∑ r, w j r * (a r * p r))) ^ 2) * Real.exp (L * q j)) 0 := by
  have h₁ := (lineColumnDeriv_hasDerivAt_zero w p a b j).const_mul L
  have h₂ := ((lineColumn_hasDerivAt q w p a b j 0).const_mul L).exp
  refine (h₁.mul h₂).congr_deriv ?_
  simp only [lineColumn_zero, lineColumnDeriv_zero]
  ring

theorem linePotentialDeriv_hasDerivAt_zero
    (L : ℝ) (q : J → ℝ) (w : J → ρ → ℝ) (p a b : ρ → ℝ) :
    HasDerivAt (linePotentialDeriv L q w p a b)
      (∑ j, (L * (∑ r, w j r * (p r * ((a r) ^ 2 + 2 * b r))) +
        (L * (∑ r, w j r * (a r * p r))) ^ 2) * Real.exp (L * q j)) 0 := by
  unfold linePotentialDeriv
  exact HasDerivAt.fun_sum (u := Finset.univ) (fun j _ =>
    linePotentialDeriv_hasDerivAt_zero_summand L q w p a b j)

theorem linePotential_isLocalMax
    (L : ℝ) (q : J → ℝ) (w : J → ρ → ℝ) (p a b : ρ → ℝ)
    (hfirst : (∑ j, (L * (∑ r, w j r * (a r * p r))) * Real.exp (L * q j)) = 0)
    (hsecond : (∑ j,
      (L * (∑ r, w j r * (p r * ((a r) ^ 2 + 2 * b r))) +
        (L * (∑ r, w j r * (a r * p r))) ^ 2) * Real.exp (L * q j)) < 0) :
    IsLocalMax (linePotential L q w p a b) 0 := by
  have hderiv : deriv (linePotential L q w p a b) = linePotentialDeriv L q w p a b :=
    funext fun t => (linePotential_hasDerivAt L q w p a b t).deriv
  apply isLocalMax_of_deriv_deriv_neg
  · rw [hderiv, (linePotentialDeriv_hasDerivAt_zero L q w p a b).deriv]
    exact hsecond
  · rw [hderiv]
    simpa [linePotentialDeriv] using hfirst
  · exact (linePotential_hasDerivAt L q w p a b 0).continuousAt


theorem eq_linePotential_of_row_expansions
    (L : ℝ) (base : J → ℝ) (w : J → ρ → ℝ) (p a b : ρ → ℝ)
    (F : ℝ → ℝ) (row : ρ → ℝ → ℝ)
    (hF : ∀ t, F t = ∑ j, Real.exp (L * (base j + ∑ r, w j r * row r t)))
    (hrow : ∀ r t, row r t = lineRow (p r) (a r) (b r) t) :
    F = linePotential L (fun j => base j + ∑ r, w j r * p r) w p a b := by
  funext t
  simp only [hF, hrow, linePotential, lineColumn_eq_sum]

theorem linePotential_eq_const_of_zero
    (L : ℝ) (q : J → ℝ) (w : J → ρ → ℝ) (p a b : ρ → ℝ)
    (ha : ∀ r, a r = 0) (hb : ∀ r, b r = 0) (t : ℝ) :
    linePotential L q w p a b t = linePotential L q w p a b 0 := by
  simp [linePotential, lineColumn, lineRow, ha, hb]

theorem lineRow_eq_expShift (v x d : J → ℝ) (p b lam ε center t : ℝ) :
    p * Real.exp (lam * ε * ((∑ j, v j * (x j + t * d j)) - center) +
        b * lam ^ 2 * (∑ j, (v j) ^ 2 * (1 - (x j + t * d j) ^ 2))) =
      lineRow
        (p * Real.exp (lam * ε * ((∑ j, v j * x j) - center)
          + b * lam ^ 2 * (∑ j, (v j) ^ 2 * (1 - (x j) ^ 2))))
        (lam * (∑ j, (ε * v j - 2 * b * lam * (v j) ^ 2 * x j) * d j))
        (-b * lam ^ 2 * (∑ j, (v j) ^ 2 * (d j) ^ 2)) t := by
  have hv : (∑ j, v j * (x j + t * d j)) = (∑ j, v j * x j) + t * ∑ j, v j * d j := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  have he : (∑ j, (v j) ^ 2 * (1 - (x j + t * d j) ^ 2)) =
      (∑ j, (v j) ^ 2 * (1 - (x j) ^ 2)) - 2 * t * (∑ j, (v j) ^ 2 * x j * d j) -
        t ^ 2 * ∑ j, (v j) ^ 2 * (d j) ^ 2 := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib, Finset.mul_sum, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hg : (∑ j, (ε * v j - 2 * b * lam * (v j) ^ 2 * x j) * d j) =
      ε * (∑ j, v j * d j) - 2 * b * lam * (∑ j, (v j) ^ 2 * x j * d j) := by
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [hg, hv, he]
  simp only [lineRow, mul_assoc, ← Real.exp_add]
  congr 1
  congr 1
  ring

end

/-! ## A descending direction on the live coordinates -/

open scoped Topology
open Filter

noncomputable section

theorem sdAnalyticDirection {I O R E : Type*}
    [Fintype I] [Fintype O] [Fintype R] [Fintype E] [DecidableEq O]
    (S : R → Finset O) (ix : I → O) (k L : ℝ) (p lam : R → ℝ) (q : O → ℝ)
    (g : R → I → ℝ) (held : (I → ℝ) →ₗ[ℝ] (E → ℝ))
    (hk : 0 < k) (hL : 0 < L) (hp : ∀ r, 0 < p r) (hlam : ∀ r, 0 < lam r)
    (hs : ∀ r, 256 * L < sdRowSize (S r) ix)
    (hg : ∀ r i, |g r i| ≤ 2) (hzero : ∀ r i, ix i ∉ S r → g r i = 0)
    (hmass : ∑ r, p r * sdRowSize (S r) ix ≤ 3 * k * (Fintype.card I : ℝ))
    (hdim : (Fintype.card E : ℝ) + 1 + (Fintype.card I : ℝ) / 16 +
       (Fintype.card I : ℝ) / 64 < (Fintype.card I : ℝ)) :
    ∃ u : I → ℝ, u ≠ 0 ∧ held u = 0 ∧
      ∀ᶠ t : ℝ in 𝓝 0,
        linePotential L q (fun j r => if j ∈ S r then 1/k else 0) p
          (fun r => lam r * sdDot (g r) u)
          (fun r => -128 * (lam r)^2 * sdMass (S r) ix u) t ≤
          ∑ j, Real.exp (L * q j) := by
  classical
  let h (j : O) := Real.exp (L * q j)
  let μ (r : R) := ∑ j ∈ S r, h j
  let G (i : I) := ∑ r, (L * (p r * μ r / k) * lam r) * g r i
  let extra : (I → ℝ) →ₗ[ℝ] ((E ⊕ Unit) → ℝ) := LinearMap.pi fun e => match e with
    | Sum.inl i => (LinearMap.proj i).comp held
    | Sum.inr _ => sdDotMap G
  have hdim' : (Fintype.card (E ⊕ Unit) : ℝ) + (Fintype.card I : ℝ) / 16 +
       (Fintype.card I : ℝ) / 64 < (Fintype.card I : ℝ) := by
    simpa using hdim
  obtain ⟨u, hu, he, hcase⟩ := sdWeightedDirection S ix k L p lam h g extra
    hk hL hp hlam (fun j => Real.exp_pos _) hs hg hzero hmass hdim'
  refine ⟨u, hu, funext (fun i => congr_fun he (Sum.inl i)), ?_⟩
  let w (j : O) (r : R) : ℝ := if j ∈ S r then 1/k else 0
  let a (r : R) := lam r * sdDot (g r) u
  let b (r : R) := -128 * (lam r)^2 * sdMass (S r) ix u
  have hline0 : linePotential L q w p a b 0 = ∑ j, h j := by
    simp [linePotential, lineColumn_zero, h]
  change ∀ᶠ t : ℝ in 𝓝 0, linePotential L q w p a b t ≤ ∑ j, h j
  rw [← hline0]
  rcases hcase with hz | hneg
  · have ha : ∀ r, a r = 0 := by
      intro r
      have hdot : sdDot (g r) u = 0 := by
        apply Finset.sum_eq_zero
        intro i _
        by_cases hi : ix i ∈ S r
        · simp [hz r i hi]
        · simp [hzero r i hi]
      simp [a, hdot]
    have hb : ∀ r, b r = 0 := by
      intro r
      suffices sdMass (S r) ix u = 0 by simp [b, this]
      apply Finset.sum_eq_zero
      intro i _
      by_cases hi : ix i ∈ S r
      · simp [hi, hz r i hi]
      · simp [hi]
    exact Filter.Eventually.of_forall fun t =>
      (linePotential_eq_const_of_zero L q w p a b ha hb t).le
  have hgrad : sdDot G u = L * ∑ r, (p r * μ r / k) * a r := by
    calc
      sdDot G u = ∑ r, (L * (p r * μ r / k) * lam r) * sdDot (g r) u := by
        simp only [sdDot, G]
        conv_lhs => simp only [Finset.sum_mul]
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro r _
        calc
          _ = ∑ i, (L * (p r * μ r / k) * lam r) * (g r i * u i) :=
            Finset.sum_congr rfl (fun i _ => by ring)
          _ = _ := (Finset.mul_sum ..).symm
      _ = _ := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro r _
        dsimp [a]
        ring
  have hG : sdDot G u = 0 := congr_fun he (Sum.inr ())
  have heq1 (j : O) : (∑ r, w j r * (a r * p r)) = sdColDeriv S k p a j := by
    apply Finset.sum_congr rfl
    intro r _
    dsimp [w]
    ring
  have heq2 (j : O) : (∑ r, w j r * (p r * ((a r)^2 + 2*b r))) =
      sdColDeriv S k p (fun r => (a r)^2 - 256 * (lam r)^2 * sdMass (S r) ix u) j := by
    apply Finset.sum_congr rfl
    intro r _
    dsimp [w, b]
    ring
  apply linePotential_isLocalMax L q w p a b
  · simp_rw [heq1, show ∀ j, Real.exp (L * q j) = h j from fun _ => rfl]
    calc
      _ = L * ∑ j, h j * sdColDeriv S k p a j := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = sdDot G u := by rw [hgrad, sdFubini]
      _ = 0 := hG
  · simp only [heq1, heq2]
    simpa only [h, a, mul_comm (Real.exp (_ : ℝ))] using hneg

end

/-! ## The signed row terms along a direction -/

open Filter
open scoped Topology

noncomputable section

def sdStageSet {m : ℕ} (mode : Fin m → SDMode) : Finset (Fin m) := by
  classical
  exact Finset.univ.filter (fun i => (mode i).isStage)

theorem sdStage_mem {m : ℕ} (mode : Fin m → SDMode) (i : Fin m) :
    i ∈ sdStageSet mode ↔ (mode i).isStage := by
  classical
  simp [sdStageSet]

theorem sdHeld_mem {m : ℕ} (mode : Fin m → SDMode) (i : Fin m) :
    i ∈ sdHeldSet mode ↔ (mode i).held := by
  classical
  simp [sdHeldSet]

def sdSign (b : Bool) : ℝ := if b then 1 else -1

def sdTerm {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k : ℝ)
    (i : Fin m) (mode : SDMode) (b : Bool) (x : Fin n → ℝ) : ℝ :=
  let S := mode.scale
  let a := mode.anchor
  (S / (16*k)) * Real.exp (sdLambda S * sdSign b * (sdRow A i x - a) +
      128 * (sdLambda S)^2 * sdEnergy A i x)

theorem sdTerm_pair {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k : ℝ)
    (i : Fin m) (mode : SDMode) (x : Fin n → ℝ) (hs : mode.isStage) :
    sdTerm A k i mode false x + sdTerm A k i mode true x = sdPot A k i mode x := by
  cases mode with
  | big => contradiction
  | done => contradiction
  | stage S a lock =>
    simp only [sdTerm, SDMode.scale, SDMode.anchor, sdSign, Bool.false_eq_true, if_false,
      if_true, sdPot, sdBoot, sdBare, Real.exp_add]
    have he : sdLambda S * (-1) * (sdRow A i x - a) =
        -(sdLambda S * (sdRow A i x - a)) := by ring
    rw [he]
    simp only [mul_one]
    ring

def sdColWeight {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k : ℝ)
    (j : Fin n) (i : Fin m) : ℝ :=
  if j ∈ sdSupport A i then 1/k else 0

def sdBaseLoad {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k : ℝ)
    (mode : Fin m → SDMode) (x : Fin n → ℝ) (j : Fin n) : ℝ :=
  ∑ i, if (mode i).isStage then 0 else sdColWeight A k j i * sdPot A k i (mode i) x

theorem sdLoad_split {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k : ℝ)
    (mode : Fin m → SDMode) (x y : Fin n → ℝ) (j : Fin n) :
    sdLoad A k mode y j = sdBaseLoad A k mode x j +
      ∑ r : sdStageSet mode × Bool, sdColWeight A k j r.1 *
        sdTerm A k r.1 (mode r.1) r.2 y := by
  classical
  unfold sdLoad sdBaseLoad
  rw [Fintype.sum_prod_type]
  simp_rw [Fintype.sum_bool]
  let f (i : Fin m) : ℝ := sdColWeight A k j i *
    sdTerm A k i (mode i) true y + sdColWeight A k j i * sdTerm A k i (mode i) false y
  change _ = _ + ∑ i : sdStageSet mode, f i
  rw [Finset.sum_coe_sort, sdStageSet, Finset.sum_filter, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  change sdColWeight A k j i * sdPot A k i (mode i) y = _
  cases hm : mode i with
  | big => simp [SDMode.isStage, sdPot]
  | done => simp [SDMode.isStage, sdPot]
  | stage S a lock =>
    have he := sdTerm_pair A k i (.stage S a lock) y rfl
    simp only [f, hm, SDMode.isStage, if_true, zero_add]
    rw [← mul_add, add_comm _ (sdTerm A k i (.stage S a lock) false y), he]


theorem sdLocalDescent {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (k L : ℝ) (mode : Fin m → SDMode) (y : Fin n → ℝ)
    (hA : EntriesPM A) (hk : 0 < k) (hL : 0 < L) (hy : sdBox y)
    (hv : ∀ i, sdRowValid A k L i y (mode i))
    (hF : sdGlobal A k L mode y ≤ Real.exp (3 * L))
    (hN : 4 ≤ (sdLive y).card) :
    ∃ d : Fin n → ℝ, d ≠ 0 ∧
      (∀ j, j ∉ sdLive y → d j = 0) ∧
      (∀ i, (mode i).held = true → sdRow A i d = 0) ∧
      ∀ᶠ t : ℝ in 𝓝 0, sdGlobal A k L mode (y + t • d) ≤ sdGlobal A k L mode y := by
  classical
  let V := sdLive y
  let U := sdStageSet mode
  let H := sdHeldSet mode
  let ix : V → Fin n := Subtype.val
  let S (r : U × Bool) := sdSupport A r.1
  let p (r : U × Bool) := sdTerm A k r.1 (mode r.1) r.2 y
  let lam (r : U × Bool) := sdLambda (mode r.1).scale
  let q := sdLoad A k mode y
  let g (r : U × Bool) (j : V) :=
    sdSign r.2 * A r.1 j - 2 * 128 * lam r * (A r.1 j)^2 * y j
  let E : (V → ℝ) →ₗ[ℝ] (H → ℝ) := sdMvMap (fun i j => A i j)
  have hV (i : U) : 1 ≤ (mode i).scale ∧ 256 * L < (sdSize A i y : ℝ) := by
    have hi := hv i
    have hs := (sdStage_mem mode i).mp i.property
    cases hm : mode i with
    | big => simp [hm, SDMode.isStage] at hs
    | done => simp [hm, SDMode.isStage] at hs
    | stage Si a b =>
      rw [hm] at hi
      exact ⟨hi.1, hi.2.2.1⟩
  have hl (r : U × Bool) : 0 < lam r := by
    have hS : 0 < (mode r.1).scale := lt_of_lt_of_le (by norm_num) (hV r.1).1
    dsimp [lam, sdLambda]
    positivity
  have hp (r : U × Bool) : 0 < p r := by
    have hS : 0 < (mode r.1).scale := lt_of_lt_of_le (by norm_num) (hV r.1).1
    dsimp [p, sdTerm]
    positivity
  have hsize (r : U × Bool) : sdRowSize (S r) ix = (sdSize A r.1 y : ℝ) := by
    rw [sdSize_eq_sum_subtype A r.1 y]
    simp [sdRowSize, sdMass, S, V, ix]
  have hVcardEq : Fintype.card V = (sdLive y).card := Fintype.card_coe _
  have hHcardEq : Fintype.card H = H.card := Fintype.card_coe _
  have hmass : ∑ r : U × Bool, p r * sdRowSize (S r) ix ≤
      3 * k * (Fintype.card V : ℝ) := by
    rw [hVcardEq]
    simp_rw [hsize]
    exact sdSignedLiveMass_le A k L mode y U
      (fun i b => sdTerm A k i (mode i) b y)
      (fun i hi => sdTerm_pair A k i (mode i) y ((sdStage_mem mode i).mp hi))
      hk hL hF hv
  have hH : (Fintype.card H : ℝ) ≤ 3 * (Fintype.card V : ℝ) / 16 := by
    rw [hHcardEq, hVcardEq]
    exact sdHeldRows_card_le A hA k L mode y hk hL hF hy hv
  have hVcard : 4 ≤ (Fintype.card V : ℝ) := by
    rw [hVcardEq]
    exact_mod_cast hN
  have hdim : (Fintype.card H : ℝ) + 1 + (Fintype.card V : ℝ) / 16 +
      (Fintype.card V : ℝ) / 64 < (Fintype.card V : ℝ) := by linarith
  have hg (r : U × Bool) (j : V) : |g r j| ≤ 2 := by
    have ha : |A r.1 j| ≤ 1 := by
      rcases hA r.1 j with h | h | h <;> simp [h]
    have hσ : |sdSign r.2| ≤ 1 := by cases r.2 <;> simp [sdSign]
    change |sdSign r.2 * A r.1 j - 2 * 128 * lam r * (A r.1 j)^2 * y j| ≤ 2
    norm_num
    exact sdCoefficientBound (hV r.1).1 ha (hy j) hσ
  have hz (r : U × Bool) (j : V) : (j : Fin n) ∉ S r → g r j = 0 := by
    intro hj
    have hj' : A r.1 j = 0 := by simpa [S] using hj
    simp [g, hj']
  obtain ⟨u, hu, hE, hnear⟩ := sdAnalyticDirection S ix k L p lam q g E
    hk hL hp hl (fun r => by rw [hsize]; exact (hV r.1).2) hg hz hmass hdim
  let d := sdExtend V u
  refine ⟨d, sdExtend_ne_zero V hu, fun j hj => sdExtend_eq_zero_of_not_mem V u hj, ?_, ?_⟩
  · intro i hi
    rw [sdRow_extend A i V u]
    let ii : H := ⟨i, (sdHeld_mem mode i).mpr hi⟩
    exact congr_fun hE ii
  let w (j : Fin n) (r : U × Bool) := sdColWeight A k j r.1
  let a (r : U × Bool) := lam r * sdDot (g r) u
  let b (r : U × Bool) := -128 * (lam r)^2 * sdMass (S r) ix u
  have hexp (r : U × Bool) (t : ℝ) :
      sdTerm A k r.1 (mode r.1) r.2 (y + t • d) = lineRow (p r) (a r) (b r) t := by
    let G (j : Fin n) := sdSign r.2 * A r.1 j - 2 * 128 * lam r * (A r.1 j)^2 * y j
    have heqA : a r = lam r * ∑ j, G j * d j := by
      rw [sdSum_mul_extend V u G]
      rfl
    have heqB : b r = -128 * (lam r)^2 * ∑ j, (A r.1 j)^2 * (d j)^2 := by
      rw [sdSum_entry_sq_extend A r.1 V u (hA r.1)]
      rfl
    rw [heqA, heqB]
    simpa only [sdTerm, sdRow, sdEnergy, p, lam, G, Pi.add_apply, Pi.smul_apply, smul_eq_mul] using
      lineRow_eq_expShift (A r.1) y d ((mode r.1).scale / (16*k)) 128
        (lam r) (sdSign r.2) (mode r.1).anchor t
  have hq : (fun j => sdBaseLoad A k mode y j + ∑ r, w j r * p r) = q := by
    funext j
    exact (sdLoad_split A k mode y y j).symm
  have hf : (fun t : ℝ => sdGlobal A k L mode (y + t • d)) = linePotential L q w p a b := by
    rw [← hq]
    refine eq_linePotential_of_row_expansions L (sdBaseLoad A k mode y) w p a b _
      (fun r t => sdTerm A k r.1 (mode r.1) r.2 (y + t • d)) ?_ hexp
    intro t
    unfold sdGlobal
    apply Finset.sum_congr rfl
    intro j _
    rw [sdLoad_split A k mode y (y + t • d) j]
  filter_upwards [hnear] with t ht
  change linePotential L q w p a b t ≤ _ at ht
  rw [show sdGlobal A k L mode (y + t • d) = linePotential L q w p a b t from congr_fun hf t]
  exact ht

end

/-! ## Finite iteration and final rounding -/

open Filter
open scoped Topology

noncomputable section

private theorem sdGlobal_mode_le {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (k L : ℝ) (old new : Fin m → SDMode) (y : Fin n → ℝ)
    (hk : 0 < k) (hL : 0 ≤ L)
    (hp : ∀ i, sdPot A k i (new i) y ≤ sdPot A k i (old i) y) :
    sdGlobal A k L new y ≤ sdGlobal A k L old y := by
  classical
  apply Finset.sum_le_sum
  intro j _
  apply Real.exp_le_exp.mpr
  apply mul_le_mul_of_nonneg_left _ hL
  apply Finset.sum_le_sum
  intro i _
  apply mul_le_mul_of_nonneg_left (hp i)
  split <;> positivity

private structure SDRoundingState {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (k L : ℝ) where
  x : Fin n → ℝ
  mode : Fin m → SDMode
  box : sdBox x
  valid : ∀ i, sdRowValid A k L i x (mode i)
  budget : sdGlobal A k L mode x ≤ Real.exp (3 * L)

private theorem sdRoundingStep {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (k L : ℝ) (hk : 0 < k) (hL : 0 < L) (hA : EntriesPM A)
    (s : SDRoundingState A k L) (hN : 4 ≤ (sdLive s.x).card) :
    ∃ t : SDRoundingState A k L,
      (sdLive t.x).card < (sdLive s.x).card ∨
      (sdLive t.x).card = (sdLive s.x).card ∧
        (sdHeldSet s.mode).card < (sdHeldSet t.mode).card := by
  have hstart := sdFeasible_refl s.box s.valid
  obtain ⟨y, hfeasible, hevent⟩ :=
    sdPhaseEndpoint A k L s.mode s.x hstart (by
      intro y hy hstrict hcap
      have heq := sdLive_eq_of_strict hy.2.1 hstrict
      have hv (i : Fin m) := sdValid_of_same_live A i (s.mode i) hy.2.1 heq (s.valid i)
        (hy.2.2.1 i) (hy.2.2.2.2 i)
      have hbudget := hy.2.2.2.1.trans s.budget
      have hn : 4 ≤ (sdLive y).card := by simpa only [heq] using hN
      simpa only [heq] using sdLocalDescent A k L s.mode y hA hk hL hy.1 hv hbudget hn)
  obtain ⟨hy, hfix, hheld, hdec, harm⟩ := hfeasible
  let new (i : Fin m) := sdNext A k L i (s.mode i) y
  have hv (i : Fin m) := sdNext_valid_and_pot A i (s.mode i) hk hL.le (hA i)
    hy hfix (s.valid i) (hheld i) (harm i)
  let t : SDRoundingState A k L :=
    ⟨y, new, hy, fun i => (hv i).1, (sdGlobal_mode_le A k L s.mode new y hk hL.le
      (fun i => (hv i).2)).trans (hdec.trans s.budget)⟩
  refine ⟨t, sdProgress_of_endpoint_or_hit A s.mode hfix s.valid ?_⟩
  rcases hevent with he | he
  · obtain ⟨j, hj, hjy⟩ := he
    exact Or.inl (sdLive_card_lt_of_endpoint hfix hj hjy)
  · exact Or.inr he

private theorem sdRounding {m n k : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (hn : 2 ≤ n) (hA : EntriesPM A) (hSparse : ColSparse A k)
    (hk : 0 < (k : ℝ)) (hL : 0 < Real.log (n : ℝ)) :
    discLe A (sdTerminalBound (k : ℝ) (Real.log (n : ℝ)) + 6) := by
  let L := Real.log (n : ℝ)
  let x : Fin n → ℝ := 0
  let mode (i : Fin m) := sdRelease (k : ℝ) L (sdSize A i x : ℝ) (sdRow A i x)
  obtain ⟨hx, hv, hp⟩ := sdValid_initial A hk hL.le hA
  have hkNat : 0 < k := by exact_mod_cast hk
  let initial : SDRoundingState A (k : ℝ) L :=
    ⟨x, mode, hx, hv, sdGlobal_of_potential_le_two A hSparse hkNat hn mode x hp⟩
  obtain ⟨final, hsmall⟩ := exists_terminal_phase
    (fun s : SDRoundingState A (k : ℝ) L => (sdLive s.x).card)
    (fun s => (sdHeldSet s.mode).card) m 4
    (fun s => sdHeldSet_card_le s.mode)
    (sdRoundingStep A (k : ℝ) L hk hL hA) initial
  exact sdFinal_completion A hk hL.le hA final.x final.mode final.box final.valid hsmall

end

/-- The main theorem: there are constants
`c, C > 0` such that every `{0, ±1}` matrix with at most `k` non-zero
entries per column and `k ≥ c (log n)²` has a ±1 coloring with
`‖Ax‖∞ ≤ C √k` — the conjectured `O(√k)` bound holds for `k = Ω(log² n)`. -/
theorem sparse_column_discrepancy_large_k :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      ∀ (m n k : ℕ) (A : Matrix (Fin m) (Fin n) ℝ),
        2 ≤ n →
        EntriesPM A →
        ColSparse A k →
        c * (Real.log (n : ℝ)) ^ 2 ≤ (k : ℝ) →
        discLe A (C * Real.sqrt (k : ℝ)) := by
  -- CHECKPOINT sparse_column_discrepancy_large_k BEGIN
  refine ⟨1, (24 * 70000) + 518, by norm_num, by norm_num, ?_⟩
  intro m n k A hn hA hSparse hk
  rw [one_mul] at hk
  obtain ⟨hL, hkPos, hscale⟩ := sdFinal_scale hn hk
  obtain ⟨x, hx, hrows⟩ := sdRounding A hn hA hSparse hkPos hL
  exact ⟨x, hx, fun i => (hrows i).trans hscale⟩
  -- CHECKPOINT sparse_column_discrepancy_large_k END

end SparseDiscrepancy
