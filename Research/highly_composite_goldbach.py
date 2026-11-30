"""Reproduce the drops in OEIS A228943 and A228945 with two small sieve windows.

Run with Python 3.10 or later. The highly composite inputs are also recovered
from their defining divisor records.
"""

from math import isqrt


def primes_through(limit):
    flags = bytearray(b"\x01") * (limit + 1)
    flags[:2] = b"\x00\x00"
    for p in range(2, isqrt(limit) + 1):
        if flags[p]:
            start = p * p
            flags[start::p] = bytes((limit - start) // p + 1)
    return [i for i, flag in enumerate(flags) if flag]


def highly_composite_records(limit, primes):
    candidates = {}

    def extend(value, divisors, index, previous_exponent):
        candidates[value] = divisors
        p = primes[index]
        for exponent in range(1, previous_exponent + 1):
            value *= p
            if value > limit:
                break
            extend(value, divisors * (exponent + 1), index + 1, exponent)

    extend(1, 1, 0, limit.bit_length() - 1)
    records = []
    best = 0
    for value, divisors in sorted(candidates.items()):
        if divisors > best:
            records.append((value, divisors))
            best = divisors
    return records


def odd_prime_flags(first, length, primes):
    """Flag first, first+2, ..., for an odd first >= 3."""
    flags = bytearray(b"\x01") * length
    last = first + 2 * (length - 1)
    for p in primes[1:]:
        if p * p > last:
            break
        multiple = max(p * p, ((first + p - 1) // p) * p)
        if multiple % 2 == 0:
            multiple += p
        if multiple <= last:
            start = (multiple - first) // 2
            flags[start::p] = bytes((length - 1 - start) // p + 1)
    return flags


def prime_pairs(n, primes, *, difference=False, window=1 << 19):
    """Count Goldbach pairs or prime pairs (p, n+p) with p <= n."""
    end = n if difference else n // 2
    total = 0
    for first in range(3, end + 1, 2 * window):
        length = min(window, (end - first) // 2 + 1)
        last = first + 2 * (length - 1)
        low = odd_prime_flags(first, length, primes)
        if difference:
            high = odd_prime_flags(n + first, length, primes)
        else:
            high = odd_prime_flags(n - last, length, primes)[::-1]
        # The aligned flags pair p with p+n or with n-p. An intersecting
        # byte contains one set bit exactly when both numbers are prime.
        intersection = int.from_bytes(low, "little") & int.from_bytes(high, "little")
        total += intersection.bit_count()
    return total


def main():
    upper = 735134400
    primes = primes_through(isqrt(2 * upper))
    records = highly_composite_records(upper, primes)
    assert len(records) == 66
    assert records[64:] == [(698377680, 1280), (735134400, 1344)]
    for i, expected in [(65, (5407251, 10088565)), (66, (5347980, 9977643))]:
        value, divisors = records[i - 1]
        sums = prime_pairs(value, primes)
        differences = prime_pairs(value, primes, difference=True)
        print(i, value, divisors, sums, differences, flush=True)
        assert (sums, differences) == expected


if __name__ == "__main__":
    main()
