# A same-shift criterion for rounding near-full fibers

For each retained sum color \(s\) choose a coset \(B_s=a_s+H_s\) and suppose the original fiber \(X_s\) is a subset of \(B_s\). Put \(e_s=|B_s\setminus X_s|\). If
\[
 e_r+2e_s< |H_r\cap H_s|
 \quad\text{for every distinct retained pair }(r,s)
                  \text{ with }s-r\in H_s ,
\]
then saturation to the sets \(B_s\) preserves corner-freeness.

A hypothetical corner in the rounded set has base color \(r\), common arm color \(s\), and step \(s-r\ne0\) belonging to \(H_s\), because its arm first coordinates lie in one \(H_s\)-coset. Translate all its first coordinates by \(h\) and all its second coordinates by \(-h\), for \(h\in H_r\cap H_s\). The colors, step and memberships in the three rounded fibers persist. At most \(e_r\) values of \(h\) put the base first coordinate in a hole. Each arm excludes at most \(e_s\) values. The displayed bound leaves a genuine corner in the unrounded set.

If \(H_s=H\) for all retained colors, the criterion follows when every fiber has relative density greater than \(2/3\) in its chosen coset. More generally, if
\([H_r:H_r\cap H_s],[H_s:H_r\cap H_s]\le J\) for all pairs to which the test applies, relative densities greater than \(1-1/(3J)\) suffice. In a vector group with all \(H_s\) of codimension at most \(t\), one can take \(J=p^t\). The [exact affine-fiber bound](AffineFibers.md) applies after such rounding.

A constant-density thinning can also eliminate near-full structure in all large cosets. For fixed \(\tau\in(0,1)\), retain points with a fixed probability \(q\le\tau/2\). In a prescribed coset of size \(l\), the number surviving is stochastically dominated by \(\operatorname{Bin}(l,q)\); the probability that at least \(\tau l\) survive is at most \(\exp(-c_\tau l)\) by the binomial Chernoff bound. Count the cosets and fibers as in the [exact thinning argument](ThinningObstruction.md). After constant density loss all cosets of size above \(O_\tau((\log |G|)^2)\) have relative occupancy below \(\tau\). Thus near-full rounding is compatible with local structure that has already been obtained, while a universal large near-full piece selection at small loss remains as strong as a quantitative threshold.
