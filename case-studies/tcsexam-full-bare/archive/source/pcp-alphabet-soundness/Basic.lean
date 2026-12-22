/-
Self-contained statement layer for a theorem in PCP combinatorics: a
counting bound on maximal zoom-out function pairs behind a near-optimal
alphabet-soundness tradeoff.

The fixed part (everything above the end-of-fixed-part marker line) is the
definition layer the main theorem's statement needs: the Grassmann domain,
zoom restrictions and their uniform measures, tables and agreement,
codimension notions, `(C, ζ)`-maximal zoom-out function pairs, the
parameters ξ and t, and the two packaged power sources
`ManyZoomoutsRefinement` and `GenericZoomSampling`.  Fidelity notes live in
`tests/reference/`.
-/

import Mathlib

namespace PCPAlphabetSoundness

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-! ## Fintype infrastructure (noncomputable, via finiteness of `F^n`) -/

noncomputable instance submoduleElemFintype {n : ℕ} (S : Submodule F (Fin n → F)) :
    Fintype S :=
  Fintype.ofFinite _

noncomputable instance submoduleFinite {n : ℕ} : Finite (Submodule F (Fin n → F)) :=
  Finite.of_injective (fun S : Submodule F (Fin n → F) => (S : Set (Fin n → F)))
    SetLike.coe_injective

noncomputable instance submoduleFintype {n : ℕ} : Fintype (Submodule F (Fin n → F)) :=
  Fintype.ofFinite _

noncomputable instance linearMapFinite {n : ℕ} (W : Submodule F (Fin n → F)) :
    Finite (W →ₗ[F] F) :=
  Finite.of_injective (fun f : W →ₗ[F] F => (f : W → F))
    (fun f g h => DFunLike.ext f g (fun x => congrFun h x))

noncomputable instance linearMapFintype {n : ℕ} (W : Submodule F (Fin n → F)) :
    Fintype (W →ₗ[F] F) :=
  Fintype.ofFinite _

noncomputable instance zoomPairFintype {n : ℕ} :
    Fintype (Σ W : Submodule F (Fin n → F), (W →ₗ[F] F)) :=
  Fintype.ofFinite _


/-! ## The Grassmann domain, zoom restrictions, and zoom measures -/

/-- The Grassmann domain `Grass_q(n, ℓ)`: all `ℓ`-dimensional subspaces
of `F^n`. -/
noncomputable def grass (F : Type*) [Field F] [Fintype F] [DecidableEq F] (n ℓ : ℕ) :
    Finset (Submodule F (Fin n → F)) :=
  Finset.univ.filter fun S => Module.finrank F S = ℓ

/-- The zoom restriction `Zoom_ℓ[Q, W]`: the `ℓ`-dimensional subspaces
`L` with `Q ⊆ L ⊆ W`. `Q` is the zoom-in and `W` the zoom-out. -/
noncomputable def zoom (F : Type*) [Field F] [Fintype F] [DecidableEq F] (n ℓ : ℕ)
    (Q W : Submodule F (Fin n → F)) : Finset (Submodule F (Fin n → F)) := by
  classical
  exact (grass F n ℓ).filter fun L => Q ≤ L ∧ L ≤ W

/-- The measure of a predicate under the zoom-in/zoom-out pair `(Q, W)` — the
`μ_{Q,W}`: the fraction of `L ∈ Zoom_ℓ[Q, W]`
satisfying the predicate, as a rational number (0 if the zoom is empty). -/
noncomputable def zoomProb (F : Type*) [Field F] [Fintype F] [DecidableEq F] (n ℓ : ℕ)
    (Q W : Submodule F (Fin n → F)) (P : Submodule F (Fin n → F) → Prop) : ℚ := by
  classical
  exact (((zoom F n ℓ Q W).filter P).card : ℚ) / ((zoom F n ℓ Q W).card : ℚ)

/-! ## Tables and agreement -/

/-- A table assigning to each subspace of `F^n` a linear function on it
(only the values on subspaces of the relevant dimension are ever read). -/
def Tab (F : Type*) [Field F] [Fintype F] [DecidableEq F] (n : ℕ) :=
  ∀ L : Submodule F (Fin n → F), (L →ₗ[F] F)

/-- The agreement predicate "`g|_L ≡ T[L]`": the table value at `L`
equals the restriction of the linear function `g : W → F` to `L ⊆ W`. -/
def agreeOnZoom {n : ℕ} (T : Tab F n) {W : Submodule F (Fin n → F)} (g : W →ₗ[F] F)
    (L : Submodule F (Fin n → F)) : Prop :=
  ∀ h : L ≤ W, T L = g.comp (Submodule.inclusion h)


/-! ## Codimension notions -/

/-- The codimension of `W` inside `Wamb` (nat subtraction; meaningful when
`W ≤ Wamb`). -/
noncomputable def relCodim {n : ℕ} (Wamb W : Submodule F (Fin n → F)) : ℕ :=
  Module.finrank F Wamb - Module.finrank F W

/-- The codimension of `W` inside the ambient space `F^n`. -/
noncomputable def ambCodim {n : ℕ} (W : Submodule F (Fin n → F)) : ℕ :=
  n - Module.finrank F W

/-! ## (C, ζ)-maximal zoom-out function pairs -/

/-- A zoom-out, function pair `(W, g)` with `Q ⊆ W` is `(C, ζ)`-maximal with
respect to `T` on `Q` if `g` agrees with `T` on at least a `C`-fraction of
`Zoom_ℓ[Q, W]`, and no proper extension `(W'', g'')` with `g''|_W = g`
reaches agreement `ζ·C`. In the case `Q = ⊥` this is simply called
"(C, ζ)-maximal with respect to T". -/
def IsMaximalPair {n : ℕ} (T : Tab F n) (ℓ : ℕ) (Q : Submodule F (Fin n → F)) (C ζ : ℝ)
    (W : Submodule F (Fin n → F)) (g : W →ₗ[F] F) : Prop :=
  Q ≤ W ∧
  C ≤ (zoomProb F n ℓ Q W (agreeOnZoom T g) : ℝ) ∧
  ∀ {W'' : Submodule F (Fin n → F)} (hWW : W ≤ W''), W ≠ W'' →
    ∀ g'' : W'' →ₗ[F] F, g''.comp (Submodule.inclusion hWW) = g →
      (zoomProb F n ℓ Q W'' (agreeOnZoom T g'') : ℝ) < ζ * C

/-! ## The constant parameters -/

/-- The parameter `ξ := δ⁵`. -/
def xiParam (δ : ℝ) : ℝ := δ ^ 5

/-- The parameter `t := (2^{2+10/δ₂})!`, with `δ₂ := ξ/100`; shipped with
a ceiling. -/
noncomputable def tParam (δ : ℝ) : ℕ := (⌈(2 : ℝ) ^ (2 + 10 / (xiParam δ / 100))⌉₊).factorial

/-! ## Packaged power source: the many-zoomouts refinement -/

/-- The many-zoomouts refinement — the formal version of the source
proof's main technical component — packaged as a hypothesis (its proof uses
an optimal level-d inequality and a linearity test, both far outside this
task's scope). Statement transcribed from the source text, including the
standing assumption that the ambient dimension `n` is at least
`2^{100}·q^ℓ`. The side condition `1 ≤ r` is added, and the first
conclusion item is shipped in the uniform-codimension form the source proof
delivers and consumes (a single `s` with `1 ≤ s ≤ r`, every member strictly
contained in `A` of codimension `s` inside `A`, pairwise intersections of
codimension `2s` inside `A`), in place of the printed per-member
"codimension r' < r with respect to A". -/
def ManyZoomoutsRefinement (F : Type*) [Field F] [Fintype F] [DecidableEq F] : Prop :=
  ∀ {δ : ℝ} (_ : 0 < δ), ∃ ℓ₀ : ℕ, ∀ {ℓ : ℕ}, ℓ₀ ≤ ℓ →
    ∀ {n : ℕ} (_ : (2 : ℝ) ^ 100 * (Fintype.card F : ℝ) ^ ℓ ≤ (n : ℝ))
    (T : Tab F n) {r : ℕ} (_ : 1 ≤ r) (_ : (r : ℝ) ≤ 10 / δ) {C : ℝ}
    (_ : (Fintype.card F : ℝ) ^ (-2 * (1 - δ ^ 5) * (ℓ : ℝ)) ≤ C)
    {N : ℕ} (pairs : Fin N → (Σ W : Submodule F (Fin n → F), (W →ₗ[F] F)))
    (_ : (Fintype.card F : ℝ) ^
          (100 * ((tParam δ - 1).factorial : ℝ) * (r : ℝ) ^ 2 * (ℓ : ℝ) / xiParam δ) ≤ (N : ℝ))
    (_ : ∀ i, ambCodim (pairs i).1 = r)
    (_ : Function.Injective fun i => (pairs i).1)
    (_ : ∀ i, C ≤ (zoomProb F n (2 * ℓ) ⊥ (pairs i).1 (agreeOnZoom T (pairs i).2) : ℝ)),
    ∃ (A : Submodule F (Fin n → F)) (h' : A →ₗ[F] F) (sub : Finset (Fin N)) (s : ℕ),
      1 ≤ s ∧ s ≤ r ∧
      (Fintype.card F : ℝ) ^ (50 * (r : ℝ) * (ℓ : ℝ) / xiParam δ) ≤ (sub.card : ℝ) ∧
      (∀ i ∈ sub, (pairs i).1 < A ∧ relCodim A (pairs i).1 = s) ∧
      (∀ i ∈ sub, ∀ j ∈ sub, i ≠ j →
        relCodim A ((pairs i).1 ⊓ (pairs j).1) = 2 * s) ∧
      ∀ i ∈ sub, ∃ hle : (pairs i).1 ≤ A, h'.comp (Submodule.inclusion hle) = (pairs i).2

/-! ## Packaged power source: sampling over a generic family -/

/-- The measure `ν_S`: pick `W ∈ S` uniformly, then
`L ∈ Zoom_j[Q, W]` uniformly; the value on `ℒ` as a real number (0 if `S` is
empty). -/
noncomputable def nuMeas (F : Type*) [Field F] [Fintype F] [DecidableEq F] {n : ℕ}
    (S : Finset (Submodule F (Fin n → F))) (j : ℕ) (Q : Submodule F (Fin n → F))
    (ℒ : Finset (Submodule F (Fin n → F))) : ℝ := by
  classical
  exact (∑ W ∈ S, ((((zoom F n j Q W).filter (· ∈ ℒ)).card : ℝ) /
      ((zoom F n j Q W).card : ℝ))) / (S.card : ℝ)

/-- The generic-family sampling bound, packaged as a hypothesis (its
proof is a Chebyshev argument over subspace-counting asymptotics): over a
2-generic family `S` of codimension-`r` subspaces of `Wamb`,
all containing the `a`-dimensional `Q`, the measures `ν_S` and the uniform
measure on `Zoom_j[Q, Wamb]` are `3·q^{(r/2)(j-a)}/√|S|`-close on every set
`ℒ ⊆ Zoom_j[Q, Wamb]`, provided `j ≥ 2^{100·r²·a²}` and
`dim(Wamb) ≥ 2^{100}·j`. -/
def GenericZoomSampling (F : Type*) [Field F] [Fintype F] [DecidableEq F] : Prop :=
  ∀ {n : ℕ} (Wamb : Submodule F (Fin n → F)) {a r j : ℕ}
    (_ : 2 ^ (100 * r ^ 2 * a ^ 2) ≤ j) (_ : 2 ^ 100 * j ≤ Module.finrank F Wamb)
    {Q : Submodule F (Fin n → F)} (_ : Q ≤ Wamb) (_ : Module.finrank F Q = a)
    {S : Finset (Submodule F (Fin n → F))} (_ : S.Nonempty)
    (_ : ∀ W ∈ S, W ≤ Wamb ∧ relCodim Wamb W = r ∧ Q ≤ W)
    (_ : ∀ T₂ : Finset (Submodule F (Fin n → F)), T₂ ⊆ S → T₂.card = 2 →
      relCodim Wamb (T₂.inf id) = 2 * r)
    (ℒ : Finset (Submodule F (Fin n → F))) (_ : ℒ ⊆ zoom F n j Q Wamb),
    |nuMeas F S j Q ℒ - (zoomProb F n j Q Wamb (· ∈ ℒ) : ℝ)| ≤
      3 * (Fintype.card F : ℝ) ^ ((r : ℝ) / 2 * ((j : ℝ) - (a : ℝ))) / Real.sqrt (S.card : ℝ)

/-- The finite set of `(C, ζ)`-maximal zoom-out function pairs with respect
to `T` on `Q` whose codimension in the ambient space is at most `rmax` —
the set whose size the main theorem bounds. -/
noncomputable def maximalPairFinset {n : ℕ} (T : Tab F n) (ℓ : ℕ)
    (Q : Submodule F (Fin n → F)) (C ζ rmax : ℝ) :
    Finset (Σ W : Submodule F (Fin n → F), (W →ₗ[F] F)) := by
  classical
  exact Finset.univ.filter fun p =>
    IsMaximalPair T ℓ Q C ζ p.1 p.2 ∧ (ambCodim p.1 : ℝ) ≤ rmax

-- END OF FIXED PART — auxiliary definitions and lemmas may be added below,
-- outside the CHECKPOINT slots.

/-! ### Agreement transport to the bottom zoom -/

open scoped BigOperators


private theorem pcp_mem_zoom {n j : ℕ} {Q W L : Submodule F (Fin n → F)} :
    L ∈ zoom F n j Q W ↔ Module.finrank F L = j ∧ Q ≤ L ∧ L ≤ W := by
  classical
  simp [zoom, grass]

omit [Fintype F] [DecidableEq F] in
private theorem pcp_exists_finrank_between {n k : ℕ}
    {S P : Submodule F (Fin n → F)} (hSP : S ≤ P)
    (hSk : Module.finrank F S ≤ k) (hkP : k ≤ Module.finrank F P) :
    ∃ K : Submodule F (Fin n → F), S ≤ K ∧ K ≤ P ∧ Module.finrank F K = k := by
  induction k with
  | zero => exact ⟨S, le_rfl, hSP, Nat.eq_zero_of_le_zero hSk⟩
  | succ k ih =>
    rcases eq_or_lt_of_le hSk with heq | hlt
    · exact ⟨S, le_rfl, hSP, heq⟩
    obtain ⟨K, hSK, hKP, hdK⟩ := ih (by omega) (by omega)
    have hnle : ¬ P ≤ K := by
      intro h
      have heq : P = K := le_antisymm h hKP
      rw [heq, hdK] at hkP
      omega
    obtain ⟨x, hxP, hxK⟩ := SetLike.not_le_iff_exists.mp hnle
    refine ⟨K ⊔ F ∙ x, hSK.trans le_sup_left,
      sup_le hKP (Submodule.span_le.mpr (Set.singleton_subset_iff.mpr hxP)), ?_⟩
    rw [Submodule.finrank_sup_span_singleton hxK, hdK]

omit [Fintype F] [DecidableEq F] in
private theorem transport_codim_ker_le_one {n : ℕ} (L : Submodule F (Fin n → F))
    (f : (Fin n → F) →ₗ[F] F) :
    Module.finrank F L ≤ Module.finrank F (L ⊓ f.ker : Submodule F (Fin n → F)) + 1 := by
  let fL := f.comp L.subtype
  have hrange : Module.finrank F fL.range ≤ 1 := by
    simpa using Submodule.finrank_le fL.range
  have hmap : (fL.ker).map L.subtype = L ⊓ f.ker := by
    change ((f.comp L.subtype).ker).map L.subtype = _
    rw [LinearMap.ker_comp, Submodule.map_comap_subtype, inf_comm]
  have hker : Module.finrank F fL.ker =
      Module.finrank F (L ⊓ f.ker : Submodule F (Fin n → F)) := by
    rw [← hmap, Submodule.finrank_map_subtype_eq]
  have h := LinearMap.finrank_range_add_finrank_ker fL
  omega

omit [Fintype F] [DecidableEq F] in
private theorem transport_split_functional {n : ℕ} {Q : Submodule F (Fin n → F)}
    {e : Fin n → F} (he : e ∉ Q) :
    ∃ f : (Fin n → F) →ₗ[F] F, Q ≤ f.ker ∧ f e = 1 := by
  let y := Q.mkQ e
  have hy : y ≠ 0 := by
    simpa [y, Submodule.Quotient.mk_eq_zero] using he
  let v := LinearMap.toSpanSingleton F ((Fin n → F) ⧸ Q) y
  have hi : Function.Injective v := LinearMap.ker_eq_bot.mp (LinearMap.ker_toSpanSingleton F hy)
  obtain ⟨B, hB⟩ := v.range.exists_isCompl
  let p := LinearMap.linearProjOfIsCompl B v hi hB
  refine ⟨p.comp Q.mkQ, ?_, ?_⟩
  · intro x hx
    rw [LinearMap.mem_ker, LinearMap.comp_apply]
    have hQ : Q.mkQ x = 0 := by simpa [Submodule.Quotient.mk_eq_zero] using hx
    rw [hQ, map_zero]
  · change p y = 1
    rw [← LinearMap.toSpanSingleton_apply_one F ((Fin n → F) ⧸ Q) y]
    exact LinearMap.linearProjOfIsCompl_apply_left B v hi hB 1

private noncomputable def transport_extend {n : ℕ} {L : Submodule F (Fin n → F)}
    (g : L →ₗ[F] F) : (Fin n → F) →ₗ[F] F :=
  g.comp (L.projectionOnto L.exists_isCompl.choose L.exists_isCompl.choose_spec)

omit [Fintype F] [DecidableEq F] in
private theorem transport_extend_apply {n : ℕ} {L : Submodule F (Fin n → F)}
    (g : L →ₗ[F] F) (x : L) : transport_extend g (x : Fin n → F) = g x := by
  simp [transport_extend]

omit [Fintype F] [DecidableEq F] in
private theorem transport_span_sup_inf_ker {n : ℕ}
    {K : Submodule F (Fin n → F)} {f : (Fin n → F) →ₗ[F] F}
    (hK : K ≤ f.ker) {e : Fin n → F} (he : f e ≠ 0) :
    (K ⊔ F ∙ e) ⊓ f.ker = K := by
  apply le_antisymm _ (le_inf le_sup_left hK)
  intro x hx
  obtain ⟨⟨u, hu, v, hv, huv⟩, hx⟩ :=
    (show (x ∈ K ⊔ F ∙ e) ∧ x ∈ f.ker from hx) |>.imp Submodule.mem_sup.mp id
  obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hv
  have hfu : f u = 0 := hK hu
  have hfx : f x = 0 := hx
  have ha : a = 0 := by
    rw [← huv, map_add, hfu, zero_add, map_smul, smul_eq_mul] at hfx
    exact (mul_eq_zero.mp hfx).resolve_right he
  simpa [← huv, ha] using hu

omit [Fintype F] [DecidableEq F] in
private theorem transport_sup_span_of_mem {n : ℕ} {A : Submodule F (Fin n → F)}
    {f : (Fin n → F) →ₗ[F] F} {e : Fin n → F} (heA : e ∈ A) (he : f e = 1) :
    (A ⊓ f.ker) ⊔ F ∙ e = A := by
  apply le_antisymm (sup_le inf_le_left (Submodule.span_le.mpr (Set.singleton_subset_iff.mpr heA))) _
  intro x hx
  apply Submodule.mem_sup.mpr
  refine ⟨x - f x • e, ⟨A.sub_mem hx (A.smul_mem _ heA), ?_⟩,
    f x • e, Submodule.mem_span_singleton.mpr ⟨_, rfl⟩, sub_add_cancel _ _⟩
  change f (x - f x • e) = 0
  rw [map_sub, map_smul, he, smul_eq_mul, mul_one, sub_self]

omit [Fintype F] [DecidableEq F] in
private theorem transport_complement {n : ℕ} {K W : Submodule F (Fin n → F)}
    (hKW : K ≤ W) :
    ∃ R : Submodule F (Fin n → F), R ≤ W ∧ K ⊔ R = W ∧ Disjoint K R ∧
      Module.finrank F K + Module.finrank F R = Module.finrank F W := by
  obtain ⟨B, hB⟩ := K.exists_isCompl
  have hsup : K ⊔ (B ⊓ W) = W := by
    rw [← sup_inf_assoc_of_le B hKW, hB.sup_eq_top, top_inf_eq]
  have hd : Disjoint K (B ⊓ W) := hB.disjoint.mono_right inf_le_left
  refine ⟨B ⊓ W, inf_le_right, hsup, hd, ?_⟩
  have h := Submodule.finrank_sup_add_finrank_inf_eq K (B ⊓ W)
  rw [hsup, hd.eq_bot] at h
  simpa using h.symm


open scoped Classical in
private theorem transport_extension_card {n j : ℕ} {Q K W : Submodule F (Fin n → F)}
    (hKW : K ≤ W) (hKj : Module.finrank F K = j) :
    ((zoom F n (j + 1) Q W).filter (K ≤ ·)).card ≤
      Fintype.card F ^ (Module.finrank F W - j) := by
  classical
  obtain ⟨R, hRW, hsup, hd, hrank⟩ := transport_complement hKW
  let z := (zoom F n (j + 1) Q W).filter (K ≤ ·)
  let make : R → Submodule F (Fin n → F) := fun x => K ⊔ F ∙ (x : Fin n → F)
  have hsurj : Set.SurjOn make (↑(Finset.univ : Finset R)) ↑z := by
    intro L hL
    have hm : L ∈ z := hL
    obtain ⟨hLn, hKL⟩ := Finset.mem_filter.mp hm
    obtain ⟨hLj, _, hLW⟩ := pcp_mem_zoom.mp hLn
    have hnle : ¬ L ≤ K := by
      intro hLK
      have h := Submodule.finrank_mono hLK
      omega
    obtain ⟨y, hyL, hyK⟩ := SetLike.not_le_iff_exists.mp hnle
    have hyW : y ∈ K ⊔ R := hsup ▸ hLW hyL
    obtain ⟨k, hk, x, hx, hxy⟩ := Submodule.mem_sup.mp hyW
    have hxL : x ∈ L := by
      simpa [← hxy] using L.sub_mem hyL (hKL hk)
    have hxK : x ∉ K := fun hh => hyK (hxy ▸ K.add_mem hk hh)
    refine ⟨⟨x, hx⟩, Finset.mem_univ _, ?_⟩
    change K ⊔ F ∙ x = L
    apply Submodule.eq_of_le_of_finrank_le
      (sup_le hKL (Submodule.span_le.mpr (Set.singleton_subset_iff.mpr hxL)))
    rw [Submodule.finrank_sup_span_singleton hxK, hKj, hLj]
  have hcard := Finset.card_le_card_of_surjOn make hsurj
  have hdim : Module.finrank F R = Module.finrank F W - j := by omega
  simpa [Module.card_eq_pow_finrank (K := F) (V := R), hdim, z] using hcard

private noncomputable def transport_line_table {n : ℕ} (T : Tab F n)
    (f : (Fin n → F) →ₗ[F] F) (e : Fin n → F) : Tab F n :=
  fun L => (transport_extend (T ((L ⊓ f.ker) ⊔ F ∙ e))).comp L.subtype

open scoped Classical in
private theorem transport_good_fiber {n j : ℕ} (T : Tab F n)
    {Q K W : Submodule F (Fin n → F)} (g : W →ₗ[F] F)
    (f : (Fin n → F) →ₗ[F] F) {e : Fin n → F}
    (hQK : Q ≤ K) (hKj : Module.finrank F K = j) (hKW : K ≤ W)
    (hKf : K ≤ f.ker) (heW : e ∈ W) (hfe : f e = 1)
    (hagree : agreeOnZoom T g (K ⊔ F ∙ e)) :
    Fintype.card F ^ (Module.finrank F W - j) ≤
      Fintype.card F ^ 2 *
        (((zoom F n (j + 1) Q W).filter (agreeOnZoom (transport_line_table T f e) g)).filter
          (fun L => (L ⊓ f.ker) ⊔ F ∙ e = K ⊔ F ∙ e)).card := by
  classical
  let A := K ⊔ F ∙ e
  have heA : e ∈ A := (show F ∙ e ≤ A from le_sup_right) (Submodule.mem_span_singleton_self e)
  have hAW : A ≤ W := sup_le hKW (Submodule.span_le.mpr (Set.singleton_subset_iff.mpr heW))
  let E := transport_extend (T A)
  let d := transport_extend g - E
  have hAd : A ≤ d.ker := by
    intro x hx
    rw [LinearMap.mem_ker]
    change transport_extend g x - transport_extend (T A) x = 0
    have h := LinearMap.congr_fun (hagree hAW) ⟨x, hx⟩
    change T A ⟨x, hx⟩ = g ⟨x, hAW hx⟩ at h
    calc
      transport_extend g x - transport_extend (T A) x =
          g ⟨x, hAW hx⟩ - T A ⟨x, hx⟩ := by
        rw [transport_extend_apply g ⟨x, hAW hx⟩, transport_extend_apply (T A) ⟨x, hx⟩]
      _ = 0 := sub_eq_zero.mpr h.symm
  obtain ⟨R, hRW, hsup, hd, hrank⟩ := transport_complement hKW
  let p := (f.comp R.subtype).prod (d.comp R.subtype)
  letI : Fintype p.ker := Fintype.ofFinite _
  let xval : p.ker → (Fin n → F) := fun x => (x.1 : Fin n → F)
  have hxzero (x : p.ker) : f (xval x) = 0 ∧ d (xval x) = 0 := by
    have h := LinearMap.mem_ker.mp x.2
    exact ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩
  have hp_le : Module.finrank F p.range ≤ 2 := by
    simpa [Module.finrank_prod] using Submodule.finrank_le p.range
  have hp_rank := LinearMap.finrank_range_add_finrank_ker p
  let make : p.ker → Submodule F (Fin n → F) := fun x => K ⊔ F ∙ (e + xval x)
  have heplus (x : p.ker) : f (e + xval x) = 1 := by
    rw [map_add, hfe, (hxzero x).1, add_zero]
  have hmake_inf (x : p.ker) : make x ⊓ f.ker = K :=
    transport_span_sup_inf_ker hKf (by rw [heplus]; exact one_ne_zero)
  have hi : Function.Injective make := by
    intro x y hxy
    have hm : e + xval x ∈ make y := by
      rw [← hxy]
      exact (show F ∙ (e + xval x) ≤ make x from le_sup_right) (Submodule.mem_span_singleton_self _)
    obtain ⟨k, hk, v, hv, hh⟩ := Submodule.mem_sup.mp hm
    obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hv
    have ha : a = 1 := by
      have hh' := congrArg f hh
      simpa [map_add, map_smul, (show f k = 0 from hKf hk), hfe,
        (hxzero x).1, (hxzero y).1, smul_eq_mul] using hh'
    have hsub : xval x - xval y = k := calc
      _ = (e + xval x) - (e + xval y) := by abel
      _ = k := by rw [← hh, ha, one_smul]; abel
    have hz : xval x - xval y ∈ K ⊓ R := by
      exact ⟨hsub.symm ▸ hk, R.sub_mem x.1.2 y.1.2⟩
    have hzero : xval x - xval y = 0 := by simpa [hd.eq_bot] using hz
    exact Subtype.ext (Subtype.ext (sub_eq_zero.mp hzero))
  let z := (((zoom F n (j + 1) Q W).filter (agreeOnZoom (transport_line_table T f e) g)).filter
    (fun L => (L ⊓ f.ker) ⊔ F ∙ e = A))
  have hmaps : Set.MapsTo make (↑(Finset.univ : Finset p.ker)) ↑z := by
    intro x _
    change make x ∈ z
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_filter.mpr ⟨?_, ?_⟩, by rw [hmake_inf]⟩
    have hxW : xval x ∈ W := hRW x.1.2
    have hmakeW : make x ≤ W :=
      sup_le hKW (Submodule.span_le.mpr (Set.singleton_subset_iff.mpr (W.add_mem heW hxW)))
    · apply pcp_mem_zoom.mpr
      have hout : e + xval x ∉ K := by
        intro h
        have hz : f (e + xval x) = 0 := hKf h
        rw [heplus] at hz
        exact one_ne_zero hz
      exact ⟨(Submodule.finrank_sup_span_singleton hout).trans (by rw [hKj]),
        hQK.trans le_sup_left, hmakeW⟩
    · intro hLW
      ext v
      change transport_extend (T (((make x) ⊓ f.ker) ⊔ F ∙ e)) (v : Fin n → F) =
        g ⟨v, hLW v.2⟩
      rw [hmake_inf]
      have hmake_d : make x ≤ d.ker := by
        refine sup_le (le_sup_left.trans hAd)
          (Submodule.span_le.mpr (Set.singleton_subset_iff.mpr ?_))
        change d (e + xval x) = 0
        rw [map_add, (show d e = 0 from hAd heA), (hxzero x).2, add_zero]
      have hzero : d v = 0 := hmake_d v.2
      change transport_extend g (v : Fin n → F) - transport_extend (T A) v = 0 at hzero
      rw [transport_extend_apply g ⟨v, hLW v.2⟩] at hzero
      exact (sub_eq_zero.mp hzero).symm
  have hcard : Fintype.card F ^ Module.finrank F p.ker ≤ z.card := by
    have h := Finset.card_le_card_of_injOn make hmaps hi.injOn
    rw [Finset.card_univ, Module.card_eq_pow_finrank (K := F) (V := p.ker)] at h
    exact h
  have hq : 0 < Fintype.card F := Fintype.card_pos
  calc
    Fintype.card F ^ (Module.finrank F W - j) ≤
        Fintype.card F ^ (2 + Module.finrank F p.ker) :=
      Nat.pow_le_pow_right hq (by omega)
    _ = Fintype.card F ^ 2 * Fintype.card F ^ Module.finrank F p.ker := by rw [pow_add]
    _ ≤ Fintype.card F ^ 2 * z.card := Nat.mul_le_mul_left _ hcard


open scoped Classical in
private theorem transport_probability_eq {n j : ℕ} (Q W : Submodule F (Fin n → F))
    (P : Submodule F (Fin n → F) → Prop) :
    (zoomProb F n j Q W P : ℝ) =
      (((zoom F n j Q W).filter P).card : ℝ) / ((zoom F n j Q W).card : ℝ) := by
  classical
  simp [zoomProb]

private theorem transport_line {n j : ℕ} (T : Tab F n)
    {Q₀ Q₁ : Submodule F (Fin n → F)} (hQ : Q₀ ≤ Q₁)
    (hQdim : Module.finrank F Q₁ = Module.finrank F Q₀ + 1)
    (hj : Module.finrank F Q₀ ≤ j) :
    ∃ T' : Tab F n, ∀ (W : Submodule F (Fin n → F)) (_ : Q₁ ≤ W) (g : W →ₗ[F] F),
      (zoomProb F n (j + 1) Q₁ W (agreeOnZoom T g) : ℝ) ≤
        (Fintype.card F : ℝ) ^ 2 *
          (zoomProb F n (j + 1) Q₀ W (agreeOnZoom T' g) : ℝ) := by
  classical
  have hnle : ¬ Q₁ ≤ Q₀ := by
    intro h
    have h' := Submodule.finrank_mono h
    omega
  obtain ⟨e, heQ₁, heQ₀⟩ := SetLike.not_le_iff_exists.mp hnle
  have hQeq : Q₀ ⊔ F ∙ e = Q₁ := by
    apply Submodule.eq_of_le_of_finrank_le
      (sup_le hQ (Submodule.span_le.mpr (Set.singleton_subset_iff.mpr heQ₁)))
    rw [Submodule.finrank_sup_span_singleton heQ₀, hQdim]
  obtain ⟨f, hQf, hfe⟩ := transport_split_functional heQ₀
  have hfe₀ : f e ≠ 0 := by rw [hfe]; exact one_ne_zero
  let T' := transport_line_table T f e
  refine ⟨T', fun W hW g => ?_⟩
  let old := zoom F n (j + 1) Q₁ W
  let new := zoom F n (j + 1) Q₀ W
  let oldGood := old.filter (agreeOnZoom T g)
  let newGood := new.filter (agreeOnZoom T' g)
  rw [transport_probability_eq, transport_probability_eq]
  change (oldGood.card : ℝ) / old.card ≤ (Fintype.card F : ℝ) ^ 2 * ((newGood.card : ℝ) / new.card)
  by_cases hOld : old.Nonempty
  swap
  · have hempty : old = ∅ := Finset.not_nonempty_iff_eq_empty.mp hOld
    simp [hempty]
    positivity
  have hNew : new.Nonempty := by
    obtain ⟨L, hL⟩ := hOld
    obtain ⟨hLdim, hQL, hLW⟩ := pcp_mem_zoom.mp hL
    exact ⟨L, pcp_mem_zoom.mpr ⟨hLdim, hQ.trans hQL, hLW⟩⟩
  let c := Fintype.card F ^ (Module.finrank F W - j)
  let recover : Submodule F (Fin n → F) → Submodule F (Fin n → F) :=
    fun L => (L ⊓ f.ker) ⊔ F ∙ e
  have old_data (A : Submodule F (Fin n → F)) (hA : A ∈ old) :
      Q₀ ≤ A ⊓ f.ker ∧
      Module.finrank F (A ⊓ f.ker : Submodule F (Fin n → F)) = j ∧
      A ⊓ f.ker ≤ W ∧ recover A = A := by
    obtain ⟨hAdim, hQA, hAW⟩ := pcp_mem_zoom.mp hA
    have hrec : recover A = A := transport_sup_span_of_mem (hQA heQ₁) hfe
    have hn : e ∉ A ⊓ f.ker := fun h => hfe₀ h.2
    have hd := Submodule.finrank_sup_span_singleton hn
    change Module.finrank F (recover A) = _ at hd
    rw [hrec, hAdim] at hd
    exact ⟨le_inf (hQ.trans hQA) hQf, by omega, inf_le_left.trans hAW, hrec⟩
  have hcover : new ⊆ old.biUnion (fun A => new.filter ((A ⊓ f.ker) ≤ ·)) := by
    intro L hL
    obtain ⟨hLdim, hQL, hLW⟩ := pcp_mem_zoom.mp hL
    have hinter := transport_codim_ker_le_one L f
    obtain ⟨K, hQK, hKL, hKd⟩ := pcp_exists_finrank_between
      (le_inf hQL hQf) hj (by omega : j ≤ Module.finrank F (L ⊓ f.ker : Submodule F (Fin n → F)))
    have hKf := hKL.trans inf_le_right
    have hKW := hKL.trans (inf_le_left.trans hLW)
    have heK : e ∉ K := fun h => hfe₀ (hKf h)
    let A := K ⊔ F ∙ e
    have hA : A ∈ old := by
      apply pcp_mem_zoom.mpr
      refine ⟨?_, ?_, ?_⟩
      · rw [show A = K ⊔ F ∙ e from rfl, Submodule.finrank_sup_span_singleton heK, hKd]
      · rw [← hQeq]
        exact sup_le_sup_right hQK _
      · exact sup_le hKW (Submodule.span_le.mpr (Set.singleton_subset_iff.mpr (hW heQ₁)))
    have hAK : A ⊓ f.ker = K := transport_span_sup_inf_ker hKf hfe₀
    exact Finset.mem_biUnion.mpr ⟨A, hA, Finset.mem_filter.mpr ⟨hL, hAK.symm ▸ hKL.trans inf_le_left⟩⟩
  have hupper : new.card ≤ old.card * c := calc
    new.card ≤ (old.biUnion (fun A => new.filter ((A ⊓ f.ker) ≤ ·))).card :=
      Finset.card_le_card hcover
    _ ≤ ∑ A ∈ old, (new.filter ((A ⊓ f.ker) ≤ ·)).card := Finset.card_biUnion_le
    _ ≤ ∑ _ ∈ old, c := Finset.sum_le_sum fun A hA =>
      transport_extension_card (old_data A hA).2.2.1 (old_data A hA).2.1
    _ = old.card * c := by simp
  have hlower : oldGood.card * c ≤ Fintype.card F ^ 2 * newGood.card := calc
    oldGood.card * c = ∑ _ ∈ oldGood, c := by simp
    _ ≤ ∑ A ∈ oldGood, Fintype.card F ^ 2 * (newGood.filter (fun L => recover L = A)).card := by
      apply Finset.sum_le_sum
      intro A hA
      obtain ⟨hAo, hAg⟩ := Finset.mem_filter.mp hA
      obtain ⟨hQK, hKj, hKW, hrec⟩ := old_data A hAo
      have hAg' : agreeOnZoom T g (recover A) := hrec.symm ▸ hAg
      have h := transport_good_fiber T g f hQK hKj hKW inf_le_right (hW heQ₁) hfe hAg'
      change c ≤ Fintype.card F ^ 2 * (newGood.filter (fun L => recover L = recover A)).card at h
      rwa [hrec] at h
    _ = Fintype.card F ^ 2 * (newGood.filter (fun L => recover L ∈ oldGood)).card := by
      rw [← Finset.mul_sum, Finset.sum_card_fiberwise_eq_card_filter]
    _ ≤ Fintype.card F ^ 2 * newGood.card := Nat.mul_le_mul_left _ (Finset.card_filter_le _ _)
  have hupperR : (new.card : ℝ) ≤ (old.card : ℝ) * (c : ℝ) := by exact_mod_cast hupper
  have hlowerR : (oldGood.card : ℝ) * (c : ℝ) ≤ (Fintype.card F : ℝ) ^ 2 * (newGood.card : ℝ) := by
    exact_mod_cast hlower
  rw [← mul_div_assoc]
  apply (div_le_div_iff₀
    (Nat.cast_pos.mpr (Finset.card_pos.mpr hOld))
    (Nat.cast_pos.mpr (Finset.card_pos.mpr hNew))).mpr
  calc
    (oldGood.card : ℝ) * (new.card : ℝ) ≤
        (oldGood.card : ℝ) * ((old.card : ℝ) * (c : ℝ)) :=
      mul_le_mul_of_nonneg_left hupperR (Nat.cast_nonneg _)
    _ = (oldGood.card : ℝ) * (c : ℝ) * (old.card : ℝ) := by ring
    _ ≤ ((Fintype.card F : ℝ) ^ 2 * (newGood.card : ℝ)) * (old.card : ℝ) :=
      mul_le_mul_of_nonneg_right hlowerR (Nat.cast_nonneg _)

private theorem transport_iterate {n j : ℕ} (a : ℕ) :
    ∀ (T : Tab F n) (Q : Submodule F (Fin n → F)),
      Module.finrank F Q = a → a ≤ j →
      ∃ T' : Tab F n, ∀ (W : Submodule F (Fin n → F)) (_ : Q ≤ W) (g : W →ₗ[F] F),
      (zoomProb F n j Q W (agreeOnZoom T g) : ℝ) ≤
        (Fintype.card F : ℝ) ^ (2 * a) *
          (zoomProb F n j ⊥ W (agreeOnZoom T' g) : ℝ) := by
  induction a with
  | zero =>
    intro T Q hQ _
    have heq : Q = ⊥ := Submodule.finrank_eq_zero.mp hQ
    subst Q
    exact ⟨T, fun W _ g => by simp⟩
  | succ a ih =>
    intro T Q hQ haj
    obtain ⟨Q₀, _, hQ₀Q, hdQ₀⟩ := pcp_exists_finrank_between
      (S := (⊥ : Submodule F (Fin n → F))) (P := Q) (k := a) bot_le (by simp) (by omega)
    have hj : j ≠ 0 := by omega
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hj
    obtain ⟨T₁, h₁⟩ := transport_line (j := k) T hQ₀Q (by omega) (by omega)
    obtain ⟨T₂, h₂⟩ := ih T₁ Q₀ hdQ₀ (by omega)
    refine ⟨T₂, fun W hQW g => ?_⟩
    calc
      _ ≤ (Fintype.card F : ℝ) ^ 2 *
          (zoomProb F n (k + 1) Q₀ W (agreeOnZoom T₁ g) : ℝ) := h₁ W hQW g
      _ ≤ (Fintype.card F : ℝ) ^ 2 * ((Fintype.card F : ℝ) ^ (2 * a) *
          (zoomProb F n (k + 1) ⊥ W (agreeOnZoom T₂ g) : ℝ)) :=
        mul_le_mul_of_nonneg_left (h₂ W (hQ₀Q.trans hQW) g) (by positivity)
      _ = _ := by rw [← mul_assoc, ← pow_add]; congr 2; omega

private theorem transport_table {n j : ℕ} (T : Tab F n) (Q : Submodule F (Fin n → F))
    (ha : Module.finrank F Q ≤ j) :
    ∃ T' : Tab F n, ∀ (W : Submodule F (Fin n → F)) (_ : Q ≤ W) (g : W →ₗ[F] F),
      (zoomProb F n j Q W (agreeOnZoom T g) : ℝ) ≤
        (Fintype.card F : ℝ) ^ (2 * Module.finrank F Q) *
          (zoomProb F n j ⊥ W (agreeOnZoom T' g) : ℝ) :=
  transport_iterate _ T Q rfl ha

/-! ### Full agreement at the endpoint -/

private lemma exists_zoom_containing_point {n j : ℕ} {Q W : Submodule F (Fin n → F)}
    (hQW : Q ≤ W) (hQ : Module.finrank F Q < j) (hW : j ≤ Module.finrank F W)
    {x : Fin n → F} (hx : x ∈ W) :
    ∃ L ∈ zoom F n j Q W, x ∈ L := by
  classical
  let P := Q ⊔ Submodule.span F {x}
  have hPW : P ≤ W := sup_le hQW (Submodule.span_le.mpr (by simpa using hx))
  have hP : Module.finrank F P ≤ j := by
    by_cases hxQ : x ∈ Q
    · have heq : P = Q := sup_eq_left.mpr (Submodule.span_le.mpr (by simpa using hxQ))
      rw [heq]
      exact hQ.le
    · rw [show P = Q ⊔ Submodule.span F {x} from rfl, Submodule.finrank_sup_span_singleton hxQ]
      omega
  obtain ⟨L, hPL, hLW, hL⟩ := pcp_exists_finrank_between hPW hP hW
  refine ⟨L, pcp_mem_zoom.mpr ⟨hL, le_sup_left.trans hPL, hLW⟩, hPL ?_⟩
  have hsub : Submodule.span F {x} ≤ P := le_sup_right
  exact hsub (Submodule.subset_span (Set.mem_singleton x))

private theorem full_zoomProb_iff {n j : ℕ} {Q W : Submodule F (Fin n → F)}
    (P : Submodule F (Fin n → F) → Prop) :
    (1 : ℝ) ≤ (zoomProb F n j Q W P : ℝ) ↔
      (zoom F n j Q W).Nonempty ∧ ∀ L ∈ zoom F n j Q W, P L := by
  classical
  rw [zoomProb, Rat.cast_div]
  push_cast
  by_cases hZ : (zoom F n j Q W).Nonempty
  · have hPos : 0 < ((zoom F n j Q W).card : ℝ) := by exact_mod_cast hZ.card_pos
    rw [le_div_iff₀ hPos, one_mul, and_iff_right hZ]
    constructor
    · intro h
      have hc : (zoom F n j Q W).card ≤ ((zoom F n j Q W).filter P).card := by
        exact_mod_cast h
      exact Finset.card_filter_eq_iff.mp (le_antisymm (Finset.card_filter_le _ _) hc)
    · intro h
      have hc := Finset.card_filter_eq_iff.mpr h
      exact_mod_cast hc.ge
  · rw [Finset.not_nonempty_iff_eq_empty.mp hZ]
    norm_num

private lemma full_zoom_agreement_transfer {n j N : ℕ} (T : Tab F n)
    (Q : Submodule F (Fin n → F)) (hQ : Module.finrank F Q < j)
    (pairs : Fin N → (Σ W : Submodule F (Fin n → F), (W →ₗ[F] F)))
    (hContain : ∀ i, Q ≤ (pairs i).1)
    (hFull : ∀ i, (1 : ℝ) ≤ (zoomProb F n j Q (pairs i).1 (agreeOnZoom T (pairs i).2) : ℝ))
    (hInter : ∀ i k, j ≤ Module.finrank F (↑((pairs i).1 ⊓ (pairs k).1 : Submodule F (Fin n → F)))) :
    ∃ T' : Tab F n, ∀ i, (1 : ℝ) ≤
      (zoomProb F n j ⊥ (pairs i).1 (agreeOnZoom T' (pairs i).2) : ℝ) := by
  classical
  have compat : ∀ i k : Fin N, ∀ {x : Fin n → F} (hi : x ∈ (pairs i).1)
      (hk : x ∈ (pairs k).1), (pairs i).2 ⟨x, hi⟩ = (pairs k).2 ⟨x, hk⟩ := by
    intro i k x hi hk
    obtain ⟨L, hL, hxL⟩ := exists_zoom_containing_point
      (le_inf (hContain i) (hContain k)) hQ (hInter i k) (Submodule.mem_inf.mpr ⟨hi, hk⟩)
    obtain ⟨hDim, hQL, hLinter⟩ := pcp_mem_zoom.mp hL
    have hLi : L ≤ (pairs i).1 := hLinter.trans inf_le_left
    have hLk : L ≤ (pairs k).1 := hLinter.trans inf_le_right
    have hTi := (full_zoomProb_iff _).mp (hFull i) |>.2 L
      (pcp_mem_zoom.mpr ⟨hDim, hQL, hLi⟩) hLi
    have hTk := (full_zoomProb_iff _).mp (hFull k) |>.2 L
      (pcp_mem_zoom.mpr ⟨hDim, hQL, hLk⟩) hLk
    have hEq := DFunLike.congr_fun (hTi.symm.trans hTk) ⟨x, hxL⟩
    exact hEq
  let T' : Tab F n := fun L =>
    if h : ∃ i : Fin N, L ≤ (pairs i).1 then
      (pairs h.choose).2.comp (Submodule.inclusion h.choose_spec)
    else 0
  refine ⟨T', fun i => (full_zoomProb_iff _).mpr ⟨?_, ?_⟩⟩
  · obtain ⟨L, hL⟩ := ((full_zoomProb_iff _).mp (hFull i)).1
    obtain ⟨hDim, _, hLW⟩ := pcp_mem_zoom.mp hL
    exact ⟨L, pcp_mem_zoom.mpr ⟨hDim, bot_le, hLW⟩⟩
  · intro L _ hL
    have hExists : ∃ k : Fin N, L ≤ (pairs k).1 := ⟨i, hL⟩
    change T' L = _
    simp only [T', dif_pos hExists]
    ext x
    exact compat hExists.choose i (hExists.choose_spec x.2) (hL x.2)

/-! ### Sampling and maximality -/

private theorem sampling_zoom_inclusion {n j : ℕ} {Q W A : Submodule F (Fin n → F)}
    (hW : W ≤ A) : zoom F n j Q W ⊆ zoom F n j Q A := by
  intro L hL
  obtain ⟨hr, hQ, hLW⟩ := pcp_mem_zoom.mp hL
  exact pcp_mem_zoom.mpr ⟨hr, hQ, hLW.trans hW⟩

private theorem sampling_agree_restrict {n : ℕ} (T : Tab F n)
    {W A L : Submodule F (Fin n → F)} (hW : W ≤ A) (hL : L ≤ W)
    (g : A →ₗ[F] F) :
    agreeOnZoom T g L ↔ agreeOnZoom T (g.comp (Submodule.inclusion hW)) L := by
  constructor
  · intro h hLW
    have hg := h (hLW.trans hW)
    exact hg
  · intro h hLA
    have hg := h hL
    exact hg

private noncomputable def samplingGood {n j : ℕ} (T : Tab F n)
    (Q A : Submodule F (Fin n → F)) (g : A →ₗ[F] F) :
    Finset (Submodule F (Fin n → F)) := by
  classical
  exact (zoom F n j Q A).filter (agreeOnZoom T g)

private theorem sampling_zoomProb_filter {n j : ℕ} (T : Tab F n)
    {Q A : Submodule F (Fin n → F)} (g : A →ₗ[F] F) :
    zoomProb F n j Q A (· ∈ samplingGood (j := j) T Q A g) =
      zoomProb F n j Q A (agreeOnZoom T g) := by
  classical
  unfold zoomProb samplingGood
  congr 1
  apply congrArg (fun S : Finset (Submodule F (Fin n → F)) => (S.card : ℚ))
  ext L
  simp only [Finset.mem_filter]
  tauto

private lemma no_generic_maximal_family {n : ℕ} (hSample : GenericZoomSampling F)
    (T : Tab F n) (Q A : Submodule F (Fin n → F)) (g : A →ₗ[F] F)
    (S : Finset (Submodule F (Fin n → F))) {s j : ℕ} {C : ℝ}
    (hSmall : 2 ^ (100 * s ^ 2 * (Module.finrank F Q) ^ 2) ≤ j)
    (hLarge : 2 ^ 100 * j ≤ Module.finrank F A)
    (hS : S.Nonempty)
    (hPairs : ∀ W ∈ S, ∃ hW : W < A, relCodim A W = s ∧
      IsMaximalPair T j Q C (1 / 5) W (g.comp (Submodule.inclusion hW.le)))
    (hInf : ∀ W ∈ S, ∀ V ∈ S, W ≠ V → relCodim A (W ⊓ V) = 2 * s)
    (hErr : 3 * (Fintype.card F : ℝ) ^ ((s : ℝ) / 2 *
      ((j : ℝ) - (Module.finrank F Q : ℝ))) / Real.sqrt (S.card : ℝ) < (4 / 5) * C) :
    False := by
  classical
  obtain ⟨W₀, hW₀⟩ := hS
  have hS : S.Nonempty := ⟨W₀, hW₀⟩
  obtain ⟨hW₀A, _, hW₀max⟩ := hPairs W₀ hW₀
  have hQA : Q ≤ A := hW₀max.1.trans hW₀A.le
  let good := samplingGood (j := j) T Q A g
  have hFields : ∀ W ∈ S, W ≤ A ∧ relCodim A W = s ∧ Q ≤ W := by
    intro W hW
    obtain ⟨hWA, hCodim, hMax⟩ := hPairs W hW
    exact ⟨hWA.le, hCodim, hMax.1⟩
  have hTwo : ∀ S₂ : Finset (Submodule F (Fin n → F)), S₂ ⊆ S → S₂.card = 2 →
      relCodim A (S₂.inf id) = 2 * s := by
    intro S₂ hS₂ hcard
    obtain ⟨W, V, hne, rfl⟩ := Finset.card_eq_two.mp hcard
    simpa only [Finset.inf_insert, Finset.inf_singleton, id_eq] using
      hInf W (hS₂ (by simp)) V (hS₂ (by simp)) hne
  have hUpper := hSample A hSmall hLarge hQA rfl hS hFields hTwo good
    (show good ⊆ zoom F n j Q A from Finset.filter_subset _ _)
  have hAgreement : ∀ W ∈ S, C ≤
      (((zoom F n j Q W).filter (· ∈ good)).card : ℝ) / (zoom F n j Q W).card := by
    intro W hW
    obtain ⟨hWA, _, hMax⟩ := hPairs W hW
    have hf : (zoom F n j Q W).filter (· ∈ good) =
        (zoom F n j Q W).filter (agreeOnZoom T (g.comp (Submodule.inclusion hWA.le))) := by
      ext L
      simp only [good, samplingGood, Finset.mem_filter]
      constructor
      · intro ⟨hL, _, ha⟩
        exact ⟨hL, (sampling_agree_restrict T hWA.le (pcp_mem_zoom.mp hL).2.2 g).mp ha⟩
      · intro ⟨hL, ha⟩
        exact ⟨hL, sampling_zoom_inclusion hWA.le hL,
          (sampling_agree_restrict T hWA.le (pcp_mem_zoom.mp hL).2.2 g).mpr ha⟩
    rw [hf]
    simpa [zoomProb, Rat.cast_div] using hMax.2.1
  have hNu : C ≤ nuMeas F S j Q good := by
    unfold nuMeas
    have hSpos : 0 < (S.card : ℝ) := by exact_mod_cast hS.card_pos
    apply (le_div_iff₀ hSpos).2
    calc
      C * (S.card : ℝ) = ∑ _W ∈ S, C := by simp [mul_comm]
      _ ≤ _ := Finset.sum_le_sum hAgreement
  have hMax := hW₀max.2.2 hW₀A.le hW₀A.ne g rfl
  rw [sampling_zoomProb_filter] at hUpper
  have hDiff := (le_abs_self _).trans hUpper
  linarith only [hDiff, hNu, hMax, hErr]

/-! ### Counting functions on a fixed carrier -/

private def listRestrict {n : ℕ} {Q L : Submodule F (Fin n → F)} (h : Q ≤ L) :
    (L →ₗ[F] F) →ₗ[F] (Q →ₗ[F] F) :=
  LinearMap.lcomp F F (Submodule.inclusion h)

omit [Fintype F] [DecidableEq F] in
private theorem listRestrict_surj {n : ℕ} {Q L : Submodule F (Fin n → F)} (h : Q ≤ L) :
    Function.Surjective (listRestrict h) := by
  obtain ⟨r, hr⟩ := (Submodule.inclusion h).exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.mpr (Submodule.inclusion_injective h))
  intro b
  refine ⟨b.comp r, ?_⟩
  change (b.comp r).comp (Submodule.inclusion h) = b
  rw [LinearMap.comp_assoc, hr, LinearMap.comp_id]

private noncomputable abbrev listKerFintype {n : ℕ} {Q L : Submodule F (Fin n → F)}
    (h : Q ≤ L) : Fintype (LinearMap.ker (listRestrict h)) :=
  Fintype.ofFinite _

omit [DecidableEq F] in
private theorem listRestrict_ker_card {n : ℕ} {Q L : Submodule F (Fin n → F)}
    (h : Q ≤ L) :
    @Fintype.card (LinearMap.ker (listRestrict h)) (listKerFintype h) =
      Fintype.card F ^ (Module.finrank F L - Module.finrank F Q) := by
  letI := listKerFintype h
  have hr := (listRestrict h).finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr (listRestrict_surj h), finrank_top,
    Module.finrank_linearMap_self, Module.finrank_linearMap_self] at hr
  have hker : Module.finrank F (LinearMap.ker (listRestrict h)) =
      Module.finrank F L - Module.finrank F Q := by omega
  rw [Module.card_eq_pow_finrank (K := F), hker]

private theorem listRestrict_fiber_card {n : ℕ} {Q L : Submodule F (Fin n → F)}
    (h : Q ≤ L) (b : Q →ₗ[F] F)
    [DecidablePred (fun g : L →ₗ[F] F => listRestrict h g = b)] :
    ((Finset.univ : Finset (L →ₗ[F] F)).filter
      (fun g => listRestrict h g = b)).card =
      Fintype.card F ^ (Module.finrank F L - Module.finrank F Q) := by
  classical
  obtain ⟨g₀, hg₀⟩ := listRestrict_surj h b
  let e : (LinearMap.ker (listRestrict h)) ≃
      ((Finset.univ : Finset (L →ₗ[F] F)).filter (fun g => listRestrict h g = b)) :=
    { toFun := fun g => ⟨(g : L →ₗ[F] F) + g₀, by
        simp [map_add, hg₀, LinearMap.mem_ker.mp g.2]⟩
      invFun := fun g => ⟨(g : L →ₗ[F] F) - g₀, by
        have hg := (Finset.mem_filter.mp g.2).2
        simp [map_sub, hg, hg₀]⟩
      left_inv := fun g => Subtype.ext (add_sub_cancel_right _ _)
      right_inv := fun g => Subtype.ext (sub_add_cancel _ _) }
  letI := listKerFintype h
  rw [← Fintype.card_coe, ← Fintype.card_congr e]
  exact listRestrict_ker_card h

private theorem list_hyperplane_count {n j : ℕ} {Q W : Submodule F (Fin n → F)}
    (f : W →ₗ[F] F) (hne : f ≠ 0) (P : Submodule F (Fin n → F) → Prop)
    [decP : DecidablePred P]
    (hP : ∀ L ∈ zoom F n j Q W, P L ↔ ∀ h : L ≤ W, f.comp (Submodule.inclusion h) = 0) :
    ((zoom F n j Q W).filter P).card *
          Fintype.card F ^ (j - Module.finrank F Q) ≤ (zoom F n j Q W).card := by
  classical
  let Z := zoom F n j Q W
  let H := Z.filter P
  change H.card * Fintype.card F ^ (j - Module.finrank F Q) ≤ Z.card
  have hdata (L : H) : Module.finrank F (L : Submodule F (Fin n → F)) = j ∧
      Q ≤ (L : Submodule F (Fin n → F)) ∧ (L : Submodule F (Fin n → F)) ≤ W :=
    pcp_mem_zoom.mp ((Finset.mem_filter.mp L.2).1)
  have hvan (L : H) : f.comp (Submodule.inclusion (hdata L).2.2) = 0 :=
    (hP L (Finset.mem_filter.mp L.2).1).mp (Finset.mem_filter.mp L.2).2 _
  obtain ⟨w, hw⟩ : ∃ w : W, f w ≠ 0 := by
    by_contra! h
    exact hne (LinearMap.ext fun x => by simpa using h x)
  let w₁ : W := (f w)⁻¹ • w
  have hw₁ : f w₁ = 1 := by simp [w₁, smul_eq_mul, hw]
  obtain ⟨fₐ, hfₐ⟩ := f.exists_extend
  have hfₐ₁ : fₐ (w₁ : Fin n → F) = 1 :=
    (LinearMap.congr_fun hfₐ w₁).trans hw₁
  let u : Fin n → F := w₁
  let shift : F →ₗ[F] (Fin n → F) := LinearMap.toSpanSingleton F _ u
  let proj : (Fin n → F) →ₗ[F] (Fin n → F) := LinearMap.id - shift.comp fₐ
  let D (L : H) := LinearMap.ker (listRestrict (hdata L).2.1)
  letI (L : H) : Fintype (D L) := listKerFintype (hdata L).2.1
  -- Projection recovers the plane, and fₐ recovers the functional on it.
  let graph (L : H) (b : D L) : (L : Submodule F (Fin n → F)) →ₗ[F] (Fin n → F) :=
    (L : Submodule F (Fin n → F)).subtype + shift.comp b.1
  have hgraph (L : H) (b : D L) (x : (L : Submodule F (Fin n → F))) :
      graph L b x = (x : Fin n → F) + (b : _ →ₗ[F] F) x • u := by
    rfl
  have hfzero (L : H) (x : (L : Submodule F (Fin n → F))) :
      fₐ (x : Fin n → F) = 0 := by
    have e := LinearMap.congr_fun hfₐ (Submodule.inclusion (hdata L).2.2 x)
    exact e.trans (LinearMap.congr_fun (hvan L) x)
  have hbgraph (L : H) (b : D L) (x : (L : Submodule F (Fin n → F))) :
      fₐ (graph L b x) = (b : _ →ₗ[F] F) x := by
    rw [hgraph, map_add, hfzero, map_smul, show fₐ u = 1 from hfₐ₁]
    simp
  have hproj (L : H) (b : D L) (x : (L : Submodule F (Fin n → F))) :
      proj (graph L b x) = (x : Fin n → F) := by
    change graph L b x - shift (fₐ (graph L b x)) = _
    rw [hbgraph, hgraph]
    exact add_sub_cancel_right _ _
  have hginj (L : H) (b : D L) : Function.Injective (graph L b) := by
    intro x y h
    exact Subtype.ext ((hproj L b x).symm.trans ((congrArg proj h).trans (hproj L b y)))
  have htarget (L : H) (b : D L) : LinearMap.range (graph L b) ∈ Z := by
    apply pcp_mem_zoom.mpr
    refine ⟨(LinearMap.finrank_range_of_inj (hginj L b)).trans (hdata L).1, ?_, ?_⟩
    · intro v hv
      let x : (L : Submodule F (Fin n → F)) := ⟨v, (hdata L).2.1 hv⟩
      exact ⟨x, by
        have hb := LinearMap.congr_fun (LinearMap.mem_ker.mp b.2) (⟨v, hv⟩ : Q)
        change (b : _ →ₗ[F] F) x = 0 at hb
        rw [hgraph, hb, zero_smul, add_zero]⟩
    · rintro _ ⟨x, rfl⟩
      rw [hgraph]
      exact W.add_mem ((hdata L).2.2 x.2) (W.smul_mem _ w₁.2)
  have hrecover (L : H) (b : D L) :
      (LinearMap.range (graph L b)).map proj = (L : Submodule F (Fin n → F)) := by
    ext v
    constructor
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      rw [hproj]
      exact x.2
    · intro hv
      exact ⟨graph L b ⟨v, hv⟩, ⟨⟨v, hv⟩, rfl⟩, hproj L b ⟨v, hv⟩⟩
  let encode : (Σ L : H, D L) → Z :=
    fun x => ⟨LinearMap.range (graph x.1 x.2), htarget x.1 x.2⟩
  have hinj : Function.Injective encode := by
    rintro ⟨L, b⟩ ⟨M, c⟩ h
    have he := congrArg Subtype.val h
    change LinearMap.range (graph L b) = LinearMap.range (graph M c) at he
    have eqLM : L = M := Subtype.ext <|
      (hrecover L b).symm.trans ((congrArg (fun S => S.map proj) he).trans (hrecover M c))
    subst M
    suffices hbc : b = c by rw [hbc]
    apply Subtype.ext
    apply LinearMap.ext
    intro x
    have hx : graph L b x ∈ LinearMap.range (graph L c) := he ▸ ⟨x, rfl⟩
    obtain ⟨y, hy⟩ := hx
    have hxy : y = x := Subtype.ext <|
      (hproj L c y).symm.trans ((congrArg proj hy).trans (hproj L b x))
    subst y
    exact (hbgraph L b x).symm.trans ((congrArg fₐ hy.symm).trans (hbgraph L c x))
  have hc := Fintype.card_le_of_injective encode hinj
  rw [Fintype.card_sigma, Fintype.card_coe] at hc
  have hDc (L : H) : Fintype.card (D L) = Fintype.card F ^ (j - Module.finrank F Q) := by
    rw [show Fintype.card (D L) = _ from listRestrict_ker_card (hdata L).2.1, (hdata L).1]
  simp_rw [hDc] at hc
  simpa [Finset.sum_const, Fintype.card_coe] using hc


private noncomputable def listIndicator (P : Prop) : ℝ := by
  classical
  exact if P then 1 else 0

private theorem listIndicator_le_one (P : Prop) : listIndicator P ≤ 1 := by
  classical
  by_cases h : P <;> simp [listIndicator, h]

private theorem listIndicator_congr {P R : Prop} (h : P ↔ R) :
    listIndicator P = listIndicator R := congrArg listIndicator (propext h)

private theorem listIndicator_eq_comm {Y : Type*} (x y : Y) :
    listIndicator (x = y) = listIndicator (y = x) :=
  listIndicator_congr eq_comm

private theorem list_sum_indicator {X : Type*} (s : Finset X) (P : X → Prop)
    [DecidablePred P] :
    (∑ x ∈ s, listIndicator (P x)) = ((s.filter P).card : ℝ) := by
  classical
  rw [show (s.filter P).card = ∑ x ∈ s.filter P, 1 by simp, Nat.cast_sum,
    Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro x _
  by_cases hx : P x <;> simp [listIndicator, hx]

private theorem list_sum_delta {Y : Type*} [Fintype Y] (a : Y) (w : Y → ℝ) :
    (∑ y, listIndicator (y = a) * w y) = w a := by
  classical
  simp [listIndicator, ite_mul]

private theorem list_centered_pair
    {A B Y : Type*} [Fintype Y] (f : A → Y) (g : A → B) (r : Y → B) (p : ℝ)
    (hcomp : ∀ a, r (f a) = g a)
    (hnorm : ∀ a, (∑ y, p * listIndicator (r y = g a)) = 1)
    (a b : A) :
    (∑ y, (listIndicator (y = f a) - p * listIndicator (r y = g a)) *
        (listIndicator (y = f b) - p * listIndicator (r y = g b))) =
      listIndicator (f a = f b) - p * listIndicator (g a = g b) := by
  classical
  let e (a : A) (y : Y) := listIndicator (y = f a)
  let l (a : A) (y : Y) := p * listIndicator (r y = g a)
  have he (a b : A) : (∑ y, e a y * e b y) = listIndicator (f a = f b) :=
    list_sum_delta (f a) (e b)
  have hel (a b : A) : (∑ y, e a y * l b y) = p * listIndicator (g a = g b) := by
    rw [show (∑ y, e a y * l b y) = l b (f a) from list_sum_delta (f a) (l b)]
    dsimp [l]
    rw [hcomp]
  have hl : (∑ y, l a y * l b y) = p * listIndicator (g a = g b) := by
    by_cases hab : g a = g b
    · calc
        _ = p * ∑ y, l b y := by
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro y _
          by_cases hy : r y = g b <;> simp [l, listIndicator, hab, hy]
        _ = _ := by rw [hnorm b]; simp [listIndicator, hab]
    · have hy (y : Y) : l a y * l b y = 0 := by
        by_cases ha : r y = g a
        · have hb : r y ≠ g b := fun hb => hab (ha.symm.trans hb)
          simp [l, listIndicator, hb]
        · simp [l, listIndicator, ha]
      simp [hy, listIndicator, hab]
  change (∑ y, (e a y - l a y) * (e b y - l b y)) = _
  calc
    _ = ∑ y, (e a y * e b y - e a y * l b y - e b y * l a y + l a y * l b y) :=
      Finset.sum_congr rfl (fun y _ => by ring)
    _ = _ := by
      rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
        he, hel, hel, hl, listIndicator_eq_comm (g b) (g a)]
      ring

private theorem list_card_bound_Cauchy
    {X A B : Type*} [Fintype X] [Fintype A] [Nonempty X]
    {Y : X → Type*} [∀ x, Fintype (Y x)]
    (f : ∀ x, A → Y x) (g : A → B) (r : ∀ x, Y x → B) (t : ∀ x, Y x) {p C : ℝ}
    (hp : 0 < p) (hC : 2 * p ≤ C)
    (hcomp : ∀ x a, r x (f x a) = g a)
    (hnorm : ∀ x a, (∑ y, p * listIndicator (r x y = g a)) = 1)
    (hpair : ∀ a b, a ≠ b →
      (∑ x, listIndicator (f x a = f x b)) ≤
        (Fintype.card X : ℝ) * (p * listIndicator (g a = g b)))
    (hagree : ∀ a, (Fintype.card X : ℝ) * C ≤ ∑ x, listIndicator (t x = f x a)) :
    (Fintype.card A : ℝ) ≤ 4 * C ^ (-2 : ℤ) := by
  classical
  let N : ℝ := Fintype.card X
  let K : ℝ := Fintype.card A
  have hN : 0 < N := by
    dsimp [N]
    exact_mod_cast Fintype.card_pos (α := X)
  have hCpos : 0 < C := by linarith
  by_cases hA : K = 0
  · change K ≤ _
    rw [hA]
    exact mul_nonneg (by norm_num) (zpow_nonneg hCpos.le _)
  have hK : 0 < K := lt_of_le_of_ne (Nat.cast_nonneg _) (Ne.symm hA)
  -- Subtract the uniform distribution within each restriction fiber.
  let d (x : X) (a : A) (y : Y x) :=
    listIndicator (y = f x a) - p * listIndicator (r x y = g a)
  let D (x : X) (y : Y x) := ∑ a, d x a y
  let Z := ∑ x, D x (t x)
  have hGram (x : X) (a b : A) :
      (∑ y, d x a y * d x b y) =
        listIndicator (f x a = f x b) - p * listIndicator (g a = g b) :=
    list_centered_pair (f x) g (r x) p (hcomp x) (hnorm x) a b
  have hD (x : X) :
      (∑ y, (D x y)^2) = ∑ a, ∑ b,
        (listIndicator (f x a = f x b) - p * listIndicator (g a = g b)) := by
    calc
      _ = ∑ y, ∑ a, ∑ b, d x a y * d x b y := by
        simp_rw [D, pow_two, Finset.sum_mul, Finset.mul_sum]
      _ = ∑ a, ∑ y, ∑ b, d x a y * d x b y := Finset.sum_comm
      _ = ∑ a, ∑ b, ∑ y, d x a y * d x b y :=
        Finset.sum_congr rfl (fun a _ => Finset.sum_comm)
      _ = _ := by simp_rw [hGram]
  have hDsum : (∑ x, ∑ y, (D x y)^2) ≤ N * K := by
    calc
      _ = ∑ a, ∑ b, ∑ x,
          (listIndicator (f x a = f x b) - p * listIndicator (g a = g b)) := by
        simp_rw [hD]
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro a _
        exact Finset.sum_comm
      _ ≤ ∑ a : A, ∑ b : A, if a = b then N else 0 := by
        apply Finset.sum_le_sum
        intro a _
        apply Finset.sum_le_sum
        intro b _
        by_cases hab : a = b
        · subst b
          simp only [ite_true]
          have hterm (x : X) :
              listIndicator (f x a = f x a) - p * listIndicator (g a = g a) ≤ 1 := by
            simp [listIndicator, hp.le]
          simpa [N] using Finset.sum_le_sum (s := (Finset.univ : Finset X))
            (fun x _ => hterm x)
        · rw [if_neg hab, Finset.sum_sub_distrib, sub_nonpos]
          simpa [N] using hpair a b hab
      _ = N * K := by simp [K, mul_comm]
  have hZsq : Z ^ 2 ≤ N ^ 2 * K := by
    have hCZ : Z ^ 2 ≤ N * ∑ x, (D x (t x)) ^ 2 := by
      simpa [N, Z] using
        Finset.sum_mul_sq_le_sq_mul_sq (Finset.univ : Finset X)
          (fun _ => (1 : ℝ)) (fun x => D x (t x))
    calc
      _ ≤ N * ∑ x, (D x (t x)) ^ 2 := hCZ
      _ ≤ N * ∑ x, ∑ y, (D x y) ^ 2 := by
        apply mul_le_mul_of_nonneg_left _ hN.le
        apply Finset.sum_le_sum
        intro x _
        exact Finset.single_le_sum (fun y _ => sq_nonneg (D x y)) (Finset.mem_univ (t x))
      _ ≤ N * (N * K) := mul_le_mul_of_nonneg_left hDsum hN.le
      _ = _ := by ring
  have hZlo : N * K * (C / 2) ≤ Z := by
    have hd (a : A) : N * (C / 2) ≤ ∑ x, d x a (t x) := by
      have hpen : (∑ x, p * listIndicator (r x (t x) = g a)) ≤ N * p := by
        simpa [N] using
          (Finset.sum_le_sum (s := (Finset.univ : Finset X))
            (fun x _ => mul_le_of_le_one_right hp.le (listIndicator_le_one _)))
      simp only [d, Finset.sum_sub_distrib]
      have hnc : N * (2 * p) ≤ N * C := mul_le_mul_of_nonneg_left hC hN.le
      have hgood := hagree a
      change N * C ≤ _ at hgood
      linarith
    have hsum : Z = ∑ a, ∑ x, d x a (t x) := Finset.sum_comm
    rw [hsum]
    calc
      _ = ∑ _a : A, N * (C / 2) := by simp [K]; ring
      _ ≤ _ := Finset.sum_le_sum (fun a _ => hd a)
  have hsq : (N * K * (C / 2)) ^ 2 ≤ Z ^ 2 :=
    pow_le_pow_left₀ (by positivity) hZlo _
  have hfactor : (N ^ 2 * K) * (K * (C / 2) ^ 2) ≤ (N ^ 2 * K) * 1 := by
    calc
      _ = (N * K * (C / 2)) ^ 2 := by ring
      _ ≤ Z ^ 2 := hsq
      _ ≤ _ := by simpa using hZsq
  change K ≤ _
  have hk : K * (C / 2) ^ 2 ≤ 1 := le_of_mul_le_mul_left hfactor (by positivity)
  calc
    K ≤ 1 / (C / 2) ^ 2 := (le_div_iff₀ (by positivity)).2 hk
    _ = 4 * C ^ (-2 : ℤ) := by
      rw [zpow_neg]
      change 1 / (C / 2)^2 = 4 * (C^2)⁻¹
      field_simp
      norm_num

private theorem list_card_le_of_zoom_agreement {n j : ℕ}
    (T : Tab F n) {Q W : Submodule F (Fin n → F)} (hQ : Q ≤ W)
    (G : Finset (W →ₗ[F] F)) {C : ℝ}
    (hC : 2 * ((Fintype.card F : ℝ) ^ (j - Module.finrank F Q))⁻¹ ≤ C)
    (hAgree : ∀ g ∈ G, C ≤ (zoomProb F n j Q W (agreeOnZoom T g) : ℝ)) :
    (G.card : ℝ) ≤ 4 * C ^ (-2 : ℤ) := by
  classical
  let m := j - Module.finrank F Q
  let p : ℝ := ((Fintype.card F : ℝ) ^ m)⁻¹
  have hq : (0 : ℝ) < (Fintype.card F : ℝ) := by
    exact_mod_cast Fintype.card_pos (α := F)
  have hp : 0 < p := by dsimp [p]; positivity
  have hCpos : 0 < C := by
    change 2 * p ≤ C at hC
    linarith
  by_cases hG : G.Nonempty
  · let Z := zoom F n j Q W
    let X := ↥Z
    let A := ↥G
    have hZ : Z.Nonempty := by
      by_contra hn
      obtain ⟨g, hg⟩ := hG
      have he : Z = ∅ := Finset.not_nonempty_iff_eq_empty.mp hn
      have h0 : (zoomProb F n j Q W (agreeOnZoom T g) : ℝ) = 0 := by
        simp [zoomProb, show zoom F n j Q W = ∅ from he]
      have hc := hAgree g hg
      linarith
    letI : Nonempty X := ⟨⟨hZ.choose, hZ.choose_spec⟩⟩
    have hcardZ : (0 : ℝ) < (Z.card : ℝ) := by
      exact_mod_cast hZ.card_pos
    let Y (x : X) := ((x : Submodule F (Fin n → F)) →ₗ[F] F)
    letI (x : X) : Fintype (Y x) := linearMapFintype (x : Submodule F (Fin n → F))
    have hx (x : X) := pcp_mem_zoom.mp x.2
    let f (x : X) (g : A) : Y x := (g : W →ₗ[F] F).comp (Submodule.inclusion (hx x).2.2)
    let b (g : A) : Q →ₗ[F] F := listRestrict hQ g
    let r (x : X) : Y x → (Q →ₗ[F] F) := listRestrict (hx x).2.1
    let t (x : X) : Y x := T x
    have hcomp (x : X) (g : A) : r x (f x g) = b g := by
      ext
      rfl
    have hs (P : Submodule F (Fin n → F) → Prop) :
        (∑ x : X, listIndicator (P x)) = ((Z.filter P).card : ℝ) := by
      exact (Finset.sum_coe_sort Z (fun L => listIndicator (P L))).trans
        (list_sum_indicator Z P)
    have hnorm (x : X) (g : A) :
        (∑ y : Y x, p * listIndicator (r x y = b g)) = 1 := by
      rw [← Finset.mul_sum, list_sum_indicator Finset.univ]
      have h := listRestrict_fiber_card (hx x).2.1 (b g)
      change ((Finset.univ : Finset (Y x)).filter (fun y => r x y = b g)).card = _ at h
      rw [h, (hx x).1, Nat.cast_pow]
      exact inv_mul_cancel₀ (by positivity)
    have hpair (a a' : A) (hne : a ≠ a') :
        (∑ x : X, listIndicator (f x a = f x a')) ≤
          (Fintype.card X : ℝ) * (p * listIndicator (b a = b a')) := by
      by_cases hab : b a = b a'
      · let d := (a : W →ₗ[F] F) - (a' : W →ₗ[F] F)
        have hd : d ≠ 0 := sub_ne_zero.mpr (fun he => hne (Subtype.ext he))
        let P (L : Submodule F (Fin n → F)) :=
          ∀ h : L ≤ W, d.comp (Submodule.inclusion h) = 0
        have hiff (x : X) : f x a = f x a' ↔ P x := by
          constructor
          · intro he h
            change (a : W →ₗ[F] F).comp (Submodule.inclusion h) =
              (a' : W →ₗ[F] F).comp (Submodule.inclusion h) at he
            simp [d, LinearMap.sub_comp, he]
          · intro he
            have he' := he (hx x).2.2
            simpa [d, f, LinearMap.sub_comp, sub_eq_zero] using he'
        simp_rw [listIndicator_congr (hiff _)]
        rw [hs, show Fintype.card X = Z.card from Fintype.card_coe Z]
        simp only [listIndicator, if_pos hab, mul_one]
        let decP : DecidablePred P := fun L => Classical.propDecidable (P L)
        have hc := list_hyperplane_count (j := j) (Q := Q) d hd P
          (decP := decP) (fun _ _ => Iff.rfl)
        have hcc : ((@Finset.filter _ P decP Z).card : ℝ) * (Fintype.card F : ℝ) ^ m ≤
            (Z.card : ℝ) := by exact_mod_cast hc
        simpa [p, div_eq_mul_inv] using
          (le_div_iff₀ (show 0 < (Fintype.card F : ℝ) ^ m by positivity)).2 hcc
      · have hl (x : X) : f x a ≠ f x a' := by
          intro he
          exact hab ((hcomp x a).symm.trans ((congrArg (r x) he).trans (hcomp x a')))
        simp [listIndicator, hab, hl]
    have hagree (a : A) :
        (Fintype.card X : ℝ) * C ≤ ∑ x : X, listIndicator (t x = f x a) := by
      have hiff (x : X) : t x = f x a ↔ agreeOnZoom T (a : W →ₗ[F] F) x := by
        constructor
        · intro he _
          exact he
        · intro he
          exact he (hx x).2.2
      simp_rw [listIndicator_congr (hiff _)]
      rw [hs, show Fintype.card X = Z.card from Fintype.card_coe Z, mul_comm]
      apply (le_div_iff₀ hcardZ).mp
      simpa [zoomProb, Z] using hAgree a a.2
    have hres := list_card_bound_Cauchy f b r t hp hC hcomp hnorm hpair hagree
    simpa [A, Fintype.card_coe] using hres
  · rw [Finset.not_nonempty_iff_eq_empty.mp hG, Finset.card_empty, Nat.cast_zero]
    exact mul_nonneg (by norm_num) (zpow_nonneg hCpos.le _)

/-! ### Parameter and dimension bounds -/

omit [DecidableEq F] in
private theorem pcp_two_le_field_card : 2 ≤ Fintype.card F :=
  Fintype.one_lt_card

omit [DecidableEq F] in
private theorem pcp_two_le_field_card_real : 2 ≤ (Fintype.card F : ℝ) := by
  exact_mod_cast (pcp_two_le_field_card (F := F))

private theorem pcp_zoom_prob_le_one {n j : ℕ} {Q W : Submodule F (Fin n → F)}
    (P : Submodule F (Fin n → F) → Prop) :
    (zoomProb F n j Q W P : ℝ) ≤ 1 := by
  classical
  simp only [zoomProb, Rat.cast_div, Rat.cast_natCast]
  by_cases hz : (zoom F n j Q W).card = 0
  · simp [hz]
  · rw [div_le_iff₀ (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hz)), one_mul]
    exact_mod_cast Finset.card_filter_le _ _

omit [Fintype F] [DecidableEq F] in
private theorem pcp_finrank_le_ambient {n : ℕ} (W : Submodule F (Fin n → F)) :
    Module.finrank F W ≤ n := by
  simpa [Module.finrank_pi] using W.finrank_le

omit [DecidableEq F] in
private theorem pcp_ambient_room {n ℓ b : ℕ}
    (hℓ : 4 ≤ ℓ) (hb : b ≤ ℓ)
    (hn : (2 : ℝ) ^ 100 * (Fintype.card F : ℝ) ^ ℓ ≤ (n : ℝ)) :
    (2 : ℕ) ^ 100 * (2 * ℓ) + 2 * b ≤ n := by
  have htwo (m : ℕ) : 4 ≤ m → 4 * m ≤ (2 : ℕ) ^ m := by
    induction m with
    | zero => omega
    | succ m ih =>
      intro hm
      by_cases h : m < 4
      · have he : m = 3 := by omega
        norm_num [he]
      · have hc := ih (by omega)
        rw [pow_succ]
        omega
  have hnat : (2 : ℕ) ^ 100 * Fintype.card F ^ ℓ ≤ n := by
    exact_mod_cast hn
  have hpow : 4 * ℓ ≤ Fintype.card F ^ ℓ :=
    (htwo ℓ hℓ).trans (Nat.pow_le_pow_left (pcp_two_le_field_card (F := F)) ℓ)
  have ha := (Nat.mul_le_mul_left ((2 : ℕ) ^ 100) hpow).trans hnat
  have hh : 1 ≤ (2 : ℕ) ^ 100 := by norm_num
  have hm := Nat.mul_le_mul_right (2 * ℓ) hh
  rw [one_mul] at hm
  have hs : (2 : ℕ) ^ 100 * (4 * ℓ) =
      (2 : ℕ) ^ 100 * (2 * ℓ) + (2 : ℕ) ^ 100 * (2 * ℓ) := by ring
  rw [hs] at ha
  omega

omit [Fintype F] [DecidableEq F] in
private theorem pcp_large_intersection {n j b : ℕ} {W V : Submodule F (Fin n → F)}
    (hn : j + 2 * b ≤ n) (hW : ambCodim W ≤ b) (hV : ambCodim V ≤ b) :
    j ≤ Module.finrank F (↑(W ⊓ V : Submodule F (Fin n → F))) := by
  have hs := Submodule.finrank_sup_add_finrank_inf_eq W V
  have htop := pcp_finrank_le_ambient (W ⊔ V)
  unfold ambCodim at hW hV
  omega

private theorem pcp_list_threshold {q δ C : ℝ} {a ℓ b : ℕ}
    (hq : 2 ≤ q) (ha : a ≤ ℓ) (hab : a ≤ b)
    (hℓ : (b : ℝ) + 1 ≤ 2 * δ ^ 3 * (ℓ : ℝ))
    (hC : q ^ (-2 * (1 - δ ^ 3) * (ℓ : ℝ)) ≤ C) :
    2 * (q ^ (2 * ℓ - a))⁻¹ ≤ C := by
  have hq0 : 0 < q := by linarith
  have hq1 : 1 ≤ q := by linarith
  have ha' : a ≤ 2 * ℓ := by omega
  have haR : (a : ℝ) ≤ b := by exact_mod_cast hab
  calc
    2 * (q ^ (2 * ℓ - a))⁻¹ ≤ q * (q ^ (2 * ℓ - a))⁻¹ := by
      gcongr
    _ = q ^ (1 : ℝ) * q ^ (-((2 * ℓ - a : ℕ) : ℝ)) := by
      rw [Real.rpow_one, Real.rpow_neg hq0.le, Real.rpow_natCast]
    _ = q ^ (1 + (a : ℝ) - 2 * ℓ) := by
      rw [← Real.rpow_add hq0]
      congr 1
      rw [Nat.cast_sub ha']
      push_cast
      ring
    _ ≤ q ^ (-2 * (1 - δ ^ 3) * (ℓ : ℝ)) := by
      apply Real.rpow_le_rpow_of_exponent_le hq1
      linarith
    _ ≤ C := hC

private theorem pcp_transport_threshold {q δ C u : ℝ} {a ℓ b : ℕ}
    (hq : 2 ≤ q) (ha : a ≤ b)
    (hℓ : (b : ℝ) ≤ (δ ^ 3 - δ ^ 5) * (ℓ : ℝ))
    (hC : q ^ (-2 * (1 - δ ^ 3) * (ℓ : ℝ)) ≤ C)
    (hu : C ≤ q ^ (2 * a) * u) :
    q ^ (-2 * (1 - δ ^ 5) * (ℓ : ℝ)) ≤ u := by
  have hq0 : 0 < q := by linarith
  have hq1 : 1 ≤ q := by linarith
  have haR : (a : ℝ) ≤ b := by exact_mod_cast ha
  suffices hp : q ^ (-2 * (1 - δ ^ 5) * (ℓ : ℝ)) * q ^ (2 * a) ≤ C by
    exact le_of_mul_le_mul_right (hp.trans (by simpa [mul_comm] using hu))
      (pow_pos hq0 _)
  refine le_trans ?_ hC
  rw [← Real.rpow_natCast q (2 * a), ← Real.rpow_add hq0]
  apply Real.rpow_le_rpow_of_exponent_le hq1
  push_cast
  linarith

private theorem pcp_sampling_error {q δ C : ℝ} {s r a ℓ M : ℕ}
    (hq : 2 ≤ q) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hℓ : 1 ≤ ℓ)
    (hsr : s ≤ r) (hr : 1 ≤ r)
    (hC : q ^ (-2 * (1 - δ ^ 3) * (ℓ : ℝ)) ≤ C)
    (hM : q ^ (50 * (r : ℝ) * (ℓ : ℝ) / xiParam δ) ≤ (M : ℝ)) :
    3 * q ^ ((s : ℝ) / 2 * ((2 * ℓ : ℕ) - (a : ℝ))) /
        Real.sqrt (M : ℝ) < (4 / 5) * C := by
  have hq0 : 0 < q := by linarith
  have hq1 : 1 ≤ q := by linarith
  have hξ0 : 0 < xiParam δ := by unfold xiParam; positivity
  have hξ1 : xiParam δ ≤ 1 := by
    unfold xiParam
    calc
      δ ^ 5 ≤ (1 : ℝ) ^ 5 := pow_le_pow_left₀ (le_of_lt hδ) hδ1 _
      _ = 1 := by simp
  have hℓR : 1 ≤ (ℓ : ℝ) := by exact_mod_cast hℓ
  have hrR : 1 ≤ (r : ℝ) := by exact_mod_cast hr
  have hsrR : (s : ℝ) ≤ r := by exact_mod_cast hsr
  have hNum : q ^ ((s : ℝ) / 2 * ((2 * ℓ : ℕ) - (a : ℝ))) ≤ q ^ ((r : ℝ) * ℓ) := by
    apply Real.rpow_le_rpow_of_exponent_le hq1
    push_cast
    calc
      (s : ℝ) / 2 * (2 * ℓ - a) ≤ (s : ℝ) / 2 * (2 * ℓ) := by
        gcongr
        exact sub_le_self _ (Nat.cast_nonneg a)
      _ = (s : ℝ) * ℓ := by ring
      _ ≤ (r : ℝ) * ℓ := by gcongr
  have hC' : q ^ (-2 * (ℓ : ℝ)) ≤ C := by
    refine le_trans (Real.rpow_le_rpow_of_exponent_le hq1 ?_) hC
    have hh : 0 ≤ δ ^ 3 * (ℓ : ℝ) := by positivity
    linarith
  have hDen : q ^ ((r : ℝ) * ℓ + 4 * ℓ) ≤ Real.sqrt (M : ℝ) := by
    rw [Real.le_sqrt (Real.rpow_nonneg (le_of_lt hq0) _) (by positivity)]
    calc
      (q ^ ((r : ℝ) * ℓ + 4 * ℓ)) ^ 2 = q ^ (2 * ((r : ℝ) * ℓ + 4 * ℓ)) := by
        rw [pow_two, ← Real.rpow_add hq0]
        congr 1
        ring
      _ ≤ q ^ (50 * (r : ℝ) * (ℓ : ℝ) / xiParam δ) := by
        apply Real.rpow_le_rpow_of_exponent_le hq1
        apply (le_div_iff₀ hξ0).2
        calc
          2 * ((r : ℝ) * ℓ + 4 * ℓ) * xiParam δ ≤
              2 * ((r : ℝ) * ℓ + 4 * ℓ) * 1 := by gcongr
          _ = (2 * (r : ℝ) + 8) * ℓ := by ring
          _ ≤ (50 * (r : ℝ)) * ℓ := by gcongr; linarith
      _ ≤ (M : ℝ) := hM
  have hDenPos : 0 < Real.sqrt (M : ℝ) :=
    lt_of_lt_of_le (Real.rpow_pos_of_pos hq0 _) hDen
  have hCpos : 0 < C := lt_of_lt_of_le (Real.rpow_pos_of_pos hq0 _) hC'
  have hq2 : 4 ≤ q ^ (2 * (ℓ : ℝ)) := by
    calc
      4 = (2 : ℝ) ^ (2 : ℕ) := by norm_num
      _ ≤ q ^ (2 : ℕ) := pow_le_pow_left₀ (by norm_num) hq _
      _ ≤ q ^ (2 * (ℓ : ℝ)) := by
        rw [← Real.rpow_natCast]
        apply Real.rpow_le_rpow_of_exponent_le hq1
        norm_num
        linarith
  apply (div_lt_iff₀ hDenPos).2
  calc
    3 * q ^ ((s : ℝ) / 2 * ((2 * ℓ : ℕ) - (a : ℝ))) ≤
        3 * q ^ ((r : ℝ) * ℓ) := by gcongr
    _ < (4 / 5) * (q ^ ((r : ℝ) * ℓ) * q ^ (2 * (ℓ : ℝ))) := by
      have hpos := Real.rpow_pos_of_pos hq0 ((r : ℝ) * ℓ)
      calc
        3 * q ^ ((r : ℝ) * ℓ) < (16 / 5) * q ^ ((r : ℝ) * ℓ) := by gcongr; norm_num
        _ = (4 / 5) * (q ^ ((r : ℝ) * ℓ) * 4) := by ring
        _ ≤ (4 / 5) * (q ^ ((r : ℝ) * ℓ) * q ^ (2 * (ℓ : ℝ))) := by gcongr
    _ = (4 / 5) * q ^ (-2 * (ℓ : ℝ)) * q ^ ((r : ℝ) * ℓ + 4 * ℓ) := by
      rw [mul_assoc, ← Real.rpow_add hq0, ← Real.rpow_add hq0]
      congr 2
      ring
    _ ≤ (4 / 5) * C * Real.sqrt (M : ℝ) := by gcongr

private theorem pcp_exists_numeric_cutoff {δ : ℝ} (hδ : 0 < δ) (b : ℕ) :
    ∃ k : ℕ, ∀ ℓ : ℕ, k ≤ ℓ →
      (b : ℝ) + 1 ≤ 2 * δ ^ 3 * (ℓ : ℝ) ∧
      (δ < 1 → (b : ℝ) ≤ (δ ^ 3 - δ ^ 5) * (ℓ : ℝ)) := by
  have hd : 0 < 2 * δ ^ 3 := by positivity
  obtain ⟨k₁, hk₁⟩ := exists_nat_ge (((b : ℝ) + 1) / (2 * δ ^ 3))
  by_cases hδ1 : δ < 1
  · have hgap : 0 < δ ^ 3 - δ ^ 5 := by
      have hds : δ ^ 2 < 1 := by nlinarith [mul_pos hδ (sub_pos.mpr hδ1)]
      have hdp : 0 < δ ^ 3 := by positivity
      have hp := mul_pos hdp (sub_pos.mpr hds)
      linarith only [show δ ^ 3 * (1 - δ ^ 2) = δ ^ 3 - δ ^ 5 by ring, hp]
    obtain ⟨k₂, hk₂⟩ := exists_nat_ge ((b : ℝ) / (δ ^ 3 - δ ^ 5))
    refine ⟨max k₁ k₂, fun ℓ hℓ => ⟨?_, fun _ => ?_⟩⟩
    · have h : (k₁ : ℝ) ≤ ℓ := by exact_mod_cast (le_max_left k₁ k₂).trans hℓ
      simpa [mul_comm] using (div_le_iff₀ hd).mp (hk₁.trans h)
    · have h : (k₂ : ℝ) ≤ ℓ := by exact_mod_cast (le_max_right k₁ k₂).trans hℓ
      simpa [mul_comm] using (div_le_iff₀ hgap).mp (hk₂.trans h)
  · refine ⟨k₁, fun ℓ hℓ => ⟨?_, fun h => (hδ1 h).elim⟩⟩
    have h : (k₁ : ℝ) ≤ ℓ := by exact_mod_cast hℓ
    simpa [mul_comm] using (div_le_iff₀ hd).mp (hk₁.trans h)

/-! ### Counting exponent and codimension zero -/

private noncomputable def pcp_countExponent (δ x : ℝ) (ℓ : ℕ) : ℝ :=
  100 * ((tParam δ - 1).factorial : ℝ) * x ^ 2 * (ℓ : ℝ) / xiParam δ

omit [Fintype F] [DecidableEq F] in
private theorem pcp_codim_zero {n : ℕ} {W : Submodule F (Fin n → F)}
    (hW : ambCodim W = 0) : W = ⊤ := by
  apply Submodule.eq_of_le_of_finrank_le le_top
  rw [finrank_top, Module.finrank_pi, Fintype.card_fin]
  unfold ambCodim at hW
  omega


/-! ## Checkpoint zone: the main theorem -/

-- @[checkpoint main difficulty=hard]
/-- The main theorem of this task (an upper bound on the number of maximal
zoom-outs), under the packaged refinement (`ManyZoomoutsRefinement`) and
sampling (`GenericZoomSampling`) hypotheses: for every `δ > 0` there is
`ℓ₀` such that for all `ℓ ≥ ℓ₀` and all ambient dimensions
`n ≥ 2^{100}·q^ℓ`, for every table `T` on `F^n`, every zoom-in `Q` of
dimension `r₁ ≤ 10/δ`, and every `C ≥ q^{-2(1-δ³)ℓ}`, the number of
`(C, 1/5)`-maximal zoom-out function pairs with respect to `T` on `Q` of
ambient codimension at most `10/δ` is at most
`(160/δ)·C^{-2}·q^{100·(t−1)!·(10/δ)²·ℓ/ξ}`, with `ξ = δ⁵` and
`t = ⌈2^{2+10/δ₂}⌉!`, `δ₂ = ξ/100`. -/
theorem maximal_zoomout_count
    (hRefine : ManyZoomoutsRefinement F) (hSample : GenericZoomSampling F)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ ℓ₀ : ℕ, ∀ ℓ : ℕ, ℓ₀ ≤ ℓ → ∀ {n : ℕ},
      (2 : ℝ) ^ 100 * (Fintype.card F : ℝ) ^ ℓ ≤ (n : ℝ) →
      ∀ (T : Tab F n) (Q : Submodule F (Fin n → F)),
        (Module.finrank F Q : ℝ) ≤ 10 / δ →
        ∀ C : ℝ, (Fintype.card F : ℝ) ^ (-2 * (1 - δ ^ 3) * (ℓ : ℝ)) ≤ C →
          ((maximalPairFinset T (2 * ℓ) Q C (1 / 5) (10 / δ)).card : ℝ) ≤
            (160 / δ) * C ^ (-2 : ℤ) *
              (Fintype.card F : ℝ) ^
                (100 * ((tParam δ - 1).factorial : ℝ) * (10 / δ) ^ 2 * (ℓ : ℝ) / xiParam δ) := by
  -- CHECKPOINT maximal_zoomout_count BEGIN
  classical
  obtain ⟨ℓRef, hRef⟩ := hRefine hδ
  let R : ℝ := 10 / δ
  let b : ℕ := ⌈R⌉₊
  let q : ℝ := Fintype.card F
  have hR : 0 < R := by dsimp [R]; positivity
  have hRb : R ≤ (b : ℝ) := Nat.le_ceil _
  have hq : 2 ≤ q := pcp_two_le_field_card_real
  have hq0 : 0 < q := by linarith
  have hq1 : 1 < q := by linarith
  obtain ⟨ℓNum, hNum⟩ := pcp_exists_numeric_cutoff hδ b
  refine ⟨ℓRef + 4 + b + ℓNum + 2 ^ (100 * b ^ 2 * b ^ 2), ?_⟩
  intro ℓ hℓ n hn T Q hQ C hC
  let a : ℕ := Module.finrank F Q
  have hℓbase : ℓRef + 4 + b + ℓNum ≤ ℓ := (Nat.le_add_right _ _).trans hℓ
  have ha : a ≤ b := by exact_mod_cast hQ.trans hRb
  have hbℓ : b ≤ ℓ := by omega
  have h4ℓ : 4 ≤ ℓ := by omega
  have hℓ1 : 1 ≤ ℓ := by omega
  have hℓR : (0 : ℝ) < (ℓ : ℝ) := by exact_mod_cast (show 0 < ℓ by omega)
  have hℓref : ℓRef ≤ ℓ := by omega
  have hℓnum : ℓNum ≤ ℓ := by omega
  have hℓsample : 2 ^ (100 * b ^ 2 * b ^ 2) ≤ ℓ := (Nat.le_add_left _ _).trans hℓ
  let P := maximalPairFinset T (2 * ℓ) Q C (1 / 5) R
  have hP : ∀ p ∈ P, IsMaximalPair T (2 * ℓ) Q C (1 / 5) p.1 p.2 ∧
      (ambCodim p.1 : ℝ) ≤ R := by
    intro p hp
    exact (Finset.mem_filter.mp hp).2
  change (P.card : ℝ) ≤ (160 / δ) * C ^ (-2 : ℤ) *
    q ^ pcp_countExponent δ R ℓ
  by_cases hPempty : P.Nonempty
  · obtain ⟨p, hp⟩ := hPempty
    have hC1 : C ≤ 1 := (hP p hp).1.2.1.trans (pcp_zoom_prob_le_one _)
    have hδ1 : δ ≤ 1 := by
      by_contra! hh
      have hδ3 : 1 < δ ^ 3 := by
        simpa using pow_lt_pow_left₀ hh (by norm_num : (0 : ℝ) ≤ 1) (by decide : 3 ≠ 0)
      have hhpos : 0 < -2 * (1 - δ ^ 3) * (ℓ : ℝ) :=
        mul_pos (by linarith) hℓR
      have hhpow : 1 < q ^ (-2 * (1 - δ ^ 3) * (ℓ : ℝ)) := by
        simpa using Real.rpow_lt_rpow_of_exponent_lt hq1 hhpos
      linarith
    have hR10 : 10 ≤ R := by
      apply (le_div_iff₀ hδ).2
      linarith
    have hroom : (2 : ℕ) ^ 100 * (2 * ℓ) + 2 * b ≤ n :=
      pcp_ambient_room h4ℓ hbℓ hn
    have hlargeN : 2 * ℓ + 2 * b ≤ n := by
      have hh : 1 ≤ (2 : ℕ) ^ 100 := by norm_num
      have hprod := Nat.mul_le_mul_right (2 * ℓ) hh
      simp only [one_mul] at hprod
      omega
    let S : Finset (Submodule F (Fin n → F)) := P.image Sigma.fst
    let Sᵣ (r : ℕ) := S.filter (fun W => ambCodim W = r)
    have hRep : ∀ W ∈ S, ∃ g : W →ₗ[F] F,
        (⟨W, g⟩ : Σ V : Submodule F (Fin n → F), V →ₗ[F] F) ∈ P := by
      intro W hW
      obtain ⟨⟨V, g⟩, hp', rfl⟩ := Finset.mem_image.mp hW
      exact ⟨g, hp'⟩
    have hCodim : ∀ W ∈ S, (ambCodim W : ℝ) ≤ R := by
      intro W hW
      obtain ⟨g, hg⟩ := hRep W hW
      exact (hP ⟨W, g⟩ hg).2
    have hLayer (r : ℕ) (hr : 1 ≤ r) (hrR : (r : ℝ) ≤ R) :
        ((Sᵣ r).card : ℝ) < q ^ pcp_countExponent δ (r : ℝ) ℓ := by
      by_contra! hMany
      let idx : Fin (Sᵣ r).card ≃ (Sᵣ r) := (Finset.equivFin (Sᵣ r)).symm
      let W (i : Fin (Sᵣ r).card) : Submodule F (Fin n → F) := (idx i).1
      have hWmem (i) : W i ∈ S := (Finset.mem_filter.mp (idx i).2).1
      let pairs (i : Fin (Sᵣ r).card) : Σ W : Submodule F (Fin n → F), (W →ₗ[F] F) :=
        ⟨W i, Classical.choose (hRep (W i) (hWmem i))⟩
      have hPairsP (i) : pairs i ∈ P := Classical.choose_spec (hRep (W i) (hWmem i))
      have hMax (i) : IsMaximalPair T (2 * ℓ) Q C (1 / 5) (pairs i).1 (pairs i).2 :=
        (hP (pairs i) (hPairsP i)).1
      have hRk (i) : ambCodim (pairs i).1 = r := (Finset.mem_filter.mp (idx i).2).2
      have hInj : Function.Injective fun i => (pairs i).1 :=
        Subtype.val_injective.comp idx.injective
      have hrb : r ≤ b := by exact_mod_cast hrR.trans hRb
      have hBottom : ∃ T' : Tab F n, ∀ i,
          q ^ (-2 * (1 - δ ^ 5) * (ℓ : ℝ)) ≤
            (zoomProb F n (2 * ℓ) ⊥ (pairs i).1 (agreeOnZoom T' (pairs i).2) : ℝ) := by
        rcases lt_or_eq_of_le hδ1 with hd | hd
        · obtain ⟨T', hT'⟩ := transport_table T Q (j := 2 * ℓ) (by omega)
          refine ⟨T', fun i => pcp_transport_threshold hq ha ((hNum ℓ hℓnum).2 hd) hC ?_⟩
          exact (hMax i).2.1.trans (hT' _ (hMax i).1 _)
        · have hOneC : (1 : ℝ) ≤ C := by simpa [hd] using hC
          obtain ⟨T', hT'⟩ := full_zoom_agreement_transfer T Q (j := 2 * ℓ) (by omega) pairs
            (fun i => (hMax i).1) (fun i => hOneC.trans (hMax i).2.1)
            (fun i k => pcp_large_intersection hlargeN
              ((hRk i).le.trans hrb) ((hRk k).le.trans hrb))
          exact ⟨T', fun i => by simpa [hd, q] using hT' i⟩
      obtain ⟨T', hT'⟩ := hBottom
      obtain ⟨A, g, sub, s, hs, hsr, hcard, hlt, hinf, hg⟩ :=
        hRef hℓref hn T' hr hrR le_rfl pairs hMany hRk hInj hT'
      let U := sub.image (fun i => (pairs i).1)
      have hUcard : U.card = sub.card := Finset.card_image_of_injective sub hInj
      have hUpos : 0 < (U.card : ℝ) := by
        rw [hUcard]
        exact (Real.rpow_pos_of_pos hq0 _).trans_le hcard
      have hUne : U.Nonempty := Finset.card_pos.mp (by exact_mod_cast hUpos)
      have hsmall : 2 ^ (100 * s ^ 2 * a ^ 2) ≤ 2 * ℓ := by
        have hpow := Nat.pow_le_pow_right (by decide : 0 < (2 : ℕ))
          (show 100 * s ^ 2 * a ^ 2 ≤ 100 * b ^ 2 * b ^ 2 by
            gcongr
            exact hsr.trans hrb)
        omega
      have hlarge : 2 ^ 100 * (2 * ℓ) ≤ Module.finrank F A := by
        obtain ⟨V, hV⟩ := hUne
        obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hV
        have hmono := Submodule.finrank_mono (hlt i hi).1.le
        have hWi := hRk i
        unfold ambCodim at hWi
        omega
      apply no_generic_maximal_family hSample T Q A g U hsmall hlarge hUne
      · intro V hV
        obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hV
        obtain ⟨hle, heq⟩ := hg i hi
        refine ⟨(hlt i hi).1, (hlt i hi).2, ?_⟩
        rw [show (hlt i hi).1.le = hle from Subsingleton.elim _ _, heq]
        exact hMax i
      · intro V hV V' hV' hne
        obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hV
        obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hV'
        exact hinf i hi k hk (fun h => hne (congrArg (fun j => (pairs j).1) h))
      · apply pcp_sampling_error hq hδ hδ1 hℓ1 hsr hr hC
        rw [hUcard]
        exact hcard
    have hExpNonneg : 0 ≤ pcp_countExponent δ R ℓ := by
      unfold pcp_countExponent xiParam
      positivity
    have hPow1 : 1 ≤ q ^ pcp_countExponent δ R ℓ :=
      Real.one_le_rpow hq1.le hExpNonneg
    have hAllLayer (r : ℕ) : ((Sᵣ r).card : ℝ) ≤ q ^ pcp_countExponent δ R ℓ := by
      rcases Nat.eq_zero_or_pos r with hr | hr
      · subst r
        have hz : (Sᵣ 0).card ≤ 1 := Finset.card_le_one.mpr fun V hV W hW => by
          exact (pcp_codim_zero (Finset.mem_filter.mp hV).2).trans
            (pcp_codim_zero (Finset.mem_filter.mp hW).2).symm
        exact (show ((Sᵣ 0).card : ℝ) ≤ 1 by exact_mod_cast hz).trans hPow1
      · by_cases hnz : (Sᵣ r).Nonempty
        · obtain ⟨W, hW⟩ := hnz
          have hrR : (r : ℝ) ≤ R := by
            obtain ⟨hm, hc⟩ := Finset.mem_filter.mp hW
            simpa only [hc] using hCodim W hm
          refine (hLayer r hr hrR).le.trans (Real.rpow_le_rpow_of_exponent_le hq1.le ?_)
          unfold pcp_countExponent
          have hξ : 0 < xiParam δ := by unfold xiParam; positivity
          gcongr
        · rw [Finset.not_nonempty_iff_eq_empty.mp hnz]
          simp [Real.rpow_nonneg hq0.le]
    have hSCount : (S.card : ℝ) ≤ (2 * R) * q ^ pcp_countExponent δ R ℓ := by
      have hImage : ∀ W ∈ S, ambCodim W ∈ Finset.range (b + 1) := by
        intro W hW
        have hc : ambCodim W ≤ b := by exact_mod_cast (hCodim W hW).trans hRb
        exact Finset.mem_range.mpr (by omega)
      have hSum := Finset.card_eq_sum_card_fiberwise hImage
      calc
        (S.card : ℝ) = ∑ r ∈ Finset.range (b + 1), ((Sᵣ r).card : ℝ) := by
          exact_mod_cast hSum
        _ ≤ ∑ _ ∈ Finset.range (b + 1), q ^ pcp_countExponent δ R ℓ :=
          Finset.sum_le_sum fun r _ => hAllLayer r
        _ = ((b : ℝ) + 1) * q ^ pcp_countExponent δ R ℓ := by simp
        _ ≤ (2 * R) * q ^ pcp_countExponent δ R ℓ := by
          have hceil : (b : ℝ) < R + 1 := Nat.ceil_lt_add_one hR.le
          gcongr
          linarith
    let G (W : Submodule F (Fin n → F)) : Finset (W →ₗ[F] F) :=
      Finset.univ.filter (fun g => (⟨W, g⟩ : Σ V : Submodule F (Fin n → F), V →ₗ[F] F) ∈ P)
    have hG (W) (hW : W ∈ S) : ((G W).card : ℝ) ≤ 4 * C ^ (-2 : ℤ) := by
      obtain ⟨g₀, hg₀⟩ := hRep W hW
      refine list_card_le_of_zoom_agreement T (hP ⟨W, g₀⟩ hg₀).1.1 (G W)
        (pcp_list_threshold hq (ha.trans hbℓ) ha ((hNum ℓ hℓnum).1) hC) ?_
      intro g hg
      exact (hP ⟨W, g⟩ (Finset.mem_filter.mp hg).2).1.2.1
    have hSigma : P = S.sigma G := by
      ext p
      rcases p with ⟨W, g⟩
      simp only [Finset.mem_sigma, G, Finset.mem_filter, Finset.mem_univ, true_and]
      exact ⟨fun h => ⟨Finset.mem_image_of_mem Sigma.fst h, h⟩, And.right⟩
    calc
      (P.card : ℝ) = ∑ W ∈ S, ((G W).card : ℝ) := by
        rw [hSigma, Finset.card_sigma, Nat.cast_sum]
      _ ≤ ∑ _ ∈ S, (4 * C ^ (-2 : ℤ)) := Finset.sum_le_sum fun W hW => hG W hW
      _ = (S.card : ℝ) * (4 * C ^ (-2 : ℤ)) := by simp
      _ ≤ ((2 * R) * q ^ pcp_countExponent δ R ℓ) * (4 * C ^ (-2 : ℤ)) := by
        gcongr
      _ = (80 / δ) * C ^ (-2 : ℤ) * q ^ pcp_countExponent δ R ℓ := by
        dsimp [R]
        ring
      _ ≤ (160 / δ) * C ^ (-2 : ℤ) * q ^ pcp_countExponent δ R ℓ := by
        gcongr
        norm_num
  · rw [Finset.not_nonempty_iff_eq_empty.mp hPempty]
    simp only [Finset.card_empty, Nat.cast_zero]
    positivity
  -- CHECKPOINT maximal_zoomout_count END

end PCPAlphabetSoundness
