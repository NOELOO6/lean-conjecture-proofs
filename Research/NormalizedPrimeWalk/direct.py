"""Direct check of every odd integer, independent of the large factor searches."""
from math import isqrt
import sys
bound = int(sys.argv[1]) if len(sys.argv)>1 else 1000000
least = list(range(bound+1))
for prime in range(2,isqrt(bound)+1):
    if least[prime] == prime:
        for n in range(prime*prime,bound+1,prime):
            if least[n] == n:
                least[n] = prime
indices = {p:i for i,p in enumerate(p for p in range(2,bound+1) if least[p]==p)}
matches = []
for n in range(3,bound+1,2):
    x = n
    ordinary = []
    while x>1:
        p = least[x]
        ordinary.append(indices[p])
        x //= p
    # Compute the walk in the original order, from the leading bit down.
    walked = [0]
    for bit in bin(n)[3:]:
        if bit == '0':
            walked.insert(0,0)
        else:
            walked = [j+1 for j in walked]
    lo1 = min(ordinary)
    lo2 = min(walked)
    if [i-lo1 for i in ordinary] == [i-lo2 for i in walked]:
        matches.append(n)
assert all(least[n]==n and n&(n+1)==0 for n in matches)
expected=[n for n in range(3,bound+1,2) if n&(n+1)==0 and least[n]==n]
assert matches == expected
print(f'Direct odd-index check through {bound}: {matches}')
