/-
Self-contained statement layer for a theorem about error-correcting codes:
an exponential blocklength lower bound for linear 3-query locally
correctable codes, in its binary normal-form version.

The fixed part (everything above the end-of-fixed-part marker line) is the
definition layer the main theorem's statement needs: linear 3-LCCs in normal
form and the linear 2-LDC lower bound, which is packaged as a hypothesis.
Fidelity notes live in `tests/reference/`.
-/

import Mathlib

namespace LCCExpLB

open Finset

/-! ## Linear 3-LCCs in normal form -/

/-- A linear code `F₂ᵏ → F₂ⁿ` in normal form: systematic on the first `k`
coordinates, and for each coordinate `u` a 3-uniform hypergraph matching of
`d0` hyperedges giving the correction relations `x_u = ∑_{v ∈ C} x_v`
(the F₂ form of `x_C · x_u = 1`; over F₂ all coefficients are 1). -/
structure NormalFormCode (n k d0 : ℕ) (hkn : k ≤ n) where
  /-- The encoding map. -/
  enc : (Fin k → ZMod 2) →ₗ[ZMod 2] (Fin n → ZMod 2)
  /-- The code is systematic: coordinate `i ∈ [k]` of `ℒ(b)` is `b i`. -/
  systematic : ∀ (b : Fin k → ZMod 2) (i : Fin k), enc b (Fin.castLE hkn i) = b i
  /-- The query matchings. -/
  H : Fin n → Finset (Finset (Fin n))
  /-- Each matching has exactly `d0` hyperedges (the source text's `δn`). -/
  card_H : ∀ u, (H u).card = d0
  /-- Each matching is 3-uniform. -/
  uniform3 : ∀ u, ∀ C ∈ H u, C.card = 3
  /-- Each `H u` is a matching: hyperedges sharing a vertex coincide. -/
  matching : ∀ u, ∀ C₁ ∈ H u, ∀ C₂ ∈ H u, ∀ v, v ∈ C₁ → v ∈ C₂ → C₁ = C₂
  /-- The correction relations. -/
  corrects : ∀ (b : Fin k → ZMod 2) (u : Fin n), ∀ C ∈ H u,
    enc b u = ∑ v ∈ C, enc b v

/-! ## The linear 2-LDC lower bound, packaged as a hypothesis -/

/-- The linear 2-LDC lower bound in the F₂ form:
matchings `G_i` on `n' ≥ 1` vertices with `x_u + x_v = b_i` on every edge and
average size at least `δ' · n'` force `δ' k' ≤ 2 log₂ n'`. -/
def twoLDCLowerBoundProp : Prop :=
  ∀ (k' n' : ℕ) (ℒ' : (Fin k' → ZMod 2) →ₗ[ZMod 2] (Fin n' → ZMod 2))
    (G : Fin k' → Finset (Fin n' × Fin n')) (δ' : ℝ),
    (∀ i : Fin k', ∀ e ∈ G i, e.1 ≠ e.2) →
    (∀ i : Fin k', ∀ e₁ ∈ G i, ∀ e₂ ∈ G i,
      (e₁.1 = e₂.1 ∨ e₁.1 = e₂.2 ∨ e₁.2 = e₂.1 ∨ e₁.2 = e₂.2) → e₁ = e₂) →
    (∀ b : Fin k' → ZMod 2, ∀ i : Fin k', ∀ e ∈ G i, ℒ' b e.1 + ℒ' b e.2 = b i) →
    0 < k' →
    0 < n' →
    δ' * n' ≤ (1 / (k' : ℝ)) * ∑ i : Fin k', ((G i).card : ℝ) →
    δ' * k' ≤ 2 * Real.logb 2 n'

-- END OF FIXED PART — auxiliary definitions and lemmas may be added below,
-- but the fixed part above and the main-theorem statement must not be modified.

open Finset

theorem fbMatching_card_bound {n k d0 : ℕ} {hkn : k ≤ n}
    (L : NormalFormCode n k d0 hkn) (u : Fin n) : 3 * d0 ≤ n := by
  classical
  have hp : (L.H u : Set (Finset (Fin n))).PairwiseDisjoint id := by
    intro a ha b hb hn
    change Disjoint a b
    exact Finset.disjoint_left.mpr (fun v hva hvb => hn (L.matching u a ha b hb v hva hvb))
  have hcard : ((L.H u).biUnion id).card = 3 * d0 := by
    rw [Finset.card_biUnion hp]
    simp only [id_eq]
    rw [Finset.sum_congr rfl (fun s hs => L.uniform3 u s hs)]
    simp [L.card_H, Nat.mul_comm]
  rw [← hcard]
  simpa using Finset.card_le_univ ((L.H u).biUnion id)

def fbTripleSet {n : ℕ} (q : Fin 3 → Fin n) : Finset (Fin n) :=
  {q 0, q 1, q 2}

theorem fb_mem_fbTripleSet {n : ℕ} {q : Fin 3 → Fin n} (j : Fin 3) :
    q j ∈ fbTripleSet q := by
  fin_cases j <;> simp [fbTripleSet]

theorem fb_exists_triple_enum {n : ℕ} {s : Finset (Fin n)}
    (hs : s.card = 3) :
    ∃ q : Fin 3 → Fin n, Function.Injective q ∧ fbTripleSet q = s := by
  obtain ⟨a, b, c, hab, hac, hbc, rfl⟩ := Finset.card_eq_three.mp hs
  refine ⟨![a, b, c], ?_, ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all
  · rfl

structure FBMatchings (n d : ℕ) where
  edge : Fin n → Fin d → Fin 3 → Fin n
  injective_edge : ∀ u, Function.Injective (Function.uncurry (edge u))

theorem FBMatchings.edge_injective {n d : ℕ} (M : FBMatchings n d)
    (u : Fin n) (e : Fin d) : Function.Injective (M.edge u e) := by
  intro i j hij
  exact congrArg Prod.snd (M.injective_edge u (a₁ := (e,i)) (a₂ := (e,j)) hij)

theorem fb_select_indexed_triples {n k d0 d : ℕ} {hkn : k ≤ n}
    (L : NormalFormCode n k d0 hkn) (A : Fin n → Finset (Finset (Fin n)))
    (hA : ∀ u, A u ⊆ L.H u) (hc : ∀ u, (A u).card = d) :
    ∃ M : FBMatchings n d, ∀ u e, fbTripleSet (M.edge u e) ∈ A u := by
  classical
  let idx (u : Fin n) : Fin d ≃ ↥(A u) :=
    (Fintype.equivFinOfCardEq (by simpa using hc u)).symm
  have henum (u : Fin n) (e : Fin d) :
      ∃ q : Fin 3 → Fin n, Function.Injective q ∧ fbTripleSet q = (idx u e : Finset (Fin n)) :=
    fb_exists_triple_enum (L.uniform3 u _ (hA u (idx u e).property))
  choose q hqinj hqset using henum
  refine ⟨⟨q, ?_⟩, ?_⟩
  · intro u a b hab
    change q u a.1 a.2 = q u b.1 b.2 at hab
    have ha : q u a.1 a.2 ∈ (idx u a.1 : Finset (Fin n)) := by
      rw [← hqset u a.1]
      exact fb_mem_fbTripleSet a.2
    have hb : q u a.1 a.2 ∈ (idx u b.1 : Finset (Fin n)) := by
      rw [hab, ← hqset u b.1]
      exact fb_mem_fbTripleSet b.2
    have hs : (idx u a.1 : Finset (Fin n)) = idx u b.1 :=
      L.matching u _ (hA u (idx u a.1).property) _ (hA u (idx u b.1).property) _ ha hb
    have he : a.1 = b.1 := (idx u).injective (Subtype.ext hs)
    obtain ⟨e,i⟩ := a
    obtain ⟨f,j⟩ := b
    dsimp at he hab ⊢
    subst f
    rw [hqinj u e hab]
  · intro u e
    change fbTripleSet (q u e) ∈ A u
    rw [hqset u e]
    exact (idx u e).property

theorem fb_triple_sum {n : ℕ} {B : Type*} [AddCommMonoid B]
    (g : Fin n → B) {q : Fin 3 → Fin n} (hq : Function.Injective q) :
    (∑ v ∈ fbTripleSet q, g v) = g (q 0) + g (q 1) + g (q 2) := by
  have he (i j : Fin 3) (hij : i ≠ j) : q i ≠ q j := fun h => hij (hq h)
  have hx : q 0 ≠ q 1 := he 0 1 (by decide)
  have hy : q 0 ≠ q 2 := he 0 2 (by decide)
  have hz : q 1 ≠ q 2 := he 1 2 (by decide)
  simp [fbTripleSet, hx, hy, hz, add_assoc]

def fbRead {n k d0 : ℕ} {hkn : k ≤ n} (L : NormalFormCode n k d0 hkn)
    (u : Fin n) : (Fin k → ZMod 2) →ₗ[ZMod 2] ZMod 2 :=
  (LinearMap.proj u).comp L.enc

theorem fbRead_systematic {n k d0 : ℕ} {hkn : k ≤ n}
    (L : NormalFormCode n k d0 hkn) (i : Fin k) :
    fbRead L (Fin.castLE hkn i) = LinearMap.proj i := by
  apply LinearMap.ext
  intro b
  exact L.systematic b i

theorem fbRead_corrects {n k d0 : ℕ} {hkn : k ≤ n}
    (L : NormalFormCode n k d0 hkn) (u : Fin n) {s : Finset (Fin n)} (hs : s ∈ L.H u) :
    fbRead L u = ∑ v ∈ s, fbRead L v := by
  apply LinearMap.ext
  intro b
  simpa only [fbRead, LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.proj_apply] using
    L.corrects b u s hs

theorem fb_normalize_full {n k d0 : ℕ} {hkn : k ≤ n}
    (L : NormalFormCode n k d0 hkn) :
    ∃ a b next : Fin n → Fin d0 → Fin n,
      (∀ u, Function.Injective (a u)) ∧ (∀ u, Function.Injective (b u)) ∧
      (∀ u, Function.Injective (next u)) ∧ ∀ u e,
      fbRead L u + fbRead L (next u e) = fbRead L (a u e) + fbRead L (b u e) := by
  classical
  obtain ⟨M, hM⟩ := fb_select_indexed_triples L L.H (fun _ => Finset.Subset.refl _) L.card_H
  have hi (j : Fin 3) (u : Fin n) : Function.Injective (fun e => M.edge u e j) := by
    intro e f h
    exact congrArg Prod.fst (M.injective_edge u (a₁ := (e,j)) (a₂ := (f,j)) h)
  refine ⟨fun u e => M.edge u e 0, fun u e => M.edge u e 1, fun u e => M.edge u e 2,
    hi 0, hi 1, hi 2, ?_⟩
  intro u e
  rw [fbRead_corrects L u (hM u e), fb_triple_sum _ (M.edge_injective u e),
    add_assoc, ZModModule.add_self, add_zero]


theorem fb_code_degree_bounds {n k d0 : ℕ} {hkn : k ≤ n} {δ : ℝ}
    (L : NormalFormCode n k d0 hkn) (hn : 0 < n) (hδ : 0 < δ)
    (hd : δ * (n : ℝ) ≤ (d0 : ℝ)) : 0 < d0 ∧ d0 ≤ n := by
  have hnr : (0 : ℝ) < n := by exact_mod_cast hn
  have hdpos : (0 : ℝ) < d0 := (mul_pos hδ hnr).trans_le hd
  have hbound := fbMatching_card_bound L ⟨0, hn⟩
  exact ⟨by exact_mod_cast hdpos, by omega⟩

theorem fb_logb_ge_one {n : ℕ} (hn : 2 ≤ n) : 1 ≤ Real.logb 2 (n : ℝ) := by
  have hreal : (2 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  calc
    1 = Real.logb 2 2 := (Real.logb_self_eq_one (by norm_num : (1 : ℝ) < 2)).symm
    _ ≤ Real.logb 2 (n : ℝ) :=
      Real.logb_le_logb_of_le (by norm_num) (by norm_num) hreal

theorem fb_nat_log_le_logb {n : ℕ} (hn : 0 < n) :
    (Nat.log 2 n : ℝ) ≤ Real.logb 2 (n : ℝ) := by
  have hx : (2 : ℝ) ^ Nat.log 2 n ≤ (n : ℝ) := by
    exact_mod_cast Nat.pow_log_le_self 2 hn.ne'
  have h := Real.logb_le_logb_of_le (by norm_num : (1 : ℝ) < 2)
    (by positivity : (0 : ℝ) < 2 ^ Nat.log 2 n) hx
  simpa only [Real.logb_pow, Real.logb_self_eq_one (by norm_num : (1 : ℝ) < 2),
    mul_one] using h

theorem fb_log_succ_bounds {n : ℕ} (hn : 2 ≤ n) :
    Nat.log 2 n + 2 ≤ 4 * n ∧
    ((Nat.log 2 n + 2 : ℕ) : ℝ) ≤ 4 * Real.logb 2 (n : ℝ) := by
  constructor
  · have := Nat.log_le_self 2 n
    omega
  · push_cast
    have hlog := fb_nat_log_le_logb (show 0 < n from by omega)
    have h1 := fb_logb_ge_one hn
    linarith

theorem fb_lift_size_log_bound {n d r l m N : ℕ}
    (hn : 2 ≤ n) (hd : d ≤ n) (hl : l ≤ n ^ 8) (hm : m ≤ n ^ 12)
    (hr : r + 1 ≤ n ^ 3) (hNp : 0 < N) (hmp : 0 < m)
    (hN : N ≤ (r + 1) * n * d ^ r * l ^ r * n ^ (r * l)) :
    Real.logb 2 (2 * (N : ℝ) * (m : ℝ)) ≤
      ((17 + 9 * r + r * l : ℕ) : ℝ) * Real.logb 2 (n : ℝ) := by
  have hsize : 2 * N * m ≤ n ^ (17 + 9 * r + r * l) := by
    calc
      2 * N * m ≤ 2 * ((r + 1) * n * d ^ r * l ^ r * n ^ (r * l)) * m := by gcongr
      _ ≤ n ^ 1 * (n ^ 3 * n ^ 1 * n ^ r * (n ^ 8) ^ r * n ^ (r * l)) * n ^ 12 := by
        gcongr <;> simpa
      _ = n ^ (17 + 9 * r + r * l) := by
        simp only [← pow_mul, ← pow_add]
        congr 1
        ring
  have hsz : (2 : ℝ) * (N : ℝ) * (m : ℝ) ≤ (n : ℝ) ^ (17 + 9 * r + r * l) := by
    exact_mod_cast hsize
  calc
    _ ≤ Real.logb 2 ((n : ℝ) ^ (17 + 9 * r + r * l)) :=
      Real.logb_le_logb_of_le (by norm_num) (by positivity) hsz
    _ = _ := Real.logb_pow _ _ _

theorem fb_lift_parameter_bound {n d r l m N k : ℕ} {δ : ℝ}
    (hn : 2 ≤ n) (hd : 0 < d) (hdn : d ≤ n) (hδ : 0 < δ)
    (hδd : δ * (n : ℝ) ≤ (d : ℝ))
    (hrn : r + 1 ≤ 4 * n) (hrlog : ((r + 1 : ℕ) : ℝ) ≤ 4 * Real.logb 2 (n : ℝ))
    (hl : l ≤ 8 * (r + 1) * (n / d + 1))
    (hm : m ≤ 128 * (r + 1) * (n / d + 1))
    (hNp : 0 < N) (hmp : 0 < m)
    (hN : N ≤ (r + 1) * n * d ^ r * l ^ r * n ^ (r * l))
    (hk : (k : ℝ) ≤ 8 * (m : ℝ) * Real.logb 2 (2 * (N : ℝ) * (m : ℝ))) :
    (k : ℝ) ≤ 10000000 * (Real.logb 2 (n : ℝ)) ^ 8 / δ ^ 2 := by
  let L := Real.logb 2 (n : ℝ)
  let a := n / d + 1
  have hLn : 1 ≤ L := fb_logb_ge_one hn
  have hL0 : 0 ≤ L := by linarith
  have hL2 : L ≤ L ^ 2 := by nlinarith [mul_nonneg hL0 (sub_nonneg.mpr hLn)]
  have hL1 : 1 ≤ L ^ 2 := hLn.trans hL2
  have hL4 : L ^ 4 ≤ L ^ 8 := pow_le_pow_right₀ hLn (by decide)
  have hnr : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  have hdr : (0 : ℝ) < d := by exact_mod_cast hd
  have hdner : (d : ℝ) ≤ n := by exact_mod_cast hdn
  have hδ1 : δ ≤ 1 := by
    apply (le_of_mul_le_mul_right _ hnr)
    simpa using hδd.trans hdner
  have han : a ≤ 2 * n := by
    have h := Nat.div_le_self n d
    dsimp [a]
    omega
  have hn2 : (4 : ℕ) ≤ n ^ 2 := by
    calc
      4 = 2 ^ 2 := by rfl
      _ ≤ n ^ 2 := Nat.pow_le_pow_left hn 2
  have hrn3 : r + 1 ≤ n ^ 3 := by
    refine hrn.trans ?_
    rw [pow_succ]
    exact Nat.mul_le_mul_right n hn2
  have hl8 : l ≤ n ^ 8 := by
    calc
      _ ≤ 8 * (r + 1) * a := hl
      _ ≤ 8 * (4 * n) * (2 * n) := by gcongr
      _ = 64 * n ^ 2 := by ring
      _ ≤ n ^ 6 * n ^ 2 := by
        gcongr
        exact Nat.pow_le_pow_left hn 6
      _ = n ^ 8 := by rw [← pow_add]
  have hm12 : m ≤ n ^ 12 := by
    calc
      _ ≤ 128 * (r + 1) * a := hm
      _ ≤ 128 * (4 * n) * (2 * n) := by gcongr
      _ = 1024 * n ^ 2 := by ring
      _ ≤ n ^ 10 * n ^ 2 := by
        gcongr
        exact Nat.pow_le_pow_left hn 10
      _ = n ^ 12 := by rw [← pow_add]
  have hdl : ((n / d : ℕ) : ℝ) * (d : ℝ) ≤ n := by
    exact_mod_cast Nat.div_mul_le_self n d
  have hδa : (a : ℝ) * δ ≤ 2 := by
    have haux : ((n / d : ℕ) : ℝ) * δ ≤ 1 := by
      have hnonneg : 0 ≤ ((n / d : ℕ) : ℝ) := by positivity
      apply (le_of_mul_le_mul_right _ hnr)
      calc
        ((n / d : ℕ) : ℝ) * δ * (n : ℝ) =
            ((n / d : ℕ) : ℝ) * (δ * (n : ℝ)) := by ring
        _ ≤ ((n / d : ℕ) : ℝ) * (d : ℝ) := mul_le_mul_of_nonneg_left hδd hnonneg
        _ ≤ n := hdl
        _ = 1 * (n : ℝ) := (one_mul _).symm
    change ((n / d + 1 : ℕ) : ℝ) * δ ≤ 2
    push_cast
    linarith [haux, hδ1]
  have hδl : (l : ℝ) * δ ≤ 64 * L := by
    have hlr : (l : ℝ) ≤ 8 * ((r + 1 : ℕ) : ℝ) * (a : ℝ) := by exact_mod_cast hl
    calc
      _ ≤ 8 * ((r + 1 : ℕ) : ℝ) * (a : ℝ) * δ := mul_le_mul_of_nonneg_right hlr hδ.le
      _ = 8 * ((r + 1 : ℕ) : ℝ) * ((a : ℝ) * δ) := by ring
      _ ≤ 8 * (4 * L) * 2 := by gcongr
      _ = _ := by ring
  have hδm : (m : ℝ) * δ ≤ 1024 * L := by
    have hmr : (m : ℝ) ≤ 128 * ((r + 1 : ℕ) : ℝ) * (a : ℝ) := by exact_mod_cast hm
    calc
      _ ≤ 128 * ((r + 1 : ℕ) : ℝ) * (a : ℝ) * δ := mul_le_mul_of_nonneg_right hmr hδ.le
      _ = 128 * ((r + 1 : ℕ) : ℝ) * ((a : ℝ) * δ) := by ring
      _ ≤ 128 * (4 * L) * 2 := by gcongr
      _ = _ := by ring
  have hr4 : (r : ℝ) ≤ 4 * L := by
    have hle : (r : ℝ) ≤ ((r + 1 : ℕ) : ℝ) := by norm_num
    exact hle.trans hrlog
  have hlog := fb_lift_size_log_bound hn hdn hl8 hm12 hrn3 hNp hmp hN
  let Λ := Real.logb 2 (2 * (N : ℝ) * (m : ℝ))
  have hΛδ : Λ * δ ≤ 309 * L ^ 3 := by
    have A : (17 + 9 * (r : ℝ) + (r : ℝ) * (l : ℝ)) * δ ≤ 309 * L ^ 2 := by
      calc
        _ = 17 * δ + 9 * (r : ℝ) * δ + (r : ℝ) * ((l : ℝ) * δ) := by ring
        _ ≤ 17 * 1 + 9 * (4 * L) * 1 + (4 * L) * (64 * L) := by gcongr
        _ ≤ _ := by nlinarith
    calc
      Λ * δ ≤ ((17 + 9 * r + r * l : ℕ) : ℝ) * L * δ :=
        mul_le_mul_of_nonneg_right hlog hδ.le
      _ = ((17 + 9 * (r : ℝ) + (r : ℝ) * (l : ℝ)) * δ) * L := by push_cast; ring
      _ ≤ (309 * L ^ 2) * L := mul_le_mul_of_nonneg_right A hL0
      _ = _ := by ring
  have hΛ : 0 ≤ Λ := Real.logb_nonneg (by norm_num) (by
    have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast (show 1 ≤ N by omega)
    have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast (show 1 ≤ m by omega)
    calc
      (1 : ℝ) ≤ 2 * 1 * 1 := by norm_num
      _ ≤ _ := by gcongr)
  apply (le_div_iff₀ (sq_pos_of_pos hδ)).2
  calc
    (k : ℝ) * δ ^ 2 ≤ (8 * (m : ℝ) * Λ) * δ ^ 2 :=
      mul_le_mul_of_nonneg_right hk (sq_nonneg δ)
    _ = 8 * ((m : ℝ) * δ) * (Λ * δ) := by ring
    _ ≤ 8 * (1024 * L) * (309 * L ^ 3) := by gcongr
    _ = (8 * 1024 * 309) * L ^ 4 := by ring
    _ ≤ 10000000 * L ^ 8 := by gcongr <;> norm_num


theorem fb_nat_div_succ_ratio {n d : ℕ} (hd : 0 < d) :
    (n : ℝ) / (d : ℝ) ≤ ((n / d + 1 : ℕ) : ℝ) := by
  have hdr : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
  apply (div_le_iff₀ hdr).2
  have h : n ≤ (n / d + 1) * d := by simpa [Nat.add_mul] using (Nat.lt_div_mul_add (a := n) hd).le
  exact_mod_cast h

theorem fb_rho_bound {n d r l : ℕ} (hd : 0 < d)
    (hl : l = 8 * (r + 1) * (n / d + 1)) :
    (n : ℝ) / ((l : ℝ) * (d : ℝ)) ≤ 1 / (8 * ((r + 1 : ℕ) : ℝ)) := by
  have hlpos : 0 < l := by rw [hl]; positivity
  have hlreal : (0 : ℝ) < (l : ℝ) := by exact_mod_cast hlpos
  have hdreal : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
  apply (div_le_div_iff₀ (mul_pos hlreal hdreal) (by positivity)).2
  have h := fb_nat_div_succ_ratio (n := n) hd
  rw [div_le_iff₀ hdreal] at h
  have hlcast : (l : ℝ) = 8 * ((r + 1 : ℕ) : ℝ) * ((n / d + 1 : ℕ) : ℝ) := by
    exact_mod_cast hl
  rw [hlcast, one_mul]
  calc
    _ = 8 * ((r + 1 : ℕ) : ℝ) * (n : ℝ) := by ring
    _ ≤ 8 * ((r + 1 : ℕ) : ℝ) * (((n / d + 1 : ℕ) : ℝ) * (d : ℝ)) := by gcongr
    _ = _ := by ring

theorem fb_first_moment_factor {r : ℕ} {ρ : ℝ} (hρ : 0 ≤ ρ)
    (hr : ρ ≤ 1 / (8 * ((r + 1 : ℕ) : ℝ))) : (1 + ρ) ^ r ≤ 2 := by
  have hrPos : (0 : ℝ) < 8 * ((r + 1 : ℕ) : ℝ) := by positivity
  rw [le_div_iff₀ hrPos] at hr
  push_cast at hr
  have hrnonneg : 0 ≤ (r : ℝ) := by positivity
  have hρr : (r : ℝ) * ρ ≤ 1 / 8 := by nlinarith
  have hρ1 : ρ ≤ 1 / 8 := by nlinarith [mul_nonneg hrnonneg hρ]
  have hsm : 0 ≤ 1 - ρ := by linarith
  have hbern : 1 - (r : ℝ) * ρ ≤ (1 - ρ) ^ r := by
    simpa only [sub_eq_add_neg, mul_neg] using
      one_add_mul_le_pow (a := -ρ) (by linarith : -2 ≤ -ρ) r
  have hlow : 1 / 2 ≤ (1 - ρ) ^ r := by linarith
  have hup : (1 + ρ) ^ r * (1 - ρ) ^ r ≤ 1 := by
    rw [← mul_pow]
    have hmul : (1 + ρ) * (1 - ρ) ≤ 1 := by nlinarith
    simpa using pow_le_pow_left₀ (mul_nonneg (by linarith) hsm) hmul r
  have hpow : 0 ≤ (1 + ρ) ^ r := pow_nonneg (by linarith) _
  linarith [mul_le_mul_of_nonneg_left hlow hpow]

theorem fb_collision_tail_bound {n r : ℕ} {ρ : ℝ} (hnr : n ≤ 2 ^ r) (hρ : 0 ≤ ρ)
    (hr : ρ ≤ 1 / (8 * ((r + 1 : ℕ) : ℝ))) : (n : ℝ) * ρ ^ r ≤ 1 := by
  have h1 : (1 : ℝ) ≤ ((r + 1 : ℕ) : ℝ) := by exact_mod_cast (show 1 ≤ r + 1 by omega)
  have hρ2 : ρ ≤ 1 / 2 := hr.trans <|
    div_le_div_of_nonneg_left (by norm_num) (by norm_num) (by linarith)
  have hcast : (n : ℝ) ≤ 2 ^ r := by exact_mod_cast hnr
  calc
    _ ≤ (2 : ℝ) ^ r * (1 / 2) ^ r :=
      mul_le_mul hcast (pow_le_pow_left₀ hρ hρ2 r) (pow_nonneg hρ _) (by positivity)
    _ = _ := by rw [← mul_pow]; norm_num

theorem fb_second_moment_factor {n d r : ℕ} {ρ : ℝ} (hd : 0 < d) (hnr : n ≤ 2 ^ r)
    (hρ : 0 ≤ ρ) (hr : ρ ≤ 1 / (8 * ((r + 1 : ℕ) : ℝ))) :
    2 * ((r + 1 : ℕ) : ℝ) * ((n : ℝ) / (d : ℝ)) +
        ((r + 1 : ℕ) : ℝ) * (n : ℝ) * ρ ^ r ≤
      3 * ((r + 1 : ℕ) : ℝ) * ((n / d + 1 : ℕ) : ℝ) := by
  have hA : (1 : ℝ) ≤ ((n / d + 1 : ℕ) : ℝ) := by
    exact_mod_cast (Nat.succ_le_succ (Nat.zero_le (n / d)))
  have hdiv := fb_nat_div_succ_ratio (n := n) hd
  have hstep := fb_collision_tail_bound hnr hρ hr
  calc
    _ = 2 * ((r + 1 : ℕ) : ℝ) * ((n : ℝ) / (d : ℝ)) +
      ((r + 1 : ℕ) : ℝ) * ((n : ℝ) * ρ ^ r) := by ring
    _ ≤ 2 * ((r + 1 : ℕ) : ℝ) * ((n / d + 1 : ℕ) : ℝ) +
      ((r + 1 : ℕ) : ℝ) * ((n / d + 1 : ℕ) : ℝ) := by gcongr; exact hstep.trans hA
    _ = _ := by ring


theorem fb_chain_parameters {n d : ℕ} (hn : 2 ≤ n) (hd : 0 < d) :
    let r := Nat.clog 2 n
    let l := 8 * (r + 1) * (n / d + 1)
    let m := 32 * (r + 1) * (n / d + 1)
    let ρ := (n : ℝ) / ((l : ℝ) * (d : ℝ))
    0 < r ∧ 0 < l ∧ 0 < m ∧ r + 1 ≤ 4 * n ∧
    ((r + 1 : ℕ) : ℝ) ≤ 4 * Real.logb 2 (n : ℝ) ∧
    0 ≤ ρ ∧ ρ ≤ 1 / (8 * ((r + 1 : ℕ) : ℝ)) ∧
    (1 + ρ) ^ r ≤ (m : ℝ) / 4 ∧
    ((r + 1 : ℕ) : ℝ) * (2 * ((n : ℝ) / (d : ℝ)) + (n : ℝ) * ρ ^ r) ≤ (m : ℝ) / 4 := by
  intro r l m ρ
  have hrpos : 0 < r := Nat.clog_pos (by decide) (by omega)
  have hlpos : 0 < l := by dsimp [l]; positivity
  have hmpos : 0 < m := by dsimp [m]; positivity
  have hc : r ≤ Nat.log 2 n + 1 := Nat.clog_le_of_le_pow (Nat.lt_pow_succ_log_self (by decide) n).le
  have hcn : r + 1 ≤ Nat.log 2 n + 2 := by omega
  obtain ⟨hrn, hrl⟩ := fb_log_succ_bounds hn
  have hrc : ((r + 1 : ℕ) : ℝ) ≤ ((Nat.log 2 n + 2 : ℕ) : ℝ) := by exact_mod_cast hcn
  have hρ0 : 0 ≤ ρ := by dsimp [ρ]; positivity
  have hρ := fb_rho_bound (n := n) (r := r) (l := l) hd rfl
  refine ⟨hrpos, hlpos, hmpos, hcn.trans hrn, hrc.trans hrl, hρ0, hρ, ?_, ?_⟩
  all_goals
    have hs : (1 : ℝ) ≤ ((r + 1 : ℕ) : ℝ) := by exact_mod_cast (show 1 ≤ r + 1 by omega)
    have ha : (1 : ℝ) ≤ ((n / d + 1 : ℕ) : ℝ) := by exact_mod_cast (Nat.succ_le_succ (Nat.zero_le (n / d)))
    have hmcast : (m : ℝ) / 4 = 8 * (((r + 1 : ℕ) : ℝ) * ((n / d + 1 : ℕ) : ℝ)) := by
      dsimp [m]
      push_cast
      ring
  · refine (fb_first_moment_factor hρ0 hρ).trans ?_
    rw [hmcast]
    linarith [one_le_mul_of_one_le_of_one_le hs ha]
  · have hnr : n ≤ 2 ^ r := Nat.le_pow_clog (by decide) n
    calc
      _ = 2 * ((r + 1 : ℕ) : ℝ) * ((n : ℝ) / (d : ℝ)) +
        ((r + 1 : ℕ) : ℝ) * (n : ℝ) * ρ ^ r := by ring
      _ ≤ 3 * ((r + 1 : ℕ) : ℝ) * ((n / d + 1 : ℕ) : ℝ) := fb_second_moment_factor hd hnr hρ0 hρ
      _ ≤ _ := by
        rw [hmcast]
        nlinarith [mul_nonneg (show 0 ≤ ((r + 1 : ℕ) : ℝ) by positivity)
          (show 0 ≤ ((n / d + 1 : ℕ) : ℝ) by positivity)]

end LCCExpLB

namespace LCCExpLB.ChainMoments

open Finset
open scoped BigOperators

noncomputable section

variable {V D A : Type*} [Fintype V] [Fintype D] [Fintype A]
variable [DecidableEq V] [Nonempty V] [Nonempty D] [Nonempty A]

/-- The path terminal density, relative to uniform layers and counting terminals. -/
def P (score : V → A → ℝ) (side next : V → D → V) :
    (r : ℕ) → V → (Fin r → A) → V → ℝ
  | 0, u, _, t => if u = t then 1 else 0
  | r + 1, u, layers, t =>
      𝔼 e : D, score (side u e) (layers 0) * P score side next r (next u e) (Fin.tail layers) t

def F (score : V → A → ℝ) (side next : V → D → V)
    (r : ℕ) (layers : Fin r → A) (t : V) : ℝ :=
  𝔼 u : V, P score side next r u layers t

def L (score : V → A → ℝ) (side next : V → D → V)
    (r : ℕ) (u : V) (layers : Fin r → A) : ℝ :=
  ∑ t : V, P score side next r u layers t

/-- The uniform mixture of suffix densities with lengths from `0` to `r - 1`,
with one additional component that takes a uniform terminal. -/
def R (score : V → A → ℝ) (side next : V → D → V) :
    (r : ℕ) → (Fin r → A) → V → ℝ
  | 0, _, _ => (Fintype.card V : ℝ)⁻¹
  | r + 1, layers, t =>
      (F score side next r (Fin.tail layers) t +
        (r + 1 : ℝ) * R score side next r (Fin.tail layers) t) / (r + 2 : ℝ)

variable (score : V → A → ℝ) (side next : V → D → V)

@[simp] theorem P_zero (u t : V) (layers : Fin 0 → A) :
    P score side next 0 u layers t = if u = t then 1 else 0 := rfl

@[simp] theorem P_succ (r : ℕ) (u t : V) (layers : Fin (r + 1) → A) :
    P score side next (r + 1) u layers t =
      𝔼 e : D, score (side u e) (layers 0) * P score side next r (next u e) (Fin.tail layers) t := rfl

@[simp] theorem R_zero (t : V) (layers : Fin 0 → A) :
    R score side next 0 layers t = (Fintype.card V : ℝ)⁻¹ := rfl

@[simp] theorem R_succ (r : ℕ) (t : V) (layers : Fin (r + 1) → A) :
    R score side next (r + 1) layers t =
      (F score side next r (Fin.tail layers) t +
        (r + 1 : ℝ) * R score side next r (Fin.tail layers) t) / (r + 2 : ℝ) := rfl

private theorem expect_congr_univ {X : Type*} [Fintype X] {f g : X → ℝ}
    (h : ∀ x, f x = g x) : (𝔼 x, f x) = 𝔼 x, g x :=
  Finset.expect_congr rfl fun x _ => h x

private theorem expect_mono_univ {X : Type*} [Fintype X] {f g : X → ℝ}
    (h : ∀ x, f x ≤ g x) : (𝔼 x, f x) ≤ 𝔼 x, g x :=
  Finset.expect_le_expect fun x _ => h x

private theorem expect_nonneg_univ {X : Type*} [Fintype X] {f : X → ℝ}
    (h : ∀ x, 0 ≤ f x) : 0 ≤ (𝔼 x, f x) :=
  Finset.expect_nonneg fun x _ => h x

private theorem expect_comm_univ {X Y : Type*} [Fintype X] [Fintype Y]
    (f : X → Y → ℝ) : (𝔼 x, 𝔼 y, f x y) = 𝔼 y, 𝔼 x, f x y :=
  Finset.expect_comm _ _ f

/-- Integrate the first layer separately from the remaining layers. -/
theorem expect_layers_succ {r : ℕ} (f : (Fin (r + 1) → A) → ℝ) :
    (𝔼 layers, f layers) = 𝔼 tail : Fin r → A, 𝔼 a : A, f (Fin.cons a tail) := by
  let e : A × (Fin r → A) ≃ (Fin (r + 1) → A) := Fin.consEquiv (fun _ => A)
  calc
    (𝔼 layers, f layers) = 𝔼 w : A × (Fin r → A), f (Fin.cons w.1 w.2) := by
      symm
      exact Fintype.expect_equiv e _ _ fun _ => rfl
    _ = 𝔼 a : A, 𝔼 tail : Fin r → A, f (Fin.cons a tail) := by
      rw [← Finset.univ_product_univ]
      exact Finset.expect_product _ _ (fun w => f (Fin.cons w.1 w.2))
    _ = 𝔼 tail : Fin r → A, 𝔼 a : A, f (Fin.cons a tail) := expect_comm_univ _

theorem L_def (r : ℕ) (u : V) (layers : Fin r → A) :
    L score side next r u layers = ∑ t : V, P score side next r u layers t := rfl

@[simp] theorem L_zero (u : V) (layers : Fin 0 → A) :
    L score side next 0 u layers = 1 := by
  classical
  simp [L, P_zero]

@[simp] theorem L_succ (r : ℕ) (u : V) (layers : Fin (r + 1) → A) :
    L score side next (r + 1) u layers =
      𝔼 e : D, score (side u e) (layers 0) * L score side next r (next u e) (Fin.tail layers) := by
  simp only [L, P_succ, Finset.mul_sum, Finset.expect_sum_comm]

variable (hscore : ∀ u a, 0 ≤ score u a)

include hscore in
theorem P_nonneg (r : ℕ) (u t : V) (layers : Fin r → A) :
    0 ≤ P score side next r u layers t := by
  induction r generalizing u with
  | zero => simp [P]; split <;> norm_num
  | succ r ih =>
    exact expect_nonneg_univ fun e => mul_nonneg (hscore _ _) (ih _ _)

include hscore in
theorem L_nonneg (r : ℕ) (u : V) (layers : Fin r → A) :
    0 ≤ L score side next r u layers :=
  Finset.sum_nonneg fun _ _ => P_nonneg score side next hscore r u _ layers

include hscore in
theorem F_nonneg (r : ℕ) (t : V) (layers : Fin r → A) :
    0 ≤ F score side next r layers t :=
  expect_nonneg_univ fun u => P_nonneg score side next hscore r u t layers

include hscore in
theorem R_pos (r : ℕ) (t : V) (layers : Fin r → A) :
    0 < R score side next r layers t := by
  induction r with
  | zero => simp only [R_zero]; positivity
  | succ r ih =>
    rw [R_succ]
    have hF := F_nonneg score side next hscore r t (Fin.tail layers)
    have hR := ih (Fin.tail layers)
    positivity

variable (hmean : ∀ u, (𝔼 a : A, score u a) = 1)

include hmean in
theorem L_mass (r : ℕ) (u : V) : (𝔼 layers, L score side next r u layers) = 1 := by
  induction r generalizing u with
  | zero => simp only [L_zero, Fintype.expect_const]
  | succ r ih =>
    rw [expect_layers_succ]
    simp only [L_succ, Fin.cons_zero, Fin.tail_cons]
    simp_rw [expect_comm_univ (fun a e => score (side u e) a *
      L score side next r (next u e) _), ← Finset.expect_mul, hmean, one_mul]
    rw [expect_comm_univ]
    simp_rw [ih]
    exact Fintype.expect_const _

private theorem expect_three_swap {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (f : X → Y → Z → ℝ) :
    (𝔼 x, 𝔼 y, 𝔼 z, f x y z) = 𝔼 y, 𝔼 z, 𝔼 x, f x y z := by
  rw [expect_comm_univ]
  exact expect_congr_univ fun y => expect_comm_univ (fun x z => f x y z)

private theorem two_score_step (γ : ℝ)
    (hpair : ∀ x y : V,
      (𝔼 a : A, score x a * score y a) ≤ 1 + γ * (if x = y then 1 else 0))
    (u v : V) (x y : D → ℝ) (hx : ∀ e, 0 ≤ x e) (hy : ∀ e, 0 ≤ y e) :
    (𝔼 a : A, (𝔼 e : D, score (side u e) a * x e) * (𝔼 f : D, score (side v f) a * y f)) ≤
      (𝔼 e, x e) * (𝔼 f, y f) +
        γ * (𝔼 e, 𝔼 f, if side u e = side v f then x e * y f else 0) := by
  calc
    _ = 𝔼 e : D, 𝔼 f : D, (𝔼 a : A, score (side u e) a * score (side v f) a) * (x e * y f) := by
      simp_rw [Fintype.expect_mul_expect]
      rw [expect_three_swap]
      refine expect_congr_univ fun e => expect_congr_univ fun f => ?_
      rw [Finset.expect_mul]
      exact expect_congr_univ fun _ => by ring
    _ ≤ 𝔼 e : D, 𝔼 f : D,
        (1 + γ * (if side u e = side v f then 1 else 0)) * (x e * y f) := by
      refine expect_mono_univ fun e => expect_mono_univ fun f => ?_
      exact mul_le_mul_of_nonneg_right (hpair _ _) (mul_nonneg (hx e) (hy f))
    _ = _ := by
      rw [Fintype.expect_mul_expect, Finset.mul_expect]
      simp_rw [Finset.mul_expect, ← Finset.expect_add_distrib]
      refine expect_congr_univ fun e => expect_congr_univ fun f => ?_
      split <;> simp_all [add_mul]

private theorem expect_shared_le (hside : ∀ u, Function.Injective (side u))
    (u v : V) (g : D → D → ℝ) (B : ℝ) (hB : 0 ≤ B) (hg : ∀ e f, g e f ≤ B) :
    (𝔼 e : D, 𝔼 f : D, if side u e = side v f then g e f else 0) ≤ B / Fintype.card D := by
  apply Finset.expect_le Finset.univ_nonempty
  intro e _
  calc
    _ ≤ 𝔼 f : D, if side u e = side v f then B else 0 :=
      expect_mono_univ fun f => by split <;> simp_all
    _ ≤ _ := by
      rw [Fintype.expect_eq_sum_div_card]
      apply div_le_div_of_nonneg_right _ (by positivity)
      by_cases h : ∃ f, side u e = side v f
      · obtain ⟨f, hf⟩ := h
        rw [Finset.sum_eq_single f]
        · simp [hf]
        · intro f' _ hne
          have hne' : side u e ≠ side v f' := fun h' => hne (hside v (h'.symm.trans hf))
          simp [hne']
        · simp
      · have hn (f : D) : side u e ≠ side v f := fun hf => h ⟨f, hf⟩
        simpa [hn] using hB

private theorem next_expect_le (hnext : ∀ u, Function.Injective (next u))
    (u : V) (x : V → ℝ) (hx : ∀ v, 0 ≤ x v) :
    (𝔼 e : D, x (next u e)) ≤ (Fintype.card V : ℝ) / Fintype.card D * (𝔼 v : V, x v) := by
  classical
  simp only [Fintype.expect_eq_sum_div_card]
  have hn : (Fintype.card V : ℝ) ≠ 0 := by positivity
  calc
    _ ≤ (∑ v : V, x v) / Fintype.card D := by
      apply div_le_div_of_nonneg_right _ (by positivity)
      have h := Finset.sum_image (s := (Finset.univ : Finset D))
        (f := x) (fun e _ f _ h => hnext u h)
      rw [← h]
      exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun v _ _ => hx v
    _ = _ := by field_simp

private theorem expect_three_mask {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (f : X → Y → Z → ℝ) (m : Y → Z → Prop) [∀ y z, Decidable (m y z)] :
    (𝔼 x, 𝔼 y, 𝔼 z, if m y z then f x y z else 0) =
      𝔼 y, 𝔼 z, if m y z then (𝔼 x, f x y z) else 0 := by
  rw [expect_three_swap]
  refine expect_congr_univ fun y => expect_congr_univ fun z => ?_
  by_cases h : m y z <;> simp [h]

variable (γ : ℝ) (hγ : 0 ≤ γ)
variable (hpair : ∀ x y : V,
  (𝔼 a : A, score x a * score y a) ≤ 1 + γ * (if x = y then 1 else 0))
variable (hside : ∀ u, Function.Injective (side u))

include hscore hγ hpair hside in
theorem L_moment (r : ℕ) (u v : V) :
    (𝔼 layers, L score side next r u layers * L score side next r v layers) ≤
      (1 + γ / Fintype.card D) ^ r := by
  induction r generalizing u v with
  | zero => simp
  | succ r ih =>
    let B : ℝ := (1 + γ / Fintype.card D) ^ r
    have hB : 0 ≤ B := by dsimp [B]; positivity
    rw [expect_layers_succ]
    calc
      _ ≤ 𝔼 layers : Fin r → A,
          ((𝔼 e : D, 𝔼 f : D,
            L score side next r (next u e) layers * L score side next r (next v f) layers) +
          γ * (𝔼 e : D, 𝔼 f : D,
            if side u e = side v f then
              L score side next r (next u e) layers * L score side next r (next v f) layers else 0)) := by
        apply expect_mono_univ
        intro layers
        simp only [L_succ, Fin.cons_zero, Fin.tail_cons]
        rw [← Fintype.expect_mul_expect]
        exact two_score_step score side γ hpair u v _ _
          (fun _ => L_nonneg score side next hscore r _ layers)
          (fun _ => L_nonneg score side next hscore r _ layers)
      _ ≤ B + γ * (B / Fintype.card D) := by
        rw [Finset.expect_add_distrib, ← Finset.mul_expect, expect_three_swap, expect_three_mask]
        apply add_le_add
        · exact Finset.expect_le Finset.univ_nonempty fun e _ =>
            Finset.expect_le Finset.univ_nonempty fun f _ => ih (next u e) (next v f)
        · exact mul_le_mul_of_nonneg_left
            (expect_shared_le side hside u v _ B hB fun e f => ih (next u e) (next v f)) hγ
      _ = _ := by rw [pow_succ]; dsimp [B]; ring


/-- The mixed moment of two path terminal densities with the suffix-mixture reference. -/
def M (r : ℕ) (u v : V) : ℝ :=
  𝔼 layers, ∑ t : V,
    P score side next r u layers t * P score side next r v layers t / R score side next r layers t

private theorem expect_sum_mask {X T Y Z : Type*}
    [Fintype X] [Fintype T] [Fintype Y] [Fintype Z]
    (f : X → T → Y → Z → ℝ) (m : Y → Z → Prop) [∀ y z, Decidable (m y z)] :
    (𝔼 x, ∑ t, 𝔼 y, 𝔼 z, if m y z then f x t y z else 0) =
      𝔼 y, 𝔼 z, if m y z then (𝔼 x, ∑ t, f x t y z) else 0 := by
  calc
    _ = 𝔼 x, 𝔼 y, 𝔼 z, ∑ t, if m y z then f x t y z else 0 := by
      simp_rw [Finset.expect_sum_comm]
    _ = 𝔼 x, 𝔼 y, 𝔼 z, if m y z then (∑ t, f x t y z) else 0 := by
      refine expect_congr_univ fun x => expect_congr_univ fun y => expect_congr_univ fun z => ?_
      by_cases h : m y z <;> simp [h]
    _ = _ := expect_three_mask _ _

private theorem M_zero_le (u v : V) : M score side next 0 u v ≤ Fintype.card V := by
  unfold M
  apply Finset.expect_le Finset.univ_nonempty
  intro layers _
  calc
    _ ≤ ∑ t : V, if u = t then (Fintype.card V : ℝ) else 0 := by
      apply Finset.sum_le_sum
      intro t _
      simp only [P_zero, R_zero]
      by_cases h₁ : u = t <;> by_cases h₂ : v = t <;> simp [h₁, h₂]
    _ = _ := by simp

variable (hnext : ∀ u, Function.Injective (next u))

include hscore hmean hγ hpair hside hnext in
private theorem M_succ_le (r : ℕ) (u v : V) (B : ℝ) (hB : 0 ≤ B)
    (hprev : ∀ u v, M score side next r u v ≤ B) :
    M score side next (r + 1) u v ≤
      ((r : ℝ) + 2) * ((Fintype.card V : ℝ) / Fintype.card D) +
        ((r : ℝ) + 2) / ((r : ℝ) + 1) * (γ / Fintype.card D) * B := by
  let X (layers : Fin r → A) (t w : V) : ℝ := P score side next r w layers t
  let U (layers : Fin r → A) (t : V) : ℝ := F score side next r layers t
  let Z (layers : Fin r → A) (t : V) : ℝ := R score side next r layers t
  let W (layers : Fin r → A) (t : V) : ℝ :=
    (U layers t + ((r : ℝ) + 1) * Z layers t) / ((r : ℝ) + 2)
  let a : ℝ := (Fintype.card V : ℝ) / Fintype.card D
  let b : ℝ := ((r : ℝ) + 2) / ((r : ℝ) + 1)
  have ha : 0 ≤ a := by dsimp [a]; positivity
  have hb : 0 ≤ b := by dsimp [b]; positivity
  have h1 : 0 < (r : ℝ) + 1 := by positivity
  have h2 : 0 < (r : ℝ) + 2 := by positivity
  have hX (layers : Fin r → A) (t w : V) : 0 ≤ X layers t w :=
    P_nonneg score side next hscore r w t layers
  have hW (layers : Fin r → A) (t : V) : 0 < W layers t := by
    have hU : 0 ≤ U layers t := F_nonneg score side next hscore r t layers
    have hZ : 0 < Z layers t := R_pos score side next hscore r t layers
    dsimp only [W]
    positivity
  let J (layers : Fin r → A) (t : V) (e f : D) : ℝ :=
    X layers t (next u e) * X layers t (next v f) / Z layers t
  have hlocal (layers : Fin r → A) (t : V) :
      (𝔼 c : A, P score side next (r + 1) u (Fin.cons c layers) t *
        P score side next (r + 1) v (Fin.cons c layers) t /
        R score side next (r + 1) (Fin.cons c layers) t) ≤
      (((r : ℝ) + 2) * a) * (𝔼 f : D, X layers t (next v f)) +
        (b * γ) * (𝔼 e : D, 𝔼 f : D,
          if side u e = side v f then J layers t e f else 0) := by
    simp only [P_succ, R_succ, Fin.cons_zero, Fin.tail_cons]
    change (𝔼 c : A, ((𝔼 e : D, score (side u e) c * X layers t (next u e)) *
      (𝔼 f : D, score (side v f) c * X layers t (next v f))) / W layers t) ≤ _
    rw [← Finset.expect_div]
    let Y : ℝ := 𝔼 f : D, X layers t (next v f)
    have hY : 0 ≤ Y := expect_nonneg_univ fun f => hX layers t (next v f)
    have hU : 0 ≤ U layers t := F_nonneg score side next hscore r t layers
    have hZ : 0 < Z layers t := R_pos score side next hscore r t layers
    let S : ℝ := 𝔼 e : D, 𝔼 f : D, if side u e = side v f then
        X layers t (next u e) * X layers t (next v f) else 0
    have hS : 0 ≤ S := expect_nonneg_univ fun e => expect_nonneg_univ fun f => by
      split
      · exact mul_nonneg (hX _ _ _) (hX _ _ _)
      · exact le_rfl
    have hstep := two_score_step score side γ hpair u v
      (fun e => X layers t (next u e)) (fun f => X layers t (next v f))
      (fun e => hX layers t (next u e)) (fun f => hX layers t (next v f))
    have hdom : (𝔼 e : D, X layers t (next u e)) ≤ a * U layers t :=
      next_expect_le next hnext u (X layers t) (hX layers t)
    have hUW : U layers t / W layers t ≤ (r : ℝ) + 2 := by
      apply (div_le_iff₀ (hW layers t)).2
      dsimp only [W]
      field_simp
      nlinarith
    have hWZ : Z layers t ≤ b * W layers t := by
      dsimp only [b, W]
      field_simp
      nlinarith
    have hratio : S / W layers t ≤ b * (S / Z layers t) := by
      apply (div_le_iff₀ (hW layers t)).2
      calc
        S = (S / Z layers t) * Z layers t := by field_simp
        _ ≤ (S / Z layers t) * (b * W layers t) :=
          mul_le_mul_of_nonneg_left hWZ (div_nonneg hS hZ.le)
        _ = _ := by ring
    have hswap : S / Z layers t = 𝔼 e : D, 𝔼 f : D,
        if side u e = side v f then J layers t e f else 0 := by
      simp_rw [S, Finset.expect_div]
      refine expect_congr_univ fun e => expect_congr_univ fun f => ?_
      split <;> simp [*, J]
    calc
      _ ≤ ((𝔼 e : D, X layers t (next u e)) * Y + γ * S) / W layers t :=
        div_le_div_of_nonneg_right hstep (hW layers t).le
      _ ≤ (a * U layers t * Y + γ * S) / W layers t := by
        apply div_le_div_of_nonneg_right _ (hW layers t).le
        exact add_le_add (mul_le_mul_of_nonneg_right hdom hY) le_rfl
      _ = (a * Y) * (U layers t / W layers t) + γ * (S / W layers t) := by ring
      _ ≤ (a * Y) * ((r : ℝ) + 2) + γ * (b * (S / Z layers t)) :=
        add_le_add (mul_le_mul_of_nonneg_left hUW (mul_nonneg ha hY))
          (mul_le_mul_of_nonneg_left hratio hγ)
      _ = _ := by rw [hswap]; change _ = (((r : ℝ) + 2) * a) * Y + _; ring
  have hid : (𝔼 layers : Fin r → A, ∑ t : V, 𝔼 f : D, X layers t (next v f)) = 1 := by
    simp only [← Finset.expect_sum_comm, X, ← L_def]
    rw [expect_comm_univ]
    simp_rw [L_mass score side next hmean]
    exact Fintype.expect_const _
  have hshared :
      (𝔼 layers : Fin r → A, ∑ t : V, 𝔼 e : D, 𝔼 f : D,
        if side u e = side v f then J layers t e f else 0) ≤ B / Fintype.card D := by
    rw [expect_sum_mask]
    apply expect_shared_le side hside u v _ B hB
    intro e f
    exact hprev (next u e) (next v f)
  unfold M
  rw [expect_layers_succ]
  calc
    _ ≤ 𝔼 layers : Fin r → A, ∑ t : V,
        ((((r : ℝ) + 2) * a) * (𝔼 f : D, X layers t (next v f)) +
        (b * γ) * (𝔼 e : D, 𝔼 f : D,
          if side u e = side v f then J layers t e f else 0)) := by
      simp only [Finset.expect_sum_comm (t := (Finset.univ : Finset V))]
      exact Finset.sum_le_sum fun t _ => expect_mono_univ fun layers => hlocal layers t
    _ = ((r : ℝ) + 2) * a + (b * γ) *
        (𝔼 layers : Fin r → A, ∑ t : V, 𝔼 e : D, 𝔼 f : D,
          if side u e = side v f then J layers t e f else 0) := by
      simp only [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.expect_add_distrib,
        ← Finset.mul_expect, hid, mul_one]
    _ ≤ ((r : ℝ) + 2) * a + (b * γ) * (B / Fintype.card D) :=
      add_le_add le_rfl (mul_le_mul_of_nonneg_left hshared (mul_nonneg hb hγ))
    _ = _ := by dsimp [a, b]; ring

include hscore hmean hγ hpair hside hnext in
theorem M_moment (hsmall : γ / (Fintype.card D : ℝ) ≤ 1 / 2) (r : ℕ) (u v : V) :
    M score side next r u v ≤ ((r : ℝ) + 1) *
      (2 * ((Fintype.card V : ℝ) / Fintype.card D) +
        (Fintype.card V : ℝ) * (γ / Fintype.card D) ^ r) := by
  induction r generalizing u v with
  | zero =>
    refine le_trans (M_zero_le score side next u v) ?_
    simp only [Nat.cast_zero, zero_add, pow_zero, mul_one, one_mul]
    have ha : 0 ≤ (Fintype.card V : ℝ) / Fintype.card D := by positivity
    linarith
  | succ r ih =>
    let a : ℝ := (Fintype.card V : ℝ) / Fintype.card D
    let ρ : ℝ := γ / Fintype.card D
    let B : ℝ := ((r : ℝ) + 1) * (2 * a + (Fintype.card V : ℝ) * ρ ^ r)
    have ha : 0 ≤ a := by dsimp [a]; positivity
    have hρ : 0 ≤ ρ := by dsimp [ρ]; positivity
    have hB : 0 ≤ B := by dsimp only [B]; positivity
    have h1 : (r : ℝ) + 1 ≠ 0 := by positivity
    calc
      _ ≤ ((r : ℝ) + 2) * a + ((r : ℝ) + 2) / ((r : ℝ) + 1) * ρ * B :=
        M_succ_le score side next hscore hmean γ hγ hpair hside hnext r u v B hB ih
      _ = ((r : ℝ) + 2) * (a + ρ * (2 * a) + (Fintype.card V : ℝ) * ρ ^ (r + 1)) := by
        dsimp only [B]
        rw [pow_succ]
        field_simp
        <;> ring
      _ ≤ ((r : ℝ) + 2) * (2 * a + (Fintype.card V : ℝ) * ρ ^ (r + 1)) := by
        have hh : ρ * (2 * a) ≤ a := by
          calc _ ≤ (1 / 2 : ℝ) * (2 * a) := mul_le_mul_of_nonneg_right hsmall (by positivity)
               _ = _ := by ring
        exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)
      _ = _ := by push_cast; ring

end

end LCCExpLB.ChainMoments

open scoped BigOperators

namespace LCCExpLB

open Finset

section Slot

variable {V : Type*} [Fintype V] [Nonempty V] [DecidableEq V] {s : ℕ}

def lcLetter (a x : V) : ℝ :=
  if x = a then (Fintype.card V : ℝ) else 0

noncomputable def lcScore (a : V) (A : Fin (s + 1) → V) : ℝ :=
  𝔼 h, lcLetter a (A h)

theorem lcLetter_nonneg (a x : V) : 0 ≤ lcLetter a x := by
  unfold lcLetter
  split <;> positivity

theorem lcScore_nonneg (a : V) (A : Fin (s + 1) → V) : 0 ≤ lcScore a A :=
  expect_nonneg fun h _ => lcLetter_nonneg a (A h)

theorem lcAvg_update (h : Fin (s + 1)) (a : V) (f : (Fin (s + 1) → V) → ℝ) :
    (𝔼 A, f (Function.update A h a)) = 𝔼 A, lcLetter a (A h) * f A := by
  let e : V × (Fin s → V) ≃ (Fin (s + 1) → V) := Fin.insertNthEquiv (fun _ => V) h
  calc
    (𝔼 A, f (Function.update A h a)) =
        𝔼 p : V × (Fin s → V), f (Fin.insertNth (α := fun _ => V) h a p.2) := by
      symm
      apply Fintype.expect_equiv e _ _
      intro p
      change f (Fin.insertNth (α := fun _ => V) h a p.2) =
        f (Function.update (Fin.insertNth (α := fun _ => V) h p.1 p.2) h a)
      rw [Fin.update_insertNth]
    _ = 𝔼 p : V × (Fin s → V), lcLetter a p.1 * f (e p) := by
      simp only [← Finset.univ_product_univ]
      rw [Finset.expect_product univ univ (fun p : V × (Fin s → V) =>
        f (Fin.insertNth (α := fun _ => V) h a p.2)),
        Finset.expect_product univ univ (fun p : V × (Fin s → V) =>
          lcLetter a p.1 * f (e p))]
      rw [Finset.expect_comm univ univ (fun (_ : V) (A : Fin s → V) =>
        f (Fin.insertNth (α := fun _ => V) h a A)),
        Finset.expect_comm univ univ (fun (v : V) (A : Fin s → V) =>
          lcLetter a v * f (e (v, A)))]
      apply Finset.expect_congr rfl
      intro A _
      rw [Fintype.expect_const]
      exact (expect_boole_mul' (fun v => f (e (v, A))) a).symm
    _ = 𝔼 A, lcLetter a (A h) * f A :=
      Fintype.expect_equiv e _ _ fun p => by
        change lcLetter a p.1 * f (e p) =
          lcLetter a (Fin.insertNth (α := fun _ => V) h p.1 p.2 h) * f (e p)
        rw [Fin.insertNth_apply_same]

theorem lcAvg_force (a : V) (f : (Fin (s + 1) → V) → ℝ) :
    (𝔼 h, 𝔼 A, f (Function.update A h a)) = 𝔼 A, lcScore a A * f A := by
  simp_rw [lcAvg_update]
  rw [expect_comm]
  simp_rw [← expect_mul]
  rfl

theorem lcAvg_letter (h : Fin (s + 1)) (a : V) :
    (𝔼 A : Fin (s + 1) → V, lcLetter a (A h)) = 1 := by
  simpa only [mul_one, Fintype.expect_const] using (lcAvg_update h a fun _ => 1).symm

theorem lcAvg_score (a : V) :
    (𝔼 A : Fin (s + 1) → V, lcScore a A) = 1 := by
  simpa only [mul_one, Fintype.expect_const] using
    (lcAvg_force a (fun _ : Fin (s + 1) → V => 1)).symm

theorem lcAvg_score_mul (a b : V) :
    (𝔼 A : Fin (s + 1) → V, lcScore a A * lcScore b A) ≤
      1 + (Fintype.card V : ℝ) / (s + 1) * (if a = b then 1 else 0) := by
  rw [← lcAvg_force]
  calc
    (𝔼 h : Fin (s + 1), 𝔼 A, lcScore b (Function.update A h a)) ≤
        𝔼 h : Fin (s + 1), 𝔼 j : Fin (s + 1), (1 + (if j = h then lcLetter b a else 0)) := by
      apply expect_le_expect
      intro h _
      unfold lcScore
      rw [expect_comm]
      exact expect_le_expect fun j _ => by
        by_cases hj : j = h
        · subst j
          simp only [Function.update_self, Fintype.expect_const, if_true]
          exact le_add_of_nonneg_left (by positivity)
        · simp only [Function.update_of_ne hj, lcAvg_letter, if_neg hj, add_zero, le_refl]
    _ = 1 + (Fintype.card V : ℝ) / (s + 1) * (if a = b then 1 else 0) := by
      have hh (h : Fin (s + 1)) :
          (𝔼 j : Fin (s + 1), (1 + (if j = h then lcLetter b a else 0))) =
            1 + (Fintype.card V : ℝ) / (s + 1) * (if a = b then 1 else 0) := by
        rw [expect_add_distrib, Fintype.expect_const, Fintype.expect_eq_sum_div_card]
        simp only [sum_ite_eq', mem_univ, if_true, Fintype.card_fin, Nat.cast_add, Nat.cast_one]
        by_cases hab : a = b <;> simp [lcLetter, hab]
      simp_rw [hh, Fintype.expect_const]

end Slot

end LCCExpLB

open scoped BigOperators

namespace LCCExpLB

open Finset

section Draws

abbrev LCLayer (V : Type*) (s : ℕ) := Fin (s + 1) → V
abbrev LCStep (V D : Type*) (s : ℕ) := D × Fin (s + 1) × LCLayer V s
abbrev LCSamples (V D : Type*) (s r : ℕ) := Fin r → LCStep V D s
abbrev LCLayers (V : Type*) (s r : ℕ) := Fin r → LCLayer V s
abbrev LCOmega (V D : Type*) (s r : ℕ) := Fin (r + 1) × V × LCSamples V D s r

variable {V D : Type*} [DecidableEq V] {s : ℕ}

def lcForced (a : V) (p : LCStep V D s) : LCLayer V s :=
  Function.update p.2.2 p.2.1 a

def lcRun (side next : V → D → V) :
    (r : ℕ) → V → LCSamples V D s r → (LCLayers V s r × V)
  | 0, u, _ => (Fin.elim0, u)
  | r + 1, u, A =>
    let e := (A 0).1
    let p := lcRun side next r (next u e) (Fin.tail A)
    (Fin.cons (lcForced (side u e) (A 0)) p.1, p.2)

def lcRef (side next : V → D → V) :
    (r : ℕ) → Fin (r + 1) → V → LCSamples V D s r → (LCLayers V s r × V)
  | 0, _, u, _ => (Fin.elim0, u)
  | r + 1, j, u, A =>
    let p : LCLayers V s r × V := Fin.cases (lcRun side next r u (Fin.tail A))
      (fun j => lcRef side next r j u (Fin.tail A)) j
    (Fin.cons (A 0).2.2 p.1, p.2)

def lcRaw (r : ℕ) (A : LCSamples V D s r) : LCLayers V s r :=
  fun j => (A j).2.2

def lcLeftDraw (a next : V → D → V) (r : ℕ) (u : V) (q : LCOmega V D s r) :
    LCLayers V s r := (lcRun a next r u q.2.2).1

def lcRightDraw (b next : V → D → V) (r : ℕ) (u : V) (q : LCOmega V D s r) :
    LCLayers V s r × V := lcRun b next r u q.2.2

def lcLeftRef (r : ℕ) (q : LCOmega V D s r) : LCLayers V s r :=
  lcRaw r q.2.2

def lcRightRef (b next : V → D → V) (r : ℕ) (q : LCOmega V D s r) :
    LCLayers V s r × V := lcRef b next r q.1 q.2.1 q.2.2

end Draws

section FiniteLaws

variable {X Y A : Type*} [Fintype X] [Fintype Y] [Fintype A]

theorem lcAvg_prod (f : X × Y → ℝ) :
    (𝔼 p, f p) = 𝔼 x : X, 𝔼 y : Y, f (x,y) := by
  rw [← Finset.univ_product_univ]
  exact Finset.expect_product' _ _ (fun x y => f (x,y))

theorem lcAvg_layers {r : ℕ} (f : (Fin (r + 1) → A) → ℝ) :
    (𝔼 w, f w) = 𝔼 a : A, 𝔼 t : Fin r → A, f (Fin.cons a t) := by
  calc
    (𝔼 w, f w) = 𝔼 p : A × (Fin r → A), f (Fin.cons p.1 p.2) := by
      symm
      exact Fintype.expect_equiv (Fin.consEquiv fun _ => A) _ _ fun _ => rfl
    _ = _ := lcAvg_prod (fun p : A × (Fin r → A) => f (Fin.cons p.1 p.2))

theorem lcAvg_unique [Subsingleton X] [Nonempty X] (f : X → ℝ) (x : X) :
    (𝔼 y, f y) = f x := by
  simp_rw [show ∀ y, f y = f x from fun y => congrArg f (Subsingleton.elim y x)]
  exact Fintype.expect_const _

theorem lcAvg_fin_succ {r : ℕ} (f : Fin (r + 2) → ℝ) :
    (𝔼 j, f j) = (f 0 + (r + 1 : ℝ) * (𝔼 j : Fin (r + 1), f j.succ)) / (r + 2 : ℝ) := by
  rw [Fintype.expect_eq_sum_div_card, Fin.sum_univ_succ, Fintype.expect_eq_sum_div_card]
  simp only [Fintype.card_fin, Nat.cast_add, Nat.cast_one]
  have hp : (r : ℝ) + 1 ≠ 0 := by positivity
  rw [mul_div_cancel₀ _ hp]
  ring

end FiniteLaws

section SampleLaws

open ChainMoments

variable {V D : Type*} [Fintype V] [Fintype D] [Nonempty V] [Nonempty D]
  [DecidableEq V] {s : ℕ}

theorem lcAvg_advance (side next : V → D → V) (u : V)
    (f : LCLayer V s → V → ℝ) :
    (𝔼 p : LCStep V D s, f (lcForced (side u p.1) p) (next u p.1)) =
      𝔼 A, 𝔼 e : D, lcScore (side u e) A * f A (next u e) := by
  unfold lcForced
  rw [lcAvg_prod]
  calc
    _ = 𝔼 e : D, 𝔼 h : Fin (s + 1), 𝔼 A : LCLayer V s,
        f (Function.update A h (side u e)) (next u e) := by
      apply expect_congr rfl
      intro e _
      exact lcAvg_prod (fun p : Fin (s + 1) × LCLayer V s =>
        f (Function.update p.2 p.1 (side u e)) (next u e))
    _ = 𝔼 e : D, 𝔼 A : LCLayer V s, lcScore (side u e) A * f A (next u e) := by
      apply expect_congr rfl
      intro e _
      exact lcAvg_force (side u e) (fun A => f A (next u e))
    _ = _ := Finset.expect_comm _ _ _

theorem lcAvg_raw_step (f : LCLayer V s → ℝ) :
    (𝔼 p : LCStep V D s, f p.2.2) = 𝔼 A, f A := by
  rw [lcAvg_prod]
  have hh : (𝔼 p : Fin (s + 1) × LCLayer V s, f p.2) = 𝔼 A, f A := by
    rw [lcAvg_prod]
    change (𝔼 _ : Fin (s + 1), 𝔼 A : LCLayer V s, f A) = _
    exact Fintype.expect_const _
  trans (𝔼 _ : D, 𝔼 A : LCLayer V s, f A)
  · exact expect_congr rfl (fun _ _ => hh)
  · exact Fintype.expect_const _

theorem lcAvg_run (side next : V → D → V) (r : ℕ) (u : V)
    (f : LCLayers V s r → V → ℝ) :
    (𝔼 A : LCSamples V D s r, f (lcRun side next r u A).1 (lcRun side next r u A).2) =
      𝔼 A, ∑ t, P lcScore side next r u A t * f A t := by
  induction r generalizing u with
  | zero =>
    simp only [lcRun, P_zero, ite_mul, one_mul, zero_mul, sum_ite_eq, mem_univ, if_true]
    rw [Fintype.expect_const, lcAvg_unique _ Fin.elim0]
  | succ r ih =>
    rw [lcAvg_layers]
    simp only [lcRun, Fin.cons_zero, Fin.tail_cons]
    calc
      _ = 𝔼 p : LCStep V D s, 𝔼 A : LCLayers V s r, ∑ t,
          P lcScore side next r (next u p.1) A t *
          f (Fin.cons (lcForced (side u p.1) p) A) t := by
        apply expect_congr rfl
        intro p _
        exact ih (next u p.1) (fun A t => f (Fin.cons (lcForced (side u p.1) p) A) t)
      _ = 𝔼 H : LCLayer V s, 𝔼 e : D, lcScore (side u e) H *
          (𝔼 A : LCLayers V s r, ∑ t, P lcScore side next r (next u e) A t * f (Fin.cons H A) t) :=
        lcAvg_advance side next u (fun H v => 𝔼 A : LCLayers V s r, ∑ t,
          P lcScore side next r v A t * f (Fin.cons H A) t)
      _ = _ := by
        rw [lcAvg_layers (fun A : LCLayers V s (r+1) =>
          ∑ t, P lcScore side next (r+1) u A t * f A t)]
        simp only [P_succ, Fin.cons_zero, Fin.tail_cons]
        apply expect_congr rfl
        intro H _
        simp_rw [Finset.mul_expect, Finset.mul_sum, ← mul_assoc]
        rw [Finset.expect_comm]
        apply expect_congr rfl
        intro A _
        rw [Finset.expect_sum_comm]
        simp_rw [← Finset.expect_mul]

theorem lcAvg_raw (r : ℕ) (f : LCLayers V s r → ℝ) :
    (𝔼 A : LCSamples V D s r, f (lcRaw r A)) = 𝔼 A, f A := by
  induction r with
  | zero =>
    rw [lcAvg_unique _ Fin.elim0, lcAvg_unique _ Fin.elim0]
    exact congrArg f (Subsingleton.elim _ _)
  | succ r ih =>
    rw [lcAvg_layers]
    have heq (p : LCStep V D s) (A : LCSamples V D s r) :
        lcRaw (r+1) (Fin.cons p A) = Fin.cons p.2.2 (lcRaw r A) := by
      funext j
      refine Fin.cases ?_ (fun i => ?_) j <;> simp [lcRaw]
    calc
      _ = 𝔼 p : LCStep V D s, 𝔼 A : LCLayers V s r, f (Fin.cons p.2.2 A) := by
        apply expect_congr rfl
        intro p _
        simp only [heq]
        exact ih (fun A => f (Fin.cons p.2.2 A))
      _ = _ := by
        rw [lcAvg_layers]
        exact lcAvg_raw_step (fun p => 𝔼 A : LCLayers V s r, f (Fin.cons p A))

end SampleLaws

end LCCExpLB

namespace LCCExpLB

open Finset
open scoped BigOperators

section ReferenceLaw

open ChainMoments

variable {V D : Type*} [Fintype V] [Fintype D] [Nonempty V] [Nonempty D]
  [DecidableEq V] {s : ℕ}

set_option maxHeartbeats 800000 in
/-- The finite reference sampler realizes the uniform mixture of suffix densities. -/
theorem lcAvg_ref (side next : V → D → V) (r : ℕ)
    (f : LCLayers V s r → V → ℝ) :
    (𝔼 j : Fin (r + 1), 𝔼 u : V, 𝔼 A : LCSamples V D s r,
       f (lcRef side next r j u A).1 (lcRef side next r j u A).2) =
      𝔼 A, ∑ t, R lcScore side next r A t * f A t := by
  induction r with
  | zero =>
    calc
      _ = 𝔼 u : V, f Fin.elim0 u := by
        simp only [lcRef, Fintype.expect_const]
      _ = (Fintype.card V : ℝ)⁻¹ * ∑ t : V, f Fin.elim0 t := by
        rw [Fintype.expect_eq_sum_div_card, div_eq_mul_inv, mul_comm]
      _ = ∑ t : V, R lcScore side next 0 (Fin.elim0 : LCLayers V s 0) t * f Fin.elim0 t := by
        simp only [R_zero, Finset.mul_sum]
      _ = _ := (lcAvg_unique (fun A : LCLayers V s 0 =>
        ∑ t : V, R lcScore side next 0 A t * f A t) Fin.elim0).symm
  | succ r ih =>
    let branch (j : Fin (r + 2)) (u : V) (Q : LCSamples V D s r) : LCLayers V s r × V :=
      Fin.cases (lcRun side next r u Q) (fun j => lcRef side next r j u Q) j
    let g (H : LCLayer V s) (j : Fin (r + 2)) (u : V) : ℝ :=
      𝔼 Q : LCSamples V D s r, f (Fin.cons H (branch j u Q).1) (branch j u Q).2
    have hsplit (j : Fin (r + 2)) (u : V) :
        (𝔼 A : LCSamples V D s (r + 1),
          f (lcRef side next (r + 1) j u A).1 (lcRef side next (r + 1) j u A).2) =
          𝔼 H : LCLayer V s, g H j u := by
      rw [lcAvg_layers (fun A : LCSamples V D s (r + 1) =>
        f (lcRef side next (r + 1) j u A).1 (lcRef side next (r + 1) j u A).2)]
      simp only [lcRef, Fin.cons_zero, Fin.tail_cons]
      change (𝔼 p : LCStep V D s, 𝔼 Q : LCSamples V D s r,
        f (Fin.cons p.2.2 (branch j u Q).1) (branch j u Q).2) = _
      rw [Finset.expect_comm]
      calc
        _ = 𝔼 Q : LCSamples V D s r, 𝔼 H : LCLayer V s,
            f (Fin.cons H (branch j u Q).1) (branch j u Q).2 :=
          Finset.expect_congr rfl fun Q _ =>
            lcAvg_raw_step (fun H => f (Fin.cons H (branch j u Q).1) (branch j u Q).2)
        _ = _ := Finset.expect_comm _ _ _
    have hzero (H : LCLayer V s) :
        (𝔼 u : V, g H 0 u) =
          𝔼 A : LCLayers V s r, ∑ t : V, F lcScore side next r A t * f (Fin.cons H A) t := by
      simp only [g, branch, Fin.cases_zero]
      calc
        _ = 𝔼 u : V, 𝔼 A : LCLayers V s r,
            ∑ t : V, P lcScore side next r u A t * f (Fin.cons H A) t :=
          Finset.expect_congr rfl fun u _ => lcAvg_run side next r u (fun A t => f (Fin.cons H A) t)
        _ = _ := by
          rw [Finset.expect_comm]
          simp_rw [Finset.expect_sum_comm, ← Finset.expect_mul]
          rfl
    have hsucc (H : LCLayer V s) :
        (𝔼 j : Fin (r + 1), 𝔼 u : V, g H j.succ u) =
          𝔼 A : LCLayers V s r, ∑ t : V, R lcScore side next r A t * f (Fin.cons H A) t := by
      simp only [g, branch, Fin.cases_succ]
      exact ih (fun A t => f (Fin.cons H A) t)
    have hmix (H : LCLayer V s) :
        (𝔼 j : Fin (r + 2), 𝔼 u : V, g H j u) =
          𝔼 A : LCLayers V s r,
            ∑ t : V, R lcScore side next (r + 1) (Fin.cons H A) t * f (Fin.cons H A) t := by
      rw [lcAvg_fin_succ (fun j => 𝔼 u : V, g H j u), hzero, hsucc, Finset.mul_expect,
        ← Finset.expect_add_distrib, Finset.expect_div]
      refine Finset.expect_congr rfl fun A _ => ?_
      rw [Finset.mul_sum, ← Finset.sum_add_distrib, div_eq_mul_inv, Finset.sum_mul]
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [R_succ, Fin.tail_cons]
      ring
    calc
      _ = 𝔼 j : Fin (r + 2), 𝔼 u : V, 𝔼 H : LCLayer V s, g H j u := by
        simp_rw [hsplit]
      _ = 𝔼 H : LCLayer V s, 𝔼 j : Fin (r + 2), 𝔼 u : V, g H j u := by
        have hswap (j : Fin (r + 2)) :
            (𝔼 u : V, 𝔼 H : LCLayer V s, g H j u) = 𝔼 H : LCLayer V s, 𝔼 u : V, g H j u :=
          Finset.expect_comm _ _ _
        simp_rw [hswap]
        exact Finset.expect_comm _ _ _
      _ = 𝔼 H : LCLayer V s, 𝔼 A : LCLayers V s r,
          ∑ t : V, R lcScore side next (r + 1) (Fin.cons H A) t * f (Fin.cons H A) t :=
        Finset.expect_congr rfl fun H _ => hmix H
      _ = _ := (lcAvg_layers (fun A : LCLayers V s (r + 1) =>
        ∑ t : V, R lcScore side next (r + 1) A t * f A t)).symm

end ReferenceLaw

end LCCExpLB

open scoped BigOperators

namespace LCCExpLB

open Finset

section Labels

variable {V D M : Type*} [DecidableEq V] [AddCommMonoid M] {s : ℕ}

def lcLayerLabel (g : V → M) (A : LCLayer V s) : M :=
  ∑ h, g (A h)

def lcLayersLabel (g : V → M) {r : ℕ} (A : LCLayers V s r) : M :=
  ∑ j, lcLayerLabel g (A j)

theorem lcLabel_forced (g : V → M) (hg : ∀ x : M, x + x = 0)
    (a b : V) (p : LCStep V D s) :
    lcLayerLabel g (lcForced a p) + lcLayerLabel g (lcForced b p) = g a + g b := by
  classical
  have ht (x : V) :
      lcLayerLabel g (lcForced x p) = g x + ∑ i ∈ univ.erase p.2.1, g (p.2.2 i) := by
    unfold lcLayerLabel
    rw [← add_sum_erase _ _ (mem_univ p.2.1)]
    simp only [lcForced, Function.update_self]
    congr 1
    exact sum_congr rfl fun i hi => by
      rw [Function.update_of_ne (ne_of_mem_erase hi)]
  rw [ht a, ht b, add_add_add_comm, hg, add_zero]

theorem lcLabel_run (g : V → M) (hg : ∀ x : M, x + x = 0) (a b next : V → D → V)
    (hcorrect : ∀ u e, g u + g (next u e) = g (a u e) + g (b u e))
    (r : ℕ) (u : V) (A : LCSamples V D s r) :
    lcLayersLabel g (lcRun a next r u A).1 +
        (lcLayersLabel g (lcRun b next r u A).1 + g (lcRun b next r u A).2) =
      g u := by
  induction r generalizing u with
  | zero => simp [lcRun, lcLayersLabel]
  | succ r ih =>
    simp only [lcRun, lcLayersLabel, Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ]
    let e := (A 0).1
    let u' := next u e
    let La := lcLayerLabel g (lcForced (a u e) (A 0))
    let Lb := lcLayerLabel g (lcForced (b u e) (A 0))
    let Sa := lcLayersLabel g (lcRun a next r u' (Fin.tail A)).1
    let Sb := lcLayersLabel g (lcRun b next r u' (Fin.tail A)).1
    let t := (lcRun b next r u' (Fin.tail A)).2
    change (La + Sa) + ((Lb + Sb) + g t) = g u
    have hstep : La + Lb = g (a u e) + g (b u e) := lcLabel_forced g hg _ _ _
    have htail : Sa + (Sb + g t) = g u' := ih u' (Fin.tail A)
    calc
      (La + Sa) + ((Lb + Sb) + g t) = (La + Lb) + (Sa + (Sb + g t)) := by ac_rfl
      _ = (g u + g u') + g u' := by rw [hstep, htail, ← hcorrect]
      _ = g u := by rw [add_assoc, hg, add_zero]

end Labels

end LCCExpLB

namespace LCCExpLB

theorem lcCardOmega {V D : Type*} [Fintype V] [Fintype D] (s r : ℕ) :
    Fintype.card (LCOmega V D s r) =
      (r + 1) * Fintype.card V * (Fintype.card D)^r * (s + 1)^r *
        (Fintype.card V)^(r * (s + 1)) := by
  simp only [LCOmega, LCSamples, LCStep, LCLayer, Fintype.card_prod, Fintype.card_fun,
    Fintype.card_fin, mul_pow, ← pow_mul, Nat.mul_comm (s + 1) r]
  ac_rfl

end LCCExpLB

namespace LCCExpLB

open Finset
open scoped Classical

/-- A fiberwise bound allows individual samples to receive distinct reference copies. -/
private theorem referenceCopies {Ω X : Type*} [Fintype Ω] {M : ℕ}
    (good : Finset Ω) (draw ref : Ω → X)
    (hcap : ∀ x : X,
      Fintype.card {s : Ω // s ∈ good ∧ draw s = x} ≤
        M * Fintype.card {s : Ω // ref s = x}) :
    ∃ e : {s : Ω // s ∈ good} ↪ (Ω × Fin M),
      ∀ s, ref (e s).1 = draw s.1 := by
  classical
  have hex (x : X) : Nonempty
      ({s : Ω // s ∈ good ∧ draw s = x} ↪ ({s : Ω // ref s = x} × Fin M)) := by
    apply Function.Embedding.nonempty_of_card_le
    simpa [Fintype.card_prod, mul_comm] using hcap x
  let f (x : X) := Classical.choice (hex x)
  let lift : {s : Ω // s ∈ good} → Ω × Fin M := fun s =>
    let p := f (draw s.1) ⟨s.1, s.2, rfl⟩
    (p.1.1, p.2)
  have hlift (s : {s : Ω // s ∈ good}) : ref (lift s).1 = draw s.1 :=
    (f (draw s.1) ⟨s.1, s.2, rfl⟩).1.2
  refine ⟨⟨lift, ?_⟩, hlift⟩
  intro s t h
  have hd : draw s.1 = draw t.1 := by
    rw [← hlift s, ← hlift t, h]
  let ps := f (draw s.1) ⟨s.1, s.2, rfl⟩
  let pt := f (draw s.1) ⟨t.1, t.2, hd.symm⟩
  have hlift_t (x : X) (hx : draw t.1 = x) :
      let p := f x ⟨t.1, t.2, hx⟩
      (p.1.1, p.2) = lift t := by
    subst x
    rfl
  have hp : (ps.1.1, ps.2) = (pt.1.1, pt.2) :=
    h.trans (hlift_t (draw s.1) hd.symm).symm
  have heq : ps = pt :=
    Prod.ext (Subtype.ext (congrArg (fun p : Ω × Fin M => p.1) hp))
      (congrArg (fun p : Ω × Fin M => p.2) hp)
  have hs : (⟨s.1, s.2, rfl⟩ : {x : Ω // x ∈ good ∧ draw x = draw s.1}) =
      ⟨t.1, t.2, hd.symm⟩ := (f (draw s.1)).injective heq
  exact Subtype.ext (congrArg (fun q : {x : Ω // x ∈ good ∧ draw x = draw s.1} => q.1) hs)

/-- Finite sampling with bounded endpoint multiplicities yields 2-query matchings. -/
theorem boundedDraws_twoLDC (h2ldc : twoLDCLowerBoundProp) {k M : ℕ}
    {Ω X Y : Type*} [Fintype Ω] (hk : 0 < k) (hM : 0 < M) (hΩ : 0 < Fintype.card Ω)
    (refL : Ω → X) (refR : Ω → Y) (drawL : Fin k → Ω → X) (drawR : Fin k → Ω → Y)
    (labelL : X → (Fin k → ZMod 2) →ₗ[ZMod 2] ZMod 2)
    (labelR : Y → (Fin k → ZMod 2) →ₗ[ZMod 2] ZMod 2)
    (good : Fin k → Finset Ω)
    (hgood : ∀ i, Fintype.card Ω ≤ 2 * (good i).card)
    (hcapL : ∀ i x, Fintype.card {s : Ω // s ∈ good i ∧ drawL i s = x} ≤
      M * Fintype.card {s : Ω // refL s = x})
    (hcapR : ∀ i y, Fintype.card {s : Ω // s ∈ good i ∧ drawR i s = y} ≤
      M * Fintype.card {s : Ω // refR s = y})
    (hcorrect : ∀ b i s, s ∈ good i →
      labelL (drawL i s) b + labelR (drawR i s) b = b i) :
    (k : ℝ) ≤ 8 * M * Real.logb 2 (2 * (Fintype.card Ω : ℝ) * M) := by
  classical
  choose fL hfL using fun i : Fin k => referenceCopies (good i) (drawL i) refL (hcapL i)
  choose fR hfR using fun i : Fin k => referenceCopies (good i) (drawR i) refR (hcapR i)
  let A := Ω × Fin M
  let V := A ⊕ A
  let N := Fintype.card V
  let e : V ≃ Fin N := Fintype.equivFin V
  let labels : V → (Fin k → ZMod 2) →ₗ[ZMod 2] ZMod 2 :=
    Sum.elim (fun a => labelL (refL a.1)) (fun a => labelR (refR a.1))
  let enc : (Fin k → ZMod 2) →ₗ[ZMod 2] (Fin N → ZMod 2) :=
    LinearMap.pi (labels ∘ e.symm)
  let left (i : Fin k) (s : {z : Ω // z ∈ good i}) := e (Sum.inl (fL i s))
  let right (i : Fin k) (s : {z : Ω // z ∈ good i}) := e (Sum.inr (fR i s))
  have hleft (i : Fin k) : Function.Injective (left i) :=
    e.injective.comp (Sum.inl_injective.comp (fL i).injective)
  have hright (i : Fin k) : Function.Injective (right i) :=
    e.injective.comp (Sum.inr_injective.comp (fR i).injective)
  have hcross (i : Fin k) (s t : {z : Ω // z ∈ good i}) : left i s ≠ right i t := by
    intro h
    have h' : (Sum.inl (fL i s) : V) = Sum.inr (fR i t) := e.injective h
    cases h'
  let edge (i : Fin k) : {z : Ω // z ∈ good i} ↪ Fin N × Fin N :=
    ⟨fun s => (left i s, right i s),
      fun _ _ h => hleft i (congrArg Prod.fst h)⟩
  let G (i : Fin k) : Finset (Fin N × Fin N) :=
    univ.map (edge i)
  have hG (i : Fin k) : (G i).card = (good i).card := by
    simp [G]
  have hGne (i : Fin k) (q : Fin N × Fin N) (hq : q ∈ G i) : q.1 ≠ q.2 := by
    obtain ⟨s, -, rfl⟩ := Finset.mem_map.mp hq
    exact hcross i s s
  have hGmatch (i : Fin k) (q₁ : Fin N × Fin N) (hq₁ : q₁ ∈ G i)
      (q₂ : Fin N × Fin N) (hq₂ : q₂ ∈ G i)
      (hh : q₁.1 = q₂.1 ∨ q₁.1 = q₂.2 ∨ q₁.2 = q₂.1 ∨ q₁.2 = q₂.2) :
      q₁ = q₂ := by
    obtain ⟨s, -, rfl⟩ := Finset.mem_map.mp hq₁
    obtain ⟨t, -, rfl⟩ := Finset.mem_map.mp hq₂
    rcases hh with h | h | h | h
    · exact congrArg (edge i) (hleft i h)
    · exact (hcross i s t h).elim
    · exact (hcross i t s h.symm).elim
    · exact congrArg (edge i) (hright i h)
  have hGcorrect (b : Fin k → ZMod 2) (i : Fin k)
      (q : Fin N × Fin N) (hq : q ∈ G i) : enc b q.1 + enc b q.2 = b i := by
    obtain ⟨s, -, rfl⟩ := Finset.mem_map.mp hq
    change enc b (left i s) + enc b (right i s) = b i
    simp only [enc, LinearMap.pi_apply, Function.comp_apply, left, right,
      Equiv.symm_apply_apply, labels, Sum.elim_inl, Sum.elim_inr, hfL, hfR]
    exact hcorrect b i s.1 s.2
  have hN : N = 2 * Fintype.card Ω * M := by
    simp only [N, V, A, Fintype.card_sum, Fintype.card_prod, Fintype.card_fin]
    ring
  have hNpos : 0 < N := by
    rw [hN]
    positivity
  have hNreal : (N : ℝ) = 2 * (Fintype.card Ω : ℝ) * M := by
    exact_mod_cast hN
  have hMreal : 0 < (M : ℝ) := by exact_mod_cast hM
  have hkreal : 0 < (k : ℝ) := by exact_mod_cast hk
  have havg : (1 / (4 * (M : ℝ))) * N ≤
      (1 / (k : ℝ)) * ∑ i : Fin k, ((G i).card : ℝ) := by
    rw [hNreal]
    have hterm (i : Fin k) : (Fintype.card Ω : ℝ) / 2 ≤ ((G i).card : ℝ) := by
      have hh : (Fintype.card Ω : ℝ) ≤ 2 * ((G i).card : ℝ) := by
        rw [hG]
        exact_mod_cast hgood i
      linarith
    calc
      1 / (4 * (M : ℝ)) * (2 * (Fintype.card Ω : ℝ) * M) =
          (Fintype.card Ω : ℝ) / 2 := by field_simp; ring
      _ = (1 / (k : ℝ)) * ∑ _i : Fin k, (Fintype.card Ω : ℝ) / 2 := by
        simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ => hterm i) (by positivity)
  have h := h2ldc k N enc G (1 / (4 * (M : ℝ))) hGne hGmatch hGcorrect hk hNpos havg
  rw [hNreal] at h
  have hh := (div_le_iff₀ (show 0 < 4 * (M : ℝ) by positivity)).mp
    (show (k : ℝ) / (4 * (M : ℝ)) ≤
      2 * Real.logb 2 (2 * (Fintype.card Ω : ℝ) * M) by simpa [div_eq_mul_inv, mul_comm] using h)
  linarith

end LCCExpLB

namespace LCCExpLB

open Finset
open scoped Classical

/-- The number of samples that give the specified endpoint. -/
noncomputable def endpointCount {Ω X : Type*} [Fintype Ω] (f : Ω → X) (x : X) : ℕ :=
  (Finset.univ.filter fun s => f s = x).card

/-- The frequency of an endpoint under uniform sampling. -/
noncomputable def endpointFrequency {Ω X : Type*} [Fintype Ω] (f : Ω → X) (x : X) : ℝ :=
  (endpointCount f x : ℝ) / Fintype.card Ω

theorem endpointFrequency_eq_expect {Ω X : Type*} [Fintype Ω] (f : Ω → X) (x : X) :
    endpointFrequency f x =
      Finset.expect Finset.univ (fun s => if f s = x then (1 : ℝ) else 0) := by
  classical
  rw [Fintype.expect_eq_sum_div_card]
  unfold endpointFrequency endpointCount
  congr 1
  rw [← Finset.sum_filter]
  simp

/-- When the first reference coordinate is uniform, express the ratio moment
as an average of the conditional endpoint sums. -/
theorem endpointMoment_eq_expect {Ω A T : Type*} [Fintype Ω] [Fintype A] [Fintype T]
    (draw ref : Ω → A × T) (P Q : A → T → ℝ)
    (hA : 0 < Fintype.card A)
    (hdraw : ∀ a t, endpointFrequency draw (a,t) = P a t / Fintype.card A)
    (href : ∀ a t, endpointFrequency ref (a,t) = Q a t / Fintype.card A) :
    (∑ x : A × T, endpointFrequency draw x ^ 2 / endpointFrequency ref x) =
      Finset.expect Finset.univ (fun a => ∑ t, P a t ^ 2 / Q a t) := by
  classical
  have hAreal : (Fintype.card A : ℝ) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hA
  have hp (a : A) (t : T) :
      (P a t / (Fintype.card A : ℝ)) ^ 2 / (Q a t / (Fintype.card A : ℝ)) =
        (P a t ^ 2 / Q a t) / (Fintype.card A : ℝ) := by
    by_cases hq : Q a t = 0
    · simp [hq]
    · field_simp
  rw [Fintype.expect_eq_sum_div_card, Fintype.sum_prod_type, Finset.sum_div]
  simp_rw [hdraw, href, hp, Finset.sum_div]

private theorem endpointFrequency_nonneg {Ω X : Type*} [Fintype Ω] (f : Ω → X) (x : X) :
    0 ≤ endpointFrequency f x := by
  unfold endpointFrequency
  positivity

private noncomputable def overloadedSamples {Ω X : Type*} [Fintype Ω]
    (M : ℕ) (draw ref : Ω → X) : Finset Ω :=
  Finset.univ.filter fun s => M * endpointCount ref (draw s) < endpointCount draw (draw s)

private theorem overloadedSamples_card {Ω X : Type*} [Fintype Ω] [Fintype X]
    (M : ℕ) (draw ref : Ω → X) (hM : 0 < M) (hΩ : 0 < Fintype.card Ω)
    (href : ∀ x, 0 < endpointFrequency ref x)
    (hmoment : ∑ x, endpointFrequency draw x ^ 2 / endpointFrequency ref x ≤ (M : ℝ) / 4) :
    4 * (overloadedSamples M draw ref).card ≤ Fintype.card Ω := by
  classical
  let bad := overloadedSamples M draw ref
  let overload (x : X) : Prop := M * endpointCount ref x < endpointCount draw x
  have hfiber (x : X) :
      (bad.filter fun s => draw s = x).card =
        if overload x then endpointCount draw x else 0 := by
    by_cases hx : overload x
    · rw [if_pos hx]
      unfold endpointCount
      congr 1
      ext s
      have hx' : M * endpointCount ref x < endpointCount draw x := hx
      by_cases hs : draw s = x <;> simp [bad, overloadedSamples, hs, hx']
    · rw [if_neg hx, Finset.card_eq_zero]
      ext s
      have hx' : ¬ M * endpointCount ref x < endpointCount draw x := hx
      by_cases hs : draw s = x <;> simp [bad, overloadedSamples, hs, hx']
  have hsum :
      ∑ x : X, ((bad.filter fun s => draw s = x).card : ℝ) = (bad.card : ℝ) := by
    simpa only [Finset.sum_const, nsmul_eq_mul, mul_one] using
      (Finset.sum_fiberwise' bad draw fun _ => (1 : ℝ))
  have hfreq :
      (bad.card : ℝ) / (Fintype.card Ω : ℝ) =
        ∑ x : X, if overload x then endpointFrequency draw x else 0 := by
    rw [← hsum, Finset.sum_div]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [hfiber]
    by_cases hx : overload x <;> simp [hx, endpointFrequency]
  have hΩreal : 0 < (Fintype.card Ω : ℝ) := by exact_mod_cast hΩ
  have hMreal : 0 < (M : ℝ) := by exact_mod_cast hM
  have hmark :
      (M : ℝ) * ((bad.card : ℝ) / (Fintype.card Ω : ℝ)) ≤ (M : ℝ) / 4 := by
    apply le_trans _ hmoment
    rw [hfreq, Finset.mul_sum]
    refine Finset.sum_le_sum fun x _ => ?_
    by_cases hx : overload x
    · rw [if_pos hx]
      have hc : (M : ℝ) * (endpointCount ref x : ℝ) < (endpointCount draw x : ℝ) := by
        change M * endpointCount ref x < endpointCount draw x at hx
        exact_mod_cast hx
      have hq : (M : ℝ) * endpointFrequency ref x ≤ endpointFrequency draw x := by
        unfold endpointFrequency
        rw [← mul_div_assoc]
        exact div_le_div_of_nonneg_right hc.le hΩreal.le
      apply (le_div_iff₀ (href x)).2
      calc
        (M : ℝ) * endpointFrequency draw x * endpointFrequency ref x =
            ((M : ℝ) * endpointFrequency ref x) * endpointFrequency draw x := by ring
        _ ≤ endpointFrequency draw x * endpointFrequency draw x :=
          mul_le_mul_of_nonneg_right hq (endpointFrequency_nonneg draw x)
        _ = endpointFrequency draw x ^ 2 := by ring
    · rw [if_neg hx, mul_zero]
      exact div_nonneg (sq_nonneg _) (href x).le
  have hbad : (bad.card : ℝ) / (Fintype.card Ω : ℝ) ≤ 1 / 4 := by
    apply le_of_mul_le_mul_left _ hMreal
    calc
      (M : ℝ) * ((bad.card : ℝ) / (Fintype.card Ω : ℝ)) ≤ (M : ℝ) / 4 := hmark
      _ = (M : ℝ) * (1 / 4) := by ring
  have hcard : (bad.card : ℝ) ≤ (1 / 4 : ℝ) * Fintype.card Ω :=
    (div_le_iff₀ hΩreal).1 hbad
  change 4 * bad.card ≤ Fintype.card Ω
  have hreal : 4 * (bad.card : ℝ) ≤ (Fintype.card Ω : ℝ) := by linarith
  exact_mod_cast hreal

private theorem goodFiber_card {Ω Z : Type*} [Fintype Ω]
    (M : ℕ) (draw ref : Ω → Z) (good : Finset Ω)
    (hgood : ∀ s ∈ good, s ∉ overloadedSamples M draw ref) (z : Z) :
    Fintype.card {s : Ω // s ∈ good ∧ draw s = z} ≤
      M * Fintype.card {s : Ω // ref s = z} := by
  classical
  rw [Fintype.card_subtype, Fintype.card_subtype]
  change ((Finset.univ : Finset Ω).filter fun s => s ∈ good ∧ draw s = z).card ≤
    M * endpointCount ref z
  by_cases hz : M * endpointCount ref z < endpointCount draw z
  · have hempty : ((Finset.univ : Finset Ω).filter fun s => s ∈ good ∧ draw s = z) = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro s hs
      obtain ⟨hsG, hsz⟩ := (Finset.mem_filter.mp hs).2
      apply hgood s hsG
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, by simpa only [hsz] using hz⟩
    simp [hempty]
  · apply le_trans _ (Nat.le_of_not_gt hz)
    apply Finset.card_le_card
    intro s hs
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (Finset.mem_filter.mp hs).2.2⟩

/-- Trimming overloaded fibers on both sides leaves at least half the draws. -/
theorem boundedEndpointFibers {Ω X Y : Type*} [Fintype Ω] [Fintype X] [Fintype Y]
    (M : ℕ) (hM : 0 < M) (hΩ : 0 < Fintype.card Ω)
    (drawL refL : Ω → X) (drawR refR : Ω → Y)
    (hrefL : ∀ x, 0 < endpointFrequency refL x) (hrefR : ∀ y, 0 < endpointFrequency refR y)
    (hmomentL : ∑ x, endpointFrequency drawL x ^ 2 / endpointFrequency refL x ≤ (M : ℝ) / 4)
    (hmomentR : ∑ y, endpointFrequency drawR y ^ 2 / endpointFrequency refR y ≤ (M : ℝ) / 4) :
    ∃ good : Finset Ω, Fintype.card Ω ≤ 2 * good.card ∧
      (∀ x, Fintype.card {s : Ω // s ∈ good ∧ drawL s = x} ≤
        M * Fintype.card {s : Ω // refL s = x}) ∧
      (∀ y, Fintype.card {s : Ω // s ∈ good ∧ drawR s = y} ≤
        M * Fintype.card {s : Ω // refR s = y}) := by
  classical
  let badL := overloadedSamples M drawL refL
  let badR := overloadedSamples M drawR refR
  let bad := badL ∪ badR
  let good := (Finset.univ : Finset Ω) \ bad
  have hL : 4 * badL.card ≤ Fintype.card Ω :=
    overloadedSamples_card M drawL refL hM hΩ hrefL hmomentL
  have hR : 4 * badR.card ≤ Fintype.card Ω :=
    overloadedSamples_card M drawR refR hM hΩ hrefR hmomentR
  have hbad : bad.card ≤ badL.card + badR.card := Finset.card_union_le _ _
  have hgood : good.card + bad.card = Fintype.card Ω := by
    rw [← Finset.card_univ]
    exact Finset.card_sdiff_add_card_eq_card (Finset.subset_univ _)
  have hgoodL : ∀ s ∈ good, s ∉ overloadedSamples M drawL refL := by
    intro s hs h
    exact (Finset.mem_sdiff.mp hs).2 (Finset.mem_union_left _ h)
  have hgoodR : ∀ s ∈ good, s ∉ overloadedSamples M drawR refR := by
    intro s hs h
    exact (Finset.mem_sdiff.mp hs).2 (Finset.mem_union_right _ h)
  exact ⟨good, by omega, goodFiber_card M drawL refL good hgoodL,
    goodFiber_card M drawR refR good hgoodR⟩

/-- Bounded endpoint moments imply the 2-LDC dimension bound. -/
theorem endpointMoments_twoLDC (h2ldc : twoLDCLowerBoundProp) {k M : ℕ}
    {Ω X Y : Type*} [Fintype Ω] [Fintype X] [Fintype Y]
    (hk : 0 < k) (hM : 0 < M) (hΩ : 0 < Fintype.card Ω)
    (refL : Ω → X) (refR : Ω → Y) (drawL : Fin k → Ω → X) (drawR : Fin k → Ω → Y)
    (labelL : X → (Fin k → ZMod 2) →ₗ[ZMod 2] ZMod 2)
    (labelR : Y → (Fin k → ZMod 2) →ₗ[ZMod 2] ZMod 2)
    (hrefL : ∀ x, 0 < endpointFrequency refL x) (hrefR : ∀ y, 0 < endpointFrequency refR y)
    (hmomentL : ∀ i,
      ∑ x, endpointFrequency (drawL i) x ^ 2 / endpointFrequency refL x ≤ (M : ℝ) / 4)
    (hmomentR : ∀ i,
      ∑ y, endpointFrequency (drawR i) y ^ 2 / endpointFrequency refR y ≤ (M : ℝ) / 4)
    (hcorrect : ∀ b i s, labelL (drawL i s) b + labelR (drawR i s) b = b i) :
    (k : ℝ) ≤ 8 * M * Real.logb 2 (2 * (Fintype.card Ω : ℝ) * M) := by
  classical
  choose good hgood hcapL hcapR using fun i : Fin k =>
    boundedEndpointFibers M hM hΩ (drawL i) refL (drawR i) refR hrefL hrefR
      (hmomentL i) (hmomentR i)
  exact boundedDraws_twoLDC h2ldc hk hM hΩ refL refR drawL drawR labelL labelR
    good hgood hcapL hcapR (fun b i s _ => hcorrect b i s)

end LCCExpLB

open scoped BigOperators

namespace LCCExpLB

open Finset

/-- Applying a finite expectation identity to a singleton indicator gives its mass. -/
private theorem lcFrequency_of_expect {Ω X : Type*} [Fintype Ω] [Fintype X]
    (draw : Ω → X) (p : X → ℝ)
    (h : ∀ f : X → ℝ, (𝔼 q, f (draw q)) = 𝔼 x, p x * f x) (x : X) :
    endpointFrequency draw x = p x / (Fintype.card X : ℝ) := by
  classical
  let f (y : X) : ℝ := if y = x then 1 else 0
  rw [endpointFrequency_eq_expect]
  change (𝔼 q, f (draw q)) = _
  rw [h f, Fintype.expect_eq_sum_div_card]
  congr 1
  simp [f, mul_ite]

/-- The product law uses uniform layers and counting measure on terminals. -/
private theorem lcFrequency_prod_of_expect {Ω X T : Type*}
    [Fintype Ω] [Fintype X] [Fintype T] (draw : Ω → X × T) (p : X → T → ℝ)
    (h : ∀ f : X → T → ℝ,
      (𝔼 q, f (draw q).1 (draw q).2) = 𝔼 y, ∑ t, p y t * f y t) (x : X) (t : T) :
    endpointFrequency draw (x,t) = p x t / (Fintype.card X : ℝ) := by
  classical
  let f (y : X) (v : T) : ℝ := if y = x ∧ v = t then 1 else 0
  rw [endpointFrequency_eq_expect]
  trans (𝔼 q, f (draw q).1 (draw q).2)
  · apply Finset.expect_congr rfl
    intro q _
    simp only [f, Prod.ext_iff]
  · rw [h f, Fintype.expect_eq_sum_div_card]
    congr 1
    simp [f, ite_and, mul_ite, Finset.sum_ite_irrel]

section Frequencies

open ChainMoments

variable {V D : Type*} [Fintype V] [Fintype D] [Nonempty V] [Nonempty D]
  [DecidableEq V] {s : ℕ}

private theorem lcExpand_sample_expect (r : ℕ) (f : LCSamples V D s r → ℝ) :
    (𝔼 q : LCOmega V D s r, f q.2.2) = 𝔼 A, f A := by
  rw [lcAvg_prod]
  simp_rw [lcAvg_prod, Fintype.expect_const]

theorem lcFreq_leftDraw (side next : V → D → V) (r : ℕ) (u : V)
    (A : LCLayers V s r) :
    endpointFrequency (lcLeftDraw side next r u) A =
      L lcScore side next r u A / (Fintype.card (LCLayers V s r) : ℝ) := by
  apply lcFrequency_of_expect
  intro f
  change (𝔼 q : LCOmega V D s r, f (lcRun side next r u q.2.2).1) = _
  rw [lcExpand_sample_expect r (fun B => f (lcRun side next r u B).1),
    lcAvg_run side next r u (fun B _ => f B)]
  simp only [← Finset.sum_mul, ← L_def]

theorem lcFreq_rightDraw (side next : V → D → V) (r : ℕ) (u : V)
    (A : LCLayers V s r) (t : V) :
    endpointFrequency (lcRightDraw side next r u) (A,t) =
      P lcScore side next r u A t / (Fintype.card (LCLayers V s r) : ℝ) := by
  apply lcFrequency_prod_of_expect
  intro f
  change (𝔼 q : LCOmega V D s r,
    f (lcRun side next r u q.2.2).1 (lcRun side next r u q.2.2).2) = _
  rw [lcExpand_sample_expect r (fun B => f (lcRun side next r u B).1 (lcRun side next r u B).2)]
  exact lcAvg_run side next r u f

theorem lcFreq_leftRef (r : ℕ) (A : LCLayers V s r) :
    endpointFrequency (lcLeftRef (D := D) r) A =
      1 / (Fintype.card (LCLayers V s r) : ℝ) := by
  let p : LCLayers V s r → ℝ := fun _ => 1
  change endpointFrequency (lcLeftRef (D := D) r) A = p A / _
  apply lcFrequency_of_expect
  intro f
  change (𝔼 q : LCOmega V D s r, f (lcRaw r q.2.2)) = _
  rw [lcExpand_sample_expect r (fun B : LCSamples V D s r => f (lcRaw r B)),
    lcAvg_raw r f]
  simp [p]

theorem lcFreq_rightRef (side next : V → D → V) (r : ℕ)
    (A : LCLayers V s r) (t : V) :
    endpointFrequency (lcRightRef side next r) (A,t) =
      R lcScore side next r A t / (Fintype.card (LCLayers V s r) : ℝ) := by
  apply lcFrequency_prod_of_expect
  intro f
  change (𝔼 q : LCOmega V D s r,
    f (lcRef side next r q.1 q.2.1 q.2.2).1 (lcRef side next r q.1 q.2.1 q.2.2).2) = _
  rw [lcAvg_prod]
  simp_rw [lcAvg_prod]
  exact lcAvg_ref side next r f

theorem lcLeftRef_pos (r : ℕ) (A : LCLayers V s r) :
    0 < endpointFrequency (lcLeftRef (D := D) r) A := by
  rw [lcFreq_leftRef]
  positivity

theorem lcRightRef_pos (side next : V → D → V) (r : ℕ) (x : LCLayers V s r × V) :
    0 < endpointFrequency (lcRightRef side next r) x := by
  rcases x with ⟨A,t⟩
  rw [lcFreq_rightRef]
  exact div_pos (R_pos lcScore side next lcScore_nonneg r t A) (by positivity)

theorem lcMoment_left (side next : V → D → V) (r : ℕ) (u : V) :
    (∑ A : LCLayers V s r,
      endpointFrequency (lcLeftDraw side next r u) A ^ 2 /
        endpointFrequency (lcLeftRef (D := D) r) A) =
      𝔼 A : LCLayers V s r, L lcScore side next r u A ^ 2 := by
  rw [Fintype.expect_eq_sum_div_card, Finset.sum_div]
  apply Finset.sum_congr rfl
  intro A _
  rw [lcFreq_leftDraw, lcFreq_leftRef]
  have hcard : (Fintype.card (LCLayers V s r) : ℝ) ≠ 0 := by positivity
  field_simp

theorem lcMoment_right (side next : V → D → V) (r : ℕ) (u : V) :
    (∑ x : LCLayers V s r × V,
      endpointFrequency (lcRightDraw side next r u) x ^ 2 /
        endpointFrequency (lcRightRef side next r) x) = M (lcScore (s := s)) side next r u u := by
  rw [endpointMoment_eq_expect (lcRightDraw side next r u) (lcRightRef side next r)
    (P lcScore side next r u) (R lcScore side next r) Fintype.card_pos
    (lcFreq_rightDraw side next r u) (lcFreq_rightRef side next r)]
  simp only [M, pow_two]

theorem lcLeftMoment_le (side next : V → D → V) (hside : ∀ u, Function.Injective (side u))
    (r : ℕ) (u : V) :
    (∑ A : LCLayers V s r,
      endpointFrequency (lcLeftDraw side next r u) A ^ 2 /
        endpointFrequency (lcLeftRef (D := D) r) A) ≤
      (1 + (Fintype.card V : ℝ) / (((s + 1 : ℕ) : ℝ) * (Fintype.card D : ℝ))) ^ r := by
  rw [lcMoment_left]
  simpa only [pow_two, Nat.cast_add, Nat.cast_one, div_div] using
    (L_moment lcScore side next lcScore_nonneg ((Fintype.card V : ℝ) / (s + 1))
      (by positivity) lcAvg_score_mul hside r u u)

theorem lcRightMoment_le (side next : V → D → V) (hside : ∀ u, Function.Injective (side u))
    (hnext : ∀ u, Function.Injective (next u)) (r : ℕ) (u : V)
    (hsmall : (Fintype.card V : ℝ) / (((s + 1 : ℕ) : ℝ) * (Fintype.card D : ℝ)) ≤ 1 / 2) :
    (∑ x : LCLayers V s r × V,
      endpointFrequency (lcRightDraw side next r u) x ^ 2 /
        endpointFrequency (lcRightRef side next r) x) ≤
      ((r + 1 : ℕ) : ℝ) * (2 * ((Fintype.card V : ℝ) / (Fintype.card D : ℝ)) +
        (Fintype.card V : ℝ) *
          ((Fintype.card V : ℝ) / (((s + 1 : ℕ) : ℝ) * (Fintype.card D : ℝ))) ^ r) := by
  rw [lcMoment_right]
  have h : (Fintype.card V : ℝ) / (s + 1) / (Fintype.card D : ℝ) ≤ 1 / 2 := by
    simpa only [Nat.cast_add, Nat.cast_one, div_div] using hsmall
  simpa only [Nat.cast_add, Nat.cast_one, div_div] using
    (M_moment lcScore side next lcScore_nonneg lcAvg_score ((Fintype.card V : ℝ) / (s + 1))
      (by positivity) lcAvg_score_mul hside hnext h r u u)

end Frequencies

end LCCExpLB

open scoped BigOperators

namespace LCCExpLB

open Finset

/-- The main theorem, in its binary normal-form version: the blocklength of a
linear 3-query locally correctable code grows exponentially with the message
length — there is an absolute constant `C > 0` such that every normal-form
code satisfies `k ≤ C · (log₂ n)⁸ / δ²`, i.e. `n ≥ 2^{(δ² k / C)^{1/8}}`.
The linear 2-LDC lower bound is taken as a hypothesis. -/
theorem linear_3lcc_exp_lower_bound (h2ldc : twoLDCLowerBoundProp) :
    ∃ C : ℝ, 0 < C ∧ ∀ (n k d0 : ℕ) (δ : ℝ) (hkn : k ≤ n)
      (_ : NormalFormCode n k d0 hkn),
      2 ≤ n → 0 < δ → (d0 : ℝ) ≥ δ * n →
      (k : ℝ) ≤ C * (Real.logb 2 (n : ℝ)) ^ 8 / δ ^ 2 := by
  -- CHECKPOINT linear_3lcc_exp_lower_bound BEGIN
  classical
  refine ⟨10000000, by norm_num, ?_⟩
  intro n k d0 δ hkn code hn hδ hd
  by_cases hk : k = 0
  · subst k
    simp only [Nat.cast_zero]
    positivity
  have hkpos : 0 < k := Nat.pos_of_ne_zero hk
  have hnpos : 0 < n := by omega
  obtain ⟨hdpos, hdn⟩ := fb_code_degree_bounds code hnpos hδ hd
  letI : Nonempty (Fin n) := ⟨⟨0, hnpos⟩⟩
  letI : Nonempty (Fin d0) := ⟨⟨0, hdpos⟩⟩
  obtain ⟨a, b, next, ha, hb, hnext, hrels⟩ := fb_normalize_full code
  let r := Nat.clog 2 n
  let l := 8 * (r + 1) * (n / d0 + 1)
  let m := 32 * (r + 1) * (n / d0 + 1)
  let ρ : ℝ := (n : ℝ) / ((l : ℝ) * (d0 : ℝ))
  have hpar := fb_chain_parameters hn hdpos
  change 0 < r ∧ 0 < l ∧ 0 < m ∧ r + 1 ≤ 4 * n ∧
    ((r + 1 : ℕ) : ℝ) ≤ 4 * Real.logb 2 (n : ℝ) ∧
    0 ≤ ρ ∧ ρ ≤ 1 / (8 * ((r + 1 : ℕ) : ℝ)) ∧
    (1 + ρ) ^ r ≤ (m : ℝ) / 4 ∧
    ((r + 1 : ℕ) : ℝ) * (2 * ((n : ℝ) / (d0 : ℝ)) + n * ρ ^ r) ≤ (m : ℝ) / 4 at hpar
  obtain ⟨_, hl, hm, hrn, hrlog, _, hρsmall, hleft, hright⟩ := hpar
  let s := l - 1
  have hs : s + 1 = l := by dsimp [s]; omega
  have hρhalf : ρ ≤ 1 / 2 := by
    apply hρsmall.trans
    apply one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 2)
    have hr0 : 0 ≤ (r : ℝ) := by positivity
    push_cast
    linarith
  let Ω := LCOmega (Fin n) (Fin d0) s r
  have hΩ : 0 < Fintype.card Ω := Fintype.card_pos
  let g := fbRead code
  let root (i : Fin k) := Fin.castLE hkn i
  let refL : Ω → LCLayers (Fin n) s r := lcLeftRef r
  let refR : Ω → LCLayers (Fin n) s r × Fin n := lcRightRef b next r
  let drawL (i : Fin k) : Ω → LCLayers (Fin n) s r := lcLeftDraw a next r (root i)
  let drawR (i : Fin k) : Ω → LCLayers (Fin n) s r × Fin n := lcRightDraw b next r (root i)
  let labelL := fun A : LCLayers (Fin n) s r => lcLayersLabel g A
  let labelR := fun A : LCLayers (Fin n) s r × Fin n => lcLayersLabel g A.1 + g A.2
  have hLpos (A : LCLayers (Fin n) s r) : 0 < endpointFrequency refL A :=
    lcLeftRef_pos (D := Fin d0) r A
  have hRpos (A : LCLayers (Fin n) s r × Fin n) : 0 < endpointFrequency refR A :=
    lcRightRef_pos b next r A
  have hLmoment (i : Fin k) :
      (∑ x, endpointFrequency (drawL i) x ^ 2 / endpointFrequency refL x) ≤ (m : ℝ) / 4 := by
    have h := lcLeftMoment_le (s := s) a next ha r (root i)
    simp only [Fintype.card_fin, hs] at h
    exact h.trans hleft
  have hRmoment (i : Fin k) :
      (∑ x, endpointFrequency (drawR i) x ^ 2 / endpointFrequency refR x) ≤ (m : ℝ) / 4 := by
    have hsmall : (Fintype.card (Fin n) : ℝ) /
        (((s + 1 : ℕ) : ℝ) * (Fintype.card (Fin d0) : ℝ)) ≤ 1 / 2 := by
      simpa only [Fintype.card_fin, hs, ρ] using hρhalf
    have h := lcRightMoment_le b next hb hnext r (root i) hsmall
    simp only [Fintype.card_fin, hs] at h
    exact h.trans hright
  have hlabel (msg : Fin k → ZMod 2) (i : Fin k) (q : Ω) :
      labelL (drawL i q) msg + labelR (drawR i q) msg = msg i := by
    have hh := lcLabel_run g (fun x => ZModModule.add_self x) a b next hrels r (root i) q.2.2
    change labelL (drawL i q) + labelR (drawR i q) = g (root i) at hh
    have he := congrArg (fun f : (Fin k → ZMod 2) →ₗ[ZMod 2] ZMod 2 => f msg) hh
    simpa only [LinearMap.add_apply, g, root, fbRead_systematic, LinearMap.proj_apply] using he
  have hdim := endpointMoments_twoLDC h2ldc hkpos hm hΩ refL refR drawL drawR
    labelL labelR hLpos hRpos hLmoment hRmoment hlabel
  have hcard : Fintype.card Ω ≤ (r + 1) * n * d0 ^ r * l ^ r * n ^ (r * l) := by
    dsimp only [Ω]
    rw [lcCardOmega, Fintype.card_fin, Fintype.card_fin, hs]
  refine fb_lift_parameter_bound hn hdpos hdn hδ hd hrn hrlog (le_refl l) ?_ hΩ hm hcard hdim
  dsimp only [m]
  gcongr
  norm_num
  -- CHECKPOINT linear_3lcc_exp_lower_bound END


end LCCExpLB
