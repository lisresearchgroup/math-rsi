import Task.PolynomialCertificate

/-! Integer certificate for full weight in dimension thirteen over the field of five elements,
when the primal split-weight cells with `1 ≤ i`, `1 ≤ j`, `i + j ≤ 7` and the dual split-weight
cells `(1,1)`, `(1,2)`, `(2,1)`, `(1,3)`, `(3,1)`, `(2,2)` vanish (together with the axis cells
of both tables). The multipliers are copied from the integer certificate
`../../thirteen/certificate.json`; the kernel is computed from its defining
Krawtchouk formula. The companion
`../../thirteen/verify_lean_literals.py` compares every literal with that file. -/

open Matrix
namespace AlonJaegerTarsi.WeightTransform

set_option maxRecDepth 100000
set_option maxHeartbeats 20000000

private theorem pairing_ge_corner_c {n : ℕ} (C E : WeightTable n) (mass : ℤ)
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

/-- Pairing lemma with explicit zero cells: away from the corner `(0,0)`, every cell of `W` is
either the full-weight cell, a zero cell of `W`, or has nonnegative primal coefficient, and every
cell of `V` is either a zero cell of `V` or has nonnegative dual coefficient. -/
theorem full_positive_of_multipliers_cellzeros {n : ℕ} {W V : WeightTable n} {mass : ℤ}
    (h : SpectrumConstraints n W V mass) (hm : 0 < mass) (l : SpectrumMultipliers n)
    (K : WeightTable n) (hk : K = krawTable n)
    (hw : ∀ i j : WeightIndex n, ¬(i = 0 ∧ j = 0) →
      (i = Fin.last n ∧ j = Fin.last n) ∨ W i j = 0 ∨ 0 ≤ l.wcoef K i j)
    (hv : ∀ i j : WeightIndex n, ¬(i = 0 ∧ j = 0) → V i j = 0 ∨ 0 ≤ l.vcoef i j)
    (hn : l.rhs < l.wcoef K 0 0 + l.vcoef 0 0) :
    0 < W (Fin.last n) (Fin.last n) := by
  subst K
  by_contra! hbad
  have hnn := le_antisymm hbad (h.wnonneg ..)
  have hw' := pairing_ge_corner_c (l.wcoef (krawTable n)) W mass h.wzero (fun i j hnz => by
    rcases hw i j hnz with ⟨rfl, rfl⟩ | hz | hnpos
    · rw [hnn, zero_mul]
    · rw [hz, zero_mul]
    · exact mul_nonneg (h.wnonneg ..) hnpos)
  have hv' := pairing_ge_corner_c l.vcoef V mass h.vzero (fun i j hnz => by
    rcases hv i j hnz with hz | hnpos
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

def kernel13 : WeightTable 13 :=
  !![1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1;
      52, 47, 42, 37, 32, 27, 22, 17, 12, 7, 2, -3, -8, -13;
      1248, 1008, 793, 603, 438, 298, 183, 93, 28, -12, -27, -17, 18, 78;
      18304, 13024, 8844, 5639, 3284, 1654, 624, 69, -136, -116, 4, 99, 44, -286;
      183040, 112640, 64240, 32840, 14065, 4165, 15, -885, -410, 190, 290, -110, -385, 715;
      1317888, 684288, 314688, 119088, 29988, -737, -4962, -1437, 1088, 738, -612, -462, 1188, -1287;
      7028736, 2973696, 1030656, 239616, 576, -26464, -5879, 4831, 1916, -2124, -414, 2046, -2244, 1716;
      28114944, 9191424, 2095104, 105984, -135936, -30656, 19324, 5879, -6616, -36, 3744, -4026, 2904, -1716;
      84344832, 19464192, 1892352, -626688, -188928, 69632, 22992, -19848, 737, 7497, -7443, 4917, -2673, 1287;
      187432960, 25231360, -1802240, -1187840, 194560, 104960, -56640, -240, 16660, -14065, 8210, -4015, 1760, -715;
      299892736, 11534336, -6488064, 65536, 475136, -139264, -17664, 39936, -26464, 13136, -5639, 2211, -814, 286;
      327155712, -18874368, -4456448, 1769472, -196608, -114688, 95232, -46848, 19072, -7008, 2412, -793, 252, -78;
      218103808, -33554432, 3145728, 524288, -458752, 196608, -69632, 22528, -6912, 2048, -592, 168, -47, 13;
      67108864, -16777216, 4194304, -1048576, 262144, -65536, 16384, -4096, 1024, -256, 64, -16, 4, -1]

def multipliers13seven : SpectrumMultipliers 13 where
  u := ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  v := ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  t := !![0, 11449259158817734893939, 5522253915685860433255, 6238750666903679617221, 5417535798997166259338, 5061425905099470645265, 4665811621314100494015, 4350075578630826926441, 4079173369148151880756, 3859287118780615175133, 3687689739303021818705, 3564963985440739394065, 3491100306966352559166, 3465905062464641893721;
      11449259158817734893939, -954473992514651750580, 243223076082606107551, -71009228094785540525, 0, -27786157602504432916, -27773247729158430275, -31446161684050443264, -31411413105010459870, -29561239777043108000, -25465837751965963881, -19201127323125301960, -10702213543035442604, 0;
      5522253915685860433255, 243223076082606107551, -100757376110107388610, 0, -15001661293367710276, -7160928865566332136, -6108330283532844975, -3838755406277545240, -2393257927854553698, -1198263981276394596, -406193446689561061, 0, 0, -420384166219172728;
      6238750666903679617221, -71009228094785540525, 0, -6509757681221963196, 0, -894298332878412435, -378014733405654180, -263956791769599942, -125193029038068708, -43980490302573525, 0, 0, -41136156389185152, -126691385331851343;
      5417535798997166259338, 0, -15001661293367710276, 0, -407279476648017792, 0, -64446840911078640, -15973093226471220, -11201200635965760, -2163954258650016, 0, 0, 0, 0;
      5061425905099470645265, -27786157602504432916, -7160928865566332136, -894298332878412435, 0, -16790949550594800, 0, 0, 0, 0, 0, -133259104307700, 0, 0;
      4665811621314100494015, -27773247729158430275, -6108330283532844975, -378014733405654180, -64446840911078640, 0, -3934082059034400, 0, -295126641104400, 0, 0, 0, 0, 0;
      4350075578630826926441, -31446161684050443264, -3838755406277545240, -263956791769599942, -15973093226471220, 0, 0, 0, 0, 0, 0, 0, 0, 0;
      4079173369148151880756, -31411413105010459870, -2393257927854553698, -125193029038068708, -11201200635965760, 0, -295126641104400, 0, 0, 0, 0, 0, 0, 0;
      3859287118780615175133, -29561239777043108000, -1198263981276394596, -43980490302573525, -2163954258650016, 0, 0, 0, 0, 0, 0, 0, 0, 0;
      3687689739303021818705, -25465837751965963881, -406193446689561061, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
      3564963985440739394065, -19201127323125301960, 0, 0, 0, -133259104307700, 0, 0, 0, 0, 0, 0, 0, 0;
      3491100306966352559166, -10702213543035442604, 0, -41136156389185152, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
      3465905062464641893721, 0, -420384166219172728, -126691385331851343, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- Positive full weight in dimension thirteen. Hypotheses: `W` vanishes on the axis cells and on
the cells with `1 ≤ i`, `1 ≤ j`, `i + j ≤ 7`; `V` vanishes on the axis cells and on the cells
`(1,1)`, `(1,2)`, `(2,1)`, `(1,3)`, `(3,1)`, `(2,2)`. -/
theorem spectrum_full_positive_of_seven {W V : WeightTable 13} {mass : ℤ}
    (h : SpectrumConstraints 13 W V mass) (hm : 0 < mass)
    (hwax : ∀ i j : WeightIndex 13, (i.val = 0 ∧ j.val ≠ 0) ∨ (j.val = 0 ∧ i.val ≠ 0) → W i j = 0)
    (hwz : ∀ i j : WeightIndex 13, 1 ≤ i.val → 1 ≤ j.val → i.val + j.val ≤ 7 → W i j = 0)
    (hvax : ∀ i j : WeightIndex 13, (i.val = 0 ∧ j.val ≠ 0) ∨ (j.val = 0 ∧ i.val ≠ 0) → V i j = 0)
    (hvz : ∀ i j : WeightIndex 13,
      (i.val = 1 ∧ 1 ≤ j.val ∧ j.val ≤ 3) ∨ (j.val = 1 ∧ 1 ≤ i.val ∧ i.val ≤ 3) ∨
        (i.val = 2 ∧ j.val = 2) → V i j = 0) :
    0 < W (Fin.last 13) (Fin.last 13) := by
  apply full_positive_of_multipliers_cellzeros h hm multipliers13seven kernel13
  · have hk := checkPairs (fun i j : WeightIndex 13 => kernel13 i j = krawTable 13 i j)
      (fun _ _ => inferInstance) (by decide)
    exact funext (fun i => funext (hk i))
  · have hp := checkPairs (fun i j : WeightIndex 13 =>
        (i.val = 13 ∧ j.val = 13) ∨ (i.val = 0 ∧ j.val ≠ 0) ∨ (j.val = 0 ∧ i.val ≠ 0) ∨
          (1 ≤ i.val ∧ 1 ≤ j.val ∧ i.val + j.val ≤ 7) ∨
          0 ≤ multipliers13seven.wcoef kernel13 i j)
        (fun _ _ => inferInstance) (by decide)
    intro i j _
    rcases hp i j with ⟨h1, h2⟩ | h1 | h1 | ⟨h1, h2, h3⟩ | hn
    · exact Or.inl ⟨Fin.ext (by simpa using h1), Fin.ext (by simpa using h2)⟩
    · exact Or.inr (Or.inl (hwax i j (Or.inl h1)))
    · exact Or.inr (Or.inl (hwax i j (Or.inr h1)))
    · exact Or.inr (Or.inl (hwz i j h1 h2 h3))
    · exact Or.inr (Or.inr hn)
  · have hv := checkPairs (fun i j : WeightIndex 13 =>
        (i.val = 0 ∧ j.val ≠ 0) ∨ (j.val = 0 ∧ i.val ≠ 0) ∨
          (i.val = 1 ∧ 1 ≤ j.val ∧ j.val ≤ 3) ∨ (j.val = 1 ∧ 1 ≤ i.val ∧ i.val ≤ 3) ∨
          (i.val = 2 ∧ j.val = 2) ∨ 0 ≤ multipliers13seven.vcoef i j)
        (fun _ _ => inferInstance) (by decide)
    intro i j _
    rcases hv i j with h1 | h1 | h1 | h1 | h1 | hn
    · exact Or.inl (hvax i j (Or.inl h1))
    · exact Or.inl (hvax i j (Or.inr h1))
    · exact Or.inl (hvz i j (Or.inl h1))
    · exact Or.inl (hvz i j (Or.inr (Or.inl h1)))
    · exact Or.inl (hvz i j (Or.inr (Or.inr h1)))
    · exact Or.inr hn
  · decide

end AlonJaegerTarsi.WeightTransform
