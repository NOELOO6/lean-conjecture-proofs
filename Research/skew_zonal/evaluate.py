"""Evaluate the raw skew integral zonal J_(lambda/mu) at 1^N using exact rationals."""
from collections import Counter
from fractions import Fraction as Q
from functools import cache
from itertools import product
from math import factorial, prod


@cache
def partitions(n, ceiling=None):
    if n == 0:
        return ((),)
    largest = n if ceiling is None else min(n, ceiling)
    return tuple((i,) + tail for i in range(1, largest + 1)
                 for tail in partitions(n - i, i))


@cache
def allocation(parts, bins):
    if not parts:
        return int(not any(bins))
    total = 0
    for i, room in enumerate(bins):
        if room >= parts[0]:
            rest = bins[:i] + (room - parts[0],) + bins[i + 1:]
            total += allocation(parts[1:], rest)
    return total


def eliminate(matrix):
    """Return determinant and inverse by rational Gauss–Jordan elimination."""
    n = len(matrix)
    rows = [[Q(x) for x in row] + [Q(i == j) for j in range(n)]
            for i, row in enumerate(matrix)]
    determinant = Q(1)
    for j in range(n):
        pivot = next((i for i in range(j, n) if rows[i][j]), None)
        if pivot is None:
            return Q(0), None
        if pivot != j:
            rows[j], rows[pivot] = rows[pivot], rows[j]
            determinant = -determinant
        divisor = rows[j][j]
        determinant *= divisor
        rows[j] = [x / divisor for x in rows[j]]
        for i in range(n):
            if i != j and rows[i][j]:
                a = rows[i][j]
                rows[i] = [x - a*y for x, y in zip(rows[i], rows[j])]
    return determinant, [row[n:] for row in rows]


def hook_factor(shape):
    return prod(2*(row - j - 1) + sum(t > j for t in shape[i + 1:]) + 1
                for i, row in enumerate(shape) for j in range(row))


@cache
def hall_weights(n):
    return tuple(2**len(rho) * prod(k**r * factorial(r) for k, r in Counter(rho).items())
                 for rho in partitions(n))


def inner(x, y, n):
    return sum(a*b*w for a, b, w in zip(x, y, hall_weights(n)))


@cache
def ordinary(n):
    shapes = partitions(n)
    _, monomials = eliminate([[allocation(rho, mu) for mu in shapes] for rho in shapes])
    rows = []
    for mu, v in zip(shapes, monomials):
        for old in rows:
            coefficient = inner(v, old, n) / inner(old, old, n)
            v = [a - coefficient*b for a, b in zip(v, old)]
        rows.append(tuple(hook_factor(mu)*a for a in v))
    return tuple(rows)


def multiply(m, f, d, g):
    positions = {s: i for i, s in enumerate(partitions(m+d))}
    result = [Q(0)] * len(positions)
    for a, x in zip(partitions(m), f):
        for b, y in zip(partitions(d), g):
            result[positions[tuple(sorted(a+b, reverse=True))]] += x*y
    return result


def comparison(lam, mu, N):
    n, m = sum(lam), sum(mu)
    if n < m:
        raise ValueError("the outer degree must be at least the inner degree")
    d = n-m
    i = partitions(n).index(lam)
    Z = ordinary(n)
    f = ordinary(m)[partitions(m).index(mu)]
    repl = [Q(0) for _ in Z]
    orthogonal_answer = Q(0)
    norm = inner(Z[i], Z[i], n)
    for row in ordinary(d):
        weight = sum(v*N**len(t) for t, v in zip(partitions(d), row))
        profile = multiply(m, f, d, row)
        repl = [a + weight*b for a, b in zip(repl, profile)]
        orthogonal_answer += weight * inner(profile, Z[i], n) / norm
    numerator, _ = eliminate(Z[:i] + (repl,) + Z[i+1:])
    denom, _ = eliminate(Z)
    return numerator/denom, orthogonal_answer


def self_test():
    assert partitions(2) == ((1, 1), (2,))
    assert ordinary(2) == ((1, -1), (1, 2))
    for N in (0, 1, 2, 5):
        assert comparison((2,), (1,), N) == (Q(N, 3),)*2
        assert comparison((1, 1), (1,), N) == (Q(2*N, 3),)*2
    count = 0
    for n in range(7):
        for m in range(n+1):
            for lam, mu, N in product(partitions(n), partitions(m), (0, 1, 3)):
                a, b = comparison(lam, mu, N)
                assert a == b, (lam, mu, N, a, b)
                count += 1
    print(f"{count} exact determinant/projection comparisons through degree 6 passed.")


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--outer", help="parts in descending order, e.g. 3,1")
    parser.add_argument("--inner", help="parts in descending order, e.g. 1,1")
    parser.add_argument("--ones", type=int, default=2)
    args = parser.parse_args()
    if args.outer is None and args.inner is None:
        self_test()
    elif args.outer is None or args.inner is None or args.ones < 0:
        parser.error("supply both shapes and a nonnegative number of ones")
    else:
        def shape(s):
            return tuple(int(i) for i in s.split(",") if i)
        answer, check = comparison(shape(args.outer), shape(args.inner), args.ones)
        assert answer == check
        print(answer)
