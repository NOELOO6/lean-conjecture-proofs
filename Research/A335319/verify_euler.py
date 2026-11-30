"""Rigorous rational enclosure for the alternating Euler-totient constant A335319.

Run with Python 3; all interval operations below are integers or fractions.
"""
from fractions import Fraction as Q
from math import isqrt, prod

K = 80
B = 128
T = 512
scale = 10**155


def ceil(q):
    return -(-q.numerator // q.denominator)


def enclosing(q):
    return q.numerator * scale // q.denominator, ceil(q * scale)


def multiply(x, y):
    assert x[0] >= 0 and y[0] >= 0
    return x[0] * y[0] // scale, -(-x[1] * y[1] // scale)


def invert(x):
    assert x[0] > 0
    return scale**2 // x[1], -(-scale**2 // x[0])


def power(x, j):
    if j < 0:
        return power(invert(x), -j)
    out = scale, scale
    while j:
        if j % 2:
            out = multiply(out, x)
        x, j = multiply(x, x), j // 2
    return out


def log_coeff(polynomial):
    """Coefficients of z times the logarithmic derivative of a polynomial."""
    c = [0]
    for k in range(1, K + 1):
        jmax = min(len(polynomial) - 1, k-1)
        s = k * polynomial[k] if k < len(polynomial) else 0
        c.append(s - sum(polynomial[j]*c[k-j] for j in range(1, jmax+1)))
    return c


b = [u-2*v-w for u, v, w in zip(log_coeff([1,-1,0,1]),
                                 log_coeff([1,-1]), log_coeff([1,1]))]
e = [0]
for k in range(1, K+1):
    value = b[k] - sum(d*e[d] for d in range(1,k) if k % d == 0)
    assert value % k == 0
    e.append(value//k)
assert e[1] == 0

# d[k] encloses the alternating kth binomial difference of 1/(n+1)^s
# at n = 0. Increasing s replaces each entry by the average of its prefix.
d = [enclosing(Q(1,k+1)) for k in range(T)]
zeta = {}
for s in range(2,K+1):
    low_sum = high_sum = 0
    for k, (lo, hi) in enumerate(d):
        low_sum += lo
        high_sum += hi
        d[k] = low_sum//(k+1), -(-high_sum//(k+1))
    eta = (sum(lo//(2**(k+1)) for k,(lo,hi) in enumerate(d)),
           sum(-(-hi//(2**(k+1))) for k,(lo,hi) in enumerate(d))
           + enclosing(Q(1,2**T))[1])
    zeta[s] = multiply(eta, enclosing(1/(1-Q(1,2**(s-1)))))


primes = [p for p in range(2,B) if all(p%d for d in range(2,isqrt(p)+1))]
total = enclosing(prod(1+Q(p,(p-1)**2*(p+1)) for p in primes))
for s in range(2,K+1):
    if e[s]:
        tail_zeta = multiply(zeta[s],enclosing(prod(1-Q(1,p**s) for p in primes)))
        total = multiply(total,power(tail_zeta,e[s]))

error = 8*(1+K*K)*Q(4,B)**(K+1)*(1+Q(B,K))
assert error < Q(1,10**110)
total = multiply(total,(enclosing(1-2*error)[0], enclosing(1+2*error)[1]))
low, high = 1-Q(total[1],5*scale), 1-Q(total[0],5*scale)
digits = '559228680712428042425434336703982067486565361242428273165900891025666226376294609004854'
assert len(digits)==87
assert int(low * 10**87) == int(high * 10**87) == int(digits)
print('floors at 100 decimals', int(low * 10**100), int(high * 10**100))
print('87 digits verified:', digits)
