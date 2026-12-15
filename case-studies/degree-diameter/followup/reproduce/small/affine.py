"""Build 36 ternary affine layers, duplicate the specified neighborhoods and add the repair edges."""

from itertools import product


def project(x, rows):
    return tuple(sum(a * b for a, b in zip(x, row)) % 3 for row in rows)


def base_graph(recipe):
    points = list(product(range(3), repeat=3))
    rows = [set() for _ in range(27 * recipe["layers"])]
    for a, b, normal_a, normal_b, matrix in recipe["relations"]:
        forward = [matrix[:2], matrix[2:]]
        for i, x in enumerate(points):
            target = project(project(x, normal_a), forward)
            for j, y in enumerate(points):
                if project(y, normal_b) != target:
                    continue
                u, v = 27 * a + i, 27 * b + j
                if u != v:
                    rows[u].add(v)
                    rows[v].add(u)
    return rows


def graph(recipe):
    rows = base_graph(recipe)
    clones = [rows[t].copy() for t in recipe["clone_vertices"]]
    for neighbors in clones:
        index = len(rows)
        rows.append(neighbors)
        for v in neighbors:
            rows[v].add(index)
    for a, b in recipe["repair_edges"]:
        assert a != b and b not in rows[a]
        rows[a].add(b)
        rows[b].add(a)
    return rows
