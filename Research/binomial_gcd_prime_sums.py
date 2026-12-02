"""Independent odd-only Eratosthenes sieve for the two reciprocal certificates."""
from math import isqrt

cap = 68_000_000
scale = 10**12
live = bytearray(b'\x01') * ((cap + 1) // 2)
live[0] = 0
for p in range(3, isqrt(cap) + 1, 2):
    if live[p // 2]:
        start = p*p//2
        live[start::p] = bytes((len(live)-1-start)//p+1)
for residue,expected_last,expected_sum in [(1,67902421,465039089235),(5,67862189,494334293863)]:
    count = total = 0
    for p in range(residue+12,cap+1,12):
        if live[p//2]:
            count += 1
            total += 1 + (scale-1)//p
            if count == 10**6:
                assert (p,total)==(expected_last,expected_sum)
                assert 2*total<scale
                print(residue,count,p,total,flush=True)
                break
    else:
        raise AssertionError("insufficient search range")
