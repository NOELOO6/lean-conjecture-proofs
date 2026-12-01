"""Generate untrusted factor hints for a wheel tile and their kernel-checked declarations."""
from math import isqrt
from pathlib import Path
import sys
from render_frozen import prime_counts
from render_revealed import checks
from render_forest import emit
residues=(1,7,11,13,17,19,23,29)
def planes(values):
    width=len(values);assert width%8==0
    return [int.from_bytes(bytes(sum(((values[i+k]>>bit)&1)<<k for k in range(8)) for i in range(0,width,8)),'little') for bit in range(max(values).bit_length())]
def lit(values):
    return '['+', '.join(hex(v) for v in values)+']'
def ordinal(w,width):
    coords=[30*(i//8)+residues[i%8] for i in range(width)]
    ns='CensusOrd'+str(width)
    emit(w,ns+'Coords',ns,['CensusFactors','DagCount'],['open ParallelFactors', 'def coord : List ℕ := '+lit(planes(coords)),
       'def test (i : ℕ) := decide (read coord i=Wheel30.value i)'])
    mod=checks(w,ns,'Ord','test',width,[ns+'Coords'],tile=2048,packet=32)
    return ns,mod
def tile(w,width,start):
    assert width%8==0 and start>=1
    base=30*start;natural=30*(width//8)
    divisors=[0]*natural
    for p,flag in enumerate(prime_counts(isqrt(base+natural))):
        if not flag or p<=5:continue
        for n in range(max((base+p-1)//p*p,p*p),base+natural,p):
            if not divisors[n-base]:divisors[n-base]=p
    values=[base+30*(k//8)+residues[k%8] for k in range(width)]
    a=[divisors[n-base] or 1 for n in values];b=[n//d for n,d in zip(values,a)]
    assert all(v==u*t and t>1 for v,u,t in zip(values,a,b))
    mask=int.from_bytes(bytes(sum((a[i+k]==1)<<k for k in range(8)) for i in range(0,width,8)),'little')
    pre='CensusOrd'+str(width);ns=f'CensusPacket{width}At{start}'
    emit(w,ns+'Data',ns,[pre+'OrdDone'],['open ParallelFactors', 'def factors : List ℕ := '+lit(planes(a)),
        'def complementary : List ℕ := '+lit(planes(b)),f'def mask : ℕ := {hex(mask)}'])
    emit(w,ns+'Check',ns,[ns+'Data'],['open ParallelFactors',
       f'theorem covers_primes (i : ℕ) (h : i<{width}) (prime : (Wheel30.value (8*{start}+i)).Prime) : mask.testBit i=true := by',
       f'  have eq : mask=ParallelFactors.flags {width} factors complementary := by decide +kernel',
       f'  rw [eq];apply covers (coords:={pre}.coord) (start:={start}) _ (by decide) _ i h prime',
       f'  · intro j hj;exact of_decide_eq_true ({pre}.allOrd j hj)',
       '  · decide +kernel'])
    with (w/(ns+'Check.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{ns}.covers_primes\n')
    print(f'{ns}: {sum(v==1 for v in a)} candidate primes, {width} wheel slots, largest factor={max(a)}',flush=True)
    return ns
if __name__=='__main__':
    op=sys.argv[1];width=int(sys.argv[2])
    if op=='ordinal':ordinal(Path.cwd(),width)
    elif op=='tile':tile(Path.cwd(),width,int(sys.argv[3]))
