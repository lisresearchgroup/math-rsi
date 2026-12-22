# Lean Bohr geometry

BohrGeometry.lean (`BohrGeometry.lean`) is a standalone helper module in `CornersResearch.BohrGeometry`. It uses finite sets of additive characters into \(\mathbb C\), real chord widths, and no assumptions on the finite abelian group beyond the official ones. [SingleScaleBridge.md](SingleScaleBridge.md) shows how one quantitative shell replaces the multiscale regularity calls throughout the mathematical proof. The external reviewer checkpoints are pending. A/C would concern the eventual official export and a cross-family reviewer cannot be invoked within the allowed Bare environment. This scratch module is outside the official source.

The principal declarations are grouped below.

- `card_bohr_le_cells_mul_card_dilate`, `card_univ_le_cells_mul_card_bohr`, and `log_card_univ_le_log_card_bohr_add` use real and imaginary bins and subtraction of a fixed point in each joint cell.
- `exists_goodCollar` gives a dilate of factor in \([1/2,1]\) with the guaranteed explicit `collarWidth`. `div_rank_le_collarWidth` bounds that width below, and `card_shell_le` bounds the omitted mass before any weighting.
- `symmDiff_translate_subset_shell` and `card_symmDiff_translate_le` give the translation estimate. `chord_le_of_spectrum_of_collar` works at any positive spectrum threshold \(\rho\) with phase slack \(\epsilon/\rho\).
- `exists_enlargement_and_sum` gives a thin sibling enlargement and a separately collared sum shape. `compatible_fiber_eq` and `compatible_fiber_card` give the full exact physical fiber at every sum of an offset child.
- `card_eligible_cover`, `sum_eligible_translate_le`, and `sum_eligible_translate_ge_inner` give multiplicity at most \(|E|\) on the parent and exactly \(|E|\) throughout its inner region. They count by centers, including repeated translates.

To reproduce from `/app`, compile with the pinned Lake environment, then audit the independent import:

```sh
lake env lean -j 1 -R /research/work/lean_bohr_geometry \
  -o /research/work/lean_bohr_geometry/olean/BohrGeometry.olean \
  /research/work/lean_bohr_geometry/BohrGeometry.lean
lake env bash -c 'LEAN_PATH=/research/work/lean_bohr_geometry/olean:$LEAN_PATH lean -j 1 /research/work/lean_bohr_geometry/Audit.lean'
```

The author checker found normal finite indexing and cast issues in earlier runs. Phase-cell diagnostic (`card-check.log`) · Collar diagnostic (`collar-check.log`) · Translation diagnostic (`translation-check.log`)


## Checked graph transport

LatentCover.lean (`LatentCover.lean`), CenterMass.lean (`CenterMass.lean`), and LatentGraph.lean (`LatentGraph.lean`) formalize the two-center lift, good-center deficit bound, weighted outer wedge collar, exact independent conditional row laws, and application of the checked graph moments. The witness and both near-geometric center masses are selected jointly by exists_amplified_pivot_of_center_spread. ChartLawBridge.lean (`ChartLawBridge.lean`) identifies the actual Cartesian wedge law and reference bound against the soft objective. ChartGeometryBridge.lean (`ChartGeometryBridge.lean`) checks the compatible same-chart fiber size and the inherited jitter's deep-member premise. Geometry audit (`audit.log`) · Latent transport audit (`latent-audit-final.log`) · Actual chart law audit (`law-bridge-check-2.log`) · Chart geometry bridge audit (`bridge-check.log`)
