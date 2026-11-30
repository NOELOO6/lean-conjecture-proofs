from collections import defaultdict
from dataclasses import dataclass
from functools import lru_cache
from math import gcd,lcm,isqrt,prod
from pathlib import Path
import argparse,json,sys,time
from solve_cover import factor,prepare
from search import cf,qpolys
from adaptive import Solver
P=Path(__file__).resolve().parent
primes=[2,3,5,7,11,13,17,19,23,29,31]
exponents={2:32,3:24,5:17,7:15,11:12,13:12,17:10,19:10,23:10,29:10,31:10}
master=prod(p**exponents[p] for p in primes)
@lru_cache(None)
def smooth_factors(k):
 out=[]
 for p in primes:
  e=0
  while k%p==0:k//=p;e+=1
  if e:out.append((p,e))
 return out if k==1 else None

def sample(n,step,a,b,c):
 if n<1 or (a*n+c)%b or a*step%b:return None
 k=(a*n+c)//b
 if k<=0 or k>n or gcd(n,k)!=1:return None
 s=cf(n,k);q=cf(n*n,k*k)
 if len(q)!=2*len(s):return None
 ss=[s];qq=[q]
 for j in (1,2):
  nj=n+j*step;kj=k+j*a*step//b
  if gcd(nj,kj)!=1:return None
  ss.append(cf(nj,kj));qq.append(cf(nj*nj,kj*kj))
 sm=qpolys(ss);sq=qpolys(qq)
 if sm is None or sq is None:return None
 for poly in (sm,sq):
  if sum(2 if cc else int(bb>0) for _,bb,cc in poly)>2:return None
 # Three exact coprime continuants, of total degree at most two, agree identically.
 return sm+sq

def formula_list():
 import re
 old=[tuple(map(int,m)) for m in re.findall(r'⟨(\d+),(\d+),(-?\d+)⟩',(P/'odd-fs.txt').read_text())];small=[(0,1,k) for k in range(3,5000,2) if smooth_factors(k) is not None]
 broad=[]
 for b in range(1,34):
  for a in range(1,b+1):
   if gcd(a,b)!=1 or smooth_factors(a*b) is None:continue
   for c in range(1,121):
    if smooth_factors(c) is None:continue
    broad.append((a,b,-c))
    if a<b:broad.append((a,b,c))
 items=list(dict.fromkeys(old[:180]+small[:180]+old[180:]+small[180:]+sorted(broad,key=lambda f:f[0]*f[1]**2*abs(f[2]))));out=[]
 for a,b,c in items:
  g=gcd(gcd(a,b),abs(c));a,b,c=a//g,b//g,c//g
  if not c or smooth_factors((a or 1)*b*abs(c)) is None:continue
  step=c*c if a==0 else gcd(master,(2*a*b*abs(c))**4)
  out.append((a,b,c,step))
 return list(dict.fromkeys(out))

def smooth_constants(limit):
 values=[1]
 for p in primes[1:]:
  old=list(values);power=p
  while power<=limit:
   values.extend(n*power for n in old if n<=limit//power)
   power*=p
 return sorted(n for n in values if n>4999 and master%(n*n)==0)

def run(base,stride,iterations,secs,seed):
 t0=time.monotonic();variables={};domains=[];weights={}
 for p in primes:
  for j in range(exponents[p]):
   dom=[]
   for k in range(p):variables[p,j,k]=len(variables)+1;dom.append(variables[p,j,k])
   domains.append(dom)
  mod=p**exponents[p];weights[p]=master//mod*pow(master//mod,-1,mod)
 sol=Solver(len(variables));[sol.clause(c) for c in domains];rules={};seen_small=set()
 def add(row):
  m,r,*_=row
  if (m,r) in rules:return False
  fs=smooth_factors(m)
  if fs is None or any(exponents[p]<e for p,e in fs):return False
  sol.clause([-variables[p,j,r//p**j%p] for p,e in fs for j in range(e)]);rules[m,r]=row;return True
 initial,_=prepare(seed,31);[add(row) for row in initial.values()]
 f=P/f'expanded{base}.txt'
 for oldfile in (P/f'adaptive{base}.txt',P/f'lifted{base}.txt',f):
  if oldfile.exists():
   for line in oldfile.read_text().splitlines():add(tuple(map(int,line.split())))
 fb=f.open('a',buffering=1);templates=formula_list();constants=smooth_constants(20000000)
 for it in range(iterations):
  if time.monotonic()-t0>secs:print('time limit',it,len(rules),flush=True);break
  yes=sol.model()
  if yes is None:print('COVERED',base,it,len(rules),flush=True);break
  residues={p:sum(next(k for k in range(p) if variables[p,j,k] in yes)*p**j for j in range(exponents[p])) for p in primes};T=sum(weights[p]*v for p,v in residues.items())%master;new=0
  for a,b,c,period in templates:
   m0=period//gcd(stride,period);r0=T%m0;step=stride*m0
   key=(a,b,c,m0,r0)
   if m0<=5000 and key in seen_small:continue
   if m0<=5000:seen_small.add(key)
   if a==0:
    k=c;n=base+stride*r0
    if gcd(n,k)!=1 or 1+len(cf(k*k,pow(n,2,k*k)))!=2*(1+len(cf(k,n%k))):continue
    m=m0;r=r0
   else:
    n=base+stride*r0+3*step
    polys=sample(n,step,a,b,c)
    if polys is None:continue
    shrink=gcd(m0,a*step//b)
    for _,v,w in polys:shrink=gcd(shrink,v)
    if any(w for _,v,w in polys):
     for p,e in smooth_factors(shrink):
      while any(w%(p**(2*e)) for _,_,w in polys):shrink//=p;e-=1
    m=m0//shrink;r=T%m
   if (m,r) in rules:continue
   for delay in range(6):
    if sample(base+stride*(r+delay*m),stride*m,a,b,c) is None:continue
    row=(m,r,a,b,c,delay)
    if add(row): print(*row,file=fb);new+=1
    break
   if new==10:break
  if not new:
   nmodel=base+stride*T
   for k in constants:
    if gcd(nmodel,k)!=1:continue
    m=k*k;r=T%m
    if (m,r) in rules:continue
    n=base+stride*r
    if 1+len(cf(m,pow(n,2,m)))!=2*(1+len(cf(k,n%k))):continue
    delay=int(n<k)
    row=(m,r,0,1,k,delay)
    if add(row):print(*row,file=fb);new+=1
    if new==12:break
  if it%50==0 or not new:print('round',base,it,len(rules),new,'seconds',round(time.monotonic()-t0,1),flush=True)
  if not new:print('uncovered',residues,flush=True);(P/f'expanded-model{base}.json').write_text(json.dumps(dict(T=T,master=master)));break
if __name__=='__main__':run(int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]),sys.argv[5])
