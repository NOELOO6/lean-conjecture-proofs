"""Generate independent partial-sieve loss blocks for a shifted prime count."""
from array import array
from bisect import bisect_left,bisect_right
from math import isqrt
from mmap import mmap,ACCESS_READ
from pathlib import Path
import os
import subprocess as sp
from render_wheel import parameters
from render_frozen import prime_counts
from render_linked_trace import Rows
from render_ranges import paired
from render_dag import balanced_choices
import render_dag

def grid_name():
    return 'Grid'+os.environ.get('LOSS_GRID','50')

def grid_extent():
    return {'Grid50':50380800,'Grid200':201523200,'Grid1000':1006141440}[grid_name()]

def input_name(e):
    if e!=5 and os.environ.get('LOSS_SCOPED'):
        return f'DirectIn{e}Rank{os.environ.get("LOSS_RANK","14")}{grid_name()}'
    return 'Loss'+str(e)

def atlas_name(e):
    if e!=5 and os.environ.get('LOSS_SCOPED'):
        return 'DirectAtlas'+grid_name()
    return 'LossAtlas'

def settings(e):
    x,y,_,_=parameters(e,4)
    if e==5:
        return x,y,17,73,316,'InnerCert5','Inner5Table','Atlas5'
    if e in (15,16):
        r=int(os.environ.get('LOSS_RANK','14'))
        assert r in (14,15,16)
        return x,y,37,isqrt(isqrt(x)),{14:1077203149,15:2499993750,16:11603983879}[r],f'WordCert{r}',f'Word{r}Table',atlas_name(e)
    raise ValueError(e)

def configuration(e,ps):
    if e==5:
        return {p:2880 for p in ps if p<=43}
    grid=grid_extent()
    caps={p:grid for p in ps if p<=7071}
    x,y,_,lim=parameters(13,2)
    for i,p in enumerate(ps[:-1]):
        if p>isqrt(isqrt(x))+74:break
        if p<23 or i%4:continue
        bound=min(lim,x//(y+1),x//ps[i+1]**2)
        if bound>1105920:caps[p]=max(caps.get(p,0),(bound+122879)//122880*122880)
    return caps

def emit(w,m,ns,deps,ls):
    (w/(m+'.lean')).write_text('\n'.join(['import '+d for d in deps]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace FiroozCount.'+ns]+ls+['end FiroozCount.'+ns])+'\n')

def inputs(w,e):
    w=Path(w);x,y,a,p,cap,oracle,mod,atlas=settings(e)
    pre=input_name(e)
    if e!=5:
        g=grid_name();span=grid_extent()
        emit(w,atlas+'Table',atlas,['HintedTrace','FixedWheel',g+'Table','Extra13Table','SegmentRoughTable'],[
            f'def mainGrid := guardedCache {span} {g}.cache',
            'def sparse := guardedCache 300000000 Extra13.cache',
            'def cache := cascadeCache mainGrid (cascadeCache sparse (extendedWheel SegmentRough.wheel17))',
            f'theorem valid : CacheSound cache := cascade_sound (guarded_cache_ok _ {g}.valid) (cascade_sound (guarded_cache_ok _ Extra13.valid) (extended_wheel_ok SegmentRough.wheel17_ok))'])
    rank='Lmo'+str(e)+'.smallRank' if e==5 else f'Lmo{e}.numericRank'
    good='Lmo'+str(e)+'.small_rank_ok' if e==5 else f'Lmo{e}.numeric_rank_ok'
    module=f'Lmo{e}Density' if e==5 else f'Quick{e}Rank'
    ls=[f'def pc := preferDense {rank} {oracle}.pc {y}',
        f'theorem ranks : ∀ t≤{cap},pc t=t.primeCounting := preferDense_ok {good} {oracle}.oracle',
        f'def more := cubicCache pc Lmo{e}.atPrime {cap} {y} 16',
        f'theorem more_ok : CacheSound more := fun p n v _ h=>cubic_cache_ok ranks Lmo{e}.index_actual 16 p n v h',
        f'def cache := cascadeCache {atlas}.cache more',
        f'theorem valid : CacheSound cache := cascade_sound {atlas}.valid more_ok',
        f'def quick := knownQuick cache pc Lmo{e}.primeBit {cap} {y}',
        f'theorem leaves : ∀ x a v,quick x a=some v → v=phi x a.factorial := fun _ _ _ h=>known_quick_ok valid ranks Lmo{e}.primeBit_ok h',
        ]
    if os.environ.get('LOSS_DIRECT'):
        ls+= [f'def gate := tableGap {rank} Lmo{e}.primeBit {y}',
              f'theorem admissible : GapSound gate := table_gap_ok {good} Lmo{e}.primeBit_ok']
        emit(w,pre+'Input',pre,['DirectLoss','HintedTrace','CubicSurvivors',atlas+'Table',module,mod,f'Lmo{e}Index'],ls)
        return
    small_ps=[q for q,flag in enumerate(prime_counts(p)) if flag]
    previous=dict(zip(small_ps[1:],small_ps))
    slabs=[(i//64,hex(sum(previous.get(q,0)<<(16*(q-i)) for q in range(i,min(i+64,p+1)))))
           for i in range(0,p+1,64)]
    ls+= ['def prevWords (j : ℕ) : ℕ := '+balanced_choices(slabs,'j','0'),
          'def previous (q : ℕ) := readField (prevWords (q/64)) (16*(q%64)) 16',
          f'def gate := prevGate previous {p}',
          f'def gapTest (q : ℕ) := decide (previous q=0) || checkedGap {rank} {y} q (previous q)']
    chunks=[]
    for lo in range(0,p+1,96):
        hi=min(p+1,lo+96);name=f'gap{lo}'
        ls.append(f'theorem {name} : ∀ i, {lo} ≤ i → i < {hi} → gapTest i=true := batchCheck_ok _ {lo} {hi-lo} (by decide +kernel)')
        chunks.append((lo,hi,name))
    def merge(a,b):
        l,m,h=a;n,r,t=b;assert m==n
        nm=f'gap{l}_{r}';ls.append(f'theorem {nm} : ∀ i, {l} ≤ i → i < {r} → gapTest i=true := check_join {h} {t}')
        return l,r,nm
    _,_,proof=paired(chunks,merge)
    ls += ['theorem admissible : GapSound gate := by',
           f'  apply prevGate_sound {good}', '  intro q h active',
           f'  have t:={proof} q (Nat.zero_le _) (by omega)',
           '  simpa only [gapTest,active,decide_false,Bool.false_or] using t']
    emit(w,pre+'Input',pre,['PrimeLoss','HintedTrace','CubicSurvivors',atlas+'Table',module,mod,f'Lmo{e}Index'],ls)

def generate(w,e,binary,lo,hi,profile=False,row=None,cutoff=None):
    w=Path(w).resolve();binary=Path(binary).resolve()
    x,y,a,p,cap,oracle,mod,atlas=settings(e)
    ps=[j for j,b in enumerate(prime_counts(y)) if b]
    tag=f'Loss{e}'
    if os.environ.get('LOSS_DIRECT'):
        assert row is None and cutoff is None
        p=y;tag+='Direct'
    if cutoff is not None:
        assert isqrt(y)<=cutoff<=p
        p=cutoff;tag+=f'Cut{cutoff}'
    if row is not None:
        assert row in ps and isqrt(y)<row<=p
        x//=row;p=row-1;a=row;tag+=f'Row{row}'
    lo=max(lo,bisect_right(ps,a));hi=min(len(ps),hi)
    assert lo<hi
    ns=f'{tag}From{lo}To{hi}';base=input_name(e)
    before=[ps[bisect_right(ps,min(p,q-1))-1] for q in ps[lo:hi]]
    limits=w/(ns+'.limits');queries=w/(ns+'.queries');answers=w/(ns+'.answers');data=w/(ns+'.bin')
    caps=configuration(e,ps)
    limits.write_text(''.join(f'{q} {c}\n' for q,c in sorted(caps.items())))
    queries.write_text(''.join(f'{x//q} {b}\n' for q,b in zip(ps[lo:hi],before)))
    jump=int(os.environ.get('LOSS_JUMP_BUDGET','0'))
    sp.run([str(binary),'forest',str(y),str(cap),str(limits),str(queries),str(data),str(answers),os.environ.get('LOSS_WHEEL_CUT','37'),'14000000','jumps','16']+([str(jump)] if jump else []),check=True)
    records=[tuple(map(int,l.split())) for l in answers.read_text().splitlines()]
    total=sum(r[3] for r in records);n=data.stat().st_size//28
    assert len(records)==hi-lo and all(r[0]==x//ps[lo+i] and r[1]==before[i] for i,r in enumerate(records))
    print(f'{ns}: {hi-lo} primes, {n} nodes, exact candidate loss {total}',flush=True)
    if profile:return
    if n:
        render_dag.w=w
        with data.open('rb') as f,mmap(f.fileno(),0,access=ACCESS_READ) as mapped:
            render_dag.write_trace(e,'Word',atlas,(oracle,mod,cap),x,y,cap,ps,0,0,Rows(mapped),mixed=True,forest=(ns,base),compressed=bool(jump),grid_compressed=int(os.environ.get('GRID_JUMP_BUDGET','0'))>=2)
    else:
        emit(w,ns+'Phi',ns,[base+'Input'],['def rows (_ : ℕ) : PhiNode := ⟨0,0,0,0,0,0⟩',
            'theorem sound (i : ℕ) (h : i<0) : (rows i).val=phi (rows i).x (rows i).p.factorial := by omega'])
        (w/(ns+'-result.txt')).write_text(ns+'Phi\n')
    ls=[]
    for idx,rec in enumerate(records):
        if idx%64==0:ls.append(0)
        ref=0 if rec[2]==4294967295 else rec[2]
        ls[-1]|=((rec[1]<<32)|ref)<<(56*(idx%64))
    words=balanced_choices([(i,hex(v)) for i,v in enumerate(ls)],'j','0')
    lines=['def words (j : ℕ) : ℕ := '+words,
           f'def hint (i : ℕ) := readField (words ((i-{lo})/64)) (56*((i-{lo})%64)) 56',
           f'def check (i : ℕ) := lossLookup {base}.quick {base}.pc rows {cap} {n} {x} {p} (Lmo{e}.atPrime i) ((hint i)>>>32) ((hint i)%2^32)',
           f'theorem good (i v : ℕ) (h : check i=some v) : v=primeLoss {x} {p} (Lmo{e}.atPrime i) :=',
           f'  loss_lookup_ok {base}.leaves {base}.ranks sound h']
    emit(w,ns+'Hints',ns,[ns+'Phi'],lines)
    f=f'(fun i=>primeLoss {x} {p} (Lmo{e}.atPrime i))'
    chunks=[];parts=[]
    for start in range(lo,hi,1024):
        lines=[];local=[]
        for j in range(start,min(hi,start+1024),32):
            end=min(j+32,hi);v=sum(r[3] for r in records[j-lo:end-lo]);name='l'+str(j)
            lines += [f'theorem {name} : linearSum {f} {j} {end-j}={v} := optional_sum_ok good (by decide +kernel : optionalSum check {j} {end-j}=some {v})']
            local.append((j,end,v,name))
        def merge(a,b):
            j,k,u,l=a;kk,m,v,r=b;assert k==kk;nm=f's{j}_{m}'
            lines.append(f'theorem {nm} : linearSum {f} {j} {m-j}={u+v} := by rw [show {m-j}={k-j}+{m-k} by decide,linear_add,{l}];change {u}+linearSum {f} {k} {m-k}={u+v};rw [{r}]')
            return j,m,u+v,nm
        chunks.append(paired(local,merge));label=ns+'Values'+str(start)
        emit(w,label,ns,[ns+'Hints'],lines);parts.append(label)
    lines=[];j,k,v,root=paired(chunks,merge)
    lines.append(f'theorem total : linearSum {f} {lo} {hi-lo}={v} := {root}')
    emit(w,ns+'Total',ns,parts,lines)
    with (w/(ns+'Total.lean')).open('a') as out:out.write(f'#print axioms FiroozCount.{ns}.total\n')
    (w/(ns+'-losses.txt')).write_text('\n'.join([ns+'Hints',*parts,ns+'Total'])+'\n')
    return ns,lo,hi,total
if __name__=='__main__':
    import sys
    if sys.argv[1]=='inputs':inputs(Path.cwd(),int(sys.argv[2]))
    else:generate(Path.cwd(),int(sys.argv[2]),sys.argv[3],int(sys.argv[4]),int(sys.argv[5]),sys.argv[1]=='profile')
