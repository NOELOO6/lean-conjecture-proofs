"""Small signed hints for the ordinary and triangular terms, both replayed by Lean."""
import math
from array import array
def numeric_anchors(x,y):
    factors=array('I',range(y+1));mu=array('b',[1])*(y+1)
    for p in range(2,y+1):
        if factors[p]==p:
            for n in range(p*p,y+1,p):
                if factors[n]==n:factors[n]=p
        q=p//factors[p]
        mu[p]=0 if q%factors[p]==0 else -mu[q]
    count=[0]
    for i in range(1,211):count.append(count[-1]+(math.gcd(i,210)==1))
    value=0
    for m in range(1,y+1):
        if mu[m] and (m==1 or factors[m]>7):
            a,r=divmod(x//m,210);value+=mu[m]*(a*48+count[r])
    return value
