from sympy import primerange
from flint import fmpz
from fractions import Fraction
from collections import Counter
import math,sys
from ortools.sat.python import cp_model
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

from collections import defaultdict
model=cp_model.CpModel()
weights=defaultdict(list)
ps=defaultdict(list)
choices=[model.new_bool_var(str(i)) for i in range(len(opts))]
for c,(p,e,r,F) in zip(choices,opts):
 ps[p].append(c)
 for q,v in F.items():weights[q].append(c*v)
for x in ps.values():model.add_at_most_one(x)
goals={}
for j in range(3,b+1):
 g=model.new_bool_var('ratio'+str(j));goals[j]=g
 for q,v in fmpz(j).factor():weights[int(q)].append(-int(v)*g)
model.add_exactly_one(list(goals.values()))
for vals in weights.values():model.add(sum(vals)==0)
# ceil-of-log guard as a redundant search heuristic; validate every actual hit exactly.
model.add(sum(math.ceil(1.e6*math.log(o[2])+1)*c for c,o in zip(choices,opts))>=1098600)
solver=cp_model.CpSolver()
solver.parameters.max_time_in_seconds=190
solver.parameters.num_search_workers=4
status=solver.solve(model)
print(solver.status_name(status))
if status in (cp_model.OPTIMAL,cp_model.FEASIBLE):
 S=[o for o,x in zip(opts,choices) if solver.value(x)]
 ratio=math.prod([r for p,e,r,F in S]);assert ratio.denominator==1 and ratio>=3
 print("WITNESS",ratio,[(p,e) for p,e,r,F in S])
