"""Generate exact partial-sieve access at selected prime levels with decreasing bounds."""
from pathlib import Path
import math
from render_ranges import paired
from render_frozen import prime_counts

def make(w,name,bounds,lanes,backup):
    w=Path(w);width=16*lanes;span=30*(width//8)
    assert width<65535 and bounds and sorted(bounds)==list(bounds)
    limits={p:((cap+span-1)//span)*span for p,cap in bounds.items()}
    keys=list(limits)
    assert all(limits[a]>=limits[b] for a,b in zip(keys,keys[1:]))
    signs=prime_counts(keys[-1]);assert all(signs[p] for p in keys)
    def write(label,deps,ls):
        m=name+label
        (w/(m+'.lean')).write_text('\n'.join(['import '+d for d in deps]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace FiroozCount.'+name,'open Wheel30']+ls+['end FiroozCount.'+name])+'\n')
        return m
    cut=[];before=6;panel_modules=[]
    for p in keys:
        lo=before+1;hi=p+1
        ls=[f'def ps{p} : List ℕ := eval% desc fastPrime {lo} {hi-lo}',
            f'theorem ps{p}_ok : ps{p}=desc fastPrime {lo} {hi-lo} := by decide +kernel',
            f'def rows{p} := eval% ps{p}.map (sweepRow {width})',
            f'theorem rows{p}_ok : rows{p}=ps{p}.map (sweepRow {width}) := by decide +kernel',
            f'def rest{p} : ℕ := eval% flags (ps{p}.map slot)',
            f'theorem rest{p}_ok : rest{p}=flags (ps{p}.map slot) := by decide +kernel',
            f'def panel{p} : PrimePanel {width} {lo} {hi} :=',
            f'  primePanel fastPrime (by decide) ps{p} ps{p}_ok (fun n _ _=>Bool.eq_iff_iff.mpr (by simp only [fastPrime_spec,decide_eq_true_eq])) rows{p} rows{p}_ok rest{p} rest{p}_ok']
        panel_modules.append(write(f'Level{p}',['PartialPanels'],ls))
        cut.append([q for q in range(lo,hi) if signs[q]]);before=p
    count={p:0 for p in keys};slabs={p:[] for p in keys};refs={p:[] for p in keys};tiles=[]
    initial=bytearray(int(math.gcd(i,30)==1) for i in range(1,31))*(span//30)
    for j in range(max(limits.values())//span):
        base=j*width;lo=j*span;hi=lo+span;survive=bytearray(initial)
        ls=[f'def bits{j}_6 : ℕ := 2^{width}-1',
            f'theorem mask{j}_6 : RoughTile bits{j}_6 {base} {width} (6:ℕ).factorial := start_six {base} {width}']
        prev=6;active=[]
        for i,p in enumerate(keys):
            if hi>limits[p]:break
            active.append(p)
            for q in cut[i]:
                first=(-(lo+1))%q
                if first<span:survive[first::q]=bytes(1+(span-1-first)//q)
            b=count[p];a=b+survive.count(1);count[p]=a;v=f'{j}_{p}';old=f'{j}_{prev}'
            expr=f'roughStrike panel{p} bits{old} {base}'
            ls += [f'def bits{v} : ℕ := eval% {expr}',f'theorem match{v} : bits{v}={expr} := by decide +kernel',
                f'theorem mask{v} : RoughTile bits{v} {base} {width} ({p}:ℕ).factorial := by',
                f'  rw [match{v}];exact roughStrike_ok mask{old} (by decide) panel{p}',
                f'def tab{v} : ℕ := eval% compactWords bits{v} {lanes}',
                f'theorem tabOK{v} : tab{v}=compactWords bits{v} {lanes} := by decide +kernel',
                f'def slab{v} : RoughRange {p} {lo} {hi} {b} {a} :=',
                f'  roughWheelSlice (base:={base}) (n:={lanes}) (by decide) (by decide) (by decide) (by decide)',
                f'    mask{v} tabOK{v} (by decide +kernel)']
            slabs[p].append('slab'+v);prev=p
        tile=write('Tile'+str(j),panel_modules[:len(active)],ls);tiles.append(tile)
        for p in active:refs[p].append(tile)
    all_access=[];panes=[]
    for p in keys:
        blocks=[]
        for j in range(0,len(slabs[p]),32):
            ns=slabs[p][j:j+32]
            m=f'group{p}_{j}'
            joined=paired(ns,lambda a,b:f'(joinRough {a} {b})')
            panes.append(write(f'Access{p}At{j}',refs[p][j:j+32],[f'def {m} := {joined}']))
            blocks.append(m)
        joined=paired(blocks,lambda a,b:f'(joinRough {a} {b})')
        deps=[name+f'Access{p}At{j}' for j in range(0,len(slabs[p]),32)]
        all_access.append(write(f'Access{p}',deps,[f'def access{p} : CappedPhi {p} := ⟨{limits[p]},roughAccess {joined}⟩']))
    ls=['def select : (a : ℕ)→Option (CappedPhi a)']+[f'  | {p} => some access{p}' for p in keys]+['  | _ => none',
        f'def cache := extraRough select {backup}.cache',f'theorem valid : CacheSound cache := extraRough_ok select {backup}.valid']
    tab=write('Table',all_access+[backup+'Table'],ls)
    with (w/(tab+'.lean')).open('a') as f:f.write(f'#print axioms FiroozCount.{name}.valid\n')
    for stage,ls in [('levels',panel_modules),('tiles',tiles),('ranges',panes),('access',all_access),('table',[tab])]:
        (w/(name+'-'+stage+'.txt')).write_text('\n'.join(ls)+'\n')
    print(f'{name}: {len(keys)} prime levels, {len(tiles)} tiles, {sum(map(len,slabs.values()))} certified ranges, cap {limits[keys[0]]}',flush=True)

def endpoint(w,e,y,baseline,cap,spacing,backup="MillionRough"):
    x=10**e-1
    maxp=math.isqrt(math.isqrt(x))
    primes=[q for q,z in enumerate(prime_counts(maxp+100)) if z]
    bounds={}
    for i,p in enumerate(primes):
        if p<23 or i%spacing or i+1==len(primes):continue
        n=primes[i+1]
        need=min(cap,x//(y+1),x//(n*n))
        if need>baseline:bounds[p]=need
    make(w,'Extra'+str(e),bounds,2048,backup)

if __name__=='__main__':
    import sys
    endpoint(Path(__file__).parent,*map(int,sys.argv[1:]))
