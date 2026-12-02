from sympy import isprime,divisor_sigma as s
import sys
for row in sys.stdin:
    if row.startswith('ID'):
        print(row,flush=True)
        continue
    k,*f=map(int,row.split())
    if all(map(isprime,f)):
        a,b=s(k+s(k)),s(k+1+s(k+1))
        if a==b and a%12: print('WITNESS',k,a,flush=True)
