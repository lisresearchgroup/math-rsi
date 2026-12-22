# Exact corner-free inputs can have dispersed Fourier energy

The common-character criterion in [PhasePartitions.md](PhasePartitions.md) is sufficient. Its energy premise cannot be forced on the original indicator even at a polynomial list size in the logarithmic density deficit. The conclusion holds with all three permutations of the fiber role.

Take the actual corner-free cyclic arithmetic hulls \(A_0\) from the [carry-free norm construction](../structure/AMBIENT_OBSTRUCTION.md), with \(n=|G|\to\infty\) and \(\delta_0=U(A_0)\ge\exp(-C\sqrt{\log n})\). Independently retain each occupied point with probability \(1/2\), obtaining the corner-free \(A\) of density \(\delta\). For a sum fiber \(s\), denote the two indicator functions by \(f_s^0\) and \(f_s\), and their centered difference by \(\xi_s=f_s-f_s^0/2\).

For each \(s,\chi\), the normalized real and imaginary parts of \(\widehat\xi_s(\chi)\) are sums of at most \(n\) independent centered variables of range length at most \(1/n\). Hoeffding and a union bound over at most \(3n^2\) tests give with probability tending to one

\[
 \max_{s,\chi}|\widehat\xi_s(\chi)|\le C_1\sqrt{\log n/n}.
\tag{1}
\]

The tests include the signed role permutations. For each of them the role map is a bijection of the additive plane and the thinning variables remain independent. The binomial size bound also gives \(\delta=(1+o(1))\delta_0/2\) with probability tending to one, because \(\delta_0 n^2\to\infty\). Choose one thinning satisfying both.

For any list \(\Lambda\) of \(k\) characters, the \(L^2\) triangle inequality, (1), and Parseval applied to the unthinned fibers give

\[
 \left(\mathbb E_s\sum_{\chi\in\Lambda}|\widehat f_s(\chi)|^2\right)^{1/2}
 \le \tfrac12\sqrt{\delta_0}+ C_1\sqrt{k\log n/n}.
\]

The bound holds simultaneously and allows each list to be chosen after observing the thinning. If \(k=o(n\delta_0/\log n)\), then the captured energy is at most \((1+o(1))\delta_0/4=(1/2+o(1))\delta\). In particular every list of size at most a fixed polynomial in \(1+\log(1/\delta)\) misses at least \((1/2-o(1))\delta\) of the energy. The same conclusion holds in each role.

These are actual corner-free inputs. The dispersed energy comes from retention noise on structured supports whose own size is compatible with the official threshold. A proof using Fourier compression needs an operation that reduces this noise or an estimate that can ignore it while exploiting corner absence. [Earlier exact subset obstruction](../accel_root/ThinningObstruction.md)

The same estimate even permits a separate postselected list \(\Lambda_s\) of at most \(k\) characters for every fiber. Apply the \(L^2\) triangle inequality on the corresponding subset of the \((s,\chi)\) indices. The Parseval bound on the unthinned part and the uniform noise bound are unchanged. Thus a catalogue of low-frequency lists alone does not resolve the energy premise.
