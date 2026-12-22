# Route report

Execution is the MathRSI math-adapted route loop. Current round has a native Codex same-family route review and local mathematical derivations. Benchmark restrictions supersede network, paper and cross-family review defaults. The deadline is 2026-12-10 17:31:10.379504 UTC.

The original statement in FORMAL_SPEC.md has no change. LITERATURE.md records the pinned library interfaces. The imported qualitative corners theorem gives a tower size threshold.

The [native reviewer receipt](reviews/route_round1.md) confirms that the graph has exactly m edge-disjoint triangles and no additional triangles, on 3n vertices. Up to separate reindexing of the three modes its unrestricted tensor has ordinary slice rank n² over every field. The reviewer also checked the logarithmic threshold to real-exponent conversion and the sharp unconditional 2/3 density gap for n>1.

[GraphIncrement.md](work/GraphIncrement.md) proves an unconditional high-moment increment on one pair projection under a small triangle-count size gate. It handles unequal part sizes and gives a relative increment on x+y=z if the arithmetic denominator is controlled. [GRAPH_SPREAD.md](work/structure/GRAPH_SPREAD.md) contains a separate derivation and a coset entropy identity.

[STRUCTURE.md](work/structure/STRUCTURE.md) gives coset transfer and a conditional cyclic/elementary-abelian split, exhibits failure of product amplification, and proves a stronger exponent-two constant bound. [HIGH_MOMENT.md](work/structure/HIGH_MOMENT.md) derives a difference-convolution moment decomposition with a conditional almost-periodicity implication. [AMBIENT_OBSTRUCTION.md](work/structure/AMBIENT_OBSTRUCTION.md) rules out a polynomial ambient counting bound by exhibiting corner-free full supports x∈X,y∈Y,x+y∈Z.

[Density notes](work/density/obstructions.md) give a carry-free model obstruction and disprove uniform rectangle support estimates based on ordinary uncut weighted autocorrelation control. Fixed-digit boxes can contain corner-free sets of polynomial density in their dimension.

## Open obligations

G1. A density increment or lower corner count retaining common arithmetic support at exp(polylog(1/α)) scale. The graph increment controls absolute projection density. The arithmetic mask can absorb that gain. Any usable step must bound arithmetic incidence before and after the selected cut, or give a different common potential with a uniform ceiling.

G2. Even given arithmetic agreement, the current graph rectangle size guarantee depends on the minimum absolute projection density. If this sparsity is passed into subsequent cuts, logarithmic losses may grow multiplicatively over O(log(1/α)) rounds. Need relative-cost cuts, density replenishment, or a different iteration with cumulative additive logarithmic losses.

G3. A complete quantitative proof would need to be implemented below the original fixed marker and audited. Threshold.lean (`work/Threshold.lean`) is the scratch bridge. Development status is in VERIFICATION.md.

Current probe uses simultaneous localization and density potential on actual Γ. Test whether coset conditioning preserves the relative A density and discounted support volume under one choice. A conditional entropy estimate works if normalized vertex marginals in the selected coset stay controlled. It does not yet select an admissible coset or fix G2.

## Independent reassessment and bounded weighted probe

[Global review A](reviews/global_a.md) verified the exact threshold equivalence and the weighted ordered-tensor obstruction. Its Hamming-layer example has flat support degrees, satisfies the graph size gate, and has relative density 1 on a corner-free full arithmetic support. [Global review B](reviews/global_b.md) gives a separate deterministic reference where high grid spikes survive fixed-fraction vertex trimming despite small centered self-correlations. These exclude expanding raw grid comparisons with only the weaker premises.

The ensuing bounded probe changed the localization model. [WeightedLocality.md](work/WeightedLocality.md) proves exact marginal equality at a closure optimum, the likelihood identity, an entropy bound, and a common matching coset gain from one actual marginal density increment. The [Bohr-cover adaptation](work/density/weighted-localization.md) and [conditional reference repair](work/density/reference-factor-repair.md) are preserved with their stated local premises. Using strong upper-cut support control rather than raw autocorrelation, [ReferenceGrid.md](work/ReferenceGrid.md) closes the upper-grid step for an unchanged actual factor.

[Relative transfer](work/relative_probe/conditional-transfer.md) gives a weighted factor-maximality contradiction under upper rectangle mixing and a reference pair likelihood cutoff B0 with a sufficiently small discarded tail. Its cost is O((1+log(1/δ)+log B0)^2). This resolves the graph connection conditionally. The unresolved gate is to get an adequate B0 and cutoff without feedback from 1/(r−1), or to develop a transfer estimate which does not need such a tail. [Mixing obstruction](work/relative_probe/mixing-obstruction.md) shows that neither upper rectangle mixing nor factor maximality and fixed ambient density force a θ-independent cutoff, with θ=1−1/r. The constructed sets have corners, so this does not exclude a corner-specific replacement. An original quantitative threshold has not been obtained.

The [local weighted review](reviews/weighted_review.md) accepted the factor repair under its explicit caps and mixing premises, and isolated the `κ ≪ exp(−T)` cutoff on the additive error as needed in addition to `κ M' ≪ 1`. It independently established a true-optimum counterexample with typical likelihood of order exp(log(1/δ)/θ) despite the stated spread conditions, again on sets containing corners. The route needs a new estimate using corner-freeness, rather than a repetition of upper-support estimates or parameter tuning.

## Resumed checkpoints

[RESUMED.md](RESUMED.md) indexes the independent resumed batches. The weighted four-mode argument closes exact full supports over all prime fields when measured in rank, and gives an affine-slice near-full bound. The carried result from old territory was graph transfer given three likelihood caps. The genuinely new signed-mixing alternative needs only two, but the strong signed estimate for the third has no derivation on the same general reference. The arithmetic and star probes do not supply a low-cost step from arbitrary A to near-full support. Repeating a fixed-error upper-mixing argument is excluded by the new native review.

## Color-return and affine-fiber follow-through

[ACCEL.md](ACCEL.md) collects the scoped checks. The [native global checkpoint](reviews/accel_global.md) traced inverse-polynomial entropy gain through the factor optimizer and isolated a missing same-law upper KL bound or a density-potential gain. The [norm graph](work/accel_root/NormPalette.md) and [high-order palette](work/accel_root/HigherUniformPalette.md) exclude a generic relative-radius bound from balanced degrees and fixed-order uniformity. Poor radius gives many low-return rows against a single palette. The dictionary synchronizes supplied personal space defects once. The surviving obligation is a compatible corner-specific localization with additive logarithmic cost.

[AffineFibers.md](work/accel_root/AffineFibers.md) gives a degree-two logarithmic threshold over every finite abelian group when each occupied sum fiber is a subgroup coset. It avoids synchronization of those subgroups. Constant-density thinning can eliminate all large exact pieces, so universal exact subset extraction at the loss this model needs would already be stronger than the original target. [Thinning obstruction](work/accel_root/ThinningObstruction.md) · [Affine-fiber review](reviews/affine_review.md)

## Local hulls, cap-free transfer, and compatible gains

[CONTINUED.md](CONTINUED.md) indexes this batch. The local Roth proof and diagonal restriction close the exact full-hull subclass for every finite abelian group. Quasipolynomial hull holes are forced even for arbitrary corner-free subsets. Random thinning and the integer relation examples put precise limits on a reduction based only on keeping exact pieces or adding additive role tags.

The cap-free graph proof removes the original absolute pair-cap feedback from rectangle extraction. Its optional-edge comparison still needs exponentially accurate simple moments on the same localized reference. A separate positive block transfer and Cayley repair replace those tests by compatible positive hypotheses. Weak-bias and majorant fixtures stop a route using generic upper mixing alone. Exact block envelopes can also fail under generic moderate affine localization. None of those examples is corner-free.

Rolewise vertex modeling gives density relative to the two largest supports. The heavy binary argument gives a true compatible gain when enough fiber mass lies above the one-third threshold. Neither support condition is available for arbitrary sparse corner-free sets. The near-uniform lift removes original degree irregularity but leaves the possibility of a quotient-controlled graph deficit. The surviving problem is a genuinely corner-specific common gain or exact-zero counting theorem, with quasipolynomial losses, on the now available regular or same-law reference models.

## Directional evidence and same-law expansion

[BRIDGE.md](BRIDGE.md) records the latest scoped results. Exact connected translation packing, run-length moments, and noisy support decoding bound directional returns for arbitrary fibers. A phase partition with aggregate squared error below a constant fraction of the occupied mass, or comparable enclosure errors, gives a logarithmic size bound. The partition classes can be measured by entropy. Constant thinning of genuine dense corner-free hulls disperses at least half of the actual indicator Fourier energy even against fiber-specific polynomial-size frequency lists, so forcing the raw Fourier premise cannot be the missing general step.

Two pointwise nearly flat optimizer marginals admit a Cayley repair when the sum law has enough bipartite cut expansion. Exact coset support permits the internal gap. Unweighted optima on inputs with corners show a genuine gap dependence, and the corner-free tag lift does not guarantee the optimizer's regularity. A long biased bent-sign construction also forces a large loss for a dominating positive block, even on moderately localized slices. The strongest surviving optimizer obligation is a corner-specific means of choosing one compatible cell whose actual marginals, third law, and cut tests remain synchronized. The strongest surviving direct obligation is a high-variation count or a noise-robust density increment. [Native global assessments](reviews/bridge_global.md) · [Scoped exact review](reviews/bridge_zero_review.md) · [Scoped reference review](reviews/bridge_flat_review.md)

The follow-through sharpens the same-law gate. A random cut on matched leaf labels transfers small optimizer leakage to small tilted-law leakage independent of the leaf count. The remaining precision is obtaining upper defects small compared with the acquired gaps. If local repairs are obtained on branches over one common sum coset, patch them using the original third factor and only first-role and second-role trims. There is then a direct unconditional graph-increment contradiction on a near-regular input. The separate scaled-hull cut approximation is ruled out on the raw input by prime cyclic as well as product examples. [Matched-coset patching](work/bridge_root/MatchedCosetPatching.md) · [Optimizer gate](work/bridge_root/RegularOptimizerGate.md) · [Prime cyclic obstruction](work/noise_robust_exact/ScaledHullObstruction.md)

## Polynomial and interpolation reassessment

[POLY_RESUME.md](POLY_RESUME.md) collects the latest direct and weighted probes. Fresh read-only reviewers located the actual-gap precision gate and proposed a joint polynomial template outside the exact hull model. The polynomial cell conclusion now checks in Lean. A rank argument also handles its intersection with arbitrary role masks, and period-based cells yield a cyclic proxy count. Neither route currently supplies a cut approximation of arbitrary inputs at the necessary scale.

The one-sided linear actual-gap proposal fails by a reviewed radial binary construction. It separates the required precision by a full logarithm while retaining a fixed likelihood discrepancy. A logarithmically weaker sufficient estimate would still fit the compatible spectral schedule, but remains unproved. The two-sided result and the normalized-prior result do not cover this one-sided actual-law regime.

The alternate product-norm potential genuinely preserves exact marginal factors and gives a compatible quotient increment above the critical exponent. Its independent binary small-doubling probe gives compatible tail control with a sharpened threshold and additive log-index cost. A mixed plane/product potential preserves an approximately matching tilt, yields conditional cap-free graph transfer under the established reference moments, and has a joint quotient Rényi gain. Neither acquires the same-reference moment accuracy. A separate weighted rank argument forces nonzero reference codegrees on most high-entropy prime-field bases, removing a zero-overlap obstruction but not giving a rectangle increment. [Global reviews](reviews/poly_resume_global.md) · [Precision review](reviews/actual_gap_review.md) · [Interpolation review](reviews/interpolation_review.md)

## Weighted score modeling and an acquired positive graph gate

[SCORE_MODEL.md](SCORE_MODEL.md) collects the current work. Weighted score modeling proves normalized lower reference codegree in cyclic and odd-order groups. Compatible KL disintegration and prime-field isolation give a fixed-marginal entropy gain for arbitrary finite abelian groups. This gain is exponential in a polynomial of the entropy deficit, below the optimizer's allowance.

The positive graph caller can now acquire the upper tests in the binary exact shared-marginal model by compatible marginal spread and arithmetic product repair. One moderate actual marginal suffices, with cumulative rank loss \(O((1+L)^{51})\). A new optimizer obstruction shows terminal spread can coexist with all three high-information pairs, even at genuine global optima, on inputs with corners. The smallest live acquisition on this route is a corner-specific lower independent mass for one actual cross-codegree witness. The prior two-flat approach fails as a universal selector on a hypothetical dense corner-free set after three-role thinning. A direct alternative remains a common-region density or fiber-moment increment. [Positive caller](work/cayley_next/OneMarginalSpreadGate.md) · [Optimizer obstruction](work/cayley_next/HiddenThinHull.md) · [Fresh global scope](reviews/cayley_scope.md) · [Fresh cost assessment](reviews/cayley_next.md)

## Mixed fiber objective and bounded-exponent closure

The [mixed norm](work/exact_soft_gate/MixedFiberPotential.md) closes the binary mathematical case unconditionally with log degree 52. Taking exact kernels rather than Bohr neighborhoods adds the factor \(\log(2\exp G)\) in arbitrary finite abelian groups. [Independent review](reviews/mixed_fiber_review.md)

The high-exponent branch needs a prime-cyclic proof, with a log degree at most 548 sufficient. Exact window Jensen formulas and local sifting progress exist. The cyclic theory does not yet preserve the mixed normalization across compatible asymmetric windows and acquire the needed conditional reference domination. The coprime carry model preserves density to within one aggregate-carry layer but yields a cyclic model of full exponent. [Current evidence](MIXED_PROGRESS.md)

## Actual inherited chart route

The local conditional reference acquisition has a written candidate on one inherited chart. [Candidate chain](CYCLIC_CANDIDATE.md) · [Exact chart selection](work/local_profile_sift/InheritedCharts.md) · [Graph and quantitative caller](work/local_profile_sift/ChartGraphCaller.md)

The initial independent native review supports the finite-abelian scope and identifies an implementation condition for the terminal chart family. Allow the geometric offset of the sum center and sum widths as small as the collars require. This is the same family that is tested when selecting the inherited chart. The absolute log inverse cardinality estimate suffices, so the proof need not pay for the aspect in the soft objective coefficient. The graph calculation can use the actual inherited independent prior as its row baseline after trimming, which shortens the adaptive comparison.

The full review still has to close the local sifter, common cost, and acquisition estimates. Formalization proceeds on genuine shared components: finite Fourier and compact-kernel smoothing, dependent latent graph amplification, and finite averaging for inherited-chart selection. The prior conditional Lean threshold bridge remains the final caller.

The [end-to-end native review](reviews/cyclic_full_review.md) subsequently passed the corrected mathematical proof directly for all finite abelian groups. The single-scale Bohr collar and purely finite empirical moment simplify formalization. The former replaces multiscale regularity by finite counting at one designated tolerance. The latter can use a larger sample and rank cost, still below the degree-600 budget. [One-scale geometry](work/lean_bohr_geometry/SingleScaleBridge.md) · [Empirical certificate](work/lean_bohr_kernel/README.md)
