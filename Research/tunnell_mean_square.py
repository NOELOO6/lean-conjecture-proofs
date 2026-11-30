"""Enclose the mean-square constant using cusp expansions and Poisson summation."""
from decimal import Decimal as D, localcontext, getcontext, ROUND_FLOOR, ROUND_CEILING
from fractions import Fraction as Q
from math import gcd, lcm
getcontext().prec = 58

def down(f):
    with localcontext() as ctx:
        ctx.rounding = ROUND_FLOOR
        return +f()

def up(f):
    with localcontext() as ctx:
        ctx.rounding = ROUND_CEILING
        return +f()

def exact_decimal(x):
    # All fractions converted here have a power-of-two denominator.
    assert x.denominator & (x.denominator-1) == 0
    return D(x.numerator)/D(x.denominator)

def atan_bounds(n, length=46):
    terms = [Q((-1)**j, (2*j+1)*n**(2*j+1)) for j in range(length+1)]
    return sorted((sum(terms[:-1]),sum(terms)))

lo5,hi5=atan_bounds(5); lo239,hi239=atan_bounds(239)
pl=16*lo5-4*hi239; ph=16*hi5-4*lo239
pi_lo=down(lambda:D(pl.numerator)/D(pl.denominator))
pi_hi=up(lambda:D(ph.numerator)/D(ph.denominator))
powers={2:-2,4:5,8:-1,16:1}
norm_lo=norm_hi=D(0)

# gamma=S for c=1, and gamma=(1 0;c 1) otherwise. The c=2 orbit
# has four representatives; c=4 has two. Their magnitudes agree.
for c,multiplicity,translate in [(0,1,Q(0)),(1,16,Q(0)),(2,4,Q(1,2)),(4,2,Q(1,4)),(8,1,Q(0))]:
    a,b,d=(0,-1,0) if c==1 else (1,0,1)
    factors=[]; amplitude=Q(1); start=Q(0)
    for delta,r in powers.items():
        h=gcd(delta,c); A=delta*a//h; C=c//h
        if C==0: s,v0=1,0
        elif C==1:s,v0=0,-1
        else:
            s=pow(A,-1,C);v0=(A*s-1)//C
        v=s*delta*b-v0*d
        freq=Q(h*h,delta); phase=(Q(v*h,delta)-translate*freq)%1
        assert phase in [0,Q(1,2)]
        factors.append((freq,1 if phase==0 else -1,r))
        start+=r*freq/24
        amplitude*=Q(h,delta)**r
    scale=lcm(*(f.denominator for f,_,_ in factors))
    degree=int((100-start)*scale)
    coeff=[0]*(degree+1);coeff[0]=1
    for freq,sign,r in factors:
        stride=int(freq*scale)
        for j in range(1,degree//stride+1):
            m=j*stride; v=sign**j
            for _ in range(abs(r)):
                if r>0:
                    for n in range(degree,m-1,-1):coeff[n]-=v*coeff[n-m]
                else:
                    for n in range(m,degree+1):coeff[n]+=v*coeff[n-m]
    for n,h in enumerate(coeff):
        if h==0:continue
        alpha=exact_decimal(start+Q(n,scale))
        root=alpha.sqrt(); lroot=root.next_minus(); hroot=root.next_plus()
        zl=down(lambda:4*pi_lo*lroot); zh=up(lambda:4*pi_hi*hroot)
        el=zl.exp().next_minus(); eh=zh.exp().next_plus()
        assert zl>1
        num_l=down(lambda:(zl-1)*el+1);num_h=up(lambda:(zh-1)*eh+1)
        denom_l=down(lambda:lroot*(el-1)**2);denom_h=up(lambda:hroot*(eh-1)**2)
        weight=exact_decimal(amplitude*multiplicity*h*h)
        norm_lo=down(lambda:norm_lo+weight*num_l/denom_h)
        norm_hi=up(lambda:norm_hi+weight*num_h/denom_l)
    print('c',c,'multiplicity',multiplicity,'initial exponent',start,'squared amplitude',amplitude)
# The analytic tail estimate for alpha>100 is below 10^-20.
norm_hi=up(lambda:norm_hi+D('1e-20'))
rt2=D(2).sqrt()
reg_lo=down(lambda:4*norm_lo/3);reg_hi=up(lambda:4*norm_hi/3)
seq_lo=down(lambda:2*rt2.next_minus()*reg_lo);seq_hi=up(lambda:2*rt2.next_plus()*reg_hi)
print('Norm',norm_lo,norm_hi)
print('Registered coefficient limit',reg_lo,reg_hi)
print('OEIS coefficient limit',seq_lo,seq_hi)
