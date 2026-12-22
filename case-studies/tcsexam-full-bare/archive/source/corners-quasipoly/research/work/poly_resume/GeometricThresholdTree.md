# What logarithmic gap loss the adaptive binary tree could absorb

This is a conditional parameter statement for the [adaptive spectral tree](../bridge_root/AdaptiveSpectralTree.md), after the [actual-gap counterexample](../linear_actual/ActualGapCounterexample.md) rules out a fixed linear tolerance.

Suppose one could repair each positive product law whose first two actual marginal upper defects are at most
\[
 t(d)=c\,d/(1+\log(1/d))^B
\]
with fixed trim and likelihood tolerances, where \(d\) is the actual third Fourier gap and \(c>0,B\ge0\) are fixed. Assume closure and comparison issues for the repair are handled separately. The following schedule would obtain its branch hypotheses on most of the optimizer and matched tilt, provided the original optimizer has exponentially precise upper marginal caps. It does not identify the local comparators across different sum cosets.

Choose depth limit \(K\ge2\), small fixed \(\kappa_*\), large \(R_0>2\), and thresholds \(\kappa_i=\kappa_* R_0^{i-K}\) for \(0\le i<K\). Split a branch at depth \(i\) only if its gap is below \(\kappa_i\). At each depth the discarded \(S\)-mass is at most \(\kappa_i/2\). If it stops with gap at least \(\kappa_i\), a branch of relative occupancy \(\lambda_j/p_j\) at least \(1-\eta_i\) has conditional upper defect at most \((\epsilon_0+\eta_i)/(1-\eta_i)\), using the original cap \(1+\epsilon_0\) and the tree notation. Set \(\eta_i=t(\kappa_i)/4\), and take \(\epsilon_0\le \eta_0/K^2\).

For stopped branches at depth \(i\), the total of deficits \((1+\epsilon_0)p_j-\lambda_j\) is at most \(\epsilon_0+\frac12\sum_{s<i}\kappa_s\). Disjoint first-role cosets allow charging their unconditional cap surplus at most \(\epsilon_0\). Any missing match for such a first-role label arose before its stopping depth. Use the unmatched mass only through depth \(i-1\). Thus the stopped low-occupancy branches at depth \(i\) have total \(S\)-mass at most \((\epsilon_0+\frac12\sum_{s<i}\kappa_s)/\eta_i\). Summing over depths bounds this discard by
\[
 \frac1K + O\left(\frac{K(1+\log(1/\kappa_0))^B}{cR_0}\right).
\]
Taking \(R_0\) a sufficiently large fixed power of \(K+1\), depending only on \(c,B\) and the target trim, makes the second term small. The total split leakage is \(O(\kappa_*)\). The [random leaf-label cut](../bridge_root/AdaptiveSpectralTree.md) transfers these losses to \(M\), together with the existing depth cost \((J+\log2)/(K\log2)\) for \(J=D(S\|U)\). In particular the logarithmic starting precision is \(O(K\log(K+1))\), and with \(K=O(J+1)\) this fits the discussed polynomial budget. Characteristic coverage, initial caps, and common-comparator patching remain separate.

The counterexample gives a necessary logarithmic loss of at least first power for a general comparison of this type. The current cubic tolerance would instead require \(\kappa_i\) much larger than \(\kappa_{i-1}^{1/3}\) in the same leakage estimate.
