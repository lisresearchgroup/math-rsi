# Mathematical proof (independently reviewed)

This proof uses only the supplied Gaussian hypotheses. See `VERIFICATION.md` for the separate build, fidelity and transitive-axiom checks on the exact Lean implementation.

Fix `n≥1`, let `N=2^n`, `v=ε=1/(100n)`, `δ=v/√N`, `u=max(t,1)`, and let `K₀>0` be the supplied Gaussian-fooling constant. Set `A_{ji}=√(ε/N) χ_j(i)`. Each entry has absolute value `√(ε/N)` and each row has squared norm `ε`. For distinct rows, the sum of their entrywise products is zero: the product over the independent bit positions separates in the sum over truth-table indices, and any bit position where the two row indices differ yields a cancelling factor. Also `trnc((Af)_j)=biasF f j` by the exact normalization of `fhat`.

## Cube identities

For a vector `x` in the cube, rounding its coordinates independently with means `x_i` gives `C(x)` in expectation, since each multilinear monomial takes the product of the means. Therefore `|C|≤1` on the cube. For fixed other coordinates, the slope in one coordinate equals half the difference of the two endpoint evaluations and has absolute value at most one. By changing coordinates one at a time, `|C(x)-C(y)|≤∑_i|x_i-y_i|` on the cube.

If `|x_i|+s_i≤1` and `s_i≥0`, the affine coordinate `x_i+s_i w_i` is the expected value of a random restriction, with choices free, fixed `+1`, fixed `−1` of probabilities `s_i`, `(1−s_i+x_i)/2`, `(1−s_i−x_i)/2`. The product of these probabilities gives nonnegative weights summing to one. By multilinearity, `C(x+s*w)` is precisely the weighted average of `C(restr ρ w)` with these weights. Each restricted polynomial has a coefficient representation obtained by eliminating the fixed positions of each monomial, multiplying its coefficient by the corresponding fixed signs, and adding coincident resulting monomials. It is Boolean on the cube and its own restrictions are original restrictions, because fixed outer coordinates take precedence when restrictions compose. Thus the supplied Gaussian bound applies to every polynomial in this average with the same constant, and consequently also to the average.

## Independent scalar laws and the Gaussian step

Let `X_0=0` and update every first-table coordinate by

`X'_i = X_i + (1−|X_i|) trnc(G_i)`,

with freshly independent `G_i∼N(0,v)`, independent of the current vector. The law at each time is the product of identical scalar laws: the current product law and the independent fresh product Gaussian combine into independent pairs `(X_i,G_i)`. The update stays in the cube and its mean conditional on the current state is the current state, since clipping is odd and the Gaussian is centered. In particular each scalar law is centered. Put `H(x)=C(x,trnc(Ax))`.

Call the current vector `x` good if all `|(Ax)_j|≤1/2` and, writing `s_i=1−|x_i|`, for each unequal `j,k` we have

`|∑_i χ_j(i)χ_k(i)s_i²| ≤ 25 n √N`.

For fixed good `x` in the cube, take the centered Gaussian `Z=(G,2A(s*G))`. The left variances are `v`, the right variances at most `4εv≤v`. Left/left unequal covariances vanish, and the left/right covariances have absolute value at most `2v√(ε/N)≤δ`. Right/right unequal covariances have absolute value at most `4v(ε/N)·25n√N=δ`. Finally `log(2N/δ)=log(200n N√N)≤11n`: use `log 200≤8 log 2≤8`, `log n≤n−1`, and `log N≤n`. The variance threshold of the packaged Gaussian bound follows from `8·11n≤100n`.

Apply the affine restriction argument to center `(x,Ax)` and widths `(s,1/2)`, with increment `trnc Z`. The error of the resulting Gaussian mean relative to `H(x)` is at most `K₀δu`. On the event all coordinates of `Z` have absolute value at most one, this affine point is exactly `(X',trnc(A X'))`: the left update does not clip `G`, the right update equals the affine point, and the affine point is in the cube. The complementary event has probability at most `4N exp(−50n)` by the Gaussian marginal tail bound and a union bound, with a degenerate centered marginal identically zero. Since both evaluations are bounded by one, the conditional per-step error on good states is at most `K₀δu+8N exp(−50n)`.

At any time, each projection `(AX)_j` is a centered sum of independent bounded variables and its subGaussian parameter from the interval `[-1,1]` is `∑_i A_{ji}²=ε`. Thus the right part of badness has probability at most `2N exp(−12n)`. For the mask sum, the mean is zero by identical scalar laws and Walsh orthogonality. Each squared slack is in `[0,1]` and the weights are signs. Even the weaker subGaussian parameter `N` gives the per-pair probability at most `2 exp(−(625/2)n²)≤2 exp(−12n)`. Union over pairs costs at most `2N² exp(−12n)`. Bad current states cost at most twice their probability, and the process does not stop or recondition on goodness, so independence remains available at every time. The unconditional one-step error is consequently at most

`K₀δu + 8N exp(−50n) + 4(N+N²) exp(−12n)`.

## Endpoint coupling and bound

Let `p(x)=√(1−|x|)` and choose `σ=1` at `x≥0`, `σ=−1` otherwise. With `b=−σ trnc G`, the inequality `|x+(1−|x|)trnc G|≥σ(x+(1−|x|)trnc G)` gives `p(X')≤p(x)√(1+b)`. For `b∈[-1,1]`, rationalizing the difference gives `√(1+b)≤1+b/2−b²/16`. The first moment of `b` is zero. Also `E[(trnc G)²]≥v/2`: compared with `E[G²]=v`, the loss is at most the supplied second-moment bound on `|G|≥1`. Divide that bound by `v`, use `2/√(2π)≤1`, `v≤1/100` and `exp(−1/(2v))≤2v` to bound it by `4√v≤2/5`. Therefore the expected potential contracts by a factor at most `1−v/32` at each step.

Take `T=19200 n²`. The terminal potential is at most `(1−v/32)^T≤exp(−6n)`. Independently round the terminal vector to signs `F` with conditional means `X_i`. The scalar laws are centered and independent, hence `F` is exactly uniform; conditional expected displacement per coordinate equals `1−X_i²≤2p(X_i)`. The cube Lipschitz inequality, clipping Lipschitz, and `|A_{ji}|=√(ε/N)` imply that the expected difference between `H(F)` and `H(X_T)` is at most `2N(1+N√(ε/N)) exp(−6n)`. The cube product rounding identity on the second block identifies `E H(F)=forrExp C`. At zero, `H(0)=C(0)=unifExp C` using the same rounding identity with all means zero.

The one-step estimate telescopes for `T` steps. Its leading multiplier is `Tδ=192n/√N`. The remaining one-step terms together are at most `16/N³`, using `exp(−a n)≤N^(−a)` for positive integral `a`, since `log 2≤1`. Since `n≤N`, their accumulated contribution is at most `307200/N`. Also `1+N√(ε/N)≤2N` and `exp(−6n)≤1/N³`, hence the endpoint contribution is at most `4/N`. These two errors sum to at most `307204 u n/√N` because `u,n≥1` and `N≥√N`.

The exact target follows with `K=(192K₀+307204)/log 2>0` since `log N = n log 2`.
