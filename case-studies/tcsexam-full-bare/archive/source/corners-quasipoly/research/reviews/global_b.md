# Independent global reassessment B

## Provisional route decision

The local graph increment and one-dimensional additive increment do not currently compose into a quasipolynomial corners proof. The graph argument gives an absolute projection-density increment. Its arithmetic incidence denominator and its cut cost require separate estimates on the selected cuts. The additive argument controls mixed convolution against one cut when the two unchanged normalized supports have small centered self-correlations. Its hypotheses do not control the two-cut denominator or the high-moment arithmetic comparison on three restricted supports. An increment of a single support on a translated Bohr set also provides no guarantee that the same translate retains the relative density of A in the common arithmetic support.

The precise input cutoff needed for rate 1/600 is log n ≥ C(1+log(1/α))^600 for a positive initial density α, up to constants and small-order bookkeeping. It is useful to count the cost using r_i=log(n²/m_i), where m_i is the number of retained A points after i steps. Let the current supports be X,Y,Z and let ρ_XY=m_i/(|X||Y|), with analogous definitions on the other sides. The gate for every orientation of the graph argument is
[
|Z|ρ_{XZ}ρ_{YZ}=rac{m_i^2}{|X||Y||Z|}ge n e^{-2r_i}.
]
Each log reciprocal projection density is bounded above by r_i. The cut guarantee therefore gives only an upper cost bound of order (1+r_i)² in the worst case. If the increment is in XY and the retained side fractions are λ_X,λ_Y, then m_{i+1}≥(1+σ)m_iλ_Xλ_Y, so the available recurrence is
[
r_{i+1}le r_i+O((1+r_i)^2).
]
Even if each of O(log(1/α)) rounds gave a constant relative increment, iterating this bound yields a worst-case upper estimate exp(O(2^i log(2+r_0))) for r_i. The estimate works for a bounded number of steps and is inadequate over the whole iteration. It does not show that the actual cuts incur those losses.

A one-sided test against rectangles with shrinkage exp(−O((1+r_i)²)) can use additive moment order of order (1+r_i)², by Hölder, if all required relative errors are constant. With support log-density comparable to r_i, the derived one-dimensional Bohr size estimate then has an upper cost of order (1+r_i)^15. Applying that estimate on the current supports and recycling the new log-density in the next round likewise supplies no additive bound. The target would follow from a sequence in which the necessary ambient and cut costs have cumulative size O((1+log(1/α))^600) and the relative A density grows sufficiently often. No available invariant gives both. In particular, proving arithmetic agreement by assuming uniformity at the newly selected sparsities, while using the graph cut bound to justify the expense of attaining that uniformity, leaves a circular quantitative dependency.

The relative grid extraction is sound and removes a quantifier difficulty. One only needs a global arithmetic grid comparison under the hypothesis of no large relative-increment rectangle. At a three-cut stage its raw high grid moment can be very far from the expected value. The following probe strengthens the known failure of that comparison. The bad pairs can survive every small separate vertex trim, even with all normalized one-vertex degrees on the original supports near one.

## Analytic probe on vertex trimming

Take Q=(ℤ/3ℤ)^(5m), t=3^(3m), G=Q^t, and h=|Q|⁻¹=3^(−5m). All averages in G are uniform. Let
[
S_i={xin G:x_i=0, x_j
e0	ext{ for }j
e i},
qquad S=igsqcup_{i=1}^t S_i,
qquad eta=th(1-h)^{t-1}.
]
Use S for X,Y,Z. Then β is the density of S, β∼3^(−2m), h∼β^(5/2), and t∼β^(−3/2). Each S_i has density β/t. Put μ=1_S/β. The choice of odd characteristic ensures the probe has no reliance on a special exponent-two identity.

For a shift d let W=W(d)=|{i:d_i=0}|. The unnormalized exact-one autocorrelation satisfies
[
(t-W)(t-W-1)h^2(1-2h)^{t-2}
le mathbb E_x1_S(x)1_S(x+d)
le t(t-1)h^2+Wh.
]
For the upper bound choose the zero coordinates of x and x+d. Distinct indices fix two coordinates, and an equal index requires a zero coordinate of d. For the lower bound choose distinct indices i,j where d is nonzero. Set x_i=0 and x_j=−d_j. At each remaining index avoid 0 and −d_k, which costs a factor at most 2h. The events for the different choices of (i,j) are disjoint.

Dividing by β² yields
[
|(mucircmu)(d)-1|
le Cleft(th+t^{-1}+(h/eta^2+t^{-1})W(d)ight)
]
for all large m. Under uniform d, W is a binomial variable with parameters t,h. Since E exp(W)=(1+(e−1)h)^t=O(1), the bound u^p≤(p/e)^p e^u gives ∥W∥_p=O(p) for p≥1. Thus
[
|mucircmu-1|_p
=Oigl(eta+eta^{3/2}+eta^{1/2}pigr).
]
In particular it tends to zero for any fixed power of log(1/β) as moment order. The normalized arithmetic degree in each of the three projections is 1+O(β^(1/2)) at every support vertex. Indeed S is symmetric under negation and each support vertex, viewed as d, has W(d)=1.

Now let X',Y',Z' be any separate subsets of S, each retaining at least 99/100 of S. Call an index good when every one of X',Y',Z' retains at least 9/10 of S_i. Equal block sizes and the deletion budget imply that at least 7t/10 indices are good. Fix y,y'∈Y' in a common good block S_i. All x with x_i=0 and x_j outside {0,−y_j,−y'_j} for j≠i have x,x+y,x+y'∈S_i. They have ambient density at least h(1−3h)^(t−1). Within this set the additional conditions x∈X' and x+y,x+y'∈Z' remove at most 3β/(10t) of ambient density. Each translation is injective into S_i on the set being tested, and each missing set in that block has density at most β/(10t). Hence for large m the admissible x have density at least h/2.

Normalize each trimmed support by its own density. For the corresponding B-codegree kernel
[
K'(y,y')=mathbb E_xmu_{X'}(x)mu_{Z'}(x+y)mu_{Z'}(x+y')
]
the preceding estimate gives K'(y,y')≥h/(2β³) on all such pairs. Under independent uniform y,y' in Y', each good block has probability at least 9/(10t), so these pairs have total probability at least 1/(2t). Consequently
[
|K'|_{L^p(mu_{Y'}	imesmu_{Y'})}
ge rac{h}{2eta^3}(2t)^{-1/p}
gtrsim eta^{-1/2+3/(2p)} .
]
This tends to infinity for any fixed p>3 and for moment order proportional to log(1/β). The same construction works in each orientation by symmetry. This disproves a route that promotes ordinary high-moment one-dimensional self-correlation and uniform single-vertex degree control to a raw grid bound via small vertex deletion. The spikes lie on many blocks and no small union of deleted vertices meets them all. The example is an arithmetic support example and does not supply a corner-free A with the relevant relative density.

## Remaining direction

One concrete change to the grid route survives the probe. Use a bounded test factor on the pair of vertices on the two-vertex side of K_{p,2} to omit high B-codegrees, rather than removing support vertices. The relative edge replacement lemma still applies to the resulting grid statistic. When replacing one edge, fix the other vertices. The extra test depends only on the remaining endpoint on the two-vertex side, so it is absorbed into that endpoint's bounded factor. The same argument permits a bounded extra test depending only on the vertices on the p-vertex side. This would suppress the explicit same-block spike.

The required lower estimate has changed. The triangle-deficit proof passes from an unweighted cross moment to the full unweighted self moments by Cauchy–Schwarz. Deleting selected pairs from the self moments is not justified by that identity. A useful next test is whether the negative cross witness on the actual A projection forces a p-th grid excess after a support-defined pair test that removes the large arithmetic B-codegrees. An affirmative estimate would have to retain the logarithmic moment order with relative error and power-scale cut threshold. Even such an estimate would still need to be paired with an ambient cost argument to address the recurrence above. This is a different local comparison, with no verified end-to-end alternative route. The proof of the original Lean theorem remains open.

## Memory update

- The graph size gate is orientation independent and is bounded below by n exp(−2r) for r=log(n²/m). Track actual retained A mass when assessing repeated cuts.
- A raw support-grid upper bound cannot follow from individual centered self-correlations at polylogarithmic moment orders, nearly constant vertex degrees, and deletion of a small fraction of each support. The exact-one-zero-coordinate construction proves this deterministically in odd elementary abelian groups and at moments p>3.
- The relative rectangle-to-grid replacement supports arbitrary bounded test factors on either side's tuple alone. Conditioning on support-good pairs therefore preserves the upper comparison. The open step is a matching logarithmic-depth triangle-deficit lower comparison with those tests and a cumulative ambient budget.
- No imported theorem or added Lean code was used, and no conclusion about the main theorem follows from the probe.
