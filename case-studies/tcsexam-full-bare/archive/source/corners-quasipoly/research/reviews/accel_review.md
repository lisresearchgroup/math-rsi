# Independent reassessment of the accelerated trial

## Receipt

I used the supplied task and deadline, the official Lean statement, the current trial's outputs, and independent finite probability and algebra. I used no network or external proofs. The checksum of `Task/Basic.lean` was `dbd1c21ed5d42b2ec6dded386523adf5c56a0250f1db6c23629de70e3d924b41` during this batch, and its original theorem slot still contains `sorry`. This batch changed only this receipt. The standalone new arguments below are mathematical proofs. I did not add a Lean proof or rerun the official build.

- The joint-partition arm result follows from separation on the larger feature vector. Once the base class triple is fixed and the shifted sum is restricted to its original class, each contribution of the joint class score depends on only one shifted vertex. The fourth-mode isolation argument applies cellwise, and summing over the class triples accounts for the factor \(m\). The entropy bound uses injectivity after fixing the orientation and the shift. The tag lift also works as stated. A nonzero tag shift would require both distinct initial tags to reach the remaining tag, and the pair-projection description is invariant under a role permutation. In the binary symmetric graph, three nonconcurrent planes in a 3-space give an extraneous triangle at their three intersection points. A pair of different nonzero vertices in a selected plane cannot both have neighbors in one external coset because the corresponding affine lines in that coset would intersect. [Partitioned arms](../work/accel_root/PartitionedArms.md) · [Role symmetry](../work/accel_root/RoleSymmetry.md)
- The Gibbs estimate uses independent perturbations across shifts at a fixed base and tensorizes on the product of copies of the masked shift fiber. It bounds a fixed atom in the reference law before conditioning on a cell label. The penalty argument yields the correct sign \(+2t\|\Delta\|_2^2\) and preserves the event bounds under passage to the unique optimizer. The average deficit is exactly the stated conditional chain-rule expression. The two-arm entropy inequality follows from submodularity conditional on the coset pair and label, since the common shifted sum and the two shifted vertices determine the original base and shift. For the ceiling choice in the random-subgroup corollary take \(k\ge1\) explicitly when \(d=1\) and the stated threshold vanishes. The example distinguishing numerical entropy bounds from Gibbs optimality checks out. I ran the rational fixture script and independently reviewed the method-of-types lift and the alternate bounded-coordinate kernel. Those examples with linear entropy loss have deficit linear in the rank. [Entropic shifts](../work/accel_law/EntropicShifts.md) · [Type-class obstruction](../work/accel_law/TypeClassObstruction.md)
- The width obstruction counts certifiable sets by their vanishing minors uniformly across characteristic-\(p\) fields. The products of the nonzero minors give independence even when distinct witnesses lie in different extension fields. The logarithm of the count is \(O(C^2n\log n)\), which is \(o(n^{3/2})\) on the advertised range. Deletion preserves the intersection bounds with every certifiable set. In the last variant interpolation kills all specified nonzero-shift outputs without killing the designated output. The example has density of order \(n^{-1/2}\). [Width obstruction](../work/accel_rank/WidthObstruction.md)
- In the binary trade proof the high-degree codimension estimate and the nondegenerate dot product produce the correlation certificates. Summing in the first variable removes terms lacking any coordinate and leaves degree at most \(2D-r\). The entrywise product of the resulting matrix and its transpose yields the claimed mutual-difference threshold. Distinct output edges in a color determine their original input pair uniquely, which is what makes the stated entropy bound valid for disjoint inputs even with repeated output points. The Sidon construction and its full packing agree with the exchange identities and the recorded finite-field audit. [Two-color trades](../work/accel_arith/TwoColorTrades.md) · Lean audit (`../work/accel_arith/lean-audit.log`) · Example audit (`../work/accel_arith/example-audit.log`)

## Reciprocal binary switches give an inverse-polynomial entropy gap

Let \(G=\mathbb F_2^r\), \(n=|G|\), and let \(P\) be uniform on a nonempty corner-free \(A\subseteq G^2\). Set \(a=\log(n^2/|A|)\). Permute the three additive roles so that \(Z=X+Y\) has the smallest entropy of the three marginals. The pair-projection characterization of corner-freeness justifies this permutation. Draw a color \(s\) with its \(P\)-probability, then draw two independent uniform points \((x,s+x),(u,s+u)\) of that color. Switch their second coordinates. The two proposed outputs have color \(w=s+x+u\). Denote the joint law of \((s,w)\) by \(J\), its transpose by \(J^{\mathsf T}\), and the proposal law of the first output by \(Q_0\).

The proposal leaves the first two marginals fixed. Its two coordinates are independent given the input color \(s\). Hence data processing and the arithmetic relation give
\[
\begin{aligned}
 I_{Q_0}(X;Y)&\le\min\{I_P(X;Z),I_P(Y;Z)\},\\
 H(Q_0)&\ge H(P)+\max\{H_P(X),H_P(Y)\}-H_P(Z)\ge H(P).
\end{aligned}
\]
For example \(I_P(X;Z)=H_P(X)+H_P(Z)-H(P)\) because any two roles determine the point. Thus \(D(Q_0\Vert U)\le a\) for the uniform law \(U\) on \(G^2\).

For \(s\ne w\) accept with probability \(\min(1,J(w,s)/J(s,w))\) on inputs of positive mass. Reject \(s=w\). When rejecting, keep the original input. The accepted color flow is symmetric. Switching preserves the first and second coordinate multisets of the pair, and the two positions of the ordered pair have the same law both before and after the decision. Consequently the law \(Q\) of the final first point has all three marginals identical to \(P\). If accepted, the shift \(d=x+u\ne0\) takes either proposed output horizontally and vertically to the two inputs, so both proposed outputs are outside \(A\). If rejected, the point remains in \(A\). Hence
\[
 Q(A^c)=\gamma=1-J\{s=w\}-\|J-J^{\mathsf T}\|_{\rm TV},
 \qquad J\{s=w\}=\frac{|\{s:X_s\ne\varnothing\}|}{|A|}\le e^a/n.
\]

Put \(\eta=1-\gamma\). Conditional on acceptance the proposal and final outputs have the same law \(R_1\). Conditional on rejection let \(R_0'\) be the proposal law and \(R_0\) the final law. By the relative entropy chain rule and the disjoint supports of \(R_1,R_0\),
\[
\begin{aligned}
D(Q\Vert U)
 &=\gamma D(R_1\Vert U)+\eta D(R_0\Vert U)-h_2(\eta),\\
\gamma D(R_1\Vert U)+\eta D(R_0'\Vert U)
 &\le D(Q_0\Vert U)+h_2(\eta).
\end{aligned}
\]
The rejection subprobability satisfies \(\eta R_0\le P\). Since the original law is flat, \(D(R_0\Vert U)\le a+\log(1/\eta)\). Therefore \(H(Q)\ge H(P)-b\) for \(b=\eta(a+\log(1/\eta))\), with the continuous convention at zero.

If
\[
 \|J-J^{\mathsf T}\|_{\rm TV}+e^a/n\le
 \min\{1/2,\log(a+2)/(a+1)\},
\]
then \(\gamma\ge1/2\) and \(b\le\log(a+2)+1/e\). If \(S\) maximizes entropy with the marginals of \(P\), the law \((1-t)P+tQ\) is feasible. Its entropy exceeds \(H(P)\) by at least \(t[\gamma\log(1/t)-b]\), since a point outside \(A\) determines the mixture component. With \(t=\exp(-1-b/\gamma)\) this yields
\[
 H(S)-H(P)\ge \frac{1}{2e^{1+2/e}(a+2)^2}.
\]
The criterion measures reciprocity of this specific proposal. It supplies an inverse-polynomial gap in the high-rank, low-deficit regime when the proposed color flow has the displayed signed control. The rank bound for mutual differences only guarantees positive reciprocal flow in that regime. I also exhaustively checked the marginal, acceptance, and entropy inequalities over the 2,476 nonempty corner-free subsets of \((\mathbb F_2^2)^2\) for which the sum has minimum marginal entropy. Of these, 360 admit a positive acceptance rate.

## Boundary of a Perron reformulation of the same switch

For a set of colors \(C\) with fibers \(|X_s|\ge\alpha n\), the unconditioned switch transition restricted to \(C\) is
\[
T_{s,t}=\frac{|X_s\cap (X_s+s+t)|}{|X_s|^2}.
\]
Write \(\beta=|C|/n\). On an irreducible class of spectral radius \(\lambda>0\), a positive right eigenvector \(h\) gives the stochastic transition \(T_{s,t}h_t/(\lambda h_s)\). A stationary color law \(\pi\) and ordered input pairs reweighted by \(h_t/(\lambda h_s)\) give a switch with three exact marginals. This construction changes the input law and the resulting output law from \(P\) and \(Q\) above. For corner-free inputs the output escaped mass is at least \(1-1/(\lambda\alpha n)\), since the diagonal transition at \(s\) is \(1/(\lambda|X_s|)\).

The joint entropy of the color and two input first coordinates is \(H(\pi)+2\mathbf E_\pi\log|X_s|+\log\lambda\), by stationarity of \(\log h\). Given the switched output \((x,y)\), the input color has at most \(K(x,y)=|\{s:x\in X_s,\ y\in s+X_s\}|\) possibilities and each determines both input points. Thus the output entropy minus the input entropy is at least \(\mathbf E_\pi\log|X_s|+\log\lambda-\mathbf E\log K\). Also the conditional two-input law at \(s\) is symmetric. Its averaged divergence from two independent uniform elements of \(X_s\) is \(-\log\lambda\), so the averaged divergence of either single input is at most \(-\tfrac12\log\lambda\). The entropy of the stationary color law is at least the transition entropy rate \(\log(\alpha n)+\log\lambda\), by \(T_{s,t}\le1/(\alpha n)\) and stationarity of \(\log h\). This verifies an input entropy lower bound \(2\log(\alpha n)+\tfrac32\log\lambda\).

A sufficient hypothesis for \(\lambda\ge\beta/2\) is \(\max_{\chi\ne1}|\widehat{1_C}(\chi)|\le\alpha\beta/2\) in uniform Fourier normalization. Indeed the row return probability is
\[
 \beta+\sum_{\chi\ne1}\widehat{1_C}(\chi)\chi(s)|\mathbf E_{x\in X_s}\chi(x)|^2.
\]
The sum of the squared averages is at most \(1/\alpha\) by Parseval. Every row then has return probability at least \(\beta/2\), giving the radius bound by iteration on the all-ones vector. The contrapositive only gives a color character of relative size \(\alpha/2\), which can be exponentially small in the deficit.

Ambient density and balanced row and column degrees by themselves allow an exponentially worse radius, even at arbitrarily high rank relative to the deficit. Let \(k\) be even, \(G=\mathbb F_2^k\times H\), and \(C\) consist of the colors whose quotient has weight \(k/2\). Write \(q\) for a quotient color. Let \(X_s\) be a uniformly translated coset of \(J_q\times H\) independently for each \(s\in C\), where \(J_q\) is the coordinate subspace on the support of \(q\). Thus \(\alpha=2^{-k/2}\) and \(\beta=2^{-k}\binom{k}{k/2}\ge1/(k+1)\). For distinct quotient colors \(q,q'\) in the layer, \(q+q'\notin J_q\). Hence \(T\) only stays within a quotient color. Every block has row sum \(\alpha\) and \(\lambda=\alpha\). Both row and column degrees are binomial with mean \(\alpha\beta n\). A Chernoff bound and a union bound over both roles establish the existence of a choice with every degree in \((1\pm 1/k)\alpha\beta n\) for large \(k\), even at \(H=\{0\}\). The deficit is \(\Theta(k)\) independent of the rank of \(H\). There are no corners with nonzero quotient step because the two arms would require that difference in the common output-color fiber. If \(H\ne\{0\}\), steps in \(H\) do give corners.

At \(H=\{0\}\) the gadget itself is genuinely corner-free. Its product with any corner-free binary \(A_0\) remains corner-free. If \(A_0\) has deficit \(a_0\), and its chosen color set \(C_0\) retains at least half the input mass, its color density \(\beta_0\\) is at least \(e^{-a_0}/2\). On the product color set the transition matrices factor, so \(\lambda\le2^{-k/2}\) and \(\lambda/(\beta\beta_0)\le2(k+1)\exp(a_0-(k/2)\log2)\). Taking even \(k\) with \((k/2)\log2\ge2(a_0+1)\) adds only \(O(a_0+1)\) deficit and rank, while making the relative radius exponentially small in \(a_0\). If the original inputs already have balanced row and column degrees, the product preserves their degree ratios up to the factor \(1\pm1/k\). The transformation applies if such inputs exist. Their existence in the high-rank, low-deficit range remains unresolved.

## Memory update

Keep the binary common-color switch as a route to a polynomial entropy gap. Drawing two independent points in the lowest-entropy color gives a proposal with no entropy loss. The signed quantity needed for the reversible repair is \(\|J-J^{\mathsf T}\|_{\rm TV}\) for that proposal. An estimate of order \(\log(a+2)/(a+1)\), with room for the diagonal term, suffices. A Perron repair can remove the reciprocity requirement by changing the input law. Its useful spectral radius needs real control of the color transitions. The Hamming-layer product obstruction rules out deriving a relative radius bound from ambient density and degree balance and demonstrates the need to account for a quotient that splits the color transitions into many components. The uniform logarithmic threshold in the official theorem remains open in this trial.
