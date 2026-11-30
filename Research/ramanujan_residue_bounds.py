"""Exhaust the finite part of the four Ramanujan-prime comparisons."""
from math import isqrt

LIMIT = 2**18
prime = bytearray([1]) * (LIMIT + 1)
prime[:2] = b'\0\0'
for p in range(2, isqrt(LIMIT) + 1):
    if prime[p]:
        prime[p*p::p] = bytes((LIMIT - p*p)//p + 1)

for modulus, residue in [(3, 1), (3, 2), (4, 1), (4, 3)]:
    all_count = residue_count = 0
    failures = []
    for x in range(LIMIT):
        all_count += prime[x]
        residue_count += prime[x] and x % modulus == residue
        if x % 2 == 0:
            all_count -= prime[x//2]
            residue_count -= prime[x//2] and x//2 % modulus == residue
        if all_count//3 > residue_count:
            failures.append((x, all_count, residue_count))
    assert not failures, (modulus, residue, failures)
    print(modulus, residue, "verified through", LIMIT - 1)
