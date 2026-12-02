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
while True:
 positive={}
 for p,e,r,F in opts:
  for q,h in F.items():
   if h>0:
    D=positive.setdefault(q,{})
    D[p]=max(D.get(p,0),h)
 totals={q:sum(a.values()) for q,a in positive.items()}
 prior=opts
 opts=[o for o in prior if all(v>=0 or totals.get(q,0)-positive.get(q,{}).get(o[0],0)>=-v for q,v in o[-1].items())]
 if len(prior)==len(opts):break
print('kept',len(opts),flush=True)
rows={};cols=[];ix=[];vals=[];obj=[]
for i,(p,e,r,F) in enumerate(opts):
 obj.append(-math.log(r))
 for q,v in list(F.items())+[(-p,-1)]:
  ix.append(rows.setdefault(q,len(rows)));cols.append(i);vals.append(float(v))
lb=[0 if q>0 else -1 for q in rows]
A=coo_matrix((vals,(ix,cols)))
out=milp(obj,integrality=np.ones(len(obj)),bounds=Bounds(0,1),constraints=LinearConstraint(A,lb,np.inf),options=dict(time_limit=140))
print(out.message)
if out.x is not None:
 S=[o for o,x in zip(opts,out.x) if x>0.5]
 print(math.prod([r for p,e,r,F in S]),[(p,e)for p,e,r,F in S])
