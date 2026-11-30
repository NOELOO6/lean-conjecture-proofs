"""Exact checks in Q(sqrt(5)) for the medium interval and the final uniform inequality."""
from fractions import Fraction as F
from math import isqrt
from functools import total_ordering

@total_ordering
class K:
    def __init__(self,a=0,b=0):
        self.a,self.b=F(a),F(b)
    @staticmethod
    def coerce(x):
        return x if isinstance(x,K) else K(x)
    def __add__(self,x):
        x=self.coerce(x);return K(self.a+x.a,self.b+x.b)
    __radd__=__add__
    def __neg__(self):return K(-self.a,-self.b)
    def __sub__(self,x):return self+-self.coerce(x)
    def __rsub__(self,x):return self.coerce(x)+-self
    def __mul__(self,x):
        x=self.coerce(x)
        return K(self.a*x.a+5*self.b*x.b,self.b*x.a+self.a*x.b)
    __rmul__=__mul__
    def __truediv__(self,x):
        x=self.coerce(x); t=self*K(x.a,-x.b); norm=x.a*x.a-5*x.b*x.b
        return K(t.a/norm,t.b/norm)
    def __rtruediv__(self,x):return self.coerce(x)/self
    def __eq__(self,x):
        x=self.coerce(x);return self.a==x.a and self.b==x.b
    def __lt__(self,x):
        d=self-self.coerce(x)
        if d.b==0:return d.a<0
        if d.b>0:return d.a<0 and d.a*d.a>5*d.b*d.b
        return d.a<=0 or d.a*d.a<5*d.b*d.b

R=K(0,1); g=(1+R)/2; beta=1/g; q=beta*beta*beta*beta;c=q/(1-q)
core=2*g*g/R
input_margin=F(1,500)*g*g/R

def intervals(m,J,b,sign):
    M=(1,beta)[b]
    # Breakpoints of the *untruncated* phase band. Generate once then truncate at Y.
    B=M*(g*g if sign==1 else 1)
    while B<20000:B/=q
    B*=q
    ends=[c]+[c+(1-c)*F(i,m) for i in range(1,m+1)]
    heights=[c]+[q*t for t in ends[1:]]
    output=[]
    while B<200000001:
        polygons=[(K(0),B*power_q(J+1),M*c)]
        U=B
        for j in range(J+1):
            start=U*q
            for t,H in zip(ends,heights):
                finish=U*t
                polygons.append((start,finish,M*H))
                start=finish
            U*=q
        output.append((B,polygons));B/=q
    return output

def power_q(n):
    x=K(1)
    for _ in range(n):x*=q
    return x

def area(Y,table):
    B,polys=next(row for row in table if Y<=row[0])
    total=K(0)
    for lo,hi,height in polys:
        if Y>lo:total+=(min(hi,Y)-lo)*height
    return total

m=4; J=1
tables={(b,s):intervals(m,J,b,s) for b in (0,1) for s in (1,-1)}
rectangles=8+4*((J+1)*(m+1)+1)
assert rectangles==52
l=20001;blocks=0
while l<=2000000:
    hi=min(2000000,l+max(1,l//500));A=K(0)
    for b in (0,1):
        for sign in (1,-1):
            Y=(hi if sign==1 else g*hi)+2
            A+=area(Y,tables[b,sign])
    root=isqrt(hi)+1
    assert (g*g-core-input_margin)*l > A/R + 24*rectangles+120+F(46,10)*root,(l,hi)
    blocks+=1;l=hi+1
print(f"Certified every multiplier from 20001 through 2000000 in {blocks} blocks.")

ends=[c,F(3,10),F(48,100),F(65,100),F(82,100),K(1)]
heights=[c]+[q*t for t in ends[1:]]
starts=[q]+ends[:-1]
full=sum((b-a)*h for a,b,h in zip(starts,ends,heights))/(1-q)
peak=max(full,(q*full+c*(c-q))/c)
mean=peak+(c-min(heights))*q*q
assert core+g*g*g*mean/R < F(25555,10000)
assert F(25555,10000)+input_margin+F(84*1200+122,2000000)+F(46,10)/1414 < g*g
print("Certified the constant comparison at and above 2000000.")
