#!/usr/bin/python3
"""Standard-library exact verifier for the SOL-C six-zero systems."""
import argparse, json, sys
from math import comb
from pathlib import Path

class Invalid(Exception): pass

def need(ok,msg):
    if not ok: raise Invalid(msg)

def ints(x,label,n=None):
    need(isinstance(x,list),f'{label}: expected list')
    if n is not None: need(len(x)==n,f'{label}: expected length {n}')
    for i,a in enumerate(x): need(type(a) is int,f'{label}[{i}]: expected integer')
    return x

def mat(x,label,n):
    need(isinstance(x,list) and len(x)==n,f'{label}: expected {n} rows')
    for i,row in enumerate(x): ints(row,f'{label}[{i}]',n)
    return x

def K(n):
    return [[sum((-1)**h*4**(a-h)*comb(i,h)*comb(n-i,a-h)
                  for h in range(max(0,a-(n-i)),min(a,i)+1))
             for i in range(n+1)] for a in range(n+1)]

def mm(a,b):
    bt=list(zip(*b))
    return [[sum(x*y for x,y in zip(row,col)) for col in bt] for row in a]

def forced(side,n,i,j):
    if side=='W': return (i==j==n) or (i>=1 and j>=1 and i+j<=6)
    return min(i,j)==1 and max(i,j)<=2

def bind(d,n):
    need(type(d.get('n')) is int and d['n']==n,f'n: expected {n}')
    need(n>=1,'n must be positive')

def verify_certificate(d,n):
    bind(d,n); m=n+1
    u=ints(d.get('u'),'u',m); v=ints(d.get('v'),'v',m); t=mat(d.get('t'),'t',m)
    k=K(n); kt=tk=mm(mm(list(map(list,zip(*k))),t),k)
    p=[[u[i]+u[j]+kt[i][j] for j in range(m)] for i in range(m)]
    q=[[v[i]+v[j]-5**n*t[i][j] for j in range(m)] for i in range(m)]
    mu=[comb(n,i)*4**i for i in range(m)]
    r=2*sum((u[i]+v[i])*mu[i] for i in range(m))
    details={}
    for side,c in [('W',p),('V',q)]:
        checked=0; zeros=0; mn=None
        for i in range(m):
            for j in range(m):
                if forced(side,n,i,j): zeros+=1; continue
                if (i,j)==(0,0): continue
                need(c[i][j]>=0,f'{side} coefficient ({i},{j})={c[i][j]} < 0')
                checked+=1; mn=c[i][j] if mn is None else min(mn,c[i][j])
        details[side]={'checked_cells':checked,'forced_zero_cells':zeros,'minimum_coefficient':mn}
    gap=p[0][0]+q[0][0]-r
    need(gap>0,f'strict gap P00+Q00-R={gap} <= 0')
    return {'status':'INFEASIBLE','n':n,'W':details['W'],'V':details['V'],
            'P00':p[0][0],'Q00':q[0][0],'R':r,'strict_gap':gap,
            'contradiction_gap':2*gap}

def verify_witness(d,n):
    bind(d,n); m=n+1
    den=d.get('denominator'); need(type(den) is int and den>0,'denominator must be positive')
    w=mat(d.get('W'),'W',m); v=mat(d.get('V'),'V',m)
    mu=[comb(n,i)*4**i for i in range(m)]
    details={}
    for side,a in [('W',w),('V',v)]:
        need(a[0][0]==2*den,f'{side}00={a[0][0]}, expected {2*den}')
        mn=None; z=0
        for i in range(m):
            for j in range(m):
                need(a[i][j]>=0,f'{side}({i},{j})={a[i][j]} < 0')
                need(a[i][j]==a[j][i],f'{side} asymmetry at ({i},{j})')
                if forced(side,n,i,j):
                    need(a[i][j]==0,f'{side} forced zero ({i},{j})={a[i][j]}')
                    z+=1
                mn=a[i][j] if mn is None else min(mn,a[i][j])
            need(sum(a[i])==2*mu[i]*den,
                 f'{side} row {i} sum={sum(a[i])}, expected {2*mu[i]*den}')
        details[side]={'checked_cells':m*m,'forced_zero_cells':z,'minimum_numerator':mn}
    need(w[n][n]==0,f'Wnn={w[n][n]}')
    k=K(n); lhs=mm(mm(k,w),list(map(list,zip(*k))))
    for i in range(m):
        for j in range(m):
            need(lhs[i][j]==5**n*v[i][j],
                 f'transform ({i},{j}): {lhs[i][j]} != {5**n*v[i][j]}')
    return {'status':'FEASIBLE','n':n,'denominator':den,'W':details['W'],'V':details['V'],
            'transform_cells':m*m,'Wnn':0}

def verify(path,n=None):
    d=json.loads(Path(path).read_text())
    if n is None: n=d.get('n')
    if not isinstance(n,int): raise Invalid('n missing')
    return verify_certificate(d,n) if 'u' in d else verify_witness(d,n)

def main():
    ap=argparse.ArgumentParser(); ap.add_argument('files',nargs='+'); ap.add_argument('--json-output')
    a=ap.parse_args(); out=[]; bad=0
    for f in a.files:
        try:
            r=verify(f); r['file']=f; out.append(r)
            if r['status']=='INFEASIBLE':
                print(f'PASS n={r["n"]} INFEASIBLE W_cells={r["W"]["checked_cells"]} minP={r["W"]["minimum_coefficient"]} V_cells={r["V"]["checked_cells"]} minQ={r["V"]["minimum_coefficient"]} strict_gap={r["strict_gap"]} contradiction_gap={r["contradiction_gap"]}')
            else:
                print(f'PASS n={r["n"]} FEASIBLE W_cells={r["W"]["checked_cells"]} V_cells={r["V"]["checked_cells"]} transform_cells={r["transform_cells"]} denominator={r["denominator"]} Wnn=0')
        except (Invalid,OSError,ValueError,TypeError,KeyError) as e:
            bad+=1; r={'file':f,'status':'FAIL','first_failure':str(e)}; out.append(r); print(f'FAIL {f}: {e}')
    if a.json_output: Path(a.json_output).write_text(json.dumps(out,indent=2)+'\n')
    return int(bad!=0)
if __name__=='__main__': sys.exit(main())
