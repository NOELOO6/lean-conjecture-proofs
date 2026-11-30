from math import gcd
from itertools import chain
from pathlib import Path
import json,sys

def cf(a,b):
    qs=[]
    while b:
        q,r=divmod(a,b);qs.append(q);a,b=b,r
    return qs

def polynomial(x,y,z):
    second=z-2*y+x
    if second<0 or second%2:return None
    c=second//2;b=y-x-c
    return (x,b,c) if b>=0 else None

def qpolys(seq):
    if len({len(x) for x in seq})!=1:return None
    qs=[polynomial(*xyz) for xyz in zip(*seq)]
    if any(q is None for q in qs):return None
    return qs

def predicted(qs,t):return [a+b*t+c*t*t for a,b,c in qs]

def find(M,r,n_min,margin):
    n0=r+max(0,(n_min-r+M-1)//M)*M
    # Search fractions with small reduced denominator first, and prefer short proofs.
    slopes=sorted(range(M+1),key=lambda a:(M//gcd(a,M),a));out=[]
    for a in slopes:
        approx=a*n0//M
        for b in range(max(1,approx-margin),min(n0,approx+margin)+1):
            ns=n0;k=b
            if gcd(ns,k)!=1:continue
            s=cf(ns,k);v=cf(ns*ns,k*k)
            if len(v)!=2*len(s):continue
            small=[s];sqr=[v]
            for t in (1,2):
                n=ns+t*M;k=b+t*a
                if gcd(n,k)!=1:break
                small.append(cf(n,k));sqr.append(cf(n*n,k*k))
            if len(small)<3:continue
            sm=qpolys(small);sq=qpolys(sqr)
            if sm is None or sq is None:continue
            degree=max(sum(2 if c else int(b1>0) for _,b1,c in ps) for ps in (sm,sq))
            if degree>2:continue
            # Replay the two continuants as integer polynomial identities at three values.
            def rebuild(qs):
                A,B=1,0
                for q in reversed(qs):A,B=q*A+B,A
                return A,B
            if any(rebuild(predicted(ps,t))!=((ns+t*M)**power,(b+t*a)**power) for t in (0,1,2) for ps,power in ((sm,1),(sq,2))):continue
            return dict(M=M,r=r,n0=n0,a=a,b=b,sm=sm,sq=sq)
    return None

if __name__=='__main__':
    M=int(sys.argv[1]);kind=sys.argv[2];start=int(sys.argv[3]);margin=int(sys.argv[4]);res={'H1':lambda r:r%8==2,'H2':lambda r:r%32 in (6,30),'all':lambda r:r%4==2}[kind];targets=[r for r in range(M) if res(r)];d={};
    for r in targets:
        item=find(M,r,start,margin)
        if item:d[r]=item
    Path(f'{kind}-{M}-{start}-{margin}.json').write_text(json.dumps(d));print(M,kind,'covered',len(d),'/',len(targets),'missing',[r for r in targets if r not in d][:50],flush=True)
