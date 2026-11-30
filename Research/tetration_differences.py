"""Integer certificate for all small differences of integer tetrations (OEIS A396857)."""
from functools import cache
from itertools import combinations

LIMIT = 16_777_212
EXP_LIMIT = 2**65
SCALE = 2**192
TERMS = 84


def atanh_log(u, v):
    """Enclose log((v+u)/(v-u)), in units of 2^-192, for 0 <= u/v <= 1/3."""
    assert 0 <= 3*u <= v
    total = 0
    top, bottom = u, v
    for j in range(TERMS):
        total += (2*SCALE*top) // ((2*j+1)*bottom)
        top *= u*u
        bottom *= v*v
    # The omitted positive tail is <= 3*(1/3)^(2*TERMS+1) < one unit.
    assert 3*SCALE < 3**(2*TERMS+1)
    return total, total+TERMS+1


L2, U2 = atanh_log(1, 3)


@cache
def log_interval(x):
    k = x.bit_length()-1
    base = 1 << k
    lo, hi = atanh_log(x-base, x+base)
    return lo+k*L2, hi+k*U2


def log_power(power):
    x, e = power
    lo, hi = log_interval(x)
    return e*lo, e*hi


def less(a, b):
    a_lo, a_hi = log_power(a)
    b_lo, b_hi = log_power(b)
    if a_hi < b_lo:
        return True
    assert b_hi < a_lo, (a,b)
    return False


def separated(a, b):
    """Check that the positive difference between the two ordered powers exceeds LIMIT."""
    lo, hi = log_power(a)
    lob, hib = log_power(b)
    assert hi < lob
    # exp(t)-1 >= t for t>=0. A lower bound of 2^k suffices for the smaller power.
    k = min(lo//U2, 128)
    if 2**k*(lob-hi) > LIMIT*SCALE:
        return
    assert hib < 128*L2
    assert b[0]**b[1] - a[0]**a[1] > LIMIT


def self_bracket(a):
    left, right = 2, EXP_LIMIT
    assert less((left,left),a) and less(a,(right,right))
    while left+1 < right:
        m = (left+right)//2
        if less((m,m),a):
            left = m
        else:
            right = m
    return left


def main():
    # An exponent of a height>=3 tower is at least a^a. Since 17^17 > 2^65,
    # no base >=17 can occur. Each exponent strictly increases with height.
    assert 17**17 > EXP_LIMIT
    high = []
    for a in range(2,17):
        e, height = a**a, 3
        while e <= EXP_LIMIT:
            high.append((a,e,height))
            if e >= 66:
                break  # a^e >= 2^66 > EXP_LIMIT
            e, height = a**e, height+1
    assert len(high)==18
    small = {a**a for a in range(2,9)}
    big = []
    for a,e,h in high:
        if (a,e) in [(2,4),(2,16)]:
            small.add(a**e)
            continue
        x = self_bracket((a,e))
        separated((x,x),(a,e))
        separated((a,e),(x+1,x+1))
        big.append((a,e))
        print('base',a,'height',h,'self-power bracket',x,x+1)
    for a,b in combinations(big,2):
        if less(a,b):
            separated(a,b)
        else:
            separated(b,a)
    for a in big:
        separated((8,8),a)
    assert 9**9-8**8 > LIMIT
    # For x>=8, (x+1)^(x+1) - x^x >= x*x^x >= 8^9 > LIMIT.
    assert 8**9 > LIMIT
    assert small=={4,16,27,256,3125,46656,65536,823543,16777216}
    assert 9**9-max(small)>LIMIT
    values=sorted({abs(x-y) for x in small for y in small if abs(x-y)<=LIMIT})
    assert len(values)==37 and values[-1]==LIMIT
    print('Certified differences:',values)


if __name__=='__main__':
    main()
