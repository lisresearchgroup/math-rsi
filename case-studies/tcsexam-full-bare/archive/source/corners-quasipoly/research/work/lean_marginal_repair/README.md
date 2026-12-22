# Actual chart marginal repair and retained tilt

The same Cartesian tilt \(M\), reference \(S\), conditioned law \(Q\), independent priors \(P_i\), and active sum law \(\nu\) are used throughout.

- MarginalCuts.lean (`MarginalCuts.lean`) gives upper-marginal control for raw positive cuts and a bounded exceptional part of the actual reference joint law. Complementation converts upper cuts on probabilities to absolute cut discrepancy. A weighted mixture defect transfers reference discrepancy to the actual tilt.
- RetainedTrim.lean (`RetainedTrim.lean`) builds the single subprobability \(M_r\) by discarding both role-ratio violations for each role, the bad sum region, and the high \(M/S\) likelihood. It scales by one common factor \(1+\delta\). Its three marginals are dominated by the intended priors and active sum law, and its mass loss is expressed using the cut and likelihood bounds.
- ChartTiltLaw.lean (`ChartTiltLaw.lean`) defines the actual Cartesian mixed tilt and its zero-extended sum marginal. Its row, column, sum projection, and normalized conditional multiplier identities are checked.
- ChartMarginalCuts.lean (`ChartMarginalCuts.lean`) instantiates the cut arguments for the actual reference and conditioned priors in the same inherited chart. It exposes the wedge ratio used by the uniform-sum raw cut and connects near-stationary defect to tilt marginal CutClose.
- TiltLikelihood.lean (`TiltLikelihood.lean`) derives \(\sum M^2/S\le(q/\mathrm{outerSum})^{2/p}\). The fiber bound compares the \(1-2\theta\) norm on the hits to its full physical fiber. The outer bound uses the checked finite geometric Hölder inequality at exponent \(1-2/p\).
- ActualRetained.lean (`ActualRetained.lean`) connects the actual Cartesian masses, active law, and relative square bound to the generic trim and supplies corner-support and vertex-ratio conclusions.

All six modules export under the pinned Lake environment. The independent import in Audit.lean (`Audit.lean`) prints only propext, Classical.choice, and Quot.sound for all thirteen inspected declarations. Audit output (`audit.log`) · Exact likelihood build (`likelihood-check-3.log`) · Exact chart cut build (`chart-cuts-check-2.log`) · Actual retained law build (`actual-trim-check-2.log`)

