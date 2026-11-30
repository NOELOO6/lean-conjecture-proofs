"""Verify the complete finite prefix of OEIS A246780 using integer arithmetic.
Floating point proposes each candidate. Correctness uses only the sieve and
the outward-rounded fixed-point power comparisons below.
"""
from hashlib import sha256
from math import expm1, isqrt, log
S = 1 << 128

def primes_through(n):
    a = bytearray(b'\1') * (n+1)
    a[0:2] = b'\0\0'
    for p in range(2, isqrt(n)+1):
        if a[p]: a[p*p::p] = b'\0' * ((n-p*p)//p+1)
    return [i for i,b in enumerate(a) if b]

def enclosure(num,den,exponent):
    lo = S*num//den
    hi = -(-S*num//den)
    low = high = S
    while exponent:
        if exponent & 1:
            low = low*lo//S
            high = -(-high*hi//S)
        exponent >>= 1
        if exponent:
            lo = lo*lo//S
            hi = -(-hi*hi//S)
    return low,high

def materialize():
    B=[];records=[];digest=sha256()
    for n,p in enumerate(primes_through(400000),1):
        candidate = int(p*expm1(log(p)/n))
        while not (enclosure(p+candidate,p,n)[1]<=p*S
                    and enclosure(p+candidate+1,p,n)[0]>p*S):
            if enclosure(p+candidate,p,n)[0]>p*S:
                candidate-=1
            elif enclosure(p+candidate+1,p,n)[1]<=p*S:
                candidate+=1
            else:
                raise ArithmeticError((n,p,candidate,'increase the precision'))
        B.append(candidate)
        digest.update(f'{n} {p} {candidate}\n'.encode())
        if not records or candidate>records[-1][1]: records.append((n,candidate))
        if p>396738: break
    assert p>396738
    assert len(records)>=16
    assert all(value==j+5 for j,(_,value) in enumerate(records,1) if j>=16)
    print('checked primes, final prime, final b:',n,p,B[-1])
    print('number of records, last record, sixteenth record:',len(records),records[-1],records[15])
    print('first sixteen records:',records[:16])
    print('sha256 of n, p_n, b(n):',digest.hexdigest())

if __name__=='__main__': materialize()
