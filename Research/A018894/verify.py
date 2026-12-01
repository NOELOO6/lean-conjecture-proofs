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
B=10**int(argv[1]);pool=primes_through(4*int(argv[1])+1000)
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
bad=[]
for _,k,b,*_ in front[1:]:
 if b%ps[k-1] and (k-1,b) in keys:continue
 for p in ps[:k]:
  if b%p:break
  if (k,b//p) in keys:break
 else:
  bad.append((k,b));continue
 if b%p or (k,b//p) not in keys:bad.append((k,b))
print('exact digits',argv[1],'records',len(front),'bad',len(bad),'first',bad[:4],flush=True)
