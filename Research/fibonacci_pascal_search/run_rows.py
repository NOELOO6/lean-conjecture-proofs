from pathlib import Path
from math import comb
import os,subprocess
from fib_rows import make
w=Path(__file__).resolve().parent
lane=int(os.environ['LANE'])
with open(w/'results.txt','w',buffering=1) as out:
 for n in range(75+lane,173,4):
  f,g=0,1
  for _ in range(n):f,g=g,f+g
  price=(n+2)//3+2
  path=w/'plan.txt';path.write_text(make(n))
  exe=w/('fib_wide' if n>=126 else 'fib_search')
  try:
   line=subprocess.check_output([exe,path,'300000000'],text=True,timeout=140).strip()
  except subprocess.TimeoutExpired:
   line=f'{n} budget {price} unknown: per-row time limit'
  if ' found ' in line:
   cs=list(map(int,line.split()[-1].strip(',').split(',')))
   assert len(cs)==n//2+1 and all(abs(v)<=2 for v in cs) and (n%2 or abs(cs[-1])<=1)
   assert sum(map(abs,cs))<=price and sum(v*comb(n,i) for i,v in enumerate(cs))==f
  print(line,file=out);print(' '.join(line.split()[:8]),flush=True)
