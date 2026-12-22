# Overlapping-window gains for the mixed fiber potential

This note attempts the local analogue of the successful [mixed fiber potential](../exact_soft_gate/MixedFiberPotential.md). In a parent box \(U\times V\), choose independent priors \(P_X,P_Y\). Let \(N_f\ge\min(|U|,|V|)\) be a constant normalizing size for all parent fibers. Define
\[
 F_z=N_f^{-\theta}\sum_{(x,y):x+y=z}1_A(x,y)(P^z(x,y))^{1-\theta},
 \qquad F^p=\mathbb E_{P_Z}F_z^p .
\]
Since \(N_f\) bounds actual fiber length, \(F_z\le1\). A child must use its own constant \(N_f'\) bounding its allowed fiber sizes. Write \(b_*=p(1-\theta)-1\), \(Q(m,s)=m^p/s^{b_*}\), and \(\nu,S,M\) for the same laws as in the whole-group derivation. The convexity of \(Q\), stationarity, and exact calculation under prior restriction are unchanged when replacing constant group-fiber size by \(N_f\).

For a child role rectangle \(I\times J\), let \(m_{I,J}(z)=M^z(I\times J)\) and \(s_{I,J}(z)=S^z(I\times J)\). Its inherited score satisfies
\[
 \left(F_{\rm child}/F\right)^p
 \ge \frac{(N_f/N_f')^{p\theta}}{P_X(I)P_Y(J)}
       \mathbb E_{\nu} Q(m_{I,J}(z),s_{I,J}(z)).
\tag{1}
\]
This uses only the change of constant fiber normalization and the renormalizations of the two restricted priors. Outside-parent input is set to zero in the child.

## Fixed prior window and covered opposite role

Fix \(I=x_0+C\) and take opposite windows \(a+D\) for all \(a\in V-D\). Let \(u=P_X(I)\), \(m=M_X(I)\), \(s=S_X(I)\). At a fixed sum \(z\) at most \(H_0=|C+D|\) opposite windows can meet points of the given \(I\). Each of those points is counted \(|D|\) times in the sum over windows. Padding with zeros and Jensen give
\[
 \sum_a Q(m_{I,a+D}(z),s_{I,a+D}(z))
 \ge |D|^{1+p\theta}H_0^{-p\theta} Q(M^z(I),S^z(I)).
\]
Average (1) with probabilities \(P_Y(a+D)/|D|\), and then use Jensen in \(\nu\). Some child satisfies
\[
 (F_{\rm child}/F)^p
 \ge \left(\frac{N_f}{N_f'}\frac{|D|}{|C+D|}\right)^{p\theta}
       \frac{m^p}{u s^{b_*}} .
\tag{2}
\]
The algebra of the whole-group proof can be applied to the last ratio, either using \(m^{p\theta}\) or the near-prior gain from its equation (5).

When \(C\) is a tiny dilate of regular \(D\) and \(N_f'=|C|\), formula (2) gives a true marginal gain at comparison scale \(1/N_f\), up to a small regularity loss. In a balanced parent take \(N_f=|U|=|V|\) and this comparison is the desired one. The resulting child has unequal windows. If one keeps the min-size normalization, further gains in its large-role marginal are measured against the much higher small-role density scale. For instance density \(e^J/|U|\) is still below \(1/|V|\) whenever \(|U|/|V|>e^J\). Choosing \(N_f'\) instead as the large window size sacrifices the tiny-window factor. Choosing equal-scale \(C=D\) incurs the doubling penalty \(|D|/|2D|\), which may be exponentially small in accumulated rank on cyclic CRT boxes.

## Fixed sum window and matched covers

Fix a sum window \(J=z_0+B\). Take \(C\) as a tiny regular window and a window \(D\supset B-C\). For each \(a\in U-C\) use the matched child \(X\in a+C,\ Y\in z_0-a+D\). For every \(z\in J\), points in the child \(X\)-window are automatically also in the required \(Y\)-window. Thus at fixed \(z\in J\) their \(m,s\) weights each sum to \(|C|\) over \(a\), and at most \(L_U=|U-C|\) centers can contribute. The sum of prior weights \(P_X(a+C)P_Y(z_0-a+D)/|C|\) is at most \(P_Z(z_0+C+D)\), since any prior point counted lies in this sum window and is counted at most \(|C|\) times. Jensen on (1), after discarding \(z\notin J\), therefore yields some child with
\[
 \left(F_{\rm child}/F\right)^p
 \ge \left(\frac{N_f|C|}{N_f' L_U}\right)^{p\theta}
       \frac{\nu(J)}{P_Z(z_0+C+D)}.
\tag{3}
\]
Use the original smaller base role for the occupied covering coordinate if \(N_f\) equals that size; the notation above then swaps \(X,Y\). With \(N_f'=|C|\), a regular dilate \(D\) slightly larger than \(B\), and tiny \(C\), the prefactor is close to one. The new comparison is to the prior sum mass on a slightly enlarged window, not to uniform capacity without further upper tests on the independent priors. Formula (3) still produces unequal child window sizes.

Finally, even if matching (2)–(3) with prior upper sifting were possible, the graph step must adapt to an asymmetric reference. Its cross pair is the two independent-prior roles, so the large-large geometrically concentrated pair is one of its two adjacent pairs. The earlier [asymmetric obstruction](AsymmetricGeometryObstruction.md) and [balanced normalizer obstruction](WindowCoverAndBalancedGeometry.md) explain the missing geometric comparison. The mixed fiber proof on whole-group cells does not yet give this ingredient.

## Variable fiber sizes remove one explicit doubling loss

Alternatively define scores with the actual ambient fiber length \(N(z)\) in the denominator on each nonempty parent fiber. In a child \(I\times(a+D)\), let \(N'_a(z)\) be its ambient fiber length. Inherited weights are supported on the old domain regardless of the broader child domain. Then (1) holds pointwise inside the \(\nu\)-expectation with \(N_f/N_f'\) replaced by \(N(z)/N'_a(z)\).

Set \(q=p\theta\), so \(b_*+q=p-1\). A sharper form of the Jensen step is the weighted Hölder inequality
\[
 \sum_a\frac{m_a^p}{s_a^{b_*}(N'_a)^q}
 \ge \frac{(\sum_a m_a)^p}{(\sum_a s_a)^{b_*}(\sum_a N'_a)^q}.
\]
Indeed apply Hölder with powers \(p,p/(p-1)\) to \(m_a\), inserting \(s_a^{b_*/p}(N'_a)^{q/p}\) as the second factor, and then Hölder again with weights \(b_*/(p-1)\) and \(q/(p-1)\). As before \(\sum_a m_a=|D|M^z(I)\), \(\sum_a s_a=|D|S^z(I)\). If the child keeps the old base masks, \(\sum_a N'_a(z)=|D|N_I(z)\), where \(N_I(z)=|\{x\in I\cap U:z-x\in V\}|\). If the child uses the full new box without the masks, the valid upper bound is instead \(|D|N_I^+(z)\) with \(N_I^+(z)=|\{x\in I:z-x\in V+D-D\}|\). In either case, averaging as above yields a child with
\[
 (F_{\rm child}/F)^p
 \ge u^{-1}\mathbb E_{\nu}
   \frac{M^z(I)^p}{S^z(I)^{b_*}}\left(\frac{N(z)}{N_I^+(z)}\right)^{p\theta}
\]
using \(N_I\) in the kept-mask case. Zero terms are interpreted by a limit or omitted according to the supporting fibers. This avoids the explicit \(|D|/|C+D|\) factor. A usable marginal gain needs a strong comparison of \(N_I^+(z)/N(z)\) on the actual tilted fibers. Its natural interior scale for \(V\) much smaller than \(U\) is still relative to the small fiber length, so the geometric issue persists.
