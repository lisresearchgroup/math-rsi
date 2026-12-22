# Linear arm entropy loss at the canonical shift maximizer

Even for a uniform law on a corner-free set in \(\mathbb F_3^m\), maximizing the conditional entropy of a stationary shift can give an arm law whose entropy is lower than the base entropy by a positive multiple of \(m\). The example below uses the whole group as its shift subgroup and no coarse labels. Stationary means that the shifted triple \((X+V,Y+V,X+Y+V)\) has the same three marginal laws as \((X,Y,X+Y)\).

## A finite stationary Gibbs law

Use \(\mathbb F_3\) and the following base law \(P\), score \(s\), and joint masses of base and shift. The base numerators have denominator 301842, and all three joint numerators have denominator 603684.

| Base | Base numerator | \(s\) | \(V=0\) | \(V=1\) | \(V=2\) |
| --- | ---: | ---: | ---: | ---: | ---: |
| \((0,0)\) | 21546 | 9 | 24192 | 3780 | 15120 |
| \((0,1)\) | 5915 | 3 | 350 | 280 | 11200 |
| \((1,1)\) | 5915 | 3 | 350 | 11200 | 280 |
| \((1,2)\) | 21546 | 9 | 24192 | 15120 | 3780 |
| \((2,0)\) | 12960 | 3 | 8100 | 16200 | 1620 |
| \((2,1)\) | 221000 | 1 | 425000 | 8500 | 8500 |
| \((2,2)\) | 12960 | 3 | 8100 | 1620 | 16200 |

Every nonzero corner within the seven-point support has \(s(e_h)+s(e_v)-2s(e)=4\). The possible base and step pairs are \(((0,1),2),((1,1),1),((2,0),1),((2,1),1),((2,1),2),((2,2),2)\).

Call the joint law in the table \(R\). It is Gibbs on each base, with conditional weights proportional to \(a(x+v)b(y+v)c(x+y+v)\) for
\[
a=(1,1,5),\qquad b=(4,5,4),\qquad c=(8,1,1).
\]
Summing the table before and after shifting gives the same role marginal numerators \((54922,54922,493840)\), \((69012,465660,69012)\), and \((528184,37750,37750)\) over 603684. For any stationary joint law \(T\) with base \(P\), the expectation under \(T\) of \(\log R(V\mid E)\) equals its expectation under \(R\). Indeed, it is the sum of three shifted role terms and a base normalization term. Thus \(D(T\Vert R)=H_R(V\mid E)-H_T(V\mid E)\). The table is the unique conditional-entropy maximizer.

Let \(Q_h,Q_v\) be its horizontal and vertical arm laws. Their numerators over 603684, in lexicographic order, are
\[
\begin{aligned}
Q_h &: (40392,9130,5400,5400,9130,40392,23220,447400,23220),\\
Q_v &: (35392,4130,15400,15400,4130,35392,18220,457400,18220).
\end{aligned}
\]
The exact interval calculation in check_type_class_fixture.py (`check_type_class_fixture.py`) gives \(H(P)>1.0295\), \(H(Q_h)<1.0458\), and \(H(Q_v)<1.0096\). In particular
\[
H(P)-\tfrac12\bigl(H(Q_h)+H(Q_v)\bigr)>1/600.
\tag{1}
\]
The calculation uses rational arithmetic. For each atom it reduces \(1/p\) by powers of two to the interval \([1,2]\). On this interval, with \(u=(r-1)/(r+1)\), the first 12 terms of \(\log r=2\sum_{j\ge0}u^{2j+1}/(2j+1)\) have remainder at most \(2u^{25}/(25(1-u^2))\). The same bounds apply to \(\log 2\).

## Uniform corner-free type classes

Take \(m\) through multiples of 603684. Let \(A_m\subseteq(\mathbb F_3^m)^2\) be the set of sequences of the seven base symbols with exact empirical distribution \(P\), and let \(P_m\) be its uniform law. Each element of \(A_m\) has the same total score across coordinates. If three elements of \(A_m\) form a corner of step \(v\in\mathbb F_3^m\), the score difference for their two arms minus twice their base is zero. Coordinatewise that difference is four times the number of nonzero coordinates of \(v\), by the fixture. Therefore \(A_m\) is corner-free. Elementary multinomial estimates give \(H(P_m)=m H(P)+O(\log m)\).

Let \(R_m\) be the stationary joint law with base \(P_m\) maximizing \(H(V^m\mid E^m)\). Existence follows from compactness and uniqueness from strict concavity. One competitor is the uniform joint type with empirical law \(R\) of \((E_i,V_i)\) across coordinates. Its base law is \(P_m\). Each shifted group coordinate and its original counterpart have the same empirical distribution by stationarity of \(R\). Both are uniform over that type class by common permutation symmetry, so this competitor is exactly stationary on the group \(\mathbb F_3^m\). Counting the conditional type gives
\[
H_{R_m}(V^m\mid E^m)\ge mH_R(V\mid E)-O(\log m).
\]

By uniqueness, \(R_m\) is invariant under common coordinate permutations. Its one-coordinate projection \(T_m\) is a stationary law with base \(P\). The chain rule gives \(H_{R_m}(V^m\mid E^m)\le m H_{T_m}(V\mid E)\). It follows that \(H_{T_m}(V\mid E)\to H_R(V\mid E)\) and \(T_m\to R\), by compactness and uniqueness of the single-coordinate maximizer. Subadditivity bounds the entropy of either whole-group arm law by \(m\) times the entropy of its one-coordinate law, which tends to the corresponding fixture entropy. For the uniform mixture \(Q_m\) of both arm laws, the choice of orientation adds at most \(\log 2\). Thus (1) gives
\[
H(Q_m)\le H(P_m)-m/600+o(m).
\]
The rank and deficit are both linear in \(m\), with \(D(P_m\Vert U)=m(2\log3-H(P))+O(\log m)\). In particular, the canonical full-group conditional-entropy maximizer does not have a general logarithmic arm entropy loss. This example does not meet a hypothesis requiring the rank to be hundreds of times the deficit and does not exclude alternate stationary kernels.

An alternate kernel on these same sets has no zero shifts and loses only \(O(\log m)\) arm entropy. Put \(D_0=603684\) and choose the uniform joint type with counts \((m-D_0)P(e)\mathbf 1_{v=0}+D_0R(e,v)\) in the coordinates. These are nonnegative integers with base type \(P\) and the same input and shifted role types. Permutation symmetry proves exact stationarity as above. Exactly \(N_0=D_0\Pr_R(V\ne0)>0\) coordinates are shifted in every sample. Given either arm, its base differs in only \(N_0\) coordinates of one component and can take at most \(\binom m{N_0}3^{N_0}\) values. The conditional entropy of the base given the arm is therefore \(O(\log m)\), and this kernel has \(H(Q_m)\ge H(P_m)-O(\log m)\) and \(Q_m(A_m^c)\ge1/2\).
