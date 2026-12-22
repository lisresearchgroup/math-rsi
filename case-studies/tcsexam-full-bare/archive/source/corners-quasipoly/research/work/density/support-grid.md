# Relative grid extraction and a support-grid obstruction

## Relative extraction by replacing one edge at a time

Let A and B be [0,1]-valued kernels on a finite product X×Y with independent uniform measures, and suppose
\[
\mathbb E 1_{X'}(x)1_{Y'}(y) A(x,y)\le k\mathbb E 1_{X'}(x)1_{Y'}(y)B(x,y)+\eta
\]
for all X',Y', with 0≤k≤1. By integrating superlevel rectangles, the inequality holds for any [0,1]-valued product g(x)h(y). This premise follows from a relative density cap on all rectangles whose two side densities are at least η, since all other rectangles have mass below η.

For a simple bipartite graph F with e edges, replacing any one A edge by kB in its product integrand costs at most η. Fix all vertices other than the replaced edge's two endpoints. All factors from other edges incident to an endpoint separate as g(x)h(y), since no other edge connects both endpoints. All remaining factors are constants in [0,1]. The sum of errors from iterating over edges is at most eη, so
\[
t(F,A)\le k^e t(F,B)+e\eta.
\]
For F=K_{p,2} this yields a relative increment on a large rectangle whenever the large A-grid moment obtained from a triangle deficit exceeds the B-grid norm times the relative density cap. It avoids requiring that every potential increment rectangle separately have typical additive support.

There are two residual requirements. First, prove suitable support B-grid norm bounds or replace/restrict the grid statistic to avoid spurious spikes. Second, choose the common additive ambient and support densities without exhausting a polylogarithmic budget.

## One full coordinate makes the ambient B-grid easy

For A supported in X×Y, use additive variables x,y,z=x+y and let z range over the full ambient group G. Orient the graph-deficit proof with common row z. The normalized arithmetic support on Z×X is the kernel B(z,x)=μ_Y(z−x), where μ_Y=1_Y/β_Y. Its K_{p,2} moment is exactly
\[
\mathbb E_{x,x'\in X} ((\mu_Y\circ\mu_Y)(x'-x))^p
=\mathbb E_d (\mu_X\circ\mu_X)(d)(\mu_Y\circ\mu_Y)(d)^p.
\]
The analogous identity holds for Z×Y. Hölder therefore bounds the moment by high self-correlation norms of X,Y. Both grid-derived increments can be obtained relative to the true arithmetic support. The new support may nevertheless have all three coordinates restricted; dropping the old Y or X restriction costs its density, and the easy grid identity no longer applies.

## Small support self-correlations—even all moment orders—do not bound the three-cut grid

Let β→0 and choose H≤G of relative size h comparable to β^(5/2) (for example G a very large elementary 2-group and β=2^(-2m), h=2^(-5m)). Put s=β+(1−β)1_H, b=E s, μ=s/b. Apply the same support weight in all three additive coordinates. There is an exact identity
\[
\mu\circ\mu-1=\frac{(1-\beta)^2h}{b^2}(1_H-h).
\]
Hence its L∞ norm tends to 0, as h/β² tends to 0. Yet the normalized B-codegree with lopsided row and column distributions is
\[
K(y,y')=\mathbb E_x\,\mu(x)\mu(x+y)\mu(x+y').
\]
For y,y'∈H we have K(y,y')≥h/b³, and μ gives H mass h/b. Thus
\[
\|K\|_{L^p(\mu\times\mu)}\ge(h/b)^{2/p}h/b^3
\asymp\beta^{3/p-1/2}.
\]
It diverges for every fixed p>6 and also for p growing with log(1/β). This is a genuinely rare three-way spike invisible to each support's pairwise self-correlation.

The example extends to indicators at any fixed finite moment scale q for the support self-correlations. Use G=F₂^N with H of codimension 5m, include all of H, and include every other point independently with probability β=2^(-2m). At each nonzero shift d, the product indicators in different d-pairs are independent since d has order two. Hoeffding and a union bound show all nonzero-shift self-correlations, before normalization, concentrate around s◦s within o(β²) when N is arbitrarily large for fixed m,q. The total support similarly concentrates around b. At zero shift the normalized autocorrelation is 1/actual density, whose contribution to the q-moment is negligible as N grows. The same grid lower bound from H survives since H is included deterministically. So the failure is not a fractional-weight issue; it concerns precisely the comparison using arbitrary restricted supports and raw upper grid moments.

The planted example can also keep every normalized single-vertex support degree close to one. In the weighted example that degree is μ*μ (or μ◦μ), whose deviation is the same O(h/β²) pointwise because H is a subgroup. For indicator versions use three independently sampled supports outside H; across any fixed x, the product 1_Y(y)1_Z(x+y) is independent as y ranges over G since the three supports are distinct and the map y↦x+y is injective. The expectation is exactly the weighted convolution, including x=0. Concentration plus a union bound yields simultaneous controlled single-vertex degrees in all three projections after normalization. Nonetheless the K-codegree spike on H survives. Minimum/maximum degree pruning at constant tolerance alone therefore cannot fix the raw comparison.
