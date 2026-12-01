"""Reproduce the two Chebyshev certificates and every finite interval for A192820."""
from array import array
from fractions import Fraction
from math import isqrt
from pathlib import Path
import json

root = Path(__file__).resolve().parent
K, X = 2**20, 2**22
lower, upper, pi_upper = Fraction(464, 1000), Fraction(533, 1000), Fraction(118, 100)

def verify_weights(certificate):
    weights = certificate["w"]
    gates = certificate["g"]
    unit, cutoff, side, bits = (certificate[k] for k in ("unit", "D", "side", "B"))
    assert sorted(set(i for i, index in weights)) == [i for i, index in weights]
    assert all(1 <= i <= K for i, index in weights)
    assert sum(index for i, index in weights) == 0
    assert all(0 < g <= cutoff and h > 0 for g, h in gates)

    changes = [0] * cutoff
    for i, index in weights:
        for multiple in range(i, cutoff, i):
            changes[multiple] += i * index
    allowances = dict(gates)
    running = allowance = 0
    for n, change in enumerate(changes):
        running += change
        allowance += allowances.get(n, 0)
        assert running <= (side * unit if n == 1 else 0) + allowance
    assert sum(h for g, h in gates) >= sum(max(0, -j) * (i - 1) for i, j in weights)

    score = 0
    for i, index in weights:
        exponent = (i**bits).bit_length() - 1
        score -= index * (exponent + (index > 0))
    log_two = Fraction(6931471803 if score >= 0 else 6931471808, 10**10)
    main = Fraction(score, bits * unit) * log_two
    gate_cost = Fraction(7, 5) * sum(Fraction(h, g * unit) for g, h in gates)
    loss = Fraction(16 * sum(abs(i * j) for i, j in weights), K * unit)
    prime_power_loss = Fraction(21, 5 * isqrt(K)) if side > 0 else 0
    result = main - gate_cost - loss - prime_power_loss
    assert result >= (lower if side > 0 else -upper)
    print(f"Signed bound {side:+d} with certified coefficient {float(result):.9f}")

def prime_counts(limit):
    sieve = bytearray([1]) * (limit + 1)
    sieve[:2] = bytes(2)
    for p in range(2, isqrt(limit) + 1):
        if sieve[p]:
            sieve[p*p::p] = bytes((limit - p*p) // p + 1)
    table = array("I", [0])
    count = 0
    for prime in sieve[1:]:
        count += prime
        table.append(count)
    return table

def verify_ranges():
    pi = prime_counts(X)
    def dyadic(n):
        return pi[n] - pi[n//2]
    # The maximum logarithm on this induction base is 21 log 2.
    for left in range(K, 2*K, 8192):
        right = min(2*K-1, left+8191)
        assert pi[right] * 21 * Fraction(694, 1000) <= pi_upper * left
    assert upper + pi_upper/2 <= pi_upper * Fraction(20,21)
    assert lower - upper/2 * Fraction(22,20) >= pi_upper/7
    tail = int(lower * X / (22 * Fraction(694, 1000)))
    best = 1200
    witness = {}
    for z in reversed(range(1201)):
        if dyadic(z) <= dyadic(best):
            best = z
        if z <= 600:
            witness[z] = best
    start = largest = spans = 0
    while start < X:
        end = min(X-1, start + max(0, start//40-1))
        while True:
            z = witness.get(end//2, end//2)
            required = dyadic(z) + pi[end]//7
            if max(largest, required) <= pi[start]-pi[end//2]:
                break
            assert end > start
            end = (end+start)//2
        assert end//2 <= z
        largest = max(largest, required)
        start = end+1
        spans += 1
    assert largest <= tail
    print(f"{spans} spans cover 0 through {X-1}. Final demand {largest}, tail supply {tail}.")

if __name__ == "__main__":
    for data in json.loads((root / "coefficients.json").read_text()).values():
        verify_weights(data)
    verify_ranges()
