"""Generate bounded partial-sieve rank tables and the exact prime-row selector."""
from pathlib import Path
import math,sys
from render_frozen import prime_counts
from render_ranges import paired
w=Path(__file__).parent

def make(prefix,cap,width,maxprime):
    flags=prime_counts(maxprime)
    primes=[q for q in range(2,maxprime+1) if flags[q]]
    surviving=bytearray(b'\1')*(cap+1)
    surviving[0]=0
    count=cap//width
    assert count*width==cap and width%16==0 and width<65536
    modules=[];columns=[]
    def write(name,deps,ls):
        name=prefix+name;(w/(name+'.lean')).write_text('\n'.join(['import '+d for d in deps]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace FiroozCount.'+prefix]+ls+['end FiroozCount.'+prefix])+'\n')
        modules.append(name);return name
    for p in primes:
        surviving[p::p]=b'\0'*(cap//p)
        if p<7:continue
        name='Prime'+str(p)
        ls=[f'def ps{p} : List ℕ := eval% fastList {p}',f'theorem ps{p}_ok : ps{p}=fastList {p} := by decide +kernel',
            f'def rows{p} := eval% ps{p}.map (rowOf {width})',f'theorem rows{p}_ok : ps{p}.map (rowOf {width})=rows{p} := by decide +kernel']
        parts=[];before=0
        for j in range(count):
            lo=j*width;hi=lo+width;after=before+sum(surviving[lo+1:hi+1]);v=f'{p}_{j}'
            expr=f'RoughRank.roughBits {width} {lo} rows{p}'
            ls += [f'def mask{v} : ℕ := eval% {expr}',f'def table{v} : ℕ := eval% packedWords mask{v} 0 {width//16}',
              f'theorem raw{v} : mask{v}={expr} := by decide +kernel',
              f'theorem pre{v} : table{v}=packedWords mask{v} 0 {width//16} := by decide +kernel',
              f'def slab{v} : RoughRange {p} {lo} {hi} {before} {after} := by',
              f'  apply roughSlice (j:={j}) (lanes:={width//16}) (bits:=mask{v}) (table:=table{v}) ps{p}_ok (by decide) (by decide) _ pre{v} (by decide +kernel)',
              f'  rw [rows{p}_ok];exact raw{v}']
            parts.append('slab'+v);before=after
        ls += [f'def access{p} : PhiAccess {p} {cap} := roughAccess '+paired(parts,lambda l,r:f'(joinRough {l} {r})')]
        columns.append(write(name,['RoughRanges'],ls))
    eligible=[p for p in primes if p>=7]
    ls=[f'def select : (p : ℕ)→Option (PhiAccess p {cap})']+[f'  | {p} => some access{p}' for p in eligible]+['  | _ => none']
    if cap>=510510:
        ls += ['def wheel17 (x : ℕ) := periodicAccess 510510 92160 access17 x',
          'theorem wheel17_ok (x : ℕ) : wheel17 x=phi x (17:ℕ).factorial :=',
          '  periodicAccess_spec (k:=17) access17 (by decide) (by decide) (by decide +kernel) (by decide +kernel) (by decide +kernel) x',
          'def backup (p x : ℕ) := if p=17 then some (wheel17 x) else Small.cache p x',
          'theorem backup_ok : CacheSound backup := by',
          '  intro p x v prime h;unfold backup at h;split at h',
          '  · rename_i eq;subst p;simp only [Option.some.injEq] at h;rw [←h,wheel17_ok]',
          '  · exact Small.valid _ _ _ prime h',
          'def cache := cacheRanges select backup','theorem valid : CacheSound cache := cacheRanges_sound select backup_ok']
    else:
        ls+=['def cache := cacheRanges select Small.cache','theorem valid : CacheSound cache := cacheRanges_sound select Small.valid']
    done=write('Table',columns+['SmallCache'],ls)
    with (w/(done+'.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{prefix}.valid\n')
    (w/(prefix+'-rows.txt')).write_text('\n'.join(columns)+'\n')
    return done
if __name__=='__main__':make(sys.argv[1],*map(int,sys.argv[2:]))
