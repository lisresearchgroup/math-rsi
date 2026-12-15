# Five larger graphs of diameter six

On 28–29 November 2026, MathRSI constructed larger graphs for five degree–diameter pairs. The largest gain was **120 vertices at degree 12**. All five orders still exceed the corresponding entries in the Comellas table retrieved on **6 December 2026**, last updated on 5 December. For each graph, the maximum degree is the degree shown and the diameter is exactly six. [Comellas table](https://web.mat.upc.edu/francesc.comellas/delta-d/table_degree_diameter.html)

| Maximum degree | Table on 6 Dec | Our vertices | Gain | Edges | Independent distances | Lean import |
| ---: | ---: | ---: | ---: | ---: | --- | --- |
| 8 | 40,637 | **40,640** | +3 | 162,560 | [All roots](8-distance.txt) | [40,640](8-lean-import.txt) |
| 9 | 77,418 | **77,458** | +40 | 348,561 | [All roots](9-distance.txt) | [77,458](9-lean-import.txt) |
| 10 | 137,234 | **137,235** | +1 | 686,175 | [All roots](10-distance.txt) | [137,235](10-lean-import.txt) |
| 12 | 364,272 | **364,392** | +120 | 2,186,352 | [All roots](12-distance.txt) | [364,392](12-lean-import.txt) |
| 15 | 1,428,361 | **1,428,363** | +2 | 10,692,046 | [Affected pairs and new vertices](15-distance.txt) | [1,428,363](15-lean-import.txt) |

## How the graphs grew

**A change that worked at degrees 10 and 8.** Each source contains a set of widely separated lines in a generalized hexagon. Most of those lines had already been expanded into cliques. At degree 10 we used the last untouched line. One of its original incidences and four edges between cliques supplied the ten neighbors of the new vertex. This put the new vertex within six steps of everyone, but 276 old pairs were still too far apart. Reassigning which vertices carried the original incidences in 313 cliques repaired those pairs. At degree 8 the same idea first admitted one new vertex and then two. Fitting a third required 15 short routes where the fixed positions could supply at most 14. Swapping seven pairs of cliques between geometric positions and changing the incidence assignments in 177 cliques supplied the missing routes. [Degree 10 recipe](../../reproduce/diameter_six/10/) · [Degree 8 recipe](../../reproduce/diameter_six/8/)

**Larger gains from coordinated changes.** At degree 9 the published construction expanded 504 of 513 mutually opposite lines of the generalized hexagon. We expanded 512, adding five vertices per extra line. A group of order 512 prescribed the connections between cliques. Its labels and the original incidences retained by each clique had to work together. At degree 12 we enlarged 120 eight-vertex cliques into nine-vertex cliques. Moving classes of cliques among the available geometric positions and choosing the original incidences at the same time made it possible to enlarge all 120 in one graph. [Degree 9 recipe](../../reproduce/diameter_six/9/) · [Degree 12 recipe](../../reproduce/diameter_six/12/)

**Two local insertions at degree 15.** The source consists of four geometric cores and a network joining them. Two source vertices each had 13 neighbors with spare degree. At each site a new vertex used those neighbors, while one removed edge and additional connections restored the routes disrupted by the insertion. The joint recipe removes two edges and adds 32. The two new vertices end up at distance exactly six from one another. [34 edits](../../reproduce/diameter_six/15/TAIL1418397.recipe.tsv) · [Independent edge check and six-step path](15-edge-replay.txt)

## Evidence and provenance

The first four graphs are regular. An independent verifier took each final edge list and checked every vertex as a starting point. For the degree-15 graph, a separate check covered all 1,020,106,858,980 distinct pairs in the **source**. Any old path of length at most six that uses a removed edge has an endpoint within distance two of an endpoint of that edge. The verifier rechecked all 844 such possible starting vertices in the final graph, then checked both new vertices against every vertex. Together these cover all 1,020,109,715,703 distinct pairs in the **final graph**. The five final Lean theorems were independently imported. Their recorded axioms, including native evaluation, are shown in the table above. [Source verification](15-source-distances.json) · [Rebuild and verification instructions](../../reproduce/diameter_six/README.md)

The research used the local November 27–29 MathRSI Degree–Diameter workflow. Astra led the search and Kimi K3.1 Pro reviewed route choices. The separately requested Gemini final reviews remained pending when the run closed. The table compares explicit constructions on the stated date. It establishes lower bounds for the five parameter pairs.

The degree-8, 10 and 12 recipes use the published adjacency files in Dharunish Yugeswardeenoo’s data release. The degree-9 source is his 77,418-vertex graph hosted by Comellas. The degree-15 recipe uses the published 1,428,361-vertex source built from Rishabh Rajiv’s four-core construction. [Degree 8, 10 and 12 sources](https://doi.org/10.5281/zenodo.24478282) · [Degree 9 source](https://web.mat.upc.edu/francesc.comellas/delta-d/desc_g/adjacencies/adjD6/deg9_diam6_n77418_adjlist.txt) · [Degree 15 source](https://zenodo.org/records/23691325)
