# Cyclic corner counts with a separately periodic joint mask

Let \(G=\mathbb Z/n\mathbb Z\), take least integer representatives \(\bar x,\bar y\), and let \(S\) have the form
\[
 \{(x,y):x\in X,\ y\in Y,\ x+y\in Z,           L(\bar x\bmod q,\bar y\bmod q)=1\}
\]
for arbitrary role masks \(X,Y,Z\), integer \(q\ge1\), and Boolean \(L\). The period need not divide \(n\). Write \(\sigma=|S|/n^2>0\) and \(a=1+\log(1/\sigma)\). If \(\log(n/q)\ge C_1 a^{12}\) for a sufficiently large absolute constant, then
\[
 \frac{\#\{\text{nonzero-step ordered corners in }S\}}{n^3}
 \ge q^{-3}\exp(-C_2 a^{12})
\]
for an absolute \(C_2\).

Partition the integer representatives in each role into 16 intervals of lengths at most \(\lceil n/16\rceil\), and partition each interval again by residue modulo \(q\). Among the at most \(256q^2\) rectangles choose one holding at least \(\sigma n^2/(256q^2)\) points of \(S\). Its coordinates have the form \(a_0+qu,b_0+qv\) with \(0\le u<U,0\le v<V\). Here \(U,V\le n/(16q)+2\). The residue condition holds throughout this rectangle.

Set \(N=\lceil n/q\rceil\). The size gate ensures \(2\max(U,V)<N\) and \(U+V<N\). Transfer the rectangle to \((\mathbb Z/N\mathbb Z)^2\) with masks \(0\le u<U,a_0+qu\in X\) and \(0\le v<V,b_0+qv\in Y\). Its sum mask selects \(0\le w<U+V\) with \(a_0+b_0+qw\bmod n\in Z\). The transferred set is exactly a full arithmetic hull, because the admissible sums do not wrap modulo \(N\). Its model density is at least \(\sigma/1024\), since \(N\le2n/q\).

A nonzero model corner lifts to a genuine ordered corner in \(G\). Both integer differences between arms and base have absolute value less than \(\max(U,V)\) and are congruent modulo \(N\), so they agree as integers. Their common multiple by \(q\) has absolute value less than \(n\) and is nonzero. The lift is injective on ordered corners. The [cyclic full-hull count](../next_cyclic/HullHoles.md) gives at least \(N^3\exp(-O(a^{12}))\) model corners, proving the bound.

A proxy on a cyclic slice that pointwise dominates \(w1_S\) therefore has normalized triangle mass at least \(w^3q^{-3}\exp(-O(a^{12}))\). A corner-free input must differ from it by summed pair cut errors at this scale after subtracting its zero steps. This is a cyclic counterpart of the [joint polynomial proxy test](PolynomialHullCount.md), with logarithmic period cost. Acquisition of such a proxy remains open.
