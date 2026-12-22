# Finite dictionary for adaptive color-coset deficits

Let C⊂F_p^d have density β>0, and suppose that each color s in a subset D⊂C has a subspace H_s of codimension at most t with
|C∩(s+H_s)|/|H_s| ≤ (1−ε)β.
Define Λ={nontrivial χ: |FT(1_C/β)(χ)| ≥ ε/(2p^t)}. Parseval gives |Λ|≤4 p^(2t)/(ε²β). For each s put L_s=span(Λ∩H_s^⊥), K_s=L_s^⊥. The omitted modes number at most p^t and each is below ε/(2p^t); hence the density of C in s+K_s is at most (1−ε/2)β. In particular L_s is nontrivial and K_s contains H_s.

There are at most (1+|Λ|)^t possible K_s, because each L_s has a basis of at most t elements of Λ. Pigeonhole once by K_s and then by the K_s coset containing s. This preserves a fraction at least p^(−t)(1+|Λ|)^(−t) of D, in one common K-coset whose density in C is deficient. If each color's A-fiber has already been restricted to one coset of H_s, a further pigeonhole by its x-class modulo K costs at most p^t. The y-class then follows from the color class. Thus a family of personal color defects selects a compatible local cell, with loss polynomial on the logarithmic scale even though the individual subspaces vary.

This is a replacement for synchronizing all H_s by their full coordinate descriptions. Its limitation is iterative: a new palette after pruning can have log inverse density multiplied by O(t), and repeating up to t times need not leave a polynomial logarithmic budget. The selection itself does not guarantee that the new palette has relative Perron radius large or that the conditional entropy gain is positive.
