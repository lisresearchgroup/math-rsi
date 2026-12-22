# Actual marginal version of the selected chart profile

Work on the same chart as [Chart Graph Caller](ChartGraphCaller.md). In addition to its trims, keep vertices where \(P_i\le(1+\delta)M_i\), losing \(M_i\)-mass at most \(\|M_i-P_i\|_{\rm TV}/\delta\). For a pivot \(I_w=w+C'\), smoothing gives
\[
 \frac{1}{|C'|}\sum_w |M_i(I_w)-P_i(I_w)|
 \le 2\|M_i-P_i\|_{\rm TV}.
\]
Thus the event \(|M_i(I_w)-P_i(I_w)|>\delta P_i(I_w)\) loses at most \(2\|M_i-P_i\|_{\rm TV}/\delta\) under the smoothed \(P_i\)-center law, which dominates the lifted retained center law. Both these extra restrictions can be made before choosing the pivot.

Let \(\mu_M=M_X(I_w),\ \mu_P=P_X(I_w)\) on that pivot and \(h\) a profile supported on retained X vertices, of mean one under \(M_X|I_w\) and cap \(R\). For \(r=1/(1-\theta)\), the actual chart reference on degree-good \(z\) satisfies
\[
 \mu_M^{-1}\mathbb E_{S^z}h^r\le
  (1+O(\epsilon_d))(\mu_P/\mu_M)\mathbb E_{P_X|I_w} h^r B_X(X,z).
\]
Also \(\mathbb E_{P_X|I_w}h^r\le(1+\delta)(\mu_M/\mu_P)R^{r-1}\). Layer cake of the raw upper cut now cancels the mass ratios and gives, for a set \(V_1\) of degree-good sums,
\[
 \int_{V_1}\mu_M^{-1}\mathbb E_{S^z}h^r\,d\nu
 \le(1+O(\epsilon_d+\epsilon_u+\delta))R^{r-1}\nu(V_1)+O(e^{J_0}\eta R^r).
\]
At threshold \((1+\epsilon)R^{r-1}\) with \(\epsilon\) larger than the fixed errors, the exceptional \(\nu\)-mass is \(O(e^{J_0}\eta R/\epsilon)\), with the already exponentially small degree-bad mass added. This is uniform over the allowed adaptive profiles and retains the true \(S^z\).
