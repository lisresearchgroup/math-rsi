# Mixed fiber bound with a subgroup of allowable corner steps

Let \(G\) have exponent \(m\) and \(K\le G\). Suppose \(A\subset G^2\) of density \(\delta>0\) has no corner with step outside \(K\). Write \(a=1+\log(1/\delta)\). The [mixed fiber proof](../exact_soft_gate/MixedFiberPotential.md) gives
\[
 \log[G:K]\le C a^{52}\log(2m).
\tag{1}
\]
The actual pair support may have many corners with steps in \(K\). Only the initial raw cross-codegree size gate changes. For a cross-support pair \((x,y)\), every common neighbor lies in \(x+y+K\). The neighbor marginal has ambient density at most \(e^J\) and the two retained kernels have common absolute cap \(A_0\). Thus its raw codegree is at most \(A_0^2 e^J/[G:K]\), small when \(\log[G:K]\) exceeds the existing \(O(a^4)\) size gate. All subsequent centered and positive graph arguments use the same low-codegree event, which this supplies.

At a compatible affine restriction to \(H^2\), allowable steps lie in \(H\cap K\), with \([H:H\cap K]\ge [G:K]/[G:H]\). Rank and index losses already controlled in the optimizer iteration therefore leave enough detectable index whenever (1) is violated.

This permits a noninjective map into a cyclic ambient group, provided every modeled corner whose projected step vanishes has its step in \(K\). The [aggregate-carry model](../exact_soft_gate/CyclicCarryModel.md) with equal denominator and equal coefficients has detectable quotient of index only the common modulus, so the logarithm of its exponent already matches the logarithm of that index. Grouping many detectable sums with separate radix weights improves the quotient rank but requires a separate carry layer in each detectable block, losing at least a constant in log density per block. No large-index small-exponent model with sufficiently small total carry loss has been obtained.
