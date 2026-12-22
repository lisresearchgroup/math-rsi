/-
Self-contained statement layer for a theorem in game theory: exponential
decay of the parallel-repetition value of 3-player XOR games of value
`< 1` whose question distribution has no `ℤ`-embeddings, conditional on
the packaged additive-combinatorics input `FreimanAssumption`.

The fixed part (everything above the end-of-fixed-part marker line) is
the definition layer the main theorem's statement needs: finite
distributions as mass functions with supports, the `n`-fold product
distribution on triples of function tuples, the winning probability and
the value of a 3-player XOR game, embeddings into an abelian group and
the no-`ℤ`-embeddings condition, the uniform sum-zero distribution,
Freiman homomorphisms, and the packaged inverse input.
Fidelity notes live in `tests/reference/`.
-/

import Mathlib

namespace XOR3PR

/-! ## Finite distributions -/

/-- A probability distribution on a finite type, as a mass function. -/
structure Dist (α : Type*) [Fintype α] where
  pmf : α → ℝ
  nonneg : ∀ a, 0 ≤ pmf a
  sum_one : ∑ a, pmf a = 1

namespace Dist

variable {α : Type*} [Fintype α]

/-- The support of a distribution: the atoms of positive mass. -/
noncomputable def supp (μ : Dist α) : Finset α :=
  letI : ∀ Q : Prop, Decidable Q := Classical.propDecidable
  Finset.univ.filter fun a => μ.pmf a ≠ 0

/-- The sum of a coordinatewise product over the function type
`Fin n → β` factors: `∑ u, ∏ i, μ.pmf (u i) = ∏ i, ∑ b, μ.pmf b = 1`. -/
lemma prod_pi_sum {β : Type*} [Fintype β] (μ : Dist β) (n : ℕ) :
    ∑ u : Fin n → β, ∏ i : Fin n, μ.pmf (u i) = 1 := by
  have key : (∑ u : Fin n → β, ∏ i : Fin n, μ.pmf (u i)) =
      ∏ _i : Fin n, ∑ b : β, μ.pmf b := by
    rw [Finset.prod_univ_sum, Fintype.piFinset_univ]
  rw [key, Finset.prod_congr rfl (fun i _ => μ.sum_one), Finset.prod_const_one]

end Dist

/-- The `n`-fold product distribution of a distribution on triples, seen
on triples of function tuples (the transpose of `(X × Y × Z)^n`). -/
noncomputable def Dist.pi3 {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    [DecidableEq X] (μ : Dist (X × Y × Z)) (n : ℕ) :
    Dist ((Fin n → X) × (Fin n → Y) × (Fin n → Z)) where
  pmf ω := ∏ i : Fin n, μ.pmf (ω.1 i, ω.2.1 i, ω.2.2 i)
  nonneg ω := Finset.prod_nonneg fun i _ => μ.nonneg (ω.1 i, ω.2.1 i, ω.2.2 i)
  sum_one := by
    let e : (Fin n → X) × (Fin n → Y) × (Fin n → Z) ≃ (Fin n → X × Y × Z) :=
      { toFun := fun ω i => (ω.1 i, ω.2.1 i, ω.2.2 i)
        invFun := fun u => (fun i => (u i).1, fun i => (u i).2.1, fun i => (u i).2.2)
        left_inv := fun ω => rfl
        right_inv := fun u => rfl }
    have h : (∑ ω : (Fin n → X) × (Fin n → Y) × (Fin n → Z),
          ∏ i : Fin n, μ.pmf (ω.1 i, ω.2.1 i, ω.2.2 i))
        = ∑ u : Fin n → X × Y × Z, ∏ i : Fin n, μ.pmf (u i) :=
      Equiv.sum_comp e (fun u => ∏ i : Fin n, μ.pmf (u i))
    rw [h, Dist.prod_pi_sum]

/-! ## 3-player XOR games -/

variable {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
  [DecidableEq X] [DecidableEq Y] [DecidableEq Z]

/-- The winning probability of strategies `f, g, h` in the 3-player XOR
game with question distribution `μ` and target `t`: the verifier samples
`(x, y, z) ~ μ` and accepts iff `f(x) + g(y) + h(z) = t(x, y, z)`. -/
noncomputable def winProb {Ans : Type*} [DecidableEq Ans] [AddCommGroup Ans]
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans)
    (f : X → Ans) (g : Y → Ans) (h : Z → Ans) : ℝ :=
  ∑ ω : X × Y × Z, μ.pmf ω *
    (if f ω.1 + g ω.2.1 + h ω.2.2 = t ω.1 ω.2.1 ω.2.2 then (1 : ℝ) else 0)

/-- The value of the game: the maximum winning probability over all
strategies. -/
noncomputable def gameVal {Ans : Type*} [Fintype Ans] [DecidableEq Ans]
    [AddCommGroup Ans] (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans) : ℝ :=
  letI : DecidableEq ℝ := Classical.decEq ℝ
  letI : Nonempty Ans := ⟨0⟩
  (Finset.univ.image fun σ : (X → Ans) × (Y → Ans) × (Z → Ans) =>
    winProb μ t σ.1 σ.2.1 σ.2.2).max' (Finset.Nonempty.image Finset.univ_nonempty _)

/-- The target function of the `n`-fold parallel repetition: the verifier
samples `n` independent challenges `(x, y, z) ~ μ^⊗n` and the players win
iff they win every coordinate. -/
def repT {Ans : Type*} (t : X → Y → Z → Ans) (n : ℕ) :
    (Fin n → X) → (Fin n → Y) → (Fin n → Z) → (Fin n → Ans) :=
  fun x y z i => t (x i) (y i) (z i)

/-! ## Embeddings and the no-`ℤ`-embeddings condition -/

/-- An embedding of the question distribution into an abelian group:
three maps whose sum vanishes on the support of `μ`. -/
def IsEmbedding {A : Type*} [AddCommGroup A] (μ : Dist (X × Y × Z))
    (σ : X → A) (γ : Y → A) (ϕ : Z → A) : Prop :=
  ∀ x y z, (x, y, z) ∈ μ.supp → σ x + γ y + ϕ z = 0

/-- "`μ` has no `ℤ`-embeddings": every embedding into `(ℤ, +)` is
trivial, i.e. all three maps are constant. -/
def NoZEmbedding (μ : Dist (X × Y × Z)) : Prop :=
  ∀ (σ : X → ℤ) (γ : Y → ℤ) (ϕ : Z → ℤ), IsEmbedding μ σ γ ϕ →
    (∃ a, ∀ x, σ x = a) ∧ (∃ b, ∀ y, γ y = b) ∧ ∃ c, ∀ z, ϕ z = c

/-! ## The uniform sum-zero distribution -/

/-- The uniform distribution over `{(x, y, z) ∈ A³ : x + y + z = 0}`:
the mass is `1/|A|²` on the constraint set. -/
noncomputable def sumZeroDist (A : Type*) [AddCommGroup A] [Fintype A]
    [DecidableEq A] : Dist (A × A × A) where
  pmf ω := if ω.1 + ω.2.1 + ω.2.2 = 0 then ((Fintype.card A : ℝ) ^ 2)⁻¹ else 0
  nonneg ω := by
    by_cases h : ω.1 + ω.2.1 + ω.2.2 = 0
    · rw [if_pos h]
      exact inv_nonneg.mpr (pow_nonneg (Nat.cast_nonneg _) 2)
    · rw [if_neg h]
  sum_one := by
    classical
    haveI : Nonempty A := ⟨0⟩
    let e : A × A ≃ {ω : A × A × A // ω.1 + ω.2.1 + ω.2.2 = 0} :=
      { toFun := fun p => ⟨(p.1, p.2, -(p.1 + p.2)), by simp⟩
        invFun := fun ω => (ω.1.1, ω.1.2.1)
        left_inv := fun p => rfl
        right_inv := fun ω => by
          obtain ⟨⟨x, y, z⟩, h⟩ := ω
          apply Subtype.ext
          rw [add_eq_zero_iff_eq_neg] at h
          simp only [Prod.mk.injEq]
          exact ⟨trivial, trivial, by rw [h, neg_neg]⟩ }
    have hcard : (Finset.univ.filter fun ω : A × A × A =>
        ω.1 + ω.2.1 + ω.2.2 = 0).card = Fintype.card A ^ 2 := by
      rw [← Fintype.card_subtype, ← Fintype.card_congr e, Fintype.card_prod, pow_two]
    rw [← Finset.sum_filter, Finset.sum_const, hcard, nsmul_eq_mul, Nat.cast_pow,
      mul_inv_cancel₀]
    exact pow_ne_zero 2 (Nat.cast_ne_zero.mpr
      (ne_of_gt (Fintype.card_pos_iff.mpr ⟨0⟩)))

/-! ## Freiman homomorphisms and the packaged inverse input -/

/-- A Freiman homomorphism of order `s` on `A'`: sums over `s`-term
relations inside `A'` are preserved. -/
def IsFreimanHom {B G : Type*} [AddCommGroup B] [AddCommGroup G] [DecidableEq B]
    (s : ℕ) (f : B → G) (A' : Finset B) : Prop :=
  ∀ xs ys : Fin s → B, (∀ i, xs i ∈ A') → (∀ i, ys i ∈ A') →
    ∑ i, xs i = ∑ i, ys i → ∑ i, f (xs i) = ∑ i, f (ys i)

/-- The packaged additive-combinatorics inverse input.
If a strategy triple wins the `n`-fold sum-zero game over `ZMod (p^k·M)`
with probability at least `ε`, then the first strategy is an
order-`(p^k·M)` Freiman homomorphism on a subset of `(Fin n → A)` of size
at least `ε^{C·p^k·M}·|A|^n / C` for some `C ≥ 1` chosen for the fixed
data `(A, p, k, M)` — before the repetition count `n`, the strategies
and `ε` (the explicit form of the printed `Ω(ε^{O(p^k N)})·|A|^n`,
whose hidden constants do not depend on `n`); the subset `A'` is
chosen per instance. -/
def FreimanAssumption : Prop :=
  ∀ (A : Type) [AddCommGroup A] [Fintype A] [DecidableEq A]
    (p k M : ℕ), Nat.Prime p → 1 ≤ k → 1 < M →
    ∃ (C : ℝ), 1 ≤ C ∧
    ∀ (n : ℕ), 1 ≤ n →
    ∀ (f g h : (Fin n → A) → Fin n → ZMod (p ^ k * M)) (ε : ℝ), 0 < ε →
      ε ≤ winProb (Dist.pi3 (sumZeroDist A) n)
        (repT (fun _ _ _ => (0 : ZMod (p ^ k * M))) n) f g h →
      ∃ (A' : Finset (Fin n → A)),
        ε ^ (C * (p ^ k * M : ℝ)) * (Fintype.card A : ℝ) ^ n / C ≤ (A'.card : ℝ) ∧
        IsFreimanHom (p ^ k * M) f A'

-- END OF FIXED PART — auxiliary definitions and lemmas may be added below,
-- but the fixed part above and the main-theorem statement must not be
-- modified.

end XOR3PR

namespace XOR3PR

variable {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
  [DecidableEq X] [DecidableEq Y] [DecidableEq Z]

namespace Dist

/-- The support consists exactly of the atoms with positive mass. -/
theorem mem_supp_iff_pmf_pos {α : Type*} [Fintype α] (μ : Dist α) (a : α) :
    a ∈ μ.supp ↔ 0 < μ.pmf a := by
  simp only [Dist.supp, Finset.mem_filter, Finset.mem_univ, true_and]
  exact ne_comm.trans (μ.nonneg a).lt_iff_ne.symm

end Dist

section WinningProbability

omit [DecidableEq X] [DecidableEq Y] [DecidableEq Z]

variable {Ans : Type*} [DecidableEq Ans] [AddCommGroup Ans]
  (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans)
  (f : X → Ans) (g : Y → Ans) (h : Z → Ans)

theorem winProb_nonneg : 0 ≤ winProb μ t f g h := by
  apply Finset.sum_nonneg
  intro ω _
  split
  · simpa using μ.nonneg ω
  · simp

theorem winProb_le_one : winProb μ t f g h ≤ 1 := by
  rw [← μ.sum_one]
  apply Finset.sum_le_sum
  intro ω _
  split
  · simp
  · simpa using μ.nonneg ω

/-- Winning with probability one is equivalent to winning on each supported question. -/
theorem winProb_eq_one_iff :
    winProb μ t f g h = 1 ↔
      ∀ x y z, (x, y, z) ∈ μ.supp → f x + g y + h z = t x y z := by
  constructor
  · intro hwin x y z hmem
    by_contra hlose
    have hlt : winProb μ t f g h < ∑ ω, μ.pmf ω := by
      apply Finset.sum_lt_sum
      · intro ω _
        split
        · simp
        · simpa using μ.nonneg ω
      · refine ⟨(x, y, z), Finset.mem_univ _, ?_⟩
        simpa [hlose] using (μ.mem_supp_iff_pmf_pos (x, y, z)).mp hmem
    rw [hwin, μ.sum_one] at hlt
    exact lt_irrefl _ hlt
  · intro hall
    calc
      winProb μ t f g h = ∑ ω, μ.pmf ω := by
        apply Finset.sum_congr rfl
        rintro ⟨x, y, z⟩ _
        by_cases hmem : (x, y, z) ∈ μ.supp
        · simp [hall x y z hmem]
        · have hzero : μ.pmf (x, y, z) = 0 := by
            simpa [Dist.supp] using hmem
          simp [hzero]
      _ = 1 := μ.sum_one

end WinningProbability

section GameValue

variable {Ans : Type*} [Fintype Ans] [DecidableEq Ans] [AddCommGroup Ans]
  (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans)

theorem gameVal_attained :
    ∃ (f : X → Ans) (g : Y → Ans) (h : Z → Ans), winProb μ t f g h = gameVal μ t := by
  letI : DecidableEq ℝ := Classical.decEq ℝ
  have hmem : gameVal μ t ∈
      Finset.univ.image (fun σ : (X → Ans) × (Y → Ans) × (Z → Ans) =>
        winProb μ t σ.1 σ.2.1 σ.2.2) := by
    unfold gameVal
    exact Finset.max'_mem _ _
  obtain ⟨⟨f, g, h⟩, _, heq⟩ := Finset.mem_image.mp hmem
  exact ⟨f, g, h, heq⟩

theorem winProb_le_gameVal (f : X → Ans) (g : Y → Ans) (h : Z → Ans) :
    winProb μ t f g h ≤ gameVal μ t := by
  letI : DecidableEq ℝ := Classical.decEq ℝ
  unfold gameVal
  apply Finset.le_max'
  exact Finset.mem_image_of_mem _ (Finset.mem_univ (f, g, h))

theorem gameVal_le_iff (r : ℝ) :
    gameVal μ t ≤ r ↔ ∀ (f : X → Ans) (g : Y → Ans) (h : Z → Ans),
      winProb μ t f g h ≤ r := by
  refine ⟨fun hr f g h => (winProb_le_gameVal μ t f g h).trans hr, fun hall => ?_⟩
  obtain ⟨f, g, h, hmax⟩ := gameVal_attained μ t
  exact hmax ▸ hall f g h

theorem le_gameVal_iff (r : ℝ) :
    r ≤ gameVal μ t ↔ ∃ (f : X → Ans) (g : Y → Ans) (h : Z → Ans),
      r ≤ winProb μ t f g h := by
  constructor
  · intro hr
    obtain ⟨f, g, h, hmax⟩ := gameVal_attained μ t
    exact ⟨f, g, h, hmax.symm ▸ hr⟩
  · rintro ⟨f, g, h, hwin⟩
    exact hwin.trans (winProb_le_gameVal μ t f g h)

theorem gameVal_nonneg : 0 ≤ gameVal μ t :=
  (winProb_nonneg μ t (fun _ => 0) (fun _ => 0) (fun _ => 0)).trans
    (winProb_le_gameVal μ t _ _ _)

theorem gameVal_le_one : gameVal μ t ≤ 1 :=
  (gameVal_le_iff μ t 1).mpr (winProb_le_one μ t)

/-- A game has value one exactly when some strategy wins on the whole support. -/
theorem gameVal_eq_one_iff :
    gameVal μ t = 1 ↔
      ∃ (f : X → Ans) (g : Y → Ans) (h : Z → Ans),
        ∀ x y z, (x, y, z) ∈ μ.supp → f x + g y + h z = t x y z := by
  constructor
  · intro hval
    obtain ⟨f, g, h, hmax⟩ := gameVal_attained μ t
    exact ⟨f, g, h, (winProb_eq_one_iff μ t f g h).mp (hmax.trans hval)⟩
  · rintro ⟨f, g, h, hwin⟩
    refine le_antisymm (gameVal_le_one μ t) ?_
    exact (le_gameVal_iff μ t 1).mpr ⟨f, g, h, ((winProb_eq_one_iff μ t f g h).mpr hwin).ge⟩

end GameValue

section Repetition

/-- Split a repeated question into its tail and its first coordinate. -/
private def repetitionHeadTail (X Y Z : Type*) (n : ℕ) :
    (((Fin n → X) × (Fin n → Y) × (Fin n → Z)) × (X × Y × Z)) ≃
      (Fin (n + 1) → X) × (Fin (n + 1) → Y) × (Fin (n + 1) → Z) where
  toFun p := (Fin.cons p.2.1 p.1.1, Fin.cons p.2.2.1 p.1.2.1, Fin.cons p.2.2.2 p.1.2.2)
  invFun ω := ((Fin.tail ω.1, Fin.tail ω.2.1, Fin.tail ω.2.2),
    (ω.1 0, ω.2.1 0, ω.2.2 0))
  left_inv p := by simp
  right_inv ω := by simp

variable {Ans : Type*} [Fintype Ans] [DecidableEq Ans] [AddCommGroup Ans]
  (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans)

private theorem winProb_repetition_succ_le_gameVal (n : ℕ)
    (f : (Fin (n + 1) → X) → Fin (n + 1) → Ans)
    (g : (Fin (n + 1) → Y) → Fin (n + 1) → Ans)
    (h : (Fin (n + 1) → Z) → Fin (n + 1) → Ans) :
    winProb (Dist.pi3 μ (n + 1)) (repT t (n + 1)) f g h ≤ gameVal μ t := by
  let e := repetitionHeadTail X Y Z n
  unfold winProb
  rw [← Equiv.sum_comp e, Fintype.sum_prod_type]
  calc
    _ ≤ ∑ tail, (Dist.pi3 μ n).pmf tail * gameVal μ t := by
      apply Finset.sum_le_sum
      intro tail _
      -- With the tail fixed, projecting each answer to coordinate zero
      -- gives a strategy for the original game.
      let f₀ : X → Ans := fun x => f (Fin.cons x tail.1) 0
      let g₀ : Y → Ans := fun y => g (Fin.cons y tail.2.1) 0
      let h₀ : Z → Ans := fun z => h (Fin.cons z tail.2.2) 0
      refine le_trans (?_ : _ ≤ (Dist.pi3 μ n).pmf tail * winProb μ t f₀ g₀ h₀)
        (mul_le_mul_of_nonneg_left (winProb_le_gameVal μ t f₀ g₀ h₀)
          ((Dist.pi3 μ n).nonneg tail))
      rw [winProb, Finset.mul_sum]
      apply Finset.sum_le_sum
      intro q _
      have hmass : (Dist.pi3 μ (n + 1)).pmf (e (tail, q)) =
          (Dist.pi3 μ n).pmf tail * μ.pmf q := by
        rw [mul_comm ((Dist.pi3 μ n).pmf tail) (μ.pmf q)]
        simp [Dist.pi3, e, repetitionHeadTail, Fin.prod_univ_succ]
      rw [hmass, mul_assoc]
      apply mul_le_mul_of_nonneg_left _ ((Dist.pi3 μ n).nonneg tail)
      apply mul_le_mul_of_nonneg_left _ (μ.nonneg q)
      split
      · rename_i hwin
        have hfirst : f₀ q.1 + g₀ q.2.1 + h₀ q.2.2 = t q.1 q.2.1 q.2.2 := by
          simpa [f₀, g₀, h₀, e, repetitionHeadTail, repT] using congrFun hwin 0
        simp [hfirst]
      · split <;> simp
    _ = gameVal μ t := by
      rw [← Finset.sum_mul, (Dist.pi3 μ n).sum_one, one_mul]

/-- Any strategy for a nonempty repetition wins with probability at most the
value of the original game. -/
theorem winProb_repetition_le_gameVal (n : ℕ) (hn : 1 ≤ n)
    (f : (Fin n → X) → Fin n → Ans)
    (g : (Fin n → Y) → Fin n → Ans)
    (h : (Fin n → Z) → Fin n → Ans) :
    winProb (Dist.pi3 μ n) (repT t n) f g h ≤ gameVal μ t := by
  cases n with
  | zero => simp at hn
  | succ n => exact winProb_repetition_succ_le_gameVal μ t n f g h

/-- Nonempty parallel repetition cannot increase the value. -/
theorem gameVal_repetition_le_gameVal (n : ℕ) (hn : 1 ≤ n) :
    gameVal (Dist.pi3 μ n) (repT t n) ≤ gameVal μ t :=
  (gameVal_le_iff _ _ _).mpr (winProb_repetition_le_gameVal μ t n hn)

end Repetition

end XOR3PR

namespace XOR3PR

section Prefactor

/-- A prefactor disappears for any nonnegative sequence that can be multiplied
by repeating identical blocks. -/
theorem power_control_without_prefactor {v : ℕ → ℝ} {d : ℕ} {C r : ℝ}
    (hv : ∀ n, 0 ≤ v n) (hblocks : ∀ j n : ℕ, v n ^ j ≤ v (j * n))
    (hr : 0 < r) (hcontrol : ∀ n, v n ^ d ≤ C * r ^ n) :
    ∀ n, v n ^ d ≤ r ^ n := by
  intro n
  by_contra! hgt
  have hratio : 1 < v n ^ d / r ^ n := (one_lt_div₀ (pow_pos hr n)).mpr hgt
  obtain ⟨j, hj⟩ := pow_unbounded_of_one_lt C hratio
  have hpow : (v n ^ d) ^ j ≤ C * r ^ (j * n) := calc
    (v n ^ d) ^ j = (v n ^ j) ^ d := by rw [← pow_mul, ← pow_mul, Nat.mul_comm d j]
    _ ≤ v (j * n) ^ d := pow_le_pow_left₀ (pow_nonneg (hv n) j) (hblocks j n) d
    _ ≤ _ := hcontrol (j * n)
  have hbound : (v n ^ d / r ^ n) ^ j ≤ C := by
    rw [div_pow, ← pow_mul r n j, Nat.mul_comm n j]
    exact (div_le_iff₀ (pow_pos hr (j * n))).mpr hpow
  exact hj.not_ge hbound

/-- The geometric rate resulting from power control after removing its prefactor. -/
theorem geometric_bound_of_power_control {v : ℕ → ℝ} {d : ℕ} {C r : ℝ}
    (hv : ∀ n, 0 ≤ v n) (hblocks : ∀ j n : ℕ, v n ^ j ≤ v (j * n))
    (hd : 0 < d) (hr : 0 < r) (hcontrol : ∀ n, v n ^ d ≤ C * r ^ n) :
    ∀ n, v n ≤ (r ^ (1 / (d : ℝ))) ^ n := by
  intro n
  rw [one_div]
  calc
    v n = (v n ^ d) ^ (d : ℝ)⁻¹ := (Real.pow_rpow_inv_natCast (hv n) hd.ne').symm
    _ ≤ (r ^ n) ^ (d : ℝ)⁻¹ := Real.rpow_le_rpow (pow_nonneg (hv n) d)
      (power_control_without_prefactor hv hblocks hr hcontrol n) (inv_nonneg.mpr (Nat.cast_nonneg d))
    _ = _ := (Real.rpow_pow_comm hr.le _ _).symm

/-- A comparison of powers transfers geometric decay to a sequence with independent blocks. -/
theorem geometric_decay_of_power_controls {v w : ℕ → ℝ} {r : ℝ}
    (hv : ∀ n, 0 ≤ v n) (hblocks : ∀ j n : ℕ, v n ^ j ≤ v (j * n))
    (hr : 0 < r) (hr1 : r < 1)
    (hcontrols : ∃ (d : ℕ) (C : ℝ), 0 < d ∧ 0 < C ∧ ∀ n, v n ^ d ≤ C * w n)
    (hw : ∀ n, w n ≤ r ^ n) :
    ∃ s : ℝ, 0 < s ∧ s < 1 ∧ ∀ n, v n ≤ s ^ n := by
  obtain ⟨d, C, hd, hC, hcontrol⟩ := hcontrols
  have hexponent : 0 < 1 / (d : ℝ) := div_pos zero_lt_one (Nat.cast_pos.mpr hd)
  refine ⟨r ^ (1 / (d : ℝ)), Real.rpow_pos_of_pos hr _, Real.rpow_lt_one hr.le hr1 hexponent, ?_⟩
  exact geometric_bound_of_power_control hv hblocks hd hr
    (fun n => (hcontrol n).trans (mul_le_mul_of_nonneg_left (hw n) hC.le))

end Prefactor

section Blocks

variable {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X]
variable {Ans : Type*} [DecidableEq Ans] [AddCommGroup Ans]

/-- Play the original strategy independently on each of the `j` blocks. -/
def repeatStrategyInBlocks {D E : Type*} {n : ℕ} (j : ℕ)
    (f : (Fin n → D) → Fin n → E) (x : Fin (j * n) → D) (i : Fin (j * n)) : E :=
  let bi := (finProdFinEquiv (m := j) (n := n)).symm i
  f (fun k => x (finProdFinEquiv (bi.1, k))) bi.2

@[simp] private theorem repeatStrategyInBlocks_apply {D E : Type*} {n j : ℕ}
    (f : (Fin n → D) → Fin n → E) (x : Fin (j * n) → D) (b : Fin j) (i : Fin n) :
    repeatStrategyInBlocks j f x (finProdFinEquiv (b, i)) =
      f (fun k => x (finProdFinEquiv (b, k))) i := by
  simp [repeatStrategyInBlocks]

private def blockQuestions (X Y Z : Type*) (j n : ℕ) :
    ((Fin (j * n) → X) × (Fin (j * n) → Y) × (Fin (j * n) → Z)) ≃
      (Fin j → (Fin n → X) × (Fin n → Y) × (Fin n → Z)) where
  toFun ω b :=
    (fun i => ω.1 (finProdFinEquiv (b, i)),
     fun i => ω.2.1 (finProdFinEquiv (b, i)),
     fun i => ω.2.2 (finProdFinEquiv (b, i)))
  invFun w :=
    (fun i => let b := finProdFinEquiv.symm i; (w b.1).1 b.2,
     fun i => let b := finProdFinEquiv.symm i; (w b.1).2.1 b.2,
     fun i => let b := finProdFinEquiv.symm i; (w b.1).2.2 b.2)
  left_inv := by
    rintro ⟨x, y, z⟩
    let e := finProdFinEquiv (m := j) (n := n)
    exact Prod.ext (funext fun i => congrArg x (e.apply_symm_apply i))
      (Prod.ext (funext fun i => congrArg y (e.apply_symm_apply i))
        (funext fun i => congrArg z (e.apply_symm_apply i)))
  right_inv := by intro w; funext b; simp

/-- The independently repeated block strategy wins with the product of the block probabilities. -/
theorem winProb_repeat_blocks (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans)
    {n : ℕ} (j : ℕ) (f : (Fin n → X) → Fin n → Ans) (g : (Fin n → Y) → Fin n → Ans)
    (h : (Fin n → Z) → Fin n → Ans) :
    winProb (Dist.pi3 μ (j * n)) (repT t (j * n))
        (repeatStrategyInBlocks j f) (repeatStrategyInBlocks j g) (repeatStrategyInBlocks j h) =
      (winProb (Dist.pi3 μ n) (repT t n) f g h) ^ j := by
  classical
  let Block := (Fin n → X) × (Fin n → Y) × (Fin n → Z)
  let Questions := (Fin (j * n) → X) × (Fin (j * n) → Y) × (Fin (j * n) → Z)
  let blocks := blockQuestions X Y Z j n
  let blockWin (w : Block) : Prop := f w.1 + g w.2.1 + h w.2.2 = repT t n w.1 w.2.1 w.2.2
  let allWin (ω : Questions) : Prop :=
    repeatStrategyInBlocks j f ω.1 + repeatStrategyInBlocks j g ω.2.1 +
      repeatStrategyInBlocks j h ω.2.2 = repT t (j * n) ω.1 ω.2.1 ω.2.2
  let blockMass := (Dist.pi3 μ n).pmf
  let allMass := (Dist.pi3 μ (j * n)).pmf
  let weight (w : Block) : ℝ := blockMass w * if blockWin w then 1 else 0
  have hwin (ω : Questions) : allWin ω ↔ ∀ b, blockWin (blocks ω b) := by
    constructor
    · intro hall b
      funext i
      simpa [allWin, blockWin, blocks, blockQuestions, repT] using
        congrFun hall (finProdFinEquiv (b, i))
    · intro hblocks
      funext i
      obtain ⟨⟨b, k⟩, rfl⟩ := (finProdFinEquiv (m := j) (n := n)).surjective i
      simpa [allWin, blockWin, blocks, blockQuestions, repT] using congrFun (hblocks b) k
  have hmass (ω : Questions) : allMass ω = ∏ b, blockMass (blocks ω b) := by
    change (∏ i, μ.pmf (ω.1 i, ω.2.1 i, ω.2.2 i)) = _
    rw [← (finProdFinEquiv (m := j) (n := n)).prod_comp, Fintype.prod_prod_type]
    rfl
  have hweight (ω : Questions) :
      allMass ω * (if allWin ω then (1 : ℝ) else 0) = ∏ b, weight (blocks ω b) := by
    simp only [weight, Finset.prod_mul_distrib, hmass ω]
    congr 1
    by_cases hall : ∀ b, blockWin (blocks ω b)
    · rw [if_pos ((hwin ω).mpr hall)]
      simp [hall]
    · rw [if_neg (fun hw => hall ((hwin ω).mp hw))]
      obtain ⟨b, hb⟩ := not_forall.mp hall
      exact (Finset.prod_eq_zero (Finset.mem_univ b) (if_neg hb)).symm
  change (∑ ω : Questions, allMass ω * (if allWin ω then (1 : ℝ) else 0)) =
    (∑ w : Block, weight w) ^ j
  calc
    _ = ∑ ω : Questions, ∏ b, weight (blocks ω b) := Finset.sum_congr rfl fun ω _ => hweight ω
    _ = ∑ w : Fin j → Block, ∏ b, weight (w b) :=
      blocks.sum_comp (fun w : Fin j → Block => ∏ b, weight (w b))
    _ = ∏ _ : Fin j, ∑ w : Block, weight w := by
      rw [Finset.prod_univ_sum, Fintype.piFinset_univ]
    _ = _ := by simp

variable [DecidableEq Y] [DecidableEq Z] [Fintype Ans]

private theorem repetition_maximizer (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans) (n : ℕ) :
    ∃ (f : (Fin n → X) → Fin n → Ans) (g : (Fin n → Y) → Fin n → Ans)
      (h : (Fin n → Z) → Fin n → Ans),
      winProb (Dist.pi3 μ n) (repT t n) f g h = gameVal (Dist.pi3 μ n) (repT t n) := by
  letI : DecidableEq ℝ := Classical.decEq ℝ
  have hmem : gameVal (Dist.pi3 μ n) (repT t n) ∈
      Finset.univ.image
        (fun σ : ((Fin n → X) → Fin n → Ans) × ((Fin n → Y) → Fin n → Ans) ×
            ((Fin n → Z) → Fin n → Ans) =>
          winProb (Dist.pi3 μ n) (repT t n) σ.1 σ.2.1 σ.2.2) := by
    unfold gameVal
    exact Finset.max'_mem _ _
  obtain ⟨⟨f, g, h⟩, _, hmax⟩ := Finset.mem_image.mp hmem
  exact ⟨f, g, h, hmax⟩

/-- Playing an optimal `n`-coordinate strategy in independent blocks
gives a lower bound on the value of the `j * n`-coordinate game. -/
theorem gameVal_repetition_pow_le (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans) (j n : ℕ) :
    gameVal (Dist.pi3 μ n) (repT t n) ^ j ≤ gameVal (Dist.pi3 μ (j * n)) (repT t (j * n)) := by
  obtain ⟨f, g, h, hmax⟩ := repetition_maximizer μ t n
  let F := repeatStrategyInBlocks j f
  let G := repeatStrategyInBlocks j g
  let H := repeatStrategyInBlocks j h
  letI : DecidableEq ℝ := Classical.decEq ℝ
  let score (σ : ((Fin (j * n) → X) → Fin (j * n) → Ans) ×
      ((Fin (j * n) → Y) → Fin (j * n) → Ans) × ((Fin (j * n) → Z) → Fin (j * n) → Ans)) :=
    winProb (Dist.pi3 μ (j * n)) (repT t (j * n)) σ.1 σ.2.1 σ.2.2
  let scores := Finset.univ.image score
  have hmem : score (F, G, H) ∈ scores :=
    Finset.mem_image_of_mem score (Finset.mem_univ (F, G, H))
  calc
    _ = winProb (Dist.pi3 μ n) (repT t n) f g h ^ j :=
      congrArg (fun p : ℝ => p ^ j) hmax.symm
    _ = score (F, G, H) := (winProb_repeat_blocks μ t j f g h).symm
    _ ≤ _ := Finset.le_max' scores _ hmem

/-- Power control of the repeated game values gives a geometric bound with no prefactor. -/
theorem gameVal_repetition_geometric_of_power_control
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans) {d : ℕ} {C r : ℝ}
    (hd : 0 < d) (hr : 0 < r)
    (hcontrol : ∀ n, gameVal (Dist.pi3 μ n) (repT t n) ^ d ≤ C * r ^ n) :
    ∀ n, gameVal (Dist.pi3 μ n) (repT t n) ≤ (r ^ (1 / (d : ℝ))) ^ n := by
  refine geometric_bound_of_power_control
    (v := fun n => gameVal (Dist.pi3 μ n) (repT t n))
    ?_ (gameVal_repetition_pow_le μ t) hd hr hcontrol
  intro n
  obtain ⟨f, g, h, hmax⟩ := repetition_maximizer μ t n
  rw [← hmax]
  apply Finset.sum_nonneg
  intro q _
  split
  · simpa using (Dist.pi3 μ n).nonneg q
  · simp

end Blocks

end XOR3PR

namespace XOR3PR

variable {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
  [DecidableEq X]
variable {Ans : Type*} [DecidableEq Ans] [AddCommGroup Ans]

/-- One rate in `(0, 1)` bounds the winning probability of every repeated strategy. -/
def StrategyDecay (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans) : Prop :=
  ∃ r : ℝ, 0 < r ∧ r < 1 ∧
    ∀ (n : ℕ) (f : (Fin n → X) → Fin n → Ans) (g : (Fin n → Y) → Fin n → Ans)
      (h : (Fin n → Z) → Fin n → Ans),
      winProb (Dist.pi3 μ n) (repT t n) f g h ≤ r ^ n

section Reindexing

variable {ι : Type*}

private def winsEveryCoordinate (t : X → Y → Z → Ans)
    (f : (ι → X) → ι → Ans) (g : (ι → Y) → ι → Ans) (h : (ι → Z) → ι → Ans)
    (q : ι → X × Y × Z) : Prop :=
  ∀ i, f (fun j => (q j).1) i + g (fun j => (q j).2.1) i + h (fun j => (q j).2.2) i =
    t (q i).1 (q i).2.1 (q i).2.2

private noncomputable def acceptanceIndicator (p : Prop) : ℝ :=
  letI := Classical.propDecidable p
  if p then 1 else 0

private theorem acceptanceIndicator_mono {p q : Prop} (hpq : p → q) :
    acceptanceIndicator p ≤ acceptanceIndicator q := by
  classical
  by_cases hp : p
  · simp [acceptanceIndicator, hp, hpq hp]
  · by_cases hq : q <;> simp [acceptanceIndicator, hp, hq]

private noncomputable def repetitionSum [Fintype ι] [DecidableEq ι] (mass : (ι → X × Y × Z) → ℝ)
    (t : X → Y → Z → Ans)
    (f : (ι → X) → ι → Ans) (g : (ι → Y) → ι → Ans) (h : (ι → Z) → ι → Ans) : ℝ :=
  ∑ q, mass q * acceptanceIndicator (winsEveryCoordinate t f g h q)

private def transposeQuestions :
    ((ι → X) × (ι → Y) × (ι → Z)) ≃ (ι → X × Y × Z) where
  toFun q i := (q.1 i, q.2.1 i, q.2.2 i)
  invFun q := (fun i => (q i).1, fun i => (q i).2.1, fun i => (q i).2.2)
  left_inv _ := rfl
  right_inv _ := rfl

private theorem winProb_eq_repetitionSum (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans)
    (n : ℕ) (f : (Fin n → X) → Fin n → Ans) (g : (Fin n → Y) → Fin n → Ans)
    (h : (Fin n → Z) → Fin n → Ans) :
    winProb (Dist.pi3 μ n) (repT t n) f g h =
      repetitionSum (fun q => ∏ i, μ.pmf (q i)) t f g h := by
  unfold winProb repetitionSum
  rw [← Equiv.sum_comp (transposeQuestions (ι := Fin n) (X := X) (Y := Y) (Z := Z))]
  apply Finset.sum_congr rfl
  intro q _
  have hiff :
      (f q.1 + g q.2.1 + h q.2.2 = repT t n q.1 q.2.1 q.2.2) ↔
        winsEveryCoordinate t f g h (transposeQuestions q) := by
    simp [winsEveryCoordinate, transposeQuestions, repT, funext_iff]
  have hscore :
      (if f q.1 + g q.2.1 + h q.2.2 = repT t n q.1 q.2.1 q.2.2 then (1 : ℝ) else 0) =
        acceptanceIndicator (winsEveryCoordinate t f g h (transposeQuestions q)) := by
    classical
    unfold acceptanceIndicator
    exact if_congr hiff rfl rfl
  rw [hscore]
  rfl

private theorem repetitionSum_le_of_fin [Fintype ι] [DecidableEq ι]
    {μ : Dist (X × Y × Z)} {t : X → Y → Z → Ans} {r : ℝ}
    (hbound : ∀ n (f : (Fin n → X) → Fin n → Ans) (g : (Fin n → Y) → Fin n → Ans)
        (h : (Fin n → Z) → Fin n → Ans),
        winProb (Dist.pi3 μ n) (repT t n) f g h ≤ r ^ n)
    (f : (ι → X) → ι → Ans) (g : (ι → Y) → ι → Ans) (h : (ι → Z) → ι → Ans) :
    repetitionSum (fun q => ∏ i, μ.pmf (q i)) t f g h ≤ r ^ Fintype.card ι := by
  classical
  let e := Fintype.equivFin ι
  let eQ := e.arrowCongr (Equiv.refl (X × Y × Z))
  let f' (x : Fin (Fintype.card ι) → X) i := f (x ∘ e) (e.symm i)
  let g' (y : Fin (Fintype.card ι) → Y) i := g (y ∘ e) (e.symm i)
  let h' (z : Fin (Fintype.card ι) → Z) i := h (z ∘ e) (e.symm i)
  have hb := hbound (Fintype.card ι) f' g' h'
  rw [winProb_eq_repetitionSum] at hb
  refine le_trans (le_of_eq ?_) hb
  unfold repetitionSum
  rw [← Equiv.sum_comp eQ]
  apply Finset.sum_congr rfl
  intro q _
  have hmass : (∏ i : Fin (Fintype.card ι), μ.pmf (eQ q i)) = ∏ i : ι, μ.pmf (q i) :=
    Equiv.prod_comp e.symm (fun i => μ.pmf (q i))
  have hwin : winsEveryCoordinate t f' g' h' (eQ q) ↔ winsEveryCoordinate t f g h q := by
    simp only [winsEveryCoordinate, f', g', h', eQ, Equiv.arrowCongr, Equiv.coe_fn_mk,
      Equiv.refl_apply, Function.comp_def, Equiv.symm_apply_apply]
    constructor
    · intro hw i
      simpa only [Equiv.symm_apply_apply] using hw (e i)
    · intro hw i
      exact hw (e.symm i)
  dsimp only
  rw [hmass, ← hwin]

end Reindexing

/-- The target outside the support can be changed without affecting decay. -/
theorem StrategyDecay.congr_support {μ : Dist (X × Y × Z)} {t u : X → Y → Z → Ans}
    (htu : ∀ x y z, (x, y, z) ∈ μ.supp → t x y z = u x y z) :
    StrategyDecay μ t ↔ StrategyDecay μ u := by
  have hwin (n : ℕ) (f : (Fin n → X) → Fin n → Ans) (g : (Fin n → Y) → Fin n → Ans)
      (h : (Fin n → Z) → Fin n → Ans) :
      winProb (Dist.pi3 μ n) (repT t n) f g h =
        winProb (Dist.pi3 μ n) (repT u n) f g h := by
    classical
    simp only [winProb_eq_repetitionSum, repetitionSum]
    apply Finset.sum_congr rfl
    intro q _
    by_cases hz : ∃ i, μ.pmf (q i) = 0
    · obtain ⟨i, hi⟩ := hz
      rw [Finset.prod_eq_zero (Finset.mem_univ i) hi, zero_mul, zero_mul]
    · have htarget (i : Fin n) : t (q i).1 (q i).2.1 (q i).2.2 =
          u (q i).1 (q i).2.1 (q i).2.2 := by
        apply htu
        simpa [Dist.supp] using (fun hi => hz ⟨i, hi⟩ : μ.pmf (q i) ≠ 0)
      simp only [winsEveryCoordinate, htarget]
  constructor <;> rintro ⟨r, hr, hr1, hb⟩
  · exact ⟨r, hr, hr1, fun n f g h => hwin n f g h ▸ hb n f g h⟩
  · exact ⟨r, hr, hr1, fun n f g h => (hwin n f g h).symm ▸ hb n f g h⟩

omit [DecidableEq Ans] in
private theorem add_local_targets_iff (x y z a b c target : Ans) :
    (x + a) + (y + b) + (z + c) = target + a + b + c ↔ x + y + z = target := by
  rw [show (x + a) + (y + b) + (z + c) = x + y + z + a + b + c by ac_rfl]
  exact ⟨fun h => add_right_cancel (add_right_cancel (add_right_cancel h)), fun h => by rw [h]⟩

private theorem winProb_shift_target (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans)
    (a : X → Ans) (b : Y → Ans) (c : Z → Ans)
    (n : ℕ) (f : (Fin n → X) → Fin n → Ans) (g : (Fin n → Y) → Fin n → Ans)
    (h : (Fin n → Z) → Fin n → Ans) :
    winProb (Dist.pi3 μ n) (repT (fun x y z => t x y z + a x + b y + c z) n)
        (fun x i => f x i + a (x i)) (fun y i => g y i + b (y i)) (fun z i => h z i + c (z i)) =
      winProb (Dist.pi3 μ n) (repT t n) f g h := by
  simp only [winProb_eq_repetitionSum, repetitionSum]
  apply Finset.sum_congr rfl
  intro q _
  have hw :
      winsEveryCoordinate (fun x y z => t x y z + a x + b y + c z)
        (fun x i => f x i + a (x i)) (fun y i => g y i + b (y i))
        (fun z i => h z i + c (z i)) q ↔ winsEveryCoordinate t f g h q := by
    apply forall_congr'
    intro i
    exact add_local_targets_iff _ _ _ _ _ _ _
  rw [hw]

/-- Adding one function of each player's question to the target preserves decay. -/
theorem StrategyDecay.shift_iff {μ : Dist (X × Y × Z)} {t u : X → Y → Z → Ans}
    (a : X → Ans) (b : Y → Ans) (c : Z → Ans)
    (ht : ∀ x y z, (x, y, z) ∈ μ.supp → u x y z = t x y z + a x + b y + c z) :
    StrategyDecay μ u ↔ StrategyDecay μ t := by
  refine (StrategyDecay.congr_support ht).trans ?_
  constructor <;> rintro ⟨r, hr, hr1, hb⟩ <;> refine ⟨r, hr, hr1, fun n f g h => ?_⟩
  · rw [← winProb_shift_target μ t a b c n f g h]
    exact hb n _ _ _
  · have heq := winProb_shift_target μ t a b c n
      (fun x i => f x i - a (x i)) (fun y i => g y i - b (y i)) (fun z i => h z i - c (z i))
    simp only [sub_add_cancel] at heq
    exact heq.le.trans (hb n _ _ _)

section Masks

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

private def fillCoordinates {D : Type*} (s : Finset ι)
    (active : s → D) (rest : ↥(sᶜ) → D) (i : ι) : D :=
  if hi : i ∈ s then active ⟨i, hi⟩ else rest ⟨i, Finset.mem_compl.mpr hi⟩

private def fillCoordinatesEquiv (D : Type*) (s : Finset ι) :
    ((↥(sᶜ) → D) × (s → D)) ≃ (ι → D) where
  toFun p := fillCoordinates s p.2 p.1
  invFun q := (fun i => q i, fun i => q i)
  left_inv := by
    rintro ⟨b, a⟩
    apply Prod.ext <;> funext i
    · exact dif_neg (Finset.mem_compl.mp i.property)
    · exact dif_pos i.property
  right_inv q := by
    funext i
    by_cases hi : i ∈ s <;> simp [fillCoordinates, hi]

private theorem project_fillCoordinates {D E : Type*} (k : D → E) (s : Finset ι)
    (a : s → D) (b : ↥(sᶜ) → D) :
    (fun i => k (fillCoordinates s a b i)) =
      fillCoordinates s (fun i => k (a i)) (fun i => k (b i)) := by
  funext i
  by_cases hi : i ∈ s <;> simp [fillCoordinates, hi]

private theorem sum_prod_pmf {D : Type*} [Fintype D] (μ : Dist D) :
    (∑ q : ι → D, ∏ i, μ.pmf (q i)) = 1 := by
  rw [← Fintype.prod_sum]
  simp [μ.sum_one]

private theorem repetitionSum_mask_le
    (ν τ : Dist (X × Y × Z)) (t : X → Y → Z → Ans)
    {r : ℝ} (hbound : ∀ n (f : (Fin n → X) → Fin n → Ans) (g : (Fin n → Y) → Fin n → Ans)
      (h : (Fin n → Z) → Fin n → Ans), winProb (Dist.pi3 ν n) (repT t n) f g h ≤ r ^ n)
    (s : Finset ι) (f : (ι → X) → ι → Ans) (g : (ι → Y) → ι → Ans)
    (h : (ι → Z) → ι → Ans) :
    repetitionSum (fun q => (∏ i ∈ s, ν.pmf (q i)) * ∏ i ∈ sᶜ, τ.pmf (q i))
      t f g h ≤ r ^ s.card := by
  classical
  let e := fillCoordinatesEquiv (X × Y × Z) s
  unfold repetitionSum
  rw [← Equiv.sum_comp e, Fintype.sum_prod_type]
  calc
    _ ≤ ∑ b : ↥(sᶜ) → X × Y × Z, (∏ i, τ.pmf (b i)) * r ^ s.card := by
      apply Finset.sum_le_sum
      intro b _
      -- Every player fills its own inactive coordinates using the fixed inactive questions.
      let f' (x : s → X) (i : s) := f (fillCoordinates s x (fun j => (b j).1)) i
      let g' (y : s → Y) (i : s) := g (fillCoordinates s y (fun j => (b j).2.1)) i
      let h' (z : s → Z) (i : s) := h (fillCoordinates s z (fun j => (b j).2.2)) i
      have hb : repetitionSum (fun q => ∏ i, ν.pmf (q i)) t f' g' h' ≤ r ^ s.card := by
        simpa only [Fintype.card_coe] using repetitionSum_le_of_fin hbound f' g' h'
      have hnonneg : 0 ≤ ∏ i, τ.pmf (b i) := Finset.prod_nonneg fun i _ => τ.nonneg (b i)
      refine le_trans (?_ : _ ≤ (∏ i, τ.pmf (b i)) *
        repetitionSum (fun q => ∏ i, ν.pmf (q i)) t f' g' h')
        (mul_le_mul_of_nonneg_left hb hnonneg)
      rw [repetitionSum, Finset.mul_sum]
      apply Finset.sum_le_sum
      intro a _
      have hactive : (∏ i ∈ s, ν.pmf (e (b, a) i)) = ∏ i : s, ν.pmf (a i) := by
        rw [← Finset.prod_coe_sort]
        apply Finset.prod_congr rfl
        intro i _
        simp [e, fillCoordinatesEquiv, fillCoordinates, i.property]
      have hinactive : (∏ i ∈ sᶜ, τ.pmf (e (b, a) i)) = ∏ i : ↥(sᶜ), τ.pmf (b i) := by
        rw [← Finset.prod_coe_sort]
        apply Finset.prod_congr rfl
        intro i _
        simp [e, fillCoordinatesEquiv, fillCoordinates, Finset.mem_compl.mp i.property]
      dsimp only
      rw [hactive, hinactive, mul_comm (∏ i : s, ν.pmf (a i)), mul_assoc]
      refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left ?_ ?_) hnonneg
      · apply acceptanceIndicator_mono
        intro hall i
        have hi := hall i.val
        change _ = _ at hi
        simp only [e, fillCoordinatesEquiv, Equiv.coe_fn_mk] at hi
        rw [project_fillCoordinates (fun q => q.1) s a b,
          project_fillCoordinates (fun q => q.2.1) s a b,
          project_fillCoordinates (fun q => q.2.2) s a b] at hi
        simpa [f', g', h', fillCoordinates, i.property] using hi
      · exact Finset.prod_nonneg fun i _ => ν.nonneg (a i)
    _ = _ := by rw [← Finset.sum_mul, sum_prod_pmf τ, one_mul]

end Masks

/-- A mixture containing a positive proportion of a decaying game also decays. -/
theorem StrategyDecay.of_mixture
    {μ ν τ : Dist (X × Y × Z)} {t : X → Y → Z → Ans} {p : ℝ}
    (hν : StrategyDecay ν t) (hp : 0 < p) (hp1 : p ≤ 1)
    (hmix : ∀ q, μ.pmf q = p * ν.pmf q + (1 - p) * τ.pmf q) :
    StrategyDecay μ t := by
  classical
  obtain ⟨r, hr, hr1, hbound⟩ := hν
  have hq : 0 ≤ 1 - p := sub_nonneg.mpr hp1
  refine ⟨p * r + (1 - p), add_pos_of_pos_of_nonneg (mul_pos hp hr) hq, ?_,
    fun n f g h => ?_⟩
  · calc
      p * r + (1 - p) < p * 1 + (1 - p) :=
        add_lt_add_of_lt_of_le (mul_lt_mul_of_pos_left hr1 hp) le_rfl
      _ = 1 := by rw [mul_one, add_comm, sub_add_cancel]
  rw [winProb_eq_repetitionSum]
  let weight (s : Finset (Fin n)) := p ^ s.card * (1 - p) ^ sᶜ.card
  let score (s : Finset (Fin n)) :=
    repetitionSum (fun q => (∏ i ∈ s, ν.pmf (q i)) * ∏ i ∈ sᶜ, τ.pmf (q i)) t f g h
  calc
    _ = ∑ s, weight s * score s := by
      simp only [score, repetitionSum, Finset.mul_sum]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro q _
      simp only [← mul_assoc]
      rw [← Finset.sum_mul]
      congr 1
      simp_rw [hmix]
      rw [Fintype.prod_add]
      apply Finset.sum_congr rfl
      intro s _
      simp only [Finset.prod_mul_distrib, Finset.prod_const, weight]
      ac_rfl
    _ ≤ ∑ s, weight s * r ^ s.card := by
      apply Finset.sum_le_sum
      intro s _
      exact mul_le_mul_of_nonneg_left (repetitionSum_mask_le ν τ t hbound s f g h)
        (mul_nonneg (pow_nonneg hp.le _) (pow_nonneg hq _))
    _ = ∑ s : Finset (Fin n), (∏ _i ∈ s, p * r) * ∏ _i ∈ sᶜ, (1 - p) := by
      apply Finset.sum_congr rfl
      intro s _
      simp only [Finset.prod_const, weight, mul_pow]
      ac_rfl
    _ = _ := by
      rw [← Fintype.prod_add]
      simp

section Decomposition

variable {D : Type*} [Fintype D]

private theorem pmf_le_one (μ : Dist D) (a : D) : μ.pmf a ≤ 1 := by
  classical
  rw [← μ.sum_one]
  exact Finset.single_le_sum (fun b _ => μ.nonneg b) (Finset.mem_univ a)

private theorem pmf_ne_zero_iff_mem_supp (μ : Dist D) (a : D) :
    μ.pmf a ≠ 0 ↔ a ∈ μ.supp := by
  simp [Dist.supp]

private theorem exists_mixture_of_support_subset (μ ν : Dist D) (hsub : ν.supp ⊆ μ.supp) :
    ∃ (p : ℝ) (τ : Dist D), 0 < p ∧ p ≤ 1 ∧
      ∀ a, μ.pmf a = p * ν.pmf a + (1 - p) * τ.pmf a := by
  classical
  have hs : ν.supp.Nonempty := by
    by_contra hn
    have hz (a : D) : ν.pmf a = 0 := by
      by_contra hne
      exact hn ⟨a, (pmf_ne_zero_iff_mem_supp ν a).mp hne⟩
    have hsum := ν.sum_one
    simp [hz] at hsum
  obtain ⟨a, ha, hmin⟩ := Finset.exists_min_image ν.supp μ.pmf hs
  have ha_pos : 0 < μ.pmf a :=
    (μ.nonneg a).lt_of_ne ((pmf_ne_zero_iff_mem_supp μ a).mpr (hsub ha)).symm
  let p := μ.pmf a / 2
  have hp : 0 < p := div_pos ha_pos zero_lt_two
  have hp1 : p < 1 := by
    apply (div_lt_iff₀ (show (0 : ℝ) < 2 from zero_lt_two)).mpr
    rw [one_mul]
    exact (pmf_le_one μ a).trans_lt one_lt_two
  have hp_le_mass : p ≤ μ.pmf a := by
    apply (div_le_iff₀ (show (0 : ℝ) < 2 from zero_lt_two)).mpr
    rw [mul_two]
    exact le_add_of_nonneg_right ha_pos.le
  have hq : 0 < 1 - p := sub_pos.mpr hp1
  have hdom (b : D) : p * ν.pmf b ≤ μ.pmf b := by
    by_cases hb : b ∈ ν.supp
    · calc
        p * ν.pmf b ≤ p * 1 := mul_le_mul_of_nonneg_left (pmf_le_one ν b) hp.le
        _ ≤ μ.pmf b := by
          simpa only [mul_one] using hp_le_mass.trans (hmin b hb)
    · have hz : ν.pmf b = 0 := by
        by_contra hne
        exact hb ((pmf_ne_zero_iff_mem_supp ν b).mp hne)
      simp [hz, μ.nonneg b]
  let τ : Dist D :=
    { pmf := fun b => (μ.pmf b - p * ν.pmf b) / (1 - p)
      nonneg := fun b => div_nonneg (sub_nonneg.mpr (hdom b)) hq.le
      sum_one := by
        simp only [div_eq_mul_inv]
        rw [← Finset.sum_mul, Finset.sum_sub_distrib, ← Finset.mul_sum,
          μ.sum_one, ν.sum_one, mul_one, mul_inv_cancel₀ hq.ne'] }
  refine ⟨p, τ, hp, hp1.le, fun b => ?_⟩
  change μ.pmf b = p * ν.pmf b + (1 - p) * ((μ.pmf b - p * ν.pmf b) / (1 - p))
  rw [mul_comm (1 - p), div_mul_cancel₀ _ hq.ne', add_comm, sub_add_cancel]

end Decomposition

/-- Exponential decay transfers to a larger support when the targets agree on the smaller one. -/
theorem StrategyDecay.of_support_subset
    {ν μ : Dist (X × Y × Z)} {tν tμ : X → Y → Z → Ans}
    (hν : StrategyDecay ν tν) (hsub : ν.supp ⊆ μ.supp)
    (ht : ∀ x y z, (x, y, z) ∈ ν.supp → tν x y z = tμ x y z) :
    StrategyDecay μ tμ := by
  obtain ⟨p, τ, hp, hp1, hmix⟩ := exists_mixture_of_support_subset μ ν hsub
  exact ((StrategyDecay.congr_support ht).mp hν).of_mixture hp hp1 hmix

section LocalMaps

private theorem sum_product_pushforward
    {ι D E : Type*} [Fintype ι] [DecidableEq ι] [Fintype D] [Fintype E] [DecidableEq E]
    (k : D → E) (m : D → ℝ) (l : E → ℝ)
    (hlaw : ∀ b, l b = ∑ a : {a : D // k a = b}, m a.val)
    (v : (ι → E) → ℝ) :
    (∑ b : ι → E, (∏ i, l (b i)) * v b) =
      ∑ a : ι → D, (∏ i, m (a i)) * v (fun i => k (a i)) := by
  let mapTuple (a : ι → D) (i : ι) := k (a i)
  let fiberEquiv (b : ι → E) :
      (∀ i, {a : D // k a = b i}) ≃ {a : ι → D // mapTuple a = b} :=
    { toFun := fun q => ⟨fun i => (q i).val, funext fun i => (q i).property⟩
      invFun := fun a i => ⟨a.val i, congrFun a.property i⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  calc
    _ = ∑ b : ι → E, ∑ a : {a : ι → D // mapTuple a = b}, (∏ i, m (a.val i)) * v b := by
      apply Finset.sum_congr rfl
      intro b _
      simp_rw [hlaw]
      rw [Fintype.prod_sum, Finset.sum_mul, ← Equiv.sum_comp (fiberEquiv b)]
      rfl
    _ = ∑ a : Σ b : ι → E, {a : ι → D // mapTuple a = b},
          (∏ i, m (a.2.val i)) * v a.1 := by rw [Fintype.sum_sigma]
    _ = _ := by
      rw [← Equiv.sum_comp (Equiv.sigmaFiberEquiv mapTuple).symm]
      rfl

/-- Decay transfers to the game obtained by applying a deterministic map to each
player's question, with the induced law and the same target on supported questions. -/
theorem StrategyDecay.of_local_maps
    {U V W : Type*} [Fintype U] [Fintype V] [Fintype W]
    [DecidableEq U] [DecidableEq V] [DecidableEq W]
    {μ : Dist (X × Y × Z)} {ν : Dist (U × V × W)}
    {t : X → Y → Z → Ans} {u : U → V → W → Ans}
    (hμ : StrategyDecay μ t) (kx : X → U) (ky : Y → V) (kz : Z → W)
    (hlaw : ∀ b : U × V × W,
      ν.pmf b = ∑ a : {a : X × Y × Z // (kx a.1, ky a.2.1, kz a.2.2) = b}, μ.pmf a.val)
    (htarget : ∀ x y z, (x, y, z) ∈ μ.supp → t x y z = u (kx x) (ky y) (kz z)) :
    StrategyDecay ν u := by
  let t' x y z := u (kx x) (ky y) (kz z)
  have hd : StrategyDecay μ t' := (StrategyDecay.congr_support htarget).mp hμ
  obtain ⟨r, hr, hr1, hbound⟩ := hd
  refine ⟨r, hr, hr1, fun n f g h => ?_⟩
  have hb := hbound n (fun x => f (kx ∘ x)) (fun y => g (ky ∘ y)) (fun z => h (kz ∘ z))
  rw [winProb_eq_repetitionSum] at hb ⊢
  unfold repetitionSum at hb ⊢
  have hpush := sum_product_pushforward (fun a : X × Y × Z => (kx a.1, ky a.2.1, kz a.2.2))
    μ.pmf ν.pmf hlaw (fun q : Fin n → U × V × W =>
      acceptanceIndicator (winsEveryCoordinate u f g h q))
  exact hpush.le.trans hb

end LocalMaps

section GameValue

variable [DecidableEq Y] [DecidableEq Z] [Fintype Ans]

/-- The strategy decay rate yields the base-two exponential bound on game values. -/
theorem StrategyDecay.gameVal_exponential {μ : Dist (X × Y × Z)} {t : X → Y → Z → Ans}
    (hdecay : StrategyDecay μ t) :
    ∃ c : ℝ, 0 < c ∧ ∀ n : ℕ,
      gameVal (Dist.pi3 μ n) (repT t n) ≤ (2 : ℝ) ^ (-c * (n : ℝ)) := by
  obtain ⟨r, hr, hr1, hbound⟩ := hdecay
  let c := -Real.log r / Real.log 2
  have hlog2 : 0 < Real.log 2 := Real.log_pos one_lt_two
  have hclog : -c * Real.log 2 = Real.log r := by
    dsimp [c]
    rw [← neg_div, neg_neg, div_mul_cancel₀ _ hlog2.ne']
  refine ⟨c, div_pos (neg_pos.mpr (Real.log_neg hr hr1)) hlog2, fun n => ?_⟩
  have hpow : (2 : ℝ) ^ (-c * (n : ℝ)) = r ^ n := by
    rw [← Real.rpow_natCast r n, Real.rpow_def_of_pos zero_lt_two, Real.rpow_def_of_pos hr]
    congr 1
    calc
      Real.log 2 * (-c * (n : ℝ)) = (-c * Real.log 2) * (n : ℝ) := by ac_rfl
      _ = _ := by rw [hclog]
  rw [hpow]
  unfold gameVal
  apply Finset.max'_le
  intro p hp
  obtain ⟨⟨f, g, h⟩, _, rfl⟩ := Finset.mem_image.mp hp
  exact hbound n f g h

end GameValue

end XOR3PR

namespace XOR3PR.Gadgets

open scoped BigOperators Classical

noncomputable section

/-- Probability of an event under a finite law. -/
def eventMass {Ω : Type*} [Fintype Ω] (μ : Dist Ω) (W : Ω → Prop) : ℝ :=
  ∑ ω, if W ω then μ.pmf ω else 0

/-- Push a finite law forward along a deterministic map. -/
def push {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) : Dist K where
  pmf b := ∑ a, if key a = b then μ.pmf a else 0
  nonneg b := Finset.sum_nonneg fun a _ => by split <;> simp [μ.nonneg]
  sum_one := by
    rw [Finset.sum_comm]
    simpa using μ.sum_one

lemma eventMass_push {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (W : K → Prop) :
    eventMass (push μ key) W = eventMass μ (fun ω => W (key ω)) := by
  classical
  unfold eventMass
  change (∑ b : K, if W b then (∑ a : Ω, if key a = b then μ.pmf a else 0) else 0) = _
  calc
    _ = ∑ b : K, ∑ a : Ω, if key a = b then (if W b then μ.pmf a else 0) else 0 := by
      apply Finset.sum_congr rfl
      intro b _
      by_cases hb : W b <;> simp [hb]
    _ = _ := by rw [Finset.sum_comm]; simp

lemma push_pos_iff {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (b : K) :
    0 < (push μ key).pmf b ↔ ∃ a, key a = b ∧ 0 < μ.pmf a := by
  change 0 < (∑ a, if key a = b then μ.pmf a else 0) ↔ _
  rw [Finset.sum_pos_iff_of_nonneg (fun a _ => by split <;> simp [μ.nonneg])]
  simp only [Finset.mem_univ, true_and]
  constructor
  · rintro ⟨a, ha⟩
    by_cases hk : key a = b
    · exact ⟨a, hk, by simpa [hk] using ha⟩
    · simp [hk] at ha
  · rintro ⟨a, hk, ha⟩
    exact ⟨a, by simpa [hk] using ha⟩

/-- Independent coordinates as a law on untransposed tuples. -/
def independent {Ω : Type*} [Fintype Ω] (μ : Dist Ω) (n : ℕ) : Dist (Fin n → Ω) where
  pmf ω := ∏ j, μ.pmf (ω j)
  nonneg ω := Finset.prod_nonneg fun j _ => μ.nonneg (ω j)
  sum_one := μ.prod_pi_sum n

lemma sum_prod_functions {I Ω : Type*} [Fintype I] [DecidableEq I] [Fintype Ω]
    (f : I → Ω → ℝ) : (∑ w : I → Ω, ∏ i, f i (w i)) = ∏ i, ∑ a, f i a := by
  rw [Finset.prod_univ_sum, Fintype.piFinset_univ]

/-- One leaf is sampled conditionally on sharing its key with the center.
The expression is zero on a zero-mass fiber; such a center is never sampled. -/
def leafWeight {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (center leaf : Ω) : ℝ :=
  if key leaf = key center then μ.pmf leaf / (push μ key).pmf (key center) else 0

lemma leafWeight_nonneg {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (center leaf : Ω) : 0 ≤ leafWeight μ key center leaf := by
  unfold leafWeight
  split
  · exact div_nonneg (μ.nonneg _) ((push μ key).nonneg _)
  · exact le_rfl

lemma leafWeight_pos_iff {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (center leaf : Ω) :
    0 < leafWeight μ key center leaf ↔ key leaf = key center ∧ 0 < μ.pmf leaf := by
  by_cases hk : key leaf = key center
  · rw [leafWeight, if_pos hk]
    constructor
    · intro h
      exact ⟨hk, (div_pos_iff.mp h).elim And.left fun hn =>
        False.elim (not_lt_of_ge (μ.nonneg leaf) hn.1)⟩
    · rintro ⟨_, h⟩
      exact div_pos h ((push_pos_iff μ key _).2 ⟨leaf, hk, h⟩)
  · simp [leafWeight, hk]

lemma leafWeight_sum {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (center : Ω) (hc : 0 < μ.pmf center) :
    ∑ leaf, leafWeight μ key center leaf = 1 := by
  have hm := (push_pos_iff μ key (key center)).2 ⟨center, rfl, hc⟩
  calc
    _ = (∑ leaf, if key leaf = key center then μ.pmf leaf else 0) /
        (push μ key).pmf (key center) := by
      rw [div_eq_mul_inv, Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro leaf _
      by_cases hk : key leaf = key center <;> simp [leafWeight, hk, div_eq_mul_inv]
    _ = 1 := div_self hm.ne'

/-- Center-and-leaves sampler. Leaf `i` shares key `i` with the center. -/
def glue {Ω I : Type*} [Fintype Ω] [Fintype I] [DecidableEq I]
    {K : I → Type*} [∀ i, Fintype (K i)] [∀ i, DecidableEq (K i)]
    (μ : Dist Ω) (key : ∀ i, Ω → K i) : Dist (Ω × (I → Ω)) where
  pmf ω := μ.pmf ω.1 * ∏ i, leafWeight μ (key i) ω.1 (ω.2 i)
  nonneg ω := mul_nonneg (μ.nonneg _) (Finset.prod_nonneg fun i _ => leafWeight_nonneg μ _ _ _)
  sum_one := by
    rw [Fintype.sum_prod_type]
    calc
      _ = ∑ c : Ω, μ.pmf c := by
        apply Finset.sum_congr rfl
        intro c _
        change (∑ l : I → Ω, μ.pmf c * ∏ i, leafWeight μ (key i) c (l i)) = μ.pmf c
        rw [← Finset.mul_sum, sum_prod_functions]
        by_cases hc : μ.pmf c = 0
        · simp [hc]
        · have hc' := (μ.nonneg c).lt_of_ne' hc
          simp [leafWeight_sum μ _ _ hc']
      _ = 1 := μ.sum_one

lemma glue_pos_iff {Ω I : Type*} [Fintype Ω] [Fintype I] [DecidableEq I]
    {K : I → Type*} [∀ i, Fintype (K i)] [∀ i, DecidableEq (K i)]
    (μ : Dist Ω) (key : ∀ i, Ω → K i) (c : Ω) (l : I → Ω) :
    0 < (glue μ key).pmf (c, l) ↔
      0 < μ.pmf c ∧ ∀ i, key i (l i) = key i c ∧ 0 < μ.pmf (l i) := by
  change 0 < μ.pmf c * ∏ i, leafWeight μ (key i) c (l i) ↔ _
  constructor
  · intro h
    refine ⟨(μ.nonneg c).lt_of_ne' ?_, fun i => (leafWeight_pos_iff μ _ _ _).1 ?_⟩
    · intro hz
      simp [hz] at h
    · apply (leafWeight_nonneg μ _ _ _).lt_of_ne'
      intro hz
      rw [Finset.prod_eq_zero (Finset.mem_univ i) hz, mul_zero] at h
      exact (lt_irrefl 0) h
  · rintro ⟨hc, h⟩
    exact mul_pos hc (Finset.prod_pos fun i _ => (leafWeight_pos_iff μ _ _ _).2 (h i))

/-- Mass of good edges in one key fiber. -/
def goodFiber {Ω K : Type*} [Fintype Ω] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (W : Ω → Prop) (b : K) : ℝ :=
  ∑ a, if key a = b ∧ W a then μ.pmf a else 0

/-- Conditional probability that a leaf in this key fiber is good. -/
def conditionalGood {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (W : Ω → Prop) (b : K) : ℝ :=
  goodFiber μ key W b / (push μ key).pmf b

lemma goodFiber_le {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (W : Ω → Prop) (b : K) :
    goodFiber μ key W b ≤ (push μ key).pmf b := by
  apply Finset.sum_le_sum
  intro a _
  by_cases h : key a = b <;> by_cases hw : W a <;> simp [h, hw, μ.nonneg]

lemma conditionalGood_eq_sum {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (W : Ω → Prop) (c : Ω) :
    conditionalGood μ key W (key c) = ∑ a, if W a then leafWeight μ key c a else 0 := by
  unfold conditionalGood goodFiber
  rw [div_eq_mul_inv, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro a _
  by_cases h : key a = key c <;> by_cases hw : W a <;> simp [leafWeight, h, hw, div_eq_mul_inv]

lemma bad_center_mass_le {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (W : Ω → Prop) {s : ℝ} (hs : 0 ≤ s) :
    eventMass μ (fun c => W c ∧ conditionalGood μ key W (key c) < s) ≤ s := by
  have hgroup : eventMass μ (fun c => W c ∧ conditionalGood μ key W (key c) < s) =
      ∑ b, if conditionalGood μ key W b < s then goodFiber μ key W b else 0 := by
    unfold eventMass
    symm
    calc
      _ = ∑ b : K, ∑ a : Ω,
          if key a = b then (if W a ∧ conditionalGood μ key W b < s then μ.pmf a else 0)
          else 0 := by
        apply Finset.sum_congr rfl
        intro b _
        by_cases hb : conditionalGood μ key W b < s
        · simp only [hb, if_true, and_true, goodFiber]
          apply Finset.sum_congr rfl
          intro a _
          by_cases h : key a = b <;> by_cases hw : W a <;> simp [h, hw]
        · simp [hb]
      _ = _ := by
        rw [Finset.sum_comm]
        simp
        apply Finset.sum_congr rfl
        intro c _
        by_cases h : W c ∧ conditionalGood μ key W (key c) < s <;> simp [h]
  rw [hgroup]
  calc
    _ ≤ ∑ b : K, s * (push μ key).pmf b := by
      apply Finset.sum_le_sum
      intro b _
      by_cases hb : conditionalGood μ key W b < s
      · rw [if_pos hb]
        by_cases hp : 0 < (push μ key).pmf b
        · exact (div_lt_iff₀ hp).1 hb |>.le
        · have hz : (push μ key).pmf b = 0 := le_antisymm (le_of_not_gt hp) ((push μ key).nonneg b)
          simpa only [hz, mul_zero] using goodFiber_le μ key W b
      · rw [if_neg hb]
        exact mul_nonneg hs ((push μ key).nonneg b)
    _ = s := by rw [← Finset.mul_sum, (push μ key).sum_one, mul_one]

lemma eventMass_glue_all {Ω I : Type*} [Fintype Ω] [Fintype I] [DecidableEq I]
    {K : I → Type*} [∀ i, Fintype (K i)] [∀ i, DecidableEq (K i)]
    (μ : Dist Ω) (key : ∀ i, Ω → K i) (W : Ω → Prop) :
    eventMass (glue μ key) (fun ω => W ω.1 ∧ ∀ i, W (ω.2 i)) =
      ∑ c, (if W c then μ.pmf c else 0) * ∏ i, conditionalGood μ (key i) W (key i c) := by
  unfold eventMass
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro c _
  simp_rw [conditionalGood_eq_sum]
  rw [← sum_prod_functions, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro l _
  by_cases hc : W c
  · by_cases hl : ∀ i, W (l i)
    · simp [glue, hc, hl]
    · obtain ⟨i, hi⟩ := not_forall.mp hl
      have hz : (∏ i, if W (l i) then leafWeight μ (key i) c (l i) else 0) = 0 :=
        Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])
      simp [hc, hl, hz]
  · simp [hc]

/-- A good center has at most three leaf tests. Losing `w/6` of center
mass for each low-degree test leaves at least `w/2`. -/
def transferBound (leaves : ℕ) (w : ℝ) : ℝ := (w / 2) * (w / 6) ^ leaves

lemma glue_all_lower {Ω I : Type*} [Fintype Ω] [Fintype I] [DecidableEq I]
    {K : I → Type*} [∀ i, Fintype (K i)] [∀ i, DecidableEq (K i)]
    (μ : Dist Ω) (key : ∀ i, Ω → K i) (hI : Fintype.card I ≤ 3) (W : Ω → Prop) :
    transferBound (Fintype.card I) (eventMass μ W) ≤
      eventMass (glue μ key) (fun ω => W ω.1 ∧ ∀ i, W (ω.2 i)) := by
  let w := eventMass μ W
  have hw : 0 ≤ w := Finset.sum_nonneg fun c _ => by split <;> simp [μ.nonneg]
  let s := w / 6
  have hs : 0 ≤ s := by dsimp [s]; positivity
  let high : Ω → Prop := fun c => W c ∧ ∀ i, s ≤ conditionalGood μ (key i) W (key i c)
  let bad : I → Ω → Prop := fun i c => W c ∧ conditionalGood μ (key i) W (key i c) < s
  have hcover : w ≤ eventMass μ high + ∑ i, eventMass μ (bad i) := by
    calc
      w = ∑ c, if W c then μ.pmf c else 0 := rfl
      _ ≤ ∑ c, ((if high c then μ.pmf c else 0) + (∑ i, if bad i c then μ.pmf c else 0)) := by
        apply Finset.sum_le_sum
        intro c _
        have hnon : 0 ≤ ∑ i, if bad i c then μ.pmf c else 0 :=
          Finset.sum_nonneg fun i _ => by split <;> simp [μ.nonneg]
        by_cases hc : W c
        · by_cases hh : high c
          · simp [hc, hh, hnon]
          · have hn : ¬ ∀ i, s ≤ conditionalGood μ (key i) W (key i c) := by
              intro h
              exact hh ⟨hc, h⟩
            obtain ⟨i, hi⟩ := not_forall.mp hn
            have hb : bad i c := ⟨hc, lt_of_not_ge hi⟩
            simp only [hc, hh, if_true, if_false, zero_add]
            calc
              μ.pmf c = (if bad i c then μ.pmf c else 0) := (if_pos hb).symm
              _ ≤ _ := Finset.single_le_sum (f := fun j : I => if bad j c then μ.pmf c else 0)
                (fun j _ => by split <;> simp [μ.nonneg]) (Finset.mem_univ i)
        · simp only [hc, if_false]
          exact add_nonneg (by split <;> simp [μ.nonneg]) hnon
      _ = _ := by
        simp only [eventMass, Finset.sum_add_distrib]
        refine congrArg₂ (· + ·) (Finset.sum_congr rfl ?_) ?_
        · intro c _
          by_cases hc : high c <;> simp [hc]
        · rw [Finset.sum_comm]
          apply Finset.sum_congr rfl
          intro i _
          apply Finset.sum_congr rfl
          intro c _
          by_cases hb : bad i c <;> simp [hb]
  have hbad : (∑ i, eventMass μ (bad i)) ≤ (Fintype.card I : ℝ) * s := by
    calc
      _ ≤ ∑ _ : I, s := Finset.sum_le_sum fun i _ => bad_center_mass_le μ (key i) W hs
      _ = _ := by simp [nsmul_eq_mul]
  have hI' : (Fintype.card I : ℝ) ≤ 3 := by exact_mod_cast hI
  have hlarge : w / 2 ≤ eventMass μ high := by
    have hm := mul_le_mul_of_nonneg_right hI' hs
    dsimp [s] at hbad hm
    linarith
  rw [eventMass_glue_all]
  calc
    transferBound (Fintype.card I) w ≤ eventMass μ high * s ^ Fintype.card I :=
      mul_le_mul_of_nonneg_right hlarge (pow_nonneg hs _)
    _ = ∑ c, (if high c then μ.pmf c else 0) * s ^ Fintype.card I := by
      rw [eventMass, Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro c _
      by_cases hh : high c <;> simp [hh]
    _ ≤ _ := by
      apply Finset.sum_le_sum
      intro c _
      by_cases hh : high c
      · have hprod : s ^ Fintype.card I = ∏ _ : I, s := by simp
        rw [if_pos hh, if_pos hh.1, hprod]
        exact mul_le_mul_of_nonneg_left
          (Finset.prod_le_prod (fun _ _ => hs) fun i _ => hh.2 i) (μ.nonneg c)
      · rw [if_neg hh, zero_mul]
        apply mul_nonneg
        · split <;> simp [μ.nonneg]
        · exact Finset.prod_nonneg fun i _ => by
            rw [conditionalGood_eq_sum μ _ W c]
            exact Finset.sum_nonneg fun a _ => by split <;> simp [leafWeight_nonneg]

/-- Pointwise application of a map on finite tuples. -/
def tupleMap {Ω K : Type*} {n : ℕ} (key : Ω → K) (ω : Fin n → Ω) : Fin n → K :=
  fun j => key (ω j)

lemma push_independent_pmf {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (n : ℕ) (b : Fin n → K) :
    (push (independent μ n) (tupleMap key)).pmf b = (independent (push μ key) n).pmf b := by
  change (∑ a : Fin n → Ω, if tupleMap key a = b then ∏ j, μ.pmf (a j) else 0) =
    ∏ j, ∑ a : Ω, if key a = b j then μ.pmf a else 0
  rw [← sum_prod_functions]
  apply Finset.sum_congr rfl
  intro a _
  by_cases h : tupleMap key a = b
  · rw [if_pos h]
    apply Finset.prod_congr rfl
    intro j _
    have hj : key (a j) = b j := congrFun h j
    rw [if_pos hj]
  · obtain ⟨j, hj⟩ := not_forall.mp (fun h' => h (funext h'))
    rw [if_neg h, Finset.prod_eq_zero (Finset.mem_univ j) (if_neg hj)]

lemma leafWeight_independent {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]
    (μ : Dist Ω) (key : Ω → K) (n : ℕ) (c l : Fin n → Ω) :
    leafWeight (independent μ n) (tupleMap key) c l =
      ∏ j, leafWeight μ key (c j) (l j) := by
  by_cases h : tupleMap key l = tupleMap key c
  · rw [leafWeight, if_pos h, push_independent_pmf]
    change (∏ j, μ.pmf (l j)) / (∏ j, (push μ key).pmf (key (c j))) = _
    rw [← Finset.prod_div_distrib]
    apply Finset.prod_congr rfl
    intro j _
    have hj : key (l j) = key (c j) := congrFun h j
    rw [leafWeight, if_pos hj]
  · obtain ⟨j, hj⟩ := not_forall.mp (fun h' => h (funext h'))
    rw [leafWeight, if_neg h, Finset.prod_eq_zero (Finset.mem_univ j)]
    change ¬ key (l j) = key (c j) at hj
    simp [leafWeight, hj]

/-- Transpose coordinatewise gadget rows into a repeated center and repeated leaves. -/
def glueTranspose (Ω I : Type*) (n : ℕ) :
    (Fin n → Ω × (I → Ω)) ≃ ((Fin n → Ω) × (I → Fin n → Ω)) where
  toFun w := (fun j => (w j).1, fun i j => (w j).2 i)
  invFun w j := (w.1 j, fun i => w.2 i j)
  left_inv _ := rfl
  right_inv _ := rfl

lemma glue_independent_pmf {Ω I : Type*} [Fintype Ω] [Fintype I] [DecidableEq I]
    {K : I → Type*} [∀ i, Fintype (K i)] [∀ i, DecidableEq (K i)]
    (μ : Dist Ω) (key : ∀ i, Ω → K i) (n : ℕ)
    (w : (Fin n → Ω) × (I → Fin n → Ω)) :
    (glue (independent μ n) (fun i => tupleMap (key i))).pmf w =
      (independent (glue μ key) n).pmf ((glueTranspose Ω I n).symm w) := by
  change (∏ j, μ.pmf (w.1 j)) * (∏ i, leafWeight (independent μ n) (tupleMap (key i)) w.1 (w.2 i)) =
    ∏ j, μ.pmf (w.1 j) * ∏ i, leafWeight μ (key i) (w.1 j) (w.2 i j)
  simp_rw [leafWeight_independent]
  rw [Finset.prod_mul_distrib, Finset.prod_comm]

lemma eventMass_mono_on_pos {Ω : Type*} [Fintype Ω] (μ : Dist Ω) (P R : Ω → Prop)
    (h : ∀ ω, 0 < μ.pmf ω → P ω → R ω) : eventMass μ P ≤ eventMass μ R := by
  apply Finset.sum_le_sum
  intro ω _
  by_cases hp : μ.pmf ω = 0
  · simp [hp]
  · by_cases hP : P ω
    · simp [hP, h ω ((μ.nonneg ω).lt_of_ne' hp) hP]
    · simp only [hP, if_false]
      split <;> simp [μ.nonneg]

lemma glue_push_transfer {Ω I U : Type*} [Fintype Ω] [Fintype I] [DecidableEq I]
    [Fintype U] [DecidableEq U]
    {K : I → Type*} [∀ i, Fintype (K i)] [∀ i, DecidableEq (K i)]
    (μ : Dist Ω) (key : ∀ i, Ω → K i) (out : Ω × (I → Ω) → U)
    (hI : Fintype.card I ≤ 3) (n : ℕ)
    (W : (Fin n → Ω) → Prop) (V : (Fin n → U) → Prop)
    (hgood : ∀ (c : Fin n → Ω) (l : I → Fin n → Ω), (∀ j, 0 < μ.pmf (c j)) →
      (∀ i j, key i (l i j) = key i (c j) ∧ 0 < μ.pmf (l i j)) →
      W c → (∀ i, W (l i)) → V (fun j => out (c j, fun i => l i j))) :
    transferBound (Fintype.card I) (eventMass (independent μ n) W) ≤
      eventMass (independent (push (glue μ key) out) n) V := by
  let ρ := glue (independent μ n) (fun i => tupleMap (key i))
  let R : ((Fin n → Ω) × (I → Fin n → Ω)) → Prop :=
    fun w => V (fun j => out (w.1 j, fun i => w.2 i j))
  have hV : eventMass (independent (push (glue μ key) out) n) V = eventMass ρ R := by
    calc
      _ = eventMass (push (independent (glue μ key) n) (tupleMap out)) V := by
        unfold eventMass
        simp_rw [push_independent_pmf]
      _ = eventMass (independent (glue μ key) n) (fun w => V (tupleMap out w)) :=
        eventMass_push _ _ _
      _ = _ := by
        unfold eventMass
        rw [← Equiv.sum_comp (glueTranspose Ω I n).symm]
        simp only [ρ, glue_independent_pmf, R, glueTranspose, Equiv.coe_fn_symm_mk]
        apply Finset.sum_congr rfl
        intro w _
        have hw : V (tupleMap out (fun j => (w.1 j, fun i => w.2 i j))) ↔
            V (fun j => out (w.1 j, fun i => w.2 i j)) := Iff.rfl
        exact if_congr hw rfl rfl
  rw [hV]
  refine (glue_all_lower (independent μ n) (fun i => tupleMap (key i)) hI W).trans ?_
  apply eventMass_mono_on_pos
  rintro ⟨c, l⟩ hpos ⟨hc, hl⟩
  have hrows := (glue_pos_iff (independent μ n) (fun i => tupleMap (key i)) c l).1 hpos
  have every_pos (r : Fin n → Ω) (hr : 0 < (independent μ n).pmf r) (j : Fin n) :
      0 < μ.pmf (r j) := by
    apply (μ.nonneg _).lt_of_ne'
    intro hz
    change 0 < ∏ j, μ.pmf (r j) at hr
    rw [Finset.prod_eq_zero (Finset.mem_univ j) hz] at hr
    exact (lt_irrefl 0) hr
  exact hgood c l (every_pos _ hrows.1)
    (fun i j => ⟨congrFun (hrows.2 i).1 j, every_pos _ (hrows.2 i).2 j⟩) hc hl

/-- Supported boundary tuples are exactly the images of compatible positive rows. -/
lemma mem_supp_push_glue_iff {Ω I U : Type*} [Fintype Ω] [Fintype I] [DecidableEq I]
    [Fintype U] [DecidableEq U]
    {K : I → Type*} [∀ i, Fintype (K i)] [∀ i, DecidableEq (K i)]
    (μ : Dist Ω) (key : ∀ i, Ω → K i) (out : Ω × (I → Ω) → U) (u : U) :
    u ∈ (push (glue μ key) out).supp ↔ ∃ c l, out (c, l) = u ∧ 0 < μ.pmf c ∧
      ∀ i, key i (l i) = key i c ∧ 0 < μ.pmf (l i) := by
  simp only [Dist.supp, Finset.mem_filter, Finset.mem_univ, true_and]
  rw [← ((push (glue μ key) out).nonneg u).lt_iff_ne', push_pos_iff]
  simp [Prod.exists, glue_pos_iff]

section Game

variable {X Y Z A : Type*}
  [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
  [Fintype A] [DecidableEq A] [AddCommGroup A]

/-- The repeated winning predicate on a tuple of untransposed rows. -/
def winsRows (t : X → Y → Z → A) {n : ℕ}
    (f : (Fin n → X) → Fin n → A) (g : (Fin n → Y) → Fin n → A)
    (h : (Fin n → Z) → Fin n → A) (ω : Fin n → X × Y × Z) : Prop :=
  ∀ j, f (fun i => (ω i).1) j + g (fun i => (ω i).2.1) j + h (fun i => (ω i).2.2) j =
    t (ω j).1 (ω j).2.1 (ω j).2.2

lemma winProb_eq_eventMass_rows (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (n : ℕ)
    (f : (Fin n → X) → Fin n → A) (g : (Fin n → Y) → Fin n → A)
    (h : (Fin n → Z) → Fin n → A) :
    winProb (Dist.pi3 μ n) (repT t n) f g h = eventMass (independent μ n) (winsRows t f g h) := by
  let e : (Fin n → X × Y × Z) ≃ ((Fin n → X) × (Fin n → Y) × (Fin n → Z)) :=
    { toFun := fun u => (fun j => (u j).1, fun j => (u j).2.1, fun j => (u j).2.2)
      invFun := fun p j => (p.1 j, p.2.1 j, p.2.2 j)
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  unfold winProb eventMass
  rw [← Equiv.sum_comp e]
  apply Finset.sum_congr rfl
  intro ω _
  have hiff : f (e ω).1 + g (e ω).2.1 + h (e ω).2.2 = repT t n (e ω).1 (e ω).2.1 (e ω).2.2 ↔
      winsRows t f g h ω := by
    rw [funext_iff]
    rfl
  rw [if_congr hiff rfl rfl]
  by_cases hw : winsRows t f g h ω <;> simp [hw, independent, Dist.pi3, e]

lemma winProb_le_gameVal (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (f : X → A) (g : Y → A) (h : Z → A) : winProb μ t f g h ≤ gameVal μ t := by
  unfold gameVal
  apply Finset.le_max'
  exact Finset.mem_image.mpr ⟨(f, g, h), Finset.mem_univ _, rfl⟩

lemma gameVal_attained (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) :
    ∃ (f : X → A) (g : Y → A) (h : Z → A), winProb μ t f g h = gameVal μ t := by
  have hmem : gameVal μ t ∈ (Finset.univ.image fun σ : (X → A) × (Y → A) × (Z → A) =>
      winProb μ t σ.1 σ.2.1 σ.2.2) := by
    unfold gameVal
    exact Finset.max'_mem _ _
  obtain ⟨⟨f, g, h⟩, _, hf⟩ := Finset.mem_image.mp hmem
  exact ⟨f, g, h, hf⟩

/-- Evaluation of a single-round target on a row. -/
def onRow (t : X → Y → Z → A) (ω : X × Y × Z) : A := t ω.1 ω.2.1 ω.2.2

end Game

section Shapes

variable {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
  [DecidableEq X] [DecidableEq Y] [DecidableEq Z]

/-- Left leaf shares `Y`; right leaf shares `X`. -/
def path3XYKey (i : Fin 2) (ω : X × Y × Z) : X ⊕ Y :=
  if i = 0 then Sum.inr ω.2.1 else Sum.inl ω.1

/-- Retain the odd-path endpoint pair and the ordered third-question list. -/
def path3XYOut (r : (X × Y × Z) × (Fin 2 → X × Y × Z)) : X × Y × (Z × Z × Z) :=
  ((r.2 0).1, (r.2 1).2.1, (r.2 0).2.2, r.1.2.2, (r.2 1).2.2)

/-- Length-three path on `X | Y`, exposing a third-question triple. -/
def path3XY (μ : Dist (X × Y × Z)) : Dist (X × Y × (Z × Z × Z)) :=
  push (glue μ path3XYKey) path3XYOut

/-- Left leaf shares `(Y,Z)`; right leaf shares `X`. -/
def grouped3XKey (i : Fin 2) (ω : X × Y × Z) : X ⊕ (Y × Z) :=
  if i = 0 then Sum.inr ω.2 else Sum.inl ω.1

/-- Retain the endpoints of the odd path on `X | (Y,Z)`. -/
def grouped3XOut (r : (X × Y × Z) × (Fin 2 → X × Y × Z)) : X × Y × Z :=
  ((r.2 0).1, (r.2 1).2)

/-- Length-three grouped path on `X | (Y,Z)`. -/
def grouped3X (μ : Dist (X × Y × Z)) : Dist (X × Y × Z) :=
  push (glue μ grouped3XKey) grouped3XOut

/-- The length-two split path joins two rows with the same `Y`. -/
def split2XKey (_ : Fin 1) (ω : X × Y × Z) : Y := ω.2.1

/-- Expose two `X` endpoints and the two `Z` labels, center first. -/
def split2XOut (r : (X × Y × Z) × (Fin 1 → X × Y × Z)) : X × X × (Z × Z) :=
  (r.1.1, (r.2 0).1, r.1.2.2, (r.2 0).2.2)

/-- Length-two split at `Y`, with endpoint strategies `f,-f`. -/
def split2X (μ : Dist (X × Y × Z)) : Dist (X × X × (Z × Z)) :=
  push (glue μ split2XKey) split2XOut

/-- Leaves `A,B,C` share `X,Y,Z` with the center respectively. -/
def starKey (i : Fin 3) (ω : X × Y × Z) : X ⊕ Y ⊕ Z :=
  if i = 0 then Sum.inl ω.1 else
  if i = 1 then Sum.inr (Sum.inl ω.2.1) else Sum.inr (Sum.inr ω.2.2)

/-- Use the boundary convention `(B.x,C.x),(C.y,A.y),(A.z,B.z)`. -/
def starOut (r : (X × Y × Z) × (Fin 3 → X × Y × Z)) :
    (X × X) × (Y × Y) × (Z × Z) :=
  (((r.2 1).1, (r.2 2).1), ((r.2 2).2.1, (r.2 0).2.1), ((r.2 0).2.2, (r.2 1).2.2))

/-- One center and three matching leaves, with the center subtracted. -/
def star (μ : Dist (X × Y × Z)) : Dist ((X × X) × (Y × Y) × (Z × Z)) :=
  push (glue μ starKey) starOut

lemma path3XY_mem_supp_iff (μ : Dist (X × Y × Z)) (ω : X × Y × (Z × Z × Z)) :
    ω ∈ (path3XY μ).supp ↔ ∃ c l, path3XYOut (c, l) = ω ∧ 0 < μ.pmf c ∧
      ∀ i, path3XYKey i (l i) = path3XYKey i c ∧ 0 < μ.pmf (l i) :=
  mem_supp_push_glue_iff _ _ _ _

lemma grouped3X_mem_supp_iff (μ : Dist (X × Y × Z)) (ω : X × Y × Z) :
    ω ∈ (grouped3X μ).supp ↔ ∃ c l, grouped3XOut (c, l) = ω ∧ 0 < μ.pmf c ∧
      ∀ i, grouped3XKey i (l i) = grouped3XKey i c ∧ 0 < μ.pmf (l i) :=
  mem_supp_push_glue_iff _ _ _ _

lemma split2X_mem_supp_iff (μ : Dist (X × Y × Z)) (ω : X × X × (Z × Z)) :
    ω ∈ (split2X μ).supp ↔ ∃ c l, split2XOut (c, l) = ω ∧ 0 < μ.pmf c ∧
      ∀ i, split2XKey i (l i) = split2XKey i c ∧ 0 < μ.pmf (l i) :=
  mem_supp_push_glue_iff _ _ _ _

lemma star_mem_supp_iff (μ : Dist (X × Y × Z)) (ω : (X × X) × (Y × Y) × (Z × Z)) :
    ω ∈ (star μ).supp ↔ ∃ c l, starOut (c, l) = ω ∧ 0 < μ.pmf c ∧
      ∀ i, starKey i (l i) = starKey i c ∧ 0 < μ.pmf (l i) :=
  mem_supp_push_glue_iff _ _ _ _

end Shapes

section Transfers

variable {X Y Z A : Type*}
  [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
  [Fintype A] [DecidableEq A] [AddCommGroup A]

/-- The odd-path endpoints keep their strategies; the third player takes a signed sum. -/
theorem path3XY_transfer (μ : Dist (X × Y × Z))
    (t : X → Y → Z → A) (t' : X → Y → (Z × Z × Z) → A)
    (ht : ∀ c l, 0 < μ.pmf c →
      (∀ i, path3XYKey i (l i) = path3XYKey i c ∧ 0 < μ.pmf (l i)) →
      onRow t' (path3XYOut (c, l)) = onRow t (l 0) - onRow t c + onRow t (l 1))
    (n : ℕ) :
    transferBound 2 (gameVal (Dist.pi3 μ n) (repT t n)) ≤
      gameVal (Dist.pi3 (path3XY μ) n) (repT t' n) := by
  obtain ⟨f, g, h, hw⟩ := gameVal_attained (Dist.pi3 μ n) (repT t n)
  let h' (z : Fin n → Z × Z × Z) : Fin n → A := fun j =>
    h (fun k => (z k).1) j - h (fun k => (z k).2.1) j + h (fun k => (z k).2.2) j
  refine le_trans ?_ (winProb_le_gameVal (Dist.pi3 (path3XY μ) n) (repT t' n) f g h')
  rw [← hw, winProb_eq_eventMass_rows, winProb_eq_eventMass_rows]
  simpa only [path3XY, Fintype.card_fin] using
    (glue_push_transfer μ path3XYKey path3XYOut (by decide) n
      (winsRows t f g h) (winsRows t' f g h') (by
        intro c l hc hl wc wl j
        have hy : (fun k => (l 0 k).2.1) = (fun k => (c k).2.1) := by
          funext k
          simpa [path3XYKey] using (hl 0 k).1
        have hx : (fun k => (l 1 k).1) = (fun k => (c k).1) := by
          funext k
          simpa [path3XYKey, show (1 : Fin 2) ≠ 0 by decide] using (hl 1 k).1
        change _ = onRow t' (path3XYOut (c j, fun i => l i j))
        rw [ht _ _ (hc j) (fun i => hl i j)]
        simp only [onRow]
        rw [← wl 0 j, ← wc j, ← wl 1 j]
        dsimp [path3XYOut, h']
        rw [hy, hx]
        abel))

/-- All original strategies are reused at the corresponding grouped endpoints. -/
theorem grouped3X_transfer (μ : Dist (X × Y × Z))
    (t t' : X → Y → Z → A)
    (ht : ∀ c l, 0 < μ.pmf c →
      (∀ i, grouped3XKey i (l i) = grouped3XKey i c ∧ 0 < μ.pmf (l i)) →
      onRow t' (grouped3XOut (c, l)) = onRow t (l 0) - onRow t c + onRow t (l 1))
    (n : ℕ) :
    transferBound 2 (gameVal (Dist.pi3 μ n) (repT t n)) ≤
      gameVal (Dist.pi3 (grouped3X μ) n) (repT t' n) := by
  obtain ⟨f, g, h, hw⟩ := gameVal_attained (Dist.pi3 μ n) (repT t n)
  refine le_trans ?_ (winProb_le_gameVal (Dist.pi3 (grouped3X μ) n) (repT t' n) f g h)
  rw [← hw, winProb_eq_eventMass_rows, winProb_eq_eventMass_rows]
  simpa only [grouped3X, Fintype.card_fin] using
    (glue_push_transfer μ grouped3XKey grouped3XOut (by decide) n
      (winsRows t f g h) (winsRows t' f g h) (by
        intro c l hc hl wc wl j
        have hyz (k : Fin n) : (l 0 k).2 = (c k).2 := by
          simpa [grouped3XKey] using (hl 0 k).1
        have hy : (fun k => (l 0 k).2.1) = (fun k => (c k).2.1) := by
          funext k
          exact congrArg Prod.fst (hyz k)
        have hz : (fun k => (l 0 k).2.2) = (fun k => (c k).2.2) := by
          funext k
          exact congrArg Prod.snd (hyz k)
        have hx : (fun k => (l 1 k).1) = (fun k => (c k).1) := by
          funext k
          simpa [grouped3XKey, show (1 : Fin 2) ≠ 0 by decide] using (hl 1 k).1
        change _ = onRow t' (grouped3XOut (c j, fun i => l i j))
        rw [ht _ _ (hc j) (fun i => hl i j)]
        simp only [onRow]
        rw [← wl 0 j, ← wc j, ← wl 1 j]
        dsimp [grouped3XOut]
        rw [hy, hz, hx]
        abel))

/-- A two-row split uses `f,-f` at the endpoints and subtracts the third answers. -/
theorem split2X_transfer (μ : Dist (X × Y × Z))
    (t : X → Y → Z → A) (t' : X → X → (Z × Z) → A)
    (ht : ∀ c l, 0 < μ.pmf c →
      (∀ i, split2XKey i (l i) = split2XKey i c ∧ 0 < μ.pmf (l i)) →
      onRow t' (split2XOut (c, l)) = onRow t c - onRow t (l 0))
    (n : ℕ) :
    transferBound 1 (gameVal (Dist.pi3 μ n) (repT t n)) ≤
      gameVal (Dist.pi3 (split2X μ) n) (repT t' n) := by
  obtain ⟨f, g, h, hw⟩ := gameVal_attained (Dist.pi3 μ n) (repT t n)
  let f' (x : Fin n → X) : Fin n → A := fun j => -f x j
  let h' (z : Fin n → Z × Z) : Fin n → A := fun j =>
    h (fun k => (z k).1) j - h (fun k => (z k).2) j
  refine le_trans ?_ (winProb_le_gameVal (Dist.pi3 (split2X μ) n) (repT t' n) f f' h')
  rw [← hw, winProb_eq_eventMass_rows, winProb_eq_eventMass_rows]
  simpa only [split2X, Fintype.card_fin] using
    (glue_push_transfer μ split2XKey split2XOut (by decide) n
      (winsRows t f g h) (winsRows t' f f' h') (by
        intro c l hc hl wc wl j
        have hy : (fun k => (l 0 k).2.1) = (fun k => (c k).2.1) := by
          funext k
          exact (hl 0 k).1
        change _ = onRow t' (split2XOut (c j, fun i => l i j))
        rw [ht _ _ (hc j) (fun i => hl i j)]
        simp only [onRow]
        rw [← wc j, ← wl 0 j]
        dsimp [split2XOut, f', h']
        rw [hy]
        abel))

/-- STAR uses the sum of two original answers at each boundary question. -/
theorem star_transfer (μ : Dist (X × Y × Z))
    (t : X → Y → Z → A) (t' : (X × X) → (Y × Y) → (Z × Z) → A)
    (ht : ∀ c l, 0 < μ.pmf c →
      (∀ i, starKey i (l i) = starKey i c ∧ 0 < μ.pmf (l i)) →
      onRow t' (starOut (c, l)) = onRow t (l 0) + onRow t (l 1) + onRow t (l 2) - onRow t c)
    (n : ℕ) :
    transferBound 3 (gameVal (Dist.pi3 μ n) (repT t n)) ≤
      gameVal (Dist.pi3 (star μ) n) (repT t' n) := by
  obtain ⟨f, g, h, hw⟩ := gameVal_attained (Dist.pi3 μ n) (repT t n)
  let f' (x : Fin n → X × X) : Fin n → A := fun j =>
    f (fun k => (x k).1) j + f (fun k => (x k).2) j
  let g' (y : Fin n → Y × Y) : Fin n → A := fun j =>
    g (fun k => (y k).1) j + g (fun k => (y k).2) j
  let h' (z : Fin n → Z × Z) : Fin n → A := fun j =>
    h (fun k => (z k).1) j + h (fun k => (z k).2) j
  refine le_trans ?_ (winProb_le_gameVal (Dist.pi3 (star μ) n) (repT t' n) f' g' h')
  rw [← hw, winProb_eq_eventMass_rows, winProb_eq_eventMass_rows]
  simpa only [star, Fintype.card_fin] using
    (glue_push_transfer μ starKey starOut (by decide) n
      (winsRows t f g h) (winsRows t' f' g' h') (by
        intro c l hc hl wc wl j
        have hx : (fun k => (l 0 k).1) = (fun k => (c k).1) := by
          funext k
          simpa [starKey] using (hl 0 k).1
        have hy : (fun k => (l 1 k).2.1) = (fun k => (c k).2.1) := by
          funext k
          simpa [starKey, show (1 : Fin 3) ≠ 0 by decide] using (hl 1 k).1
        have hz : (fun k => (l 2 k).2.2) = (fun k => (c k).2.2) := by
          funext k
          simpa [starKey, show (2 : Fin 3) ≠ 0 by decide, show (2 : Fin 3) ≠ 1 by decide]
            using (hl 2 k).1
        change _ = onRow t' (starOut (c j, fun i => l i j))
        rw [ht _ _ (hc j) (fun i => hl i j)]
        simp only [onRow]
        rw [← wl 0 j, ← wl 1 j, ← wl 2 j, ← wc j]
        dsimp [starOut, f', g', h']
        rw [hx, hy, hz]
        abel))

end Transfers

section Realizations

variable {X Y Z A E : Type*}
  [Fintype X] [Fintype Y] [Fintype Z] [AddCommGroup A] [AddCommGroup E]

/-- A target realization in a group containing the answers. -/
def Realizes (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (i : A →+ E)
    (α : X → E) (β : Y → E) (γ : Z → E) : Prop :=
  ∀ ω, 0 < μ.pmf ω → i (onRow t ω) = α ω.1 + β ω.2.1 + γ ω.2.2

/-- Read the target from the realizing group, using zero off the image condition. -/
def targetFrom (i : A →+ E) (α : X → E) (β : Y → E) (γ : Z → E) (x : X) (y : Y) (z : Z) : A :=
  if h : ∃ a, i a = α x + β y + γ z then h.choose else 0

lemma targetFrom_eq (i : A →+ E) (hi : Function.Injective i)
    (α : X → E) (β : Y → E) (γ : Z → E) (x : X) (y : Y) (z : Z) (a : A)
    (ha : i a = α x + β y + γ z) : targetFrom i α β γ x y z = a := by
  have h : ∃ b, i b = α x + β y + γ z := ⟨a, ha⟩
  rw [targetFrom, dif_pos h]
  exact hi (h.choose_spec.trans ha.symm)

lemma path3XY_target_compat (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (i : A →+ E) (hi : Function.Injective i) (α : X → E) (β : Y → E) (γ : Z → E)
    (hr : Realizes μ t i α β γ) (c : X × Y × Z) (l : Fin 2 → X × Y × Z)
    (hc : 0 < μ.pmf c)
    (hl : ∀ j, path3XYKey j (l j) = path3XYKey j c ∧ 0 < μ.pmf (l j)) :
    onRow (targetFrom i α β (fun z : Z × Z × Z => γ z.1 - γ z.2.1 + γ z.2.2))
      (path3XYOut (c, l)) = onRow t (l 0) - onRow t c + onRow t (l 1) := by
  have hy : (l 0).2.1 = c.2.1 := by simpa [path3XYKey] using (hl 0).1
  have hx : (l 1).1 = c.1 := by
    simpa [path3XYKey, show (1 : Fin 2) ≠ 0 by decide] using (hl 1).1
  apply targetFrom_eq i hi
  rw [map_add, map_sub, hr (l 0) (hl 0).2, hr c hc, hr (l 1) (hl 1).2]
  dsimp [path3XYOut]
  rw [hy, hx]
  abel

lemma grouped3X_target_compat (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (i : A →+ E) (hi : Function.Injective i) (α : X → E) (β : Y → E) (γ : Z → E)
    (hr : Realizes μ t i α β γ) (c : X × Y × Z) (l : Fin 2 → X × Y × Z)
    (hc : 0 < μ.pmf c)
    (hl : ∀ j, grouped3XKey j (l j) = grouped3XKey j c ∧ 0 < μ.pmf (l j)) :
    onRow (targetFrom i α β γ) (grouped3XOut (c, l)) =
      onRow t (l 0) - onRow t c + onRow t (l 1) := by
  have hyz : (l 0).2 = c.2 := by simpa [grouped3XKey] using (hl 0).1
  have hx : (l 1).1 = c.1 := by
    simpa [grouped3XKey, show (1 : Fin 2) ≠ 0 by decide] using (hl 1).1
  apply targetFrom_eq i hi
  rw [map_add, map_sub, hr (l 0) (hl 0).2, hr c hc, hr (l 1) (hl 1).2]
  dsimp [grouped3XOut]
  rw [hyz, hx]
  abel

lemma split2X_target_compat (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (i : A →+ E) (hi : Function.Injective i) (α : X → E) (β : Y → E) (γ : Z → E)
    (hr : Realizes μ t i α β γ) (c : X × Y × Z) (l : Fin 1 → X × Y × Z)
    (hc : 0 < μ.pmf c)
    (hl : ∀ j, split2XKey j (l j) = split2XKey j c ∧ 0 < μ.pmf (l j)) :
    onRow (targetFrom i α (fun x => -α x) (fun z : Z × Z => γ z.1 - γ z.2))
      (split2XOut (c, l)) = onRow t c - onRow t (l 0) := by
  have hy : (l 0).2.1 = c.2.1 := (hl 0).1
  apply targetFrom_eq i hi
  rw [map_sub, hr c hc, hr (l 0) (hl 0).2]
  dsimp [split2XOut]
  rw [hy]
  abel

lemma star_target_compat (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (i : A →+ E) (hi : Function.Injective i) (α : X → E) (β : Y → E) (γ : Z → E)
    (hr : Realizes μ t i α β γ) (c : X × Y × Z) (l : Fin 3 → X × Y × Z)
    (hc : 0 < μ.pmf c)
    (hl : ∀ j, starKey j (l j) = starKey j c ∧ 0 < μ.pmf (l j)) :
    onRow (targetFrom i (fun x : X × X => α x.1 + α x.2)
      (fun y : Y × Y => β y.1 + β y.2) (fun z : Z × Z => γ z.1 + γ z.2)) (starOut (c, l)) =
      onRow t (l 0) + onRow t (l 1) + onRow t (l 2) - onRow t c := by
  have hx : (l 0).1 = c.1 := by simpa [starKey] using (hl 0).1
  have hy : (l 1).2.1 = c.2.1 := by
    simpa [starKey, show (1 : Fin 3) ≠ 0 by decide] using (hl 1).1
  have hz : (l 2).2.2 = c.2.2 := by
    simpa [starKey, show (2 : Fin 3) ≠ 0 by decide, show (2 : Fin 3) ≠ 1 by decide]
      using (hl 2).1
  apply targetFrom_eq i hi
  rw [map_sub, map_add, map_add, hr (l 0) (hl 0).2, hr (l 1) (hl 1).2, hr (l 2) (hl 2).2, hr c hc]
  dsimp [starOut]
  rw [hx, hy, hz]
  abel

end Realizations

end

end XOR3PR.Gadgets

namespace XOR3PR.BaseDifference

open Gadgets
open scoped BigOperators Classical

noncomputable section

universe u v w a e

/-- Comparing repetition values by a fixed power and a fixed factor. -/
def Controls (v w : ℕ → ℝ) : Prop :=
  ∃ (d : ℕ) (C : ℝ), 0 < d ∧ 0 < C ∧ ∀ n, v n ^ d ≤ C * w n

lemma Controls.refl (v : ℕ → ℝ) : Controls v v :=
  ⟨1, 1, by decide, by norm_num, fun n => by simp⟩

lemma Controls.trans {v w z : ℕ → ℝ} (hv : ∀ n, 0 ≤ v n)
    (hvw : Controls v w) (hwz : Controls w z) : Controls v z := by
  obtain ⟨d, C, hd, hC, hdC⟩ := hvw
  obtain ⟨k, D, hk, hD, hkD⟩ := hwz
  refine ⟨d * k, C ^ k * D, Nat.mul_pos hd hk, mul_pos (pow_pos hC _) hD, fun n => ?_⟩
  calc
    v n ^ (d * k) = (v n ^ d) ^ k := pow_mul _ _ _
    _ ≤ (C * w n) ^ k := pow_le_pow_left₀ (pow_nonneg (hv n) _) (hdC n) _
    _ = C ^ k * w n ^ k := mul_pow _ _ _
    _ ≤ C ^ k * (D * z n) := mul_le_mul_of_nonneg_left (hkD n) (pow_nonneg hC.le _)
    _ = (C ^ k * D) * z n := by ring

lemma Controls.of_le {v w : ℕ → ℝ} (h : ∀ n, v n ≤ w n) : Controls v w :=
  ⟨1, 1, by decide, by norm_num, fun n => by simpa using h n⟩

lemma Controls.of_gadget {v w : ℕ → ℝ} (k : ℕ)
    (h : ∀ n, transferBound k (v n) ≤ w n) : Controls v w := by
  refine ⟨k + 1, 2 * 6 ^ k, by omega, by positivity, fun n => ?_⟩
  calc
    v n ^ (k + 1) = (2 * 6 ^ k) * transferBound k (v n) := by
      rw [transferBound, div_pow, pow_succ]
      have h6 : (6 : ℝ) ^ k ≠ 0 := by positivity
      field_simp
      <;> ring
    _ ≤ (2 * 6 ^ k) * w n := mul_le_mul_of_nonneg_left (h n) (by positivity)

lemma exists_pos_pmf {Ω : Type*} [Fintype Ω] (μ : Dist Ω) : ∃ ω, 0 < μ.pmf ω := by
  have h : 0 < ∑ ω, μ.pmf ω := by rw [μ.sum_one]; norm_num
  simpa using (Finset.sum_pos_iff_of_nonneg (fun ω _ => μ.nonneg ω)).mp h

lemma mem_supp_iff_pos {Ω : Type*} [Fintype Ω] (μ : Dist Ω) (ω : Ω) :
    ω ∈ μ.supp ↔ 0 < μ.pmf ω := by
  simp [Dist.supp, (μ.nonneg ω).lt_iff_ne']

lemma dist_ext {Ω : Type*} [Fintype Ω] {μ ν : Dist Ω}
    (h : ∀ ω, μ.pmf ω = ν.pmf ω) : μ = ν := by
  cases μ
  cases ν
  congr
  funext ω
  exact h ω

lemma push_eq_of_agree {Ω U : Type*} [Fintype Ω] [Fintype U] [DecidableEq U]
    (μ : Dist Ω) (f g : Ω → U) (h : ∀ ω, 0 < μ.pmf ω → f ω = g ω) :
    push μ f = push μ g := by
  apply dist_ext
  intro z
  change (∑ ω, if f ω = z then μ.pmf ω else 0) = ∑ ω, if g ω = z then μ.pmf ω else 0
  apply Finset.sum_congr rfl
  intro ω _
  by_cases hp : 0 < μ.pmf ω
  · rw [h ω hp]
  · have hz : μ.pmf ω = 0 := le_antisymm (le_of_not_gt hp) (μ.nonneg ω)
    simp [hz]

lemma push_id {Ω : Type*} [Fintype Ω] [DecidableEq Ω] (μ : Dist Ω) : push μ id = μ := by
  apply dist_ext
  intro z
  simp [push]

lemma push_push {Ω U V : Type*} [Fintype Ω] [Fintype U] [DecidableEq U] [Fintype V] [DecidableEq V]
    (μ : Dist Ω) (f : Ω → U) (g : U → V) : push (push μ f) g = push μ (g ∘ f) := by
  apply dist_ext
  intro z
  change (∑ u, if g u = z then (push μ f).pmf u else 0) =
    ∑ ω, if g (f ω) = z then μ.pmf ω else 0
  calc
    _ = eventMass (push μ f) (fun u => g u = z) := by
      apply Finset.sum_congr rfl
      intro u _
      by_cases h : g u = z <;> simp [h]
    _ = eventMass μ (fun ω => g (f ω) = z) := eventMass_push μ f (fun u => g u = z)
    _ = _ := by
      apply Finset.sum_congr rfl
      intro ω _
      by_cases h : g (f ω) = z <;> simp [h]

section BasicGame

variable {X : Type u} {Y : Type v} {Z : Type w} {A : Type a}
  [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
  [Fintype A] [DecidableEq A] [AddCommGroup A]

/-- Perfect on every supported row. -/
def Perfect (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (f : X → A) (g : Y → A) (h : Z → A) : Prop :=
  ∀ ω, 0 < μ.pmf ω → f ω.1 + g ω.2.1 + h ω.2.2 = onRow t ω

lemma winProb_nonneg (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (f : X → A) (g : Y → A) (h : Z → A) : 0 ≤ winProb μ t f g h := by
  apply Finset.sum_nonneg
  intro ω _
  split <;> simp [μ.nonneg]

lemma winProb_le_one (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (f : X → A) (g : Y → A) (h : Z → A) : winProb μ t f g h ≤ 1 := by
  rw [← μ.sum_one]
  apply Finset.sum_le_sum
  intro ω _
  split <;> simp [μ.nonneg]

lemma winProb_eq_one_iff (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (f : X → A) (g : Y → A) (h : Z → A) : winProb μ t f g h = 1 ↔ Perfect μ t f g h := by
  constructor
  · intro hw ω hp
    by_contra hn
    let err : X × Y × Z → ℝ := fun u =>
      if f u.1 + g u.2.1 + h u.2.2 = onRow t u then 0 else μ.pmf u
    have hnon (u : X × Y × Z) : 0 ≤ err u := by dsimp [err]; split <;> simp [μ.nonneg]
    have hsingle : μ.pmf ω ≤ ∑ u, err u := by
      change ¬ f ω.1 + g ω.2.1 + h ω.2.2 = onRow t ω at hn
      calc
        μ.pmf ω = err ω := by simp [err, hn]
        _ ≤ _ := Finset.single_le_sum (fun u _ => hnon u) (Finset.mem_univ ω)
    have heq : (∑ u, err u) = 1 - winProb μ t f g h := by
      rw [← μ.sum_one, winProb, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro u _
      by_cases hu : f u.1 + g u.2.1 + h u.2.2 = t u.1 u.2.1 u.2.2 <;> simp [err, hu, onRow]
    linarith
  · intro hperf
    rw [← μ.sum_one]
    apply Finset.sum_congr rfl
    intro ω _
    by_cases hp : 0 < μ.pmf ω
    · have hh := hperf ω hp
      simp [onRow] at hh
      simp [hh]
    · have hz : μ.pmf ω = 0 := le_antisymm (le_of_not_gt hp) (μ.nonneg ω)
      simp [hz]

lemma gameVal_nonneg (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) :
    0 ≤ gameVal μ t := by
  obtain ⟨f, g, h, hh⟩ := gameVal_attained μ t
  rw [← hh]
  exact winProb_nonneg μ t f g h

lemma gap_iff (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) :
    gameVal μ t < 1 ↔ ¬ ∃ f g h, Perfect μ t f g h := by
  constructor
  · rintro hgap ⟨f, g, h, hp⟩
    have hle := winProb_le_gameVal μ t f g h
    rw [(winProb_eq_one_iff μ t f g h).2 hp] at hle
    exact (not_le_of_gt hgap) hle
  · intro hno
    obtain ⟨f, g, h, hh⟩ := gameVal_attained μ t
    rw [← hh]
    exact lt_of_le_of_ne (winProb_le_one μ t f g h)
      (fun he => hno ⟨f, g, h, (winProb_eq_one_iff μ t f g h).1 he⟩)

/-- The sequence of repetition values. -/
def repeatedValue (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (n : ℕ) : ℝ :=
  gameVal (Dist.pi3 μ n) (repT t n)

lemma repeatedValue_nonneg (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (n : ℕ) :
    0 ≤ repeatedValue μ t n := gameVal_nonneg _ _

end BasicGame

section Relabel

variable {X : Type u} {Y : Type v} {Z : Type w} {A : Type a}
  [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
  [Fintype A] [DecidableEq A] [AddCommGroup A]

lemma independent_pos_coord {Ω : Type*} [Fintype Ω] (μ : Dist Ω) {n : ℕ}
    (r : Fin n → Ω) (hp : 0 < (independent μ n).pmf r) (j : Fin n) : 0 < μ.pmf (r j) := by
  apply (μ.nonneg _).lt_of_ne'
  intro hz
  change 0 < ∏ i, μ.pmf (r i) at hp
  rw [Finset.prod_eq_zero (Finset.mem_univ j) hz] at hp
  exact (lt_irrefl 0) hp

lemma pull_local_value {X' Y' Z' : Type*}
    [Fintype X'] [Fintype Y'] [Fintype Z'] [DecidableEq X'] [DecidableEq Y'] [DecidableEq Z']
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (s : X' → Y' → Z' → A)
    (p : X → X') (q : Y → Y') (r : Z → Z')
    (ht : ∀ ω, 0 < μ.pmf ω → onRow t ω = s (p ω.1) (q ω.2.1) (r ω.2.2)) (n : ℕ) :
    repeatedValue (push μ (fun ω => (p ω.1, q ω.2.1, r ω.2.2))) s n ≤ repeatedValue μ t n := by
  let m : X × Y × Z → X' × Y' × Z' := fun ω => (p ω.1, q ω.2.1, r ω.2.2)
  change repeatedValue (push μ m) s n ≤ repeatedValue μ t n
  obtain ⟨f, g, h, hm⟩ := gameVal_attained (Dist.pi3 (push μ m) n) (repT s n)
  let f' := fun x : Fin n → X => f (tupleMap p x)
  let g' := fun y : Fin n → Y => g (tupleMap q y)
  let h' := fun z : Fin n → Z => h (tupleMap r z)
  refine le_trans ?_ (winProb_le_gameVal (Dist.pi3 μ n) (repT t n) f' g' h')
  rw [repeatedValue, ← hm, winProb_eq_eventMass_rows, winProb_eq_eventMass_rows]
  have hpush : independent (push μ m) n = push (independent μ n) (tupleMap m) :=
    dist_ext fun u => (push_independent_pmf μ m n u).symm
  rw [hpush, eventMass_push]
  apply eventMass_mono_on_pos
  intro u hu hw j
  change _ = onRow t (u j)
  rw [ht (u j) (independent_pos_coord μ u hu j)]
  exact hw j

/-- The third alphabet restricted to questions of positive marginal mass. -/
def SupportedZ (μ : Dist (X × Y × Z)) := {z : Z // ∃ x y, 0 < μ.pmf (x, y, z)}

noncomputable instance (μ : Dist (X × Y × Z)) : Fintype (SupportedZ μ) := by
  unfold SupportedZ
  exact Fintype.ofFinite _

instance (μ : Dist (X × Y × Z)) : DecidableEq (SupportedZ μ) := by
  unfold SupportedZ
  infer_instance

lemma supportedZ_nonempty (μ : Dist (X × Y × Z)) : Nonempty (SupportedZ μ) := by
  obtain ⟨⟨x, y, z⟩, hz⟩ := exists_pos_pmf μ
  exact ⟨⟨z, x, y, hz⟩⟩

/-- Values away from the support are irrelevant to the pushforward. -/
def trimZMap (μ : Dist (X × Y × Z)) (z : Z) : SupportedZ μ :=
  if hz : ∃ x y, 0 < μ.pmf (x, y, z) then ⟨z, hz⟩ else Classical.choice (supportedZ_nonempty μ)

lemma trimZMap_val (μ : Dist (X × Y × Z)) (z : SupportedZ μ) : trimZMap μ z.1 = z := by
  apply Subtype.ext
  simp [trimZMap, z.2]

lemma trimZMap_coe (μ : Dist (X × Y × Z)) {x : X} {y : Y} {z : Z}
    (hp : 0 < μ.pmf (x, y, z)) : (trimZMap μ z).1 = z := by
  simp [trimZMap, show ∃ x y, 0 < μ.pmf (x, y, z) from ⟨x, y, hp⟩]

/-- Ignore unused third questions. -/
def trimZ (μ : Dist (X × Y × Z)) : Dist (X × Y × SupportedZ μ) :=
  push μ (fun ω => (ω.1, ω.2.1, trimZMap μ ω.2.2))

lemma trimZ_pos_iff (μ : Dist (X × Y × Z)) (x : X) (y : Y) (z : SupportedZ μ) :
    0 < (trimZ μ).pmf (x, y, z) ↔ 0 < μ.pmf (x, y, z.1) := by
  unfold trimZ
  rw [push_pos_iff]
  constructor
  · rintro ⟨⟨x', y', z'⟩, he, hp⟩
    have hz := trimZMap_coe μ hp
    have hrow : (x', y', z') = (x, y, z.1) := by
      simpa [hz] using congrArg (fun u : X × Y × SupportedZ μ => (u.1, u.2.1, u.2.2.1)) he
    rwa [hrow] at hp
  · intro hp
    exact ⟨(x, y, z.1), by simp [trimZMap_val], hp⟩

lemma push_untrim (μ : Dist (X × Y × Z)) :
    push (trimZ μ) (fun ω => (ω.1, ω.2.1, ω.2.2.1)) = μ := by
  unfold trimZ
  rw [push_push]
  refine (push_eq_of_agree μ _ id ?_).trans (push_id μ)
  rintro ⟨x, y, z⟩ hp
  simp [trimZMap_coe μ hp]

lemma trimZ_value_ge (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (n : ℕ) :
    repeatedValue μ t n ≤ repeatedValue (trimZ μ) (fun x y z => t x y z.1) n := by
  have h := pull_local_value (trimZ μ) (fun x y z => t x y z.1) t id id Subtype.val
    (fun _ _ => rfl) n
  change repeatedValue (push (trimZ μ) (fun ω => (ω.1, ω.2.1, ω.2.2.1))) t n ≤ _ at h
  rwa [push_untrim μ] at h

/-- Cyclic permutation of the players. -/
def rotateRow (ω : X × Y × Z) : Y × Z × X := (ω.2.1, ω.2.2, ω.1)

def rotate (μ : Dist (X × Y × Z)) : Dist (Y × Z × X) := push μ rotateRow

def rotateTarget (t : X → Y → Z → A) (y : Y) (z : Z) (x : X) : A := t x y z

lemma rotate_pos_iff (μ : Dist (X × Y × Z)) (x : X) (y : Y) (z : Z) :
    0 < (rotate μ).pmf (y, z, x) ↔ 0 < μ.pmf (x, y, z) := by
  unfold rotate
  rw [push_pos_iff]
  constructor
  · rintro ⟨u, hu, hp⟩
    have he : u = (x, y, z) := congrArg (fun r : Y × Z × X => (r.2.2, r.1, r.2.1)) hu
    rwa [he] at hp
  · intro hp
    exact ⟨(x, y, z), rfl, hp⟩

lemma rotate_value (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (n : ℕ) :
    repeatedValue (rotate μ) (rotateTarget t) n = repeatedValue μ t n := by
  have he (f : (Fin n → X) → Fin n → A) (g : (Fin n → Y) → Fin n → A)
      (h : (Fin n → Z) → Fin n → A) :
      winProb (Dist.pi3 (rotate μ) n) (repT (rotateTarget t) n) g h f =
        winProb (Dist.pi3 μ n) (repT t n) f g h := by
    rw [winProb_eq_eventMass_rows, winProb_eq_eventMass_rows]
    have hpush : independent (rotate μ) n = push (independent μ n) (tupleMap rotateRow) :=
      dist_ext fun a => (push_independent_pmf μ rotateRow n a).symm
    rw [hpush, eventMass_push]
    congr 1
    funext u
    have hadd (x y z : A) : y + z + x = x + y + z := by abel
    simp only [winsRows, tupleMap, rotateRow, rotateTarget, hadd]
  apply le_antisymm
  · obtain ⟨g, h, f, hm⟩ := gameVal_attained (Dist.pi3 (rotate μ) n) (repT (rotateTarget t) n)
    rw [repeatedValue, ← hm, he]
    exact winProb_le_gameVal _ _ _ _ _
  · obtain ⟨f, g, h, hm⟩ := gameVal_attained (Dist.pi3 μ n) (repT t n)
    rw [repeatedValue, ← hm, ← he]
    exact winProb_le_gameVal _ _ _ _ _

lemma rotate_gap (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (hgap : gameVal μ t < 1) :
    gameVal (rotate μ) (rotateTarget t) < 1 := by
  apply (gap_iff _ _).2
  rintro ⟨g, h, f, hp⟩
  apply (gap_iff _ _).1 hgap
  refine ⟨f, g, h, ?_⟩
  rintro ⟨x, y, z⟩ hpos
  have hw := hp (y, z, x) ((rotate_pos_iff μ x y z).2 hpos)
  change f x + g y + h z = t x y z
  change g y + h z + f x = t x y z at hw
  rw [← hw]
  abel

lemma rotate_noZ (μ : Dist (X × Y × Z)) (hno : NoZEmbedding μ) : NoZEmbedding (rotate μ) := by
  intro g h f hem
  have hemp : IsEmbedding μ f g h := by
    intro x y z hz
    have hp := (mem_supp_iff_pos μ _).1 hz
    have hw := hem y z x ((mem_supp_iff_pos _ _).2 ((rotate_pos_iff μ x y z).2 hp))
    rw [← hw]
    abel
  obtain ⟨hf, hg, hh⟩ := hno f g h hemp
  exact ⟨hg, hh, hf⟩

lemma rotate_realizes {E : Type e} [AddCommGroup E]
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (i : A →+ E)
    (α : X → E) (β : Y → E) (γ : Z → E) (hr : Realizes μ t i α β γ) :
    Realizes (rotate μ) (rotateTarget t) i β γ α := by
  rintro ⟨y, z, x⟩ hp
  change i (t x y z) = β y + γ z + α x
  have h := hr (x, y, z) ((rotate_pos_iff μ x y z).1 hp)
  change i (t x y z) = α x + β y + γ z at h
  rw [h]
  abel

end Relabel

section PairCompletion

variable {X : Type u} {Y : Type v} {Z : Type w} {A : Type a} {E : Type e}
  [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
  [Fintype A] [DecidableEq A] [AddCommGroup A] [AddCommGroup E]

/-- Supported projection onto the first two questions. -/
def PairRel (μ : Dist (X × Y × Z)) (x : X) (y : Y) : Prop := ∃ z, 0 < μ.pmf (x, y, z)

def pairPairs (μ : Dist (X × Y × Z)) : Finset (X × Y) :=
  Finset.univ.filter fun p => PairRel μ p.1 p.2

lemma pairPairs_mem (μ : Dist (X × Y × Z)) (x : X) (y : Y) :
    (x, y) ∈ pairPairs μ ↔ PairRel μ x y := by simp [pairPairs]

lemma every_x_incident (μ : Dist (X × Y × Z)) (hno : NoZEmbedding μ) (x : X) :
    ∃ y, PairRel μ x y := by
  by_contra hx
  obtain ⟨⟨x', y', z'⟩, hp⟩ := exists_pos_pmf μ
  have hne : x' ≠ x := by
    intro he
    apply hx
    exact ⟨y', z', by simpa [he] using hp⟩
  let f : X → ℤ := fun a => if a = x then 1 else 0
  have hemb : IsEmbedding μ f (fun _ => 0) (fun _ => 0) := by
    intro a b c hpos
    have hn : a ≠ x := by
      intro he
      apply hx
      exact ⟨b, c, by simpa [he] using (mem_supp_iff_pos μ _).1 hpos⟩
    simp [f, hn]
  obtain ⟨⟨k, hk⟩, _, _⟩ := hno f (fun _ => 0) (fun _ => 0) hemb
  have he := (hk x).trans (hk x').symm
  simp [f, hne] at he

lemma pairFull_of_rectangles (μ : Dist (X × Y × Z)) (hno : NoZEmbedding μ)
    (hrect : ∀ x₀ x₁ y₀ y₁, PairRel μ x₀ y₁ → PairRel μ x₁ y₁ →
      PairRel μ x₁ y₀ → PairRel μ x₀ y₀) : ∀ x y, PairRel μ x y := by
  intro x y
  obtain ⟨y₁, hy₁⟩ := every_x_incident μ hno x
  let f : X → ℤ := fun p => if ∃ q, PairRel μ p q ∧ PairRel μ x q then 1 else 0
  let g : Y → ℤ := fun q => if PairRel μ x q then -1 else 0
  have hemb : IsEmbedding μ f g (fun _ => 0) := by
    intro p q z hpos
    have hR : PairRel μ p q := ⟨z, (mem_supp_iff_pos μ _).1 hpos⟩
    have hiff : (∃ q', PairRel μ p q' ∧ PairRel μ x q') ↔ PairRel μ x q := by
      constructor
      · rintro ⟨q', hpq', hxq'⟩
        exact hrect x p q q' hxq' hpq' hR
      · intro hxq
        exact ⟨q, hR, hxq⟩
    by_cases hq : PairRel μ x q <;> simp [f, g, hiff, hq]
  obtain ⟨_, ⟨k, hk⟩, _⟩ := hno f g (fun _ => 0) hemb
  have hy := (hk y).trans (hk y₁).symm
  by_contra hn
  simp [g, hn, hy₁] at hy

/-- Comparing a game with a larger supported pair projection, keeping the endpoint maps. -/
structure PairExpansion (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (i : A →+ E)
    (α : X → E) (β : Y → E) (γ : Z → E) where
  C : Type w
  [instFinite : Fintype C]
  [instEq : DecidableEq C]
  dist : Dist (X × Y × C)
  target : X → Y → C → A
  label : C → E
  old : Z → C
  old_pos : ∀ x y z, 0 < μ.pmf (x, y, z) → 0 < dist.pmf (x, y, old z)
  old_target : ∀ x y z, 0 < μ.pmf (x, y, z) → target x y (old z) = t x y z
  old_label : ∀ z, label (old z) = γ z
  realizes : Realizes dist target i α β label
  noZ : NoZEmbedding dist
  gap : gameVal dist target < 1
  control : Controls (repeatedValue μ t) (repeatedValue dist target)

attribute [instance] PairExpansion.instFinite PairExpansion.instEq

lemma PairExpansion.pairs_subset {μ : Dist (X × Y × Z)} {t : X → Y → Z → A}
    {i : A →+ E} {α : X → E} {β : Y → E} {γ : Z → E}
    (P : PairExpansion μ t i α β γ) : pairPairs μ ⊆ pairPairs P.dist := by
  rintro ⟨x, y⟩ hp
  obtain ⟨z, hz⟩ := (pairPairs_mem μ x y).1 hp
  exact (pairPairs_mem P.dist x y).2 ⟨P.old z, P.old_pos x y z hz⟩

def PairExpansion.refl {μ : Dist (X × Y × Z)} {t : X → Y → Z → A}
    {i : A →+ E} {α : X → E} {β : Y → E} {γ : Z → E}
    (hr : Realizes μ t i α β γ) (hno : NoZEmbedding μ) (hgap : gameVal μ t < 1) :
    PairExpansion μ t i α β γ where
  C := Z
  instFinite := inferInstance
  instEq := inferInstance
  dist := μ
  target := t
  label := γ
  old := id
  old_pos := fun _ _ _ h => h
  old_target := fun _ _ _ _ => rfl
  old_label := fun _ => rfl
  realizes := hr
  noZ := hno
  gap := hgap
  control := Controls.refl _

def PairExpansion.comp {μ : Dist (X × Y × Z)} {t : X → Y → Z → A}
    {i : A →+ E} {α : X → E} {β : Y → E} {γ : Z → E}
    (P : PairExpansion μ t i α β γ) (Q : PairExpansion P.dist P.target i α β P.label) :
    PairExpansion μ t i α β γ where
  C := Q.C
  instFinite := Q.instFinite
  instEq := Q.instEq
  dist := Q.dist
  target := Q.target
  label := Q.label
  old := Q.old ∘ P.old
  old_pos := fun x y z h => Q.old_pos x y (P.old z) (P.old_pos x y z h)
  old_target := fun x y z h => (Q.old_target x y (P.old z) (P.old_pos x y z h)).trans (P.old_target x y z h)
  old_label := fun z => (Q.old_label (P.old z)).trans (P.old_label z)
  realizes := Q.realizes
  noZ := Q.noZ
  gap := Q.gap
  control := Controls.trans (repeatedValue_nonneg μ t) P.control Q.control

/-- The image of a positive backtrack contains the old edge with its word `(z,z,z)`. -/
lemma path3_diag_pos (μ : Dist (X × Y × Z)) (x : X) (y : Y) (z : Z)
    (hp : 0 < μ.pmf (x, y, z)) : 0 < (path3XY μ).pmf (x, y, z, z, z) := by
  apply (mem_supp_iff_pos _ _).1
  apply (path3XY_mem_supp_iff μ _).2
  exact ⟨(x, y, z), fun _ => (x, y, z), rfl, hp, fun _ => ⟨rfl, hp⟩⟩

lemma path3_rectangle (μ : Dist (X × Y × Z)) (x₀ x₁ : X) (y₀ y₁ : Y)
    (ha : PairRel μ x₀ y₁) (hc : PairRel μ x₁ y₁) (hb : PairRel μ x₁ y₀) :
    PairRel (trimZ (path3XY μ)) x₀ y₀ := by
  obtain ⟨a, ha⟩ := ha
  obtain ⟨c, hc⟩ := hc
  obtain ⟨b, hb⟩ := hb
  let leaf : Fin 2 → X × Y × Z := ![(x₀, y₁, a), (x₁, y₀, b)]
  have hpos : 0 < (path3XY μ).pmf (x₀, y₀, a, c, b) := by
    apply (mem_supp_iff_pos _ _).1
    apply (path3XY_mem_supp_iff μ _).2
    refine ⟨(x₁, y₁, c), leaf, rfl, hc, fun j => ?_⟩
    fin_cases j <;> simp [leaf, path3XYKey, ha, hb]
  exact ⟨⟨(a, c, b), x₀, y₀, hpos⟩, (trimZ_pos_iff _ _ _ _).2 hpos⟩

lemma every_z_incident (μ : Dist (X × Y × Z)) (hno : NoZEmbedding μ) (z : Z) :
    ∃ x y, 0 < μ.pmf (x, y, z) := by
  obtain ⟨x, y, hp⟩ := every_x_incident (rotate (rotate μ)) (rotate_noZ _ (rotate_noZ _ hno)) z
  exact ⟨x, y, (rotate_pos_iff μ x y z).1 ((rotate_pos_iff (rotate μ) y z x).1 hp)⟩

/-- One length-three completion with unused word questions discarded. -/
def pairStep (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (i : A →+ E)
    (hi : Function.Injective i) (α : X → E) (β : Y → E) (γ : Z → E)
    (hr : Realizes μ t i α β γ) (hno : NoZEmbedding μ) (hgap : gameVal μ t < 1) :
    PairExpansion μ t i α β γ := by
  let wordLabel : Z × Z × Z → E := fun z => γ z.1 - γ z.2.1 + γ z.2.2
  let τ := targetFrom i α β wordLabel
  let d := path3XY μ
  let ν := trimZ d
  let old : Z → SupportedZ d := fun z => trimZMap d (z, z, z)
  have hold (x : X) (y : Y) (z : Z) (hp : 0 < μ.pmf (x, y, z)) :
      0 < ν.pmf (x, y, old z) := by
    have hraw := path3_diag_pos μ x y z hp
    apply (trimZ_pos_iff d x y (old z)).2
    change 0 < d.pmf (x, y, (trimZMap d (z, z, z)).1)
    rwa [trimZMap_coe d hraw]
  have holdVal (z : Z) : (old z).1 = (z, z, z) := by
    obtain ⟨x, y, hp⟩ := every_z_incident μ hno z
    exact trimZMap_coe d (path3_diag_pos μ x y z hp)
  have holdTarget (x : X) (y : Y) (z : Z) (hp : 0 < μ.pmf (x, y, z)) :
      τ x y (old z).1 = t x y z := by
    rw [holdVal z]
    simpa [τ, wordLabel, onRow, path3XYOut] using
      (path3XY_target_compat μ t i hi α β γ hr (x, y, z) (fun _ => (x, y, z)) hp
        (fun _ => ⟨rfl, hp⟩))
  refine
    { C := SupportedZ d
      instFinite := inferInstance
      instEq := inferInstance
      dist := ν
      target := fun x y z => τ x y z.1
      label := fun z => wordLabel z.1
      old := old
      old_pos := hold
      old_target := holdTarget
      old_label := fun z => by simp [wordLabel, holdVal z]
      realizes := ?_
      noZ := ?_
      gap := ?_
      control := ?_ }
  · rintro ⟨x, y, z⟩ hp
    have hraw := (trimZ_pos_iff d x y z).1 hp
    obtain ⟨c, l, hout, hc, hl⟩ := (path3XY_mem_supp_iff μ _).1 ((mem_supp_iff_pos d _).2 hraw)
    have he : i (onRow τ (path3XYOut (c, l))) =
        α (path3XYOut (c, l)).1 + β (path3XYOut (c, l)).2.1 + wordLabel (path3XYOut (c, l)).2.2 := by
      have hy : (l 0).2.1 = c.2.1 := by simpa [path3XYKey] using (hl 0).1
      have hx : (l 1).1 = c.1 := by
        simpa [path3XYKey, show (1 : Fin 2) ≠ 0 by decide] using (hl 1).1
      rw [path3XY_target_compat μ t i hi α β γ hr c l hc hl,
        map_add, map_sub, hr (l 0) (hl 0).2, hr c hc, hr (l 1) (hl 1).2]
      dsimp [path3XYOut, wordLabel]
      rw [hy, hx]
      abel
    rw [hout] at he
    exact he
  · intro f g h hEmb
    have hOld : IsEmbedding μ f g (h ∘ old) := by
      intro x y z hz
      exact hEmb x y (old z) ((mem_supp_iff_pos ν _).2 (hold x y z ((mem_supp_iff_pos μ _).1 hz)))
    obtain ⟨⟨a, ha⟩, ⟨b, hb⟩, _⟩ := hno _ _ _ hOld
    refine ⟨⟨a, ha⟩, ⟨b, hb⟩, -a-b, fun z => ?_⟩
    obtain ⟨x, y, hz⟩ := z.2
    have he := hEmb x y z ((mem_supp_iff_pos ν _).2 ((trimZ_pos_iff d x y z).2 hz))
    rw [ha x, hb y] at he
    omega
  · apply (gap_iff _ _).2
    rintro ⟨f, g, h, hperf⟩
    apply (gap_iff _ _).1 hgap
    refine ⟨f, g, h ∘ old, ?_⟩
    rintro ⟨x, y, z⟩ hp
    have he := hperf (x, y, old z) (hold x y z hp)
    change f x + g y + h (old z) = τ x y (old z).1 at he
    simpa only [Function.comp_apply, onRow, holdTarget x y z hp] using he
  · apply Controls.of_gadget 2
    intro n
    exact (path3XY_transfer μ t τ (path3XY_target_compat μ t i hi α β γ hr) n).trans
      (trimZ_value_ge d τ n)

/-- Repeated length-three completion terminates by the finite number of missing pairs. -/
theorem complete_pair (i : A →+ E) (hi : Function.Injective i) (α : X → E) (β : Y → E)
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (γ : Z → E)
    (hr : Realizes μ t i α β γ) (hno : NoZEmbedding μ) (hgap : gameVal μ t < 1) :
    ∃ P : PairExpansion μ t i α β γ, ∀ x y, PairRel P.dist x y := by
  let cap := Fintype.card (X × Y)
  have aux (n : ℕ) : ∀ (D : Type w) [Fintype D] [DecidableEq D]
      (ρ : Dist (X × Y × D)) (s : X → Y → D → A) (δ : D → E),
      Realizes ρ s i α β δ → NoZEmbedding ρ → gameVal ρ s < 1 →
      cap - (pairPairs ρ).card = n →
      ∃ P : PairExpansion ρ s i α β δ, ∀ x y, PairRel P.dist x y := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro D _ _ ρ s δ hreal hn hg hncard
      by_cases hf : ∀ x y, PairRel ρ x y
      · exact ⟨PairExpansion.refl hreal hn hg, hf⟩
      · let P := pairStep ρ s i hi α β δ hreal hn hg
        have hsub := P.pairs_subset
        have hne : pairPairs ρ ≠ pairPairs P.dist := by
          intro he
          apply hf
          apply pairFull_of_rectangles ρ hn
          intro x₀ x₁ y₀ y₁ ha hc hb
          apply (pairPairs_mem ρ x₀ y₀).1
          rw [he]
          apply (pairPairs_mem P.dist x₀ y₀).2
          exact path3_rectangle ρ x₀ x₁ y₀ y₁ ha hc hb
        have hlt : (pairPairs ρ).card < (pairPairs P.dist).card :=
          Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsub, hne⟩)
        have hcap : (pairPairs P.dist).card ≤ cap := Finset.card_le_univ _
        have hrec : cap - (pairPairs P.dist).card < n := by omega
        obtain ⟨Q, hQ⟩ := ih _ hrec P.C P.dist P.target P.label P.realizes P.noZ P.gap rfl
        exact ⟨P.comp Q, hQ⟩
  exact aux _ Z μ t γ hr hno hgap rfl

end PairCompletion

section EvenSplit

variable {X : Type u} {Y : Type v} {Z : Type w} {A : Type a} {E : Type e}
  [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
  [Fintype A] [DecidableEq A] [AddCommGroup A] [AddCommGroup E]

lemma every_y_incident (μ : Dist (X × Y × Z)) (hno : NoZEmbedding μ) (y : Y) :
    ∃ x z, 0 < μ.pmf (x, y, z) := by
  obtain ⟨z, x, hp⟩ := every_x_incident (rotate μ) (rotate_noZ μ hno) y
  exact ⟨x, z, (rotate_pos_iff μ x y z).1 hp⟩

lemma split2_rows_pos (μ : Dist (X × Y × Z)) (x x' : X) (y : Y) (z z' : Z)
    (hp : 0 < μ.pmf (x, y, z)) (hp' : 0 < μ.pmf (x', y, z')) :
    0 < (split2X μ).pmf (x, x', z, z') := by
  apply (mem_supp_iff_pos _ _).1
  apply (split2X_mem_supp_iff μ _).2
  exact ⟨(x, y, z), fun _ => (x', y, z'), rfl, hp, fun _ => ⟨rfl, hp'⟩⟩

/-- Round a perfect split answer to a perfect original answer. The same equations
apply over the integers for the no-embedding claim. -/
lemma split_round {D : Type*} [AddCommGroup D]
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → D)
    (f g : X → D) (H : Z × Z → D) (y₀ : Y) (z₀ : Z)
    (hy₀ : ∀ z, ∃ x, 0 < μ.pmf (x, y₀, z))
    (hz₀ : ∀ x, ∃ y, 0 < μ.pmf (x, y, z₀))
    (hy : ∀ y, ∃ x z, 0 < μ.pmf (x, y, z))
    (h : ∀ x x' y z z', 0 < μ.pmf (x, y, z) → 0 < μ.pmf (x', y, z') →
      f x + g x' + H (z, z') = t x y z - t x' y z') :
    (∀ x, g x = -f x - H (z₀, z₀)) ∧ ∃ g' h', Perfect μ t f g' h' := by
  have hg (x : X) : g x = -f x - H (z₀, z₀) := by
    obtain ⟨y, hp⟩ := hz₀ x
    have hdiag : f x + g x + H (z₀, z₀) = 0 := by simpa using h x x y z₀ z₀ hp hp
    apply eq_sub_iff_add_eq.mpr
    calc
      _ = (f x + g x + H (z₀, z₀)) - f x := by abel
      _ = _ := by rw [hdiag, zero_sub]
  have hdiff (x x' : X) (y : Y) (z z' : Z)
      (hp : 0 < μ.pmf (x, y, z)) (hp' : 0 < μ.pmf (x', y, z')) :
      (t x y z - f x) - (t x' y z' - f x') = H (z, z') - H (z₀, z₀) := by
    calc
      _ = (t x y z - t x' y z') - (f x - f x') := by abel
      _ = (f x + g x' + H (z, z')) - (f x - f x') := by rw [h x x' y z z' hp hp']
      _ = _ := by rw [hg x']; abel
  let x₀ : Z → X := fun z => Classical.choose (hy₀ z)
  have hx₀ (z : Z) : 0 < μ.pmf (x₀ z, y₀, z) := Classical.choose_spec (hy₀ z)
  let h' : Z → D := fun z => t (x₀ z) y₀ z - f (x₀ z)
  let x' : Y → X := fun y => Classical.choose (hy y)
  let z' : Y → Z := fun y => Classical.choose (Classical.choose_spec (hy y))
  have h'pos (y : Y) : 0 < μ.pmf (x' y, y, z' y) :=
    Classical.choose_spec (Classical.choose_spec (hy y))
  let g' : Y → D := fun y => t (x' y) y (z' y) - f (x' y) - h' (z' y)
  refine ⟨hg, g', h', ?_⟩
  rintro ⟨x, y, z⟩ hp
  have hr := hdiff x (x' y) y z (z' y) hp (h'pos y)
  have hr₀ := hdiff (x₀ z) (x₀ (z' y)) y₀ z (z' y) (hx₀ z) (hx₀ (z' y))
  have he : (t x y z - f x) - (t (x' y) y (z' y) - f (x' y)) = h' z - h' (z' y) :=
    hr.trans hr₀.symm
  change f x + g' y + h' z = t x y z
  dsimp [g']
  calc
    _ = f x + (t (x' y) y (z' y) - f (x' y)) + (h' z - h' (z' y)) := by abel
    _ = _ := by rw [← he]; abel

def splitLaw (μ : Dist (X × Y × Z)) : Dist (X × X × SupportedZ (split2X μ)) :=
  trimZ (split2X μ)

def splitLabel (μ : Dist (X × Y × Z)) (γ : Z → E) (z : SupportedZ (split2X μ)) : E :=
  γ z.1.1 - γ z.1.2

def splitTarget (μ : Dist (X × Y × Z)) (i : A →+ E) (α : X → E) (γ : Z → E) :
    X → X → SupportedZ (split2X μ) → A :=
  targetFrom i α (fun x => -α x) (splitLabel μ γ)

lemma split_properties (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (i : A →+ E) (hi : Function.Injective i) (α : X → E) (β : Y → E) (γ : Z → E)
    (hr : Realizes μ t i α β γ) (hno : NoZEmbedding μ) (hgap : gameVal μ t < 1)
    (y₀ : Y) (hy₀ : ∀ z, ∃ x, 0 < μ.pmf (x, y₀, z))
    (hxz : ∀ x z, ∃ y, 0 < μ.pmf (x, y, z)) :
    ∃ idColor : SupportedZ (split2X μ),
      (∀ x, 0 < (splitLaw μ).pmf (x, x, idColor)) ∧ splitLabel μ γ idColor = 0 ∧
      Realizes (splitLaw μ) (splitTarget μ i α γ) i α (fun x => -α x) (splitLabel μ γ) ∧
      NoZEmbedding (splitLaw μ) ∧ gameVal (splitLaw μ) (splitTarget μ i α γ) < 1 ∧
      Controls (repeatedValue μ t) (repeatedValue (splitLaw μ) (splitTarget μ i α γ)) := by
  obtain ⟨⟨x₀, y₁, z₀⟩, hzero⟩ := exists_pos_pmf μ
  let ρ := split2X μ
  let τ := targetFrom i α (fun x => -α x) (fun z : Z × Z => γ z.1 - γ z.2)
  let color (z : Z × Z) := trimZMap ρ z
  have hpos (x x' : X) (y : Y) (z z' : Z)
      (hp : 0 < μ.pmf (x, y, z)) (hp' : 0 < μ.pmf (x', y, z')) :
      0 < (splitLaw μ).pmf (x, x', color (z, z')) := by
    have hraw := split2_rows_pos μ x x' y z z' hp hp'
    apply (trimZ_pos_iff ρ x x' (color (z, z'))).2
    change 0 < ρ.pmf (x, x', (trimZMap ρ (z, z')).1)
    rwa [trimZMap_coe ρ hraw]
  have htarget (x x' : X) (y : Y) (z z' : Z)
      (hp : 0 < μ.pmf (x, y, z)) (hp' : 0 < μ.pmf (x', y, z')) :
      splitTarget μ i α γ x x' (color (z, z')) = t x y z - t x' y z' := by
    change τ x x' (trimZMap ρ (z, z')).1 = _
    rw [trimZMap_coe ρ (split2_rows_pos μ x x' y z z' hp hp')]
    exact split2X_target_compat μ t i hi α β γ hr (x, y, z) (fun _ => (x', y, z')) hp
      (fun _ => ⟨rfl, hp'⟩)
  refine ⟨color (z₀, z₀), ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x
    obtain ⟨y, hp⟩ := hxz x z₀
    exact hpos x x y z₀ z₀ hp hp
  · change γ (trimZMap ρ (z₀, z₀)).1.1 - γ (trimZMap ρ (z₀, z₀)).1.2 = 0
    rw [trimZMap_coe ρ (split2_rows_pos μ x₀ x₀ y₁ z₀ z₀ hzero hzero), sub_self]
  · rintro ⟨x, x', z⟩ hp
    have hraw := (trimZ_pos_iff ρ x x' z).1 hp
    obtain ⟨c, l, hout, hc, hl⟩ := (split2X_mem_supp_iff μ _).1 ((mem_supp_iff_pos ρ _).2 hraw)
    have he : i (onRow τ (split2XOut (c, l))) =
        α (split2XOut (c, l)).1 - α (split2XOut (c, l)).2.1 +
        (γ (split2XOut (c, l)).2.2.1 - γ (split2XOut (c, l)).2.2.2) := by
      have hy : (l 0).2.1 = c.2.1 := (hl 0).1
      rw [split2X_target_compat μ t i hi α β γ hr c l hc hl, map_sub, hr c hc, hr (l 0) (hl 0).2]
      dsimp [split2XOut]
      rw [hy]
      abel
    rw [hout] at he
    change i (τ x x' z.1) = α x + -α x' + (γ z.1.1 - γ z.1.2)
    simpa only [onRow, sub_eq_add_neg] using he
  · intro f g h hemb
    have hrow : ∀ x x' y z z', 0 < μ.pmf (x, y, z) → 0 < μ.pmf (x', y, z') →
        f x + g x' + (h ∘ color) (z, z') = (0 : ℤ) - 0 := by
      intro x x' y z z' hp hp'
      simpa using hemb x x' (color (z, z')) ((mem_supp_iff_pos _ _).2 (hpos x x' y z z' hp hp'))
    obtain ⟨hg, g', h', hold⟩ := split_round μ (fun _ _ _ => (0 : ℤ)) f g (h ∘ color)
      y₀ z₀ hy₀ (fun x => hxz x z₀) (every_y_incident μ hno) hrow
    have holde : IsEmbedding μ f g' h' := fun x y z hp => hold (x, y, z) ((mem_supp_iff_pos _ _).1 hp)
    obtain ⟨⟨a, ha⟩, _, _⟩ := hno f g' h' holde
    let b := -a - (h ∘ color) (z₀, z₀)
    have hb (x : X) : g x = b := by rw [hg x, ha x]
    refine ⟨⟨a, ha⟩, ⟨b, hb⟩, -a-b, fun z => ?_⟩
    obtain ⟨x, x', hz⟩ := z.2
    have he := hemb x x' z ((mem_supp_iff_pos _ _).2 ((trimZ_pos_iff ρ x x' z).2 hz))
    rw [ha x, hb x'] at he
    omega
  · apply (gap_iff _ _).2
    rintro ⟨f, g, h, hperf⟩
    have hrow : ∀ x x' y z z', 0 < μ.pmf (x, y, z) → 0 < μ.pmf (x', y, z') →
        f x + g x' + (h ∘ color) (z, z') = t x y z - t x' y z' := by
      intro x x' y z z' hp hp'
      have he := hperf (x, x', color (z, z')) (hpos x x' y z z' hp hp')
      change f x + g x' + h (color (z, z')) = splitTarget μ i α γ x x' (color (z, z')) at he
      exact he.trans (htarget x x' y z z' hp hp')
    obtain ⟨_, g', h', hold⟩ := split_round μ t f g (h ∘ color) y₀ z₀ hy₀
      (fun x => hxz x z₀) (every_y_incident μ hno) hrow
    exact (gap_iff _ _).1 hgap ⟨f, g', h', hold⟩
  · apply Controls.of_gadget 1
    intro n
    exact (split2X_transfer μ t τ (split2X_target_compat μ t i hi α β γ hr) n).trans
      (trimZ_value_ge ρ τ n)

end EvenSplit

/-- A complete endpoint pair with a common identity color, before grouped saturation. -/
structure DifferenceSeed.{uB,uC,uA,uE} {A : Type uA} {E : Type uE}
    [Fintype A] [DecidableEq A] [AddCommGroup A] [AddCommGroup E] (i : A →+ E) where
  B : Type uB
  W : Type uC
  [instB : Fintype B]
  [instW : Fintype W]
  [decB : DecidableEq B]
  [decW : DecidableEq W]
  dist : Dist (B × B × W)
  target : B → B → W → A
  α : B → E
  γ : W → E
  identity : W
  pairFull : ∀ x y, PairRel dist x y
  diagonal : ∀ x, 0 < dist.pmf (x, x, identity)
  identityLabel : γ identity = 0
  realizes : Realizes dist target i α (fun x => -α x) γ
  noZ : NoZEmbedding dist
  gap : gameVal dist target < 1

attribute [instance] DifferenceSeed.instB DifferenceSeed.instW DifferenceSeed.decB DifferenceSeed.decW

lemma DifferenceSeed.diagonalTarget {A : Type a} {E : Type e}
    [Fintype A] [DecidableEq A] [AddCommGroup A] [AddCommGroup E] {i : A →+ E}
    (seed : DifferenceSeed.{u,w,a,e} i) (hi : Function.Injective i) (x : seed.B) :
    seed.target x x seed.identity = 0 := by
  apply hi
  have he := seed.realizes (x, x, seed.identity) (seed.diagonal x)
  simpa [onRow, seed.identityLabel] using he

/-- Complete `Y,Z`, then `X,Z`, before splitting and completing the endpoint pair. -/
theorem exists_difference_seed {X : Type u} {Y : Type v} {Z : Type w} {A : Type a} {E : Type e}
    [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
    [Fintype A] [DecidableEq A] [AddCommGroup A] [AddCommGroup E]
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (i : A →+ E) (hi : Function.Injective i)
    (α : X → E) (β : Y → E) (γ : Z → E)
    (hr : Realizes μ t i α β γ) (hno : NoZEmbedding μ) (hgap : gameVal μ t < 1) :
    ∃ seed : DifferenceSeed.{u,w,a,e} i,
      Controls (repeatedValue μ t) (repeatedValue seed.dist seed.target) := by
  obtain ⟨P, hP⟩ := complete_pair i hi β γ (rotate μ) (rotateTarget t) α
    (rotate_realizes μ t i α β γ hr) (rotate_noZ μ hno) (rotate_gap μ t hgap)
  obtain ⟨Q, hQ⟩ := complete_pair i hi γ P.label (rotate P.dist) (rotateTarget P.target) β
    (rotate_realizes P.dist P.target i β γ P.label P.realizes)
    (rotate_noZ P.dist P.noZ) (rotate_gap P.dist P.target P.gap)
  let ν := rotate Q.dist
  let s := rotateTarget Q.target
  have hR : Realizes ν s i P.label Q.label γ :=
    rotate_realizes Q.dist Q.target i γ P.label Q.label Q.realizes
  have hN : NoZEmbedding ν := rotate_noZ Q.dist Q.noZ
  have hG : gameVal ν s < 1 := rotate_gap Q.dist Q.target Q.gap
  obtain ⟨⟨x₀, y₀, z₀⟩, hp⟩ := exists_pos_pmf μ
  have hy₀ (z : Z) : ∃ x, 0 < ν.pmf (x, Q.old y₀, z) := by
    obtain ⟨x, hx⟩ := hP y₀ z
    have he := (rotate_pos_iff P.dist y₀ z x).2 hx
    exact ⟨x, (rotate_pos_iff Q.dist z x (Q.old y₀)).2 (Q.old_pos z x y₀ he)⟩
  have hxz (x : P.C) (z : Z) : ∃ y, 0 < ν.pmf (x, y, z) := by
    obtain ⟨y, hy⟩ := hQ z x
    exact ⟨y, (rotate_pos_iff Q.dist z x y).2 hy⟩
  obtain ⟨idColor, hdiag, hlabel, hreal, hn, hg, hs⟩ :=
    split_properties ν s i hi P.label Q.label γ hR hN hG (Q.old y₀) hy₀ hxz
  obtain ⟨J, hJ⟩ := complete_pair i hi P.label (fun x => -P.label x)
    (splitLaw ν) (splitTarget ν i P.label γ) (splitLabel ν γ) hreal hn hg
  refine ⟨{
    B := P.C
    W := J.C
    instB := P.instFinite
    instW := J.instFinite
    decB := P.instEq
    decW := J.instEq
    dist := J.dist
    target := J.target
    α := P.label
    γ := J.label
    identity := J.old idColor
    pairFull := hJ
    diagonal := fun x => J.old_pos x x idColor (hdiag x)
    identityLabel := (J.old_label idColor).trans hlabel
    realizes := J.realizes
    noZ := J.noZ
    gap := J.gap }, ?_⟩
  have h₁ : Controls (repeatedValue μ t) (repeatedValue P.dist P.target) := by
    have he : repeatedValue (rotate μ) (rotateTarget t) = repeatedValue μ t := funext (rotate_value μ t)
    simpa only [he] using P.control
  have h₂ : Controls (repeatedValue P.dist P.target) (repeatedValue ν s) := by
    have he : repeatedValue (rotate P.dist) (rotateTarget P.target) = repeatedValue P.dist P.target :=
      funext (rotate_value P.dist P.target)
    have he' : repeatedValue ν s = repeatedValue Q.dist Q.target := funext (rotate_value Q.dist Q.target)
    have h := Q.control
    rw [he, ← he'] at h
    exact h
  exact Controls.trans (repeatedValue_nonneg μ t)
    (Controls.trans (repeatedValue_nonneg μ t) (Controls.trans (repeatedValue_nonneg μ t) h₁ h₂) hs)
    J.control

end

end XOR3PR.BaseDifference

namespace XOR3PR.Saturation

open scoped BigOperators
open Gadgets

noncomputable section

private theorem mem_supp_iff_pos {D : Type*} [Fintype D] (μ : Dist D) (d : D) :
    d ∈ μ.supp ↔ 0 < μ.pmf d := by
  classical
  simp only [Dist.supp, Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨fun h => lt_of_le_of_ne (μ.nonneg d) (Ne.symm h), ne_of_gt⟩

section Blocks

variable {X Y Z A : Type*}
  [Fintype X] [Fintype Y] [Fintype Z]
  [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
  [Fintype A] [DecidableEq A] [AddCommGroup A]

/-- Fixed losses in a powered comparison disappear by concatenating independent blocks. -/
theorem decay_of_transferBound (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (leaves : ℕ) (r : ℝ) (hr : 0 < r) (hr1 : r < 1)
    (hbound : ∀ n, transferBound leaves (gameVal (Dist.pi3 μ n) (repT t n)) ≤ r ^ n) :
    StrategyDecay μ t := by
  let d : ℕ := leaves + 1
  let C : ℝ := 2 * (6 : ℝ) ^ leaves
  have hd : 0 < d := Nat.succ_pos _
  have hC : 0 < C := mul_pos (by norm_num) (pow_pos (by norm_num) _)
  have hformula (w : ℝ) : transferBound leaves w = w ^ d / C := by
    dsimp [transferBound, d, C]
    rw [div_pow, pow_succ']
    field_simp
  have hcontrol (n : ℕ) :
      gameVal (Dist.pi3 μ n) (repT t n) ^ d ≤ C * r ^ n := by
    rw [mul_comm C]
    refine (div_le_iff₀ hC).1 ?_
    simpa only [hformula] using hbound n
  let R := r ^ (1 / (d : ℝ))
  have hR : 0 < R := Real.rpow_pos_of_pos hr _
  have hR1 : R < 1 := Real.rpow_lt_one hr.le hr1 (div_pos zero_lt_one (Nat.cast_pos.mpr hd))
  refine ⟨R, hR, hR1, fun n f g h => (winProb_le_gameVal _ _ _ _ _).trans ?_⟩
  exact gameVal_repetition_geometric_of_power_control μ t hd hr hcontrol n

end Blocks

section Third

variable {X Y Z : Type*}
  [Fintype X] [Fintype Y] [Fintype Z]
  [DecidableEq X] [DecidableEq Y] [DecidableEq Z]

/-- Interchange of single-player questions using three alternating linked edges. -/
def grouped3ZKey (i : Fin 2) (ω : X × Y × Z) : (X × Y) ⊕ Z :=
  if i = 0 then Sum.inr ω.2.2 else Sum.inl (ω.1, ω.2.1)

def grouped3ZOut (r : (X × Y × Z) × (Fin 2 → X × Y × Z)) : X × Y × Z :=
  ((r.2 0).1, (r.2 0).2.1, (r.2 1).2.2)

def grouped3Z (μ : Dist (X × Y × Z)) : Dist (X × Y × Z) :=
  push (glue μ grouped3ZKey) grouped3ZOut

private lemma grouped3Z_mem_supp_iff (μ : Dist (X × Y × Z)) (ω : X × Y × Z) :
    ω ∈ (grouped3Z μ).supp ↔ ∃ c l, grouped3ZOut (c, l) = ω ∧ 0 < μ.pmf c ∧
      ∀ i, grouped3ZKey i (l i) = grouped3ZKey i c ∧ 0 < μ.pmf (l i) :=
  mem_supp_push_glue_iff _ _ _ _

private lemma grouped3Z_extends (μ : Dist (X × Y × Z)) :
    μ.supp ⊆ (grouped3Z μ).supp := by
  intro ω h
  simp only [grouped3Z_mem_supp_iff]
  refine ⟨ω, fun _ => ω, rfl, (mem_supp_iff_pos μ ω).1 h, fun _ => ⟨rfl, ?_⟩⟩
  exact (mem_supp_iff_pos μ ω).1 h

private lemma grouped3Z_interchange (μ : Dist (X × Y × Z))
    (x₀ : X) (y₀ : Y) (x : X) (y : Y) (z z' : Z)
    (h₀ : (x₀, y₀, z) ∈ μ.supp) (h₁ : (x₀, y₀, z') ∈ μ.supp)
    (h₂ : (x, y, z) ∈ μ.supp) : (x, y, z') ∈ (grouped3Z μ).supp := by
  let l (i : Fin 2) : X × Y × Z := if i = 0 then (x, y, z) else (x₀, y₀, z')
  refine (grouped3Z_mem_supp_iff μ _).2 ⟨(x₀, y₀, z), l, ?_,
    (mem_supp_iff_pos μ _).1 h₀, ?_⟩
  · simp [grouped3ZOut, l, show (1 : Fin 2) ≠ 0 by decide]
  · intro i
    fin_cases i
    · exact ⟨by simp [grouped3ZKey, l], (mem_supp_iff_pos μ _).1 h₂⟩
    · exact ⟨by simp [grouped3ZKey, l, show (1 : Fin 2) ≠ 0 by decide],
        (mem_supp_iff_pos μ _).1 h₁⟩

variable {A E : Type*} [Fintype A] [DecidableEq A] [AddCommGroup A] [AddCommGroup E]

private lemma grouped3Z_lift_sum (μ : Dist (X × Y × Z))
    (t : X → Y → Z → A) (i : A →+ E)
    (left : X → E) (middle : Y → E) (right : Z → E)
    (hr : Realizes μ t i left middle right)
    (c : X × Y × Z) (l : Fin 2 → X × Y × Z)
    (hc : 0 < μ.pmf c)
    (hl : ∀ j, grouped3ZKey j (l j) = grouped3ZKey j c ∧ 0 < μ.pmf (l j)) :
    i (onRow t (l 0) - onRow t c + onRow t (l 1)) =
      left (grouped3ZOut (c,l)).1 + middle (grouped3ZOut (c,l)).2.1 +
        right (grouped3ZOut (c,l)).2.2 := by
  have hz : (l 0).2.2 = c.2.2 := by simpa [grouped3ZKey] using (hl 0).1
  have hxy : ((l 1).1, (l 1).2.1) = (c.1, c.2.1) := by
    simpa [grouped3ZKey, show (1 : Fin 2) ≠ 0 by decide] using (hl 1).1
  rw [map_add, map_sub, hr (l 0) (hl 0).2, hr c hc, hr (l 1) (hl 1).2]
  dsimp [grouped3ZOut]
  have hx : (l 1).1 = c.1 := congrArg (fun p : X × Y => p.1) hxy
  have hy : (l 1).2.1 = c.2.1 := congrArg (fun p : X × Y => p.2) hxy
  rw [hz, hx, hy]
  abel

private lemma grouped3Z_realizes (μ : Dist (X × Y × Z))
    (t : X → Y → Z → A) (i : A →+ E) (hi : Function.Injective i)
    (left : X → E) (middle : Y → E) (right : Z → E)
    (hr : Realizes μ t i left middle right) :
    Realizes (grouped3Z μ) (targetFrom i left middle right) i left middle right := by
  intro ω hω
  obtain ⟨c, l, rfl, hc, hl⟩ := (grouped3Z_mem_supp_iff μ ω).1
    ((mem_supp_iff_pos _ _).2 hω)
  have hsum := grouped3Z_lift_sum μ t i left middle right hr c l hc hl
  unfold onRow
  rw [targetFrom_eq i hi _ _ _ _ _ _ _ hsum]
  exact hsum

private theorem grouped3Z_transfer (μ : Dist (X × Y × Z))
    (t t' : X → Y → Z → A)
    (ht : ∀ c l, 0 < μ.pmf c →
      (∀ j, grouped3ZKey j (l j) = grouped3ZKey j c ∧ 0 < μ.pmf (l j)) →
      onRow t' (grouped3ZOut (c, l)) = onRow t (l 0) - onRow t c + onRow t (l 1))
    (n : ℕ) :
    transferBound 2 (gameVal (Dist.pi3 μ n) (repT t n)) ≤
      gameVal (Dist.pi3 (grouped3Z μ) n) (repT t' n) := by
  obtain ⟨f, g, h, hw⟩ := gameVal_attained (Dist.pi3 μ n) (repT t n)
  refine le_trans ?_ (winProb_le_gameVal (Dist.pi3 (grouped3Z μ) n) (repT t' n) f g h)
  rw [← hw, winProb_eq_eventMass_rows, winProb_eq_eventMass_rows]
  simpa only [grouped3Z, Fintype.card_fin] using
    (glue_push_transfer μ grouped3ZKey grouped3ZOut (by decide) n
      (winsRows t f g h) (winsRows t' f g h) (by
        intro c l hc hl wc wl j
        have hz : (fun k => (l 0 k).2.2) = (fun k => (c k).2.2) := by
          funext k
          simpa [grouped3ZKey] using (hl 0 k).1
        have hxy (k : Fin n) : ((l 1 k).1, (l 1 k).2.1) = ((c k).1, (c k).2.1) := by
          simpa [grouped3ZKey, show (1 : Fin 2) ≠ 0 by decide] using (hl 1 k).1
        have hx : (fun k => (l 1 k).1) = (fun k => (c k).1) :=
          funext fun k => congrArg (fun p : X × Y => p.1) (hxy k)
        have hy : (fun k => (l 1 k).2.1) = (fun k => (c k).2.1) :=
          funext fun k => congrArg (fun p : X × Y => p.2) (hxy k)
        change _ = onRow t' (grouped3ZOut (c j, fun i => l i j))
        rw [ht _ _ (hc j) (fun i => hl i j)]
        simp only [onRow]
        rw [← wl 0 j, ← wc j, ← wl 1 j]
        dsimp [grouped3ZOut]
        rw [hx, hy, hz]
        abel))

private def grouped3YKey (i : Fin 2) (ω : X × Y × Z) : (X × Z) ⊕ Y :=
  if i = 0 then Sum.inr ω.2.1 else Sum.inl (ω.1, ω.2.2)

private def grouped3YOut (r : (X × Y × Z) × (Fin 2 → X × Y × Z)) : X × Y × Z :=
  ((r.2 0).1, (r.2 1).2.1, (r.2 0).2.2)

private def grouped3Y (μ : Dist (X × Y × Z)) : Dist (X × Y × Z) :=
  push (glue μ grouped3YKey) grouped3YOut

private lemma grouped3Y_mem_supp_iff (μ : Dist (X × Y × Z)) (ω : X × Y × Z) :
    ω ∈ (grouped3Y μ).supp ↔ ∃ c l, grouped3YOut (c, l) = ω ∧ 0 < μ.pmf c ∧
      ∀ i, grouped3YKey i (l i) = grouped3YKey i c ∧ 0 < μ.pmf (l i) :=
  mem_supp_push_glue_iff _ _ _ _

private lemma grouped3X_interchange (μ : Dist (X × Y × Z))
    (x x' : X) (y₀ : Y) (z₀ : Z) (y : Y) (z : Z)
    (h₀ : (x, y₀, z₀) ∈ μ.supp) (h₁ : (x', y₀, z₀) ∈ μ.supp)
    (h₂ : (x, y, z) ∈ μ.supp) : (x', y, z) ∈ (grouped3X μ).supp := by
  let l (i : Fin 2) : X × Y × Z := if i = 0 then (x', y₀, z₀) else (x, y, z)
  refine (grouped3X_mem_supp_iff μ _).2 ⟨(x, y₀, z₀), l, ?_,
    (mem_supp_iff_pos μ _).1 h₀, ?_⟩
  · simp [grouped3XOut, l, show (1 : Fin 2) ≠ 0 by decide]
  · intro i
    fin_cases i
    · exact ⟨by simp [grouped3XKey, l], (mem_supp_iff_pos μ _).1 h₁⟩
    · exact ⟨by simp [grouped3XKey, l, show (1 : Fin 2) ≠ 0 by decide],
        (mem_supp_iff_pos μ _).1 h₂⟩

private lemma grouped3Y_interchange (μ : Dist (X × Y × Z))
    (x₀ : X) (z₀ : Z) (x : X) (z : Z) (y y' : Y)
    (h₀ : (x₀, y, z₀) ∈ μ.supp) (h₁ : (x₀, y', z₀) ∈ μ.supp)
    (h₂ : (x, y, z) ∈ μ.supp) : (x, y', z) ∈ (grouped3Y μ).supp := by
  let l (i : Fin 2) : X × Y × Z := if i = 0 then (x, y, z) else (x₀, y', z₀)
  refine (grouped3Y_mem_supp_iff μ _).2 ⟨(x₀, y, z₀), l, ?_,
    (mem_supp_iff_pos μ _).1 h₀, ?_⟩
  · simp [grouped3YOut, l, show (1 : Fin 2) ≠ 0 by decide]
  · intro i
    fin_cases i
    · exact ⟨by simp [grouped3YKey, l], (mem_supp_iff_pos μ _).1 h₂⟩
    · exact ⟨by simp [grouped3YKey, l, show (1 : Fin 2) ≠ 0 by decide],
        (mem_supp_iff_pos μ _).1 h₁⟩

private lemma grouped3X_realizes (μ : Dist (X × Y × Z))
    (t : X → Y → Z → A) (i : A →+ E) (hi : Function.Injective i)
    (left : X → E) (middle : Y → E) (right : Z → E)
    (hr : Realizes μ t i left middle right) :
    Realizes (grouped3X μ) (targetFrom i left middle right) i left middle right := by
  intro ω hω
  obtain ⟨c, l, rfl, hc, hl⟩ := (grouped3X_mem_supp_iff μ ω).1
    ((mem_supp_iff_pos _ _).2 hω)
  have htarget := grouped3X_target_compat μ t i hi left middle right hr c l hc hl
  rw [htarget, map_add, map_sub, hr (l 0) (hl 0).2, hr c hc, hr (l 1) (hl 1).2]
  have hyz : (l 0).2 = c.2 := by simpa [grouped3XKey] using (hl 0).1
  have hx : (l 1).1 = c.1 := by
    simpa [grouped3XKey, show (1 : Fin 2) ≠ 0 by decide] using (hl 1).1
  dsimp [grouped3XOut]
  rw [hyz, hx]
  abel

private lemma grouped3Y_lift_sum (μ : Dist (X × Y × Z))
    (t : X → Y → Z → A) (i : A →+ E)
    (left : X → E) (middle : Y → E) (right : Z → E)
    (hr : Realizes μ t i left middle right)
    (c : X × Y × Z) (l : Fin 2 → X × Y × Z)
    (hc : 0 < μ.pmf c)
    (hl : ∀ j, grouped3YKey j (l j) = grouped3YKey j c ∧ 0 < μ.pmf (l j)) :
    i (onRow t (l 0) - onRow t c + onRow t (l 1)) =
      left (grouped3YOut (c,l)).1 + middle (grouped3YOut (c,l)).2.1 +
        right (grouped3YOut (c,l)).2.2 := by
  have hy : (l 0).2.1 = c.2.1 := by simpa [grouped3YKey] using (hl 0).1
  have hxz : ((l 1).1, (l 1).2.2) = (c.1, c.2.2) := by
    simpa [grouped3YKey, show (1 : Fin 2) ≠ 0 by decide] using (hl 1).1
  rw [map_add, map_sub, hr (l 0) (hl 0).2, hr c hc, hr (l 1) (hl 1).2]
  dsimp [grouped3YOut]
  have hx : (l 1).1 = c.1 := congrArg (fun p : X × Z => p.1) hxz
  have hz : (l 1).2.2 = c.2.2 := congrArg (fun p : X × Z => p.2) hxz
  rw [hy, hx, hz]
  abel

private lemma grouped3Y_realizes (μ : Dist (X × Y × Z))
    (t : X → Y → Z → A) (i : A →+ E) (hi : Function.Injective i)
    (left : X → E) (middle : Y → E) (right : Z → E)
    (hr : Realizes μ t i left middle right) :
    Realizes (grouped3Y μ) (targetFrom i left middle right) i left middle right := by
  intro ω hω
  obtain ⟨c, l, rfl, hc, hl⟩ := (grouped3Y_mem_supp_iff μ ω).1
    ((mem_supp_iff_pos _ _).2 hω)
  have hsum := grouped3Y_lift_sum μ t i left middle right hr c l hc hl
  unfold onRow
  rw [targetFrom_eq i hi _ _ _ _ _ _ _ hsum]
  exact hsum

private theorem grouped3Y_transfer (μ : Dist (X × Y × Z))
    (t t' : X → Y → Z → A)
    (ht : ∀ c l, 0 < μ.pmf c →
      (∀ j, grouped3YKey j (l j) = grouped3YKey j c ∧ 0 < μ.pmf (l j)) →
      onRow t' (grouped3YOut (c, l)) = onRow t (l 0) - onRow t c + onRow t (l 1))
    (n : ℕ) :
    transferBound 2 (gameVal (Dist.pi3 μ n) (repT t n)) ≤
      gameVal (Dist.pi3 (grouped3Y μ) n) (repT t' n) := by
  obtain ⟨f, g, h, hw⟩ := gameVal_attained (Dist.pi3 μ n) (repT t n)
  refine le_trans ?_ (winProb_le_gameVal (Dist.pi3 (grouped3Y μ) n) (repT t' n) f g h)
  rw [← hw, winProb_eq_eventMass_rows, winProb_eq_eventMass_rows]
  simpa only [grouped3Y, Fintype.card_fin] using
    (glue_push_transfer μ grouped3YKey grouped3YOut (by decide) n
      (winsRows t f g h) (winsRows t' f g h) (by
        intro c l hc hl wc wl j
        have hy : (fun k => (l 0 k).2.1) = (fun k => (c k).2.1) := by
          funext k
          simpa [grouped3YKey] using (hl 0 k).1
        have hxz (k : Fin n) : ((l 1 k).1, (l 1 k).2.2) = ((c k).1, (c k).2.2) := by
          simpa [grouped3YKey, show (1 : Fin 2) ≠ 0 by decide] using (hl 1 k).1
        have hx : (fun k => (l 1 k).1) = (fun k => (c k).1) :=
          funext fun k => congrArg (fun p : X × Z => p.1) (hxz k)
        have hz : (fun k => (l 1 k).2.2) = (fun k => (c k).2.2) :=
          funext fun k => congrArg (fun p : X × Z => p.2) (hxz k)
        change _ = onRow t' (grouped3YOut (c j, fun i => l i j))
        rw [ht _ _ (hc j) (fun i => hl i j)]
        simp only [onRow]
        rw [← wl 0 j, ← wc j, ← wl 1 j]
        dsimp [grouped3YOut]
        rw [hx, hy, hz]
        abel))

private lemma grouped3X_extends (μ : Dist (X × Y × Z)) :
    μ.supp ⊆ (grouped3X μ).supp := by
  rintro ⟨x,y,z⟩ h
  exact grouped3X_interchange μ x x y z y z h h h

private lemma grouped3Y_extends (μ : Dist (X × Y × Z)) :
    μ.supp ⊆ (grouped3Y μ).supp := by
  rintro ⟨x,y,z⟩ h
  exact grouped3Y_interchange μ x z x z y y h h h

private def allStep (μ : Dist (X × Y × Z)) : Dist (X × Y × Z) :=
  grouped3Z (grouped3Y (grouped3X μ))

private lemma allStep_realizes (μ : Dist (X × Y × Z))
    (t : X → Y → Z → A) (i : A →+ E) (hi : Function.Injective i)
    (left : X → E) (middle : Y → E) (right : Z → E)
    (hr : Realizes μ t i left middle right) :
    Realizes (allStep μ) (targetFrom i left middle right) i left middle right :=
  grouped3Z_realizes _ _ i hi _ _ _ <|
    grouped3Y_realizes _ _ i hi _ _ _ <|
      grouped3X_realizes _ _ i hi _ _ _ hr

private lemma decay_back_step (μ ν : Dist (X × Y × Z)) (t u : X → Y → Z → A)
    (h : ∀ n, transferBound 2 (gameVal (Dist.pi3 μ n) (repT t n)) ≤
      gameVal (Dist.pi3 ν n) (repT u n)) (hd : StrategyDecay ν u) :
    StrategyDecay μ t := by
  obtain ⟨r, hr, hr1, hb⟩ := hd
  refine decay_of_transferBound μ t 2 r hr hr1 fun n => (h n).trans ?_
  obtain ⟨f, g, k, hk⟩ := gameVal_attained (Dist.pi3 ν n) (repT u n)
  rw [← hk]
  exact hb n f g k

set_option maxHeartbeats 1000000 in
private lemma allStep_decay (μ : Dist (X × Y × Z))
    (i : A →+ E) (hi : Function.Injective i)
    (left : X → E) (middle : Y → E) (right : Z → E)
    (hr : Realizes μ (targetFrom i left middle right) i left middle right)
    (hd : StrategyDecay (allStep μ) (targetFrom i left middle right)) :
    StrategyDecay μ (targetFrom i left middle right) := by
  let u := targetFrom i left middle right
  let ν := grouped3X μ
  let η := grouped3Y ν
  have hn : Realizes ν u i left middle right := grouped3X_realizes _ _ i hi _ _ _ hr
  have he : Realizes η u i left middle right := grouped3Y_realizes _ _ i hi _ _ _ hn
  have hdη : StrategyDecay η u :=
    decay_back_step η _ u u (fun n => grouped3Z_transfer η u u
      (fun c l hc hl => targetFrom_eq i hi _ _ _ _ _ _ _
        (grouped3Z_lift_sum η u i left middle right he c l hc hl)) n) hd
  have hdν : StrategyDecay ν u :=
    decay_back_step ν _ u u (fun n => grouped3Y_transfer ν u u
      (fun c l hc hl => targetFrom_eq i hi _ _ _ _ _ _ _
        (grouped3Y_lift_sum ν u i left middle right hn c l hc hl)) n) hdη
  exact decay_back_step μ _ u u (fun n => grouped3X_transfer μ u u
    (grouped3X_target_compat μ u i hi left middle right hr) n) hdν

private lemma allStep_extends (μ : Dist (X × Y × Z)) :
    μ.supp ⊆ (allStep μ).supp :=
  (grouped3X_extends μ).trans ((grouped3Y_extends _).trans (grouped3Z_extends _))

private lemma allStep_interchangeX (μ : Dist (X × Y × Z))
    (x x' : X) (y₀ : Y) (z₀ : Z) (y : Y) (z : Z)
    (h₀ : (x, y₀, z₀) ∈ μ.supp) (h₁ : (x', y₀, z₀) ∈ μ.supp)
    (h₂ : (x, y, z) ∈ μ.supp) : (x', y, z) ∈ (allStep μ).supp :=
  grouped3Z_extends _ (grouped3Y_extends _ (grouped3X_interchange μ x x' y₀ z₀ y z h₀ h₁ h₂))

private lemma allStep_interchangeY (μ : Dist (X × Y × Z))
    (x₀ : X) (z₀ : Z) (x : X) (z : Z) (y y' : Y)
    (h₀ : (x₀, y, z₀) ∈ μ.supp) (h₁ : (x₀, y', z₀) ∈ μ.supp)
    (h₂ : (x, y, z) ∈ μ.supp) : (x, y', z) ∈ (allStep μ).supp :=
  grouped3Z_extends _ (grouped3Y_interchange (grouped3X μ) x₀ z₀ x z y y'
    (grouped3X_extends _ h₀) (grouped3X_extends _ h₁) (grouped3X_extends _ h₂))

private lemma allStep_interchangeZ (μ : Dist (X × Y × Z))
    (x₀ : X) (y₀ : Y) (x : X) (y : Y) (z z' : Z)
    (h₀ : (x₀, y₀, z) ∈ μ.supp) (h₁ : (x₀, y₀, z') ∈ μ.supp)
    (h₂ : (x, y, z) ∈ μ.supp) : (x, y, z') ∈ (allStep μ).supp :=
  let hsub := (grouped3X_extends μ).trans (grouped3Y_extends _)
  grouped3Z_interchange _ x₀ y₀ x y z z' (hsub h₀) (hsub h₁) (hsub h₂)

private def stagesAll (μ : Dist (X × Y × Z)) : ℕ → Dist (X × Y × Z)
  | 0 => μ
  | k + 1 => allStep (stagesAll μ k)

private lemma stagesAll_fixed (μ : Dist (X × Y × Z)) :
    ∃ k, (stagesAll μ k).supp = (stagesAll μ (k + 1)).supp := by
  classical
  by_contra! hn
  have hstrict (k : ℕ) : (stagesAll μ k).supp.card < (stagesAll μ (k + 1)).supp.card :=
    Finset.card_lt_card (Finset.ssubset_iff_subset_ne.2 ⟨allStep_extends _, hn k⟩)
  have hcard (k : ℕ) : k ≤ (stagesAll μ k).supp.card := by
    induction k with
    | zero => exact Nat.zero_le _
    | succ k ih => exact Nat.succ_le_of_lt (ih.trans_lt (hstrict k))
  have hu : (stagesAll μ (Fintype.card (X × Y × Z) + 1)).supp.card ≤
      Fintype.card (X × Y × Z) := Finset.card_le_univ _
  exact (Nat.not_succ_le_self _) ((hcard _).trans hu)

set_option maxHeartbeats 1000000 in
/-- Enlarge the support until each player's questions sharing a complementary
pair have identical fibers. Keep the original additive realization throughout. -/
theorem exists_closed (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (incl : A →+ E) (hi : Function.Injective incl)
    (left : X → E) (middle : Y → E) (right : Z → E)
    (hr : Realizes μ t incl left middle right) :
    ∃ (law : Dist (X × Y × Z)) (target : X → Y → Z → A),
      μ.supp ⊆ law.supp ∧
      (∀ x y z, (x, y, z) ∈ μ.supp → t x y z = target x y z) ∧
      Realizes law target incl left middle right ∧
      (∀ x x' y₀ z₀ y z, (x, y₀, z₀) ∈ law.supp → (x', y₀, z₀) ∈ law.supp →
        ((x, y, z) ∈ law.supp ↔ (x', y, z) ∈ law.supp)) ∧
      (∀ x₀ z₀ x z y y', (x₀, y, z₀) ∈ law.supp → (x₀, y', z₀) ∈ law.supp →
        ((x, y, z) ∈ law.supp ↔ (x, y', z) ∈ law.supp)) ∧
      (∀ x₀ y₀ x y z z', (x₀, y₀, z) ∈ law.supp → (x₀, y₀, z') ∈ law.supp →
        ((x, y, z) ∈ law.supp ↔ (x, y, z') ∈ law.supp)) ∧
      (StrategyDecay law target → StrategyDecay μ t) := by
  classical
  let u := targetFrom incl left middle right
  have hagree (x : X) (y : Y) (z : Z) (h : (x, y, z) ∈ μ.supp) :
      t x y z = u x y z :=
    (targetFrom_eq incl hi _ _ _ _ _ _ _ (hr _ ((mem_supp_iff_pos μ _).1 h))).symm
  have hr0 : Realizes μ u incl left middle right := by
    rintro ⟨x, y, z⟩ h
    unfold onRow
    rw [← hagree _ _ _ ((mem_supp_iff_pos μ _).2 h)]
    exact hr _ h
  have hrs (k : ℕ) : Realizes (stagesAll μ k) u incl left middle right := by
    induction k with
    | zero => exact hr0
    | succ k ih => exact allStep_realizes _ _ incl hi _ _ _ ih
  have hsub (k : ℕ) : μ.supp ⊆ (stagesAll μ k).supp := by
    induction k with
    | zero => exact Finset.Subset.rfl
    | succ k ih => exact ih.trans (allStep_extends _)
  obtain ⟨k, hk⟩ := stagesAll_fixed μ
  let law := stagesAll μ k
  refine ⟨law, u, hsub k, hagree, hrs k, ?_, ?_, ?_, ?_⟩
  · intro x x' y₀ z₀ y z h₀ h₁
    constructor
    · intro h₂
      rw [show law.supp = (allStep law).supp from hk]
      exact allStep_interchangeX _ _ _ _ _ _ _ h₀ h₁ h₂
    · intro h₂
      rw [show law.supp = (allStep law).supp from hk]
      exact allStep_interchangeX _ _ _ _ _ _ _ h₁ h₀ h₂
  · intro x₀ z₀ x z y y' h₀ h₁
    constructor
    · intro h₂
      rw [show law.supp = (allStep law).supp from hk]
      exact allStep_interchangeY _ _ _ _ _ _ _ h₀ h₁ h₂
    · intro h₂
      rw [show law.supp = (allStep law).supp from hk]
      exact allStep_interchangeY _ _ _ _ _ _ _ h₁ h₀ h₂
  · intro x₀ y₀ x y z z' h₀ h₁
    constructor
    · intro h₂
      rw [show law.supp = (allStep law).supp from hk]
      exact allStep_interchangeZ _ _ _ _ _ _ _ h₀ h₁ h₂
    · intro h₂
      rw [show law.supp = (allStep law).supp from hk]
      exact allStep_interchangeZ _ _ _ _ _ _ _ h₁ h₀ h₂
  · have hback (m : ℕ) : StrategyDecay (stagesAll μ m) u → StrategyDecay μ u := by
      induction m with
      | zero => exact id
      | succ m ih =>
        intro hd
        exact ih (allStep_decay _ incl hi left middle right (hrs m) hd)
    intro hd
    exact (StrategyDecay.congr_support hagree).mpr (hback k hd)

end Third

end

end XOR3PR.Saturation

namespace XOR3PR

/-- Win probability for `E`-valued strategies on the uniform sum-zero distribution on `Q`. -/
noncomputable def uniformLiftWin {Q E : Type*} [Fintype Q] [DecidableEq Q]
    [AddCommGroup Q] [DecidableEq E] [AddCommGroup E] (n : ℕ)
    (F G H : (Fin n → Q) → Fin n → E) : ℝ :=
  winProb (Dist.pi3 (sumZeroDist Q) n) (repT (fun _ _ _ => (0 : E)) n) F G H

lemma freiman_uniform_nsmul_eq
    {Q B : Type*} [AddCommGroup Q] [DecidableEq Q] [AddCommGroup B]
    {S : Finset Q} {F : Q → B} {s m : ℕ}
    (hm : m ≤ s) (hF : IsFreimanHom s F S)
    {x y : Q} (hx : x ∈ S) (hy : y ∈ S) (hxy : m • x = m • y) :
    m • F x = m • F y := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hm
  let xs : Fin (m + d) → Q := fun _ => x
  let ys : Fin (m + d) → Q := Fin.addCases (fun _ => y) (fun _ => x)
  have hyS (i : Fin (m + d)) : ys i ∈ S := by
    refine Fin.addCases (motive := fun i => ys i ∈ S) ?_ ?_ i
    · intro j
      simpa [ys] using hy
    · intro j
      simpa [ys] using hx
  have heq : (∑ i, xs i) = ∑ i, ys i := by
    rw [Fin.sum_univ_add, Fin.sum_univ_add]
    simpa [xs, ys] using congrArg (fun a : Q => a + d • x) hxy
  have heq' := hF xs ys (fun _ => hx) hyS heq
  rw [Fin.sum_univ_add, Fin.sum_univ_add] at heq'
  have hsum : m • F x + d • F x = m • F y + d • F x := by
    simpa [xs, ys] using heq'
  exact add_right_cancel hsum

/-- Translate the Freiman set independently in each coordinate by an `m`-torsion element. -/
lemma freiman_uniform_torsion_card
    {Q B : Type*} [AddCommGroup Q] [DecidableEq Q] [Fintype Q] [AddCommGroup B]
    {n s m : ℕ} {S : Finset (Fin n → Q)} {F : (Fin n → Q) → Fin n → B}
    {L : Q →+ B} {q : Q} (hqm : m • q = 0) (hqL : L q ≠ 0)
    (hm : m ≤ s) (hF : IsFreimanHom s F S)
    (hL : ∀ x, m • F x = fun i => L (x i)) :
    S.card * 2 ^ n ≤ Fintype.card Q ^ n := by
  classical
  let pack : S × (Fin n → Bool) → (Fin n → Q) :=
    fun xb i => xb.1.1 i + if xb.2 i then q else 0
  have hinj : Function.Injective pack := by
    rintro ⟨x, b⟩ ⟨y, b'⟩ hxy
    have hmul : m • x.val = m • y.val := by
      funext i
      have hi := congrArg (fun v : Fin n → Q => m • v i) hxy
      simpa [pack, nsmul_add, Pi.smul_apply, apply_ite, hqm] using hi
    have htmp := freiman_uniform_nsmul_eq hm hF x.property y.property hmul
    rw [hL, hL] at htmp
    have hbit : b = b' := by
      funext i
      have hi := congrArg (fun v : Fin n → Q => L (v i)) hxy
      have hui := congrFun htmp i
      have hsum : L (y.val i) + (if b i then L q else 0) =
          L (y.val i) + (if b' i then L q else 0) := by
        simpa only [pack, map_add, apply_ite, map_zero, hui] using hi
      have hb := add_left_cancel hsum
      cases hb₁ : b i <;> cases hb₂ : b' i <;> simp_all
    subst b'
    exact Prod.ext (Subtype.ext (by funext i; simpa [pack] using congrFun hxy i)) rfl
  simpa [Fintype.card_prod, Fintype.card_fun] using Fintype.card_le_of_injective pack hinj

private lemma uniformLiftWin_nonneg {Q E : Type*} [Fintype Q] [DecidableEq Q]
    [AddCommGroup Q] [DecidableEq E] [AddCommGroup E] (n : ℕ)
    (F G H : (Fin n → Q) → Fin n → E) :
    0 ≤ uniformLiftWin n F G H := by
  unfold uniformLiftWin winProb
  refine Finset.sum_nonneg fun ω _ => mul_nonneg ((Dist.pi3 (sumZeroDist Q) n).nonneg ω) ?_
  split <;> norm_num

private lemma uniformLiftWin_project_le {Q E B : Type*} [Fintype Q] [DecidableEq Q]
    [AddCommGroup Q] [DecidableEq E] [AddCommGroup E] [DecidableEq B] [AddCommGroup B]
    (χ : E →+ B) (n : ℕ) (F G H : (Fin n → Q) → Fin n → E) :
    uniformLiftWin n F G H ≤
      uniformLiftWin n (fun x i => χ (F x i)) (fun y i => χ (G y i)) (fun z i => χ (H z i)) := by
  unfold uniformLiftWin winProb
  refine Finset.sum_le_sum fun ω _ => mul_le_mul_of_nonneg_left ?_
    ((Dist.pi3 (sumZeroDist Q) n).nonneg ω)
  change (if F ω.1 + G ω.2.1 + H ω.2.2 = 0 then (1 : ℝ) else 0) ≤
    if (fun i => χ (F ω.1 i)) + (fun i => χ (G ω.2.1 i)) + (fun i => χ (H ω.2.2 i)) = 0
    then 1 else 0
  split
  · rename_i h
    have heq : (fun i => χ (F ω.1 i)) + (fun i => χ (G ω.2.1 i)) +
        (fun i => χ (H ω.2.2 i)) = 0 := by
      funext i
      simpa only [Pi.add_apply, Pi.zero_apply, map_add, map_zero] using
        congrArg χ (congrFun h i)
    rw [if_pos heq]
  · split <;> norm_num

/-- The bound before eliminating the Freiman constant using independent blocks. -/
lemma uniform_lift_prefactor
    (hAC : FreimanAssumption)
    {Q E : Type} [Fintype Q] [DecidableEq Q] [AddCommGroup Q]
    [DecidableEq E] [AddCommGroup E]
    (π : E →+ Q)
    {p k M m : ℕ} (hp : p.Prime) (hk : 1 ≤ k) (hM : 1 < M)
    (hm : m ≤ p ^ k * M)
    (q : Q) (χ : E →+ ZMod (p ^ k * M)) (L : Q →+ ZMod (p ^ k * M))
    (hqm : m • q = 0) (hqL : L q ≠ 0) (hL : ∀ e, m • χ e = L (π e)) :
    ∃ C a : ℝ, 1 ≤ C ∧ 0 < a ∧
      ∀ (n : ℕ), 1 ≤ n → ∀ (F G H : (Fin n → Q) → Fin n → E),
        (∀ x i, π (F x i) = x i) →
        (uniformLiftWin n F G H) ^ a * (2 : ℝ) ^ n ≤ C := by
  obtain ⟨C, hC, hfind⟩ := hAC Q p k M hp hk hM
  let a := C * ((p : ℝ) ^ k * (M : ℝ))
  have hCpos : 0 < C := by linarith
  have hpR : 0 < (p : ℝ) := by exact_mod_cast hp.pos
  have hMR : 0 < (M : ℝ) := by exact_mod_cast (by omega : 0 < M)
  have ha : 0 < a := by dsimp [a]; positivity
  refine ⟨C, a, hC, ha, ?_⟩
  intro n hn F G H hF
  let P := uniformLiftWin n F G H
  change P ^ a * (2 : ℝ) ^ n ≤ C
  by_cases hP : 0 < P
  · let U : (Fin n → Q) → Fin n → ZMod (p ^ k * M) := fun x i => χ (F x i)
    obtain ⟨S, hS, hUS⟩ :=
      hfind n hn U (fun y i => χ (G y i)) (fun z i => χ (H z i)) P hP
        (uniformLiftWin_project_le χ n F G H)
    have hU (x : Fin n → Q) : m • U x = fun i => L (x i) := by
      funext i
      change m • χ (F x i) = L (x i)
      rw [hL, hF]
    have hcard := freiman_uniform_torsion_card hqm hqL hm hUS hU
    have hcardR : (S.card : ℝ) * (2 : ℝ) ^ n ≤ (Fintype.card Q : ℝ) ^ n := by
      exact_mod_cast hcard
    have hN : 0 < (Fintype.card Q : ℝ) := by
      exact_mod_cast Fintype.card_pos_iff.mpr (show Nonempty Q from ⟨0⟩)
    have hS' : P ^ a * (Fintype.card Q : ℝ) ^ n ≤ (S.card : ℝ) * C :=
      (div_le_iff₀ hCpos).mp hS
    apply le_of_mul_le_mul_right _ (pow_pos hN n)
    calc
      P ^ a * (2 : ℝ) ^ n * (Fintype.card Q : ℝ) ^ n =
          (P ^ a * (Fintype.card Q : ℝ) ^ n) * (2 : ℝ) ^ n := by ring
      _ ≤ (S.card : ℝ) * C * (2 : ℝ) ^ n :=
        mul_le_mul_of_nonneg_right hS' (by positivity)
      _ = C * ((S.card : ℝ) * (2 : ℝ) ^ n) := by ring
      _ ≤ C * (Fintype.card Q : ℝ) ^ n := mul_le_mul_of_nonneg_left hcardR hCpos.le
  · have hzero : P = 0 := le_antisymm (le_of_not_gt hP) (uniformLiftWin_nonneg n F G H)
    rw [hzero, Real.zero_rpow ha.ne', zero_mul]
    linarith

private def uniformBlockStrategy {Q E : Type*} {n : ℕ} (j : ℕ)
    (F : (Fin n → Q) → Fin n → E) :
    (Fin (j * n) → Q) → Fin (j * n) → E :=
  fun x i =>
    let b := (finProdFinEquiv (m := j) (n := n)).symm i
    F (fun k => x (finProdFinEquiv (b.1, k))) b.2

@[simp] private lemma uniformBlockStrategy_apply {Q E : Type*} {n j : ℕ}
    (F : (Fin n → Q) → Fin n → E) (x : Fin (j * n) → Q) (b : Fin j) (i : Fin n) :
    uniformBlockStrategy j F x (finProdFinEquiv (b, i)) =
      F (fun k => x (finProdFinEquiv (b, k))) i := by
  simp [uniformBlockStrategy]

private def uniformBlockQuestions (Q : Type*) (j n : ℕ) :
    ((Fin (j * n) → Q) × (Fin (j * n) → Q) × (Fin (j * n) → Q)) ≃
      (Fin j → (Fin n → Q) × (Fin n → Q) × (Fin n → Q)) where
  toFun ω b :=
    (fun i => ω.1 (finProdFinEquiv (b, i)),
     fun i => ω.2.1 (finProdFinEquiv (b, i)),
     fun i => ω.2.2 (finProdFinEquiv (b, i)))
  invFun w :=
    (fun i => let b := finProdFinEquiv.symm i; (w b.1).1 b.2,
     fun i => let b := finProdFinEquiv.symm i; (w b.1).2.1 b.2,
     fun i => let b := finProdFinEquiv.symm i; (w b.1).2.2 b.2)
  left_inv := by
    rintro ⟨x, y, z⟩
    let e := finProdFinEquiv (m := j) (n := n)
    exact Prod.ext (funext fun i => congrArg x (e.apply_symm_apply i))
      (Prod.ext (funext fun i => congrArg y (e.apply_symm_apply i))
        (funext fun i => congrArg z (e.apply_symm_apply i)))
  right_inv := by intro w; funext b; simp

private lemma uniformLiftWin_blocks {Q E : Type*} [Fintype Q] [DecidableEq Q]
    [AddCommGroup Q] [DecidableEq E] [AddCommGroup E] {n : ℕ} (j : ℕ)
    (F G H : (Fin n → Q) → Fin n → E) :
    uniformLiftWin (j * n) (uniformBlockStrategy j F) (uniformBlockStrategy j G)
        (uniformBlockStrategy j H) = (uniformLiftWin n F G H) ^ j := by
  classical
  let T := (Fin n → Q) × (Fin n → Q) × (Fin n → Q)
  let T' := (Fin (j * n) → Q) × (Fin (j * n) → Q) × (Fin (j * n) → Q)
  let blocks := uniformBlockQuestions Q j n
  let smallWin (w : T) : Prop := F w.1 + G w.2.1 + H w.2.2 = 0
  let bigWin (ω : T') : Prop :=
    uniformBlockStrategy j F ω.1 + uniformBlockStrategy j G ω.2.1 +
      uniformBlockStrategy j H ω.2.2 = 0
  let smallMass := (Dist.pi3 (sumZeroDist Q) n).pmf
  let bigMass := (Dist.pi3 (sumZeroDist Q) (j * n)).pmf
  let weight (w : T) : ℝ := smallMass w * if smallWin w then 1 else 0
  have hwin (ω : T') : bigWin ω ↔ ∀ b, smallWin (blocks ω b) := by
    constructor
    · intro h b
      funext i
      simpa [bigWin, smallWin, blocks, uniformBlockQuestions] using
        congrFun h (finProdFinEquiv (b, i))
    · intro h
      funext i
      obtain ⟨⟨b, k⟩, rfl⟩ := (finProdFinEquiv (m := j) (n := n)).surjective i
      simpa [bigWin, smallWin, blocks, uniformBlockQuestions] using congrFun (h b) k
  have hmass (ω : T') : bigMass ω = ∏ b, smallMass (blocks ω b) := by
    change (∏ i, (sumZeroDist Q).pmf (ω.1 i, ω.2.1 i, ω.2.2 i)) = _
    rw [← (finProdFinEquiv (m := j) (n := n)).prod_comp, Fintype.prod_prod_type]
    rfl
  have hweight (ω : T') :
      bigMass ω * (if bigWin ω then (1 : ℝ) else 0) = ∏ b, weight (blocks ω b) := by
    simp only [weight, Finset.prod_mul_distrib, hmass ω]
    congr 1
    by_cases h : ∀ b, smallWin (blocks ω b)
    · rw [if_pos ((hwin ω).mpr h)]
      simp [h]
    · rw [if_neg (fun hw => h ((hwin ω).mp hw))]
      push Not at h
      obtain ⟨b, hb⟩ := h
      exact (Finset.prod_eq_zero (Finset.mem_univ b) (if_neg hb)).symm
  change (∑ ω : T', bigMass ω * (if bigWin ω then (1 : ℝ) else 0)) =
    (∑ w : T, weight w) ^ j
  calc
    _ = ∑ ω : T', ∏ b, weight (blocks ω b) := Finset.sum_congr rfl fun ω _ => hweight ω
    _ = ∑ w : Fin j → T, ∏ b, weight (w b) :=
      blocks.sum_comp (fun w : Fin j → T => ∏ b, weight (w b))
    _ = ∏ _ : Fin j, ∑ w : T, weight w := by
      rw [Finset.prod_univ_sum, Fintype.piFinset_univ]
    _ = _ := by simp

private lemma uniformLiftWin_remove_prefactor {P C a : ℝ} {n : ℕ}
    (hP : 0 ≤ P) (hC : 1 ≤ C) (ha : 0 < a)
    (h : ∀ j : ℕ, 1 ≤ j → (P ^ j) ^ a * (2 : ℝ) ^ (j * n) ≤ C) :
    P ≤ (2 : ℝ) ^ (-a⁻¹ * (n : ℝ)) := by
  have hone : P ^ a * (2 : ℝ) ^ n ≤ 1 := by
    by_contra! hgt
    obtain ⟨j, hj⟩ := pow_unbounded_of_one_lt C hgt
    have hjpos : 1 ≤ j := by
      cases j with
      | zero => simp at hj; linarith
      | succ j => omega
    have hbound := h j hjpos
    rw [← Real.rpow_pow_comm hP, Nat.mul_comm j n, pow_mul, ← mul_pow] at hbound
    exact (not_lt_of_ge hbound) hj
  apply (Real.rpow_le_rpow_iff hP (by positivity) ha).mp
  have hexp : (-a⁻¹ * (n : ℝ)) * a = -(n : ℝ) := by
    field_simp [ha.ne']
  rw [← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 2), hexp, Real.rpow_neg (by norm_num),
    Real.rpow_natCast, ← one_div]
  exact (le_div_iff₀ (by positivity)).mpr hone

/-- Conditional uniform sum-zero decay from explicit cyclic torsion data.
Only the first strategy needs to satisfy the lifting condition. -/
theorem uniform_lift_exponential
    (hAC : FreimanAssumption)
    {Q E : Type} [Fintype Q] [DecidableEq Q] [AddCommGroup Q]
    [DecidableEq E] [AddCommGroup E]
    (π : E →+ Q)
    {p k M m : ℕ} (hp : p.Prime) (hk : 1 ≤ k) (hM : 1 < M)
    (hm : m ≤ p ^ k * M)
    (q : Q) (χ : E →+ ZMod (p ^ k * M)) (L : Q →+ ZMod (p ^ k * M))
    (hqm : m • q = 0) (hqL : L q ≠ 0) (hL : ∀ e, m • χ e = L (π e)) :
    ∃ c : ℝ, 0 < c ∧
      ∀ (n : ℕ), 1 ≤ n → ∀ (F G H : (Fin n → Q) → Fin n → E),
        (∀ x i, π (F x i) = x i) →
        uniformLiftWin n F G H ≤ (2 : ℝ) ^ (-c * (n : ℝ)) := by
  obtain ⟨C, a, hC, ha, hbound⟩ :=
    uniform_lift_prefactor hAC π hp hk hM hm q χ L hqm hqL hL
  refine ⟨a⁻¹, inv_pos.mpr ha, ?_⟩
  intro n hn F G H hF
  apply uniformLiftWin_remove_prefactor (uniformLiftWin_nonneg n F G H) hC ha
  intro j hj
  have hnj : 1 ≤ j * n := Nat.mul_pos hj hn
  have hFB (x : Fin (j * n) → Q) (i : Fin (j * n)) :
      π (uniformBlockStrategy j F x i) = x i := by
    obtain ⟨⟨b, k⟩, rfl⟩ := (finProdFinEquiv (m := j) (n := n)).surjective i
    rw [uniformBlockStrategy_apply, hF]
  have hnjbound :=
    hbound (j * n) hnj (uniformBlockStrategy j F) (uniformBlockStrategy j G)
      (uniformBlockStrategy j H) hFB
  rw [uniformLiftWin_blocks] at hnjbound
  exact hnjbound

end XOR3PR

namespace XOR3PR

open scoped DirectSum

private lemma uniform_nonsplit_bad_torsion {E Q : Type*}
    [AddCommGroup E] [AddCommGroup Q] [Finite Q]
    (π : E →+ Q) (hns : ¬ ∃ a : Q →+ E, Function.RightInverse a π) :
    ∃ (m : ℕ) (q : Q), 1 < m ∧ m • q = 0 ∧ ¬ ∃ e : E, π e = q ∧ m • e = 0 := by
  classical
  by_contra hw
  have hgood (m : ℕ) (q : Q) (hm : 1 < m) (hq : m • q = 0) :
      ∃ e : E, π e = q ∧ m • e = 0 := by
    by_contra hbad
    exact hw ⟨m, q, hm, hq, hbad⟩
  obtain ⟨ι, _, moduli, hmoduli, ⟨δ⟩⟩ := AddCommGroup.equiv_directSum_zmod_of_finite' Q
  let inc (i : ι) := DirectSum.of (fun i => ZMod (moduli i)) i
  let q (i : ι) := δ.symm (inc i 1)
  have hq (i : ι) : moduli i • q i = 0 := by
    change moduli i • δ.symm (inc i 1) = 0
    rw [← map_nsmul, ← map_nsmul]
    simp [nsmul_eq_mul]
  choose e heπ he0 using fun i => hgood (moduli i) (q i) (hmoduli i) (hq i)
  let u (i : ι) : ZMod (moduli i) →+ E :=
    ZMod.lift (moduli i) ⟨zmultiplesHom E (e i), by simpa using he0 i⟩
  let a := DirectSum.toAddMonoid u
  have ha : π.comp a = δ.symm.toAddMonoidHom := by
    apply DirectSum.addHom_ext
    intro i z
    obtain ⟨k, rfl⟩ := ZMod.intCast_surjective z
    change π (a (inc i (k : ZMod (moduli i)))) = δ.symm (inc i (k : ZMod (moduli i)))
    have hk : (k : ZMod (moduli i)) = k • (1 : ZMod (moduli i)) := by simp
    rw [show a (inc i (k : ZMod (moduli i))) = u i (k : ZMod (moduli i)) from
      DirectSum.toAddMonoid_of u i _]
    calc
      π (u i (k : ZMod (moduli i))) = k • q i := by simp [u, heπ]
      _ = _ := by rw [hk, map_zsmul, map_zsmul]
  refine hns ⟨a.comp δ.toAddMonoidHom, fun x => ?_⟩
  change (π.comp a) (δ x) = x
  rw [ha]
  exact δ.symm_apply_apply x

private lemma uniform_finite_cyclic_separation {G : Type*} [AddCommGroup G] [Finite G]
    {x : G} (hx : x ≠ 0) :
    ∃ (r : ℕ), 1 < r ∧ ∃ χ : G →+ ZMod r, χ x ≠ 0 := by
  classical
  obtain ⟨ι, _, moduli, hmoduli, ⟨δ⟩⟩ := AddCommGroup.equiv_directSum_zmod_of_finite' G
  have h : ∃ i, δ x i ≠ 0 := by
    by_contra! hc
    apply hx
    apply δ.injective
    rw [map_zero]
    exact DFinsupp.ext hc
  obtain ⟨i, hi⟩ := h
  exact ⟨moduli i, hmoduli i, (DFinsupp.evalAddMonoidHom i).comp δ.toAddMonoidHom, hi⟩

private lemma uniform_embed_zmod_mul (r d : ℕ) (hd : 0 < d) :
    ∃ j : ZMod r →+ ZMod (d * r), Function.Injective j := by
  let u : ℤ →+ ZMod (d * r) := zmultiplesHom _ (d : ZMod (d * r))
  have h (k : ℤ) : u k = ((k * (d : ℤ) : ℤ) : ZMod (d * r)) := by
    simp [u, zsmul_eq_mul]
  have hr : u r = 0 := by
    calc
      u r = (((r : ℤ) * (d : ℤ) : ℤ) : ZMod (d * r)) := h r
      _ = ((d * r : ℕ) : ZMod (d * r)) := by push_cast; ring
      _ = 0 := ZMod.natCast_self (d * r)
  refine ⟨ZMod.lift r ⟨u, hr⟩, ?_⟩
  apply (ZMod.lift_injective r (f := ⟨u, hr⟩)).mpr
  intro k hk
  change u k = 0 at hk
  rw [h, ZMod.intCast_zmod_eq_zero_iff_dvd, Nat.cast_mul, mul_comm (d : ℤ)] at hk
  rw [Int.mul_dvd_mul_iff_right (by exact_mod_cast hd.ne' : (d : ℤ) ≠ 0)] at hk
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd k r).mpr hk

/-- A nonsplit finite abelian extension gives the cyclic torsion data for
`uniform_lift_exponential`. The construction takes `p = 2` and `k = 1`. -/
theorem uniform_extension_witness {E Q : Type*} [AddCommGroup E] [Finite E]
    [AddCommGroup Q] [Finite Q]
    (π : E →+ Q) (hπ : Function.Surjective π)
    (hns : ¬ ∃ a : Q →+ E, Function.RightInverse a π) :
    ∃ (p k M m : ℕ) (q : Q) (χ : E →+ ZMod (p ^ k * M)) (L : Q →+ ZMod (p ^ k * M)),
      p.Prime ∧ 1 ≤ k ∧ 1 < M ∧ m ≤ p ^ k * M ∧ m • q = 0 ∧ L q ≠ 0 ∧
      ∀ e, m • χ e = L (π e) := by
  classical
  obtain ⟨m, q, hm, hmq, he0⟩ := uniform_nonsplit_bad_torsion π hns
  obtain ⟨e, he⟩ := hπ q
  let H : AddSubgroup E := π.ker.map (nsmulAddMonoidHom m)
  let proj : E →+ E ⧸ H := QuotientAddGroup.mk' H
  have hnonzero : proj (m • e) ≠ 0 := by
    intro hz
    have hmem : m • e ∈ H := (QuotientAddGroup.eq_zero_iff _).mp hz
    obtain ⟨v, hv, hv'⟩ := AddSubgroup.mem_map.mp hmem
    change m • v = m • e at hv'
    refine he0 ⟨e - v, ?_, ?_⟩
    · simp [he, AddMonoidHom.mem_ker.mp hv]
    · rw [nsmul_sub, hv', sub_self]
  obtain ⟨r, hr, φ, hφ⟩ := uniform_finite_cyclic_separation hnonzero
  let M := m * r
  have hmM : m ≤ M := by simpa [M] using Nat.mul_le_mul_left m (show 1 ≤ r by omega)
  have hM : 1 < M := lt_of_lt_of_le hm hmM
  have hms : m ≤ 2 ^ 1 * M := hmM.trans (by simp only [pow_one]; omega)
  obtain ⟨j, hj⟩ := uniform_embed_zmod_mul r (2 * m) (by positivity)
  let d : ZMod ((2 * m) * r) ≃+ ZMod (2 ^ 1 * M) :=
    (ZMod.ringEquivCongr (by simp [M, Nat.mul_assoc])).toAddEquiv
  let χ : E →+ ZMod (2 ^ 1 * M) := d.toAddMonoidHom.comp (j.comp (φ.comp proj))
  have hnonzero' : χ (m • e) ≠ 0 := by
    intro hz
    apply hφ
    apply hj
    apply d.injective
    simpa [χ] using hz
  let u := χ.comp (nsmulAddMonoidHom m)
  have hu : π.ker ≤ u.ker := by
    intro v hv
    have hv' : m • v ∈ H := AddSubgroup.mem_map.mpr ⟨v, hv, rfl⟩
    have hz : proj (m • v) = 0 := (QuotientAddGroup.eq_zero_iff _).mpr hv'
    change d (j (φ (proj (m • v)))) = 0
    simp [hz]
  let L := π.liftOfSurjective hπ ⟨u, hu⟩
  have hL (a : E) : m • χ a = L (π a) := by
    simp [L, u]
  refine ⟨2, 1, M, m, q, χ, L, Nat.prime_two, le_rfl, hM, hms, hmq, ?_, hL⟩
  rw [← he, ← hL, ← map_nsmul]
  exact hnonzero'

end XOR3PR

namespace XOR3PR
namespace CyclicLift

open scoped BigOperators

section AnswerProjection

variable {X Y Z A B : Type*} [Fintype X] [Fintype Y] [Fintype Z]
  [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
  [Fintype A] [DecidableEq A] [AddCommGroup A]
  [Fintype B] [DecidableEq B] [AddCommGroup B]

/-- Applying an answer homomorphism preserves every winning question. -/
theorem gameVal_map_answers_le (q : A →+ B) (μ : Dist (X × Y × Z))
    (t : X → Y → Z → A) :
    gameVal μ t ≤ gameVal μ (fun x y z => q (t x y z)) := by
  obtain ⟨f, g, h, hmax⟩ := gameVal_attained μ t
  rw [← hmax]
  refine le_trans ?_ (winProb_le_gameVal μ _ (q ∘ f) (q ∘ g) (q ∘ h))
  unfold winProb
  apply Finset.sum_le_sum
  intro ω _
  apply mul_le_mul_of_nonneg_left _ (μ.nonneg ω)
  by_cases hw : f ω.1 + g ω.2.1 + h ω.2.2 = t ω.1 ω.2.1 ω.2.2
  · have hq : q (f ω.1) + q (g ω.2.1) + q (h ω.2.2) = q (t ω.1 ω.2.1 ω.2.2) := by
      simpa only [map_add] using congrArg q hw
    simp [hw, hq]
  · simp only [if_neg hw]
    split <;> norm_num

/-- Applying the same answer homomorphism in every coordinate preserves
the repetition comparison, including at zero repetitions. -/
theorem gameVal_repetition_map_answers_le (q : A →+ B) (μ : Dist (X × Y × Z))
    (t : X → Y → Z → A) (n : ℕ) :
    gameVal (Dist.pi3 μ n) (repT t n) ≤
      gameVal (Dist.pi3 μ n) (repT (fun x y z => q (t x y z)) n) := by
  let Q : (Fin n → A) →+ (Fin n → B) :=
    { toFun := fun a i => q (a i)
      map_zero' := funext fun _ => q.map_zero
      map_add' := fun a b => funext fun i => q.map_add (a i) (b i) }
  exact gameVal_map_answers_le Q (Dist.pi3 μ n) (repT t n)

end AnswerProjection

/-- At least one cyclic factor of an imperfect finite abelian game is
imperfect. Its projection is surjective and dominates the original value
at every repetition. -/
theorem exists_cyclic_projection {X Y Z A : Type*}
    [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
    [Fintype A] [DecidableEq A] [AddCommGroup A]
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (ht : gameVal μ t < 1) :
    ∃ (d : ℕ) (hd : 1 < d),
      letI : NeZero d := ⟨(Nat.zero_lt_of_lt hd).ne'⟩
      ∃ q : A →+ ZMod d, Function.Surjective q ∧
        gameVal μ (fun x y z => q (t x y z)) < 1 ∧
        ∀ n, gameVal (Dist.pi3 μ n) (repT t n) ≤
          gameVal (Dist.pi3 μ n) (repT (fun x y z => q (t x y z)) n) := by
  classical
  obtain ⟨I, hI, d, hd, ⟨e⟩⟩ := AddCommGroup.equiv_directSum_zmod_of_finite' A
  letI : Fintype I := hI
  letI (j : I) : NeZero (d j) := ⟨(Nat.zero_lt_of_lt (hd j)).ne'⟩
  let e' : A ≃+ ((j : I) → ZMod (d j)) := e.trans (DirectSum.addEquivProd _)
  let q (j : I) : A →+ ZMod (d j) :=
    { toFun := fun a => e' a j
      map_zero' := congrFun e'.map_zero j
      map_add' := fun a b => congrFun (e'.map_add a b) j }
  have exists_bad : ∃ j, gameVal μ (fun x y z => q j (t x y z)) < 1 := by
    by_contra! all_good
    have perfect (j : I) :
        ∃ (f : X → ZMod (d j)) (g : Y → ZMod (d j)) (h : Z → ZMod (d j)),
          ∀ x y z, (x, y, z) ∈ μ.supp → f x + g y + h z = q j (t x y z) :=
      (gameVal_eq_one_iff μ _).mp (le_antisymm (gameVal_le_one μ _) (all_good j))
    choose f g h wins using perfect
    have original_perfect : gameVal μ t = 1 := by
      apply (gameVal_eq_one_iff μ t).mpr
      refine ⟨fun x => e'.symm (fun j => f j x), fun y => e'.symm (fun j => g j y),
        fun z => e'.symm (fun j => h j z), ?_⟩
      intro x y z hs
      apply e'.injective
      simp only [map_add, AddEquiv.apply_symm_apply]
      funext j
      exact wins j x y z hs
    exact ht.ne original_perfect
  obtain ⟨j, hj⟩ := exists_bad
  refine ⟨d j, hd j, q j, ?_, hj, gameVal_repetition_map_answers_le (q j) μ t⟩
  intro a
  refine ⟨e'.symm (Pi.single j a), ?_⟩
  change e' (e'.symm (Pi.single j a)) j = a
  simp

section Pexider

variable {E D : Type*} [AddCommGroup E] [AddCommGroup D]

/-- An additive Pexider equation on a whole sum slice forces a common
homomorphism on the three fibers. -/
theorem pexider (F G H : E → D) (u : E) (v : D)
    (eqn : ∀ a b, F a + G b + H (u - a - b) = v) :
    ∃ φ : E →+ D,
      (∀ a, F a = F 0 + φ a) ∧
      (∀ b, G b = G 0 + φ b) ∧
      (∀ c, H c = H 0 + φ c) ∧ F 0 + G 0 + H 0 + φ u = v := by
  have fg (a : E) : F a - F 0 = G a - G 0 := by
    have e₁ := eqn a 0
    have e₂ := eqn 0 a
    simp only [sub_zero] at e₁ e₂
    have e := add_right_cancel (e₁.trans e₂.symm)
    calc
      F a - F 0 = (F a + G 0) - F 0 - G 0 := by abel
      _ = G a - G 0 := by rw [e]; abel
  let φ : E →+ D :=
    { toFun := fun a => F a - F 0
      map_zero' := sub_self _
      map_add' := fun a b => by
        have e₁ := eqn (a + b) 0
        have e₂ := eqn a b
        have hu : u - (a + b) - 0 = u - a - b := by abel
        rw [hu] at e₁
        have e := add_right_cancel (e₁.trans e₂.symm)
        calc
          F (a + b) - F 0 = (F (a + b) + G 0) - F 0 - G 0 := by abel
          _ = (F a - F 0) + (G b - G 0) := by rw [e]; abel
          _ = (F a - F 0) + (F b - F 0) := by rw [fg b] }
  have f_aff (a : E) : F a = F 0 + φ a := by
    change F a = F 0 + (F a - F 0)
    abel
  have g_aff (b : E) : G b = G 0 + φ b := by
    change G b = G 0 + (F b - F 0)
    rw [fg]
    abel
  have h_aff (c : E) : H c = H 0 + φ c := by
    have e₁ := eqn (u - c) 0
    have e₂ := eqn u 0
    have hu : u - (u - c) - 0 = c := by abel
    rw [hu] at e₁
    simp only [sub_self] at e₂
    have e : φ (u - c) + H c = φ u + H 0 := by
      apply add_left_cancel (a := F 0 + G 0)
      calc
        F 0 + G 0 + (φ (u - c) + H c) = F (u - c) + G 0 + H c := by
          rw [f_aff (u - c)]; abel
        _ = F u + G 0 + H 0 := e₁.trans e₂.symm
        _ = F 0 + G 0 + (φ u + H 0) := by rw [f_aff u]; abel
    calc
      H c = (φ (u - c) + H c) - φ (u - c) := by abel
      _ = H 0 + φ c := by rw [e, map_sub]; abel
  refine ⟨φ, f_aff, g_aff, h_aff, ?_⟩
  calc
    F 0 + G 0 + H 0 + φ u = F 0 + G 0 + H u := by rw [h_aff u]; abel
    _ = v := by simpa only [sub_zero] using eqn 0 0

end Pexider

section LabelLaw

variable {X Y Z E : Type*} [Fintype X] [Fintype Y] [Fintype Z]
  [Fintype E] [DecidableEq E] [AddCommGroup E]

private noncomputable def labelMass (q : E) (a : E × E × E) : ℝ :=
  if a.1 + a.2.1 + a.2.2 = q then ((Fintype.card E : ℝ) ^ 2)⁻¹ else 0

private theorem labelMass_nonneg (q : E) (a : E × E × E) :
    0 ≤ labelMass q a := by
  unfold labelMass
  split <;> positivity

private theorem labelMass_sum (q : E) : ∑ a, labelMass q a = 1 := by
  classical
  let e : E × E × E ≃ E × E × E :=
    { toFun := fun a => (a.1, a.2.1, a.2.2 + q)
      invFun := fun a => (a.1, a.2.1, a.2.2 - q)
      left_inv := by intro a; simp
      right_inv := by intro a; simp }
  rw [← Equiv.sum_comp e]
  have h (a : E × E × E) : labelMass q (e a) = (sumZeroDist E).pmf a := by
    simp [labelMass, e, sumZeroDist, ← add_assoc]
  simpa only [h] using (sumZeroDist E).sum_one

private def splitLabels (X Y Z E : Type*) :
    ((X × E) × (Y × E) × (Z × E)) ≃ ((X × Y × Z) × (E × E × E)) where
  toFun := fun ω => ((ω.1.1, ω.2.1.1, ω.2.2.1), (ω.1.2, ω.2.1.2, ω.2.2.2))
  invFun := fun q => ((q.1.1, q.2.1), (q.1.2.1, q.2.2.1), (q.1.2.2, q.2.2.2))
  left_inv := fun _ => rfl
  right_inv := fun _ => rfl

/-- Sample an original question, then attach a uniform triple of labels
with the prescribed sum. -/
noncomputable def liftDist (μ : Dist (X × Y × Z)) (u : X → Y → Z → E) :
    Dist ((X × E) × (Y × E) × (Z × E)) where
  pmf ω := μ.pmf (ω.1.1, ω.2.1.1, ω.2.2.1) *
    labelMass (u ω.1.1 ω.2.1.1 ω.2.2.1) (ω.1.2, ω.2.1.2, ω.2.2.2)
  nonneg ω := mul_nonneg (μ.nonneg _) (labelMass_nonneg _ _)
  sum_one := by
    rw [← Equiv.sum_comp (splitLabels X Y Z E).symm, Fintype.sum_prod_type]
    change (∑ ω : X × Y × Z, ∑ a : E × E × E,
      μ.pmf ω * labelMass (u ω.1 ω.2.1 ω.2.2) a) = 1
    simpa only [← Finset.mul_sum, labelMass_sum, mul_one] using μ.sum_one

theorem liftDist_pmf (μ : Dist (X × Y × Z)) (u : X → Y → Z → E)
    (x : X) (y : Y) (z : Z) (a b c : E) :
    (liftDist μ u).pmf ((x, a), (y, b), (z, c)) =
      if a + b + c = u x y z then μ.pmf (x, y, z) / (Fintype.card E : ℝ)^2 else 0 := by
  simp only [liftDist, labelMass, div_eq_mul_inv]
  split <;> simp

theorem liftDist_mem_supp (μ : Dist (X × Y × Z)) (u : X → Y → Z → E)
    (x : X) (y : Y) (z : Z) (a b c : E) :
    ((x, a), (y, b), (z, c)) ∈ (liftDist μ u).supp ↔
      (x, y, z) ∈ μ.supp ∧ a + b + c = u x y z := by
  rw [Dist.mem_supp_iff_pmf_pos, Dist.mem_supp_iff_pmf_pos, liftDist_pmf]
  haveI : Nonempty E := ⟨0⟩
  have hcard : 0 < (Fintype.card E : ℝ) := by exact_mod_cast Fintype.card_pos
  by_cases h : a + b + c = u x y z
  · simp [h, div_pos_iff_of_pos_right (pow_pos hcard 2)]
  · simp [h]

/-- The verifier's target depends only on the original questions. -/
def liftTarget {A : Type*} (t : X → Y → Z → A) :
    (X × E) → (Y × E) → (Z × E) → A :=
  fun x y z => t x.1 y.1 z.1

private def splitRepetition (X Y Z E : Type*) (n : ℕ) :
    ((Fin n → X × E) × (Fin n → Y × E) × (Fin n → Z × E)) ≃
      (((Fin n → X) × (Fin n → Y) × (Fin n → Z)) × (Fin n → E × E × E)) where
  toFun := fun ω =>
    (((fun j => (ω.1 j).1), (fun j => (ω.2.1 j).1), (fun j => (ω.2.2 j).1)),
      fun j => ((ω.1 j).2, (ω.2.1 j).2, (ω.2.2 j).2))
  invFun := fun q =>
    ((fun j => (q.1.1 j, (q.2 j).1)), (fun j => (q.1.2.1 j, (q.2 j).2.1)),
      (fun j => (q.1.2.2 j, (q.2 j).2.2)))
  left_inv := fun _ => rfl
  right_inv := fun _ => rfl

variable [DecidableEq X]

/-- Forgetting the labels in every slot gives the original product law. -/
theorem sum_repeat_liftDist (μ : Dist (X × Y × Z)) (u : X → Y → Z → E)
    (n : ℕ) (test : ((Fin n → X) × (Fin n → Y) × (Fin n → Z)) → ℝ) :
    ∑ ω, (Dist.pi3 (liftDist μ u) n).pmf ω *
        test ((fun j => (ω.1 j).1), (fun j => (ω.2.1 j).1), (fun j => (ω.2.2 j).1)) =
      ∑ q, (Dist.pi3 μ n).pmf q * test q := by
  classical
  rw [← Equiv.sum_comp (splitRepetition X Y Z E n).symm, Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro q _
  change (∑ a : Fin n → E × E × E, (∏ j, μ.pmf (q.1 j, q.2.1 j, q.2.2 j) *
    labelMass (u (q.1 j) (q.2.1 j) (q.2.2 j)) (a j)) * test q) =
      (∏ j, μ.pmf (q.1 j, q.2.1 j, q.2.2 j)) * test q
  simp only [Finset.prod_mul_distrib, mul_assoc, ← Finset.mul_sum, ← Finset.sum_mul]
  have factor : (∑ a : Fin n → E × E × E,
      ∏ j, labelMass (u (q.1 j) (q.2.1 j) (q.2.2 j)) (a j)) =
      ∏ j : Fin n, ∑ a : E × E × E, labelMass (u (q.1 j) (q.2.1 j) (q.2.2 j)) a := by
    rw [Finset.prod_univ_sum, Fintype.piFinset_univ]
  rw [factor, Finset.prod_congr rfl
    (fun j _ => labelMass_sum (u (q.1 j) (q.2.1 j) (q.2.2 j))),
    Finset.prod_const_one, one_mul]

/-- Ignoring the added labels simulates an original repeated strategy with
exactly the same winning probability. -/
theorem winProb_repeat_liftTarget {A : Type*} [DecidableEq A] [AddCommGroup A]
    (μ : Dist (X × Y × Z)) (u : X → Y → Z → E) (t : X → Y → Z → A) (n : ℕ)
    (f : (Fin n → X) → Fin n → A) (g : (Fin n → Y) → Fin n → A)
    (h : (Fin n → Z) → Fin n → A) :
    winProb (Dist.pi3 (liftDist μ u) n) (repT (liftTarget (E := E) t) n)
      (fun x => f (fun j => (x j).1)) (fun y => g (fun j => (y j).1))
      (fun z => h (fun j => (z j).1)) =
    winProb (Dist.pi3 μ n) (repT t n) f g h := by
  exact sum_repeat_liftDist μ u n
    (fun q => if f q.1 + g q.2.1 + h q.2.2 = repT t n q.1 q.2.1 q.2.2 then 1 else 0)

/-- The original repeated value is at most the lifted repeated value. -/
theorem gameVal_repetition_le_lift [DecidableEq Y] [DecidableEq Z] {A : Type*} [Fintype A] [DecidableEq A] [AddCommGroup A]
    (μ : Dist (X × Y × Z)) (u : X → Y → Z → E) (t : X → Y → Z → A) (n : ℕ) :
    gameVal (Dist.pi3 μ n) (repT t n) ≤
      gameVal (Dist.pi3 (liftDist μ u) n) (repT (liftTarget (E := E) t) n) := by
  obtain ⟨f, g, h, hmax⟩ := gameVal_attained (Dist.pi3 μ n) (repT t n)
  rw [← hmax, ← winProb_repeat_liftTarget μ u t n f g h]
  exact winProb_le_gameVal _ _ _ _ _

end LabelLaw


section Preservation

variable {X Y Z E : Type*} [Fintype X] [Fintype Y] [Fintype Z]
  [Fintype E] [DecidableEq E] [AddCommGroup E]

/-- The added labels themselves realize the target in the larger group. -/
theorem lift_realizes_target {A : Type*} [AddCommGroup A]
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (i : A →+ E)
    (x : X × E) (y : Y × E) (z : Z × E)
    (hs : (x, y, z) ∈ (liftDist μ (fun x y z => i (t x y z))).supp) :
    x.2 + y.2 + z.2 = i (liftTarget t x y z) :=
  ((liftDist_mem_supp μ _ x.1 y.1 z.1 x.2 y.2 z.2).mp hs).2

/-- If answers cannot detect their embedded copies under any homomorphism
from the label group, a perfect lifted strategy restricts to a perfect
original strategy at label zero. -/
theorem lift_gameVal_lt_one [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
    {A : Type*} [Fintype A] [DecidableEq A] [AddCommGroup A]
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → A) (i : A →+ E)
    (kills : ∀ (φ : E →+ A) a, φ (i a) = 0) (ht : gameVal μ t < 1) :
    gameVal (liftDist μ (fun x y z => i (t x y z))) (liftTarget (E := E) t) < 1 := by
  refine lt_of_le_of_ne (gameVal_le_one _ _) ?_
  intro hlift
  obtain ⟨F, G, H, wins⟩ := (gameVal_eq_one_iff _ _).mp hlift
  apply ht.ne
  apply (gameVal_eq_one_iff μ t).mpr
  refine ⟨fun x => F (x, 0), fun y => G (y, 0), fun z => H (z, 0), ?_⟩
  intro x y z hs
  let u := i (t x y z)
  have heq (a b : E) : F (x, a) + G (y, b) + H (z, u - a - b) = t x y z := by
    apply wins
    exact (liftDist_mem_supp μ _ x y z a b (u - a - b)).mpr ⟨hs, by change _ = u; abel⟩
  obtain ⟨φ, _, _, _, h⟩ :=
    pexider (fun a => F (x, a)) (fun b => G (y, b)) (fun c => H (z, c)) u (t x y z) heq
  have hkill : φ u = 0 := kills φ (t x y z)
  simpa only [hkill, add_zero] using h

private theorem exists_support_edge (μ : Dist (X × Y × Z)) :
    ∃ x y z, (x, y, z) ∈ μ.supp := by
  classical
  by_contra! h
  have hzero (q : X × Y × Z) : μ.pmf q = 0 := by
    have hn := h q.1 q.2.1 q.2.2
    simpa only [Dist.supp, Finset.mem_filter, Finset.mem_univ, true_and, not_not] using hn
  have hsum := μ.sum_one
  simp [hzero] at hsum

/-- A distribution with no integer embeddings uses every question of
each player. -/
theorem questions_occur (μ : Dist (X × Y × Z)) (hno : NoZEmbedding μ) :
    (∀ x, ∃ y z, (x, y, z) ∈ μ.supp) ∧
    (∀ y, ∃ x z, (x, y, z) ∈ μ.supp) ∧
    (∀ z, ∃ x y, (x, y, z) ∈ μ.supp) := by
  classical
  obtain ⟨x₀, y₀, z₀, h₀⟩ := exists_support_edge μ
  refine ⟨?_, ?_, ?_⟩
  · intro x
    by_contra! hx
    let f : X → ℤ := fun x' => if x' = x then 1 else 0
    have not_x {x' y z} (hs : (x', y, z) ∈ μ.supp) : x' ≠ x := by
      rintro rfl
      exact hx _ _ hs
    have emb : IsEmbedding μ f (fun _ => 0) (fun _ => 0) := by
      intro x' y z hs
      simp [f, not_x hs]
    obtain ⟨⟨a, ha⟩, _, _⟩ := hno _ _ _ emb
    have hdiff : f x = f x₀ := (ha x).trans (ha x₀).symm
    simp only [f, if_pos rfl, if_neg (not_x h₀), one_ne_zero] at hdiff
  · intro y
    by_contra! hy
    let g : Y → ℤ := fun y' => if y' = y then 1 else 0
    have not_y {x y' z} (hs : (x, y', z) ∈ μ.supp) : y' ≠ y := by
      rintro rfl
      exact hy _ _ hs
    have emb : IsEmbedding μ (fun _ => 0) g (fun _ => 0) := by
      intro x y' z hs
      simp [g, not_y hs]
    obtain ⟨_, ⟨a, ha⟩, _⟩ := hno _ _ _ emb
    have hdiff : g y = g y₀ := (ha y).trans (ha y₀).symm
    simp only [g, if_pos rfl, if_neg (not_y h₀), one_ne_zero] at hdiff
  · intro z
    by_contra! hz
    let h : Z → ℤ := fun z' => if z' = z then 1 else 0
    have not_z {x y z'} (hs : (x, y, z') ∈ μ.supp) : z' ≠ z := by
      rintro rfl
      exact hz _ _ hs
    have emb : IsEmbedding μ (fun _ => 0) (fun _ => 0) h := by
      intro x y z' hs
      simp [h, not_z hs]
    obtain ⟨_, _, a, ha⟩ := hno _ _ _ emb
    have hdiff : h z = h z₀ := (ha z).trans (ha z₀).symm
    simp only [h, if_pos rfl, if_neg (not_z h₀), one_ne_zero] at hdiff

omit [DecidableEq E] in
private theorem hom_to_int_eq_zero (φ : E →+ ℤ) (a : E) : φ a = 0 := by
  haveI : Nonempty E := ⟨0⟩
  have hpos : 0 < Fintype.card E := Fintype.card_pos
  have hcard : (Fintype.card E : ℤ) ≠ 0 := by exact_mod_cast hpos.ne'
  have h := congrArg φ (show Fintype.card E • a = 0 from card_nsmul_eq_zero)
  simp only [map_nsmul, map_zero, nsmul_eq_mul] at h
  exact (mul_eq_zero.mp h).resolve_left hcard

/-- Attaching an arbitrary finite translated sum-zero label triple
preserves the absence of integer embeddings. -/
theorem lift_noZEmbedding (μ : Dist (X × Y × Z)) (u : X → Y → Z → E)
    (hno : NoZEmbedding μ) : NoZEmbedding (liftDist μ u) := by
  intro F G H emb
  have local_const (x y z) (hs : (x, y, z) ∈ μ.supp) :
      (∀ a : E, F (x, a) = F (x, 0)) ∧
      (∀ b : E, G (y, b) = G (y, 0)) ∧
      (∀ c : E, H (z, c) = H (z, 0)) ∧ F (x, 0) + G (y, 0) + H (z, 0) = 0 := by
    have heq (a b : E) : F (x, a) + G (y, b) + H (z, u x y z - a - b) = 0 := by
      apply emb
      exact (liftDist_mem_supp μ u x y z a b (u x y z - a - b)).mpr ⟨hs, by abel⟩
    obtain ⟨φ, hF, hG, hH, h⟩ :=
      pexider (fun a => F (x, a)) (fun b => G (y, b)) (fun c => H (z, c)) (u x y z) 0 heq
    simpa only [hom_to_int_eq_zero φ, add_zero] using And.intro hF (And.intro hG (And.intro hH h))
  have zero_emb : IsEmbedding μ (fun x => F (x, 0)) (fun y => G (y, 0)) (fun z => H (z, 0)) :=
    fun x y z hs => (local_const x y z hs).2.2.2
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩, c, hc⟩ := hno _ _ _ zero_emb
  obtain ⟨occX, occY, occZ⟩ := questions_occur μ hno
  refine ⟨⟨a, ?_⟩, ⟨b, ?_⟩, c, ?_⟩
  · rintro ⟨x, e⟩
    obtain ⟨y, z, hs⟩ := occX x
    exact ((local_const x y z hs).1 e).trans (ha x)
  · rintro ⟨y, e⟩
    obtain ⟨x, z, hs⟩ := occY y
    exact ((local_const x y z hs).2.1 e).trans (hb y)
  · rintro ⟨z, e⟩
    obtain ⟨x, y, hs⟩ := occZ z
    exact ((local_const x y z hs).2.2.1 e).trans (hc z)

end Preservation

section Cyclic

private def scaleInt (d : ℕ) : ℤ →+ ZMod (d * d) where
  toFun a := ((a * (d : ℤ) : ℤ) : ZMod (d * d))
  map_zero' := by simp
  map_add' := by intro a b; simp [add_mul]

private theorem scaleInt_modulus (d : ℕ) : scaleInt d (d : ℤ) = 0 := by
  change ((↑d * (d : ℤ) : ℤ) : ZMod (d * d)) = 0
  rw [← Int.natCast_mul, Int.cast_natCast, ZMod.natCast_self]

/-- The additive map sending the residue of (a) modulo (d) to that
of (da) modulo (d^2). -/
def cyclicInclusion (d : ℕ) : ZMod d →+ ZMod (d * d) :=
  ZMod.lift d ⟨scaleInt d, scaleInt_modulus d⟩

theorem cyclicInclusion_natCast (d a : ℕ) :
    cyclicInclusion d (a : ZMod d) = ((a * d : ℕ) : ZMod (d * d)) := by
  simpa only [cyclicInclusion, Int.cast_natCast, Int.cast_mul, Nat.cast_mul, scaleInt,
    AddMonoidHom.coe_mk,
    ZeroHom.coe_mk] using ZMod.lift_coe d ⟨scaleInt d, scaleInt_modulus d⟩ (a : ℤ)

theorem cyclicInclusion_apply (d : ℕ) [NeZero d] (a : ZMod d) :
    cyclicInclusion d a = ((a.val * d : ℕ) : ZMod (d * d)) := by
  calc
    cyclicInclusion d a = cyclicInclusion d (a.val : ZMod d) :=
      congrArg (cyclicInclusion d) (ZMod.natCast_zmod_val a).symm
    _ = _ := cyclicInclusion_natCast d a.val

theorem cyclicInclusion_injective (d : ℕ) [NeZero d] :
    Function.Injective (cyclicInclusion d) := by
  have kernel (a : ZMod d) (ha : cyclicInclusion d a = 0) : a = 0 := by
    rw [cyclicInclusion_apply] at ha
    have hm : d * d ∣ d * a.val := by
      simpa only [Nat.mul_comm a.val d] using
        (ZMod.natCast_eq_zero_iff (a.val * d) (d * d)).mp ha
    have hdiv : d ∣ a.val := (Nat.mul_dvd_mul_iff_left (Nat.pos_of_ne_zero (NeZero.ne d))).mp hm
    rw [← ZMod.natCast_zmod_val a]
    exact (ZMod.natCast_eq_zero_iff _ _).mpr hdiv
  intro a b hab
  apply sub_eq_zero.mp
  exact kernel (a - b) (by rw [map_sub, hab, sub_self])

/-- Any map back to the original cyclic group kills the image of the inclusion. -/
theorem cyclicInclusion_killed (d : ℕ) [NeZero d] (φ : ZMod (d * d) →+ ZMod d)
    (a : ZMod d) : φ (cyclicInclusion d a) = 0 := by
  have hmul : cyclicInclusion d a = d • (a.val : ZMod (d * d)) := by
    rw [cyclicInclusion_apply, nsmul_eq_mul, Nat.cast_mul]
    exact mul_comm _ _
  rw [hmul, map_nsmul, nsmul_eq_mul, ZMod.natCast_self, zero_mul]

variable {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
  {d : ℕ} [NeZero d]

/-- The finite cyclic lift whose label sum is the image of the target. -/
noncomputable def cyclicDist (μ : Dist (X × Y × Z)) (t : X → Y → Z → ZMod d) :
    Dist ((X × ZMod (d * d)) × (Y × ZMod (d * d)) × (Z × ZMod (d * d))) :=
  liftDist μ (fun x y z => cyclicInclusion d (t x y z))

theorem cyclicDist_pmf (μ : Dist (X × Y × Z)) (t : X → Y → Z → ZMod d)
    (x : X) (y : Y) (z : Z) (a b c : ZMod (d * d)) :
    (cyclicDist μ t).pmf ((x, a), (y, b), (z, c)) =
      if a + b + c = cyclicInclusion d (t x y z)
      then μ.pmf (x, y, z) / (Fintype.card (ZMod (d * d)) : ℝ)^2 else 0 :=
  liftDist_pmf μ _ x y z a b c

theorem cyclicDist_mem_supp (μ : Dist (X × Y × Z)) (t : X → Y → Z → ZMod d)
    (x : X) (y : Y) (z : Z) (a b c : ZMod (d * d)) :
    ((x, a), (y, b), (z, c)) ∈ (cyclicDist μ t).supp ↔
      (x, y, z) ∈ μ.supp ∧ a + b + c = cyclicInclusion d (t x y z) :=
  liftDist_mem_supp μ _ x y z a b c

/-- The cyclic lift packages the strict gap, the absence of integer
embeddings, the injective realization, and the repetition comparison. -/
theorem cyclic_lift_properties [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → ZMod d)
    (ht : gameVal μ t < 1) (hno : NoZEmbedding μ) :
    gameVal (cyclicDist μ t) (liftTarget t) < 1 ∧
    NoZEmbedding (cyclicDist μ t) ∧
    (Function.Injective (cyclicInclusion d) ∧
      ∀ x y z, (x, y, z) ∈ (cyclicDist μ t).supp →
        x.2 + y.2 + z.2 = cyclicInclusion d (liftTarget t x y z)) ∧
    ∀ n, gameVal (Dist.pi3 μ n) (repT t n) ≤
      gameVal (Dist.pi3 (cyclicDist μ t) n) (repT (liftTarget t) n) :=
  ⟨lift_gameVal_lt_one μ t (cyclicInclusion d) (cyclicInclusion_killed d) ht,
    lift_noZEmbedding μ _ hno,
    ⟨cyclicInclusion_injective d, lift_realizes_target μ t (cyclicInclusion d)⟩,
    gameVal_repetition_le_lift μ _ t⟩

end Cyclic

/-- Reduce any imperfect game with no integer embeddings to an imperfect
cyclic game with an injective finite realization and the same no-embedding
property. The lifted repetition dominates the original at every length. -/
theorem exists_finite_cyclic_lift {X Y Z A : Type*}
    [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
    [Fintype A] [DecidableEq A] [AddCommGroup A]
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (ht : gameVal μ t < 1) (hno : NoZEmbedding μ) :
    ∃ (d : ℕ) (hd : 1 < d),
      letI : NeZero d := ⟨(Nat.zero_lt_of_lt hd).ne'⟩
      ∃ q : A →+ ZMod d,
        let t' := fun x y z => q (t x y z)
        let μ' := cyclicDist μ t'
        Function.Surjective q ∧ gameVal μ' (liftTarget t') < 1 ∧ NoZEmbedding μ' ∧
        (Function.Injective (cyclicInclusion d) ∧
          ∀ x y z, (x, y, z) ∈ μ'.supp →
            x.2 + y.2 + z.2 = cyclicInclusion d (liftTarget t' x y z)) ∧
        ∀ n, gameVal (Dist.pi3 μ n) (repT t n) ≤
          gameVal (Dist.pi3 μ' n) (repT (liftTarget t') n) := by
  obtain ⟨d, hd, q, hsurj, hgap, hprojection⟩ := exists_cyclic_projection μ t ht
  letI : NeZero d := ⟨(Nat.zero_lt_of_lt hd).ne'⟩
  obtain ⟨hgap', hno', hrealizes, hlift⟩ :=
    cyclic_lift_properties μ (fun x y z => q (t x y z)) hgap hno
  exact ⟨d, hd, q, hsurj, hgap', hno', hrealizes, fun n => (hprojection n).trans (hlift n)⟩

end CyclicLift
end XOR3PR

namespace XOR3PR

open scoped BigOperators

universe u v w

noncomputable section

structure MedialArrow (Source Target : Type u) where
  run : Source → Target

instance {Source Target : Type u} : FunLike (MedialArrow Source Target) Source Target where
  coe := MedialArrow.run
  coe_injective := by rintro ⟨left⟩ ⟨right⟩ heq; cases heq; rfl

structure MedialSystem where
  Carrier : ℕ → Type u
  combine : ∀ level, Carrier level → Carrier level → Carrier (level + 1)
  base : ∀ level, Carrier level
  base_next : ∀ level, combine level (base level) (base level) = base (level + 1)
  comm : ∀ level left right, combine level left right = combine level right left
  medial : ∀ level first second third fourth,
    combine (level + 1) (combine level first second) (combine level third fourth) =
    combine (level + 1) (combine level first third) (combine level second fourth)

namespace MedialSystem

variable (S : MedialSystem.{u})

def next {level : ℕ} (item : S.Carrier level) : S.Carrier (level + 1) :=
  S.combine level item (S.base level)

def advance (start finish : ℕ) (h : start ≤ finish) : MedialArrow (S.Carrier start) (S.Carrier finish) :=
  ⟨fun item => Nat.leRecOn h (fun value => S.next value) item⟩

instance : DirectedSystem S.Carrier (fun start finish h => S.advance start finish h) where
  map_self := by intro level item; exact Nat.leRecOn_self item
  map_map := by intro finish middle start hsm hmf item; exact (Nat.leRecOn_trans hsm hmf item).symm

@[simp] theorem advance_succ {start finish : ℕ} (h : start ≤ finish) (item : S.Carrier start) :
    S.advance start (finish + 1) (Nat.le_succ_of_le h) item =
      S.next (S.advance start finish h item) := Nat.leRecOn_succ h item

@[simp] theorem advance_refl (level : ℕ) (item : S.Carrier level) :
    S.advance level level (Nat.le_refl level) item = item := Nat.leRecOn_self item

@[simp] theorem advance_one (level : ℕ) (item : S.Carrier level) :
    S.advance level (level + 1) (Nat.le_succ level) item = S.next item :=
  Nat.leRecOn_succ' item

@[simp] theorem advance_base {start finish : ℕ} (h : start ≤ finish) :
    S.advance start finish h (S.base start) = S.base finish := by
  induction finish, h using Nat.le_induction with
  | base => exact DirectedSystem.map_self' S.advance _
  | succ finish h ih => rw [advance_succ S h, ih, next, S.base_next]

theorem next_combine (level : ℕ) (left right : S.Carrier level) :
    S.next (S.combine level left right) = S.combine (level + 1) (S.next left) (S.next right) := by
  unfold next
  rw [← S.base_next level, S.medial]

theorem advance_combine {start finish : ℕ} (h : start ≤ finish)
    (left right : S.Carrier start) :
    S.advance (start + 1) (finish + 1) (Nat.succ_le_succ h) (S.combine start left right) =
      S.combine finish (S.advance start finish h left) (S.advance start finish h right) := by
  induction finish, h using Nat.le_induction with
  | base => simp only [DirectedSystem.map_self']
  | succ finish h ih =>
      simp only [advance_succ S (Nat.succ_le_succ h), advance_succ S h, ih, next_combine]

def Limit := DirectLimit S.Carrier S.advance

def atLevel (level : ℕ) (item : S.Carrier level) : S.Limit := ⟦⟨level, item⟩⟧

theorem exists_atLevel (item : S.Limit) : ∃ level value, item = S.atLevel level value :=
  DirectLimit.exists_eq_mk S.advance item

noncomputable def mapLimit₂ (T : MedialSystem.{v}) (U : MedialSystem.{w})
    (f : ∀ level, S.Carrier level → T.Carrier level → U.Carrier level)
    (hf : ∀ start finish (h : start ≤ finish) x y,
      U.advance start finish h (f start x y) =
        f finish (S.advance start finish h x) (T.advance start finish h y)) :
    S.Limit → T.Limit → U.Limit :=
  DirectLimit.map₂ S.advance T.advance U.advance f hf

theorem mapLimit₂_atLevel (T : MedialSystem.{v}) (U : MedialSystem.{w})
    (f : ∀ level, S.Carrier level → T.Carrier level → U.Carrier level)
    (hf : ∀ start finish (h : start ≤ finish) x y,
      U.advance start finish h (f start x y) =
        f finish (S.advance start finish h x) (T.advance start finish h y))
    (level : ℕ) (x : S.Carrier level) (y : T.Carrier level) :
    S.mapLimit₂ T U f hf (S.atLevel level x) (T.atLevel level y) = U.atLevel level (f level x y) :=
  DirectLimit.map₂_def ..

@[simp] theorem atLevel_advance {start finish : ℕ} (h : start ≤ finish)
    (item : S.Carrier start) : S.atLevel finish (S.advance start finish h item) = S.atLevel start item :=
  DirectLimit.mk_apply ..

theorem atLevel_base (level : ℕ) : S.atLevel level (S.base level) = S.atLevel 0 (S.base 0) := by
  rw [← S.atLevel_advance (Nat.zero_le level), S.advance_base]

noncomputable def addLimit : S.Limit → S.Limit → S.Limit :=
  DirectLimit.lift₂ S.advance S.advance (fun level left right =>
    S.atLevel (level + 1) (S.combine level left right)) (by
      intro start finish h left right
      rw [← S.atLevel_advance (Nat.succ_le_succ h) (S.combine start left right), S.advance_combine h])

@[simp] theorem addLimit_atLevel (level : ℕ) (left right : S.Carrier level) :
    S.addLimit (S.atLevel level left) (S.atLevel level right) =
      S.atLevel (level + 1) (S.combine level left right) := DirectLimit.lift₂_def ..

noncomputable instance : AddZeroClass S.Limit where
  zero := S.atLevel 0 (S.base 0)
  add := S.addLimit
  add_zero item := by
    obtain ⟨level, value, rfl⟩ := DirectLimit.exists_eq_mk S.advance item
    change S.addLimit (S.atLevel level value) (S.atLevel 0 (S.base 0)) = S.atLevel level value
    rw [← S.atLevel_base level, S.addLimit_atLevel, ← next, ← S.advance_one, S.atLevel_advance]
  zero_add item := by
    obtain ⟨level, value, rfl⟩ := DirectLimit.exists_eq_mk S.advance item
    change S.addLimit (S.atLevel 0 (S.base 0)) (S.atLevel level value) = S.atLevel level value
    rw [← S.atLevel_base level, S.addLimit_atLevel, S.comm, ← next, ← S.advance_one, S.atLevel_advance]

@[simp] theorem add_atLevel (level : ℕ) (left right : S.Carrier level) :
    S.atLevel level left + S.atLevel level right = S.atLevel (level + 1) (S.combine level left right) :=
  S.addLimit_atLevel level left right

@[simp] theorem zero_eq : (0 : S.Limit) = S.atLevel 0 (S.base 0) := rfl

theorem family_atLevel {I : Type v} [Fintype I] (items : I → S.Limit) :
    ∃ (level : ℕ) (values : I → S.Carrier level), ∀ index, S.atLevel level (values index) = items index := by
  classical
  choose levels values hvalues using fun index => DirectLimit.exists_eq_mk S.advance (items index)
  let level := Finset.univ.sup levels
  have hlevels (index : I) : levels index ≤ level := Finset.le_sup (Finset.mem_univ index)
  exact ⟨level, fun index => S.advance _ _ (hlevels index) (values index), fun index =>
    (S.atLevel_advance (hlevels index) (values index)).trans (hvalues index).symm⟩

theorem equations_atLevel {I : Type v} [Fintype I] (start : ℕ)
    (left right : I → S.Carrier start)
    (heq : ∀ index, S.atLevel start (left index) = S.atLevel start (right index)) :
    ∃ (finish : ℕ) (h : start ≤ finish), ∀ index,
      S.advance start finish h (left index) = S.advance start finish h (right index) := by
  classical
  have hex (index : I) : ∃ (finish : ℕ) (h : start ≤ finish),
      S.advance start finish h (left index) = S.advance start finish h (right index) := by
    obtain ⟨finish, hleft, hright, hfin⟩ := Quotient.exact (heq index)
    exact ⟨finish, hleft, hfin⟩
  choose finish h hfin using hex
  let last := max start (Finset.univ.sup finish)
  have hlast (index : I) : finish index ≤ last :=
    (Finset.le_sup (Finset.mem_univ index)).trans (le_max_right _ _)
  refine ⟨last, le_max_left _ _, fun index => ?_⟩
  rw [← DirectedSystem.map_map' S.advance (h index) (hlast index), hfin index,
    DirectedSystem.map_map']

theorem add_comm_limit (left right : S.Limit) : left + right = right + left := by
  obtain ⟨level, valLeft, valRight, rfl, rfl⟩ := DirectLimit.exists_eq_mk₂ S.advance left right
  change S.atLevel level valLeft + S.atLevel level valRight =
    S.atLevel level valRight + S.atLevel level valLeft
  rw [S.add_atLevel, S.add_atLevel, S.comm]

theorem medial_limit (first second third fourth : S.Limit) :
    (first + second) + (third + fourth) = (first + third) + (second + fourth) := by
  obtain ⟨level, values, hval⟩ := S.family_atLevel ![first, second, third, fourth]
  have hfirst := hval 0
  have hsecond := hval 1
  have hthird := hval 2
  have hfourth := hval 3
  change S.atLevel level (values 0) = first at hfirst
  change S.atLevel level (values 1) = second at hsecond
  change S.atLevel level (values 2) = third at hthird
  change S.atLevel level (values 3) = fourth at hfourth
  rw [← hfirst, ← hsecond, ← hthird, ← hfourth]
  simp only [S.add_atLevel, S.medial]

noncomputable instance : AddCommMonoid S.Limit where
  __ := (inferInstance : AddZeroClass S.Limit)
  add_comm := S.add_comm_limit
  add_assoc first second third := by
    simpa only [zero_add, add_zero] using S.medial_limit first second 0 third
  nsmul := nsmulRec

def liftAdd {G : Type*} [AddCommMonoid G] (value : ∀ level, S.Carrier level → G)
    (hbase : ∀ level, value level (S.base level) = 0)
    (hadd : ∀ level left right,
      value (level + 1) (S.combine level left right) = value level left + value level right) :
    S.Limit →+ G := by
  have hcompat (start finish : ℕ) (h : start ≤ finish) (item : S.Carrier start) :
      value finish (S.advance start finish h item) = value start item := by
    induction finish, h using Nat.le_induction with
    | base => rw [DirectedSystem.map_self']
    | succ finish h ih => rw [S.advance_succ h, next, hadd, hbase, add_zero, ih]
  let F := DirectLimit.lift S.advance value (fun start finish h item => (hcompat start finish h item).symm)
  exact
    { toFun := F
      map_zero' := hbase 0
      map_add' := fun left right => by
        obtain ⟨level, valLeft, valRight, rfl, rfl⟩ := DirectLimit.exists_eq_mk₂ S.advance left right
        change F (S.atLevel level valLeft + S.atLevel level valRight) =
          F (S.atLevel level valLeft) + F (S.atLevel level valRight)
        rw [S.add_atLevel]
        exact hadd level valLeft valRight }

@[simp] theorem liftAdd_atLevel {G : Type*} [AddCommMonoid G] (value : ∀ level, S.Carrier level → G)
    (hbase : ∀ level, value level (S.base level) = 0)
    (hadd : ∀ level left right,
      value (level + 1) (S.combine level left right) = value level left + value level right)
    (level : ℕ) (item : S.Carrier level) :
    S.liftAdd value hbase hadd (S.atLevel level item) = value level item := rfl

end MedialSystem

structure DifferenceTower where
  Point : ℕ → Type u
  Color : ℕ → Type v
  start : Point 0
  unit : ∀ level, Color level
  table : ∀ level, Point level → Point level → Color level
  table_surj : ∀ level, Function.Surjective (fun endpoints : Point level × Point level =>
    table level endpoints.1 endpoints.2)
  diag : ∀ level point, table level point point = unit level
  pair : ∀ level, Point level → Point level → Point (level + 1)
  join : ∀ level, Color level → Color level → Color (level + 1)
  product : ∀ level first second third fourth,
    table (level + 1) (pair level first second) (pair level third fourth) =
      join level (table level first third) (table level second fourth)
  pair_comm : ∀ level first second, pair level first second = pair level second first
  rewrite_pair : ∀ level first second third fourth,
    table level fourth first = table level second third →
      pair level first second = pair level third fourth

namespace DifferenceTower

variable (D : DifferenceTower.{u,v})

theorem pair_medial (level : ℕ) (first second third fourth : D.Point level) :
    D.pair (level + 1) (D.pair level first second) (D.pair level third fourth) =
      D.pair (level + 1) (D.pair level first third) (D.pair level second fourth) := by
  apply D.rewrite_pair
  rw [D.pair_comm level first second, D.pair_comm level first third,
    D.product, D.product, D.diag, D.diag]

def base : ∀ level, D.Point level
  | 0 => D.start
  | level + 1 => D.pair level (base level) (base level)

abbrev points : MedialSystem.{u} where
  Carrier := D.Point
  combine := D.pair
  base := D.base
  base_next _ := rfl
  comm := D.pair_comm
  medial := D.pair_medial

theorem unit_next (level : ℕ) : D.join level (D.unit level) (D.unit level) = D.unit (level + 1) := by
  have hd := D.diag level (D.base level)
  rw [← hd, ← D.product, D.diag]

theorem join_comm (level : ℕ) (left right : D.Color level) :
    D.join level left right = D.join level right left := by
  obtain ⟨⟨leftStart, leftEnd⟩, rfl⟩ := D.table_surj level left
  obtain ⟨⟨rightStart, rightEnd⟩, rfl⟩ := D.table_surj level right
  simp only [← D.product]
  rw [D.pair_comm level leftStart rightStart, D.pair_comm level leftEnd rightEnd]

theorem join_medial (level : ℕ) (first second third fourth : D.Color level) :
    D.join (level + 1) (D.join level first second) (D.join level third fourth) =
      D.join (level + 1) (D.join level first third) (D.join level second fourth) := by
  obtain ⟨⟨firstStart, firstEnd⟩, rfl⟩ := D.table_surj level first
  obtain ⟨⟨secondStart, secondEnd⟩, rfl⟩ := D.table_surj level second
  obtain ⟨⟨thirdStart, thirdEnd⟩, rfl⟩ := D.table_surj level third
  obtain ⟨⟨fourthStart, fourthEnd⟩, rfl⟩ := D.table_surj level fourth
  simp only [← D.product, D.pair_medial]

abbrev colors : MedialSystem.{v} where
  Carrier := D.Color
  combine := D.join
  base := D.unit
  base_next := D.unit_next
  comm := D.join_comm
  medial := D.join_medial

theorem table_next (level : ℕ) (left right : D.Point level) :
    D.colors.next (D.table level left right) =
      D.table (level + 1) (D.points.next left) (D.points.next right) := by
  change D.join level (D.table level left right) (D.unit level) =
    D.table (level + 1) (D.pair level left (D.base level)) (D.pair level right (D.base level))
  rw [D.product, D.diag]

theorem table_advance {start finish : ℕ} (h : start ≤ finish) (left right : D.Point start) :
    D.colors.advance start finish h (D.table start left right) =
      D.table finish (D.points.advance start finish h left) (D.points.advance start finish h right) := by
  induction finish, h using Nat.le_induction with
  | base => rw [D.colors.advance_refl start (D.table start left right),
      D.points.advance_refl start left, D.points.advance_refl start right]
  | succ finish h ih => rw [D.colors.advance_succ h, ih, D.table_next, D.points.advance_succ h,
      D.points.advance_succ h]

noncomputable def limitTable : D.points.Limit → D.points.Limit → D.colors.Limit :=
  D.points.mapLimit₂ D.points D.colors D.table
    (fun _ _ h left right => D.table_advance h left right)

@[simp] theorem limitTable_atLevel (level : ℕ) (left right : D.Point level) :
    D.limitTable (D.points.atLevel level left) (D.points.atLevel level right) =
      D.colors.atLevel level (D.table level left right) := MedialSystem.mapLimit₂_atLevel ..

theorem limitTable_diag (item : D.points.Limit) : D.limitTable item item = 0 := by
  obtain ⟨level, value, rfl⟩ := D.points.exists_atLevel item
  change D.limitTable (D.points.atLevel level value) (D.points.atLevel level value) = 0
  rw [D.limitTable_atLevel, D.diag, MedialSystem.zero_eq, D.colors.atLevel_base]

theorem limitTable_add (first second third fourth : D.points.Limit) :
    D.limitTable (first + second) (third + fourth) = D.limitTable first third + D.limitTable second fourth := by
  obtain ⟨level, values, hval⟩ := D.points.family_atLevel ![first, second, third, fourth]
  have hfirst := hval 0
  have hsecond := hval 1
  have hthird := hval 2
  have hfourth := hval 3
  change D.points.atLevel level (values 0) = first at hfirst
  change D.points.atLevel level (values 1) = second at hsecond
  change D.points.atLevel level (values 2) = third at hthird
  change D.points.atLevel level (values 3) = fourth at hfourth
  rw [← hfirst, ← hsecond, ← hthird, ← hfourth]
  simp only [MedialSystem.add_atLevel, D.limitTable_atLevel, D.product]

theorem limitTable_surj : Function.Surjective (fun pair : D.points.Limit × D.points.Limit =>
    D.limitTable pair.1 pair.2) := by
  intro item
  obtain ⟨level, value, rfl⟩ := D.colors.exists_atLevel item
  obtain ⟨⟨left, right⟩, heq⟩ := D.table_surj level value
  change D.table level left right = value at heq
  refine ⟨(D.points.atLevel level left, D.points.atLevel level right), ?_⟩
  change D.limitTable (D.points.atLevel level left) (D.points.atLevel level right) =
    D.colors.atLevel level value
  rw [D.limitTable_atLevel, heq]

noncomputable instance : Neg D.colors.Limit where
  neg item := let pair := Classical.choose (D.limitTable_surj item)
    D.limitTable pair.2 pair.1

noncomputable instance : AddCommGroup D.colors.Limit where
  __ := (inferInstance : AddCommMonoid D.colors.Limit)
  __ := (inferInstance : Neg D.colors.Limit)
  neg_add_cancel item := by
    let pair := Classical.choose (D.limitTable_surj item)
    have hp : D.limitTable pair.1 pair.2 = item := Classical.choose_spec (D.limitTable_surj item)
    change D.limitTable pair.2 pair.1 + item = 0
    rw [← hp, ← D.limitTable_add, add_comm pair.2 pair.1, D.limitTable_diag]
  zsmul := zsmulRec

noncomputable def label : D.points.Limit →+ D.colors.Limit where
  toFun item := D.limitTable item 0
  map_zero' := D.limitTable_diag 0
  map_add' first second := by simpa only [zero_add] using D.limitTable_add first second 0 0

theorem limitTable_eq_sub (left right : D.points.Limit) :
    D.limitTable left right = D.label left - D.label right := by
  apply eq_sub_of_add_eq
  change D.limitTable left right + D.limitTable right 0 = D.limitTable left 0
  rw [← D.limitTable_add, add_zero, add_comm left right]
  calc
    D.limitTable (right + left) right = D.limitTable (right + left) (right + 0) := by simp only [add_zero]
    _ = D.limitTable right right + D.limitTable left 0 := D.limitTable_add ..
    _ = D.limitTable left 0 := by rw [D.limitTable_diag, zero_add]

def initialLabel (point : D.Point 0) : D.colors.Limit :=
  D.limitTable (D.points.atLevel 0 point) (D.points.atLevel 0 D.start)

abbrev quotientGroup := (AddSubgroup.closure (Set.range D.initialLabel) : AddSubgroup D.colors.Limit)

def generator (point : D.Point 0) : D.quotientGroup :=
  ⟨D.initialLabel point, AddSubgroup.subset_closure ⟨point, rfl⟩⟩

@[simp] theorem generator_start : D.generator D.start = 0 := by
  apply Subtype.ext
  change D.limitTable (D.points.atLevel 0 D.start) (D.points.atLevel 0 D.start) = 0
  exact D.limitTable_diag _

theorem color_difference (left right : D.Point 0) :
    D.colors.atLevel 0 (D.table 0 left right) = ((D.generator left - D.generator right : D.quotientGroup) : D.colors.Limit) := by
  rw [← D.limitTable_atLevel, D.limitTable_eq_sub]
  rfl

theorem finite_of_int_homs_zero {G : Type*} [AddCommGroup G] [AddGroup.FG G]
    (h : ∀ φ : G →+ ℤ, φ = 0) : Finite G := by
  classical
  obtain ⟨rank, Index, instIndex, primes, hprimes, powers, ⟨iso⟩⟩ :=
    AddCommGroup.equiv_free_prod_directSum_zmod (G := G)
  letI := instIndex
  cases rank with
  | zero =>
      haveI (index : Index) : NeZero (primes index ^ powers index) :=
        ⟨pow_ne_zero _ (hprimes index).ne_zero⟩
      haveI : Unique (Fin 0 →₀ ℤ) := { uniq := by subsingleton }
      exact Finite.of_injective (DFinsupp.equivFunOnFintype ∘ Prod.snd ∘ iso)
        (DFinsupp.equivFunOnFintype.injective.comp (fun left right heq =>
          iso.injective (Prod.ext (Subsingleton.elim _ _) heq)))
  | succ rank =>
      let φ : G →+ ℤ := (((Finsupp.lapply (R := ℤ) (M := ℤ) (0 : Fin (rank + 1))).toAddMonoidHom).comp
        (AddMonoidHom.fst _ _)).comp iso.toAddMonoidHom
      have hzero := DFunLike.congr_fun (h φ) (iso.symm (Finsupp.single 0 1, 0))
      have hone : (1 : ℤ) = 0 := by simpa [φ] using hzero
      exact (one_ne_zero hone).elim

theorem quotientGroup_finite [Finite (D.Point 0)]
    (hno : ∀ (first : D.Point 0 → ℤ) (third : D.Color 0 → ℤ),
      (∀ left right, first left - first right + third (D.table 0 left right) = 0) →
        ∀ point, first point = first D.start) : Finite D.quotientGroup := by
  classical
  haveI : Finite (Set.range D.initialLabel) := Set.finite_range _
  apply finite_of_int_homs_zero
  intro φ
  let first (point : D.Point 0) := φ (D.generator point)
  let ends (color : D.Color 0) := Classical.choose (D.table_surj 0 color)
  let third (color : D.Color 0) := -(φ (D.generator (ends color).1 - D.generator (ends color).2))
  have heq (left right : D.Point 0) : first left - first right + third (D.table 0 left right) = 0 := by
    let endpoints := Classical.choose (D.table_surj 0 (D.table 0 left right))
    have hp : D.table 0 endpoints.1 endpoints.2 = D.table 0 left right :=
      Classical.choose_spec (D.table_surj 0 (D.table 0 left right))
    have hc : D.generator endpoints.1 - D.generator endpoints.2 = D.generator left - D.generator right := by
      apply Subtype.ext
      rw [← D.color_difference, ← D.color_difference, hp]
    change φ (D.generator left) - φ (D.generator right) + -φ (D.generator endpoints.1 - D.generator endpoints.2) = 0
    rw [hc, map_sub, add_neg_cancel]
  have hgen (point : D.Point 0) : φ (D.generator point) = 0 := by
    simpa only [first, D.generator_start, map_zero] using hno first third heq point
  apply AddMonoidHom.ext
  rintro ⟨point, hpoint⟩
  change φ ⟨point, hpoint⟩ = 0
  induction hpoint using AddSubgroup.closure_induction with
  | mem value hv =>
      obtain ⟨point, rfl⟩ := hv
      exact hgen point
  | zero => exact map_zero φ
  | add value other hv ho ihv iho =>
      change φ ((⟨value, hv⟩ : D.quotientGroup) + ⟨other, ho⟩) = 0
      rw [map_add, ihv, iho, add_zero]
  | neg value hv ihv =>
      change φ (-(⟨value, hv⟩ : D.quotientGroup)) = 0
      rw [map_neg, ihv, neg_zero]

theorem exists_group_table [Fintype D.quotientGroup] :
    ∃ (level : ℕ) (points : D.quotientGroup → D.Point level) (colors : D.quotientGroup → D.Color level),
      (∀ q, D.colors.atLevel level (colors q) = q.1) ∧
      (∀ q r, D.table level (points q) (points r) = colors (q - r)) := by
  classical
  choose pairs hpairs using fun q : D.quotientGroup => D.limitTable_surj q.1
  let values (q : D.quotientGroup) : D.points.Limit :=
    (pairs q).1 + ∑ other ∈ Finset.univ.erase q, (pairs other).2
  let shift : D.colors.Limit := ∑ q, D.label (pairs q).2
  have hl (q : D.quotientGroup) : D.label (values q) = q.1 + shift := by
    have hdiff : D.label (pairs q).1 - D.label (pairs q).2 = q.1 :=
      (D.limitTable_eq_sub ..).symm.trans (hpairs q)
    have hsum := Finset.sum_erase_add (s := Finset.univ) (f := fun r => D.label (pairs r).2)
      (Finset.mem_univ q)
    change D.label (values q) = q.1 + ∑ r, D.label (pairs r).2
    rw [← hsum]
    simp only [values, map_add, map_sum, ← hdiff]
    abel
  have ht (q r : D.quotientGroup) : D.limitTable (values q) (values r) = (q - r : D.quotientGroup).1 := by
    rw [D.limitTable_eq_sub, hl, hl]
    change q.1 + shift - (r.1 + shift) = q.1 - r.1
    abel
  obtain ⟨pointLevel, pointValues, hp⟩ := D.points.family_atLevel values
  obtain ⟨colorLevel, colorValues, hc⟩ := D.colors.family_atLevel fun q : D.quotientGroup => q.1
  let start := max pointLevel colorLevel
  let points (q : D.quotientGroup) := D.points.advance pointLevel start (le_max_left _ _) (pointValues q)
  let colors (q : D.quotientGroup) := D.colors.advance colorLevel start (le_max_right _ _) (colorValues q)
  have hp' (q : D.quotientGroup) : D.points.atLevel start (points q) = values q :=
    (D.points.atLevel_advance (le_max_left _ _) _).trans (hp q)
  have hc' (q : D.quotientGroup) : D.colors.atLevel start (colors q) = q.1 :=
    (D.colors.atLevel_advance (le_max_right _ _) _).trans (hc q)
  obtain ⟨finish, hfinish, heq⟩ := D.colors.equations_atLevel start
    (fun qr : D.quotientGroup × D.quotientGroup => D.table start (points qr.1) (points qr.2))
    (fun qr => colors (qr.1 - qr.2)) (fun qr => by
      rw [← D.limitTable_atLevel, hp', hp', ht, hc'])
  refine ⟨finish, fun q => D.points.advance start finish hfinish (points q),
    fun q => D.colors.advance start finish hfinish (colors q), fun q => ?_, fun q r => ?_⟩
  · rw [D.colors.atLevel_advance, hc']
  · rw [← D.table_advance]
    exact heq (q, r)

end DifferenceTower

end

end XOR3PR

namespace XOR3PR

noncomputable section

open scoped BigOperators

theorem Gadgets.push_pmf_sum_fiber {P Q : Type*} [Fintype P] [Fintype Q] [DecidableEq Q]
    (μ : Dist P) (key : P → Q) (out : Q) :
    (Gadgets.push μ key).pmf out = ∑ a : {a : P // key a = out}, μ.pmf a.val := by
  change (∑ a, if key a = out then μ.pmf a else 0) = _
  rw [← Finset.sum_filter]
  exact Finset.sum_subtype _ (fun _ => by simp) _

theorem uniform_decay_of_nonsplit_realization (hAC : FreimanAssumption)
    {Q E : Type} [Fintype Q] [DecidableEq Q] [AddCommGroup Q]
    [Finite E] [DecidableEq E] [AddCommGroup E]
    {A : Type*} [DecidableEq A] [AddCommGroup A]
    (π : E →+ Q) (hπ : Function.Surjective π)
    (hns : ¬ ∃ sectionMap : Q →+ E, Function.RightInverse sectionMap π)
    (i : A →+ E) (hi : ∀ a, π (i a) = 0)
    (left middle right : Q → E) (hl : ∀ q, π (left q) = q)
    (hm : ∀ q, π (middle q) = q) (hr : ∀ q, π (right q) = q)
    (t : Q → Q → Q → A) (ht : ∀ x y z, x + y + z = 0 →
      left x + middle y + right z = i (t x y z)) : StrategyDecay (sumZeroDist Q) t := by
  classical
  obtain ⟨p, k, M, m, q, χ, L, hp, hk, hM, hm', hqm, hqL, hL⟩ := uniform_extension_witness π hπ hns
  obtain ⟨c, hc, hbound⟩ := uniform_lift_exponential hAC π hp hk hM hm' q χ L hqm hqL hL
  refine ⟨(2 : ℝ) ^ (-c), Real.rpow_pos_of_pos (by norm_num) _, ?_, ?_⟩
  · calc
      (2 : ℝ) ^ (-c) < (2 : ℝ) ^ (0 : ℝ) :=
        Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (neg_lt_zero.mpr hc)
      _ = 1 := Real.rpow_zero _
  intro n f g h
  cases n with
  | zero => simpa using winProb_le_one (Dist.pi3 (sumZeroDist Q) 0) (repT t 0) f g h
  | succ n =>
      let F (x : Fin (n + 1) → Q) (j : Fin (n + 1)) := left (x j) - i (f x j)
      let G (y : Fin (n + 1) → Q) (j : Fin (n + 1)) := middle (y j) - i (g y j)
      let H (z : Fin (n + 1) → Q) (j : Fin (n + 1)) := right (z j) - i (h z j)
      have hF : ∀ x j, π (F x j) = x j := by intro x j; simp [F, hl, hi]
      have hw : winProb (Dist.pi3 (sumZeroDist Q) (n + 1)) (repT t (n + 1)) f g h
          ≤ uniformLiftWin (n + 1) F G H := by
        unfold uniformLiftWin winProb
        apply Finset.sum_le_sum
        rintro ⟨x, y, z⟩ _
        let mass := (Dist.pi3 (sumZeroDist Q) (n + 1)).pmf (x, y, z)
        by_cases hmass : mass = 0
        · simp [show (Dist.pi3 (sumZeroDist Q) (n + 1)).pmf (x, y, z) = 0 from hmass]
        by_cases hwin : f x + g y + h z = repT t (n + 1) x y z
        · have hwin' : F x + G y + H z = repT (fun _ _ _ => (0 : E)) (n + 1) x y z := by
            funext j
            have hsum : x j + y j + z j = 0 := by
              by_contra hn
              apply hmass
              change (∏ l, (sumZeroDist Q).pmf (x l, y l, z l)) = 0
              apply Finset.prod_eq_zero (Finset.mem_univ j)
              simp [sumZeroDist, hn]
            have hfgh : f x j + g y j + h z j = t (x j) (y j) (z j) := congrFun hwin j
            change (left (x j) - i (f x j)) + (middle (y j) - i (g y j)) +
              (right (z j) - i (h z j)) = 0
            rw [show (left (x j) - i (f x j)) + (middle (y j) - i (g y j)) +
                (right (z j) - i (h z j)) = left (x j) + middle (y j) + right (z j) -
                (i (f x j) + i (g y j) + i (h z j)) by abel,
              ← map_add, ← map_add, hfgh, ht _ _ _ hsum, sub_self]
          simp [hwin, hwin']
        · simp [hwin]
          split <;> simp [Dist.nonneg]
      refine hw.trans ?_
      rw [← Real.rpow_natCast ((2 : ℝ) ^ (-c)) (n + 1),
        ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 2)]
      exact hbound (n + 1) (Nat.succ_pos _) F G H hF

abbrev StarPullback {Q E V : Type*} [AddCommGroup Q] [AddCommGroup E] [AddCommGroup V]
    (χ : Q →+ V) (ρ : E →+ V) :=
  ((ρ.comp (AddMonoidHom.snd Q E)) - (χ.comp (AddMonoidHom.fst Q E))).ker

namespace StarPullback

variable {Q E V A : Type*} [AddCommGroup Q] [AddCommGroup E] [AddCommGroup V] [AddCommGroup A]
  (χ : Q →+ V) (ρ : E →+ V)

def mk (q : Q) (e : E) (he : ρ e = χ q) : StarPullback χ ρ :=
  ⟨(q, e), by change ρ e - χ q = 0; rw [he, sub_self]⟩

def proj : StarPullback χ ρ →+ Q := (AddMonoidHom.fst Q E).comp (StarPullback χ ρ).subtype

def realize : StarPullback χ ρ →+ E := (AddMonoidHom.snd Q E).comp (StarPullback χ ρ).subtype

theorem proj_surj (hρ : Function.Surjective ρ) : Function.Surjective (proj χ ρ) := by
  intro q
  obtain ⟨e, he⟩ := hρ (χ q)
  exact ⟨mk χ ρ q e he, rfl⟩

theorem realize_apply (item : StarPullback χ ρ) : ρ (realize χ ρ item) = χ (proj χ ρ item) :=
  sub_eq_zero.mp item.2

def incl (i : A →+ E) (hi : ∀ a, ρ (i a) = 0) : A →+ StarPullback χ ρ where
  toFun a := mk χ ρ 0 (i a) (by rw [hi, map_zero])
  map_zero' := by apply Subtype.ext; simp [mk]
  map_add' left right := by apply Subtype.ext; simp [mk]

end StarPullback

section RealizedTower

variable {A E : Type} [AddCommGroup A] [DecidableEq A] [Fintype A] [AddCommGroup E]
    [Finite E] (D : DifferenceTower.{0,0})
    [∀ level, Fintype (D.Point level)] [∀ level, Fintype (D.Color level)]
    [∀ level, DecidableEq (D.Point level)] [∀ level, DecidableEq (D.Color level)]

structure RealizedTower (incl : A →+ E) where
  pmf : ∀ level, Dist (D.Point level × D.Point level × D.Color level)
  target : ∀ level, D.Point level → D.Point level → D.Color level → A
  pointLift : ∀ level, D.Point level → E
  colorLift : ∀ level, D.Color level → E
  support : ∀ level x y z, (x, y, z) ∈ (pmf level).supp ↔ D.table level x y = z
  realizes : ∀ level x y z, D.table level x y = z →
    pointLift level x - pointLift level y + colorLift level z = incl (target level x y z)
  color_unit : ∀ level, colorLift level (D.unit level) = 0
  projected_pair : ∀ level x y,
    (QuotientAddGroup.mk' incl.range) (pointLift (level + 1) (D.pair level x y)) =
      (QuotientAddGroup.mk' incl.range) (pointLift level x + pointLift level y)
  decay_back : ∀ level, StrategyDecay (pmf (level + 1)) (target (level + 1)) →
    StrategyDecay (pmf level) (target level)

namespace RealizedTower

variable {D} {incl : A →+ E} (T : RealizedTower D incl)

abbrev quotientProjection (incl : A →+ E) := QuotientAddGroup.mk' incl.range

theorem project_color_table (level : ℕ) (x y : D.Point level) :
    quotientProjection incl (-T.colorLift level (D.table level x y)) =
      quotientProjection incl (T.pointLift level x - T.pointLift level y) := by
  have hz (a : A) : quotientProjection incl (incl a) = 0 := (QuotientAddGroup.eq_zero_iff _).mpr ⟨a, rfl⟩
  have he := congrArg (quotientProjection incl) (T.realizes level x y (D.table level x y) rfl)
  rw [map_add, hz] at he
  rw [map_neg]
  exact (add_eq_zero_iff_eq_neg.mp he).symm

theorem project_color_join (level : ℕ) (first second : D.Color level) :
    quotientProjection incl (-T.colorLift (level + 1) (D.join level first second)) =
    quotientProjection incl (-T.colorLift level first) + quotientProjection incl (-T.colorLift level second) := by
  obtain ⟨⟨firstStart, firstEnd⟩, rfl⟩ := D.table_surj level first
  obtain ⟨⟨secondStart, secondEnd⟩, rfl⟩ := D.table_surj level second
  simp only [← D.product, T.project_color_table, map_sub, T.projected_pair, map_add]
  abel

def colorMap : D.colors.Limit →+ E ⧸ incl.range := D.colors.liftAdd
  (fun level color => quotientProjection incl (-T.colorLift level color))
  (by intro level; simp [DifferenceTower.colors, T.color_unit]) T.project_color_join

@[simp] theorem colorMap_atLevel (level : ℕ) (color : D.Color level) :
    T.colorMap (D.colors.atLevel level color) = quotientProjection incl (-T.colorLift level color) := rfl

def quotientMap : D.quotientGroup →+ E ⧸ incl.range := T.colorMap.comp (AddSubgroup.closure (Set.range D.initialLabel)).subtype

theorem pullback_nonsplit (hi : Function.Injective incl) (hgap : gameVal (T.pmf 0) (T.target 0) < 1) :
    ¬ ∃ s : D.quotientGroup →+ StarPullback T.quotientMap (quotientProjection incl),
      Function.RightInverse s (StarPullback.proj T.quotientMap (quotientProjection incl)) := by
  classical
  rintro ⟨s, hs⟩
  let S := (StarPullback.realize T.quotientMap (quotientProjection incl)).comp s
  have hS (q : D.quotientGroup) : quotientProjection incl (S q) = T.quotientMap q :=
    (StarPullback.realize_apply T.quotientMap (quotientProjection incl) (s q)).trans (congrArg T.quotientMap (hs q))
  let baseLift (x : D.Point 0) := T.pointLift 0 x - T.pointLift 0 D.start
  have hbase (x : D.Point 0) : quotientProjection incl (baseLift x) = T.quotientMap (D.generator x) := by
    change quotientProjection incl (baseLift x) = T.colorMap (D.initialLabel x)
    unfold DifferenceTower.initialLabel
    rw [D.limitTable_atLevel, T.colorMap_atLevel, T.project_color_table]
  have hpoint (x : D.Point 0) : ∃ a, incl a = baseLift x - S (D.generator x) := by
    change baseLift x - S (D.generator x) ∈ incl.range
    apply (QuotientAddGroup.eq_zero_iff _).mp
    change quotientProjection incl (baseLift x - S (D.generator x)) = 0
    rw [map_sub, hbase, hS, sub_self]
  choose f hf using hpoint
  let endpoints (z : D.Color 0) := Classical.choose (D.table_surj 0 z)
  have hend (z : D.Color 0) : D.table 0 (endpoints z).1 (endpoints z).2 = z :=
    Classical.choose_spec (D.table_surj 0 z)
  let qcolor (z : D.Color 0) := D.generator (endpoints z).1 - D.generator (endpoints z).2
  have hqcolor {x y : D.Point 0} {z : D.Color 0} (he : D.table 0 x y = z) :
      qcolor z = D.generator x - D.generator y := by
    apply Subtype.ext
    change ((D.generator (endpoints z).1 - D.generator (endpoints z).2 : D.quotientGroup) : D.colors.Limit) = _
    rw [← D.color_difference, ← D.color_difference, hend, he]
  have hcolor (z : D.Color 0) : ∃ a, incl a = T.colorLift 0 z + S (qcolor z) := by
    change T.colorLift 0 z + S (qcolor z) ∈ incl.range
    apply (QuotientAddGroup.eq_zero_iff _).mp
    change quotientProjection incl (T.colorLift 0 z + S (qcolor z)) = 0
    have hc : T.quotientMap (qcolor z) = quotientProjection incl (-T.colorLift 0 z) := by
      change T.colorMap ((qcolor z).1) = _
      simp only [qcolor, ← D.color_difference, hend, T.colorMap_atLevel]
    rw [map_add, hS, hc, map_neg, add_neg_cancel]
  choose h hh using hcolor
  have hp (x y z) (hsupp : (x, y, z) ∈ (T.pmf 0).supp) :
      f x + -f y + h z = T.target 0 x y z := by
    have htable := (T.support 0 x y z).mp hsupp
    apply hi
    rw [map_add, map_add, map_neg, hf, hf, hh, hqcolor htable, map_sub]
    have hreal := T.realizes 0 x y z htable
    dsimp [baseLift]
    rw [← hreal]
    abel
  have hwin := (winProb_eq_one_iff (T.pmf 0) (T.target 0) f (fun x => -f x) h).mpr hp
  exact (not_le_of_gt hgap) (hwin ▸ winProb_le_gameVal (T.pmf 0) (T.target 0) f (fun x => -f x) h)

theorem base_decay (hAC : FreimanAssumption) (hi : Function.Injective incl)
    (hgap : gameVal (T.pmf 0) (T.target 0) < 1) (hno : NoZEmbedding (T.pmf 0)) :
    StrategyDecay (T.pmf 0) (T.target 0) := by
  classical
  haveI : Finite D.quotientGroup := D.quotientGroup_finite (by
    intro first third hphase
    have hs : IsEmbedding (T.pmf 0) first (fun x => -first x) third := by
      intro x y z hz
      rw [← (T.support 0 x y z).mp hz]
      simpa only [sub_eq_add_neg] using hphase x y
    obtain ⟨⟨val, hval⟩, _⟩ := hno _ _ _ hs
    intro point
    rw [hval point, hval D.start])
  letI := Fintype.ofFinite D.quotientGroup
  obtain ⟨level, points, colors, hcolors, htable⟩ := D.exists_group_table
  let projE := quotientProjection incl
  let π := StarPullback.proj T.quotientMap projE
  have hπ : Function.Surjective π := StarPullback.proj_surj _ _ (QuotientAddGroup.mk'_surjective _)
  have hns := T.pullback_nonsplit hi hgap
  have hρ (a : A) : projE (incl a) = 0 := (QuotientAddGroup.eq_zero_iff _).mpr ⟨a, rfl⟩
  let j := StarPullback.incl T.quotientMap projE incl hρ
  let a (q : D.quotientGroup) := T.pointLift level (points q) - T.pointLift level (points 0)
  have ha (q : D.quotientGroup) : projE (a q) = T.quotientMap q := by
    change quotientProjection incl (T.pointLift level (points q) - T.pointLift level (points 0)) = T.colorMap q.1
    rw [← T.project_color_table, htable, sub_zero, ← T.colorMap_atLevel, hcolors]
  let left q := StarPullback.mk T.quotientMap projE q (a q) (ha q)
  let middle q := StarPullback.mk T.quotientMap projE q (-a (-q)) (by rw [map_neg, ha, map_neg, neg_neg])
  have hcz (q : D.quotientGroup) : projE (T.colorLift level (colors (-q))) = T.quotientMap q := by
    have ht : T.quotientMap (-q) = projE (-T.colorLift level (colors (-q))) := by
      change T.colorMap ((-q : D.quotientGroup).1) = _
      rw [← hcolors, T.colorMap_atLevel]
    simpa only [map_neg, neg_inj] using ht.symm
  let right q := StarPullback.mk T.quotientMap projE q (T.colorLift level (colors (-q))) (hcz q)
  let target x y z := T.target level (points x) (points (-y)) (colors (-z))
  have hreal (x y z) (hzero : x + y + z = 0) : left x + middle y + right z = j (target x y z) := by
    have hcol : D.table level (points x) (points (-y)) = colors (-z) := by
      rw [htable, sub_neg_eq_add, (add_eq_zero_iff_eq_neg.mp hzero)]
    apply Subtype.ext
    apply Prod.ext
    · exact hzero
    · change a x + -a (-y) + T.colorLift level (colors (-z)) = incl (target x y z)
      have he := T.realizes level (points x) (points (-y)) (colors (-z)) hcol
      change _ = incl (T.target level (points x) (points (-y)) (colors (-z)))
      rw [← he]
      dsimp [a]
      abel
  have hunif := uniform_decay_of_nonsplit_realization hAC π hπ hns j (fun _ => rfl)
    left middle right (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) target hreal
  let keys (ω : D.quotientGroup × D.quotientGroup × D.quotientGroup) :=
    (points ω.1, points (-ω.2.1), colors (-ω.2.2))
  let sublaw := Gadgets.push (sumZeroDist D.quotientGroup) keys
  have hpush : StrategyDecay sublaw (T.target level) := by
    apply hunif.of_local_maps points (fun q => points (-q)) (fun q => colors (-q))
    · exact Gadgets.push_pmf_sum_fiber _ _
    · intros; rfl
  have hsub : sublaw.supp ⊆ (T.pmf level).supp := by
    rintro ⟨x, y, z⟩ hmem
    have hpos := (Dist.mem_supp_iff_pmf_pos _ _).mp hmem
    obtain ⟨⟨q, r, s⟩, heq, hgood⟩ := (Gadgets.push_pos_iff _ _ _).mp hpos
    change (points q, points (-r), colors (-s)) = (x, y, z) at heq
    cases heq
    apply (T.support _ _ _ _).mpr
    have hzero : q + r + s = 0 := by
      by_contra hn
      simpa [sumZeroDist, hn] using hgood
    rw [htable, sub_neg_eq_add, (add_eq_zero_iff_eq_neg.mp hzero)]
  have hfinish := hpush.of_support_subset hsub (fun _ _ _ _ => rfl)
  have revertRate (level : ℕ) : StrategyDecay (T.pmf level) (T.target level) →
      StrategyDecay (T.pmf 0) (T.target 0) := by
    induction level with
    | zero => exact id
    | succ level ih => exact fun hd => ih (T.decay_back level hd)
  exact revertRate level hfinish

end RealizedTower

end RealizedTower

end

end XOR3PR

namespace XOR3PR

noncomputable section

variable {A E : Type} [AddCommGroup A] [AddCommGroup E] [Fintype A] [DecidableEq A]

structure DifferencePresentation (incl : A →+ E) where
  Point : Type
  Color : Type
  pointType : Fintype Point
  colorType : Fintype Color
  law : letI := pointType; letI := colorType; Dist (Point × Point × Color)
  target : Point → Point → Color → A
  table : Point → Point → Color
  unit : Color
  diagonal : ∀ x, table x x = unit
  table_surj : Function.Surjective (fun pair : Point × Point => table pair.1 pair.2)
  pointLift : Point → E
  colorLift : Color → E
  unitLift : colorLift unit = 0
  support : letI := pointType; letI := colorType
    ∀ x y z, (x, y, z) ∈ law.supp ↔ table x y = z
  realizes : ∀ x y z, table x y = z → pointLift x - pointLift y + colorLift z = incl (target x y z)

namespace DifferencePresentation

variable {incl : A →+ E} (G : DifferencePresentation incl)

def Decays : Prop := by
  letI := G.pointType
  letI := G.colorType
  letI := Classical.decEq G.Point
  letI := Classical.decEq G.Color
  exact StrategyDecay G.law G.target

def Imperfect : Prop := by
  letI := G.pointType
  letI := G.colorType
  letI := Classical.decEq G.Point
  letI := Classical.decEq G.Color
  exact gameVal G.law G.target < 1

def NoInt : Prop := by
  letI := G.pointType
  letI := G.colorType
  exact NoZEmbedding G.law

structure Successor where
  next : DifferencePresentation incl
  pair : G.Point → G.Point → next.Point
  join : G.Color → G.Color → next.Color
  product : ∀ first second third fourth,
    next.table (pair first second) (pair third fourth) =
      join (G.table first third) (G.table second fourth)
  comm : ∀ first second, pair first second = pair second first
  rewrite_pair : ∀ first second third fourth,
    G.table fourth first = G.table second third → pair first second = pair third fourth
  projected_pair : ∀ x y,
    (QuotientAddGroup.mk' incl.range) (next.pointLift (pair x y)) =
      (QuotientAddGroup.mk' incl.range) (G.pointLift x + G.pointLift y)
  transfer : next.Decays → G.Decays

def stages (step : ∀ S : DifferencePresentation incl, S.Successor) : ℕ → DifferencePresentation incl
  | 0 => G
  | level + 1 => (step (stages step level)).next

def buildAlgebra (base : G.Point) (step : ∀ S : DifferencePresentation incl, S.Successor) :
    DifferenceTower.{0,0} where
  Point level := (G.stages step level).Point
  Color level := (G.stages step level).Color
  start := base
  unit level := (G.stages step level).unit
  table level := (G.stages step level).table
  table_surj level := (G.stages step level).table_surj
  diag level := (G.stages step level).diagonal
  pair level := (step (G.stages step level)).pair
  join level := (step (G.stages step level)).join
  product level := (step (G.stages step level)).product
  pair_comm level := (step (G.stages step level)).comm
  rewrite_pair level := (step (G.stages step level)).rewrite_pair

theorem decays_of_successors [Finite E] (hAC : FreimanAssumption)
    (hi : Function.Injective incl) (hgap : G.Imperfect) (hno : G.NoInt)
    (base : G.Point) (step : ∀ S : DifferencePresentation incl, Nonempty S.Successor) : G.Decays := by
  let chosen (S : DifferencePresentation incl) := Classical.choice (step S)
  let D := G.buildAlgebra base chosen
  letI : ∀ level, Fintype (D.Point level) := fun level => (G.stages chosen level).pointType
  letI : ∀ level, Fintype (D.Color level) := fun level => (G.stages chosen level).colorType
  letI : ∀ level, DecidableEq (D.Point level) := fun _ => Classical.decEq _
  letI : ∀ level, DecidableEq (D.Color level) := fun _ => Classical.decEq _
  let T : RealizedTower D incl :=
    { pmf level := (G.stages chosen level).law
      target level := (G.stages chosen level).target
      pointLift level := (G.stages chosen level).pointLift
      colorLift level := (G.stages chosen level).colorLift
      support level := (G.stages chosen level).support
      realizes level := (G.stages chosen level).realizes
      color_unit level := (G.stages chosen level).unitLift
      projected_pair level := (chosen (G.stages chosen level)).projected_pair
      decay_back level := (chosen (G.stages chosen level)).transfer }
  exact T.base_decay hAC hi hgap hno

end DifferencePresentation

end

end XOR3PR

namespace XOR3PR

noncomputable section

variable {P C A E : Type} [Fintype P] [Fintype C] [DecidableEq P] [DecidableEq C]
    [Fintype A] [DecidableEq A] [AddCommGroup A] [AddCommGroup E]

structure SymmetricCollapse (incl : A →+ E) (law : Dist (P × P × C)) (target : P → P → C → A)
    (pointLift : P → E) (identityColor : C) where
  game : DifferencePresentation incl
  point : P → game.Point
  color : C → game.Color
  mapped : ∀ x y z, (x, y, z) ∈ law.supp → game.table (point x) (point y) = color z
  mappedIdentity : color identityColor = game.unit
  unit_unique : ∀ x y, (x, y, identityColor) ∈ law.supp → point x = point y
  projected : ∀ x, QuotientAddGroup.mk' incl.range (game.pointLift (point x)) =
    QuotientAddGroup.mk' incl.range (pointLift x)
  transfer : game.Decays → StrategyDecay law target
  gap : gameVal law target < 1 → game.Imperfect
  noInt : NoZEmbedding law → game.NoInt

set_option maxHeartbeats 1000000 in
theorem collapse_symmetric (incl : A →+ E) (hi : Function.Injective incl)
    (law : Dist (P × P × C)) (target : P → P → C → A)
    (pointLift : P → E) (colorLift : C → E) (identityColor : C)
    (hreal : ∀ x y z, (x, y, z) ∈ law.supp → pointLift x - pointLift y + colorLift z = incl (target x y z))
    (hf : ∀ x y, ∃ z, (x, y, z) ∈ law.supp)
    (hoccur : ∀ z, ∃ x y, (x, y, z) ∈ law.supp)
    (hd : ∀ x, (x, x, identityColor) ∈ law.supp) (hid : colorLift identityColor = 0)
    (hX : ∀ a b y z, (a, y, z) ∈ law.supp → (b, y, z) ∈ law.supp →
      ∀ y' z', (a, y', z') ∈ law.supp ↔ (b, y', z') ∈ law.supp)
    (hY : ∀ x a b z, (x, a, z) ∈ law.supp → (x, b, z) ∈ law.supp →
      ∀ x' z', (x', a, z') ∈ law.supp ↔ (x', b, z') ∈ law.supp)
    (hZ : ∀ x y a b, (x, y, a) ∈ law.supp → (x, y, b) ∈ law.supp →
      ∀ x' y', (x', y', a) ∈ law.supp ↔ (x', y', b) ∈ law.supp) :
    Nonempty (SymmetricCollapse incl law target pointLift identityColor) := by
  classical
  let ptRel : Setoid P := {
    r := fun a b => ∀ y z, (a, y, z) ∈ law.supp ↔ (b, y, z) ∈ law.supp
    iseqv := ⟨fun _ _ _ => Iff.rfl, fun h _ _ => (h _ _).symm, fun hab hbc _ _ => (hab _ _).trans (hbc _ _)⟩ }
  let colRel : Setoid C := {
    r := fun a b => ∀ x y, (x, y, a) ∈ law.supp ↔ (x, y, b) ∈ law.supp
    iseqv := ⟨fun _ _ _ => Iff.rfl, fun h _ _ => (h _ _).symm, fun hab hbc _ _ => (hab _ _).trans (hbc _ _)⟩ }
  have hYofX (a b : P) (hab : ptRel.r a b) (x : P) (z : C) :
      (x, a, z) ∈ law.supp ↔ (x, b, z) ∈ law.supp :=
    hY b a b identityColor ((hab a identityColor).mp (hd a)) (hd b) x z
  let Pt := Quotient ptRel
  let Col := Quotient colRel
  letI := Fintype.ofFinite Pt
  letI := Fintype.ofFinite Col
  letI : DecidableEq Pt := Classical.decEq Pt
  letI : DecidableEq Col := Classical.decEq Col
  let qPt : P → Pt := Quotient.mk ptRel
  let qCol : C → Col := Quotient.mk colRel
  let repPt : Pt → P := Quotient.out
  let repCol (z : Col) : C := if z = qCol identityColor then identityColor else Quotient.out z
  have hpt (q : Pt) : qPt (repPt q) = q := Quotient.out_eq q
  have hcol (q : Col) : qCol (repCol q) = q := by
    by_cases he : q = qCol identityColor
    · simp [repCol, he]
    · simp [repCol, he, qCol, Quotient.out_eq]
  have raw_support (x y z) : (x, y, z) ∈ law.supp ↔
      (repPt (qPt x), repPt (qPt y), repCol (qCol z)) ∈ law.supp := by
    have hx : ptRel.r x (repPt (qPt x)) := Quotient.exact (hpt _).symm
    have hy : ptRel.r y (repPt (qPt y)) := Quotient.exact (hpt _).symm
    have hz : colRel.r z (repCol (qCol z)) := Quotient.exact (hcol _).symm
    exact (hx y z).trans ((hYofX _ _ hy _ _).trans (hz _ _))
  let key (row : P × P × C) := (qPt row.1, qPt row.2.1, qCol row.2.2)
  let quotientLaw := Gadgets.push law key
  have qu_supp (x y z) : (x, y, z) ∈ quotientLaw.supp ↔ (repPt x, repPt y, repCol z) ∈ law.supp := by
    rw [Dist.mem_supp_iff_pmf_pos, Gadgets.push_pos_iff, Dist.mem_supp_iff_pmf_pos]
    constructor
    · rintro ⟨⟨a, b, c⟩, hk, hp⟩
      change (qPt a, qPt b, qCol c) = (x, y, z) at hk
      cases hk
      exact (Dist.mem_supp_iff_pmf_pos _ _).mp ((raw_support _ _ _).mp ((Dist.mem_supp_iff_pmf_pos _ _).mpr hp))
    · intro h
      exact ⟨(repPt x, repPt y, repCol z), by simp [key, hpt, hcol], h⟩
  have full (x y : Pt) : ∃ z : Col, (x, y, z) ∈ quotientLaw.supp := by
    obtain ⟨z, hz⟩ := hf (repPt x) (repPt y)
    refine ⟨qCol z, (qu_supp _ _ _).mpr ?_⟩
    have hr := (raw_support _ _ _).mp hz
    rwa [hpt, hpt] at hr
  have unique (x y : Pt) (z z' : Col) (hz : (x, y, z) ∈ quotientLaw.supp)
      (hz' : (x, y, z') ∈ quotientLaw.supp) : z = z' := by
    have hc : colRel.r (repCol z) (repCol z') := hZ _ _ _ _ ((qu_supp _ _ _).mp hz) ((qu_supp _ _ _).mp hz')
    calc
      z = qCol (repCol z) := (hcol z).symm
      _ = qCol (repCol z') := Quotient.sound hc
      _ = z' := hcol z'
  let table (x y : Pt) := Classical.choose (full x y)
  have htable (x y : Pt) : (x, y, table x y) ∈ quotientLaw.supp := Classical.choose_spec (full x y)
  have iffTable (x y z) : (x, y, z) ∈ quotientLaw.supp ↔ table x y = z :=
    ⟨fun hz => unique x y _ _ (htable x y) hz, fun he => he ▸ htable x y⟩
  have mapped (x y z) (h : (x, y, z) ∈ law.supp) : table (qPt x) (qPt y) = qCol z :=
    (iffTable _ _ _).mp ((qu_supp _ _ _).mpr ((raw_support _ _ _).mp h))
  let quotientTarget (x y : Pt) (z : Col) := target (repPt x) (repPt y) (repCol z)
  let G : DifferencePresentation incl :=
    { Point := Pt, Color := Col, pointType := inferInstance, colorType := inferInstance,
      law := quotientLaw, target := quotientTarget, table := table, unit := qCol identityColor,
      diagonal := fun x => by simpa only [hpt] using mapped _ _ _ (hd (repPt x)),
      table_surj := fun z => by
        obtain ⟨x, y, h⟩ := hoccur (repCol z)
        exact ⟨(qPt x, qPt y), (mapped _ _ _ h).trans (hcol z)⟩
      pointLift := pointLift ∘ repPt, colorLift := colorLift ∘ repCol,
      unitLift := by simp [repCol, hid], support := iffTable,
      realizes := fun x y z h => hreal _ _ _ ((qu_supp _ _ _).mp ((iffTable _ _ _).mpr h)) }
  let pointOff x := target x (repPt (qPt x)) identityColor
  have point_eq (x : P) : incl (pointOff x) = pointLift x - pointLift (repPt (qPt x)) := by
    have hx : ptRel.r x (repPt (qPt x)) := Quotient.exact (hpt _).symm
    have he := hreal x (repPt (qPt x)) identityColor
      ((hx _ _).mpr (hd (repPt (qPt x))))
    simpa [hid, pointOff] using he.symm
  have color_exists (z : C) : ∃ a, incl a = colorLift z - colorLift (repCol (qCol z)) := by
    obtain ⟨x, y, hz⟩ := hoccur z
    have hz' : colRel.r z (repCol (qCol z)) := Quotient.exact (hcol _).symm
    refine ⟨target x y z - target x y (repCol (qCol z)), ?_⟩
    rw [map_sub, ← hreal _ _ _ hz, ← hreal _ _ _ ((hz' _ _).mp hz)]
    abel
  choose colorOff color_eq using color_exists
  have equiv_target (x y z) (h : (x, y, z) ∈ law.supp) :
      target x y z = pointOff x - pointOff y + colorOff z + quotientTarget (qPt x) (qPt y) (qCol z) := by
    apply hi
    rw [map_add, map_add, map_sub, point_eq, point_eq, color_eq, ← hreal _ _ _ h]
    change _ = _ + incl (target (repPt (qPt x)) (repPt (qPt y)) (repCol (qCol z)))
    rw [← hreal _ _ _ ((raw_support _ _ _).mp h)]
    abel
  have transfer (hdec : StrategyDecay quotientLaw quotientTarget) : StrategyDecay law target := by
    let back (row : Pt × Pt × Col) := (repPt row.1, repPt row.2.1, repCol row.2.2)
    let backLaw := Gadgets.push quotientLaw back
    have backDecay : StrategyDecay backLaw target := hdec.of_local_maps repPt repPt repCol
      (Gadgets.push_pmf_sum_fiber quotientLaw back) (fun _ _ _ _ => rfl)
    apply backDecay.of_support_subset _ (fun _ _ _ _ => rfl)
    rintro ⟨x, y, z⟩ hmem
    have hpos := (Dist.mem_supp_iff_pmf_pos _ _).mp hmem
    obtain ⟨⟨a, b, c⟩, he, hq⟩ := (Gadgets.push_pos_iff quotientLaw back _).mp hpos
    change (repPt a, repPt b, repCol c) = (x, y, z) at he
    cases he
    exact (qu_supp _ _ _).mp ((Dist.mem_supp_iff_pmf_pos _ _).mpr hq)
  have gap (hgap : gameVal law target < 1) : gameVal quotientLaw quotientTarget < 1 := by
    apply lt_of_le_of_ne (gameVal_le_one _ _)
    intro hperfect
    obtain ⟨first, second, third, hwin⟩ := (gameVal_eq_one_iff _ _).mp hperfect
    let first' (x : P) := first (qPt x) + pointOff x
    let second' (y : P) := second (qPt y) - pointOff y
    let third' (z : C) := third (qCol z) + colorOff z
    apply hgap.ne ((gameVal_eq_one_iff _ _).mpr ⟨first', second', third', ?_⟩)
    intro x y z h
    have h' := hwin (qPt x) (qPt y) (qCol z) ((iffTable _ _ _).mpr (mapped _ _ _ h))
    rw [equiv_target _ _ _ h, ← h']
    dsimp [first', second', third']
    abel
  have noInt (hno : NoZEmbedding law) : NoZEmbedding quotientLaw := by
    intro first second third hemb
    have hemb' : IsEmbedding law (first ∘ qPt) (second ∘ qPt) (third ∘ qCol) :=
      fun x y z h => hemb _ _ _ ((iffTable _ _ _).mpr (mapped _ _ _ h))
    obtain ⟨⟨left, hleft⟩, ⟨mid, hmid⟩, ⟨right, hright⟩⟩ := hno _ _ _ hemb'
    refine ⟨⟨left, fun x => ?_⟩, ⟨mid, fun y => ?_⟩, ⟨right, fun z => ?_⟩⟩
    · simpa only [Function.comp_apply, hpt] using hleft (repPt x)
    · simpa only [Function.comp_apply, hpt] using hmid (repPt y)
    · simpa only [Function.comp_apply, hcol] using hright (repCol z)
  refine ⟨{
    game := G
    point := qPt
    color := qCol
    mapped := mapped
    mappedIdentity := rfl
    unit_unique := fun x y h => Quotient.sound (hX x y y identityColor h (hd y))
    projected := ?_
    transfer := transfer
    gap := gap
    noInt := noInt }⟩
  intro x
  let proj := QuotientAddGroup.mk' incl.range
  have hz : proj (incl (pointOff x)) = 0 := (QuotientAddGroup.eq_zero_iff _).mpr ⟨_, rfl⟩
  rw [point_eq, map_sub, sub_eq_zero] at hz
  exact hz.symm

end

end XOR3PR

namespace XOR3PR

open Gadgets

variable {P C A E : Type} [Fintype P] [Fintype C] [DecidableEq P] [DecidableEq C]
    [Fintype A] [DecidableEq A] [AddCommGroup A] [AddCommGroup E]

theorem saturate_and_collapse (incl : A →+ E) (hi : Function.Injective incl)
    (law : Dist (P × P × C)) (target : P → P → C → A)
    (pointLift : P → E) (colorLift : C → E) (identityColor : C)
    (hreal : ∀ x y z, (x, y, z) ∈ law.supp → pointLift x - pointLift y + colorLift z = incl (target x y z))
    (hf : ∀ x y, ∃ z, (x, y, z) ∈ law.supp)
    (hoccur : ∀ z, ∃ x y, (x, y, z) ∈ law.supp)
    (hd : ∀ x, (x, x, identityColor) ∈ law.supp) (hid : colorLift identityColor = 0) :
    Nonempty (SymmetricCollapse incl law target pointLift identityColor) := by
  have hR : Realizes law target incl pointLift (fun y => -pointLift y) colorLift := by
    rintro ⟨x, y, z⟩ hp
    simpa only [sub_eq_add_neg, onRow] using (hreal x y z ((Dist.mem_supp_iff_pmf_pos _ _).mpr hp)).symm
  obtain ⟨newLaw, newTarget, hsub, hagree, hr', hx, hy, hz, hback⟩ :=
    Saturation.exists_closed law target incl hi pointLift (fun y => -pointLift y) colorLift hR
  have hR' (x y z) (hs : (x, y, z) ∈ newLaw.supp) :
      pointLift x - pointLift y + colorLift z = incl (newTarget x y z) := by
    simpa only [sub_eq_add_neg, onRow] using (hr' (x, y, z) ((Dist.mem_supp_iff_pmf_pos _ _).mp hs)).symm
  have hf' (x y : P) : ∃ z, (x, y, z) ∈ newLaw.supp := (hf x y).imp (fun _ hs => hsub hs)
  have hoccur' (z : C) : ∃ x y, (x, y, z) ∈ newLaw.supp := by
    obtain ⟨x, y, hs⟩ := hoccur z
    exact ⟨x, y, hsub hs⟩
  obtain ⟨collapse⟩ := collapse_symmetric incl hi newLaw newTarget pointLift colorLift identityColor
    hR' hf' hoccur' (fun x => hsub (hd x)) hid
    (fun a b y z ha hb y' z' => hx a b y z y' z' ha hb)
    (fun x a b z ha hb x' z' => hy x z x' z' a b ha hb)
    (fun x y a b ha hb x' y' => hz x y x' y' a b ha hb)
  refine ⟨{
    game := collapse.game
    point := collapse.point
    color := collapse.color
    mapped := fun x y z hs => collapse.mapped x y z (hsub hs)
    mappedIdentity := collapse.mappedIdentity
    unit_unique := fun x y hs => collapse.unit_unique x y (hsub hs)
    projected := collapse.projected
    transfer := fun h => hback (collapse.transfer h)
    gap := ?_
    noInt := ?_}⟩
  · intro hgap
    apply collapse.gap
    apply lt_of_le_of_ne (gameVal_le_one _ _)
    intro hperfect
    obtain ⟨f, g, h, hw⟩ := (gameVal_eq_one_iff _ _).mp hperfect
    apply hgap.ne
    exact (gameVal_eq_one_iff _ _).mpr ⟨f, g, h, fun x y z hs =>
      (hw x y z (hsub hs)).trans (hagree x y z hs).symm⟩
  · intro hno
    exact collapse.noInt (fun f g h he => hno f g h (fun x y z hs => he x y z (hsub hs)))

end XOR3PR

namespace XOR3PR.BaseDifference

open XOR3PR

theorem Controls.to_decay {X Y Z U V W A B : Type*}
    [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
    [Fintype U] [Fintype V] [Fintype W] [DecidableEq U] [DecidableEq V] [DecidableEq W]
    [Fintype A] [DecidableEq A] [AddCommGroup A] [Fintype B] [DecidableEq B] [AddCommGroup B]
    {μ : Dist (X × Y × Z)} {target : X → Y → Z → A}
    {ν : Dist (U × V × W)} {other : U → V → W → B}
    (hc : Controls (repeatedValue μ target) (repeatedValue ν other))
    (hdec : StrategyDecay ν other) : StrategyDecay μ target := by
  obtain ⟨degree, factor, hdegree, hfactor, hcontrol⟩ := hc
  obtain ⟨rate, hrate, hrate1, hbound⟩ := hdec
  have hgeom (n : ℕ) : repeatedValue ν other n ≤ rate ^ n := by
    obtain ⟨first, second, third, hwin⟩ := gameVal_attained (Dist.pi3 ν n) (repT other n)
    rw [repeatedValue, ← hwin]
    exact hbound n first second third
  have hpower (n : ℕ) : repeatedValue μ target n ^ degree ≤ factor * rate ^ n :=
    (hcontrol n).trans (mul_le_mul_of_nonneg_left (hgeom n) hfactor.le)
  let rate' := rate ^ (1 / (degree : ℝ))
  have hpositive : 0 < (1 / (degree : ℝ)) := one_div_pos.mpr (Nat.cast_pos.mpr hdegree)
  refine ⟨rate', Real.rpow_pos_of_pos hrate _, Real.rpow_lt_one hrate.le hrate1 hpositive, ?_⟩
  intro n first second third
  apply (winProb_le_gameVal (Dist.pi3 μ n) (repT target n) first second third).trans
  exact gameVal_repetition_geometric_of_power_control μ target hdegree hrate hpower n

end XOR3PR.BaseDifference

namespace XOR3PR.DifferencePresentation

noncomputable section

open XOR3PR.Gadgets
open scoped Classical

variable {A E : Type} [AddCommGroup A] [Fintype A] [DecidableEq A] [AddCommGroup E]
    {incl : A →+ E} (G : DifferencePresentation incl)

local instance : Fintype G.Point := G.pointType
local instance : Fintype G.Color := G.colorType
local instance : DecidableEq G.Point := Classical.decEq _
local instance : DecidableEq G.Color := Classical.decEq _

def answerOf (incl : A →+ E) (e : E) : A :=
  if he : ∃ a, incl a = e then Classical.choose he else 0

theorem answerOf_eq {e : E} {a : A} (hi : Function.Injective incl) (he : incl a = e) :
    answerOf incl e = a := by
  have hex : ∃ b, incl b = e := ⟨a, he⟩
  rw [answerOf, dif_pos hex]
  exact hi (hex.choose_spec.trans he.symm)

def pairPointLift (pair : G.Point × G.Point) : E := G.pointLift pair.1 + G.pointLift pair.2

def pairColorLift (pair : G.Color × G.Color) : E := G.colorLift pair.1 + G.colorLift pair.2

def starTarget (x y : G.Point × G.Point) (z : G.Color × G.Color) : A :=
  answerOf incl (G.pairPointLift x - G.pairPointLift y + G.pairColorLift z)

theorem realized_row (row : G.Point × G.Point × G.Color) (hrow : 0 < G.law.pmf row) :
    G.pointLift row.1 - G.pointLift row.2.1 + G.colorLift row.2.2 = incl (onRow G.target row) := by
  exact G.realizes _ _ _ ((G.support _ _ _).mp ((Dist.mem_supp_iff_pmf_pos _ _).mpr hrow))

theorem star_lift_formula (center : G.Point × G.Point × G.Color)
    (leaves : Fin 3 → G.Point × G.Point × G.Color)
    (hc : 0 < G.law.pmf center)
    (hl : ∀ k, starKey k (leaves k) = starKey k center ∧ 0 < G.law.pmf (leaves k)) :
    let out := starOut (center, leaves)
    G.pairPointLift out.1 - G.pairPointLift out.2.1 + G.pairColorLift out.2.2 =
      incl (onRow G.target (leaves 0) + onRow G.target (leaves 1) + onRow G.target (leaves 2) -
        onRow G.target center) := by
  have hx : (leaves 0).1 = center.1 := by simpa [starKey] using (hl 0).1
  have hy : (leaves 1).2.1 = center.2.1 := by
    simpa [starKey, show (1 : Fin 3) ≠ 0 by decide] using (hl 1).1
  have hz : (leaves 2).2.2 = center.2.2 := by
    simpa [starKey, show (2 : Fin 3) ≠ 0 by decide, show (2 : Fin 3) ≠ 1 by decide] using (hl 2).1
  rw [map_sub, map_add, map_add, ← G.realized_row _ hc, ← G.realized_row _ (hl 0).2,
    ← G.realized_row _ (hl 1).2, ← G.realized_row _ (hl 2).2]
  dsimp [starOut, pairPointLift, pairColorLift]
  rw [hx, hy, hz]
  abel

theorem star_realizes (hi : Function.Injective incl) (x y : G.Point × G.Point) (z : G.Color × G.Color)
    (h : (x, y, z) ∈ (star G.law).supp) :
    G.pairPointLift x - G.pairPointLift y + G.pairColorLift z = incl (G.starTarget x y z) := by
  obtain ⟨center, leaves, hout, hc, hl⟩ := (star_mem_supp_iff _ _).mp h
  have he := G.star_lift_formula center leaves hc hl
  dsimp only at he
  rw [hout] at he
  rw [starTarget, answerOf_eq hi he.symm, he]

theorem star_value_control (hi : Function.Injective incl) :
    BaseDifference.Controls (BaseDifference.repeatedValue G.law G.target)
      (BaseDifference.repeatedValue (star G.law) G.starTarget) := by
  apply BaseDifference.Controls.of_gadget 3
  intro n
  apply star_transfer
  intro center leaves hc hl
  exact answerOf_eq hi (G.star_lift_formula center leaves hc hl).symm

theorem edge_pos (x y : G.Point) : 0 < G.law.pmf (x, y, G.table x y) :=
  (Dist.mem_supp_iff_pmf_pos _ _).mp ((G.support _ _ _).mpr rfl)

theorem star_product_support (first second third fourth : G.Point) :
    ((first, second), (third, fourth), (G.table second fourth, G.table first third)) ∈ (star G.law).supp := by
  let center := (second, third, G.table second third)
  let leaves : Fin 3 → G.Point × G.Point × G.Color :=
    ![(second, fourth, G.table second fourth), (first, third, G.table first third), center]
  refine (star_mem_supp_iff _ _).mpr ⟨center, leaves, ?_, G.edge_pos _ _, ?_⟩
  · rfl
  · intro k
    fin_cases k <;> exact ⟨rfl, G.edge_pos _ _⟩

theorem star_unit_support (first second third fourth : G.Point)
    (h : G.table fourth first = G.table second third) :
    ((first, second), (third, fourth), (G.unit, G.unit)) ∈ (star G.law).supp := by
  let center := (fourth, first, G.table fourth first)
  let leaves : Fin 3 → G.Point × G.Point × G.Color :=
    ![(fourth, fourth, G.unit), (first, first, G.unit), (second, third, G.table fourth first)]
  refine (star_mem_supp_iff _ _).mpr ⟨center, leaves, rfl, G.edge_pos _ _, ?_⟩
  intro k
  fin_cases k
  · refine ⟨rfl, ?_⟩
    change 0 < G.law.pmf (fourth, fourth, G.unit)
    rw [← G.diagonal fourth]
    exact G.edge_pos _ _
  · refine ⟨rfl, ?_⟩
    change 0 < G.law.pmf (first, first, G.unit)
    rw [← G.diagonal first]
    exact G.edge_pos _ _
  · refine ⟨rfl, ?_⟩
    change 0 < G.law.pmf (second, third, G.table fourth first)
    rw [h]
    exact G.edge_pos _ _

theorem exists_successor (hi : Function.Injective incl) : Nonempty G.Successor := by
  have hfull (x y : G.Point × G.Point) : ∃ z, (x, y, z) ∈ (star G.law).supp :=
    ⟨_, G.star_product_support x.1 x.2 y.1 y.2⟩
  have hoccur (z : G.Color × G.Color) : ∃ x y, (x, y, z) ∈ (star G.law).supp := by
    obtain ⟨⟨first, third⟩, hfirst⟩ := G.table_surj z.2
    obtain ⟨⟨second, fourth⟩, hsecond⟩ := G.table_surj z.1
    refine ⟨(first, second), (third, fourth), ?_⟩
    change G.table first third = z.2 at hfirst
    change G.table second fourth = z.1 at hsecond
    simpa only [hfirst, hsecond, Prod.eta] using G.star_product_support first second third fourth
  have hdiag (x : G.Point × G.Point) : (x, x, (G.unit, G.unit)) ∈ (star G.law).supp := by
    rcases x with ⟨first, second⟩
    exact G.star_unit_support first second first second rfl
  obtain ⟨collapse⟩ := saturate_and_collapse incl hi (star G.law) G.starTarget
    G.pairPointLift G.pairColorLift (G.unit, G.unit) (G.star_realizes hi) hfull hoccur hdiag
    (by simp [pairColorLift, G.unitLift])
  refine ⟨{
    next := collapse.game
    pair := fun x y => collapse.point (x, y)
    join := fun z w => collapse.color (w, z)
    product := fun _ _ _ _ => collapse.mapped _ _ _ (G.star_product_support ..)
    comm := ?_
    rewrite_pair := ?_
    projected_pair := fun x y => collapse.projected (x, y)
    transfer := fun hd => (G.star_value_control hi).to_decay (collapse.transfer hd) }⟩
  · intro x y
    apply collapse.unit_unique
    exact G.star_unit_support x y y x ((G.diagonal x).trans (G.diagonal y).symm)
  · intro first second third fourth he
    exact collapse.unit_unique _ _ (G.star_unit_support _ _ _ _ he)

end

end XOR3PR.DifferencePresentation

namespace XOR3PR

theorem symmetric_game_decay {P C A E : Type} [Fintype P] [Fintype C] [DecidableEq P] [DecidableEq C]
    [Fintype A] [DecidableEq A] [AddCommGroup A] [AddCommGroup E] [Finite E]
    (hAC : FreimanAssumption) (incl : A →+ E) (hi : Function.Injective incl)
    (law : Dist (P × P × C)) (target : P → P → C → A)
    (pointLift : P → E) (colorLift : C → E) (identityColor : C)
    (hreal : ∀ x y z, (x, y, z) ∈ law.supp → pointLift x - pointLift y + colorLift z = incl (target x y z))
    (hf : ∀ x y, ∃ z, (x, y, z) ∈ law.supp)
    (hoccur : ∀ z, ∃ x y, (x, y, z) ∈ law.supp)
    (hd : ∀ x, (x, x, identityColor) ∈ law.supp) (hid : colorLift identityColor = 0)
    (hgap : gameVal law target < 1) (hno : NoZEmbedding law) : StrategyDecay law target := by
  obtain ⟨collapse⟩ := saturate_and_collapse incl hi law target pointLift colorLift identityColor
    hreal hf hoccur hd hid
  obtain ⟨⟨x, y, z⟩, hpos⟩ := BaseDifference.exists_pos_pmf law
  exact collapse.transfer (collapse.game.decays_of_successors hAC hi (collapse.gap hgap)
    (collapse.noInt hno) (collapse.point x) (fun S => S.exists_successor hi))

end XOR3PR

namespace XOR3PR

noncomputable section

variable {X Y Z U V W A : Type*}
    [Fintype X] [Fintype Y] [Fintype Z] [Fintype U] [Fintype V] [Fintype W]
    [DecidableEq X] [DecidableEq Y] [DecidableEq Z] [DecidableEq U] [DecidableEq V] [DecidableEq W]
    [Fintype A] [DecidableEq A] [AddCommGroup A]

def relabelDist (μ : Dist (X × Y × Z)) (ex : X ≃ U) (ey : Y ≃ V) (ez : Z ≃ W) :
    Dist (U × V × W) := Gadgets.push μ (ex.prodCongr (ey.prodCongr ez))

def relabelTarget (t : X → Y → Z → A) (ex : X ≃ U) (ey : Y ≃ V) (ez : Z ≃ W) :
    U → V → W → A := fun u v w => t (ex.symm u) (ey.symm v) (ez.symm w)

theorem push_pmf_equiv {P Q : Type*} [Fintype P] [Fintype Q] [DecidableEq Q]
    (μ : Dist P) (key : P ≃ Q) (b : Q) : (Gadgets.push μ key).pmf b = μ.pmf (key.symm b) := by
  classical
  change (∑ a, if key a = b then μ.pmf a else 0) = _
  simp_rw [Equiv.apply_eq_iff_eq_symm_apply]
  simp

theorem relabel_support (μ : Dist (X × Y × Z)) (ex : X ≃ U) (ey : Y ≃ V) (ez : Z ≃ W)
    (x : X) (y : Y) (z : Z) :
    (ex x, ey y, ez z) ∈ (relabelDist μ ex ey ez).supp ↔ (x, y, z) ∈ μ.supp := by
  simp only [Dist.mem_supp_iff_pmf_pos, relabelDist, push_pmf_equiv]
  simp

theorem relabel_noZ (μ : Dist (X × Y × Z)) (ex : X ≃ U) (ey : Y ≃ V) (ez : Z ≃ W)
    (hno : NoZEmbedding μ) : NoZEmbedding (relabelDist μ ex ey ez) := by
  intro f g h hemb
  have horig : IsEmbedding μ (f ∘ ex) (g ∘ ey) (h ∘ ez) := by
    intro x y z hmem
    exact hemb _ _ _ ((relabel_support μ ex ey ez x y z).mpr hmem)
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩, ⟨c, hc⟩⟩ := hno _ _ _ horig
  refine ⟨⟨a, fun u => ?_⟩, ⟨b, fun v => ?_⟩, ⟨c, fun w => ?_⟩⟩
  · simpa using ha (ex.symm u)
  · simpa using hb (ey.symm v)
  · simpa using hc (ez.symm w)

theorem relabel_imperfect (μ : Dist (X × Y × Z)) (t : X → Y → Z → A)
    (ex : X ≃ U) (ey : Y ≃ V) (ez : Z ≃ W) (hgap : gameVal μ t < 1) :
    gameVal (relabelDist μ ex ey ez) (relabelTarget t ex ey ez) < 1 := by
  apply lt_of_le_of_ne (gameVal_le_one _ _)
  intro hperfect
  obtain ⟨f, g, h, hw⟩ := (gameVal_eq_one_iff _ _).mp hperfect
  have hw' : ∀ x y z, (x, y, z) ∈ μ.supp → (f ∘ ex) x + (g ∘ ey) y + (h ∘ ez) z = t x y z := by
    intro x y z hmem
    simpa [relabelTarget] using hw (ex x) (ey y) (ez z) ((relabel_support μ ex ey ez x y z).mpr hmem)
  exact hgap.ne ((gameVal_eq_one_iff _ _).mpr ⟨f ∘ ex, g ∘ ey, h ∘ ez, hw'⟩)

theorem StrategyDecay.of_relabel {μ : Dist (X × Y × Z)} {t : X → Y → Z → A}
    (ex : X ≃ U) (ey : Y ≃ V) (ez : Z ≃ W)
    (h : StrategyDecay (relabelDist μ ex ey ez) (relabelTarget t ex ey ez)) : StrategyDecay μ t := by
  apply h.of_local_maps ex.symm ey.symm ez.symm
  · rintro ⟨x, y, z⟩
    let back := ex.symm.prodCongr (ey.symm.prodCongr ez.symm)
    calc
      μ.pmf (x, y, z) = (Gadgets.push (relabelDist μ ex ey ez) back).pmf (x, y, z) := by
        rw [push_pmf_equiv, relabelDist, push_pmf_equiv]
        simp [back]
      _ = _ := Gadgets.push_pmf_sum_fiber (relabelDist μ ex ey ez)
        (fun row => (ex.symm row.1, ey.symm row.2.1, ez.symm row.2.2)) (x, y, z)
  · intros; rfl

end

end XOR3PR

namespace XOR3PR

noncomputable section

open BaseDifference

theorem realized_game_decay {X Y Z A E : Type}
    [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
    [Fintype A] [DecidableEq A] [AddCommGroup A] [AddCommGroup E] [Finite E]
    (hAC : FreimanAssumption) (μ : Dist (X × Y × Z)) (target : X → Y → Z → A)
    (incl : A →+ E) (hi : Function.Injective incl) (left : X → E) (middle : Y → E) (right : Z → E)
    (hreal : ∀ x y z, (x, y, z) ∈ μ.supp → left x + middle y + right z = incl (target x y z))
    (hgap : gameVal μ target < 1) (hno : NoZEmbedding μ) : StrategyDecay μ target := by
  have he : Gadgets.Realizes μ target incl left middle right := by
    rintro ⟨x, y, z⟩ hpos
    exact (hreal x y z ((Dist.mem_supp_iff_pmf_pos _ _).mpr hpos)).symm
  obtain ⟨seed, hcontrol⟩ := exists_difference_seed μ target incl hi left middle right he hno hgap
  have hseed : ∀ x y z, (x, y, z) ∈ seed.dist.supp →
      seed.α x - seed.α y + seed.γ z = incl (seed.target x y z) := by
    intro x y z hs
    simpa only [sub_eq_add_neg, Gadgets.onRow] using
      (seed.realizes (x, y, z) ((Dist.mem_supp_iff_pmf_pos _ _).mp hs)).symm
  have hfull (x y : seed.B) : ∃ z, (x, y, z) ∈ seed.dist.supp := by
    obtain ⟨z, hz⟩ := seed.pairFull x y
    exact ⟨z, (Dist.mem_supp_iff_pmf_pos _ _).mpr hz⟩
  have hdiag (x : seed.B) : (x, x, seed.identity) ∈ seed.dist.supp :=
    (Dist.mem_supp_iff_pmf_pos _ _).mpr (seed.diagonal x)
  have hoccur := (CyclicLift.questions_occur seed.dist seed.noZ).2.2
  exact hcontrol.to_decay (symmetric_game_decay hAC incl hi seed.dist seed.target seed.α seed.γ
    seed.identity hseed hfull hoccur hdiag seed.identityLabel seed.gap seed.noZ)

theorem small_xor_decay {X Y Z : Type} {A : Type*}
    [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
    [Fintype A] [DecidableEq A] [AddCommGroup A]
    (hAC : FreimanAssumption) (μ : Dist (X × Y × Z)) (target : X → Y → Z → A)
    (hgap : gameVal μ target < 1) (hno : NoZEmbedding μ) : StrategyDecay μ target := by
  obtain ⟨divisor, hd, projection, _, hliftGap, hliftNo, ⟨hi, hre⟩, hvalues⟩ :=
    CyclicLift.exists_finite_cyclic_lift μ target hgap hno
  letI : NeZero divisor := ⟨(Nat.zero_lt_of_lt hd).ne'⟩
  letI : NeZero (divisor * divisor) := ⟨mul_ne_zero (NeZero.ne _) (NeZero.ne _)⟩
  let projectedTarget := fun x y z => projection (target x y z)
  let liftedLaw := CyclicLift.cyclicDist μ projectedTarget
  let liftedTarget := CyclicLift.liftTarget (E := ZMod (divisor * divisor)) projectedTarget
  have hdec := realized_game_decay hAC liftedLaw liftedTarget (CyclicLift.cyclicInclusion divisor)
    hi Prod.snd Prod.snd Prod.snd hre hliftGap hliftNo
  apply Controls.to_decay _ hdec
  exact Controls.of_le hvalues

theorem bare_xor_decay {X Y Z A : Type*}
    [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
    [Fintype A] [DecidableEq A] [AddCommGroup A]
    (hAC : FreimanAssumption) (μ : Dist (X × Y × Z)) (target : X → Y → Z → A)
    (hgap : gameVal μ target < 1) (hno : NoZEmbedding μ) : StrategyDecay μ target := by
  let ex := Fintype.equivFin X
  let ey := Fintype.equivFin Y
  let ez := Fintype.equivFin Z
  exact StrategyDecay.of_relabel ex ey ez (small_xor_decay hAC (relabelDist μ ex ey ez)
    (relabelTarget target ex ey ez) (relabel_imperfect μ target ex ey ez hgap) (relabel_noZ μ ex ey ez hno))

end

end XOR3PR

namespace XOR3PR

variable {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
  [DecidableEq X] [DecidableEq Y] [DecidableEq Z]

/-- The main theorem, conditional on the packaged additive-combinatorics
inverse input `FreimanAssumption`: a 3-player XOR game of value `< 1`
whose question distribution has no `ℤ`-embeddings has exponentially
decaying parallel-repetition value. -/
theorem xor3_parallel_repetition
    (hAC : FreimanAssumption)
    {Ans : Type*} [Fintype Ans] [DecidableEq Ans] [AddCommGroup Ans]
    (μ : Dist (X × Y × Z)) (t : X → Y → Z → Ans)
    (hval : gameVal μ t < 1) (hnoZ : NoZEmbedding μ) :
    ∃ c : ℝ, 0 < c ∧ ∀ n : ℕ, 1 ≤ n →
      gameVal (Dist.pi3 μ n) (repT t n) ≤ 2 ^ (-c * (n : ℝ)) := by
  -- CHECKPOINT xor3_parallel_repetition BEGIN
  obtain ⟨rate, hrate, hb⟩ := (bare_xor_decay hAC μ t hval hnoZ).gameVal_exponential
  exact ⟨rate, hrate, fun n _ => hb n⟩
  -- CHECKPOINT xor3_parallel_repetition END

end XOR3PR
