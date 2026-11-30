"""Exact rational certificate for the polynomial covering in OEIS A393879."""
from fractions import Fraction as Q
from dataclasses import dataclass

@dataclass(frozen=True)
class Interval:
    lo: Q
    hi: Q

    def __add__(a, b):
        b = interval(b)
        return Interval(a.lo + b.lo, a.hi + b.hi)

    def __neg__(a):
        return Interval(-a.hi, -a.lo)

    def __sub__(a, b):
        return a + (-interval(b))

    def __mul__(a, b):
        b = interval(b)
        ends = (a.lo*b.lo, a.lo*b.hi, a.hi*b.lo, a.hi*b.hi)
        return Interval(min(ends), max(ends))

    __radd__ = __add__
    __rmul__ = __mul__

    def halves(a):
        mid = (a.lo+a.hi)/2
        return Interval(a.lo, mid), Interval(mid, a.hi)

def interval(x):
    return x if isinstance(x, Interval) else Interval(Q(x), Q(x))

def check(r, t, depth=0):
    r2, t2 = r*r, t*t
    h = r2*(interval(1)-r2+r2*r2+2*r*(1+r2)*t+4*r2*t2)
    j = r*t + r2*(2*t2-1) + r*r2*(4*t2*t-3*t)
    if h.hi < Q(459,1000)**2 or (interval(1)-4*j+4*h).hi < Q(9,10)**2:
        return 1, depth
    assert depth < 25, (r,t)
    children = [check(rr, tt, depth+1) for rr in r.halves() for tt in t.halves()]
    return sum(count for count, _ in children), max(d for _, d in children)

if __name__ == '__main__':
    print(check(Interval(Q(0), Q(43,125)), Interval(Q(-1), Q(1))))
