"""Generate bounded primality-mask checks for all factor and index lookups."""
from pathlib import Path
import math
from render_ranges import paired
def make(w,prefix,y,size=32768):
    rows=y//size+1;depth=max(7,math.isqrt(rows*size-1));ns='FiroozCount.'+prefix
    out=[]
    def write(label,deps,ls):
        m=prefix+label;out.append(m)
        (w/(m+'.lean')).write_text('\n'.join(['import '+d for d in deps]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace '+ns]+ls+['end '+ns])+'\n')
        return m
    base=write('FlagSeed',['PrimeFlagRange'],[
        f'def flagPrimes : List ℕ := eval% fastList {depth}',f'theorem flagPrimes_ok : flagPrimes=fastList {depth} := by decide +kernel',
        f'def flagRows := eval% flagPrimes.map (rowOf {size})',f'theorem flagRows_ok : flagPrimes.map (rowOf {size})=flagRows := by decide +kernel',
        'def restoreFlags := eval% flags flagPrimes','theorem restoreFlags_ok : flags flagPrimes=restoreFlags := by decide +kernel'])
    slices=[];panels=[]
    for j in range(rows):
        lo=j*size;hi=lo+size
        expr=f'primeBits {size} {lo} flagRows restoreFlags'
        panels.append(write(f'FlagPart{j}',[base],[f'def flagBits{j} : ℕ := eval% {expr}',f'theorem flagBits_ok{j} : {expr}=flagBits{j} := by decide +kernel',
            f'def flagPart{j} : PrimeFlags {lo} {hi} := by',
            f'  apply flagsBlock (w:={size}) (y:={depth}) (bits:=flagBits{j}) flagPrimes_ok _ (by decide) (by decide)',
            f'  rw [flagRows_ok,restoreFlags_ok];exact flagBits_ok{j}']))
        slices.append('flagPart'+str(j))
    combined=paired(slices,lambda a,b:f'(joinFlags {a} {b})')
    name=write('Flags',panels,[f'def boundedFlags : PrimeFlags 0 {rows*size} := {combined}',
        'def primeBit := boundedFlags.test',f'theorem primeBit_ok (n : ℕ) (fits : n≤{y}) : primeBit n=decide n.Prime := boundedFlags.correct n (by omega) (by omega)'])
    return name,out
