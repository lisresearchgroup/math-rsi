# A full arithmetic support can itself be quasipolynomially dense and corner-free

This rules out trying to count corners polynomially in the ambient set S={(x,y): x∈X, y∈Y, x+y∈Z}, even though S uses no arbitrary graph predicate.

Let r≥1, m≥2. Work in G=Z/(B^r), where B=8m. Embed small digit vectors v=(v_j) as [v]=Σ_j v_j B^j. Among (a,b)∈{0,...,m−1}^r×{0,...,m−1}^r, select squared norm values U,V,W such that at least
m^(2r) / ((r(m−1)^2+1)^2 (r(2m−2)^2+1))
pairs satisfy ||a||²=U, ||b||²=V, ||a+b||²=W. This follows by partitioning all pairs by the three integer norm values. Let X,Y be the embedded digits with the first two respective norm restrictions, and Z the embedded vectors with digits in {0,...,2m−2} and squared norm W. Summing any pair x∈X,y∈Y uses no carries, so the full arithmetic S has at least the stated size.

If (x,y),(x+d,y),(x,y+d) are in S, write their used X,Y,Z coordinates as exact small-digit vectors a,b,c=a+b and a',b',c', with [a']−[a]=[b']−[b]=[c']−[c]=d modulo B^r. All encoded values lie below B^r/3, so any difference of the displayed integer differences has magnitude < B^r. Equality modulo B^r is therefore equality in ℤ. The digit differences lie in [−2m+2,2m−2]. Comparing two lists of differences subtracts digits with magnitude < B. Reducing successively modulo B proves coordinatewise equality. Thus a'=a+e, b'=b+e, c'=c+e for the same integer vector e. The three norm equalities give respectively 2a·e=−||e||², 2b·e=−||e||², and 2c·e=−||e||². Since c=a+b, this implies ||e||²=0 and d=0.

Taking m=2^r gives log|G|=Θ(r²), and S density α at least exp(−O(r)): the base overhead is (m/B)^(2r)=8^(−2r), and the three norm penalties each have logarithm O(r+log r). As S is corner-free, its normalized corner count is α/|G|. For every fixed C, this is o(α^C) as r grows, since |G| grows as exp(Θ(r²)). This does not refute the official exponent 1/600. It refutes a polynomial comparison for full arbitrary arithmetic supports, so a density iteration must maintain additive regularity or use a quasipolynomial ambient estimate.

For odd-order G there is a useful separate positive reduction for this full support: along any fixed diagonal x−y, if p,p+(d,d),p+2(d,d) all belong to S with d≠0, then p is base of an ambient corner with increment 2d. The last pair supplies both shifted individual coordinates and the middle pair supplies the shifted color x+y+2d. This breaks down in exponent two because 2d=0 and applies only to full S, not arbitrary A.
