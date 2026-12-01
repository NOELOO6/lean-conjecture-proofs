"""Verify the integer kernel, coefficient bounds and small prime counts for A185004–7."""

from fractions import Fraction
from math import gcd, isqrt
from pathlib import Path
import json


def check_kernel(modulus, data):
    weights = data['weights']
    gates = data['gates']
    denominator = 1_000_000
    assert all(1 <= i <= 65_536 and 0 < r < modulus and gcd(r, modulus) == 1 and c % i == 0
               for i, r, c in weights)
    assert sum(c // i for i, r, c in weights) == 0
    absolute = sum(abs(c) for i, r, c in weights)
    assert absolute <= data['absolute']
    assert all(1 <= g <= 5_001 and w >= 0 for g, w in gates)
    assert absolute <= sum(w for g, w in gates)
    for unit in (1, modulus - 1):
        for cutoff in range(5_001):
            value = sum(c * ((cutoff // i + modulus - unit * r % modulus) // modulus)
                        for i, r, c in weights)
            target = 0 if cutoff != 1 else denominator if unit == 1 else -550_000
            assert value <= target + sum(w for g, w in gates if g <= cutoff)

    score = 0
    for i, r, c in weights:
        index = (i ** 512).bit_length() - 1
        assert 2 ** index <= i ** 512 <= 2 ** (index + 1)
        score -= (c // i) * (index + (c > 0))
    assert score > 0 and Fraction(69 * score, 100 * 512 * modulus) >= data['lower']
    assert Fraction(7, 5) * sum(Fraction(w, g) for g, w in gates) <= data['upper']
    error = data['absolute'] * Fraction(18, 256) + 1_000_000 * Fraction(21, 5)
    assert 256 * (data['lower'] - data['upper'] - 5_000) >= error
    print(f"modulo {modulus}: {len(weights)} weights, {len(gates)} gates, all inequalities pass")


def check_small():
    bound = 65_536
    prime = bytearray([1]) * bound
    prime[:2] = bytes(2)
    for p in range(2, isqrt(bound - 1) + 1):
        if prime[p]:
            prime[p*p::p] = bytes((bound - 1 - p*p) // p + 1)
    for modulus in (3, 4):
        counts = [0] * modulus
        for x in range(bound):
            counts[x % modulus] += prime[x]
            if x % 2 == 0:
                counts[(x // 2) % modulus] -= prime[x // 2]
            for residue in (1, modulus - 1):
                assert sum(counts) // 3 <= counts[residue]
    print('All four residue classes pass for 0 <= x < 65536.')


if __name__ == '__main__':
    tables = json.loads(Path(__file__).with_name('coefficients.json').read_text())
    for q in (3, 4):
        check_kernel(q, tables[str(q)])
    check_small()
