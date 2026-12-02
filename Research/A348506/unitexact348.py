from sympy import primerange
from flint import fmpz
from fractions import Fraction
from collections import Counter
import math,sys
from scipy.optimize import milp,LinearConstraint,Bounds
from scipy.sparse import coo_matrix
import numpy as np
opts=[]
for p in primerange(2,int(sys.argv[1])+1):
 e=2
 while p**e<=10**int(sys.argv[2]):
  r=Fraction((p**(e+1)-1)//(p-1),1+p**e)
  F={int(x):int(i) for x,i in fmpz(r.numerator).factor()}
  F.update({int(x):-int(i) for x,i in fmpz(r.denominator).factor()})
  opts.append((p,e,r,F));e+=1
print('initial',len(opts),flush=True)
# Enclose the Euler product from above with upward fixed-point rounding.
# An integer ratio cannot contain more copies of any prime q than log_q(U).
def bound(choices):
 b=2**64
 for p in sorted(set(o[0] for o in choices)):
  b=(b*p+p-2)//(p-1)
 return b//2**64
def reps(q,b):
 n=0
 while q<=b:b//=q;n+=1
 return n
while True:
 available={}
 b=bound(opts)
 for p,e,r,F in opts:
  for q,h in F.items():
   D=available.setdefault(q if h>0 else -q,{})
   D[p]=max(D.get(p,0),abs(h))
 totals={q:sum(a.values()) for q,a in available.items()}
 def survive(p,F):
  for q,h in F.items():
   other=-q if h>0 else q
   spare=reps(q,b) if h>0 else 0
   if abs(h)>spare+totals.get(other,0)-available.get(other,{}).get(p,0):return False
  return True
 prior=opts
 opts=[o for o in prior if survive(o[0],o[-1])]
 if len(prior)==len(opts):break
print("maximum candidate ratio",b,flush=True)
print('kept',len(opts),flush=True)
if len(opts)<=18:
 from itertools import combinations
 for sz in range(1,len(opts)+1):
  for S in combinations(opts,sz):
   if len({v[0] for v in S})<sz:continue
   ratio=math.prod([v[2] for v in S])
   if ratio.denominator==1:print("integer",ratio,[(v[0],v[1]) for v in S])
 sys.exit()
rows={};cols=[];ix=[];vals=[];obj=[]
for i,(p,e,r,F) in enumerate(opts):
 obj.append(-math.log(r))
 for q,v in list(F.items())+[(-p,-1)]:
  ix.append(rows.setdefault(q,len(rows)));cols.append(i);vals.append(float(v))
lb=[0 if q>0 else -1 for q in rows]
A=coo_matrix((vals,(ix,cols)))
out=milp(obj,integrality=np.ones(len(obj)),bounds=Bounds(0,1),constraints=LinearConstraint(A,lb,[reps(q,b) if q>0 else 0 for q in rows]),options=dict(time_limit=140))
print(out.message)
if out.x is not None:
 S=[o for o,x in zip(opts,out.x) if x>0.5]
 print(math.prod([r for p,e,r,F in S]),[(p,e)for p,e,r,F in S])
