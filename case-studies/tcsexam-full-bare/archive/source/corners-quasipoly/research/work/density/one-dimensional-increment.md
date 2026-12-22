# A one-dimensional high-moment increment, from sampling and finite Fourier algebra

This note is an independent derivation of a quantitative increment from self-correlation. It applies to a single nonempty set S in any finite abelian group. It is not sufficient for simultaneous support uniformization or the multi-cut support-grid comparison. Those precise failures are in support-grid.md.

Notation: averages and convolutions are normalized by |G|. If S has density a, write μ_S=1_S/a and f=μ_S◦μ_S (correlation; f(d)=E_x μ_S(x) μ_S(x+d)). Fix 0<ε≤1/2, p a positive integer with p≫ ε⁻¹ log(1/ε).

**Increment.** If ‖f‖_p≥1+ε, there is a translate of a symmetric Bohr set B on which S has density at least (1+ε/4)a. The logarithm of the reciprocal ambient density of B is O_ε((1+p log(1/a))^5). Constants can be kept polynomial in ε⁻¹, up to logarithms.

## 1. Sift a level set

Let D={d:f(d)≥1+ε/2}. By the assumption, E f^p 1_(G\D) ≤ [(1+ε/2)/(1+ε)]^p E f^p. For v=(v₁,…,v_p) uniform in G^p put T_v=∩_i (S-v_i). For any x,y, E_v 1_{T_v}(x)1_{T_v}(y)=a^(2p) f(y−x)^p. Thus E_v μ_G(T_v)^2 = a^(2p) E f^p ≥a^(2p); the contribution of tuples with μ_G(T_v)<a^p/2 to this expectation is at most a^(2p)/4. Under weights proportional to μ_G(T_v)^2, the mean probability that y−x∉D for x,y uniform in T_v is at most [(1+ε/2)/(1+ε)]^p. There is therefore a T=T_v of density t≥a^p/2 with E_{x,y∈T}1_D(y−x)≥1−ε/100, by choosing the absolute lower constant in p large.

## 2. Construct a large set of translations approximating F=1_D*μ_T

Let q≥2, let R be an independent m-tuple in T, and let F_R=E_{r∈R} τ_r 1_D, where each tuple coordinate is counted with multiplicity. For each argument, the centered summands are independent, mean zero, and range in an interval of length 1; Hoeffding, integrated over its tail, implies E_R|F_R(u)−F(u)|^q ≤ (C√(q/m))^q. This also follows by exponential moments and integrating the power tail. Average over u and apply Markov. For at least half the tuples R, ‖F_R−F‖_q≤2C√(q/m).

Averaging the translates of these good tuples over G, there is an m-tuple W∈G^m and a set P of shifts with density at least t^m/2 for which all W−s, s∈P, are good tuples. Empirical functions for two such tuples differ by the same group translation as their coordinates. The triangle inequality and translation invariance imply ‖τ_d F−F‖_q≤4C√(q/m) for every d∈P−P. For ν=(μ_P*μ_(−P))^{*k}, triangle inequality, telescoping and positive averaging then yield ‖F*ν−F‖_q≤4Ck√(q/m). Choose q≥max(2,log(1/t)) and m≥C' q k² ε⁻² to make this ≤ε/(100e). Against any probability density with L^{q'} norm ≤t^(−1/q)≤e (in particular μ_T or μ_T*μ_B for any B), this is an error ≤ε/100.

## 3. Turn ν-smoothing into Bohr smoothing

Use complex unitary characters with normalized Fourier coefficients. Let Γ={χ:|μ̂_P(χ)|≥1/2}. Pick a maximal subset Λ⊂Γ with no nontrivial relation using exponents in {−1,0,1}. Every χ∈Γ is a product of Λ with such exponents. For each λ∈Λ choose its phase so that its normalized average real part on P is at least 1/2. The Riesz product ∏_{λ∈Λ}(1+(1/4)Re(phase·λ)) has ambient mean 1 by dissociation. On P apply Jensen to exp(log product) and use log(1+u/4)≥u/4−1/16 for −1≤u≤1. This gives 1≥density(P) exp(|Λ|/16), so |Λ|≤16 log(1/density(P)).

Choose k=O(1+log(1/t)+log(1/ε)) so that 2^(1−2k)t^(−1/2)≤ε/200. On Γ^c, |ν̂|≤2^(−2k). Choose ρ≤ε t^(1/2)/200 and let B={v:|λ(v)−1|≤ρ/max(1,|Λ|) for all λ∈Λ}. Then |χ(v)−1|≤ρ for χ∈Γ,v∈B. Fourier inversion and Cauchy–Schwarz give
\[
\|\tau_v(F*\nu)-F*\nu\|_\infty
\le (\rho+2^{1-2k})\sum_\chi|\widehat F(\chi)|
\le(\rho+2^{1-2k})\|1_D\|_2\|\mu_T\|_2\le\varepsilon/100.
\]
Average over v∈B. A partition of the unit circle into O(|Λ|/ρ) equal arcs per character, followed by taking differences within the largest joint cell, gives density(B)≥(cρ/max(1,|Λ|))^{|Λ|}. Together with m and the density bound for P, this gives the stated O_ε((1+p log(1/a))^5) cost (the extra power absorbs logarithms).

From steps 2 and 3, smooth F by μ_B at extra cost ≤3ε/100 against μ_T: compare F*μ_B to F*ν*μ_B using Hölder, then to F*ν pointwise, then to F by Hölder. Thus E_{x,y∈T,b∈B}1_D(y−x+b)≥1−4ε/100 (B is symmetric, so the averaging sign is immaterial).

## 4. Density increment

The average of f against μ_T◦μ_T*μ_B is at least (1+ε/2)(1−4ε/100)≥1+ε/4. By symmetry of B and the identity f=μ_S◦μ_S, this average is an average of μ_S*μ_B against a nonnegative probability density obtained by convolving μ_S with μ_T◦μ_T (sign changes do not affect the bound). Hence some translate B+v has average μ_S at least 1+ε/4, as claimed.

## 5. Two direct consequences

- If an even p satisfies ‖μ_S◦μ_S−1‖_p≥ε, positivity of all integer moments of (μ_S−1)◦(μ_S−1) gives a high uncentered moment. Specifically choose P≥Cp/ε; the p-th term in the binomial expansion lower-bounds E(1+f−1)^P by binom(P,p) ε^p and all terms are nonnegative. Since binom(P,p)≥(P/p)^p, take P≈4p/ε to get ‖f‖_P≥1+cε. Positivity follows from Fourier inversion since all Fourier coefficients of (μ_S−1)◦(μ_S−1) are absolute squares.
- If centered self-correlations of X,Z have L^p norm ≤ε for p even, then centered mixed convolution μ_X*μ_Z−1 has L^p norm ≤ε. Expand the even p-th power from Fourier inversion; Cauchy–Schwarz over character tuples with product 1 bounds it by the geometric mean of the two p-th moments of their centered self-correlations. In particular against any arbitrary cut W of density ≥exp(−p), its mean differs from 1 by ≤eε by Hölder. This makes a one-sided cut denominator stable when the two unchanged supports have small centered self-correlation. It does not also handle a two-sided cut.

## 6. Cross-correlation sifting gives a density increment in the uncut third support

The same proof applies to a cross-correlation f=μ_U◦μ_Y, where U,Y are two different nonempty sets. Use one uniform tuple v=(v₁,…,v_p) to form T_v=∩_i(U−v_i) and W_v=∩_i(Y−v_i). Now
\[
\mathbb E_v 1_{T_v}(x)1_{W_v}(y)= (\beta_U\beta_Y)^p f(y−x)^p.
\]
Weight tuples by t_v w_v, the product of their two densities. Discard product below (β_Uβ_Y)^p/4 to lose at most a quarter of the expected mass (assuming ‖f‖_p≥1+ε); both densities on a surviving tuple are therefore ≥(β_Uβ_Y)^p/4. The same averaging gives (T,W) with y−x mostly in D under independent uniform points of T,W. Steps 2–3 smooth F=1_D*μ_T, testing against μ_W instead of μ_T; choose q≥log(1/density W), the Fourier bound/choice of k stays based on density T. After rearranging f=μ_U◦μ_Y, the smoothed high correlation yields sup(μ_Y*μ_B)≥1+ε/4. By also rearranging with μ_U smoothed, it yields a density increment in either factor (potentially translated differently).

In particular if arbitrary cuts U,V satisfy
\[
\mathbb E_{u\in U,v\in V}\mu_Y(v-u)\ge1+\epsilon,
\]
then ‖μ_U*μ_Y‖_p≥1+ε divided by β_V^(-1/p), via Hölder. Choose p≫ε⁻¹ max(log(1/β_V),log(1/ε)); reflect U to apply the correlation version. This produces a Bohr translate with Y-density ≥(1+cε)β_Y at log index polynomial in ε⁻¹ and the logarithms of the inverse densities of U,V,Y. Thus upper-denominator failure for a candidate two-sided cut identifies a structural increment in its *unchanged* third support, even though autocorrelation of that support alone does not detect the failure. The missing step is retaining enough relative A-density in the compatible local cells and bounding how often the support-only move is needed.

## 7. Local Bohr adaptation checkpoint

One can localize the sample almost-periodicity step without paying log inverse ambient size. If T lies in a regular Bohr domain C_T, choose candidate shifts in a much smaller Bohr C. Shifted tuples lie in (C_T+C)^m, of size ≤(1+small)^m|C_T|^m. Counting the good tuples in this local domain gives P of relative density ≥(density(T in C_T)/(1+small))^m/2 in C. For fractional T, bound the probability of each tuple by the product of inverse weighted sizes, which gives the same cardinal lower bound. Use localized Lq norms over a thickening of the test domain containing all translated points in the telescoping proof. This keeps q dependent on the relative test density.

A local version of the spectrum step follows by taking a regular tiny dilate D⊂C and \(\nu=\mu_{C^+}*\mu_D^{*m}\), where C^+ is a small regularity thickening of C and mD stays inside its thickening radius. Thus ν is constant ≥1/(2 μ_G(C)) on C. Pick Λ from Spec_{1/2}(μ_P) with every nontrivial signed product outside Spec_{1/2}(μ_D). Such signed Fourier products have ν-coefficient ≤2^(-m). Choosing m a sufficiently large multiple of log(2/density(P in C)), the Riesz product of any m selected characters has ν-mean ≤2 and mean ≥density(P in C) exp(m/16)/2 by averaging on P. Contradiction bounds the number of selected characters by m. Maximality expresses every original spectrum character as a signed product of Λ times a character in Spec_{1/2}(μ_D). Each latter character is near 1 on a sufficiently small regular dilate of D by \(|1-\chi(v)|\,|\widehat{\mu_D}(\chi)|\le\|\tau_v\mu_D-\mu_D\|_1\). The new Bohr conditions use only Λ in addition to old ones, and the old widths shrink by controlled factors.

Local asymmetry caveat: when X,Z lie in a large regular Bohr B and Y lies in a tiny B', a cut correlation between X',Z' with difference in Y uses baseline |Y|/|B|. The global cross-sifting rearrangement then only gives Y-density relative to the **large** scale, not an increment relative to its old tiny B'. For a two-cut increment involving one small and one large coordinate, the unchanged axis is large, and the signal is of the correct scale to increment it. One can orient the raw graph test at the small common coordinate to make both output pairs of that form. The weighted reference entropy repair, however, requires upper-cut closeness of all three pairs and faces a genuine additional obstruction in the two-large-axis reference, whose coordinates are coupled by the small difference. A complete iterative local Bohr integration was not derived.
