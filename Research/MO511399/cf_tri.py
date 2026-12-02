# MO 511399. Exploratory continued-fraction search, not an exhaustion.
# ax+1=D*r²,bx+1=E*s² imply B*r²-A*s²=b-a, B=bD,A=aE.
# When A*B>(b-a)², the reduced r/s must be a convergent to sqrt(A/B).
from math import gcd,isqrt
from functools import lru_cache
from sympy import factorint
import sys
@lru_cache(maxsize=65536)
def ds(n,a):
    v=[1]
    for p in factorint(n):
        if a%p:v+=[j*int(p) for j in v]
    return v
def solve(a,b,c,points,limit):
    # H is the common odd-valuation part shared by the first two factors;
    # U,V shared by each with the third. All three are pairwise coprime.
    d=b-a
    for H in ds(d,a):
     for U in ds(c-a,a):
      if gcd(U,H)!=1:continue
      for V in ds(c-b,b):
       if gcd(V,U*H)!=1:continue
       # Cancel H to keep the discriminant small
       A=a*V; B=b*U; D=A*B; T=isqrt(D); diff=d//H
       P,Q=0,B
       r0,r1=0,1
       sign=-1
       while Q and r1<=limit:
        i=(T+P)//Q
        r0,r1=r1,r1*i+r0
        P=i*Q-P; Q=(D-P*P)//Q
        if sign==1 and Q and Q<=diff and not diff%Q:
            h=diff//Q
            if isqrt(h)**2==h:
                x,z=divmod(h*H*U*r1*r1-1,a)
                if x>0 and not z and x not in points:
                    prod=(a*x+1)*(b*x+1)*(c*x+1)
                    if isqrt(prod)**2==prod: points.add(x)
        sign=-sign
    return points
if __name__=='__main__':
    for row in sys.stdin:
        a,b,c,*xs=map(int,row.split())
        points=solve(a,b,c,set(xs),10**int(sys.argv[1]))
        if len(points)>=4: print(a,b,c,*sorted(points),flush=True)
        if len(points)>=6:break
