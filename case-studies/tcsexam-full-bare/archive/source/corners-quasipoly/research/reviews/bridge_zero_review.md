# Native scoped audit of exact boundary and enclosure arguments

The review covered the cited notes and the fixed definition in Task.Basic. It used independent mathematical derivations within the Bare environment.

## Directional boundaries

[DirectionalBoundaries.md](../work/bridge_zero/DirectionalBoundaries.md) passes. In sum coordinates a base of color \(t\) and step \(s-t\) has arms in color \(s\), with first coordinates \(x\) and \(x+s-t\). Thus intersecting \(s+S,t+S\) contradicts retention after ordering the colors so \(s-t\in T\). The first-exit enumeration is valid even if the first failed vertex is different for every point. The initial-coset set satisfies \(S-S\subseteq S\cup(-S)\), and its tree uses only the prescribed low-cost shifts and their negatives. For \(M=\lceil2/\delta\rceil\), its number of edges is at most \(2M-3<4/\delta\). The argument gives the strict contradiction at \(\delta^2/8\).

In the run-length refinement, two length-\(l_s(x)\) backward color intervals can collide only at distinct indices \(i,j\) in \(0,\ldots,r-1\). The positive difference \(i-j\) is at most \(i<l_s(x)\), giving the correct forward membership for the larger index. Full cosets are counted \(r\) times per point. If \(f\) is their normalized point mass then \(f\le 1/r\) and \((\delta-f)^2\le b(g)(2-\delta-(2r-1)f)\). For \(r\ge 2/\delta\), the coefficient of \(f\) in the stated denominator comparison equals \(\delta^2(2r+1)-4\delta\ge\delta^2>0\). All claims apply to the three role directions.

## Adaptive coset enclosures

[AdaptiveEnclosureHoles.md](../work/bridge_zero/AdaptiveEnclosureHoles.md) passes. When \(h=s-t\in H_s\setminus H_t\), \(Q+h\) and \(Q\) are disjoint and the trace charges count actual holes once. If \(h\in H_s\cap H_t\), a double occurrence forces the next \(s\)-membership and previous \(t\)-membership to be missing. A cyclic gap of length two between doubles forces an empty position. Gaps longer than two contribute surplus at most one, giving the sharp \(\lfloor r/3\rfloor\) surplus. The sharp fixtures satisfy the corner-free condition because both colors agree only in \(K\), their difference lies in \(K\), and the chosen double and single states meet the permutation of the two local forbidden patterns.

In the completion argument \(n/|H_s|\le B\) implies \(|H_t|/|H_s\cap H_t|\le B\) and symmetrically. Consequently the strict pair cutoffs \(1/(3B)\) and \(1/(2B)\) ensure fewer holes than respectively the two-orientation or binary capacity obstruction. The aggregate discard costs bound occupied mass by the size of the enclosure and are valid at equality of the total budgets \(\delta^2/48\) and \(\delta^2/32\), since the survivors pass a strict per-fiber cutoff. In a translated \(L\times L\) slice the color fixes the second coordinate coset, so the restricted enclosure is exactly an intersection with the first-coordinate coset. For intersection direction \(J\), each pair of a color coset and coordinate coset contains at most one survivor. The count \(m[L:J]\), and the resulting cyclic bound \(27/(4(\delta-2\eta)^3)\), follow for arbitrary choices of the original \(H_s\).

## Cyclic interval enclosures

[CyclicIntervalEnclosures.md](../work/bridge_zero/CyclicIntervalEnclosures.md) passes. A partially intersecting bin meets an endpoint of one constituent interval, so at most \(2R\) bins of size at most \(2m\) are discarded per color. The surviving mass is at least \(3\lambda n^2/4\). The short color difference sends at most \(d\) first-coordinate positions out of the common bin, and the three membership failures cost at most \(3|Q|/4\), so their union cannot cover \(Q\). For \(m\ge8\), \(d\ge m/16\) and \(m\ge\lambda n/(32R)\). The final count allows \(n\le (4096/3)DR\lambda^{-2}\), so the quoted 2048 is valid. In translated slices both the occupied mass and enclosure holes sum to their global totals.

## Weighted boundaries

[WeightedBoundaries.md](../work/bridge_root/WeightedBoundaries.md) passes. At each node, translating its parent marginal gives exactly the first marginal required for the maximal coupling. Disintegration to sample the child preserves the second marginal. Union bounding the bad edges is valid regardless of dependence. If the union-bound coefficient is nonpositive, the asserted entropy inequality is automatic. Otherwise the retained core has positive mass and uniform probability at most \(1/|S|\). For a core event \(C\), binary relative entropy gives \(D(P\|U)\ge P(C)\log(1/U(C))-\log2\). The subgroup size threshold and the near-unit character energy bound follow with the stated strict margins. Partitioning character phase circles into \(O(\delta^{-1/2})\) arcs of chord diameter at most \(\sqrt\delta/8\) includes the translated largest joint cell in the low-boundary subgroup.

## Additional exact consequence

[SoftPacking.md](../work/bridge_exact_review/SoftPacking.md) gives directional packing for any distribution of shifts and any law supported on the exact corner-free input. The weighted inequality retains the relative entropy of the smoothed law. The uniform specialization has a direct collision proof and a positive Fourier formulation. The argument still requires a quantitatively concentrated noise-energy test to imply an ambient size bound.

## Phase partitions and an entropy refinement

[PhasePartitions.md](../work/bridge_root/PhasePartitions.md) passes. Small image order \(r<1/d\) implies every shift of phase norm at most \(d\) belongs to the kernel. For \(r\ge1/d\), the closed circular interval of length \(2d\) around one quantization endpoint contains at most \(2dr+1\) possible phases, each occurring equally often. Endpoint equality is included among bad first coordinates. Hence the fraction of bad coordinates is at most \(3kMd\), and the boundary-cell discard costs at most \(12kMd n^2\) even for a color-dependent partition assignment. A surviving common first-coordinate cell and common finer color cell would give a corner because each of the four failures excludes strictly less than one quarter of the first-coordinate cell. The mass comparison gives \(4D/(3\lambda)\) times the stated phase-cell count. In the Fourier application, \((2\pi/64)^2<1/100\) and \((1/4+1/10)^2=0.1225<1/8\), as required.

There is an entropy refinement when the palette classes are numerous. Take a uniformly random point of \(A\), let \(C\) be the assigned partition, and let \(R\) denote retention. Write \(\rho=\Pr(R)\ge 3\lambda/(4\delta)\). Put \(Q=\lceil64kM/\lambda\rceil\). Every retained class \(c\) has at most \(nQ^k\) points by the same cell packing. Uniformity on retained points gives
\[
 \log(\rho\delta n^2)
  = H(C\mid R)+\mathbb E[\log|\{a\in R:C(a)=C\}|\mid R]
  \le \frac{H(C)}{\rho}+\log n+k\log Q .
\]
Here \(H(C\mid R)\) is the entropy under the law conditioned on the event \(R\), and \(\rho H(C\mid R)\le H(C)\) follows from conditioning on the binary retention variable. This gives a bound with entropy cost \(H(C)/\rho\) in place of \(\log D\). If class \(c\) uses \(k_c\ge1\) characters and at most \(M_c\) arcs per character, run its boundary argument with \(d_c=\lambda/(64k_cM_c)\). The same total discard estimate holds by summing over the disjoint assigned color sets. The last term is then \(\mathbb E[k_C\log\lceil64k_CM_C/\lambda\rceil\mid R]\), which can be bounded by the unconditional occupied-mass average divided by \(\rho\). The Fourier proof applies to adaptive character lists with common conditional variance estimate and these entropy and average length costs. The new sufficient condition still requires obtaining a phase approximation from the arbitrary input.

The exact off-diagonal injection and the finite weighted second-moment bound underlying soft packing compiled against Task.Basic. Lean source (`../work/bridge_exact_review/NoiseCollision.lean`) · Printed axioms (`../work/bridge_exact_review/noise-audit-3.log`)
