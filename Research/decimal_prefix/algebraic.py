"""Search digit-prefix conjectures by combining algebraic factorizations with covering congruences."""
from table import read
from math import gcd,prod
import sys

def probable(n):
 if n<2 or any(n%p==0 for p in (2,3,5,7,11,13,17,19,23,29,31,37,41,43) if p!=n):return False
 m=n-1;s=0
 while m%2==0:m//=2;s+=1
 for b in (2,3):
  x=pow(b,m,n)
  if x==1 or x==n-1:continue
  for _ in range(s-1):
   x=x*x%n
   if x==n-1:break
  else:return False
 return True

def main(path,d,maxr):
 data=read(path)[10];P=prod(n for n,ord in data.items() if ord<=1200 and n.bit_length()<160);den=9//gcd(d,9)
 total=0;best=[]
 for r in range(2,maxr+1):
  for t in range(1,5):
   a=10**t;e=t*r
   for j in (1,3,9):
    if den%j or r*j*10<a*den:continue
    b=a-j;C=a**r;B=b**r
    if (C-B)%den or 10*(C-B)<den*C:continue
    p=(C-B)//den
    if not probable(p):continue
    co=[q for q in range(2,r+1) if r%q==0];total+=1
    power=C;v=p
    for k in range(1,481):
     v+=d*power;power*=10
     if all(k%q for q in co) and gcd(v,P)==1:
      best.append((k,d,t,r,j,p));break
    else:print('SURVIVOR',d,t,r,j,p,flush=True)
 print('evaluated prime suffixes',total,'best',[(k,d,t,r,j,str(p)[:90]) for k,d,t,r,j,p in sorted(best,reverse=True)[:12]],flush=True)
if __name__=='__main__':main(sys.argv[1],int(sys.argv[2]),int(sys.argv[3]))
