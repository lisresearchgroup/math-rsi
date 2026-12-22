# Sampling and full-agreement transfer

The normative task is /app/Task/Basic.lean. This scoped workspace owns two self-contained Lean helpers. The proof route and independent review are in ROUTE_REVIEW.md.

- Sampling.lean supplies no_generic_maximal_family via the packaged sampling inequality.
- FullAgreement.lean supplies full_zoom_agreement_transfer for j-planes and intersections of dimension at least j. It also proves intermediate-dimension and point-in-zoom existence.
- Both sources checked together against the exact official fixed definitions with smaller Mathlib imports. Run cd /app, then python3 /research/sampling/check_slim.py and lake env lean -j1 /research/sampling/Slim.lean. The log reports exactly propext, Classical.choice, and Quot.sound for each. The standalone candidate sources contain scratch axiom audit commands that are dropped when integrating.
- The task-import replay was stopped at root’s request to reserve memory for the authoritative assembled Lake build. The prepared scratch check is ActualImport.lean.
- Root has both interfaces and the independent argument. The final task build and transitive axiom audit remain root’s responsibility.
