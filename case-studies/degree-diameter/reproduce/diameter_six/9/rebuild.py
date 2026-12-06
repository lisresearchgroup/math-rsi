"""Rebuild the 77,458-vertex graph from the public H(8) construction and PORTS.tsv."""
import argparse
import gzip
import lzma
from itertools import combinations
from pathlib import Path

CORE = 74898
PATTERN = ((0,1),(1,2),(2,3),(3,4),(4,0),(0,2),(1,3),(4,4))
WEIGHTS = (259,47,181,323,444,335,456,288)


def build(source, ports, dest):
    reader = lzma.open if source.suffix == '.xz' else gzip.open if source.suffix == '.gz' else open
    graph = [set() for _ in range(CORE + 5*512)]
    def join(a,b):
        assert a != b and b not in graph[a] and a not in graph[b]
        graph[a].add(b);graph[b].add(a)
    source_rows = 0
    with reader(source, 'rt') as handle:
        for line in handle:
            if not line.strip() or line.startswith('#'): continue
            v,*neighbors = map(int,line.split());source_rows += 1
            if v < CORE:
                for u in neighbors:
                    if v < u < CORE:join(v,u)
            else:
                a,b = [u for u in neighbors if u < CORE]
                join(a,b)
    assert source_rows==77418 and all(len(r)==9 for r in graph[:CORE])
    with ports.open() as table:
        next(table)
        for expected,line in enumerate(table):
            g,center,*native = map(int,line.split());assert g==expected and len(native)==5
            flags = [CORE+5*g+r for r in range(5)]
            for flag,p in zip(flags,native):
                graph[center].remove(p);graph[p].remove(center)
                join(flag,center);join(flag,p)
            for a,b in combinations(flags,2):join(a,b)
    for g in range(512):
        x,y = g%64,g//64
        for (a,b),w in zip(PATTERN,WEIGHTS):
            u,v = w%64,w//64
            h = (x+(1+8*y)*u)%64 + 64*((y+v)%8)
            if a==b and g>h: continue
            join(CORE+g*5+a,CORE+h*5+b)
    assert all(len(r)==9 for r in graph)
    with dest.open('w') as out:
        for a,neighbors in enumerate(graph):
            for b in sorted(neighbors):
                if a<b:print(a,b,file=out)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('public_source',type=Path);parser.add_argument('output_edges',type=Path)
    parser.add_argument('--ports',type=Path,default=Path(__file__).with_name('PORTS.tsv'))
    args=parser.parse_args();build(args.public_source,args.ports,args.output_edges)
