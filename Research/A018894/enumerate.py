"""Exact Pareto records of sigma/phi. Floating point only proposes an ordering; every transition is checked."""
from collections import namedtuple
from functools import lru_cache
from fractions import Fraction
from heapq import merge
from bisect import bisect_left
from math import log,prod
from sys import argv,set_int_max_str_digits
from math import isqrt

def primes_through(n):
    a = bytearray(b'\1') * (n+1)
    a[0:2] = b'\0\0'
    for p in range(2, isqrt(n)+1):
        if a[p]: a[p*p::p] = b'\0' * ((n-p*p)//p+1)
    return [i for i,b in enumerate(a) if b]


set_int_max_str_digits(0)
from hashlib import sha256
TARGET_SUPPORT = 7580
EXTRA = [(2, 16), (3, 9), (5, 6), (7, 5), (11, 3), (13, 3), (17, 3), (19, 3), (23, 2), (29, 2), (31, 2), (37, 2), (41, 2), (43, 2), (47, 2), (53, 1), (59, 1), (61, 1), (67, 1), (71, 1), (73, 1), (79, 1), (83, 1), (89, 1), (97, 1), (101, 1), (103, 1), (107, 1), (109, 1), (113, 1), (127, 1), (131, 1), (137, 1), (139, 1), (149, 1), (151, 1), (157, 1), (163, 1), (167, 1), (173, 1), (179, 1), (181, 1), (191, 1), (193, 1), (197, 1), (199, 1), (211, 1), (223, 1), (227, 1), (229, 1), (233, 1), (239, 1), (241, 1), (251, 1), (257, 1), (263, 1), (269, 1), (271, 1), (277, 1)]
pool=primes_through(150000)
target_b=prod(p**e for p,e in EXTRA)
B=prod(pool[:TARGET_SUPPORT])*target_b

prim=1;ps=[]
for cap in pool:
 prim*=cap
 if prim>B:break
 ps.append(cap)
else:raise ArithmeticError()
S=2**112
basef=[Fraction(1)];prim=1;lg=0.
@lru_cache(maxsize=12000)
def product(j,k):
 return prod(ps[j:k])
def bynum(s,t):
 k,b=s[1],s[2];h,d=t[1],t[2]
 if h>k:return b < product(k,h)*d
 if h<k:return product(h,k)*b < d
 return b<d
@lru_cache(maxsize=12000)
def exact(k,b):
 f=basef[k]
 for p in ps[:k]:
  if b%p:break
  ext=1
  while b%p==0:ext*=p;b//=p
  f*=Fraction(p*p*ext-1,ext*(p*p-1))
 assert b==1
 return f
front=[(0.,0,1,S,S,10**9)];prev=front[:]
for k,p in enumerate(ps,1):
 prim*=p;lg+=log(p);limit=B//prim
 basef.append(basef[-1]*Fraction(p+1,p-1))
 t=1;pt=p
 while pt<=cap:t+=1;pt*=p
 fs=[];power=p
 max_exponent = 1 if k >= 2 and ps[k-2]**2 >= cap else 2*t-1
 for a in range(1,max_exponent+1):
  fs.append((power//p,(p*power-1)//(p-1),power//p*(p-1)));power*=p
 new=[]
 for _,_,mult,lo,hi,last in prev:
  for a,(ex,num,den) in enumerate(fs[:last],1):
   d=mult*ex
   if d>limit:break
   new.append((lg+log(d),k,d,lo*num//den,(hi*num+den-1)//den,a))
 if not new:break
 new.sort();start=bisect_left(front,new[0])
 while start and not bynum(front[start-1],new[0]):start-=1
 while start<len(front) and bynum(front[start],new[0]):start+=1
 tail=front[start:];del front[start:];prev=[]
 last=front[-1] if front else None
 best=last
 for r in merge(tail,new):
  if last is not None:assert bynum(last,r),('wrong proposed n order',r[:3],last[:3])
  last=r
  if best is None or r[3]>best[4]:good=True
  elif r[4]<=best[3]:good=False
  else:good=exact(r[1],r[2])>exact(best[1],best[2])
  if good:
   front.append(r);best=r
   if r[1]==k:prev.append(r)
 if k%300==0:print('prime',k,'states',len(front),'active',len(prev),flush=True)
keys={(k,b) for _,k,b,*_ in front}
target=(TARGET_SUPPORT,target_b)
assert target in keys, "candidate is not a record"
assert front[-1][1:3]==target
print("digits",len(str(B)),"largest prime",ps[TARGET_SUPPORT-1],"missing prime",cap,"records through target",len(front))
print("sha256(decimal n without newline)",sha256(str(B).encode()).hexdigest())
def exponents(k,b):
    out=[]
    for p in ps[:k]:
        if b%p:break
        e=0
        while b%p==0:
            b//=p;e+=1
        out.append((p,e))
    assert b==1
    return out
candidates=[]
for j,p in enumerate(ps[:TARGET_SUPPORT]):
    count=dict(EXTRA).get(p,0)+1
    next_count=dict(EXTRA).get(ps[j+1],0)+1 if j+1<TARGET_SUPPORT else 0
    if count>next_count:candidates.append(p)
for p in candidates:
    if p==ps[TARGET_SUPPORT-1]:
        k,b=TARGET_SUPPORT-1,target_b
    else:
        k,b=TARGET_SUPPORT,target_b//p
    parent=(0,k,b)
    assert (k,b) not in keys, "candidate has a prime parent"
    lo=0;hi=len(front)
    while lo<hi:
        mid=(lo+hi)//2
        if bynum(front[mid],parent):lo=mid+1
        else:hi=mid
    witness=front[lo-1]
    assert bynum(witness,parent) and exact(witness[1],witness[2])>=exact(k,b)
    print("parent prime",p,"dominated by support",witness[1],"extra exponents",exponents(witness[1],witness[2]),flush=True)
print("COUNTEREXAMPLE CERTIFIED",len(candidates),"canonical parents",TARGET_SUPPORT-len(candidates),"noncanonical parents")
