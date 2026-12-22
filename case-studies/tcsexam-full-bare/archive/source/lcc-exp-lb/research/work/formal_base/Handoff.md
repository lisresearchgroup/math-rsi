# Normalization and arithmetic

`CoreAuxiliary.txt` contains the declarations for the full matching route. Its
contents go in the existing `LCCExpLB` namespace below the fixed-part marker.

- `fb_code_degree_bounds L hn hδ hd` gives `0 < d0` and `d0 ≤ n` from the
  density hypothesis. The proof counts the disjoint union of the triples.
- `fb_normalize_full L` supplies the two emitted sides and the successor,
  each injective on the choices for a fixed head. Its correction identity is
  an equality of linear maps `fbRead L u + fbRead L (next u e) =
  fbRead L (a u e) + fbRead L (b u e)`. The systematic reads are given by
  `fbRead_systematic L i`.
- `fb_chain_parameters hn hd` gives the positivity, real and natural length
  estimates, and both second-moment thresholds for
  `r = Nat.clog 2 n`, `ℓ = 8 * (r+1) * (n/d+1)`, and
  `M = 32 * (r+1) * (n/d+1)`.
- `fb_chain_sample_card V D r ℓ` counts the padded sample type. For
  `V = Fin n` and `D = Fin d`, apply `simp` with `Fintype.card_fin`.
- `fb_lift_parameter_bound` turns `k ≤ 8*M*log₂(2*|Ω|*M)` into the
  theorem's inequality with constant `10000000`. The sample size assumption
  is an upper bound, so the exact cardinality is more than sufficient.

`lake env lean -j 1 /research/work/formal_base/ExactCore.lean` ran in
`/app` and exited zero. It uses the fixed task definitions and umbrella import.
The six audited declarations use only `propext`, `Classical.choice`, and
`Quot.sound`. The checker reported two tactic-style warnings. The optional
discard-head branch and the independently checked 2-LDC wrapper remain
available in the separate source files.

## Endpoint frequencies

`Frequencies.lean` applies the finite sampler laws to singleton indicators.
It gives `lcFreq_leftDraw`, `lcFreq_rightDraw`, `lcFreq_leftRef`, and
`lcFreq_rightRef`, with densities `L`, `P`, `1`, and `R` divided by the
layer cardinality. It also provides `lcMoment_left` and `lcMoment_right`,
positivity of both reference frequencies, and direct inequalities
`lcLeftMoment_le` and `lcRightMoment_le`.

Use `python3 /research/work/formal_base/check_frequencies.py` to regenerate
the integrated scratch file with the chain, slot, sampler, and rounding
interfaces. Then run
`lake env lean -j 1 /research/work/formal_base/FrequencyCheck.lean` from
`/app`.
