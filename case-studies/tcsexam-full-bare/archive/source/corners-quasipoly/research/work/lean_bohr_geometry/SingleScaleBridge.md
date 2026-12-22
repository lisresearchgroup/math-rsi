# One-scale Bohr collars for the direct all-group proof

The currently selected Lean implementation works with chord widths. Write \(B(w)=\{x:\ |\chi(x)-1|\le w_\chi\text{ for }\chi\in\Gamma\}\), and \(B_t=B(tw)\). The norm identity \(|\chi(x-y)-1|=|\chi(x)-\chi(y)|\) and the triangle inequality give \(B_s+B_t\subset B_{s+t}\) and \(B_t=-B_t\). These statements apply to the empty frequency set too.

## A quantitative collar from finite counting

Partition the real and imaginary parts of every \(\chi(x)-1\) into bins of width \(w_\chi/k\), using at most \(2k+1\) bins for each coordinate on \(B(w)\). In one joint bin, subtracting one fixed point injects the bin into \(B_{2/k}\) by the complex norm bound by the sum of the two coordinate magnitudes. Thus
\[
 |B(w)|\le ((2k+1)^2)^{|\Gamma|}|B_{2/k}|.
\]
In particular \(|B_1|/|B_{1/2}|\le81^{|\Gamma|}\). Starting from widths all two also gives the ambient cardinality bound by taking \(k\ge4/\min w_\chi\).

Fix \(0<\epsilon\le1\) and put \(m=(|\Gamma|+1)\lceil81/\epsilon\rceil\). Set \(t_i=\frac12+\frac{i}{2m}\) for \(0\le i\le m\). By Bernoulli, \((1+\epsilon)^m\ge81^{|\Gamma|+1}\). If all successive windows grew by factors greater than \(1+\epsilon\), their product would contradict the cardinal bound above. For one adjacent good pair take \(s=(t_i+t_{i+1})/2\), and \(\kappa=1/(4m)\). Since \(s(1\pm\kappa)\) stays in the chosen interval, the shape \(B(s w)\) has
\[
 |B(s w(1+\kappa))|\le (1+\epsilon)|B(s w(1-\kappa))|,
 \qquad
 \frac{\epsilon}{328(|\Gamma|+1)}\le\kappa\le\frac14.
\]
The width loss from choosing \(s\in[1/2,1]\) is at most two. This provides a specified relative shell radius and precision, with no need for a bound at every radius.

## Shell, sibling window, and translation bounds

Suppose a shape \(B\) has this collar at \((\kappa,\epsilon)\). The inner and outer sets \(B_{1-\kappa}\subset B\subset B_{1+\kappa}\) differ by at most \(\epsilon |B|\). For \(h\in B_\kappa\), the triangle inclusion gives \(B_{1-\kappa}\subset B+h\subset B_{1+\kappa}\). Thus \(|(B+h)\triangle B|\le\epsilon |B|\). The same argument applies to any translated window and to inclusions under at most \(j\) shifts from \(B_{\kappa/j}\).

For \(0\le u\le\kappa/4\), \(D=B_{1+u}\) has the same precision \(\epsilon\) at radius \(\kappa/4\), since its two shell boundaries lie inside the original shell. Also \(B\subset D\), \(|D|/|B|\le1+\epsilon\). With \(u=\kappa/8\), choosing a newly collared \(E\) of scale at most \(u/2\) relative to \(B\) gives \(B+2E\subset D\). This is the thin compatible enlargement for exact constant fibers and includes offset sum centers \(t\in E\).

The normalized uniform kernels of \(B+h\) and \(B\) have \(L^1\) distance at most \(\epsilon\). For any character \(\chi\), by comparing its two averages,
\[
 |\chi(h)-1|\;|\mathbb E_B\chi|\le\epsilon
 \qquad(h\in B_\kappa).
\]
In particular characters in the half-spectrum of a tiny \(D_0\) are \(2\epsilon\)-close to one on its designated inner shift scale. No angular-width conversion is required.

## Replacement in the proof

Fix the same \(\epsilon=\exp(-C a^{14})\), with a sufficiently large absolute \(C\), for every newly created Bohr shape. Let each shape have its own resulting \(\kappa\). The maximum input log cap in upper sifting is \(O(a^7)\); its intermediate soft log cap \(R=O(a^{14})\) fixes the required phase accuracy \(c\beta\exp(-R/2)\). The constants in those caps derive from the potential, cutoff, and probability inequalities without using \(\kappa\). Thus \(C\) can be set after them. At rank \(r\), making any fixed number of dilations by \(\kappa/(C'(1+\ell+m))\), where \(\ell,m\) are polynomial-log quantities from smoothing, spends \(O(a^{14}+\log(r+1))\) additional log reciprocal width. Adding any new character uses its original chosen chord width, followed by one such regularization.

- **Parent and inherited geometry.** Use the designated shell for omitted windows, bad prior anchors, parent support center counts, repeated jitter eligibility and the latent cover, choosing each child centered shape sufficiently small so that every shift or sum of at most eight shifts fits. The weighted penalty before the shell fraction is at most \(\exp(O(a^8))\) at the parent and \(\exp(O(J_0+pa))\) at the inherited chart. Both are absorbed by \(\epsilon\). The thin enlargement has symmetric difference and relative excess at most \(\epsilon\), so the weighted degree expansion with cap \(\exp(J_0)\) remains valid. For a selected inherited graph window the first and second role shapes share their list and width vector up to dilation.
- **Local thickenings.** Pick a common \(E_0\) small enough relative to the designated shells of the two tested shapes. In the actual callers the two centered input shapes are dilates of the same base (either the inherited role and its sum window, or the tiny latent pivot and its sum window). Thus choosing another dilate suffices. The sampling \(I^+\), the summand \(J^+\), and the test domain for all \(O(\ell)\) telescoping shifts can use fixed subfractions of the designated outer shells. Their required cardinal ratios follow immediately from the one-scale collar. The kernels only use their cardinal ratios and inclusions. The thickenings do not require a separate regularity property. Choose the tuple shift container \(C_1\) sufficiently small that \(O(\ell)C_1\) fits the reserved slack of the \(E_0\) and \(J\) shells. Applying one-scale collar selection to \(C_1\) or \(E_0\) costs at most a factor two of that prechosen scale.
- **Relative spectrum.** For \(P\subset C_1\), choose newly collared \(D_0\) tiny enough that \(mD_0\subset (C_1)_{\kappa/4}\) and take \((C_1)^+=(C_1)_{1+\kappa/4}\). It contains \(C_1-mD_0\) and has size at most \((1+\epsilon)|C_1|\). Hence the comparison law \(\mu_{(C_1)^+}*\mu_{D_0}^{*m}\) is constant on \(C_1\), just as in the local Riesz product. For output \(H\), shrink the old widths down to the designated \(D_0\) shift scale and add the selected frequencies at chord widths \(\rho/(C''m)\); this gives phase accuracy \(\rho\) because \(2\epsilon\ll\rho\). A further one-scale collar choice on the union of frequencies preserves all upper width constraints. Product telescoping uses the chord metric on the unit circle, including inverses.
- **Adaptive full children.** Choose full regular grandchild sum windows small enough for all shifts to fit the inherited sum shell. The same weighted shell inequality works simultaneously for all multipliers, using the small-support conditional Hölder bound. Count by eligible centers including repeats.

Each operation uses a fixed number of the stated scalings and regularizations along any one prospective step. The leading rank cost remains \(O(a^{56})\), and log reciprocal width cost \(O(a^{56})\) remains valid. The rank-zero case works since all its dilates coincide with the group and the collar is empty. These replacements preserve the actual selected probability laws and constant fiber size.

