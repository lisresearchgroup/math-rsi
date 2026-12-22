# Primitive progression count over cyclic groups of order four in product

Let \(T\) be a subset of \(G=(\mathbb Z/4)^r\) of density \(\delta>0\). For \(r\ge C(1+\log(1/\delta))\), the number of ordered \((x,d)\) with \(d\) of order four and \(x,x+d,x+2d\in T\) is at least \(c\delta^{C'}|G|^2\). Constants are absolute.

Write each point as \(a+2u\), where \(a,u\in\mathbb F_2^r\) are the low and high digit vectors. Put \(T_a=\{u:a+2u\in T\}\) and \(S=\{a:|T_a|\ge(\delta/2)2^r\}\). Then \(|S|\ge(\delta/2)2^r\). Suppose there is no progression of order-four step. For \(a\in S\) and distinct \(u,v\in T_a\), the residue \(a+u+v\) cannot lie in \(S\). The endpoints \(a+2u,a+2v\) have sum \(2(a+u+v)\) modulo four. Any element of parity \(a+u+v\) lying in \(T\) is a midpoint, and its step relative to either endpoint has nonzero low digit \(u+v\), so has order four.

Take \(D=\lfloor3r/4\rfloor\). The multilinear polynomials of degree at most \(D\) on \(\mathbb F_2^r\) have function-space dimension \(\sum_{j\le D}\binom rj\), since squarefree monomials form a basis. The omitted dimension is at most \(2^r e^{-r/8}\) by Hoeffding. If \(\delta>4e^{-r/32}\), the polynomial dimension exceeds the number of vertices outside \(S\), so there is a nonzero polynomial \(f\) of degree at most \(D\) supported on \(S\). Choose \(a\in S\) with \(f(a)\ne0\). The matrix \((u,v)\longmapsto f(a+u+v)\), \(u,v\in T_a\), is diagonal with nonzero diagonal. Its rank is \(|T_a|\). Expand it as a polynomial in \(u,v\). Every term has either \(u\)-degree or \(v\)-degree at most \(\lfloor D/2\rfloor\). Grouping by monomials in that side gives rank at most \(2\sum_{j\le D/2}\binom rj\le 2\cdot 2^r e^{-r/32}\), by Hoeffding. This contradicts \(|T_a|\ge(\delta/2)2^r\).

For counting, take \(k=O(1+\log(1/\delta))\) with \(\delta/2>4e^{-k/32}\) and \(k\le r\). Sample a uniformly random image \(H\) of the standard cyclic-rank-\(k\) direct summand under \(\operatorname{GL}_r(\mathbb Z/4)\), then a uniform coset of \(H\). A fraction at least \(\delta/2\) of samples have relative \(T\)-density at least \(\delta/2\) and contain a primitive progression. Automorphisms are transitive on primitive elements by elementary row operations, since such a vector has a unit coordinate. A fixed ordered primitive progression is present with sample probability
\[
\frac{4^k-2^k}{4^r-2^r}\cdot\frac{4^k}{4^r}
\le \frac{2\cdot16^k}{|G|^2}.
\]
A union bound proves the count.

## Connection to the hull problem

The diagonal crossing sends a primitive progression step \(d\) to the corner step \(2d\), of order two. Midpoint counting in this digit proof tests the midpoint fiber only through its parity. A full-hull crossing with a primitive step requires the first-role and second-role pairs to agree on the high shift as well.

A parity-safe sufficient configuration in any group uses four bases at offsets
\[
(0,0),\quad (h,-h-k),\quad(k,h),\quad(h+k,-k).
\]
It yields full-hull cross step \(h\), since the second point supplies the shifted first role, the third supplies the shifted second role, and the fourth supplies the shifted sum. The four points form a parallelogram with directions linked by the automorphism \(T(a,b)=(-a-b,a)\) of the plane, with \(T^2+T+I=0\). In characteristic two this is a line for the corresponding \(\mathbb F_4\)-structure. The ordinary parallelogram count does not impose that linkage, and a quantitatively sufficient linked count remains open here.
