from itertools import combinations
from math import isqrt
from subprocess import check_output
ans=[]
for a,b,c in combinations(range(1,56),3):
 xs=[]
 for x in range(1,81):
  v=(a*x+1)*(b*x+1)*(c*x+1)
  if isqrt(v)**2==v:xs.append(x)
 if len(xs)>=2:ans.append([a,b,c]+xs)
assert ans==[list(map(int,s.split())) for s in check_output(['/tmp/triseek','55','80'],text=True).splitlines()]
assert '1 55 276 4 8 17 89' in check_output(['/tmp/triseek','400','100'],text=True).splitlines()
