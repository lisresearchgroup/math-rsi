# A local example with square-root many new holes

For arbitrarily large binary groups \(G\) of order \(n\), there is a corner-free set \(A\subseteq G^2\) and an occupied anchor \(a\) for which deleting \(a\) makes exactly \(\sqrt n/2\) outside points individually admissible. No exchange deleting \(a\) alone can strictly increase cardinality. This matches the power of \(n\) in the [one-deletion bound](DeletionExchange.md) when using only exchanges that delete the selected anchor.

Let \(F\) be a field of order \(q=2^m\), let \(G_0=\mathbb F_2\times F^2\), and set
\[
 T=\{(1,t,t^3):t\in F\}\subseteq G_0.
\]
The set \(T\) is sum-free by the first bit and is Sidon. If a pair of distinct field elements has sum \(s\) and sum of cubes \(h\), then its product is \((h+s^3)/s\). The pair is recovered as the roots of the monic quadratic with coefficients given by its sum and product. Thus the vector sum of distinct elements of \(T\) determines that unordered pair.

Choose an arbitrary tournament on \(T\). In \(G_0^2\), put
\[
 A_0=\{(0,0)\}\cup\{(t,t):t\in T\}
 \cup\{(t+u,t):t\to u\}.
\]
The first roles of these points are all distinct, since the sums of distinct elements of \(T\) lie outside \(T\cup\{0\}\) and are distinct over unordered pairs. Their second and sum roles are in \(T\cup\{0\}\). To verify corner-freeness, inspect occupied pairs sharing a role.

- Two diagonal points share sum role zero, and the other two square points are off-diagonal with first role in \(T\cup\{0\}\). Such points are absent.
- A diagonal point and an arc point can only share the second role, so they are \((t,t)\) and \((t+u,t)\). The other square points have second role \(t+u\notin T\cup\{0\}\).
- Two arc points sharing second role \(t\) are \((t+u,t)\) and \((t+v,t)\). The other square points have second role \(t+u+v\notin T\cup\{0\}\), by the Sidon property and the first bit. If two arc points share the sum role, exchange the second and sum roles to get the same calculation with all arcs reversed.

Now take \(G=G_0\oplus\langle c\rangle\), where \(c\) is an independent binary direction, and enlarge \(A_0\) to
\[
 A=A_0\cup\{(t,c):t\in T\}\cup\{(t+c,c):t\in T\}.
\]
The added points lie in the last-bit cells \((0,1)\) and \((1,1)\). A corner with last step bit zero stays in one cell. In either added cell all second coordinates equal \(c\), which rules out such a corner. A corner with last step bit one uses three distinct cells and needs a point from both added cells. A pair \((t,c),(u+c,c)\) in these cells has only one other square point in cell \((0,0)\), namely \((t,t+u)\). This point is absent because the only point of \(A_0\) with first coordinate \(t\in T\) is \((t,t)\), and \(u\ne0\). This proves corner-freeness of \(A\).

The anchor \(a=(0,0)\) shares a role only with the diagonal points \((t,t)\). Their squares through \(a\) have holes \((0,t)\) and \((t,0)\). The latter has an additional witness from \((t,c),(t+c,c)\), so deleting \(a\) leaves it inadmissible. The former has no additional witness. In cell \((0,0)\), a witness avoiding \(a\) for \((0,t)\) requires two occupied points with the same nonzero first coordinate, which \(A_0\) does not have. A witness from two added points would need its \((0,0)\)-cell point to have first coordinate in \(T\), as in the corner check. Thus any formerly inadmissible hole becoming individually admissible is exactly some \((0,t)\).

Among those holes, every pair \((0,t),(0,u)\) conflicts through its tournament arc. Only one can be adjoined even if an exchange also reconsiders the deleted point itself. Their number is \(q=\sqrt{|G|}/2\). The binary diagonal is a corner-free set of size \(n\), larger than this construction's \(1+3q+\binom q2\) points. The exchange condition at \(a\) is the scope of the example.

Direct enumeration with transitive tournaments verified the corner and witness assertions at group orders \(16,64,256,1024\).
