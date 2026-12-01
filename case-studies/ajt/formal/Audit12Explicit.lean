import Twelve.DimensionTwelve

/-! Additional callers of the dimension-twelve theorem, kept outside the audited project tree.
Run from `results/lean-ajt12`:  `lake env lean ../audit-extra/Audit12Explicit.lean`.

No `open`, no notation: every Mathlib name is written out. -/

/-- The frozen statement with fully qualified names; instances are found by elaboration. -/
theorem SpecCheck.original_shape_F5_n12
    (A : Matrix (Fin 12) (Fin 12) (ZMod 5)) (hA : Matrix.det A ≠ 0) :
    ∃ x : Fin 12 → ZMod 5,
      (∀ i : Fin 12, x i ≠ 0) ∧
        (∀ i : Fin 12, (Finset.sum (Finset.univ : Finset (Fin 12)) fun j => A i j * x j) ≠ 0) :=
  AlonJaegerTarsi.hasAJTVector_five_dim_twelve A hA

/-- The same statement with the instances written out: `Fin.fintype 12`, `instDecidableEqFin 12`
and `ZMod.commRing 5`. -/
theorem SpecCheck.canonical_instances
    (A : Matrix (Fin 12) (Fin 12) (ZMod 5))
    (hA : @Matrix.det (Fin 12) (instDecidableEqFin 12) (Fin.fintype 12) (ZMod 5) (ZMod.commRing 5) A
      ≠ 0) :
    ∃ x : Fin 12 → ZMod 5,
      (∀ i : Fin 12, x i ≠ 0) ∧
        (∀ i : Fin 12,
          (@Finset.sum (Fin 12) (ZMod 5) (ZMod.commRing 5).toAddCommMonoid
            (@Finset.univ (Fin 12) (Fin.fintype 12)) fun j => A i j * x j) ≠ 0) := by
  have h := SpecCheck.original_shape_F5_n12 A (by convert hA)
  convert h

#check @SpecCheck.original_shape_F5_n12
#check @SpecCheck.canonical_instances
#print axioms SpecCheck.original_shape_F5_n12
#print axioms SpecCheck.canonical_instances
