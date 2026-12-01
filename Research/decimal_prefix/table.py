from functools import lru_cache
from pathlib import Path
from math import gcd,isqrt
import re,sys,json
def primef(n):
 out=[];p=2
 while p*p<=n:
  if n%p==0:
   out.append(p)
   while n%p==0:n//=p
  p+=1
 if n>1:out.append(n)
 return out
def order(b,q,m):
 if gcd(b,q)!=1 or pow(b,m,q)!=1:return None
 for p in primef(m):
  while m%p==0 and pow(b,m//p,q)==1:m//=p
 return m
@lru_cache(None)
def cyclo(b,m):
 x=b**m-1
 for d in range(1,m):
  if m%d==0:x//=cyclo(b,d)
 return x
def read(path):
 txt=re.sub(r'\\\s*','',Path(path).read_text());result={2:{},10:{}}
 for body in re.split(r'^\s*Table ',txt,flags=re.M)[1:]:
  table=body.split()[0];b=2 if table.startswith('2') else 10 if table.startswith('10') else 0
  if table not in ['2-','2+(odd)','10-','10+']:continue
  rows=list(re.finditer(r'^\s{0,5}(\d+)\s+(?=[(0-9])',body,re.M))
  for j,m in enumerate(rows):
   n=int(m[1]);o=n if table.endswith('-') else 2*n
   suffix=body[m.end():rows[j+1].start() if j+1<len(rows) else len(body)]
   suffix=re.sub(r'\([^)]*\)|[CP][0-9]+',' ',suffix)
   primes=set(int(x) for x in re.findall(r'(?<![A-Za-z0-9])\d+(?![A-Za-z0-9])',suffix))
   v=cyclo(b,o)
   for val in sorted(primes):
    if val<2 or v%val:continue
    a=order(b,val,o)
    if a:result[b][val]=a
    while v%val==0:v//=val
   if v>1:
    a=order(b,v,o)
    if a:result[b][v]=a
 return result
tot=[]
def rem(n,m):
 e=(n-1)%tot[m] if 1<m<len(tot) and m%2 else n-1
 a=pow(2,e,m);return (a-1)*((2*a)**2-2*a+1)%m
def table_search(data,limit,mode,skip,mod):
 global tot
 from array import array
 tot=array('I',range(max(limit,2000)+1))
 for p in range(2,len(tot)):
  if tot[p]==p:
   for j in range(p,len(tot),p):tot[j]-=tot[j]//p
 qs=[(q,o//6) for q,o in data[2].items() if o%6==0 and o//6%2 and o>6 and q>10000000]
 tested=passed=0
 for i,(q,s) in enumerate(qs):
  if i%mod!=skip:continue
  if mode=='pred':
   for u in range((s-1)//2,limit+1,s):
    if u<1 or u%2==0 or u%q==0 or (2*u+1)//s%3==0:continue
    n=2*u*q+1
    if n%20 not in [3,7,19] or n%9==0:continue
    tested+=1
    if rem(n,u):continue
    passed+=1
    if (pow(2,(n-1)%(6*s),q)-1)%q==0:continue
    if rem(n,(n-1)//2)==0 and rem(n,3*n)==0:
     print('COUNTEREXAMPLE',n,'q',q,'u',u,flush=True);return
  else:
   if q>10**170:continue
   for v in range(1,limit+1,2):
    if gcd(v,6*q)!=1:continue
    n=q*s*v
    if n%20 not in [3,7,19] or n%9==0:continue
    tested+=1
    if rem(n,s) or rem(n,v):continue
    passed+=1
    if rem(n,3*n)==0 and rem(n,(n-1)//2)==0 and (pow(2,(n-1)%(6*s),q)-1)%q:
     print('COUNTEREXAMPLE',n,'q',q,'v',v,flush=True);return
 print('No witness',mode,skip,'selected factors',len(qs),'tested',tested,'passed the cofactor test',passed,flush=True)
if __name__=='__main__':
 data=read(sys.argv[1]);table_search(data,int(sys.argv[2]),sys.argv[3],int(sys.argv[4]),int(sys.argv[5]))
