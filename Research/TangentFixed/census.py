"""Certified finite exclusion for the integer fixed points of floor(tan)."""
from math import gcd
import argparse
import json

def atan_interval(b, scale):
    power = scale // b
    total = 0
    k = 0
    while power:
        term = power // (2*k + 1)
        total += term if k % 2 == 0 else -term
        power //= b*b
        k += 1
    # Each exact positive term is rounded down by less than one scaled unit.
    # The discarded alternating tail is smaller than the first discarded term.
    return total-k-1, total+k+1

def cf(n, d):
    while d:
        yield n // d
        n, d = d, n % d

def census(exponent):
    cutoff = 10**exponent
    scale = 10**(2*exponent + 25)
    a0, a1 = atan_interval(5, scale)
    b0, b1 = atan_interval(239, scale)
    lo, hi = 16*a0-4*b1, 16*a1-4*b0
    assert 3*scale < lo < hi < 4*scale
    prevp, prevq, p, q = 1, 0, 3, 1
    lowcf, highcf = cf(lo,scale), cf(hi,scale)
    assert next(lowcf)==next(highcf)==3
    blocks = pairs = parity = band = 0
    survivors = []
    while q <= cutoff:
        digit = next(lowcf)
        assert digit == next(highcf)
        pn, qn = digit*p+prevp, digit*q+prevq
        assert abs(p*prevq-prevp*q)==1
        e0, e1 = lo*q-p*scale, hi*q-p*scale
        assert max(abs(e0),abs(e1))*qn < scale
        prev0, prev1 = lo*prevq-prevp*scale, hi*prevq-prevp*scale
        highq = min(qn-1,cutoff)
        for b in range(-4,5):
            amin = -((b*prevq-q)//q)
            amax = (highq-b*prevq)//q
            for a in range(amin,amax+1):
                pairs += 1
                P, Q = a*p+b*prevp, a*q+b*prevq
                assert q<=Q<=highq
                if P%2 or Q%2==0 or not 4<=P<=2*cutoff:continue
                parity += 1
                n=P//2
                low = a*e0+b*prev0
                high = a*e1+b*prev1
                assert high-low == (hi-lo)*Q
                if high<=0 or Q*low>=4*scale:continue
                band += 1
                # Necessary: 1/(n+2) < (pi*Q-P)/2 < 1/(n-1).
                if high*(n+2)>2*scale and low*(n-1)<2*scale:
                    survivors.append((n,Q))
        blocks += 1
        prevp,prevq,p,q = p,q,pn,qn
    return dict(exponent=exponent, denominator_blocks=blocks, lattice_pairs=pairs,
                parity_and_n=parity, approximation_band=band, survivors=survivors)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('exponent',type=int)
    args=parser.parse_args()
    print(json.dumps(census(args.exponent)))
