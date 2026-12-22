# Route report

Plain partial coloring incurs O(√k) per global stage and pays repeatedly when a row stalls. Exact constraint subspaces can block selected coordinates, so uniform row shrinkage cannot be assumed. See the parallel work directories for these attempts.

The selected route uses row support scales and a global column-load potential. A compact maximization produces a cube endpoint or a new row barrier. The decisive direction estimate factors the Hessian into two matrices controlled by Frobenius norms. See PROOF_DRAFT.md for the proof being formalized.

entropy_math owns the Frobenius estimate, potential_math scalar calculus, and walk_math the compact phase. Root owns the weighted factorization and rounding invariants. These are native same-family roles. Cross-family A/B/C checkpoints are unavailable under the benchmark restrictions.
