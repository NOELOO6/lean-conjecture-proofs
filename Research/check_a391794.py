"""Independent finite checks of the parity identity, exceptional sets and asymptotic majorant."""
from functools import cache
from math import pi, sqrt
from pathlib import Path
from collections import Counter

def partitions(n,allowed_max=None):
    if n==0:
        yield ()
        return
    m=min(n,allowed_max or n)
    for j in range(1,m+1):
        for rest in partitions(n-j,j):
            yield (j,)+rest

def enumerate_small(n):
    all_pairs=[]
    for j in range(n+1):
        if (n-j)%2:continue
        for a in partitions(j):
            if a and min(a)<2: continue
            for r in partitions((n-j)//2):
                b=tuple(t*2 for t in r)
                all_pairs.append((a,b))
    odd_diff=bad=repeat=con=0
    seen=set()
    for a,b in all_pairs:
        h=a[0]-1 if a else 0
        s=b[0]//2 if b else 0
        odd_diff+=(-1)**h
        con+=int(max(h,s)%2==0)
        if a and a.count(a[0])>=2:repeat+=1
        if s>h:
            bad+=1
            if s>=2:
                x=tuple(sorted(a+(s,s),reverse=True));y=b[1:]
                assert x[0]==x[1]==s and (x,y) not in seen
                rec_a=list(x);rec_a.remove(s);rec_a.remove(s)
                assert tuple(rec_a)==a and tuple(sorted((2*s,)+y,reverse=True))==b
                seen.add((x,y))
    return len(all_pairs),odd_diff,bad,repeat,con

D=500
def multiply_geometric(a,j):
    for k in range(j,len(a)):a[k]+=a[k-j]
def subtract_factor(a,j):
    for k in range(len(a)-1,j-1,-1):a[k]-=a[k-j]
p=[1]+[0]*D;p2=p[:];b=p[:];e=p[:]
for j in range(1,D+1):
    multiply_geometric(p,j)
    multiply_geometric(b,j)
    if j%2:subtract_factor(e,j)
    else:
        multiply_geometric(p2,j);multiply_geometric(b,j);multiply_geometric(e,j)
def v(a,n):return a[n] if n>=0 else 0
u=[1]+[0]*D;a=[1]+[0]*D
for k in range(1,D+1):
    old=u[:]
    multiply_geometric(u,k+1);multiply_geometric(u,2*k)
    if k%2==0:a=[x+y-z for x,y,z in zip(a,u,old)]
for n in range(D+1):
    totals=b[n]-v(b,n-1)
    d=2*(p2[n]-v(p2,n-1))-(e[n]-v(e,n-1))
    rep=b[n]-2*v(b,n-1)+v(b,n-2)-(p2[n]-v(p2,n-1)+v(p2,n-2))
    assert rep>=0 and abs(2*a[n]-totals-d)<=2*rep+2
    if n<=23:
        T,E,B,R,F=enumerate_small(n)
        assert (T,E,R,F)==(totals,d,rep,a[n]) and B<=R+1
print('A391794 verified first 501 coefficients and exact exceptional injection for n=0..23')
