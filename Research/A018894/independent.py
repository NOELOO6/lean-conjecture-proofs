"""Check whether the proposed integer is a strict sigma/phi record using rational arithmetic.

Enumerate Pareto prefixes only up to the first prime at least sqrt(Q).
Beyond it each exponent is 1. For each retained prefix the largest
admissible support gives the largest possible ratio below the target.
"""
from bisect import bisect_right
from fractions import Fraction
from math import isqrt,prod
from hashlib import sha256
from sys import set_int_max_str_digits
set_int_max_str_digits(0)
def primes(bound):
    flags=bytearray([1])*(bound+1)
    flags[:2]=bytes(2)
    for i in range(2,isqrt(bound)+1):
        if flags[i]:
            flags[i*i::i]=bytes(len(flags[i*i::i]))
    return [i for i in range(bound+1) if flags[i]]
def local(p,e):
    return Fraction(p**(e+1)-1,(p-1)**2*p**(e-1))
exponents={2:17,3:10,5:7,7:6,11:4,13:4,17:4,19:4}
ps=primes(100000)
for p in ps:
    if 23<=p<=47: exponents[p]=3
    if 53<=p<=277: exponents[p]=2
support=7580
extra=prod(p**(e-1) for p,e in exponents.items())
target=prod(ps[:support])*extra
primorials=[1]
for missing in ps:
    value=primorials[-1]*missing
    if value>target:break
    primorials.append(value)
last_support=len(primorials)-1
cut=next(i+1 for i,p in enumerate(ps) if p*p>=missing)
def squarefree_score(k):
    return Fraction(prod(p+1 for p in ps[:k]),prod(p-1 for p in ps[:k]))
target_score=squarefree_score(support)*prod(local(p,e)/local(p,1) for p,e in exponents.items())
print('target',len(str(target)),sha256(str(target).encode()).hexdigest(),'last support',last_support,'missing prime',missing,'cut',cut,ps[cut-1],flush=True)
prefixes=[(1,Fraction(1),10**9)]
for i,p in enumerate(ps[:cut],1):
    d=1
    while p**d<=missing:d+=1
    options=[(p**e,local(p,e),e) for e in range(1,2*d)]
    candidates=[(n*power,score*gain,e) for n,score,prev in prefixes for power,gain,e in options[:prev]]
    candidates.sort(key=lambda row:row[0])
    prefixes=[]
    best=Fraction(0)
    for n,score,e in candidates:
        if best<score:
            prefixes.append((n,score,e))
            best=score
    # Finite cap makes these small-support candidates much smaller than target.
    assert all(n<target and score<target_score for n,score,e in prefixes)
print('retained rational prefixes',len(prefixes),flush=True)
base=squarefree_score(cut)
# Every comparison below is an exact rational comparison.
# Cache the support-only factors, which are shared by many candidate prefixes.
from functools import cache
@cache
def tail_score(k):
    return Fraction(prod(p+1 for p in ps[cut:k]),prod(p-1 for p in ps[cut:k]))
record=True
best=None
for n,score,e in prefixes:
    b=n//primorials[cut]
    k=bisect_right(primorials,(target-1)//b)-1
    if k<cut:continue
    other=score*tail_score(k)
    if best is None or other>best[0]: best=(other,k,b)
    if other>=target_score:
        record=False
        print('dominating witness',k,b,flush=True)
        break
assert record
print('INDEPENDENT RECORD VERIFIED',len(prefixes),'prefixes. Previous record encoding:',best[1],best[2],flush=True)
