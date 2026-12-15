"""Replay the edge additions for the 42,438- or 191,664-vertex graph."""
import argparse
import json
import lzma
from pathlib import Path


def extend(order, source, output):
    recipe = json.loads(Path(__file__).with_name(f"{order}.json").read_text())
    old_n, old_m = (42433, 246309) if order == 42438 else (191656, 1046446)
    with (lzma.open(source, "rt") if source.suffix == ".xz" else source.open()) as rows:
        if order == 42438:
            if tuple(map(int, next(rows).split())) != (old_n, old_m):
                raise ValueError("Expected the 42,433-vertex edge list")
            edges = {tuple(map(int, row.split())) for row in rows}
        else:
            # Public degree-11 input gives a vertex ID followed by its neighbors.
            edges = set()
            for line in rows:
                u, *neighbors = map(int, line.split())
                edges.update((u, v) for v in neighbors if v > u)
    if len(edges) != old_m or any(not 0 <= u < v < old_n for u, v in edges):
        raise ValueError("Wrong base graph size or vertex labels")
    edges.update(map(tuple, recipe["add"]))
    degree = [0] * order
    for u, v in edges:
        if not 0 <= u < v < order:
            raise ValueError((u, v))
        degree[u] += 1
        degree[v] += 1
    if len(edges) != recipe["edges"] or max(degree) != recipe["maximum_degree"]:
        raise ValueError("Wrong edge count or maximum degree")
    with output.open("x") as out:
        print(order, len(edges), file=out)
        for u, v in sorted(edges):
            print(u, v, file=out)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("order", type=int, choices=(42438, 191664))
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    extend(args.order, args.source, args.output)
