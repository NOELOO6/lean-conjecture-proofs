"""Recombine the numerical sieve at 10^16 from its actual prime-indexed inputs."""
import argparse,json
from bisect import bisect_right
from math import isqrt,prod
from pathlib import Path
from itertools import combinations

def primes(y):
    f=bytearray(b'\x01')*(y+1);f[:2]=b'\0\0'
    for p in range(2,isqrt(y)+1):
        if f[p]:f[p*p::p]=b'\0'*((y-p*p)//p+1)
    return [i for i,b in enumerate(f) if b]

def read_rows(p):
    return [tuple(map(int,l.split())) for l in p.read_text().splitlines() if l.strip()]

def audit(directory,upper,header):
    X=10**16-1;y=861772;ps=primes(y);r=isqrt(X)
    fields=list(map(int,header.read_text().splitlines()[0].split()))
    if len(fields)==6:
        limit,piy,pir,querysum,_,width=fields
        assert limit==X//(y+1) and width==122880
    else:
        piy,pir,querysum=fields
    assert piy==len(ps) and r==99999999
    first=bisect_right(ps,37);small=ps[:first]
    base=sum((-1)**k*(X//prod(subset)) for k in range(first+1) for subset in combinations(small,k))
    bits=[]
    for p in sorted(directory.rglob('lower-shard-*.txt')):
        for line in p.read_text().splitlines():
            lo,hi,n,subtotal,digest=line.split();lo,hi,n,subtotal=map(int,(lo,hi,n,subtotal))
            assert len(digest)==64 and int(digest,16)>0
            name='lower-'+str(lo)+'-'+str(hi)
            ans=read_rows(p.parent/(name+'.answers'));qs=read_rows(p.parent/(name+'.queries'))
            assert len(qs)==len(ans)==hi-lo
            assert qs==[(X//ps[i],ps[i-1]) for i in range(lo,hi)]
            assert all((x,prev)==q and (ref<n or ref==2**32-1) and 0<v<=x for (x,prev,ref,v),q in zip(ans,qs))
            assert sum(a[3] for a in ans)==subtotal
            bits.append((lo,hi,subtotal))
    bits.sort()
    assert len(bits)==79 and bits[0][0]==first and all(a[1]==b[0] for a,b in zip(bits,bits[1:]))
    upper_rows=[tuple(map(int,l.split())) for l in upper.read_text().splitlines()[1:]]
    keys=list(reversed(range(bits[-1][1],len(ps))))
    assert len(upper_rows)==len(keys)
    for (q,i,stop,rank,loss),j in zip(upper_rows,keys):
        assert q==ps[j] and i==j and stop==X//q+1 and loss==1+rank-i and X<q**3
    assert ps[bits[-1][1]-1]**3<=X
    lower_loss=sum(v for _,_,v in bits);upper_loss=sum(row[-1] for row in upper_rows)
    ratio=base-lower_loss-upper_loss
    pair=querysum+piy*(piy-1)//2-pir*(pir-1)//2
    val=ratio+piy-1-pair
    return dict(bound=X,wheel_survivors=base,lower_queries=bits[-1][1]-first,lower_loss=lower_loss,
        upper_queries=len(keys),upper_loss=upper_loss,rough_count=ratio,y=y,primes_at_y=piy,
        primes_at_sqrt=pir,semiprime_rank_sum=querysum,semiprime_correction=pair,prime_count=val)
if __name__=='__main__':
    a=argparse.ArgumentParser(description=__doc__);a.add_argument('lower',type=Path);a.add_argument('upper',type=Path);a.add_argument('header',type=Path)
    p=a.parse_args();print(json.dumps(audit(p.lower,p.upper,p.header),indent=2))
