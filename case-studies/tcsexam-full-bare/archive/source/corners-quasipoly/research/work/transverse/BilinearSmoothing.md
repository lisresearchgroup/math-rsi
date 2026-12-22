# Product shifts give independent smoothing along sum fibers

For \(f,g\) on \(G^2\), where \(G\) is finite abelian, set \(T(f,g)(x,y)=\mathbb E_d f(x+d,y)g(x,y+d)\). For \(H\le G\) let \(f_H(x,y)=\mathbb E_{h\in H}f(x+h,y-h)\), and similarly for \(g\). Then
\[
 \mathbb E_{u,v\in H}T(f,g)(x+u,y+v)=T(f_H,g_H)(x,y).
\tag{1}
\]
In the inner \(d\) average change variables to \(d+u+v\). The first arm becomes \(f(x+d-v,y+v)\), the second \(g(x+u,y+d-u)\). Their sum coordinates are fixed and the arm shifts are independent.

## A conditional compatible fiber-moment gain

Put \(f=1_A\), \(\delta=\mathbb E f>0\), \(C=T(f,f)\). Suppose \(\|C\|_k\ge(1+\epsilon)b^2\), \(b\ge\delta\) and \(0<\epsilon\le1/2\). Let \(D=\{C\ge(1+\epsilon/2)b^2\}\). For independent \(z_1,\ldots,z_k\), put
\[
 U_{\vec z}=\{x:(x,z_i-x)\in A\ \forall i\},\qquad
 V_{\vec z}=\{y:(z_i-y,y)\in A\ \forall i\}.
\]
Averaging \(1_{U_{\vec z}}(x)1_{V_{\vec z}}(y)\) gives \(C(x,y)^k\). Since \(\mathbb E C\ge\delta^2\) by conditioning on the common sum and Jensen, rectangles of product density below \(\delta^{2k}/4\) account for at most a quarter of total. The fraction of total outside \(D\) is at most \([(1+\epsilon/2)/(1+\epsilon)]^k\). Thus for \(k\ge C_0\epsilon^{-1}\log(2/\epsilon)\) there is a rectangle \(B=U\times V\) of density \(\beta\ge\delta^{2k}/4\) having at least \(1-\epsilon/100\) of its measure in \(D\).

If some subgroup \(H\) satisfies
\[
 \mathbb E_{p\in B,u,v\in H}1_D(p+(u,v))\ge1-\epsilon/10,
\]
then (1) gives \(\mathbb E_{p\in B}T(f_H,f_H)(p)\ge(1+\epsilon/4)b^2\). Under uniform \(p\in B,d\in G\) each individual arm has density at most \(1/\beta\) relative to plane uniform. Hölder and Cauchy–Schwarz bound the last average by \(\beta^{-1/m}\|f_H\|_{2m}^2\) for \(m\ge1\). Taking \(m=O(\epsilon^{-1}(1+\log(1/\beta)))\) large enough gives \(\|f_H\|_{2m}\ge(1+c\epsilon)b\). The \(2m\)-th power is the average over compatible \(H^2\) cells of the corresponding moments of sum-fiber densities within the cells. Some compatible cell therefore has this elevated fiber norm.

The sifting produces a rectangle concentrated on \(D\), with independent variables on different axes. In the one-dimensional proof the two independent variables lie in the same group and their difference has a dense test law after smoothing. Here testing a vertical smoothing at the other coordinate fixed supplies no such density along the vertical direction. An arbitrary \(D=U\times V\) with \(U,V\) sparse random sets already loses most of its probability after smoothing on large subspaces. A corner-specific persistence or an appropriate replacement input is needed. Iteration also needs the next cross-codegree excess over the new fiber norm, which may substantially exceed the child plane density.
