# Structural masks on full representatives also lose density at equal prime radix

Let \(H=\mathbb F_q^r\) with \(q\) prime, viewed with standard integer representatives, and let \(N\) be coprime to \(q\). Put
\(\phi(x)=\sum_{i=1}^r c_i\widetilde x_i\pmod N\).
Let \(K\) be a subgroup satisfying
\(\phi(x)=\phi(x')\Rightarrow x-x'\in K\), and write \(s=\operatorname{codim}K\).
Let \(B\subset H^2\) be any set of density \(\eta>0\) which has the structural lifting property that every corner in \(B\) of step outside \(K\) has equal projected arm sums. Then the mixed fiber proof gives
\[
 s\le C(1+\log(1/\eta))^{52}.
\tag{1}
\]
Unlike the [carry-colour barrier](CarryColorBarrier.md), this allows the filter \(B\) to depend on the full representatives. It uses the complete quantitative mixed fiber argument rather than a local sunflower tensor. The structural requirement applies to all model corners of \(B\), before retaining the separate original input.

## The exceptional corner bound in every compatible subspace

Fix a subspace \(L\le H\) of codimension \(t\) and two cosets \(x_0+L,y_0+L\). Sample independent uniform \(x,y,d\) from these two cosets and \(L\), respectively. Define coordinate wraps \(e_{X,i},e_{Y,i}\in\{0,1\}\) by
\[
 \widetilde{x_i+d_i}=\tilde x_i+\tilde d_i-q e_{X,i},
 \qquad
 \widetilde{y_i+d_i}=\tilde y_i+\tilde d_i-q e_{Y,i}.
\]
Equal projected arm sums imply \(\sum_i c_i(e_{X,i}-e_{Y,i})=0\pmod N\), using invertibility of \(q\). Consequently the two binary vectors \(e_X,e_Y\) have the same image under \(\phi\), hence \(e=e_X-e_Y\in K\) in \(H\).

Choose \(r-t\) coordinates \(I\) on which \(L\) projects bijectively onto \(\mathbb F_q^{r-t}\). The digit triples on \(I\) are independent uniforms. Given \(\tilde d_i=d_0\), the two wraps are independent Bernoulli variables of parameter \(d_0/q\). Their unconditional probability of agreement is
\[
 1-2\mathbb E_{d_0\in[0,q-1]}\bigl[(d_0/q)(1-d_0/q)\bigr]
 =\frac23+\frac1{3q^2}\le\frac34.
\]
The other residues of \(e_i\) each have probability at most \(1/3\), including when the two nonzero signs merge for \(q=2\). Thus \(e_I\) has independent coordinates with atom bounds \(3/4\). The projected subspace \(\pi_I(K)\) has codimension at least \(s-t\) in \(\mathbb F_q^{r-t}\). Conditioning on a complement of its pivot coordinates gives
\(\Pr[e_I\in\pi_I(K)]\le(3/4)^{s-t}\).
Also \(\Pr[d\in K]\le q^{-(s-t)}\). By the structural property, the normalized corner count of \(B\) in this compatible slice is therefore at most
\[
 (3/4)^{s-t}+q^{-(s-t)} .
\tag{2}
\]
The count here includes zero steps.

## Mixed proof with a tiny normalized corner count

In the [mixed fiber proof](../exact_soft_gate/MixedFiberPotential.md), retain its clipped subprobability \(Q_0\) under the original marginal baselines and let \(A_0\) be its absolute pair-likelihood cap. At its terminal compatible slice, the \(Q_{0,XY}\) density relative to the uniform pair law is at most \(K_0 e^{pL_0}(p(1-\theta))^2e^{2L_0/\theta}=\exp[O(a^4)]\), with \(L_0=\log(1/\eta)\), \(a=1+L_0\). This uses the bound \(S_{XY}\le e^{pL_0}P_X\otimes P_Y\), the stationarity marginal comparison, and the same clipping inequality used in the original proof. Its \(Z\)-baseline has uniform density cap \(e^J=\exp[O(a^4)]\).

For each cross-support pair let \(c_0(x,y)\) denote its raw cross-codegree of the two retained adjacent kernels. By uniqueness of the additive point determined by a projected edge, positive integrand in
\(\mathbb E_{Q_{0,XY}} c_0(x,y)\) requires a corner of \(B\). Hence if the normalized corner count of that slice is \(\tau\), the expectation is at most
\(\exp[O(a^4)]e^J A_0^2\tau\).
When \(\tau\le\exp[-C'a^4]\) with large absolute \(C'\), Markov discards at most \(1/10\) retained cross mass to obtain raw codegrees at most \(1/100\). Together with the two good-row discards the centered witness still has retained mass greater than \(1/2\). The rest of the graph contradiction is unchanged.

In \(\mathbb F_q^r\) the mixed localization loses at most \(O(a^{52})\) in codimension, uniformly in \(q\): the common annihilator of \(k\) characters has codimension at most \(k\), with the same convolution and spectrum estimates. If \(s\gg a^{52}\), the terminal ambient size and index codimension are large enough to use the proof, and (2) is at most \(\exp[-C'a^4]\). The graph contradiction gives (1). This argument needs an independently verified mixed proof and uses precisely its raw-codegree gate, without a lift formalization.

The result excludes the following natural reduction. Choose a dense \(B\) to guarantee structural lifting in advance, and then intersect it with a translated preimage of the actual cyclic corner-free input. By (1) the density of \(B\) alone has already paid a polynomial inverse cost in \(s\) before this intersection. It remains possible to control exact lifting using properties of the actual input, or to use a different group model.
