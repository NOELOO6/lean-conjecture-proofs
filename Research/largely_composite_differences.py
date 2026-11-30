"""Reproduce the finite certificates for OEIS A272901 using Python 3."""

from bisect import bisect_left
from itertools import product
from math import prod


PREFIX_LIMIT = 60_540_480
GAP = 56_548_800
SMALL_PRIMES = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43)
TAIL_CAPS = ((2, 7), (3, 5), (5, 3), (7, 3), (11, 3), (17, 1), (19, 1), (23, 1))


def smooth_numbers(primes, limit, number=1, divisors=1):
    """Yield each smooth number up to the limit with its exact divisor count."""
    if not primes:
        yield number, divisors
        return
    prime, *remaining = primes
    exponent = 0
    while number <= limit:
        yield from smooth_numbers(remaining, limit, number, divisors * (exponent + 1))
        number *= prime
        exponent += 1


def weak_records(rows):
    peak = 0
    for number, divisors in sorted(rows):
        if divisors >= peak:
            yield number, divisors
            peak = divisors


def comparison_pool(primes, limit, cap, number=1, divisors=1):
    """Produce witnesses with nonincreasing exponents on consecutive primes."""
    yield number, divisors
    if not primes:
        return
    prime, *remaining = primes
    for exponent in range(1, cap + 1):
        number *= prime
        if number > limit:
            break
        yield from comparison_pool(remaining, limit, exponent, number, divisors * (exponent + 1))


def divisor_count(number):
    count = 1
    prime = 2
    while prime * prime <= number:
        exponent = 0
        while number % prime == 0:
            exponent += 1
            number //= prime
        count *= exponent + 1
        prime = 3 if prime == 2 else prime + 2
    return 2 * count if number > 1 else count


def main():
    prefix = [n for n, _ in weak_records(smooth_numbers(SMALL_PRIMES, PREFIX_LIMIT))]
    assert len(prefix) == 152 and prefix[-2:] == [GAP, PREFIX_LIMIT]
    records = set(prefix)
    for i, n in enumerate(prefix[:150]):
        assert any(prefix[i + k] - n in records for k in (1, 2))

    # The proof needs only explicit smaller witnesses, so any finite pool suffices
    # if the final assertions succeed. A witness's own record status is immaterial.
    pool = list(weak_records(comparison_pool(SMALL_PRIMES[:11], 10**22, 13)))
    numbers, counts = zip(*pool)

    def ruled_out(number, divisors):
        i = bisect_left(numbers, number)
        return i > 0 and counts[i - 1] > divisors

    primes, caps = zip(*TAIL_CAPS)
    survivors = []
    for exponents in product(*(range(cap + 1) for cap in caps)):
        n = prod(prime**e for prime, e in zip(primes, exponents))
        divisors = prod(e + 1 for e in exponents)
        if not ruled_out(n, divisors):
            survivors.append(n)

    assert len(survivors) == 103
    for n in survivors:
        for neighbor in (n - GAP, n + GAP):
            if neighbor > 0:
                assert ruled_out(neighbor, divisor_count(neighbor))

    print(f"The first 150 indices have positive witnesses. L(151) = {GAP:,}.")
    print(f"Checked {prod(cap + 1 for cap in caps):,} exponent tuples and "
          f"all positive neighbors of {len(survivors)} surviving candidates.")


if __name__ == "__main__":
    main()
