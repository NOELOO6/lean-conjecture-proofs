# Exploratory search for A297475. Peeling odd prime powers in
# decreasing order enumerates every inverse without duplicates.
from math import prod
from random import Random
from flint import fmpz
from sympy import divisors
from collections import Counter
def inv(k):
    opts=sorted((int(d)+1 for d in divisors(k) if not d%2 and fmpz(int(d)+1).is_prime()),reverse=True)
    from math import gcd
    cap=[k&-k]*(len(opts)+1)
    for i in reversed(range(len(opts))):
        p=opts[i];c=p-1
        while not k%(c*p):c*=p
        cap[i]=gcd(k,cap[i+1]*c)
    def go(j,r,x):
        if r==1:
            yield x
            yield 2*x
            return
        if r%2:return
        if r&(r-1)==0:yield x*2*r
        for i in range(j,len(opts)):
            if cap[i]%r:return
            p=opts[i]
            if r%(p-1):continue
            t,w=r//(p-1),p*x
            while True:
                yield from go(i+1,t,w)
                if t%p:break
                t//=p;w*=p
    yield from go(0,k,1)
def check(m,k):
    a=[]
    for x in inv(k):
        if not m<=x<=2*m or (x%2 and x!=m):return None
        a.append(x)
    assert m in a and 2*m in a
    return sorted(a)
for k,count in [(8,5),(128,9),(368,5),(416,5)]:
    A=sorted(inv(k))
    assert len(A)==count and check(A[0],k)==A
import sys
rng=Random(20261202)
seen=set(); counts=Counter();res=Counter()
for i in range(int(sys.argv[1])):
    f={3:rng.choice((0,1,1,1,2,3)),5:rng.choice((0,1,1,1,2,3)),7:rng.choice((0,0,1,2)),17:rng.choice((0,0,1))}
    for j in range(rng.choice((1,1,2))):
        p=rng.randrange(100,2000000)|1
        while not fmpz(p).is_prime():p+=2
        f[p]=rng.choice((1,1,2))
    m=prod(p**e for p,e in f.items())
    k=prod((p-1)*p**(e-1) for p,e in f.items() if e)
    if k<=3950000000 or k>2**61 or m in seen:continue
    seen.add(m)
    a=check(m,k)
    if a is None:continue
    n=len(a);counts[n]+=1
    if n>2:
        if n%2==0 or (not m%5 and n%4!=1):
            print('WITNESS',k,m,a,flush=True);break
        res[(m%3==0, any(x%9==0 for x in a),m%9==0)]+=1
print(len(seen),counts,res)
