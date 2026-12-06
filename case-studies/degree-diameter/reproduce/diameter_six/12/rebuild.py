"""Rebuild the 364392-vertex graph from the published adjacency and the three TSVs."""
import argparse
import lzma
from collections import defaultdict
from pathlib import Path

OLD=364272
NEW=364392
HERE=Path(__file__).resolve().parent

def read_rows(path):
    opener=lzma.open if path.suffix=='.xz' else open
    with opener(path,'rt') as f:
        for line in f:
            if line.strip() and not line.startswith('#'):
                yield list(map(int,line.split()))

def build(source,destination):
    clusters={}
    roles={}
    split=defaultdict(set)
    extra=defaultdict(set)
    centers=set()
    flags=set()
    def add(a,b):
        assert a!=b and b not in extra[a] and a not in extra[b]
        extra[a].add(b);extra[b].add(a)
    for r,t,center,*ports in read_rows(HERE/'PORTS.tsv'):
        assert (r,t) not in clusters and center not in centers
        centers.add(center)
        group=[center]
        for v,arm in zip(ports[::2],ports[1::2],strict=True):
            assert v not in flags and arm not in split[center]
            flags.add(v);group.append(v)
            split[center].add(arm);split[arm].add(center)
            add(v,arm)
        clusters[r,t]=group
        for j,v in enumerate(group):
            roles[r,j,t]=v
            for u in group[:j]:add(v,u)
    assert len(clusters)==1320 and len(flags)==10080 and not flags&centers
    old_flags={v for v in flags if v<OLD}
    assert len(old_flags)==9960
    law=list(read_rows(HERE/'GROUP.tsv'))
    for r,a,s,b,d in read_rows(HERE/'OUTER.tsv'):
        for t,row in enumerate(law):add(roles[r,a,t],roles[s,b,row[d]])
    # Undo every original point-line subdivision, except where the final recipe
    # subdivides the same incidence again. All old clique and outer edges touch
    # an old flag and will be replaced during the second pass.
    restored=0
    for v,*neighbors in read_rows(source):
        if v in old_flags:
            center,=(u for u in neighbors if u in centers)
            point,=(u for u in neighbors if u not in old_flags and u not in centers)
            if point not in split[center]:add(center,point)
            restored+=1
    assert restored==9960
    edges=0
    with destination.open('w') as out:
        def emit(u,neighbors):
            nonlocal edges
            assert len(neighbors)==12 and len(set(neighbors))==12 and u not in neighbors
            for v in sorted(neighbors):
                if u<v:
                    print(u,v,file=out);edges+=1
        for index,row in enumerate(read_rows(source)):
            u,*neighbors=row;assert u==index
            kept=[] if u in old_flags else [v for v in neighbors if v not in old_flags and v not in split.get(u,())]
            emit(u,[*kept,*extra.get(u,())])
        assert index+1==OLD
        for u in range(OLD,NEW):emit(u,extra[u])
    assert edges==2186352
    print(f'vertices {NEW} edges {edges} minimum_degree 12 maximum_degree 12')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('public_adjacency',type=Path)
    parser.add_argument('output_edges',type=Path)
    args=parser.parse_args()
    build(args.public_adjacency,args.output_edges)
