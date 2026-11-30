from pathlib import Path
from functools import lru_cache
import argparse,ctypes,json,math,time,sys
from solve_cover import factor,prepare,divisors
try:from pysat.solvers import Cadical195
except ImportError:
 sys.path.insert(0,'/home/elo/Documents/Codex/2026-11-28/f/work/grid-solver');import z3
class Solver:
 def __init__(self,count):
  self.num=count
  if 'Cadical195' in globals():self.s=Cadical195();self.fast=True
  else:self.s=z3.SolverFor('QF_FD');self.v=[z3.Bool('p'+str(i)) for i in range(count+1)];self.fast=False
 def clause(self,c):
  if self.fast:self.s.add_clause(c)
  else:self.s.add(z3.Or([self.v[i] if i>0 else z3.Not(self.v[-i]) for i in c]))
 def model(self):
  if self.fast:return {i for i in self.s.get_model() if i>0} if self.s.solve() else None
  if self.s.check()!=z3.sat:return None
  m=self.s.model();return {i for i in range(1,self.num+1) if z3.is_true(m.eval(self.v[i]))}

def search(base,stride,cap,primecap,iterations,seedfile):
 t0=time.monotonic();lib=ctypes.CDLL(str(Path(__file__).parent.resolve()/'query.so'));lib.certificate.argtypes=[ctypes.c_int]*4+[ctypes.POINTER(ctypes.c_longlong)];out=(ctypes.c_longlong*4)()
 primes=[p for p in range(2,primecap+1) if len(factor(p))==1 and factor(p)[0]==(p,1)];mods=[1]
 for p in primes:
  old=mods[:];v=p
  while v<=cap:mods+= [m*v for m in old if m*v<=cap];v*=p
 mods.sort()
 vars={};domains=[];powers={}
 for p in primes:
  j=0
  while p**(j+1)<=cap:
   clause=[]
   for k in range(p):vars[p,j,k]=len(vars)+1;clause.append(vars[p,j,k]);
   domains.append(clause);j+=1
  powers[p]=p**j
 solver=Solver(len(vars));[solver.clause(c) for c in domains];allrules={};tested=set()
 def add(row):
  m,r,*_=row
  if (m,r) in allrules or any((mm,r%mm) in allrules for mm in divisors(m)):return False
  solver.clause([-vars[p,j,r//p**j%p] for p,e in factor(m) for j in range(e)]);allrules[m,r]=tuple(row);return True
 seed,_=prepare(seedfile,primecap)
 for row in seed.values():
  if row[0]<=cap:add(row)
 outfile=Path('adaptive'+str(base)+'.txt');old=[] if not outfile.exists() else [tuple(map(int,l.split())) for l in outfile.read_text().splitlines()];[add(row) for row in sorted(old) if row[0]<=cap and all(p<=primecap for p,e in factor(row[0]))];fb=outfile.open('a',buffering=1)
 def test(m,r):
  if (m,r) in tested:return False
  tested.add((m,r))
  if lib.certificate(base,stride,m,r,out):
   row=(m,r,*out)
   if add(row):print(*row,file=fb);return True
  return False
 size=math.prod(powers.values());crt={p:(size//v)*pow(size//v,-1,v) for p,v in powers.items()}
 for it in range(iterations):
  if time.monotonic()-t0>720:
   print('clock limit',base,it,len(allrules),flush=True); break
  yes=solver.model()
  if yes is None:print('COVERED',base,it,len(allrules),len(tested),time.monotonic()-t0,flush=True);break
  vals={p:sum(next(k for k in range(p) if vars[p,j,k] in yes)*p**j for j in range(factor(v)[0][1])) for p,v in powers.items()};n=sum(vals[p]*crt[p] for p in primes)%size;new=0
  for m in mods:
   if test(m,n%m):
    new+=1
    if new>=12:break
  if it%50==0 or not new:print(base,it,'rules',len(allrules),'tested',len(tested),'time',round(time.monotonic()-t0,2),'new',new,flush=True)
  if not new:print('uncovered model',vals,flush=True);Path('missing'+str(base)+'.json').write_text(json.dumps(dict(t=n,mod=size,values=vals)));break
if __name__=='__main__':
 a=argparse.ArgumentParser();a.add_argument('base',type=int);a.add_argument('stride',type=int);a.add_argument('cap',type=int);a.add_argument('primecap',type=int);a.add_argument('iterations',type=int);a.add_argument('seedfile');search(**vars(a.parse_args()))
