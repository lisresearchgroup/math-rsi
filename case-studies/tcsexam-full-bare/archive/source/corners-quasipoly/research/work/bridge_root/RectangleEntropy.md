# Rectangle holes from conditional arm information

Let \(P\) be any probability law supported on a corner-free set \(A\), with additive coordinates \((X,Y,Z=X+Y)\). Form \(Q\) on \((X,Y)\) by sampling \(Z\sim P_Z\) and then taking \(X,Y\) independently from their conditional \(P\) marginals given \(Z\). Put \(R=P_X\times P_Y\), \(\alpha=R(A)\), and \(\gamma=\mathbb E_{Z\sim P_Z}\sum_x P(X=x\mid Z)^2\). If \(0<\alpha<1\), then

\[
 (1-\gamma)\log\frac1{1-\alpha}+\gamma\log\frac1\alpha-h(\gamma)
 \le H_P(Z)-\max(H_P(X),H_P(Y))+I_P(X;Y).
\tag{1}
\]

Here \(h\) is binary Shannon entropy. In particular if \(\alpha\to1\), both first two role entropies remain within a bounded distance of the third, and \(\gamma\) stays bounded below one, then the mutual information must diverge. A potential using almost-product first two roles must either separate the third entropy, or concentrate the conditional fiber law.

For fixed \(Z=z\), express the two independent draws as \((x,z-x),(x',z-x')\) from the fiber. If \(x\ne x'\), the output \((x,z-x')\) lies outside \(A\), since it and those two arms would form a corner with increment \(x'-x\). If \(x=x'\), the output lies in \(A\). Thus \(Q(A)=\gamma\). The \(Q\) marginals agree with \(P_X,P_Y\). Data processing under the Markov law \(X\to Z\to Y\) gives
\[
 D(Q\|R)=I_Q(X;Y)\le\min(I_P(X;Z),I_P(Y;Z)).
\]
Because either pair among \(X,Y,Z\) determines the third, the right side equals \(H_P(Z)-\max(H_P(X),H_P(Y))+I_P(X;Y)\). The binary divergence of the event \(A\) is a lower bound on \(D(Q\|R)\), proving (1).

## A direct fixed-rectangle consequence

Suppose \(A\subseteq E\times F\) and put \(\eta=1-|A|/(|E||F|)\), \(L=\max(|E|,|F|)\), and \(K=|E+F|/L\). Then when \(0<\eta<1\),

\[
 \left(1-\frac{|E+F|}{(1-\eta)|E||F|}\right)\log(1/\eta)
 \le \log(2K)+2\log\frac1{1-\eta}.
\tag{2}
\]

Take \(P\) uniform on \(A\) and let \(R_0\) be the uniform product of \(E,F\). Write \(D_0=\log(1/(1-\eta))\). The marginal divergences obey \(D(P_X\|U_E)+D(P_Y\|U_F)=D_0-I_P(X;Y)\). Hence the preceding upper bound gives \(D(Q\|R_0)\le H_P(Z)-\max(H_P(X),H_P(Y))+D_0\le\log K+2D_0\). In the last step, each marginal loses at most \(D_0\) entropy relative to its coordinate set. On the other hand \(Q(A)=|\operatorname{supp}P_Z|/|A|\le |E+F|/|A|\). Compare the event \(A^c\) in \(Q,R_0\), discarding the nonnegative term involving \(\log(1/R_0(A))\) and using \(h\le\log2\). This proves (2).

For example if \(|E+F|/|A|\le1/2\) and \(\eta\le1/2\), (2) forces \(\eta\ge (8K)^{-2}\). The proof needs the sumset size only as an upper bound on the sum entropy and on the occupied fiber count. This is useful when \(E\times F\) is well occupied and has modest relative sumset size. It leaves open selecting such an approximately full rectangle from an arbitrary corner-free input at an acceptable cost.

The exact support equivalence for crossed arms and its finite weighted collision identity were checked directly against Task.Basic. Lean check (`RectangleArms.lean`) · Axiom audit (`rectangle-arms-2.log`)
