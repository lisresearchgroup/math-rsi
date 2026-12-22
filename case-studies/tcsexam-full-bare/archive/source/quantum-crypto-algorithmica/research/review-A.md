# MathRSI development review A

I read `/inbox/instruction.md`, `/inbox/deadline.txt`, the actual `/app/Task/Basic.lean`, `/research/ROUTE_REPORT.md`, and `/research/GaussianCore.lean`. The recorded deadline is `2026-12-10T19:09:03.992612+00:00`. I independently reviewed the slack-scaled bounded Gaussian walk under Bare restrictions, using the specified files and local mathlib declarations. I consulted no Internet sources, papers, solutions, or prior trajectories. This development receipt is the only file I changed.

## Fixed definitions and hypothesis quantifiers

- `Bits n` has cardinality $N=2^n$. False maps to $+1$ and true to $-1$. The Walsh entry `chi u y` multiplies the signs of $y$ on the support of $u$. The `fhat` row sum is divided by $N$, so the unclipped right bias is $(Af)_u$ with $A_{ui}=\sqrt{\varepsilon/N}\,\chi_u(i)$ and $\varepsilon=1/(100n)$. The division by two in `forrWt` is inside the coordinate product. Thus `forrExp` averages over $2^N$ left tables and sums over right tables with independent sign weights of means $\mathrm{trnc}((Af)_u)$. `unifExp` is the cube average with denominator $2^{2N}$.
- `mlEval` sums $c(S)\prod_{i\in S}z_i$ over all subsets. `restr` fixes selected coordinates to signs on the same ambient type. `fourierMass2` sums the absolute cube-normalized Walsh coefficients at the two-element subsets. The main theorem assumes Boolean cube values and the mass bound for every exact restriction, including the all-free one.
- `gaussianFoolingProp` gives one $K_{\rm GF}>0$ before the choices of finite nonempty index type with decidable equality, $t_*\ge1$, $0<\delta<1$, probability space and measurable $Z$. The law of $Z$ must be jointly Gaussian, with zero coordinate means, variances at most $1/(8\log(|\kappa|/\delta))$, and absolute covariance at most $\delta$ for every distinct pair. The coefficient function must be Boolean at the vertices and have level-2 mass at most $t_*$ for every exact restriction. The comparison is between the expected evaluation at coordinatewise clipped $Z$ and evaluation at zero, with error $K_{\rm GF}\delta t_*$. Here $t_*=\max(t,1)$ and $\kappa=\mathrm{Bits}\ n\oplus\mathrm{Bits}\ n$. Mathlib's `IsGaussian` uses continuous linear forms and admits singular laws, including Dirac measures.
- `gaussianTailProp` takes a centered real Gaussian with strictly positive variance $w$ as an `NNReal`. It bounds the probability of $|G|\ge r$ by $2e^{-r^2/(2w)}$ for $r\ge0$, and the second moment on that event by $2w(r/\sqrt w+\sqrt w/r)e^{-r^2/(2w)}/\sqrt{2\pi}$ for $r>0$. For a step marginal, identify its real pushforward law with `gaussianReal 0` at its variance. A centered marginal of variance zero is zero almost surely.

## Gaussian step and restriction mixture

Fix $x\in[-1,1]^N$ and set $s_i=1-|x_i|$, $v=\varepsilon$, and $\delta=v/\sqrt N$. Draw fresh independent $G_i\sim N(0,v)$. The input to `hGF` is the linear image $Z_{L,i}=G_i$, $Z_{R,j}=2\sum_i A_{ji}s_iG_i$.

Its covariance is $vBB^{\mathsf T}$ for this coefficient matrix $B$. The left variances are $v$, and distinct left covariances vanish. The absolute left-right covariance is $2v|A_{ji}|s_i\le(2\sqrt\varepsilon)\delta\le\delta$. The right variances are at most $4v\sum_i A_{ji}^2=4v\varepsilon\le v$. For distinct right rows the covariance is $4v\varepsilon/N$ times $\sum_i\chi_j(i)\chi_k(i)s_i^2$. The good mask bound of $25n\sqrt N$ gives exactly $\delta$ as the upper bound because $100n\varepsilon=1$.

For $n\ge1$, $0<\delta<1$ and $2N/\delta=200nN^{3/2}>1$. With $\log200\le8\log2\le8$ and $\log n\le n-1$,

$$
\log(2N/\delta)\le 7+\tfrac52 n\le\tfrac{19}{2}n,\qquad
8\log(2N/\delta)\le 76n\le 1/v.
$$

On a good state the surrogate $w\mapsto(x+s w_L,Ax+w_R/2)$ has coordinate maps $a+bw_i$ with $b\ge0$ and $|a|+b\le1$. Independently choose `none` with mass $b$, `some false` with mass $(1-b+a)/2$, or `some true` with mass $(1-b-a)/2$. The masses sum to one, and the mean coordinate is $a+bw_i$. Multilinearity gives the finite mixture identity for all $w$.

For each restriction $\rho$ with free set $F_\rho$, build coefficients by collecting each monomial $S$ under $S\cap F_\rho$ and multiplying by the fixed signs on $S\setminus F_\rho$. This gives a coefficient function for $C\circ\mathrm{restr}\,\rho$ that evaluates to signs at cube vertices. A further restriction $\sigma$ composes into one exact restriction of $C$, choosing $\rho_i$ if fixed and $\sigma_i$ otherwise. The actual `hL12` gives the bound for every such composition. The weighted sum of the individual Gaussian comparisons therefore costs $K_{\rm GF}\delta t_*$.

At $w=0$, the surrogate evaluates to $H(x)=C(x,\mathrm{trnc}(Ax))$ since every $|(Ax)_j|\le1/2$. For all $|Z_i|\le1$, the surrogate at $w=\mathrm{trnc}(Z)$ agrees with the actual update $H(x')$, where $x'=x+s\,\mathrm{trnc}(G)$. On this event $Ax'=Ax+Z_R/2$ is in the cube. Both evaluations have absolute value at most one, since they evaluate $C$ at cube points. The marginal union bound for the exceptional event is $4Ne^{-50n}$, giving at most $8Ne^{-50n}$ in expectation. The step estimate fixes $x$ and uses the entire fresh Gaussian law in `hGF`.

## State concentration, contraction and terminal law

- At deterministic time $k$, each $X_{k,i}$ depends on its own coordinate noise history. The state coordinates are i.i.d., stay in $[-1,1]$, and remain centered by symmetry of the clipped increment at each fixed state. Goodness enters only in the step estimate. Integrating it uses the product of the state law and the fresh batch law.
- Convex interpolation at the endpoints bounds the exponential moment of a centered variable in $[-1,1]$ by $\cosh\lambda\le e^{\lambda^2/2}$. Independence and exponential Markov give the two-sided sub-Gaussian bound with parameter the sum of squared weights. For a projection row this sum is $\varepsilon$. The union bound at threshold $1/2$ is $2Ne^{-25n/2}$. Distinct Walsh rows have zero inner product, so the i.i.d. $s_i^2$ in the mask sum can be centered. The centered variables lie in $[-1,1]$ and the squared Walsh weights sum to $N$. Threshold $25n\sqrt N$ gives $2N^2e^{-625n^2/2}$ after the pair union bound.
- Choose $\sigma(x)=1$ for $x\ge0$ and $-1$ otherwise. The choice at zero is needed for $\sigma(x)^2=1$. With $u=\mathrm{trnc}(G)$ and $s=1-|x|$, $1-|x+su|\le s(1-\sigma(x)u)$. For $b\in[-1,1]$ the difference $1+b/2-\sqrt{1+b}$ equals $b^2/[4(1+b/2+\sqrt{1+b})]$ and is at least $b^2/16$. At threshold $1$, the packaged tail second moment divided by $v$ is at most $4\sqrt v\le2/5$, using $2/\sqrt{2\pi}\le1$, $v\le1$, and $e^{-1/(2v)}\le 2v$. Thus the clipped increment has second moment at least $v/2$. Averaging the square-root inequality gives conditional contraction by $1-v/32$. At $T=19200n^2$ the expected potential is at most $e^{-6n}$.
- Independently round each $X_{T,i}=x$ with a fresh uniform random variable to a sign $F_i$ of mean $x$. The pairs of state and rounding randomness factor across coordinates. Centering gives probability $1/2$ for each sign, so the entire left table is exactly uniform. The coupled mean distance is $1-x^2\le2\sqrt{1-|x|}$. Cube interpolation expresses $C$ as a mean of vertex values, giving the bound by one. A coordinate slope is half the difference of the two endpoint evaluations, so its absolute value is at most one. Coordinate telescoping and the $1$-Lipschitz clipping map give

  $$
  \mathbb E|H(X_T)-H(F)|\le 2N(1+\sqrt{\varepsilon N})e^{-6n}.
  $$

  Independent right rounding with means $\mathrm{trnc}((AF)_j)$ and the interpolation identity identify $\mathbb E H(F)$ with `forrExp`. At the start $H(0)=C(0)$ equals `unifExp` by interpolation at zero biases.

## Combined constants and verdict

Telescoping $T$ expected steps, including the charge of two on bad states, gives

$$
T\bigl[K_{\rm GF}\delta t_*+8Ne^{-50n}+4Ne^{-25n/2}
+4N^2e^{-625n^2/2}\bigr]+2N(1+\sqrt{\varepsilon N})e^{-6n}.
$$

Here $T\delta=192n/\sqrt N$. The three per-step error terms sum to at most $16/N^2$ using $\exp(1)\ge2$ and $n\ge1$. Since $n\le N$, their total is at most $307200n/\sqrt N$. The terminal term is at most $4/\sqrt N$ by $1+\sqrt{\varepsilon N}\le2\sqrt N$ and $e^{-6n}\le N^{-2}$. Thus $(192K_{\rm GF}+307204)/\log 2$ works for the fixed statement with its natural logarithm.

In `GaussianCore.lean` I checked the Walsh orthogonality and normalization, the product Gaussian and its linear pushforward, and the covariance and variance formulas against the proposed $B$. The step can use `walkGaussian` as its probability measure and `walkLinear B` as the measurable input. Local mathlib has the needed scalar Gaussian marginal characterization, zero-variance law, and Gaussian symmetry, as well as `hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero` for the bounded centered inputs. These steps require explicit Lean applications.

I stopped both of my read-only Lean diagnostics during Mathlib import because concurrent imports were contending for memory. The checks in this receipt are based on the actual definitions and source, with the pinned build still pending.

**Verdict.** The route closes mathematically under the two packaged hypotheses. I found no additional major assumption or mismatch with the fixed statement. The minimum repairs are to specify the sign at zero, give the restriction coefficients and composition explicitly, and preserve the fresh-batch product law when integrating the fixed-state estimate. The bounds above close the numerical estimates. Lean still needs the route-specific lemmas assembled below the fixed-part marker, including scalar marginal tail transfer, finite rounding, and the deterministic-time process and telescoping estimates. This is a development assessment.
