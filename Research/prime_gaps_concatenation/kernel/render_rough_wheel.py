"""Generate a segmented partial sieve. Lean verifies the masks and all boundary totals."""
from pathlib import Path
import math,sys
from render_ranges import paired
from render_frozen import prime_counts

def generate(folder,prefix,tiles,width,upper,group=24,backup_module="SmallCache"):
    w=Path(folder)
    assert tiles>0 and width>0 and width%16==0 and width<65535 and upper>=7
    span=30*(width//8);cap=tiles*span
    flags=prime_counts(upper)
    primes=[p for p in range(7,upper+1) if flags[p]]
    totals={p:0 for p in primes}; ranges={p:[] for p in primes}
    tag='FiroozCount.'+prefix
    def write(name,deps,ls):
        (w/(name+'.lean')).write_text('\n'.join(['import '+d for d in deps]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace '+tag,'open Wheel30']+ls+['end '+tag])+'\n')
        return name
    cells=[];stages={}
    for j in range(tiles):
        lo=j*span;hi=lo+span;base=j*width
        survive=bytearray(int(math.gcd(i,30)==1) for i in range(1,31))*(span//30)
        prev=5;lastname='SegmentedRough';tile=[]
        for start in range(0,len(primes),group):
            ls=[]
            if start==0:
                ls+=[f'def mask{j}_5 : ℕ := 2^{width}-1',f'theorem good{j}_5 : RoughTile mask{j}_5 {base} {width} (5:ℕ).factorial := factorial_start {base} {width}']
            for p in primes[start:start+group]:
                first=(-(lo+1))%p
                if first<span:survive[first::p]=bytes(1+(span-1-first)//p)
                b=totals[p];a=b+survive.count(1);totals[p]=a
                ident=f'{j}_{p}';prior=f'{j}_{prev}'
                expr=f'strike mask{prior} {width} {base} (sweepRow {width} {p})'
                ls+=[f'def mask{ident} : ℕ := eval% {expr}',f'theorem mask_ok{ident} : mask{ident}={expr} := by decide +kernel',
                     f'theorem good{ident} : RoughTile mask{ident} {base} {width} ({p}:ℕ).factorial := by',
                     f'  rw [mask_ok{ident}];exact strike_prime good{prior} (by decide +kernel) (by decide) (by decide) (by decide +kernel)',
                     f'def prefix{ident} : ℕ := eval% compactWords mask{ident} {width//16}',
                     f'theorem pref_ok{ident} : prefix{ident}=compactWords mask{ident} {width//16} := by decide +kernel',
                     f'def slab{ident} : RoughRange {p} {lo} {hi} {b} {a} :=',
                     f'  roughWheelSlice (base:={base}) (n:={width//16}) (by decide) (by decide) (by decide) (by decide)',
                     f'    good{ident} pref_ok{ident} (by decide +kernel)']
                ranges[p].append('slab'+ident);prev=p
            name=prefix+f'T{j}G{start//group}'
            lastname=write(name,[lastname],ls);stages.setdefault(start//group,[]).append(name)
            tile.append(name)
        cells.append(tile)
    selectors=[];deps=[]
    for start in range(0,len(primes),group):
        gs=primes[start:start+group]
        ls=[f'def access{p} : PhiAccess {p} {cap} := roughAccess '+paired(ranges[p],lambda a,b:f'(joinRough {a} {b})') for p in gs]
        deps.append(write(prefix+f'Access{start//group}',[r[start//group] for r in cells],ls))
        selectors.extend(f'  | {p} => some access{p}' for p in gs)
    ls=[f'def select : (p : ℕ)→Option (PhiAccess p {cap})']+selectors+['  | _ => none']
    if cap>=510510 and upper>=17:
        ls+=['def wheel17 (x : ℕ) := periodicAccess 510510 92160 access17 x',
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
    done=write(prefix+'Table',deps+[backup_module],ls)
    with (w/(done+'.lean')).open('a') as f:f.write(f'#print axioms {tag}.valid\n')
    for s,modules in stages.items():(w/(prefix+f'-wave{s}.txt')).write_text('\n'.join(modules)+'\n')
    (w/(prefix+'-access.txt')).write_text('\n'.join(deps)+'\n')
    print(f'{len(primes)} sieve levels, {tiles} tiles, {len(stages)} waves, natural cap {cap}',flush=True)
if __name__=='__main__':generate(Path(__file__).parent,sys.argv[1],*map(int,sys.argv[2:]))
