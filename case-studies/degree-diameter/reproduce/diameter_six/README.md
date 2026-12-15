# Rebuild the five diameter-six graphs

The numbered directories contain deterministic constructors and the final choices of vertices, incidences and edges. Each input is the specific public adjacency list in the table. The builders preserve its vertex labels. Output is a sorted plain-text edge list with one undirected edge per line, smaller endpoint first.

| Degree | Public input | Output vertices | Edges |
| ---: | --- | ---: | ---: |
| 8 | [deg8_diam6_n40637.txt.xz](https://zenodo.org/api/records/24478282/files/deg8_diam6_n40637.txt.xz/content) | 40,640 | 162,560 |
| 9 | [deg9_diam6_n77418_adjlist.txt](https://web.mat.upc.edu/francesc.comellas/delta-d/desc_g/adjacencies/adjD6/deg9_diam6_n77418_adjlist.txt) | 77,458 | 348,561 |
| 10 | [deg10_diam6_n137234.txt.xz](https://zenodo.org/api/records/24478282/files/deg10_diam6_n137234.txt.xz/content) | 137,235 | 686,175 |
| 12 | [deg12_diam6_n364272.txt.xz](https://zenodo.org/api/records/24478282/files/deg12_diam6_n364272.txt.xz/content) | 364,392 | 2,186,352 |
| 15 | [deg15_diam6_n1428361.txt.xz](https://zenodo.org/api/records/23691325/files/deg15_diam6_n1428361.txt.xz/content) | 1,428,363 | 10,692,046 |

Use Python 3.10 or later. Degree 15 also requires a C++20 compiler available as `c++`. From this directory, with the listed input downloaded locally, run one of the following commands. Each writes a new file.

```sh
python3 reproduce.py 8  deg8_diam6_n40637.txt.xz          graph40640.edges
python3 reproduce.py 9  deg9_diam6_n77418_adjlist.txt     graph77458.edges
python3 reproduce.py 10 deg10_diam6_n137234.txt.xz        graph137235.edges
python3 reproduce.py 12 deg12_diam6_n364272.txt.xz        graph364392.edges
python3 reproduce.py 15 deg15_diam6_n1428361.txt.xz       graph1428363.edges
```

## Independent distance checks

For degrees 8, 9, 10 and 12 the supplied C++ verifier propagates reachable sets for 512 starting vertices at a time. Build on x86-64 with AVX-512F. Pass the edge list, its order, and a half-open range of starting vertices. To check the whole graph, use zero and the order as the bounds. The output gives the degree range and reports a pair at distance exactly six.

```sh
c++ -O3 -march=native -std=c++20 verify_up_to_degree12.cpp -o check6
./check6 graph40640.edges 40640 0 40640
```

Degree 15 has a separate source check and a final graph check. The first reconstructs the source geometry and checks its exceptional pairs. The second independently compares the supplied edge list to the edits, checks the old vertices whose six-step paths may be affected and checks both new vertices. On Linux with AVX-512F and a C++20 compiler, from this directory run the following. The source check writes its tables and logs to a new directory.

```sh
xz -dc deg15_diam6_n1428361.txt.xz > source1428361.txt
bash 15/source_check/check_source.sh source1428361.txt degree15-source-check
c++ -O3 -march=native -std=c++20 15/verify_final.cpp -o check15
./check15 source1428361.txt 15/TAIL1418397.recipe.tsv < graph1428363.edges
```

The results page contains the independent distance outputs and the final Lean import receipts from the research run. [Results and evidence](../../evidence/diameter_six/README.md)
