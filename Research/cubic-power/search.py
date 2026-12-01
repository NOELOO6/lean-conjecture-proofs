"""Look for a simultaneous two-period counterexample after adding one exceptional prime."""
from math import gcd,isqrt
from collections import defaultdict
import sys,time
def primes(limit):
 a=bytearray(b'\1')*(limit+1);a[:2]=bytes(2)
 for p in range(2,isqrt(limit)+1):
  if a[p]:a[p*p::p]=bytes((limit-p*p)//p+1)
 return a
def factors(n):
 result=[];q=2
 while q*q<=n:
  if n%q==0:
   result.append(q)
   while n%q==0:n//=q
  q+=1
 if n>1:result.append(n)
 return result
def ord4(p):
 o=p-1
 for z in factors(o):
  while o%z==0 and pow(4,o//z,p)==1:o//=z
 return o
def run(cap,obound,qbound,sbound):
 sieve=primes(max(qbound,obound));ordinary=[(p,ord4(p)) for p in range(3,obound+1,2) if sieve[p]];ordinary=[(p,o) for p,o in ordinary if o%2]
 exc=defaultdict(list)
 for s in range(1,sbound+1,2):
  r=6*s;fac=factors(r)
  for q in range(r+1,qbound+1,r):
   if sieve[q] and pow(2,r,q)==1 and all(pow(2,r//f,q)!=1 for f in fac):exc[s].append(q)
 print('ordinary',len(ordinary),'exceptional orders',len(exc),'primes',sum(map(len,exc.values())),flush=True)
 total=eligible=screen=0;begin=time.monotonic()
 def visit(u,j):
  nonlocal total,eligible,screen
  total+=1
  n=2*u+1
  if n>3 and n%4==3:
   m=3*n; k=pow(2,n-1,m)-1; z=2*(k+1)%m
   if k%n and k*(z*z-z+1)%m==0:
    g=pow(2,n-1,n-1)-1;b=2*(g+1)
    if 2*g*(b*b-b+1)%(n-1)==0:
     print('COUNTEREXAMPLE exponent exception',n,'ordinary predecessor',u,flush=True);return True
  for s,qs in exc.items():
   if (2*u+1)%s or ((2*u+1)//s)%3==0:continue
   for q in qs:
    if u%q==0:continue
    t=u*q;n=2*t+1
    k=pow(2,n-1,n)-1;z=(2*(k+1))%n
    modulus=n
    if n%3==0:modulus=3*n; k=pow(2,n-1,modulus)-1;z=2*(k+1)%modulus
    eligible+=1
    if k*(z*z-z+1)%modulus:continue
    screen+=1
    # Recheck the exact two periods, including the factor of three.
    e=pow(2,n-1,3*n)-1;a=2*(e+1);f=e*(a*a-a+1)
    g=pow(2,n-1,n-1)-1;b=2*(g+1)
    if f%(3*n)==0 and (2*g*(b*b-b+1))%(n-1)==0 and (2*pow(2,n-1,n*(n-1))-2)%(n*(n-1))!=0:
      print('COUNTEREXAMPLE',n,'u',u,'q',q,'order/6',s,flush=True);return True
  for i in range(j,len(ordinary)):
   p,o=ordinary[i]
   if u*p>cap:break
   if u%o==0 and visit(u*p,i):return True
  return False
 found=visit(1,0);print('ordinary seeds',total,'exceptional extensions',eligible,'survivors',screen,'found',found,'seconds',round(time.monotonic()-begin,2),flush=True)
if __name__=='__main__':run(*map(int,sys.argv[1:]))
