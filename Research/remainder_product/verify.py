"""Reproduce the finite part of the proof of A180493 using integer arithmetic only."""
from math import factorial, gcd, isqrt, prod

THRESHOLD = 64_000_000_000
MODULUS = 60
SMALL = 251
LISTED = set(range(1, 20)) | set(range(21, 28)) | {29, 30, 35, 38, 39, 40, 53}

def prime(n):
    if n < 2 or n % 2 == 0:
        return n == 2
    return all(n % d for d in range(3, isqrt(n) + 1, 2))

def divides(p):
    remainders = prod(p % k for k in range(2, p))
    return factorial(p) % remainders == 0

def upper_coverage():
    gaps, cover = [], []
    for a in range(MODULUS):
        if gcd(a, MODULUS) != 1:
            continue
        p = SMALL + (a - SMALL) % MODULUS
        while p < THRESHOLD:
            bound = (p - 1) // 7
            q = bound - (bound - a) % MODULUS
            while 8 * q > p and not prime(q):
                q -= MODULUS
            if q <= 8 or 8 * q <= p:
                gaps.append(p)
                p += MODULUS
            else:
                assert q % MODULUS == p % MODULUS and prime(q) and 7 * q < p < 8 * q
                cover.append((p, q))
                p += ((8 * q - 1 - p) // MODULUS + 1) * MODULUS
    return gaps, cover

def main():
    small_primes = [p for p in range(2, SMALL) if prime(p)]
    found = {i for i, p in enumerate(small_primes, 1) if divides(p)}
    assert found == LISTED
    gaps, cover = upper_coverage()
    primes = [p for p in gaps if prime(p)]
    assert all(not divides(p) for p in primes)
    print(f"Small primes tested: {len(small_primes)}. Term indices: {sorted(found)}.")
    print(f"Cover intervals: {len(cover)}. Uncovered integers: {len(gaps)}; largest {max(gaps)}.")
    print(f"Directly checked primes in the gaps: {len(primes)}; largest {max(primes)}.")
    print(f"First input covered by the analytic theorem: {THRESHOLD}.")

if __name__ == "__main__":
    main()
