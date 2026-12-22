# Official specification

The sole target is `CornersQuasipoly.corners_quasipoly_bound` in /app/Task/Basic.lean. There is one real c > 0, chosen before the group, and for each finite additive commutative group G of cardinal n and each finite set A ⊆ G × G with no x,y,d (d ≠ 0) giving all of (x,y), (x+d,y), (x,y+d), the bound is |A| ≤ n² exp(−c(log n)^(1/600)). Additive groups are inhabited, so n ≥ 1. The n=1 factor is 1.

Inputs are /inbox/instruction.md, /inbox/deadline.txt, the official Lean source, the pinned local Lean/Mathlib library, and independent reasoning. Deadline 2026-12-10 17:31:10.379504 UTC. Submission is the original Lean file with fixed zone, original theorem header and markers preserved, no additional assumptions, and all required helpers in the permitted zone.

Prepare survey found a qualitative corners theorem in the pinned library. Its bundled size threshold is derived from tower-growth regularity. The original quantitative exponent remains a mathematical obligation. See LITERATURE.md for the interfaces.
