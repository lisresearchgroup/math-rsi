# Obstruction for dense exact additive-role models

This extends the [concentrated defect test](../cyclic_model_probe/DefectConcentrationBarrier.md) to three separate arbitrary role maps. Let \(H\) have order \(h\) and exponent \(m\), and let multiplication by \(m\) be injective on the target group \(G\). Suppose maps \(f_X,f_Y,f_Z:H\to G\) satisfy \(f_X(x)+f_Y(y)=f_Z(x+y)\) on \(\rho h^2\) pairs. If \(f_X(x)=f_X(x')\) always implies \(x-x'\in K\) for a subgroup \(K\le H\), then
\[
 \log[H:K]\le C(1+\log(1/\rho))\log(2m).
\tag{1}
\]
The same condition on \(f_Y\) suffices. A prime-cyclic target of order coprime to \(m\) is included.

Use the three graph masks in \(H\times G\). The selected edges have sums in the third mask. The alternating length-three [graph extraction](../critical_cap/CompatibleRoleCap.md) gives graph subsets \(X',Y'\) of sizes at least \(h\rho^{O(1)}\) with \(|X'+Y'|\le h\rho^{-O(1)}\). Put \(D=X'\cup Y'\). Minimum-expansion Plünnecke on the cross sum in both orientations gives \(|D+D|\le K_0|D|\), \(K_0=\rho^{-O(1)}\) with absolute factors. Fixed-order combination sets have size at most \(K_0^{O(1)}|D|\).

Let \(B=D-D\). Cover \(B+B\) by at most \(K_0^{O(1)}\) translates of \(B\). Indeed take a maximal set \(T\subset B+B\) with disjoint \(t+D\); its size is at most \(|B+B+D|/|D|\), and maximality gives \(B+B\subset T+D-D=T+B\). For a scalar dilate \(j\cdot B\), binary induction gives \(m\cdot B\subset B+Y\) with \(|Y|\le |T|^{O(\log(2m))}\). Doubling uses \(2\cdot B\subset B+B\) and \(|2\cdot Y|\le|Y|\); appending an odd scalar copy of \(B\) adds one more translate set \(T\). Thus \(|X'+m\cdot X'|\le K_0^{O(\log(2m))}|D|\).

Multiplication by \(m\) kills the \(H\)-coordinate. The translates by different \(x\in X'\) of \(m\cdot X'\) are disjoint, since those \(x\) have distinct first coordinates. Also \(|m\cdot X'|=|f_X(\pi_H X')|\ge|X'|/|K|\). Compare \(|X'+m\cdot X'|=|X'||m\cdot X'|\) with the upper bound and use \(|X'|\ge h\rho^{O(1)}\), \(|D|\le2h\). This gives (1).

The obstruction covers A-dependent filtering whenever the retained edges still have an exact third label for every modeled sum. It leaves modeling rules that only reflect equal steps of selected triples without assigning a single exact third label to all retained edges.
