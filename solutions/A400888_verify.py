"""Verify the remaining A400888 targets through 10**12 using exact integer witnesses."""

from collections import Counter
from math import gcd


def content(run_length: int, pairs: int) -> int:
    """Content after alternating zero/one runs, shortening the final one run by one."""
    p, q = 1, 1
    for _ in range(pairs):
        q += run_length * p
        p += run_length * q
    zeros = pairs * run_length
    ones = zeros - 1
    return gcd(p - q - zeros, q + ones)


def verify(limit: int) -> Counter:
    """The Lean theorem covers the complement of the progression for every limit."""
    counts = Counter()
    for target in range(185997, limit + 1, 333330):
        if target % 9 == 0 and content(target // 3, 3) == target:
            counts['six shortened runs'] += 1
            continue
        for pairs in (8, 10, 11, 14):
            if content(target, pairs) == target:
                counts[2 * pairs] += 1
                break
        else:
            raise ValueError(f'No witness found for {target}')
    return counts


if __name__ == '__main__':
    limit = 10**12
    counts = verify(limit)
    print(f'{sum(counts.values()):,} progression members verified through {limit:,}')
    print(dict(counts))
