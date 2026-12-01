"""Screen for finite modular covers of all lengths of a decimal prefix."""
from table import read
from math import gcd,prod
from pathlib import Path
import sys
entries=read(sys.argv[1])[10];digit=int(sys.argv[2])
divisors=set(entries)
# Every listed modulus has a checked period. Composite cofactors in the table
# can help screen; a survivor still requires primality of the seed and a proof
# that the congruence classes cover all integer lengths.
divisors.update([3,7,11,13,37])
P=prod(sorted(divisors))
best=[];wins=[]
for p,o in entries.items():
 if p<=7 or p>10**170:continue
 if any(p!=a and p%a==0 for a in [2,3,5,7,11,13,17,19,23,29,31]):continue
 place=10**len(str(p));r=0
 for k in range(1,601):
  r=10*r+1
  if gcd(p+digit*place*r,P)==1:
   best.append((k,p,o));break
 else:wins.append((p,o));print('ALL 600',digit,p,o,flush=True)
print('digit',digit,'seeds',len(best)+len(wins),'all-600',len(wins),'largest first uncovered',[(k,str(p)[:80],o) for k,p,o in sorted(best,reverse=True)[:5]],flush=True)
