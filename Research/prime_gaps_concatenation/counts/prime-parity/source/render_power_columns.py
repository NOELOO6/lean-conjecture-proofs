"""Generate integer root bounds and let the Lean prime-count oracle determine the correction."""
from pathlib import Path
import sys

def kth_root(x, k):
    lo, hi = 1, 1 << ((x.bit_length() + k - 1) // k)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid**k <= x:
            lo = mid
        else:
            hi = mid
    return hi if hi**k <= x else lo

def render(exponent):
    x = 10**exponent - 1
    cap = x.bit_length() - 1
    roots = [kth_root(x, k) for k in range(2,cap+1)]
    given = {5:108,14:670121,15:1962689}[exponent]
    oracle_degree = 5 if exponent == 5 else 14
    oracle = f'WordCert{oracle_degree}'
    module = f'CheckedPrimePowers{exponent}'
    lines = [f'import Word{oracle_degree}Table','import PowerColumns','set_option maxHeartbeats 0',
             'set_option maxRecDepth 100000',f'namespace FiroozCount.{module}',
             f'def roots (k : ℕ) := if k=1 then {x} else ({roots} : List ℕ).getD (k-2) 0',
             f'theorem higher : PrimeParity.primePowers {x}=({x}:ℕ).primeCounting+{given} :=',
             f'  PrimeParity.higher_certificate (n:={cap-1}) roots {oracle}.pc {oracle}.oracle',
             '    (by decide) (by decide) (by decide +kernel) (by decide +kernel) (by decide +kernel)',
             f'end FiroozCount.{module}',f'#print axioms FiroozCount.{module}.higher']
    Path(module+'.lean').write_text('\n'.join(lines)+'\n')

if __name__ == '__main__':
    for argument in sys.argv[1:]:
        render(int(argument))
