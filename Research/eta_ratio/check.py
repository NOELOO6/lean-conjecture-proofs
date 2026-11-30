"""Reproduce the counterexample from the finite coefficients and the literal gcd sum."""
from fractions import Fraction
from functools import cache
from math import gcd


@cache
def inverse_totient(k):
    value = 1
    for p in range(2, k+1):
        if k % p == 0:
            value *= 1-p
            while k % p == 0:
                k //= p
    return value


def numerator(n):
    # The initial q shifts the requested coefficient down by one.
    row = [1] + [0]*(n-1)
    for k in range(1, n):
        for degree in (k, k, 11*k, 11*k):
            for i in range(n-1, degree-1, -1):
                row[i] -= row[i-degree]
    return row[-1]


def weighted_sum(n):
    result = 0
    for x in range(1, n+1):
        for y in range(1, n+1):
            result += inverse_totient(gcd(x**3-x**2-y*y-y, n))
    return Fraction(result, n)


if __name__ == '__main__':
    expected = {4:(2,-4), 9:(-2,-3), 36:(-4,12), 361:(-19,0)}
    for n, pair in expected.items():
        a,b = numerator(n), weighted_sum(n)
        assert (a,b) == pair
        print(n, a, b, Fraction(a,b).denominator if b else 'undefined')
    count = sum((x**3-x**2-y*y-y)%19 == 0 for x in range(19) for y in range(19))
    assert count == 19
    print('Affine solutions modulo 19:', count)
