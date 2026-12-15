# Twelve later degree–diameter constructions

[Preprint, Appendix F](../paper/main.pdf) · [Dated comparisons (CSV)](results.csv) · [Comellas table and history](https://web.mat.upc.edu/francesc.comellas/delta-d/table_degree_diameter.html)

Nine of the graphs below appear in the table history on **8 December 2026**. The other three extend the November catalog or a later published graph. All gains are in vertices and refer to the table observed on the indicated day, before inclusion of our results. Some entries have since increased.

| (Δ,D) | Compared in 2026 | Previous | Our graph | Gain | Listed 8 Dec. |
|---|---|---:|---:|---:|:---:|
| (11,3) | 8 Dec. | 715 | [731](graphs/graph_11_3_731.edges) | +16 | Yes |
| (12,3) | 8 Dec. | 810 | [813](graphs/graph_12_3_813.edges) | +3 | Yes |
| (13,3) | 8 Dec. | 975 | [991](graphs/graph_13_3_991.edges) | +16 | Yes |
| (9,4) | 8 Dec. | 1,781 | [1,786](graphs/graph_9_4_1786.edges) | +5 | Yes |
| (11,4) | 9 Dec. | 3,783 | [3,784](graphs/graph_11_4_3784.edges) | +1 | No |
| (12,5) | 22 Nov. | 42,352 | [42,438](reproduce/42438.json) | +86 | No |
| (8,6) | 8 Dec. | 40,637 | 40,640 | +3 | Yes |
| (9,6) | 8 Dec. | 77,418 | 77,458 | +40 | Yes |
| (10,6) | 8 Dec. | 137,234 | 137,235 | +1 | Yes |
| (11,6) | 28 Nov. | 191,656 | [191,664](reproduce/191664.json) | +8 | No |
| (12,6) | 8 Dec. | 364,272 | 364,392 | +120 | Yes |
| (15,6) | 8 Dec. | 1,428,361 | 1,428,363 | +2 | Yes |

## Five graphs of diameter three or four

The [five edge lists](graphs/) use zero-based labels. The first row gives the vertex and edge counts. Each later row is one undirected edge with the smaller endpoint first. From this directory, use Python 3.10+ and a new filename for each output.

```sh
python3 reproduce/small/rebuild.py 3784 rebuilt.edges
python3 reproduce/small/verify.py 3784 rebuilt.edges
python3 reproduce/small/verify.py
```

The last command independently checks all five supplied graphs from every starting vertex. The [saved distance reports and Lean import logs](evidence/small/) describe the individual results. The logs record previous checks and their axioms. This directory does not contain the Lean build tree.

* **731 and 813.** Start with [Delorme's 585-vertex graph](https://web.mat.upc.edu/francesc.comellas/delta-d/desc_g/desc_g3.html#93). Rebuild the branches near a root using shared hubs and projective planes of orders two and three, respectively. See [Gómez's related construction](https://doi.org/10.1002/net.20254), the [731 generator](reproduce/small/fano.py) and the [813 generator](reproduce/small/polarity.py).
* **991.** Take the 36-vertex controller from [Rajiv's 2,304-vertex construction](https://web.mat.upc.edu/francesc.comellas/delta-d/desc_g/desc_g3.html#163). Give each vertex 27 points over the field of order three, duplicate 19 neighborhoods and add 334 edges. [Affine maps and edge choices](reproduce/small/inputs/affine991.json). [Comellas extended this graph to 1,006 vertices](https://web.mat.upc.edu/francesc.comellas/delta-d/desc_g/desc_g3.html#133).
* **1,786.** Select 86 points on 50 spread lines of the [1,700-vertex graph](https://raw.githubusercontent.com/elder-plinius/V3R1T4S/main/known-knowns/biggest-graphs/graphs/G_9_4_n1700.edges). At each point replace two edges by a new vertex adjacent to their four endpoints. Then connect the inserted vertices according to the [recipe](reproduce/small/inputs/spread1786.json).
* **3,784.** Starting with [Yugeswardeenoo's 3,783-vertex graph](https://zenodo.org/records/24894895/files/deg11_diam4_n3783.txt), remove 93 edges and add 76, including 11 incident to the new vertex. Two pairs competed for its last edge in a trial insertion. Reassigning old edges provided four-step paths for both without using that vertex. [Edge changes](reproduce/small/inputs/RECIPE_3784.json) · [Independent check](evidence/small/3784-distances.json).

## Extending two larger graphs

From this directory, the first command reads the 42,433-vertex graph already in the full MathRSI checkout. For the second download the [191,656-vertex source](https://zenodo.org/records/24593415/files/deg11_diam6_n191656.txt.xz) into this directory.

```sh
python3 reproduce/extend.py 42438 ../../../plugins/degree-diameter/archive/dd-latest-two-parameters-20261116/graphs/graph_d12_D5_n42433.edges 42438.edges
python3 reproduce/extend.py 191664 deg11_diam6_n191656.txt.xz 191664.edges
```

Both recipes retain all source edges. The script checks order, edge count and maximum degree. It does not recompute distances.

* **42,438.** Each of five new vertices adds twelve edges. Each insertion was checked from its new vertex against the entire graph at that step. Old distances inherit the [42,433-vertex result](../../../plugins/degree-diameter/archive/dd-latest-two-parameters-20261116/README.txt). This extends the paper's original construction by five vertices. No complete Lean proof is claimed for this extension.
* **191,664.** The [196 added edges](reproduce/191664.json) include eight new vertices and shortcuts. The last six vertices each attach to a neighbor within two steps of vertex 124777. Thus each can reach the others in at most six steps. A separate [all-roots check](evidence/191664-distances.json) covers all vertex pairs. [Lean import](evidence/191664-lean-import.txt).

## Five more graphs of diameter six

Use the [five deterministic constructors and input links](../reproduce/diameter_six/README.md). The [verification notes](../evidence/diameter_six/README.md) explain the clique changes, the degree-15 repair and the scope of the distance and Lean checks for each graph.
