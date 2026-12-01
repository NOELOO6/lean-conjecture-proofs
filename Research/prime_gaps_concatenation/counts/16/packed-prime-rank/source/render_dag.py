"""Generate an untrusted topologically sorted partial-sieve computation."""
from pathlib import Path
from array import array
from itertools import accumulate
import math,sys,os
from render_frozen import prime_counts
from render_ranges import paired
w=Path(__file__).parent
def balanced_choices(entries,argument,default):
    if not entries:return default
    if len(entries)==1:return entries[0][1]
    k=len(entries)//2;t=entries[k][0]
    return f'(if {argument}<{t} then {balanced_choices(entries[:k],argument,default)} else {balanced_choices(entries[k:],argument,default)})'

def generate(e,lookup,rough,capacity,maxprime,alpha=1,shared=None,extra_limits=None):
    x=10**e-1
    y=round(x**(1/3))
    while x>=(y+1)**3:y+=1
    y*=alpha
    limit=shared[2] if shared else max(math.isqrt(x),x//(y+1))
    sieve=prime_counts(limit)
    rank_step=256
    ranks=array('I',[0])
    for start in range(0,limit+1,rank_step):
        ranks.append(ranks[-1]+sieve.count(1,start,start+rank_step))
    def prime_rank(t):
        j=t//rank_step
        return ranks[j]+sieve.count(1,j*rank_step,t+1)
    primes=[q for q in range(2,y+1) if sieve[q]]
    width=256;mask=[(1<<(8*j))-1 for j in range(width+1)]
    bounds={p:capacity for p in primes if p<=maxprime}
    for p,cap in (extra_limits or {}).items():bounds[p]=max(bounds.get(p,0),cap)
    extent=max(bounds.values())
    active=bytearray([1])*(extent+1);active[0]=0
    caches={};periods={}
    for p in primes:
        if p>max(bounds):break
        active[p::p]=bytes(extent//p)
        if p<7 or p not in bounds:continue
        cap=bounds[p]
        counts=array('I',[0]);blocks=[]
        for lo in range(0,cap,width):
            block=int.from_bytes(active[lo+1:min(cap+1,lo+width+1)],'little')
            blocks.append(block);counts.append(counts[-1]+block.bit_count())
        caches[p]=(blocks,counts)
        if p in (13,17):
            period=30030 if p==13 else 510510
            if period<=cap:periods[p]=(period,sum(active[1:period+1]))
    def cached(p,n):
        if p in periods and n>bounds[p]:
            period,total=periods[p];k,n=divmod(n,period)
        else:k=total=0
        if p not in caches or n>bounds[p]:return None
        a,b=divmod(n,width);blocks,counts=caches[p]
        return k*total+counts[a]+((blocks[a]&mask[b]).bit_count() if b else 0)
    wheel13=[0]
    for j in range(1,30031):wheel13.append(wheel13[-1]+int(math.gcd(j,30030)==1))
    nodes=[];seen={}
    sys.setrecursionlimit(max(5000,2*len(primes)))
    def process(n,i):
        p=primes[i]
        if n==0:return (0,0)
        if n<=p:return (1,0)
        if n<=limit and n<(p+1)**2:return (1+prime_rank(n)-prime_rank(p),0)
        val=cached(p,n)
        if val is not None:return (val,0)
        if p==13:
            k,r=divmod(n,30030);return (k*5760+wheel13[r],0)
        key=(n,i)
        if key in seen:return seen[key]
        l,lr=process(n,i-1);r,rr=process(n//p,i-1);v=l-r
        ref=len(nodes)
        assert v>=0 and n<(1<<56) and ref<(1<<32)
        nodes.append(n|(p<<56)|(primes[i-1]<<80)|(v<<104)|(lr<<160)|(rr<<192))
        seen[key]=(v,ref)
        return (v,ref)
    ph,root=process(x,len(primes)-1)
    assert root==len(nodes)-1
    return write_trace(e, lookup, rough, shared, x, y, limit, primes, ph, root, nodes)

def write_trace(e, lookup, rough, shared, x, y, limit, primes, ph, root, nodes, mixed=False, forest=None, compressed=False, grid_compressed=False):
    prefix=forest[0] if forest else f'Dag{e}'
    ns='FiroozCount.'+prefix if forest else f'FiroozCount.D{e}'
    manifest=prefix if forest else f'dag{e}'
    groups={}
    def write(label,deps,ls,phase):
        name=prefix+label;groups.setdefault(phase,[]).append(name)
        (w/(name+'.lean')).write_text('\n'.join(['import '+d for d in deps]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace '+ns]+ls+['end '+ns])+'\n')
        return name
    P=64
    blobs=[];parts=[]
    words_per_module=128 if e>=14 else 32
    for start in range(0,len(nodes),P*words_per_module):
        entries=[]
        for a in range(start,min(start+P*words_per_module,len(nodes)),P):
            v=0
            for z in reversed(nodes[a:a+P]):v=(v<<224)|z
            entries.append((a//P,hex(v)))
        name='pages'+str(start//(P*words_per_module))
        blobs.append((start//P,name))
        parts.append(write('Data'+str(start//(P*words_per_module)),['DagCount'],[f'def {name} (j : ℕ) : ℕ := '+balanced_choices(entries,'j','0')],'data'))
    page=balanced_choices([(a,f'{v} j') for a,v in blobs],'j','0')
    source=lookup+'Cert'+str(e) if lookup=='Word' else 'R'+str(e)
    table_mod=f'{lookup}{e}Table'
    if shared:source,table_mod,limit=shared
    if forest:
        prefix,base=forest
        more=[base+'Input','PrimeLoss','HintedTrace']
        body=['open '+base, 'def pages (j : ℕ) : ℕ := '+page,f'def rows := pagedNode pages {P}',
              f'def test := hintNode {base}.quick {base}.gate {base}.pc {limit} rows']
        if compressed:
            more.append('CubicJump')
            body[-1]=f'def test := compressedNode {base}.quick {base}.gate {base}.pc Lmo{e}.atPrime {limit} {y} rows'
        if grid_compressed:
            more.append('GridPrimeJump')
            body[-1]=f'def test := gridNode {base}.quick {rough}.cache {base}.gate {base}.pc Lmo{e}.atPrime {limit} {y} rows' 

    else:
        prev=0
        for a,b in zip(primes[1:],primes):prev|=b<<(24*a)
        body=['def pages (j : ℕ) : ℕ := '+page,f'def rows := pagedNode pages {P}',
              f'def pc := {source}.pc',f'def previous (p : ℕ) := (0x{prev:x} >>> (24*p))%16777216',
              f'def gate := prevGate previous {y}',f'def quick := instantPhi {rough}.cache pc {limit}',
              f'theorem ranks : ∀ t≤{limit},pc t=t.primeCounting := {source}.oracle',
              'theorem admissible : GapSound gate := by',
              '  apply prevGate_sound ranks',
              f'  have check : batchCheck (fun p=>decide (previous p=0) || checkedGap pc {limit} p (previous p)) 0 {y+1}=true := by decide +kernel',
              '  intro p hp ne',
              f'  have h:=batchCheck_ok _ 0 {y+1} check p (by omega) (by omega)',
              '  simpa only [ne,decide_false,Bool.false_or] using h',
              'theorem leaves : ∀ x a v,quick x a=some v → v=phi x a.factorial :=',
              f'  fun _ _ _ h=>instantPhi_sound {rough}.valid ranks h',
              'def test := linkedNode quick gate rows']
        more=[]
        if shared:
            from render_node_gaps import build
            more=[build(w,e,y,primes,source,table_mod,limit)]
            body=body[:2]+[f'def quick := instantPhi {rough}.cache pc {limit}']+body[body.index('theorem leaves : ∀ x a v,quick x a=some v → v=phi x a.factorial :='):]
        if mixed:
            body[-1]=f'def test := mixedNode quick gate pc {limit} rows'
            more.append('JumpTrace')
        root_theorem='mixed_root' if mixed else 'phi_dag_root'
    common=write('Table',parts+[table_mod,rough+'Table']+more,body,'table')
    proofs=[];ranges=[];pack=int(os.environ.get("DAG_PACKET_SIZE","256"))
    assert 1<=pack<=256
    for g in range(0,len(nodes),pack*8):
        ls=[]
        for lo in range(g,min(g+pack*8,len(nodes)),pack):
            hi=min(lo+pack,len(nodes));b=f'b{lo}'
            ls += [f'theorem c{lo} : batchCheck test {lo} {hi-lo}=true := by decide +kernel',
                   f'theorem {b} : (i : ℕ) → ({lo} ≤ i) → (i < {hi}) → test i=true := batchCheck_ok _ _ _ c{lo}']
            ranges.append((lo,hi,b))
        proofs.append(write('Check'+str(g//(8*pack)),[common],ls,'checks'))
    ls=[]
    def merge(a,b):
        l,m,h=a;n,r,t=b;assert m==n
        z=f'b{l}_{r}'
        ls.append(f'theorem {z} : (i : ℕ) → ({l} ≤ i) → (i < {r}) → test i=true := check_join {h} {t}')
        return l,r,z
    # Bound the number of declarations in each intermediate module. Each
    # join preserves the complete closed-open interval of row indices.
    if len(proofs)>128:
        current=proofs
        current_ranges=ranges
        group=64
        level=0
        per_module=8
        while len(current)>64:
            merged_names=[];merged_ranges=[]
            for j in range(0,len(current),group):
                ls=[]
                chunk=current_ranges[j*per_module:(j+group)*per_module]
                joined=paired(chunk,merge)
                merged_names.append(write(f'Join{level}At{j}',current[j:j+group],ls,f'join{level}'))
                merged_ranges.append(joined)
            current,current_ranges=merged_names,merged_ranges
            level+=1;per_module=1
        proofs,ranges=current,current_ranges
        ls=[]
    lo,hi,proof=paired(ranges,merge)
    if forest:
        ls += [f'theorem sound (i : ℕ) (h : i<{len(nodes)}) : (rows i).val=phi (rows i).x (rows i).p.factorial :=',
               f'  hint_sound {base}.leaves {base}.admissible {base}.ranks (fun j hj=>{proof} j (Nat.zero_le _) hj) i h']
        if compressed:
            ls[-1]=f'  compressed_sound {base}.leaves {base}.admissible {base}.ranks Lmo{e}.index_actual (fun j hj=>{proof} j (Nat.zero_le _) hj) i h'
        if grid_compressed:
            ls[-1]=f'  grid_sound {base}.leaves {rough}.valid {base}.admissible {base}.ranks Lmo{e}.index_actual (fun j hj=>{proof} j (Nat.zero_le _) hj) i h' 

    else:
        ls += [f'theorem phi_result : phi {x} ({y}:ℕ).factorial={ph} :=',
           f'  {root_theorem} (index:={root}) (cap:={len(nodes)}) (p:={primes[-1]}) leaves admissible ranks',
           f'    (fun i h=>{proof} i (Nat.zero_le _) h) (by decide) (by decide +kernel)',
           '    (by decide) (by decide) (by decide +kernel)']
    last=write('Phi',proofs,ls,'result')
    with (w/(last+'.lean')).open('a') as f:f.write(f"#print axioms {ns}.{'sound' if forest else 'phi_result'}\n")
    for phase,l in groups.items():(w/f'{manifest}-{phase}.txt').write_text('\n'.join(l)+'\n')
    print(f'x={x}, cutoff={y}, phi={ph}, rows={len(nodes)}, maximum prime={primes[-1]}',flush=True)
    return ph
if __name__=='__main__':generate(int(sys.argv[1]),sys.argv[2],sys.argv[3],int(sys.argv[4]),int(sys.argv[5]))
