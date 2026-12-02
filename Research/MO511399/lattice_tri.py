# Additional Pell search in cases where the determinant-one convergent
# criterion fails. Use index N sublattices of primitive pairs instead.
from cf_tri import *
def small(a,b,c,points,R):
 d=b-a
 for H in ds(d,a):
  for U in ds(c-a,a):
   if gcd(H,U)>1:continue
   for V in ds(c-b,b):
    if gcd(V,U*H)>1:continue
    A=a*V;B=b*U;N=d//H
    if A*B>N*N:continue
    for g in range(1,isqrt(N)+1):
     if N%(g*g):continue
     n=N//(g*g)
     for t in range(1,n+1):
      if n%t:continue
      m=n//t
      for j in range(1-m,1):
       if (B*j*j-A*t*t)%m:continue
       # r/g=m*w+j*v, s/g=t*v with gcd(w,v)=1.
       # w/v approximates (t sqrt(A B) - B j)/(B m).
       D=t*t*A*B; F=isqrt(D); P=-B*j; Q=B*m
       p0,p1,q0,q1=0,1,1,0
       rational=(F*F==D)
       if rational:P+=F
       while Q and q1<=R:
        h=P//Q if rational else (P+F+(Q<0))//Q
        p0,p1=p1,p1*h+p0
        q0,q1=q1,q1*h+q0
        if rational:P,Q=Q,P%Q
        else:
            P=h*Q-P
            assert (D-P*P)%Q==0
            Q=(D-P*P)//Q
        r=m*p1+j*q1
        if r<=0 or B*r*r-A*(t*q1)**2!=n:continue
        x,rem=divmod(H*U*(r*g)**2-1,a)
        if not rem and x>0 and x not in points:
          f=(a*x+1)*(b*x+1)*(c*x+1)
          if isqrt(f)**2==f:points.add(x)
 return points
if __name__=='__main__':
 for row in sys.stdin:
    a,b,c,*xs=map(int,row.split());R=10**int(sys.argv[1])
    points=small(a,b,c,solve(a,b,c,set(),R),R)
    if set(xs)-points: print('MISS',a,b,c,set(xs)-points,file=sys.stderr)
    points.update(xs)
    if len(points)>=4:print(a,b,c,*sorted(points),flush=True)
    if len(points)>=6:break
