"""Read an edge list independently and measure distances from every vertex."""

import argparse
import csv
from collections import Counter, deque
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def check(filename, record):
    order = int(record["order"])
    with filename.open(encoding="ascii") as stream:
        n, m = map(int, next(stream).split())
        if (n, m) != (order, int(record["edges"])):
            raise ValueError(f"{filename.name}: unexpected order or number of edges")
        adjacency = [set() for _ in range(n)]
        count = 0
        for line in stream:
            u, v = map(int, line.split())
            if not 0 <= u < v < n or v in adjacency[u]:
                raise ValueError(f"{filename.name}: invalid or repeated edge {u} {v}")
            adjacency[u].add(v)
            adjacency[v].add(u)
            count += 1
    maximum_degree = max(map(len, adjacency))
    if count != m or maximum_degree != int(record["maximum_degree"]):
        raise ValueError(f"{filename.name}: edge count or maximum degree differs")

    histogram = Counter()
    for root in range(n):
        distance = [-1] * n
        distance[root] = 0
        queue = deque([root])
        while queue:
            u = queue.popleft()
            for v in adjacency[u]:
                if distance[v] == -1:
                    distance[v] = distance[u] + 1
                    queue.append(v)
        if -1 in distance:
            raise ValueError(f"{filename.name}: disconnected graph")
        histogram.update(distance[root + 1 :])
    diameter = max(histogram)
    if diameter != int(record["diameter"]):
        raise ValueError(f"{filename.name}: measured diameter {diameter}")
    print(
        f"{filename.name}: {n:,} vertices, {m:,} edges, maximum degree "
        f"{maximum_degree}, diameter {diameter}, {sum(histogram.values()):,} distinct pairs"
    )


def main():
    with (ROOT / "results.csv").open() as stream:
        records = {
            r["order"]: r for r in csv.DictReader(stream) if int(r["diameter"]) <= 4
        }
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "order", nargs="?", choices=tuple(records), help="Default: check all five"
    )
    parser.add_argument(
        "edge_file", nargs="?", type=Path, help="Override the supplied graph"
    )
    args = parser.parse_args()
    for key in [args.order] if args.order else records:
        r = records[key]
        filename = f"graph_{r['maximum_degree']}_{r['diameter']}_{r['order']}.edges"
        check(args.edge_file or ROOT / "graphs" / filename, r)


if __name__ == "__main__":
    main()
