"""Generate replayable Lucas certificates for every prime in the counterexample window."""
from pathlib import Path
from functools import lru_cache
from math import gcd,isqrt
import json,subprocess,sys,time
w=Path(__file__).resolve().parent
B=10**16;L=692419;SMALL=257;TRIAL=47

def first_primes(n):return [p for p in range(2,n+1) if all(p%d for d in range(2,isqrt(p)+1))]

def factor_many(nums):
 if not nums:return {}
 p=subprocess.run(['factor'],input=''.join(str(n)+'\n' for n in nums),text=True,capture_output=True,check=True)
 out={}
 for row in p.stdout.splitlines():
  k,vs=row.split(':');out[int(k)]=list(map(int,vs.split()))
 assert len(out)==len(nums);return out

def window():
 ps=first_primes(997);rem=bytearray(b'\x01')*(L+1);rem[0]=0
 for p in ps:
  first=(-B)%p;rem[first::p]=bytes((L-first)//p+1)
 survey=factor_many([B+d for d in range(1,L+1) if rem[d]])
 return [p for p,fs in survey.items() if fs==[p]]

def generate():
 ps=window();print('local primes',len(ps),flush=True);assert len(ps)==18856 and ps[-1]==B+L
 facts={};todo=set(ps)
 while todo:
  todo={p for p in todo if p>SMALL and p not in facts}
  if not todo:break
  d=factor_many([p-1 for p in sorted(todo)]);facts.update({k+1:v for k,v in d.items()});todo={p for row in d.values() for p in row}
  print('Lucas nodes',len(facts),flush=True)
 roots={}
 for p,fs in facts.items():
  for g in range(2,512):
   if all(pow(g,(p-1)//q,p)!=1 for q in set(fs)):
    assert pow(g,p-1,p)==1;roots[p]=g;break
  else:raise ValueError(p)
 obj={'base':B,'length':L,'primes':ps,'factors':facts,'roots':roots,'small':SMALL,'trial':TRIAL}
 (w/'window-pratts.json').write_text(json.dumps(obj,separators=(',',':')))
 print('largest primitive root',max(roots.values()),flush=True)
if __name__=='__main__':generate()
