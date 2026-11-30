"""Check semiprime inputs using the primes nearest the square root.

The Miller–Rabin screen only discards composites. Each retained prime is
independently certified using a complete Lucas certificate.
"""
from functools import cache
from math import gcd, isqrt, prod
from subprocess import run
import sys

limit_bits = int(sys.argv[1]) if len(sys.argv) > 1 else 128
small_bound = 1000000
small = bytearray([1]) * (small_bound+1)
small[:2] = bytes(2)
for p in range(2, isqrt(small_bound)+1):
    if small[p]:
        small[p*p::p] = bytes((small_bound-p*p)//p+1)
certify = set()

@cache
def plausible(n):
    if n <= small_bound:
        return bool(small[n])
    if any(n % p == 0 for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31)):
        return False
    odd = n-1
    while odd % 2 == 0:
        odd //= 2
    for a in (2, 3, 5):
        x = pow(a, odd, n)
        e = odd
        if x == 1:
            continue
        while x != n-1 and e < n-1:
            x = x*x % n
            e *= 2
        if x != n-1:
            return False
    certify.add(n)
    return True

@cache
def previous(n):
    if n < 2:
        return 0
    if n == 2:
        return 2
    if n % 2 == 0:
        n -= 1
    while n > 2 and not plausible(n):
        n -= 2
    return n

@cache
def following(n):
    if n <= 2:
        return 2
    n |= 1
    while not plausible(n):
        n += 2
    return n

tested = 0
pairs = 0
matches = []
for length in range(3, limit_bits+1):
    for trailing in range(1, length-1):
        n = (1<<length)-1-(1<<trailing)
        gap = length-trailing-2
        root = isqrt(n)
        tested += 1
        if gap == 0:
            if root*root == n and plausible(root):
                matches.append(n)
            continue
        below = []
        above = []
        lo, hi = root, root+1
        for _ in range(gap):
            lo = previous(lo)
            if lo < 2:
                break
            below.append(lo)
            lo -= 1
        for _ in range(gap):
            hi = following(hi)
            above.append(hi)
            hi += 1
        for j, p in enumerate(below):
            pairs += 1
            if p*above[gap-j-1] == n:
                matches.append(n)
print(f'{tested} binary candidates, {pairs} candidate neighboring prime products, {len(certify)} large primes to certify',flush=True)

# Factorization is a hint. Verify every product and prove every factor prime.
pending = sorted(certify)
factorizations = {}
while pending:
    next_pending = set()
    for first in range(0,len(pending),1000):
        batch = pending[first:first+1000]
        result = run(['factor'],input='\n'.join(str(q-1) for q in batch)+'\n',
                     text=True,capture_output=True,check=True)
        for q, line in zip(batch,result.stdout.splitlines(),strict=True):
            left, parts = line.split(':')
            factors = [int(x) for x in parts.split()]
            assert int(left) == q-1 and prod(factors) == q-1
            factorizations[q] = set(factors)
            for r in set(factors):
                if r <= small_bound:
                    assert small[r]
                elif r not in factorizations:
                    next_pending.add(r)
    pending = sorted(next_pending - factorizations.keys())
for q, factors in sorted(factorizations.items()):
    for r in factors:
        assert (r <= small_bound and small[r]) or (r in factorizations and r < q)
        for a in range(2,10000):
            if pow(a,q-1,q) == 1 and gcd(pow(a,(q-1)//r,q)-1,q) == 1:
                break
        else:
            raise ValueError(f'No Lucas primality witness for {q}, factor {r}')
print(f'Certified {len(factorizations)} large primes including recursive factors; matches {matches}; all odd semiprimes below 2^{limit_bits}.',flush=True)
