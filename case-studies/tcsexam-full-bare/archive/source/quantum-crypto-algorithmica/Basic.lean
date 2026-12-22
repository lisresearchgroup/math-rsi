/-
Self-contained statement layer for a theorem about pseudorandomness: the
discrete Forrelation distribution F_n fools every restriction-closed family
of Boolean functions with bounded level-2 Fourier mass.

With N = 2^n, ε = 1/(100n), and the discrete Forrelation distribution F_n
(f uniform; each g(x) independently ±1 with bias trnc(√(ε2ⁿ)·f̂(x))), every
Boolean C on 2N variables all of whose ±1-restrictions have level-2 Fourier
mass L_{1,2} ≤ t satisfies

  |E_{(f,g)∼F_n}[C(tt f, tt g)] − E_{z uniform}[C(z)]| ≤ O(max(t,1)·log N/√N).

The fixed part (everything above the end-of-fixed-part marker line) keeps
only what the main statement needs: the ±1 sign embedding, the Walsh
characters, the truncation, the parameter ε, the Fourier coefficient, the
Forrelation bias and the F_n expectation functional, multilinear maps with
their level-2 Fourier mass and ±1-restrictions, and two packaged external
facts (a Gaussian-fooling theorem for bounded level-2 Fourier mass, and
explicit Gaussian tail bounds). Fidelity notes live in `tests/reference/`.
-/

import Mathlib

open scoped Matrix
open MeasureTheory ProbabilityTheory
open scoped NNReal

set_option linter.unusedSectionVars false

namespace ForrWalk

/-- Bit strings of length `n`, the index set of the truth tables (there are
`N = 2^n` of them). -/
abbrev Bits (n : ℕ) := Fin n → Bool

/-- The ±1 value of a bit: `false ↦ 1`, `true ↦ −1` (the ±1 basis, with
subsets of [n] read off the −1 coordinates). -/
def sgnVal (b : Bool) : ℝ := if b then -1 else 1

/-- The Walsh character `χ_u(y) = ∏_{i : u i} (±1 value of y i)` as a real
number; under the ±1 reading of `y` this is `∏_{i ∈ S(u)} y_i`. -/
def chi {n : ℕ} (u y : Bits n) : ℝ := ∏ i, if u i then sgnVal (y i) else 1

/-- `trnc(z)`: truncation to `[−1, 1]`. -/
def trnc (z : ℝ) : ℝ := max (-1) (min 1 z)

/-- The bias/variance parameter `ε = 1/(100n)`. -/
noncomputable def epsF (n : ℕ) : ℝ := 1 / (100 * n)

/-- The Fourier coefficient `f̂(u) = 2^{-n} ∑_y χ_u(y)·f(y)` (expectation
normalization). -/
noncomputable def fhat {n : ℕ} (f : Bits n → ℝ) (u : Bits n) : ℝ :=
  (∑ y : Bits n, chi u y * f y) / 2 ^ n

/-- The Forrelation bias of coordinate `x`: `trnc(√(ε·2ⁿ)·f̂(x))`. -/
noncomputable def biasF {n : ℕ} (f : Bits n → ℝ) (x : Bits n) : ℝ :=
  trnc (Real.sqrt (epsF n * 2 ^ n) * fhat f x)

/-- The product weight of `g` under `F_n` given `f`: coordinate `x` takes the
±1 value `g(x)` with probability `(1 + g(x)·bias_x)/2`. -/
noncomputable def forrWt {n : ℕ} (f g : Bits n → Bool) : ℝ :=
  ∏ x, (1 + sgnVal (g x) * biasF (fun x => sgnVal (f x)) x) / 2

/-- `E_{(f,g)∼F_n}[C(tt f, tt g)]` as a finite average: `f` uniform, then `g`
sampled with independent biased coordinates. -/
noncomputable def forrExp {n : ℕ} (C : (Bits n ⊕ Bits n → ℝ) → ℝ) : ℝ :=
  (∑ f : Bits n → Bool, ∑ g : Bits n → Bool,
    forrWt f g * C (Sum.elim (fun x => sgnVal (f x)) (fun x => sgnVal (g x)))) / 2 ^ (2 ^ n)

/-- `E_{z ∼ {±1}^{2N}}[C(z)]`: the uniform average over the cube. -/
noncomputable def unifExp {n : ℕ} (C : (Bits n ⊕ Bits n → ℝ) → ℝ) : ℝ :=
  (∑ z : (Bits n ⊕ Bits n) → Bool, C (fun i => sgnVal (z i))) / 2 ^ (2 * 2 ^ n)

/-- The multilinear map with coefficient function `c`:
`C(z) = ∑_S c(S)·∏_{i∈S} z_i`. -/
def mlEval {κ : Type*} [Fintype κ] (c : Finset κ → ℝ) (z : κ → ℝ) : ℝ :=
  ∑ S : Finset κ, c S * ∏ i ∈ S, z i

/-- The ±1 restriction action: fixed coordinates take their constant, free
coordinates keep `z`. -/
def restr {κ : Type*} (ρ : κ → Option Bool) (z : κ → ℝ) : κ → ℝ :=
  fun i => match ρ i with | some b => sgnVal b | none => z i

/-- The level-2 Fourier mass of a Boolean function, computed from cube
evaluations of its multilinear extension:
`L_{1,2}(g) = ∑_{|S| = 2} |2^{-|κ|} ∑_{z} χ_S(z)·g(z)|`. -/
noncomputable def fourierMass2 {κ : Type*} [Fintype κ] [DecidableEq κ] (g : (κ → ℝ) → ℝ) : ℝ :=
  ∑ S ∈ Finset.univ.powersetCard 2,
    |(∑ z : κ → Bool, (∏ i ∈ S, sgnVal (z i)) * g (fun i => sgnVal (z i))) /
      2 ^ Fintype.card κ|

/-- A Gaussian-fooling theorem for bounded level-2 Fourier mass, packaged as
a hypothesis: a zero-mean multivariate Gaussian with coordinate variances at
most `1/(8 ln(|κ|/δ))` and pairwise covariances at most `δ` fools every
restriction-closed family of level-2 Fourier mass at most `t`, up to `O(δ·t)`.
Stated over an arbitrary finite index type (`ℝ^κ`), with an existential
constant for the `O(·)`, and with the family collapsed to a single function
plus its restrictions. -/
def gaussianFoolingProp : Prop :=
  ∃ K : ℝ, 0 < K ∧ ∀ (κ : Type) [Fintype κ] [Nonempty κ] [DecidableEq κ]
    (t : ℝ) (_ : 1 ≤ t) (δ : ℝ) (_ : 0 < δ) (_ : δ < 1)
    (Ω : Type) (_ : MeasurableSpace Ω) (μ : Measure Ω) (_ : IsProbabilityMeasure μ)
    (Z : Ω → κ → ℝ) (_ : Measurable Z) (_ : IsGaussian (μ.map Z))
    (_ : ∀ i, ∫ ω, Z ω i ∂μ = 0)
    (_ : ∀ i, variance (fun ω => Z ω i) μ ≤ 1 / (8 * Real.log (Fintype.card κ / δ)))
    (_ : ∀ i j, i ≠ j → |covariance (fun ω => Z ω i) (fun ω => Z ω j) μ| ≤ δ)
    (c : Finset κ → ℝ)
    (_ : ∀ w : κ → Bool, mlEval c (fun i => sgnVal (w i)) = 1 ∨
      mlEval c (fun i => sgnVal (w i)) = -1)
    (_ : ∀ ρ : κ → Option Bool, fourierMass2 (fun z => mlEval c (restr ρ z)) ≤ t),
    |∫ ω, mlEval c (fun i => trnc (Z ω i)) ∂μ - mlEval c 0| ≤ K * δ * t

/-- Explicit Gaussian tail bounds (textbook; packaged as a hypothesis): for
`X ∼ N(0, v)`, the two-sided tail `P(|X| ≥ t) ≤ 2e^{−t²/(2v)}`, and the
truncated second moment bound
`E[X²·1_{|X| ≥ t}] ≤ 2v·(t/√v + √v/t)/√(2π)·e^{−t²/(2v)}` (from the standard
Mill's-ratio bound `1 − Φ(a) ≤ φ(a)/a`). -/
def gaussianTailProp : Prop :=
  (∀ (v : ℝ≥0) (_ : 0 < v) (t : ℝ) (_ : 0 ≤ t),
      (gaussianReal 0 v) {x | t ≤ |x|} ≤ ENNReal.ofReal (2 * Real.exp (-(t ^ 2) / (2 * v)))) ∧
    ∀ (v : ℝ≥0) (_ : 0 < v) (t : ℝ) (_ : 0 < t),
      ∫ x in {x | t ≤ |x|}, x ^ 2 ∂(gaussianReal 0 v) ≤
        2 * (v : ℝ) * (t / Real.sqrt (v : ℝ) + Real.sqrt (v : ℝ) / t) /
          Real.sqrt (2 * Real.pi) * Real.exp (-(t ^ 2) / (2 * (v : ℝ)))

-- END OF FIXED PART — auxiliary definitions and lemmas may be added below,
-- but the fixed part above and the main-theorem statement must not be
-- modified.

end ForrWalk

open MeasureTheory ProbabilityTheory Finset
open scoped NNReal ENNReal

namespace ForrWalk

theorem walk_abs_chi {n : ℕ} (row col : Bits n) : |chi row col| = 1 := by
  rw [chi, Finset.abs_prod]
  apply Finset.prod_eq_one
  intro bit _
  cases hrow : row bit <;> cases hcol : col bit <;> simp [hrow, hcol, sgnVal]

theorem walk_sq_chi {n : ℕ} (row col : Bits n) : chi row col ^ 2 = 1 := by
  rw [← sq_abs, walk_abs_chi, one_pow]

theorem walk_sum_chi_mul {n : ℕ} {row other : Bits n} (hne : row ≠ other) :
    ∑ col, chi row col * chi other col = 0 := by
  classical
  unfold chi
  simp_rw [← Finset.prod_mul_distrib]
  let F : Fin n → Bool → ℝ := fun bit value =>
    (if row bit then sgnVal value else 1) * (if other bit then sgnVal value else 1)
  change (∑ col : Bits n, ∏ bit, F bit (col bit)) = 0
  rw [← Fintype.prod_sum F]
  obtain ⟨bit, hbit⟩ := Function.ne_iff.mp hne
  apply Finset.prod_eq_zero (Finset.mem_univ bit)
  cases hrow : row bit <;> cases hother : other bit <;>
    simp_all [F, Fintype.sum_bool, sgnVal]

theorem walk_card_bits (n : ℕ) : Fintype.card (Bits n) = 2 ^ n := by
  simp [Bits, Fintype.card_fun]

theorem walk_pow_pos (n : ℕ) : 0 < (2 : ℝ) ^ n := by positivity

theorem walk_eps_pos {n : ℕ} (hn : 1 ≤ n) : 0 < epsF n := by
  have : 0 < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
  unfold epsF
  positivity

theorem walk_eps_le {n : ℕ} (hn : 1 ≤ n) : epsF n ≤ 1 / 100 := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  unfold epsF
  apply one_div_le_one_div_of_le (by norm_num)
  linarith

noncomputable def walkScale (n : ℕ) : ℝ := Real.sqrt (epsF n / (2 : ℝ) ^ n)

noncomputable def walkA {n : ℕ} (row col : Bits n) : ℝ := walkScale n * chi row col

noncomputable def walkAx {n : ℕ} (x : Bits n → ℝ) (row : Bits n) : ℝ := ∑ col, walkA row col * x col

theorem walk_scale_sq {n : ℕ} (hn : 1 ≤ n) : walkScale n ^ 2 = epsF n / (2 : ℝ) ^ n :=
  Real.sq_sqrt (div_nonneg (walk_eps_pos hn).le (walk_pow_pos n).le)

theorem walk_abs_A {n : ℕ} (row col : Bits n) : |walkA row col| = walkScale n := by
  rw [walkA, abs_mul, walk_abs_chi, mul_one, walkScale, abs_of_nonneg (Real.sqrt_nonneg _)]

theorem walk_sq_A {n : ℕ} (hn : 1 ≤ n) (row col : Bits n) :
    walkA row col ^ 2 = epsF n / (2 : ℝ) ^ n := by
  rw [← sq_abs, walk_abs_A, walk_scale_sq hn]

theorem walk_sum_sq_A {n : ℕ} (hn : 1 ≤ n) (row : Bits n) :
    ∑ col, walkA row col ^ 2 = epsF n := by
  simp only [walk_sq_A hn, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, walk_card_bits,
    Nat.cast_pow, Nat.cast_ofNat]
  field_simp [(walk_pow_pos n).ne']

theorem walk_trnc_A {n : ℕ} (hn : 1 ≤ n) (x : Bits n → ℝ) (row : Bits n) :
    trnc (walkAx x row) = biasF x row := by
  unfold walkAx walkA biasF fhat walkScale
  apply congrArg trnc
  have hN := walk_pow_pos n
  have he := walk_eps_pos hn
  rw [Real.sqrt_div he.le, Real.sqrt_mul he.le]
  simp_rw [mul_assoc]
  rw [← Finset.mul_sum]
  have hroot : Real.sqrt ((2 : ℝ) ^ n) ≠ 0 := (Real.sqrt_pos.2 hN).ne'
  have hsq := Real.sq_sqrt hN.le
  generalize (∑ y : Bits n, chi row y * x y) = total
  calc
    _ = Real.sqrt (epsF n) * total / Real.sqrt ((2 : ℝ) ^ n) := by ring
    _ = Real.sqrt ((2 : ℝ) ^ n) * (Real.sqrt (epsF n) * total) /
          (Real.sqrt ((2 : ℝ) ^ n)) ^ 2 := by field_simp [hroot] <;> ring
    _ = _ := by rw [hsq]; ring

theorem walk_trnc_abs (x : ℝ) : |trnc x| ≤ 1 := by
  rw [abs_le]
  exact ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

theorem walk_trnc_of_abs_le {x : ℝ} (h : |x| ≤ 1) : trnc x = x := by
  obtain ⟨hl, hu⟩ := abs_le.mp h
  simp [trnc, min_eq_right hu, max_eq_right hl]

theorem walk_continuous_trnc : Continuous trnc := by
  unfold trnc
  fun_prop

noncomputable def walkGaussian (ι : Type*) [Fintype ι] (v : ℝ≥0) : Measure (ι → ℝ) :=
  Measure.pi (fun _ : ι => gaussianReal 0 v)

instance walkGaussian_probability (ι : Type*) [Fintype ι] (v : ℝ≥0) :
    IsProbabilityMeasure (walkGaussian ι v) := by unfold walkGaussian; infer_instance

theorem walkGaussian_eval {ι : Type*} [Fintype ι] (v : ℝ≥0) (i : ι) :
    MeasurePreserving (fun g : ι → ℝ => g i) (walkGaussian ι v) (gaussianReal 0 v) :=
  measurePreserving_eval (fun _ : ι => gaussianReal 0 v) i

theorem walkGaussian_indep {ι : Type*} [Fintype ι] (v : ℝ≥0) :
    iIndepFun (fun i (g : ι → ℝ) => g i) (walkGaussian ι v) := by
  exact iIndepFun_pi (X := fun _ : ι => id) (fun _ => measurable_id.aemeasurable)

theorem walkGaussian_gaussian {ι : Type*} [Fintype ι] (v : ℝ≥0) :
    HasGaussianLaw (id : (ι → ℝ) → (ι → ℝ)) (walkGaussian ι v) := by
  refine iIndepFun.hasGaussianLaw ?_ (walkGaussian_indep v)
  intro i
  constructor
  change IsGaussian ((walkGaussian ι v).map (fun g : ι → ℝ => g i))
  rw [(walkGaussian_eval v i).map_eq]
  infer_instance

noncomputable def walkLinear {ι κ : Type*} [Fintype ι] [Fintype κ]
    (B : κ → ι → ℝ) : (ι → ℝ) →L[ℝ] (κ → ℝ) :=
  ContinuousLinearMap.pi fun row => ∑ col, B row col • ContinuousLinearMap.proj (R := ℝ) col

theorem walkLinear_apply {ι κ : Type*} [Fintype ι] [Fintype κ]
    (B : κ → ι → ℝ) (g : ι → ℝ) (row : κ) :
    walkLinear B g row = ∑ col, B row col * g col := by
  simp [walkLinear, smul_eq_mul]

theorem walkGaussian_linear_law {ι κ : Type*} [Fintype ι] [Fintype κ]
    (v : ℝ≥0) (B : κ → ι → ℝ) :
    HasGaussianLaw (fun g : ι → ℝ => walkLinear B g) (walkGaussian ι v) :=
  (walkGaussian_gaussian v).map_fun _

theorem walkGaussian_eval_memLp {ι : Type*} [Fintype ι] (v : ℝ≥0) (i : ι) :
    MemLp (fun g : ι → ℝ => g i) 2 (walkGaussian ι v) := by
  have hg : HasGaussianLaw (id : ℝ → ℝ) (gaussianReal 0 v) := by
    constructor
    rw [Measure.map_id]
    infer_instance
  exact hg.memLp_two.comp_measurePreserving (walkGaussian_eval v i)

theorem walkGaussian_eval_mean {ι : Type*} [Fintype ι] (v : ℝ≥0) (i : ι) :
    ∫ g : ι → ℝ, g i ∂(walkGaussian ι v) = 0 := by
  rw [← integral_id_gaussianReal (μ := 0) (v := v), ← (walkGaussian_eval v i).map_eq,
    integral_map (walkGaussian_eval v i).measurable.aemeasurable
      (show AEStronglyMeasurable (fun y : ℝ => y) _ from measurable_id.aestronglyMeasurable)]

theorem walkGaussian_linear_mean {ι κ : Type*} [Fintype ι] [Fintype κ]
    (v : ℝ≥0) (B : κ → ι → ℝ) (row : κ) :
    ∫ g : ι → ℝ, walkLinear B g row ∂(walkGaussian ι v) = 0 := by
  simp_rw [walkLinear_apply]
  rw [integral_finsetSum]
  · simp [integral_const_mul, walkGaussian_eval_mean]
  · intro col _
    exact ((walkGaussian_eval_memLp v col).integrable (by norm_num)).const_mul _

theorem walkGaussian_eval_cov {ι : Type*} [Fintype ι] [DecidableEq ι] (v : ℝ≥0) (i j : ι) :
    covariance (fun g => g i) (fun g => g j) (walkGaussian ι v) = if i = j then (v : ℝ) else 0 := by
  classical
  split_ifs with h
  · subst j
    rw [covariance_self (walkGaussian_eval v i).measurable.aemeasurable]
    exact ((walkGaussian_eval v i).variance_fun_comp (f := id) measurable_id.aemeasurable).trans
      (variance_fun_id_gaussianReal (μ := 0) (v := v))
  · exact ((walkGaussian_indep v).indepFun h).covariance_eq_zero
      (walkGaussian_eval_memLp v i) (walkGaussian_eval_memLp v j)

theorem walkGaussian_linear_cov {ι κ : Type*} [Fintype ι] [Fintype κ]
    (v : ℝ≥0) (B : κ → ι → ℝ) (i j : κ) :
    covariance (fun g => walkLinear B g i) (fun g => walkLinear B g j) (walkGaussian ι v) =
      (v : ℝ) * ∑ col, B i col * B j col := by
  classical
  simp_rw [walkLinear_apply]
  rw [covariance_fun_sum_fun_sum]
  · simp_rw [covariance_const_mul_left, covariance_const_mul_right, walkGaussian_eval_cov]
    calc
      _ = ∑ col, B i col * (B j col * (v : ℝ)) := by
        refine Finset.sum_congr rfl fun col _ => ?_
        rw [Finset.sum_eq_single col]
        · simp
        · intro col' _ hne
          simp [Ne.symm hne]
        · simp
      _ = _ := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun col _ => by ring
  · exact fun col => (walkGaussian_eval_memLp v col).const_mul _
  · exact fun col => (walkGaussian_eval_memLp v col).const_mul _

theorem walkGaussian_linear_var {ι κ : Type*} [Fintype ι] [Fintype κ]
    (v : ℝ≥0) (B : κ → ι → ℝ) (row : κ) :
    variance (fun g => walkLinear B g row) (walkGaussian ι v) =
      (v : ℝ) * ∑ col, B row col ^ 2 := by
  have hm : AEMeasurable (fun g : ι → ℝ => walkLinear B g row) (walkGaussian ι v) :=
    ((measurable_pi_apply row).comp (walkLinear B).continuous.measurable).aemeasurable
  rw [← covariance_self hm, walkGaussian_linear_cov]
  simp [pow_two]

end ForrWalk

open MeasureTheory ProbabilityTheory Finset
open scoped NNReal ENNReal

namespace ForrWalk

noncomputable def walkV (n : ℕ) : ℝ≥0 := (epsF n).toNNReal

noncomputable def walkDelta (n : ℕ) : ℝ := epsF n / Real.sqrt ((2 : ℝ) ^ n)

def walkSlack {n : ℕ} (x : Bits n → ℝ) (col : Bits n) : ℝ := 1 - |x col|

def walkMask {n : ℕ} (x : Bits n → ℝ) (row other : Bits n) : ℝ :=
  ∑ col, chi row col * chi other col * walkSlack x col ^ 2

def walkGood {n : ℕ} (x : Bits n → ℝ) : Prop :=
  (∀ row, |walkAx x row| ≤ 1 / 2) ∧
    (∀ row other, row ≠ other →
      |walkMask x row other| ≤ 25 * n * Real.sqrt ((2 : ℝ) ^ n))

noncomputable def walkB {n : ℕ} (x : Bits n → ℝ) : (Bits n ⊕ Bits n) → Bits n → ℝ := by
  classical
  exact Sum.elim (fun row col => if col = row then 1 else 0)
    (fun row col => 2 * walkA row col * walkSlack x col)

theorem walkV_coe {n : ℕ} (hn : 1 ≤ n) : (walkV n : ℝ) = epsF n :=
  Real.coe_toNNReal _ (walk_eps_pos hn).le

theorem walkV_pos {n : ℕ} (hn : 1 ≤ n) : 0 < walkV n := by
  have h : (0 : ℝ) < (walkV n : ℝ) := by rw [walkV_coe hn]; exact walk_eps_pos hn
  exact_mod_cast h

theorem walkDelta_pos {n : ℕ} (hn : 1 ≤ n) : 0 < walkDelta n :=
  div_pos (walk_eps_pos hn) (Real.sqrt_pos.2 (walk_pow_pos n))

theorem walkDelta_lt_one {n : ℕ} (hn : 1 ≤ n) : walkDelta n < 1 := by
  have hN : 1 ≤ (2 : ℝ) ^ n := one_le_pow₀ (by norm_num)
  have hroot : 1 ≤ Real.sqrt ((2 : ℝ) ^ n) := by simpa using Real.sqrt_le_sqrt hN
  unfold walkDelta
  rw [div_lt_one (Real.sqrt_pos.2 (walk_pow_pos n))]
  linarith [walk_eps_le hn]

theorem walk_log_card_bound {n : ℕ} (hn : 1 ≤ n) :
    (walkV n : ℝ) ≤ 1 / (8 * Real.log (Fintype.card (Bits n ⊕ Bits n) / walkDelta n)) := by
  rw [walkV_coe hn]
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hnpos : (0 : ℝ) < n := by linarith
  have hN := walk_pow_pos n
  have hN1 : 1 ≤ (2 : ℝ) ^ n := one_le_pow₀ (by norm_num)
  have hsize : (Fintype.card (Bits n ⊕ Bits n) : ℝ) = 2 * (2 : ℝ) ^ n := by
    simp [Fintype.card_sum, walk_card_bits, two_mul]
  have harg : 1 < (Fintype.card (Bits n ⊕ Bits n) : ℝ) / walkDelta n := by
    rw [lt_div_iff₀ (walkDelta_pos hn), one_mul, hsize]
    linarith [walkDelta_lt_one hn]
  have hlogpos := Real.log_pos harg
  have harg_eq : (Fintype.card (Bits n ⊕ Bits n) : ℝ) / walkDelta n =
      (200 * (n : ℝ)) * ((2 : ℝ) ^ n * Real.sqrt ((2 : ℝ) ^ n)) := by
    rw [hsize]
    unfold walkDelta epsF
    field_simp [(Real.sqrt_pos.2 hN).ne']
    <;> ring
  have hlog₂ : Real.log 2 ≤ 1 := by linarith [Real.log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 2)]
  have hlogN : Real.log ((2 : ℝ) ^ n) ≤ n := by
    rw [Real.log_pow]
    simpa using mul_le_mul_of_nonneg_left hlog₂ (Nat.cast_nonneg n)
  have hlog200 : Real.log 200 ≤ 8 := by
    calc
      Real.log 200 ≤ Real.log ((2 : ℝ) ^ (8 : ℕ)) :=
        Real.log_le_log (by norm_num) (by norm_num)
      _ ≤ 8 := by rw [Real.log_pow]; norm_num; linarith
  have hlogarg : Real.log (Fintype.card (Bits n ⊕ Bits n) / walkDelta n) ≤ 11 * n := by
    rw [harg_eq, Real.log_mul (by positivity : (200 * (n : ℝ)) ≠ 0) (by positivity),
      Real.log_mul (by norm_num : (200 : ℝ) ≠ 0) hnpos.ne',
      Real.log_mul hN.ne' (Real.sqrt_pos.2 hN).ne', Real.log_sqrt hN.le]
    linarith [Real.log_le_sub_one_of_pos hnpos]
  unfold epsF
  exact one_div_le_one_div_of_le (by positivity) (by linarith)

theorem walkB_inl {n : ℕ} (x : Bits n → ℝ) (row col : Bits n) :
    walkB x (.inl row) col = (if col = row then 1 else 0) := by
  classical
  rfl

theorem walkB_inr {n : ℕ} (x : Bits n → ℝ) (row col : Bits n) :
    walkB x (.inr row) col = 2 * walkA row col * walkSlack x col := rfl

theorem walkLinear_B_inl {n : ℕ} (x g : Bits n → ℝ) (row : Bits n) :
    walkLinear (walkB x) g (.inl row) = g row := by
  classical
  simp [walkLinear_apply, walkB_inl, ite_mul]

theorem walkLinear_B_inr {n : ℕ} (x g : Bits n → ℝ) (row : Bits n) :
    walkLinear (walkB x) g (.inr row) = 2 * walkAx (fun col => walkSlack x col * g col) row := by
  rw [walkLinear_apply, walkAx, Finset.mul_sum]
  exact Finset.sum_congr rfl fun col _ => by rw [walkB_inr]; ring

theorem walkSlack_range {n : ℕ} {x : Bits n → ℝ} (hx : ∀ col, |x col| ≤ 1) (col : Bits n) :
    walkSlack x col ∈ Set.Icc (0 : ℝ) 1 := by
  exact ⟨sub_nonneg.mpr (hx col), sub_le_self _ (abs_nonneg _)⟩

theorem walkB_var_le {n : ℕ} (hn : 1 ≤ n) (x : Bits n → ℝ) (hx : ∀ col, |x col| ≤ 1)
    (row : Bits n ⊕ Bits n) :
    variance (fun g => walkLinear (walkB x) g row) (walkGaussian (Bits n) (walkV n)) ≤ walkV n := by
  classical
  rw [walkGaussian_linear_var]
  suffices ∑ col, walkB x row col ^ 2 ≤ 1 by
    simpa using mul_le_mul_of_nonneg_left this (NNReal.coe_nonneg (walkV n))
  cases row with
  | inl row => simp [walkB_inl, apply_ite]
  | inr row =>
    calc
      _ ≤ ∑ col, 4 * walkA row col ^ 2 := by
        apply Finset.sum_le_sum
        intro col _
        rw [walkB_inr]
        have hslack : walkSlack x col ^ 2 ≤ 1 := by
          obtain ⟨hl, hu⟩ := walkSlack_range hx col
          nlinarith [mul_nonneg hl (sub_nonneg.mpr hu)]
        calc
          _ = (4 * walkA row col ^ 2) * walkSlack x col ^ 2 := by ring
          _ ≤ _ := by simpa using mul_le_mul_of_nonneg_left hslack (by positivity : 0 ≤ 4 * walkA row col ^ 2)
      _ = 4 * epsF n := by rw [← Finset.mul_sum, walk_sum_sq_A hn]
      _ ≤ _ := by linarith [walk_eps_le hn]

theorem walk_two_scale_le {n : ℕ} (hn : 1 ≤ n) :
    2 * walkScale n ≤ 1 / Real.sqrt ((2 : ℝ) ^ n) := by
  unfold walkScale
  rw [Real.sqrt_div (walk_eps_pos hn).le, ← mul_div_assoc,
    div_le_div_iff_of_pos_right (Real.sqrt_pos.2 (walk_pow_pos n))]
  have hsqrt : Real.sqrt (epsF n) ≤ 1 / 2 := by
    calc
      _ ≤ Real.sqrt ((1 / 2 : ℝ) ^ 2) := Real.sqrt_le_sqrt (by linarith [walk_eps_le hn])
      _ = _ := by rw [Real.sqrt_sq (by norm_num)]
  linarith

theorem walkB_cov_inl_inr {n : ℕ} (hn : 1 ≤ n) (x : Bits n → ℝ) (hx : ∀ col, |x col| ≤ 1)
    (row other : Bits n) :
    |covariance (fun g => walkLinear (walkB x) g (.inl row))
      (fun g => walkLinear (walkB x) g (.inr other)) (walkGaussian (Bits n) (walkV n))|
      ≤ walkDelta n := by
  classical
  rw [walkGaussian_linear_cov]
  simp only [walkB_inl, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  rw [walkB_inr, walkV_coe hn, abs_mul, abs_of_pos (walk_eps_pos hn),
    abs_mul, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2), walk_abs_A,
    abs_of_nonneg (walkSlack_range hx row).1, walkDelta]
  rw [show epsF n / Real.sqrt ((2 : ℝ) ^ n) = epsF n * (1 / Real.sqrt ((2 : ℝ) ^ n)) by ring]
  apply mul_le_mul_of_nonneg_left _ (walk_eps_pos hn).le
  calc
    _ ≤ (2 * walkScale n) * 1 :=
      mul_le_mul_of_nonneg_left (walkSlack_range hx row).2 (mul_nonneg (by norm_num) (Real.sqrt_nonneg _))
    _ ≤ _ := by rw [mul_one]; exact walk_two_scale_le hn

theorem walkB_cov_inr_inr {n : ℕ} (hn : 1 ≤ n) (x : Bits n → ℝ) (hg : walkGood x)
    {row other : Bits n} (hne : row ≠ other) :
    |covariance (fun g => walkLinear (walkB x) g (.inr row))
      (fun g => walkLinear (walkB x) g (.inr other)) (walkGaussian (Bits n) (walkV n))|
      ≤ walkDelta n := by
  rw [walkGaussian_linear_cov]
  have hsum : (∑ col, walkB x (.inr row) col * walkB x (.inr other) col) =
      (4 * (epsF n / (2 : ℝ) ^ n)) * walkMask x row other := by
    rw [walkMask, Finset.mul_sum, ← walk_scale_sq hn]
    exact Finset.sum_congr rfl fun col _ => by rw [walkB_inr, walkB_inr, walkA, walkA]; ring
  rw [hsum, walkV_coe hn, abs_mul, abs_mul, abs_of_pos (walk_eps_pos hn),
    abs_of_nonneg (by positivity [walk_eps_pos hn, walk_pow_pos n] : 0 ≤ 4 * (epsF n / (2 : ℝ) ^ n)),
    walkDelta]
  have hN := walk_pow_pos n
  have hn' : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  calc
    _ ≤ epsF n * (4 * (epsF n / (2 : ℝ) ^ n) * (25 * n * Real.sqrt ((2 : ℝ) ^ n))) := by
      apply mul_le_mul_of_nonneg_left _ (walk_eps_pos hn).le
      exact mul_le_mul_of_nonneg_left (hg.2 row other hne)
        (mul_nonneg (by norm_num) (div_nonneg (walk_eps_pos hn).le hN.le))
    _ = _ := by
      have hfactor : 4 * (epsF n / (2 : ℝ) ^ n) * (25 * n * Real.sqrt ((2 : ℝ) ^ n)) =
          Real.sqrt ((2 : ℝ) ^ n) / (2 : ℝ) ^ n := by
        unfold epsF
        field_simp [hN.ne', hn'.ne'] <;> ring
      rw [hfactor, Real.sqrt_div_self, div_eq_mul_inv]

theorem walkB_cov_le {n : ℕ} (hn : 1 ≤ n) (x : Bits n → ℝ) (hx : ∀ col, |x col| ≤ 1)
    (hg : walkGood x) (row other : Bits n ⊕ Bits n) (hne : row ≠ other) :
    |covariance (fun g => walkLinear (walkB x) g row)
      (fun g => walkLinear (walkB x) g other) (walkGaussian (Bits n) (walkV n))| ≤ walkDelta n := by
  classical
  cases row with
  | inl row =>
    cases other with
    | inl other =>
      have h : row ≠ other := fun heq => hne (congrArg Sum.inl heq)
      simp only [walkLinear_B_inl, walkGaussian_eval_cov, h, if_false, abs_zero]
      exact (walkDelta_pos hn).le
    | inr other => exact walkB_cov_inl_inr hn x hx row other
  | inr row =>
    cases other with
    | inl other => rw [covariance_comm]; exact walkB_cov_inl_inr hn x hx other row
    | inr other => exact walkB_cov_inr_inr hn x hg (fun heq => hne (congrArg Sum.inr heq))

theorem walkGaussian_linear_tail {ι κ : Type*} [Fintype ι] [Fintype κ] (hGT : gaussianTailProp)
    {v : ℝ≥0} (hv : 0 < v) (B : κ → ι → ℝ) (row : κ)
    (hvar : variance (fun g => walkLinear B g row) (walkGaussian ι v) ≤ v) :
    (walkGaussian ι v).real {g | 1 < |walkLinear B g row|} ≤ 2 * Real.exp (-1 / (2 * v)) := by
  let Z := fun g : ι → ℝ => walkLinear B g row
  have hm : Measurable Z := (measurable_pi_apply row).comp (walkLinear B).continuous.measurable
  have hmeas : MeasurableSet {x : ℝ | 1 < |x|} := measurableSet_lt measurable_const measurable_abs
  have hZ : HasGaussianLaw Z (walkGaussian ι v) :=
    (walkGaussian_linear_law v B).map_fun (ContinuousLinearMap.proj (R := ℝ) row)
  let vZ : ℝ≥0 := (variance Z (walkGaussian ι v)).toNNReal
  have he : (walkGaussian ι v).map Z = gaussianReal 0 vZ := by
    rw [hZ.isGaussian_map.eq_gaussianReal, variance_id_map hm.aemeasurable,
      integral_map hm.aemeasurable measurable_id.aestronglyMeasurable]
    exact congrArg (fun mean => gaussianReal mean vZ) (walkGaussian_linear_mean v B row)
  have hmeasure : (walkGaussian ι v).real {g | 1 < |walkLinear B g row|} =
      (gaussianReal 0 vZ).real {x | 1 < |x|} := by
    rw [← he, measureReal_def, measureReal_def, Measure.map_apply hm hmeas]
    rfl
  rw [hmeasure]
  by_cases hvZ : vZ = 0
  · rw [hvZ, gaussianReal_zero_var]
    simpa [measureReal_def, Measure.dirac_apply' _ hmeas] using
      (Real.exp_nonneg (-1 / (2 * (v : ℝ))))
  · have hvZpos : 0 < vZ := pos_of_ne_zero hvZ
    have hvZpos' : (0 : ℝ) < vZ := by exact_mod_cast hvZpos
    have hv' : (0 : ℝ) < v := by exact_mod_cast hv
    have hvZle : (vZ : ℝ) ≤ v := by
      change (↑((variance Z (walkGaussian ι v)).toNNReal) : ℝ) ≤ v
      rw [Real.coe_toNNReal _ (variance_nonneg _ _)]
      exact hvar
    have hsub : (gaussianReal 0 vZ).real {x : ℝ | 1 < |x|} ≤
        (gaussianReal 0 vZ).real {x : ℝ | 1 ≤ |x|} :=
      measureReal_mono (fun x h => show 1 ≤ |x| from le_of_lt (show 1 < |x| from h))
    calc
      _ ≤ (gaussianReal 0 vZ).real {x | 1 ≤ |x|} := hsub
      _ ≤ 2 * Real.exp (-1 / (2 * vZ)) := by
        have hh := hGT.1 vZ hvZpos 1 (by norm_num)
        have hh' := ENNReal.toReal_mono ENNReal.ofReal_ne_top hh
        rw [ENNReal.toReal_ofReal (by positivity)] at hh'
        simpa only [measureReal_def, one_pow] using hh'
      _ ≤ _ := by
        apply mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (by norm_num)
        rw [neg_div, neg_div, neg_le_neg_iff]
        exact one_div_le_one_div_of_le (by positivity) (mul_le_mul_of_nonneg_left hvZle (by norm_num))

end ForrWalk

open MeasureTheory ProbabilityTheory
open scoped NNReal BigOperators

namespace ForrWalk.Concentration

variable {Ω ι : Type*} [MeasurableSpace Ω] {μ : Measure Ω}

noncomputable def hoeffdingParam (s : Finset ι) (w a b : ι → ℝ) : ℝ≥0 :=
  ∑ i ∈ s, NNReal.mk (w i ^ 2) (sq_nonneg (w i)) * (‖b i - a i‖₊ / 2) ^ 2

theorem coe_hoeffdingParam (s : Finset ι) (w a b : ι → ℝ) :
    (hoeffdingParam s w a b : ℝ) = ∑ i ∈ s, (w i * (b i - a i) / 2) ^ 2 := by
  rw [hoeffdingParam, NNReal.coe_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  simp only [NNReal.coe_mul, NNReal.coe_pow, NNReal.coe_div, NNReal.coe_ofNat,
    NNReal.coe_mk, coe_nnnorm, Real.norm_eq_abs]
  calc
    _ = w i ^ 2 * |b i - a i| ^ 2 / 4 := by ring
    _ = _ := by rw [sq_abs]; ring

theorem hasSubgaussianMGF_weightedSum
    {X : ι → Ω → ℝ} (hIndep : iIndepFun X μ)
    (hMeas : ∀ i, AEMeasurable (X i) μ)
    (s : Finset ι) (w a b : ι → ℝ)
    (hBound : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (a i) (b i)) :
    HasSubgaussianMGF
      (fun ω ↦ (∑ i ∈ s, w i * X i ω) - ∑ i ∈ s, w i * ∫ x, X i x ∂μ)
      (hoeffdingParam s w a b) μ := by
  letI : IsProbabilityMeasure μ := hIndep.isProbabilityMeasure
  have hWeightedIndep :
      iIndepFun (fun i ω ↦ w i * (X i ω - ∫ x, X i x ∂μ)) μ :=
    hIndep.comp (fun i x ↦ w i * (x - ∫ y, X i y ∂μ)) (by fun_prop)
  have hSum := HasSubgaussianMGF.sum_of_iIndepFun hWeightedIndep (s := s)
    (fun i hi ↦
      (hasSubgaussianMGF_of_mem_Icc (hMeas i) (hBound i hi)).const_mul (w i))
  simpa only [hoeffdingParam, NNReal.mk, mul_sub, Finset.sum_sub_distrib] using hSum

theorem measureReal_abs_ge_of_hasSubgaussianMGF {Z : Ω → ℝ} {v : ℝ≥0}
    [IsFiniteMeasure μ] (hZ : HasSubgaussianMGF Z v μ) {u : ℝ} (hu : 0 ≤ u) :
    μ.real {ω | u ≤ |Z ω|} ≤ 2 * Real.exp (-(u ^ 2) / (2 * v)) := by
  have hEvent :
      {ω | u ≤ |Z ω|} = {ω | u ≤ Z ω} ∪ {ω | u ≤ -Z ω} := by
    ext ω
    simp only [Set.mem_ofPred_eq, Set.mem_union, abs_eq_max_neg, le_max_iff]
  rw [hEvent]
  calc
    _ ≤ μ.real {ω | u ≤ Z ω} + μ.real {ω | u ≤ -Z ω} :=
      measureReal_union_le _ _
    _ ≤ Real.exp (-(u ^ 2) / (2 * v)) + Real.exp (-(u ^ 2) / (2 * v)) :=
      add_le_add (hZ.measure_ge_le hu) (hZ.neg.measure_ge_le hu)
    _ = _ := (two_mul _).symm

theorem measureReal_abs_weightedSum_sub_mean_ge
    {X : ι → Ω → ℝ} (hIndep : iIndepFun X μ)
    (hMeas : ∀ i, AEMeasurable (X i) μ)
    (s : Finset ι) (w a b : ι → ℝ)
    (hBound : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (a i) (b i))
    {u : ℝ} (hu : 0 ≤ u) :
    μ.real {ω | u ≤ |(∑ i ∈ s, w i * X i ω) - ∑ i ∈ s, w i * ∫ x, X i x ∂μ|} ≤
      2 * Real.exp (-(u ^ 2) / (2 * ∑ i ∈ s, (w i * (b i - a i) / 2) ^ 2)) := by
  letI : IsProbabilityMeasure μ := hIndep.isProbabilityMeasure
  simpa only [coe_hoeffdingParam] using
    measureReal_abs_ge_of_hasSubgaussianMGF
      (hasSubgaussianMGF_weightedSum hIndep hMeas s w a b hBound) hu

theorem measureReal_abs_weightedSum_ge
    {X : ι → Ω → ℝ} (hIndep : iIndepFun X μ)
    (hMeas : ∀ i, AEMeasurable (X i) μ)
    (s : Finset ι) (w a b : ι → ℝ)
    (hBound : ∀ i ∈ s, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (a i) (b i))
    (hMean : (∑ i ∈ s, w i * ∫ x, X i x ∂μ) = 0)
    {u : ℝ} (hu : 0 ≤ u) :
    μ.real {ω | u ≤ |∑ i ∈ s, w i * X i ω|} ≤
      2 * Real.exp (-(u ^ 2) / (2 * ∑ i ∈ s, (w i * (b i - a i) / 2) ^ 2)) := by
  simpa only [hMean, sub_zero] using
    measureReal_abs_weightedSum_sub_mean_ge hIndep hMeas s w a b hBound hu

theorem measureReal_exists_le_card_mul {J : Type*} [Fintype J] [IsFiniteMeasure μ]
    (E : J → Set Ω) {p : ℝ} (hE : ∀ j, μ.real (E j) ≤ p) :
    μ.real {ω | ∃ j, ω ∈ E j} ≤ (Fintype.card J : ℝ) * p := by
  have hEvent : {ω | ∃ j, ω ∈ E j} = ⋃ j, E j := by
    ext ω
    simp
  rw [hEvent]
  calc
    _ ≤ ∑ j, μ.real (E j) := measureReal_iUnion_fintype_le E
    _ ≤ ∑ _ : J, p := Finset.sum_le_sum (fun j _ ↦ hE j)
    _ = _ := by simp

end ForrWalk.Concentration

open MeasureTheory ProbabilityTheory
open scoped BigOperators

namespace ForrWalk

def walkSlackSq (x : ℝ) : ℝ := (1 - |x|) ^ 2

def walkWalshMask {n : ℕ} (x : Bits n → ℝ) (j k : Bits n) : ℝ :=
  ∑ i, chi j i * chi k i * walkSlackSq (x i)

noncomputable def walkMaskCutoff (n : ℕ) : ℝ :=
  25 * (n : ℝ) * Real.sqrt ((2 : ℝ) ^ n)

def walkGoodHistory (n : ℕ) : Set (Bits n → ℝ) :=
  {x | (∀ j, |walkAx x j| ≤ 1 / 2) ∧
       ∀ j k, j ≠ k → |walkWalshMask x j k| ≤ walkMaskCutoff n}

private theorem measurable_walkSlackSq : Measurable walkSlackSq := by
  unfold walkSlackSq
  fun_prop

theorem measurableSet_walkGoodHistory (n : ℕ) : MeasurableSet (walkGoodHistory n) := by
  simp only [walkGoodHistory, Set.ofPred_and, Set.ofPred_forall]
  refine (MeasurableSet.iInter (fun j ↦ ?_)).inter
    (MeasurableSet.iInter (fun j ↦
      MeasurableSet.iInter (fun k ↦ MeasurableSet.iInter (fun _ ↦ ?_))))
  · apply measurableSet_le _ measurable_const
    unfold walkAx
    fun_prop
  · apply measurableSet_le _ measurable_const
    unfold walkWalshMask walkSlackSq
    fun_prop

noncomputable abbrev walkProductLaw {n : ℕ} (ν : Measure ℝ) : Measure (Bits n → ℝ) :=
  Measure.pi (fun _ : Bits n ↦ ν)

section Probability

variable {n : ℕ} {ν : Measure ℝ} [IsProbabilityMeasure ν]

private theorem walk_pi_eval {j : Bits n} :
    MeasurePreserving (fun x : Bits n → ℝ ↦ x j) (walkProductLaw ν) ν :=
  measurePreserving_eval (fun _ : Bits n ↦ ν) j

private theorem walk_pi_bound (hBound : ∀ᵐ r ∂ν, r ∈ Set.Icc (-1 : ℝ) 1) (j : Bits n) :
    ∀ᵐ x ∂(walkProductLaw ν), x j ∈ Set.Icc (-1 : ℝ) 1 :=
  (walk_pi_eval (ν := ν) (j := j)).quasiMeasurePreserving.ae hBound

private theorem walk_pi_integral (f : ℝ → ℝ) (hf : Measurable f) (j : Bits n) :
    ∫ x, f (x j) ∂(walkProductLaw ν) = ∫ r, f r ∂ν := by
  have hev := walk_pi_eval (ν := ν) (j := j)
  simpa only [hev.map_eq] using
    (integral_map (μ := walkProductLaw ν) (f := f)
      hev.measurable.aemeasurable hf.aestronglyMeasurable).symm

theorem measureReal_walkAx_bad_row (hn : 1 ≤ n)
    (hBound : ∀ᵐ r ∂ν, r ∈ Set.Icc (-1 : ℝ) 1) (hMean : ∫ r, r ∂ν = 0)
    (j : Bits n) :
    (walkProductLaw ν).real {x | (1 / 2 : ℝ) < |walkAx x j|} ≤
      2 * Real.exp (-12 * (n : ℝ)) := by
  have hIndep : iIndepFun (fun (i : Bits n) (x : Bits n → ℝ) ↦ x i) (walkProductLaw ν) :=
    iIndepFun_pi (X := fun _ : Bits n ↦ id) (fun _ ↦ measurable_id.aemeasurable)
  have hCoord (i : Bits n) : ∫ x, x i ∂(walkProductLaw ν) = 0 :=
    (walk_pi_integral id measurable_id i).trans hMean
  have hCenter : (∑ i : Bits n, walkA j i * ∫ x, x i ∂(walkProductLaw ν)) = 0 := by
    simp only [hCoord, mul_zero, Finset.sum_const_zero]
  have hTail := Concentration.measureReal_abs_weightedSum_ge hIndep
    (fun i ↦ (measurable_pi_apply i).aemeasurable) Finset.univ
    (walkA j) (fun _ ↦ -1) (fun _ ↦ 1) (fun i _ ↦ walk_pi_bound hBound i)
    hCenter (u := (1 / 2 : ℝ)) (by norm_num)
  have hParam : (∑ i : Bits n, (walkA j i * (1 - (-1)) / 2) ^ 2) = epsF n := by
    calc
      _ = ∑ i : Bits n, walkA j i ^ 2 := Finset.sum_congr rfl fun i _ ↦ by ring
      _ = _ := walk_sum_sq_A hn j
  rw [hParam] at hTail
  have hn0 : (n : ℝ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
  have hExponent : -((1 / 2 : ℝ) ^ 2) / (2 * epsF n) = -(25 / 2) * (n : ℝ) := by
    unfold epsF
    field_simp [hn0] <;> ring
  calc
    (walkProductLaw ν).real {x | (1 / 2 : ℝ) < |walkAx x j|} ≤
        (walkProductLaw ν).real {x | (1 / 2 : ℝ) ≤ |walkAx x j|} :=
      measureReal_mono (by
        intro x hx
        change (1 / 2 : ℝ) < |walkAx x j| at hx
        change (1 / 2 : ℝ) ≤ |walkAx x j|
        exact hx.le)
    _ ≤ 2 * Real.exp (-((1 / 2 : ℝ) ^ 2) / (2 * epsF n)) := hTail
    _ ≤ 2 * Real.exp (-12 * (n : ℝ)) := by
      rw [hExponent]
      refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (by norm_num)
      linarith [Nat.cast_nonneg (α := ℝ) n]

theorem measureReal_walkWalshMask_bad_pair (hn : 1 ≤ n)
    (hBound : ∀ᵐ r ∂ν, r ∈ Set.Icc (-1 : ℝ) 1) {j k : Bits n} (hjk : j ≠ k) :
    (walkProductLaw ν).real {x | walkMaskCutoff n < |walkWalshMask x j k|} ≤
      2 * Real.exp (-12 * (n : ℝ)) := by
  let w : Bits n → ℝ := fun i ↦ chi j i * chi k i
  have hIndep :
      iIndepFun (fun (i : Bits n) (x : Bits n → ℝ) ↦ walkSlackSq (x i)) (walkProductLaw ν) :=
    iIndepFun_pi (X := fun _ : Bits n ↦ walkSlackSq)
      (fun _ ↦ measurable_walkSlackSq.aemeasurable)
  have hBounds (i : Bits n) : ∀ᵐ x ∂(walkProductLaw ν), walkSlackSq (x i) ∈ Set.Icc 0 1 := by
    filter_upwards [walk_pi_bound hBound i] with x hx
    have habs : |x i| ≤ 1 := abs_le.mpr hx
    change (1 - |x i|) ^ 2 ∈ Set.Icc 0 1
    refine ⟨sq_nonneg _, ?_⟩
    calc
      (1 - |x i|) ^ 2 ≤ 1 ^ 2 := pow_le_pow_left₀ (sub_nonneg.mpr habs) (by linarith [abs_nonneg (x i)]) _
      _ = _ := by norm_num
  have hCenter : (∑ i : Bits n, w i * ∫ x, walkSlackSq (x i) ∂(walkProductLaw ν)) = 0 := by
    simp_rw [walk_pi_integral walkSlackSq measurable_walkSlackSq]
    rw [← Finset.sum_mul]
    change (∑ i : Bits n, chi j i * chi k i) * _ = 0
    rw [walk_sum_chi_mul hjk, zero_mul]
  have hTail := Concentration.measureReal_abs_weightedSum_ge hIndep
    (fun i ↦ (measurable_walkSlackSq.comp (measurable_pi_apply i)).aemeasurable)
    Finset.univ w (fun _ ↦ 0) (fun _ ↦ 1) (fun i _ ↦ hBounds i) hCenter
    (u := walkMaskCutoff n) (by unfold walkMaskCutoff; positivity)
  have hParam : (∑ i : Bits n, (w i * (1 - 0) / 2) ^ 2) = (2 : ℝ) ^ n / 4 := by
    calc
      _ = ∑ _ : Bits n, (1 / 4 : ℝ) := Finset.sum_congr rfl fun i _ ↦ by
        have hw : w i ^ 2 = 1 := by simp [w, mul_pow, walk_sq_chi]
        calc
          _ = w i ^ 2 / 4 := by ring
          _ = _ := by rw [hw]
      _ = _ := by simp [nsmul_eq_mul, div_eq_mul_inv]
  rw [hParam] at hTail
  have hExponent :
      -(walkMaskCutoff n ^ 2) / (2 * ((2 : ℝ) ^ n / 4)) = -1250 * (n : ℝ) ^ 2 := by
    unfold walkMaskCutoff
    rw [mul_pow, Real.sq_sqrt (walk_pow_pos n).le]
    field_simp [(walk_pow_pos n).ne'] <;> ring
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  calc
    (walkProductLaw ν).real {x | walkMaskCutoff n < |walkWalshMask x j k|} ≤
        (walkProductLaw ν).real {x | walkMaskCutoff n ≤ |walkWalshMask x j k|} :=
      measureReal_mono (by
        intro x hx
        change walkMaskCutoff n < |walkWalshMask x j k| at hx
        change walkMaskCutoff n ≤ |walkWalshMask x j k|
        exact hx.le)
    _ ≤ 2 * Real.exp (-(walkMaskCutoff n ^ 2) / (2 * ((2 : ℝ) ^ n / 4))) := hTail
    _ ≤ 2 * Real.exp (-12 * (n : ℝ)) := by
      rw [hExponent]
      refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (by norm_num)
      nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) n) (sub_nonneg.mpr hn')]

theorem measureReal_walkAx_bad (hn : 1 ≤ n)
    (hBound : ∀ᵐ r ∂ν, r ∈ Set.Icc (-1 : ℝ) 1) (hMean : ∫ r, r ∂ν = 0) :
    (walkProductLaw ν).real {x : Bits n → ℝ | ∃ j, (1 / 2 : ℝ) < |walkAx x j|} ≤
      2 * (2 : ℝ) ^ n * Real.exp (-12 * (n : ℝ)) := by
  have h := Concentration.measureReal_exists_le_card_mul
    (μ := walkProductLaw (n := n) ν) (fun j ↦ {x | (1 / 2 : ℝ) < |walkAx x j|})
    (measureReal_walkAx_bad_row hn hBound hMean)
  simpa only [Set.mem_ofPred_eq, walk_card_bits, Nat.cast_pow, Nat.cast_ofNat, mul_assoc,
    mul_left_comm] using h

theorem measureReal_walkWalshMask_bad (hn : 1 ≤ n)
    (hBound : ∀ᵐ r ∂ν, r ∈ Set.Icc (-1 : ℝ) 1) :
    (walkProductLaw ν).real
        {x : Bits n → ℝ | ∃ j k, j ≠ k ∧ walkMaskCutoff n < |walkWalshMask x j k|} ≤
      2 * ((2 : ℝ) ^ n) ^ 2 * Real.exp (-12 * (n : ℝ)) := by
  have hBoundPair (p : Bits n × Bits n) :
      (walkProductLaw ν).real
          {x | p.1 ≠ p.2 ∧ walkMaskCutoff n < |walkWalshMask x p.1 p.2|} ≤
        2 * Real.exp (-12 * (n : ℝ)) := by
    by_cases h : p.1 = p.2
    · simp [h, Real.exp_nonneg]
    · have hEvent :
          {x : Bits n → ℝ | p.1 ≠ p.2 ∧ walkMaskCutoff n < |walkWalshMask x p.1 p.2|} =
            {x | walkMaskCutoff n < |walkWalshMask x p.1 p.2|} :=
        Set.ext (fun _ ↦ ⟨And.right, fun hTail ↦ ⟨h, hTail⟩⟩)
      rw [hEvent]
      exact measureReal_walkWalshMask_bad_pair hn hBound h
  have h := Concentration.measureReal_exists_le_card_mul
    (μ := walkProductLaw (n := n) ν)
    (fun p : Bits n × Bits n ↦ {x | p.1 ≠ p.2 ∧ walkMaskCutoff n < |walkWalshMask x p.1 p.2|})
    hBoundPair
  simpa only [Set.mem_ofPred_eq, Prod.exists, Fintype.card_prod, walk_card_bits, Nat.cast_mul,
    Nat.cast_pow, Nat.cast_ofNat, pow_two, mul_assoc, mul_left_comm] using h

theorem measureReal_walkGoodHistory_compl (hn : 1 ≤ n)
    (hBound : ∀ᵐ r ∂ν, r ∈ Set.Icc (-1 : ℝ) 1) (hMean : ∫ r, r ∂ν = 0) :
    (walkProductLaw ν).real (walkGoodHistory n)ᶜ ≤
      2 * (2 : ℝ) ^ n * Real.exp (-12 * (n : ℝ)) +
        2 * ((2 : ℝ) ^ n) ^ 2 * Real.exp (-12 * (n : ℝ)) := by
  classical
  have hEvent :
      (walkGoodHistory n)ᶜ =
        {x | ∃ j, (1 / 2 : ℝ) < |walkAx x j|} ∪
        {x | ∃ j k, j ≠ k ∧ walkMaskCutoff n < |walkWalshMask x j k|} := by
    ext x
    change (¬ ((∀ j, |walkAx x j| ≤ 1 / 2) ∧
        ∀ j k, j ≠ k → |walkWalshMask x j k| ≤ walkMaskCutoff n)) ↔
      (∃ j, (1 / 2 : ℝ) < |walkAx x j|) ∨
        ∃ j k, j ≠ k ∧ walkMaskCutoff n < |walkWalshMask x j k|
    rw [not_and_or]
    simp only [not_forall, not_le, exists_prop]
  rw [hEvent]
  exact (measureReal_union_le _ _).trans
    (add_le_add (measureReal_walkAx_bad hn hBound hMean) (measureReal_walkWalshMask_bad hn hBound))

end Probability

end ForrWalk

namespace ForrWalk

noncomputable def affineRestrProb (x s : ℝ) : Option Bool → ℝ
  | none => s
  | some false => (1 - s + x) / 2
  | some true => (1 - s - x) / 2

noncomputable def affineRestrWeight {κ : Type*} [Fintype κ] (x s : κ → ℝ)
    (ρ : κ → Option Bool) : ℝ :=
  ∏ i, affineRestrProb (x i) (s i) (ρ i)

theorem affineRestrProb_nonneg (x s : ℝ) (hs : 0 ≤ s) (h : |x| + s ≤ 1)
    (o : Option Bool) : 0 ≤ affineRestrProb x s o := by
  cases o with
  | none => exact hs
  | some b =>
    cases b <;> simp only [affineRestrProb] <;> linarith [le_abs_self x, neg_le_abs x]

theorem affineRestrWeight_nonneg {κ : Type*} [Fintype κ] (x s : κ → ℝ)
    (hs : ∀ i, 0 ≤ s i) (h : ∀ i, |x i| + s i ≤ 1) (ρ : κ → Option Bool) :
    0 ≤ affineRestrWeight x s ρ := by
  exact Finset.prod_nonneg fun i _ => affineRestrProb_nonneg _ _ (hs i) (h i) _

theorem sum_affineRestrProb_eq_one (x s : ℝ) :
    (∑ o : Option Bool, affineRestrProb x s o) = 1 := by
  rw [Fintype.sum_option, Fintype.sum_bool]
  simp only [affineRestrProb]
  ring

private theorem affineRestrProb_mean {κ : Type*} (x s : ℝ) (w : κ → ℝ) (i : κ) :
    (∑ o : Option Bool, affineRestrProb x s o * restr (fun _ => o) w i) =
      x + s * w i := by
  rw [Fintype.sum_option, Fintype.sum_bool]
  simp [affineRestrProb, restr, sgnVal]
  ring

private theorem sum_affineRestrWeight_prod {κ : Type*} [Fintype κ] [DecidableEq κ]
    (x s w : κ → ℝ) (S : Finset κ) :
    (∑ ρ : κ → Option Bool, affineRestrWeight x s ρ * ∏ i ∈ S, restr ρ w i) =
      ∏ i ∈ S, (x i + s i * w i) := by
  let f : κ → Option Bool → ℝ := fun i o =>
    affineRestrProb (x i) (s i) o *
      (if i ∈ S then restr (fun _ => o) w i else 1)
  calc
    _ = ∑ ρ : κ → Option Bool, ∏ i, f i (ρ i) := by
      refine Finset.sum_congr rfl fun ρ _ => ?_
      simp only [f, Finset.prod_mul_distrib, Finset.prod_ite_mem_eq, affineRestrWeight, restr]
    _ = ∏ i, ∑ o : Option Bool, f i o := by
      simpa only [Fintype.piFinset_univ] using
        Finset.sum_prod_piFinset (Finset.univ : Finset (Option Bool)) f
    _ = ∏ i ∈ S, (x i + s i * w i) := by
      rw [← Finset.prod_ite_mem_eq S (fun i => x i + s i * w i)]
      refine Finset.prod_congr rfl fun i _ => ?_
      by_cases hi : i ∈ S
      · simpa only [f, if_pos hi] using affineRestrProb_mean (x i) (s i) w i
      · simpa only [f, if_neg hi, mul_one] using sum_affineRestrProb_eq_one (x i) (s i)

theorem sum_affineRestrWeight_eq_one {κ : Type*} [Fintype κ] [DecidableEq κ]
    (x s : κ → ℝ) :
    (∑ ρ : κ → Option Bool, affineRestrWeight x s ρ) = 1 := by
  simpa using sum_affineRestrWeight_prod x s (0 : κ → ℝ) ∅

theorem mlEval_affine_eq_sum_restr {κ : Type*} [Fintype κ] [DecidableEq κ]
    (c : Finset κ → ℝ) (x s w : κ → ℝ) :
    mlEval c (fun i => x i + s i * w i) =
      ∑ ρ : κ → Option Bool, affineRestrWeight x s ρ * mlEval c (restr ρ w) := by
  unfold mlEval
  calc
    _ = ∑ S : Finset κ, c S *
        (∑ ρ : κ → Option Bool, affineRestrWeight x s ρ * ∏ i ∈ S, restr ρ w i) := by
      refine Finset.sum_congr rfl fun S _ => ?_
      rw [sum_affineRestrWeight_prod]
    _ = _ := by
      simp only [Finset.mul_sum]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun ρ _ => Finset.sum_congr rfl fun S _ => ?_
      ring

def restrCoeffs {κ : Type*} [Fintype κ] [DecidableEq κ]
    (c : Finset κ → ℝ) (ρ : κ → Option Bool) (S : Finset κ) : ℝ :=
  ∑ T : Finset κ, if T.filter (fun i => ρ i = none) = S then
    c T * ∏ i ∈ T.filter (fun i => ρ i ≠ none), restr ρ (0 : κ → ℝ) i
  else 0

@[simp]
theorem mlEval_restrCoeffs {κ : Type*} [Fintype κ] [DecidableEq κ]
    (c : Finset κ → ℝ) (ρ : κ → Option Bool) (w : κ → ℝ) :
    mlEval (restrCoeffs c ρ) w = mlEval c (restr ρ w) := by
  have hprod (T : Finset κ) :
      (∏ i ∈ T.filter (fun i => ρ i ≠ none), restr ρ (0 : κ → ℝ) i) *
        (∏ i ∈ T.filter (fun i => ρ i = none), w i) = ∏ i ∈ T, restr ρ w i := by
    rw [← Finset.prod_filter_not_mul_prod_filter T (fun i => ρ i = none) (restr ρ w)]
    congr 1
    · refine Finset.prod_congr rfl fun i hi => ?_
      have h := (Finset.mem_filter.mp hi).2
      cases he : ρ i with
      | none => exact (h he).elim
      | some b => simp [restr, he]
    · refine Finset.prod_congr rfl fun i hi => ?_
      simp [restr, (Finset.mem_filter.mp hi).2]
  unfold mlEval restrCoeffs
  simp only [Finset.sum_mul, ite_mul, zero_mul]
  rw [Finset.sum_comm]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true, mul_assoc, hprod]

theorem mlEval_restrCoeffs_eq_comp {κ : Type*} [Fintype κ] [DecidableEq κ]
    (c : Finset κ → ℝ) (ρ : κ → Option Bool) :
    mlEval (restrCoeffs c ρ) = mlEval c ∘ restr ρ :=
  funext (mlEval_restrCoeffs c ρ)

def restrComp {κ : Type*} (ρ η : κ → Option Bool) : κ → Option Bool :=
  fun i => match ρ i with | some b => some b | none => η i

@[simp]
theorem restr_restr {κ : Type*} (ρ η : κ → Option Bool) (w : κ → ℝ) :
    restr ρ (restr η w) = restr (restrComp ρ η) w := by
  funext i
  cases h : ρ i <;> simp [restrComp, restr, h]

theorem mlEval_restrCoeffs_isBoolean {κ : Type*} [Fintype κ] [DecidableEq κ]
    (c : Finset κ → ℝ)
    (hBool : ∀ z : κ → Bool,
      mlEval c (fun i => sgnVal (z i)) = 1 ∨ mlEval c (fun i => sgnVal (z i)) = -1)
    (ρ : κ → Option Bool) (w : κ → Bool) :
    mlEval (restrCoeffs c ρ) (fun i => sgnVal (w i)) = 1 ∨
      mlEval (restrCoeffs c ρ) (fun i => sgnVal (w i)) = -1 := by
  let v : κ → Bool := fun i => (ρ i).getD (w i)
  have hv : restr ρ (fun i => sgnVal (w i)) = fun i => sgnVal (v i) := by
    funext i
    cases h : ρ i <;> simp [restr, v, h]
  simpa only [mlEval_restrCoeffs, hv] using hBool v

theorem fourierMass2_restrCoeffs_le {κ : Type*} [Fintype κ] [DecidableEq κ]
    (c : Finset κ → ℝ) (t : ℝ)
    (hL12 : ∀ θ : κ → Option Bool, fourierMass2 (fun z => mlEval c (restr θ z)) ≤ t)
    (ρ η : κ → Option Bool) :
    fourierMass2 (fun z => mlEval (restrCoeffs c ρ) (restr η z)) ≤ t := by
  simpa only [mlEval_restrCoeffs, restr_restr] using hL12 (restrComp ρ η)

end ForrWalk

namespace ForrWalk

private theorem sum_prod_mul_monomial {ι : Type*} [Fintype ι] [DecidableEq ι]
    {α : ι → Type*} [∀ i, Fintype (α i)]
    (w x : ∀ i, α i → ℝ) (hw : ∀ i, ∑ a, w i a = 1) (S : Finset ι) :
    (∑ a : ∀ i, α i, (∏ i, w i (a i)) * ∏ i ∈ S, x i (a i)) =
      ∏ i ∈ S, ∑ a, w i a * x i a := by
  classical
  calc
    _ = ∑ a : ∀ i, α i, ∏ i, w i (a i) * (if i ∈ S then x i (a i) else 1) := by
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Finset.prod_mul_distrib, Fintype.prod_extend_by_one]
    _ = ∏ i, ∑ a, w i a * (if i ∈ S then x i a else 1) :=
      (Fintype.prod_sum (κ := α) (fun i a => w i a * (if i ∈ S then x i a else 1))).symm
    _ = ∏ i, if i ∈ S then (∑ a, w i a * x i a) else 1 := by
      refine Finset.prod_congr rfl fun i _ => ?_
      by_cases hi : i ∈ S <;> simp [hi, hw i]
    _ = _ := Fintype.prod_extend_by_one S _

private theorem sum_prod_mul_sum_monomials {ι τ : Type*} [Fintype ι] [DecidableEq ι] [Fintype τ]
    {α : ι → Type*} [∀ i, Fintype (α i)]
    (w x : ∀ i, α i → ℝ) (hw : ∀ i, ∑ a, w i a = 1)
    (d : τ → ℝ) (support : τ → Finset ι) :
    (∑ a : ∀ i, α i, (∏ i, w i (a i)) * ∑ j, d j * ∏ i ∈ support j, x i (a i)) =
      ∑ j, d j * ∏ i ∈ support j, ∑ a, w i a * x i a := by
  calc
    _ = ∑ j, d j * (∑ a : ∀ i, α i, (∏ i, w i (a i)) * ∏ i ∈ support j, x i (a i)) := by
      simp_rw [Finset.mul_sum]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun j _ =>
        Finset.sum_congr rfl fun a _ => mul_left_comm _ _ _
    _ = _ := by simp_rw [sum_prod_mul_monomial w x hw]

theorem sum_prod_mul_mlEval {ι : Type*} [Fintype ι] [DecidableEq ι]
    {α : ι → Type*} [∀ i, Fintype (α i)] (c : Finset ι → ℝ)
    (w x : ∀ i, α i → ℝ) (hw : ∀ i, ∑ a, w i a = 1) :
    (∑ a : ∀ i, α i, (∏ i, w i (a i)) * mlEval c (fun i => x i (a i))) =
      mlEval c (fun i => ∑ a, w i a * x i a) :=
  sum_prod_mul_sum_monomials w x hw c id

theorem sum_prod_mul_mlEval_sum_elim {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]
    {α : κ → Type*} [∀ i, Fintype (α i)] (c : Finset (ι ⊕ κ) → ℝ) (u : ι → ℝ)
    (w x : ∀ i, α i → ℝ) (hw : ∀ i, ∑ a, w i a = 1) :
    (∑ a : ∀ i, α i, (∏ i, w i (a i)) * mlEval c (Sum.elim u (fun i => x i (a i)))) =
      mlEval c (Sum.elim u (fun i => ∑ a, w i a * x i a)) := by
  simp only [mlEval, Finset.prod_sum_eq_prod_toLeft_mul_prod_toRight,
    Sum.elim_inl, Sum.elim_inr, ← mul_assoc]
  exact sum_prod_mul_sum_monomials w x hw (fun S => c S * ∏ i ∈ S.toLeft, u i)
    Finset.toRight

noncomputable def roundingWeight (x : ℝ) (b : Bool) : ℝ := (1 + sgnVal b * x) / 2

theorem sum_roundingWeight (x : ℝ) : ∑ b : Bool, roundingWeight x b = 1 := by
  simp [roundingWeight, sgnVal]
  ring

theorem sum_roundingWeight_mul_sgnVal (x : ℝ) :
    ∑ b : Bool, roundingWeight x b * sgnVal b = x := by
  simp [roundingWeight, sgnVal]
  ring

theorem sum_roundingWeight_mul_mlEval {ι : Type*} [Fintype ι] [DecidableEq ι]
    (c : Finset ι → ℝ) (x : ι → ℝ) :
    (∑ z : ι → Bool, (∏ i, roundingWeight (x i) (z i)) *
      mlEval c (fun i => sgnVal (z i))) = mlEval c x := by
  simpa only [sum_roundingWeight_mul_sgnVal] using
    (sum_prod_mul_mlEval (α := fun _ => Bool) c (fun i => roundingWeight (x i))
      (fun _ b => sgnVal b) (fun i => sum_roundingWeight (x i)))

theorem forrExp_mlEval {n : ℕ} (c : Finset (Bits n ⊕ Bits n) → ℝ) :
    forrExp (mlEval c) =
      (∑ f : Bits n → Bool,
        mlEval c (Sum.elim (fun i => sgnVal (f i)) (biasF (fun i => sgnVal (f i))))) /
          2 ^ (2 ^ n) := by
  unfold forrExp
  congr 1
  refine Finset.sum_congr rfl fun f _ => ?_
  have h := sum_prod_mul_mlEval_sum_elim (α := fun _ => Bool) c (fun i => sgnVal (f i))
    (fun i => roundingWeight (biasF (fun j => sgnVal (f j)) i))
    (fun _ b => sgnVal b) (fun i => sum_roundingWeight _)
  simp only [sum_roundingWeight_mul_sgnVal] at h
  simpa only [forrWt, roundingWeight] using h

theorem unifExp_mlEval {n : ℕ} (c : Finset (Bits n ⊕ Bits n) → ℝ) :
    unifExp (mlEval c) = mlEval c 0 := by
  have hcard : Fintype.card (Bits n ⊕ Bits n) = 2 * 2 ^ n := by
    simp [Bits, Fintype.card_sum, two_mul]
  have hweight (z : (Bits n ⊕ Bits n) → Bool) :
      (∏ i, roundingWeight ((0 : Bits n ⊕ Bits n → ℝ) i) (z i)) =
        ((2 : ℝ) ^ (2 * 2 ^ n))⁻¹ := by
    simp only [Pi.zero_apply, roundingWeight, mul_zero, add_zero, Finset.prod_const,
      Finset.card_univ, hcard, one_div, inv_pow]
  rw [← sum_roundingWeight_mul_mlEval c 0]
  unfold unifExp
  simp_rw [hweight]
  rw [← Finset.mul_sum, div_eq_mul_inv, mul_comm]

theorem roundingWeight_nonneg (x : ℝ) (hx : |x| ≤ 1) (b : Bool) :
    0 ≤ roundingWeight x b := by
  have hx' := abs_le.mp hx
  cases b <;> simp [roundingWeight, sgnVal] <;> linarith [hx'.1, hx'.2]

theorem sum_prod_roundingWeight {ι : Type*} [Fintype ι] [DecidableEq ι] (x : ι → ℝ) :
    ∑ z : ι → Bool, ∏ i, roundingWeight (x i) (z i) = 1 := by
  classical
  rw [← Fintype.prod_sum (κ := fun _ : ι => Bool)]
  simp only [sum_roundingWeight, Finset.prod_const_one]

theorem sum_prod_roundingWeight_mul_coord {ι : Type*} [Fintype ι] [DecidableEq ι]
    (x : ι → ℝ) (i : ι) (f : Bool → ℝ) :
    (∑ z : ι → Bool, (∏ j, roundingWeight (x j) (z j)) * f (z i)) =
      ∑ b : Bool, roundingWeight (x i) b * f b := by
  simpa only [Finset.prod_singleton] using
    (sum_prod_mul_monomial (α := fun _ => Bool) (fun j => roundingWeight (x j))
      (fun _ => f) (fun j => sum_roundingWeight (x j)) {i})

theorem sum_roundingWeight_mul_abs_sub (x : ℝ) (hx : |x| ≤ 1) :
    ∑ b : Bool, roundingWeight x b * |sgnVal b - x| = 1 - x ^ 2 := by
  have hx' := abs_le.mp hx
  simp only [Fintype.sum_bool, roundingWeight, sgnVal, Bool.false_eq_true, ↓reduceIte,
    abs_of_nonpos (sub_nonpos.mpr hx'.1), abs_of_nonneg (sub_nonneg.mpr hx'.2)]
  ring

theorem sum_prod_roundingWeight_mul_sum_abs_sub {ι : Type*} [Fintype ι] [DecidableEq ι]
    (x : ι → ℝ) (hx : ∀ i, |x i| ≤ 1) :
    (∑ z : ι → Bool, (∏ i, roundingWeight (x i) (z i)) *
      (∑ i, |sgnVal (z i) - x i|)) = ∑ i, (1 - x i ^ 2) := by
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  exact (sum_prod_roundingWeight_mul_coord x i (fun b => |sgnVal b - x i|)).trans
    (sum_roundingWeight_mul_abs_sub (x i) (hx i))

theorem abs_mlEval_le_one {ι : Type*} [Fintype ι] (c : Finset ι → ℝ)
    (hBool : ∀ z : ι → Bool,
      mlEval c (fun i => sgnVal (z i)) = 1 ∨ mlEval c (fun i => sgnVal (z i)) = -1)
    (x : ι → ℝ) (hx : ∀ i, |x i| ≤ 1) :
    |mlEval c x| ≤ 1 := by
  classical
  rw [← sum_roundingWeight_mul_mlEval c x]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  rw [← sum_prod_roundingWeight x]
  refine Finset.sum_le_sum fun z _ => ?_
  have hw : 0 ≤ ∏ i, roundingWeight (x i) (z i) :=
    Finset.prod_nonneg fun i _ => roundingWeight_nonneg (x i) (hx i) (z i)
  have hvalue : |mlEval c (fun i => sgnVal (z i))| = 1 := by
    rcases hBool z with h | h <;> simp [h]
  rw [abs_mul, abs_of_nonneg hw, hvalue, mul_one]

private theorem mlEval_update_affine {ι : Type*} [Fintype ι] [DecidableEq ι]
    (c : Finset ι → ℝ) (x : ι → ℝ) (i : ι) (a : ℝ) :
    mlEval c (Function.update x i a) =
      (1 + a) / 2 * mlEval c (Function.update x i 1) +
        (1 - a) / 2 * mlEval c (Function.update x i (-1)) := by
  simp only [mlEval, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun S _ => ?_
  by_cases hi : i ∈ S
  · have hprod (r : ℝ) : (∏ j ∈ S, Function.update x i r j) =
        r * ∏ j ∈ S.erase i, x j := by
      rw [← Finset.mul_prod_erase S _ hi, Function.update_self]
      congr 1
      exact Finset.prod_congr rfl fun j hj =>
        Function.update_of_ne (Finset.ne_of_mem_erase hj) _ _
    simp_rw [hprod]
    ring
  · have hprod (r : ℝ) : (∏ j ∈ S, Function.update x i r j) = ∏ j ∈ S, x j := by
      refine Finset.prod_congr rfl fun j hj => Function.update_of_ne ?_ _ _
      rintro rfl
      exact hi hj
    simp_rw [hprod]
    ring

private theorem mlEval_update_lipschitz {ι : Type*} [Fintype ι] [DecidableEq ι]
    (c : Finset ι → ℝ)
    (hBool : ∀ z : ι → Bool,
      mlEval c (fun i => sgnVal (z i)) = 1 ∨ mlEval c (fun i => sgnVal (z i)) = -1)
    (x : ι → ℝ) (hx : ∀ i, |x i| ≤ 1) (i : ι) (a b : ℝ) :
    |mlEval c (Function.update x i a) - mlEval c (Function.update x i b)| ≤ |a - b| := by
  have hEndpoint (r : ℝ) (hr : |r| ≤ 1) : |mlEval c (Function.update x i r)| ≤ 1 := by
    refine abs_mlEval_le_one c hBool _ fun j => ?_
    by_cases h : j = i
    · subst j
      simpa only [Function.update_self] using hr
    · simpa only [Function.update_of_ne h] using hx j
  let upper := mlEval c (Function.update x i 1)
  let lower := mlEval c (Function.update x i (-1))
  have hDiff : |upper - lower| ≤ 2 := by
    have hTriangle : |upper - lower| ≤ |upper| + |lower| := by
      simpa using (abs_sub_le upper 0 lower)
    have hUpper : |upper| ≤ 1 := hEndpoint 1 (by norm_num)
    have hLower : |lower| ≤ 1 := hEndpoint (-1) (by norm_num)
    linarith
  have hSlope : |(upper - lower) / 2| ≤ 1 := by
    rw [abs_div, abs_of_nonneg (by norm_num : 0 ≤ (2 : ℝ))]
    linarith
  have hSub : mlEval c (Function.update x i a) - mlEval c (Function.update x i b) =
      (a - b) * ((upper - lower) / 2) := by
    rw [mlEval_update_affine c x i a, mlEval_update_affine c x i b]
    change (1 + a) / 2 * upper + (1 - a) / 2 * lower -
      ((1 + b) / 2 * upper + (1 - b) / 2 * lower) = _
    ring
  rw [hSub, abs_mul]
  exact mul_le_of_le_one_right (abs_nonneg _) hSlope

theorem abs_mlEval_sub_le_sum_abs_sub {ι : Type*} [Fintype ι] (c : Finset ι → ℝ)
    (hBool : ∀ z : ι → Bool,
      mlEval c (fun i => sgnVal (z i)) = 1 ∨ mlEval c (fun i => sgnVal (z i)) = -1)
    (z w : ι → ℝ) (hz : ∀ i, |z i| ≤ 1) (hw : ∀ i, |w i| ≤ 1) :
    |mlEval c z - mlEval c w| ≤ ∑ i, |z i - w i| := by
  classical
  have hpartial (S : Finset ι) :
      |mlEval c z - mlEval c (S.piecewise w z)| ≤ ∑ i ∈ S, |z i - w i| := by
    induction S using Finset.induction_on with
    | empty => simp
    | @insert i S hi ih =>
      let v := S.piecewise w z
      have hv : ∀ j, |v j| ≤ 1 := fun j =>
        S.piecewise_cases w z (fun a => |a| ≤ 1) (hw j) (hz j)
      have hvi : v i = z i := S.piecewise_eq_of_notMem w z hi
      have hstep :
          |mlEval c v - mlEval c (Function.update v i (w i))| ≤ |z i - w i| := by
        have h := mlEval_update_lipschitz c hBool v hv i (v i) (w i)
        rwa [Function.update_eq_self, hvi] at h
      rw [Finset.sum_insert hi, Finset.piecewise_insert]
      exact (abs_sub_le _ (mlEval c v) _).trans ((add_le_add ih hstep).trans (add_comm _ _).le)
  simpa only [Finset.piecewise_univ] using hpartial Finset.univ

end ForrWalk

open MeasureTheory ProbabilityTheory
open scoped NNReal

namespace ForrWalk

def walkUpdate (x g : ℝ) : ℝ := x + (1 - |x|) * trnc g

private theorem walkProcess_continuous_trnc : Continuous trnc := by
  unfold trnc
  fun_prop

theorem walkUpdate_measurable : Measurable (fun p : ℝ × ℝ => walkUpdate p.1 p.2) := by
  have ht := walkProcess_continuous_trnc.measurable
  exact measurable_fst.add
    ((measurable_const.sub measurable_fst.abs).mul (ht.comp measurable_snd))

theorem walkUpdate_mem {x : ℝ} (hx : |x| ≤ 1) (g : ℝ) : |walkUpdate x g| ≤ 1 := by
  have hg : |trnc g| ≤ 1 := by
    apply abs_le.mpr
    exact ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩
  unfold walkUpdate
  calc
    |x + (1 - |x|) * trnc g| ≤ |x| + |(1 - |x|) * trnc g| := abs_add_le _ _
    _ ≤ |x| + (1 - |x|) * 1 := by
      rw [abs_mul, abs_of_nonneg (sub_nonneg.mpr hx)]
      exact add_le_add le_rfl (mul_le_mul_of_nonneg_left hg (sub_nonneg.mpr hx))
    _ = 1 := by ring

noncomputable def walkLaw (v : ℝ≥0) : ℕ → Measure ℝ
  | 0 => Measure.dirac 0
  | k + 1 => ((walkLaw v k).prod (gaussianReal 0 v)).map
      (fun p : ℝ × ℝ => walkUpdate p.1 p.2)

instance walkLaw_probability (v : ℝ≥0) (k : ℕ) : IsProbabilityMeasure (walkLaw v k) := by
  induction k with
  | zero =>
    rw [walkLaw]
    infer_instance
  | succ k ih =>
    letI := ih
    rw [walkLaw]
    exact Measure.isProbabilityMeasure_map walkUpdate_measurable.aemeasurable

theorem walkLaw_ae_mem (v : ℝ≥0) (k : ℕ) : ∀ᵐ x ∂walkLaw v k, |x| ≤ 1 := by
  have hcube : MeasurableSet {x : ℝ | |x| ≤ 1} :=
    measurableSet_le measurable_id.abs measurable_const
  induction k with
  | zero =>
    change ∀ᵐ x ∂Measure.dirac (0 : ℝ), |x| ≤ 1
    exact (ae_dirac_iff hcube).mpr (by norm_num)
  | succ k ih =>
    rw [walkLaw, ae_map_iff walkUpdate_measurable.aemeasurable hcube]
    have hp : MeasurableSet {p : ℝ × ℝ | |walkUpdate p.1 p.2| ≤ 1} :=
      measurableSet_le walkUpdate_measurable.abs measurable_const
    apply (Measure.ae_prod_iff_ae_ae hp).mpr
    filter_upwards [ih] with x hx
    exact Filter.Eventually.of_forall (walkUpdate_mem hx)

noncomputable def jointWalkLaw (ι : Type*) [Fintype ι] (v : ℝ≥0) (k : ℕ) :
    Measure (ι → ℝ) := Measure.pi fun _ => walkLaw v k

instance jointWalkLaw_probability (ι : Type*) [Fintype ι] (v : ℝ≥0) (k : ℕ) :
    IsProbabilityMeasure (jointWalkLaw ι v k) := by
  unfold jointWalkLaw
  infer_instance

theorem jointWalkLaw_ae_mem (ι : Type*) [Fintype ι] (v : ℝ≥0) (k : ℕ) :
    ∀ᵐ x ∂jointWalkLaw ι v k, ∀ i, |x i| ≤ 1 := by
  apply Filter.eventually_all.mpr
  intro i
  exact (Measure.tendsto_eval_ae_ae (μ := fun _ : ι => walkLaw v k) (i := i)).eventually
    (walkLaw_ae_mem v k)

theorem jointWalkLaw_eval (ι : Type*) [Fintype ι] (v : ℝ≥0) (k : ℕ) (i : ι) :
    MeasurePreserving (fun x : ι → ℝ => x i) (jointWalkLaw ι v k) (walkLaw v k) :=
  measurePreserving_eval (fun _ : ι => walkLaw v k) i

theorem jointWalkLaw_zero (ι : Type*) [Fintype ι] (v : ℝ≥0) :
    jointWalkLaw ι v 0 = Measure.dirac (0 : ι → ℝ) := by
  classical
  unfold jointWalkLaw
  apply Measure.pi_eq
  intro s hs
  simp only [walkLaw]
  by_cases h : ∀ i, (0 : ℝ) ∈ s i
  · have hz : (0 : ι → ℝ) ∈ Set.univ.pi s := by simpa [Set.mem_pi] using h
    rw [Measure.dirac_apply_of_mem hz]
    simp [h]
  · have hz : (0 : ι → ℝ) ∉ Set.univ.pi s := by simpa [Set.mem_pi] using h
    rw [Measure.dirac_apply' _ (MeasurableSet.univ_pi hs), Set.indicator_of_notMem hz]
    obtain ⟨i, hi⟩ := not_forall.mp h
    apply (Finset.prod_eq_zero (Finset.mem_univ i) _).symm
    rw [Measure.dirac_apply' _ (hs i), Set.indicator_of_notMem hi]

def jointWalkUpdate {ι : Type*} (x g : ι → ℝ) : ι → ℝ := fun i => walkUpdate (x i) (g i)

theorem jointWalkUpdate_measurable {ι : Type*} :
    Measurable (fun p : (ι → ℝ) × (ι → ℝ) => jointWalkUpdate p.1 p.2) := by
  apply measurable_pi_lambda
  intro i
  have hp : Measurable (fun p : (ι → ℝ) × (ι → ℝ) => (p.1 i, p.2 i)) :=
    ((measurable_pi_apply i).comp measurable_fst).prodMk
      ((measurable_pi_apply i).comp measurable_snd)
  exact walkUpdate_measurable.comp hp

theorem jointWalkUpdate_mem {ι : Type*} {x : ι → ℝ} (hx : ∀ i, |x i| ≤ 1) (g : ι → ℝ) :
    ∀ i, |jointWalkUpdate x g i| ≤ 1 := fun i => walkUpdate_mem (hx i) (g i)

theorem jointWalkLaw_succ (ι : Type*) [Fintype ι] (v : ℝ≥0) (k : ℕ) :
    ((jointWalkLaw ι v k).prod (Measure.pi fun _ : ι => gaussianReal 0 v)).map
        (fun p => jointWalkUpdate p.1 p.2) = jointWalkLaw ι v (k + 1) := by
  have h := measurePreserving_arrowProdEquivProdArrow ℝ ℝ ι
    (fun _ => walkLaw v k) (fun _ => gaussianReal 0 v)
  change ((Measure.pi fun _ : ι => walkLaw v k).prod _).map _ = _
  rw [← h.map_eq, Measure.map_map jointWalkUpdate_measurable h.measurable]
  change (Measure.pi fun _ : ι => (walkLaw v k).prod (gaussianReal 0 v)).map
      (fun p i => walkUpdate (p i).1 (p i).2) =
    Measure.pi (fun _ : ι => ((walkLaw v k).prod (gaussianReal 0 v)).map
      (fun p => walkUpdate p.1 p.2))
  exact Measure.pi_map_pi (fun _ => walkUpdate_measurable.aemeasurable)

theorem walkLaw_integral_succ (v : ℝ≥0) (k : ℕ) {H : ℝ → ℝ} (hH : Measurable H)
    {M : ℝ} (hM : ∀ x, |x| ≤ 1 → |H x| ≤ M) :
    (∫ x, H x ∂walkLaw v (k + 1)) =
      ∫ x, (∫ g, H (walkUpdate x g) ∂gaussianReal 0 v) ∂walkLaw v k := by
  rw [walkLaw, integral_map walkUpdate_measurable.aemeasurable hH.aestronglyMeasurable]
  apply integral_prod
  apply Integrable.of_bound (hH.comp walkUpdate_measurable).aestronglyMeasurable M
  have hp : MeasurableSet {p : ℝ × ℝ | ‖H (walkUpdate p.1 p.2)‖ ≤ M} :=
    measurableSet_le (hH.comp walkUpdate_measurable).norm measurable_const
  apply (Measure.ae_prod_iff_ae_ae hp).mpr
  filter_upwards [walkLaw_ae_mem v k] with x hx
  exact Filter.Eventually.of_forall fun g => by
    change |H (walkUpdate x g)| ≤ M
    exact hM _ (walkUpdate_mem hx g)

theorem jointWalkLaw_integral_succ {ι : Type*} [Fintype ι] (v : ℝ≥0) (k : ℕ)
    {H : (ι → ℝ) → ℝ} (hH : Measurable H) {M : ℝ}
    (hM : ∀ x, (∀ i, |x i| ≤ 1) → |H x| ≤ M) :
    (∫ x, H x ∂jointWalkLaw ι v (k + 1)) =
      ∫ x, (∫ g, H (jointWalkUpdate x g) ∂(Measure.pi fun _ : ι => gaussianReal 0 v))
        ∂jointWalkLaw ι v k := by
  rw [← jointWalkLaw_succ, integral_map jointWalkUpdate_measurable.aemeasurable
    hH.aestronglyMeasurable]
  apply integral_prod
  apply Integrable.of_bound (hH.comp jointWalkUpdate_measurable).aestronglyMeasurable M
  have hp : MeasurableSet {p : (ι → ℝ) × (ι → ℝ) | ‖H (jointWalkUpdate p.1 p.2)‖ ≤ M} :=
    measurableSet_le (hH.comp jointWalkUpdate_measurable).norm measurable_const
  apply (Measure.ae_prod_iff_ae_ae hp).mpr
  filter_upwards [jointWalkLaw_ae_mem ι v k] with x hx
  exact Filter.Eventually.of_forall fun g => by
    change |H (jointWalkUpdate x g)| ≤ M
    exact hM _ (jointWalkUpdate_mem hx g)

theorem jointWalkLaw_integral_eval {ι : Type*} [Fintype ι] (v : ℝ≥0) (k : ℕ) (i : ι)
    {H : ℝ → ℝ} (hH : Measurable H) :
    (∫ x, H (x i) ∂jointWalkLaw ι v k) = ∫ x, H x ∂walkLaw v k := by
  let h := jointWalkLaw_eval ι v k i
  rw [← h.map_eq, integral_map h.measurable.aemeasurable hH.aestronglyMeasurable]

private theorem walkProcess_abs_integral_le_const {α : Type*} [MeasurableSpace α]
    {μ : Measure α} [IsProbabilityMeasure μ] {f : α → ℝ} {M : ℝ}
    (hM : ∀ x, |f x| ≤ M) : |∫ x, f x ∂μ| ≤ M := by
  calc
    |∫ x, f x ∂μ| ≤ ∫ x, |f x| ∂μ := abs_integral_le_integral_abs
    _ ≤ ∫ _ : α, M ∂μ := integral_mono_of_nonneg
      (Filter.Eventually.of_forall fun _ => abs_nonneg _) (integrable_const M)
      (Filter.Eventually.of_forall hM)
    _ = M := by simp

theorem walkLaw_integral_id_zero (v : ℝ≥0)
    (hv : (∫ g, trnc g ∂gaussianReal 0 v) = 0) (k : ℕ) :
    (∫ x, x ∂walkLaw v k) = 0 := by
  have hclip : Integrable trnc (gaussianReal 0 v) := by
    apply Integrable.of_bound walkProcess_continuous_trnc.measurable.aestronglyMeasurable 1
    exact Filter.Eventually.of_forall fun g => by
      simpa [walkUpdate, Real.norm_eq_abs] using walkUpdate_mem (x := 0) (by norm_num) g
  have hmean (x : ℝ) : (∫ g, walkUpdate x g ∂gaussianReal 0 v) = x := by
    unfold walkUpdate
    rw [integral_add (integrable_const _) (hclip.const_mul _), integral_const_mul, hv]
    simp
  induction k with
  | zero => simp [walkLaw]
  | succ k ih =>
    rw [walkLaw_integral_succ v k (H := fun x => x) measurable_id (M := 1) (fun _ hx => hx)]
    simpa only [hmean] using ih

theorem walkLaw_integral_le_pow (v : ℝ≥0) {H : ℝ → ℝ} (hH : Measurable H) {M q : ℝ}
    (hM : ∀ x, |x| ≤ 1 → |H x| ≤ M) (hq : 0 ≤ q)
    (hstep : ∀ x, |x| ≤ 1 →
      (∫ g, H (walkUpdate x g) ∂gaussianReal 0 v) ≤ q * H x) (k : ℕ) :
    (∫ x, H x ∂walkLaw v k) ≤ q ^ k * H 0 := by
  induction k with
  | zero => simp [walkLaw]
  | succ k ih =>
    let K : ℝ → ℝ := fun x => ∫ g, H (walkUpdate x g) ∂gaussianReal 0 v
    have hK : StronglyMeasurable K :=
      (hH.comp walkUpdate_measurable).stronglyMeasurable.integral_prod_right'
    have hIntK : Integrable K (walkLaw v k) := by
      apply Integrable.of_bound hK.aestronglyMeasurable M
      filter_upwards [walkLaw_ae_mem v k] with x hx
      rw [Real.norm_eq_abs]
      exact walkProcess_abs_integral_le_const (fun g => hM _ (walkUpdate_mem hx g))
    have hIntH : Integrable H (walkLaw v k) := by
      apply Integrable.of_bound hH.aestronglyMeasurable M
      filter_upwards [walkLaw_ae_mem v k] with x hx
      simpa only [Real.norm_eq_abs] using hM x hx
    rw [walkLaw_integral_succ v k hH hM]
    calc
      (∫ x, K x ∂walkLaw v k) ≤ ∫ x, q * H x ∂walkLaw v k := by
        apply integral_mono_ae hIntK (hIntH.const_mul q)
        filter_upwards [walkLaw_ae_mem v k] with x hx using hstep x hx
      _ = q * (∫ x, H x ∂walkLaw v k) := integral_const_mul q H
      _ ≤ q ^ (k + 1) * H 0 := by
        rw [pow_succ', mul_assoc]
        exact mul_le_mul_of_nonneg_left ih hq

theorem jointWalkLaw_step_error {ι : Type*} [Fintype ι] (v : ℝ≥0) (k : ℕ)
    {H : (ι → ℝ) → ℝ} (hH : Measurable H) {M : ℝ}
    (hM : ∀ x, (∀ i, |x i| ≤ 1) → |H x| ≤ M)
    {E : (ι → ℝ) → ℝ} (hE : Integrable E (jointWalkLaw ι v k))
    (hguard : ∀ᵐ x ∂jointWalkLaw ι v k,
      |(∫ g, H (jointWalkUpdate x g) ∂(Measure.pi fun _ : ι => gaussianReal 0 v)) - H x| ≤ E x) :
    |(∫ x, H x ∂jointWalkLaw ι v (k + 1)) - (∫ x, H x ∂jointWalkLaw ι v k)| ≤
      ∫ x, E x ∂jointWalkLaw ι v k := by
  let K : (ι → ℝ) → ℝ := fun x =>
    ∫ g, H (jointWalkUpdate x g) ∂(Measure.pi fun _ : ι => gaussianReal 0 v)
  have hK : StronglyMeasurable K :=
    (hH.comp jointWalkUpdate_measurable).stronglyMeasurable.integral_prod_right'
  have hIntK : Integrable K (jointWalkLaw ι v k) := by
    apply Integrable.of_bound hK.aestronglyMeasurable M
    filter_upwards [jointWalkLaw_ae_mem ι v k] with x hx
    rw [Real.norm_eq_abs]
    exact walkProcess_abs_integral_le_const (fun g => hM _ (jointWalkUpdate_mem hx g))
  have hIntH : Integrable H (jointWalkLaw ι v k) := by
    apply Integrable.of_bound hH.aestronglyMeasurable M
    filter_upwards [jointWalkLaw_ae_mem ι v k] with x hx
    simpa only [Real.norm_eq_abs] using hM x hx
  rw [jointWalkLaw_integral_succ v k hH hM, ← integral_sub hIntK hIntH]
  exact abs_integral_le_integral_abs.trans (integral_mono_ae (hIntK.sub hIntH).abs hE hguard)

theorem jointWalkLaw_step_error_of_bad {ι : Type*} [Fintype ι] (v : ℝ≥0) (k : ℕ)
    {H : (ι → ℝ) → ℝ} (hH : Measurable H) {M : ℝ}
    (hM : ∀ x, (∀ i, |x i| ≤ 1) → |H x| ≤ M)
    {bad : Set (ι → ℝ)} (hbad : MeasurableSet bad) {a : ℝ} (ha : 0 ≤ a)
    (hgood : ∀ x, (∀ i, |x i| ≤ 1) → x ∉ bad →
      |(∫ g, H (jointWalkUpdate x g) ∂(Measure.pi fun _ : ι => gaussianReal 0 v)) - H x| ≤ a) :
    |(∫ x, H x ∂jointWalkLaw ι v (k + 1)) - (∫ x, H x ∂jointWalkLaw ι v k)| ≤
      a + 2 * M * (jointWalkLaw ι v k).real bad := by
  let E : (ι → ℝ) → ℝ := fun x => a + bad.indicator (fun _ => 2 * M) x
  have hind : Integrable (bad.indicator (fun _ => 2 * M)) (jointWalkLaw ι v k) :=
    (integrable_const (2 * M)).indicator hbad
  have hE : Integrable E (jointWalkLaw ι v k) := (integrable_const a).add hind
  have hbound : (∫ x, E x ∂jointWalkLaw ι v k) =
      a + 2 * M * (jointWalkLaw ι v k).real bad := by
    dsimp [E]
    rw [integral_add (integrable_const a) hind, integral_indicator_const _ hbad]
    simp [smul_eq_mul, mul_comm ((jointWalkLaw ι v k).real bad)]
  rw [← hbound]
  apply jointWalkLaw_step_error v k hH hM hE
  filter_upwards [jointWalkLaw_ae_mem ι v k] with x hx
  by_cases hb : x ∈ bad
  · have hK : |∫ g, H (jointWalkUpdate x g) ∂(Measure.pi fun _ : ι => gaussianReal 0 v)| ≤ M :=
      walkProcess_abs_integral_le_const (fun g => hM _ (jointWalkUpdate_mem hx g))
    calc
      _ ≤ |(∫ g, H (jointWalkUpdate x g) ∂(Measure.pi fun _ : ι => gaussianReal 0 v))| +
          |H x| := by
        simpa only [sub_zero, zero_sub, abs_neg] using
          abs_sub_le (∫ g, H (jointWalkUpdate x g) ∂(Measure.pi fun _ : ι => gaussianReal 0 v)) 0 (H x)
      _ ≤ E x := by
        dsimp [E]
        rw [Set.indicator_of_mem hb]
        linarith [hM x hx]
  · simpa [E, Set.indicator_of_notMem hb] using hgood x hx hb

theorem jointWalkLaw_telescope_of_steps {ι : Type*} [Fintype ι] (v : ℝ≥0) (m : ℕ)
    {H : (ι → ℝ) → ℝ} (b : ℕ → ℝ)
    (hstep : ∀ k < m,
      |(∫ x, H x ∂jointWalkLaw ι v (k + 1)) - (∫ x, H x ∂jointWalkLaw ι v k)| ≤ b k) :
    |(∫ x, H x ∂jointWalkLaw ι v m) - H 0| ≤ ∑ k ∈ Finset.range m, b k := by
  induction m with
  | zero => simp [jointWalkLaw_zero]
  | succ m ih =>
    have hlast := hstep m (Nat.lt_succ_self m)
    have hprev := ih (fun k hk => hstep k (Nat.lt_succ_of_lt hk))
    rw [Finset.sum_range_succ]
    calc
      |(∫ x, H x ∂jointWalkLaw ι v (m + 1)) - H 0| ≤
          |(∫ x, H x ∂jointWalkLaw ι v (m + 1)) - (∫ x, H x ∂jointWalkLaw ι v m)| +
          |(∫ x, H x ∂jointWalkLaw ι v m) - H 0| := abs_sub_le _ _ _
      _ ≤ _ := (add_le_add hlast hprev).trans_eq (add_comm _ _)

theorem jointWalkLaw_telescope {ι : Type*} [Fintype ι] (v : ℝ≥0) (m : ℕ)
    {H : (ι → ℝ) → ℝ} (hH : Measurable H) {M : ℝ}
    (hM : ∀ x, (∀ i, |x i| ≤ 1) → |H x| ≤ M)
    (E : ℕ → (ι → ℝ) → ℝ) (b : ℕ → ℝ)
    (hE : ∀ k < m, Integrable (E k) (jointWalkLaw ι v k))
    (hguard : ∀ k < m, ∀ᵐ x ∂jointWalkLaw ι v k,
      |(∫ g, H (jointWalkUpdate x g) ∂(Measure.pi fun _ : ι => gaussianReal 0 v)) - H x| ≤ E k x)
    (hb : ∀ k < m, (∫ x, E k x ∂jointWalkLaw ι v k) ≤ b k) :
    |(∫ x, H x ∂jointWalkLaw ι v m) - H 0| ≤ ∑ k ∈ Finset.range m, b k := by
  apply jointWalkLaw_telescope_of_steps v m b
  intro k hk
  exact (jointWalkLaw_step_error v k hH hM (hE k hk) (hguard k hk)).trans (hb k hk)

end ForrWalk

open MeasureTheory ProbabilityTheory
open scoped NNReal

namespace ForrelationRoute

def clip (u : ℝ) : ℝ := max (-1) (min 1 u)

def step (x u : ℝ) : ℝ := x + (1 - |x|) * u

lemma clip_measurable : Measurable clip := by
  unfold clip
  fun_prop

lemma clip_mem (u : ℝ) : |clip u| ≤ 1 := by
  rw [abs_le]
  exact ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

lemma clip_eq_of_abs_le {u : ℝ} (hu : |u| ≤ 1) : clip u = u := by
  obtain ⟨hl, hr⟩ := abs_le.mp hu
  simp [clip, min_eq_right hr, max_eq_right hl]

lemma clip_neg (u : ℝ) : clip (-u) = -clip u := by
  by_cases hl : u < -1
  · rw [clip, clip, min_eq_right (by linarith : u ≤ 1), max_eq_left hl.le,
        min_eq_left (by linarith : 1 ≤ -u), max_eq_right (by norm_num : (-1 : ℝ) ≤ 1)]
    norm_num
  by_cases hr : 1 < u
  · rw [clip, clip, min_eq_right (by linarith : -u ≤ 1),
        max_eq_left (by linarith : -u ≤ -1), min_eq_left hr.le,
        max_eq_right (by norm_num : (-1 : ℝ) ≤ 1)]
  have hu : |u| ≤ 1 := abs_le.mpr ⟨le_of_not_gt hl, le_of_not_gt hr⟩
  rw [clip_eq_of_abs_le hu, clip_eq_of_abs_le (by simpa using hu)]

lemma step_mem {x u : ℝ} (hx : |x| ≤ 1) (hu : |u| ≤ 1) : |step x u| ≤ 1 := by
  have hs : 0 ≤ 1 - |x| := sub_nonneg.mpr hx
  calc
    |step x u| ≤ |x| + |(1 - |x|) * u| := abs_add_le _ _
    _ = |x| + (1 - |x|) * |u| := by rw [abs_mul, abs_of_nonneg hs]
    _ ≤ 1 := by
      have hm := mul_le_mul_of_nonneg_left hu hs
      linarith

lemma sqrt_one_sub_le {u : ℝ} (hu : |u| ≤ 1) :
    Real.sqrt (1 - u) ≤ 1 - u / 2 - u ^ 2 / 16 := by
  obtain ⟨hl, hr⟩ := abs_le.mp hu
  have hsq : u ^ 2 ≤ 1 := by
    nlinarith [mul_nonneg (show 0 ≤ 1 - u by linarith) (show 0 ≤ 1 + u by linarith)]
  have hnonneg : 0 ≤ 1 - u / 2 - u ^ 2 / 16 := by linarith
  have hbound : 1 - u ≤ (1 - u / 2 - u ^ 2 / 16) ^ 2 := by
    have hmul : 0 ≤ u ^ 2 * (1 / 8 + u / 16 + u ^ 2 / 256) :=
      mul_nonneg (sq_nonneg _) (by nlinarith [sq_nonneg u])
    linarith [show (1 - u / 2 - u ^ 2 / 16) ^ 2 =
      1 - u + u ^ 2 * (1 / 8 + u / 16 + u ^ 2 / 256) by ring]
  exact (Real.sqrt_le_iff).2 ⟨hnonneg, hbound⟩

noncomputable def direction (x : ℝ) : ℝ := if 0 ≤ x then 1 else -1

lemma direction_abs (x : ℝ) : |direction x| = 1 := by
  unfold direction
  split <;> norm_num

lemma direction_mul (x : ℝ) : direction x * x = |x| := by
  unfold direction
  split <;> rename_i h
  · rw [one_mul, abs_of_nonneg h]
  · rw [neg_one_mul, abs_of_neg (lt_of_not_ge h)]

lemma step_slack_bound {x u : ℝ} (hx : |x| ≤ 1) (hu : |u| ≤ 1) :
    Real.sqrt (1 - |step x u|) ≤
      Real.sqrt (1 - |x|) * (1 - direction x * u / 2 - u ^ 2 / 16) := by
  have hs : 0 ≤ 1 - |x| := sub_nonneg.mpr hx
  have hdu : |direction x * u| ≤ 1 := by simpa [abs_mul, direction_abs] using hu
  have hdir : direction x * step x u ≤ |step x u| := by
    unfold direction
    split
    · simpa using le_abs_self (step x u)
    · simpa using neg_le_abs (step x u)
  have hslack : 1 - |step x u| ≤ (1 - |x|) * (1 - direction x * u) := by
    calc
      1 - |step x u| ≤ 1 - direction x * step x u := by linarith
      _ = (1 - |x|) * (1 - direction x * u) := by
        unfold step
        rw [mul_add, direction_mul]
        ring
  have hsq : (direction x * u) ^ 2 = u ^ 2 := by
    unfold direction
    split <;> ring
  calc
    Real.sqrt (1 - |step x u|) ≤ Real.sqrt ((1 - |x|) * (1 - direction x * u)) :=
      Real.sqrt_le_sqrt hslack
    _ = Real.sqrt (1 - |x|) * Real.sqrt (1 - direction x * u) := Real.sqrt_mul hs _
    _ ≤ Real.sqrt (1 - |x|) * (1 - direction x * u / 2 - u ^ 2 / 16) := by
      apply mul_le_mul_of_nonneg_left _ (Real.sqrt_nonneg _)
      simpa only [hsq] using sqrt_one_sub_le hdu

lemma integrable_of_abs_le_const {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsFiniteMeasure μ] {f : Ω → ℝ} (hf : Measurable f) {M : ℝ}
    (hM : ∀ ω, |f ω| ≤ M) : Integrable f μ := by
  refine (integrable_const M).mono' hf.aestronglyMeasurable ?_
  exact ae_of_all _ (fun ω => by simpa [Real.norm_eq_abs] using hM ω)

lemma integral_slack_step {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {u : Ω → ℝ} (hu : Measurable u)
    (hub : ∀ ω, |u ω| ≤ 1) (hum : ∫ ω, u ω ∂μ = 0)
    {x m : ℝ} (hx : |x| ≤ 1) (hm : m ≤ ∫ ω, u ω ^ 2 ∂μ) :
    (∫ ω, Real.sqrt (1 - |step x (u ω)|) ∂μ) ≤
      (1 - m / 16) * Real.sqrt (1 - |x|) := by
  have hIntU := integrable_of_abs_le_const (μ := μ) hu hub
  have hIntU2 : Integrable (fun ω => u ω ^ 2) μ := by
    apply integrable_of_abs_le_const (hu.pow_const 2) (M := 1)
    intro ω
    rw [abs_of_nonneg (sq_nonneg _)]
    obtain ⟨hl, hr⟩ := abs_le.mp (hub ω)
    nlinarith [mul_nonneg (show 0 ≤ 1 - u ω by linarith) (show 0 ≤ 1 + u ω by linarith)]
  have hIntL : Integrable (fun ω => Real.sqrt (1 - |step x (u ω)|)) μ := by
    apply integrable_of_abs_le_const (M := 1) (by unfold step; fun_prop)
    intro ω
    rw [abs_of_nonneg (Real.sqrt_nonneg _)]
    exact (Real.sqrt_le_iff).2 ⟨zero_le_one, by
      simpa only [one_pow] using sub_le_self (1 : ℝ) (abs_nonneg (step x (u ω)))⟩
  have hIntLin : Integrable (fun ω => direction x * u ω / 2) μ :=
    (hIntU.const_mul _).div_const _
  have hIntQuad : Integrable (fun ω => u ω ^ 2 / 16) μ := hIntU2.div_const _
  have hIntConst : Integrable (fun _ : Ω => (1 : ℝ)) μ := integrable_const _
  have hIntDiff : Integrable (fun ω => 1 - direction x * u ω / 2) μ := hIntConst.sub hIntLin
  calc
    (∫ ω, Real.sqrt (1 - |step x (u ω)|) ∂μ) ≤
        ∫ ω, Real.sqrt (1 - |x|) * (1 - direction x * u ω / 2 - u ω ^ 2 / 16) ∂μ := by
      exact integral_mono hIntL (((hIntConst.sub hIntLin).sub hIntQuad).const_mul _)
        (fun ω => step_slack_bound hx (hub ω))
    _ = Real.sqrt (1 - |x|) * (1 - (∫ ω, u ω ^ 2 ∂μ) / 16) := by
      rw [integral_const_mul, integral_sub hIntDiff hIntQuad, integral_sub hIntConst hIntLin,
        integral_div 2 (fun ω => direction x * u ω), integral_div 16 (fun ω => u ω ^ 2),
        integral_const_mul, hum]
      simp
    _ ≤ (1 - m / 16) * Real.sqrt (1 - |x|) := by
      rw [mul_comm (1 - m / 16)]
      apply mul_le_mul_of_nonneg_left _ (Real.sqrt_nonneg _)
      linarith

lemma integral_clip_gaussian (v : ℝ≥0) : (∫ u, clip u ∂gaussianReal 0 v) = 0 := by
  have hmap := gaussianReal_map_neg (μ := 0) (v := v)
  rw [neg_zero] at hmap
  have heq : (∫ u, clip u ∂gaussianReal 0 v) = ∫ u, clip (-u) ∂gaussianReal 0 v := by
    conv_lhs => rw [← hmap]
    exact integral_map (by fun_prop) clip_measurable.aestronglyMeasurable
  simp_rw [clip_neg, integral_neg] at heq
  linarith

lemma gaussian_second_moment (v : ℝ≥0) : (∫ u, u ^ 2 ∂gaussianReal 0 v) = (v : ℝ) := by
  have h := variance_fun_id_gaussianReal (μ := 0) (v := v)
  have hm : AEMeasurable (fun x : ℝ => x) (gaussianReal 0 v) := measurable_id.aemeasurable
  rw [variance_eq_integral hm, integral_id_gaussianReal] at h
  simpa using h

lemma gaussian_tail_expression_le_half {v : ℝ} (hv : 0 < v) (hvsmall : v ≤ 1 / 100) :
    2 * v * (1 / Real.sqrt v + Real.sqrt v / 1) / Real.sqrt (2 * Real.pi) *
      Real.exp (-(1 ^ 2) / (2 * v)) ≤ v / 2 := by
  have hvs : 0 < Real.sqrt v := Real.sqrt_pos.2 hv
  have hvsq : Real.sqrt v ^ 2 = v := Real.sq_sqrt hv.le
  have hvsSmall : Real.sqrt v ≤ 1 / 10 := by
    apply (Real.sqrt_le_iff).2
    exact ⟨by norm_num, by norm_num; exact hvsmall⟩
  have hden : 1 ≤ Real.sqrt (2 * Real.pi) := by
    apply (Real.le_sqrt (by norm_num) (by positivity)).2
    linarith [Real.pi_gt_three]
  have hExp : Real.exp (-1 / (2 * v)) ≤ 2 * v := by
    have he : (1 / (2 * v)) ≤ Real.exp (1 / (2 * v)) := by
      linarith [Real.add_one_le_exp (1 / (2 * v))]
    rw [neg_div, Real.exp_neg]
    have hrec := (inv_le_inv₀ (Real.exp_pos _) (by positivity : 0 < 1 / (2 * v))).2 he
    simpa only [one_div, inv_inv] using hrec
  have hnonneg : 0 ≤ 2 * v * (1 / Real.sqrt v + Real.sqrt v) := by positivity
  have hm : v * (1 / Real.sqrt v) = Real.sqrt v := by
    field_simp
    nlinarith
  calc
    _ ≤ (2 * v * (1 / Real.sqrt v + Real.sqrt v)) * (2 * v) := by
      rw [div_one, one_pow]
      exact mul_le_mul (div_le_self hnonneg hden) hExp (Real.exp_nonneg _) hnonneg
    _ = 4 * (Real.sqrt v + v * Real.sqrt v) * v := by
      rw [mul_add, mul_assoc (2 : ℝ) v, hm]
      ring
    _ ≤ v / 2 := by
      have hmul : v * Real.sqrt v ≤ (1 / 100) * (1 / 10) :=
        mul_le_mul hvsmall hvsSmall hvs.le (by norm_num)
      calc
        _ ≤ (4 * ((1 / 10) + (1 / 100) * (1 / 10))) * v := by gcongr
        _ ≤ _ := by nlinarith

lemma gaussian_clip_second_moment {v : ℝ≥0} (hv : 0 < v) (hvsmall : (v : ℝ) ≤ 1 / 100)
    (hTail : ∫ u in {u : ℝ | 1 ≤ |u|}, u ^ 2 ∂gaussianReal 0 v ≤
      2 * (v : ℝ) * (1 / Real.sqrt (v : ℝ) + Real.sqrt (v : ℝ) / 1) /
        Real.sqrt (2 * Real.pi) * Real.exp (-(1 ^ 2) / (2 * (v : ℝ)))) :
    (v : ℝ) / 2 ≤ ∫ u, (clip u) ^ 2 ∂gaussianReal 0 v := by
  let A : Set ℝ := {u | 1 ≤ |u|}
  let μ := gaussianReal 0 v
  have hA : MeasurableSet A := measurableSet_le measurable_const (by fun_prop)
  have hInt : Integrable (fun u : ℝ => u ^ 2) μ := by
    simpa [μ, id] using (memLp_id_gaussianReal (μ := 0) (v := v) (2 : ℝ≥0)).integrable_sq
  have hIntClip : Integrable (fun u => (clip u) ^ 2) μ := by
    apply integrable_of_abs_le_const (clip_measurable.pow_const 2) (M := 1)
    intro u
    rw [abs_of_nonneg (sq_nonneg _)]
    obtain ⟨hl, hr⟩ := abs_le.mp (clip_mem u)
    nlinarith [mul_nonneg (show 0 ≤ 1 - clip u by linarith)
      (show 0 ≤ 1 + clip u by linarith)]
  have hEqual : (∫ u in Aᶜ, u ^ 2 ∂μ) = ∫ u in Aᶜ, (clip u) ^ 2 ∂μ := by
    apply integral_congr_ae
    filter_upwards [ae_restrict_mem hA.compl] with u hu
    have hlt : |u| < 1 := lt_of_not_ge (show ¬ 1 ≤ |u| from hu)
    rw [clip_eq_of_abs_le hlt.le]
  have hTailSmall : (∫ u in A, u ^ 2 ∂μ) ≤ (v : ℝ) / 2 :=
    hTail.trans (gaussian_tail_expression_le_half (by exact_mod_cast hv) hvsmall)
  have h1 : (∫ u in A, u ^ 2 ∂μ) + (∫ u in Aᶜ, u ^ 2 ∂μ) = (v : ℝ) :=
    (integral_add_compl hA hInt).trans (gaussian_second_moment v)
  have h2 : (∫ u in A, (clip u) ^ 2 ∂μ) + (∫ u in Aᶜ, (clip u) ^ 2 ∂μ) =
      ∫ u, (clip u) ^ 2 ∂μ := integral_add_compl hA hIntClip
  have h3 : 0 ≤ ∫ u in A, (clip u) ^ 2 ∂μ := integral_nonneg (fun u => sq_nonneg _)
  change (v : ℝ) / 2 ≤ ∫ u, (clip u) ^ 2 ∂μ
  linarith

lemma gaussian_unit_tail_le {w v : ℝ≥0} (_hv : 0 < v) (hwv : w ≤ v)
    (hTail : ∀ w : ℝ≥0, 0 < w →
      (gaussianReal 0 w) {u : ℝ | 1 ≤ |u|} ≤
        ENNReal.ofReal (2 * Real.exp (-1 / (2 * (w : ℝ))))) :
    (gaussianReal 0 w) {u : ℝ | 1 ≤ |u|} ≤
      ENNReal.ofReal (2 * Real.exp (-1 / (2 * (v : ℝ)))) := by
  by_cases hw : w = 0
  · rw [hw, gaussianReal_zero_var, Measure.dirac_apply' _ (measurableSet_le measurable_const (by fun_prop))]
    simp
  have hwp : 0 < w := pos_of_ne_zero hw
  refine (hTail w hwp).trans (ENNReal.ofReal_le_ofReal ?_)
  have hwR : 0 < (w : ℝ) := by exact_mod_cast hwp
  have hwvR : (w : ℝ) ≤ v := by exact_mod_cast hwv
  have hden : (2 : ℝ) * w ≤ 2 * v := by linarith
  have hrecip : 1 / (2 * (v : ℝ)) ≤ 1 / (2 * (w : ℝ)) :=
    one_div_le_one_div_of_le (by positivity) hden
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  apply Real.exp_le_exp.mpr
  simpa only [neg_div] using neg_le_neg hrecip

theorem gaussian_contraction {v : ℝ≥0} (hv : 0 < v) (hvsmall : (v : ℝ) ≤ 1 / 100)
    (hTail : ∫ u in {u : ℝ | 1 ≤ |u|}, u ^ 2 ∂gaussianReal 0 v ≤
      2 * (v : ℝ) * (1 / Real.sqrt (v : ℝ) + Real.sqrt (v : ℝ) / 1) /
        Real.sqrt (2 * Real.pi) * Real.exp (-(1 ^ 2) / (2 * (v : ℝ))))
    {x : ℝ} (hx : |x| ≤ 1) :
    (∫ u, Real.sqrt (1 - |step x (clip u)|) ∂gaussianReal 0 v) ≤
      (1 - (v : ℝ) / 32) * Real.sqrt (1 - |x|) := by
  simpa only [div_div, show (2 : ℝ) * 16 = 32 by norm_num] using
    integral_slack_step clip_measurable clip_mem (integral_clip_gaussian v)
      hx (gaussian_clip_second_moment hv hvsmall hTail)

end ForrelationRoute

namespace ForrelationRoute

def walkSize (n : ℕ) : ℝ := 2 ^ n

noncomputable def walkEps (n : ℕ) : ℝ := 1 / (100 * (n : ℝ))

noncomputable def walkDelta (n : ℕ) : ℝ := walkEps n / Real.sqrt (walkSize n)

def walkSteps (n : ℕ) : ℕ := 19200 * n ^ 2

noncomputable def walkStepError (n : ℕ) : ℝ :=
  8 * walkSize n * Real.exp (-50 * (n : ℝ)) +
    4 * (walkSize n + walkSize n ^ 2) * Real.exp (-12 * (n : ℝ))

noncomputable def walkTerminalFactor (n : ℕ) : ℝ :=
  2 * walkSize n * (1 + walkSize n * Real.sqrt (walkEps n / walkSize n))

lemma one_le_walkSize (n : ℕ) : 1 ≤ walkSize n := by
  exact one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2)

lemma walkSize_pos (n : ℕ) : 0 < walkSize n := lt_of_lt_of_le zero_lt_one (one_le_walkSize n)

lemma nat_le_walkSize (n : ℕ) : (n : ℝ) ≤ walkSize n := by
  induction n with
  | zero => simp [walkSize]
  | succ n ih =>
    rw [Nat.cast_succ, walkSize, pow_succ]
    change (n : ℝ) + 1 ≤ walkSize n * 2
    linarith [one_le_walkSize n]

lemma walkEps_pos {n : ℕ} (hn : 1 ≤ n) : 0 < walkEps n := by
  have hnr : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  unfold walkEps
  positivity

lemma walkEps_le_one_hundredth {n : ℕ} (hn : 1 ≤ n) : walkEps n ≤ 1 / 100 := by
  have hnr : (1 : ℝ) ≤ n := by exact_mod_cast hn
  unfold walkEps
  exact one_div_le_one_div_of_le (by norm_num) (by linarith)

lemma walk_gaussian_parameters {n : ℕ} (hn : 1 ≤ n) :
    0 < walkDelta n ∧ walkDelta n < 1 ∧
      walkEps n ≤ 1 / (8 * Real.log (2 * walkSize n / walkDelta n)) := by
  let N := walkSize n
  have hN : 0 < N := walkSize_pos n
  have hN1 : 1 ≤ N := one_le_walkSize n
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hnpos : (0 : ℝ) < n := by linarith
  have hsqrt : 0 < Real.sqrt N := Real.sqrt_pos.2 hN
  have hsqrt1 : 1 ≤ Real.sqrt N := by
    simpa only [Real.sqrt_one] using Real.sqrt_le_sqrt hN1
  have hε := walkEps_pos hn
  have hδ : 0 < walkDelta n := div_pos hε hsqrt
  have hδ1 : walkDelta n < 1 := by
    apply (div_lt_iff₀ hsqrt).2
    linarith [walkEps_le_one_hundredth hn]
  refine ⟨hδ, hδ1, ?_⟩
  have hlogPos : 0 < Real.log (2 * N / walkDelta n) := by
    apply Real.log_pos
    apply (lt_div_iff₀ hδ).2
    linarith
  have hlog2 : Real.log 2 ≤ 1 := by
    linarith [Real.log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 2)]
  have hlog100 : Real.log 100 ≤ 7 := by
    calc
      Real.log 100 ≤ Real.log ((2 : ℝ) ^ (7 : ℕ)) := Real.log_le_log (by norm_num) (by norm_num)
      _ = 7 * Real.log 2 := Real.log_pow _ _
      _ ≤ 7 := by linarith
  have hlogN : Real.log N ≤ (n : ℝ) := by
    change Real.log ((2 : ℝ) ^ n) ≤ _
    rw [Real.log_pow]
    simpa only [mul_one] using mul_le_mul_of_nonneg_left hlog2 hnpos.le
  have hlogEq :
      Real.log (2 * N / walkDelta n) =
        Real.log 2 + (3 / 2) * Real.log N + Real.log 100 + Real.log (n : ℝ) := by
    change Real.log (2 * N / (walkEps n / Real.sqrt N)) = _
    rw [Real.log_div (mul_ne_zero (by norm_num : (2 : ℝ) ≠ 0) hN.ne')
        (div_ne_zero hε.ne' hsqrt.ne'),
      Real.log_mul (by norm_num : (2 : ℝ) ≠ 0) hN.ne',
      Real.log_div hε.ne' hsqrt.ne', Real.log_sqrt hN.le]
    unfold walkEps
    have h100n : (100 : ℝ) * n ≠ 0 := mul_ne_zero (by norm_num) hnpos.ne'
    rw [Real.log_div one_ne_zero h100n, Real.log_one,
      Real.log_mul (by norm_num : (100 : ℝ) ≠ 0) hnpos.ne']
    ring
  have hlogLe : Real.log (2 * N / walkDelta n) ≤ 10 * (n : ℝ) := by
    rw [hlogEq]
    linarith [Real.log_le_sub_one_of_pos hnpos]
  apply (le_div_iff₀ (mul_pos (by norm_num) hlogPos)).2
  calc
    walkEps n * (8 * Real.log (2 * N / walkDelta n)) ≤
        walkEps n * (8 * (10 * (n : ℝ))) := by
      apply mul_le_mul_of_nonneg_left _ hε.le
      linarith
    _ = 4 / 5 := by
      unfold walkEps
      field_simp [hnpos.ne']
      ring
    _ ≤ 1 := by norm_num

lemma walkSteps_mul_eps {n : ℕ} (hn : 1 ≤ n) :
    (walkSteps n : ℝ) * walkEps n = 192 * (n : ℝ) := by
  have hnr : (n : ℝ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
  unfold walkSteps walkEps
  push_cast
  field_simp
  ring

lemma walkSteps_mul_delta {n : ℕ} (hn : 1 ≤ n) :
    (walkSteps n : ℝ) * walkDelta n = 192 * (n : ℝ) / Real.sqrt (walkSize n) := by
  unfold walkDelta
  rw [← mul_div_assoc, walkSteps_mul_eps hn]

lemma potential_pow_le_exp {v : ℝ} (hv : v ≤ 32) (T : ℕ) :
    (1 - v / 32) ^ T ≤ Real.exp (-(v * (T : ℝ) / 32)) := by
  have hbase : 1 - v / 32 ≤ Real.exp (-(v / 32)) := by
    linarith [Real.add_one_le_exp (-(v / 32))]
  calc
    (1 - v / 32) ^ T ≤ Real.exp (-(v / 32)) ^ T :=
      pow_le_pow_left₀ (by linarith) hbase _
    _ = Real.exp (-(v * (T : ℝ) / 32)) := by
      rw [← Real.exp_nat_mul]
      congr 1
      ring

lemma walk_potential_le {n : ℕ} (hn : 1 ≤ n) :
    (1 - walkEps n / 32) ^ walkSteps n ≤ Real.exp (-6 * (n : ℝ)) := by
  have hv := walkEps_le_one_hundredth hn
  calc
    _ ≤ Real.exp (-(walkEps n * (walkSteps n : ℝ) / 32)) :=
      potential_pow_le_exp (by linarith) _
    _ = _ := by
      congr 1
      rw [mul_comm (walkEps n), walkSteps_mul_eps hn]
      ring

lemma exp_neg_mul_le_inv_walkSize_pow (n m : ℕ) {b : ℝ} (hb : (m : ℝ) ≤ b) :
    Real.exp (-b * (n : ℝ)) ≤ 1 / walkSize n ^ m := by
  have hnm : (0 : ℝ) ≤ n := Nat.cast_nonneg _
  have hexpTwo : (2 : ℝ) ≤ Real.exp 1 := by
    linarith [Real.add_one_le_exp (1 : ℝ)]
  have hpow : walkSize n ≤ Real.exp (n : ℝ) := by
    unfold walkSize
    simpa only [← Real.exp_nat_mul, mul_one] using
      pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 2) hexpTwo n
  calc
    Real.exp (-b * (n : ℝ)) ≤ Real.exp (-(m : ℝ) * (n : ℝ)) := by
      apply Real.exp_le_exp.mpr
      exact mul_le_mul_of_nonneg_right (neg_le_neg hb) hnm
    _ = 1 / (Real.exp (n : ℝ) ^ m) := by
      rw [neg_mul, Real.exp_neg, Real.exp_nat_mul, one_div]
    _ ≤ 1 / walkSize n ^ m :=
      one_div_le_one_div_of_le (pow_pos (walkSize_pos n) _)
        (pow_le_pow_left₀ (walkSize_pos n).le hpow _)

lemma walk_step_error_le (n : ℕ) :
    walkStepError n ≤ 16 / (walkSize n) ^ 3 := by
  let N := walkSize n
  have hN : 0 < N := walkSize_pos n
  have hN1 : 1 ≤ N := one_le_walkSize n
  have hN2 : N ≤ N ^ 2 := by nlinarith
  have h50 : Real.exp (-50 * (n : ℝ)) ≤ 1 / N ^ 4 :=
    exp_neg_mul_le_inv_walkSize_pow n 4 (by norm_num)
  have h12 : Real.exp (-12 * (n : ℝ)) ≤ 1 / N ^ 5 :=
    exp_neg_mul_le_inv_walkSize_pow n 5 (by norm_num)
  change 8 * N * Real.exp (-50 * (n : ℝ)) +
    4 * (N + N ^ 2) * Real.exp (-12 * (n : ℝ)) ≤ 16 / N ^ 3
  calc
    _ ≤ 8 * N * (1 / N ^ 4) + (8 * N ^ 2) * (1 / N ^ 5) := by
      apply add_le_add
      · exact mul_le_mul_of_nonneg_left h50 (by positivity)
      · apply mul_le_mul _ h12 (Real.exp_nonneg _) (by positivity)
        linarith
    _ = _ := by
      field_simp [hN.ne']
      ring

lemma walk_accumulated_error_le (n : ℕ) :
    (walkSteps n : ℝ) * walkStepError n ≤ 307200 / walkSize n := by
  let N := walkSize n
  have hN : 0 < N := walkSize_pos n
  have hsteps : (walkSteps n : ℝ) ≤ 19200 * N ^ 2 := by
    unfold walkSteps
    push_cast
    exact mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (Nat.cast_nonneg n) (nat_le_walkSize n) 2) (by norm_num)
  calc
    _ ≤ (19200 * N ^ 2) * (16 / N ^ 3) := by
      apply mul_le_mul hsteps (walk_step_error_le n) _ (by positivity)
      unfold walkStepError
      positivity
    _ = _ := by
      change _ = 307200 / N
      field_simp [hN.ne']
      ring

lemma walk_terminal_error_le {n : ℕ} (hn : 1 ≤ n) :
    walkTerminalFactor n * Real.exp (-6 * (n : ℝ)) ≤ 4 / walkSize n := by
  let N := walkSize n
  have hN : 0 < N := walkSize_pos n
  have hN1 : 1 ≤ N := one_le_walkSize n
  have heps : walkEps n ≤ N := by linarith [walkEps_le_one_hundredth hn]
  have hdiv : walkEps n / N ≤ 1 :=
    (div_le_iff₀ hN).2 (by simpa only [one_mul] using heps)
  have hsqrt : Real.sqrt (walkEps n / N) ≤ 1 :=
    (Real.sqrt_le_iff).2 ⟨zero_le_one, by simpa only [one_pow] using hdiv⟩
  have hfactor : walkTerminalFactor n ≤ 4 * N ^ 2 := by
    change 2 * N * (1 + N * Real.sqrt (walkEps n / N)) ≤ 4 * N ^ 2
    have hright : 1 + N * Real.sqrt (walkEps n / N) ≤ 2 * N := by
      have hmul := mul_le_mul_of_nonneg_left hsqrt hN.le
      linarith
    calc
      _ ≤ 2 * N * (2 * N) := mul_le_mul_of_nonneg_left hright (by positivity)
      _ = _ := by ring
  have h6 : Real.exp (-6 * (n : ℝ)) ≤ 1 / N ^ 3 :=
    exp_neg_mul_le_inv_walkSize_pow n 3 (by norm_num)
  calc
    _ ≤ (4 * N ^ 2) * (1 / N ^ 3) :=
      mul_le_mul hfactor h6 (Real.exp_nonneg _) (by positivity)
    _ = _ := by
      change _ = 4 / N
      field_simp [hN.ne']

lemma walk_terminal_potential_le {n : ℕ} (hn : 1 ≤ n) :
    walkTerminalFactor n * (1 - walkEps n / 32) ^ walkSteps n ≤ 4 / walkSize n := by
  refine le_trans (mul_le_mul_of_nonneg_left (walk_potential_le hn) ?_) (walk_terminal_error_le hn)
  unfold walkTerminalFactor
  exact mul_nonneg (mul_nonneg (by norm_num) (walkSize_pos n).le)
    (add_nonneg zero_le_one (mul_nonneg (walkSize_pos n).le (Real.sqrt_nonneg _)))

theorem walk_final_bound {n : ℕ} (hn : 1 ≤ n) {K t D : ℝ} (_hK : 0 ≤ K) (ht : 1 ≤ t)
    (hD : D ≤ (walkSteps n : ℝ) * (K * walkDelta n * t + walkStepError n) +
        walkTerminalFactor n * (1 - walkEps n / 32) ^ walkSteps n) :
    D ≤ ((192 * K + 307204) / Real.log 2) * t *
      (Real.log (walkSize n) / Real.sqrt (walkSize n)) := by
  let N := walkSize n
  have hN : 0 < N := walkSize_pos n
  have hN1 : 1 ≤ N := one_le_walkSize n
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hsqPos : 0 < Real.sqrt N := Real.sqrt_pos.2 hN
  have hsqN : Real.sqrt N ≤ N := Real.sqrt_le_self_iff.2 (Or.inr hN1)
  have hlog : Real.log (walkSize n) = (n : ℝ) * Real.log 2 := Real.log_pow _ _
  have hlogPos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hnoise : 307204 / N ≤ 307204 * t * (n : ℝ) / Real.sqrt N := by
    calc
      _ ≤ 307204 / Real.sqrt N := div_le_div_of_nonneg_left (by norm_num) hsqPos hsqN
      _ ≤ _ := by
        apply div_le_div_of_nonneg_right _ hsqPos.le
        have h := mul_le_mul ht hn1 zero_le_one (by linarith : 0 ≤ t)
        nlinarith
  calc
    D ≤ (walkSteps n : ℝ) * (K * walkDelta n * t + walkStepError n) +
        walkTerminalFactor n * (1 - walkEps n / 32) ^ walkSteps n := hD
    _ = K * t * ((walkSteps n : ℝ) * walkDelta n) +
          (walkSteps n : ℝ) * walkStepError n +
          walkTerminalFactor n * (1 - walkEps n / 32) ^ walkSteps n := by ring
    _ ≤ K * t * (192 * (n : ℝ) / Real.sqrt N) + 307200 / N + 4 / N := by
      rw [walkSteps_mul_delta hn]
      exact add_le_add (add_le_add le_rfl (walk_accumulated_error_le n)) (walk_terminal_potential_le hn)
    _ = K * t * (192 * (n : ℝ) / Real.sqrt N) + 307204 / N := by ring
    _ ≤ K * t * (192 * (n : ℝ) / Real.sqrt N) + 307204 * t * (n : ℝ) / Real.sqrt N :=
      add_le_add le_rfl hnoise
    _ = _ := by
      rw [hlog]
      change _ = (192 * K + 307204) / Real.log 2 * t * ((n : ℝ) * Real.log 2 / Real.sqrt N)
      field_simp [hlogPos.ne', hsqPos.ne']

end ForrelationRoute

open MeasureTheory ProbabilityTheory Finset
open scoped NNReal ENNReal

namespace ForrWalk

theorem walk_ml_cont {κ : Type*} [Fintype κ] (c : Finset κ → ℝ) : Continuous (mlEval c) := by
  unfold mlEval
  fun_prop

theorem walk_restr_cont {κ : Type*} (ρ : κ → Option Bool) : Continuous (restr ρ) := by
  refine continuous_pi fun i => ?_
  cases hρ : ρ i <;> simp only [restr, hρ]
  · exact continuous_apply i
  · exact continuous_const

theorem walk_affine_cube {κ : Type*} {x s : κ → ℝ} (hs : ∀ i, 0 ≤ s i)
    (hxs : ∀ i, |x i| + s i ≤ 1) {w : κ → ℝ} (hw : ∀ i, |w i| ≤ 1) (i : κ) :
    |x i + s i * w i| ≤ 1 := by
  calc
    _ ≤ |x i| + |s i * w i| := abs_add_le _ _
    _ ≤ |x i| + s i := by
      rw [abs_mul, abs_of_nonneg (hs i)]
      exact add_le_add le_rfl ((mul_le_mul_of_nonneg_left (hw i) (hs i)).trans_eq (mul_one _))
    _ ≤ _ := hxs i

theorem walk_integrable_bounded {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
    {f : Ω → ℝ} (hf : Measurable f) (hbound : ∀ᵐ ω ∂μ, |f ω| ≤ 1) : Integrable f μ :=
  Integrable.of_bound hf.aestronglyMeasurable 1 (by simpa only [Real.norm_eq_abs] using hbound)

theorem walk_integral_diff_le {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsFiniteMeasure μ] {f g : Ω → ℝ} (hf : Measurable f) (hg : Measurable g)
    (hfbound : ∀ᵐ ω ∂μ, |f ω| ≤ 1) (hgbound : ∀ᵐ ω ∂μ, |g ω| ≤ 1)
    {E : Set Ω} (hE : MeasurableSet E) (heq : ∀ ω, ω ∉ E → f ω = g ω) :
    |(∫ ω, f ω ∂μ) - ∫ ω, g ω ∂μ| ≤ 2 * μ.real E := by
  have hif := walk_integrable_bounded hf hfbound
  have hig := walk_integrable_bounded hg hgbound
  rw [← integral_sub hif hig]
  refine (abs_integral_le_integral_abs).trans ?_
  calc
    _ ≤ ∫ ω, E.indicator (fun _ => (2 : ℝ)) ω ∂μ := by
      refine integral_mono_ae (hif.sub hig).abs ((integrable_const _).indicator hE) ?_
      filter_upwards [hfbound, hgbound] with ω hfω hgω
      by_cases hw : ω ∈ E
      · rw [Set.indicator_of_mem hw]
        calc
          _ ≤ |f ω| + |g ω| := by simpa only [sub_eq_add_neg, abs_neg] using abs_add_le (f ω) (-g ω)
          _ ≤ _ := by linarith
      · simp [Set.indicator_of_notMem hw, heq ω hw]
    _ = _ := by rw [integral_indicator_const _ hE, smul_eq_mul, mul_comm]

theorem walk_affine_gaussian_bound {Ω κ : Type*} [MeasurableSpace Ω]
    [Fintype κ] [DecidableEq κ] (μ : Measure Ω) [IsFiniteMeasure μ]
    (Z : Ω → κ → ℝ) (hZ : Measurable Z) (b t : ℝ) (c : Finset κ → ℝ)
    (hBool : ∀ w : κ → Bool, mlEval c (fun i => sgnVal (w i)) = 1 ∨
      mlEval c (fun i => sgnVal (w i)) = -1)
    (hL12 : ∀ ρ : κ → Option Bool, fourierMass2 (fun z => mlEval c (restr ρ z)) ≤ t)
    (hfool : ∀ d : Finset κ → ℝ,
      (∀ w : κ → Bool, mlEval d (fun i => sgnVal (w i)) = 1 ∨
        mlEval d (fun i => sgnVal (w i)) = -1) →
      (∀ ρ : κ → Option Bool, fourierMass2 (fun z => mlEval d (restr ρ z)) ≤ t) →
      |(∫ ω, mlEval d (fun i => trnc (Z ω i)) ∂μ) - mlEval d 0| ≤ b)
    (x s : κ → ℝ) (hs : ∀ i, 0 ≤ s i) (hxs : ∀ i, |x i| + s i ≤ 1) :
    |(∫ ω, mlEval c (fun i => x i + s i * trnc (Z ω i)) ∂μ) - mlEval c x| ≤ b := by
  let V := fun ω i => trnc (Z ω i)
  let W := fun ρ => affineRestrWeight x s ρ
  have hV : Measurable V := measurable_pi_lambda _ fun i =>
    walk_continuous_trnc.measurable.comp ((measurable_pi_apply i).comp hZ)
  have hρint (ρ : κ → Option Bool) : Integrable (fun ω => mlEval c (restr ρ (V ω))) μ := by
    apply walk_integrable_bounded ((walk_ml_cont c).measurable.comp ((walk_restr_cont ρ).measurable.comp hV))
    apply ae_of_all
    intro ω
    apply abs_mlEval_le_one c hBool
    intro i
    change |restr ρ (V ω) i| ≤ 1
    cases hρ : ρ i with
    | none => simpa only [restr, hρ] using walk_trnc_abs (Z ω i)
    | some bit => cases bit <;> norm_num [restr, hρ, sgnVal]
  have hx : mlEval c x = ∑ ρ, W ρ * mlEval c (restr ρ 0) := by
    simpa [Pi.zero_apply, W] using mlEval_affine_eq_sum_restr c x s (0 : κ → ℝ)
  have hI : (∫ ω, mlEval c (fun i => x i + s i * trnc (Z ω i)) ∂μ) =
      ∑ ρ, W ρ * ∫ ω, mlEval c (restr ρ (V ω)) ∂μ := by
    change (∫ ω, mlEval c (fun i => x i + s i * V ω i) ∂μ) = _
    simp_rw [mlEval_affine_eq_sum_restr c x s]
    rw [integral_finsetSum]
    · simp_rw [integral_const_mul, W]
    · intro ρ _
      exact (hρint ρ).const_mul _
  rw [hx, hI, ← Finset.sum_sub_distrib]
  simp_rw [← mul_sub]
  calc
    _ ≤ ∑ ρ, |W ρ * ((∫ ω, mlEval c (restr ρ (V ω)) ∂μ) - mlEval c (restr ρ 0))| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ ρ, W ρ * b := by
      refine Finset.sum_le_sum fun ρ _ => ?_
      have hW := affineRestrWeight_nonneg x s hs hxs ρ
      rw [abs_mul, abs_of_nonneg hW]
      apply mul_le_mul_of_nonneg_left _ hW
      have hB := hfool (restrCoeffs c ρ) (mlEval_restrCoeffs_isBoolean c hBool ρ)
        (fourierMass2_restrCoeffs_le c t hL12 ρ)
      simpa only [mlEval_restrCoeffs] using hB
    _ = _ := by simp only [W, ← Finset.sum_mul, sum_affineRestrWeight_eq_one, one_mul]

noncomputable def walkH {n : ℕ} (c : Finset (Bits n ⊕ Bits n) → ℝ) (x : Bits n → ℝ) : ℝ :=
  mlEval c (Sum.elim x (fun row => trnc (walkAx x row)))

theorem walkH_measurable {n : ℕ} (c : Finset (Bits n ⊕ Bits n) → ℝ) : Measurable (walkH c) := by
  apply (walk_ml_cont c).measurable.comp
  refine measurable_pi_lambda _ fun r => ?_
  cases r with
  | inl row => exact measurable_pi_apply row
  | inr row =>
    apply walk_continuous_trnc.measurable.comp
    unfold walkAx
    fun_prop

theorem walkH_abs_le {n : ℕ} (c : Finset (Bits n ⊕ Bits n) → ℝ)
    (hBool : ∀ w : (Bits n ⊕ Bits n) → Bool, mlEval c (fun i => sgnVal (w i)) = 1 ∨
      mlEval c (fun i => sgnVal (w i)) = -1)
    {x : Bits n → ℝ} (hx : ∀ col, |x col| ≤ 1) : |walkH c x| ≤ 1 := by
  apply abs_mlEval_le_one c hBool
  rintro (row | row)
  · exact hx row
  · exact walk_trnc_abs _

theorem walkAx_joint_update {n : ℕ} (x g : Bits n → ℝ) (row : Bits n) :
    walkAx (jointWalkUpdate x g) row = walkAx x row +
      walkAx (fun col => walkSlack x col * trnc (g col)) row := by
  simp [walkAx, jointWalkUpdate, walkUpdate, walkSlack, mul_add, Finset.sum_add_distrib]

theorem walk_step_comparison {n : ℕ} (hn : 1 ≤ n) (hGT : gaussianTailProp)
    {K : ℝ}
    (hGF : ∀ (κ : Type) [Fintype κ] [Nonempty κ] [DecidableEq κ]
      (t : ℝ) (_ : 1 ≤ t) (δ : ℝ) (_ : 0 < δ) (_ : δ < 1)
      (Ω : Type) (_ : MeasurableSpace Ω) (μ : Measure Ω) (_ : IsProbabilityMeasure μ)
      (Z : Ω → κ → ℝ) (_ : Measurable Z) (_ : IsGaussian (μ.map Z))
      (_ : ∀ i, ∫ ω, Z ω i ∂μ = 0)
      (_ : ∀ i, variance (fun ω => Z ω i) μ ≤ 1 / (8 * Real.log (Fintype.card κ / δ)))
      (_ : ∀ i j, i ≠ j → |covariance (fun ω => Z ω i) (fun ω => Z ω j) μ| ≤ δ)
      (c : Finset κ → ℝ)
      (_ : ∀ w : κ → Bool, mlEval c (fun i => sgnVal (w i)) = 1 ∨ mlEval c (fun i => sgnVal (w i)) = -1)
      (_ : ∀ ρ : κ → Option Bool, fourierMass2 (fun z => mlEval c (restr ρ z)) ≤ t),
      |(∫ ω, mlEval c (fun i => trnc (Z ω i)) ∂μ) - mlEval c 0| ≤ K * δ * t)
    (c : Finset (Bits n ⊕ Bits n) → ℝ) (t : ℝ) (ht : 1 ≤ t)
    (hBool : ∀ w : (Bits n ⊕ Bits n) → Bool, mlEval c (fun i => sgnVal (w i)) = 1 ∨
      mlEval c (fun i => sgnVal (w i)) = -1)
    (hL12 : ∀ ρ : (Bits n ⊕ Bits n) → Option Bool, fourierMass2 (fun z => mlEval c (restr ρ z)) ≤ t)
    (x : Bits n → ℝ) (hx : ∀ col, |x col| ≤ 1) (hgood : walkGood x) :
    |(∫ g, walkH c (jointWalkUpdate x g) ∂(walkGaussian (Bits n) (walkV n))) - walkH c x| ≤
      K * walkDelta n * t + 8 * (2 : ℝ) ^ n * Real.exp (-50 * n) := by
  classical
  let μ := walkGaussian (Bits n) (walkV n)
  let Z := walkLinear (walkB x)
  let center : Bits n ⊕ Bits n → ℝ := Sum.elim x (walkAx x)
  let slack : Bits n ⊕ Bits n → ℝ := Sum.elim (walkSlack x) (fun _ => 1 / 2)
  let P := fun g => mlEval c (fun i => center i + slack i * trnc (Z g i))
  have hZ : Measurable Z := (walkLinear (walkB x)).continuous.measurable
  have hs : ∀ i, 0 ≤ slack i := by
    rintro (row | row)
    · exact (walkSlack_range hx row).1
    · norm_num [slack]
  have hxs : ∀ i, |center i| + slack i ≤ 1 := by
    rintro (row | row)
    · change |x row| + (1 - |x row|) ≤ 1
      linarith
    · change |walkAx x row| + 1 / 2 ≤ 1
      linarith [hgood.1 row]
  have hvar (i) : variance (fun g => Z g i) μ ≤ walkV n := walkB_var_le hn x hx i
  have hgBound : |(∫ g, P g ∂μ) - mlEval c center| ≤ K * walkDelta n * t := by
    refine walk_affine_gaussian_bound μ Z hZ (K * walkDelta n * t) t c hBool hL12 ?_ center slack hs hxs
    intro d hdb hdm
    exact hGF (Bits n ⊕ Bits n) t ht (walkDelta n) (walkDelta_pos hn) (walkDelta_lt_one hn)
      (Bits n → ℝ) inferInstance μ inferInstance Z hZ (walkGaussian_linear_law _ _).isGaussian_map
      (walkGaussian_linear_mean _ _) (fun i => (hvar i).trans (walk_log_card_bound hn))
      (walkB_cov_le hn x hx hgood) d hdb hdm
  let E : Set (Bits n → ℝ) := ⋃ i, {g | 1 < |Z g i|}
  have hE : MeasurableSet E := by
    apply MeasurableSet.iUnion
    intro i
    exact measurableSet_lt measurable_const ((measurable_pi_apply i).comp hZ).abs
  have hEbound : μ.real E ≤ 4 * (2 : ℝ) ^ n * Real.exp (-50 * n) := by
    refine (measureReal_iUnion_fintype_le (fun i => {g | 1 < |Z g i|})).trans ?_
    have htRate : -1 / (2 * (walkV n : ℝ)) = -50 * n := by
      have hn' : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
      rw [walkV_coe hn]
      unfold epsF
      field_simp [hn'.ne'] <;> ring
    calc
      _ ≤ ∑ _ : Bits n ⊕ Bits n, 2 * Real.exp (-1 / (2 * (walkV n : ℝ))) :=
        Finset.sum_le_sum fun i _ => walkGaussian_linear_tail hGT (walkV_pos hn) (walkB x) i (hvar i)
      _ = _ := by simp [htRate, Fintype.card_sum, walk_card_bits]; ring
  have hpCube (g : Bits n → ℝ) (i : Bits n ⊕ Bits n) : |center i + slack i * trnc (Z g i)| ≤ 1 :=
    walk_affine_cube hs hxs (fun j => walk_trnc_abs (Z g j)) i
  have hh : |(∫ g, walkH c (jointWalkUpdate x g) ∂μ) - ∫ g, P g ∂μ| ≤ 2 * μ.real E := by
    have hmup : Measurable (jointWalkUpdate x) :=
      jointWalkUpdate_measurable.comp (measurable_const.prodMk measurable_id)
    apply walk_integral_diff_le ((walkH_measurable c).comp hmup) ?_
      (ae_of_all _ fun g => walkH_abs_le c hBool (jointWalkUpdate_mem hx g))
      (ae_of_all _ fun g => abs_mlEval_le_one c hBool _ (hpCube g)) hE ?_
    · apply (walk_ml_cont c).measurable.comp
      refine measurable_pi_lambda _ fun i => ?_
      exact measurable_const.add (measurable_const.mul (walk_continuous_trnc.measurable.comp
        ((measurable_pi_apply i).comp hZ)))
    · intro g hg
      have hZle (i) : |Z g i| ≤ 1 := by
        by_contra! hi
        exact hg (Set.mem_iUnion.2 ⟨i, hi⟩)
      have hout : (Sum.elim (jointWalkUpdate x g) (fun row => trnc (walkAx (jointWalkUpdate x g) row))) =
          (fun i => center i + slack i * trnc (Z g i)) := by
        funext i
        cases i with
        | inl row =>
          have hz : Z g (.inl row) = g row := walkLinear_B_inl x g row
          simp [jointWalkUpdate, walkUpdate, center, slack, walkSlack, hz]
        | inr row =>
          have hz : Z g (.inr row) = 2 * walkAx (fun col => walkSlack x col * g col) row :=
            walkLinear_B_inr x g row
          have hgclip (col) : trnc (g col) = g col := by
            apply walk_trnc_of_abs_le
            rw [← walkLinear_B_inl x g col]
            exact hZle (.inl col)
          have hstep : walkAx (jointWalkUpdate x g) row =
              center (.inr row) + slack (.inr row) * trnc (Z g (.inr row)) := by
            rw [walkAx_joint_update]
            simp_rw [hgclip]
            rw [walk_trnc_of_abs_le (hZle (.inr row)), hz]
            change walkAx x row + _ = walkAx x row + 1 / 2 * (2 * _)
            ring
          exact (congrArg trnc hstep).trans (walk_trnc_of_abs_le (hpCube g (.inr row)))
      exact congrArg (mlEval c) hout
  have hstart : walkH c x = mlEval c center := by
    unfold walkH
    congr 1
    funext i
    cases i with
    | inl row => rfl
    | inr row => exact walk_trnc_of_abs_le ((hgood.1 row).trans (by norm_num))
  rw [hstart]
  have := (abs_sub_le (∫ g, walkH c (jointWalkUpdate x g) ∂μ) (∫ g, P g ∂μ) (mlEval c center)).trans
    (add_le_add hh hgBound)
  linarith

end ForrWalk

open MeasureTheory

namespace ForrWalk

private theorem terminal_integrable_id (ν : Measure ℝ) [IsProbabilityMeasure ν]
    (hCube : ∀ᵐ x ∂ν, |x| ≤ 1) : Integrable (fun x : ℝ => x) ν :=
  Integrable.of_bound (by fun_prop) 1 (by simpa only [Real.norm_eq_abs] using hCube)

private theorem terminal_integrable_weight (ν : Measure ℝ) [IsProbabilityMeasure ν]
    (hCube : ∀ᵐ x ∂ν, |x| ≤ 1) (b : Bool) :
    Integrable (fun x => roundingWeight x b) ν := by
  unfold roundingWeight
  exact ((integrable_const (1 : ℝ)).add ((terminal_integrable_id ν hCube).const_mul _)).div_const _

private theorem terminal_integrable_prod_weight {ι : Type*} [Fintype ι]
    (ν : Measure ℝ) [IsProbabilityMeasure ν] (hCube : ∀ᵐ x ∂ν, |x| ≤ 1)
    (f : ι → Bool) :
    Integrable (fun x : ι → ℝ => ∏ i, roundingWeight (x i) (f i))
      (Measure.pi (fun _ : ι => ν)) :=
  Integrable.fintype_prod (μ := fun _ : ι => ν) (f := fun i x => roundingWeight x (f i))
    (fun i => terminal_integrable_weight ν hCube (f i))

theorem integral_prod_roundingWeight {ι : Type*} [Fintype ι]
    (ν : Measure ℝ) [IsProbabilityMeasure ν] (hCenter : ∫ x, x ∂ν = 0)
    (hCube : ∀ᵐ x ∂ν, |x| ≤ 1) (f : ι → Bool) :
    (∫ x : ι → ℝ, (∏ i, roundingWeight (x i) (f i)) ∂(Measure.pi (fun _ : ι => ν))) =
      ((2 : ℝ) ^ Fintype.card ι)⁻¹ := by
  have hb (b : Bool) : (∫ x, roundingWeight x b ∂ν) = (2 : ℝ)⁻¹ := by
    simp only [roundingWeight, integral_div]
    rw [integral_add (integrable_const _) ((terminal_integrable_id ν hCube).const_mul _),
      integral_const_mul, hCenter]
    simp [one_div]
  rw [integral_fintype_prod_eq_prod (μ := fun _ : ι => ν)
    (fun i (x : ℝ) => roundingWeight x (f i))]
  simp only [hb, Finset.prod_const, Finset.card_univ, inv_pow]

theorem integral_sum_prod_roundingWeight_mul {ι : Type*} [Fintype ι] [DecidableEq ι]
    (ν : Measure ℝ) [IsProbabilityMeasure ν] (hCenter : ∫ x, x ∂ν = 0)
    (hCube : ∀ᵐ x ∂ν, |x| ≤ 1) (F : (ι → Bool) → ℝ) :
    (∫ x : ι → ℝ, (∑ f : ι → Bool, (∏ i, roundingWeight (x i) (f i)) * F f)
      ∂(Measure.pi (fun _ : ι => ν))) = (∑ f, F f) / 2 ^ Fintype.card ι := by
  rw [integral_finsetSum]
  · simp_rw [integral_mul_const, integral_prod_roundingWeight ν hCenter hCube]
    rw [← Finset.mul_sum, div_eq_mul_inv, mul_comm]
  · exact fun f _ => (terminal_integrable_prod_weight ν hCube f).mul_const (F f)

def terminalEval {ι κ : Type*} [Fintype ι] [Fintype κ] (A : κ → ι → ℝ)
    (c : Finset (ι ⊕ κ) → ℝ) (x : ι → ℝ) : ℝ :=
  mlEval c (Sum.elim x (fun j => trnc (∑ i, A j i * x i)))

private theorem terminal_trnc_abs (x : ℝ) : |trnc x| ≤ 1 := by
  rw [abs_le]
  exact ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

private theorem terminal_abs_trnc_sub (x y : ℝ) : |trnc x - trnc y| ≤ |x - y| := by
  unfold trnc
  have hmax := abs_max_sub_max_le_max (-1 : ℝ) (min 1 x) (-1) (min 1 y)
  have hmin := abs_min_sub_min_le_max (1 : ℝ) x 1 y
  simp only [sub_self, abs_zero, max_eq_right (abs_nonneg (min 1 x - min 1 y))] at hmax
  simp only [sub_self, abs_zero, max_eq_right (abs_nonneg (x - y))] at hmin
  exact hmax.trans hmin

private theorem terminal_cube {ι κ : Type*} [Fintype ι] (A : κ → ι → ℝ)
    (x : ι → ℝ) (hx : ∀ i, |x i| ≤ 1) (k : ι ⊕ κ) :
    |Sum.elim x (fun j => trnc (∑ i, A j i * x i)) k| ≤ 1 := by
  cases k with
  | inl i => exact hx i
  | inr j => exact terminal_trnc_abs _

private theorem terminalEval_continuous {ι κ : Type*} [Fintype ι] [Fintype κ]
    (A : κ → ι → ℝ) (c : Finset (ι ⊕ κ) → ℝ) : Continuous (terminalEval A c) := by
  have hCoord (k : ι ⊕ κ) :
      Continuous (fun x : ι → ℝ => Sum.elim x (fun j => trnc (∑ i, A j i * x i)) k) := by
    cases k with
    | inl i => exact continuous_apply i
    | inr j =>
      change Continuous (fun x : ι → ℝ => trnc (∑ i, A j i * x i))
      unfold trnc
      fun_prop
  unfold terminalEval mlEval
  exact continuous_finsetSum _ fun S _ =>
    continuous_const.mul (continuous_finsetProd _ fun k _ => hCoord k)

private theorem terminalEval_abs_sub_le {ι κ : Type*} [Fintype ι] [Fintype κ]
    (A : κ → ι → ℝ) (a : ℝ) (hA : ∀ j i, |A j i| ≤ a) (c : Finset (ι ⊕ κ) → ℝ)
    (hBool : ∀ z : (ι ⊕ κ) → Bool,
      mlEval c (fun k => sgnVal (z k)) = 1 ∨ mlEval c (fun k => sgnVal (z k)) = -1)
    (x y : ι → ℝ) (hx : ∀ i, |x i| ≤ 1) (hy : ∀ i, |y i| ≤ 1) :
    |terminalEval A c x - terminalEval A c y| ≤
      (1 + (Fintype.card κ : ℝ) * a) * ∑ i, |x i - y i| := by
  have hRow (j : κ) :
      |trnc (∑ i, A j i * x i) - trnc (∑ i, A j i * y i)| ≤ a * ∑ i, |x i - y i| := by
    refine (terminal_abs_trnc_sub _ _).trans ?_
    rw [← Finset.sum_sub_distrib, Finset.mul_sum]
    simp_rw [← mul_sub]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_right (hA j i) (abs_nonneg _)
  unfold terminalEval
  refine (abs_mlEval_sub_le_sum_abs_sub c hBool _ _ (terminal_cube A x hx)
    (terminal_cube A y hy)).trans ?_
  rw [Fintype.sum_sum_type]
  simp only [Sum.elim_inl, Sum.elim_inr]
  calc
    _ ≤ (∑ i, |x i - y i|) + ∑ _j : κ, a * ∑ i, |x i - y i| :=
      add_le_add le_rfl (Finset.sum_le_sum fun j _ => hRow j)
    _ = _ := by
      simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
      ring

private theorem terminal_integrable_sq_deficit (ν : Measure ℝ) [IsProbabilityMeasure ν]
    (hCube : ∀ᵐ x ∂ν, |x| ≤ 1) : Integrable (fun x : ℝ => 1 - x ^ 2) ν := by
  refine Integrable.of_bound (by fun_prop) 1 ?_
  filter_upwards [hCube] with x hx
  have hSq : x ^ 2 ≤ 1 := by
    simpa only [sq_abs] using (pow_le_one₀ (n := 2) (abs_nonneg x) hx)
  rw [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr hSq)]
  linarith [sq_nonneg x]

theorem terminal_uniform_comparison {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι]
    (A : κ → ι → ℝ) (a : ℝ) (hA : ∀ j i, |A j i| ≤ a) (c : Finset (ι ⊕ κ) → ℝ)
    (hBool : ∀ z : (ι ⊕ κ) → Bool,
      mlEval c (fun k => sgnVal (z k)) = 1 ∨ mlEval c (fun k => sgnVal (z k)) = -1)
    (ν : Measure ℝ) [IsProbabilityMeasure ν] (hCenter : ∫ x, x ∂ν = 0)
    (hCube : ∀ᵐ x ∂ν, |x| ≤ 1) :
    |(∑ f : ι → Bool, terminalEval A c (fun i => sgnVal (f i))) / 2 ^ Fintype.card ι -
      ∫ x : ι → ℝ, terminalEval A c x ∂(Measure.pi (fun _ : ι => ν))| ≤
        (Fintype.card ι : ℝ) * (1 + (Fintype.card κ : ℝ) * a) * (∫ y, (1 - y ^ 2) ∂ν) := by
  let μ := Measure.pi (fun _ : ι => ν)
  let G := terminalEval A c
  let W (f : ι → Bool) (x : ι → ℝ) := ∏ i, roundingWeight (x i) (f i)
  let rounded (x : ι → ℝ) := ∑ f : ι → Bool, W f x * G (fun i => sgnVal (f i))
  let L : ℝ := 1 + (Fintype.card κ : ℝ) * a
  have hCubePi : ∀ᵐ x : ι → ℝ ∂μ, ∀ i, |x i| ≤ 1 :=
    Filter.eventually_all.2 fun i =>
      (Measure.tendsto_eval_ae_ae (μ := fun _ : ι => ν) (i := i)).eventually hCube
  have hG : Integrable G μ := by
    refine Integrable.of_bound (terminalEval_continuous A c).aestronglyMeasurable 1 ?_
    filter_upwards [hCubePi] with x hx
    change ‖terminalEval A c x‖ ≤ 1
    rw [Real.norm_eq_abs]
    unfold terminalEval
    exact abs_mlEval_le_one c hBool _ (terminal_cube A x hx)
  have hRounded : Integrable rounded μ :=
    integrable_finsetSum Finset.univ fun f _ =>
      (terminal_integrable_prod_weight ν hCube f).mul_const (G (fun i => sgnVal (f i)))
  have hRoundedIntegral :
      (∫ x, rounded x ∂μ) = (∑ f : ι → Bool, G (fun i => sgnVal (f i))) / 2 ^ Fintype.card ι :=
    integral_sum_prod_roundingWeight_mul ν hCenter hCube _
  have hCoord (i : ι) : Integrable (fun x : ι → ℝ => 1 - x i ^ 2) μ :=
    integrable_comp_eval (μ := fun _ : ι => ν) (i := i) (terminal_integrable_sq_deficit ν hCube)
  have hCoordIntegral (i : ι) : (∫ x : ι → ℝ, (1 - x i ^ 2) ∂μ) = ∫ y, (1 - y ^ 2) ∂ν :=
    integral_comp_eval (μ := fun _ : ι => ν) (i := i)
      (terminal_integrable_sq_deficit ν hCube).aestronglyMeasurable
  have hPoint : ∀ᵐ x : ι → ℝ ∂μ, |rounded x - G x| ≤ L * ∑ i, (1 - x i ^ 2) := by
    filter_upwards [hCubePi] with x hx
    have hW (f : ι → Bool) : 0 ≤ W f x :=
      Finset.prod_nonneg fun i _ => roundingWeight_nonneg (x i) (hx i) (f i)
    have hDiff : rounded x - G x =
        ∑ f : ι → Bool, W f x * (G (fun i => sgnVal (f i)) - G x) := by
      simp only [rounded, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul]
      rw [show (∑ f : ι → Bool, W f x) = 1 from sum_prod_roundingWeight x, one_mul]
    rw [hDiff]
    calc
      _ ≤ ∑ f : ι → Bool, |W f x * (G (fun i => sgnVal (f i)) - G x)| :=
        Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ f : ι → Bool, W f x * (L * ∑ i, |sgnVal (f i) - x i|) := by
        refine Finset.sum_le_sum fun f _ => ?_
        rw [abs_mul, abs_of_nonneg (hW f)]
        have hSign (i : ι) : |sgnVal (f i)| ≤ 1 := by cases f i <;> simp [sgnVal]
        exact mul_le_mul_of_nonneg_left (terminalEval_abs_sub_le A a hA c hBool _ _ hSign hx)
          (hW f)
      _ = L * (∑ f : ι → Bool, W f x * ∑ i, |sgnVal (f i) - x i|) := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun f _ => mul_left_comm _ _ _
      _ = _ := congrArg (L * ·) (sum_prod_roundingWeight_mul_sum_abs_sub x hx)
  change |(∑ f : ι → Bool, G (fun i => sgnVal (f i))) / 2 ^ Fintype.card ι -
    ∫ x, G x ∂μ| ≤ _
  rw [← hRoundedIntegral, ← integral_sub hRounded hG]
  calc
    _ ≤ ∫ x, |rounded x - G x| ∂μ := abs_integral_le_integral_abs
    _ ≤ ∫ x, (L * ∑ i, (1 - x i ^ 2)) ∂μ :=
      integral_mono_ae (hRounded.sub hG).abs
        ((integrable_finsetSum Finset.univ fun i _ => hCoord i).const_mul L) hPoint
    _ = _ := by
      rw [integral_const_mul, integral_finsetSum Finset.univ (fun i _ => hCoord i)]
      simp only [hCoordIntegral, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, L]
      ring

private theorem terminal_sq_deficit_le_sqrt (ν : Measure ℝ) [IsProbabilityMeasure ν]
    (hCube : ∀ᵐ x ∂ν, |x| ≤ 1) :
    (∫ x, (1 - x ^ 2) ∂ν) ≤ 2 * (∫ x, Real.sqrt (1 - |x|) ∂ν) := by
  have hRoot : Integrable (fun x : ℝ => Real.sqrt (1 - |x|)) ν := by
    refine Integrable.of_bound (by fun_prop) 1 (Filter.Eventually.of_forall fun x => ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (Real.sqrt_nonneg _)]
    simpa using Real.sqrt_le_sqrt (sub_le_self (1 : ℝ) (abs_nonneg x))
  rw [← integral_const_mul]
  refine integral_mono_ae (terminal_integrable_sq_deficit ν hCube) (hRoot.const_mul 2) ?_
  filter_upwards [hCube] with x hx
  have h0 : 0 ≤ 1 - |x| := sub_nonneg.mpr hx
  have h1 : 1 - |x| ≤ 1 := sub_le_self _ (abs_nonneg _)
  have hSq : (1 - |x|) ^ 2 ≤ 1 - |x| := by
    simpa only [pow_two, mul_one] using mul_le_mul_of_nonneg_left h1 h0
  have hLe : 1 - |x| ≤ Real.sqrt (1 - |x|) := by
    simpa only [Real.sqrt_sq h0] using Real.sqrt_le_sqrt hSq
  calc
    1 - x ^ 2 = (1 - |x|) * (1 + |x|) := by rw [← sq_abs x]; ring
    _ ≤ (1 - |x|) * 2 := mul_le_mul_of_nonneg_left (by linarith) h0
    _ ≤ _ := by linarith

theorem terminal_uniform_comparison_sqrt {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι]
    (A : κ → ι → ℝ) (a : ℝ) (ha : 0 ≤ a) (hA : ∀ j i, |A j i| ≤ a)
    (c : Finset (ι ⊕ κ) → ℝ)
    (hBool : ∀ z : (ι ⊕ κ) → Bool,
      mlEval c (fun k => sgnVal (z k)) = 1 ∨ mlEval c (fun k => sgnVal (z k)) = -1)
    (ν : Measure ℝ) [IsProbabilityMeasure ν] (hCenter : ∫ x, x ∂ν = 0)
    (hCube : ∀ᵐ x ∂ν, |x| ≤ 1) :
    |(∑ f : ι → Bool, terminalEval A c (fun i => sgnVal (f i))) / 2 ^ Fintype.card ι -
      ∫ x : ι → ℝ, terminalEval A c x ∂(Measure.pi (fun _ : ι => ν))| ≤
        2 * (Fintype.card ι : ℝ) * (1 + (Fintype.card κ : ℝ) * a) *
          (∫ y, Real.sqrt (1 - |y|) ∂ν) := by
  refine (terminal_uniform_comparison A a hA c hBool ν hCenter hCube).trans ?_
  calc
    _ ≤ (Fintype.card ι : ℝ) * (1 + (Fintype.card κ : ℝ) * a) *
        (2 * (∫ y, Real.sqrt (1 - |y|) ∂ν)) :=
      mul_le_mul_of_nonneg_left (terminal_sq_deficit_le_sqrt ν hCube) (by positivity)
    _ = _ := by ring

end ForrWalk

namespace ForrWalk

/-- The main theorem: the discrete Forrelation distribution `F_n` fools
every Boolean `C` whose ±1-restrictions have level-2 Fourier mass at most
`t`, up to `O(max(t,1)·log N/√N)` (existential-constant form). -/
theorem forrelation_pseudorandom (hGF : gaussianFoolingProp) (hGT : gaussianTailProp) :
    ∃ K : ℝ, 0 < K ∧ ∀ (n : ℕ) (hn : 1 ≤ n) (c : Finset (Bits n ⊕ Bits n) → ℝ)
      (hBool : ∀ z : (Bits n ⊕ Bits n) → Bool,
        mlEval c (fun i => sgnVal (z i)) = 1 ∨ mlEval c (fun i => sgnVal (z i)) = -1)
      (t : ℝ) (ht : 0 ≤ t)
      (hL12 : ∀ ρ : Bits n ⊕ Bits n → Option Bool,
        fourierMass2 (fun z => mlEval c (restr ρ z)) ≤ t),
      |forrExp (mlEval c) - unifExp (mlEval c)| ≤
        K * max t 1 * (Real.log ((2 : ℝ) ^ n) / Real.sqrt ((2 : ℝ) ^ n)) :=
  -- CHECKPOINT forrelation_pseudorandom BEGIN
  by
    classical
    obtain ⟨K, hK, hF⟩ := hGF
    refine ⟨(192 * K + 307204) / Real.log 2, div_pos (by positivity) (Real.log_pos (by norm_num)), ?_⟩
    intro n hn c hBool t _ht hL12
    let T := ForrelationRoute.walkSteps n
    let v := walkV n
    let τ := max t 1
    have hτ : 1 ≤ τ := le_max_right _ _
    have hL (ρ : (Bits n ⊕ Bits n) → Option Bool) :
        fourierMass2 (fun z => mlEval c (restr ρ z)) ≤ τ := (hL12 ρ).trans (le_max_left _ _)
    have hvsmall : (v : ℝ) ≤ 1 / 100 := (walkV_coe hn).trans_le (walk_eps_le hn)
    have hcenter (k : ℕ) : ∫ x, x ∂walkLaw v k = 0 :=
      walkLaw_integral_id_zero v (ForrelationRoute.integral_clip_gaussian v) k
    have hcube (k : ℕ) : ∀ᵐ x ∂walkLaw v k, x ∈ Set.Icc (-1 : ℝ) 1 := by
      filter_upwards [walkLaw_ae_mem v k] with x hx
      exact abs_le.mp hx
    have hstep0 : 0 ≤ K * walkDelta n * τ + 8 * (2 : ℝ) ^ n * Real.exp (-50 * n) :=
      add_nonneg (mul_nonneg (mul_nonneg hK.le (walkDelta_pos hn).le) (le_trans zero_le_one hτ)) (by positivity)
    have hstep (k : ℕ) :
        |(∫ x, walkH c x ∂jointWalkLaw (Bits n) v (k + 1)) -
          ∫ x, walkH c x ∂jointWalkLaw (Bits n) v k| ≤
          K * walkDelta n * τ + ForrelationRoute.walkStepError n := by
      have hb := measureReal_walkGoodHistory_compl (ν := walkLaw v k) hn (hcube k) (hcenter k)
      refine (jointWalkLaw_step_error_of_bad (ι := Bits n) v k (walkH_measurable c) (M := 1)
        (fun _ hx => walkH_abs_le c hBool hx) (measurableSet_walkGoodHistory n).compl hstep0 ?_).trans ?_
      · intro x hx hgood
        have hg : walkGood x := by
          change x ∈ walkGoodHistory n
          exact not_not.mp hgood
        exact walk_step_comparison hn hGT hF c τ hτ hBool hL x hx hg
      · change (jointWalkLaw (Bits n) v k).real (walkGoodHistory n)ᶜ ≤ _ at hb
        unfold ForrelationRoute.walkStepError ForrelationRoute.walkSize
        linarith
    have hstart : walkH c (0 : Bits n → ℝ) = mlEval c 0 := by
      unfold walkH
      congr 1
      funext i
      cases i <;> simp [walkAx, trnc]
    have hwalk : |(∫ x, walkH c x ∂jointWalkLaw (Bits n) v T) - unifExp (mlEval c)| ≤
        (T : ℝ) * (K * walkDelta n * τ + ForrelationRoute.walkStepError n) := by
      rw [unifExp_mlEval, ← hstart]
      have hh := jointWalkLaw_telescope_of_steps v T (H := walkH c)
        (fun _ => K * walkDelta n * τ + ForrelationRoute.walkStepError n) (fun k _ => hstep k)
      simpa only [Finset.sum_const, Finset.card_range, nsmul_eq_mul] using hh
    have hpot : (∫ x, Real.sqrt (1 - |x|) ∂walkLaw v T) ≤ (1 - (v : ℝ) / 32) ^ T := by
      have hp := walkLaw_integral_le_pow v (H := fun x => Real.sqrt (1 - |x|))
        (by fun_prop) (M := 1) (q := 1 - (v : ℝ) / 32)
        (fun x _ => by
          rw [abs_of_nonneg (Real.sqrt_nonneg _)]
          simpa using Real.sqrt_le_sqrt (sub_le_self (1 : ℝ) (abs_nonneg x))) (by linarith)
        (fun x hx => ForrelationRoute.gaussian_contraction (walkV_pos hn) hvsmall
          (hGT.2 v (walkV_pos hn) 1 (by norm_num)) hx) T
      simpa using hp
    have hterm := terminal_uniform_comparison_sqrt (@walkA n) (walkScale n) (Real.sqrt_nonneg _)
      (fun row col => (walk_abs_A row col).le) c hBool (walkLaw v T) (hcenter T) (walkLaw_ae_mem v T)
    have hforr : forrExp (mlEval c) =
        (∑ f : Bits n → Bool, walkH c (fun i => sgnVal (f i))) / 2 ^ Fintype.card (Bits n) := by
      rw [forrExp_mlEval, walk_card_bits]
      unfold walkH
      simp_rw [walk_trnc_A hn]
    have hterm' : |forrExp (mlEval c) - ∫ x, walkH c x ∂jointWalkLaw (Bits n) v T| ≤
        ForrelationRoute.walkTerminalFactor n * (1 - ForrelationRoute.walkEps n / 32) ^ T := by
      have hfactor : 0 ≤ ForrelationRoute.walkTerminalFactor n := by
        unfold ForrelationRoute.walkTerminalFactor ForrelationRoute.walkSize
        positivity
      have hp' : (∫ x, Real.sqrt (1 - |x|) ∂walkLaw v T) ≤
          (1 - ForrelationRoute.walkEps n / 32) ^ T := by
        rw [show ForrelationRoute.walkEps n = epsF n from rfl, ← walkV_coe hn]
        exact hpot
      apply le_trans _ (mul_le_mul_of_nonneg_left hp' hfactor)
      rw [hforr]
      simpa only [walk_card_bits, Nat.cast_pow, Nat.cast_ofNat, terminalEval, walkH, walkAx,
        jointWalkLaw, ForrelationRoute.walkTerminalFactor, ForrelationRoute.walkSize,
        ForrelationRoute.walkEps, walkScale, epsF] using hterm
    apply ForrelationRoute.walk_final_bound hn hK.le hτ
    exact (abs_sub_le _ (∫ x, walkH c x ∂jointWalkLaw (Bits n) v T) _).trans
      ((add_le_add hterm' hwalk).trans_eq (add_comm _ _))
  -- CHECKPOINT forrelation_pseudorandom END

end ForrWalk
