import Task.PolynomialCertificate

/-! Integer certificate for full weight in dimension twelve over the field of five elements, when
the primal split-weight cells with `1 ≤ i`, `1 ≤ j`, `i + j ≤ 6` vanish. The literals `u`, `v`, `t`
below are those of `../cert_n12_six.json`; `../replay_six.py` re-checks them outside Lean. -/

open Matrix
namespace AlonJaegerTarsi.WeightTransform

set_option maxRecDepth 100000
set_option maxHeartbeats 10000000

private theorem pairing_ge_corner_w {n : ℕ} (C E : WeightTable n) (mass : ℤ)
    (hcorner : E 0 0 = mass) (h : ∀ i j, ¬(i = 0 ∧ j = 0) → 0 ≤ E i j * C i j) :
    mass * C 0 0 ≤ pairing E C := by
  have hb (i j : WeightIndex n) : (if i = 0 ∧ j = 0 then mass * C 0 0 else 0) ≤ E i j * C i j := by
    split_ifs with hz
    · rcases hz with ⟨rfl, rfl⟩
      rw [hcorner]
    · exact h i j hz
  calc
    mass * C 0 0 = ∑ i : WeightIndex n, ∑ j : WeightIndex n,
      if i = 0 ∧ j = 0 then mass * C 0 0 else 0 := by simp [ite_and]
    _ ≤ pairing E C := Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun j _ => hb i j))

/-- Sufficient numerical inequalities for positive full weight, with exemptions on both the
primal side (cells where `W` vanishes) and the dual side (cells where `V` vanishes). -/
theorem full_positive_of_multipliers_with_wzeros {n : ℕ} {W V : WeightTable n} {mass : ℤ}
    (h : SpectrumConstraints n W V mass) (hm : 0 < mass) (l : SpectrumMultipliers n)
    (K : WeightTable n) (hk : K = krawTable n)
    (hw : ∀ i j : WeightIndex n, primalException n i j ∨ W i j = 0 ∨ 0 ≤ l.wcoef K i j)
    (hv : ∀ i j : WeightIndex n, dualException i j ∨ V i j = 0 ∨ 0 ≤ l.vcoef i j)
    (hn : l.rhs < l.wcoef K 0 0 + l.vcoef 0 0) :
    0 < W (Fin.last n) (Fin.last n) := by
  subst K
  by_contra! hbad
  have hnn := le_antisymm hbad (h.wnonneg ..)
  have hw' := pairing_ge_corner_w (l.wcoef (krawTable n)) W mass h.wzero (fun i j hnz => by
    rcases hw i j with hex | hz | hnpos
    · have z : W i j = 0 := by
        rcases hex with h0 | hn' | hlo
        · exact False.elim (hnz ⟨Fin.ext h0.1, Fin.ext h0.2⟩)
        · simpa [show i = Fin.last n from Fin.ext hn'.1, show j = Fin.last n from Fin.ext hn'.2] using hnn
        · by_cases hij : i.val ≤ j.val
          · exact h.wlow _ _ (by omega) (by omega) hij (by omega)
          · rw [h.wsymm]
            exact h.wlow _ _ (by omega) (by omega) (by omega) (by omega)
      rw [z, zero_mul]
    · rw [hz, zero_mul]
    · exact mul_nonneg (h.wnonneg ..) hnpos)
  have hv' := pairing_ge_corner_w l.vcoef V mass h.vzero (fun i j hnz => by
    rcases hv i j with hex | hz | hnpos
    · have z : V i j = 0 := by
        rcases hex with h0 | hlo
        · exact False.elim (hnz ⟨Fin.ext h0.1, Fin.ext h0.2⟩)
        · by_cases hij : i.val ≤ j.val
          · exact h.vlow _ _ (by omega) hij (by omega)
          · rw [h.vsymm]
            exact h.vlow _ _ (by omega) (by omega) (by omega)
      rw [z, zero_mul]
    · rw [hz, zero_mul]
    · exact mul_nonneg (h.vnonneg ..) hnpos)
  have hlin := add_le_add hw' hv'
  rw [multiplier_identity h l, ← mul_add] at hlin
  exact (not_le_of_gt (mul_lt_mul_of_pos_left hn hm)) hlin

private def decidePairs {n : ℕ} (P : Fin n → Fin n → Prop)
    (d : ∀ i j, Decidable (P i j)) : Decidable (∀ i j, P i j) :=
  @Nat.decidableForallFin n _ (fun i => @Nat.decidableForallFin n _ (d i))

private theorem checkPairs {n : ℕ} (P : Fin n → Fin n → Prop)
    (d : ∀ i j, Decidable (P i j)) (h : @decide _ (decidePairs P d) = true) : ∀ i j, P i j :=
  @of_decide_eq_true _ (decidePairs P d) h

def kernel12six : WeightTable 12 :=
  !![1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1;
      48, 43, 38, 33, 28, 23, 18, 13, 8, 3, -2, -7, -12;
      1056, 836, 641, 471, 326, 206, 111, 41, -4, -24, -19, 11, 66;
      14080, 9680, 6280, 3755, 1980, 830, 180, -95, -120, -20, 80, 55, -220;
      126720, 73920, 39120, 17820, 6145, 845, -705, -505, 70, 270, -30, -330, 495;
      811008, 388608, 158208, 47808, 5408, -4117, -2142, 583, 808, -342, -492, 858, -792;
      3784704, 1419264, 397824, 48384, -21056, -9996, 2689, 2499, -1316, -756, 1554, -1386, 924;
      12976128, 3514368, 503808, -87552, -51712, 9328, 8568, -4117, -1352, 2988, -2472, 1518, -792;
      32440320, 5406720, -122880, -276480, 17920, 32320, -11280, -3380, 6145, -4455, 2445, -1155, 495;
      57671680, 3604480, -1310720, -81920, 122880, -24320, -11520, 13280, -7920, 3755, -1570, 605, -220;
      69206016, -2883584, -1245184, 393216, -16384, -41984, 28416, -13184, 5216, -1884, 641, -209, 66;
      50331648, -7340032, 524288, 196608, -131072, 53248, -18432, 5888, -1792, 528, -152, 43, -12;
      16777216, -4194304, 1048576, -262144, 65536, -16384, 4096, -1024, 256, -64, 16, -4, 1]

def multipliers12six : SpectrumMultipliers 12 where
  u := ![-139715022559984863281250, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  v := ![2015240857822653808593750, 0, 0, 0, 0, 0, 41278095703125000, 0, 0, 0, 0, 0, 0]
  t := !![0, 8254426553641590, 4071881025951204, 4571104453426566, 3959018217484920, 3672975019287390, 3356724961391796, 3098710635595578, 2875704882525456, 2692594002474630, 2547450952493580, 2440169775865986, 2370394141142328;
      8254426553641590, -688140779704932, 174084485979990, -49966924067523, 0, -19999307082746, -20227965116496, -22778101020270, -22165202571968, -19767618808770, -15242696229336, -8669040979286, 0;
      4071881025951204, 174084485979990, -71315818857360, 0, -11157295958032, -5497406378094, -4672843440180, -2985312091540, -1859339909544, -935845959882, -319501479064, 0, 0;
      4571104453426566, -49966924067523, 0, -4447354944168, 0, -633984042555, -267845004540, -198658156266, -95044152564, -33967847385, 0, 0, -36841742496;
      3959018217484920, 0, -11157295958032, 0, -309615523200, 0, -36381379320, -6410125800, -4039506000, 0, 0, -397168200, 0;
      3672975019287390, -19999307082746, -5497406378094, -633984042555, 0, -15569611200, 169075080, -738964800, 0, 0, 0, 0, 0;
      3356724961391796, -20227965116496, -4672843440180, -267845004540, -36381379320, 169075080, -1906098840, 169075080, 0, 169075080, 141719580, 169075080, 169075080;
      3098710635595578, -22778101020270, -2985312091540, -198658156266, -6410125800, -738964800, 169075080, 0, 0, 0, 0, 0, 0;
      2875704882525456, -22165202571968, -1859339909544, -95044152564, -4039506000, 0, 0, 0, 0, 0, 0, 0, 0;
      2692594002474630, -19767618808770, -935845959882, -33967847385, 0, 0, 169075080, 0, 0, 0, 0, 0, 0;
      2547450952493580, -15242696229336, -319501479064, 0, 0, 0, 141719580, 0, 0, 0, 0, 0, 0;
      2440169775865986, -8669040979286, 0, 0, -397168200, 0, 169075080, 0, 0, 0, 0, 0, 0;
      2370394141142328, 0, 0, -36841742496, 0, 0, 169075080, 0, 0, 0, 0, 0, 0]

theorem spectrum_full_positive_of_six {W V : WeightTable 12} {mass : ℤ}
    (h : SpectrumConstraints 12 W V mass) (hm : 0 < mass)
    (hz : ∀ i j : WeightIndex 12, 1 ≤ i.val → 1 ≤ j.val → i.val + j.val ≤ 6 → W i j = 0) :
    0 < W (Fin.last 12) (Fin.last 12) := by
  apply full_positive_of_multipliers_with_wzeros h hm multipliers12six kernel12six
  · have hk := checkPairs (fun i j : WeightIndex 12 => kernel12six i j = krawTable 12 i j)
      (fun _ _ => inferInstance) (by decide)
    exact funext (fun i => funext (hk i))
  · have hp := checkPairs (fun i j : WeightIndex 12 =>
        primalException 12 i j ∨ (1 ≤ i.val ∧ 1 ≤ j.val ∧ i.val + j.val ≤ 6) ∨
          0 ≤ multipliers12six.wcoef kernel12six i j)
        (fun _ _ => inferInstance) (by decide)
    intro i j
    rcases hp i j with he | ⟨h1, h2, h3⟩ | hn
    · exact Or.inl he
    · exact Or.inr (Or.inl (hz i j h1 h2 h3))
    · exact Or.inr (Or.inr hn)
  · have hv := checkPairs (fun i j : WeightIndex 12 =>
        dualException i j ∨ 0 ≤ multipliers12six.vcoef i j)
        (fun _ _ => inferInstance) (by decide)
    intro i j
    exact (hv i j).imp_right Or.inr
  · decide

end AlonJaegerTarsi.WeightTransform
