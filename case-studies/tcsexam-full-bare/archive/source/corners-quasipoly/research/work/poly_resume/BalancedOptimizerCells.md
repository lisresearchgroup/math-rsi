# Balanced dense cells and a cap probe for the product-norm optimizer

Use the [product-norm potential](CriticalFactorPotential.md) with \(3/2<r<2\), put \(\omega=2/3-1/r\) and \(a=1-\log F_r(A)\), and take a maximizing tilt \(M\) with marginals \(\mu_i\). Fix a small positive constant \(\eta\).

## Dyadic extraction

The entropy identity gives \(D(\mu_i\|U)\le a/\omega\) and every pair mutual information at most \(3a\). The role information \(H_i=\log(n\mu_i)\) and the pair information \(J_{ij}=\log(M(p)/(\mu_i(p_i)\mu_j(p_j)))\) each have negative tails at most \(e^{-t}\) at threshold \(-t\) under \(M\), by comparing their likelihoods to their reference probabilities. Their positive-part means are at most \(a/\omega+1\) and \(3a+1\), respectively. Remove at most \(\eta/2\) of \(M\) by imposing \(|H_i|\le Ca/(\omega\eta)\) and \(|J_{ij}|\le Ca/\eta\).

In any starting event of mass at least \(\eta\), there is a triple of unit log bins holding remaining mass at least \(\eta/(2N^3)\), with \(N=O(1+a/(\omega\eta))\) per role. If the starting event restricts one role, intersect that bin with its restriction. Denote the bins by \(X,Y,Z\), their marginal levels by \(\lambda_i\le\mu_i< e\lambda_i\), and the retained additive points by \(B\).

On these points \(|\log(\mu_i/\mu_j)|=|J_{jk}-J_{ik}|\le 2Ca/\eta\). Thus the three \(\lambda_i\) are comparable up to \(e^{O(a/\eta)}\). Each bin size lies between \(M(B)/(e\lambda_i)\) and \(1/\lambda_i\). For every pair of roles the graph density is at least \(M(B)e^{-2-Ca/\eta}\), since a point atom is at most \(e^{Ca/\eta+2}\lambda_i\lambda_j\). Also all point masses in those bins are comparable within an absolute constant by the optimizer formula \(M(p)=c\prod_i\mu_i(p_i)^{1/r}\).

## Small doubling while retaining tilted mass

Set \(\ell=1+a/\eta+\log(N/\eta)\). The \(XY\) graph has density \(\rho\ge e^{-O(\ell)}\) and restricted sums in \(Z\), with all bin sizes comparable within \(e^{O(\ell)}\). Remove first-role vertices of degree below \(\rho|Y|/2\), retaining half the edges. Use the new first-role size \(|X|\) and density \(\rho'\ge\rho/2\) in the next paragraph.

Call a pair of first-role vertices good if they have at least \(t|Y|\) common neighbors, where \(t=(\rho')^2/100\). The good differences form a set \(D\) of size at most \(|Z|^2/(t|Y|)\), by the distinct sum-pair representations given by common neighbors. For uniform \(y\) its neighbor set \(V\) has \(\mathbb E|V|^2\ge(\rho'|X|)^2\), while the expected number of ordered bad pairs in \(V\) is at most \(t|X|^2\). Some choice has \(|V|\ge\rho'|X|/2\) and at most \(|V|^2/16\) bad pairs: smaller neighborhoods contribute at most one quarter of the second moment, and neighborhoods above the bad-pair threshold contribute at most \(16t|X|^2\).

Discard from \(V\) vertices with more than \(|V|/4\) bad partners. The surviving \(X'\) has at least three quarters the size of \(V\). Every pair in \(X'\) has at least \(|V|/2\) common good intermediate vertices, giving that many distinct representations of its difference in \(D-D\). Thus \(|X'-X'|\le2|D|^2/|V|=e^{O(\ell)}|X'|\). The degree floor gives \(e^{-O(\ell)}|B|\) retained edges. Remove second-role neighbors of degree into \(X'\) below \(\rho|X'|/4\), losing at most half those edges. A maximal disjoint family of \((X'+y)\cap Z\) for the remaining neighbors has size at most \(4|Z|/(\rho|X'|)=e^{O(\ell)}\). Each remaining neighbor belongs to a translate of \(X'-X'\) indexed by a representative of this family. The corresponding point weights are comparable, so the mass retained is at least \(e^{-O(\ell)}M(B)\).

## Binary cap step

Suppose in the binary case one has relative Bogolyubov giving \(H\subseteq4X'\) of size at least \(|X'|e^{-O(\ell^4)}\) together with fixed-order Plünnecke bounds. Then \(|H|\le e^{O(\ell)}|X'|\). Each of \(X'\), \(X'+X'\), and \(3X'\) meets at most \(e^{O(\ell^4)}\) cosets: add \(H\), use the fixed-order sumset bound, and divide by \(|H|\). The neighbor and sum coverings thus give a compatible cell of \(M\)-mass at least \(e^{-O(\ell^4)}\).

When the original exposure was a tail \(n\mu_X\ge e^L\) of mass \(\eta\), one has \(|X'|\le ne^{-L}\) and hence \(\log[G:H]\ge L-O(\ell)\). The conditioned candidates then satisfy
\[
 F_r(A_{B'})/F_r(A)\ge [G:H]^{2-3/r}M(B')
                   \ge \exp(3\omega L-O(\ell^4)).
\]
Choosing \(L=C\ell^4/\omega\) forces a constant compatible gain. Coordinate symmetry handles the other roles. In the other direction \(|X'|\ge n\exp[-O(a/(\omega\eta)+\ell)]\), by the retained log-density gate and size estimates. Thus \(\log[G:H]=O(a/(\omega\eta)+\ell^4)\). Iteration of these gains bounds each actual marginal upper tail on a localized optimizer at fixed \(r,\eta\), with additive logarithmic size costs.

The cutoff in this crude argument is larger than the direct entropy cutoff (O(a/(omegaeta))) for fixed (eta). The proof's additional conclusion is the common structural cell rather than an improved upper tail. In fact its ordinary density is at least (exp(-O(ell^4))), since the construction retains (e^{-O(ell)}|X'|^2) edges over only (e^{O(ell^4)}) compatible cells and (|H|le e^{O(ell)}|X'|). The independent [sharper cap argument](../critical_cap/CompatibleRoleCap.md) avoids the crude coset-cover loss by critical Young on compatible quotient locations, obtaining a better tail threshold. Neither gives near-flat marginals or the desired weighted triangle comparison. The extension of this size-preserving step to the cyclic regime remains open.
