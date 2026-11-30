"""Exact integer certificate for the decimal Fibonacci problems A077371 and A077373."""
from math import isqrt

Q = 2**448
M = 10**40
H = 240
DENOMINATORS = (
    260400972814762710955424689930582479584403,
    573900029397779786976180615723818626348574,
    1408201031610322284907785921378219732281551,
    3390302092618424356791752458480258090911676,
)

# Each pair holds numerators of lower and upper bounds with denominator Q.
def const(n):
    return (n*Q, n*Q)

def add(x,y):
    return (x[0]+y[0],x[1]+y[1])

def sub(x,y):
    return (x[0]-y[1],x[1]-y[0])

def times(x,y):
    z=[a*b for a in x for b in y]
    return (min(z)//Q,-(-max(z)//Q))

def div(x,y):
    assert y[0]>0
    return (min(a*Q//b for a in x for b in y),
            max(-(-a*Q//b) for a in x for b in y))

def integer_multiple(k,x):
    return (min(k*x[0],k*x[1]),max(k*x[0],k*x[1]))

def atanh2(u,v):
    """Enclose 2*atanh(u/v). Round every term outward."""
    assert 0<=3*u<=v
    t=(u*Q//v,-(-u*Q//v))
    term=t
    t2=times(t,t)
    ans=(0,0)
    for i in range(170):
        den=2*i+1
        ans=add(ans,(2*term[0]//den,-(-2*term[1]//den)))
        term=times(term,t2)
    assert 3*Q<3**341  # positive tail < 3(1/3)^341
    return ans[0],ans[1]+1

LN2=atanh2(1,3)
def log_point(v):
    assert v>0
    k=v.bit_length()-1
    base=1<<k
    return add(integer_multiple(k-448,LN2),atanh2(v-base,v+base))

def log_interval(x):
    return log_point(x[0])[0],log_point(x[1])[1]

def dist(x):
    """Scaled interval containing distance to the nearest integer, by Lipschitz continuity."""
    m=(x[0]+x[1])//2
    rem=m%Q
    d=min(rem,Q-rem)
    error=max(m-x[0],x[1]-m)
    return max(0,d-error),d+error

def main():
    rt=isqrt(5*Q*Q)
    sqrt5=(rt,rt+1)
    phi=div(add(const(1),sqrt5),const(2))
    inv=div(const(1),phi)
    ln10=log_interval(const(10))
    tau=div(log_interval(phi),ln10)
    # alpha > 8/5, so this comparison implies 1000*q*alpha^-H < 1/1000.
    assert 1000**2*max(DENOMINATORS)*5**H < 8**H
    errors={q:M*dist(integer_multiple(q,tau))[1] for q in DENOMINATORS}

    def certify(mu):
        for q in DENOMINATORS:
            eps=dist(integer_multiple(q,mu))[0]-errors[q]
            if eps*1000>Q:
                return
        raise AssertionError('No positive lower bound for this offset')

    offsets=[div(sub(const(0),log_interval(times(sqrt5,const(d)))),ln10) for d in range(1,10)]
    for mu in offsets:
        certify(mu)
    v=const(1)
    count=0
    for gap in range(1,H):
        v=times(v,inv)
        if gap<5:
            continue
        shift=div(log_interval(sub(const(1),integer_multiple(10,v))),ln10)
        for mu in offsets:
            certify(add(mu,shift))
            count+=1

    fib=[0,1]
    for _ in range(H):
        fib.append(fib[-2]+fib[-1])
    fibset=set(fib)
    internal=[]
    both=[]
    for n in sorted(set(fib[:H])):
        digits=str(n)
        if int(digits[1:-1] or '0') in fibset:
            internal.append(n)
            external=n if n<10 else int(digits[0]+digits[-1])
            if external in fibset:
                both.append(n)
    assert internal==[0,1,2,3,5,8,13,21,34,55,89,233,610,987]
    assert both==[0,1,2,3,5,8,13,21,34,55,89]
    print('Verified 9 initial offsets and',count,'second offsets; index <',H)
    print('A077371',internal)
    print('A077373',both)

if __name__=='__main__':
    main()
