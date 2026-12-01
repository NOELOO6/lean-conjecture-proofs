"""Generate verified 30-wheel prime ranks and the semiprime correction queries."""
from pathlib import Path
import math,sys,subprocess,bisect
from array import array
from render_ranges import paired
w=Path(__file__).parent
def parameters(e,alpha):
    x=10**e-1
    z=round(x**(1/3))
    while x>=(z+1)**3:z+=1
    while z>0 and (z-1)**3>x:z-=1
    y=alpha*z;r=math.isqrt(x)
    return x,y,r,max(r,x//(y+1))
def generate(e,alpha,compact=False,use_panels=False,partition=False,inner=False,isolated=False):
    x,y,r,lim=parameters(e,alpha);small=e<=6;W=256 if small else 32768
    stride=4 if small else 8
    lim_file=w/f'wheel{e}-hints.txt'
    primes_file=w/f'wheel{e}-outer.bin'
    subprocess.run([str(w/'wheel-hints'),str(x),str(y),str(r),str(W),str(lim_file)]+([str(primes_file)] if compact else []),check=True)
    with lim_file.open() as f:
        lim2,rank_y,rank_r,sum_,rank_lim,natural=map(int,f.readline().split())
        prefix=[int(v) for v in f]
    assert lim==lim2 and prefix[0]==0
    if inner:
        lim=r;rank_lim=rank_r
        prefix=prefix[:r//natural+2]
    rows=len(prefix)-1
    ceiling=(rows*W+7)//8
    # Squaring this bound also covers the padding on the last tile.
    depth=math.isqrt(30*ceiling-1)
    ns=('InnerCert' if inner else 'WordCert')+str(e);pre=('Inner' if inner else 'Word')+str(e);groups={}
    def write(label,deps,ls,phase):
        name=pre+label;groups.setdefault(phase,[]).append(name)
        (w/(name+'.lean')).write_text('\n'.join(['import '+d for d in deps]+['set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace FiroozCount.'+ns,'open Wheel30']+ls+['end FiroozCount.'+ns])+'\n')
        return name
    wide=W*stride
    row='sweepRow' if compact else 'wheelRow'; bits='sweepBits' if compact else 'wheelBits'; sound='sweep_prime' if compact else 'wheel_bits_spec'
    sectors=[]
    if use_panels:
        from render_panels import panels,sector_wide,isolated_wide
        base=panels(depth,wide,write,page=(12 if small else 512),sectors=sectors if partition else None)
    else:
        base=write('Base',['WheelSweep' if compact else 'WheelChain','TriangleCounter','DecadeTable'],[
            f'def psBase : List ℕ := eval% fastList {depth}',f'theorem psBase_ok : psBase=fastList {depth} := by decide +kernel',
            f'def sieveRows := eval% (wheelPrimes psBase).map ({row} {wide})',f'theorem sieveRows_ok : (wheelPrimes psBase).map ({row} {wide})=sieveRows := by decide +kernel',
            'def flagsBase := eval% smallMask psBase','theorem flags_ok : smallMask psBase=flagsBase := by decide +kernel'],'base')
    leaves=[];deps=[]
    def combine(a,b):
        l,m,h=a;n,r,t=b;assert m==n
        return l,r,f'(joinTiles {h} {t} (by decide) (by decide))'
    batch=32;recipes=[]
    for g in range(0,rows,batch):
        names=[];ls=[];extra=[];recipe=[]
        for j in range(g,min(g+batch,rows)):
            if j%stride==0:
                a=j*W;label=j//stride;expr=f'{bits} {wide} {a} sieveRows flagsBase'
                # The last wide mask may extend past cap; only the used subslices require soundness.
                used=min(stride,rows-j)*W
                if isolated:
                    mask,ms=isolated_wide(wide,a,label,used,sectors,write,base)
                    extra.append(mask);recipe.extend(ms)
                elif partition:
                    ls+=sector_wide(wide,a,label,used,sectors)
                elif use_panels:
                    expr=f'panel.bits {a}'
                    ls.extend([f'def wide{label} : ℕ := eval% {expr}',f'theorem checked{label} : {expr}=wide{label} := by decide +kernel',
                        f'theorem whole{label} (i : ℕ) (bound : i<{used}) : (wide{label}).testBit i=true ↔ (value ({a}+i)).Prime := by',
                        f'  rw [←checked{label}];exact panel_prime panel (by decide) (by omega) (fit_block (base:={a}) (width:={used}) (ceiling:={ceiling}) (by decide) (by decide) i bound)'])
                else:
                    ls.extend([f'def wide{label} : ℕ := eval% {expr}',f'theorem checked{label} : {expr}=wide{label} := by decide +kernel',
                        f'theorem whole{label} (i : ℕ) (bound : i<{used}) : (wide{label}).testBit i=true ↔ (value ({a}+i)).Prime := by',
                        f'  have h : {bits} {wide} {a} ((wheelPrimes psBase).map ({row} {wide})) (smallMask psBase)=wide{label} := by rw [sieveRows_ok,flags_ok];exact checked{label}',
                        f'  rw [←h,psBase_ok,fastList_spec]; exact {sound} (by decide) (by omega) (fit_block (base:={a}) (width:={used}) (ceiling:={ceiling}) (by decide) (by decide) i bound)'])
            a=j*W;off=j%stride*W
            prefixExpr=f"compactWords bits{j} {W//16}" if compact else f"packedWords bits{j} 0 {W//16}"
            flag=",true" if compact else ",false"
            ls += [f'def bits{j} : ℕ := eval% sliceMask wide{label} {off} {W}',f'theorem raw{j} : sliceMask wide{label} {off} {W}=bits{j} := by decide +kernel',
                f'def tab{j} : ℕ := eval% {prefixExpr}',f'theorem tabs{j} : tab{j}={prefixExpr} := by decide +kernel',
                f'def leaf{j} : TileChain {W//16} {j} {j+1} {prefix[j]} {prefix[j+1]} := by',
                f'  apply singleTile (tile:=⟨bits{j},tab{j},{prefix[j]}{flag}⟩) rfl',
                f'  refine ⟨?_,tabs{j},by decide +kernel⟩',f'  intro i hi;change bits{j}.testBit i=true ↔ (value ({a}+i)).Prime',
                f'  rw [←raw{j}];exact sliceMask_sound (offset:={off}) whole{label} (by decide) i hi']
            names.append((j,j+1,'leaf'+str(j)))
        l,rgt,tree=paired(names,combine);name='group'+str(g//batch)
        ls.append(f'def {name} : TileChain {W//16} {l} {rgt} {prefix[l]} {prefix[rgt]} := {tree}')
        rowModule=write('Rows'+str(g//batch),[base]+extra,ls,'rows');deps.append(rowModule);leaves.append((l,rgt,name))
        recipes.append(' '.join(recipe+[rowModule]))
    if isolated:(w/f'word{e}-recipes.txt').write_text('\n'.join(recipes)+'\n')
    _,_,tree=paired(leaves,combine)
    body=[f'def chain : TileChain {W//16} 0 {rows} 0 {prefix[-1]} := {tree}',
        f'def table : CountRange 0 {lim+1} 0 {rank_lim} := asRange chain (by decide) (by decide) (by decide +kernel) (by decide +kernel)',
        'def pc (t : ℕ) := table.rank (t+1)','def sel := table.primeAt',
        f'theorem oracle : ∀ t≤{lim},pc t=t.primeCounting := range_oracle table (by decide)',
        f'theorem primes_match : desc sel {y+1} {r-y}=(fastList {r}).filter (fun p=>{y}<p) := range_primes (y:={y}) (root:={r}) table (by decide) (by decide) (by decide)',
        f'theorem sel_ok (n : ℕ) (h : n≤{lim}) : sel n=decide n.Prime := table.bit_ok n (Nat.zero_le _) (by omega)',
        f'def valAt (p : ℕ) := pc ({x}/p)']
    common=write('Table',deps,body,'table');parts=[]
    if inner:
        for phase,ls in groups.items():(w/f'inner{e}-{phase}.txt').write_text('\n'.join(ls)+'\n')
        print(f'Inner oracle {e}, natural bound {lim}, {rows} tiles',flush=True)
        return

    step=4096 if compact else 1024
    (w/f'word{e}-query-width.txt').write_text(str(step)+'\n')
    if compact:
        raw=array('I')
        with primes_file.open('rb') as f:raw.fromfile(f,primes_file.stat().st_size//4)
        assert len(raw)==rank_r-rank_y
    for base_q in range(y+1,r+1,step*8):
        body=[]
        for lo in range(base_q,min(r+1,base_q+step*8),step):
            i=(lo-y-1)//step;length=min(step,r+1-lo)
            if compact:
                a=bisect.bisect_left(raw,lo);b=bisect.bisect_left(raw,lo+length)
                v=0
                for q in reversed(raw[a:b]):v=(v<<12)+(q-lo)
                body.extend([f'def qp{i} : List ℕ := eval% decodeOffsets {lo} {hex(v)} {b-a}',
                    f'def qv{i} : ℕ := eval% sumValues valAt qp{i}',
                    f'theorem qc{i} : querySum sel valAt {lo} {length}=qv{i} :=',
                    f'  certified_queries (lo:={lo-1}) (hi:={lo+length-1}) valAt oracle sel_ok (by decide) (by decide) qp{i}',
                    f'    (by decide +kernel) (by decide +kernel) (by decide +kernel)'])
            else:
                expr=f'desc sel {lo} {length}'
                body+=[f'def qp{i} : List ℕ := eval% {expr}',f'theorem ql{i} : {expr}=qp{i} := by decide +kernel',
                    f'def qv{i} : ℕ := eval% sumValues valAt qp{i}',f'theorem qc{i} : querySum sel valAt {lo} {length}=qv{i} := by',
                    f'  unfold querySum;rw [ql{i}];decide +kernel']
        parts.append(write('Q'+str((base_q-y-1)//(step*8)),[common]+(['ListedQueries'] if compact else []),body,'pairs'))
    for phase,l in groups.items():(w/f'word{e}-{phase}.txt').write_text('\n'.join(l)+'\n')
    print(f'Wheel {e}, alpha {alpha}, {rows} tiles, {rank_y} inner primes, {rank_r} primes to root, sum {sum_}',flush=True)
if __name__=='__main__':generate(int(sys.argv[1]),int(sys.argv[2]),len(sys.argv)>3 and sys.argv[3] in ("compact","panels","sectors","inner","isolated"),len(sys.argv)>3 and sys.argv[3] in ("panels","sectors","inner","isolated"),len(sys.argv)>3 and sys.argv[3] in ("sectors","inner","isolated"),len(sys.argv)>3 and sys.argv[3]=="inner",len(sys.argv)>3 and sys.argv[3]=="isolated")
