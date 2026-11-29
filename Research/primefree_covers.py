"""Count Fibonacci prime covers by grouping indistinguishable phase choices."""
from math import gcd, isqrt, lcm, prod
import sys

VSEMIRNOV = {2: 3, 3: 4, 5: 5, 7: 8, 17: 9, 11: 10, 61: 15, 47: 16,
             19: 18, 41: 20, 23: 24, 31: 30, 107: 36, 1103: 48,
             2521: 60, 181: 90, 541: 90}
NICOL = {p: m for p, m in VSEMIRNOV.items() if p not in (107, 181, 541)}
NICOL.update({53: 27, 109: 27, 5779: 54})

def count(primes):
    packet = sorted(primes.items(), key=lambda item: (item[1], item[0]))
    periods = [m for _, m in packet]
    length = lcm(*periods)
    all_bits = (1 << length) - 1
    masks = [[sum(1 << k for k in range(t, length, m)) for t in range(m)]
             for m in periods]
    for p, m in packet:
        a, b = 0, 1
        for j in range(1, m + 1):
            a, b = b, (a + b) % p
            assert (a == 0) == (j == m)
    remaining = [prod(p + 1 for p, m in packet[j:]) for j in range(len(packet)+1)]
    def search(j, missing, history):
        if not missing:
            return remaining[j]
        if sum(max((missing & mask).bit_count() for mask in options)
               for options in masks[j:]) < missing.bit_count():
            return 0
        p, m = packet[j]
        classes = {}
        for t in range(m):
            key = tuple(gcd(t-s, gcd(m, n)) for n, s in history)
            if key in classes:
                classes[key][1] += 1
            else:
                classes[key] = [t, 1]
        result = 0
        for t, size in classes.values():
            result += size * search(j+1, missing & ~masks[j][t], history+[(m,t)])
        if p+1 > m:
            result += (p+1-m) * search(j+1, missing, history)
        return result
    return search(0, all_bits, []), remaining[0]

def verify_adjacent_rows():
    primes = [2, 3, 5, 7, 17, 11, 47, 19, 61, 23, 41, 31, 1103, 107, 181, 541, 2521]
    phases = [0, 2, 3, 4, 1, 5, 8, 13, 11, 16, 17, 29, 32, 7, 79, 61, 47]
    x = [0, 1, 1, 4, 3, 1, 13, 15, 10, 5, 5, 19, 372, 42, 120, 213, 2520]
    y = [1, 1, 4, 6, 0, 3, 0, 9, 55, 0, 2, 3, 7, 56, 59, 348, 1679]
    row = 301002015710492190141651019646097650244999300992740978457
    def beat(n):
        return (n + isqrt(5*n*n)) // 2
    first_floor = beat(row)
    assert beat(row+1) == first_floor+1
    assert gcd(row-1, first_floor) == gcd(row, first_floor+1) == 1
    assert [(row-1) % p for p in primes] == x
    assert [first_floor % p for p in primes] == y
    for i in range(720):
        assert any((i-t) % VSEMIRNOV[p] == 0 for p, t in zip(primes, phases))
    for p, t, a, b in zip(primes, phases, x, y):
        for offset, shift in [(0, 9), (1, 13)]:
            u, v = (a+offset) % p, (b+offset) % p
            assert u or v
            for _ in range((t+shift) % VSEMIRNOV[p]):
                u, v = v, (u+v) % p
            assert u == 0


if __name__ == '__main__':
    verify_adjacent_rows()
    choices = {'vsemirnov': VSEMIRNOV, 'nicol': NICOL, 'combined': NICOL | VSEMIRNOV}
    for name in sys.argv[1:] or ['vsemirnov', 'nicol']:
        a, b = count(choices[name])
        print(name, a, b, flush=True)
