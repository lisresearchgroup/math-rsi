# Quantitative near-stationarity of an inherited chart

For a finite role set \(B\), perturb the actual prior by \(1+t1_B\), normalize it on the same physical role window, and compare the resulting chart score. This works for both signs of \(t\).

NearStationaritySet.lean (`NearStationaritySet.lean`) uses the checked full child comparison on the same chart to derive the exact ratio. NearStationarityScalar.lean (`NearStationarityScalar.lean`) applies \(\sum \nu\log f\le\log(\sum\nu f)\) and controls the denominator normalizers by \(\log(1+ts)\le ts\). Its tilted multiplier uses
\[
 1+\big((1+t)^\gamma-1\big)m\ge ((1+t)^\gamma)^m,
 \qquad \log(1+t)\ge t-2t^2\quad(t\ge-1/2).
\]
Testing \(t=\pm\tau\) gives \(p(\Delta/\tau+2\tau)\) for the absolute sum defect under same-chart score comparisons by \(\exp(\Delta)\). NearStationarityRight.lean (`NearStationarityRight.lean`) applies the checked exact swap. The absolute sum on the whole group is at most twice the bound over all sets.

The exported declarations Chart.abs_sum_leftDefect_le and Chart.abs_sum_rightDefect_le use SoftObjective's actual two-role score and the true reference, tilt, and conditioned marginals. They pass the independent import in audit.log (`audit.log`), with only propext, Classical.choice, and Quot.sound. Scalar build (`scalar-check-3.log`) · First role build (`set-check-3.log`) · Second role build (`right-check-2.log`)

