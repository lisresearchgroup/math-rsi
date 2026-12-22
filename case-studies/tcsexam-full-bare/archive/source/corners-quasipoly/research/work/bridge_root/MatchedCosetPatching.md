# Patching one-sided repairs on a common sum coset

This is a same-law comparison for locally repaired branches that share one ambient sum coset. It uses the original third factor to align their conditional laws. Each branch may start with a different conditional third distribution.

Let \(S\) be a positive product law on \(x+y=z\) in a finite abelian group, with first two pointwise marginal densities at most \(1+\epsilon\). Fix a subgroup \(H\) of index \(K\) and a sum coset \(C\) of \(H\), with \(S_Z(C)=1-\tau\). The matched rectangles \(B_j\) over \(C\) have one first-role coset and one second-role coset each. Write \(\lambda_j=S(B_j)\). Select branches of total mass \(\Lambda>0\).

Assume in each selected branch the first and second log factors can be centered by constants to give \(h_j(x),k_j(y)\), with the following two trim guarantees for the event \(T_j=\{|h_j|,|k_j|\le a\}\). The two excluded role sets have total uniform measure at most \(b<1\) in their respective cosets, and the conditional law \(S_j=S(\cdot\mid B_j)\) gives \(S_j(T_j^c)\le b'<1\). These are the factor-level estimates in [OneSidedRepair.md](../localize_near_coset/OneSidedRepair.md), when the actual conditional marginals and third gap in that branch meet its hypotheses.

Let \(R\) be the global same-third-law Cayley comparator and let \(M\) have the same three marginals as \(S\). For \(T=\bigcup_{j\ {\rm selected}}(B_j\cap T_j)\), one has
\[
 M(T^c),S(T^c)\le 1-\Lambda+\tau+(1+\epsilon)b,
 \qquad
 \frac{S}{R}\bigg|_T\le
 \frac{(1+\epsilon)e^{2a}U_0}{\Lambda L_0^2},
\tag{1}
\]
where \(L_0=(1-b)e^{-2a}\) and \(U_0=e^{2a}/(1-\sqrt{b'})^2\).

Let \(W\) be the original third factor normalized to a probability on \(C\). Using the centered factors, put
\[
 D_j(z)=\mathbb E_{x\in X_j}e^{h_j(x)+k_j(z-x)},
 \qquad N_j=\mathbb E_{z\sim W}D_j(z).
\]
The branch third law is \(W(z)D_j(z)/N_j\). For every \(z\in C\), the uniform matching of its first and second roles gives at least \(1-b\) mass to \(T_j\), so \(D_j(z)\ge L_0\). For branch third mass at least \(1-\sqrt{b'}\), the conditional \(S_j\)-probability of \(T_j\) is at least \(1-\sqrt{b'}\), by Markov. At those third vertices, \(D_j(z)\le e^{2a}/(1-\sqrt{b'})\), since the unnormalized integral over \(T_j\) is at most \(e^{2a}\). Therefore \(L_0\le N_j\le U_0\). The lower bound on each branch's third density now gives \(S_Z(z)\ge\Lambda W(z)L_0/U_0\) in \(C\).

On \(B_j\cap T_j\), the global atom \(S(x,z)\) equals
\(\lambda_j (K/|G|) W(z)e^{h_j(x)+k_j(z-x)}/N_j\).
Compare it to \(R(x,z)=S_Z(z)/|G|\) and use \(K\lambda_j\le1+\epsilon\). This proves the ratio in (1) without removing any additional third vertices per branch. For the mass estimate, \(C^c\) has mass \(\tau\) under both laws. The union of first-role cosets from unselected branches has shared marginal mass at most \(1-\Lambda\), including the possible leakage outside \(C\). Finally the excluded first-role and second-role sets from selected branches have combined uniform measure at most \(b\), because their cosets are disjoint in each role. The shared marginal caps give the remaining cost.

The hypothesis is still local one-sided repair on enough branches at compatible gaps and tolerances. The patching removes a different issue: when the branches share \(C\), their third laws need not have been assumed equal and their third trims need not be transferred separately to the original tilt.
