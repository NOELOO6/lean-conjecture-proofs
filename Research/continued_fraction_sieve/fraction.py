"""Print the rigorous finite-sieve bound from the prime residue counts."""
from decimal import Decimal, localcontext
from fractions import Fraction
from math import isqrt, prod
from pathlib import Path

rows = [tuple(map(int, line.split()))
        for line in Path(__file__).with_name("counts.txt").read_text().splitlines()]
primes = [p for p in range(3, 4094, 2) if all(p % d for d in range(2, isqrt(p) + 1))]
assert [p for p, _ in rows] == primes
assert all(0 <= good < p * p for p, good in rows)
fraction = prod(Fraction(p * p - good, p * p) for p, good in rows)
assert fraction < Fraction(29, 10**23)
with localcontext() as context:
    context.prec = 12
    print(f"{len(primes)} primes; unmatched fraction {Decimal(fraction.numerator) / Decimal(fraction.denominator):.9E}")
