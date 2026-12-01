from bisect import bisect_right
from fractions import Fraction
from math import isqrt,prod
from hashlib import sha256
from sys import set_int_max_str_digits
set_int_max_str_digits(0)
def primes(bound):
    flags=bytearray([1])*(bound+1)
    flags[:2]=bytes(2)
    for i in range(2,isqrt(bound)+1):
        if flags[i]:
            flags[i*i::i]=bytes(len(flags[i*i::i]))
    return [i for i in range(bound+1) if flags[i]]
def local(p,e):
    return Fraction(p**(e+1)-1,(p-1)**2*p**(e-1))
exponents={2:17,3:10,5:7,7:6,11:4,13:4,17:4,19:4}
ps=primes(100000)
for p in ps:
    if 23<=p<=47: exponents[p]=3
    if 53<=p<=277: exponents[p]=2
support=7580
extra=prod(p**(e-1) for p,e in exponents.items())
target=prod(ps[:support])*extra
primorials=[1]
for missing in ps:
    value=primorials[-1]*missing
    if value>target:break
    primorials.append(value)
last_support=len(primorials)-1
cut=next(i+1 for i,p in enumerate(ps) if p*p>=missing)

checks = [(2, {2: 3, 3: 1, 11: 1, 277: -1}), (3, {2: 1, 3: 2, 19: -1}), (5, {3: 1, 5: 1, 19: -1}), (7, {3: 1, 7: 1, 11: 1, 277: -1}), (19, {2: 2, 3: 1, 19: 1, 277: -1}), (47, {2: 1, 3: 1, 11: 1, 19: -1, 47: 1, 277: -1}), (277, {3: 1, 19: -1, 47: -1, 277: 1}), (77153, {3: 1, 19: -1, 47: -1, 277: -1, 77153: 1})]
can_delete = [q for j,q in enumerate(ps[:support])
              if exponents.get(q,1) > (exponents.get(ps[j+1],1) if j+1<support else 0)]
assert [p for p,_ in checks] == can_delete
for deleted, changes in checks:
    size_ratio=Fraction(1)
    score_ratio=Fraction(1)
    for q,delta in changes.items():
        current=(exponents.get(q,1) if q<=ps[support-1] else 0) - (q==deleted)
        future=current+delta
        assert current>=0 and future>=0 and q in ps
        size_ratio*=Fraction(q)**delta
        score_ratio*=(local(q,future) if future else 1)/(local(q,current) if current else Fraction(1))
    assert size_ratio<1 and score_ratio>=1
    print('verified smaller witness for',deleted)
print('All',support,'prime quotients covered.')
