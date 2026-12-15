"""Rebuild one of the five small graphs from the bundled construction inputs."""

import argparse
import json
from pathlib import Path

import affine
import fano
import polarity
import spread

INPUTS = Path(__file__).resolve().with_name("inputs")


def read_recipe(name):
    return json.loads((INPUTS / name).read_text())


def construct(order):
    if order == 731:
        return fano.graph731(read_recipe("fano731.json"))
    if order == 813:
        return polarity.graph813()
    if order == 991:
        return affine.graph(read_recipe("affine991.json"))
    if order == 1786:
        recipe = read_recipe("spread1786.json")
        return spread.materialize(recipe["selected"], recipe["cross_layer_edges"])
    if order == 3784:
        recipe = read_recipe("RECIPE_3784.json")
        rows = (INPUTS / "PUBLIC3783.adj").read_text().splitlines()
        adj = [set() for _ in range(order)]
        for i, row in enumerate(rows):
            u, *neighbors = map(int, row.split())
            if u != i:
                raise ValueError("Unexpected vertex label")
            adj[u].update(neighbors)
        for u, v in recipe["remove"]:
            adj[u].remove(v)
            adj[v].remove(u)
        for u, v in recipe["add"]:
            adj[u].add(v)
            adj[v].add(u)
        return adj
    raise ValueError(f"Unknown order {order}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("order", type=int, choices=(731, 813, 991, 1786, 3784))
    parser.add_argument("output", type=Path, help="New file for the edge list")
    args = parser.parse_args()
    graph = construct(args.order)
    if len(graph) != args.order:
        raise ValueError(f"Constructor returned {len(graph)} vertices")
    edges = sum(map(len, graph)) // 2
    with args.output.open("x", encoding="ascii", newline="\n") as stream:
        print(len(graph), edges, file=stream)
        for u, neighbors in enumerate(graph):
            for v in sorted(neighbors):
                if u < v:
                    print(u, v, file=stream)
    print(f"Wrote {len(graph):,} vertices and {edges:,} edges to {args.output}")


if __name__ == "__main__":
    main()
