import Task.PermanentPrimalBox
import Task.CoverMinimal
import Task.WeightTables

/-! Lemma G: a nonzero graph-code word whose two block weights sum to at most six yields an
AJT vector over the field of five elements, assuming smaller dimensions.  The new shapes are
`(wt v, wt (A v)) ∈ {(1,4),(2,4),(1,5)}` and their mirrors; they are handled by regrouping
`m = t - 3` fixed vectors of the first basis into the second family. -/

noncomputable section

local instance : Fact (Nat.Prime 5) := ⟨by decide⟩

namespace AlonJaegerTarsi.PermanentApproach

open Finset Module Submodule Matrix

variable {n : ℕ}

variable {K E : Type*} [Field K] [AddCommGroup E] [Module K E]

/-- The span of the basis vectors with indices in a finite set. -/
def spanOn {n : ℕ} (b : Basis (Fin n) K E) (s : Finset (Fin n)) : Submodule K E :=
  span K (b '' (s : Set (Fin n)))

theorem finrank_spanOn {n : ℕ} (b : Basis (Fin n) K E) (s : Finset (Fin n)) :
    finrank K (spanOn b s) = s.card := by
  classical
  have hi : LinearIndependent K (fun i : (s : Set (Fin n)) => b i.1) :=
    b.linearIndependent.comp _ Subtype.val_injective
  rw [spanOn, Set.image_eq_range, finrank_span_eq_card hi]
  simp

theorem span_range_spanOn {n : ℕ} (b : Basis (Fin n) K E) (s : Finset (Fin n)) :
    span K (Set.range (fun i : ↥s => b i.1)) = spanOn b s := by
  unfold spanOn
  congr 1
  ext x
  simp

theorem spanOn_disjoint {n : ℕ} (b : Basis (Fin n) K E) (s s' : Finset (Fin n))
    (h : Disjoint s s') : Disjoint (spanOn b s) (spanOn b s') :=
  b.linearIndependent.disjoint_span_image (by simpa using h)

theorem mem_spanOn_compl {n : ℕ} (b : Basis (Fin n) K E) (M : Finset (Fin n)) (x : E) :
    x ∈ spanOn b Mᶜ ↔ ∀ i ∈ M, b.repr x i = 0 := by
  classical
  rw [spanOn, Basis.mem_span_image]
  constructor
  · intro h i hi
    by_contra hne
    exact (by simpa using h (Finsupp.mem_support_iff.mpr hne) : i ∉ M) hi
  · intro h i hi
    have : i ∉ M := fun hm => (Finsupp.mem_support_iff.mp hi) (h i hm)
    simpa using this

theorem finrank_le_of_disjoint_le_sup [FiniteDimensional K E] (W N Z : Submodule K E)
    (hd : Disjoint W N) (hle : N ≤ Z ⊔ W) : finrank K N ≤ finrank K Z := by
  have h1 := Submodule.finrank_sup_add_finrank_inf_eq W N
  rw [disjoint_iff.mp hd, finrank_bot] at h1
  have h2 : finrank K (W ⊔ N : Submodule K E) ≤ finrank K (Z ⊔ W : Submodule K E) :=
    Submodule.finrank_mono (sup_le le_sup_right hle)
  have h3 := Submodule.finrank_add_le_finrank_add_finrank Z W
  omega

/-- Invariants of a set `M` of fixed `B`-indices to be regrouped into the second family. -/
structure RegroupGood {n : ℕ} (B C : Basis (Fin n) K E) (s t M : Finset (Fin n)) : Prop where
  fixed : ∀ q ∈ M, q ∉ s
  disj : Disjoint (spanOn B M) (spanOn C tᶜ)
  cover : spanOn B Mᶜ ⊔ spanOn C t = ⊤

theorem spanOn_mono {n : ℕ} (b : Basis (Fin n) K E) {s s' : Finset (Fin n)} (h : s ⊆ s') :
    spanOn b s ≤ spanOn b s' :=
  span_mono (Set.image_mono (by exact_mod_cast h))

theorem spanOn_univ {n : ℕ} (b : Basis (Fin n) K E) : spanOn b Finset.univ = ⊤ := by
  simp [spanOn, Basis.span_eq]

theorem spanOn_union {n : ℕ} [DecidableEq (Fin n)] (b : Basis (Fin n) K E) (s s' : Finset (Fin n)) :
    spanOn b (s ∪ s') = spanOn b s ⊔ spanOn b s' := by
  simp [spanOn, Set.image_union, span_union]

theorem spanOn_insert {n : ℕ} [DecidableEq (Fin n)] (b : Basis (Fin n) K E) (q : Fin n)
    (s : Finset (Fin n)) : spanOn b (insert q s) = span K {b q} ⊔ spanOn b s := by
  simp [spanOn, Set.image_insert_eq, span_insert]

theorem regroup_empty {n : ℕ} (B C : Basis (Fin n) K E) (s t : Finset (Fin n)) :
    RegroupGood B C s t ∅ := by
  refine ⟨by simp, ?_, ?_⟩
  · simp [spanOn]
  · simp [spanOn_univ]

theorem disj_insert {n : ℕ} (B C : Basis (Fin n) K E) (t M0 : Finset (Fin n)) (q : Fin n)
    (hd : Disjoint (spanOn B M0) (spanOn C tᶜ))
    (hq : B q ∉ spanOn B M0 ⊔ spanOn C tᶜ) :
    Disjoint (spanOn B (insert q M0)) (spanOn C tᶜ) := by
  classical
  rw [spanOn_insert]
  exact Disjoint.disjoint_sup_left_of_disjoint_sup_right hd
    (disjoint_span_singleton_of_notMem hq).symm

theorem cover_insert {n : ℕ} (B C : Basis (Fin n) K E) (t M0 : Finset (Fin n)) (q : Fin n)
    (hc : spanOn B M0ᶜ ⊔ spanOn C t = ⊤) (hq : q ∉ M0) (τ : E) (hτH : τ ∈ spanOn B M0ᶜ)
    (hτT : τ ∈ spanOn C t) (hne : B.repr τ q ≠ 0) :
    spanOn B (insert q M0)ᶜ ⊔ spanOn C t = ⊤ := by
  classical
  apply top_unique
  rw [← hc]
  refine sup_le (fun h hh => ?_) le_sup_right
  set c := B.repr h q / B.repr τ q with hcdef
  have hmem : h - c • τ ∈ spanOn B (insert q M0)ᶜ := by
    rw [mem_spanOn_compl]
    intro j hj
    rcases Finset.mem_insert.mp hj with rfl | hj
    · simp only [map_sub, map_smul, Finsupp.coe_sub, Finsupp.coe_smul, Pi.sub_apply,
        Pi.smul_apply, smul_eq_mul, hcdef]
      field_simp
      ring
    · simp [(mem_spanOn_compl B M0 h).mp hh j hj, (mem_spanOn_compl B M0 τ).mp hτH j hj]
  have : h = (h - c • τ) + c • τ := by abel
  rw [this]
  exact Submodule.add_mem_sup hmem (Submodule.smul_mem _ _ hτT)

theorem regroup_extend [FiniteDimensional K E] {n : ℕ} (hdim : finrank K E = n)
    (B C : Basis (Fin n) K E) (s t M0 : Finset (Fin n))
    (hg : RegroupGood B C s t M0) (hlt : s.card + 2 * M0.card < t.card) :
    ∃ q, q ∉ M0 ∧ q ∉ s ∧ RegroupGood B C s t (insert q M0) := by
  classical
  by_contra! h
  let H := spanOn B M0ᶜ
  let T := spanOn C t
  let WC := spanOn C tᶜ
  have hdisjT : Disjoint WC T := spanOn_disjoint C tᶜ t disjoint_compl_left
  have hN : finrank K (H ⊓ T : Submodule K E) + M0.card = t.card := by
    have h1 := Submodule.finrank_sup_add_finrank_inf_eq H T
    rw [hg.cover, finrank_top, hdim, finrank_spanOn, finrank_spanOn, Finset.card_compl,
      Fintype.card_fin] at h1
    have : M0.card ≤ n := by simpa using Finset.card_le_univ M0
    omega
  have hper (q : Fin n) (hq0 : q ∉ M0) (hqs : q ∉ s) :
      B q ∈ spanOn B M0 ⊔ WC ∨ ∀ τ ∈ H ⊓ T, B.repr τ q = 0 := by
    by_contra hh
    push Not at hh
    obtain ⟨hh1, τ, hτ, hτq⟩ := hh
    refine h q hq0 hqs ⟨?_, disj_insert B C t M0 q hg.disj hh1,
      cover_insert B C t M0 q hg.cover hq0 τ hτ.1 hτ.2 hτq⟩
    intro q' hq'
    rcases Finset.mem_insert.mp hq' with rfl | hq'
    · exact hqs
    · exact hg.fixed q' hq'
  have hle : (H ⊓ T : Submodule K E) ≤ (spanOn B s ⊔ spanOn B M0) ⊔ WC := by
    intro τ hτ
    rw [← B.sum_repr τ]
    refine Submodule.sum_mem _ (fun i _ => ?_)
    by_cases hi : i ∈ s
    · exact mem_sup_left (mem_sup_left (Submodule.smul_mem _ _ (subset_span ⟨i, hi, rfl⟩)))
    by_cases hi0 : i ∈ M0
    · rw [(mem_spanOn_compl B M0 τ).mp hτ.1 i hi0, zero_smul]
      exact zero_mem _
    rcases hper i hi0 hi with hh | hh
    · refine Submodule.smul_mem _ _ ?_
      exact (sup_le_sup_right le_sup_right WC) hh
    · rw [hh τ hτ, zero_smul]
      exact zero_mem _
  have h2 := finrank_le_of_disjoint_le_sup WC (H ⊓ T) _ (hdisjT.mono_right inf_le_right) hle
  have h3 := Submodule.finrank_add_le_finrank_add_finrank (spanOn B s) (spanOn B M0)
  rw [finrank_spanOn, finrank_spanOn] at h3
  omega

theorem exists_regroup_one [FiniteDimensional K E] {n : ℕ} (hdim : finrank K E = n)
    (B C : Basis (Fin n) K E) (s t : Finset (Fin n)) (hst : s.card < t.card) :
    ∃ M, RegroupGood B C s t M ∧ M.card = 1 := by
  classical
  obtain ⟨q, hq0, _, hg⟩ := regroup_extend hdim B C s t ∅ (regroup_empty B C s t) (by simpa using hst)
  exact ⟨_, hg, by simp⟩

theorem exists_regroup_two [FiniteDimensional K E] {n : ℕ} (hdim : finrank K E = n)
    (B C : Basis (Fin n) K E) (s t : Finset (Fin n)) (hst : s.card + 2 < t.card) :
    ∃ M, RegroupGood B C s t M ∧ M.card = 2 := by
  classical
  obtain ⟨q, hq0, _, hg⟩ := regroup_extend hdim B C s t ∅ (regroup_empty B C s t) (by simp; omega)
  obtain ⟨r, hr0, _, hg'⟩ := regroup_extend hdim B C s t _ hg (by simp; omega)
  exact ⟨_, hg', by rw [Finset.card_insert_of_notMem hr0]; simp⟩

theorem spanOn_le_normalized {n : ℕ} (b : Basis (Fin n) K E) (d : E →ₗ[K] K) (s : Finset (Fin n))
    (P : Finset E) (hs : ∀ i ∈ s, d (b i) ≠ 0) (hp : ∀ i ∈ s, (d (b i))⁻¹ • b i ∈ P) :
    spanOn b s ≤ span K (P : Set E) := by
  refine span_le.mpr ?_
  rintro _ ⟨i, hi, rfl⟩
  have he : b i = d (b i) • ((d (b i))⁻¹ • b i) := by simp [smul_smul, hs i hi]
  exact he ▸ Submodule.smul_mem _ _ (subset_span (hp i hi))

/-- Regrouping version of `avoidBasesOfWeightBox`: the fixed vectors `B q`, `q ∈ M`, are moved
from the first avoidance family to the second one. -/
theorem avoidBasesOfRegrouping [Fintype K] [DecidableEq K] [Finite E] [FiniteDimensional K E]
    {n : ℕ} (hsmall : Cover.Below K n) (hdim : finrank K E = n)
    (B C : Basis (Fin n) K E) (d : E →ₗ[K] K) (s t M : Finset (Fin n))
    (hsz : ∀ i, i ∈ s ↔ d (B i) ≠ 0) (htz : ∀ j, j ∈ t ↔ d (C j) ≠ 0)
    (hg : RegroupGood B C s t M) (k : ℕ) (hk0 : 0 < k) (hs1 : 1 ≤ s.card)
    (hk1 : k < s.card + M.card) (hk2 : M.card + k < t.card)
    (hk3 : s.card + t.card < Fintype.card K + k) :
    ∃ L : E →ₗ[K] K, (∀ i, L (B i) ≠ 0) ∧ (∀ i, L (C i) ≠ 0) := by
  classical
  let norm (x : E) := (d x)⁻¹ • x
  let P := s.image (fun i => norm (B i)) ∪ t.image (fun i => norm (C i))
  have hPB (i) (hi : i ∈ s) : norm (B i) ∈ P :=
    mem_union_left _ (mem_image_of_mem _ hi)
  have hPC (i) (hi : i ∈ t) : norm (C i) ∈ P :=
    mem_union_right _ (mem_image_of_mem _ hi)
  have hP : P.Nonempty := by
    obtain ⟨i, hi⟩ := card_pos.mp (show 0 < s.card by omega)
    exact ⟨_, hPB i hi⟩
  have hPs : spanOn B s ≤ span K (P : Set E) :=
    spanOn_le_normalized B d s P (fun i hi => (hsz i).mp hi) hPB
  have hPt : spanOn C t ≤ span K (P : Set E) :=
    spanOn_le_normalized C d t P (fun i hi => (htz i).mp hi) hPC
  have hMs : M ⊆ sᶜ := fun q hq => mem_compl.mpr (hg.fixed q hq)
  let U := spanOn B (sᶜ \ M)
  let WC := spanOn C tᶜ
  let V := spanOn B M ⊔ WC
  have hU : U ⊔ span K (P : Set E) = ⊤ := by
    apply top_unique
    rw [← hg.cover]
    refine sup_le ?_ (hPt.trans le_sup_right)
    have : spanOn B Mᶜ ≤ U ⊔ spanOn B s := by
      rw [← spanOn_union]
      apply spanOn_mono
      intro i hi
      by_cases his : i ∈ s
      · exact mem_union_right _ his
      · exact mem_union_left _ (mem_sdiff.mpr ⟨mem_compl.mpr his, mem_compl.mp hi⟩)
    exact this.trans (sup_le_sup_left hPs _)
  have hV : V ⊔ span K (P : Set E) = ⊤ := by
    apply top_unique
    rw [← spanOn_univ C]
    have : spanOn C (tᶜ ∪ t) ≤ V ⊔ span K (P : Set E) := by
      rw [spanOn_union]
      exact sup_le (le_sup_right.trans le_sup_left) (hPt.trans le_sup_right)
    rwa [Finset.union_comm, Finset.union_compl] at this
  have hu : finrank K U + (s.card + M.card) = n := by
    simp only [U, finrank_spanOn]
    rw [card_sdiff_of_subset hMs, card_compl, Fintype.card_fin]
    have : s.card ≤ n := by simpa using card_le_univ s
    have : M.card ≤ n - s.card := by
      have := card_le_card hMs
      rwa [card_compl, Fintype.card_fin] at this
    omega
  have hv : finrank K V + t.card ≤ n + M.card := by
    have h1 := Submodule.finrank_add_le_finrank_add_finrank (spanOn B M) WC
    simp only [V, WC, finrank_spanOn, card_compl, Fintype.card_fin] at h1 ⊢
    have : t.card ≤ n := by simpa using card_le_univ t
    omega
  obtain ⟨S, hUS, hVS, hS, hcount⟩ := exists_projected_ties P hP U V hU hV k
    (by omega) (by omega)
  have hquot : finrank K (E ⧸ S) < n := by
    have h := S.finrank_quotient_add_finrank
    omega
  let u := fun i : ↥(sᶜ \ M) => B i.1
  let v := fun x : ↥M ⊕ ↥tᶜ => Sum.elim (fun q : ↥M => B q.1) (fun j : ↥tᶜ => C j.1) x
  have hui : LinearIndependent K u := B.linearIndependent.comp _ Subtype.val_injective
  have hvB : LinearIndependent K (fun q : ↥M => B q.1) :=
    B.linearIndependent.comp _ Subtype.val_injective
  have hvC : LinearIndependent K (fun j : ↥tᶜ => C j.1) :=
    C.linearIndependent.comp _ Subtype.val_injective
  have hrB : span K (Set.range (fun q : ↥M => B q.1)) = spanOn B M := by
    exact span_range_spanOn B M
  have hrC : span K (Set.range (fun j : ↥tᶜ => C j.1)) = WC := by
    exact span_range_spanOn C tᶜ
  have hvi : LinearIndependent K v := by
    refine LinearIndependent.sum_type hvB hvC ?_
    rw [hrB, hrC]
    exact hg.disj
  have hrU : span K (Set.range u) = U := by
    exact span_range_spanOn B (sᶜ \ M)
  have hrV : span K (Set.range v) = V := by
    simp only [v, Set.Sum.elim_range, span_union, hrB, hrC, V]
  obtain ⟨L, havoid, hker⟩ := Cover.avoidThroughQuotient hsmall hui hvi S hquot
    (by rw [hrU]; exact hUS) (by rw [hrV]; exact hVS)
  let q := S.liftQ L hker
  let bad := (P.image S.mkQ).image fun z => -(q z)
  have hbad : bad.card < Fintype.card K := by
    have hb : bad.card ≤ (P.image S.mkQ).card := card_image_le
    have hcard : P.card ≤ s.card + t.card :=
      (card_union_le _ _).trans (Nat.add_le_add card_image_le card_image_le)
    omega
  obtain ⟨c, _, hc⟩ := exists_mem_notMem_of_card_lt_card (t := univ) hbad
  let f := L + c • d
  have good (x : E) (hz : d x ≠ 0) (hx : norm x ∈ P) : f x ≠ 0 := by
    intro hf
    change L x + c * d x = 0 at hf
    have hr : -(q (S.mkQ (norm x))) = c := by
      change -(L ((d x)⁻¹ • x)) = c
      rw [map_smul, smul_eq_mul]
      field_simp
      linear_combination -hf
    exact hc (hr ▸ mem_image_of_mem _ (mem_image_of_mem _ hx))
  refine ⟨f, fun i => ?_, fun j => ?_⟩
  · by_cases hi : i ∈ s
    · exact good _ ((hsz i).mp hi) (hPB i hi)
    · have hz : d (B i) = 0 := not_ne_iff.mp (fun hh => hi ((hsz i).mpr hh))
      by_cases hiM : i ∈ M
      · simpa [f, hz, v] using havoid.2 (Sum.inl ⟨i, hiM⟩)
      · simpa [f, hz, u] using havoid.1 ⟨i, mem_sdiff.mpr ⟨mem_compl.mpr hi, hiM⟩⟩
  · by_cases hj : j ∈ t
    · exact good _ ((htz j).mp hj) (hPC j hj)
    · have hz : d (C j) = 0 := not_ne_iff.mp (fun hh => hj ((htz j).mpr hh))
      simpa [f, hz, v] using havoid.2 (Sum.inr ⟨j, mem_compl.mpr hj⟩)

open WeightTransform in
/-- The shapes `(s,t)` with `1 ≤ s < t`, `4 ≤ t`, `s + t ≤ 6`. -/
theorem hasAJTVector_of_regroup_shape (hsmall : Cover.Below (ZMod 5) n)
    (A : Matrix (Fin n) (Fin n) (ZMod 5)) (hA : A.det ≠ 0)
    (v : Fin n → ZMod 5) (hs1 : 1 ≤ wt v) (hst : wt v < wt (A *ᵥ v)) (ht4 : 4 ≤ wt (A *ᵥ v))
    (hsum : wt v + wt (A *ᵥ v) ≤ 6) : HasAJTVector A := by
  classical
  let B := Pi.basisFun (ZMod 5) (Fin n)
  let C := basisOfPiSpaceOfLinearIndependent (Matrix.linearIndependent_rows_of_det_ne_zero hA)
  have hC (i) : C i = A i := congrFun (coe_basisOfPiSpaceOfLinearIndependent _) i
  have hrow (w : Fin n → ZMod 5) (i : Fin n) : B.constr (ZMod 5) w (C i) = (A *ᵥ w) i := by
    rw [hC, Basis.constr_apply_fintype]
    rfl
  let d := B.constr (ZMod 5) v
  have hd (i) : d (B i) = v i := B.constr_basis _ _ _
  let s := univ.filter fun i => d (B i) ≠ 0
  let t := univ.filter fun i => d (C i) ≠ 0
  have hsz (i) : i ∈ s ↔ d (B i) ≠ 0 := by simp [s]
  have htz (i) : i ∈ t ↔ d (C i) ≠ 0 := by simp [t]
  have hsc : s.card = wt v := by simp only [s, hd, wt]
  have htc : t.card = wt (A *ᵥ v) := by simp only [t, d, hrow, wt]
  have hdim : finrank (ZMod 5) (Fin n → ZMod 5) = n := by simp
  obtain ⟨M, hg, hM⟩ : ∃ M, RegroupGood B C s t M ∧ M.card = t.card - 3 := by
    by_cases h4 : t.card = 4
    · obtain ⟨M, hg, hM⟩ := exists_regroup_one hdim B C s t (by omega)
      exact ⟨M, hg, by omega⟩
    · obtain ⟨M, hg, hM⟩ := exists_regroup_two hdim B C s t (by omega)
      exact ⟨M, hg, by omega⟩
  obtain ⟨L, hB, hC'⟩ := avoidBasesOfRegrouping hsmall hdim B C d s t M hsz htz hg
    (s.card + t.card - 4) (by omega) (by omega) (by omega) (by omega)
    (by rw [ZMod.card]; omega)
  let x (i : Fin n) := L (B i)
  have hL : B.constr (ZMod 5) x = L := B.ext (fun i => B.constr_basis _ _ _)
  refine ⟨x, hB, fun i => ?_⟩
  rw [← hrow x i, hL]
  exact hC' i

end AlonJaegerTarsi.PermanentApproach

namespace AlonJaegerTarsi.WeightTransform

open Finset Matrix

/-- A nonzero graph-code word whose two block weights sum to at most six yields an AJT vector,
assuming the result in strictly smaller dimensions (field of five elements). -/
theorem hasAJTVector_of_weight_sum_le_six {n : ℕ} (hsmall : Cover.Below (ZMod 5) n)
    (A : Matrix (Fin n) (Fin n) (ZMod 5)) (hA : A.det ≠ 0)
    (v : Fin n → ZMod 5) (hv : v ≠ 0) (hw : wt v + wt (A *ᵥ v) ≤ 6) : HasAJTVector A := by
  classical
  have hs1 : 1 ≤ wt v := Nat.one_le_iff_ne_zero.mpr (fun h => hv ((wt_eq_zero v).mp h))
  have hAv : A *ᵥ v ≠ 0 := by
    intro h
    have hu : IsUnit A.det := isUnit_iff_ne_zero.mpr hA
    have := (Matrix.mulVec_injective_iff_isUnit.mpr ((Matrix.isUnit_iff_isUnit_det A).mpr hu))
      (h.trans (A.mulVec_zero).symm)
    exact hv this
  have ht1 : 1 ≤ wt (A *ᵥ v) := Nat.one_le_iff_ne_zero.mpr (fun h => hAv ((wt_eq_zero _).mp h))
  by_cases hbox : max (wt v) (wt (A *ᵥ v)) + 1 < Fintype.card (ZMod 5)
  · exact PermanentApproach.hasAJTVector_of_weight_box hsmall A hA v hv hbox
  rw [ZMod.card] at hbox
  by_cases hdir : wt v < wt (A *ᵥ v)
  · exact PermanentApproach.hasAJTVector_of_regroup_shape hsmall A hA v hs1 hdir (by omega) hw
  · -- mirror: use the inverse matrix and the word `A v`
    have unit : IsUnit A.det := isUnit_iff_ne_zero.mpr hA
    have hinv : A⁻¹.det ≠ 0 := by simpa using inv_ne_zero hA
    have hback : A⁻¹ *ᵥ (A *ᵥ v) = v := by
      simp [mulVec_mulVec, A.nonsing_inv_mul unit]
    have hwt' : wt (A⁻¹ *ᵥ (A *ᵥ v)) = wt v := by rw [hback]
    obtain ⟨x, hx, hx'⟩ := PermanentApproach.hasAJTVector_of_regroup_shape hsmall A⁻¹ hinv
      (A *ᵥ v) ht1 (by omega) (by omega) (by omega)
    exact ⟨A⁻¹ *ᵥ x, hx', by simpa [mulVec_mulVec, A.mul_nonsing_inv unit] using hx⟩

theorem primal_counts_zero_of_sum_le_six {n : ℕ} (hsmall : Cover.Below (ZMod 5) n)
    (A : Matrix (Fin n) (Fin n) (ZMod 5)) (hA : A.det ≠ 0) (hbad : ¬HasAJTVector A)
    (i j : ℕ) (hi : 0 < i) (hij : i + j ≤ 6) : counts A i j = 0 := by
  classical
  unfold counts
  rw [Finset.card_eq_zero]
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨hxi, hyj⟩ := (mem_filter.mp hx).2
  have hxn : x ≠ 0 := by
    intro he
    rw [he, wt_zero] at hxi
    omega
  exact hbad (hasAJTVector_of_weight_sum_le_six hsmall A hA x hxn (by omega))

end AlonJaegerTarsi.WeightTransform
