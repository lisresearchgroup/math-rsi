# Finite Fourier kernel and local sifting

The consumer is the unequal-window sifter in [RelativeUpperSifter](../cyclic_conditional/RelativeUpperSifter.md). It uses probability masses. Fourier transform and convolution use unnormalized finite sums. Parseval multiplies the physical sum of squares by the ambient cardinality. In the compact-kernel estimate this normalization cancels, leaving the cardinality of the support union of the two kernels.

FiniteKernel.lean (`FiniteKernel.lean`) contains Parseval and the support-sensitive Cauchy–Schwarz formula checked in check-3.log (`check-3.log`). The later check adds the high/low spectral split on the smoothing kernel. Initial diagnostics (`check-1.log`) · Cast-normalization diagnostic (`check-2.log`)

## Finite empirical moment certificate

For a finite mean-zero (Z) with (|Z|le1), the pinned `Real.exp_bound` at order 2 gives (exp(tZ)le1+tZ+t^2Z^2) when (|t|le1). Its mean is at most (exp(t^2)). For (r^2) independent copies with positive integer (r), the exponential moment of (pmsum_j Z_j/r) is at most (e). The inequality (s^q/q!le e^s) for (sge0) gives
[
 mathbb Eleft|rac1{r^2}sum_j Z_j
ight|^q
 le 2erac{q!}{r^q}le 2eleft(rac qr
ight)^q .
]
For (qge2) use (r=O(qell/eta)) for the empirical test. This changes relative spectrum cost (O(R^4)) to (O(R^5)), hence per-step rank cost (O(a^{56})) to (O(a^{70})). The same conservative width accounting then gives degree at most 148, enough for the official degree 600. This simplification needs a Lean check.

## Riesz product and stationary excess

Use signs indexed by `Fin 3` to choose a character, its inverse, or the identity. The three coefficients per factor have norms at most one. An auxiliary law with all nonempty signed-product coefficients at most (4^{-m}) bounds the expected product by (1+3^m4^{-m}). With average real part at least (1/2) on the original set, (log(1+u/4)ge u/4-1/12) for (|u|le1) gives the Jensen lower bound (exp(m/24)). This gives the relative rank bound. Spectrum.lean (`Spectrum.lean`)

To infer an excess for the selected mass of coefficient (v), adjoin the deficit (p	heta) to (v) and scale that mass by (v/(v+p	heta)). This preserves the weighted sum. Weighted AM–GM proves the excess and (log(1+t)le t) bounds its penalty by (p	heta^2/v). StationaryExcess.lean (`StationaryExcess.lean`)

The localized empirical errors can be tested by shifted probability masses directly. If (n(x)le C,mu_D(x)) pointwise for a test law (n), convexity of (tmapsto t^q) gives ((mathbb E_n |e|)^qle C,mathbb E_{mu_D}|e|^q). For a good empirical tuple, its error is therefore at most (C^{1/q}) times the local moment bound against every shift of (W) used in telescoping. Each comparison of two empirical functions uses their exact shift identity and two such weighted error estimates. Summing over difference shifts before averaging the kernels gives the localized comparison. This avoids a separate Lean (L^q) function space or Minkowski proof. EmpiricalMoment.lean (`EmpiricalMoment.lean`)

## Current sifter assembly checkpoint

Actual soft two-window laws (`SoftSiftWindows.lean`), local empirical smoothing iteration (`LocalAlmostPeriods.lean`), and compact Fourier transfer on actual real kernels (`LocalSmoothing.lean`) pass their respective Lean audits. The relative spectrum output (`SiftBohrGeometry.lean`) gives an actual augmented Bohr set. The conditional bounded test assembly (`BoundedTestSmoothing.lean`) combines these pieces and is being debugged. It preserves the test under the uniform law of any nonempty subset of the output shape, which permits final collar selection. The explicit scalar and scale choices (`StandardSmoothing.lean`) and hard-cut input and strict density gain (`RelativePositiveSift.lean`) are written and still require pinned checks. The candidate rank uses (O((1+log R)^5)) for smoothing R-capped soft laws, or (O((1+log R)^{10})) from the raw input cap R.
