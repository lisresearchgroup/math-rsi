# Soft packing by arbitrary directional noise

Let \(\Omega=G^2\) in coordinates \((x,s)\) with \(s=x+y\). Let \(A\subseteq\Omega\) be corner-free, \(X_s=\{x:(x,s)\in A\}\), \(U\) uniform on \(\Omega\), and \(P\) any probability law supported on \(A\). Put
\[
 a=D(P\|U),\qquad r_P(g)=\Pr_{(x,s)\sim P}(x+g\notin X_s).
\]
For any probability law \(\nu\) on \(G\), let \(P_\nu\) be the distribution of \(Y=(X,S+V)\) for independent \((X,S)\sim P\) and \(V\sim\nu\). Then
\[
 \exp\bigl(D(P_\nu\|U)-D(P\|U)\bigr)
 \le \|\nu\|_{\ell^2(G)}^2+
     \mathbb E_{u,v\sim\nu} r_P(u-v).
 \tag{1}
\]
Here the norm uses counting measure. This also gives the inequality with \(e^{-a}\) on the left.

## Exact support and the entropy chain rule

For an output \((x,w)\), let \(C(x,w)=\{u:(x,w-u)\in A\}\). For a realization \((x,s),v\), the candidate \(v\) is feasible. If a distinct candidate \(u\) is feasible, then \(t=s+v-u\) is a different color with \(x\in X_t\). If \(x+u-v\in X_s\), this is a corner with base at that first coordinate \(x\) in color \(t\) and arms in color \(s\), since \(s-t=u-v\). Hence
\[
 \nu(C(Y))\le \nu(v)+
 \sum_{u\ne v}\nu(u)1_{\{x+u-v\notin X_s\}}.
 \tag{2}
\]
The joint reference law of \((Y,V)\) from \(U\times\nu\) is \(U\times\nu\) itself. The change of coordinates is a bijection and the uniform law is translation-invariant. By the chain rule,
\[
 D(P\|U)=D(P_\nu\|U)+
 \mathbb E_Y D\bigl(\mathcal L(V\mid Y)\|\nu\bigr).
\]
The conditional law is supported on \(C(Y)\) and \(\nu(C(Y))>0\) for every actual output. Relative entropy against \(\nu\) is at least \(-\log\nu(C(Y))\) by conditioning the reference law on \(C(Y)\) and applying nonnegativity. Jensen now yields \(e^{D(P_\nu\|U)-a}\le\mathbb E_Y\nu(C(Y))\). Averaging (2) proves (1).

For uniform \(P\) on nonempty \(A\), let \(\delta=|A|/|G|^2\) and \(b(g)=\delta r_P(g)\), the directed variation from [DirectionalBoundaries.md](../bridge_zero/DirectionalBoundaries.md). In this case
\[
 \delta^2\le \delta\|\nu\|_2^2+
          \mathbb E_{u,v\sim\nu}b(u-v).
 \tag{3}
\]
For any nonempty \(S_1\subseteq G\), uniform noise on \(S_1\) gives a quadratic average over all differences of \(S_1\). For example, if \(S_1\) consists of shifts \(g\) with \(b(g)\le\tau<\delta^2/2\), then the triangle inequality for symmetric difference gives \(b(u-v)\le2\tau\), and (3) implies
\[
 |S_1|\le \frac{\delta-2\tau}{\delta^2-2\tau}.
\]
The earlier tree result controls a whole generated subgroup at a smaller threshold. This bound is directly a cardinality bound on the level set up to the threshold \(\delta^2/2\).

## Collision proof and Fourier form

Set \(F_\nu(x,w)=\sum_v\nu(v)1_{X_{w-v}}(x)\). In the expansion of \(\mathbb E_{x,w}F_\nu(x,w)^2\), a diagonal term \(u=v\) contributes \(\delta\). An off-diagonal term \(u\ne v\) is at most \(b(u-v)\) by the support implication in (2) before dividing by \(\delta\). Since \(\mathbb E_{x,w} F_\nu=\delta\), Cauchy-Schwarz gives (3). The stronger statement with \(\mathbb E F_\nu^2\) in place of \(\delta^2\) retains the information in the smoothed color law.

In normalized Fourier conventions put \(W_\chi=\mathbb E_s|\widehat{1_{X_s}}(\chi)|^2\), and for the probability law \(\nu\) use \(\widehat\nu(\chi)=\mathbb E_{v\sim\nu}\overline{\chi(v)}\). Parseval and \(b(g)=\sum_\chi W_\chi(1-\Re\chi(g))\) transform (3) into
\[
  \sum_\chi W_\chi|\widehat\nu(\chi)|^2
  \le \delta-\delta^2+\delta\|\nu\|_2^2.
\]
The same estimate holds with the roles permuted. It leaves the high-variation regime open.

Pinned Lean proof (`NoiseCollision.lean`) establishes the unnormalized form of (3) against the actual Task.Basic definition. It proves the directional injection, bounds the weighted support collision sum, and compares the first and second moments by Cauchy-Schwarz. The printed-axiom audit (`noise-audit-3.log`) reports exactly propext, Classical.choice, and Quot.sound for all three declarations. The entropy refinement (1) is a mathematical proof.
